
if game.PlaceId == 13864667823 then
    local _Part = Instance.new('Part')

    _Part.Size = Vector3.new(5, 1, 5)
    _Part.Parent = game:GetService('Workspace')
    _Part.Anchored = true
    _Part.Transparency = 1

    local u2 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
    local _Events = game:GetService('ReplicatedStorage'):WaitForChild('Events')
    local u4 = 'Med Kit'
    local u5 = 5
    local u6 = false
    local _LocalPlayer = game:GetService('Players').LocalPlayer
    local _Lighting = game:GetService('Lighting')
    local _WalkSpeed = _LocalPlayer.Character.Humanoid.WalkSpeed
    local _JumpPower = _LocalPlayer.Character.Humanoid.JumpPower
    local u11 = 50
    local u12 = 100
    local _Brightness = _Lighting.Brightness
    local _FogEnd = _Lighting.FogEnd
    local _ = _Lighting.GlobalShadows
    local u15 = game:GetService('Workspace').Hails:Clone()

    getgenv().RemoveSlipping = false
    getgenv().SemiGodmode = false

    local u16 = {
        'HatCollected',
        'MaskCollected',
        'CrowbarCollected',
    }

    local function u21(p17, p18, p19, p20)
        u2:Notify({
            Title = p17,
            Content = p18,
            Duration = p19,
            Image = p20,
        })
    end
    local function u23(p22)
        pcall(function()
            _Events:WaitForChild('OnDoorHit'):FireServer(p22)
        end)
    end
    local function u28()
        local v24, v25, v26 = pairs(_LocalPlayer.Character:GetChildren())

        while true do
            local v27

            v26, v27 = v24(v25, v26)

            if v26 == nil then
                break
            end
            if v27:IsA('Tool') then
                v27.Parent = _LocalPlayer.Backpack
            end
        end
    end
    local function u33()
        local v29, v30, v31 = pairs(_LocalPlayer.Backpack:GetChildren())

        while true do
            local v32

            v31, v32 = v29(v30, v31)

            if v31 == nil then
                break
            end
            if v32:IsA('Tool') then
                v32.Parent = _LocalPlayer.Character
            end
        end
    end
    local function u35(p34)
        if p34 == 'Armor' then
            _Events:WaitForChild('Vending'):FireServer(3, 'Armor2', 'Armor', tostring(_LocalPlayer), 1)
        elseif p34 == 'Crowbar 1' or (p34 == 'Crowbar 2' or (p34 == 'Bat' or (p34 == 'Pitchfork' or (p34 == 'Hammer' or (p34 == 'Wrench' or p34 == 'Broom'))))) then
            _Events.Vending:FireServer(3, tostring(p34:gsub(' ', '')), 'Weapons', _LocalPlayer.Name, 1)
            u21('Credits To', 'Leo Dicap On V3rmillion For Making This Feature!', 5, 6034304908)
        else
            _Events:WaitForChild('GiveTool'):FireServer(tostring(p34:gsub(' ', '')))
        end
    end
    local function u40()
        local v36, v37, v38 = pairs(game:GetService('Players').LocalPlayer.PlayerGui.Assets.Note2.Note2.Note2:GetChildren())

        while true do
            local v39

            v38, v39 = v36(v37, v38)

            if v38 == nil then
                break
            end
            if v39.Name:match('Circle') and v39.Visible == true then
                u35(tostring(v39.Name:gsub('Circle', '')))
            end
        end
    end
    local function u45()
        local v41, v42, v43 = pairs(game:GetService('Players').LocalPlayer.PlayerGui.Assets.Note.Note.Note:GetChildren())

        while true do
            local v44

            v43, v44 = v41(v42, v43)

            if v43 == nil then
                break
            end
            if v44.Name:match('Circle') and v44.Visible == true then
                u35(tostring(v44.Name:gsub('Circle', '')))
            end
        end
    end
    local function u47(p46)
        _Events:WaitForChild('RainbowWhatStat'):FireServer(p46)
    end
    local function u49(p48)
        _Events:WaitForChild('Energy'):FireServer(-p48, false, false)
    end
    local function u51(p50)
        _LocalPlayer.Character.HumanoidRootPart.CFrame = p50
    end
    local function u52()
        u40()
        task.wait(0.1)
        u35('Armor')
        task.wait(0.1)

        for _ = 1, 5 do
            u47('Speed')
            u47('Strength')
        end

        task.wait(0.1)
        u28()

        for _ = 1, 15 do
            u35('Gold Pizza')
            task.wait(0.05)
        end
    end
    local function u53()
        u28()
        task.wait(0.2)
        u35('Golden Apple')
        task.wait(0.5)

        _LocalPlayer.Backpack:WaitForChild('GoldenApple').Parent = _LocalPlayer.Character

        task.wait(0.5)
        _Events:WaitForChild('HealTheNoobs'):FireServer()
    end
    local function u54()
        u35('Pizza')
        _Events.Energy:FireServer(25, 'Pizza')
    end
    local function u59()
        local v55, v56, v57 = pairs(game:GetService('Workspace').FallenTrees:GetChildren())

        while true do
            local v58

            v57, v58 = v55(v56, v57)

            if v57 == nil then
                break
            end

            for _ = 1, 20 do
                if v58:FindFirstChild('TreeHitPart') then
                    _Events.RoadMissionEvent:FireServer(1, v58.TreeHitPart, 5)
                end
            end
        end
    end
    local function u72()
        pcall(function()
            local v60, v61, v62 = pairs(game:GetService('Workspace').BadGuys:GetChildren())

            while true do
                local v63

                v62, v63 = v60(v61, v62)

                if v62 == nil then
                    break
                end

                v63:FindFirstChild('Humanoid', true).Health = 0
            end

            local v64, v65, v66 = pairs(game:GetService('Workspace').BadGuysBoss:GetChildren())

            while true do
                local v67

                v66, v67 = v64(v65, v66)

                if v66 == nil then
                    break
                end

                v67:FindFirstChild('Humanoid', true).Health = 0
            end

            local v68, v69, v70 = pairs(game:GetService('Workspace').BadGuysFront:GetChildren())

            while true do
                local v71

                v70, v71 = v68(v69, v70)

                if v70 == nil then
                    break
                end

                v71:FindFirstChild('Humanoid', true).Health = 0
            end
        end)
    end
    local function u85()
        pcall(function()
            local v73, v74, v75 = pairs(game:GetService('Workspace').BadGuys:GetChildren())

            while true do
                local v76

                v75, v76 = v73(v74, v75)

                if v75 == nil then
                    break
                end

                _Events:WaitForChild('HitBadguy'):FireServer(v76, 64.8, 4)
            end

            local v77, v78, v79 = pairs(game:GetService('Workspace').BadGuysBoss:GetChildren())

            while true do
                local v80

                v79, v80 = v77(v78, v79)

                if v79 == nil then
                    break
                end

                _Events:WaitForChild('HitBadguy'):FireServer(v80, 64.8, 4)
            end

            local v81, v82, v83 = pairs(game:GetService('Workspace').BadGuysFront:GetChildren())

            while true do
                local v84

                v83, v84 = v81(v82, v83)

                if v83 == nil then
                    break
                end

                _Events:WaitForChild('HitBadguy'):FireServer(v84, 64.8, 4)
            end

            if game:GetService('Workspace'):FindFirstChild('BadGuyPizza', true) then
                _Events:WaitForChild('HitBadguy'):FireServer(game:GetService('Workspace'):FindFirstChild('BadGuyPizza', true), 64.8, 4)
            end
            if game:GetService('Workspace'):FindFirstChild('BadGuyBrute') then
                _Events:WaitForChild('HitBadguy'):FireServer(game:GetService('Workspace').BadGuyBrute, 64.8, 4)
            end
        end)
    end
    local function u90()
        local v86, v87, v88 = pairs(game:GetService('Players').LocalPlayer.PlayerGui.Assets.Note.Note.Note:GetChildren())

        while true do
            local v89

            v88, v89 = v86(v87, v88)

            if v88 == nil then
                break
            end
            if v89.Name:match('Circle') and v89.Visible == true then
                u35(tostring(v89.Name:gsub('Circle', '')))
                task.wait(0.1)

                _LocalPlayer.Backpack:WaitForChild(tostring(v89.Name:gsub('Circle', ''))).Parent = _LocalPlayer.Character

                u51(CFrame.new(-257.56839, 29.4499969, -910.452637, -0.238445505, 7.712923629999999e-9, 0.971155882, 1.2913591e-10, 1, -7.91029819e-9, -0.971155882, -1.76076387e-9, -0.238445505))
                task.wait(0.5)
                _Events:WaitForChild('CatFed'):FireServer(tostring(v89.Name:gsub('Circle', '')))
            end
        end

        task.wait(2)

        for _ = 1, 3 do
            u51(CFrame.new(-203.533081, 30.4500484, -790.901428, -0.0148558766, 8.859411869999999e-9, -0.999889672, 2.65695732e-8, 1, 8.46563175e-9, 0.999889672, -2.64408779e-8, -0.0148558766) + Vector3.new(0, 5, 0))
            task.wait(0.1)
        end
    end
    local function u91()
        u35('Louise')
        task.wait(0.1)

        _LocalPlayer.Backpack:WaitForChild('Louise').Parent = _LocalPlayer.Character

        _Events:WaitForChild('LouiseGive'):FireServer(2)
    end
    local function u92()
        u35('Key')
        task.wait(0.1)

        _LocalPlayer.Backpack:WaitForChild('Key').Parent = _LocalPlayer.Character

        wait(0.5)
        _Events.KeyEvent:FireServer()
    end
    local function u93()
        fireclickdetector(game:GetService('Workspace').UnclePete.ClickDetector)
    end
    local function u98()
        local v94, v95, v96 = pairs(game:GetService('Workspace'):GetChildren())

        while true do
            local v97

            v96, v97 = v94(v95, v96)

            if v96 == nil then
                break
            end
            if v97.Name == 'Part' and (v97:FindFirstChild('TouchInterest') and (v97:FindFirstChild('Weld') and v97.Transparency == 1)) then
                firetouchinterest(v97, _LocalPlayer.Character.HumanoidRootPart, 0)
            end
        end
    end
    local function u107()
        u51(CFrame.new(-199.240555, 30.0009422, -790.182739, 0.08340507, 2.48169538e-8, 0.996515751, -2.7112751999999998e-9, 1, -2.46767993e-8, -0.996515751, -6.4365812700000005e-10, 0.08340507))

        local v99, v100, v101 = pairs(game:GetService('Workspace').OutsideParts:GetChildren())

        while true do
            local v102

            v101, v102 = v99(v100, v101)

            if v101 == nil then
                break
            end
            if v102:IsA('BasePart') then
                if v102:FindFirstChild('TouchInterest') then
                    firetouchinterest(v102, _LocalPlayer.Character.HumanoidRootPart, 0)
                elseif v102:FindFirstChild('ClickDetector') then
                    fireclickdetector(v102.ClickDetector)
                end
            elseif v102:IsA('Model') then
                local v103, v104, v105 = pairs(v102:GetDescendants())

                while true do
                    local v106

                    v105, v106 = v103(v104, v105)

                    if v105 == nil then
                        break
                    end
                    if v106:IsA('BasePart') then
                        if v106:FindFirstChild('TouchInterest') then
                            firetouchinterest(v106, _LocalPlayer.Character.HumanoidRootPart, 0)
                        elseif v106:FindFirstChild('ClickDetector') then
                            fireclickdetector(v106.ClickDetector)
                        end
                    end
                end
            end
        end

        _LocalPlayer.Character.Humanoid:MoveTo(_LocalPlayer.Character.HumanoidRootPart.Position + Vector3.new(-10, 0, 0))
    end
    local function u120()
        pcall(function()
            local v108, v109, v110 = pairs(game:GetService('Workspace').BadGuys:GetChildren())

            while true do
                local v111

                v110, v111 = v108(v109, v110)

                if v110 == nil then
                    break
                end

                v111.HumanoidRootPart.Anchored = true
                v111.HumanoidRootPart.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -4)
            end

            local v112, v113, v114 = pairs(game:GetService('Workspace').BadGuysBoss:GetChildren())

            while true do
                local v115

                v114, v115 = v112(v113, v114)

                if v114 == nil then
                    break
                end

                v115.HumanoidRootPart.Anchored = true
                v115.HumanoidRootPart.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -4)
            end

            local v116, v117, v118 = pairs(game:GetService('Workspace').BadGuysFront:GetChildren())

            while true do
                local v119

                v118, v119 = v116(v117, v118)

                if v118 == nil then
                    break
                end

                v119.HumanoidRootPart.Anchored = true
                v119.HumanoidRootPart.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -4)
            end
        end)
    end
    local function u126(p121)
        _LocalPlayer.Character.HumanoidRootPart.CanCollide = p121

        local v122, v123, v124 = pairs(_LocalPlayer.Character:GetChildren())

        while true do
            local v125

            v124, v125 = v122(v123, v124)

            if v124 == nil then
                break
            end
            if v125:IsA('MeshPart') then
                v125.CanCollide = p121
            end
        end
    end
    local function u131()
        local v127 = next
        local v128 = u16
        local v129 = nil

        while true do
            local v130

            v129, v130 = v127(v128, v129)

            if v129 == nil then
                break
            end

            _Events.LarryEndingEvent:FireServer(v130, true)
        end
    end
    local function u136()
        if game:GetService('Workspace'):FindFirstChild('FallenTrees') then
            local v132, v133, v134 = pairs(game:GetService('Workspace').FallenTrees:GetChildren())

            while true do
                local v135

                v134, v135 = v132(v133, v134)

                if v134 == nil then
                    break
                end

                for _ = 1, 20 do
                    if v135:FindFirstChild('TreeHitPart') then
                        _Events.RoadMissionEvent:FireServer(1, v135.TreeHitPart, 5)
                    end
                end
            end

            task.wait(1)
            u51(CFrame.new(61.8781624, 29.4499969, -534.381165, -0.584439218, -1.05103076e-7, 0.811437488, -3.1285377800000003e-8, 1, 1.06993674e-7, -0.811437488, 3.71451705e-8, -0.584439218))
            task.wait(0.5)
            fireclickdetector(game:GetService('Workspace').GoldenApple.ClickDetector)
        else
            u21('Error', 'Golden Apple Has Not Spawned Yet, Please Wait Until the First Wave.', 5, 6034304908)
        end
    end
    local function u142(p137)
        local v138, v139, v140 = pairs(game:GetService('Workspace').BogArea.Bog:GetDescendants())

        while true do
            local v141

            v140, v141 = v138(v139, v140)

            if v140 == nil then
                break
            end
            if v141.Name == 'Mud' and v141:IsA('Part') then
                if p137 == true then
                    v141.CanTouch = false
                else
                    v141.CanTouch = false
                end
            end
        end
    end
    local function u143()
        if game:GetService('Workspace'):FindFirstChild('WavePart') then
            u23(game:GetService('Workspace').WavePart)
        end
    end
    local function u144()
        if game:GetService('Workspace'):FindFirstChild('WavePart') then
            game:GetService('Workspace').WavePart.CanTouch = false
        end
    end

    local v145 = u2
    local v146 = u2.CreateWindow(v145, {
        Name = 'Breaking Blitz',
        Icon = 0,
        LoadingTitle = 'Loading Script',
        LoadingSubtitle = 'by IEnes',
        Theme = 'Default',
        DisableRayfieldPrompts = false,
        DisableBuildWarnings = false,
        ConfigurationSaving = {
            Enabled = true,
            FolderName = nil,
            FileName = 'Big Hub',
        },
        Discord = {
            Enabled = false,
            Invite = 'noinvitelink',
            RememberJoins = true,
        },
        KeySystem = false,
        KeySettings = {
            Title = 'Untitled',
            Subtitle = 'Key System',
            Note = 'No method of obtaining the key is provided',
            FileName = 'Key',
            SaveKey = true,
            GrabKeyFromSite = false,
            Key = {
                'Il\u{131}ke25ms&33ms:)',
            },
        },
    })
    local _GameBreaking = v146:CreateTab('Game Breaking', 4483362458)

    _GameBreaking:CreateLabel('Server-Side Deletion')
    _GameBreaking:CreateSection('Mass Deletion')
    _GameBreaking:CreateButton({
        Name = 'Delete The House',
        Callback = function()
            local v148, v149, v150 = pairs(game:GetService('Workspace').TheHouse:GetChildren())

            while true do
                local v151

                v150, v151 = v148(v149, v150)

                if v150 == nil then
                    break
                end
                if v151.Name ~= 'FloorLayer' then
                    u23(v151)
                end
            end
        end,
    })
    _GameBreaking:CreateButton({
        Name = 'Delete The Game(\u{26a0}\u{fe0f})',
        Callback = function()
            local v152, v153, v154 = pairs(game:GetService('Workspace'):GetChildren())

            while true do
                local v155

                v154, v155 = v152(v153, v154)

                if v154 == nil then
                    break
                end

                u23(v155)
            end
        end,
    })
    _GameBreaking:CreateSection('Humanoid Deletion')
    _GameBreaking:CreateInput({
        Name = "Delete Player's Humanoid",
        CurrentValue = '',
        PlaceholderText = 'PlayerName',
        RemoveTextAfterFocusLost = false,
        Flag = 'Input122',
        Callback = function(p156)
            u23(game:GetService('Workspace')[p156])
        end,
    })
    _GameBreaking:CreateButton({
        Name = "Delete Other's Humanoid",
        Callback = function()
            local v157, v158, v159 = pairs(game:GetService('Players'):GetChildren())

            while true do
                local v160

                v159, v160 = v157(v158, v159)

                if v159 == nil then
                    break
                end
                if v160.Name ~= tostring(game:GetService('Players').LocalPlayer.Name) then
                    u23(game:GetService('Workspace'):FindFirstChild(tostring(v160.Name), true))
                end
            end
        end,
    })
    _GameBreaking:CreateButton({
        Name = "Delete Everyone's Humanoid",
        Callback = function()
            local v161, v162, v163 = pairs(game:GetService('Players'):GetChildren())

            while true do
                local v164

                v163, v164 = v161(v162, v163)

                if v163 == nil then
                    break
                end

                u23(game:GetService('Workspace'):FindFirstChild(tostring(v164.Name), true))
            end
        end,
    })
    _GameBreaking:CreateSection('Limbs Deletion')
    _GameBreaking:CreateInput({
        Name = "Delete Player's Limbs",
        CurrentValue = '',
        PlaceholderText = 'PlayerName',
        RemoveTextAfterFocusLost = false,
        Flag = 'Input13333',
        Callback = function(p165)
            u23(game:GetService('Workspace'):FindFirstChild(tostring(p165)).LeftHand)
            u23(game:GetService('Workspace'):FindFirstChild(tostring(p165)).LeftFoot)
            u23(game:GetService('Workspace'):FindFirstChild(tostring(p165)).LeftLowerArm)
            u23(game:GetService('Workspace'):FindFirstChild(tostring(p165)).LeftLowerLeg)
            u23(game:GetService('Workspace'):FindFirstChild(tostring(p165)).LeftUpperArm)
            u23(game:GetService('Workspace'):FindFirstChild(tostring(p165)).LeftUpperLeg)
            u23(game:GetService('Workspace'):FindFirstChild(tostring(p165)).RightFoot)
            u23(game:GetService('Workspace'):FindFirstChild(tostring(p165)).RightHand)
            u23(game:GetService('Workspace'):FindFirstChild(tostring(p165)).RightLowerArm)
            u23(game:GetService('Workspace'):FindFirstChild(tostring(p165)).RightLowerLeg)
            u23(game:GetService('Workspace'):FindFirstChild(tostring(p165)).RightUpperArm)
            u23(game:GetService('Workspace'):FindFirstChild(tostring(p165)).RightUpperLeg)
        end,
    })
    _GameBreaking:CreateButton({
        Name = "Delete Other's Limbs",
        Callback = function()
            local v166, v167, v168 = pairs(game:GetService('Players'):GetChildren())

            while true do
                local v169

                v168, v169 = v166(v167, v168)

                if v168 == nil then
                    break
                end
                if v169.Name ~= tostring(game:GetService('Players').LocalPlayer.Name) then
                    u23(game:GetService('Workspace'):FindFirstChild(tostring(v169.Name)).LeftHand)
                    u23(game:GetService('Workspace'):FindFirstChild(tostring(v169.Name)).LeftFoot)
                    u23(game:GetService('Workspace'):FindFirstChild(tostring(v169.Name)).LeftLowerArm)
                    u23(game:GetService('Workspace'):FindFirstChild(tostring(v169.Name)).LeftLowerLeg)
                    u23(game:GetService('Workspace'):FindFirstChild(tostring(v169.Name)).LeftUpperArm)
                    u23(game:GetService('Workspace'):FindFirstChild(tostring(v169.Name)).LeftUpperLeg)
                    u23(game:GetService('Workspace'):FindFirstChild(tostring(v169.Name)).RightFoot)
                    u23(game:GetService('Workspace'):FindFirstChild(tostring(v169.Name)).RightHand)
                    u23(game:GetService('Workspace'):FindFirstChild(tostring(v169.Name)).RightLowerArm)
                    u23(game:GetService('Workspace'):FindFirstChild(tostring(v169.Name)).RightLowerLeg)
                    u23(game:GetService('Workspace'):FindFirstChild(tostring(v169.Name)).RightUpperArm)
                    u23(game:GetService('Workspace'):FindFirstChild(tostring(v169.Name)).RightUpperLeg)
                end
            end
        end,
    })
    _GameBreaking:CreateButton({
        Name = "Delete Everyone's Limbs",
        Callback = function()
            local v170, v171, v172 = pairs(game:GetService('Players'):GetChildren())

            while true do
                local v173

                v172, v173 = v170(v171, v172)

                if v172 == nil then
                    break
                end

                u23(game:GetService('Workspace'):FindFirstChild(tostring(v173.Name)).LeftHand)
                u23(game:GetService('Workspace'):FindFirstChild(tostring(v173.Name)).LeftFoot)
                u23(game:GetService('Workspace'):FindFirstChild(tostring(v173.Name)).LeftLowerArm)
                u23(game:GetService('Workspace'):FindFirstChild(tostring(v173.Name)).LeftLowerLeg)
                u23(game:GetService('Workspace'):FindFirstChild(tostring(v173.Name)).LeftUpperArm)
                u23(game:GetService('Workspace'):FindFirstChild(tostring(v173.Name)).LeftUpperLeg)
                u23(game:GetService('Workspace'):FindFirstChild(tostring(v173.Name)).RightFoot)
                u23(game:GetService('Workspace'):FindFirstChild(tostring(v173.Name)).RightHand)
                u23(game:GetService('Workspace'):FindFirstChild(tostring(v173.Name)).RightLowerArm)
                u23(game:GetService('Workspace'):FindFirstChild(tostring(v173.Name)).RightLowerLeg)
                u23(game:GetService('Workspace'):FindFirstChild(tostring(v173.Name)).RightUpperArm)
                u23(game:GetService('Workspace'):FindFirstChild(tostring(v173.Name)).RightUpperLeg)
            end
        end,
    })
    _GameBreaking:CreateSection('Character Freezing')
    _GameBreaking:CreateInput({
        Name = 'Freeze Player',
        CurrentValue = '',
        PlaceholderText = 'PlayerName',
        RemoveTextAfterFocusLost = false,
        Flag = 'Input11111111',
        Callback = function(p174)
            pcall(function()
                u23(game:GetService('Workspace'):FindFirstChild(tostring(p174)).LowerTorso)
            end)
        end,
    })
    _GameBreaking:CreateInput({
        Name = "Delete Player's Limbs",
        CurrentValue = '',
        PlaceholderText = 'PlayerName',
        RemoveTextAfterFocusLost = false,
        Flag = 'Input13333',
        Callback = function(p175)
            u23(game:GetService('Workspace'):FindFirstChild(tostring(p175)).LowerTorso)
        end,
    })
    _GameBreaking:CreateButton({
        Name = "Freeze Other's Characters",
        Callback = function()
            local v176, v177, v178 = pairs(game:GetService('Players'):GetChildren())

            while true do
                local v179

                v178, v179 = v176(v177, v178)

                if v178 == nil then
                    break
                end
                if v179.Name ~= tostring(game:GetService('Players').LocalPlayer.Name) and v179:FindFirstChild('LowerTorso') then
                    u23(game:GetService('Workspace'):FindFirstChild(tostring(v179.Name)).LowerTorso)
                end
            end
        end,
    })
    _GameBreaking:CreateButton({
        Name = "Freeze Everyone's Characters",
        Callback = function()
            local v180, v181, v182 = pairs(game:GetService('Players'):GetChildren())

            while true do
                local v183

                v182, v183 = v180(v181, v182)

                if v182 == nil then
                    break
                end
                if v183:FindFirstChild('LowerTorso') then
                    u23(game:GetService('Workspace'):FindFirstChild(tostring(v183.Name)).LowerTorso)
                end
            end
        end,
    })
    _GameBreaking:CreateSection('Kill Players')
    _GameBreaking:CreateInput({
        Name = 'Kill Player',
        CurrentValue = '',
        PlaceholderText = 'PlayerName',
        RemoveTextAfterFocusLost = false,
        Flag = 'Input111111121',
        Callback = function(p184)
            pcall(function()
                u23(game:GetService('Workspace'):FindFirstChild(tostring(p184)).Head)
                u23(game:GetService('Workspace'):FindFirstChild(tostring(p184)).UpperTorso)
            end)
        end,
    })
    _GameBreaking:CreateButton({
        Name = 'Kill Others',
        Callback = function()
            local v185, v186, v187 = pairs(game:GetService('Players'):GetChildren())

            while true do
                local u188

                v187, u188 = v185(v186, v187)

                if v187 == nil then
                    break
                end
                if u188.Name ~= tostring(game:GetService('Players').LocalPlayer.Name) then
                    pcall(function()
                        u23(game:GetService('Workspace'):FindFirstChild(tostring(u188.Name)).Head)
                        u23(game:GetService('Workspace'):FindFirstChild(tostring(u188.Name)).UpperTorso)
                    end)
                end
            end
        end,
    })
    _GameBreaking:CreateButton({
        Name = 'Kill Everyone',
        Callback = function()
            local v189, v190, v191 = pairs(game:GetService('Players'):GetChildren())

            while true do
                local u192

                v191, u192 = v189(v190, v191)

                if v191 == nil then
                    break
                end

                pcall(function()
                    u23(game:GetService('Workspace'):FindFirstChild(tostring(u192.Name)).Head)
                    u23(game:GetService('Workspace'):FindFirstChild(tostring(u192.Name)).UpperTorso)
                end)
            end
        end,
    })
    _GameBreaking:CreateSection('Delete Models')
    _GameBreaking:CreateButton({
        Name = 'Delete Treadmills',
        Callback = function()
            u23(game:GetService('Workspace').Tredmills)
        end,
    })
    _GameBreaking:CreateButton({
        Name = 'Delete Benches',
        Callback = function()
            u23(game:GetService('Workspace').BenchPresses)
        end,
    })
    _GameBreaking:CreateButton({
        Name = 'Delete TV',
        Callback = function()
            u23(game:GetService('Workspace').TheHouse.Projector)
        end,
    })
    _GameBreaking:CreateButton({
        Name = 'Delete Vending Machines',
        Callback = function()
            u23(game:GetService('Workspace').VendingMachines)
        end,
    })
    _GameBreaking:CreateButton({
        Name = 'Delete Boss Room',
        Callback = function()
            u23(game:GetService('Workspace').Final.BossRoom)
        end,
    })
    _GameBreaking:CreateSection('Delete Enemies')
    _GameBreaking:CreateButton({
        Name = 'Delete Bad Guys',
        Callback = function()
            local v193, v194, v195 = pairs(game:GetService('Workspace').BadGuys:GetChildren())

            while true do
                local v196

                v195, v196 = v193(v194, v195)

                if v195 == nil then
                    break
                end

                u23(v196)
            end

            local v197, v198, v199 = pairs(game:GetService('Workspace').BadGuysBoss:GetChildren())

            while true do
                local v200

                v199, v200 = v197(v198, v199)

                if v199 == nil then
                    break
                end

                u23(v200)
            end

            local v201, v202, v203 = pairs(game:GetService('Workspace').BadGuysFront:GetChildren())

            while true do
                local v204

                v203, v204 = v201(v202, v203)

                if v203 == nil then
                    break
                end

                u23(v204)
            end
        end,
    })
    _GameBreaking:CreateButton({
        Name = 'Delete Pizza Miniboss',
        Callback = function()
            u23(game:GetService('Workspace'):FindFirstChild('BadGuyPizza', true))
        end,
    })
    _GameBreaking:CreateButton({
        Name = 'Delete Brute',
        Callback = function()
            u23(game:GetService('Workspace').BadGuyBrute)
        end,
    })
    _GameBreaking:CreateButton({
        Name = 'Delete Scary Mary',
        Callback = function()
            if game:GetService('Workspace'):FindFirstChild('Villainess') then
                u23(game:GetService('Workspace').Villainess)
            else
                u21('Warning', 'Scary Marry Is Already Deleted Or Boss Fight Hasnt Started!', 7, 6034304908)
            end
        end,
    })
    _GameBreaking:CreateButton({
        Name = 'Delete Scary Larry',
        Callback = function()
            if game:GetService('Workspace'):FindFirstChild('BigBoss') then
                u23(game:GetService('Workspace').BigBoss)
            else
                u21('Warning', 'Scary Larry Is Already Deleted Or Boss Fight Hasnt Started!', 7, 6034304908)
            end
        end,
    })
    _GameBreaking:CreateSection('Weather Modifications')
    _GameBreaking:CreateToggle({
        Name = 'Remove Wind For Everyone',
        CurrentValue = false,
        Flag = 'Toggle212431313131',
        Callback = function(p205)
            getgenv().NoWindSS = p205

            while NoWindSS == true do
                u143()
                task.wait(0.1)
            end
        end,
    })
    _GameBreaking:CreateButton({
        Name = 'Remove Ice For Everyone',
        Callback = function()
            u23(game:GetService('Workspace').Terrain)
        end,
    })
    _GameBreaking:CreateButton({
        Name = 'Remove Hailing For Everyone',
        Callback = function()
            u23(game:GetService('Workspace').Hails)
        end,
    })
    _GameBreaking:CreateButton({
        Name = 'Remove Mud For Everyone',
        Callback = function()
            local v206, v207, v208 = pairs(game:GetService('Workspace').BogArea.Bog:GetDescendants())

            while true do
                local v209

                v208, v209 = v206(v207, v208)

                if v208 == nil then
                    break
                end
                if v209.Name == 'Mud' and v209:IsA('Part') then
                    u23(v209)
                end
            end
        end,
    })

    local _Overpowered = v146:CreateTab('Overpowered', 4483362458)

    _Overpowered:CreateSection('Item Giver')
    _Overpowered:CreateParagraph({
        Title = 'Note:',
        Content = 'Getting/Spamming Multiple Of 1 Type Of Items May Cause The Item To Break And Be Unuseable/Unequippable.\nIt Is Recommended To Only Grab 1 Item At Once, Especially If Its An Item Everyone Can Use.',
    })
    _Overpowered:CreateDropdown({
        Name = 'Item',
        Options = {
            'Crowbar 1',
            'Crowbar 2',
            'Bat',
            'Pitchfork',
            'Hammer',
            'Wrench',
            'Broom',
            'Armor',
            'Med Kit',
            'Key',
            'Gold Key',
            'Louise',
            'Lollipop',
            'Chips',
            'Golden Apple',
            'Pizza',
            'Gold Pizza',
            'Rainbow Pizza',
            'Rainbow Pizza Box',
            'Book',
            'Phone',
            'Cookie',
            'Apple',
            'Bloxy Cola',
            'Expired Bloxy Cola',
            'Bottle',
            'Ladder',
            'Battery',
        },
        CurrentOption = {
            'Med Kit',
        },
        MultipleOptions = false,
        Flag = 'ItemDropdown3',
        Callback = function(p211)
            local v212 = p211[1]

            if v212 == 'Book' or v212 == 'Phone' then
                u21('Warning', v212 .. ' Wont Work Unless You Own The Corresponding Gamepass.', 7, 6034304908)
            end

            u4 = v212
        end,
    })
    _Overpowered:CreateButton({
        Name = 'Get Item',
        Callback = function()
            u35(u4)
        end,
    })
    _Overpowered:CreateSection('Training')
    _Overpowered:CreateButton({
        Name = 'Train Strength',
        Callback = function()
            u47('Strength')
        end,
    })
    _Overpowered:CreateButton({
        Name = 'Train Speed',
        Callback = function()
            u47('Speed')
        end,
    })
    _Overpowered:CreateSection('Heal Youself')
    _Overpowered:CreateButton({
        Name = 'Heal Yourself',
        Callback = function()
            for _ = 1, 10 do
                u54()
            end
        end,
    })
    _Overpowered:CreateToggle({
        Name = 'Loop Heal Yourself',
        CurrentValue = false,
        Callback = function(p213)
            getgenv().HealLoop = p213

            while HealLoop do
                u54()
                task.wait(0.1)
            end
        end,
    })
    _Overpowered:CreateSection('Heal All')
    _Overpowered:CreateButton({
        Name = 'Heal All',
        Callback = function()
            u53()
        end,
    })
    _Overpowered:CreateToggle({
        Name = 'Loop Heal All',
        CurrentValue = false,
        Callback = function(p214)
            getgenv().HealAllLoop = p214

            while HealAllLoop do
                u53()
                task.wait(3)
            end
        end,
    })
    _Overpowered:CreateSection('Quality Of Life')
    _Overpowered:CreateToggle({
        Name = 'Semi-Godmode',
        CurrentValue = false,
        Callback = function(p215)
            getgenv().SemiGodmode = p215

            if SemiGodmode == true then
                u21('Info', "What Semi-Godmode Works On: Special Attacks (Pizza Boss's Pepper Attack, All Scarry Larry/Marry Attacks Except Monster Spawner), Hailing And Possibly Some Others\nWhat Semi-Godmode Doesnt Work On: Enemies, Ice (Use Anti Slip), Getting Locked In A Room While An Enemy Wave Comes, And Possibly Some Others.", 7, 4483345998)
            end
        end,
    })
    _Overpowered:CreateToggle({
        Name = 'Remove Slipping',
        CurrentValue = false,
        Callback = function(p216)
            getgenv().RemoveSlipping = p216

            if RemoveSlipping == true then
                u21('Credits To', 'Leo Dicap On V3rmillion For Making This Feature!', 7, 6034304908)
            end
        end,
    })
    _Overpowered:CreateToggle({
        Name = 'Remove Hailing',
        CurrentValue = false,
        Callback = function(p217)
            if p217 == false then
                if u6 == true then
                    u15.Parent = game:GetService('Workspace')
                end
            else
                u15 = game:GetService('Workspace').Hails:Clone()

                game:GetService('Workspace').Hails:Destroy()
            end
        end,
    })
    _Overpowered:CreateToggle({
        Name = 'Remove Wind',
        CurrentValue = false,
        Callback = function(p218)
            getgenv().NoWind = p218

            while NoWind == true do
                u144()
                task.wait(0.5)
            end
        end,
    })
    _Overpowered:CreateToggle({
        Name = 'Remove Mud',
        CurrentValue = false,
        Callback = function(p219)
            u142(p219)
        end,
    })
    _Overpowered:CreateSection('Kitchen Food')
    _Overpowered:CreateSlider({
        Name = 'Table Food Slot',
        Range = {0, 4},
        Increment = 1,
        Suffix = '',
        CurrentValue = 1,
        Flag = 'Slider13131',
        Callback = function(p220)
            Position = p220
        end,
    })
    _Overpowered:CreateButton({
        Name = 'Spawn Pizza Box',
        Callback = function()
            _Events:WaitForChild('OutsideFood'):FireServer(6, {
                item2 = 'Pizza',
                placement = Position,
            })
        end,
    })
    _Overpowered:CreateButton({
        Name = 'Spawn Bloxy Cola',
        Callback = function()
            _Events:WaitForChild('OutsideFood'):FireServer(6, {
                item2 = 'BloxyPack',
                placement = Position,
            })
        end,
    })
    _Overpowered:CreateSection('Others')
    _Overpowered:CreateToggle({
        Name = 'Lag/Crash The Server',
        CurrentValue = false,
        Callback = function(p221)
            while p221 == true do
                for _ = 1, 10 do
                    for v222 = 1, 4 do
                        _Events:WaitForChild('OutsideFood'):FireServer(6, {
                            item2 = 'Pizza',
                            placement = v222,
                        })
                        _Events:WaitForChild('OutsideFood'):FireServer(6, {
                            item2 = 'BloxyPack',
                            placement = v222,
                        })
                    end
                end

                task.wait(0.1)
            end
        end,
    })
    _Overpowered:CreateButton({
        Name = 'Break The Game',
        Callback = function()
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Workspace.UnclePete.PrimaryPart.CFrame

            task.wait(0.5)
            game.Workspace.UnclePete:MoveTo(Vector3.new(math.huge, math.huge, math.huge))
        end,
    })
    _Overpowered:CreateButton({
        Name = 'Teleport To Private Lobby',
        Callback = function()
            game:GetService('TeleportService'):Teleport(14775231477, _LocalPlayer)
        end,
    })
    _Overpowered:CreateButton({
        Name = 'Unlock Secret Ending',
        Callback = function()
            u131()
        end,
    })
    _Overpowered:CreateButton({
        Name = 'Get The Best Weapon',
        Callback = function()
            u40()
        end,
    })
    _Overpowered:CreateButton({
        Name = 'Get The Best Food',
        Callback = function()
            u45()
        end,
    })
    _Overpowered:CreateButton({
        Name = 'Get All Equipment',
        Callback = function()
            u52()
        end,
    })

    local _Teleports = v146:CreateTab('Teleports', 4483362458)

    _Teleports:CreateSection('Main')
    _Teleports:CreateButton({
        Name = 'Home',
        Callback = function()
            u51(CFrame.new(-239, 30, -790))
        end,
    })
    _Teleports:CreateButton({
        Name = 'Boss Fight',
        Callback = function()
            u51(CFrame.new(-1565.78772, -368.711945, -1040.66626, 0.0929690823, -1.97564436e-8, 0.995669007, -1.53269308e-8, 1, 2.1273511e-8, -0.995669007, -1.72383299e-8, 0.0929690823))
        end,
    })
    _Teleports:CreateButton({
        Name = 'Shop',
        Callback = function()
            u51(CFrame.new(-246.653229, 30.4500484, -847.319275, 0.999987781, -9.18427645e-8, -0.00494772941, 9.19905787e-8, 1, 2.96483353e-8, 0.00494772941, -3.01031164e-8, 0.999987781))
        end,
    })
    _Teleports:CreateButton({
        Name = 'Kitchen',
        Callback = function()
            u51(CFrame.new(-249.753555, 30.4500484, -732.703125, -0.999205947, -1.97705017e-8, 0.0398429185, -2.00601384e-8, 1, -6.86967372e-9, -0.0398429185, -7.66347341e-9, -0.999205947))
        end,
    })
    _Teleports:CreateButton({
        Name = 'Fighting Arena',
        Callback = function()
            u51(CFrame.new(-255.521988, 62.7139359, -723.436035, -0.0542500541, 4.28905356e-9, -0.998527408, 1.0786262500000001e-8, 1, 3.70936082e-9, 0.998527408, -1.05691456e-8, -0.0542500541))
        end,
    })
    _Teleports:CreateButton({
        Name = 'The Gym',
        Callback = function()
            u51(CFrame.new(-256.477448, 63.4500465, -840.825562, 0.999789953, 2.17116263e-8, 0.020495005, -2.15169358e-8, 1, -9.7199333e-9, -0.020495005, 9.27690191e-9, 0.999789953))
        end,
    })
    _Teleports:CreateButton({
        Name = 'Golden Apple',
        Callback = function()
            u51(CFrame.new(61.8781624, 29.4499969, -534.381165, -0.584439218, -1.05103076e-7, 0.811437488, -3.1285377800000003e-8, 1, 1.06993674e-7, -0.811437488, 3.71451705e-8, -0.584439218))
        end,
    })
    _Teleports:CreateButton({
        Name = 'Feeding Instructions',
        Callback = function()
            u51(CFrame.new(-207.885056, 60.4500465, -830.583557, 0.118373089, 3.8987678900000002e-8, -0.992969215, 3.47791551e-9, 1, 3.96783406e-8, 0.992969215, -8.15031065e-9, 0.118373089))
        end,
    })
    _Teleports:CreateButton({
        Name = 'Middle Room',
        Callback = function()
            u51(CFrame.new(-209.951859, 30.4590473, -789.723877, -0.0485812724, 6.74905039e-8, 0.998819232, 1.19352916e-9, 1, -6.75122394e-8, -0.998819232, -2.08771045e-9, -0.0485812724))
        end,
    })
    _Teleports:CreateButton({
        Name = 'Scarry Mary Pillar',
        Callback = function()
            u51(CFrame.new(-1501.49597, -325.156891, -1060.63367, -0.691015959, 7.43958628e-9, 0.722839475, -5.03345055e-9, 1, -1.51040194e-8, -0.722839475, -1.40754954e-8, -0.691015959))
        end,
    })
    _Teleports:CreateButton({
        Name = 'Outside Loot',
        Callback = function()
            u51(game:GetService('Workspace').OutsideParts:FindFirstChildWhichIsA('Part', true).CFrame + Vector3.new(10, 0, 0))
        end,
    })
    _Teleports:CreateButton({
        Name = 'Experiment Room',
        Callback = function()
            u51(game:GetService('Workspace').Final.Factory.RedDesk.Drawer:GetChildren()[2].CFrame + Vector3.new(20, 0, 0))
        end,
    })
    _Teleports:CreateButton({
        Name = 'Cafeteria',
        Callback = function()
            u51(game:GetService('Workspace').Final.Factory:FindFirstChild('Legs', true).CFrame)
        end,
    })
    _Teleports:CreateButton({
        Name = 'Rainbow Pizza Box',
        Callback = function()
            u51(game:GetService('Workspace').RainbowPizzaBox.CFrame)
        end,
    })
    _Teleports:CreateSection("Npc's")
    _Teleports:CreateButton({
        Name = 'Secret Agent Bradley',
        Callback = function()
            u51(CFrame.new(-281.792053, 95.4500275, -790.556946, -0.116918251, -7.95074726e-8, -0.993141532, -2.79918044e-9, 1, -7.972700189999999e-8, 0.993141532, -6.54155974e-9, -0.116918251))
        end,
    })
    _Teleports:CreateButton({
        Name = 'Twando The Dog',
        Callback = function()
            u51(CFrame.new(-257.56839, 29.4499969, -910.452637, -0.238445505, 7.712923629999999e-9, 0.971155882, 1.2913591e-10, 1, -7.91029819e-9, -0.971155882, -1.76076387e-9, -0.238445505))
        end,
    })
    _Teleports:CreateButton({
        Name = 'Uncle Pete',
        Callback = function()
            u51(CFrame.new(-294.208923, 63.4182587, -737.712036, -0.998669028, -7.34403613e-8, -0.05157727, -7.2258743e-8, 1, -2.47743781e-8, 0.05157727, -2.1014495e-8, -0.998669028))
        end,
    })
    _Teleports:CreateSection('Secret Ending')
    _Teleports:CreateButton({
        Name = 'Golden Crowbar',
        Callback = function()
            u51(CFrame.new(-147.337204, 29.4477005, -929.365295, 0.756779075, 4.53537341e-9, -0.653670728, 5.82708326e-9, 1, 1.36845468e-8, 0.653670728, -1.4165173e-8, 0.756779075))
        end,
    })
    _Teleports:CreateButton({
        Name = 'Purple Mask',
        Callback = function()
            u51(CFrame.new(102.560722, 29.2477055, -976.389954, -0.951403797, 3.7621063599999998e-8, -0.307946175, 1.89752569e-8, 1, 6.35433466e-8, 0.307946175, 5.46120233e-8, -0.951403797))
        end,
    })
    _Teleports:CreateButton({
        Name = 'Homeless Kid',
        Callback = function()
            u51(CFrame.new(-79.4871826, 29.4477024, -932.782715, -0.215949073, 3.18771427e-8, 0.976404607, -7.60385461e-8, 1, -4.94647345e-8, -0.976404607, -8.49262562e-8, -0.215949073))
        end,
    })

    local _Humanoid = v146:CreateTab('Humanoid', 4483362458)

    _Humanoid:CreateSection('Settings')
    _Humanoid:CreateSlider({
        Name = 'Walk Speed',
        Range = {0, 500},
        Increment = 1,
        Suffix = 'Speed',
        CurrentValue = 50,
        Flag = 'Slide3131',
        Callback = function(p225)
            u11 = p225
        end,
    })
    _Humanoid:CreateSlider({
        Name = 'Jump Power',
        Range = {0, 500},
        Increment = 1,
        Suffix = 'Power',
        CurrentValue = 50,
        Flag = 'Slide31312',
        Callback = function(p226)
            u12 = p226
        end,
    })
    _Humanoid:CreateSection('Humanoid')
    _Humanoid:CreateToggle({
        Name = 'Enable Walk Speed',
        CurrentValue = false,
        Callback = function(p227)
            if p227 == true then
                _WalkSpeed = _LocalPlayer.Character.Humanoid.WalkSpeed
                _LocalPlayer.Character.Humanoid.WalkSpeed = u11
            else
                _LocalPlayer.Character.Humanoid.WalkSpeed = _WalkSpeed
            end
        end,
    })
    _Humanoid:CreateToggle({
        Name = 'Enable Jump Power',
        CurrentValue = false,
        Callback = function(p228)
            if p228 == true then
                _JumpPower = _LocalPlayer.Character.Humanoid.JumpPower
                _LocalPlayer.Character.Humanoid.JumpPower = u12
                _LocalPlayer.Character.Humanoid.UseJumpPower = p228
            else
                _LocalPlayer.Character.Humanoid.JumpPower = _JumpPower
            end
        end,
    })
    _Humanoid:CreateToggle({
        Name = 'Enable Noclip',
        CurrentValue = false,
        Callback = function(p229)
            getgenv().Noclipping = p229

            if Noclipping == true then
                spawn(function()
                    while Noclipping == true do
                        u126(false)
                        task.wait(0.05)
                    end
                end)
            end
            if Noclipping == false then
                u126(true)
            end
        end,
    })
    _Humanoid:CreateToggle({
        Name = 'Enable Floating',
        CurrentValue = false,
        Callback = function(p230)
            getgenv().Float = p230

            if Float == true then
                spawn(function()
                    while Float == true do
                        _Part.CFrame = _LocalPlayer.Character.HumanoidRootPart.CFrame + Vector3.new(0, -4, 0)

                        task.wait(0.05)
                    end
                end)
            end
            if Float == false then
                _Part.CFrame = _LocalPlayer.Character.HumanoidRootPart.CFrame + Vector3.new(0, 999, 0)
            end
        end,
    })

    local _Combat = v146:CreateTab('Combat', 4483362458)

    _Combat:CreateSection('Kill Enemies')
    _Combat:CreateButton({
        Name = 'Kill All Enemies',
        Callback = function()
            for _ = 1, 10 do
                u85()
            end
        end,
    })
    _Combat:CreateToggle({
        Name = 'Loop Kill All',
        CurrentValue = false,
        Callback = function(p232)
            getgenv().KillAllLoop = p232

            while KillAllLoop do
                for _ = 1, 3 do
                    u85()
                end

                task.wait(0.1)
            end
        end,
    })
    _Combat:CreateSection('Break Enemies')
    _Combat:CreateButton({
        Name = 'Break All Enemies',
        Callback = function()
            u72()
        end,
    })
    _Combat:CreateToggle({
        Name = 'Loop Break All',
        CurrentValue = false,
        Callback = function(p233)
            getgenv().BreakAllLoop = p233

            while BreakAllLoop do
                u72()
                task.wait(1)
            end
        end,
    })
    _Combat:CreateSection('Bring Enemies')
    _Combat:CreateButton({
        Name = 'Bring All Enemies',
        Callback = function()
            u120()
        end,
    })
    _Combat:CreateToggle({
        Name = 'Loop Bring All',
        CurrentValue = false,
        Callback = function(p234)
            getgenv().BringAllLoop = p234

            while BringAllLoop do
                u120()
                task.wait(0.1)
            end
        end,
    })

    local _Badges = v146:CreateTab('Badges', 4483362458)

    _Badges:CreateSection('Origin ending')

    local u236 = '.gg/rTw5M8dRXN | Breaking Blitz has'

    _Badges:CreateInput({
        Name = 'origin ending message(troll)',
        CurrentValue = u236,
        PlaceholderText = 'Message to origin ending',
        RemoveTextAfterFocusLost = false,
        Flag = 'Input2222',
        Callback = function(p237)
            u236 = p237
        end,
    })
    _Badges:CreateButton({
        Name = 'Unlock ending',
        Callback = function()
            game.ReplicatedStorage.Events.PagesReplicate:FireServer(5, u236)
        end,
    })
    _Badges:CreateButton({
        Name = 'esp hidden items in origin ending',
        Callback = function()
            local _Boxes = workspace.GameObjects.Boxes

            local function u243(p239, p240)
                if not p239:FindFirstChild('ESP') then
                    local _BillboardGui = Instance.new('BillboardGui', p239)

                    _BillboardGui.Name = 'ESP'
                    _BillboardGui.Size = UDim2.new(0, 100, 0, 20)
                    _BillboardGui.AlwaysOnTop = true
                    _BillboardGui.Adornee = p239

                    local _TextLabel = Instance.new('TextLabel', _BillboardGui)

                    _TextLabel.Size = UDim2.new(1, 0, 1, 0)
                    _TextLabel.BackgroundTransparency = 1
                    _TextLabel.Text = p239.Name
                    _TextLabel.TextColor3 = Color3.new(1, 1, 0)
                    _TextLabel.TextScaled = true

                    p239.AncestryChanged:Connect(function(_, _)
                        if not p239:IsDescendantOf(p240) and _BillboardGui then
                            _BillboardGui:Destroy()
                        end
                    end)
                end
            end
            local function v247(p244)
                p244.DescendantAdded:Connect(function(p245)
                    if p245.Name == 'HiddenItem' and p245:IsA('Model') then
                        u243(p245, p244)
                    end
                end)

                local _HiddenItem = p244:FindFirstChild('HiddenItem', true)

                if _HiddenItem and _HiddenItem:IsA('Model') then
                    u243(_HiddenItem, p244)
                end
            end

            local v248, v249, v250 = pairs(_Boxes:GetChildren())

            while true do
                local v251

                v250, v251 = v248(v249, v250)

                if v250 == nil then
                    break
                end

                v247(v251)
            end

            _Boxes.ChildAdded:Connect(v247)
        end,
    })
    _Badges:CreateButton({
        Name = 'auto rose',
        Callback = function()
            local _Rose = workspace.Gym.Roses.Rose
            local _HitRose = game.ReplicatedStorage.Events.HitRose

            for _ = 1, 10 do
                for v254 = 1, 6 do
                    local v255 = v254

                    for _ = 1, 6 do
                        _HitRose:FireServer(_Rose, v255)
                    end
                end
            end
        end,
    })
    _Badges:CreateSection('others')
    _Badges:CreateButton({
        Name = 'Dream Team (And The 3 Below)',
        Callback = function()
            u90()
            task.wait(5)
            u91()
            task.wait(1)
            u92()
        end,
    })
    _Badges:CreateButton({
        Name = 'Operation: Dog Rescue',
        Callback = function()
            u90()
        end,
    })
    _Badges:CreateButton({
        Name = 'Wake Up, Bradley!',
        Callback = function()
            u91()
        end,
    })
    _Badges:CreateButton({
        Name = "Uncle Pete's Return",
        Callback = function()
            u92()
        end,
    })
    _Badges:CreateButton({
        Name = 'The Golden Apple',
        Callback = function()
            u136()
        end,
    })
    _Badges:CreateButton({
        Name = "Delivery's Here",
        Callback = function()
            u107()
        end,
    })
    _Badges:CreateButton({
        Name = 'So Speedy',
        Callback = function()
            for _ = 1, 5 do
                u47('Speed')
            end
        end,
    })
    _Badges:CreateButton({
        Name = 'So Strong',
        Callback = function()
            for _ = 1, 5 do
                u47('Strength')
            end
        end,
    })
    _Badges:CreateButton({
        Name = 'Reformed',
        Callback = function()
            u131()
        end,
    })
    _Badges:CreateButton({
        Name = 'Avoid Humiliation',
        Callback = function()
            u52()
            task.wait(4)
            u90()
            task.wait(5)
            u91()
            task.wait(1)
            u92()
        end,
    })

    local _Misc = v146:CreateTab('Misc', 4483362458)

    _Misc:CreateSection('Harmful')
    _Misc:CreateSlider({
        Name = 'Damange Amount',
        Range = {0, 200},
        Increment = 1,
        Suffix = 'Damange',
        CurrentValue = 5,
        Flag = 'Slider1313131',
        Callback = function(p257)
            u5 = p257
        end,
    })
    _Misc:CreateButton({
        Name = 'Damange Yourself',
        Callback = function()
            if SemiGodmode ~= false then
                u21('Warning', "Damanging Yourself Won't Work Due To Having 'Semi Godmode' Enabled!", 7, 6034304908)
            else
                u49(u5)
            end
        end,
    })
    _Misc:CreateButton({
        Name = 'Slip',
        Callback = function()
            if RemoveSlipping ~= false then
                u21('Warning', "Slipping Won't Work Due To Having 'Remove Slipping' Enabled!", 7, 6034304908)
            else
                _Events:WaitForChild('IceSlip'):FireServer(Vector3.new(0, 0, 0))
            end
        end,
    })
    _Misc:CreateSection('Tools')
    _Misc:CreateButton({
        Name = 'Equip All',
        Callback = function()
            u33()
        end,
    })
    _Misc:CreateButton({
        Name = 'Unequip All',
        Callback = function()
            u28()
        end,
    })
    _Misc:CreateSection('Bosses')
    _Misc:CreateButton({
        Name = 'Delete Scary Mary',
        Callback = function()
            if game:GetService('Workspace'):FindFirstChild('Villainess') then
                game:GetService('Workspace').Villainess:Destroy()
            else
                u21('Warning', 'Scary Marry Is Already Deleted Or Boss Fight Hasnt Started!', 7, 6034304908)
            end
        end,
    })
    _Misc:CreateButton({
        Name = 'Delete Scary Larry',
        Callback = function()
            if game:GetService('Workspace'):FindFirstChild('BigBoss') then
                game:GetService('Workspace').BigBoss:Destroy()
            else
                u21('Warning', 'Scary Larry Is Already Deleted Or Boss Fight Hasnt Started!', 7, 6034304908)
            end
        end,
    })
    _Misc:CreateSection("NPC's")
    _Misc:CreateButton({
        Name = "Get All NPC's",
        Callback = function()
            u90()
            task.wait(5)
            u91()
            task.wait(1)
            u92()
        end,
    })
    _Misc:CreateButton({
        Name = 'Get Dog',
        Callback = function()
            u90()
        end,
    })
    _Misc:CreateButton({
        Name = 'Get Agent Bradley',
        Callback = function()
            u91()
        end,
    })
    _Misc:CreateButton({
        Name = 'Get Uncle Pete',
        Callback = function()
            u92()
        end,
    })
    _Misc:CreateSection('Cash')
    _Misc:CreateButton({
        Name = 'Collect Cash',
        Callback = function()
            u98()
        end,
    })
    _Misc:CreateToggle({
        Name = 'Auto Collect Cash',
        CurrentValue = false,
        Callback = function(p258)
            getgenv().CollectAllCash = p258

            while CollectAllCash do
                u98()
                task.wait(1)
            end
        end,
    })
    _Misc:CreateSection('Others')
    _Misc:CreateButton({
        Name = 'Get All Items From Outside(fixed working any executor)',
        Callback = function()
            u107()
        end,
    })
    _Misc:CreateButton({
        Name = 'Break Fallen Trees',
        Callback = function()
            u59()
        end,
    })
    _Misc:CreateToggle({
        Name = 'Hidden Items ESP',
        CurrentValue = false,
        Callback = function(p259)
            if p259 == true then
                local v260, v261, v262 = pairs(game:GetService('Workspace').Hidden:GetChildren())

                while true do
                    local v263

                    v262, v263 = v260(v261, v262)

                    if v262 == nil then
                        break
                    end

                    local _Highlight = Instance.new('Highlight')

                    _Highlight.Parent = v263
                    _Highlight.FillColor = Color3.fromRGB(255, 0, 255)
                    _Highlight.FillTransparency = 0
                    _Highlight.OutlineTransparency = 0
                    _Highlight.OutlineColor = Color3.fromRGB(0, 0, 255)
                end
            else
                local v265, v266, v267 = pairs(game:GetService('Workspace').Hidden:GetChildren())

                while true do
                    local v268

                    v267, v268 = v265(v266, v267)

                    if v267 == nil then
                        break
                    end
                    if v268:FindFirstChild('Highlight') then
                        v268:FindFirstChild('Highlight'):Destroy()
                    end
                end
            end
        end,
    })
    _Misc:CreateToggle({
        Name = 'Full Bright',
        CurrentValue = false,
        Callback = function(p269)
            if p269 == true then
                _Lighting.Brightness = 1
                _Lighting.FogEnd = 999999
                _Lighting.GlobalShadows = false
            else
                _Lighting.Brightness = _Brightness
                _Lighting.FogEnd = _FogEnd
                _Lighting.GlobalShadows = GlobalShadows
            end
        end,
    })
    _Misc:CreateSection('skibidi')
    _Misc:CreateToggle({
        Name = 'Auto Claim Uncle Pete Quests(NEED GOOD EXECUTOR)',
        CurrentValue = false,
        Callback = function(p270)
            getgenv().AutoPete = p270

            if p270 then
                print('AutoPete enabled. Starting task loop...')
                task.spawn(function()
                    while AutoPete do
                        u93()
                        task.wait(5)
                    end
                end)
            else
                print('AutoPete disabled.')
            end
        end,
    })

    local _GameBreaking2 = v146:CreateTab('Game Breaking 2', 4483362458)

    _GameBreaking2:CreateSection('Made By IEnes')
    _GameBreaking2:CreateButton({
        Name = 'Infinite Yield',
        Callback = function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
        end,
    })
    _GameBreaking2:CreateButton({
        Name = 'Dex',
        Callback = function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/infyiff/backup/main/dex.lua'))()
        end,
    })
    _GameBreaking2:CreateSection('Kick Players')

    local u272 = nil

    _GameBreaking2:CreateDropdown({
        Name = 'Select Player',
        Options = (function()
            local v273, v274, v275 = pairs(game:GetService('Players'):GetPlayers())
            local v276 = {}

            while true do
                local v277

                v275, v277 = v273(v274, v275)

                if v275 == nil then
                    break
                end
                if v277.Character then
                    table.insert(v276, v277.Name)
                end
            end

            return v276
        end)(),
        CurrentOption = {
            'Select Player',
        },
        MultipleOptions = false,
        Flag = 'SelectPlayerDropdown1',
        Callback = function(p278)
            u272 = p278[1]
        end,
    })
    _GameBreaking2:CreateButton({
        Name = 'Kick',
        Callback = function()
            local v279 = u272 and game:GetService('Players'):FindFirstChild(u272)

            if v279 then
                u23(v279)
            end
        end,
    })
    _GameBreaking2:CreateSection('Naked')

    local u280 = nil

    _GameBreaking2:CreateDropdown({
        Name = 'Select Player',
        Options = (function()
            local v281, v282, v283 = pairs(game:GetService('Players'):GetPlayers())
            local v284 = {}

            while true do
                local v285

                v283, v285 = v281(v282, v283)

                if v283 == nil then
                    break
                end

                table.insert(v284, v285.Name)
            end

            return v284
        end)(),
        CurrentOption = {
            'Select Player',
        },
        MultipleOptions = false,
        Flag = 'SelectPlayerDropdown2',
        Callback = function(p286)
            u280 = game:GetService('Players'):FindFirstChild(p286[1])
        end,
    })
    _GameBreaking2:CreateButton({
        Name = 'Delete Clothes',
        Callback = function()
            if u280 and u280.Character then
                local _Character = u280.Character
                local _Shirt = _Character:FindFirstChildOfClass('Shirt')

                if _Shirt then
                    u23(_Shirt)
                end

                local _Pants = _Character:FindFirstChildOfClass('Pants')

                if _Pants then
                    u23(_Pants)
                end
            end
        end,
    })
    _GameBreaking2:CreateButton({
        Name = "Delete Everyone's Clothes (fixed)",
        Callback = function()
            local _Players = game:GetService('Players')
            local v291, v292, v293 = pairs(_Players:GetPlayers())
            local v294 = {}

            while true do
                local v295

                v293, v295 = v291(v292, v293)

                if v293 == nil then
                    break
                end

                v294[v295.Name] = true
            end

            local v296, v297, v298 = pairs(game:GetService('Workspace'):GetChildren())

            while true do
                local v299

                v298, v299 = v296(v297, v298)

                if v298 == nil then
                    break
                end
                if v299:IsA('Model') and v294[v299.Name] then
                    local v300, v301, v302 = pairs(v299:GetChildren())

                    while true do
                        local v303

                        v302, v303 = v300(v301, v302)

                        if v302 == nil then
                            break
                        end
                        if v303.ClassName == 'Shirt' or v303.ClassName == 'Pants' then
                            u23(v303)
                        end
                    end
                end
            end
        end,
    })
    _GameBreaking2:CreateSection('Delete Accessory')

    local u304 = nil

    _GameBreaking2:CreateDropdown({
        Name = 'Select Player',
        Options = (function()
            local v305, v306, v307 = pairs(game:GetService('Players'):GetPlayers())
            local v308 = {}

            while true do
                local v309

                v307, v309 = v305(v306, v307)

                if v307 == nil then
                    break
                end

                table.insert(v308, v309.Name)
            end

            return v308
        end)(),
        CurrentOption = {
            'Select Player',
        },
        MultipleOptions = false,
        Flag = 'SelectPlayerDropdown3',
        Callback = function(p310)
            u304 = game:GetService('Players'):FindFirstChild(p310[1])
        end,
    })
    _GameBreaking2:CreateButton({
        Name = "Delete Selected Player's Accessories",
        Callback = function()
            if u304 and u304.Character then
                local v311, v312, v313 = pairs(u304.Character:GetChildren())

                while true do
                    local v314

                    v313, v314 = v311(v312, v313)

                    if v313 == nil then
                        break
                    end
                    if v314:IsA('Accessory') then
                        u23(v314)
                    end
                end
            end
        end,
    })
    _GameBreaking2:CreateButton({
        Name = "Delete Everyone's Accessories",
        Callback = function()
            local v315, v316, v317 = pairs(game:GetService('Players'):GetPlayers())

            while true do
                local v318

                v317, v318 = v315(v316, v317)

                if v317 == nil then
                    break
                end
                if v318.Character then
                    local v319, v320, v321 = pairs(v318.Character:GetChildren())

                    while true do
                        local v322

                        v321, v322 = v319(v320, v321)

                        if v321 == nil then
                            break
                        end
                        if v322:IsA('Accessory') then
                            u23(v322)
                        end
                    end
                end
            end
        end,
    })
    _GameBreaking2:CreateSection('Delete Player Hair')

    local u323 = nil

    _GameBreaking2:CreateDropdown({
        Name = 'Select Player',
        Options = (function()
            local v324, v325, v326 = pairs(game:GetService('Players'):GetPlayers())
            local v327 = {}

            while true do
                local v328

                v326, v328 = v324(v325, v326)

                if v326 == nil then
                    break
                end

                table.insert(v327, v328.Name)
            end

            return v327
        end)(),
        CurrentOption = {
            'Select Player',
        },
        MultipleOptions = false,
        Flag = 'SelectPlayerDropdown4',
        Callback = function(p329)
            u323 = game:GetService('Players'):FindFirstChild(p329[1])
        end,
    })
    _GameBreaking2:CreateButton({
        Name = 'Delete Hair',
        Callback = function()
            if u323 and u323.Character then
                local v330, v331, v332 = pairs(u323.Character:GetChildren())

                while true do
                    local v333

                    v332, v333 = v330(v331, v332)

                    if v332 == nil then
                        break
                    end
                    if v333:IsA('Accessory') and v333.AccessoryType == Enum.AccessoryType.Hair then
                        u23(v333)
                    end
                end
            end
        end,
    })
    _GameBreaking2:CreateSection('Delete Player Face')

    local u334 = nil

    _GameBreaking2:CreateDropdown({
        Name = 'Select Player',
        Options = (function()
            local v335, v336, v337 = pairs(game:GetService('Players'):GetPlayers())
            local v338 = {}

            while true do
                local v339

                v337, v339 = v335(v336, v337)

                if v337 == nil then
                    break
                end

                table.insert(v338, v339.Name)
            end

            return v338
        end)(),
        CurrentOption = {
            'Select Player',
        },
        MultipleOptions = false,
        Flag = 'SelectPlayerDropdown5',
        Callback = function(p340)
            u334 = game:GetService('Players'):FindFirstChild(p340[1])
        end,
    })
    _GameBreaking2:CreateButton({
        Name = 'Delete Face',
        Callback = function()
            local v341 = u334 and u334.Character and u334.Character:FindFirstChild('Head')

            if v341 then
                local v342, v343, v344 = pairs(v341:GetChildren())

                while true do
                    local v345

                    v344, v345 = v342(v343, v344)

                    if v344 == nil then
                        break
                    end
                    if v345:IsA('Decal') then
                        u23(v345)
                    end
                end
            end
        end,
    })
    _GameBreaking2:CreateSection('Delete Player TShirt')

    local u346 = nil

    _GameBreaking2:CreateDropdown({
        Name = 'Select Player',
        Options = (function()
            local v347, v348, v349 = pairs(game:GetService('Players'):GetPlayers())
            local v350 = {}

            while true do
                local v351

                v349, v351 = v347(v348, v349)

                if v349 == nil then
                    break
                end

                table.insert(v350, v351.Name)
            end

            return v350
        end)(),
        CurrentOption = {
            'Select Player',
        },
        MultipleOptions = false,
        Flag = 'SelectPlayerDropdown6',
        Callback = function(p352)
            u346 = game:GetService('Players'):FindFirstChild(p352[1])
        end,
    })
    _GameBreaking2:CreateButton({
        Name = 'Delete TShirt',
        Callback = function()
            if u346 and u346.Character then
                local v353, v354, v355 = pairs(u346.Character:GetChildren())

                while true do
                    local v356

                    v355, v356 = v353(v354, v355)

                    if v355 == nil then
                        break
                    end
                    if v356:IsA('Accessory') and v356.Name:lower():find('shirt') then
                        u23(v356)
                    end
                end
            end
        end,
    })
    _GameBreaking2:CreateSection('Delete Player Hat')

    local u357 = nil

    _GameBreaking2:CreateDropdown({
        Name = 'Select Player',
        Options = (function()
            local v358, v359, v360 = pairs(game:GetService('Players'):GetPlayers())
            local v361 = {}

            while true do
                local v362

                v360, v362 = v358(v359, v360)

                if v360 == nil then
                    break
                end

                table.insert(v361, v362.Name)
            end

            return v361
        end)(),
        CurrentOption = {
            'Select Player',
        },
        MultipleOptions = false,
        Flag = 'SelectPlayerDropdown7',
        Callback = function(p363)
            u357 = game:GetService('Players'):FindFirstChild(p363[1])
        end,
    })
    _GameBreaking2:CreateButton({
        Name = 'Delete Hat',
        Callback = function()
            if u357 and u357.Character then
                local v364, v365, v366 = pairs(u357.Character:GetChildren())

                while true do
                    local v367

                    v366, v367 = v364(v365, v366)

                    if v366 == nil then
                        break
                    end
                    if v367:IsA('Accessory') and v367.Name:lower():find('hat') then
                        u23(v367)
                    end
                end
            end
        end,
    })
    _GameBreaking2:CreateSection('Delete Tool')
    _GameBreaking2:CreateButton({
        Name = 'Delete Tool (you can delete things and the game may broken)',
        Callback = function()
            local _Tool = Instance.new('Tool')

            _Tool.Name = 'Delete Tool'
            _Tool.RequiresHandle = false
            _Tool.Parent = game.Players.LocalPlayer.Backpack

            _Tool.Activated:Connect(function()
                local _Target = game.Players.LocalPlayer:GetMouse().Target

                if _Target then
                    if _Target:IsA('Model') then
                        local v370, v371, v372 = pairs(_Target:GetChildren())

                        while true do
                            local v373

                            v372, v373 = v370(v371, v372)

                            if v372 == nil then
                                break
                            end
                            if v373:IsA('BasePart') then
                                u23(v373)
                            end
                        end

                        u23(_Target)
                    elseif _Target:IsA('BasePart') then
                        u23(_Target)
                    end
                end
            end)
        end,
    })
    _GameBreaking2:CreateSection('Harked')
    _GameBreaking2:CreateButton({
        Name = 'Harked SS Script',
        Callback = function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/JulesV2/sigma-sigma-boy/refs/heads/main/break%20in%202%20harked.lua'))()
        end,
    })
    _GameBreaking2:CreateSection('Funny')
    _GameBreaking2:CreateButton({
        Name = 'Delete all BenchPress',
        Callback = function()
            local _BenchPresses = game:GetService('Workspace'):FindFirstChild('BenchPresses')

            if _BenchPresses then
                u23(_BenchPresses)
            else
                print('Model not found')
            end
        end,
    })
    _GameBreaking2:CreateButton({
        Name = 'Delete all Tredmills',
        Callback = function()
            local _Tredmills = game:GetService('Workspace'):FindFirstChild('Tredmills')

            if _Tredmills then
                u23(_Tredmills)
            else
                print('Model not found')
            end
        end,
    })
    _GameBreaking2:CreateSection('Doors')
    _GameBreaking2:CreateButton({
        Name = 'Delete Doors (I do not recommend)',
        Callback = function()
            local _Workspace = game:GetService('Workspace')
            local _Doors1 = _Workspace:FindFirstChild('Doors1')
            local _Doors2 = _Workspace:FindFirstChild('Doors2')

            if _Doors1 then
                u23(_Doors1)
            end
            if _Doors2 then
                u23(_Doors2)
            end
        end,
    })
    _GameBreaking2:CreateSection('Trees')
    _GameBreaking2:CreateButton({
        Name = 'Delete Trees',
        Callback = function()
            local v379, v380, v381 = pairs({
                'Trees',
                'PlacingTrees',
            })

            while true do
                local v382

                v381, v382 = v379(v380, v381)

                if v381 == nil then
                    break
                end

                local v383 = game:GetService('Workspace'):FindFirstChild(v382)

                if v383 then
                    u23(v383)
                end
            end
        end,
    })
    _GameBreaking2:CreateSection('Delete NPCs')
    _GameBreaking2:CreateButton({
        Name = 'Delete UnclePete',
        Callback = function()
            local _UnclePete = game:GetService('Workspace'):FindFirstChild('UnclePete')

            if _UnclePete then
                u23(_UnclePete)
            else
                warn('UnclePete model not found!')
            end
        end,
    })
    _GameBreaking2:CreateButton({
        Name = 'Delete Dog',
        Callback = function()
            local _TheHouse = game:GetService('Workspace'):FindFirstChild('TheHouse')

            if _TheHouse then
                local _SmallCat = _TheHouse:FindFirstChild('SmallCat')

                if _SmallCat then
                    u23(_SmallCat)
                    print('SmallCat has been deleted from TheHouse.')
                else
                    print('SmallCat model not found in TheHouse.')
                end
            else
                print('TheHouse model not found in Workspace.')
            end
        end,
    })
    _GameBreaking2:CreateButton({
        Name = 'Delete Agent Bradley',
        Callback = function()
            local _AgentBeans = game:GetService('Workspace'):FindFirstChild('AgentBeans')

            if _AgentBeans then
                u23(_AgentBeans)
            else
                print('Model not found')
            end
        end,
    })
    _GameBreaking2:CreateSection('Delete VendingMachines')
    _GameBreaking2:CreateButton({
        Name = 'Weapons',
        Callback = function()
            local _VendingMachines = game:GetService('Workspace'):FindFirstChild('VendingMachines')

            if _VendingMachines then
                local _Weapons = _VendingMachines:FindFirstChild('Weapons')

                if _Weapons then
                    u23(_Weapons)
                else
                    print('model not found')
                end
            end
        end,
    })
    _GameBreaking2:CreateButton({
        Name = 'Food',
        Callback = function()
            local _VendingMachines2 = game:GetService('Workspace'):FindFirstChild('VendingMachines')

            if _VendingMachines2 then
                local _Food = _VendingMachines2:FindFirstChild('Food')

                if _Food then
                    u23(_Food)
                else
                    print('model not found')
                end
            end
        end,
    })
    _GameBreaking2:CreateButton({
        Name = 'Drinks',
        Callback = function()
            local _VendingMachines3 = game:GetService('Workspace'):FindFirstChild('VendingMachines')

            if _VendingMachines3 then
                local _Drinks = _VendingMachines3:FindFirstChild('Drinks')

                if _Drinks then
                    u23(_Drinks)
                else
                    print('model not found')
                end
            end
        end,
    })
    _GameBreaking2:CreateButton({
        Name = 'Armor',
        Callback = function()
            local _VendingMachines4 = game:GetService('Workspace'):FindFirstChild('VendingMachines')

            if _VendingMachines4 then
                local _Armor = _VendingMachines4:FindFirstChild('Armor')

                if _Armor then
                    u23(_Armor)
                else
                    print('model not found')
                end
            end
        end,
    })
    _GameBreaking2:CreateButton({
        Name = 'Delete all VendingMachines',
        Callback = function()
            local _VendingMachines5 = game:GetService('Workspace'):FindFirstChild('VendingMachines')

            if _VendingMachines5 then
                u23(_VendingMachines5)
            else
                print('Model not found')
            end
        end,
    })
    _GameBreaking2:CreateSection('Delete any model (use Dex)')

    local u397 = ''

    _GameBreaking2:CreateInput({
        Name = 'Enter Model Name',
        CurrentValue = '',
        PlaceholderText = 'Model Name',
        RemoveTextAfterFocusLost = false,
        Flag = 'Input31',
        Callback = function(p398)
            u397 = p398
        end,
    })
    _GameBreaking2:CreateButton({
        Name = 'Delete Model',
        Callback = function()
            if u397 == '' then
                warn('Please enter a model name.')
            else
                local v399 = game.Workspace:FindFirstChild(u397)

                if v399 then
                    local v400, v401, v402 = pairs(v399:GetChildren())

                    while true do
                        local v403

                        v402, v403 = v400(v401, v402)

                        if v402 == nil then
                            break
                        end

                        u23(v403)
                    end

                    u23(v399)
                    print(u397 .. ' has been deleted.')
                else
                    warn('Model not found: ' .. u397)
                end
            end
        end,
    })
    _GameBreaking2:CreateSection('Delete any Folder')

    local u404 = ''

    _GameBreaking2:CreateInput({
        Name = 'Enter Folder Name',
        CurrentValue = '',
        PlaceholderText = 'Folder Name',
        RemoveTextAfterFocusLost = false,
        Flag = 'Input69',
        Callback = function(p405)
            u404 = p405
        end,
    })
    _GameBreaking2:CreateButton({
        Name = 'Delete Folder',
        Callback = function()
            if u404 == '' then
                warn('Please enter a folder name.')
            else
                local v406 = game.Workspace:FindFirstChild(u404)

                if v406 then
                    local v407, v408, v409 = pairs(v406:GetChildren())

                    while true do
                        local v410

                        v409, v410 = v407(v408, v409)

                        if v409 == nil then
                            break
                        end

                        u23(v410)
                    end

                    u23(v406)
                    print(u404 .. ' has been deleted.')
                else
                    warn('Folder not found: ' .. u404)
                end
            end
        end,
    })
    _GameBreaking2:CreateSection('Delete any Part')

    local u411 = ''

    _GameBreaking2:CreateInput({
        Name = 'Enter Part Name',
        CurrentValue = '',
        PlaceholderText = 'Part Name',
        RemoveTextAfterFocusLost = false,
        Flag = 'Input1',
        Callback = function(p412)
            u411 = p412
        end,
    })
    _GameBreaking2:CreateButton({
        Name = 'Delete Part',
        Callback = function()
            if u411 == '' then
                warn('Please enter a part name.')
            else
                local v413 = game.Workspace:FindFirstChild(u411)

                if v413 then
                    u23(v413)
                    print(u411 .. ' has been deleted.')
                else
                    warn('Part not found: ' .. u411)
                end
            end
        end,
    })
    _GameBreaking2:CreateSection('Delete Golden Apple')
    _GameBreaking2:CreateButton({
        Name = 'Delete GoldenApple',
        Callback = function()
            local _GoldenApple = game:GetService('Workspace'):FindFirstChild('GoldenApple')

            if _GoldenApple then
                u23(_GoldenApple)
                print('GoldenApple has been deleted.')
            else
                print('GoldenApple part not found in Workspace.')
            end
        end,
    })
    _GameBreaking2:CreateParagraph({
        Title = '\u{2705}',
        Content = "Why are we deleting the Golden Apple? If you delete the Golden Apple, normal players won't be able to get it. So, what happens if normal players do get it? You won't be able to use the 'heal all' command or obtain it from the 'get item' section. Why? Because once they get it, the Golden Apple won't be available again. If you want to prevent this, you can delete it.",
    })
    u21('Loaded!', 'Script Successfully Loaded!', 5, 6034304908)

    u6 = true

    local v415 = u2

    u2.LoadConfiguration(v415)
elseif game.PlaceId == 14775231477 or game.PlaceId == 13864661000 then
    local v416 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
    local _FreeGamepassesDOWNithinkpermantly = v416:CreateWindow({
        Name = 'Breaking Blitz',
        Icon = 0,
        LoadingTitle = 'Loading Script...',
        LoadingSubtitle = 'by IEnes',
        Theme = 'Default',
        DisableRayfieldPrompts = false,
        DisableBuildWarnings = false,
        ConfigurationSaving = {
            Enabled = true,
            FolderName = nil,
            FileName = 'Big Hub',
        },
        Discord = {
            Enabled = false,
            Invite = 'noinvitelink',
            RememberJoins = true,
        },
        KeySystem = false,
        KeySettings = {
            Title = 'Untitled',
            Subtitle = 'Key System',
            Note = 'No method of obtaining the key is provided',
            FileName = '_25mspredife',
            SaveKey = true,
            GrabKeyFromSite = false,
            Key = {
                '33ms',
            },
        },
    }):CreateTab('Free Gamepasses(DOWN i think permantly)', 4483362458)

    _FreeGamepassesDOWNithinkpermantly:CreateButton({
        Name = 'Free Hacker Role',
        Callback = function()
            game:GetService('ReplicatedStorage').RemoteEvents.OutsideRole:FireServer('Phone', true, false)
        end,
    })
    _FreeGamepassesDOWNithinkpermantly:CreateButton({
        Name = 'Free Nerd Kid Role',
        Callback = function()
            game:GetService('ReplicatedStorage').RemoteEvents.OutsideRole:FireServer('Book', true, false)
        end,
    })
    v416:LoadConfiguration()

    local v418, v419, v420 = pairs(game:GetService('Workspace'):GetChildren())

    while true do
        local v421, v422 = v418(v419, v420)

        if v421 == nil then
            break
        end

        v420 = v421

        if v422.Name == 'Part' and v422:FindFirstChild('TouchInterest') then
            firetouchinterest(v422, game:GetService('Players').LocalPlayer.Character.HumanoidRootPart, 0)
        end
    end
else
    game:GetService('Players').LocalPlayer:Kick('Error! Game Not Supported!')
end
