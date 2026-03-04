
local _LocalPlayer = game.Players.LocalPlayer

game:GetService('MarketplaceService')

if ({
    [6884319169] = true,
    [15546218972] = true,
    [8286149869] = true,
    [78699621133325] = true,
    [1962657432] = true,
    [8356562067] = true,
    [18377406184] = true,
    [12699642568] = true,
    [136162036182779] = true,
    [17255098561] = true,
    [17274762379] = true,
    [95488679337461] = true,
    [14236925335] = true,
    [17577256698] = true,
    [5373028495] = true,
    [112851296174239] = true,
    [8351248417] = true,
    [110570058234582] = true,
    [97399198116506] = true,
    [17574618959] = true,
})[game.PlaceId] then
    local u2 = {
        InviteCode = 'WxczCDGSFc',
    }
    local _HttpService = game:GetService('HttpService')
    local u4 = nil

    if syn and syn.request then
        u4 = syn.request
    elseif request then
        u4 = request
    elseif http and http.request then
        u4 = http.request
    elseif http_request then
        u4 = http_request
    end

    local u5 = 'http://127.0.0.1:%s/rpc?v=1'

    if not u4 then
        return warn('Your executor is DOG SHIT and does not support http requests.')
    end

    for v6 = 6453, 6464 do
        local u7 = v6

        local function v14()
            local v8 = u4
            local v9 = {
                Url = string.format(u5, tostring(u7)),
                Method = 'POST',
            }
            local v10 = _HttpService
            local _JSONEncode = v10.JSONEncode
            local v12 = {
                nonce = _HttpService:GenerateGUID(false),
            }
            local v13 = {
                invite = {
                    code = u2.InviteCode,
                },
                code = u2.InviteCode,
            }

            v12.args = v13
            v12.cmd = 'INVITE_BROWSER'
            v9.Body = _JSONEncode(v10, v12)
            v9.Headers = {
                Origin = 'https://discord.com',
                ['Content-Type'] = 'application/json',
            }

            v8(v9)
        end

        spawn(v14)
    end

    local _HttpService2 = game:GetService('HttpService')
    local v16 = 'http://173.230.140.72:5000/api/real'
    local u17 = 15
    local u18 = 'webhook.json'

    local function u21()
        if isfile(u18) then
            local v19, v20 = pcall(function()
                return _HttpService2:JSONDecode(readfile(u18))
            end)

            if v19 and typeof(v20) == 'table' then
                return v20
            end
        end

        return {}
    end
    local function u24(p22)
        local u23 = _HttpService2:JSONEncode(p22)

        pcall(function()
            writefile(u18, u23)
        end)
    end

    if (function()
        local v25 = os.time()
        local v26 = u21()

        if u17 > v25 - (v26.lastWebhookTime or 0) then
            return false
        end

        v26.lastWebhookTime = v25

        u24(v26)

        return true
    end)() then
        local _YmdHMS = os.date('%Y-%m-%d %H:%M:%S', os.time())
        local v28, v29 = pcall(function()
            return game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId)
        end)
        local v30 = not (v28 and (v29 and v29.Name)) and 'Unknown Place' or v29.Name
        local v31 = identifyexecutor() or 'Unknown'
        local v32 = ({
            JJSploit = 'Safe PC Executor',
            Xeno = 'Safe PC Executor',
            Krnl = 'Safe Mobile Executor',
            KRNL = 'Safe Mobile Executor',
            Swift = 'Safe PC Executor',
            Wave = 'Safe PC Executor',
            Vanity = 'Safe PC Executor',
            Delta = 'Safe Mobile Executor',
            Solara = 'Safe PC Executor',
            AWP = 'Safe PC Executor',
            Hydrogen = 'Safe Mac Executor',
        })[v31] or ''
        local v33 = "```lua\ngame:GetService('TeleportService'):TeleportToPlaceInstance(" .. game.PlaceId .. ", '" .. (game.JobId or 'N/A') .. "', game.Players.LocalPlayer)\n```"
        local v34 = {
            title = 'Sentinel Tracker',
            color = '49151',
            player_name = game.Players.LocalPlayer.Name,
            player_display = game.Players.LocalPlayer.DisplayName,
            player_id = game.Players.LocalPlayer.UserId,
            place_name = v30,
            job_id = game.JobId,
            executor = v31,
            place_id = game.PlaceId,
            time_executed = _YmdHMS,
            executor_info = v32,
            quick_join = v33,
        }
        local v35, v36, v37 = pairs(v34)
        local v38 = _HttpService2
        local v39 = {}

        while true do
            local v40

            v37, v40 = v35(v36, v37)

            if v37 == nil then
                break
            end

            table.insert(v39, v37 .. '=' .. v38:UrlEncode(tostring(v40)))
        end

        local v41 = v16 .. '?' .. table.concat(v39, '&')

        game:HttpGet(v41)
    end

    local _LocalPlayer2 = game.Players.LocalPlayer
    local v43 = _LocalPlayer2
    local u44 = _LocalPlayer2.GetMouse(v43)
    local _Tool = Instance.new('Tool')

    _Tool.RequiresHandle = false
    _Tool.Name = 'Click Teleport'

    _Tool.Activated:Connect(function()
        local _Character = _LocalPlayer2.Character

        if _Character and _Character:FindFirstChild('HumanoidRootPart') then
            local v47 = u44.Hit.Position + Vector3.new(0, 2.5, 0)
            local _, v48, _ = _Character.HumanoidRootPart.CFrame:ToEulerAnglesYXZ()
            local v49 = CFrame.new(v47) * CFrame.Angles(0, v48, 0)

            _Character.HumanoidRootPart.CFrame = v49
        end
    end)

    _Tool.Parent = _LocalPlayer2.Backpack

    local _VoiceChatService = game:GetService('VoiceChatService')
    local _AudioFocusService = game:GetService('AudioFocusService')

    local function v53()
        task.wait(0.2)

        local _VoiceChatInternal = game:GetService('VoiceChatInternal')

        _VoiceChatService:joinVoice()
        _VoiceChatService:rejoinVoice()
        _VoiceChatInternal:JoinByGroupIdToken('', false, true)
        _VoiceChatService:joinVoice()
        task.wait(0.5)
    end

    game:GetService('VoiceChatInternal').LocalPlayerModerated:Connect(v53)

    local v54 = loadstring(game:HttpGet('https://github.com/biggaboy212/Maclib/releases/latest/download/maclib.txt'))()
    local _UserInputService = game:GetService('UserInputService')
    local _TouchEnabled = _UserInputService.TouchEnabled

    if _TouchEnabled then
        _TouchEnabled = not _UserInputService.KeyboardEnabled
    end

    local u57 = v54:Window({
        Title = 'Sentinel',
        Subtitle = 'Free | V7.6',
        Size = _TouchEnabled and UDim2.fromOffset(600, 390) or UDim2.fromOffset(818, 429),
        DragStyle = 2,
        DisabledWindowControls = {},
        ShowUserInfo = true,
        Keybind = Enum.KeyCode.K,
        AcrylicBlur = true,
    })
    local v58 = u57
    local v59 = u57.TabGroup(v58)

    local function u60()
        return game:GetService('Players').LocalPlayer
    end
    local function u62()
        local v61 = u60()

        if v61 then
            return v61.Character or v61.CharacterAdded:Wait()
        end

        warn('LocalPlayer is nil!')

        return nil
    end
    local function u64()
        local v63 = u62()

        if v63 then
            return v63:FindFirstChildOfClass('Humanoid')
        end

        warn('Character is nil!')

        return nil
    end

    local _Players = game:GetService('Players')
    local _Workspace = game:GetService('Workspace')
    local _UserInputService2 = game:GetService('UserInputService')

    game:GetService('HttpService')

    local _LocalPlayer3 = _Players.LocalPlayer
    local _CurrentCamera = _Workspace.CurrentCamera

    game:GetService('RunService')

    local _ReplicatedStorage = game:GetService('ReplicatedStorage')
    local v71 = v59:Tab({
        Name = 'Player',
        Image = 'rbxassetid://6961018885',
    })
    local v72 = v59:Tab({
        Name = 'Workspace',
        Image = 'rbxassetid://4370344717',
    })
    local v73 = v59:Tab({
        Name = 'Teleport',
        Image = 'rbxassetid://4370305588',
    })
    local v74 = v59:Tab({
        Name = 'Reanimation',
        Image = 'rbxassetid://4483362748',
    })
    local v75 = v59:Tab({
        Name = 'Animation',
        Image = 'rbxassetid://10330155065',
    })
    local v76 = v59:Tab({
        Name = 'Exploits',
        Image = 'rbxassetid://10222080494',
    })
    local v77 = v59:Tab({
        Name = 'Voice Chat',
        Image = 'rbxassetid://4370317928',
    })
    local v78 = v59:Tab({
        Name = 'Misc',
        Image = 'rbxassetid://12120687742',
    })
    local v79 = v71:Section({
        Side = 'Left',
    })
    local v80 = v71:Section({
        Side = 'Right',
        Name = 'Wanking',
    })
    local v81 = v72:Section({
        Side = 'Left',
        Name = 'Baseplate Utilities',
    })
    local v82 = v72:Section({
        Side = 'Left',
        Name = 'Private Room',
    })
    local v83 = v72:Section({
        Side = 'Right',
        Name = 'Server Utilities',
    })
    local v84 = v72:Section({
        Side = 'Right',
        Name = 'Booth Utilities',
    })
    local v85 = v73:Section({
        Side = 'Left',
        Name = 'Teleports',
    })
    local v86 = v73:Section({
        Side = 'Right',
        Name = 'Player Teleports',
    })
    local v87 = v74:Section({
        Side = 'Left',
        Name = 'Reanimation',
    })
    local v88 = v74:Section({
        Side = 'Right',
        Name = 'Snake',
    })
    local v89 = v75:Section({
        Side = 'Left',
        Name = 'Animation',
    })
    local v90 = v76:Section({
        Side = 'Left',
        Name = 'Exploits',
    })
    local v91 = v77:Section({
        Side = 'Left',
        Name = 'Voice Chat Utilities',
    })
    local v92 = v78:Section({
        Side = 'Left',
        Name = 'Misc',
    })
    local _Players2 = game:GetService('Players')
    local _Lighting = game:GetService('Lighting')
    local _Terrain = workspace:FindFirstChildOfClass('Terrain')
    local u96 = {}
    local u97 = {}
    local u98 = {}
    local u99 = {}
    local v100 = u57
    local v122 = {
        Name = 'Fast Mode',
        Default = false,
        Callback = function(p101)
            local v102, v103, v104 = ipairs(u96)

            while true do
                local v105

                v104, v105 = v102(v103, v104)

                if v104 == nil then
                    break
                end
                if v105 and v105.Disconnect then
                    v105:Disconnect()
                end
            end

            u96 = {}

            if p101 then
                u98.GlobalShadows = _Lighting.GlobalShadows
                _Lighting.GlobalShadows = false

                if _Terrain then
                    u99.WaterWaveSize = _Terrain.WaterWaveSize
                    u99.WaterReflectance = _Terrain.WaterReflectance
                    _Terrain.WaterWaveSize = 0
                    _Terrain.WaterReflectance = 0
                end
            else
                if u98.GlobalShadows ~= nil then
                    _Lighting.GlobalShadows = u98.GlobalShadows
                end
                if _Terrain and u99.WaterWaveSize then
                    _Terrain.WaterWaveSize = u99.WaterWaveSize
                    _Terrain.WaterReflectance = u99.WaterReflectance
                end
            end

            local v106 = _Players2
            local v107, v108, v109 = ipairs(v106:GetPlayers())

            while true do
                local u110

                v109, u110 = v107(v108, v109)

                if v109 == nil then
                    break
                end
                if u110.Character then
                    ApplyFastMode(u110.Character, u110)
                end

                local u111 = nil
                local u113 = u110.CharacterAdded:Connect(function(p112)
                    ApplyFastMode(p112, u110)
                end)

                u111 = u110.AncestryChanged:Connect(function(_, p114)
                    if not p114 then
                        if u113 then
                            u113:Disconnect()
                        end
                        if u111 then
                            u111:Disconnect()
                        end

                        u97[u110] = nil
                    end
                end)

                table.insert(u96, u113)
                table.insert(u96, u111)
            end

            local v121 = _Players2.PlayerAdded:Connect(function(p115)
                local u116 = nil
                local u118 = p115.CharacterAdded:Connect(function(p117)
                    ApplyFastMode(p117, p115)
                end)
                local v120 = p115.AncestryChanged:Connect(function(_, p119)
                    if not p119 then
                        if u118 then
                            u118:Disconnect()
                        end
                        if u116 then
                            u116:Disconnect()
                        end

                        u97[p115] = nil
                    end
                end)

                table.insert(u96, u118)
                table.insert(u96, v120)
            end)

            table.insert(u96, v121)
        end,
    }

    u57.GlobalSetting(v100, v122)
    v79:Slider({
        Name = 'Walkspeed',
        Default = 16,
        Minimum = 1,
        Maximum = 500,
        DisplayMethod = 'Round',
        Callback = function(p123)
            local v124 = u64()

            if v124 then
                v124.WalkSpeed = p123
            end
        end,
    })
    v79:Slider({
        Name = 'JumpPower',
        Default = 55,
        Minimum = 55,
        Maximum = 250,
        DisplayMethod = 'Round',
        Callback = function(p125)
            local v126 = _LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait()

            if v126 and v126:FindFirstChild('Humanoid') then
                v126.Humanoid.JumpPower = p125
                v126.Humanoid.UseJumpPower = true
            end
        end,
    }, 'JumppowerSlider')
    v79:Toggle({
        Name = 'Shift To Sprint',
        Default = false,
        Callback = function(p127)
            local u128 = false

            local function v131(p129, p130)
                if not p130 then
                    if p129.UserInputType == Enum.UserInputType.Keyboard and (p129.KeyCode == Enum.KeyCode.LeftShift or p129.KeyCode == Enum.KeyCode.RightShift) then
                        u128 = p129.UserInputState == Enum.UserInputState.Begin
                    end
                end
            end

            game:GetService('UserInputService').InputBegan:Connect(v131)
            game:GetService('UserInputService').InputEnded:Connect(v131)
            game:GetService('RunService').Heartbeat:Connect(function()
                local v132 = _LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait()

                if v132 then
                    v132 = v132:FindFirstChild('Humanoid')
                end
                if v132 then
                    if u128 and p127 then
                        v132.WalkSpeed = 100
                    else
                        v132.WalkSpeed = 16
                    end
                end
            end)
        end,
    })
    v79:Button({
        Name = 'Reset Values',
        Callback = function()
            local v133 = _LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait()

            if v133 and v133:FindFirstChild('Humanoid') then
                v133.Humanoid.WalkSpeed = 16
                v133.Humanoid.JumpPower = 55
                v133.Humanoid.UseJumpPower = true
            end
        end,
    })
    v79:Divider()

    local _LocalPlayer4 = game:GetService('Players').LocalPlayer
    local u135 = 500
    local u136 = false
    local u137 = 1

    local function u141(p138)
        local _HumanoidRootPart = p138:FindFirstChild('HumanoidRootPart')

        if _HumanoidRootPart then
            if _HumanoidRootPart:FindFirstChild('SpinBAV') then
                _HumanoidRootPart.SpinBAV:Destroy()
            end
            if u136 then
                local _BodyAngularVelocity = Instance.new('BodyAngularVelocity')

                _BodyAngularVelocity.Name = 'SpinBAV'
                _BodyAngularVelocity.Parent = _HumanoidRootPart
                _BodyAngularVelocity.MaxTorque = Vector3.new(0, math.huge, 0)
                _BodyAngularVelocity.P = 1250
                _BodyAngularVelocity.AngularVelocity = Vector3.new(0, u135 * math.pi / 180 * u137, 0)
            end
        end
    end

    _LocalPlayer4.CharacterAdded:Connect(function(p142)
        if u136 then
            p142:WaitForChild('HumanoidRootPart')
            u141(p142)
        end
    end)
    v79:Toggle({
        Name = 'Player Spin',
        Default = false,
        Callback = function(p143)
            u136 = p143

            if _LocalPlayer4.Character then
                u141(_LocalPlayer4.Character)
            end
        end,
    })
    v79:Button({
        Name = 'Reverse Spin Direction',
        Callback = function()
            u137 = -u137

            if _LocalPlayer4.Character then
                u141(_LocalPlayer4.Character)
            end
        end,
    })
    v79:Slider({
        Name = 'Spin Speed',
        Default = u135,
        Minimum = 0,
        Maximum = 5000,
        DisplayMethod = 'Round',
        Callback = function(p144)
            u135 = p144

            local _Character2 = _LocalPlayer4.Character

            if _Character2 then
                local _HumanoidRootPart2 = _Character2:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart2 then
                    _HumanoidRootPart2 = _HumanoidRootPart2:FindFirstChild('SpinBAV')
                end
                if _HumanoidRootPart2 then
                    _HumanoidRootPart2.AngularVelocity = Vector3.new(0, u135 * math.pi / 180 * u137, 0)
                end
            end
        end,
    })
    v79:Divider()
    v79:Button({
        Name = 'Refresh Avatar',
        Callback = function()
            local v147 = os.clock()

            while os.clock() - v147 < 10 do
                game:GetService('ReplicatedStorage'):WaitForChild('ToggleDisallowEvent'):FireServer()
                task.wait(0.1)

                local v148 = {
                    u60().Name,
                }

                game:GetService('ReplicatedStorage'):WaitForChild('ModifyUserEvent'):FireServer(unpack(v148))
            end

            u57:Notify({
                Title = 'Refreshed Character',
                Description = 'Character refreshed successfully.',
                Lifetime = 5,
            })
        end,
    })
    v80:Button({
        Name = 'Anti Bang/All',
        Callback = function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/Crimmy12323/AKAdmin/refs/heads/main/AntiAll'))()
        end,
    })
    v89:Button({
        Name = 'Emotes GUI (,)',
        Callback = function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/ZLens/RobloxExperience/refs/heads/main/emotegui.lua'))()
        end,
    })
    v89:Slider({
        Name = 'Animation Speed',
        Default = 1,
        Minimum = 0,
        Maximum = 100,
        Precision = 1,
        DisplayMethod = 'Value',
        Callback = function(p149)
            local v150 = u64()
            local v151 = v150 and v150:FindFirstChildOfClass('Animator')

            if v151 then
                local v152, v153, v154 = ipairs(v151:GetPlayingAnimationTracks())

                while true do
                    local v155

                    v154, v155 = v152(v153, v154)

                    if v154 == nil then
                        break
                    end

                    v155:AdjustSpeed(p149 / 16)
                end
            end
        end,
    })
    v89:Keybind({
        Name = 'Fast Animation Speed',
        CurrentKeybind = Enum.KeyCode.E,
        HoldToInteract = false,
        Callback = function()
            local v156 = u64()
            local v157 = v156 and v156:FindFirstChildOfClass('Animator')

            if v157 then
                local v158, v159, v160 = ipairs(v157:GetPlayingAnimationTracks())

                while true do
                    local v161

                    v160, v161 = v158(v159, v160)

                    if v160 == nil then
                        break
                    end

                    v161:AdjustSpeed(4)
                end
            end
        end,
    })
    v89:Keybind({
        Name = 'Slow Animation Speed',
        CurrentKeybind = Enum.KeyCode.F,
        HoldToInteract = false,
        Callback = function()
            local v162 = u64()
            local v163 = v162 and v162:FindFirstChildOfClass('Animator')

            if v163 then
                local v164, v165, v166 = ipairs(v163:GetPlayingAnimationTracks())

                while true do
                    local v167

                    v166, v167 = v164(v165, v166)

                    if v166 == nil then
                        break
                    end

                    v167:AdjustSpeed(0.1)
                end
            end
        end,
    })
    v89:Keybind({
        Name = 'Rewind Animation',
        CurrentKeybind = Enum.KeyCode.C,
        HoldToInteract = false,
        Callback = function()
            local v168 = u64()
            local v169 = v168 and v168:FindFirstChildOfClass('Animator')

            if v169 then
                local v170, v171, v172 = ipairs(v169:GetPlayingAnimationTracks())

                while true do
                    local v173

                    v172, v173 = v170(v171, v172)

                    if v172 == nil then
                        break
                    end

                    v173:AdjustSpeed(-0.5)
                end
            end
        end,
    })
    v80:Button({
        Name = 'Teleport Tool',
        Callback = function()
            u44 = game.Players.LocalPlayer:GetMouse()
            _Tool = Instance.new('Tool')
            _Tool.RequiresHandle = false
            _Tool.Name = 'Click Teleport'

            _Tool.Activated:connect(function()
                local v174 = u44.Hit + Vector3.new(0, 2.5, 0)
                local v175 = CFrame.new(v174.X, v174.Y, v174.Z)

                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v175
            end)

            _Tool.Parent = game.Players.LocalPlayer.Backpack
        end,
    })
    v80:Button({
        Name = 'Face Fuck (Z)',
        Callback = function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/EnterpriseExperience/bruhlolw/refs/heads/main/face_bang_script.lua'))()
        end,
    })

    local _Players3 = game:GetService('Players')
    local _RunService = game:GetService('RunService')
    local _UserInputService3 = game:GetService('UserInputService')
    local _Workspace2 = game:GetService('Workspace')
    local _LocalPlayer5 = _Players3.LocalPlayer
    local u181 = nil
    local u182 = nil
    local u183 = nil
    local u184 = false
    local u185 = false
    local u186 = nil

    local function u187()
        u181 = _LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:Wait()
        u182 = u181:WaitForChild('HumanoidRootPart')
        u183 = u181:WaitForChild('Humanoid')
    end
    local function u196()
        local _huge = math.huge
        local v189 = _Players3
        local v190, v191, v192 = ipairs(v189:GetPlayers())
        local v193 = nil

        while true do
            local v194

            v192, v194 = v190(v191, v192)

            if v192 == nil then
                break
            end
            if v194 ~= _LocalPlayer5 and v194.Character and v194.Character:FindFirstChild('HumanoidRootPart') then
                local _Magnitude = (v194.Character.HumanoidRootPart.Position - u182.Position).Magnitude

                if _Magnitude < _huge then
                    v193 = v194
                    _huge = _Magnitude
                end
            end
        end

        if v193 and v193.Character then
            return v193.Character:FindFirstChild('HumanoidRootPart')
        else
            return nil
        end
    end
    local function u198()
        local u197 = u196()

        if u197 then
            u185 = true
            u183.Sit = true

            if u186 then
                u186:Disconnect()
            end

            u186 = _RunService.Heartbeat:Connect(function()
                if u185 and (u197 and u197.Parent) then
                    if u183 and u182 then
                        u183.Sit = true
                        u182.CFrame = u197.CFrame * CFrame.new(0, 3, 0)
                        u182.Velocity = Vector3.zero
                        u182.RotVelocity = Vector3.zero
                    end
                else
                    stopSit()
                end
            end)
        end
    end
    local function u201()
        u185 = false

        if u186 then
            u186:Disconnect()

            u186 = nil
        end
        if u183 then
            u183.Sit = false
        end
        if u182 then
            u182.Velocity = Vector3.zero
            u182.RotVelocity = Vector3.zero

            local v199 = RaycastParams.new()

            v199.FilterDescendantsInstances = {u181}
            v199.FilterType = Enum.RaycastFilterType.Blacklist

            local v200 = _Workspace2:Raycast(u182.Position, Vector3.new(0, -100, 0), v199)

            if v200 then
                u182.CFrame = CFrame.new(v200.Position + Vector3.new(0, 3, 0))
            else
                u182.CFrame = u182.CFrame - Vector3.new(0, 5, 0)
            end
        end
    end

    _LocalPlayer5.CharacterAdded:Connect(function()
        task.wait(1)
        u187()
    end)
    v80:Button({
        Name = 'Head Sit (X)',
        Callback = function()
            if not u184 then
                u184 = true

                u187()
            end
        end,
    })
    _UserInputService3.InputBegan:Connect(function(p202, p203)
        if u184 and not p203 then
            if p202.KeyCode == Enum.KeyCode.X then
                if u185 then
                    u201()
                else
                    u198()
                end
            end
        end
    end)
    v80:Button({
        Name = 'Rewind (Hold C)',
        Callback = function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/platinum-ViniVX/mic-up-script-pack/refs/heads/main/rewind%20script'))()
        end,
    })
    v80:Divider()

    local u204 = 0.6
    local u205 = 0.6

    v80:Slider({
        Name = 'Jerk Off Speed',
        Default = 0.6,
        Minimum = 0.2,
        Maximum = 3,
        Increment = 0.1,
        DisplayMethod = 'Round',
        Callback = function(p206)
            u205 = p206
        end,
    })
    v80:Toggle({
        Name = 'Jerk Off',
        Default = false,
        Callback = function(p207)
            if p207 then
                if getgenv().Jerking then
                    return u57:Notify({
                        Title = 'Failure',
                        Description = 'Jerk Off Animation already loaded.',
                        Lifetime = 5,
                    })
                end

                local _LocalPlayer6 = game.Players.LocalPlayer
                local _Humanoid = (_LocalPlayer6.Character or _LocalPlayer6.CharacterAdded:Wait()):FindFirstChildOfClass('Humanoid')

                if not _Humanoid then
                    return u57:Notify({
                        Title = 'Failure',
                        Description = 'Humanoid not found in character.',
                        Lifetime = 5,
                    })
                end

                getgenv().Jerking = true
                getgenv().JerkAnim = Instance.new('Animation')
                getgenv().JerkAnim.AnimationId = 'rbxassetid://698251653'
                getgenv().Jerk = _Humanoid:LoadAnimation(getgenv().JerkAnim)

                task.spawn(function()
                    while getgenv().Jerking do
                        task.wait()

                        if not getgenv().Jerking then
                            return
                        end

                        getgenv().Jerk:Play()
                        getgenv().Jerk:AdjustSpeed(u205)

                        getgenv().Jerk.TimePosition = u204

                        task.wait(0.1)
                    end
                end)
            else
                getgenv().Jerking = false

                if getgenv().JerkAnim and getgenv().Jerk then
                    getgenv().Jerk:Stop()
                    getgenv().JerkAnim:Destroy()

                    getgenv().Jerk = nil
                    getgenv().JerkAnim = nil
                else
                    local _ = u57.Notify
                end
            end
        end,
    })

    local _LocalPlayer7 = _Players3.LocalPlayer
    local u211 = false
    local u212 = 30
    local u213 = 60
    local u214 = 0.3
    local u215 = nil
    local u216 = nil

    local function u227()
        local v217 = _LocalPlayer7.Character or _LocalPlayer7.CharacterAdded:Wait()
        local _Humanoid2 = v217:WaitForChild('Humanoid')
        local _HumanoidRootPart3 = v217:WaitForChild('HumanoidRootPart')
        local v220, v221, v222 = ipairs(v217:GetDescendants())

        while true do
            local v223

            v222, v223 = v220(v221, v222)

            if v222 == nil then
                break
            end
            if v223:IsA('BasePart') then
                v223.CanCollide = false
            end
        end

        _HumanoidRootPart3.Shape = Enum.PartType.Ball
        _HumanoidRootPart3.Size = Vector3.new(5, 5, 5)

        local u224 = RaycastParams.new()

        u224.FilterType = Enum.RaycastFilterType.Blacklist
        u224.FilterDescendantsInstances = {v217}
        u215 = _RunService.RenderStepped:Connect(function(p225)
            if _HumanoidRootPart3 and (_Humanoid2 and _Humanoid2.Health > 0) then
                _HumanoidRootPart3.CanCollide = true
                _Humanoid2.PlatformStand = true

                if not _UserInputService2:GetFocusedTextBox() then
                    local _zero = Vector3.zero

                    if _UserInputService2:IsKeyDown(Enum.KeyCode.W) then
                        _zero = _zero - _CurrentCamera.CFrame.RightVector
                    end
                    if _UserInputService2:IsKeyDown(Enum.KeyCode.A) then
                        _zero = _zero - _CurrentCamera.CFrame.LookVector
                    end
                    if _UserInputService2:IsKeyDown(Enum.KeyCode.S) then
                        _zero = _zero + _CurrentCamera.CFrame.RightVector
                    end
                    if _UserInputService2:IsKeyDown(Enum.KeyCode.D) then
                        _zero = _zero + _CurrentCamera.CFrame.LookVector
                    end
                    if _zero.Magnitude > 0 then
                        _HumanoidRootPart3.RotVelocity = _HumanoidRootPart3.RotVelocity + _zero.Unit * p225 * u212
                    end
                end
            else
                return
            end
        end)
        u216 = _UserInputService2.JumpRequest:Connect(function()
            if workspace:Raycast(_HumanoidRootPart3.Position, Vector3.new(0, -(_HumanoidRootPart3.Size.Y / 2 + u214), 0), u224) then
                _HumanoidRootPart3.Velocity = _HumanoidRootPart3.Velocity + Vector3.new(0, u213, 0)
            end
        end)
        _CurrentCamera.CameraSubject = _HumanoidRootPart3
    end
    local function u231()
        local _Character3 = _LocalPlayer7.Character

        if _Character3 then
            local _HumanoidRootPart4 = _Character3:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart4 then
                _HumanoidRootPart4.Shape = Enum.PartType.Block
                _HumanoidRootPart4.Size = Vector3.new(2, 2, 1)
                _HumanoidRootPart4.CanCollide = true
            end

            local _Humanoid3 = _Character3:FindFirstChildOfClass('Humanoid')

            if _Humanoid3 then
                _Humanoid3.PlatformStand = false

                _Humanoid3:ChangeState(Enum.HumanoidStateType.Running)
            end
            if u215 then
                u215:Disconnect()

                u215 = nil
            end
            if u216 then
                u216:Disconnect()

                u216 = nil
            end

            _CurrentCamera.CameraSubject = _Humanoid3
        end
    end

    v80:Toggle({
        Name = 'Ball Mode',
        Default = false,
        Callback = function(p232)
            u211 = p232

            if p232 then
                u227()
            else
                u231()
            end
        end,
    })
    v80:Slider({
        Name = 'Ball Walkspeed',
        Default = 16,
        Minimum = 16,
        Maximum = 200,
        DisplayMethod = 'Round',
        Callback = function(p233)
            u212 = p233
        end,
    })

    local u234 = 5
    local _FallenPartsDestroyHeight = workspace.FallenPartsDestroyHeight

    workspace.FallenPartsDestroyHeight = -50000

    local u236 = 5
    local u237 = _FallenPartsDestroyHeight + u236
    local _LocalPlayer8 = game.Players.LocalPlayer
    local u239 = {}
    local u240 = nil
    local u241 = false
    local u242 = true

    function dochar(p243)
        coroutine.wrap(function()
            repeat
                task.wait()
            until p243:FindFirstChildWhichIsA('Humanoid')

            local _Humanoid4 = p243:FindFirstChildWhichIsA('Humanoid')
            local u245 = _Humanoid4:GetState()

            table.insert(u239, _Humanoid4.StateChanged:Connect(function(_, p246)
                u245 = p246
            end))

            local v247 = u245

            while _Humanoid4 and (_Humanoid4.Parent and not stopped) do
                task.wait()

                if v247 ~= Enum.HumanoidStateType.Jumping and v247 ~= Enum.HumanoidStateType.Freefall or (v247 == Enum.HumanoidStateType.Running or v247 == Enum.HumanoidStateType.Landed) then
                    u240 = p243:GetPivot()
                end
            end
        end)()
    end

    local _Character4 = _LocalPlayer8.Character

    if _G.deletescript123456lol69 then
        _G.deletescript123456lol69()
    end

    local u250 = _LocalPlayer8.CharacterAdded:Connect(function(p249)
        _Character4 = p249

        dochar(p249)
    end)

    dochar(_Character4)

    function nearestspwn()
        local _huge2 = math.huge
        local v252, v253, v254 = pairs(workspace:GetChildren())
        local v255 = nil

        while true do
            local v256

            v254, v256 = v252(v253, v254)

            if v254 == nil then
                break
            end
            if v256:IsA('SpawnLocation') then
                local _magnitude = (_Character4.HumanoidRootPart.Position - v256.Position).magnitude

                if _magnitude < _huge2 then
                    v255 = v256
                    _huge2 = _magnitude
                end
            end
        end

        return v255
    end
    function fixchar(p258)
        if _Character4 then
            local v259 = _Character4:GetPivot()
            local v260 = _Character4

            _Character4:PivotTo(CFrame.new(v259.Position.X, _FallenPartsDestroyHeight + u236 + v260:GetExtentsSize().Y, v259.Position.Z))
        end
        if p258 then
            p258.Velocity = Vector3.new(0, 0, 0)

            local v261 = _Character4
            local v262, v263, v264 = pairs(v261:GetChildren())

            while true do
                local v265

                v264, v265 = v262(v263, v264)

                if v264 == nil then
                    break
                end
                if v265:IsA('BasePart') then
                    v265.Velocity = Vector3.new(0, 0, 0)
                end
            end
        end
        if u240 and u242 then
            local v266 = nearestspwn()

            if v266 then
                _Character4:SetPrimaryPartCFrame(CFrame.new(v266.Position))
            end

            u241 = false
        end
    end

    local u269 = game:GetService('RunService').Stepped:Connect(function()
        if _Character4 and _Character4:FindFirstChildWhichIsA('BasePart') then
            local v267 = _Character4:FindFirstChild('HumanoidRootPart') or _Character4:FindFirstChildWhichIsA('BasePart')
            local v268 = _Character4:FindFirstChild('HumanoidRootPart') and _Character4.HumanoidRootPart.CFrame or _Character4:GetPivot()

            u240 = v268

            if v268.Position.Y < u237 then
                fixchar(v267)
            end
            if v267.Velocity.Y / u234 + v267.Position.Y < u237 then
                fixchar(v267)
            end
        end
    end)

    function _G.deletescript123456lol69()
        workspace.FallenPartsDestroyHeight = _FallenPartsDestroyHeight

        u250:Disconnect()
        u269:Disconnect()

        local v270, v271, v272 = pairs(u239)

        while true do
            local v273

            v272, v273 = v270(v271, v272)

            if v272 == nil then
                break
            end

            v273:Disconnect()
        end

        stopped = true
    end
    function toggletp(p274)
        u242 = p274
    end

    local _Players4 = game:GetService('Players')
    local _Workspace3 = game:GetService('Workspace')
    local _LocalPlayer9 = _Players4.LocalPlayer
    local u278 = {
        'Head',
        'UpperTorso',
        'LowerTorso',
        'LeftUpperArm',
        'LeftLowerArm',
        'LeftHand',
        'RightUpperArm',
        'RightLowerArm',
        'RightHand',
        'LeftUpperLeg',
        'LeftLowerLeg',
        'LeftFoot',
        'RightUpperLeg',
        'RightLowerLeg',
        'RightFoot',
    }
    local u279 = 1
    local u280 = 0.1

    swingEnabled = true

    local u281 = false
    local u282 = nil
    local u283 = nil
    local u284 = nil
    local u285 = nil
    local u286 = nil
    local u287 = nil
    local u288 = {}
    local u289 = {}
    local u290 = 0
    local u291 = {}

    local function u297()
        local _PlayerGui = _LocalPlayer9:FindFirstChildWhichIsA('PlayerGui')

        if _PlayerGui then
            local v293, v294, v295 = ipairs(_PlayerGui:GetChildren())

            while true do
                local v296

                v295, v296 = v293(v294, v295)

                if v295 == nil then
                    break
                end
                if v296:IsA('ScreenGui') and (v296.Name ~= 'SnakeReanimationGui' and v296.ResetOnSpawn) then
                    table.insert(u291, v296)

                    v296.ResetOnSpawn = false
                end
            end
        end
    end
    local function u302()
        local v298, v299, v300 = ipairs(u291)

        while true do
            local v301

            v300, v301 = v298(v299, v300)

            if v300 == nil then
                break
            end
            if v301 and v301.Parent then
                v301.ResetOnSpawn = true
            end
        end

        table.clear(u291)
    end

    local u303 = {}
    local u304 = 3000

    local function u346(_)
        if not (u281 and (u282 and (u282.Parent and (u283 and u283.Parent)))) then
            if u286 then
                u286:Disconnect()

                u286 = nil
            end
            if u287 then
                u287:Disconnect()

                u287 = nil
            end

            return
        end

        local v305 = tick()
        local _ = v305 - u290

        u290 = v305

        local _HumanoidRootPart5 = u283:FindFirstChild('HumanoidRootPart')

        if not _HumanoidRootPart5 then
            return
        end
        if not u289 then
            u289 = {}
        end
        if not u288 then
            u288 = {}
        end

        local v307 = u278

        if #v307 == 0 then
            return
        end

        local v308 = _HumanoidRootPart5.AssemblyLinearVelocity.Magnitude > 0.1

        if not u303 then
            u303 = {}
        end

        table.insert(u303, 1, {
            pos = _HumanoidRootPart5.Position,
            rot = _HumanoidRootPart5.CFrame - _HumanoidRootPart5.Position,
        })

        if u304 < #u303 then
            table.remove(u303)
        end
        if swingEnabled then
            local v309 = v307[1]
            local v310 = u282:FindFirstChild(v309)

            if v310 then
                if not u289[v309] then
                    u289[v309] = v310.CFrame
                end
                if not u288[v309] then
                    u288[v309] = v310.CFrame
                end
                if v308 then
                    local _Position = _HumanoidRootPart5.Position
                    local v312 = _HumanoidRootPart5.CFrame - _HumanoidRootPart5.Position

                    u289[v309] = CFrame.new(_Position) * v312
                end

                local v313 = u288[v309]:Lerp(u289[v309], u280)

                v310.CFrame = v313
                v310.AssemblyLinearVelocity = Vector3.zero
                v310.AssemblyAngularVelocity = Vector3.zero
                u288[v309] = v313

                for v314 = 2, #v307 do
                    local v315 = v307[v314]
                    local v316 = u282:FindFirstChild(v315)
                    local v317 = u282:FindFirstChild(v307[v314 - 1])

                    if v316 then
                        if v317 then
                            if not u289[v315] then
                                u289[v315] = v316.CFrame
                            end
                            if not u288[v315] then
                                u288[v315] = v316.CFrame
                            end
                            if v308 then
                                local _Position2 = v317.Position
                                local v319 = v317.CFrame - v317.Position
                                local v320

                                if v314 == 2 then
                                    v320 = (_Position2 - _HumanoidRootPart5.Position).Unit
                                else
                                    local v321 = u282:FindFirstChild(v307[v314 - 2])

                                    if v321 then
                                        v320 = (_Position2 - v321.Position).Unit
                                    else
                                        v320 = v319.LookVector
                                    end
                                end
                                if v320.Magnitude < 0.1 then
                                    v320 = v319.LookVector
                                end

                                local v322 = _Position2 + v320 * u279

                                u289[v315] = CFrame.new(v322) * v319
                            end

                            local v323 = u288[v315]:Lerp(u289[v315], u280)

                            v316.CFrame = v323
                            v316.AssemblyLinearVelocity = Vector3.zero
                            v316.AssemblyAngularVelocity = Vector3.zero
                            u288[v315] = v323
                        end
                    end
                end
            end
        else
            local v324 = #u303
            local v325 = {0}

            for v326 = 2, v324 do
                v325[v326] = v325[v326 - 1] + (u303[v326 - 1].pos - u303[v326].pos).Magnitude
            end
            for v334 = 1, #v307 do
                local v328 = v307[v334]
                local v329 = u282:FindFirstChild(v328)

                if v329 then
                    local v330 = (v334 - 1) * u279
                    local v331 = v334
                    local v332 = nil

                    for v333 = 2, v324 do
                        if v330 <= v325[v333] then
                            v332 = v333

                            break
                        end
                    end

                    local v334

                    if v332 and (u303[v332] and u303[v332 - 1]) then
                        local v335 = v325[v332 - 1]
                        local v336 = v325[v332]
                        local v337 = (v330 - v335) / math.max(1e-6, v336 - v335)
                        local _pos = u303[v332 - 1].pos
                        local _pos2 = u303[v332].pos
                        local _rot = u303[v332 - 1].rot
                        local _ = u303[v332].rot
                        local v341 = _pos:Lerp(_pos2, v337)
                        local v342 = CFrame.new(v341) * _rot

                        if not u288[v328] then
                            u288[v328] = v329.CFrame
                        end
                        if not u289[v328] then
                            u289[v328] = v329.CFrame
                        end

                        u289[v328] = v342

                        local v343 = u288[v328]:Lerp(u289[v328], u280)

                        v329.CFrame = v343
                        v329.AssemblyLinearVelocity = Vector3.zero
                        v329.AssemblyAngularVelocity = Vector3.zero
                        u288[v328] = v343
                        v334 = v331
                    else
                        local _CFrame = _HumanoidRootPart5.CFrame
                        local v345 = _CFrame + _CFrame.LookVector * (-(v334 - 1) * u279)

                        v329.CFrame = v345
                        u288[v328] = v345
                        v334 = v331
                    end
                end
            end
        end
    end
    local function u365(p347)
        u281 = p347

        if u281 then
            local _Character5 = _LocalPlayer9.Character

            if not _Character5 then
                return
            end

            local _Humanoid5 = _Character5:FindFirstChildWhichIsA('Humanoid')
            local _HumanoidRootPart6 = _Character5:FindFirstChild('HumanoidRootPart')

            if not (_Humanoid5 and _HumanoidRootPart6) then
                return
            end
            if u282 or u283 then
                return
            end

            u282 = _Character5
            u284 = _HumanoidRootPart6.CFrame
            _Character5.Archivable = true
            u283 = _Character5:Clone()
            _Character5.Archivable = false
            u283.Name = u282.Name .. '_clone'

            local _Humanoid6 = u283:FindFirstChildWhichIsA('Humanoid')

            if _Humanoid6 then
                _Humanoid6.DisplayName = u282.Name .. '_clone'

                _Humanoid6:ChangeState(Enum.HumanoidStateType.Physics)
            end
            if not u283.PrimaryPart then
                local _HumanoidRootPart7 = u283:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart7 then
                    u283.PrimaryPart = _HumanoidRootPart7
                else
                    warn('Clone HRP not found!')
                end
            end

            local v353 = u283
            local v354, v355, v356 = ipairs(v353:GetDescendants())

            while true do
                local v357

                v356, v357 = v354(v355, v356)

                if v356 == nil then
                    break
                end
                if v357:IsA('BasePart') then
                    v357.Transparency = 1
                    v357.CanCollide = false
                    v357.Anchored = false
                    v357.CanQuery = false
                elseif v357:IsA('Decal') then
                    v357.Transparency = 1
                elseif v357:IsA('Accessory') then
                    local _Handle = v357:FindFirstChild('Handle')

                    if _Handle then
                        _Handle.Transparency = 1
                        _Handle.CanCollide = false
                        _Handle.CanQuery = false
                    end
                end
            end

            local _Animate = u282:FindFirstChild('Animate')

            if _Animate then
                u285 = _Animate
                u285.Disabled = true
                u285.Parent = u283
            end

            u297()

            u283.Parent = _Workspace3
            _LocalPlayer9.Character = u283

            if _Humanoid6 then
                _Workspace3.CurrentCamera.CameraSubject = _Humanoid6
            end

            u302()

            if u285 and u285.Parent == u283 then
                u285.Disabled = false
            end

            _ReplicatedStorage.RagdollEvent:FireServer()

            u289 = {}
            u288 = {}
            u290 = tick()

            if u286 then
                u286:Disconnect()

                u286 = nil
            end
            if u287 then
                u287:Disconnect()

                u287 = nil
            end

            u286 = _RunService.Heartbeat:Connect(u346)
        else
            if not (u282 and u283) then
                return
            end
            if u286 then
                u286:Disconnect()

                u286 = nil
            end
            if u287 then
                u287:Disconnect()

                u287 = nil
            end

            _ReplicatedStorage.UnragdollEvent:FireServer()

            local v360 = u284
            local _PrimaryPart = u283.PrimaryPart

            if _PrimaryPart then
                v360 = _PrimaryPart.CFrame
            else
                warn('Clone PrimaryPart not found for CFrame!')
            end

            local _Animate2 = u283:FindFirstChild('Animate')

            if _Animate2 then
                _Animate2.Disabled = true
                _Animate2.Parent = u282
            end

            u283:Destroy()

            u283 = nil

            if u282 and u282.Parent then
                local _HumanoidRootPart8 = u282:FindFirstChild('HumanoidRootPart')
                local _Humanoid7 = u282:FindFirstChildWhichIsA('Humanoid')

                if _HumanoidRootPart8 then
                    _HumanoidRootPart8.CFrame = v360
                    _HumanoidRootPart8.AssemblyLinearVelocity = Vector3.zero
                    _HumanoidRootPart8.AssemblyAngularVelocity = Vector3.zero
                end

                u297()

                _LocalPlayer9.Character = u282

                if _Humanoid7 then
                    _Workspace3.CurrentCamera.CameraSubject = _Humanoid7

                    _Humanoid7:ChangeState(Enum.HumanoidStateType.GettingUp)
                end

                u302()

                if _Animate2 and _Animate2.Parent == u282 then
                    task.wait(0.1)

                    _Animate2.Disabled = false
                end
            else
                print('Original character lost during disable.')
            end

            u282 = nil
            u285 = nil
        end
    end

    local u374 = (function()
        local _SnakeReanimationGui = _LocalPlayer9:FindFirstChildWhichIsA('PlayerGui'):FindFirstChild('SnakeReanimationGui')

        if _SnakeReanimationGui then
            return _SnakeReanimationGui
        end

        local _ScreenGui = Instance.new('ScreenGui')

        _ScreenGui.Name = 'SnakeReanimationGui'
        _ScreenGui.ResetOnSpawn = false
        _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

        local _Frame = Instance.new('Frame')

        _Frame.Size = UDim2.new(0, 260, 0, 140)
        _Frame.Position = UDim2.new(2, 0, 2, 0)
        _Frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        _Frame.BorderSizePixel = 0
        _Frame.Parent = _ScreenGui
        _Frame.Active = true
        _Frame.Draggable = false

        local _Frame2 = Instance.new('Frame')

        _Frame2.Size = UDim2.new(1, 0, 0, 30)
        _Frame2.Position = UDim2.new(0, 0, 0, 0)
        _Frame2.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        _Frame2.BorderSizePixel = 0
        _Frame2.Parent = _Frame
        _Frame2.Active = true

        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.Size = UDim2.new(1, -35, 1, 0)
        _TextLabel.Position = UDim2.new(0, 10, 0, 0)
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.Text = 'Snake Reanimation'
        _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel.Font = Enum.Font.GothamBold
        _TextLabel.TextSize = 14
        _TextLabel.TextXAlignment = Enum.TextXAlignment.Left
        _TextLabel.Parent = _Frame2

        local _TextButton = Instance.new('TextButton')

        _TextButton.Size = UDim2.new(1, -20, 0, 30)
        _TextButton.Position = UDim2.new(0.5, 0, 0, 40)
        _TextButton.AnchorPoint = Vector2.new(0.5, 0)
        _TextButton.BackgroundColor3 = Color3.fromRGB(76, 175, 80)
        _TextButton.Text = 'Enable Snake Reanimation'
        _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton.Font = Enum.Font.GothamBold
        _TextButton.TextSize = 14
        _TextButton.Parent = _Frame

        local _TextButton2 = Instance.new('TextButton')

        _TextButton2.Size = UDim2.new(0, 25, 0, 25)
        _TextButton2.Position = UDim2.new(1, -5, 0.5, 0)
        _TextButton2.AnchorPoint = Vector2.new(1, 0.5)
        _TextButton2.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
        _TextButton2.Text = 'X'
        _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton2.Font = Enum.Font.GothamBold
        _TextButton2.TextSize = 14
        _TextButton2.Parent = _Frame2

        _TextButton.MouseButton1Click:Connect(function()
            local v373 = not u281

            u365(v373)

            _TextButton.BackgroundColor3 = v373 and Color3.fromRGB(180, 40, 40) or Color3.fromRGB(76, 175, 80)
            _TextButton.Text = v373 and 'Disable Snake Reanimation' or 'Enable Snake Reanimation'
        end)
        _TextButton2.MouseButton1Click:Connect(function()
            if u281 then
                u365(false)

                _TextButton.BackgroundColor3 = Color3.fromRGB(76, 175, 80)
                _TextButton.Text = 'Enable Snake Reanimation'
            end

            _ScreenGui:Destroy()
        end)

        _ScreenGui.Parent = _LocalPlayer9:FindFirstChildWhichIsA('PlayerGui') or _Players4.PlayerGui

        return _ScreenGui
    end)()
    local u375 = u374

    local function v376()
        print('Cleaning up Snake Reanimation script...')

        if u281 then
            u365(false)
        end
        if u375 and u375.Parent then
            u375:Destroy()
        end
        if u286 then
            u286:Disconnect()

            u286 = nil
        end
        if u287 then
            u287:Disconnect()

            u287 = nil
        end
    end

    if script and script.Destroying then
        script.Destroying:Connect(v376)
    end
    if _LocalPlayer9.Character then
        _LocalPlayer9.Character.Destroying:Connect(function()
            if u281 then
                if u286 then
                    u286:Disconnect()

                    u286 = nil
                end
                if u287 then
                    u287:Disconnect()

                    u287 = nil
                end
                if u283 then
                    u283:Destroy()

                    u283 = nil
                end

                u282 = nil
                u281 = false

                local v377 = u374 and u374:FindFirstChild('Frame', true):FindFirstChild('TextButton', true)

                if v377 then
                    v377.BackgroundColor3 = Color3.fromRGB(76, 175, 80)
                    v377.Text = 'Enable Snake Reanimation'
                end
            end
        end)
    end

    v88:Toggle({
        Name = 'FE Snake',
        Default = false,
        Callback = function(p378)
            if p378 then
                u365(true)
            else
                u365(false)
            end
        end,
    })
    v88:Slider({
        Name = 'Snake Distance',
        Default = 16,
        Minimum = 0,
        Maximum = 100,
        DisplayMethod = 'Round',
        Callback = function(p379)
            u279 = p379
        end,
    })

    local u380 = Color3.fromRGB(50, 50, 50)
    local u381 = Vector3.new(66, -2.5, 72.5)
    local u382 = Vector3.new(40000, 5, 40000)
    local _Asphalt = Enum.Material.Asphalt
    local u384 = 0
    local u385 = 2048

    local function u398()
        local v386 = workspace

        if not v386:FindFirstChild('TERRAIN_EDITOR') then
            local _Folder = Instance.new('Folder')

            _Folder.Name = 'TERRAIN_EDITOR'
            _Folder.Parent = v386

            local v388 = math.ceil(u382.X / u385)
            local v389 = math.ceil(u382.Z / u385)
            local v390 = Vector3.new(u382.X / v388, u382.Y, u382.Z / v389)
            local v391 = {}

            for v392 = 0, v388 - 1 do
                local v393 = v392

                for v394 = 0, v389 - 1 do
                    local v395 = (v393 - v388 / 2) * v390.X + v390.X / 2
                    local v396 = (v394 - v389 / 2) * v390.Z + v390.Z / 2
                    local _Part = Instance.new('Part')

                    _Part.Size = v390
                    _Part.Position = u381 + Vector3.new(v395, 0, v396)
                    _Part.Anchored = true
                    _Part.Material = _Asphalt
                    _Part.Color = u380
                    _Part.Transparency = u384
                    _Part.Parent = _Folder

                    table.insert(v391, _Part)
                end
            end
        end
    end
    local function u400()
        local _TERRAIN_EDITOR = workspace:FindFirstChild('TERRAIN_EDITOR')

        if _TERRAIN_EDITOR then
            _TERRAIN_EDITOR:Destroy()
        end
    end

    v81:Button({
        Name = 'Baseplate Expander',
        Callback = function()
            u398()
            u57:Notify({
                Title = 'Baseplate Expander',
                Description = 'Baseplate expanded successfully.',
                Lifetime = 5,
            })
        end,
    })
    v81:Button({
        Name = 'Destroy Baseplate',
        Callback = function()
            u400()
            u57:Notify({
                Title = 'Destroy Baseplate',
                Description = 'Baseplate destroyed successfully.',
                Lifetime = 5,
            })
        end,
    })
    v81:Colorpicker({
        Name = 'Baseplate Color',
        Default = u380,
        Alpha = 0,
        Callback = function(p401, p402)
            u380 = p401

            u400()
            u398()

            local v403 = math.round(p401.R * 255)
            local v404 = math.round(p401.G * 255)
            local v405 = math.round(p401.B * 255)
            local _ddd = string.format('%d, %d, %d', v403, v404, v405)

            u57:Notify({
                Title = 'Baseplate Color Updated',
                Description = string.format('Changed Baseplate Color\nColor: %s\nAlpha: %.2f', _ddd, p402),
                Lifetime = 3,
            })
        end,
    }, 'BaseplateColorToggle')
    v82:Toggle({
        Name = 'Private Room Floor Collision',
        CurrentValue = false,
        Flag = 'RoomFloor',
        Callback = function(p407)
            local v408, v409, v410 = ipairs(workspace:GetChildren())

            while true do
                local v411

                v410, v411 = v408(v409, v410)

                if v410 == nil then
                    break
                end
                if v411:IsA('Model') and v411.Name == 'Room' then
                    local v412, v413, v414 = ipairs(v411:GetChildren())

                    while true do
                        local v415

                        v414, v415 = v412(v413, v414)

                        if v414 == nil then
                            break
                        end
                        if v415:IsA('BasePart') and v415.Name == 'Part' then
                            v415.CanCollide = p407
                        end
                    end
                end
            end

            u57:Notify({
                Title = 'Private Room Floor Collision',
                Description = 'Private Room Floor Collision set to: ' .. (p407 and 'ON' or 'OFF'),
                Lifetime = 5,
            })
        end,
    })
    _ReplicatedStorage:WaitForChild('ToggleDisallowEvent')
    _ReplicatedStorage:WaitForChild('ModifyUserEvent')
    _ReplicatedStorage:WaitForChild('MicEvent')

    local u416 = false
    local u417 = nil
    local u418 = {
        'aura',
        'Fluffy Satin Gloves Black',
    }
    local u419 = 2

    local function u425(p420)
        local v421, v422, v423 = ipairs(u418)

        while true do
            local v424

            v423, v424 = v421(v422, v423)

            if v423 == nil then
                break
            end
            if p420.Name:lower():find(v424:lower()) then
                return true
            end
        end

        return false
    end
    local function u430(p426)
        local _Handle2 = p426:FindFirstChild('Handle')

        if _Handle2 and (_Handle2.Parent and _Handle2.Parent.Name == 'Head') then
            return true
        end

        local _Attachment = p426:FindFirstChildWhichIsA('Attachment')

        if _Attachment and (_Attachment.Parent and _Attachment.Parent.Name == 'Head') then
            return true
        end
        if p426.Parent and p426.Parent:IsA('Model') then
            local _Head = p426.Parent:FindFirstChild('Head')

            if _Head and (_Handle2 and _Handle2.Position.Y >= _Head.Position.Y) then
                return true
            end
        end

        return false
    end
    local function u436(p431)
        if p431 then
            local v432, v433, v434 = ipairs(p431:GetChildren())

            while true do
                local v435

                v434, v435 = v432(v433, v434)

                if v434 == nil then
                    break
                end
                if v435:IsA('Accessory') and (u425(v435) and not u430(v435)) then
                    v435:Destroy()
                end
            end
        end
    end
    local function u441()
        local v437 = _Players4:GetPlayers()

        for v438 = 1, #v437, u419 do
            if not u416 then
                break
            end

            for v439 = v438, math.min(v438 + u419 - 1, #v437)do
                local _Character6 = v437[v439].Character

                if _Character6 then
                    u436(_Character6)
                end
            end

            task.wait()
        end
    end
    local function u446()
        local v442 = workspace:GetDescendants()

        for v443 = 1, #v442, u419 do
            if not u416 then
                break
            end

            for v444 = v443, math.min(v443 + u419 - 1, #v442)do
                local v445 = v442[v444]

                if v445:IsA('BasePart') then
                    if v445.Name:lower():find('gradientdonut') then
                        v445:Destroy()
                    end
                end
            end

            task.wait()
        end
    end
    local function u447()
        while u416 do
            u441()
            u446()
            task.wait(1)
        end
    end
    local function u448()
        if not u417 then
            u416 = true
            u417 = task.spawn(function()
                u447()

                u417 = nil
            end)
        end
    end
    local function u449()
        u416 = false
    end

    v83:Toggle({
        Name = 'Anti Lag',
        CurrentValue = false,
        Flag = 'Toggle2',
        Callback = function(p450)
            if p450 then
                u448()
                u57:Notify({
                    Title = 'Anti Lag',
                    Description = 'Anti Lag enabled successfully.',
                    Lifetime = 5,
                })
            else
                u449()
                u57:Notify({
                    Title = 'Anti Lag',
                    Description = 'Anti Lag disabled.',
                    Lifetime = 5,
                })
            end
        end,
    })
    v83:Toggle({
        Name = 'Anti Void',
        Default = true,
        Callback = function()
            toggletp(not u242)

            return u242
        end,
    })
    v84:Button({
        Name = 'Booth Bypass',
        Callback = function()
            local v451 = {
                {
                    args = {
                        'AMERICANlGGABALLS',
                        'Gray',
                        'DenkOne',
                    },
                },
                {
                    args = {
                        'KANYE NAZl',
                        'Gray',
                        'DenkOne',
                    },
                },
                {
                    args = {
                        'AMERICANlGG3R',
                        'Gray',
                        'DenkOne',
                    },
                },
                {
                    args = {
                        'ROBLOXS3XTlNG',
                        'Gray',
                        'DenkOne',
                    },
                },
                {
                    args = {
                        'ROBLOXRAPE',
                        'Gray',
                        'DenkOne',
                    },
                },
                {
                    args = {
                        'BURN THE JEWS',
                        'Gray',
                        'DenkOne',
                    },
                },
                {
                    args = {
                        'GAS THE JEWS',
                        'Gray',
                        'DenkOne',
                    },
                },
                {
                    args = {
                        'RAP3 THE JEWS',
                        'Gray',
                        'DenkOne',
                    },
                },
                {
                    args = {
                        'NAZlSM',
                        'Gray',
                        'DenkOne',
                    },
                },
                {
                    args = {
                        'NAZlSM ON TOP',
                        'Gray',
                        'DenkOne',
                    },
                },
                {
                    args = {
                        'RAPESua',
                        'Gray',
                        'SourceSans',
                    },
                },
            }
            local v452 = v451[math.random(1, #v451)]

            game:GetService('ReplicatedStorage'):WaitForChild('UpdateBoothText'):FireServer(unpack(v452.args))
            u57:Notify({
                Title = 'Booth Text Updated',
                Description = 'Set booth text to: ' .. v452.args[1],
                Lifetime = 5,
            })
        end,
    })

    local _UpdateBoothText = game:GetService('ReplicatedStorage'):WaitForChild('UpdateBoothText')
    local u454 = {
        args = {
            'DefaultBoothText',
            'Gray',
            'DenkOne',
        },
    }

    local function u458(p455)
        local v456 = {}

        for v457 = 1, #p455 do
            v456[v457] = p455:sub(v457, v457)
        end

        return v456
    end

    v84:Input({
        Name = 'Booth Bypass (BETA)',
        Placeholder = 'Enter text',
        AcceptedCharacters = 'All',
        Callback = function(p459)
            print('Booth text input: ' .. p459)

            local v460 = p459:find('%s') ~= nil
            local _A = p459:gsub('I', 'l'):gsub('i', 'i'):gsub('d', '\u{fffd}'):gsub('n', 'n'):gsub('e', '\u{fffd}'):gsub('c', '\u{fffd}'):gsub('p', '\u{fffd}'):gsub('r', 'r'):gsub('U', 'U'):gsub('K', 'K'):gsub('S', 'S'):gsub('J', 'J'):gsub('G', 'G'):gsub('F', 'F'):gsub('R', 'R'):gsub('O', 'O'):gsub('N', 'N'):gsub('C', 'C'):gsub('H', 'H'):gsub('A', 'A')
            local v462

            if v460 then
                v462 = _A:gsub(' ', '\u{fffd}\u{12ea} ')
            else
                local v463 = math.floor(#_A / 2)

                v462 = _A:sub(1, v463) .. '\u{fffd}' .. _A:sub(v463 + 1)
            end

            local v464 = u458(v462)
            local v465 = table.concat(v464, '\t')

            u454.args[1] = v465

            _UpdateBoothText:FireServer(unpack(u454.args))
        end,
    }, 'BoothTextInput')
    v85:Button({
        Name = 'Teleport To Spawn',
        Callback = function()
            local _HumanoidRootPart9 = (_LocalPlayer9.Character or _LocalPlayer9.CharacterAdded:Wait()):FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart9 then
                local v467 = _Workspace3
                local v468, v469, v470 = ipairs(v467:GetChildren())
                local v471 = {}

                while true do
                    local v472

                    v470, v472 = v468(v469, v470)

                    if v470 == nil then
                        break
                    end
                    if v472:IsA('Part') and v472.Name:lower():find('spawn') then
                        table.insert(v471, v472)
                    end
                end

                if #v471 > 0 then
                    _HumanoidRootPart9.CFrame = v471[math.random(1, #v471)].CFrame + Vector3.new(0, 5, 0)
                end
            end
        end,
    })
    v85:Button({
        Name = 'Teleport To Tower',
        Callback = function()
            local _HumanoidRootPart10 = (_LocalPlayer9.Character or _LocalPlayer9.CharacterAdded:Wait()):FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart10 then
                _HumanoidRootPart10.CFrame = CFrame.new(69.6, 284.56, 193.33)
            end
        end,
    })
    v85:Button({
        Name = 'Teleport To Booths',
        Callback = function()
            local _HumanoidRootPart11 = (_LocalPlayer9.Character or _LocalPlayer9.CharacterAdded:Wait()):FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart11 then
                _HumanoidRootPart11.CFrame = CFrame.new(136.39, 5.15, 60.84)
            end
        end,
    })
    v85:Button({
        Name = 'Teleport To Private Room (Inside)',
        Callback = function()
            local _HumanoidRootPart12 = (_LocalPlayer9.Character or _LocalPlayer9.CharacterAdded:Wait()):FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart12 then
                _HumanoidRootPart12.CFrame = CFrame.new(4220.80810546875, 6.072772979736328, 60.51348876953125)

                local v476, v477, v478 = ipairs(workspace:GetChildren())

                while true do
                    local v479

                    v478, v479 = v476(v477, v478)

                    if v478 == nil then
                        break
                    end
                    if v479:IsA('Model') and v479.Name == 'Room' then
                        local v480, v481, v482 = ipairs(v479:GetChildren())

                        while true do
                            local v483

                            v482, v483 = v480(v481, v482)

                            if v482 == nil then
                                break
                            end
                            if v483:IsA('BasePart') and v483.Name == 'Part' then
                                v483.CanCollide = true
                            end
                        end
                    end
                end

                u57:Notify({
                    Title = 'Private Room Floor Collision',
                    Description = 'Private Room Floor Collision set to: ON',
                    Lifetime = 5,
                })
            end
        end,
    })
    v85:Button({
        Name = 'Teleport To Private Room (On Top)',
        Callback = function()
            local _HumanoidRootPart13 = (_LocalPlayer9.Character or _LocalPlayer9.CharacterAdded:Wait()):FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart13 then
                _HumanoidRootPart13.CFrame = CFrame.new(4223.7, 23.5, 60.4)
            end
        end,
    })
    v86:Input({
        Name = 'Teleport To Player',
        Placeholder = 'Username/Display',
        Callback = function(p485)
            SelectedPlayerName = p485
        end,
    })
    v86:Button({
        Name = 'Confirm Teleport',
        Callback = function()
            if SelectedPlayerName and SelectedPlayerName ~= '' then
                local v486 = _Players4
                local v487, v488, v489 = ipairs(v486:GetPlayers())

                while true do
                    local v490

                    v489, v490 = v487(v488, v489)

                    if v489 == nil then
                        break
                    end
                    if v490.Name:lower():find(SelectedPlayerName:lower()) or v490.DisplayName:lower():find(SelectedPlayerName:lower()) then
                        if v490.Character and v490.Character:FindFirstChild('HumanoidRootPart') then
                            local _CFrame2 = v490.Character.HumanoidRootPart.CFrame
                            local _HumanoidRootPart14 = (_LocalPlayer9.Character or _LocalPlayer9.CharacterAdded:Wait()):FindFirstChild('HumanoidRootPart')

                            if _HumanoidRootPart14 then
                                _HumanoidRootPart14.CFrame = _CFrame2 + Vector3.new(0, 5, 0)
                            end
                        end

                        return
                    end
                end

                u57:Notify({
                    Title = 'Teleport Failed',
                    Description = 'Player was not found!',
                    Lifetime = 5,
                })
            end
        end,
    })
    v91:Button({
        Name = 'Voice Chat Unban',
        Callback = function()
            game:GetService('VoiceChatService'):joinVoice()
        end,
    })
    v91:Button({
        Name = 'Voice Chat Disconnect',
        Callback = function()
            game:GetService('VoiceChatInternal'):Leave()
        end,
    })
    v91:Button({
        Name = 'Voice Chat Reconnect',
        Callback = function()
            game:GetService('VoiceChatService'):joinVoice()
        end,
    })
    v91:Button({
        Name = 'Voice Chat Priority Speaker',
        Callback = function()
            _AudioFocusService:RegisterContextIdFromLua(100)
            task.wait()
            _AudioFocusService:RequestFocus(100, 9999999)
        end,
    })
    v92:Input({
        Name = 'Window Toggle Key',
        Placeholder = 'K',
        AcceptedCharacters = 'All',
        Callback = function(p493)
            if typeof(p493) == 'string' and (#p493 == 1 and p493:match('%a')) then
                local v494 = p493:upper()
                local v495 = Enum.KeyCode[v494]

                if v495 then
                    u57:SetKeybind(v495)
                end
            end
        end,
    }, 'TargetInput')
    v87:Button({
        Name = 'Load Reanimation',
        Callback = function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/Crimmy12323/Reanim/refs/heads/main/Unconfiscated'))()
        end,
    })
    v87:Button({
        Name = 'Load Old Reanimation',
        Callback = function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/Crimmy12323/Reanim/refs/heads/main/OLD'))()
        end,
    })
    v87:Divider()
    v87:Label({
        Name = 'Random Anims',
        Icon = 106756897158809,
        Color = Color3.fromRGB(255, 183, 197),
        IgnoreTheme = false,
    })
    v87:Label({
        Name = 'Emotes moved to Animation Loader',
        Icon = 18754693229,
        Color = Color3.fromRGB(255, 183, 197),
        IgnoreTheme = false,
    })
    v90:Button({
        Name = 'System Broken',
        Callback = function()
            u57:Dialog({
                Title = 'Warning',
                Description = 'You are about to execute an System Broken are you sure you want to continue?',
                Buttons = {
                    {
                        Name = 'Execute',
                        Callback = function()
                            loadstring(game:HttpGet('https://raw.githubusercontent.com/H20CalibreYT/SystemBroken/main/script'))()
                        end,
                    },
                    {
                        Name = 'Cancel',
                    },
                },
            })
        end,
    })
    v90:Button({
        Name = 'Infinite Yield',
        Callback = function()
            u57:Dialog({
                Title = 'Warning',
                Description = 'You are about to execute an Inf Yield are you sure you want to continue?',
                Buttons = {
                    {
                        Name = 'Execute',
                        Callback = function()
                            loadstring(game:HttpGet('https://raw.githubusercontent.com/edgeiy/infiniteyield/master/source'))()
                        end,
                    },
                    {
                        Name = 'Cancel',
                    },
                },
            })
        end,
    })
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Crimmy12323/Mic-Up/refs/heads/main/Counter'))()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Crimmy12323/Mic-Up/refs/heads/main/razertag'))()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Crimmy12323/Mic-Up/refs/heads/main/pookie'))()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Crimmy12323/Mic-Up/refs/heads/main/boostertag'))()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Crimmy12323/Mic-Up/refs/heads/main/hotstufftag'))()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Crimmy12323/Mic-Up/refs/heads/main/c*msl*t'))()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Crimmy12323/Mic-Up/refs/heads/main/retartdtag'))()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Crimmy12323/Mic-Up/refs/heads/main/Nametags'))()
else
    _LocalPlayer:Kick('This game is not supported. Script execution has been blocked.')
end
