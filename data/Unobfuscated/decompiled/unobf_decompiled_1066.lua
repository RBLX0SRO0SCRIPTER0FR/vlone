
local _LocalPlayer = game.Players.LocalPlayer

if ({
    ['@jjhh1221'] = true,
    ['@bokcu999'] = true,
    ['@Sondestan_warden220'] = true,
    ['@supersoapy1234'] = true,
    ['@Tolga_0956'] = true,
    ['@NGxReazyy'] = true,
    ['@StrongUniverse_ydk'] = true,
    ['@ZaynWrtx'] = true,
    ['@J0seph_h1'] = true,
    ['@ahmetmamaut'] = true,
    ['@merocan12303'] = true,
    ['@Yusuf213244'] = true,
    Mynoob2400 = true,
    [''] = true,
    [''] = true,
    [''] = true,
    [''] = true,
    [''] = true,
    [''] = true,
    [''] = true,
    [''] = true,
    [''] = true,
    [''] = true,
    [''] = true,
    [''] = true,
    [''] = true,
    [''] = true,
    ['@User28'] = true,
    ['@User29'] = true,
    ['@User30'] = true,
    ['@User31'] = true,
    ['@User32'] = true,
    ['@User33'] = true,
    ['@User34'] = true,
    ['@User35'] = true,
    ['@User36'] = true,
    ['@User37'] = true,
    ['@User38'] = true,
    ['@User39'] = true,
    ['@User40'] = true,
    ['@User41'] = true,
    ['@User42'] = true,
    ['@User43'] = true,
    ['@User44'] = true,
    ['@User45'] = true,
    ['@User46'] = true,
    ['@User47'] = true,
    ['@User48'] = true,
    ['@User49'] = true,
    ['@User50'] = true,
})['@' .. _LocalPlayer.Name] then
    local _GeridnsSoNDeStaNOnTop = loadstring(game:HttpGet('https://raw.githubusercontent.com/Byhalis/Gui-v8/main/v2'))():AddWindow('Geri d\u{f6}n\u{fc}s | SoNDeStaN On Top', {
        main_color = Color3.fromRGB(150, 25, 25),
        min_size = Vector2.new(580, 750),
        can_resize = false,
    })
    local v3, v4, v5 = pairs(game:GetDescendants())

    while true do
        local v6

        v5, v6 = v3(v4, v5)

        if v5 == nil then
            break
        end
        if v6.Name == 'RobloxForwardPortals' then
            v6:Destroy()
        end
    end

    game.DescendantAdded:Connect(function(p7)
        if p7.Name == 'RobloxForwardPortals' then
            p7:Destroy()
        end
    end)

    local _Main = _GeridnsSoNDeStaNOnTop:AddTab('Main')
    local _Killing = _GeridnsSoNDeStaNOnTop:AddTab('Killing')
    local _Specs = _GeridnsSoNDeStaNOnTop:AddTab('Specs')
    local _PetShop = _GeridnsSoNDeStaNOnTop:AddTab('Pet Shop')
    local _Farming = _GeridnsSoNDeStaNOnTop:AddTab('Farming')
    local _Stats = _GeridnsSoNDeStaNOnTop:AddTab('Stats')
    local _Teleports = _GeridnsSoNDeStaNOnTop:AddTab('Teleports')
    local _Credits = _GeridnsSoNDeStaNOnTop:AddTab('Credits')

    _Main:AddLabel('Settings:').TextSize = 23

    local u16 = 125

    _Main:AddTextBox('Speed', function(p17)
        u16 = tonumber(p17) or 125

        if getgenv().AutoSpeed and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
            game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = u16
        end
    end, {
        clear = false,
        default = '125',
        placeholder = 'Enter Speed...',
    })
    _Main:AddSwitch('Set', function(p18)
        getgenv().AutoSpeed = p18

        while getgenv().AutoSpeed do
            if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
                game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = u16
            end

            task.wait()
        end
    end)
    game.Players.LocalPlayer.CharacterAdded:Connect(function(p19)
        if getgenv().AutoSpeed then
            p19:WaitForChild('Humanoid').WalkSpeed = u16
        end
    end)

    local u20 = 2

    _Main:AddTextBox('Size', function(p21)
        u20 = tonumber(p21) or 2

        if getgenv().AutoSize then
            game:GetService('ReplicatedStorage').rEvents.changeSpeedSizeRemote:InvokeServer('changeSize', u20)
        end
    end, {
        clear = false,
        default = '2',
        placeholder = 'Enter Size...',
    })
    _Main:AddSwitch('Set', function(p22)
        getgenv().AutoSize = p22

        while getgenv().AutoSize do
            game:GetService('ReplicatedStorage').rEvents.changeSpeedSizeRemote:InvokeServer('changeSize', u20)
            task.wait(0.1)
        end
    end)

    _Main:AddLabel('\u{fffd}mportant').TextSize = 23

    local u23 = true
    local u24 = nil

    local function u26()
        if not u24 then
            local _VirtualUser = game:GetService('VirtualUser')

            u24 = game.Players.LocalPlayer.Idled:Connect(function()
                _VirtualUser:Button2Down(Vector2.new(), workspace.CurrentCamera.CFrame)
                task.wait(1)
                _VirtualUser:Button2Up(Vector2.new(), workspace.CurrentCamera.CFrame)
            end)
        end
    end

    if u23 then
        u26()
    end

    _Main:AddSwitch('Anti AFK', function(p27)
        u23 = p27

        if p27 then
            u26()
        elseif u24 then
            u24:Disconnect()

            u24 = nil
        end
    end, u23)

    local u28 = {}
    local u29 = 2048
    local u30 = Vector3.new(-2, -9.5, -2)
    local u31 = math.ceil(50000 / u29)

    local function u39()
        for v32 = 0, u31 - 1 do
            local v33 = v32

            for v34 = 0, u31 - 1 do
                local _Part = Instance.new('Part')

                _Part.Size = Vector3.new(u29, 1, u29)
                _Part.Position = u30 + Vector3.new(v33 * u29, 0, v34 * u29)
                _Part.Anchored = true
                _Part.Transparency = 1
                _Part.CanCollide = true
                _Part.Name = 'Part_Side_' .. v33 .. '_' .. v34
                _Part.Parent = workspace

                table.insert(u28, _Part)

                local _Part2 = Instance.new('Part')

                _Part2.Size = Vector3.new(u29, 1, u29)
                _Part2.Position = u30 + Vector3.new(-v33 * u29, 0, v34 * u29)
                _Part2.Anchored = true
                _Part2.Transparency = 1
                _Part2.CanCollide = true
                _Part2.Name = 'Part_LeftRight_' .. v33 .. '_' .. v34
                _Part2.Parent = workspace

                table.insert(u28, _Part2)

                local _Part3 = Instance.new('Part')

                _Part3.Size = Vector3.new(u29, 1, u29)
                _Part3.Position = u30 + Vector3.new(-v33 * u29, 0, -v34 * u29)
                _Part3.Anchored = true
                _Part3.Transparency = 1
                _Part3.CanCollide = true
                _Part3.Name = 'Part_UpLeft_' .. v33 .. '_' .. v34
                _Part3.Parent = workspace

                table.insert(u28, _Part3)

                local _Part4 = Instance.new('Part')

                _Part4.Size = Vector3.new(u29, 1, u29)
                _Part4.Position = u30 + Vector3.new(v33 * u29, 0, -v34 * u29)
                _Part4.Anchored = true
                _Part4.Transparency = 1
                _Part4.CanCollide = true
                _Part4.Name = 'Part_UpRight_' .. v33 .. '_' .. v34
                _Part4.Parent = workspace

                table.insert(u28, _Part4)
            end
        end
    end
    local function u44()
        local v40, v41, v42 = ipairs(u28)

        while true do
            local v43

            v42, v43 = v40(v41, v42)

            if v42 == nil then
                break
            end
            if v43 and v43.Parent then
                v43.CanCollide = false
            end
        end
    end

    _Main:AddSwitch('Walk On Water', function(p45)
        if p45 then
            u39()
        else
            u44()
        end
    end)
    _Main:AddSwitch('Hide Pets', function(p46)
        if p46 then
            game:GetService('ReplicatedStorage').rEvents.showPetsEvent:FireServer('hidePets')
        else
            game:GetService('ReplicatedStorage').rEvents.showPetsEvent:FireServer('showPets')
        end
    end)

    local u47 = false
    local _LocalPlayer2 = game.Players.LocalPlayer
    local u49 = _LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()
    local v50 = u49
    local u51 = u49.WaitForChild(v50, 'Humanoid')

    _LocalPlayer2.CharacterAdded:Connect(function(p52)
        u49 = p52
        u51 = p52:WaitForChild('Humanoid')
    end)
    game:GetService('UserInputService').JumpRequest:Connect(function()
        if u47 and u51 then
            u51:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end)
    _Main:AddSwitch('Inf Jump', function(p53)
        u47 = p53
    end)
    _Main:AddSwitch('NoClip', function(p54)
        _G.NoClip = p54

        if p54 then
            local u55 = nil

            u55 = game:GetService('RunService').Stepped:Connect(function()
                if _G.NoClip then
                    local v56, v57, v58 = pairs(game.Players.LocalPlayer.Character:GetDescendants())

                    while true do
                        local v59

                        v58, v59 = v56(v57, v58)

                        if v58 == nil then
                            break
                        end
                        if v59:IsA('BasePart') and v59.CanCollide then
                            v59.CanCollide = false
                        end
                    end
                else
                    u55:Disconnect()
                end
            end)
        end
    end)

    _Main:AddLabel('Misc:').TextSize = 23

    _Main:AddSwitch('Anti-Knockback', function(p60)
        if p60 then
            local _Name = game.Players.LocalPlayer.Name
            local _HumanoidRootPart = game.Workspace:FindFirstChild(_Name):FindFirstChild('HumanoidRootPart')
            local _BodyVelocity = Instance.new('BodyVelocity')

            _BodyVelocity.MaxForce = Vector3.new(100000, 0, 100000)
            _BodyVelocity.Velocity = Vector3.new(0, 0, 0)
            _BodyVelocity.P = 1250
            _BodyVelocity.Parent = _HumanoidRootPart
        else
            local _Name2 = game.Players.LocalPlayer.Name
            local _BodyVelocity2 = game.Workspace:FindFirstChild(_Name2):FindFirstChild('HumanoidRootPart'):FindFirstChild('BodyVelocity')

            if _BodyVelocity2 and _BodyVelocity2.MaxForce == Vector3.new(100000, 0, 100000) then
                _BodyVelocity2:Destroy()
            end
        end
    end)
    _Main:AddSwitch('Lock Position', function(p66)
        if p66 then
            local _CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame

            getgenv().posLock = game:GetService('RunService').Heartbeat:Connect(function()
                if game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = _CFrame
                end
            end)
        elseif getgenv().posLock then
            getgenv().posLock:Disconnect()

            getgenv().posLock = nil
        end
    end)

    _Killing:AddLabel('Kill Aura:').TextSize = 23

    local _Players = game:GetService('Players')
    local _LocalPlayer3 = _Players.LocalPlayer
    local u70 = {}
    local u71 = {}
    local u72 = false
    local u73 = false
    local u74 = false
    local u75 = false
    local u76 = false
    local u77 = false
    local u78 = false
    local u79 = {}

    _Killing:AddSwitch('Auto Kill Good Karma', function(p80)
        u72 = p80

        task.spawn(function()
            while u72 do
                local _Character = _LocalPlayer3.Character
                local v82

                if _Character then
                    v82 = _Character:FindFirstChild('RightHand')
                else
                    v82 = _Character
                end

                local v83

                if _Character then
                    v83 = _Character:FindFirstChild('LeftHand')
                else
                    v83 = _Character
                end
                if _Character and (v82 and v83) then
                    local v84 = _Players
                    local v85, v86, v87 = ipairs(v84:GetPlayers())

                    while true do
                        local v88

                        v87, v88 = v85(v86, v87)

                        if v87 == nil then
                            break
                        end
                        if v88 ~= _LocalPlayer3 then
                            local _evilKarma = v88:FindFirstChild('evilKarma')
                            local _goodKarma = v88:FindFirstChild('goodKarma')

                            if _evilKarma and (_goodKarma and (_evilKarma:IsA('IntValue') and (_goodKarma:IsA('IntValue') and _evilKarma.Value > _goodKarma.Value))) then
                                local _Character2 = v88.Character

                                if _Character2 then
                                    _Character2 = v88.Character:FindFirstChild('HumanoidRootPart')
                                end
                                if _Character2 then
                                    firetouchinterest(v82, _Character2, 1)
                                    firetouchinterest(v83, _Character2, 1)
                                    firetouchinterest(v82, _Character2, 0)
                                    firetouchinterest(v83, _Character2, 0)
                                end
                            end
                        end
                    end
                end

                task.wait(0.01)
            end
        end)
    end)
    _Killing:AddSwitch('Auto Kill Bad Karma', function(p92)
        u73 = p92

        task.spawn(function()
            while u73 do
                local _Character3 = _LocalPlayer3.Character
                local v94

                if _Character3 then
                    v94 = _Character3:FindFirstChild('RightHand')
                else
                    v94 = _Character3
                end

                local v95

                if _Character3 then
                    v95 = _Character3:FindFirstChild('LeftHand')
                else
                    v95 = _Character3
                end
                if _Character3 and (v94 and v95) then
                    local v96 = _Players
                    local v97, v98, v99 = ipairs(v96:GetPlayers())

                    while true do
                        local v100

                        v99, v100 = v97(v98, v99)

                        if v99 == nil then
                            break
                        end
                        if v100 ~= _LocalPlayer3 then
                            local _evilKarma2 = v100:FindFirstChild('evilKarma')
                            local _goodKarma2 = v100:FindFirstChild('goodKarma')

                            if _evilKarma2 and (_goodKarma2 and (_evilKarma2:IsA('IntValue') and (_goodKarma2:IsA('IntValue') and _goodKarma2.Value > _evilKarma2.Value))) then
                                local _Character4 = v100.Character

                                if _Character4 then
                                    _Character4 = v100.Character:FindFirstChild('HumanoidRootPart')
                                end
                                if _Character4 then
                                    firetouchinterest(v94, _Character4, 1)
                                    firetouchinterest(v95, _Character4, 1)
                                    firetouchinterest(v94, _Character4, 0)
                                    firetouchinterest(v95, _Character4, 0)
                                end
                            end
                        end
                    end
                end

                task.wait(0.01)
            end
        end)
    end)

    local _Players2 = game:GetService('Players')
    local _LocalPlayer4 = _Players2.LocalPlayer
    local u106 = false

    _Killing:AddSwitch('Auto Whitelist Friends', function(p107)
        u106 = p107

        if p107 then
            local v108 = _Players2
            local v109, v110, v111 = ipairs(v108:GetPlayers())

            while true do
                local v112

                v111, v112 = v109(v110, v111)

                if v111 == nil then
                    break
                end
                if v112 ~= _LocalPlayer4 and _LocalPlayer4:IsFriendsWith(v112.UserId) then
                    u70[v112.Name] = true
                end
            end

            _Players2.PlayerAdded:Connect(function(p113)
                if u106 and p113 ~= _LocalPlayer4 and _LocalPlayer4:IsFriendsWith(p113.UserId) then
                    u70[p113.Name] = true
                end
            end)
        else
            local v114, v115, v116 = pairs(u70)

            while true do
                v116 = v114(v115, v116)

                if v116 == nil then
                    break
                end

                local v117 = _Players2:FindFirstChild(v116)

                if v117 and _LocalPlayer4:IsFriendsWith(v117.UserId) then
                    u70[v116] = nil
                end
            end
        end
    end)
    _Killing:AddTextBox('Whitelist', function(p118)
        local v119 = _Players2:FindFirstChild(p118)

        if v119 then
            u70[v119.Name] = true
        end
    end)
    _Killing:AddTextBox('UnWhitelist', function(p120)
        local v121 = _Players2:FindFirstChild(p120)

        if v121 then
            u70[v121.Name] = nil
        end
    end)
    _Killing:AddSwitch('Auto Kill All', function(p122)
        u74 = p122

        task.spawn(function()
            while u74 do
                local v123 = _LocalPlayer4.Character or _LocalPlayer4.CharacterAdded:Wait()
                local _RightHand = v123:FindFirstChild('RightHand')
                local _LeftHand = v123:FindFirstChild('LeftHand')
                local _Punch = _LocalPlayer4.Backpack:FindFirstChild('Punch')

                if _Punch and not v123:FindFirstChild('Punch') then
                    _Punch.Parent = v123
                end
                if _RightHand and _LeftHand then
                    local v127 = _Players2
                    local v128, v129, v130 = ipairs(v127:GetPlayers())

                    while true do
                        local v131

                        v130, v131 = v128(v129, v130)

                        if v130 == nil then
                            break
                        end
                        if v131 ~= _LocalPlayer4 and not u70[v131.Name] then
                            local _Character5 = v131.Character

                            if _Character5 then
                                _Character5 = _Character5:FindFirstChild('HumanoidRootPart')
                            end
                            if _Character5 then
                                pcall(function()
                                    firetouchinterest(_RightHand, _Character5, 1)
                                    firetouchinterest(_LeftHand, _Character5, 1)
                                    firetouchinterest(_RightHand, _Character5, 0)
                                    firetouchinterest(_LeftHand, _Character5, 0)
                                end)
                            end
                        end
                    end
                end

                task.wait(0.05)
            end
        end)
    end)

    local _SelectTarget = _Killing:AddDropdown('Select Target', function(p133)
        if p133 and not table.find(u71, p133) then
            table.insert(u71, p133)
        end
    end)

    _Killing:AddTextBox('Remove Target', function(p135)
        local v136, v137, v138 = ipairs(u71)

        while true do
            local v139

            v138, v139 = v136(v137, v138)

            if v138 == nil then
                break
            end
            if v139 == p135 then
                table.remove(u71, v138)

                break
            end
        end
    end)

    local v140 = _Players2
    local v141, v142, v143 = ipairs(_Players2.GetPlayers(v140))
    local u144 = u71
    local u145 = _Players2
    local u146 = _LocalPlayer4

    while true do
        local v147, v148 = v141(v142, v143)

        if v147 == nil then
            break
        end

        v143 = v147

        if v148 ~= u146 then
            _SelectTarget:Add(v148.Name)

            u79[v148.Name] = true
        end
    end

    u145.PlayerAdded:Connect(function(p149)
        if p149 ~= u146 then
            _SelectTarget:Add(p149.Name)

            u79[p149.Name] = true
        end
    end)
    u145.PlayerRemoving:Connect(function(p150)
        if u79[p150.Name] then
            u79[p150.Name] = nil

            _SelectTarget:Clear()

            local v151, v152, v153 = pairs(u79)

            while true do
                v153 = v151(v152, v153)

                if v153 == nil then
                    break
                end

                _SelectTarget:Add(v153)
            end
        end

        for v154 = #u144, 1, -1 do
            if u144[v154] == p150.Name then
                table.remove(u144, v154)
            end
        end
    end)
    _Killing:AddSwitch('Start Kill Target', function(p155)
        u75 = p155

        task.spawn(function()
            while u75 do
                local v156 = u146.Character or u146.CharacterAdded:Wait()
                local _Punch2 = u146.Backpack:FindFirstChild('Punch')

                if _Punch2 and not v156:FindFirstChild('Punch') then
                    _Punch2.Parent = v156
                end

                local _RightHand2 = v156:WaitForChild('RightHand', 5)
                local _LeftHand2 = v156:WaitForChild('LeftHand', 5)

                if _RightHand2 and _LeftHand2 then
                    local v160, v161, v162 = ipairs(u144)

                    while true do
                        local v163

                        v162, v163 = v160(v161, v162)

                        if v162 == nil then
                            break
                        end

                        local v164 = u145:FindFirstChild(v163)

                        if v164 and v164 ~= u146 then
                            local _Character6 = v164.Character

                            if _Character6 then
                                _Character6 = v164.Character:FindFirstChild('HumanoidRootPart')
                            end
                            if _Character6 then
                                pcall(function()
                                    firetouchinterest(_RightHand2, _Character6, 1)
                                    firetouchinterest(_LeftHand2, _Character6, 1)
                                    firetouchinterest(_RightHand2, _Character6, 0)
                                    firetouchinterest(_LeftHand2, _Character6, 0)
                                end)
                            end
                        end
                    end
                end

                task.wait(0.05)
            end
        end)
    end)

    local _SelectViewTarget = _Killing:AddDropdown('Select View Target', function(p166)
        targetPlayerName = p166
    end)
    local v168, v169, v170 = ipairs(u145:GetPlayers())

    while true do
        local v171, v172 = v168(v169, v170)

        if v171 == nil then
            break
        end

        v170 = v171

        if v172 ~= u146 then
            _SelectViewTarget:Add(v172.Name)
        end
    end

    u145.PlayerAdded:Connect(function(p173)
        if p173 ~= u146 then
            _SelectViewTarget:Add(p173.Name)
        end
    end)
    u145.PlayerRemoving:Connect(function(p174)
        if p174 ~= u146 then
            _SelectViewTarget:Clear()

            local v175 = u145
            local v176, v177, v178 = ipairs(v175:GetPlayers())

            while true do
                local v179

                v178, v179 = v176(v177, v178)

                if v178 == nil then
                    break
                end
                if v179 ~= u146 then
                    _SelectViewTarget:Add(v179.Name)
                end
            end
        end
    end)
    _Killing:AddSwitch('View Player', function(p180)
        u76 = p180

        if u76 then
            task.spawn(function()
                while u76 do
                    local v181 = u145:FindFirstChild(targetPlayerName)

                    if v181 and v181 ~= u146 then
                        local _Character7 = v181.Character

                        if _Character7 then
                            _Character7 = v181.Character:FindFirstChild('Humanoid')
                        end
                        if _Character7 then
                            workspace.CurrentCamera.CameraSubject = _Character7
                        end
                    end

                    task.wait(0.1)
                end
            end)
        else
            workspace.CurrentCamera.CameraSubject = u146.Character and u146.Character:FindFirstChild('Humanoid') or u146
        end
    end)
    _Killing:AddButton('Remove Punch Anim', function()
        local u183 = {
            ['rbxassetid://3638729053'] = true,
            ['rbxassetid://3638767427'] = true,
        }

        local function u196()
            local _Character8 = game.Players.LocalPlayer.Character

            if _Character8 and _Character8:FindFirstChild('Humanoid') then
                local _Humanoid = _Character8:FindFirstChild('Humanoid')
                local v186, v187, v188 = pairs(_Humanoid:GetPlayingAnimationTracks())

                while true do
                    local v189

                    v188, v189 = v186(v187, v188)

                    if v188 == nil then
                        break
                    end
                    if v189.Animation then
                        local _AnimationId = v189.Animation.AnimationId
                        local v191 = v189.Name:lower()

                        if u183[_AnimationId] or (v191:match('punch') or (v191:match('attack') or v191:match('right'))) then
                            v189:Stop()
                        end
                    end
                end

                if not _G.AnimBlockConnection then
                    local v195 = _Humanoid.AnimationPlayed:Connect(function(p192)
                        if p192.Animation then
                            local _AnimationId2 = p192.Animation.AnimationId
                            local v194 = p192.Name:lower()

                            if u183[_AnimationId2] or (v194:match('punch') or (v194:match('attack') or v194:match('right'))) then
                                p192:Stop()
                            end
                        end
                    end)

                    _G.AnimBlockConnection = v195
                end
            end
        end

        u196()

        local function u218()
            local function u206(p197)
                if p197 and (p197.Name == 'Punch' or (p197.Name:match('Attack') or p197.Name:match('Right'))) and not p197:GetAttribute('ActivatedOverride') then
                    p197:SetAttribute('ActivatedOverride', true)

                    local v205 = p197.Activated:Connect(function()
                        task.wait(0.05)

                        local _Character9 = game.Players.LocalPlayer.Character

                        if _Character9 and _Character9:FindFirstChild('Humanoid') then
                            local v199, v200, v201 = pairs(_Character9.Humanoid:GetPlayingAnimationTracks())

                            while true do
                                local v202

                                v201, v202 = v199(v200, v201)

                                if v201 == nil then
                                    break
                                end
                                if v202.Animation then
                                    local _AnimationId3 = v202.Animation.AnimationId
                                    local v204 = v202.Name:lower()

                                    if u183[_AnimationId3] or (v204:match('punch') or (v204:match('attack') or v204:match('right'))) then
                                        v202:Stop()
                                    end
                                end
                            end
                        end
                    end)

                    if not _G.ToolConnections then
                        _G.ToolConnections = {}
                    end

                    _G.ToolConnections[p197] = v205
                end
            end

            local v207, v208, v209 = pairs(game.Players.LocalPlayer.Backpack:GetChildren())

            while true do
                local v210

                v209, v210 = v207(v208, v209)

                if v209 == nil then
                    break
                end

                u206(v210)
            end

            local _Character10 = game.Players.LocalPlayer.Character

            if _Character10 then
                local v212, v213, v214 = pairs(_Character10:GetChildren())

                while true do
                    local v215

                    v214, v215 = v212(v213, v214)

                    if v214 == nil then
                        break
                    end
                    if v215:IsA('Tool') then
                        u206(v215)
                    end
                end
            end
            if not _G.BackpackAddedConnection then
                _G.BackpackAddedConnection = game.Players.LocalPlayer.Backpack.ChildAdded:Connect(function(p216)
                    if p216:IsA('Tool') then
                        task.wait(0.1)
                        u206(p216)
                    end
                end)
            end
            if not _G.CharacterToolAddedConnection and _Character10 then
                _G.CharacterToolAddedConnection = _Character10.ChildAdded:Connect(function(p217)
                    if p217:IsA('Tool') then
                        task.wait(0.1)
                        u206(p217)
                    end
                end)
            end
        end

        u218()

        if not _G.AnimMonitorConnection then
            _G.AnimMonitorConnection = game:GetService('RunService').Heartbeat:Connect(function()
                if tick() % 0.5 < 0.01 then
                    local _Character11 = game.Players.LocalPlayer.Character

                    if _Character11 and _Character11:FindFirstChild('Humanoid') then
                        local v220, v221, v222 = pairs(_Character11.Humanoid:GetPlayingAnimationTracks())

                        while true do
                            local v223

                            v222, v223 = v220(v221, v222)

                            if v222 == nil then
                                break
                            end
                            if v223.Animation then
                                local _AnimationId4 = v223.Animation.AnimationId
                                local v225 = v223.Name:lower()

                                if u183[_AnimationId4] or (v225:match('punch') or (v225:match('attack') or v225:match('right'))) then
                                    v223:Stop()
                                end
                            end
                        end
                    end
                end
            end)
        end
        if not _G.CharacterAddedConnection then
            _G.CharacterAddedConnection = game.Players.LocalPlayer.CharacterAdded:Connect(function(p226)
                task.wait(1)
                u196()
                u218()

                if _G.CharacterToolAddedConnection then
                    _G.CharacterToolAddedConnection:Disconnect()
                end

                _G.CharacterToolAddedConnection = p226.ChildAdded:Connect(function(p227)
                    if p227:IsA('Tool') then
                        task.wait(0.1)
                        processTool(p227)
                    end
                end)
            end)
        end
    end)

    function RecoveryPunch()
        if _G.AnimBlockConnection then
            _G.AnimBlockConnection:Disconnect()

            _G.AnimBlockConnection = nil
        end
        if _G.AnimMonitorConnection then
            _G.AnimMonitorConnection:Disconnect()

            _G.AnimMonitorConnection = nil
        end
        if _G.ToolConnections then
            local v228, v229, v230 = pairs(_G.ToolConnections)

            while true do
                local v231

                v230, v231 = v228(v229, v230)

                if v230 == nil then
                    break
                end
                if v231 then
                    v231:Disconnect()
                end
            end

            _G.ToolConnections = nil
        end
        if _G.BackpackAddedConnection then
            _G.BackpackAddedConnection:Disconnect()

            _G.BackpackAddedConnection = nil
        end
        if _G.CharacterToolAddedConnection then
            _G.CharacterToolAddedConnection:Disconnect()

            _G.CharacterToolAddedConnection = nil
        end
        if _G.CharacterAddedConnection then
            _G.CharacterAddedConnection:Disconnect()

            _G.CharacterAddedConnection = nil
        end
    end

    _Killing:AddButton('Recover Punch Anim', function()
        RecoveryPunch()
    end)
    _Killing:AddSwitch('Auto Equip Punch', function(p232)
        u77 = p232

        task.spawn(function()
            while u77 do
                local _Punch3 = u146.Backpack:FindFirstChild('Punch')

                if _Punch3 then
                    _Punch3.Parent = u146.Character
                end

                task.wait(0.1)
            end
        end)
    end)
    _Killing:AddSwitch('Auto Punch [No Animation]', function(p234)
        u78 = p234

        task.spawn(function()
            while u78 do
                local v235 = not u146.Backpack:FindFirstChild('Punch') and u146.Character

                if v235 then
                    v235 = u146.Character:FindFirstChild('Punch')
                end
                if v235 then
                    if v235.Parent ~= u146.Character then
                        v235.Parent = u146.Character
                    end

                    u146.muscleEvent:FireServer('punch', 'rightHand')
                    u146.muscleEvent:FireServer('punch', 'leftHand')
                else
                    u78 = false
                end

                task.wait(0.01)
            end
        end)
    end)
    _Killing:AddSwitch('Auto Punch', function(p236)
        _G.fastHitActive = p236

        if p236 then
            task.spawn(function()
                while _G.fastHitActive do
                    local _Punch4 = u146.Backpack:FindFirstChild('Punch')

                    if _Punch4 then
                        _Punch4.Parent = u146.Character

                        if _Punch4:FindFirstChild('attackTime') then
                            _Punch4.attackTime.Value = 0
                        end
                    end

                    task.wait(0.1)
                end
            end)
            task.spawn(function()
                while _G.fastHitActive do
                    local _Character12 = u146.Character

                    if _Character12 then
                        _Character12 = u146.Character:FindFirstChild('Punch')
                    end
                    if _Character12 then
                        _Character12:Activate()
                    end

                    task.wait(0.1)
                end
            end)
        else
            local _Character13 = u146.Character

            if _Character13 then
                _Character13 = u146.Character:FindFirstChild('Punch')
            end
            if _Character13 then
                _Character13.Parent = u146.Backpack
            end
        end
    end)
    _Killing:AddSwitch('Fast Punch', function(p240)
        _G.autoPunchActive = p240

        if p240 then
            task.spawn(function()
                while _G.autoPunchActive do
                    local _Punch5 = u146.Backpack:FindFirstChild('Punch')

                    if _Punch5 then
                        _Punch5.Parent = u146.Character

                        if _Punch5:FindFirstChild('attackTime') then
                            _Punch5.attackTime.Value = 0
                        end
                    end

                    task.wait()
                end
            end)
            task.spawn(function()
                while _G.autoPunchActive do
                    local _Character14 = u146.Character

                    if _Character14 then
                        _Character14 = u146.Character:FindFirstChild('Punch')
                    end
                    if _Character14 then
                        _Character14:Activate()
                    end

                    task.wait()
                end
            end)
        else
            local _Character15 = u146.Character

            if _Character15 then
                _Character15 = u146.Character:FindFirstChild('Punch')
            end
            if _Character15 then
                _Character15.Parent = u146.Backpack
            end
        end
    end)

    local _LocalPlayer5 = game:GetService('Players').LocalPlayer
    local u245 = false
    local u246 = nil

    _Killing:AddButton('Kill Counter UI', function()
        u245 = not u245

        if u245 then
            if u246 then
                u246.Enabled = true
            else
                u246 = Instance.new('ScreenGui')
                u246.Name = 'KillsGui'
                u246.ResetOnSpawn = false
                u246.Parent = _LocalPlayer5:WaitForChild('PlayerGui')

                local _Frame = Instance.new('Frame')

                _Frame.Size = UDim2.new(0, 180, 0, 55)
                _Frame.Position = UDim2.new(0.5, -90, 0, 60)
                _Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 139)
                _Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _Frame.Active = true
                _Frame.Draggable = true
                _Frame.Parent = u246

                local _TextLabel = Instance.new('TextLabel')

                _TextLabel.Size = UDim2.new(1, 0, 0, 20)
                _TextLabel.Position = UDim2.new(0, 0, 0, 0)
                _TextLabel.BackgroundTransparency = 1
                _TextLabel.Text = 'LucasDevv'
                _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel.Font = Enum.Font.SourceSansBold
                _TextLabel.TextScaled = true
                _TextLabel.Parent = _Frame

                local _TextLabel2 = Instance.new('TextLabel')

                _TextLabel2.Size = UDim2.new(1, 0, 0, 35)
                _TextLabel2.Position = UDim2.new(0, 0, 0, 20)
                _TextLabel2.BackgroundTransparency = 1
                _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel2.TextScaled = true
                _TextLabel2.Font = Enum.Font.SourceSansBold
                _TextLabel2.Parent = _Frame

                coroutine.wrap(function()
                    while u246 and u246.Parent do
                        local _leaderstats = _LocalPlayer5:FindFirstChild('leaderstats')

                        if _leaderstats then
                            _leaderstats = _LocalPlayer5.leaderstats:FindFirstChild('Kills')
                        end
                        if _leaderstats then
                            _TextLabel2.Text = 'Kills: ' .. tostring(_leaderstats.Value)
                        else
                            _TextLabel2.Text = 'Kills: 0'
                        end

                        task.wait(0.2)
                    end
                end)()
            end
        elseif u246 then
            u246.Enabled = false
        end
    end).TextColor3 = Color3.fromRGB(255, 255, 255)
    _Specs:AddLabel('View Player:').TextSize = 23

    local u251 = ''
    local _SelectPlayer = _Specs:AddDropdown('Select Player', function(p252)
        u251 = p252:match('| (.+)')
        previousValues = {}
    end)
    local v254, v255, v256 = pairs(game:GetService('Players'):GetPlayers())
    local u257 = u251
    local v258 = {}

    while true do
        local v259

        v256, v259 = v254(v255, v256)

        if v256 == nil then
            break
        end

        local v260 = v259.DisplayName .. ' | ' .. v259.Name

        table.insert(v258, v260)
    end

    local v261, v262, v263 = ipairs(v258)

    while true do
        local v264

        v263, v264 = v261(v262, v263)

        if v263 == nil then
            break
        end

        _SelectPlayer:Add(v264)
    end

    local function u266(p265)
        return tostring(p265):reverse():gsub('(%d%d%d)', '%1,'):reverse():gsub('^,', '')
    end
    local function u270(p267)
        local v268 = {
            '',
            'K',
            'M',
            'B',
            'T',
            'Qa',
            'Qi',
        }
        local v269 = 1

        while p267 >= 1000 do
            p267 = p267 / 1000
            v269 = v269 + 1
        end

        return string.format('%.2f', p267) .. v268[v269]
    end
    local function u272(p271)
        return '[ ' .. u266(p271) .. ' | ' .. u270(p271) .. ' ]'
    end

    local u273 = _Specs:AddLabel('')
    local u274 = _Specs:AddLabel('')
    local u275 = _Specs:AddLabel('')
    local u276 = _Specs:AddLabel('')
    local u277 = _Specs:AddLabel('')
    local u278 = _Specs:AddLabel('')
    local u279 = _Specs:AddLabel('')
    local u280 = _Specs:AddLabel('')
    local u281 = _Specs:AddLabel('')
    local u282 = _Specs:AddLabel('')
    local u283 = _Specs:AddLabel('')
    local u284 = _Specs:AddLabel('')

    task.spawn(function()
        while task.wait(0) do
            local v285 = u257 ~= '' and game.Players:FindFirstChild(u257)

            if v285 then
                if v285:FindFirstChild('Gems') then
                    u274.Text = 'Gems: ' .. u272(v285.Gems.Value)
                end
                if v285:FindFirstChild('Agility') then
                    u276.Text = 'Agility: ' .. u272(v285.Agility.Value)
                end
                if v285:FindFirstChild('Durability') then
                    u277.Text = 'Durability: ' .. u272(v285.Durability.Value)
                end
                if v285:FindFirstChild('muscleKingTime') then
                    u279.Text = 'Muscle King Time: ' .. u272(v285.muscleKingTime.Value)
                end
                if v285:FindFirstChild('customSize') then
                    u281.Text = 'Custom Size: ' .. u272(v285.customSize.Value)
                end
                if v285:FindFirstChild('customSpeed') then
                    u282.Text = 'Custom Speed: ' .. u272(v285.customSpeed.Value)
                end
                if v285:FindFirstChild('evilKarma') then
                    u283.Text = 'Evil Karma: ' .. u272(v285.evilKarma.Value)
                end
                if v285:FindFirstChild('goodKarma') then
                    u284.Text = 'Good Karma: ' .. u272(v285.goodKarma.Value)
                end

                local _leaderstats2 = v285:FindFirstChild('leaderstats')

                if _leaderstats2 then
                    if _leaderstats2:FindFirstChild('Strength') then
                        u273.Text = 'Strength: ' .. u272(_leaderstats2.Strength.Value)
                    end
                    if _leaderstats2:FindFirstChild('Rebirths') then
                        u275.Text = 'Rebirth: ' .. u272(_leaderstats2.Rebirths.Value)
                    end
                    if _leaderstats2:FindFirstChild('Kills') then
                        u278.Text = 'Kills: ' .. u272(_leaderstats2.Kills.Value)
                    end
                end
                if v285:FindFirstChild('currentMap') then
                    u280.Text = 'Current Map: ' .. tostring(v285.currentMap.Value)
                else
                    u280.Text = 'Current Map: Aucune donn\u{c3}\u{192}\u{c6}\u{2019}\u{c3}\u{2020}\u{e2}\u{20ac}\u{2122}\u{c3}\u{192}\u{e2}\u{20ac}\u{161}\u{c3}\u{201a}\u{c2}\u{a9}e'
                end
            end
        end
    end)

    _PetShop:AddLabel('Pets:').TextSize = 23

    local _ReplicatedStorage = game:GetService('ReplicatedStorage')
    local u288 = 'Neon Guardian'
    local _SelectPet = _PetShop:AddDropdown('Select Pet', function(p289)
        u288 = p289

        print('Selected pet: ' .. p289)
    end)

    _SelectPet:Add('Neon Guardian')
    _SelectPet:Add('Blue Birdie')
    _SelectPet:Add('Blue Bunny')
    _SelectPet:Add('Blue Firecaster')
    _SelectPet:Add('Blue Pheonix')
    _SelectPet:Add('Crimson Falcon')
    _SelectPet:Add('Cybernetic Showdown Dragon')
    _SelectPet:Add('Dark Golem')
    _SelectPet:Add('Dark Legends Manticore')
    _SelectPet:Add('Dark Vampy')
    _SelectPet:Add('Darkstar Hunter')
    _SelectPet:Add('Eternal Strike Leviathan')
    _SelectPet:Add('Frostwave Legends Penguin')
    _SelectPet:Add('Gold Warrior')
    _SelectPet:Add('Golden Pheonix')
    _SelectPet:Add('Golden Viking')
    _SelectPet:Add('Green Butterfly')
    _SelectPet:Add('Green Firecaster')
    _SelectPet:Add('Infernal Dragon')
    _SelectPet:Add('Lightning Strike Phantom')
    _SelectPet:Add('Magic Butterfly')
    _SelectPet:Add('Muscle Sensei')
    _SelectPet:Add('Orange Hedgehog')
    _SelectPet:Add('Orange Pegasus')
    _SelectPet:Add('Phantom Genesis Dragon')
    _SelectPet:Add('Purple Dragon')
    _SelectPet:Add('Purple Falcon')
    _SelectPet:Add('Red Dragon')
    _SelectPet:Add('Red Firecaster')
    _SelectPet:Add('Red Kitty')
    _SelectPet:Add('Silver Dog')
    _SelectPet:Add('Ultimate Supernova Pegasus')
    _SelectPet:Add('Ultra Birdie')
    _SelectPet:Add('White Pegasus')
    _SelectPet:Add('White Pheonix')
    _SelectPet:Add('Yellow Butterfly')
    _PetShop:AddSwitch('Auto Open Pet', function(p291)
        _G.AutoHatchPet = p291

        if p291 then
            spawn(function()
                while _G.AutoHatchPet and u288 ~= '' do
                    local v292 = _ReplicatedStorage.cPetShopFolder:FindFirstChild(u288)

                    if v292 then
                        _ReplicatedStorage.cPetShopRemote:InvokeServer(v292)
                    end

                    task.wait(1)
                end
            end)
        end
    end)

    _PetShop:AddLabel('Auras:').TextSize = 23

    local u293 = 'Blue Aura'
    local _SelectAura = _PetShop:AddDropdown('Select Aura', function(p294)
        u293 = p294

        print('Selected aura: ' .. p294)
    end)

    _SelectAura:Add('Astral Electro')
    _SelectAura:Add('Azure Tundra')
    _SelectAura:Add('Blue Aura')
    _SelectAura:Add('Dark Electro')
    _SelectAura:Add('Dark Lightning')
    _SelectAura:Add('Dark Storm')
    _SelectAura:Add('Electro')
    _SelectAura:Add('Enchanted Mirage')
    _SelectAura:Add('Entropic Blast')
    _SelectAura:Add('Eternal Megastrike')
    _SelectAura:Add('Grand Supernova')
    _SelectAura:Add('Green Aura')
    _SelectAura:Add('Inferno')
    _SelectAura:Add('Lightning')
    _SelectAura:Add('Muscle King')
    _SelectAura:Add('Power Lightning')
    _SelectAura:Add('Purple Aura')
    _SelectAura:Add('Purple Nova')
    _SelectAura:Add('Red Aura')
    _SelectAura:Add('Supernova')
    _SelectAura:Add('Ultra Inferno')
    _SelectAura:Add('Ultra Mirage')
    _SelectAura:Add('Unstable Mirage')
    _SelectAura:Add('Yellow Aura')
    _PetShop:AddSwitch('Auto Open Aura', function(p296)
        _G.AutoHatchAura = p296

        if p296 then
            spawn(function()
                while _G.AutoHatchAura and u293 ~= '' do
                    local v297 = _ReplicatedStorage.cPetShopFolder:FindFirstChild(u293)

                    if v297 then
                        _ReplicatedStorage.cPetShopRemote:InvokeServer(v297)
                    end

                    task.wait(1)
                end
            end)
        end
    end)

    local _VirtualInputManager = game:GetService('VirtualInputManager')
    local _LocalPlayer6 = game:GetService('Players').LocalPlayer

    local function u300()
        _VirtualInputManager:SendKeyEvent(true, 'E', false, game)
        task.wait(0.1)
        _VirtualInputManager:SendKeyEvent(false, 'E', false, game)
    end
    local function u301()
        while getgenv().working do
            _LocalPlayer6.muscleEvent:FireServer('rep')
            task.wait()
        end
    end
    local function u304(p302)
        local _Character16 = _LocalPlayer6.Character

        if _Character16 and _Character16:FindFirstChild('HumanoidRootPart') then
            _Character16.HumanoidRootPart.CFrame = p302

            task.wait(0.1)
            u300()
            task.spawn(u301)
        end
    end

    local u305 = {
        ['Jungle Gym - Jungle Bench Press'] = CFrame.new(-8173, 64, 1898),
        ['Jungle Gym - Jungle Squat'] = CFrame.new(-8352, 34, 2878),
        ['Jungle Gym - Jungle Pull Ups'] = CFrame.new(-8666, 34, 2070),
        [' Jungle Gym - Jungle Boulder'] = CFrame.new(-8621, 34, 2684),
        ['Eternal Gym - Bench Press'] = CFrame.new(-7176.19141, 45.394104, -1106.31421),
        ['Legend Gym - Bench Press'] = CFrame.new(4111.91748, 1020.46674, -3799.97217),
        ['Muscle King Gym - Bench Press'] = CFrame.new(-8590.06152, 46.0167427, -6043.34717),
        ['Eternal Gym - Squat'] = CFrame.new(-7176.19141, 45.394104, -1106.31421),
        ['Legend Gym - Squat'] = CFrame.new(4304.99023, 987.829956, -4124.2334),
        ['Muscle King Gym - Squat'] = CFrame.new(-8940.12402, 13.1642084, -5699.13477),
        ['Eternal Gym - Deadlift'] = CFrame.new(-7176.19141, 45.394104, -1106.31421),
        ['Legend Gym - Deadlift'] = CFrame.new(4304.99023, 987.829956, -4124.2334),
        ['Muscle King Gym - Deadlift'] = CFrame.new(-8940.12402, 13.1642084, -5699.13477),
        ['Eternal Gym - Pull Up'] = CFrame.new(-7176.19141, 45.394104, -1106.31421),
        ['Legend Gym - Pull Up'] = CFrame.new(4304.99023, 987.829956, -4124.2334),
        ['Muscle King Gym - Pull Up'] = CFrame.new(-8940.12402, 13.1642084, -5699.13477),
    }

    _Farming:AddLabel('Auto Machines:').TextSize = 23

    local u306 = nil
    local _SelectMachine = _Farming:AddDropdown('Select Machine', function(p307)
        u306 = p307
    end)
    local v309, v310, v311 = pairs(u305)
    local u312 = _LocalPlayer6
    local u313 = u306

    while true do
        local v314

        v311, v314 = v309(v310, v311)

        if v311 == nil then
            break
        end

        _SelectMachine:Add(v311)
    end

    _Farming:AddSwitch('Start', function(p315)
        if getgenv().working and not p315 then
            getgenv().working = false
        else
            getgenv().working = p315

            if p315 and (u313 and u305[u313]) then
                u304(u305[u313])
            end
        end
    end)

    _Farming:AddLabel('Auto Rebirths:').TextSize = 23

    _Farming:AddTextBox('Rebirth Target', function(p316)
        local v317 = tonumber(p316)

        if v317 and 0 < v317 then
            targetRebirthValue = v317

            updateStats()
            game:GetService('StarterGui'):SetCore('SendNotification', {
                Title = 'Objetivo Actualizado',
                Text = 'Nuevo objetivo: ' .. tostring(targetRebirthValue) .. ' renacimientos',
                Duration = 0,
            })
        else
            game:GetService('StarterGui'):SetCore('SendNotification', {
                Title = 'Size',
                Text = 'Put a size larger than 0',
                Duration = 0,
            })
        end
    end)

    local u318 = nil
    local _AutoRebirthTarget = _Farming:AddSwitch('Auto Rebirth Target', function(p319)
        _G.targetRebirthActive = p319

        if p319 then
            if _G.infiniteRebirthActive and u318 then
                u318:Set(false)

                _G.infiniteRebirthActive = false
            end

            spawn(function()
                while _G.targetRebirthActive and wait(0.1) do
                    if game.Players.LocalPlayer.leaderstats.Rebirths.Value >= targetRebirthValue then
                        targetSwitch:Set(false)

                        _G.targetRebirthActive = false

                        game:GetService('StarterGui'):SetCore('SendNotification', {
                            Title = '\u{fffd}\u{192}\u{c6}\u{2019}\u{c3}\u{2020}\u{e2}\u{20ac}\u{2122}\u{c3}\u{192}\u{c2}\u{a2}\u{c3}\u{a2}\u{e2}\u{20ac}\u{161}\u{c2}\u{ac}\u{c3}\u{2026}\u{c2}\u{a1}\u{c3}\u{192}\u{c6}\u{2019}\u{c3}\u{a2}\u{e2}\u{201a}\u{ac}\u{c5}\u{a1}\u{c3}\u{192}\u{e2}\u{20ac}\u{161}\u{c3}\u{201a}\u{c2}\u{a1}Objetivo Alcanzado!',
                            Text = 'Has alcanzado ' .. tostring(targetRebirthValue) .. ' renacimientos',
                            Duration = 5,
                        })

                        break
                    end

                    game:GetService('ReplicatedStorage').rEvents.rebirthRemote:InvokeServer('rebirthRequest')
                end
            end)
        end
    end, 'automatic rebirth until reaching the goal')

    u318 = _Farming:AddSwitch('Auto Rebirth (Infinitely)', function(p321)
        _G.infiniteRebirthActive = p321

        if p321 then
            if _G.targetRebirthActive and _AutoRebirthTarget then
                _AutoRebirthTarget:Set(false)

                _G.targetRebirthActive = false
            end

            spawn(function()
                while _G.infiniteRebirthActive and wait(0.1) do
                    game:GetService('ReplicatedStorage').rEvents.rebirthRemote:InvokeServer('rebirthRequest')
                end
            end)
        end
    end, 'rebirth infinitely')

    _Farming:AddSwitch('Auto Size 1', function(p322)
        _G.autoSizeActive = p322

        if p322 then
            spawn(function()
                while _G.autoSizeActive and wait() do
                    game:GetService('ReplicatedStorage').rEvents.changeSpeedSizeRemote:InvokeServer('changeSize', 1)
                end
            end)
        end
    end, 'Size 1')
    _Farming:AddSwitch('Auto Teleport to Muscle King', function(p323)
        _G.teleportActive = p323

        if p323 then
            spawn(function()
                while _G.teleportActive and wait() do
                    if game.Players.LocalPlayer.Character then
                        game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-8646, 17, -5738))
                    end
                end
            end)
        end
    end, 'Tp to Mk')

    _Farming:AddLabel('Auto Tools:').TextSize = 23

    _Farming:AddSwitch('Weight', function(p324)
        _G.AutoWeight = p324

        if p324 then
            local _Weight = game.Players.LocalPlayer.Backpack:FindFirstChild('Weight')

            if _Weight then
                game.Players.LocalPlayer.Character.Humanoid:EquipTool(_Weight)
            end
        else
            local _Weight2 = game.Players.LocalPlayer.Character:FindFirstChild('Weight')

            if _Weight2 then
                _Weight2.Parent = game.Players.LocalPlayer.Backpack
            end
        end

        task.spawn(function()
            while _G.AutoWeight and _G.AutoWeight do
                game:GetService('Players').LocalPlayer.muscleEvent:FireServer('rep')
                task.wait(0.1)
            end
        end)
    end, 'Auto Weight')
    _Farming:AddSwitch('Pushups', function(p327)
        _G.AutoPushups = p327

        if p327 then
            local _Pushups = game.Players.LocalPlayer.Backpack:FindFirstChild('Pushups')

            if _Pushups then
                game.Players.LocalPlayer.Character.Humanoid:EquipTool(_Pushups)
            end
        else
            local _Pushups2 = game.Players.LocalPlayer.Character:FindFirstChild('Pushups')

            if _Pushups2 then
                _Pushups2.Parent = game.Players.LocalPlayer.Backpack
            end
        end

        task.spawn(function()
            while _G.AutoPushups and _G.AutoPushups do
                game:GetService('Players').LocalPlayer.muscleEvent:FireServer('rep')
                task.wait(0.1)
            end
        end)
    end, 'Auto Pushups')
    _Farming:AddSwitch('Punch', function(p330)
        u77 = p330

        task.spawn(function()
            while u77 do
                local _Punch6 = u312.Backpack:FindFirstChild('Punch')

                if _Punch6 then
                    _Punch6.Parent = u312.Character
                end

                task.wait(0.1)
            end
        end)
    end)

    _Farming:AddLabel('Auto Rocks:').TextSize = 23

    function gettool()
        local v332, v333, v334 = pairs(game.Players.LocalPlayer.Backpack:GetChildren())

        while true do
            local v335

            v334, v335 = v332(v333, v334)

            if v334 == nil then
                break
            end
            if v335.Name == 'Punch' and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
                game.Players.LocalPlayer.Character.Humanoid:EquipTool(v335)
            end
        end

        game:GetService('Players').LocalPlayer.muscleEvent:FireServer('punch', 'leftHand')
        game:GetService('Players').LocalPlayer.muscleEvent:FireServer('punch', 'rightHand')
    end

    local u336 = {
        ['Tiny Rock'] = {
            Name = 'Tiny Island Rock',
            Durability = 0,
        },
        ['Starter Rock'] = {
            Name = 'Starter Island Rock',
            Durability = 100,
        },
        ['Legend Beach Rock'] = {
            Name = 'Legend Beach Rock',
            Durability = 5000,
        },
        ['Frozen Rock'] = {
            Name = 'Frost Gym Rock',
            Durability = 150000,
        },
        ['Mythical Rock'] = {
            Name = 'Mythical Gym Rock',
            Durability = 400000,
        },
        ['Eternal Rock'] = {
            Name = 'Eternal Gym Rock',
            Durability = 750000,
        },
        ['Legend Rock'] = {
            Name = 'Legend Gym Rock',
            Durability = 1000000,
        },
        ['Muscle King Rock'] = {
            Name = 'Muscle King Gym Rock',
            Durability = 5000000,
        },
        ['Jungle Rock'] = {
            Name = 'Ancient Jungle Rock',
            Durability = 10000000,
        },
    }
    local u337 = nil
    local _SelectRock = _Farming:AddDropdown('Select Rock', function(p338)
        u337 = p338
    end)
    local v340, v341, v342 = pairs(u336)
    local u343 = u337

    while true do
        local v344

        v342, v344 = v340(v341, v342)

        if v342 == nil then
            break
        end

        _SelectRock:Add(v342)
    end

    _Farming:AddSwitch('Start', function(p345)
        getgenv().autoFarm = p345

        task.spawn(function()
            while getgenv().autoFarm do
                task.wait()

                if not (getgenv().autoFarm and u343) then
                    break
                end

                local v346 = u336[u343]

                if v346 and game:GetService('Players').LocalPlayer.Durability.Value >= v346.Durability then
                    local v347, v348, v349 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                    while true do
                        local v350

                        v349, v350 = v347(v348, v349)

                        if v349 == nil then
                            break
                        end
                        if v350.Name == 'neededDurability' and v350.Value == v346.Durability and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                            firetouchinterest(v350.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                            firetouchinterest(v350.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                            firetouchinterest(v350.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                            firetouchinterest(v350.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                            gettool()
                        end
                    end
                end
            end
        end)
    end)

    local _LocalPlayer7 = game.Players.LocalPlayer
    local _leaderstats3 = _LocalPlayer7:WaitForChild('leaderstats')
    local _Strength = _leaderstats3:WaitForChild('Strength')
    local _Rebirths = _leaderstats3:WaitForChild('Rebirths')
    local _Durability = _LocalPlayer7:WaitForChild('Durability')
    local _Kills = _leaderstats3:WaitForChild('Kills')
    local _Agility = _LocalPlayer7:WaitForChild('Agility')
    local _evilKarma3 = _LocalPlayer7:WaitForChild('evilKarma')
    local _goodKarma3 = _LocalPlayer7:WaitForChild('goodKarma')
    local _Brawls = _leaderstats3:WaitForChild('Brawls')

    local function u364(p361)
        local v362 = {
            '',
            'K',
            'M',
            'B',
            'T',
            'Qa',
            'Qi',
        }
        local v363 = 1

        while 1000 <= p361 and v363 < #v362 do
            p361 = p361 / 1000
            v363 = v363 + 1
        end

        return string.format('%.2f%s', p361, v362[v363])
    end

    _Stats:AddLabel(' Session Statistics').TextSize = 30

    local _SessionTime0d0h0m0s = _Stats:AddLabel('Session Time: 0d 0h 0m 0s')

    _SessionTime0d0h0m0s.TextSize = 20

    local _CustomTimerNotstarted = _Stats:AddLabel('Custom Timer: Not started')

    _CustomTimerNotstarted.TextSize = 20

    local u367 = false
    local u368 = 0
    local u369 = 0

    _Stats:AddButton('Start/Stop Custom Timer', function()
        if u367 then
            u367 = false
            u369 = tick() - u368
        else
            u367 = true
            u368 = tick() - u369
        end
    end)
    _Stats:AddButton('Reset Custom Timer', function()
        u367 = false
        u368 = 0
        u369 = 0
        _CustomTimerNotstarted.Text = 'Custom Timer: Not started'
    end)

    local u370 = false

    _Stats:AddButton('Reset Session Stats', function()
        u370 = true
    end)

    _Stats:AddLabel('------------------').TextSize = 14
    _Stats:AddLabel('Projected Stats').TextSize = 30

    local _StrengthPace = _Stats:AddLabel('Strength Pace: -')

    _StrengthPace.TextSize = 20

    local _DurabilityPace = _Stats:AddLabel('Durability Pace: -')

    _DurabilityPace.TextSize = 20

    local _RebirthPace = _Stats:AddLabel('Rebirth Pace: -')

    _RebirthPace.TextSize = 20
    _Stats:AddLabel('------------------').TextSize = 14
    _Stats:AddLabel('Leaderboard Stats').TextSize = 30

    local _Strength2 = _Stats:AddLabel('Strength: -')

    _Strength2.TextSize = 20

    local _Rebirths2 = _Stats:AddLabel('Rebirths: -')

    _Rebirths2.TextSize = 20

    local _Kills2 = _Stats:AddLabel('Kills: -')

    _Kills2.TextSize = 20

    local _Brawls2 = _Stats:AddLabel('Brawls: -')

    _Brawls2.TextSize = 20
    _Stats:AddLabel('------------------').TextSize = 14
    _Stats:AddLabel('Player Stats').TextSize = 30

    local _GoodKarma = _Stats:AddLabel('Good Karma: -')

    _GoodKarma.TextSize = 20

    local _EvilKarma = _Stats:AddLabel('Evil Karma: -')

    _EvilKarma.TextSize = 20

    local _Durability2 = _Stats:AddLabel('Durability: -')

    _Durability2.TextSize = 20

    local _Agility2 = _Stats:AddLabel('Agility: -')

    _Agility2.TextSize = 20

    local u382 = tick()
    local _Value = _Strength.Value
    local _Value2 = _Durability.Value
    local _Value3 = _Rebirths.Value
    local _Value4 = _Kills.Value
    local _Value5 = _Agility.Value
    local _Value6 = _evilKarma3.Value
    local _Value7 = _goodKarma3.Value
    local _Value8 = _Brawls.Value

    task.spawn(function()
        local v391 = 0

        while task.wait(0.2) do
            local v392 = tick() - u382
            local v393 = math.floor(v392 / 86400)
            local v394 = math.floor(v392 % 86400 / 3600)
            local v395 = math.floor(v392 % 3600 / 60)
            local v396 = math.floor(v392 % 60)

            _SessionTime0d0h0m0s.Text = string.format('Session Time: %dd %dh %dm %ds', v393, v394, v395, v396)

            if u367 then
                u369 = tick() - u368
            end
            if u369 > 0 then
                local v397 = math.floor(u369 / 86400)
                local v398 = math.floor(u369 % 86400 / 3600)
                local v399 = math.floor(u369 % 3600 / 60)
                local v400 = math.floor(u369 % 60)

                _CustomTimerNotstarted.Text = string.format('Custom Timer: %dd %dh %dm %ds', v397, v398, v399, v400)
            end
            if u370 then
                u382 = tick()
                _Value = _Strength.Value
                _Value2 = _Durability.Value
                _Value3 = _Rebirths.Value
                _Value4 = _Kills.Value
                _Value5 = _Agility.Value
                _Value6 = _evilKarma3.Value
                _Value7 = _goodKarma3.Value
                _Value8 = _Brawls.Value
                u370 = false
            end

            local _Value9 = _Strength.Value
            local _Value10 = _Rebirths.Value
            local _Value11 = _Durability.Value
            local _Value12 = _Kills.Value
            local _Value13 = _Agility.Value
            local _Value14 = _evilKarma3.Value
            local _Value15 = _goodKarma3.Value
            local _Value16 = _Brawls.Value
            local v409 = _Value9 - _Value
            local v410 = _Value11 - _Value2
            local v411 = _Value10 - _Value3
            local v412 = _Value12 - _Value4
            local v413 = _Value13 - _Value5
            local v414 = _Value14 - _Value6
            local v415 = _Value15 - _Value7
            local v416 = _Value16 - _Value8

            _Strength2.Text = 'Strength: ' .. u364(_Value9) .. ' | +' .. u364(v409)
            _Rebirths2.Text = 'Rebirths: ' .. u364(_Value10) .. ' | +' .. u364(v411)
            _Kills2.Text = 'Kills: ' .. u364(_Value12) .. ' | +' .. u364(v412)
            _Brawls2.Text = 'Brawls: ' .. u364(_Value16) .. ' | +' .. u364(v416)
            _GoodKarma.Text = 'Good Karma: ' .. u364(_Value15) .. ' | +' .. u364(v415)
            _EvilKarma.Text = 'Evil Karma: ' .. u364(_Value14) .. ' | +' .. u364(v414)
            _Durability2.Text = 'Durability: ' .. u364(_Value11) .. ' | +' .. u364(v410)
            _Agility2.Text = 'Agility: ' .. u364(_Value13) .. ' | +' .. u364(v413)

            if tick() - v391 >= 6 then
                v391 = tick()

                local v417 = v409 / v392
                local v418 = v410 / v392
                local v419 = v411 / v392
                local v420 = 3600
                local v421 = 86400

                _StrengthPace.Text = 'Strength Pace: ' .. u364(math.floor(v417 * v420)) .. '/h | ' .. u364(math.floor(v417 * v421)) .. '/d'
                _DurabilityPace.Text = 'Durability Pace: ' .. u364(math.floor(v418 * v420)) .. '/h | ' .. u364(math.floor(v418 * v421)) .. '/d'
                _RebirthPace.Text = 'Rebirth Pace: ' .. u364(math.floor(v419 * v420)) .. '/h | ' .. u364(math.floor(v419 * v421)) .. '/d'
            end
        end
    end)

    _Teleports:AddLabel('Teleport').TextSize = 23

    _Teleports:AddButton('Spawn', function()
        local _LocalPlayer8 = game.Players.LocalPlayer;

        (_LocalPlayer8.Character or _LocalPlayer8.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(2, 8, 115)

        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Teletransporte',
            Text = 'Teleported',
            Duration = 0,
        })
    end)
    _Teleports:AddButton('Secret Area', function()
        local _LocalPlayer9 = game.Players.LocalPlayer;

        (_LocalPlayer9.Character or _LocalPlayer9.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(1947, 2, 6191)

        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Teletransporte',
            Text = 'Teleported',
            Duration = 0,
        })
    end)
    _Teleports:AddButton('Tiny Island', function()
        local _LocalPlayer10 = game.Players.LocalPlayer;

        (_LocalPlayer10.Character or _LocalPlayer10.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-34, 7, 1903)

        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Teletransporte',
            Text = 'Teleported',
            Duration = 0,
        })
    end)
    _Teleports:AddButton('Frozen Island', function()
        local _LocalPlayer11 = game.Players.LocalPlayer;

        (_LocalPlayer11.Character or _LocalPlayer11.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-2600.00244, 3.67686558, -403.884369, 0.0873617008, 1.0482899e-9, 0.99617666, 3.0720425299999996e-8, 1, -3.7464023e-9, -0.99617666, 3.0930262799999997e-8, 0.0873617008)

        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Teletransporte',
            Text = 'Teleported',
            Duration = 0,
        })
    end)
    _Teleports:AddButton('Mythical Island', function()
        local _LocalPlayer12 = game.Players.LocalPlayer;

        (_LocalPlayer12.Character or _LocalPlayer12.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(2255, 7, 1071)

        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Teletransporte',
            Text = 'Teleported',
            Duration = 0,
        })
    end)
    _Teleports:AddButton('Inferno Island', function()
        local _LocalPlayer13 = game.Players.LocalPlayer;

        (_LocalPlayer13.Character or _LocalPlayer13.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-6768, 7, -1287)

        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Teletransporte',
            Text = 'Teleported',
            Duration = 0,
        })
    end)
    _Teleports:AddButton('Legend Island', function()
        local _LocalPlayer14 = game.Players.LocalPlayer;

        (_LocalPlayer14.Character or _LocalPlayer14.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(4604, 991, -3887)

        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Teletransporte',
            Text = 'Teleported',
            Duration = 0,
        })
    end)
    _Teleports:AddButton('Muscle King Island', function()
        local _LocalPlayer15 = game.Players.LocalPlayer;

        (_LocalPlayer15.Character or _LocalPlayer15.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-8646, 17, -5738)

        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Teletransporte',
            Text = 'Teleported',
            Duration = 0,
        })
    end)
    _Teleports:AddButton('Jungle Island', function()
        local _LocalPlayer16 = game.Players.LocalPlayer;

        (_LocalPlayer16.Character or _LocalPlayer16.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-8659, 6, 2384)

        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Teletransporte',
            Text = 'Teleported',
            Duration = 0,
        })
    end)
    _Teleports:AddButton('Brawl Lava', function()
        local _LocalPlayer17 = game.Players.LocalPlayer;

        (_LocalPlayer17.Character or _LocalPlayer17.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(4471, 119, -8836)

        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Teletransporte',
            Text = 'Teleported',
            Duration = 0,
        })
    end)
    _Teleports:AddButton('Brawl Desert', function()
        local _LocalPlayer18 = game.Players.LocalPlayer;

        (_LocalPlayer18.Character or _LocalPlayer18.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(960, 17, -7398)

        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Teletransporte',
            Text = 'Teleported',
            Duration = 0,
        })
    end)
    _Teleports:AddButton('Brawl Regular', function()
        local _LocalPlayer19 = game.Players.LocalPlayer;

        (_LocalPlayer19.Character or _LocalPlayer19.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-1849, 20, -6335)

        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Teletransporte',
            Text = 'Teleported',
            Duration = 0,
        })
    end)
    _Credits:AddLabel('Script Made ByHalis')
    _Credits:AddLabel('Voltov On Top')
    _Credits:AddLabel('Discord: lucasdevv and .ahmet.drk')
else
    game:GetService('StarterGui'):SetCore('SendNotification', {
        Title = '\u{fffd}\u{fffd} SG SC',
        Text = 'Bu script sadece whitelist kullan\u{131}c\u{131}lar\u{131} i\u{e7}indir.',
        Duration = 6,
    })
    _LocalPlayer:Kick('\u{fffd}\u{fffd} SG SCDEN | Whitelist d\u{131}\u{15f}\u{131} eri\u{15f}im tespit edildi.')
end
