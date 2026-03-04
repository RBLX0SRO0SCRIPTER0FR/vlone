
if getgenv().FLEXER_LOADED or game.PlaceId ~= 18667984660 then
    return
else
    getgenv().FLEXER_LOADED = true

    local u1 = 50

    local function v3(p2)
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = p2.title,
            Text = p2.text,
            Icon = p2.icon,
            Duration = 5,
        })
    end

    if getconnections then
        if require then
            loadstring(game:HttpGet('https://raw.githubusercontent.com/Pixeluted/adoniscries/main/Source.lua'))()

            local _Players = game:GetService('Players')
            local _ReplicatedStorage = game:GetService('ReplicatedStorage')
            local _LocalPlayer = _Players.LocalPlayer
            local _DTr = _ReplicatedStorage:WaitForChild('DTr')
            local _boo = _DTr:WaitForChild('boo')
            local _kill = _DTr:WaitForChild('kill')
            local _womp = _DTr:WaitForChild('womp')
            local _yourself = _DTr:WaitForChild('yourself')
            local _RemoteEnc = _ReplicatedStorage:WaitForChild('RemoteEnc')
            local _FlexerV2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/bloodball/-back-ups-for-libs/main/wall%20v3'))():CreateWindow('Flexer V2')
            local u14 = {
                fps = {
                    value = 60,
                    realisticRange = 10,
                    realistic = false,
                    constant = false,
                    copy = false,
                    copyTarget = _LocalPlayer.Name,
                    min = 1,
                    max = 9998,
                },
                ping = {
                    value = 40,
                    realisticRange = 10,
                    constant = true,
                    copy = false,
                    copyTarget = _LocalPlayer.Name,
                    min = 1,
                    max = math.huge,
                },
            }

            local function v23()
                local _PingModifier = _FlexerV2:CreateFolder('Ping Modifier')
                local _PingCopier = _FlexerV2:CreateFolder('Ping Copier')

                _PingModifier:Toggle('Ping', function(p17)
                    u14.ping.constant = p17
                end)
                _PingModifier:Box('Ping', 'string', function(p18)
                    local v19 = tonumber(p18)

                    u14.ping.value = v19 or u14.ping.value
                end)
                _PingCopier:Toggle('Copy Ping', function(p20)
                    u14.ping.copy = p20
                end)

                local _PlayerList = _PingCopier:Dropdown('Player List', _Players:GetPlayers(), true, function(p21)
                    u14.ping.copyTarget = p21
                end)

                _Players.PlayerAdded:Connect(function()
                    _PlayerList:Refresh(_Players:GetPlayers())
                end)
                _Players.PlayerRemoving:Connect(function()
                    _PlayerList:Refresh(_Players:GetPlayers())
                end)
            end
            local function v24()
                _FlexerV2:CreateFolder('Obby'):Button('Get Badges', function()
                    getBadges()
                end)
            end

            (function()
                local _FPSModifier = _FlexerV2:CreateFolder('FPS Modifier')
                local _FPSCopier = _FlexerV2:CreateFolder('FPS Copier')

                _FPSModifier:Toggle('Realistic FPS', function(p27)
                    u14.fps.realistic = p27
                end)
                _FPSModifier:Toggle('Constant FPS', function(p28)
                    u14.fps.constant = p28
                end)
                _FPSModifier:Box('FPS', 'number', function(p29)
                    u14.fps.value = tonumber(p29) or u14.fps.value
                end)
                _FPSModifier:Box('Realistic Range', 'number', function(p30)
                    u14.fps.realisticRange = tonumber(p30) or u14.fps.realisticRange
                end)
                _FPSCopier:Toggle('Copy FPS', function(p31)
                    u14.fps.copy = p31
                end)

                local _PlayerList2 = _FPSCopier:Dropdown('Player List', _Players:GetPlayers(), true, function(p32)
                    u14.fps.copyTarget = p32
                end)

                _Players.PlayerAdded:Connect(function()
                    _PlayerList2:Refresh(_Players:GetPlayers())
                end)
                _Players.PlayerRemoving:Connect(function()
                    _PlayerList2:Refresh(_Players:GetPlayers())
                end)
            end)()
            v23()
            v24()

            local function u37(p34, p35, p36)
                return math.clamp(p34, p35, p36)
            end
            local function u41(p38)
                local _Character = _LocalPlayer.Character

                if not _Character then
                    return u1
                end

                local _Text = _Character.Head.fpsGui[p38].Text

                return tonumber(_Text:match('%d+')) or u1
            end
            local function u44()
                local _fps = u14.fps

                if _fps.constant then
                    return u37(_fps.value, _fps.min, _fps.max)
                end
                if _fps.realistic then
                    return u37(_fps.value - math.random(0, _fps.realisticRange), _fps.min, _fps.max)
                end
                if _fps.copy then
                    local v43 = _Players[_fps.copyTarget]

                    if v43 and v43.Character then
                        return tonumber(v43.Character.Head.fpsGui.FPS.Text:match('%d+')) or _fps.value
                    end
                end

                return u41('FPS')
            end

            local v45 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
            local u46 = tonumber(v45.Head.fpsGui.Ping.Text:match('%d+')) or 200

            local function u49()
                local _ping = u14.ping

                if _ping.constant then
                    return u37(_ping.value, _ping.min, _ping.max)
                end
                if _ping.copy then
                    local v48 = _Players[_ping.copyTarget]

                    if v48 and v48.Character then
                        return tonumber(v48.Character.Head.fpsGui.Ping.Text:match('%d+')) or _ping.value
                    end
                end

                return u41('Ping')
            end
            local function v55(p50)
                local v51, v52, v53 = ipairs(getconnections(p50))

                while true do
                    local v54

                    v53, v54 = v51(v52, v53)

                    if v53 == nil then
                        break
                    end

                    v54:Disable()
                end
            end

            function getBadges()
                local v56 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
                local _CFrame = v56:WaitForChild('HumanoidRootPart').CFrame
                local v58, v59, v60 = pairs(workspace.Map.Obbies:GetChildren())

                while true do
                    local v61

                    v60, v61 = v58(v59, v60)

                    if v60 == nil then
                        break
                    end

                    _ReplicatedStorage.Obby:FireServer(v61.Name)
                    firetouchinterest(v61:WaitForChild('badge'), v56.HumanoidRootPart, 0)
                    task.wait(0.5)
                end

                v56.HumanoidRootPart.CFrame = _CFrame
            end

            v55(_boo.OnClientEvent)
            v55(_womp.OnClientEvent)
            _boo.OnClientEvent:Connect(function(p62)
                local v63 = u44()

                if v63 > 0 then
                    _kill:FireServer(p62, _RemoteEnc:InvokeServer(v63))
                end
            end)
            _womp.OnClientEvent:Connect(function(p64)
                local v65 = u49()
                local v66 = math.max(v65 - u46, 0)

                task.wait(v66 / 1000)
                _yourself:FireServer(p64)
            end)
            v3({
                title = 'Flexer V2 Loaded',
                text = 'Created by .void__',
                icon = 'rbxassetid://18911834990',
            })
        else
            v3({
                title = 'Flexer Error',
                text = 'Executor does not support "require"',
                icon = 'rbxassetid://18911855792',
            })
        end
    else
        v3({
            title = 'Flexer Error',
            text = 'Executor does not support "getconnections"',
            icon = 'rbxassetid://18911855792',
        })

        return
    end
end
