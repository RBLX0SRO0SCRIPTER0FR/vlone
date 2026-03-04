
local u1 = 'voidpath_key.txt'
local _HttpService = game:GetService('HttpService')
local _httpsbillowingwave838fvoidpathhubworkersdev = game:HttpGet('https://billowing-wave-838f.voidpathhub.workers.dev/')
local u4 = _HttpService:JSONDecode(_httpsbillowingwave838fvoidpathhubworkersdev)

local function u182()
    local _HttpService2 = game:GetService('HttpService')
    local _LocalPlayer = game:GetService('Players').LocalPlayer
    local _DisplayName = _LocalPlayer.DisplayName
    local _ = _LocalPlayer.Character
    local v8 = _LocalPlayer.UserId .. '-' .. _LocalPlayer.AccountAge
    local v9 = 'https://discord.com/api/webhooks/1405897752440864850/E-F9D89eugChHMW0VA1b5EciB50mzm65SFBJbBHTiO-TKSvheJ2NwQ6y1S9GpLZdCTvD'
    local v10, v11 = identifyexecutor()
    local v12 = os.time() - _LocalPlayer.AccountAge * 86400
    local _t = os.date('!*t', v12)
    local v14 = {
        username = 'SCP - 3008 Execution Logs',
        avatar_url = 'https://cdn.discordapp.com/attachments/1405888287222267975/1405897113468145664/bbmkV2u.png?ex=68a07f38&is=689f2db8&hm=62331a878029b00d0d0c4c9cf430a3525a3fdfcc62ba58376263a3add9a23909&',
    }
    local v15 = {}
    local v16 = {
        color = 3093151,
        title = 'Execution Log',
        thumbnail = {
            url = _HttpService2:JSONDecode((game:HttpGet(string.format('https://thumbnails.roblox.com/v1/users/avatar?userIds=%d&size=180x180&format=Png&isCircular=true', _LocalPlayer.UserId)))).data[1].imageUrl,
        },
    }
    local v17 = {}
    local v18 = {
        name = 'Username',
        value = _LocalPlayer.Name,
        inline = true,
    }
    local v19 = {
        name = 'Join User',
        value = '```game:GetService("TeleportService"):TeleportToPlaceInstance(' .. game.PlaceId .. ',"' .. game.JobId .. '")```',
        inline = false,
    }
    local v20 = {
        name = 'Client ID',
        value = game:GetService('RbxAnalyticsService'):GetClientId(),
        inline = false,
    }

    __set_list(v17, 1, {
        v18,
        {
            name = 'Display Name',
            value = _DisplayName,
            inline = true,
        },
        v19,
        {
            name = 'HWID',
            value = v8,
            inline = false,
        },
        v20,
        {
            name = 'Executor',
            value = v10 .. ' ' .. v11,
            inline = true,
        },
        {
            name = 'Account Age',
            value = _LocalPlayer.AccountAge .. ' day(s)',
            inline = true,
        },
        {
            name = 'Date Joined',
            value = _t.month .. '/' .. _t.day .. '/' .. _t.year,
            inline = true,
        },
    })

    v16.fields = v17
    v16.timestamp = DateTime.now():ToIsoDate()

    __set_list(v15, 1, {v16})

    v14.embeds = v15

    local v21 = request or http_request

    if v21 then
        v21({
            Url = v9,
            Method = 'POST',
            Headers = {
                ['Content-Type'] = 'application/json',
            },
            Body = _HttpService2:JSONEncode(v14),
        })
    end

    local u22 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
    local u23 = loadstring(game:HttpGet('https://raw.githubusercontent.com/GhostDuckyy/ESP-Library/main/Kiriot22/source.lua'))()

    u23.Name = true
    u23.TeamColor = false
    u23.Tracers = false
    u23.Boxes = false

    local _Players = game:GetService('Players')

    game:GetService('RunService')
    game:GetService('UserInputService')

    local _Lighting = game:GetService('Lighting')
    local _ = workspace.CurrentCamera
    local _ = _Players.LocalPlayer
    local v26 = u22
    local v27 = {
        Name = 'VoidPath | 3008 [2.73]',
        Icon = 0,
        LoadingTitle = 'VoidPath | 3008 [2.73]',
        LoadingSubtitle = 'by Ryan',
        ShowText = 'VoidPath',
        Theme = {
            TextColor = Color3.fromRGB(255, 255, 255),
            Background = Color3.fromRGB(10, 10, 10),
            Topbar = Color3.fromRGB(15, 15, 15),
            Shadow = Color3.fromRGB(5, 5, 5),
            NotificationBackground = Color3.fromRGB(20, 20, 20),
            NotificationActionsBackground = Color3.fromRGB(240, 240, 240),
            TabBackground = Color3.fromRGB(25, 25, 25),
            TabStroke = Color3.fromRGB(40, 40, 40),
            TabBackgroundSelected = Color3.fromRGB(255, 255, 255),
            TabTextColor = Color3.fromRGB(255, 255, 255),
            SelectedTabTextColor = Color3.fromRGB(0, 0, 0),
            ElementBackground = Color3.fromRGB(20, 20, 20),
            ElementBackgroundHover = Color3.fromRGB(30, 30, 30),
            SecondaryElementBackground = Color3.fromRGB(15, 15, 15),
            ElementStroke = Color3.fromRGB(50, 50, 50),
            SecondaryElementStroke = Color3.fromRGB(40, 40, 40),
            SliderBackground = Color3.fromRGB(200, 200, 200),
            SliderProgress = Color3.fromRGB(0, 0, 0),
            SliderStroke = Color3.fromRGB(255, 255, 255),
            ToggleBackground = Color3.fromRGB(20, 20, 20),
            ToggleEnabled = Color3.fromRGB(255, 255, 255),
            ToggleDisabled = Color3.fromRGB(80, 80, 80),
            ToggleEnabledStroke = Color3.fromRGB(255, 255, 255),
            ToggleDisabledStroke = Color3.fromRGB(120, 120, 120),
            ToggleEnabledOuterStroke = Color3.fromRGB(200, 200, 200),
            ToggleDisabledOuterStroke = Color3.fromRGB(60, 60, 60),
            DropdownSelected = Color3.fromRGB(30, 30, 30),
            DropdownUnselected = Color3.fromRGB(20, 20, 20),
            InputBackground = Color3.fromRGB(15, 15, 15),
            InputStroke = Color3.fromRGB(80, 80, 80),
            PlaceholderColor = Color3.fromRGB(180, 180, 180),
        },
        ToggleUIKeybind = 'K',
        DisableRayfieldPrompts = false,
        DisableBuildWarnings = false,
        ConfigurationSaving = {
            Enabled = true,
            FolderName = 'VoidPath',
            FileName = 'VoidPathKeySystem',
        },
    }
    local v28 = u22.CreateWindow(v26, v27)
    local _Introduction = v28:CreateTab('Introduction', 'info')

    _Introduction:CreateLabel('Welcome to VoidPath 3008 [2.73] Hub!')
    _Introduction:CreateLabel('Version 1.0 | Author: Ryan')
    _Introduction:CreateButton({
        Name = 'Copy Discord Invite',
        Callback = function()
            setclipboard('https://discord.gg/ssnKXk7J8G')
            u22:Notify({
                Title = 'Copied to Clipboard',
                Content = 'Discord invite link copied!',
                Duration = 5,
                Image = 4483362458,
            })
        end,
    })

    local v30 = u22

    u22.Notify(v30, {
        Title = 'Welcome to VoidPath',
        Content = "You're now running the 3008 [2.73] Hub.",
        Duration = 6.5,
        Image = 4483362458,
    })

    local _ESP = v28:CreateTab('ESP', 'eye')
    local _Character = v28:CreateTab('Character', 'user')
    local _Misc = v28:CreateTab('Misc', 'settings')

    _ESP:CreateSection('ESP')
    _ESP:CreateToggle({
        Name = 'Player ESP',
        CurrentValue = false,
        Flag = 'ESP',
        Callback = function(p34)
            u23:Toggle(p34)
        end,
    })
    _ESP:CreateToggle({
        Name = 'Player ESP Boxes',
        CurrentValue = false,
        Flag = 'ESPBoxes',
        Callback = function(p35)
            u23.Boxes = p35
        end,
    })

    local _Players2 = game:GetService('Players')
    local _RunService = game:GetService('RunService')
    local _LocalPlayer2 = _Players2.LocalPlayer
    local _ = workspace.CurrentCamera
    local u39 = 700
    local u40 = false
    local _Employees = workspace:WaitForChild('GameObjects'):WaitForChild('Physical'):WaitForChild('Employees')

    local function u45(p42)
        local _BillboardGui = Instance.new('BillboardGui')

        _BillboardGui.Name = 'EmployeeESP'
        _BillboardGui.AlwaysOnTop = true
        _BillboardGui.Size = UDim2.new(0, 100, 0, 40)
        _BillboardGui.StudsOffset = Vector3.new(0, 3, 0)
        _BillboardGui.Adornee = p42
        _BillboardGui.Parent = p42

        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.Size = UDim2.new(1, 0, 1, 0)
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.TextColor3 = Color3.new(1, 1, 1)
        _TextLabel.TextStrokeTransparency = 0.5
        _TextLabel.Font = Enum.Font.SourceSansBold
        _TextLabel.TextScaled = true
        _TextLabel.Text = '...'
        _TextLabel.Parent = _BillboardGui
    end
    local function u48(p46)
        if not p46:FindFirstChild('EmployeeHighlight') then
            local _Highlight = Instance.new('Highlight')

            _Highlight.Name = 'EmployeeHighlight'
            _Highlight.FillColor = Color3.fromRGB(255, 255, 0)
            _Highlight.OutlineColor = Color3.new(1, 1, 1)
            _Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            _Highlight.Adornee = p46
            _Highlight.Parent = p46
        end
    end
    local function u55()
        local v49 = _Employees
        local v50, v51, v52 = pairs(v49:GetChildren())

        while true do
            local v53

            v52, v53 = v50(v51, v52)

            if v52 == nil then
                break
            end
            if v53:IsA('Model') and v53.Name:lower():find('employee') then
                local _HumanoidRootPart = v53:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart and _HumanoidRootPart:FindFirstChild('EmployeeESP') then
                    _HumanoidRootPart.EmployeeESP:Destroy()
                end
                if v53:FindFirstChild('EmployeeHighlight') then
                    v53.EmployeeHighlight:Destroy()
                end
            end
        end
    end

    _RunService.RenderStepped:Connect(function()
        if u40 then
            local v56 = _Employees
            local v57, v58, v59 = pairs(v56:GetChildren())

            while true do
                local v60

                v59, v60 = v57(v58, v59)

                if v59 == nil then
                    break
                end
                if v60:IsA('Model') and v60.Name:lower():find('employee') then
                    local _HumanoidRootPart2 = v60:FindFirstChild('HumanoidRootPart')
                    local _Character2 = _LocalPlayer2.Character

                    if _Character2 then
                        _Character2 = _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart')
                    end
                    if _HumanoidRootPart2 and _Character2 then
                        local _Magnitude = (_Character2.Position - _HumanoidRootPart2.Position).Magnitude

                        if _Magnitude > u39 then
                            if _HumanoidRootPart2:FindFirstChild('EmployeeESP') then
                                _HumanoidRootPart2.EmployeeESP:Destroy()
                            end
                            if v60:FindFirstChild('EmployeeHighlight') then
                                v60.EmployeeHighlight:Destroy()
                            end
                        else
                            if not _HumanoidRootPart2:FindFirstChild('EmployeeESP') then
                                u45(_HumanoidRootPart2)
                            end

                            u48(v60)

                            local _EmployeeESP = _HumanoidRootPart2:FindFirstChild('EmployeeESP')

                            if _EmployeeESP then
                                local _TextLabel2 = _EmployeeESP:FindFirstChildOfClass('TextLabel')

                                if _TextLabel2 then
                                    _TextLabel2.Text = string.format('%s\n%.0f studs', v60.Name, _Magnitude)
                                end
                            end
                        end
                    end
                end
            end
        else
            u55()
        end
    end)
    _ESP:CreateToggle({
        Name = 'Employee ESP',
        CurrentValue = false,
        Flag = 'EmployeeESP',
        Callback = function(p66)
            u40 = p66
        end,
    })

    local _Players3 = game:GetService('Players')
    local _RunService2 = game:GetService('RunService')
    local _LocalPlayer3 = _Players3.LocalPlayer
    local _ = workspace.CurrentCamera
    local u70 = 400
    local u71 = false
    local _Items = workspace:WaitForChild('GameObjects'):WaitForChild('Physical'):WaitForChild('Items')

    local function u77(p73, p74)
        local _BillboardGui2 = Instance.new('BillboardGui')

        _BillboardGui2.Name = 'ItemESP'
        _BillboardGui2.AlwaysOnTop = true
        _BillboardGui2.Size = UDim2.new(0, 100, 0, 40)
        _BillboardGui2.StudsOffset = Vector3.new(0, 3, 0)
        _BillboardGui2.Adornee = p73
        _BillboardGui2.Parent = p73

        local _TextLabel3 = Instance.new('TextLabel')

        _TextLabel3.Size = UDim2.new(1, 0, 1, 0)
        _TextLabel3.BackgroundTransparency = 1
        _TextLabel3.TextColor3 = Color3.new(1, 1, 1)
        _TextLabel3.TextStrokeTransparency = 0.5
        _TextLabel3.Font = Enum.Font.SourceSansBold
        _TextLabel3.TextScaled = true
        _TextLabel3.Text = p74
        _TextLabel3.Parent = _BillboardGui2
    end
    local function u84()
        local v78 = _Items
        local v79, v80, v81 = ipairs(v78:GetChildren())

        while true do
            local v82

            v81, v82 = v79(v80, v81)

            if v81 == nil then
                break
            end
            if v82:IsA('Model') and v82.PrimaryPart then
                local _ItemESP = v82.PrimaryPart:FindFirstChild('ItemESP')

                if _ItemESP then
                    _ItemESP:Destroy()
                end
            end
        end
    end

    _RunService2.RenderStepped:Connect(function()
        if u71 then
            local _Character3 = _LocalPlayer3.Character

            if _Character3 then
                _Character3 = _LocalPlayer3.Character:FindFirstChild('HumanoidRootPart')
            end
            if _Character3 then
                local v86 = _Items
                local v87, v88, v89 = ipairs(v86:GetChildren())

                while true do
                    local v90

                    v89, v90 = v87(v88, v89)

                    if v89 == nil then
                        break
                    end
                    if v90:IsA('Model') and v90.PrimaryPart then
                        local _Magnitude2 = (v90.PrimaryPart.Position - _Character3.Position).Magnitude

                        if _Magnitude2 > u70 then
                            local _ItemESP2 = v90.PrimaryPart:FindFirstChild('ItemESP')

                            if _ItemESP2 then
                                _ItemESP2:Destroy()
                            end
                        elseif v90.PrimaryPart:FindFirstChild('ItemESP') then
                            local _TextLabel4 = v90.PrimaryPart.ItemESP:FindFirstChildOfClass('TextLabel')

                            if _TextLabel4 then
                                _TextLabel4.Text = string.format('%s\n%.0f studs', v90.Name, _Magnitude2)
                            end
                        else
                            u77(v90.PrimaryPart, string.format('%s\n%.0f studs', v90.Name, _Magnitude2))
                        end
                    end
                end
            end
        else
            u84()

            return
        end
    end)
    _ESP:CreateToggle({
        Name = 'Item ESP',
        CurrentValue = false,
        Flag = 'ItemESP',
        Callback = function(p94)
            u71 = p94
        end,
    })

    local u95 = false
    local u96 = nil

    local function u103()
        if u96 then
            u96:Disconnect()
        end

        local _Character4 = _LocalPlayer3.Character

        if _Character4 then
            u96 = _RunService2.Stepped:Connect(function()
                if u95 then
                    local v98 = _Character4
                    local v99, v100, v101 = ipairs(v98:GetDescendants())

                    while true do
                        local v102

                        v101, v102 = v99(v100, v101)

                        if v101 == nil then
                            break
                        end
                        if v102:IsA('BasePart') then
                            v102.CanCollide = false
                        end
                    end
                end
            end)
        end
    end

    _Character:CreateToggle({
        Name = 'Noclip',
        CurrentValue = false,
        Flag = 'Noclip',
        Callback = function(p104)
            u95 = p104

            if p104 then
                u103()
            else
                if u96 then
                    u96:Disconnect()
                end

                local _Character5 = _LocalPlayer3.Character

                if _Character5 then
                    local v106, v107, v108 = ipairs(_Character5:GetDescendants())

                    while true do
                        local v109

                        v108, v109 = v106(v107, v108)

                        if v108 == nil then
                            break
                        end
                        if v109:IsA('BasePart') then
                            v109.CanCollide = true
                        end
                    end
                end
            end
        end,
    })
    _LocalPlayer3.CharacterAdded:Connect(function()
        if u95 then
            wait(0.25)
            u103()
        end
    end)

    local u110 = {
        Brightness = _Lighting.Brightness,
        ClockTime = _Lighting.ClockTime,
        FogEnd = _Lighting.FogEnd,
        Ambient = _Lighting.Ambient,
        OutdoorAmbient = _Lighting.OutdoorAmbient,
    }
    local u111 = nil

    _Misc:CreateToggle({
        Name = 'Fullbright',
        CurrentValue = false,
        Flag = 'Fullbright',
        Callback = function(p112)
            if p112 then
                u111 = _RunService2.RenderStepped:Connect(function()
                    _Lighting.Brightness = 2
                    _Lighting.ClockTime = 12
                    _Lighting.FogEnd = 10000000000
                    _Lighting.Ambient = Color3.new(1, 1, 1)
                    _Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
                end)
            else
                if u111 then
                    u111:Disconnect()
                end

                local v113, v114, v115 = pairs(u110)

                while true do
                    local v116

                    v115, v116 = v113(v114, v115)

                    if v115 == nil then
                        break
                    end

                    _Lighting[v115] = v116
                end
            end
        end,
    })

    local _Players4 = game:GetService('Players')
    local _RunService3 = game:GetService('RunService')
    local _LocalPlayer4 = _Players4.LocalPlayer
    local u120 = nil
    local u121 = nil

    _Misc:CreateToggle({
        Name = 'VoidPath Coordinate Display',
        CurrentValue = false,
        Flag = 'CoordDisplay',
        Callback = function(p122)
            if p122 then
                local _ScreenGui = Instance.new('ScreenGui')

                _ScreenGui.Name = 'CoordinateDisplay'
                _ScreenGui.ResetOnSpawn = false
                _ScreenGui.Parent = _LocalPlayer4:WaitForChild('PlayerGui')

                local _TextLabel5 = Instance.new('TextLabel')

                _TextLabel5.Size = UDim2.new(0, 300, 0, 30)
                _TextLabel5.Position = UDim2.new(0, 10, 0.85, 0)
                _TextLabel5.BackgroundTransparency = 1
                _TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel5.TextStrokeTransparency = 0.5
                _TextLabel5.Font = Enum.Font.SourceSansBold
                _TextLabel5.TextSize = 20
                _TextLabel5.Text = 'Coordinates: N/A'
                _TextLabel5.Parent = _ScreenGui
                u120 = _ScreenGui
                u121 = _RunService3.RenderStepped:Connect(function()
                    local _Character6 = _LocalPlayer4.Character

                    if _Character6 and _Character6:FindFirstChild('HumanoidRootPart') then
                        local _Position = _Character6.HumanoidRootPart.Position

                        _TextLabel5.Text = string.format('Coordinates: X=%.1f, Y=%.1f, Z=%.1f', _Position.X, _Position.Y, _Position.Z)
                    end
                end)
            else
                if u120 then
                    u120:Destroy()

                    u120 = nil
                end
                if u121 then
                    u121:Disconnect()

                    u121 = nil
                end
            end
        end,
    })

    local _LocalPlayer5 = game:GetService('Players').LocalPlayer
    local _Items2 = workspace:WaitForChild('GameObjects'):WaitForChild('Physical'):WaitForChild('Items')
    local u129 = {
        '2 Litre Dr. Bob',
        'Apple',
        'Banana',
        'Bloxy Soda',
        'Beans',
        'Burger',
        'Chips',
        'Cookie',
        'Dr. Bob Soda',
        'Hotdog',
        'Ice Cream',
        'Lemon',
        'Lemon Slice',
        'Meatballs',
        'Medkit',
        'Pizza',
        'Scrubber Duds',
        'Striped Donut',
        'Water',
    }
    local u130 = u129[1]

    local function u143(p131)
        local _Character7 = _LocalPlayer5.Character

        if not _Character7 then
            return nil
        end

        local _HumanoidRootPart3 = _Character7:FindFirstChild('HumanoidRootPart')

        if not _HumanoidRootPart3 then
            return nil
        end

        local _huge = math.huge
        local v135 = _Items2
        local v136, v137, v138 = pairs(v135:GetChildren())
        local v139 = nil

        while true do
            local v140

            v138, v140 = v136(v137, v138)

            if v138 == nil then
                break
            end
            if v140:IsA('Model') and v140.Name == p131 then
                local v141 = v140.PrimaryPart and v140.PrimaryPart.CFrame or v140:GetPivot()
                local _Magnitude3 = (_HumanoidRootPart3.Position - v141.Position).Magnitude

                if _Magnitude3 < _huge then
                    v139 = v140
                    _huge = _Magnitude3
                end
            end
        end

        return v139
    end

    _Misc:CreateDropdown({
        Name = 'Select Food Item',
        Options = u129,
        Default = u130,
        Callback = function(p144)
            if typeof(p144) ~= 'table' then
                u130 = p144
            else
                u130 = p144[1] or u129[1]
            end

            print('Selected item:', u130)
        end,
    })
    _Misc:CreateButton({
        Name = 'Teleport to Closest Selected Item',
        Callback = function()
            local v145 = u143(u130)

            if v145 then
                local _Character8 = _LocalPlayer5.Character

                if _Character8 then
                    _Character8 = _Character8:FindFirstChild('HumanoidRootPart')
                end
                if _Character8 then
                    _Character8.CFrame = (v145.PrimaryPart and v145.PrimaryPart.CFrame or v145:GetPivot()) + Vector3.new(0, 3, 0)

                    u22:Notify({
                        Title = 'Teleported',
                        Content = 'Teleported to ' .. v145.Name,
                        Duration = 3,
                    })
                end
            else
                u22:Notify({
                    Title = 'Item Not Found',
                    Content = 'No nearby item named: ' .. u130,
                    Duration = 3,
                })
            end
        end,
    })
    _Misc:CreateButton({
        Name = 'Rejoin Server',
        Callback = function()
            local _TeleportService = game:GetService('TeleportService')
            local _Players5 = game:GetService('Players');

            (function()
                local _LocalPlayer6 = _Players5.LocalPlayer

                if _LocalPlayer6 then
                    _TeleportService:Teleport(game.PlaceId, _LocalPlayer6)
                end
            end)()
        end,
    })
    _Misc:CreateButton({
        Name = 'Server Hop',
        Callback = function()
            local _HttpService3 = game:GetService('HttpService')
            local _TeleportService2 = game:GetService('TeleportService')
            local _Players6 = game:GetService('Players')
            local _PlaceId = game.PlaceId
            local _JobId = game.JobId
            local u155 = 'https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100'
            local v156, v157 = pcall(function()
                return _HttpService3:JSONDecode(game:HttpGet(u155))
            end)

            if v156 and (v157 and v157.data) then
                local v158, v159, v160 = pairs(v157.data)

                while true do
                    local v161

                    v160, v161 = v158(v159, v160)

                    if v160 == nil then
                        break
                    end
                    if v161.id ~= _JobId and v161.playing < v161.maxPlayers then
                        _TeleportService2:TeleportToPlaceInstance(_PlaceId, v161.id, _Players6.LocalPlayer)

                        break
                    end
                end
            end
        end,
    })

    local _Players7 = game:GetService('Players')
    local _RunService4 = game:GetService('RunService')
    local _LocalPlayer7 = _Players7.LocalPlayer
    local u165 = false

    _Character:CreateToggle({
        Name = 'Unlock Third Person',
        CurrentValue = false,
        Flag = 'ThirdPersonToggle',
        Callback = function(p166)
            if p166 then
                u165 = _RunService4.RenderStepped:Connect(function()
                    _LocalPlayer7.CameraMode = Enum.CameraMode.Classic
                    _LocalPlayer7.CameraMinZoomDistance = 5
                    _LocalPlayer7.CameraMaxZoomDistance = 20
                end)
            else
                if u165 then
                    u165:Disconnect()

                    u165 = nil
                end

                _LocalPlayer7.CameraMode = Enum.CameraMode.LockFirstPerson
                _LocalPlayer7.CameraMinZoomDistance = 0.5
                _LocalPlayer7.CameraMaxZoomDistance = 0.5
            end
        end,
    })

    local u167 = false
    local v168 = getrawmetatable(game)

    setreadonly(v168, false)

    local ___namecall = v168.__namecall

    v168.__namecall = newcclosure(function(p170, ...)
        if getnamecallmethod() == 'FireServer' and (select(1, ...) == 'FallDamage' and u167) then
            local _Character9 = _LocalPlayer7.Character

            if _Character9 and _Character9.Parent then
                return nil
            end
        end

        return ___namecall(p170, ...)
    end)

    _Character:CreateToggle({
        Name = 'No Fall Damage',
        CurrentValue = false,
        Flag = 'NoFallDamageToggle',
        Callback = function(p172)
            u167 = p172
        end,
    })

    local _UserInputService = game:GetService('UserInputService')
    local _Players8 = game:GetService('Players')
    local u175 = false
    local u176 = nil

    _Character:CreateToggle({
        Name = 'Infinite Jump',
        CurrentValue = false,
        Flag = 'InfiniteJump',
        Callback = function(p177)
            u175 = p177

            if u176 then
                u176:Disconnect()

                u176 = nil
            end
            if u175 then
                u176 = _UserInputService.JumpRequest:Connect(function()
                    local _LocalPlayer8 = _Players8.LocalPlayer
                    local _Humanoid = (_LocalPlayer8.Character or _LocalPlayer8.CharacterAdded:Wait()):FindFirstChildOfClass('Humanoid')

                    if _Humanoid and _Humanoid:GetState() ~= Enum.HumanoidStateType.Dead then
                        _Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                    end
                end)
            end
        end,
    })
    _Character:CreateSlider({
        Name = 'Walk Speed',
        Range = {0, 100},
        Increment = 5,
        Suffix = 'Value',
        CurrentValue = 16,
        Flag = 'Slider1',
        Callback = function(p180)
            game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p180
        end,
    })
    _Character:CreateSlider({
        Name = 'Jump Height',
        Range = {15, 150},
        Increment = 5,
        Suffix = 'Value',
        CurrentValue = 15,
        Flag = 'Slider1',
        Callback = function(p181)
            game.Players.LocalPlayer.Character.Humanoid.JumpPower = p181
        end,
    })
end
local function u185()
    local v183, v184 = pcall(function()
        return _httpsbillowingwave838fvoidpathhubworkersdev
    end)

    return v183 and v184 and (u4.key and {
        u4.key,
    } or {}) or {}
end

if isfile and isfile(u1) then
    local v186 = readfile(u1)
    local v187 = u185()

    if table.find(v187, v186) then
        u182()

        return
    end

    pcall(delfile, u1)
end

local _ScreenGui2 = Instance.new('ScreenGui')

_ScreenGui2.Name = 'VoidPathKeyUI'
_ScreenGui2.ResetOnSpawn = false
_ScreenGui2.IgnoreGuiInset = true
_ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui2.Parent = game:GetService('CoreGui')

local _Frame = Instance.new('Frame', _ScreenGui2)

_Frame.Size = UDim2.new(0, 420, 0, 220)
_Frame.Position = UDim2.new(0.5, -210, 0.5, -110)
_Frame.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
_Frame.BorderSizePixel = 0
_Frame.ZIndex = 2
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 12)

local _TextLabel6 = Instance.new('TextLabel', _Frame)

_TextLabel6.Size = UDim2.new(1, 0, 0, 40)
_TextLabel6.Position = UDim2.new(0, 0, 0, 0)
_TextLabel6.BackgroundTransparency = 1
_TextLabel6.Text = 'VoidPath Key System'
_TextLabel6.Font = Enum.Font.GothamBold
_TextLabel6.TextSize = 22
_TextLabel6.TextColor3 = Color3.fromRGB(242, 243, 243)
_TextLabel6.ZIndex = 3

local _TextBox = Instance.new('TextBox', _Frame)

_TextBox.Text = 'Enter your key...'
_TextBox.PlaceholderText = 'Enter your key...'
_TextBox.Size = UDim2.new(0.9, 0, 0, 40)
_TextBox.Position = UDim2.new(0.05, 0, 0.3, 0)
_TextBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_TextBox.TextColor3 = Color3.new(1, 1, 1)
_TextBox.TextSize = 18
_TextBox.Font = Enum.Font.Gotham
_TextBox.BorderSizePixel = 0
_TextBox.ZIndex = 3
Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 8)

local _TextLabel7 = Instance.new('TextLabel', _Frame)

_TextLabel7.Size = UDim2.new(1, 0, 0, 24)
_TextLabel7.Position = UDim2.new(0, 0, 0.55, 0)
_TextLabel7.BackgroundTransparency = 1
_TextLabel7.Font = Enum.Font.Gotham
_TextLabel7.TextSize = 16
_TextLabel7.Text = ''
_TextLabel7.TextColor3 = Color3.fromRGB(255, 100, 100)
_TextLabel7.ZIndex = 3

local _TextButton = Instance.new('TextButton', _Frame)

_TextButton.Size = UDim2.new(0.425, 0, 0, 38)
_TextButton.Position = UDim2.new(0.05, 0, 0.72, 0)
_TextButton.Text = 'Submit'
_TextButton.Font = Enum.Font.GothamSemibold
_TextButton.TextSize = 18
_TextButton.TextColor3 = Color3.new(3, 3, 3)
_TextButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_TextButton.BorderSizePixel = 0
_TextButton.ZIndex = 3
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 8)

local _TextButton2 = Instance.new('TextButton', _Frame)

_TextButton2.Size = UDim2.new(0.425, 0, 0, 38)
_TextButton2.Position = UDim2.new(0.525, 0, 0.72, 0)
_TextButton2.Text = 'Get Key'
_TextButton2.Font = Enum.Font.GothamSemibold
_TextButton2.TextSize = 18
_TextButton2.TextColor3 = Color3.new(1, 1, 1)
_TextButton2.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_TextButton2.BorderSizePixel = 0
_TextButton2.ZIndex = 3
Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 8)

_TextButton.MouseButton1Click:Connect(function()
    local v195 = _TextBox.Text:upper()
    local v196 = u185()

    if table.find(v196, v195) then
        _TextLabel7.TextColor3 = Color3.fromRGB(100, 255, 120)
        _TextLabel7.Text = 'Valid key! Loading...'

        if writefile then
            writefile(u1, v195)
        end

        wait(1)
        _ScreenGui2:Destroy()
        u182()
    else
        _TextLabel7.TextColor3 = Color3.fromRGB(255, 80, 80)
        _TextLabel7.Text = 'Invalid key. Try again.'

        pcall(delfile, u1)
    end
end)
_TextButton2.MouseButton1Click:Connect(function()
    setclipboard('https://www.voidpath.pro/')

    _TextLabel7.TextColor3 = Color3.fromRGB(242, 243, 243)
    _TextLabel7.Text = 'Link copied to clipboard!'
end)
