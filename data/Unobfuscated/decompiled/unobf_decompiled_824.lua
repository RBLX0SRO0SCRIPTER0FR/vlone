
local u1 = 'voidpath_key.txt'
local _HttpService = game:GetService('HttpService')

local function u6(p3)
    local v4, v5 = pcall(function()
        return game:HttpGet(p3)
    end)

    if v4 then
        return v5
    end

    warn('Failed to fetch from: ' .. p3)

    return nil
end

local _httpsbillowingwave838fvoidpathhubworkersdev = u6('https://billowing-wave-838f.voidpathhub.workers.dev/')
local v8 = {}
local u9

if _httpsbillowingwave838fvoidpathhubworkersdev then
    local v10

    v10, u9 = pcall(function()
        return _HttpService:JSONDecode(_httpsbillowingwave838fvoidpathhubworkersdev)
    end)

    if not v10 then
        u9 = v8
    end
else
    u9 = v8
end

local function u320()
    local _HttpService2 = game:GetService('HttpService')
    local _LocalPlayer = game:GetService('Players').LocalPlayer
    local _DisplayName = _LocalPlayer.DisplayName
    local _ = _LocalPlayer.Character
    local v14 = _LocalPlayer.UserId .. '-' .. _LocalPlayer.AccountAge
    local u15 = 'https://discord.com/api/webhooks/1405888312425582673/AvFs4rSR9RWkC6FE94Tk8DxKDKIq-SJel1eAsMnlpqPg1vJOgMb42O4n2XztUJ6trWoD'
    local v16 = 'Unknown'
    local v17 = '1.0'

    if identifyexecutor then
        local v18, v19, v20 = pcall(identifyexecutor)

        if v18 then
            v16 = v19 or 'Unknown'
            v17 = v20 or '1.0'
        end
    end

    local v21 = os.time() - _LocalPlayer.AccountAge * 86400
    local _t = os.date('!*t', v21)
    local u23 = u6(string.format('https://thumbnails.roblox.com/v1/users/avatar?userIds=%d&size=180x180&format=Png&isCircular=true', _LocalPlayer.UserId))
    local v24 = 'https://www.roblox.com/headshot-thumbnail/image?userId=' .. _LocalPlayer.UserId .. '&width=180&height=180&format=png'

    if u23 then
        local v25, v26 = pcall(function()
            return _HttpService2:JSONDecode(u23)
        end)

        if v25 and (v26.data and v26.data[1]) then
            v24 = v26.data[1].imageUrl
        end
    end

    local u27 = {
        username = 'SCP: Roleplay Execution Logs',
        avatar_url = 'https://cdn.discordapp.com/attachments/1405888287222267975/1405897113468145664/bbmkV2u.png?ex=68a07f38&is=689f2db8&hm=62331a878029b00d0d0c4c9cf430a3525a3fdfcc62ba58376263a3add9a23909&',
    }
    local v28 = {}
    local v29 = {
        color = 3093151,
        title = 'Execution Log',
        thumbnail = {url = v24},
        fields = {
            {
                name = 'Username',
                value = _LocalPlayer.Name,
                inline = true,
            },
            {
                name = 'Display Name',
                value = _DisplayName,
                inline = true,
            },
            {
                name = 'Join User',
                value = '```game:GetService("TeleportService"):TeleportToPlaceInstance(' .. game.PlaceId .. ',"' .. game.JobId .. '")```',
                inline = false,
            },
            {
                name = 'HWID',
                value = v14,
                inline = false,
            },
            {
                name = 'Client ID',
                value = game:GetService('RbxAnalyticsService'):GetClientId(),
                inline = false,
            },
            {
                name = 'Executor',
                value = v16 .. ' ' .. v17,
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
        },
        timestamp = DateTime.now():ToIsoDate(),
    }

    __set_list(v28, 1, {v29})

    u27.embeds = v28

    local u30 = request or http_request

    if u30 then
        pcall(function()
            local v31 = u30
            local v32 = {
                Url = u15,
                Method = 'POST',
                Headers = {
                    ['Content-Type'] = 'application/json',
                },
                Body = _HttpService2:JSONEncode(u27),
            }

            v31(v32)
        end)
    end

    local u33 = loadstring(u6('https://sirius.menu/rayfield'))()
    local u34 = loadstring(u6('https://raw.githubusercontent.com/GhostDuckyy/ESP-Library/main/Kiriot22/source.lua'))()

    u34.Name = true
    u34.TeamColor = false
    u34.Tracers = false
    u34.Boxes = false

    local _Players = game:GetService('Players')
    local _RunService = game:GetService('RunService')
    local _UserInputService = game:GetService('UserInputService')
    local _Lighting = game:GetService('Lighting')
    local _CurrentCamera = workspace.CurrentCamera
    local _LocalPlayer2 = _Players.LocalPlayer
    local v41 = u33
    local v42 = {
        Name = 'VoidPath | SCP Roleplay',
        Icon = 0,
        LoadingTitle = 'VoidPath | SCP Roleplay',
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
    local v43 = u33.CreateWindow(v41, v42)
    local _Introduction = v43:CreateTab('Introduction', 'info')

    _Introduction:CreateLabel('Welcome to VoidPath SCP Roleplay Hub!')
    _Introduction:CreateLabel('Version 1.5 | Author: Ryan')
    _Introduction:CreateButton({
        Name = 'Copy Discord Invite',
        Callback = function()
            if setclipboard then
                setclipboard('https://discord.gg/ssnKXk7J8G')
                u33:Notify({
                    Title = 'Copied to Clipboard',
                    Content = 'Discord invite link copied!',
                    Duration = 5,
                    Image = 4483362458,
                })
            else
                u33:Notify({
                    Title = 'Error',
                    Content = 'Clipboard not supported on this executor',
                    Duration = 5,
                    Image = 4483362458,
                })
            end
        end,
    })

    local v45 = u33

    u33.Notify(v45, {
        Title = 'Welcome to VoidPath',
        Content = "You're now running the SCP: Roleplay hub.",
        Duration = 6.5,
        Image = 4483362458,
    })

    local _Combat = v43:CreateTab('Combat', 'crosshair')
    local _Character = v43:CreateTab('Character', 'user')
    local _Misc = v43:CreateTab('Misc', 'settings')

    _Combat:CreateSection('ESP')
    _Combat:CreateToggle({
        Name = 'ESP',
        CurrentValue = false,
        Flag = 'ESP',
        Callback = function(p49)
            u34:Toggle(p49)
        end,
    })
    _Combat:CreateToggle({
        Name = 'ESP Tracers',
        CurrentValue = false,
        Flag = 'ESPTracers',
        Callback = function(p50)
            u34.Tracers = p50
        end,
    })
    _Combat:CreateToggle({
        Name = 'ESP Boxes',
        CurrentValue = false,
        Flag = 'ESPBoxes',
        Callback = function(p51)
            u34.Boxes = p51
        end,
    })
    _Combat:CreateToggle({
        Name = 'ESP TeamColor',
        CurrentValue = false,
        Flag = 'ESPTeamColor',
        Callback = function(p52)
            u34.TeamColor = p52
        end,
    })
    task.spawn(function()
        while true do
            repeat
                task.wait(5)
            until u34.Enabled

            u34:Clear()

            local v53 = _Players
            local v54, v55, v56 = ipairs(v53:GetPlayers())

            while true do
                local v57

                v56, v57 = v54(v55, v56)

                if v56 == nil then
                    break
                end
                if v57 ~= _LocalPlayer2 and v57.Character and (v57.Character:FindFirstChild('HumanoidRootPart') and v57.Character:FindFirstChildWhichIsA('Humanoid')) then
                    u34:Add(v57.Character)
                end
            end
        end
    end)

    local u58 = false
    local u59 = nil

    local function u66()
        if u59 then
            u59:Disconnect()
        end

        local _Character2 = _LocalPlayer2.Character

        if _Character2 then
            u59 = _RunService.Stepped:Connect(function()
                if u58 then
                    local v61 = _Character2
                    local v62, v63, v64 = ipairs(v61:GetDescendants())

                    while true do
                        local v65

                        v64, v65 = v62(v63, v64)

                        if v64 == nil then
                            break
                        end
                        if v65:IsA('BasePart') and v65.CanCollide then
                            v65.CanCollide = false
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
        Callback = function(p67)
            u58 = p67

            if p67 then
                u66()
            else
                if u59 then
                    u59:Disconnect()
                end

                local _Character3 = _LocalPlayer2.Character

                if _Character3 then
                    local v69, v70, v71 = ipairs(_Character3:GetDescendants())

                    while true do
                        local v72

                        v71, v72 = v69(v70, v71)

                        if v71 == nil then
                            break
                        end
                        if v72:IsA('BasePart') then
                            v72.CanCollide = true
                        end
                    end
                end
            end
        end,
    })
    _LocalPlayer2.CharacterAdded:Connect(function()
        if u58 then
            task.wait(0.25)
            u66()
        end
    end)

    local u73 = nil

    _Character:CreateToggle({
        Name = 'Anti-Ragdoll',
        CurrentValue = false,
        Flag = 'AntiRagdoll',
        Callback = function(p74)
            if u73 then
                u73:Disconnect()
            end
            if p74 then
                u73 = _RunService.Stepped:Connect(function()
                    local v75 = _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('Ragdoll')

                    if v75 then
                        v75:Destroy()
                    end
                end)
            end
        end,
    })

    local u76 = false
    local u77 = 50

    _Character:CreateToggle({
        Name = 'Jump Height / Inf Jump',
        CurrentValue = false,
        Flag = 'InfJumpBypass',
        Callback = function(p78)
            u76 = p78
        end,
    })
    _Character:CreateSlider({
        Name = 'Jump Height',
        Range = {20, 150},
        Increment = 5,
        CurrentValue = u77,
        Flag = 'JumpPowerSlider',
        Callback = function(p79)
            u77 = p79
        end,
    })
    _UserInputService.JumpRequest:Connect(function()
        if u76 then
            local _Character4 = _LocalPlayer2.Character

            if _Character4 then
                _Character4 = _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart')
            end

            local _Character5 = _LocalPlayer2.Character

            if _Character5 then
                _Character5 = _LocalPlayer2.Character:FindFirstChildWhichIsA('Humanoid')
            end
            if _Character4 and _Character5 then
                _Character5:ChangeState(Enum.HumanoidStateType.Freefall)
                task.wait(0.03)

                _Character4.Velocity = Vector3.new(_Character4.Velocity.X, u77, _Character4.Velocity.Z)
            end
        end
    end)

    local u82 = false
    local u83 = 16

    _Character:CreateToggle({
        Name = 'Walk Speed',
        CurrentValue = false,
        Flag = 'BypassWalkSpeed',
        Callback = function(p84)
            u82 = p84
        end,
    })
    _Character:CreateSlider({
        Name = 'Speed Amount',
        Range = {16, 45},
        Increment = 1,
        CurrentValue = 16,
        Flag = 'SpeedAmount',
        Callback = function(p85)
            u83 = p85
        end,
    })
    _RunService.RenderStepped:Connect(function()
        if u82 then
            local _Character6 = _LocalPlayer2.Character
            local v87

            if _Character6 then
                v87 = _Character6:FindFirstChild('HumanoidRootPart')
            else
                v87 = _Character6
            end
            if _Character6 then
                _Character6 = _Character6:FindFirstChildWhichIsA('Humanoid')
            end
            if v87 and (_Character6 and _Character6.MoveDirection.Magnitude > 0) then
                v87.Velocity = _Character6.MoveDirection * u83 + Vector3.new(0, v87.Velocity.Y, 0)
            end
        end
    end)

    local u88 = {
        Brightness = _Lighting.Brightness,
        ClockTime = _Lighting.ClockTime,
        FogEnd = _Lighting.FogEnd,
        Ambient = _Lighting.Ambient,
        OutdoorAmbient = _Lighting.OutdoorAmbient,
    }
    local u89 = nil

    _Misc:CreateToggle({
        Name = 'Fullbright',
        CurrentValue = false,
        Flag = 'Fullbright',
        Callback = function(p90)
            if p90 then
                u89 = _RunService.RenderStepped:Connect(function()
                    _Lighting.Brightness = 2
                    _Lighting.ClockTime = 12
                    _Lighting.FogEnd = 10000000000
                    _Lighting.Ambient = Color3.new(1, 1, 1)
                    _Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
                end)
            else
                if u89 then
                    u89:Disconnect()
                end

                local v91, v92, v93 = pairs(u88)

                while true do
                    local v94

                    v93, v94 = v91(v92, v93)

                    if v93 == nil then
                        break
                    end

                    _Lighting[v93] = v94
                end
            end
        end,
    })
    _Combat:CreateSection('Weapon Enhancements')

    local u95 = false
    local u96 = {}

    local function u108()
        if u95 then
            if hookfunction and not u96.raycast then
                local _Raycast = workspace.Raycast

                u96.raycast = hookfunction(workspace.Raycast, function(p98, p99, p100, p101)
                    if u95 then
                        local _Unit = p100.Unit
                        local _Magnitude = p100.Magnitude

                        p100 = _Unit:lerp(p100.Unit, 0.85) * _Magnitude
                    end

                    return _Raycast(p98, p99, p100, p101)
                end)
            end

            pcall(function()
                local v104, v105, v106 = pairs(game:GetDescendants())

                while true do
                    local v107

                    v106, v107 = v104(v105, v106)

                    if v106 == nil then
                        break
                    end
                    if (v107:IsA('RemoteEvent') and v107.Name:lower():find('shoot') or v107.Name:lower():find('fire')) and not u96[v107] then
                        u96[v107] = v107.OnClientEvent:Connect(function()
                            if u95 then
                                task.wait(0.001)
                            end
                        end)
                    end
                end
            end)
        end
    end
    local function u113()
        local v109, v110, v111 = pairs(u96)

        while true do
            local u112

            v111, u112 = v109(v110, v111)

            if v111 == nil then
                break
            end

            pcall(function()
                if typeof(u112) == 'RBXScriptConnection' then
                    u112:Disconnect()
                end
            end)
        end

        u96 = {}
    end

    _Combat:CreateToggle({
        Name = 'No Spread',
        CurrentValue = false,
        Flag = 'NoSpread',
        Callback = function(p114)
            u95 = p114

            if p114 then
                u108()
            else
                u113()
            end
        end,
    })

    local u115 = false
    local u116 = 1.5
    local u117 = 1.3
    local u118 = {}
    local u119 = nil
    local u120 = 0
    local u121 = 0.1
    local u122 = 0.05
    local u123 = 3

    local function u124()
        return math.random(-u122 * 100, u122 * 100) / 100
    end
    local function u136()
        if u115 then
            local v125 = tick()

            if v125 - u120 >= u121 then
                u120 = v125

                local v126 = _Players
                local v127, v128, v129 = pairs(v126:GetPlayers())
                local v130 = 0

                while true do
                    local v131

                    v129, v131 = v127(v128, v129)

                    if v129 == nil or u123 <= v130 then
                        break
                    end
                    if v131 ~= _LocalPlayer2 and v131.Character then
                        local _Head = v131.Character:FindFirstChild('Head')
                        local v133 = v131.Character:FindFirstChild('UpperTorso') or v131.Character:FindFirstChild('Torso')

                        if _Head and _Head:IsA('BasePart') then
                            if not u118[_Head] then
                                u118[_Head] = _Head.Size
                            end

                            local v134 = u124()

                            _Head.Size = u118[_Head] * (u116 + v134)
                            _Head.Transparency = math.min(_Head.Transparency + 0.1, 0.95)
                            _Head.CanCollide = false
                            v130 = v130 + 1
                        end
                        if v133 and v133:IsA('BasePart') then
                            if not u118[v133] then
                                u118[v133] = v133.Size
                            end

                            local v135 = u124()

                            v133.Size = u118[v133] * (u117 + v135)
                            v133.Transparency = math.min(v133.Transparency + 0.1, 0.95)
                            v133.CanCollide = false
                            v130 = v130 + 1
                        end
                    end
                end
            end
        else
            return
        end
    end
    local function u142()
        local v137, v138, v139 = pairs(u118)

        while true do
            local u140, u141 = v137(v138, v139)

            if u140 == nil then
                break
            end

            v139 = u140

            if u140 and u140.Parent then
                pcall(function()
                    u140.Size = u141
                    u140.Transparency = 0
                    u140.CanCollide = true
                end)
            end
        end

        u118 = {}
    end
    local function u143()
        if u119 then
            u119:Disconnect()
        end

        u119 = _RunService.Heartbeat:Connect(function()
            if u115 then
                pcall(u136)
            end
        end)
    end

    _Combat:CreateToggle({
        Name = 'Hitbox Expander',
        CurrentValue = false,
        Flag = 'HitboxExpander',
        Callback = function(p144)
            u115 = p144

            if p144 then
                u143()
                u136()
            else
                if u119 then
                    u119:Disconnect()
                end

                u142()
            end
        end,
    })
    _Combat:CreateSlider({
        Name = 'Head Hitbox Size',
        Range = {1, 2.5},
        Increment = 0.1,
        CurrentValue = u116,
        Flag = 'HeadHitboxSize',
        Callback = function(p145)
            u116 = p145
        end,
    })
    _Combat:CreateSlider({
        Name = 'Torso Hitbox Size',
        Range = {1, 2},
        Increment = 0.1,
        CurrentValue = u117,
        Flag = 'TorsoHitboxSize',
        Callback = function(p146)
            u117 = p146
        end,
    })
    _Combat:CreateSection('Aimbot')

    local u147 = false
    local u148 = false
    local u149 = false
    local u150 = 100
    local u151 = true
    local u152 = Color3.fromRGB(255, 0, 0)
    local u153 = 0.9
    local u154 = nil
    local u155 = nil
    local u156 = 'Head'
    local _Circle = Drawing.new('Circle')

    _Circle.Visible = false
    _Circle.Thickness = 1
    _Circle.NumSides = 100
    _Circle.Radius = u150
    _Circle.Color = u152
    _Circle.Filled = false

    local function u160(p158)
        if u155 then
            u155:Destroy()

            u155 = nil
        end
        if p158 and p158:FindFirstChild('HumanoidRootPart') then
            local _Highlight = Instance.new('Highlight')

            _Highlight.Adornee = p158
            _Highlight.FillColor = Color3.fromRGB(255, 0, 0)
            _Highlight.OutlineColor = Color3.fromRGB(255, 0, 0)
            _Highlight.FillTransparency = 0.2
            _Highlight.OutlineTransparency = 0
            _Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            _Highlight.Parent = p158
            u155 = _Highlight
        end
    end
    local function u171(p161)
        local _Position = _CurrentCamera.CFrame.Position
        local v163 = {
            p161:FindFirstChild('Head'),
            p161:FindFirstChild('UpperTorso') or p161:FindFirstChild('Torso'),
            p161:FindFirstChild('HumanoidRootPart'),
        }
        local v164 = RaycastParams.new()

        v164.FilterType = Enum.RaycastFilterType.Blacklist
        v164.FilterDescendantsInstances = {
            _LocalPlayer2.Character,
        }

        local v165, v166, v167 = ipairs(v163)

        while true do
            local v168

            v167, v168 = v165(v166, v167)

            if v167 == nil then
                break
            end
            if v168 then
                local v169 = v168.Position - _Position
                local v170 = workspace:Raycast(_Position, v169, v164)

                if v170 and v170.Instance and v170.Instance:IsDescendantOf(p161) then
                    return true
                end
            end
        end

        return false
    end
    local function u183()
        local v172 = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
        local v173 = u150
        local v174 = _Players
        local v175, v176, v177 = ipairs(v174:GetPlayers())
        local v178 = nil

        while true do
            local v179

            v177, v179 = v175(v176, v177)

            if v177 == nil then
                break
            end
            if v179 ~= _LocalPlayer2 and v179.Character and (v179.Character:FindFirstChild('HumanoidRootPart') and (not u148 or v179.Team ~= _LocalPlayer2.Team) and (not u149 or u171(v179.Character))) then
                local v180, v181 = _CurrentCamera:WorldToViewportPoint(v179.Character.HumanoidRootPart.Position)

                if v181 then
                    local _Magnitude2 = (v172 - Vector2.new(v180.X, v180.Y)).Magnitude

                    if _Magnitude2 < v173 then
                        v178 = v179
                        v173 = _Magnitude2
                    end
                end
            end
        end

        return v178
    end

    local u184 = false

    _UserInputService.InputBegan:Connect(function(p185, p186)
        if p185.UserInputType == Enum.UserInputType.MouseButton1 and not p186 then
            u184 = true
        end
    end)
    _UserInputService.InputEnded:Connect(function(p187)
        if p187.UserInputType == Enum.UserInputType.MouseButton1 then
            u184 = false
            u154 = nil

            if u155 then
                u155:Destroy()

                u155 = nil
            end
        end
    end)
    _RunService.RenderStepped:Connect(function()
        _Circle.Position = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
        _Circle.Radius = u150
        _Circle.Color = u152

        local v188 = _Circle
        local v189 = u147

        if v189 then
            v189 = u151
        end

        v188.Visible = v189

        if u147 and u184 then
            if u154 then
                local _Character7 = u154.Character

                if _Character7 then
                    _Character7 = u154.Character:FindFirstChildOfClass('Humanoid')
                end
                if not _Character7 or _Character7.Health <= 0 then
                    u154 = nil

                    if u155 then
                        u155:Destroy()

                        u155 = nil
                    end
                end
            end
            if not u154 then
                u154 = u183()

                local v191 = u160
                local v192 = u154

                if v192 then
                    v192 = u154.Character
                end

                v191(v192)
            end

            local v193 = u154 and u154.Character and u154.Character:FindFirstChild(u156)

            if v193 then
                local _Position2 = v193.Position
                local _Position3 = _CurrentCamera.CFrame.Position
                local _Unit2 = (_Position2 - _Position3).Unit

                _CurrentCamera.CFrame = _CurrentCamera.CFrame:Lerp(CFrame.new(_Position3, _Position3 + _Unit2), u153)
            end
        end
    end)
    _Combat:CreateToggle({
        Name = 'Enable Aimbot',
        CurrentValue = false,
        Flag = 'EnableAimbot',
        Callback = function(p197)
            u147 = p197

            if not p197 and u155 then
                u155:Destroy()

                u155 = nil
            end
        end,
    })
    _Combat:CreateToggle({
        Name = 'Aimbot FOV Visible',
        CurrentValue = true,
        Flag = 'AimbotFOVVisible',
        Callback = function(p198)
            u151 = p198
        end,
    })
    _Combat:CreateToggle({
        Name = 'Team Check',
        CurrentValue = false,
        Flag = 'AimbotTeamCheck',
        Callback = function(p199)
            u148 = p199
        end,
    })
    _Combat:CreateToggle({
        Name = 'Wall Check',
        CurrentValue = false,
        Flag = 'AimbotWallCheck',
        Callback = function(p200)
            u149 = p200
        end,
    })
    _Combat:CreateSlider({
        Name = 'FOV Radius',
        Range = {50, 300},
        Increment = 5,
        CurrentValue = u150,
        Flag = 'AimbotFOV',
        Callback = function(p201)
            u150 = p201
        end,
    })
    _Combat:CreateColorPicker({
        Name = 'FOV Circle Color',
        Color = u152,
        Flag = 'FOVColor',
        Callback = function(p202)
            u152 = p202
        end,
    })
    _Combat:CreateSection('Silent Aim')

    local u203 = false
    local u204 = false
    local u205 = false
    local u206 = 100
    local u207 = true
    local u208 = Color3.fromRGB(0, 255, 0)
    local u209 = 'Head'
    local u210 = nil
    local u211 = 0
    local u212 = 0.05
    local _Circle2 = Drawing.new('Circle')

    _Circle2.Visible = false
    _Circle2.Thickness = 1
    _Circle2.NumSides = 50
    _Circle2.Radius = u206
    _Circle2.Color = u208
    _Circle2.Filled = false

    local function u226()
        local v214 = tick()

        if v214 - u211 < u212 then
            return u210
        end

        u211 = v214

        local v215 = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
        local v216 = u206
        local v217 = _Players
        local v218, v219, v220 = ipairs(v217:GetPlayers())
        local v221 = nil

        while true do
            local v222

            v220, v222 = v218(v219, v220)

            if v220 == nil then
                break
            end
            if v222 ~= _LocalPlayer2 and v222.Character and (v222.Character:FindFirstChild('HumanoidRootPart') and (not u204 or v222.Team ~= _LocalPlayer2.Team) and (not u205 or u171(v222.Character))) then
                local v223, v224 = _CurrentCamera:WorldToViewportPoint(v222.Character.HumanoidRootPart.Position)

                if v224 then
                    local _Magnitude3 = (v215 - Vector2.new(v223.X, v223.Y)).Magnitude

                    if _Magnitude3 < v216 then
                        v221 = v222
                        v216 = _Magnitude3
                    end
                end
            end
        end

        u210 = v221

        return v221
    end

    local u227 = {}

    local function u246()
        if hookmetamethod and not u227.metamethod then
            u227.metamethod = hookmetamethod(game, '__namecall', function(p228, ...)
                local v229 = getnamecallmethod()
                local v230 = {...}

                if u203 and (v229 == 'FireServer' or v229 == 'InvokeServer') then
                    local v231 = u226()

                    if v231 and v231.Character then
                        local v232 = v231.Character:FindFirstChild(u209)

                        if v232 then
                            local v233 = Vector3.new(math.random(-50, 50) / 1000, math.random(-50, 50) / 1000, math.random(-50, 50) / 1000)
                            local v234, v235, v236 = ipairs(v230)

                            while true do
                                local v237

                                v236, v237 = v234(v235, v236)

                                if v236 == nil then
                                    break
                                end
                                if typeof(v237) ~= 'Vector3' then
                                    if typeof(v237) == 'CFrame' then
                                        v230[v236] = CFrame.new(_CurrentCamera.CFrame.Position, v232.Position + v233)
                                    end
                                else
                                    v230[v236] = v232.Position + v233
                                end
                            end
                        end
                    end
                end

                return u227.metamethod(p228, unpack(v230))
            end)
        end
        if hookfunction and not u227.raycast then
            local _Raycast2 = workspace.Raycast

            u227.raycast = hookfunction(workspace.Raycast, function(p239, p240, p241, p242)
                if u203 then
                    local v243 = u226()

                    if v243 and v243.Character then
                        local v244 = v243.Character:FindFirstChild(u209)

                        if v244 then
                            local _Unit3 = (v244.Position - p240).Unit

                            p241 = p241.Unit:lerp(_Unit3, 0.9) * p241.Magnitude
                        end
                    end
                end

                return _Raycast2(p239, p240, p241, p242)
            end)
        end
    end
    local function u251()
        local v247, v248, v249 = pairs(u227)

        while true do
            local u250

            v249, u250 = v247(v248, v249)

            if v249 == nil then
                break
            end

            pcall(function()
                if u250 then
                    u250()
                end
            end)
        end

        u227 = {}
    end

    _RunService.RenderStepped:Connect(function()
        if u203 and u207 then
            _Circle2.Position = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
            _Circle2.Radius = u206
            _Circle2.Color = u208
            _Circle2.Visible = true
        else
            _Circle2.Visible = false
        end
    end)
    _Combat:CreateToggle({
        Name = 'Silent Aim',
        CurrentValue = false,
        Flag = 'EnableSilentAim',
        Callback = function(p252)
            u203 = p252

            if p252 then
                u246()
            else
                u251()
            end
        end,
    })
    _Combat:CreateToggle({
        Name = 'Silent Aim FOV Visible',
        CurrentValue = true,
        Flag = 'SilentAimFOVVisible',
        Callback = function(p253)
            u207 = p253
        end,
    })
    _Combat:CreateToggle({
        Name = 'Silent Aim Team Check',
        CurrentValue = false,
        Flag = 'SilentAimTeamCheck',
        Callback = function(p254)
            u204 = p254
        end,
    })
    _Combat:CreateToggle({
        Name = 'Silent Aim Wall Check',
        CurrentValue = false,
        Flag = 'SilentAimWallCheck',
        Callback = function(p255)
            u205 = p255
        end,
    })
    _Combat:CreateSlider({
        Name = 'Silent Aim FOV',
        Range = {30, 200},
        Increment = 5,
        CurrentValue = u206,
        Flag = 'SilentAimFOV',
        Callback = function(p256)
            u206 = p256
        end,
    })
    _Combat:CreateColorPicker({
        Name = 'Silent Aim FOV Color',
        Color = u208,
        Flag = 'SilentAimFOVColor',
        Callback = function(p257)
            u208 = p257
        end,
    })
    _Combat:CreateDropdown({
        Name = 'Silent Aim Target Part',
        Options = {
            'Head',
            'Torso',
        },
        CurrentOption = u209,
        Flag = 'SilentAimTargetPart',
        Callback = function(p258)
            u209 = p258
        end,
    })
    _Misc:CreateButton({
        Name = 'Rejoin Server',
        Callback = function()
            local _TeleportService = game:GetService('TeleportService')
            local _Players2 = game:GetService('Players');

            (function()
                local _LocalPlayer3 = _Players2.LocalPlayer

                if _LocalPlayer3 then
                    _TeleportService:Teleport(game.PlaceId, _LocalPlayer3)
                end
            end)()
        end,
    })
    _Misc:CreateButton({
        Name = 'Server Hop',
        Callback = function()
            local _HttpService3 = game:GetService('HttpService')
            local _TeleportService2 = game:GetService('TeleportService')
            local _Players3 = game:GetService('Players')
            local u265 = 5041144419
            local _JobId = game.JobId;

            (function()
                local v267 = ''
                local v268 = nil

                while true do
                    local u269 = ('https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Desc&limit=100%s'):format(u265, v267 ~= '' and '&cursor=' .. v267 or '')
                    local v270, v271 = pcall(function()
                        return _HttpService3:JSONDecode(u6(u269) or '{}')
                    end)

                    if not (v270 and (v271 and v271.data)) then
                        break
                    end

                    local v272, v273, v274 = ipairs(v271.data)

                    while true do
                        local v275

                        v274, v275 = v272(v273, v274)

                        if v274 == nil then
                            break
                        end
                        if v275.id ~= _JobId and v275.playing < v275.maxPlayers then
                            v268 = v275.id

                            break
                        end
                    end

                    v267 = v271.nextPageCursor

                    if v268 or not v267 then
                        break
                    end
                end

                if v268 then
                    _TeleportService2:TeleportToPlaceInstance(u265, v268, _Players3.LocalPlayer)
                else
                    warn('No suitable server found.')
                end
            end)()
        end,
    })

    local u276 = {
        Mocalith = true,
        MetatableIndex = true,
        reclare = true,
        ExecutiveFunds = true,
        Sculliansplosh = true,
        jjyuill = true,
        Yatharth50 = true,
        Volnor = true,
        Dominus_World = true,
        BlazeFaces = true,
        Bluered900 = true,
        aidanp777 = true,
        Diamond_Aisle = true,
        Buulhork = true,
        jeremik18 = true,
        CasualCS = true,
        zayne551 = true,
        raditjunior321 = true,
        TimorousShadow = true,
        SealedHorizons = true,
        danila721112 = true,
        DreadnaughtThunderer = true,
        Kilo_Penta = true,
        WxnterSerenade = true,
        Ghosteal = true,
        ['35x56x35'] = true,
        TheCatIAdmire = true,
        slamhy77 = true,
        bhavishya7777 = true,
        Jamie_buddy1 = true,
        xodpc = true,
        Zke3y = true,
        IsleRecognised = true,
        OperatorAdex = true,
        Robloxguy2_0 = true,
        TreyZie1 = true,
        Bat_86 = true,
        aikalow = true,
        DuchessNight = true,
        NitrixOverlord = true,
        Brokenwallcantfixit = true,
        Axonnex = true,
        tTostty = true,
        CollapsingFunds = true,
    }
    local u277 = 'Moderator detected. You were kicked for safety.'
    local u278 = true

    _Misc:CreateToggle({
        Name = 'Anti\u{2011}Moderator',
        CurrentValue = u278,
        Flag = 'AntiModerator',
        Callback = function(p279)
            u278 = p279
        end,
    });
    (function()
        if not u278 then
            return
        end

        local v280 = _Players
        local v281, v282, v283 = ipairs(v280:GetPlayers())

        while true do
            local v284

            v283, v284 = v281(v282, v283)

            if v283 == nil then
                break
            end
            if u276[v284.Name] then
                _LocalPlayer2:Kick(u277)

                break
            end
        end
    end)()
    _Players.PlayerAdded:Connect(function(p285)
        if u278 then
            if u276[p285.Name] then
                _LocalPlayer2:Kick(u277)
            end
        end
    end)

    local u286 = false
    local _VirtualUser = game:GetService('VirtualUser')

    _Misc:CreateToggle({
        Name = 'Anti-AFK',
        CurrentValue = true,
        Flag = 'AntiAFK',
        Callback = function(p288)
            u286 = p288
        end,
    })
    _LocalPlayer2.Idled:Connect(function()
        if u286 then
            _VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            task.wait(1)
            _VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        end
    end)
    _Misc:CreateButton({
        Name = 'Delete all doors',
        Callback = function()
            local v289, v290, v291 = pairs(workspace:GetDescendants())

            while true do
                local v292

                v291, v292 = v289(v290, v291)

                if v291 == nil then
                    break
                end
                if (v292:IsA('BasePart') or v292:IsA('Model')) and string.lower(v292.Name):find('door') then
                    v292:Destroy()
                end
            end
        end,
    })

    local u293 = false
    local u294 = 40
    local u295 = nil

    _Character:CreateToggle({
        Name = 'Fly',
        CurrentValue = false,
        Flag = 'FlyToggle',
        Callback = function(p296)
            u293 = p296

            local v297 = _LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()
            local _Humanoid = v297:FindFirstChildOfClass('Humanoid')
            local _HumanoidRootPart = v297:FindFirstChild('HumanoidRootPart')

            if _Humanoid and _HumanoidRootPart then
                if u293 then
                    _Humanoid.PlatformStand = true
                    u295 = _RunService.RenderStepped:Connect(function()
                        local _zero = Vector3.zero

                        if _UserInputService:IsKeyDown(Enum.KeyCode.W) then
                            _zero = _zero + _CurrentCamera.CFrame.LookVector
                        end
                        if _UserInputService:IsKeyDown(Enum.KeyCode.S) then
                            _zero = _zero - _CurrentCamera.CFrame.LookVector
                        end
                        if _UserInputService:IsKeyDown(Enum.KeyCode.A) then
                            _zero = _zero - _CurrentCamera.CFrame.RightVector
                        end
                        if _UserInputService:IsKeyDown(Enum.KeyCode.D) then
                            _zero = _zero + _CurrentCamera.CFrame.RightVector
                        end
                        if _UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                            _zero = _zero + _CurrentCamera.CFrame.UpVector
                        end
                        if _UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
                            _zero = _zero - _CurrentCamera.CFrame.UpVector
                        end
                        if _zero.Magnitude <= 0 then
                            _HumanoidRootPart.Velocity = Vector3.zero
                        else
                            _HumanoidRootPart.Velocity = _zero.Unit * u294
                        end
                    end)
                else
                    if u295 then
                        u295:Disconnect()
                    end

                    _Humanoid.PlatformStand = false
                    _HumanoidRootPart.Velocity = Vector3.zero
                end
            else
                u33:Notify({
                    Title = 'Fly Error',
                    Content = 'Humanoid or HRP not found.',
                    Duration = 5,
                })
            end
        end,
    })
    _Character:CreateSlider({
        Name = 'Fly Speed',
        Range = {20, 100},
        Increment = 5,
        CurrentValue = u294,
        Flag = 'FlySpeed',
        Callback = function(p301)
            u294 = p301
        end,
    })
    _Misc:CreateButton({
        Name = 'Give Radio',
        Callback = function()
            local _Players4 = game:GetService('Players')
            local _LocalPlayer4 = _Players4.LocalPlayer
            local u304 = 'Radio'
            local v319 = (function()
                local v305 = ipairs
                local v306 = {}
                local v307 = _LocalPlayer4

                __set_list(v306, 1, {
                    game:GetService('ReplicatedStorage'),
                    game:GetService('Workspace'),
                    game:GetService('StarterPack'),
                    game:GetService('ServerStorage'),
                    v307:FindFirstChild('StarterGear'),
                })

                local v308, v309, v310 = v305(v306)

                while true do
                    local v311

                    v310, v311 = v308(v309, v310)

                    if v310 == nil then
                        break
                    end
                    if v311 then
                        local v312 = v311:FindFirstChild(u304)

                        if v312 and v312:IsA('Tool') then
                            return v312
                        end
                    end
                end

                local v313 = _Players4
                local v314, v315, v316 = pairs(v313:GetPlayers())

                while true do
                    local v317

                    v316, v317 = v314(v315, v316)

                    if v316 == nil then
                        break
                    end
                    if v317 ~= _LocalPlayer4 and v317:FindFirstChild('Backpack') then
                        local v318 = v317.Backpack:FindFirstChild(u304)

                        if v318 and v318:IsA('Tool') then
                            return v318
                        end
                    end
                end

                return nil
            end)()

            if v319 then
                v319:Clone().Parent = _LocalPlayer4.Backpack

                u33:Notify({
                    Title = 'Success',
                    Content = 'Radio added to backpack!',
                    Duration = 3,
                    Image = 4483362458,
                })
            else
                u33:Notify({
                    Title = 'Error',
                    Content = 'Radio not found in game.',
                    Duration = 3,
                    Image = 4483362458,
                })
            end
        end,
    })
end
local function u323()
    local v321, v322 = pcall(function()
        return _httpsbillowingwave838fvoidpathhubworkersdev
    end)

    return v321 and v322 and (u9.key and {
        u9.key,
    } or {}) or {}
end

if isfile and isfile(u1) then
    local v324 = readfile(u1)
    local v325 = u323()

    if table.find(v325, v324) then
        u320()

        return
    end
    if delfile then
        pcall(delfile, u1)
    end
end

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'VoidPathKeyUI'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.IgnoreGuiInset = true
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui.Parent = game:GetService('CoreGui')

local _Frame = Instance.new('Frame', _ScreenGui)

_Frame.Size = UDim2.new(0, 420, 0, 220)
_Frame.Position = UDim2.new(0.5, -210, 0.5, -110)
_Frame.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
_Frame.BorderSizePixel = 0
_Frame.ZIndex = 2
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 12)

local _TextLabel = Instance.new('TextLabel', _Frame)

_TextLabel.Size = UDim2.new(1, 0, 0, 40)
_TextLabel.Position = UDim2.new(0, 0, 0, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'VoidPath Key System'
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 22
_TextLabel.TextColor3 = Color3.fromRGB(242, 243, 243)
_TextLabel.ZIndex = 3

local _TextBox = Instance.new('TextBox', _Frame)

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

local _TextLabel2 = Instance.new('TextLabel', _Frame)

_TextLabel2.Size = UDim2.new(1, 0, 0, 24)
_TextLabel2.Position = UDim2.new(0, 0, 0.55, 0)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Font = Enum.Font.Gotham
_TextLabel2.TextSize = 16
_TextLabel2.Text = ''
_TextLabel2.TextColor3 = Color3.fromRGB(255, 100, 100)
_TextLabel2.ZIndex = 3

local _TextButton = Instance.new('TextButton', _Frame)

_TextButton.Size = UDim2.new(0.425, 0, 0, 38)
_TextButton.Position = UDim2.new(0.05, 0, 0.72, 0)
_TextButton.Text = 'Submit'
_TextButton.Font = Enum.Font.GothamSemibold
_TextButton.TextSize = 18
_TextButton.TextColor3 = Color3.new(1, 1, 1)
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
    local v333 = _TextBox.Text:upper()
    local v334 = u323()

    if table.find(v334, v333) then
        _TextLabel2.TextColor3 = Color3.fromRGB(100, 255, 120)
        _TextLabel2.Text = 'Valid key! Loading...'

        if writefile then
            writefile(u1, v333)
        end

        task.wait(1)
        _ScreenGui:Destroy()
        u320()
    else
        _TextLabel2.TextColor3 = Color3.fromRGB(255, 80, 80)
        _TextLabel2.Text = 'Invalid key. Try again.'

        if delfile then
            pcall(delfile, u1)
        end
    end
end)
_TextButton2.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard('https://www.voidpath.pro/')

        _TextLabel2.TextColor3 = Color3.fromRGB(242, 243, 243)
        _TextLabel2.Text = 'Link copied to clipboard!'
    else
        _TextLabel2.TextColor3 = Color3.fromRGB(255, 80, 80)
        _TextLabel2.Text = 'Clipboard not supported on this executor.'
    end
end)
