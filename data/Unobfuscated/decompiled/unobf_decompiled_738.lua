
if not LPH_OBFUSCATED then
    function LPH_NO_VIRTUALIZE(...)
        return ...
    end
    function LPH_JIT_MAX(...)
        return ...
    end
    function LPH_JIT_ULTRA(...)
        return ...
    end
end

LPH_JIT_ULTRA(function()
    local v1 = nil

    if getgenv().phyx_target.GUIs['Big Gui'] ~= true then
        if getgenv().phyx_target.GUIs['Big Gui'] == false then
            v1 = UDim2.new(0, 75, 0, 35)
        end
    else
        v1 = UDim2.new(0, 100, 0, 50)
    end

    local u2 = true
    local _ = game:GetService('Workspace').CurrentCamera
    local u3 = nil
    local u4 = false

    game.Players.LocalPlayer:GetMouse()

    local _Part = Instance.new('Part', game.Workspace)
    local _RunService = game:GetService('RunService')
    local u7 = false
    local u8 = 0
    local v9 = Color3.fromRGB(30, 30, 30)
    local _HttpService = game:GetService('HttpService')
    local _Folder = Instance.new('Folder', game:GetService('Workspace'))
    local u12 = {}

    local function u20()
        if getgenv().phyx_target.GUIs['Save Position'] and isfile('phyx_by_pluh.txt') then
            local v13, v14 = pcall(function()
                return _HttpService:JSONDecode(readfile('phyx_by_pluh.txt'))
            end)

            if v13 and v14 then
                local v15, v16, v17 = pairs(v14)
                local v18 = {}

                while true do
                    local v19

                    v17, v19 = v15(v16, v17)

                    if v17 == nil then
                        break
                    end

                    v18[v17] = UDim2.new(0, v19.X, 0, v19.Y)
                end

                return v18
            end
        end

        return {}
    end
    local function u33(p21)
        local v22 = u20() or {}
        local v23, v24, v25 = pairs(v22)
        local v26 = {}

        while true do
            local v27

            v25, v27 = v23(v24, v25)

            if v25 == nil then
                break
            end

            v26[v25] = {
                X = v27.X.Offset,
                Y = v27.Y.Offset,
            }
        end

        local v28, v29, v30 = pairs(p21)

        while true do
            local v31

            v30, v31 = v28(v29, v30)

            if v30 == nil then
                break
            end

            v26[v30] = {
                X = v31.X.Offset,
                Y = v31.Y.Offset,
            }
        end

        local v32 = _HttpService

        writefile('phyx_by_pluh.txt', v32:JSONEncode(v26))
    end
    local function u39()
        if isfile('phyx_by_pluh.txt') then
            delfile('phyx_by_pluh.txt')
        end

        u33({})

        local v34, v35, v36 = pairs(u12)

        while true do
            local v37

            v36, v37 = v34(v35, v36)

            if v36 == nil then
                break
            end

            local v38 = UDim2.new(0, 10 + v37.Counter * 110, 0, 10)

            v37.Frame.Position = v38
        end

        print('GUI positions have been reset to defaults.')
    end
    local function v57(p40, p41, p42, p43, p44)
        local _ScreenGui = Instance.new('ScreenGui')

        _ScreenGui.Name = p40
        _ScreenGui.Parent = game.CoreGui

        local _Frame = Instance.new('Frame')

        _Frame.Size = p41
        _Frame.Position = u20()[p40] or UDim2.new(0, 10 + u8 * 110, 0, 10)
        _Frame.BackgroundColor3 = p42
        _Frame.Active = true
        _Frame.Draggable = true
        _Frame.Parent = _ScreenGui

        local _UIStroke = Instance.new('UIStroke')

        _UIStroke.Color = Color3.fromRGB(0, 0, 0)
        _UIStroke.Thickness = 2
        _UIStroke.Parent = _Frame

        local _UICorner = Instance.new('UICorner')

        _UICorner.CornerRadius = UDim.new(0, 10)
        _UICorner.Parent = _Frame

        local v49, v50, v51, v52

        if p41 ~= UDim2.new(0, 100, 0, 50) then
            v49 = p41.X.Offset - 10
            v50 = p41.Y.Offset - 10
            v51 = 5
            v52 = 5
        else
            v49 = 80
            v50 = 30
            v51 = (p41.X.Offset - v49) / 2
            v52 = (p41.Y.Offset - v50) / 2
        end

        local _TextButton = Instance.new('TextButton')

        _TextButton.Size = UDim2.new(0, v49, 0, v50)
        _TextButton.Position = UDim2.new(0, v51, 0, v52)
        _TextButton.Text = p43 or 'Button'
        _TextButton.Font = Enum.Font.Fantasy
        _TextButton.TextScaled = true
        _TextButton.TextWrapped = true
        _TextButton.TextColor3 = Color3.fromRGB(255, 215, 18)
        _TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        _TextButton.Parent = _Frame

        local _UIPadding = Instance.new('UIPadding')

        _UIPadding.PaddingTop = UDim.new(0, 2)
        _UIPadding.PaddingBottom = UDim.new(0, 2)
        _UIPadding.PaddingLeft = UDim.new(0, 2)
        _UIPadding.PaddingRight = UDim.new(0, 2)
        _UIPadding.Parent = _TextButton

        local _UICorner2 = Instance.new('UICorner')

        _UICorner2.CornerRadius = UDim.new(0, 10)
        _UICorner2.Parent = _TextButton

        _TextButton.MouseButton1Click:Connect(p44)
        _Frame:GetPropertyChangedSignal('Position'):Connect(function()
            local v56 = u20()

            v56[p40] = _Frame.Position

            u33(v56)
        end)

        u12[p40] = {
            Frame = _Frame,
            Counter = u8,
        }
        u8 = u8 + 1

        return _TextButton, _Frame
    end

    function play_sound(p58, p59)
        local _Sound = Instance.new('Sound')

        _Sound.SoundId = 'rbxassetid://' .. p58
        _Sound.Volume = p59
        _Sound.Parent = _Folder

        local v61 = _Sound

        _Sound.Play(v61)
        _Sound.Ended:Connect(function()
            _Sound:Destroy()
        end)
    end

    game.Players.LocalPlayer.Chatted:Connect(function(p62)
        if string.lower(p62) == '/e phyx.reset' then
            u39()
        end
    end)

    local v63 = protectgui or (syn and syn.protect_gui or function() end)
    local _ScreenGui2 = Instance.new('ScreenGui')
    local _TextService = game:GetService('TextService')
    local _CoreGui = game:GetService('CoreGui')

    v63(_ScreenGui2)

    _ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Global
    _ScreenGui2.Parent = _CoreGui

    local u85 = {
        Registry = {},
        RegistryMap = {},
        HudRegistry = {},
        FontColor = Color3.fromRGB(255, 255, 255),
        MainColor = Color3.fromRGB(28, 28, 28),
        BackgroundColor = Color3.fromRGB(20, 20, 20),
        AccentColor = Color3.fromRGB(240, 196, 7),
        OutlineColor = Color3.fromRGB(50, 50, 50),
        RiskColor = Color3.fromRGB(255, 50, 50),
        Black = Color3.new(0, 0, 0),
        Font = Enum.Font.Code,
        OpenedFrames = {},
        DependencyBoxes = {},
        Signals = {},
        ScreenGui = _ScreenGui2,
        GetTextBounds = function(_, p67, p68, p69, p70)
            local v71 = _TextService:GetTextSize(p67, p69, p68, p70 or Vector2.new(1920, 1080))

            return v71.X, v71.Y
        end,
        Create = function(_, p72, p73)
            if type(p72) == 'string' then
                p72 = Instance.new(p72)
            end

            local v74 = next
            local v75 = nil

            while true do
                local v76

                v75, v76 = v74(p73, v75)

                if v75 == nil then
                    break
                end

                p72[v75] = v76
            end

            return p72
        end,
        AddToRegistry = function(_, p77, p78, p79)
            local v80 = {
                Instance = p77,
                Properties = p78,
                Idx = #u85.Registry + 1,
            }

            table.insert(u85.Registry, v80)

            u85.RegistryMap[p77] = v80

            if p79 then
                table.insert(u85.HudRegistry, v80)
            end
        end,
        GetDarkerColor = function(_, p81)
            local v82, v83, v84 = Color3.toHSV(p81)

            return Color3.fromHSV(v82, v83, v84 / 1.5)
        end,
    }
    local v86 = u85

    u85.NotificationArea = u85.Create(v86, 'Frame', {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 40),
        Size = UDim2.new(0, 300, 0, 200),
        ZIndex = 100,
        Parent = _ScreenGui2,
    })

    local v87 = u85

    u85.Create(v87, 'UIListLayout', {
        Padding = UDim.new(0, 4),
        FillDirection = Enum.FillDirection.Vertical,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = u85.NotificationArea,
    })

    function u85.ApplyTextStroke(_, p88)
        p88.TextStrokeTransparency = 1

        u85:Create('UIStroke', {
            Color = Color3.new(0, 0, 0),
            Thickness = 1,
            LineJoinMode = Enum.LineJoinMode.Miter,
            Parent = p88,
        })
    end
    function u85.CreateLabel(_, p89, p90)
        local _TextLabel = u85:Create('TextLabel', {
            BackgroundTransparency = 1,
            Font = u85.Font,
            TextColor3 = u85.FontColor,
            TextSize = 16,
            TextStrokeTransparency = 0,
        })

        u85:ApplyTextStroke(_TextLabel)
        u85:AddToRegistry(_TextLabel, {
            TextColor3 = 'FontColor',
        }, p90)

        return u85:Create(_TextLabel, p89)
    end
    function u85.Notify(_, p92, p93)
        if getgenv().phyx_target.Main.Notification then
            local v94, v95 = u85:GetTextBounds(p92, u85.Font, 14)
            local u96 = v95 + 7
            local _Frame2 = u85:Create('Frame', {
                BorderColor3 = Color3.new(0, 0, 0),
                Position = UDim2.new(0, 100, 0, 10),
                Size = UDim2.new(0, 0, 0, u96),
                ClipsDescendants = true,
                ZIndex = 100,
                Parent = u85.NotificationArea,
            })
            local _Frame3 = u85:Create('Frame', {
                BackgroundColor3 = u85.MainColor,
                BorderColor3 = u85.OutlineColor,
                BorderMode = Enum.BorderMode.Inset,
                Size = UDim2.new(1, 0, 1, 0),
                ZIndex = 101,
                Parent = _Frame2,
            })

            u85:AddToRegistry(_Frame3, {
                BackgroundColor3 = 'MainColor',
                BorderColor3 = 'OutlineColor',
            }, true)

            local _Frame4 = u85:Create('Frame', {
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                Position = UDim2.new(0, 1, 0, 1),
                Size = UDim2.new(1, -2, 1, -2),
                ZIndex = 102,
                Parent = _Frame3,
            })
            local v100 = u85
            local _Create = v100.Create
            local v102 = {}
            local _new = ColorSequence.new
            local v104 = {}
            local v105 = u85

            __set_list(v104, 1, {
                ColorSequenceKeypoint.new(0, v105:GetDarkerColor(u85.MainColor)),
                ColorSequenceKeypoint.new(1, u85.MainColor),
            })

            v102.Color = _new(v104)
            v102.Rotation = -90
            v102.Parent = _Frame4

            u85:AddToRegistry(_Create(v100, 'UIGradient', v102), {
                Color = function()
                    local _new2 = ColorSequence.new
                    local v107 = {}
                    local v108 = u85

                    __set_list(v107, 1, {
                        ColorSequenceKeypoint.new(0, v108:GetDarkerColor(u85.MainColor)),
                        ColorSequenceKeypoint.new(1, u85.MainColor),
                    })

                    return _new2(v107)
                end,
            })
            u85:CreateLabel({
                Position = UDim2.new(0, 4, 0, 0),
                Size = UDim2.new(1, -4, 1, 0),
                Text = p92,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextSize = 14,
                ZIndex = 103,
                Parent = _Frame4,
            })
            u85:AddToRegistry(u85:Create('Frame', {
                BackgroundColor3 = u85.AccentColor,
                BorderSizePixel = 0,
                Position = UDim2.new(0, -1, 0, -1),
                Size = UDim2.new(0, 3, 1, 2),
                ZIndex = 104,
                Parent = _Frame2,
            }), {
                BackgroundColor3 = 'AccentColor',
            }, true)
            pcall(_Frame2.TweenSize, _Frame2, UDim2.new(0, v94 + 8 + 4, 0, u96), 'Out', 'Quad', 0.4, true)
            task.spawn(function()
                wait(p93 or 5)
                pcall(_Frame2.TweenSize, _Frame2, UDim2.new(0, 0, 0, u96), 'Out', 'Quad', 0.4, true)
                wait(0.4)
                _Frame2:Destroy()
            end)
        end
    end

    local u109 = 1428011334
    local u110 = 1079408535

    game.Players.PlayerAdded:Connect(function(p111)
        if p111.UserId == u109 and p111 ~= game.Players.LocalPlayer then
            u85:Notify('someone joined...', 5)
            wait(3)
            play_sound(u110, 1)
        end
    end)

    function makemarker(p112, p113, p114, p115, p116)
        local _BillboardGui = Instance.new('BillboardGui', p112)

        _BillboardGui.Name = 'PP'
        _BillboardGui.Adornee = p113
        _BillboardGui.Size = UDim2.new(p115, p116, p115, p116)
        _BillboardGui.AlwaysOnTop = getgenv().phyx_target.Main.Dot

        local _Frame5 = Instance.new('Frame', _BillboardGui)

        if getgenv().phyx_target.Main.Dot ~= true then
            _Frame5.Size = UDim2.new(0, 0, 0, 0)
        else
            _Frame5.Size = UDim2.new(1, 1, 1, 1)
        end
        if getgenv().phyx_target.Main.Dot ~= true then
            _Frame5.Transparency = 1
            _Frame5.BackgroundTransparency = 1
        else
            _Frame5.Transparency = 0
            _Frame5.BackgroundTransparency = 0
        end

        _Frame5.BackgroundColor3 = p114
        Instance.new('UICorner', _Frame5).CornerRadius = UDim.new(1, 1)

        local _UIStroke2 = Instance.new('UIStroke', _Frame5)

        _UIStroke2.Thickness = 1.4
        _UIStroke2.Color = Color3.new(0, 0, 0)
        _UIStroke2.Transparency = 0

        return _BillboardGui
    end

    local v120 = game.Players:GetPlayers()

    function noob(p121)
        repeat
            wait()
        until p121.Character

        local u122 = makemarker(guimain, p121.Character:WaitForChild('HumanoidRootPart'), Color3.fromRGB(9, 44, 99), 0.1, 1)

        u122.Name = p121.Name

        p121.CharacterAdded:Connect(function(p123)
            u122.Adornee = p123:WaitForChild('HumanoidRootPart')
        end)
        spawn(function()
            while wait() do
                local _ = p121.Character
            end
        end)
    end

    local u124 = u85

    for v125 = 1, #v120 do
        local v126 = v125

        if v120[v126] ~= game.Players.LocalPlayer then
            noob(v120[v126])
        end
    end

    game.Players.PlayerAdded:Connect(function(p127)
        noob(p127)
    end)
    spawn(function()
        _Part.Anchored = true
        _Part.CanCollide = false

        if getgenv().phyx_target.Main.Dot ~= true then
            _Part.Size = Vector3.new(0, 0, 0)
        else
            _Part.Size = Vector3.new(0, 0, 0)
        end

        _Part.Transparency = 1

        if getgenv().phyx_target.Main.Dot then
            makemarker(_Part, _Part, Color3.fromRGB(255, 215, 18), 0.4, 0)
        end
    end)

    local u128 = false
    local _Prediction = getgenv().phyx_target.Main.Prediction
    local _Horizontal = _Prediction.Horizontal
    local _Vertical = _Prediction.Vertical
    local u132 = getgenv().phyx_target.Main['Air Delay'][1] and getgenv().phyx_target.Main['Air Delay'].delay or 0

    _RunService.RenderStepped:Connect(function()
        local v133 = game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValueString()
        local v134 = string.split(v133, '(')
        local v135 = tonumber(v134[1])

        if getgenv().phyx_target.Main['Ping Based'] == vertical or getgenv().phyx_target.Main['Ping Based'] == all then
            _Vertical = tonumber(v135 / 1000)
            u132 = tonumber(v135 / 100000)
        end
        if getgenv().phyx_target.Main['Ping Based'] == horizontal or getgenv().phyx_target.Main['Ping Based'] == all then
            if v135 < 200 then
                _Horizontal = 0.2198343243234332
            elseif v135 < 170 then
                _Horizontal = 0.2165713
            elseif v135 < 160 then
                _Horizontal = 0.16242
            elseif v135 < 150 then
                _Horizontal = 0.158041
            elseif v135 < 140 then
                _Horizontal = 0.155313
            elseif v135 < 130 then
                _Horizontal = 0.152692
            elseif v135 < 120 then
                _Horizontal = 0.153017
            elseif v135 < 110 then
                _Horizontal = 0.15165
            elseif v135 < 100 then
                _Horizontal = 0.1483987
            elseif v135 < 80 then
                _Horizontal = 0.145134
            elseif v135 < 70 then
                _Horizontal = 0.143633
            elseif v135 < 65 then
                _Horizontal = 0.1374236
            elseif v135 < 50 then
                _Horizontal = 0.13644
            elseif v135 < 30 then
                _Horizontal = 0.12452476
            end
        end
    end)
    print('2')

    local v136, v137, v138 = pairs(getgc(true))

    while true do
        local v139, v140 = v136(v137, v138)

        if v139 == nil then
            break
        end

        v138 = v139

        if type(v140) == 'table' then
            setreadonly(v140, false)

            local v141 = rawget(v140, 'indexInstance')

            if type(v141) == 'table' and v141[1] == 'kick' then
                setreadonly(v141, false)
                rawset(v140, 'Table', {
                    'kick',
                    function()
                        coroutine.yield()
                    end,
                })
                u124:Notify('AntiCheat bypassed - pluh', 8)

                break
            end
        end
    end

    local u142 = nil

    if getgenv().phyx_target.GUIs['Auto Air'] then
        local _AutoAirGui, _ = v57('AutoAirGui', v1, v9, 'Air Off', function()
            if u142 then
                u128 = not u128

                if u128 then
                    u142.Text = 'Air - On'
                else
                    u142.Text = 'Air - Off'
                end
            else
                warn('Air button was not created properly.')
            end
        end)
        local _ = _AutoAirGui
    end

    local u144 = nil

    if getgenv().phyx_target.GUIs['Bullet Tp'] then
        local _BulletTP, _ = v57('BulletTP', v1, v9, 'Bullet Tp Off', function()
            if u144 then
                u7 = not u7

                if u7 then
                    u144.Text = 'Bullet Tp On'
                else
                    u144.Text = 'Bullet Tp Off'
                end
            else
                warn('Air button was not created properly.')
            end
        end)
        local _ = _BulletTP
    end

    local u146 = false
    local _type = getgenv().phyx_target.GUIs.Macro.type
    local _Players = game:GetService('Players')
    local _RunService2 = game:GetService('RunService')
    local _LocalPlayer = _Players.LocalPlayer
    local u151 = _LocalPlayer
    local _CurrentCamera = Workspace.CurrentCamera
    local u153 = false
    local v154 = getrawmetatable(game)
    local u155 = nil

    if _type == 'Speed' then
        local _ = hookfunction(v154.__newindex, newcclosure(function(p156, p157, p158)
            if p157 == 'WalkSpeed' and u153 then
                p158 = math.max(p158, 150)
            end

            return u155(p156, p157, p158)
        end))
    end

    _RunService2.RenderStepped:Connect(function()
        if u146 and (u151 and _CurrentCamera) then
            local _Character = u151.Character
            local v160

            if _Character then
                v160 = _Character:FindFirstChild('HumanoidRootPart')
            else
                v160 = _Character
            end

            local v161

            if _Character then
                v161 = _Character:FindFirstChildOfClass('Humanoid')
            else
                v161 = _Character
            end
            if _Character and (v160 and v161) then
                if _type ~= 'Legit' then
                    if _type ~= 'Speed' then
                        if _type == 'CFrame' then
                            local _MoveDirection = v161.MoveDirection

                            v160.CFrame = v160.CFrame + _MoveDirection * 2
                        end
                    else
                        u153 = true
                    end
                else
                    local v163 = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
                    local _unit = (_CurrentCamera:ViewportPointToRay(v163.X / _CurrentCamera.ViewportSize.X, v163.Y / _CurrentCamera.ViewportSize.Y, 0).Origin - v160.Position).unit

                    if v161:GetState() ~= Enum.HumanoidStateType.Physics and v161:GetState() ~= Enum.HumanoidStateType.Ragdoll then
                        mousemoveabs(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)

                        v160.CFrame = CFrame.lookAt(v160.Position, v160.Position + Vector3.new(-_unit.X, 0, -_unit.Z))
                    end
                end
            end
        else
            u153 = false
        end
    end)

    local u165 = nil

    if getgenv().phyx_target.GUIs.Macro[1] then
        local _MacroGui, _ = v57('MacroGui', v1, v9, 'Toggle Macro', function()
            if u165 then
                local _Character2 = _LocalPlayer.Character

                if _Character2 then
                    _Character2 = _Character2:FindFirstChildOfClass('Humanoid')
                end
                if u146 or not _Character2 then
                    u146 = false
                    u165.Text = 'Macro Off'
                else
                    if getgenv().phyx_target.GUIs.Macro.type == 'Legit' and (_Character2.MoveDirection.Magnitude == 0 and _Character2:PlayEmoteAndGetAnimTrackById(15610015346)) then
                        wait(0.25)

                        local _katana = _LocalPlayer.Backpack:FindFirstChild('katana')

                        if _katana then
                            _Character2:EquipTool(_katana)
                        end
                    end

                    u146 = true
                    u165.Text = 'Macro On'
                end
            else
                warn('Macro toggle button was not created properly.')
            end
        end)
        local _ = _MacroGui
    end

    function findShopItem(p169)
        local _Workspace = game:GetService('Workspace')
        local v171, v172, v173 = ipairs(p169)

        while true do
            local v174

            v173, v174 = v171(v172, v173)

            if v173 == nil then
                break
            end

            _Workspace = _Workspace:FindFirstChild(v174)

            if not _Workspace then
                if v174 == 'Pads' then
                    p169[v173] = 'Shops'
                    _Workspace = game:GetService('Workspace'):FindFirstChild('Shops')
                end
                if not _Workspace then
                    return nil
                end
            end
        end

        return _Workspace
    end
    function buyItem(p175, p176)
        local v177 = findShopItem(p175)

        if not v177 and p176 then
            v177 = findShopItem(p176)
        end
        if v177 then
            local _ClickDetector = v177:FindFirstChild('ClickDetector')

            if _ClickDetector then
                fireclickdetector(_ClickDetector)
            end
        else
            return
        end
    end
    function sortInventory()
        local v179 = {
            Enabled = true,
            ['Slot 1'] = 'rev',
            ['Slot 2'] = 'tactical sg',
            ['Slot 3'] = 'db',
            ['Slot 4'] = '',
            ['Slot 5'] = '',
            ['Slot 6'] = '',
            ['Slot 7'] = '',
            ['Slot 8'] = '',
            ['Slot 9'] = '',
            ['Slot 0'] = '',
        }

        if not v179.Enabled then
            return
        end

        local _Backpack = game.Players.LocalPlayer:FindFirstChildOfClass('Backpack')

        if not _Backpack then
            return
        end

        local _Folder2 = Instance.new('Folder')

        _Folder2.Parent = game:GetService('ServerStorage')

        local v182, v183, v184 = pairs(_Backpack:GetChildren())

        while true do
            local v185

            v184, v185 = v182(v183, v184)

            if v184 == nil then
                break
            end

            v185.Parent = _Folder2
        end

        for v186 = 1, 10 do
            local v187 = v179['Slot ' .. tostring(v186 % 10)]

            if v187 then
                if v187 ~= '' then
                    local v188, v189, v190 = ipairs(_Folder2:GetChildren())

                    while true do
                        local v191

                        v190, v191 = v188(v189, v190)

                        if v190 == nil then
                            break
                        end
                        if v191.Name == v187 then
                            v191.Parent = _Backpack

                            table.remove(_Folder2:GetChildren(), v190)

                            break
                        end
                    end
                end
            end
        end

        local v192, v193, v194 = pairs(_Folder2:GetChildren())

        while true do
            local v195

            v194, v195 = v192(v193, v194)

            if v194 == nil then
                break
            end

            v195.Parent = _Backpack
        end

        _Folder2:Destroy()
    end
    function buyAndSortItems()
        buyItem({
            'MAP',
            'Pads',
            '[Tactical Shotgun]',
        }, {
            'MAP',
            'Shops',
            '[Tactical Shotgun]',
        })
        buyItem({
            'MAP',
            'Pads',
            '[Pizza]',
        }, {
            'MAP',
            'Shops',
            '[Pizza]',
        })
        buyItem({
            'MAP',
            'Pads',
            '[Medium Armor]',
        }, {
            'MAP',
            'Shops',
            '[Medium Armor]',
        })
        game.Players.LocalPlayer:WaitForChild('Backpack')
        task.wait(0.3)
        sortInventory()
    end

    if getgenv().phyx_target.GUIs['Buy Items'] then
        local _BuyGui, v197 = v57('BuyGui', v1, v9, 'Buy', function()
            buyAndSortItems()
        end)

        buyframe = v197
        buy = _BuyGui
    end
    if getgenv().phyx_target.GUIs.Leave then
        v57('LeaveGui', v1, v9, 'Leave', function()
            _LocalPlayer:Kick('You have been permanently banned: Locking')
        end)
    end
    if getgenv().phyx_target.GUIs.Reset then
        v57('ResetGui', v1, v9, 'Reset Character', function()
            local _Character3 = _LocalPlayer.Character
            local v199 = _Character3 and _Character3:FindFirstChildOfClass('Humanoid')

            if v199 then
                v199.Health = 0
            end
        end)
    end

    local u200 = nil
    local u201 = false
    local u202 = nil

    if getgenv().phyx_target.GUIs['Trigger Bot'][1] then
        local _TriggerGui, _ = v57('TriggerGui', v1, v9, 'Trigger - Off', function()
            if u200 then
                u201 = not u201

                if u201 then
                    u200.Text = 'Trigger - On'

                    if not u202 then
                        u202 = game:GetService('RunService').Stepped:Connect(function()
                            local v203 = u3 and (game.Players.LocalPlayer and game.Players.LocalPlayer.Character) and game.Players.LocalPlayer.Character:FindFirstChildWhichIsA('Tool')

                            if v203 then
                                v203:Activate()
                                task.wait(getgenv().phyx_target.GUIs['Trigger Bot'].delay)
                            end
                        end)
                    end
                else
                    u200.Text = 'Trigger - Off'

                    if u202 then
                        u202:Disconnect()

                        u202 = nil
                    end
                end
            else
                warn('trigger button was not created properly.')
            end
        end)
        local _ = _TriggerGui
    end

    print('3')

    local _ScreenGui3 = Instance.new('ScreenGui')
    local _Frame6 = Instance.new('Frame')
    local _UICorner3 = Instance.new('UICorner')
    local _TextButton2 = Instance.new('TextButton')
    local _UICorner4 = Instance.new('UICorner')
    local _ImageLabel = Instance.new('ImageLabel')
    local _UIStroke3 = Instance.new('UIStroke')

    _ScreenGui3.Name = 'plehh'
    _ScreenGui3.Parent = game.CoreGui
    _ScreenGui3.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _Frame6.Parent = _ScreenGui3
    _Frame6.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _Frame6.BackgroundTransparency = 0.5
    _Frame6.BorderSizePixel = 0
    _Frame6.Position = UDim2.new(0.1338, 0, 0.201, 0)
    _Frame6.Size = UDim2.new(0, 202, 0, 70)
    _Frame6.Active = true
    _Frame6.Draggable = true
    _UICorner3.Parent = _Frame6
    _UIStroke3.Parent = _Frame6
    _UIStroke3.Thickness = 2
    _UIStroke3.Color = Color3.fromRGB(0, 0, 0)

    local _TweenService = game:GetService('TweenService')
    local u213 = TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true)
    local u214 = {
        Color = Color3.fromRGB(64, 64, 64),
    }
    local u215 = {
        Color = Color3.fromRGB(0, 0, 0),
    }
    local v216 = _TweenService
    local u217 = _TweenService.Create(v216, _UIStroke3, u213, u214)

    u217.Completed:Connect(function()
        u217 = _TweenService:Create(_UIStroke3, u213, _UIStroke3.Color == u214.Color and u215 or u214)

        u217:Play()
    end)

    local v218 = u217

    u217.Play(v218)

    _TextButton2.Parent = _Frame6
    _TextButton2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton2.BackgroundTransparency = 0
    _TextButton2.BorderSizePixel = 0
    _TextButton2.Size = UDim2.new(0, 170, 0, 44)
    _TextButton2.Position = UDim2.new(0.5, -85, 0.5, -22)
    _TextButton2.TextSize = 20
    _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton2.Font = Enum.Font.Code
    _TextButton2.Text = ''
    _UICorner4.Parent = _TextButton2
    _ImageLabel.Parent = _Frame6
    _ImageLabel.Size = UDim2.new(0, 120, 0, 120)
    _ImageLabel.Position = UDim2.new(0.5, -60, 0.5, -60)
    _ImageLabel.BackgroundTransparency = 1
    _ImageLabel.Image = 'rbxassetid://92076780674896'
    _ImageLabel.ScaleType = Enum.ScaleType.Fit

    _TextButton2.MouseButton1Click:Connect(function()
        u4 = not u4

        if u4 then
            u3 = getClosestPlayerToCursor()

            if u3 then
                u124:Notify('Abusing: ' .. tostring(u3.Character.Humanoid.DisplayName), 2)
            end
        else
            if u3 then
                u124:Notify('Spared: ' .. tostring(u3.Character.Humanoid.DisplayName), 2)
            end

            u3 = nil
        end
    end)
    game:GetService('RunService')

    function getClosestPlayerToCursor()
        local _huge = math.huge
        local _X = game:GetService('GuiService'):GetScreenResolution().X
        local v221 = Vector2.new(_X / 2, game:GetService('GuiService'):GetScreenResolution().Y / 2)
        local v222, v223, v224 = ipairs(game:GetService('Players'):GetPlayers())
        local v225 = nil

        while true do
            local v226

            v224, v226 = v222(v223, v224)

            if v224 == nil then
                break
            end
            if v226 ~= game.Players.LocalPlayer then
                local _Character4 = v226.Character

                if _Character4 and (_Character4:FindFirstChild('HumanoidRootPart') and _Character4.Humanoid.Health > 0) then
                    local v228, v229 = game:GetService('Workspace').CurrentCamera:WorldToViewportPoint(_Character4.HumanoidRootPart.Position)

                    if v229 then
                        local _Magnitude = (v221 - Vector2.new(v228.X, v228.Y)).Magnitude

                        if _Magnitude < _huge then
                            v225 = v226
                            _huge = _Magnitude
                        end
                    end
                end
            end
        end

        return v225
    end

    local _Partz = getgenv().phyx_target.Main.Partz
    local u232 = _Partz[1]
    local u233 = u232

    local function u235()
        if #_Partz == 1 then
            return _Partz[1]
        end

        repeat
            local v234 = _Partz[math.random(1, #_Partz)]
        until v234 ~= u233

        return v234
    end

    task.spawn(function()
        while true do
            u232 = u235()
            u233 = u232

            task.wait(0.001)
        end
    end)

    local function u238(p236)
        if p236 ~= nil then
            local _Velocity = p236.Character.HumanoidRootPart.Velocity

            return _Velocity.Y < -70 and true or ((_Velocity.X > 450 or _Velocity.X < -35) and true or (_Velocity.Y > 60 and true or (_Velocity.Z > 35 or _Velocity.Z < -35)))
        end
    end

    local u239 = RecalculateData or {
        OldPos = Vector3.new(0, 0, 0),
        OldTick = tick(),
        ResolvedVelocity = Vector3.new(0, 0, 0),
    }

    local function u243(p240)
        local v241 = u3.Character[p240]
        local v242 = u238(u3) and Vector3.new(u239.ResolvedVelocity.X * _Horizontal, math.clamp(u239.ResolvedVelocity.Y, -23, 50) * _Vertical, u239.ResolvedVelocity.Z * _Horizontal) or Vector3.new(u3.Character[p240].AssemblyLinearVelocity.X * _Horizontal, math.clamp(u3.Character[p240].AssemblyLinearVelocity.Y, -23, 50) * _Vertical, u3.Character[p240].AssemblyLinearVelocity.Z * _Horizontal)

        return v241.Position + v242
    end

    local u249 = LPH_NO_VIRTUALIZE(function()
        if u3 ~= nil and u3.Character and u3.Character:FindFirstChild('HumanoidRootPart') then
            local _Position = u3.Character.HumanoidRootPart.Position
            local v245 = tick()
            local v246 = v245 - u239.OldTick

            if v246 == 0 then
                return
            end

            local v247 = (_Position - u239.OldPos) / v246
            local v248 = getgenv().phyx_target.Main['Resolver Smoothness'] or 0.145

            u239.ResolvedVelocity = (u239.ResolvedVelocity or Vector3.zero) + (v247 - (u239.ResolvedVelocity or Vector3.zero)) * v248
            u239.OldPos = _Position
            u239.OldTick = v245
        end
    end)

    game:GetService('RunService').Heartbeat:Connect(function(_)
        u249()
    end)
    print('4')
    game:GetService('RunService').Heartbeat:Connect(function(_)
        if getgenv().phyx_target.Main['Knock Unlock'] == true and (u3 and u3.Character ~= nil) and (u3.Character:FindFirstChild('Humanoid') and u3.Character:FindFirstChild('Humanoid').Health <= 1) then
            u4 = nil
            u3 = nil

            u124:Notify('Bozo Died :Skull:', 2)
        end
        if u4 and (u3 and u3.Character ~= nil) and u3.Character:FindFirstChild('HumanoidRootPart') then
            _Part.CFrame = CFrame.new(u243(getgenv().phyx_target['Aim Assist'].Partz))
        else
            _Part.CFrame = CFrame.new(0, 9999, 0)
        end
        if getgenv().phyx_target['Aim Assist']['Cam Enabled'] == true and (u4 and (u2 and u3)) then
            local _CurrentCamera2 = workspace.CurrentCamera
            local v251 = u243(getgenv().phyx_target['Aim Assist'].Partz)
            local v252 = tonumber(getgenv().phyx_target['Aim Assist']['Smoothness Value'])
            local v253 = CFrame.new(_CurrentCamera2.CFrame.p, v251)

            _CurrentCamera2.CFrame = _CurrentCamera2.CFrame:Lerp(v253, v252, Enum.EasingStyle.Sine, Enum.EasingDirection.In)

            local v254, v255, v256 = pairs(getconnections(_CurrentCamera2.Changed))

            while true do
                local v257

                v256, v257 = v254(v255, v256)

                if v256 == nil then
                    break
                end

                v257:Disable()
            end

            local v258, v259, v260 = pairs(getconnections(_CurrentCamera2:GetPropertyChangedSignal('CFrame')))

            while true do
                local v261

                v260, v261 = v258(v259, v260)

                if v260 == nil then
                    break
                end

                v261:Disable()
            end
        end
    end)

    local v262 = getrawmetatable(game)
    local ___namecall = v262.__namecall

    setreadonly(v262, false)

    v262.__namecall = newcclosure(function(p264, ...)
        local v265 = {...}
        local v266 = getnamecallmethod()

        if checkcaller() or (not u4 or v266 ~= 'FireServer' and v266 ~= 'InvokeServer') then
            return ___namecall(p264, ...)
        end
        if u3 ~= nil and u3.Character then
            local v267, v268, v269 = ipairs(v265)

            while true do
                local v270

                v269, v270 = v267(v268, v269)

                if v269 == nil then
                    break
                end
                if typeof(v270) == 'Vector3' then
                    v265[v269] = u243(u232)
                end
            end
        end

        return ___namecall(p264, unpack(v265))
    end)

    local u271 = false

    game:GetService('RunService').Heartbeat:Connect(function()
        if u128 and u3 then
            local _Character5 = u3.Character

            if _Character5 then
                _Character5 = u3.Character:FindFirstChild('HumanoidRootPart')
            end
            if _Character5 and (15 < (u238(u3) and u239.ResolvedVelocity.Y or _Character5.Velocity.Y) and not u271) then
                u271 = true

                task.delay(getgenv().phyx_target.Main['Air Delay'].delay1, function()
                    if u271 then
                        local _Character6 = game:GetService('Players').LocalPlayer.Character
                        local v274 = _Character6 and _Character6:FindFirstChildOfClass('Tool')

                        if v274 then
                            v274:Activate()
                        end

                        task.delay(getgenv().phyx_target.Main['Air Delay'].delay2, function()
                            u271 = false
                        end)
                    end
                end)
            end
        end
    end)

    local _Players2 = game:GetService('Players')
    local _RunService3 = game:GetService('RunService')
    local _LocalPlayer2 = _Players2.LocalPlayer

    local function u280(p278, p279)
        return (p278 * CFrame.new(0, -1, 0, 1, 0, 0, 0, 0, 1, 0, -1, 0)):ToObjectSpace(p279):Inverse()
    end
    local function u283(p281)
        local _Grip = p281.Grip

        if u3 and u3.Character then
            p281.Parent = _LocalPlayer2.Backpack
            _LocalPlayer2.Character.RightHand.Anchored = false
            p281.Grip = u280(_LocalPlayer2.Character.RightHand.CFrame, u3.Character.HumanoidRootPart.CFrame)
            _LocalPlayer2.Character.RightHand.Anchored = true
            p281.Parent = _LocalPlayer2.Character

            _RunService3.RenderStepped:Wait()

            p281.Parent = _LocalPlayer2.Backpack
            _LocalPlayer2.Character.RightHand.Anchored = false
            p281.Grip = _Grip
            p281.Parent = _LocalPlayer2.Character
        end
    end

    local u284 = nil

    local function u288(p285)
        if u284 then
            u284:Disconnect()
        end

        p285.ChildAdded:Connect(function(p286)
            if u7 and p286:IsA('Tool') then
                u284 = p286.Activated:Connect(function()
                    u283(p286)
                end)
            end
        end)
        p285.ChildRemoved:Connect(function(p287)
            if p287:IsA('Tool') and u284 then
                u284:Disconnect()

                u284 = nil
            end
        end)
    end
    local function v289()
        if _LocalPlayer2.Character then
            u288(_LocalPlayer2.Character)
        end
    end

    _LocalPlayer2.CharacterAdded:Connect(v289)
    v289()

    local v290 = {
        '3450794184',
        '3997124966',
        '9060788686',
        '1548304764',
        '2027986581',
        '3601621507',
        '7036390821',
        '5153737200',
    }
    local v291 = v290[math.random(1, #v290)]

    play_sound(v291, 1)

    local v292 = {
        ['bawat_piyesa.ogg'] = 'https://github.com/kian22kian/sounds/raw/refs/heads/main/bawat%20piiyesa.ogg',
        ksi = 'https://github.com/kian22kian/sounds/raw/refs/heads/main/KSI%20-%20Thick%20Of%20It%20(feat.%20Trippie%20Redd)%20%5BOfficial%20Music%20Video%5D.mp3',
        ['apple_pay.wav'] = 'https://github.com/LionTheGreatRealFrFr/hitsounds1/raw/refs/heads/master/applepay.wav',
    }
    local u293 = 'phyx_sounds'

    if not isfolder(u293) then
        makefolder(u293)
    end

    local v294, v295, v296 = pairs(v292)

    while true do
        local v297

        v296, v297 = v294(v295, v296)

        if v296 == nil then
            break
        end

        local v298 = u293 .. '/' .. v296

        if not isfile(v298) then
            writefile(v298, game:HttpGet(v297))
        end

        while not isfile(v298) do
            task.wait(0.1)
        end
    end

    function play_csound(p299, p300)
        local _ss = string.format('%s/%s', u293, p299)

        if isfile(_ss) then
            local _Sound2 = Instance.new('Sound')

            _Sound2.SoundId = getcustomasset(_ss)
            _Sound2.Volume = p300 or 1
            _Sound2.PlayOnRemove = true
            _Sound2.Parent = game:GetService('Workspace')

            _Sound2:Destroy()
        else
            warn('Sound file not found:', _ss)
        end
    end
end)()

while true do
    setfpscap(1000)
    task.wait(0.001)
end
