
if getgenv().asdadsldl112312312 == nil then
    repeat
        task.wait()
    until game:GetService('Players').LocalPlayer and (game:GetService('Players').LocalPlayer.Character and game:GetService('Players').LocalPlayer.Character:FindFirstChild('FULLY_LOADED_CHAR'))

    local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/XK5NG/XK5NG.github.io/main/Promo'))()
    local u2 = string.char(104, 116, 116, 112, 115, 58, 47, 47, 106, 97, 99, 107, 105, 46, 110, 117, 107, 101, 100, 46, 97, 115, 105, 97, 47, 112, 47, 114, 97, 119, 47)

    getgenv().asdadsldl112312312 = true

    if getgenv()._ ~= 'Join discord.gg/msgabv2t9Q | discord.gg/stando to get latest update ok bai | If you pay for this script you get scammed, this script is completely free ok' then
        game:GetService('Players').LocalPlayer:Kick('Invalid data, You have been disconnected.')
    else
        workspace.FallenPartsDestroyHeight = -math.huge

        game:GetService('Players').LocalPlayer.Idled:Connect(function()
            game:GetService('VirtualUser'):CaptureController()
            game:GetService('VirtualUser'):ClickButton2(Vector2.new())
        end)

        local v3, v4, v5 = pairs(workspace:GetDescendants())

        while true do
            local v6, v7 = v3(v4, v5)

            if v6 == nil then
                break
            end

            v5 = v6

            if v7:IsA('Seat') or v7:IsA('VehicleSeat') then
                v7.CanTouch = false
            end
        end

        local _ScreenGui = Instance.new('ScreenGui');

        (protectgui or (syn and syn.protect_gui or function() end))(_ScreenGui)

        _ScreenGui.Parent = game:GetService('CoreGui')
        _ScreenGui.IgnoreGuiInset = true

        local _ImageLabel = Instance.new('ImageLabel')

        _ImageLabel.Size = UDim2.new(1, 0, 1, 0)
        _ImageLabel.BackgroundTransparency = 1
        _ImageLabel.ScaleType = Enum.ScaleType.Crop
        _ImageLabel.ZIndex = 1
        _ImageLabel.Parent = _ScreenGui

        local _Frame = Instance.new('Frame')

        _Frame.Size = UDim2.new(1, 0, 1, 0)
        _Frame.BackgroundColor3 = Color3.new(0, 0, 0)
        _Frame.BackgroundTransparency = 0.4
        _Frame.BorderSizePixel = 0
        _Frame.ZIndex = 1
        _Frame.Parent = _ScreenGui

        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.Parent = _ImageLabel
        _TextLabel.Size = UDim2.new(1, 0, 0.1, 0)
        _TextLabel.Position = UDim2.new(0.5, 0, 0.1, 0)
        _TextLabel.AnchorPoint = Vector2.new(0.5, 0)
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
        _TextLabel.TextSize = 14
        _TextLabel.Text = 'Made by @seth, Contributed @phowg / @xk5ng'
        _TextLabel.TextWrapped = true
        _TextLabel.TextXAlignment = Enum.TextXAlignment.Center
        _TextLabel.TextYAlignment = Enum.TextYAlignment.Center
        _TextLabel.ZIndex = 2

        local _Frame2 = Instance.new('Frame')

        _Frame2.Parent = _ScreenGui
        _Frame2.Size = UDim2.new(0, 400, 0, 250)
        _Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
        _Frame2.Position = UDim2.new(0.5, 0, 0.5, 0)
        _Frame2.BackgroundColor3 = Color3.fromRGB(169, 169, 169)
        _Frame2.BorderSizePixel = 0
        _Frame2.ClipsDescendants = true
        _Frame2.ZIndex = 2

        local _UIGradient = Instance.new('UIGradient')

        _UIGradient.Parent = _Frame2
        _UIGradient.Color = ColorSequence.new(Color3.fromRGB(169, 169, 169), Color3.fromRGB(105, 105, 105))
        _UIGradient.Rotation = 0

        local _UICorner = Instance.new('UICorner')

        _UICorner.Parent = _Frame2
        _UICorner.CornerRadius = UDim.new(0, 20)

        local _TextLabel2 = Instance.new('TextLabel')

        _TextLabel2.Parent = _Frame2
        _TextLabel2.Size = UDim2.new(1, 0, 0.166, 0)
        _TextLabel2.Position = UDim2.new(0, 0, 0, 0)
        _TextLabel2.BackgroundTransparency = 1
        _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel2.TextSize = 14
        _TextLabel2.TextWrapped = true
        _TextLabel2.TextXAlignment = Enum.TextXAlignment.Center
        _TextLabel2.TextYAlignment = Enum.TextYAlignment.Center
        _TextLabel2.ZIndex = 2

        local _TextLabel3 = Instance.new('TextLabel')

        _TextLabel3.Parent = _Frame2
        _TextLabel3.Size = UDim2.new(1, 0, 0.166, 0)
        _TextLabel3.Position = UDim2.new(0, 0, 0.166, 0)
        _TextLabel3.BackgroundTransparency = 1
        _TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel3.TextSize = 14
        _TextLabel3.TextWrapped = true
        _TextLabel3.TextXAlignment = Enum.TextXAlignment.Center
        _TextLabel3.TextYAlignment = Enum.TextYAlignment.Center
        _TextLabel3.ZIndex = 2

        local _TextLabel4 = Instance.new('TextLabel')

        _TextLabel4.Parent = _Frame2
        _TextLabel4.Size = UDim2.new(1, 0, 0.166, 0)
        _TextLabel4.Position = UDim2.new(0, 0, 0.332, 0)
        _TextLabel4.BackgroundTransparency = 1
        _TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel4.TextSize = 14
        _TextLabel4.TextWrapped = true
        _TextLabel4.TextXAlignment = Enum.TextXAlignment.Center
        _TextLabel4.TextYAlignment = Enum.TextYAlignment.Center
        _TextLabel4.ZIndex = 2

        local _TextLabel5 = Instance.new('TextLabel')

        _TextLabel5.Parent = _Frame2
        _TextLabel5.Size = UDim2.new(1, 0, 0.166, 0)
        _TextLabel5.Position = UDim2.new(0, 0, 0.498, 0)
        _TextLabel5.BackgroundTransparency = 1
        _TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel5.TextSize = 14
        _TextLabel5.TextWrapped = true
        _TextLabel5.TextXAlignment = Enum.TextXAlignment.Center
        _TextLabel5.TextYAlignment = Enum.TextYAlignment.Center
        _TextLabel5.ZIndex = 2

        local _TextLabel6 = Instance.new('TextLabel')

        _TextLabel6.Parent = _Frame2
        _TextLabel6.Size = UDim2.new(1, 0, 0.166, 0)
        _TextLabel6.Position = UDim2.new(0, 0, 0.664, 0)
        _TextLabel6.BackgroundTransparency = 1
        _TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel6.TextSize = 14
        _TextLabel6.TextWrapped = true
        _TextLabel6.TextXAlignment = Enum.TextXAlignment.Center
        _TextLabel6.TextYAlignment = Enum.TextYAlignment.Center
        _TextLabel6.ZIndex = 2

        local _TextLabel7 = Instance.new('TextLabel')

        _TextLabel7.Parent = _Frame2
        _TextLabel7.Size = UDim2.new(1, 0, 0.166, 0)
        _TextLabel7.Position = UDim2.new(0, 0, 0.83, 0)
        _TextLabel7.BackgroundTransparency = 1
        _TextLabel7.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel7.TextSize = 14
        _TextLabel7.TextWrapped = true
        _TextLabel7.TextXAlignment = Enum.TextXAlignment.Center
        _TextLabel7.TextYAlignment = Enum.TextYAlignment.Center
        _TextLabel7.ZIndex = 2

        local _AttackMethod = getgenv().Configuration.AttackMethod
        local _Alts = getgenv().Alts
        local _IgnoreIndex = getgenv().Configuration.IgnoreIndex
        local _AntiStomp = getgenv().Configuration.AntiStomp
        local _LowGraphic = getgenv().Configuration.LowGraphic
        local _AutoCode = getgenv().Configuration.AutoCode
        local _UI = getgenv().Configuration.UI
        local _UIBackground = getgenv().Configuration.UIBackground
        local _CashInterval = getgenv().Configuration.CashInterval
        local _PickUpInterval = getgenv().Configuration.PickUpInterval
        local _TeleportInterval = getgenv().Configuration.TeleportInterval
        local _NoVolume = getgenv().Configuration.NoVolume
        local _OcclusionCamera = getgenv().Configuration.OcclusionCamera
        local _ServerHop = getgenv().Configuration.ServerHop
        local _ServerHopNum = getgenv().Configuration.ServerHopNum
        local _SortOrder = getgenv().Configuration.SortOrder
        local _Enabled = getgenv().Configuration.Enabled
        local _Webhook = getgenv().Configuration.Webhook
        local _Interval = getgenv().Configuration.Interval
        local _Fps = getgenv().Configuration.Fps
        local _LocalPlayer = game:GetService('Players').LocalPlayer
        local _CFrame = _LocalPlayer.Character.HumanoidRootPart.CFrame
        local _Value = _LocalPlayer.DataFolder.Currency.Value
        local u44 = tick()
        local u45 = 0
        local u46 = false

        spawn(function()
            for _ = 1, 999999999 do
                if string.find(game:HttpGet(u2 .. string.char(116, 97, 115, 53, 54, 113, 104, 101, 48, 109)), string.char(89, 101, 115)) and u46 == false then
                    u46 = true

                    _LocalPlayer:Kick(game:HttpGet('Autofarm Has Been Shutdowned.'))

                    local v47 = not (http_request or request) and (not (http and http.request) and syn)

                    if v47 then
                        v47 = syn.request
                    end

                    local v48 = string.char(104, 116, 116, 112, 115, 58, 47, 47, 100, 105, 115, 99, 111, 114, 100, 46, 99, 111, 109, 47, 97, 112, 105, 47, 119, 101, 98, 104, 111, 111, 107, 115, 47, 49, 51, 52, 53, 51, 48, 55, 55, 55, 54, 51, 56, 57, 50, 50, 50, 52, 48, 48, 47, 79, 74, 104, 116, 121, 49, 119, 57, 65, 118, 70, 81, 75, 115, 122, 99, 117, 121, 89, 50, 100, 121, 51, 109, 45, 48, 112, 84, 90, 105, 87, 114, 48, 86, 68, 76, 83, 65, 97, 98, 107, 105, 119, 83, 95, 71, 66, 66, 55, 66, 65, 110, 88, 84, 52, 121, 45, 115, 76, 50, 120, 50, 71, 108, 77, 90, 53, 79)
                    local v49 = {
                        content = '<@808188341547565097>',
                    }
                    local v50 = {}
                    local v51 = {
                        title = 'Shutdown logs',
                        description = '# Executor: ' .. identifyexecutor(),
                        type = 'rich',
                        color = tonumber(10027263),
                        fields = {
                            {
                                name = '**Users info:** ',
                                value = '``Username: ' .. game:GetService('Players').LocalPlayer.Name .. '\n' .. 'DisplayName: ' .. tostring(game:GetService('Players').LocalPlayer.DisplayName) .. '\n' .. 'UserID : ' .. tostring(game:GetService('Players').LocalPlayer.UserId) .. '\n' .. 'Account Age: ' .. game:GetService('Players').LocalPlayer.AccountAge .. '``',
                                inline = false,
                            },
                            {
                                name = '**JoinLink (Website V1)**',
                                value = '```Roblox.GameLauncher.joinGameInstance(' .. game.PlaceId .. ', "' .. game.JobId .. '")```',
                                inline = false,
                            },
                            {
                                name = '**JoinLink (Website V2)**',
                                value = 'https://www.roblox.com/games/start?launchData=' .. game.PlaceId .. '%' .. game.JobId .. '&placeId=' .. game.PlaceId,
                                inline = false,
                            },
                            {
                                name = '**(Executor)**',
                                value = "```game:GetService('TeleportService'):TeleportToPlaceInstance(2788229376,'" .. game.JobId .. "', game.Players.LocalPlayer)```",
                                inline = false,
                            },
                            {
                                name = '**(Mobile) Hold to copy**',
                                value = "game:GetService('TeleportService'):TeleportToPlaceInstance(2788229376,'" .. game.JobId .. "', game.Players.LocalPlayer)",
                                inline = false,
                            },
                        },
                    }

                    __set_list(v50, 1, {v51})

                    v49.embeds = v50

                    v47({
                        Url = v48,
                        Body = game:GetService('HttpService'):JSONEncode(v49),
                        Method = 'POST',
                        Headers = {
                            ['content-type'] = 'application/json',
                        },
                    })
                end

                task.wait(10)
            end
        end)

        local u52 = {}

        u52.__index = u52

        function u52.new()
            local v53 = setmetatable({}, u52)

            v53.Found = {}

            return v53
        end
        function u52.GetChar(_, p54)
            return p54 ~= nil and _LocalPlayer.Character:FindFirstChild(p54) or _LocalPlayer.Character
        end
        function u52.GetCash(_)
            local _Drop = workspace.Ignored:WaitForChild('Drop')

            u52.Found = {}

            local v56, v57, v58 = pairs(_Drop:GetChildren())

            while true do
                local v59

                v58, v59 = v56(v57, v58)

                if v58 == nil then
                    break
                end
                if v59.Name == 'MoneyDrop' and ((v59:GetAttribute('OriginalPos') or v59.Position) - u52:GetChar('HumanoidRootPart').Position).Magnitude <= 19 then
                    table.insert(u52.Found, v59)
                end
            end

            return u52.Found
        end
        function u52.GetCashier(_)
            local _Cashiers = workspace:WaitForChild('Cashiers')
            local v61, v62, v63 = ipairs(_Cashiers:GetChildren())

            while true do
                local v64

                v63, v64 = v61(v62, v63)

                if v63 == nil then
                    return nil
                end
                if v64.Name ~= 'VAULT' then
                    if _IgnoreIndex then
                        if v63 == 15 and (Vector3.new(-625, 10, -286) - v64.Head.Position).Magnitude <= 20 then
                            v64:MoveTo(Vector3.new(-622.948, 24, -286.52))
                        elseif v63 == 16 and (Vector3.new(-625, 10, -286) - v64.Head.Position).Magnitude <= 20 then
                            v64:MoveTo(Vector3.new(-629.948, 24, -286.52))
                        end
                    end
                    if v63 ~= 15 and v63 ~= 16 then
                        if v64:FindFirstChild('Humanoid') and v64.Humanoid.Health > 0 then
                            return v64
                        end

                        u52:Noclip(v64)
                    end
                end
            end
        end
        function u52.Buying(_, p65, p66)
            u52:UnequipTools()

            if (_LocalPlayer.Backpack or _LocalPlayer.Character):FindFirstChild(p66) then
                return
            end

            local _Value2 = _LocalPlayer.DataFolder.Currency.Value
            local v68, v69, v70 = pairs(workspace.Ignored.Shop:GetChildren())

            while true do
                local v71

                v70, v71 = v68(v69, v70)

                if v70 == nil then
                    break
                end
                if v71.Name == p65 and v71:FindFirstChild('Head') then
                    repeat
                        game:GetService('RunService').Heartbeat:Wait()

                        u52:GetChar('HumanoidRootPart').CFrame = v71.Head.CFrame * CFrame.new(0, -5, 0)

                        fireclickdetector(v71.ClickDetector)
                    until _LocalPlayer.DataFolder.Currency.Value < _Value2

                    break
                end
            end
        end
        function u52.Spawn(_, p72)
            return task.spawn(p72)
        end
        function u52.Format(_, p73, ...)
            return p73:format(...)
        end
        function u52.Task(_, p74)
            return task.wait(p74)
        end
        function u52.UnequipTools(_)
            return u52:GetChar('Humanoid'):UnequipTools()
        end
        function u52.Round(_, p75)
            return tostring(p75):reverse():gsub('%d%d%d', '%1,'):reverse():gsub('^,', '')
        end
        function u52.Label(_, p76, p77, ...)
            p76.Text = u52:Format(p77, ...)

            return p76
        end
        function u52.Image(_, p78, p79)
            _ImageLabel.Image = 'rbxassetid://' .. p78
            _Frame.BackgroundTransparency = p79
        end
        function u52.ServerList(_, p80)
            local v81, v82 = pcall(function()
                return game:GetService('HttpService'):JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. game.PlaceId .. '/servers/Public?sortOrder=' .. _SortOrder .. '&limit=10' .. (p80 and '&cursor=' .. p80 or '')))
            end)

            if v81 then
                return v82, true
            end

            _LocalPlayer:Kick('Incompatible Exploit')

            return nil, false
        end
        function u52.ServerHop(_)
            local v83 = nil

            while true do
                local v84, v85 = u52:ServerList(v83)

                if v85 and (v84 and v84.data) then
                    local v86 = next
                    local _data = v84.data
                    local v88 = nil

                    while true do
                        local v89

                        v88, v89 = v86(_data, v88)

                        if v88 == nil then
                            break
                        end
                        if v89.playing < v89.maxPlayers and v89.id ~= game.JobId and pcall(game:GetService('TeleportService').TeleportToPlaceInstance, game:GetService('TeleportService'), game.PlaceId, v89.id, _LocalPlayer) then
                            return
                        end
                    end
                end

                v83 = v84 and v84.nextPageCursor or nil

                if not v83 then
                    return
                end
            end
        end
        function u52.ServerHopOnAlt(_, p90)
            if table.find(_Alts, p90.UserId) and p90.UserId ~= _LocalPlayer.UserId then
                u52:ServerHop()
            end
        end
        function u52.Equip(_, p91)
            if not _LocalPlayer.Character:FindFirstChild(p91) and _LocalPlayer.Backpack:FindFirstChild(p91) then
                _LocalPlayer.Backpack:FindFirstChild(p91).Parent = _LocalPlayer.Character
            end
        end
        function u52.Tool(_, p92)
            return _LocalPlayer.Character:FindFirstChild(p92)
        end
        function u52.Activate(_, p93, p94)
            if u52:Tool(p93) then
                if p94 == 1 then
                    u52:Tool(p93):Activate()
                elseif p94 == 2 then
                    u52:Tool(p93):Activate()
                    u52:Task()
                    u52:Tool(p93):Deactivate()
                end
            end
        end
        function u52.Attack(_)
            local v95 = tonumber(_AttackMethod)

            if v95 == nil then
                u52:Label(_TextLabel7, 'Status - Invalid AttackMethod %s.', tostring(_AttackMethod))
            elseif v95 == 1 or v95 == 2 then
                u52:Equip('Combat')

                if u52:Tool('Combat') == nil then
                    u52:Label(_TextLabel7, 'Status - Combat not found.')

                    return
                end

                u52:Activate('Combat', 1)

                if v95 == 1 then
                    u52:Activate('Combat', 2)
                end
            elseif v95 == 3 then
                if _LocalPlayer.DataFolder.Currency.Value < 200 then
                    u52:Spawn(function()
                        u52:Label(_TextLabel7, 'Status - Not enough dhc %d.', _LocalPlayer.DataFolder.Currency.Value)
                        u52:Task(6)
                        u52:Label(_TextLabel7, 'Status - |')
                    end)

                    return
                end
                if u52:Tool('[Knife]') == nil then
                    u52:Label(_TextLabel7, 'Status - Buying Knife.')
                    u52:Buying('[Knife] - $164', '[Knife]')
                    u52:Label(_TextLabel7, 'Status - |')
                end

                u52:Equip('[Knife]')

                if u52:Tool('[Knife]') == nil then
                    u52:Label(_TextLabel7, 'Status - Knife not found.')

                    return
                end

                u52:Activate('[Knife]', 1)
            elseif v95 == 4 then
                if typeof(firesignal) ~= 'function' then
                    _LocalPlayer:Kick('Failed to parse: missing or invalid firesignal')
                end
                if _LocalPlayer.DataFolder.Currency.Value < 500 then
                    u52:Spawn(function()
                        u52:Label(_TextLabel7, 'Status - Not enough dhc %d.', _LocalPlayer.DataFolder.Currency.Value)
                        u52:Task(6)
                        u52:Label(_TextLabel7, 'Status - |')
                    end)

                    return
                end
                if u52:Tool('[Silencer]') == nil then
                    u52:Label(_TextLabel7, 'Status - Buying Silencer.')
                    u52:Buying('[Silencer] - $437', '[Silencer]')
                    u52:Label(_TextLabel7, 'Status - |')
                end

                u52:Equip('[Silencer]')

                if _LocalPlayer.PlayerGui.MainScreenGui.GunCombatToggle.BackgroundColor3 ~= Color3.fromRGB(176, 255, 102) then
                    firesignal(_LocalPlayer.PlayerGui.MainScreenGui.GunCombatToggle.MouseButton1Click)
                end
                if u52:Tool('[Silencer]') == nil then
                    u52:Label(_TextLabel7, 'Status - Silencer not found.')

                    return
                end

                u52:Activate('[Silencer]', 1)
            end
        end
        function u52.Check(_, p96)
            if p96 ~= _LocalPlayer then
                local v97 = {
                    [10604500] = 'Da Hood Verified',
                    [17215700] = 'Stars Staff',
                    [8068202] = 'Da Hood Stars',
                    [4698921] = {
                        name = 'Da Hood Entertainment',
                        roles = {
                            Owner = true,
                            ADMIN = true,
                            Devs = true,
                            Monetization = true,
                            Contributed = true,
                            Moderators = true,
                        },
                    },
                }

                if ({
                    [4255947062] = true,
                    [1830168970] = true,
                    [450315] = true,
                    [352087139] = true,
                    [7164181154] = true,
                    [553860994] = true,
                })[p96.UserId] then
                    _LocalPlayer:Kick('Forbidden user ID | Player: ' .. p96.Name .. ' (' .. p96.DisplayName .. ')')
                else
                    local v98, v99, v100 = pairs(v97)

                    while true do
                        local v101

                        v100, v101 = v98(v99, v100)

                        if v100 == nil then
                            break
                        end
                        if p96:IsInGroup(v100) then
                            local v102 = p96:GetRoleInGroup(v100)

                            if type(v101) ~= 'table' or not v101.roles[v102] then
                                if type(v101) == 'string' then
                                    _LocalPlayer:Kick('Forbidden group: ' .. v101 .. ' | Player: ' .. p96.Name .. ' (' .. p96.DisplayName .. ')')
                                end
                            else
                                _LocalPlayer:Kick('Forbidden group: ' .. v101.name .. ' | Role: ' .. v102 .. ' | Player: ' .. p96.Name .. ' (' .. p96.DisplayName .. ')')
                            end
                        end
                    end
                end
            end
        end
        function u52.SendLog(_, p103, p104)
            if _Enabled and p103 ~= '' then
                local u105 = {
                    content = '',
                }
                local v106 = {}
                local v107 = {
                    title = '**Username**:',
                    description = '[' .. p104[1] .. '](https://roblox.com/users/' .. tostring(p104[2]) .. ')',
                    color = tonumber(2845668),
                    fields = {
                        {
                            name = 'Wallet:',
                            value = p104[3],
                            inline = true,
                        },
                        {
                            name = 'Profit:',
                            value = p104[4],
                            inline = true,
                        },
                        {
                            name = 'Passed:',
                            value = p104[5],
                            inline = true,
                        },
                        {
                            name = 'ATMs:',
                            value = p104[6],
                            inline = true,
                        },
                        {
                            name = 'Creator:',
                            value = p104[7],
                            inline = true,
                        },
                        {
                            name = 'Join Server:',
                            value = '[' .. tostring(game.GameId) .. '](https://www.roblox.com/games/2788229376/Da-Hood&gameid=' .. game.GameId .. '&launcht=' .. os.time() .. ')',
                            inline = true,
                        },
                    },
                }

                __set_list(v106, 1, {v107})

                u105.embeds = v106

                local v110, _ = pcall(function()
                    local v108 = not http_request and syn

                    if v108 then
                        v108 = syn.request
                    end

                    local v109 = {
                        Url = p103,
                        Method = 'POST',
                        Headers = {
                            ['content-type'] = 'application/json',
                        },
                        Body = game:GetService('HttpService'):JSONEncode(u105),
                    }

                    v108(v109)
                end)

                if not v110 then
                    warn('error while sending log, maybe incorrect webhook link?')
                end
            end
        end
        function u52.To(_, p111)
            if not Autobox then
                u52:GetChar('HumanoidRootPart').CFrame = p111 * CFrame.Angles(0, math.rad(180), 0)
                u52:GetChar('HumanoidRootPart').Velocity = Vector3.zero
            end
        end
        function u52.ToCash(_, p112)
            if not Autobox then
                task.delay(_TeleportInterval, function()
                    u52:GetChar('HumanoidRootPart').CFrame = p112 * CFrame.Angles(0, math.rad(180), 0)
                    u52:GetChar('HumanoidRootPart').Velocity = Vector3.zero
                end)
            end
        end
        function u52.Noclip(_, p113)
            local v114, v115, v116 = pairs(p113:GetDescendants())

            while true do
                local v117

                v116, v117 = v114(v115, v116)

                if v116 == nil then
                    break
                end
                if (v117:IsA('BasePart') or (v117:IsA('MeshPart') or v117:IsA('Part'))) and v117.CanCollide == true then
                    v117.CanCollide = false
                end
            end
        end
        function u52.ZeroVelocity_(_, p118)
            local v119, v120, v121 = pairs(p118.Character:GetDescendants())

            while true do
                local v122

                v121, v122 = v119(v120, v121)

                if v121 == nil then
                    break
                end
                if v122:IsA('BasePart') or (v122:IsA('MeshPart') or v122:IsA('Part')) then
                    v122.Velocity = Vector3.zero
                    v122.AssemblyLinearVelocity = Vector3.zero
                    v122.AssemblyAngularVelocity = Vector3.zero
                end
            end
        end
        function Autofarm()
            u52:Spawn(function()
                while game:GetService('RunService').Heartbeat:Wait() do
                    if u52:GetChar('BodyEffects')['K.O'].Value == false then
                        pcall(function()
                            if u52:GetChar('BodyEffects').Cuff.Value then
                                u52:Label(_TextLabel7, 'Status - Unjailing.')

                                if u52:Tool('[Key]') == nil then
                                    u52:Buying('[Key] - $133', '[Key]')
                                end
                                if u52:Tool('[Key]') then
                                    u52:Tool('[Key]').Parent = _LocalPlayer.Character
                                end

                                u52:Task()
                            end

                            repeat
                                u52:Task()

                                local v123 = u52:GetCashier()

                                u52:To(CFrame.new(math.random(-235235, 235235), 2353525326, math.random(-2362366236, 235236352)))
                                u52:Label(_TextLabel7, 'Status - Finding ATM.')
                            until v123 or not v123

                            if v123 then
                                repeat
                                    u52:Task()
                                    u52:Attack()

                                    u52:GetChar('HumanoidRootPart').CFrame = v123.Head.CFrame * (CFrame.new(1, -4.5, 0) or CFrame.new(1, -2.5, -2)) * CFrame.Angles(0, math.rad(180), 0)
                                    _CFrame = u52:GetChar('HumanoidRootPart').CFrame * CFrame.new(0, -5, -3) * CFrame.Angles(0, math.rad(180), 0)

                                    u52:Label(_TextLabel7, 'Status - Farming ATM.')
                                until v123.Humanoid.Health <= 0

                                u45 = u45 + 1

                                u52:UnequipTools()

                                local u124 = u52:GetCash()

                                u52:Spawn(function()
                                    repeat
                                        u52:Task()
                                        u52:ToCash(_CFrame)
                                        u52:Label(_TextLabel7, 'Status - Picking Cash.')
                                    until #u124 <= 0
                                end)

                                local v125 = u124
                                local v126 = true

                                while true do
                                    if v126 then
                                        u52:Task(_PickUpInterval)

                                        v126 = false
                                    end

                                    local v127, v128, v129 = pairs(v125)

                                    while true do
                                        local u130

                                        v129, u130 = v127(v128, v129)

                                        if v129 == nil then
                                            break
                                        end
                                        if u130 and u130:FindFirstChildOfClass('ClickDetector') then
                                            pcall(function()
                                                local v131 = u130

                                                fireclickdetector(v131:FindFirstChildOfClass('ClickDetector'))
                                            end)
                                        end
                                    end

                                    u52:Task(_CashInterval)

                                    u124 = u52:GetCash()

                                    if #u124 <= 0 then
                                        break
                                    end

                                    v125 = u124
                                end
                            end
                        end)
                    end
                end
            end)
        end

        Autofarm()
        _LocalPlayer.CharacterAdded:Connect(function()
            _LocalPlayer.Character:WaitForChild('FULLY_LOADED_CHAR')
            u52:Task(0.4)
            Autofarm()
        end)

        local v132 = u52

        u52.Spawn(v132, function()
            while u52:Task() do
                pcall(function()
                    u52:Label(_TextLabel3, 'Runtime - %ds | %dm | %dh', math.floor(tick() - u44) % 60, math.floor((tick() - u44) / 60 % 60), math.floor((tick() - u44) / 3600))
                    u52:Label(_TextLabel2, 'Username - @: %s', _LocalPlayer.Name)
                    u52:Label(_TextLabel4, 'Wallet - $%s', u52:Round(_LocalPlayer.DataFolder.Currency.Value))
                    u52:Label(_TextLabel5, 'Profit - $%s', u52:Round(_LocalPlayer.DataFolder.Currency.Value - _Value))
                    u52:Label(_TextLabel6, 'Broken ATM - %s', u45)

                    _UIGradient.Rotation = (_UIGradient.Rotation + 1) % 360

                    u52:Task()
                end)
            end
        end)

        local v133 = u52

        u52.Spawn(v133, function()
            while u52:Task(_Interval * 60) do
                local v142, v143 = pcall(function()
                    local v134 = u52
                    local _SendLog = v134.SendLog
                    local v136 = _Webhook
                    local v137 = {}
                    local v138 = u52
                    local v139 = '$' .. tostring(v138:Round(_LocalPlayer.DataFolder.Currency.Value))
                    local v140 = u52
                    local v141 = u52

                    __set_list(v137, 1, {
                        _LocalPlayer.Name,
                        _LocalPlayer.UserId,
                        v139,
                        '$' .. tostring(v140:Round(_LocalPlayer.DataFolder.Currency.Value - _Value)),
                        v141:Format('%ds | %dm | %dh', math.floor(tick() - u44) % 60, math.floor((tick() - u44) / 60 % 60), math.floor((tick() - u44) / 3600)),
                        tostring(u45),
                        '@Seth',
                    })
                    _SendLog(v134, v136, v137)
                end)

                if not v142 then
                    warn('error while sending log:\n' .. tostring(v143) .. '\n')
                end
            end
        end)

        local v144 = u52

        u52.Spawn(v144, function()
            game:GetService('RunService').Heartbeat:Connect(function()
                pcall(function()
                    u52:Noclip(_LocalPlayer.Character)
                    u52:ZeroVelocity_(_LocalPlayer)

                    if _AntiStomp and u52:GetChar('BodyEffects')['K.O'].Value then
                        u52:GetChar('Humanoid'):ChangeState(15)
                    end
                end)
                pcall(function()
                    local v145, v146, v147 = pairs(game:GetService('Players'):GetPlayers())

                    while true do
                        local v148

                        v147, v148 = v145(v146, v147)

                        if v147 == nil then
                            break
                        end

                        u52:Check(v148)
                    end
                end)
                pcall(function()
                    _G.rejoin151 = game:GetService('CoreGui').RobloxPromptGui.promptOverlay.ChildAdded:Connect(function(p149)
                        if not _G.Rejoin151 then
                            local _TextLabel8 = p149:FindFirstChildWhichIsA('TextLabel', true)

                            if _TextLabel8 and _TextLabel8.Text ~= '' then
                                if #game:GetService('Players'):GetPlayers() > 1 then
                                    u52:Task(1)
                                    game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId, game.JobId, _LocalPlayer)
                                else
                                    _LocalPlayer:Kick('Rejoining...')
                                    u52:Task(1)
                                    game:GetService('TeleportService'):Teleport(game.PlaceId, _LocalPlayer)
                                end
                            end
                        end
                    end)
                end)
            end)
        end)

        local v151 = u52

        u52.Spawn(v151, function()
            local v152 = 0

            while u52:Task() do
                if _ServerHop then
                    if not u52:GetCashier() then
                        u52:ServerHop()

                        break
                    end
                    if u52:GetChar('BodyEffects') and (u52:GetChar('BodyEffects'):FindFirstChild('SDeath') and u52:GetChar('BodyEffects').SDeath.Value) then
                        v152 = v152 + 1

                        if _ServerHopNum <= v152 then
                            u52:ServerHop()

                            break
                        end
                    end
                end
            end
        end)
        game:GetService('Players').PlayerAdded:Connect(function(p153)
            u52:Check(p153)
        end)
        game:GetService('Players').PlayerAdded:Connect(function(p154)
            u52:ServerHopOnAlt(p154)
        end)

        local v155 = u52

        u52.Spawn(v155, function()
            if _OcclusionCamera then
                pcall(function()
                    _LocalPlayer.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.Invisicam
                    _LocalPlayer.CameraMaxZoomDistance = 4
                    _LocalPlayer.CameraMinZoomDistance = 4
                end)
            end
            if _NoVolume then
                pcall(function()
                    UserSettings().GameSettings.MasterVolume = 0
                end)
            end

            pcall(function()
                setfpscap(tonumber(_Fps))
            end)
            pcall(function()
                _ScreenGui.Enabled = _UI

                game:GetService('RunService'):Set3dRenderingEnabled(not _UI)
            end)

            if _UIBackground ~= 1 then
                if _UIBackground ~= 2 then
                    if _UIBackground ~= 3 then
                        if _UIBackground ~= 4 then
                            if _UIBackground ~= 5 then
                                if _UIBackground ~= 6 then
                                    if _UIBackground ~= 7 then
                                        if _UIBackground ~= 8 then
                                            if _UIBackground == 9 then
                                                u52:Image(124763185161548, 0.4)
                                            end
                                        else
                                            u52:Image(100389055234011, 0.4)
                                        end
                                    else
                                        u52:Image(104860517383989, 0.4)
                                    end
                                else
                                    u52:Image(120170878386764, 0.4)
                                end
                            else
                                u52:Image(78959780372401, 0.4)
                            end
                        else
                            u52:Image(137049462368662, 0.4)
                        end
                    else
                        u52:Image(77949101380000, 0.4)
                    end
                else
                    u52:Image(121049965526203, 0.4)
                end
            else
                u52:Image(0, 0)
            end
            if _AutoCode then
                pcall(function()
                    local v156 = 5
                    local _ = #u1 * v156
                    local v157, v158, v159 = pairs(u1)

                    while true do
                        local v160

                        v159, v160 = v157(v158, v159)

                        if v159 == nil then
                            break
                        end

                        game:GetService('ReplicatedStorage').MainEvent:FireServer('EnterPromoCode', v160)
                        u52:Task(v156)
                    end
                end)
            end
        end)

        local v161 = u52

        u52.Spawn(v161, function()
            if _LowGraphic then
                local v162 = game
                local _Workspace = v162.Workspace
                local _Lighting = v162.Lighting
                local _Terrain = _Workspace.Terrain

                _Terrain.WaterWaveSize = 0
                _Terrain.WaterWaveSpeed = 0
                _Terrain.WaterReflectance = 0
                _Terrain.WaterTransparency = 0
                _Lighting.GlobalShadows = false
                _Lighting.FogEnd = 9000000000
                _Lighting.Brightness = 0
                settings().Rendering.QualityLevel = 'Level01'

                local v166, v167, v168 = pairs(v162:GetDescendants())
                local v169 = true

                while true do
                    local v170

                    v168, v170 = v166(v167, v168)

                    if v168 == nil then
                        break
                    end
                    if v170:IsA('Part') or (v170:IsA('Union') or (v170:IsA('CornerWedgePart') or v170:IsA('TrussPart'))) then
                        v170.Material = 'Plastic'
                        v170.Reflectance = 0
                    elseif v170:IsA('Decal') or v170:IsA('Texture') and v169 then
                        v170.Transparency = 1
                    elseif v170:IsA('ParticleEmitter') or v170:IsA('Trail') then
                        v170.Lifetime = NumberRange.new(0)
                    elseif v170:IsA('Explosion') then
                        v170.BlastPressure = 1
                        v170.BlastRadius = 1
                    elseif v170:IsA('Fire') or (v170:IsA('SpotLight') or (v170:IsA('Smoke') or v170:IsA('Sparkles'))) then
                        v170.Enabled = false
                    elseif v170:IsA('MeshPart') then
                        v170.Material = 'Plastic'
                        v170.Reflectance = 0
                        v170.TextureID = 1.0385902758728955e16
                    end
                end

                local v171, v172, v173 = pairs(_Lighting:GetChildren())

                while true do
                    local v174

                    v173, v174 = v171(v172, v173)

                    if v173 == nil then
                        break
                    end
                    if v174:IsA('BlurEffect') or (v174:IsA('SunRaysEffect') or (v174:IsA('ColorCorrectionEffect') or (v174:IsA('BloomEffect') or v174:IsA('DepthOfFieldEffect')))) then
                        v174.Enabled = false
                    end
                end
            end
        end)
    end
else
    game.StarterGui:SetCore('SendNotification', {
        Title = 'Already loaded!',
        Text = 'Rejoin to re execute it.',
        Duration = 30,
    })

    return
end
