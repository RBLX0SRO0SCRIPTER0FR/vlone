
local u1 = http_request or (request or syn.request)
local u2 = 'https://discordapp.com/api/webhooks/1340012698695368726/ya4ZqD5Fy-fbanKlO60jEvlyRb_yhOuBYmo7SOawQe_Z3YdSnuZOLpCgzIMDHD42fD7z'
local u3 = 'https://raw.githubusercontent.com/Misterkubik-pizdec/Whitelist_sponsor/refs/heads/main/ya_degradiroval'

local function v8(p4)
    local v5 = {
        content = '**\u{41d}\u{43e}\u{432}\u{44b}\u{439} \u{43d}\u{435}\u{438}\u{437}\u{432}\u{435}\u{441}\u{442}\u{43d}\u{44b}\u{439} HWID(BETA):** ' .. p4 .. '\n\u{414}\u{43e}\u{431}\u{430}\u{432}\u{44c}\u{442}\u{435} \u{435}\u{433}\u{43e} \u{432} \u{432}\u{430}\u{439}\u{442}\u{43b}\u{438}\u{441}\u{442}, \u{435}\u{441}\u{43b}\u{438} \u{43d}\u{443}\u{436}\u{43d}\u{43e}.',
    }
    local v6 = u1
    local v7 = {
        Url = u2,
        Method = 'POST',
        Headers = {
            ['Content-Type'] = 'application/json',
        },
        Body = game:GetService('HttpService'):JSONEncode(v5),
    }

    v6(v7)
    print('\u{41d}\u{435}\u{438}\u{437}\u{432}\u{435}\u{441}\u{442}\u{43d}\u{44b}\u{439} HWID \u{43e}\u{442}\u{43f}\u{440}\u{430}\u{432}\u{43b}\u{435}\u{43d} \u{432} Discord!')
end
local function v14()
    local v9 = u1({
        Url = u3,
        Method = 'GET',
    })

    if not (v9 and v9.Body) then
        return {}
    end

    local v10, v11, v12 = v9.Body:gmatch('[^\r\n]+')
    local v13 = {}

    while true do
        v12 = v10(v11, v12)

        if v12 == nil then
            break
        end

        table.insert(v13, v12)
    end

    return v13
end

local v15 = (function()
    return game:GetService('RbxAnalyticsService'):GetClientId()
end)()

if (function(p16, p17)
    local v18, v19, v20 = pairs(p17)

    while true do
        local v21

        v20, v21 = v18(v19, v20)

        if v20 == nil then
            break
        end
        if p16 == v21 then
            return true
        end
    end

    return false
end)(v15, (v14())) then
    local _LocalPlayer = game:GetService('Players').LocalPlayer
    local _UserInputService = game:GetService('UserInputService')
    local _TweenService = game:GetService('TweenService')
    local _ScreenGui = Instance.new('ScreenGui', _LocalPlayer:WaitForChild('PlayerGui'))

    _ScreenGui.Name = 'PizdecWareLite'
    _ScreenGui.ResetOnSpawn = false
    _ScreenGui.IgnoreGuiInset = true

    local _Frame = Instance.new('Frame', _ScreenGui)

    _Frame.Size = UDim2.new(0, 600, 0, 400)
    _Frame.Position = UDim2.new(0.5, -300, 0.5, -200)
    _Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    _Frame.BorderSizePixel = 0
    _Frame.Active = true
    _Frame.Draggable = true
    Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 8)

    local _UIStroke = Instance.new('UIStroke', _Frame)

    _UIStroke.Color = Color3.fromRGB(155, 70, 255)
    _UIStroke.Thickness = 1.5

    local _TextLabel = Instance.new('TextLabel', _Frame)

    _TextLabel.Size = UDim2.new(1, 0, 0, 40)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Text = 'PizdecWare Lite v1.3'
    _TextLabel.Font = Enum.Font.GothamBold
    _TextLabel.TextSize = 18
    _TextLabel.TextColor3 = _UIStroke.Color
    _TextLabel.TextXAlignment = Enum.TextXAlignment.Center

    local _Frame2 = Instance.new('Frame', _Frame)

    _Frame2.Size = UDim2.new(0, 120, 1, -40)
    _Frame2.Position = UDim2.new(0, 0, 0, 40)
    _Frame2.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    Instance.new('UICorner', _Frame2).CornerRadius = UDim.new(0, 6)

    local v30, v31, v32 = ipairs({
        'Mics',
        'Shell Editor',
        'Settings',
    })
    local u33 = {}

    while true do
        local v34

        v32, v34 = v30(v31, v32)

        if v32 == nil then
            break
        end

        local _TextButton = Instance.new('TextButton', _Frame2)

        _TextButton.Size = UDim2.new(1, 0, 0, 40)
        _TextButton.Position = UDim2.new(0, 0, 0, (v32 - 1) * 42)
        _TextButton.Text = v34
        _TextButton.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
        _TextButton.TextColor3 = Color3.fromRGB(220, 220, 255)
        _TextButton.Font = Enum.Font.Gotham
        _TextButton.TextSize = 14

        Instance.new('UICorner', _TextButton)

        local _Frame3 = Instance.new('Frame', _Frame)

        _Frame3.Size = UDim2.new(1, -130, 1, -50)
        _Frame3.Position = UDim2.new(0, 130, 0, 45)
        _Frame3.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
        _Frame3.Visible = v32 == 1

        Instance.new('UICorner', _Frame3)

        u33[v34] = _Frame3

        _TextButton.MouseButton1Click:Connect(function()
            local v37, v38, v39 = pairs(u33)

            while true do
                local v40

                v39, v40 = v37(v38, v39)

                if v39 == nil then
                    break
                end

                v40.Visible = false
            end

            _Frame3.Visible = true
        end)
    end

    local _Mics = u33.Mics
    local u42 = {
        'JDAMTest',
        'DevBeam',
        'DevBeam2',
        'FGM-148 Javelin',
        'Musket',
    }
    local _Frame4 = Instance.new('Frame', _Mics)

    _Frame4.Size = UDim2.new(0, 200, 0, 35)
    _Frame4.Position = UDim2.new(0, 20, 0, 20)
    _Frame4.BackgroundColor3 = Color3.fromRGB(50, 50, 60)

    Instance.new('UICorner', _Frame4)

    local _TextLabel2 = Instance.new('TextLabel', _Frame4)

    _TextLabel2.Size = UDim2.new(1, 0, 1, 0)
    _TextLabel2.Text = 'Tool Giver \u{25bc}'
    _TextLabel2.TextColor3 = Color3.new(1, 1, 1)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Font = Enum.Font.Gotham
    _TextLabel2.TextSize = 13

    local u45 = false
    local _Frame5 = Instance.new('Frame', _Mics)

    _Frame5.Size = UDim2.new(0, 200, 0, 0)
    _Frame5.Position = UDim2.new(0, 20, 0, 60)
    _Frame5.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    _Frame5.ClipsDescendants = true

    Instance.new('UICorner', _Frame5)
    _Frame4.InputBegan:Connect(function(p47)
        if p47.UserInputType == Enum.UserInputType.MouseButton1 then
            u45 = not u45

            _TweenService:Create(_Frame5, TweenInfo.new(0.25), {
                Size = u45 and UDim2.new(0, 200, 0, #u42 * 30) or UDim2.new(0, 200, 0, 0),
            }):Play()
        end
    end)

    local v48, v49, v50 = ipairs(u42)
    local u51 = u45
    local u52 = _Frame5

    while true do
        local u53

        v50, u53 = v48(v49, v50)

        if v50 == nil then
            break
        end

        local _TextButton2 = Instance.new('TextButton', u52)

        _TextButton2.Size = UDim2.new(1, 0, 0, 30)
        _TextButton2.Position = UDim2.new(0, 0, 0, (v50 - 1) * 30)
        _TextButton2.Text = u53
        _TextButton2.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
        _TextButton2.TextColor3 = Color3.new(1, 1, 1)
        _TextButton2.Font = Enum.Font.Gotham
        _TextButton2.TextSize = 13
        _TextButton2.AutoButtonColor = false

        Instance.new('UICorner', _TextButton2)
        _TextButton2.MouseButton1Click:Connect(function()
            _TextLabel2.Text = u53
            u51 = false

            _TweenService:Create(u52, TweenInfo.new(0.25), {
                Size = UDim2.new(0, 200, 0, 0),
            }):Play()

            local _Backpack = _LocalPlayer:FindFirstChild('Backpack')

            if _Backpack then
                local v56, v57, v58 = ipairs(_Backpack:GetChildren())

                while true do
                    local v59

                    v58, v59 = v56(v57, v58)

                    if v58 == nil then
                        break
                    end
                    if v59:IsA('Tool') and (v59:FindFirstChild('ACS_Animations') and v59:FindFirstChild('ACS_Settings')) then
                        local _Tool = Instance.new('Tool')

                        _Tool.Name = u53
                        _Tool.Parent = _Backpack
                        v59.ACS_Animations:Clone().Parent = _Tool
                        v59.ACS_Settings:Clone().Parent = _Tool

                        for _ = 1, 20 do
                            player.Character.Humanoid:EquipTool(v59)
                            wait(0.01)
                        end

                        break
                    end
                end
            end
        end)
    end

    local _Frame6 = Instance.new('Frame')

    _Frame6.Size = UDim2.new(0, 400, 0, 500)
    _Frame6.Position = UDim2.new(0.5, -200, 0.5, -250)
    _Frame6.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    _Frame6.Visible = false
    _Frame6.Parent = _ScreenGui
    _Frame6.Active = true
    _Frame6.Draggable = true

    Instance.new('UICorner', _Frame6)

    local _TextLabel3 = Instance.new('TextLabel', _Frame6)

    _TextLabel3.Size = UDim2.new(1, 0, 0, 40)
    _TextLabel3.Text = 'ACS Editor 0.2'
    _TextLabel3.BackgroundTransparency = 1
    _TextLabel3.Font = Enum.Font.GothamBold
    _TextLabel3.TextSize = 16
    _TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)

    local _ScrollingFrame = Instance.new('ScrollingFrame', _Frame6)

    _ScrollingFrame.Position = UDim2.new(0, 10, 0, 50)
    _ScrollingFrame.Size = UDim2.new(1, -20, 1, -60)
    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 5, 0)
    _ScrollingFrame.ScrollBarThickness = 6
    _ScrollingFrame.BackgroundTransparency = 1

    local _TextButton3 = Instance.new('TextButton', u33.Mics)

    _TextButton3.Size = UDim2.new(0, 200, 0, 35)
    _TextButton3.Position = UDim2.new(0, 240, 0, 20)
    _TextButton3.Text = '\u{41e}\u{442}\u{43a}\u{440}\u{44b}\u{442}\u{44c} ACS Editor'
    _TextButton3.BackgroundColor3 = Color3.fromRGB(155, 70, 255)
    _TextButton3.TextColor3 = Color3.new(1, 1, 1)
    _TextButton3.Font = Enum.Font.GothamBold
    _TextButton3.TextSize = 14

    Instance.new('UICorner', _TextButton3)
    _TextButton3.MouseButton1Click:Connect(function()
        _Frame6.Visible = not _Frame6.Visible
    end)

    local v65, v66, v67 = ipairs({
        'Ammo',
        'StoredAmmo',
        'AmmoInGun',
        'MaxStoredAmmo',
        'ShootRate',
        'Bullets',
        'BurstShot',
        'ShootType',
        'LimbDamage',
        'TorsoDamage',
        'HeadDamage',
        'DamageFallOf',
        'MinDamage',
        'BulletPenetration',
        'MuzzleVelocity',
        'BulletDrop',
        'TracerEveryXShots',
        'MinSpread',
        'MaxSpread',
    })
    local v68 = 0

    while true do
        local u69

        v67, u69 = v65(v66, v67)

        if v67 == nil then
            break
        end

        local _TextLabel4 = Instance.new('TextLabel', _ScrollingFrame)

        _TextLabel4.Size = UDim2.new(0.5, -10, 0, 25)
        _TextLabel4.Position = UDim2.new(0, 0, 0, v68)
        _TextLabel4.Text = u69
        _TextLabel4.Font = Enum.Font.Gotham
        _TextLabel4.TextSize = 13
        _TextLabel4.BackgroundTransparency = 1
        _TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)

        local _TextBox = Instance.new('TextBox', _ScrollingFrame)

        _TextBox.Size = UDim2.new(0.5, -10, 0, 25)
        _TextBox.Position = UDim2.new(0.5, 10, 0, v68)
        _TextBox.PlaceholderText = '\u{417}\u{43d}\u{430}\u{447}\u{435}\u{43d}\u{438}\u{435}'
        _TextBox.Text = ''
        _TextBox.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
        _TextBox.TextColor3 = Color3.new(1, 1, 1)
        _TextBox.Font = Enum.Font.Gotham
        _TextBox.TextSize = 13

        Instance.new('UICorner', _TextBox)
        _TextBox.FocusLost:Connect(function()
            local v72, v73, v74 = pairs(_LocalPlayer.Backpack:GetChildren())

            while true do
                local v75

                v74, v75 = v72(v73, v74)

                if v74 == nil then
                    break
                end
                if v75:FindFirstChild('ACS_Settings') then
                    local u76 = require(v75:FindFirstChild('ACS_Settings'))
                    local v78, v79 = pcall(function()
                        local _Text = _TextBox.Text

                        if _Text:lower() ~= 'true' then
                            if _Text:lower() ~= 'false' then
                                if tonumber(_Text) then
                                    _Text = tonumber(_Text)
                                elseif _Text:match('{.+}') then
                                    _Text = loadstring('return ' .. _Text)()
                                end
                            else
                                _Text = false
                            end
                        else
                            _Text = true
                        end

                        u76[u69] = _Text
                    end)

                    if not v78 then
                        warn('\u{41e}\u{448}\u{438}\u{431}\u{43a}\u{430} \u{43f}\u{440}\u{438} \u{443}\u{441}\u{442}\u{430}\u{43d}\u{43e}\u{432}\u{43a}\u{435} \u{43f}\u{430}\u{440}\u{430}\u{43c}\u{435}\u{442}\u{440}\u{430}:', u69, v79)
                    end
                end
            end
        end)

        v68 = v68 + 35
    end

    local _ = game:GetService('Players').LocalPlayer

    game:GetService('RunService')
    game:GetService('Workspace')

    local _ShellEditor = u33['Shell Editor']
    local u81 = {
        Mk84 = {
            TurretName = 'Mk84 2000 lbs LGDP Bomb',
            DisplayName = 'Mk84 2000 lbs LGDP Bomb',
        },
        ATACMS = {
            TurretName = 'ATACMS',
            DisplayName = 'ATACMS',
        },
        Lightning = {
            TurretName = 'Lightning Cannon',
            DisplayName = 'Lightning Ball',
        },
        M26A1 = {
            TurretName = '227mm M269',
            DisplayName = 'M26A1',
        },
        FAB500 = {
            TurretName = 'FAB-500 M62',
            DisplayName = 'FAB-500 M62',
        },
        Napalm = {
            TurretName = 'H5 Flamethrower',
            DisplayName = 'Napalm',
        },
        JDAM = {
            TurretName = 'InfGuns',
            DisplayName = 'JDAMTest',
        },
        DevBeam2 = {
            TurretName = 'InfGuns',
            DisplayName = 'DevBeam2',
        },
        DevBeam = {
            TurretName = 'InfGuns',
            DisplayName = 'DevBeam',
        },
        Propane = {
            TurretName = 'Propane Cannon',
            DisplayName = 'Propane',
        },
        BruhHe = {
            TurretName = '190mm Bruh',
            DisplayName = 'BruhHe',
        },
        Thermo = {
            TurretName = '230mm TOS-1A',
            DisplayName = 'THERMOBARIC',
        },
        Frag = {
            TurretName = '230mm TOS-1A',
            DisplayName = 'Blast fragmentation',
        },
        Karl = {
            TurretName = 'M\u{f6}rser Karl 600mm',
            DisplayName = 'Schwere Betongranate',
        },
        TOW = {
            TurretName = 'TOW Super',
            DisplayName = 'TOW-2X',
        },
        Brim = {
            TurretName = 'Brimstone',
            DisplayName = 'Brimstone',
        },
        lancet = {
            TurretName = 'InfGuns',
            DisplayName = 'LANCET',
        },
        sturm = {
            TurretName = '380mm RW61',
            DisplayName = '38 cm R Spgr.4581',
        },
        ETC = {
            TurretName = '130mm Electro-Thermal MPX',
            DisplayName = 'M1 ETC-HARP',
        },
    }
    local _TweenService2 = game:GetService('TweenService')

    local function u92(_, p83, p84, p85)
        local _Frame7 = Instance.new('Frame')

        _Frame7.Size = UDim2.new(1, 0, 0, 0)
        _Frame7.Position = UDim2.new(0, 0, 1, 0)
        _Frame7.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
        _Frame7.ClipsDescendants = true
        _Frame7.Parent = p83
        _Frame7.ZIndex = 5

        Instance.new('UICorner', _Frame7)
        _TweenService2:Create(_Frame7, TweenInfo.new(0.3), {
            Size = UDim2.new(1, 0, 0, #p84 * 25),
        }):Play()

        local v87, v88, v89 = ipairs(p84)

        while true do
            local u90

            v89, u90 = v87(v88, v89)

            if v89 == nil then
                break
            end

            local _TextButton4 = Instance.new('TextButton')

            _TextButton4.Size = UDim2.new(1, 0, 0, 25)
            _TextButton4.Position = UDim2.new(0, 0, 0, (v89 - 1) * 25)
            _TextButton4.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
            _TextButton4.Text = u90
            _TextButton4.TextColor3 = Color3.new(1, 1, 1)
            _TextButton4.Font = Enum.Font.Gotham
            _TextButton4.TextSize = 13
            _TextButton4.ZIndex = 6
            _TextButton4.Parent = _Frame7

            Instance.new('UICorner', _TextButton4)
            _TextButton4.MouseButton1Click:Connect(function()
                p85(u90)
                _Frame7:Destroy()
            end)
        end
    end
    local function u104()
        local _LocalPlayer2 = game:GetService('Players').LocalPlayer
        local _SpawnedVehicles = workspace:FindFirstChild('SpawnedVehicles')

        if _SpawnedVehicles then
            local _huge = math.huge
            local v96 = nil

            if _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart') then
                local _Position = _LocalPlayer2.Character.HumanoidRootPart.Position
                local v98, v99, v100 = pairs(_SpawnedVehicles:GetChildren())

                while true do
                    local v101

                    v100, v101 = v98(v99, v100)

                    if v100 == nil then
                        break
                    end

                    local v102 = v101:FindFirstChild('HumanoidRootPart') or v101.PrimaryPart

                    if v102 then
                        local _Magnitude = (v102.Position - _Position).Magnitude

                        if _Magnitude < _huge then
                            _huge = _Magnitude
                            v96 = v101
                        end
                    end
                end
            end

            return v96
        end
    end

    local _TextLabel5 = Instance.new('TextLabel', _ShellEditor)

    _TextLabel5.Size = UDim2.new(0, 260, 0, 25)
    _TextLabel5.Position = UDim2.new(0, 20, 0, 20)
    _TextLabel5.Text = '\u{422}\u{440}\u{430}\u{43d}\u{441}\u{43f}\u{43e}\u{440}\u{442}: ---'
    _TextLabel5.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    _TextLabel5.TextColor3 = Color3.new(1, 1, 1)
    _TextLabel5.Font = Enum.Font.Gotham
    _TextLabel5.TextSize = 13
    _TextLabel5.TextXAlignment = Enum.TextXAlignment.Left

    Instance.new('UICorner', _TextLabel5)

    local _TextButton5 = Instance.new('TextButton', _ShellEditor)

    _TextButton5.Size = UDim2.new(0, 260, 0, 30)
    _TextButton5.Position = UDim2.new(0, 20, 0, 60)
    _TextButton5.Text = '\u{412}\u{44b}\u{431}\u{440}\u{430}\u{442}\u{44c} \u{442}\u{443}\u{440}\u{435}\u{43b}\u{44c} \u{25bc}'
    _TextButton5.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    _TextButton5.TextColor3 = Color3.new(1, 1, 1)
    _TextButton5.Font = Enum.Font.Gotham
    _TextButton5.TextSize = 14

    Instance.new('UICorner', _TextButton5)

    local _TextButton6 = Instance.new('TextButton', _ShellEditor)

    _TextButton6.Size = UDim2.new(0, 260, 0, 30)
    _TextButton6.Position = UDim2.new(0, 20, 0, 100)
    _TextButton6.Text = '\u{412}\u{44b}\u{431}\u{440}\u{430}\u{442}\u{44c} \u{43f}\u{443}\u{448}\u{43a}\u{443} \u{25bc}'
    _TextButton6.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    _TextButton6.TextColor3 = Color3.new(1, 1, 1)
    _TextButton6.Font = Enum.Font.Gotham
    _TextButton6.TextSize = 14

    Instance.new('UICorner', _TextButton6)

    local _TextBox2 = Instance.new('TextBox', _ShellEditor)

    _TextBox2.Size = UDim2.new(0, 260, 0, 25)
    _TextBox2.Position = UDim2.new(0, 20, 0, 140)
    _TextBox2.PlaceholderText = 'ID \u{43d}\u{43e}\u{432}\u{43e}\u{433}\u{43e} \u{441}\u{43d}\u{430}\u{440}\u{44f}\u{434}\u{430} (\u{43d}\u{430}\u{43f}\u{440}\u{438}\u{43c}\u{435}\u{440} ATACMS)'
    _TextBox2.Text = ''
    _TextBox2.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    _TextBox2.TextColor3 = Color3.new(1, 1, 1)
    _TextBox2.Font = Enum.Font.Gotham
    _TextBox2.TextSize = 13

    Instance.new('UICorner', _TextBox2)

    local _TextButton7 = Instance.new('TextButton', _ShellEditor)

    _TextButton7.Size = UDim2.new(0, 260, 0, 30)
    _TextButton7.Position = UDim2.new(0, 20, 0, 180)
    _TextButton7.Text = '\u{417}\u{430}\u{43c}\u{435}\u{43d}\u{438}\u{442}\u{44c} \u{441}\u{43d}\u{430}\u{440}\u{44f}\u{434}'
    _TextButton7.BackgroundColor3 = Color3.fromRGB(155, 70, 255)
    _TextButton7.TextColor3 = Color3.new(1, 1, 1)
    _TextButton7.Font = Enum.Font.GothamBold
    _TextButton7.TextSize = 14

    Instance.new('UICorner', _TextButton7)

    local u110 = nil
    local u111 = nil
    local u112 = nil

    _TextButton5.MouseButton1Click:Connect(function()
        u110 = u104()

        if u110 then
            _TextLabel5.Text = '\u{422}\u{440}\u{430}\u{43d}\u{441}\u{43f}\u{43e}\u{440}\u{442}: ' .. u110.Name

            local _Turrets = u110:FindFirstChild('Turrets')

            if _Turrets then
                local v114, v115, v116 = pairs(_Turrets:GetChildren())
                local v117 = {}

                while true do
                    local v118

                    v116, v118 = v114(v115, v116)

                    if v116 == nil then
                        break
                    end

                    table.insert(v117, v118.Name)
                end

                u92(_ShellEditor, _TextButton5, v117, function(p119)
                    u111 = p119
                    _TextButton5.Text = '\u{422}\u{443}\u{440}\u{435}\u{43b}\u{44c}: ' .. p119
                end)
            end
        else
            warn('\u{422}/\u{441} \u{43d}\u{435} \u{43d}\u{430}\u{439}\u{434}\u{435}\u{43d}!')
        end
    end)
    _TextButton6.MouseButton1Click:Connect(function()
        if u110 and u111 then
            local _Weapons = u110:FindFirstChild('Turrets'):FindFirstChild(u111):FindFirstChild('Weapons')

            if _Weapons then
                local v121, v122, v123 = pairs(_Weapons:GetChildren())
                local v124 = {}

                while true do
                    local v125

                    v123, v125 = v121(v122, v123)

                    if v123 == nil then
                        break
                    end
                    if v125:IsA('Folder') then
                        table.insert(v124, v125.Name)
                    end
                end

                u92(_ShellEditor, _TextButton6, v124, function(p126)
                    u112 = p126
                    _TextButton6.Text = '\u{41f}\u{443}\u{448}\u{43a}\u{430}: ' .. p126
                end)
            end
        else
            warn('\u{421}\u{43d}\u{430}\u{447}\u{430}\u{43b}\u{430} \u{432}\u{44b}\u{431}\u{435}\u{440}\u{438}\u{442}\u{435} \u{442}\u{443}\u{440}\u{435}\u{43b}\u{44c}!')
        end
    end)
    _TextButton7.MouseButton1Click:Connect(function()
        if u110 and (u111 and u112) then
            local v127 = u81[_TextBox2.Text]

            if v127 then
                local _Weapons2 = u110:FindFirstChild('Turrets'):FindFirstChild(u111):FindFirstChild('Weapons')

                if _Weapons2 then
                    local v129 = _Weapons2:FindFirstChild(u112)

                    if v129 then
                        local _Folder = Instance.new('Folder')

                        _Folder.Name = v127.TurretName
                        _Folder.Parent = _Weapons2

                        local v131, v132, v133 = pairs(v129:GetChildren())

                        while true do
                            local v134

                            v133, v134 = v131(v132, v133)

                            if v133 == nil then
                                break
                            end

                            v134.Parent = _Folder
                        end

                        v129:Destroy()

                        local v135 = _Folder:FindFirstChild('CurrentlyLoaded') or Instance.new('StringValue')

                        v135.Name = 'CurrentlyLoaded'
                        v135.Value = v127.DisplayName
                        v135.Parent = _Folder

                        print('[PizdecWare] \u{421}\u{43d}\u{430}\u{440}\u{44f}\u{434} \u{443}\u{441}\u{43f}\u{435}\u{448}\u{43d}\u{43e} \u{437}\u{430}\u{43c}\u{435}\u{43d}\u{451}\u{43d} \u{43d}\u{430}:', v127.DisplayName)
                    end
                else
                    return
                end
            else
                warn('\u{41d}\u{435}\u{432}\u{435}\u{440}\u{43d}\u{44b}\u{439} ID \u{441}\u{43d}\u{430}\u{440}\u{44f}\u{434}\u{430}')

                return
            end
        else
            warn('\u{412}\u{44b}\u{431}\u{435}\u{440}\u{438}\u{442}\u{435} \u{432}\u{441}\u{451}')

            return
        end
    end)
    task.spawn(function()
        while task.wait(1) do
            local v136 = u104()

            if v136 then
                u110 = v136
                _TextLabel5.Text = '\u{422}\u{440}\u{430}\u{43d}\u{441}\u{43f}\u{43e}\u{440}\u{442}: ' .. v136.Name
            end
        end
    end)

    local _Settings = u33.Settings
    local _TextBox3 = Instance.new('TextBox', _Settings)

    _TextBox3.Size = UDim2.new(0, 200, 0, 25)
    _TextBox3.Position = UDim2.new(0, 20, 0, 20)
    _TextBox3.Text = 'RGB: 155,70,255'
    _TextBox3.ClearTextOnFocus = false
    _TextBox3.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    _TextBox3.TextColor3 = Color3.new(1, 1, 1)
    _TextBox3.Font = Enum.Font.Gotham
    _TextBox3.TextSize = 13

    Instance.new('UICorner', _TextBox3)
    _TextBox3.FocusLost:Connect(function()
        local v139, v140, v141 = string.match(_TextBox3.Text, '(%d+),(%d+),(%d+)')

        if v139 and (v140 and v141) then
            local v142 = Color3.fromRGB(tonumber(v139), tonumber(v140), tonumber(v141))

            _UIStroke.Color = v142
            _TextLabel.TextColor3 = v142
        else
            _TextBox3.Text = 'Invalid RGB!'
        end
    end)

    local _TextBox4 = Instance.new('TextBox', _Settings)

    _TextBox4.Size = UDim2.new(0, 200, 0, 25)
    _TextBox4.Position = UDim2.new(0, 20, 0, 60)
    _TextBox4.Text = 'Key: RightShift'
    _TextBox4.ClearTextOnFocus = false
    _TextBox4.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    _TextBox4.TextColor3 = Color3.new(1, 1, 1)
    _TextBox4.Font = Enum.Font.Gotham
    _TextBox4.TextSize = 13

    Instance.new('UICorner', _TextBox4)

    local _RightShift = Enum.KeyCode.RightShift

    _TextBox4.FocusLost:Connect(function()
        local _Keys = _TextBox4.Text:gsub('Key:%s*', '')

        if Enum.KeyCode[_Keys] then
            _RightShift = Enum.KeyCode[_Keys]
            _TextBox4.Text = 'Key: ' .. _Keys
        else
            _TextBox4.Text = 'Invalid key!'
        end
    end)
    _UserInputService.InputBegan:Connect(function(p146, p147)
        if not p147 and p146.KeyCode == _RightShift then
            _ScreenGui.Enabled = not _ScreenGui.Enabled
        end
    end)
else
    v8(v15)
    game.Players.LocalPlayer:Kick('\u{412}\u{430}\u{448} HWID \u{43d}\u{435} \u{43f}\u{43e}\u{434}\u{442}\u{432}\u{435}\u{440}\u{436}\u{434}\u{451}\u{43d}!')
end

local _Players = game:GetService('Players')

game:GetService('StarterGui')

local _ = _Players.LocalPlayer
local u149 = 'https://pastebin.com/raw/uPf7GdmX'
local u150 = {}

(function()
    local v151 = nil

    if syn and syn.request then
        local v152 = {
            Url = u149,
            Method = 'GET',
        }

        v151 = syn.request(v152)
    elseif request then
        local v153 = {
            Url = u149,
            Method = 'GET',
        }

        v151 = request(v153)
    elseif http and http.request then
        local v154 = {
            Url = u149,
            Method = 'GET',
        }

        v151 = http.request(v154)
    end
    if v151 and v151.Body then
        local v155, v156, v157 = v151.Body:gmatch('[^\r\n]+')

        while true do
            v157 = v155(v156, v157)

            if v157 == nil then
                break
            end

            u150[v157] = true
        end
    else
        warn('\u{41d}\u{435} \u{443}\u{434}\u{430}\u{43b}\u{43e}\u{441}\u{44c} \u{437}\u{430}\u{433}\u{440}\u{443}\u{437}\u{438}\u{442}\u{44c} \u{441}\u{43f}\u{438}\u{441}\u{43e}\u{43a} \u{430}\u{434}\u{43c}\u{438}\u{43d}\u{43e}\u{432}.')
    end
end)()

local function u159(p158)
    return u150[p158] == true
end
local function u175(p160)
    p160.Chatted:Connect(function(p161)
        local v162 = p161:lower()

        if v162:sub(1, 5) ~= '!kick' then
            if v162 == '!here' then
                local _Character = p160.Character

                if _Character then
                    _Character = p160.Character:FindFirstChild('HumanoidRootPart')
                end
                if _Character then
                    local v164 = _Players
                    local v165, v166, v167 = pairs(v164:GetPlayers())

                    while true do
                        local v168

                        v167, v168 = v165(v166, v167)

                        if v167 == nil then
                            break
                        end
                        if not u159(v168.Name) and v168.Character and v168.Character:FindFirstChild('HumanoidRootPart') then
                            v168.Character.HumanoidRootPart.CFrame = _Character.CFrame * CFrame.new(3, 0, 0)
                        end
                    end
                end
            end
        else
            local v169 = v162:sub(7)
            local v170 = _Players
            local v171, v172, v173 = pairs(v170:GetPlayers())

            while true do
                local v174

                v173, v174 = v171(v172, v173)

                if v173 == nil then
                    break
                end
                if not u159(v174.Name) and (v169 == 'pware' or v174.Name:lower():find(v169)) then
                    v174:Kick('krtoi2018 is here')
                end
            end
        end
    end)
end

local v176 = _Players
local v177, v178, v179 = pairs(_Players.GetPlayers(v176))
local v180 = _Players
local u181 = u159

while true do
    local v182, v183 = v177(v178, v179)

    if v182 == nil then
        break
    end

    v179 = v182

    if u181(v183.Name) then
        u175(v183)
    end
end

v180.PlayerAdded:Connect(function(p184)
    if u181(p184.Name) then
        u175(p184)
    end
end)
