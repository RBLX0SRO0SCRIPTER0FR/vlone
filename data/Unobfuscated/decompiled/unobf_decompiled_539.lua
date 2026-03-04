
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/MaGiXxScripter0/keysystemv2api/master/ui/xrer_mstudio45.lua'))()

v1.New({
    ApplicationName = 'NSHUB',
    Name = 'NS HUB KEY SYSTEM',
    Info = 'Tap Get Key and Copy it or Buy Premium',
    DiscordInvite = 'https://discord.gg/ZkptAdmFDg',
})

repeat
    task.wait()
until v1.Finished() or v1.Closed

if v1.Finished() and v1.Closed == false then
    print('Key verified, can load script')

    local u2 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
    local v3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
    local v4 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()
    local u5 = u2:CreateWindow({
        Title = 'Fabled Legacy | Auto Farm Level & More | By Nameless Scripts |',
        SubTitle = 'NS HUB',
        TabWidth = 120,
        Size = UDim2.fromOffset(520, 350),
        Acrylic = true,
        Theme = 'Dark',
        MinimizeKey = Enum.KeyCode.LeftControl,
    })
    local v6 = {
        Main = u5:AddTab({
            Title = '\u{fffd}\u{fffd} CREDITS',
            Icon = 'scroll',
        }),
        Settings = u5:AddTab({
            Title = ' \u{2551} MACRO',
            Icon = 'monitor-speaker',
        }),
    }
    local _ = u2.Options

    u2:Notify({
        Title = 'Notification',
        Content = 'This is a notification',
        SubContent = 'SubContent',
        Duration = 5,
    })
    v6.Main:AddSection('  \u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501} [OWNER INFO/CREDITS] \u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}  ', {})
    v6.Main:AddParagraph({
        Title = 'Script is Working!',
        Content = '',
    })
    v6.Main:AddParagraph({
        Title = 'Supported Devices : Mobile- PC- Emulator',
        Content = '',
    })
    v6.Main:AddParagraph({
        Title = 'Credits to Developer: Nameless Scripts',
        Content = '',
    })
    v6.Main:AddParagraph({
        Title = 'YOUTUBE : Nameless Scripts',
        Content = '',
    })
    v6.Main:AddParagraph({
        Title = 'DISCORD : https://discord.gg/ZkptAdmFDg',
        Content = '',
    })

    local v7 = {
        Main = u5:AddTab({
            Title = '\u{fffd}\u{fffd} SETTINGS',
            Icon = 'user-cog',
        }),
    }

    v7.Main:AddSection('Attack Settings', {})

    local u8 = false
    local u9 = ''
    local _DropdownAutoAttack = v7.Main:AddDropdown('DropdownAutoAttack', {
        Title = 'Select A Mode',
        Description = 'Selected Mode Will be Used In Auto Attacking',
        Values = {
            'Warrior',
            'Mage',
        },
        Multi = false,
        Default = 1,
    })

    _DropdownAutoAttack:SetValue('')
    _DropdownAutoAttack:OnChanged(function(p11)
        u9 = p11
    end)

    local _ToogleAutoAttackSelect = v7.Main:AddToggle('ToogleAutoAttackSelect', {
        Title = 'Auto Attack Selected',
        Default = false,
    })

    local function u13()
        while u8 do
            if u8 then
                if u9 ~= 'Warrior' then
                    if u9 == 'Mage' then
                        game:GetService('ReplicatedStorage'):WaitForChild('Bolt'):FireServer()
                    end
                else
                    game:GetService('ReplicatedStorage').Swing:FireServer()
                end
            end

            wait()
        end
    end

    _ToogleAutoAttackSelect:OnChanged(function(p14)
        u8 = p14

        if u8 then
            spawn(u13)
        end
    end)

    if _ToogleAutoAttackSelect.Value then
        spawn(u13)
    end

    v7.Main:AddSection('Skills Settings', {})

    local _ToogleAutoSkillE = v7.Main:AddToggle('ToogleAutoSkillE', {
        Title = 'Auto Skill E',
        Default = false,
    })

    local function v16()
        while _ToogleAutoSkillE.Value do
            game:GetService('ReplicatedStorage'):WaitForChild('useSpell'):FireServer(unpack({
                'E',
            }))
            wait()
        end
    end

    local v17 = _ToogleAutoSkillE

    _ToogleAutoSkillE.OnChanged(v17, v16)
    v16()

    local _ToogleAutoSkillQ = v7.Main:AddToggle('ToogleAutoSkillQ', {
        Title = 'Auto Skill Q',
        Default = false,
    })

    local function v19()
        while _ToogleAutoSkillQ.Value do
            game:GetService('ReplicatedStorage'):WaitForChild('useSpell'):FireServer(unpack({
                'Q',
            }))
            wait()
        end
    end

    local v20 = _ToogleAutoSkillQ

    _ToogleAutoSkillQ.OnChanged(v20, v19)
    v19()

    local _ToogleAutoSkillR = v7.Main:AddToggle('ToogleAutoSkillR', {
        Title = 'Auto Skill R',
        Default = false,
    })

    local function v22()
        while _ToogleAutoSkillR.Value do
            game:GetService('ReplicatedStorage'):WaitForChild('useSpell'):FireServer(unpack({
                'R',
            }))
            wait()
        end
    end

    local v23 = _ToogleAutoSkillR

    _ToogleAutoSkillR.OnChanged(v23, v22)
    v22()
    v7.Main:AddSection('Dungeon Settings', {})

    local _ToogleAutoRetry = v7.Main:AddToggle('ToogleAutoRetry', {
        Title = 'Auto Retry Dungeon',
        Default = false,
    })

    local function v25()
        while _ToogleAutoRetry.Value do
            game:GetService('ReplicatedStorage'):WaitForChild('voteRemote'):FireServer(unpack({
                'repeat',
            }))
            wait()
        end
    end

    local v26 = _ToogleAutoRetry

    _ToogleAutoRetry.OnChanged(v26, v25)
    v25()

    local _ToogleAutoStart = v7.Main:AddToggle('ToogleAutoStart', {
        Title = 'Auto Start Dungeon',
        Default = false,
    })

    local function v28()
        while _ToogleAutoStart.Value do
            game:GetService('ReplicatedStorage'):WaitForChild('StartDungeon'):FireServer()
            wait()
        end
    end

    local v29 = _ToogleAutoStart

    _ToogleAutoStart.OnChanged(v29, v28)
    v28()
    v7.Main:AddSection('Auto Heal', {})

    local _Players = game:GetService('Players')
    local _HealingZones = game.Workspace:FindFirstChild('HealingZones')
    local u32 = false
    local u33 = ''
    local _DropdownHPToCollectHeal = v7.Main:AddDropdown('DropdownHPToCollectHeal', {
        Title = 'HP to Collect Heal',
        Description = 'Select the percentage of HP at which you want to collect Heal',
        Values = {
            '10%',
            '20%',
            '30%',
            '40%',
            '50%',
            '60%',
            '70%',
            '80%',
            '90%',
        },
        Multi = false,
        Default = 5,
    })

    _DropdownHPToCollectHeal:SetValue('50%')
    _DropdownHPToCollectHeal:OnChanged(function(p35)
        u33 = p35
    end)

    local _CollectHealsToggle = v7.Main:AddToggle('CollectHealsToggle', {
        Title = 'Collect Heals at Selected HP',
        Default = false,
    })

    local function u44()
        local _LocalPlayer = _Players.LocalPlayer
        local _HumanoidRootPart = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):FindFirstChild('HumanoidRootPart')

        if _HealingZones and _HumanoidRootPart then
            local v39 = _HealingZones
            local v40, v41, v42 = ipairs(v39:GetDescendants())

            while true do
                local v43

                v42, v43 = v40(v41, v42)

                if v42 == nil then
                    break
                end
                if v43:IsA('BasePart') and v43.Name == 'Heal' then
                    v43.CFrame = _HumanoidRootPart.CFrame

                    wait(0.05)
                end
            end
        end
    end
    local function u47()
        while u32 do
            if u33 ~= '' then
                local _LocalPlayer2 = _Players.LocalPlayer
                local _Humanoid = (_LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()):FindFirstChildOfClass('Humanoid')

                if _Humanoid and _Humanoid.Health / _Humanoid.MaxHealth * 100 <= tonumber(string.sub(u33, 1, -2)) then
                    u44()
                end
            end

            wait(0.1)
        end
    end

    _CollectHealsToggle:OnChanged(function(p48)
        u32 = p48

        if u32 then
            spawn(u47)
        end
    end)

    if _CollectHealsToggle.Value then
        spawn(u47)
    end

    local v49 = {
        Main = u5:AddTab({
            Title = '\u{fffd}\u{fffd} DUNGEON',
            Icon = 'skull',
        }),
    }

    v49.Main:AddSection('Normal Dungeons Farm', {})
    v49.Main:AddParagraph({
        Title = 'Warning!!',
        Content = 'Make Sure That Auto Start And Auto Retry Is On In \n[\u{2551} SETTINGS] Before You Configure this',
    })

    local u50 = false
    local u51 = ''
    local u52 = false
    local u53 = CFrame.new(-469.518768, -284.736572, -1463.79724, 0.999945402, -1.52178377e-8, -0.0104502225, 1.47565933e-8, 1, -4.42143282e-8, 0.0104502225, 4.40577033e-8, 0.999945402)
    local _SelectNormalMode = v49.Main:AddDropdown('SelectNormalMode', {
        Title = 'Select A Dungeon Mode',
        Values = {
            'Low Range',
            'Medium Range',
            'High Range',
        },
        Multi = false,
        Default = 1,
    })

    _SelectNormalMode:SetValue('')
    _SelectNormalMode:OnChanged(function(p55)
        u51 = p55
        u52 = false
    end)

    local _AutoFarmDungeonNormal = v49.Main:AddToggle('AutoFarmDungeonNormal', {
        Title = 'Auto Farm Selected',
        Default = false,
    })
    local u57 = false

    local function u68()
        local _huge = math.huge
        local _Position = game.Players.LocalPlayer.Character.HumanoidRootPart.Position
        local v60, v61, v62 = pairs(game.Workspace.Enemies:GetChildren())
        local v63 = nil

        while true do
            local v64

            v62, v64 = v60(v61, v62)

            if v62 == nil then
                break
            end
            if v64:IsA('Model') then
                local _Humanoid2 = v64:FindFirstChild('Humanoid')

                if _Humanoid2 and _Humanoid2.Health > 0 then
                    local v66 = v64:FindFirstChild('HumanoidRootPart') or v64:FindFirstChild('RootPart') or (v64:FindFirstChild('HitboxPart') or v64:FindFirstChild('HRP'))

                    if v66 then
                        local _magnitude = (v66.Position - _Position).magnitude

                        if _magnitude < _huge then
                            v63 = v64
                            _huge = _magnitude
                        end
                    end
                end
            end
        end

        return v63
    end
    local function u76(p69, p70, p71)
        if p69 and not p69:IsA('Player') then
            local _HumanoidRootPart2 = game.Players.LocalPlayer.Character.HumanoidRootPart
            local v73 = p69:FindFirstChild('HumanoidRootPart') or p69:FindFirstChild('RootPart') or (p69:FindFirstChild('HitboxPart') or p69:FindFirstChild('HRP'))

            if v73 then
                local v74 = CFrame.Angles(0, math.rad(180), 0)
                local v75 = CFrame.Angles(math.rad(p71), 0, 0)

                _HumanoidRootPart2.CFrame = CFrame.new(v73.Position + p70) * v74 * v75
            end
        end
    end
    local function u77()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = u53
        u52 = true
    end
    local function v79()
        if u57 then
            local v78 = u68()

            if v78 then
                if u51 ~= 'High Range' then
                    if u51 ~= 'Low Range' then
                        if u51 == 'Medium Range' then
                            u76(v78, Vector3.new(0, 45, -55), -45)
                        end
                    else
                        u76(v78, Vector3.new(0, 20, -10), -45)
                    end
                else
                    u76(v78, Vector3.new(0, 53, -60), -45)
                end
            else
                u77()
            end
        end
    end
    local function u80()
        while u50 do
            u57 = u51 ~= ''

            wait()
        end
    end

    _AutoFarmDungeonNormal:OnChanged(function(p81)
        u50 = p81
        u52 = false

        if u50 then
            spawn(u80)
        else
            u57 = false
        end
    end)

    if _AutoFarmDungeonNormal.Value then
        spawn(u80)
    end

    game:GetService('RunService').Heartbeat:Connect(v79)
    v49.Main:AddSection('Ethereal Farlands Farm Only!', {})

    local u82 = false
    local u83 = ''
    local u84 = ''
    local u85 = false
    local u86 = false
    local u87 = false
    local u88 = false
    local u89 = false
    local u90 = false
    local u91 = CFrame.new(-70.9733047, -69.4129944, -414.417969, -0.986244559, 3.47089757e-9, -0.16529271, 4.270448e-9, 1, -4.48179716e-9, 0.16529271, -5.12602183e-9, -0.986244559)
    local u92 = CFrame.new(-471.317047, -284.736572, -1465.23669, 0.999974728, -9.506774029999999e-8, -0.00711306185, 9.50683514e-8, 1, -2.52060844e-10, 0.00711306185, -4.24172586e-10, 0.999974728)
    local u93 = CFrame.new(-433.665894, -431.850128, -2262.10669, -0.849688709, 2.22802239e-8, 0.527284682, 4.81381601e-10, 1, -4.14789199e-8, -0.527284682, -3.49903466e-8, -0.849688709)
    local u94 = CFrame.new(-592.234985, -427.735596, -3068.17261, -0.0304632597, 4.8336477e-9, 0.999535859, -2.28007413e-9, 1, -4.90538277e-9, -0.999535859, -2.42844989e-9, -0.0304632597)
    local u95 = CFrame.new(-574.943726, -277.9664, -3817.45264, 0.495527983, 8.86978739e-8, -0.868591964, 1.7750777e-12, 1, 1.0211786600000001e-7, 0.868591964, -5.0603802e-8, 0.495527983)

    local function u96()
        u85 = false
        u86 = false
        u87 = false
        u88 = false
        u90 = false
    end
    local function v99()
        local _LocalPlayer3 = game.Players.LocalPlayer

        if _LocalPlayer3.Character then
            _LocalPlayer3.Character:WaitForChild('Humanoid').Died:Connect(function()
                u96()
                _LocalPlayer3.CharacterAdded:Wait()
                wait(1)
            end)
        end

        _LocalPlayer3.CharacterAdded:Connect(function(p98)
            p98:WaitForChild('Humanoid').Died:Connect(function()
                u96()
                _LocalPlayer3.CharacterAdded:Wait()
                wait(1)
            end)
        end)
    end

    local _DropdownSelectSpecificDungeon = v49.Main:AddDropdown('DropdownSelectSpecificDungeon', {
        Title = 'Select Specific Dungeon',
        Values = {
            'Ethereal Farlands Dungeon',
        },
        Multi = false,
        Default = 1,
    })

    _DropdownSelectSpecificDungeon:SetValue('')
    _DropdownSelectSpecificDungeon:OnChanged(function(p101)
        u83 = p101

        u96()

        u89 = false
    end)

    local _DropdownSelectDungeonMode = v49.Main:AddDropdown('DropdownSelectDungeonMode', {
        Title = 'Select A Dungeon Mode',
        Values = {
            'Low Range',
            'Medium Range',
            'High Range',
        },
        Multi = false,
        Default = 1,
    })

    _DropdownSelectDungeonMode:SetValue('')
    _DropdownSelectDungeonMode:OnChanged(function(p103)
        u84 = p103

        u96()
    end)

    local _ToogleAutoFarmDungeon = v49.Main:AddToggle('ToogleAutoFarmDungeon', {
        Title = 'Auto Farm Selected',
        Default = false,
    })
    local u105 = false
    local u106 = 0

    local function u119()
        local _huge2 = math.huge
        local v108 = nil
        local _Character = game.Players.LocalPlayer.Character

        if not _Character then
            return nil
        end

        local _HumanoidRootPart3 = _Character:FindFirstChild('HumanoidRootPart')

        if not _HumanoidRootPart3 then
            return nil
        end

        local _Position2 = _HumanoidRootPart3.Position
        local v112, v113, v114 = pairs(game.Workspace.Enemies:GetChildren())

        while true do
            local v115

            v114, v115 = v112(v113, v114)

            if v114 == nil then
                break
            end
            if v115:IsA('Model') then
                local _Humanoid3 = v115:FindFirstChild('Humanoid')

                if _Humanoid3 and _Humanoid3.Health > 0 then
                    local v117 = v115:FindFirstChild('HumanoidRootPart') or v115:FindFirstChild('RootPart') or (v115:FindFirstChild('HitboxPart') or v115:FindFirstChild('HRP'))

                    if v117 then
                        local _magnitude2 = (v117.Position - _Position2).magnitude

                        if _magnitude2 <= 1000 then
                            if _magnitude2 < _huge2 then
                                v108 = v115
                                _huge2 = _magnitude2
                            end
                        end
                    end
                end
            end
        end

        return v108
    end
    local function u128(p120, p121, p122)
        if p120 and not p120:IsA('Player') then
            local _Character2 = game.Players.LocalPlayer.Character

            if not _Character2 then
                return
            end

            local _HumanoidRootPart4 = _Character2:FindFirstChild('HumanoidRootPart')

            if not _HumanoidRootPart4 then
                return
            end

            local v125 = p120:FindFirstChild('HumanoidRootPart') or p120:FindFirstChild('RootPart') or (p120:FindFirstChild('HitboxPart') or p120:FindFirstChild('HRP'))

            if v125 then
                local v126 = CFrame.Angles(0, math.rad(180), 0)
                local v127 = CFrame.Angles(math.rad(p122), 0, 0)

                _HumanoidRootPart4.CFrame = CFrame.new(v125.Position + p121) * v126 * v127
            end
        end
    end
    local function u137(p129)
        if u90 then
            return false
        end

        u90 = true

        local _Character3 = game.Players.LocalPlayer.Character

        if not _Character3 then
            u90 = false

            return false
        end

        local _HumanoidRootPart5 = _Character3:FindFirstChild('HumanoidRootPart')
        local _Humanoid4 = _Character3:FindFirstChild('Humanoid')

        if not (_HumanoidRootPart5 and _Humanoid4) then
            u90 = false

            return false
        end

        _Humanoid4:ChangeState(Enum.HumanoidStateType.Flying)

        local v133 = tick()
        local v134 = 5

        while(_HumanoidRootPart5.Position - p129.Position).Magnitude > 5 do
            if not _Character3:IsDescendantOf(game.Workspace) then
                u90 = false

                return false
            end

            local v135 = tick() - v133
            local v136 = math.min(v135 / v134, 1)

            _HumanoidRootPart5.CFrame = _HumanoidRootPart5.CFrame:Lerp(p129, v136)

            game:GetService('RunService').Heartbeat:Wait()

            if v136 >= 1 then
                break
            end
        end

        _Humanoid4:ChangeState(Enum.HumanoidStateType.GettingUp)

        u90 = false

        return true
    end
    local function u144(p138)
        local v139, v140, v141 = ipairs({
            'HumanoidRootPart',
            'RootPart',
            'HitboxPart',
            'HRP',
        })

        while true do
            local v142

            v141, v142 = v139(v140, v141)

            if v141 == nil then
                break
            end

            local v143 = p138:FindFirstChild(v142)

            if v143 then
                return v143
            end
        end

        return nil
    end
    local function u149()
        if workspace.Enemies then
            local v145, v146, v147 = pairs(workspace.Enemies:GetChildren())

            while true do
                local v148

                v147, v148 = v145(v146, v147)

                if v147 == nil then
                    break
                end
                if v148.Name == 'Emberwing' then
                    if not u89 then
                        u89 = u137(u95)

                        wait(1)
                    end
                    if u144(v148) then
                        if u84 ~= 'High Range' then
                            if u84 ~= 'Low Range' then
                                if u84 == 'Medium Range' then
                                    u128(v148, Vector3.new(0, 45, -55), -45)
                                end
                            else
                                u128(v148, Vector3.new(0, 20, -10), -45)
                            end
                        else
                            u128(v148, Vector3.new(0, 53, -60), -45)
                        end
                    else
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = u95
                    end

                    return true
                end
            end
        end

        return false
    end
    local function v152()
        if u105 and not u83 ~= 'Ethereal Farlands Dungeon' then
            if game.Players.LocalPlayer.Character then
                if u149() then
                    wait(1)
                else
                    local v150 = u119()
                    local _currentRoom = workspace.roomInformation:FindFirstChild('currentRoom')

                    if v150 then
                        if not u90 then
                            if u84 ~= 'High Range' then
                                if u84 ~= 'Low Range' then
                                    if u84 == 'Medium Range' then
                                        u128(v150, Vector3.new(0, 45, -55), -45)
                                    end
                                else
                                    u128(v150, Vector3.new(0, 20, -10), -45)
                                end
                            else
                                u128(v150, Vector3.new(0, 53, -60), -45)
                            end
                        end
                    elseif _currentRoom and _currentRoom:IsA('IntValue') then
                        if _currentRoom.Value ~= 6 then
                            if _currentRoom.Value == 8 then
                                if u87 then
                                    if u87 and not u88 then
                                        wait(1)

                                        u88 = u137(u94)
                                    end
                                else
                                    u87 = u137(u93)
                                end
                            end
                        elseif u85 then
                            if u85 and not u86 then
                                wait(1)

                                u86 = u137(u92)
                            end
                        else
                            u85 = u137(u91)
                        end
                    end
                end
            else
                return
            end
        else
            return
        end
    end
    local function u153()
        while u82 do
            u105 = u83 ~= '' and u84 ~= ''

            wait()
        end
    end

    _ToogleAutoFarmDungeon:OnChanged(function(p154)
        u82 = p154

        u96()

        u106 = 0

        if u82 then
            spawn(u153)
        else
            u105 = false
        end
    end)

    if _ToogleAutoFarmDungeon.Value then
        spawn(u153)
    end

    v99()
    game:GetService('RunService').Heartbeat:Connect(v152)
    v49.Main:AddSection('Infinity Mode Farm', {})

    local u155 = ''
    local u156 = ''
    local u157 = false
    local _VirtualInputManager = game:GetService('VirtualInputManager')
    local _CurrentCamera = game.Workspace.CurrentCamera
    local _LocalPlayer4 = game.Players.LocalPlayer

    local function u161()
        game:GetService('ReplicatedStorage'):WaitForChild('StartDungeon'):FireServer()
    end
    local function u174()
        local _huge3 = math.huge
        local u163 = nil
        local _HumanoidRootPart6 = _LocalPlayer4.Character:FindFirstChild('HumanoidRootPart')

        if not _HumanoidRootPart6 then
            return nil
        end

        local _Position3 = _HumanoidRootPart6.Position

        local function u172(p166)
            local v167, v168, v169 = pairs(p166:GetChildren())

            while true do
                local v170

                v169, v170 = v167(v168, v169)

                if v169 == nil then
                    break
                end
                if v170:IsA('Model') and v170:FindFirstChild('HumanoidRootPart') then
                    local _magnitude3 = (v170.HumanoidRootPart.Position - _Position3).magnitude

                    if _magnitude3 < _huge3 then
                        _huge3 = _magnitude3
                        u163 = v170
                    end
                elseif v170:IsA('Folder') then
                    u172(v170)
                end
            end
        end

        local _Enemies = game.Workspace:FindFirstChild('Enemies')

        if _Enemies then
            u172(_Enemies)
        end

        return u163
    end
    local function u180(p175)
        if p175 and not p175:IsA('Player') then
            local _HumanoidRootPart7 = _LocalPlayer4.Character:FindFirstChild('HumanoidRootPart')

            if not _HumanoidRootPart7 then
                return
            end

            local v177

            if u156 ~= 'Low Range' then
                if u156 ~= 'Medium Range' then
                    if u156 ~= 'High Range' then
                        v177 = Vector3.new(0, 20, 0)
                    else
                        v177 = Vector3.new(0, 53, -50)
                    end
                else
                    v177 = Vector3.new(0, 45, -30)
                end
            else
                v177 = Vector3.new(0, 20, -10)
            end

            local v178 = p175.HumanoidRootPart.Position + v177
            local _Unit = (p175.HumanoidRootPart.Position - v178).Unit

            _HumanoidRootPart7.CFrame = CFrame.new(v178, v178 + _Unit)
        end
    end
    local function u183(p181)
        local _HumanoidRootPart8 = _LocalPlayer4.Character:FindFirstChild('HumanoidRootPart')

        if _HumanoidRootPart8 then
            _HumanoidRootPart8.CFrame = p181
        end
    end
    local function u185()
        local v184

        if u155 ~= 'Middle Door' then
            if u155 ~= 'Right Door' then
                if u155 ~= 'Left Door' then
                    return
                end

                v184 = Vector3.new(-428.986847, 195.927963, 287.046539)
            else
                v184 = Vector3.new(-320.698517, 195.927963, 287.046539)
            end
        else
            v184 = Vector3.new(-374.842682, 197.359695, 283.874786)
        end

        u183((CFrame.new(v184)))
    end
    local function u186()
        _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
        wait(2)
        _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
    end
    local function u188(p187)
        _CurrentCamera.CameraType = Enum.CameraType.Scriptable
        _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, p187.Position)
    end
    local function u189()
        _CurrentCamera.CameraType = Enum.CameraType.Custom
    end
    local function u193()
        local _Treasure = game.Workspace:FindFirstChild('Treasure')

        if not (_Treasure and _Treasure:FindFirstChild('ringRewardsPart')) then
            u189()

            return false
        end

        local _ringRewardsPart = _Treasure.ringRewardsPart

        u188(_ringRewardsPart)

        local v192 = _ringRewardsPart.Position + Vector3.new(0, 8, 0)

        u183((CFrame.new(v192)))
        wait(1)
        u186()

        return true
    end

    local u194 = nil

    local function u196()
        if u157 then
            if u193() then
                wait(5)
            else
                local v195 = u174()

                if v195 then
                    u180(v195)
                else
                    u185()
                    wait(5)
                    u161()
                end
            end
        end
    end

    local _DropDownAutoSelectDoor = v49.Main:AddDropdown('DropDownAutoSelectDoor', {
        Title = 'Select A Door',
        Description = 'Select A Door You Want to Auto Pick',
        Values = {
            'Middle Door',
            'Right Door',
            'Left Door',
        },
        Multi = false,
        Default = 1,
    })

    _DropDownAutoSelectDoor:SetValue('')
    _DropDownAutoSelectDoor:OnChanged(function(p198)
        u155 = p198
    end)

    local _DropDownSelectRange = v49.Main:AddDropdown('DropDownSelectRange', {
        Title = 'Select Range Mode',
        Description = 'Select a Range Mode for Enemy Teleportation',
        Values = {
            'Low Range',
            'Medium Range',
            'High Range',
        },
        Multi = false,
        Default = 1,
    })

    _DropDownSelectRange:SetValue('')
    _DropDownSelectRange:OnChanged(function(p200)
        u156 = p200
    end)
    v49.Main:AddToggle('ToogleAutoInfinity', {
        Title = 'Auto Farm Infinity Mode',
        Description = 'This Will Start Auto Farming the Infinity Mode',
        Default = false,
    }):OnChanged(function(p201)
        u157 = p201

        if u157 then
            u161()

            if u194 then
                u194:Disconnect()
            end

            u194 = game:GetService('RunService').Heartbeat:Connect(u196)
        else
            if u194 then
                u194:Disconnect()
            end

            u189()
        end
    end)

    local v202 = {
        Main = u5:AddTab({
            Title = '\u{fffd}\u{fffd} EVENT',
            Icon = 'gem',
        }),
    }

    v202.Main:AddSection('Crustacean Invasion ', {})

    local u203 = false
    local _ToogleAutoFarmEvent = v202.Main:AddToggle('ToogleAutoFarmEvent', {
        Title = 'Enable Auto Farm Event',
        Description = 'Turn This On to Start Auto Farming Crustacean Event',
        Default = false,
    })
    local u205 = false
    local u206 = CFrame.new(211.786484, 12.1059856, 19.0991955)
    local u207 = 300

    local function u219(p208, p209)
        local _huge4 = math.huge
        local v211, v212, v213 = pairs(game.Workspace.Enemies:GetChildren())
        local v214 = nil

        while true do
            local v215

            v213, v215 = v211(v212, v213)

            if v213 == nil then
                break
            end
            if v215:IsA('Model') then
                local _Humanoid5 = v215:FindFirstChild('Humanoid')

                if _Humanoid5 and _Humanoid5.Health > 0 then
                    local v217 = v215:FindFirstChild('HumanoidRootPart') or v215:FindFirstChild('RootPart') or (v215:FindFirstChild('HitboxPart') or v215:FindFirstChild('HRP'))

                    if v217 then
                        local _magnitude4 = (v217.Position - p208.Position).magnitude

                        if _magnitude4 <= p209 then
                            if _magnitude4 < _huge4 then
                                v214 = v215
                                _huge4 = _magnitude4
                            end
                        end
                    end
                end
            end
        end

        return v214
    end
    local function u230()
        local _huge5 = math.huge
        local _Position4 = game.Players.LocalPlayer.Character.HumanoidRootPart.Position
        local v222, v223, v224 = pairs(game.Workspace.Enemies:GetChildren())
        local v225 = nil

        while true do
            local v226

            v224, v226 = v222(v223, v224)

            if v224 == nil then
                break
            end
            if v226:IsA('Model') then
                local _Humanoid6 = v226:FindFirstChild('Humanoid')

                if _Humanoid6 and _Humanoid6.Health > 0 then
                    local v228 = v226:FindFirstChild('HumanoidRootPart') or v226:FindFirstChild('RootPart') or (v226:FindFirstChild('HitboxPart') or v226:FindFirstChild('HRP'))

                    if v228 then
                        local _magnitude5 = (v228.Position - _Position4).magnitude

                        if _magnitude5 < _huge5 then
                            v225 = v226
                            _huge5 = _magnitude5
                        end
                    end
                end
            end
        end

        return v225
    end
    local function u237(p231)
        if p231 and not p231:IsA('Player') then
            local _HumanoidRootPart9 = game.Players.LocalPlayer.Character.HumanoidRootPart
            local v233 = p231:FindFirstChild('HumanoidRootPart') or p231:FindFirstChild('RootPart') or (p231:FindFirstChild('HitboxPart') or p231:FindFirstChild('HRP'))

            if v233 then
                local v234 = Vector3.new(0, 20, -10)
                local v235 = CFrame.Angles(0, math.rad(180), 0)
                local v236 = CFrame.Angles(math.rad(-45), 0, 0)

                _HumanoidRootPart9.CFrame = CFrame.new(v233.Position + v234) * v235 * v236
            end
        end
    end
    local function v240()
        if u205 then
            local v238 = u219(u206, u207)

            if v238 then
                u237(v238)
            else
                local v239 = u230()

                if v239 then
                    u237(v239)
                end
            end
        end
    end
    local function u241()
        while u203 do
            u205 = true

            wait()
        end
    end

    _ToogleAutoFarmEvent:OnChanged(function(p242)
        u203 = p242

        if u203 then
            spawn(u241)
        else
            u205 = false
        end
    end)

    if _ToogleAutoFarmEvent.Value then
        spawn(u241)
    end

    game:GetService('RunService').Heartbeat:Connect(v240)

    local v243 = {
        Main = u5:AddTab({
            Title = '\u{fffd}\u{fffd} STATS',
            Icon = 'bar-chart-3',
        }),
    }
    local _ToogleAutoSpell = v243.Main:AddToggle('ToogleAutoSpell', {
        Title = 'SPELL',
        Default = false,
    })

    local function v245()
        while _ToogleAutoSpell.Value do
            game:GetService('ReplicatedStorage'):WaitForChild('addSkillPoints'):FireServer(unpack({
                'spell',
                1,
            }))
            wait()
        end
    end

    local v246 = _ToogleAutoSpell

    _ToogleAutoSpell.OnChanged(v246, v245)
    v245()

    local _ToogleAutoPhysical = v243.Main:AddToggle('ToogleAutoPhysical', {
        Title = 'PHYSICAL',
        Default = false,
    })

    local function v248()
        while _ToogleAutoPhysical.Value do
            game:GetService('ReplicatedStorage'):WaitForChild('addSkillPoints'):FireServer(unpack({
                'physical',
                1,
            }))
            wait()
        end
    end

    local v249 = _ToogleAutoPhysical

    _ToogleAutoPhysical.OnChanged(v249, v248)
    v248()

    local _ToogleAutoHealth = v243.Main:AddToggle('ToogleAutoHealth', {
        Title = 'HEALTH',
        Default = false,
    })

    local function v251()
        while _ToogleAutoHealth.Value do
            game:GetService('ReplicatedStorage'):WaitForChild('addSkillPoints'):FireServer(unpack({
                'spell',
                1,
            }))
            wait()
        end
    end

    local v252 = _ToogleAutoHealth

    _ToogleAutoHealth.OnChanged(v252, v251)
    v251()

    local v253 = {
        Main = u5:AddTab({
            Title = '\u{fffd}\u{fffd} MISC',
            Icon = 'skull',
        }),
    }
    local _level = game:GetService('Players').LocalPlayer:WaitForChild('data'):WaitForChild('level')

    local function u257(p255)
        local v256 = {
            Map = '',
            Difficulty = '',
            LevelRequirement = 0,
            Calamity = false,
            Halloween = false,
            Hardcore = false,
            NoHit = false,
            Private = false,
        }

        if p255 < 5 then
            v256.LevelRequirement = 1
            v256.Difficulty = 'Normal'
            v256.Map = 'Raided Village'
        elseif p255 < 10 then
            v256.LevelRequirement = 5
            v256.Difficulty = 'Expert'
            v256.Map = 'Raided Village'
        elseif p255 < 20 then
            v256.Calamity = true
            v256.LevelRequirement = 10
            v256.Difficulty = 'Chaos'
            v256.Map = 'Raided Village'
        elseif p255 < 25 then
            v256.LevelRequirement = 20
            v256.Difficulty = 'Normal'
            v256.Map = 'Sunken Fortress'
        elseif p255 < 30 then
            v256.LevelRequirement = 25
            v256.Difficulty = 'Expert'
            v256.Map = 'Sunken Fortress'
        elseif p255 < 40 then
            v256.Calamity = true
            v256.LevelRequirement = 30
            v256.Difficulty = 'Chaos'
            v256.Map = 'Sunken Fortress'
        elseif p255 < 45 then
            v256.LevelRequirement = 40
            v256.Difficulty = 'Normal'
            v256.Map = 'Cursed Marshes'
        elseif p255 < 50 then
            v256.LevelRequirement = 45
            v256.Difficulty = 'Expert'
            v256.Map = 'Cursed Marshes'
        elseif p255 < 60 then
            v256.Calamity = true
            v256.LevelRequirement = 50
            v256.Difficulty = 'Chaos'
            v256.Map = 'Cursed Marshes'
        elseif p255 < 65 then
            v256.LevelRequirement = 60
            v256.Difficulty = 'Normal'
            v256.Map = "Ragnar\u{f6}k's Descent"
        elseif p255 < 70 then
            v256.LevelRequirement = 65
            v256.Difficulty = 'Expert'
            v256.Map = "Ragnar\u{f6}k's Descent"
        elseif p255 < 80 then
            v256.Calamity = true
            v256.LevelRequirement = 70
            v256.Difficulty = 'Chaos'
            v256.Map = "Ragnar\u{f6}k's Descent"
        elseif p255 < 85 then
            v256.LevelRequirement = 80
            v256.Difficulty = 'Normal'
            v256.Map = 'Thundering Peaks'
        elseif p255 < 90 then
            v256.LevelRequirement = 85
            v256.Difficulty = 'Expert'
            v256.Map = 'Thundering Peaks'
        elseif p255 < 100 then
            v256.Calamity = true
            v256.LevelRequirement = 90
            v256.Difficulty = 'Chaos'
            v256.Map = 'Thundering Peaks'
        elseif p255 < 105 then
            v256.LevelRequirement = 100
            v256.Difficulty = 'Normal'
            v256.Map = 'Fallen Paradise'
        elseif p255 < 110 then
            v256.LevelRequirement = 105
            v256.Difficulty = 'Expert'
            v256.Map = 'Fallen Paradise'
        elseif p255 < 120 then
            v256.Calamity = true
            v256.LevelRequirement = 110
            v256.Difficulty = 'Chaos'
            v256.Map = 'Fallen Paradise'
        elseif p255 < 125 then
            v256.LevelRequirement = 120
            v256.Difficulty = 'Normal'
            v256.Map = 'Eternal Domain'
        elseif p255 < 130 then
            v256.LevelRequirement = 125
            v256.Difficulty = 'Expert'
            v256.Map = 'Eternal Domain'
        elseif p255 < 140 then
            v256.Calamity = true
            v256.LevelRequirement = 130
            v256.Difficulty = 'Chaos'
            v256.Map = 'Eternal Domain'
        elseif p255 < 145 then
            v256.LevelRequirement = 140
            v256.Difficulty = 'Normal'
            v256.Map = 'Stardust Citadel'
        elseif p255 < 150 then
            v256.LevelRequirement = 145
            v256.Difficulty = 'Expert'
            v256.Map = 'Stardust Citadel'
        elseif p255 < 160 then
            v256.Calamity = true
            v256.LevelRequirement = 150
            v256.Difficulty = 'Chaos'
            v256.Map = 'Stardust Citadel'
        elseif p255 < 175 then
            v256.LevelRequirement = 160
            v256.Difficulty = 'Normal'
            v256.Map = 'Ethereal Farlands'
        elseif p255 < 180 then
            v256.LevelRequirement = 175
            v256.Difficulty = 'Expert'
            v256.Map = 'Ethereal Farlands'
        else
            v256.Calamity = true
            v256.LevelRequirement = 180
            v256.Difficulty = 'Chaos'
            v256.Map = 'Ethereal Farlands'
        end

        return v256
    end
    local function u259()
        local v258 = {
            u257(_level.Value),
        }

        game:GetService('ReplicatedStorage').SwitchDungeon:FireServer(unpack(v258))
    end

    local _MyToggle = v253.Main:AddToggle('MyToggle', {
        Title = 'Auto Dungeon Switch',
        Default = false,
    })

    local function v261()
        while _MyToggle.Value do
            u259()
            wait(10)
        end
    end

    local v262 = _MyToggle

    _MyToggle.OnChanged(v262, v261)
    v261()

    local _MyToggle2 = v253.Main:AddToggle('MyToggle', {
        Title = 'Auto Equip Best Build',
        Default = false,
    })

    local function v264()
        while _MyToggle2.Value do
            game:GetService('ReplicatedStorage').EquipBest:FireServer()
            wait(720)
        end
    end

    local v265 = _MyToggle2

    _MyToggle2.OnChanged(v265, v264)
    v264()

    local v266 = {
        Main = u5:AddTab({
            Title = 'Other',
            Icon = 'book',
        }),
    }
    local _Keybind = v266.Main:AddKeybind('Keybind', {
        Title = 'KeyBind',
        Mode = 'Toggle',
        Default = 'K',
        Callback = function(p267)
            print('Keybind clicked!', p267)
        end,
        ChangedCallback = function(p268)
            print('Keybind changed!', p268)
        end,
    })
    local v270 = _Keybind

    _Keybind.OnClick(v270, function()
        local v271 = _Keybind

        print('Keybind clicked:', v271:GetState())
    end)

    local v272 = _Keybind

    _Keybind.OnChanged(v272, function()
        print('Keybind changed:', _Keybind.Value)
    end)
    task.spawn(function()
        while true do
            wait(1)

            if _Keybind:GetState() then
                print('Keybind is being held down')
            end
            if u2.Unloaded then
                return
            end
        end
    end)

    local v273 = _Keybind

    _Keybind.SetValue(v273, 'K', 'Toggle')

    local _Input = v266.Main:AddInput('Input', {
        Title = 'Input',
        Default = 'Default',
        Placeholder = 'Placeholder',
        Numeric = false,
        Finished = false,
        Callback = function(p274)
            print('Input changed:', p274)
        end,
    })
    local v276 = _Input

    _Input.OnChanged(v276, function()
        print('Input updated:', _Input.Value)
    end)
    v3:SetLibrary(u2)
    v4:SetLibrary(u2)
    v3:IgnoreThemeSettings()
    v3:SetIgnoreIndexes({})
    v4:SetFolder('FluentScriptHub')
    v3:SetFolder('FluentScriptHub/specific-game')
    v4:BuildInterfaceSection(v6.Settings)
    v3:BuildConfigSection(v6.Settings)
    u5:SelectTab(1)

    local _PlayerGui = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')
    local _UserInputService = game:GetService('UserInputService')
    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Name = 'ToggleButtonGui'
    _ScreenGui.ResetOnSpawn = false
    _ScreenGui.Parent = _PlayerGui

    local _ImageButton = Instance.new('ImageButton')

    _ImageButton.Name = 'ToggleButton'
    _ImageButton.Size = UDim2.new(0, 57, 0, 48)
    _ImageButton.Position = UDim2.new(0.1514671, 0, 0.15256618, 0)
    _ImageButton.Image = 'http://www.roblox.com/asset/?id=18470383829'
    _ImageButton.Parent = _ScreenGui
    Instance.new('UICorner').Parent = _ImageButton

    _ImageButton.MouseButton1Click:Connect(function()
        u5:Minimize()
    end)

    local u281 = nil
    local u282 = nil
    local u283 = nil
    local u284 = nil

    local function u287(p285)
        local v286 = p285.Position - u283

        _ImageButton.Position = UDim2.new(u284.X.Scale, u284.X.Offset + v286.X, u284.Y.Scale, u284.Y.Offset + v286.Y)
    end

    _ImageButton.InputBegan:Connect(function(p288)
        if p288.UserInputType == Enum.UserInputType.MouseButton1 or p288.UserInputType == Enum.UserInputType.Touch then
            u281 = true
            u283 = p288.Position
            u284 = _ImageButton.Position

            p288.Changed:Connect(function()
                if p288.UserInputState == Enum.UserInputState.End then
                    u281 = false
                end
            end)
        end
    end)
    _ImageButton.InputChanged:Connect(function(p289)
        if p289.UserInputType == Enum.UserInputType.MouseMovement or p289.UserInputType == Enum.UserInputType.Touch then
            u282 = p289
        end
    end)
    _UserInputService.InputChanged:Connect(function(p290)
        if p290 == u282 and u281 then
            u287(p290)
        end
    end)
    u2:Notify({
        Title = 'Made By : Nameless Scripts',
        Content = 'Fabled Legacy Script Loaded',
        Duration = 5,
    })
    v3:LoadAutoloadConfig()
else
    print('Player closed the GUI.')
end
