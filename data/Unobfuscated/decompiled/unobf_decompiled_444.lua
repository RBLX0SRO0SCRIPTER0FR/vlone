
local _PlayerGui = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')

if (function()
    local v2 = _PlayerGui
    local v3, v4, v5 = pairs(v2:GetChildren())

    while true do
        local v6

        v5, v6 = v3(v4, v5)

        if v5 == nil then
            break
        end
        if v6:IsA('ScreenGui') and v6.Name == 'ModernGUI' then
            return true
        end
    end

    return false
end)() then
    local u7 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
    local u8 = loadstring(game:HttpGet('https://raw.githubusercontent.com/grp5ss/Syo/refs/heads/main/Backup'))()
    local v9 = u7
    local v10 = u7.CreateWindow(v9, {
        Name = 'Remodified By Zysume Hub || Dark Spawner v3.8',
        Icon = 0,
        LoadingTitle = 'Dark Spawner v3.8',
        LoadingSubtitle = 'Credits: Original Dark Spawner',
        ShowText = 'Zysume',
        Theme = 'Default',
        ToggleUIKeybind = 'K',
        DisableRayfieldPrompts = false,
        DisableBuildWarnings = false,
        ConfigurationSaving = {
            Enabled = true,
            FolderName = nil,
            FileName = 'Garden Spawner Hub',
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
                'Hello',
            },
        },
    })
    local _About = v10:CreateTab('About', 129676033321965)

    _About:CreateSection('Social Media & Links || Join Discord For Faster Update..')
    _About:CreateButton({
        Name = 'Join Discord Server',
        Callback = function()
            setclipboard('https://discord.gg/zysume-hub')
            u7:Notify({
                Title = 'Discord',
                Content = 'Discord invite copied to clipboard!',
                Duration = 3,
                Image = 4483362458,
            })
            print('Discord invite copied to clipboard')
        end,
    })
    _About:CreateButton({
        Name = 'Visit YouTube Channel',
        Callback = function()
            setclipboard('https://youtube.com/@grpgaming6459?si=wQGFO4grwmCoXkI9')
            u7:Notify({
                Title = 'YouTube',
                Content = 'YouTube channel link copied to clipboard!',
                Duration = 3,
                Image = 4483362458,
            })
            print('YouTube channel link copied to clipboard')
        end,
    })
    _About:CreateSection('Information')
    _About:CreateLabel('Hub Name: Remodified Dark Spawner')
    _About:CreateLabel('Version: 2.0')
    _About:CreateLabel('Developer: Zysume Hub')
    _About:CreateLabel("Credits: Original Dark Spawner 'whqtt' ")
    _About:CreateLabel('Last Updated: 25 June 2025')
    _About:CreateSection('Features')
    _About:CreateLabel('\u{fffd}\u{fffd} Sprinkler Spawner & Placer')
    _About:CreateLabel('\u{fffd}\u{fffd} Pet Spawner with customizable weight and age')
    _About:CreateLabel('\u{fffd}\u{fffd} Seed Spawner & Placer')
    _About:CreateLabel('\u{fffd}\u{fffd} Egg Spawner with custom egg names')
    _About:CreateLabel('\u{fffd}\u{fffd} User-friendly interface with notifications')
    _About:CreateSection('Support')
    _About:CreateButton({
        Name = 'Report a Bug',
        Callback = function()
            u7:Notify({
                Title = 'Bug Report',
                Content = 'Please report bugs in our Discord server!',
                Duration = 4,
                Image = 4483362458,
            })
        end,
    })
    _About:CreateButton({
        Name = 'Request a Feature',
        Callback = function()
            u7:Notify({
                Title = 'Feature Request',
                Content = 'Share your ideas in our Discord community!',
                Duration = 4,
                Image = 4483362458,
            })
        end,
    })
    _About:CreateSection('Credits & Thanks')
    _About:CreateLabel('Special thanks to:')
    _About:CreateLabel('\u{fffd}\u{fffd} whqtt - Original script dark spawner')
    _About:CreateLabel('\u{fffd}\u{fffd} Rayfield UI - Interface framework')
    _About:CreateLabel('\u{fffd}\u{fffd} Sirius Menu - UI library')
    _About:CreateLabel('\u{fffd}\u{fffd} Community - Beta testing and feedback')
    _About:CreateSection('Updates')
    _About:CreateButton({
        Name = 'Check for Updates',
        Callback = function()
            u7:Notify({
                Title = 'Update Check',
                Content = 'You are running the latest version!',
                Duration = 3,
                Image = 4483362458,
            })
            print('Checked for updates - Current version is latest')
        end,
    })

    local _Sprinkler = v10:CreateTab('Sprinkler', 86602672756084)

    _Sprinkler:CreateSection('Sprinkler Spawner & Placer')

    local u13 = nil
    local u14 = nil
    local u15 = nil
    local u16 = false
    local _Players = game:GetService('Players')

    game:GetService('UserInputService')
    game:GetService('TweenService')

    local _ReplicatedStorage = game:GetService('ReplicatedStorage')
    local _LocalPlayer = _Players.LocalPlayer
    local _PlayerGui2 = _LocalPlayer:WaitForChild('PlayerGui')
    local u21 = _LocalPlayer:GetMouse()
    local _SprinklerHandler = _ReplicatedStorage.Modules.EffectController.Effects.Gear.SprinklerHandler
    local v23, v24 = pcall(function()
        return require(_ReplicatedStorage.Data.SprinklerData).SprinklerOffsets
    end)
    local u25 = not v23 and {
        ['Basic Sprinkler'] = CFrame.new(0, 0, 0),
        ['Advanced Sprinkler'] = CFrame.new(0, 0, 0),
        ['Super Sprinkler'] = CFrame.new(0, 0, 0),
    } or v24

    local function u37()
        local _LocalPlayer2 = _Players.LocalPlayer

        if not (_LocalPlayer2 and _LocalPlayer2.Backpack) then
            return nil
        end

        local v27, v28, v29 = pairs(_LocalPlayer2.Backpack:GetChildren())

        while true do
            local v30

            v29, v30 = v27(v28, v29)

            if v29 == nil then
                break
            end
            if v30:IsA('Tool') and string.find(v30.Name, 'Sprinkler') then
                local _c = v30:GetAttribute('c')

                if _c then
                    return _c
                end
            end
        end

        if _LocalPlayer2.Character then
            local v32, v33, v34 = pairs(_LocalPlayer2.Character:GetChildren())

            while true do
                local v35

                v34, v35 = v32(v33, v34)

                if v34 == nil then
                    break
                end
                if v35:IsA('Tool') and string.find(v35.Name, 'Sprinkler') then
                    local _c2 = v35:GetAttribute('c')

                    if _c2 then
                        return _c2
                    end
                end
            end
        end

        return nil
    end
    local function u38()
        if not (u16 or u15) then
            u16 = true

            u7:Notify({
                Title = 'Reference Required',
                Content = 'You Must Have Real Sprinkler To Place The Spawned Sprinkler',
                Duration = 4,
                Image = 4483362458,
            })
        end
    end
    local function u42(_)
        local _LocalPlayer3 = _Players.LocalPlayer
        local v40 = tostring(_LocalPlayer3.UserId)
        local v41 = u37()

        if v41 then
            u15 = v41
        end

        return {
            a = v40,
            c = u15 or '{f386ea41-8775-4246-9eb8-71e7f3e9ef7f}',
        }
    end
    local function u48()
        local v43 = _Players
        local v44, v45, v46 = pairs(v43:GetDescendants())

        while true do
            local v47

            v46, v47 = v44(v45, v46)

            if v46 == nil then
                break
            end
            if v47:IsA('LocalScript') and v47.Name == 'SprinklerHandler' then
                return v47
            end
        end

        return nil
    end
    local function u59(p49)
        local _LocalPlayer4 = _Players.LocalPlayer

        if not (_LocalPlayer4 and _LocalPlayer4.Backpack) then
            return nil
        end

        local v51, v52, v53 = pairs(_LocalPlayer4.Backpack:GetChildren())

        while true do
            local v54

            v53, v54 = v51(v52, v53)

            if v53 == nil then
                break
            end
            if v54:IsA('Tool') and v54:GetAttribute('f') == p49 then
                return v54
            end
        end

        if _LocalPlayer4.Character then
            local v55, v56, v57 = pairs(_LocalPlayer4.Character:GetChildren())

            while true do
                local v58

                v57, v58 = v55(v56, v57)

                if v57 == nil then
                    break
                end
                if v58:IsA('Tool') and v58:GetAttribute('f') == p49 then
                    return v58
                end
            end
        end

        return nil
    end
    local function u65()
        local _Character = _LocalPlayer.Character

        if not _Character then
            return nil
        end

        local v61, v62, v63 = pairs(_Character:GetChildren())

        while true do
            local v64

            v63, v64 = v61(v62, v63)

            if v63 == nil then
                break
            end
            if v64:IsA('Tool') and v64.Name:lower():find('sprinkler') then
                return v64
            end
        end

        return nil
    end
    local function u74()
        local v66 = u65()

        if v66 and v66:GetAttribute('f') then
            local _f = v66:GetAttribute('f')
            local v68 = _f .. ' VFX'

            if _SprinklerHandler:FindFirstChild(v68) then
                return v68
            end
            if _SprinklerHandler:FindFirstChild(_f) then
                return _f
            end

            local v69 = {
                _f .. 'VFX',
                _f .. '_VFX',
                _f .. ' Effect',
                _f .. 'Effect',
            }
            local v70, v71, v72 = pairs(v69)

            while true do
                local v73

                v72, v73 = v70(v71, v72)

                if v72 == nil then
                    break
                end
                if _SprinklerHandler:FindFirstChild(v73) then
                    return v73
                end
            end
        end

        return 'Basic Sprinkler VFX'
    end
    local function u87(p75)
        local function v82(p76)
            if p76:IsA('ParticleEmitter') then
                p76.Enabled = true

                if p76.Rate == 0 then
                    p76.Rate = 50
                end
                if p76.Transparency.Keypoints and #p76.Transparency.Keypoints > 0 then
                    local v77, v78, v79 = pairs(p76.Transparency.Keypoints)
                    local v80 = {}

                    while true do
                        local v81

                        v79, v81 = v77(v78, v79)

                        if v79 == nil then
                            break
                        end

                        table.insert(v80, NumberSequenceKeypoint.new(v81.Time, math.min(v81.Value, 0.5)))
                    end

                    p76.Transparency = NumberSequence.new(v80)
                end
            end
            if p76:IsA('Beam') then
                p76.Enabled = true
                p76.Transparency = NumberSequence.new(0.2)
            end
            if p76:IsA('BasePart') then
                p76.Transparency = math.min(p76.Transparency, 0.5)
                p76.CanCollide = false
            end
            if p76:IsA('Light') then
                p76.Enabled = true

                if p76.Brightness == 0 then
                    p76.Brightness = 1
                end
            end
            if p76:IsA('Fire') then
                p76.Enabled = true
            end
            if p76:IsA('Smoke') then
                p76.Enabled = true
            end
        end

        v82(p75)

        local v83, v84, v85 = pairs(p75:GetDescendants())

        while true do
            local v86

            v85, v86 = v83(v84, v85)

            if v85 == nil then
                break
            end

            v82(v86)
        end
    end
    local function u91(p88)
        if p88 and p88:IsA('Tool') then
            local v89 = p88:GetAttribute('e') or 1
            local v90 = p88:GetAttribute('f') or 'Unknown Sprinkler'

            if v89 > 0 then
                p88.Name = v90 .. ' x' .. v89
            else
                p88:Destroy()
            end
        end
    end
    local function u122()
        local v92 = u74()
        local _Hit = u21.Hit
        local _SprinklerVisualization = workspace.Visuals:FindFirstChild('SprinklerVisualization')

        if _SprinklerVisualization then
            if _SprinklerVisualization:IsA('Model') then
                _Hit = _SprinklerVisualization:GetPivot()
            elseif _SprinklerVisualization:IsA('BasePart') then
                _Hit = _SprinklerVisualization.CFrame
            end
        end
        if _Hit then
            local _Part = Instance.new('Part')

            _Part.Name = 'LocalSprinklerAnchor'
            _Part.Size = Vector3.new(0.1, 0.1, 0.1)
            _Part.CFrame = _Hit
            _Part.Anchored = true
            _Part.CanCollide = false
            _Part.Transparency = 1
            _Part.Parent = workspace.Visuals

            local v96 = _SprinklerHandler:FindFirstChild(v92)

            if v96 then
                local v97 = v96:Clone()

                v97.Parent = _Part

                if v97:IsA('Model') then
                    v97:PivotTo(_Hit)
                elseif v97:IsA('BasePart') then
                    v97.CFrame = _Hit
                    v97.Anchored = true
                end

                u87(v97)

                local _SprinklerLoop = _SprinklerHandler:FindFirstChild('SprinklerLoop')

                if _SprinklerLoop then
                    local v99 = _SprinklerLoop:Clone()

                    v99.Looped = true
                    v99.Parent = v97

                    v99:Play()
                end
            else
                local v100 = _SprinklerHandler
                local v101, v102, v103 = pairs(v100:GetChildren())

                while true do
                    local v104

                    v103, v104 = v101(v102, v103)

                    if v103 == nil then
                        break
                    end
                    if v104.Name:lower():find('vfx') or (v104.Name:lower():find('effect') or v104.Name:lower():find('sprinkler')) then
                        local v105 = v104:Clone()

                        v105.Parent = _Part

                        if v105:IsA('Model') then
                            v105:PivotTo(_Hit)
                        elseif v105:IsA('BasePart') then
                            v105.CFrame = _Hit
                            v105.Anchored = true
                        end

                        u87(v105)

                        break
                    end
                end
            end

            local _PlaceEffect = _SprinklerHandler:FindFirstChild('PlaceEffect')

            if _PlaceEffect then
                local u107 = _PlaceEffect:Clone()

                u107.Parent = workspace.Visuals
                u107.CFrame = _Hit * CFrame.Angles(0, math.pi, math.pi)

                if u107:IsA('ParticleEmitter') then
                    u107:Emit(100)
                elseif u107:FindFirstChildOfClass('ParticleEmitter') then
                    local v108, v109, v110 = pairs(u107:GetDescendants())

                    while true do
                        local v111

                        v110, v111 = v108(v109, v110)

                        if v110 == nil then
                            break
                        end
                        if v111:IsA('ParticleEmitter') then
                            v111:Emit(100)
                        end
                    end
                end

                local _PlaceSFX = _SprinklerHandler:FindFirstChild('PlaceSFX')

                if _PlaceSFX then
                    local v113 = _PlaceSFX:Clone()

                    v113.Parent = u107

                    v113:Play()
                end

                task.delay(3, function()
                    if u107 and u107.Parent then
                        u107:Destroy()
                    end
                end)
            end

            local v114 = u65()
            local v115 = v114 and v114:FindFirstChild('Handle')

            if v115 then
                local v116 = v115:Clone()
                local v117 = v114:GetAttribute('f') or 'Unknown'

                v116.Name = v117

                local v118 = _Hit * (u25[v117] or CFrame.new(0, 0, 0)) * CFrame.Angles(0, math.pi, 0)
                local v119 = Vector3.new(v118.Position.X, 0.5, v118.Position.Z)

                v116.CFrame = CFrame.new(v119) * (v118 - v118.Position)
                v116.Anchored = true
                v116.Parent = _Part

                local _e = v114:GetAttribute('e')

                if _e and 0 < _e then
                    v114:SetAttribute('e', _e - 1)
                    u91(v114)
                end
            end

            local _ConfirmSprinkler = _PlayerGui2:FindFirstChild('ConfirmSprinkler')

            if _ConfirmSprinkler then
                _ConfirmSprinkler.Enabled = false
            end
        end
    end
    local function u125()
        local _ConfirmSprinkler2 = _PlayerGui2:WaitForChild('ConfirmSprinkler', 10)

        if _ConfirmSprinkler2 then
            local _Confirm = _ConfirmSprinkler2:FindFirstChild('Confirm', true)

            if _Confirm then
                _Confirm.MouseButton1Click:Connect(u122)
            end
        else
            return
        end
    end
    local function u154(p126, _)
        local _LocalPlayer5 = _Players.LocalPlayer
        local _ReplicatedStorage2 = game:GetService('ReplicatedStorage')

        if _LocalPlayer5 and _LocalPlayer5.Backpack then
            u15 = u15 or u37()

            if u15 then
                local v129 = u42(p126)
                local v130 = u59(p126)

                if v130 then
                    local v131 = (v130:GetAttribute('e') or 1) + 1

                    v130:SetAttribute('a', v129.a)
                    v130:SetAttribute('b', 'd')
                    v130:SetAttribute('c', v129.c)
                    v130:SetAttribute('e', v131)
                    v130:SetAttribute('f', p126)
                    u91(v130)

                    return v130, true
                else
                    local _ObjectModels = _ReplicatedStorage2:FindFirstChild('ObjectModels')

                    if _ObjectModels then
                        local v133 = _ObjectModels:FindFirstChild(p126)

                        if v133 then
                            local _Tool = Instance.new('Tool')

                            _Tool.Name = p126 .. ' x1'
                            _Tool.RequiresHandle = true

                            _Tool:SetAttribute('a', v129.a)
                            _Tool:SetAttribute('b', 'd')
                            _Tool:SetAttribute('c', v129.c)
                            _Tool:SetAttribute('e', 1)
                            _Tool:SetAttribute('f', p126)

                            local v135 = v133:Clone()
                            local _Part2 = Instance.new('Part')

                            _Part2.Name = 'Handle'
                            _Part2.Size = Vector3.new(1, 1, 1)
                            _Part2.Material = Enum.Material.Plastic
                            _Part2.BrickColor = BrickColor.new('Bright blue')
                            _Part2.TopSurface = Enum.SurfaceType.Smooth
                            _Part2.BottomSurface = Enum.SurfaceType.Smooth
                            _Part2.CanCollide = false
                            _Part2.Anchored = false
                            _Part2.Transparency = 1
                            _Part2.Parent = _Tool

                            local _CFrame = _Part2.CFrame

                            local function u145(p138, p139)
                                local v140, v141, v142 = pairs(p138:GetChildren())

                                while true do
                                    local v143

                                    v142, v143 = v140(v141, v142)

                                    if v142 == nil then
                                        break
                                    end
                                    if v143:IsA('BasePart') then
                                        local _ = v143.CFrame

                                        v143.Parent = p139
                                        v143.CanCollide = false
                                        v143.Anchored = false
                                        v143.CFrame = _Part2.CFrame * CFrame.new(-0.35, -0.8, 0.2)

                                        local _WeldConstraint = Instance.new('WeldConstraint')

                                        _WeldConstraint.Part0 = _Part2
                                        _WeldConstraint.Part1 = v143
                                        _WeldConstraint.Parent = _Part2
                                    elseif v143:IsA('Model') or v143:IsA('Folder') then
                                        u145(v143, p139)
                                    else
                                        v143.Parent = p139
                                    end
                                end
                            end

                            if v135:IsA('Model') then
                                u145(v135, _Part2)
                            else
                                local v146, v147, v148 = pairs(v135:GetChildren())

                                while true do
                                    local v149

                                    v148, v149 = v146(v147, v148)

                                    if v148 == nil then
                                        break
                                    end
                                    if v149:IsA('BasePart') then
                                        local _CFrame2 = v149.CFrame
                                        local v151 = v135.CFrame:ToObjectSpace(_CFrame2)

                                        v149.Parent = _Part2
                                        v149.CanCollide = false
                                        v149.Anchored = false
                                        v149.CFrame = _Part2.CFrame:ToWorldSpace(v151) * CFrame.new(0, -5, 0)

                                        local _WeldConstraint2 = Instance.new('WeldConstraint')

                                        _WeldConstraint2.Part0 = _Part2
                                        _WeldConstraint2.Part1 = v149
                                        _WeldConstraint2.Parent = _Part2
                                    else
                                        v149.Parent = _Part2
                                    end
                                end
                            end

                            _Part2.CFrame = _CFrame * CFrame.Angles(math.rad(180), 0, 0)

                            v135:Destroy()

                            local v153 = u48()

                            if v153 then
                                v153:Clone().Parent = _Tool
                            else
                                warn('SprinklerHandler script not found in Players descendants')
                            end

                            _Tool.Parent = _LocalPlayer5.Backpack

                            return _Tool, false
                        end

                        warn('Sprinkler model not found: ' .. p126)
                    else
                        warn('ObjectModels folder not found in ReplicatedStorage')
                    end
                end
            else
                u38()

                return
            end
        else
            warn('LocalPlayer or Backpack not found')

            return
        end
    end

    local v163, u164 = (function()
        local v155, v156 = pcall(function()
            return require(game:GetService('ReplicatedStorage').Data.GearData)
        end)

        if not v155 then
            warn('Failed to load GearData: ' .. tostring(v156))

            return {}
        end

        local v157, v158, v159 = pairs(v156)
        local v160 = {}
        local v161 = {}

        while true do
            local v162

            v159, v162 = v157(v158, v159)

            if v159 == nil then
                break
            end
            if string.find(v159, 'Sprinkler') then
                table.insert(v160, v159)

                v161[v159] = v162
            end
        end

        table.sort(v160)

        return v160, v161
    end)()

    _Sprinkler:CreateDropdown({
        Name = 'Select Sprinkler',
        Options = v163,
        CurrentOption = {
            v163[1] or 'No sprinklers available',
        },
        MultipleOptions = false,
        Flag = 'SprinklerDropdown',
        Callback = function(p165)
            u13 = p165[1]
            u14 = u164[u13]

            u42(u13)
        end,
    })
    _Sprinkler:CreateButton({
        Name = 'Spawn Sprinkler',
        Callback = function()
            if u13 and u14 then
                local v166, v167 = u154(u13, u14)

                if v166 then
                    local _ = v166.Name
                    local v168 = v166:GetAttribute('e') or 1

                    if v167 then
                        u7:Notify({
                            Title = 'Sprinkler Updated',
                            Content = 'Updated ' .. u13 .. ' to x' .. v168,
                            Duration = 3,
                            Image = 4483362458,
                        })
                    else
                        u7:Notify({
                            Title = 'Sprinkler Spawned',
                            Content = 'Successfully spawned ' .. u13 .. ' x1',
                            Duration = 3,
                            Image = 4483362458,
                        })
                    end
                else
                    u7:Notify({
                        Title = 'Error',
                        Content = 'Failed to spawn ' .. u13,
                        Duration = 3,
                        Image = 4483362458,
                    })
                end
            else
                u7:Notify({
                    Title = 'Error',
                    Content = 'Please select a sprinkler first!',
                    Duration = 3,
                    Image = 4483362458,
                })
            end
        end,
    })
    _Sprinkler:CreateLabel("You Must Have 'Any Real Sprinkler' to Active The Placer")
    _LocalPlayer.CharacterAdded:Connect(function(p169)
        p169.ChildAdded:Connect(function(p170)
            if p170:IsA('Tool') and p170.Name:lower():find('sprinkler') then
                p170.Equipped:Connect(function() end)
                p170.Unequipped:Connect(function()
                    local v171, v172, v173 = pairs(workspace.Visuals:GetChildren())

                    while true do
                        local v174

                        v173, v174 = v171(v172, v173)

                        if v173 == nil then
                            break
                        end
                        if v174.Name == 'LocalSprinklerAnchor' then
                            v174:Destroy()
                        end
                    end
                end)
            end
        end)
    end)

    if v163 and #v163 > 0 then
        local v175 = v163[1]
        local _ = u164[v175]
    end

    local v176 = u37()

    if not v176 then
        u38()
    end

    task.spawn(function()
        task.wait(2)
        u125()
    end)

    local _PetSpawner = v10:CreateTab('Pet Spawner', 118484611393651)

    _PetSpawner:CreateSection('Pet Management')

    local u178 = nil
    local u179 = 1
    local u180 = 1
    local v181 = u8.GetPets()
    local _LocalPlayer6 = game:GetService('Players').LocalPlayer
    local _Backpack = _LocalPlayer6:WaitForChild('Backpack')

    _PetSpawner:CreateDropdown({
        Name = 'Select Pet',
        Options = v181,
        CurrentOption = {
            v181[1] or 'No pets available',
        },
        MultipleOptions = false,
        Flag = 'PetDropdown',
        Callback = function(p184)
            u178 = p184[1]

            print('Selected pet: ' .. tostring(u178))
        end,
    })
    _PetSpawner:CreateInput({
        Name = 'Pet Weight (KG)',
        CurrentValue = '1',
        PlaceholderText = 'Enter weight in KG',
        RemoveTextAfterFocusLost = false,
        Flag = 'KgInput',
        Callback = function(p185)
            local v186 = tonumber(p185)

            if v186 and 0 < v186 then
                u179 = v186

                print('Pet KG set to: ' .. u179)
            else
                u179 = 1

                print('Invalid KG value, defaulting to 1')
            end
        end,
    })
    _PetSpawner:CreateInput({
        Name = 'Pet Age',
        CurrentValue = '1',
        PlaceholderText = 'Enter pet age',
        RemoveTextAfterFocusLost = false,
        Flag = 'AgeInput',
        Callback = function(p187)
            local v188 = tonumber(p187)

            if v188 and 0 < v188 then
                u180 = v188

                print('Pet age set to: ' .. u180)
            else
                u180 = 1

                print('Invalid age value, defaulting to 1')
            end
        end,
    })

    local function u190(p189)
        if p189:GetAttribute('ItemType') ~= 'Pet' or (p189:GetAttribute('b') or (p189:GetAttribute('PET_UUID') or p189:GetAttribute('a'))) then
            return false
        end

        p189:SetAttribute('b', 'l')
        p189:SetAttribute('PET_UUID', '{0}')
        p189:SetAttribute('a', _LocalPlayer6.Name)
        print('Added attributes to pet: ' .. p189.Name)
        print("Attributes - b: 'l', PET_UUID: '{0}', a: '" .. _LocalPlayer6.Name .. "'")

        return true
    end
    local function u197()
        local v191 = _Backpack
        local v192, v193, v194 = pairs(v191:GetChildren())

        while true do
            local v195

            v194, v195 = v192(v193, v194)

            if v194 == nil then
                break
            end
            if v195:IsA('Tool') then
                u190(v195)
            end
        end

        _Backpack.ChildAdded:Connect(function(p196)
            if p196:IsA('Tool') then
                task.wait(0.1)

                if u190(p196) then
                    u7:Notify({
                        Title = 'Pet Attributes Added',
                        Content = 'Successfully added attributes to ' .. p196.Name,
                        Duration = 2,
                        Image = 4483362458,
                    })
                end
            end
        end)
    end

    u197()
    _LocalPlayer6.CharacterAdded:Connect(function(_)
        _Backpack = _LocalPlayer6:WaitForChild('Backpack')

        task.wait(1)
        u197()
    end)
    _PetSpawner:CreateButton({
        Name = 'Spawn Selected Pet',
        Callback = function()
            if u178 then
                u8.SpawnPet(u178, u179, u180)
                print('Spawning pet: ' .. u178 .. ' with ' .. u179 .. ' KG and ' .. u180 .. ' age')
                u7:Notify({
                    Title = 'Pet Spawning',
                    Content = 'Spawning ' .. u178 .. ' (' .. u179 .. 'kg, Age ' .. u180 .. ')',
                    Duration = 3,
                    Image = 4483362458,
                })
            else
                u7:Notify({
                    Title = 'Error',
                    Content = 'Please select a pet first!',
                    Duration = 3,
                    Image = 4483362458,
                })
            end
        end,
    })
    spawn(function()
        task.wait(1)

        local v198 = _Backpack
        local v199, v200, v201 = pairs(v198:GetChildren())

        if v202:IsA('Tool') then
            u190(v202)
        end

        local v202

        v201, v202 = v199(v200, v201)

        if v201 ~= nil then
        end

        local _Character2 = _LocalPlayer6.Character

        if _Character2 then
            local v204, v205, v206 = pairs(_Character2:GetChildren())

            while true do
                local v207

                v206, v207 = v204(v205, v206)

                if v206 == nil then
                    break
                end
                if v207:IsA('Tool') then
                    u190(v207)
                end
            end
        end
    end)

    if v181 and #v181 > 0 then
        local _ = v181[1]
    end

    local _SeedSpawner = v10:CreateTab('Seed Spawner', 130289681299062)

    _SeedSpawner:CreateSection('Seed Management')

    local u209 = nil
    local v210 = u8.GetSeeds()

    _SeedSpawner:CreateDropdown({
        Name = 'Select Seed',
        Options = v210,
        CurrentOption = {
            v210[1] or 'No seeds available',
        },
        MultipleOptions = false,
        Flag = 'SeedDropdown',
        Callback = function(p211)
            u209 = p211[1]

            print('Selected seed: ' .. tostring(u209))
        end,
    })
    _SeedSpawner:CreateButton({
        Name = 'Spawn Selected Seed',
        Callback = function()
            if u209 then
                u8.SpawnSeed(u209)
                print('Spawned seed: ' .. u209)
                u7:Notify({
                    Title = 'Seed Spawned',
                    Content = 'Successfully spawned ' .. u209,
                    Duration = 3,
                    Image = 4483362458,
                })
            else
                u7:Notify({
                    Title = 'Error',
                    Content = 'Please select a seed first!',
                    Duration = 3,
                    Image = 4483362458,
                })
            end
        end,
    })

    if v210 and #v210 > 0 then
        local _ = v210[1]
    end

    local _EggSpawner = v10:CreateTab('Egg Spawner', 112867748937791)

    _EggSpawner:CreateSection('Egg Management')

    local u213 = ''

    _EggSpawner:CreateInput({
        Name = 'Egg Name',
        CurrentValue = '',
        PlaceholderText = 'Enter egg name (e.g., Night Egg)',
        RemoveTextAfterFocusLost = false,
        Flag = 'EggInput',
        Callback = function(p214)
            u213 = p214

            print('Egg name set to: ' .. u213)
        end,
    })
    _EggSpawner:CreateButton({
        Name = 'Spawn Egg',
        Callback = function()
            if u213 and u213 ~= '' then
                u8.SpawnEgg(u213)
                print('Spawned egg: ' .. u213)
                u7:Notify({
                    Title = 'Egg Spawned',
                    Content = 'Successfully spawned ' .. u213,
                    Duration = 3,
                    Image = 4483362458,
                })
            else
                u7:Notify({
                    Title = 'Error',
                    Content = 'Please enter an egg name first!',
                    Duration = 3,
                    Image = 4483362458,
                })
            end
        end,
    })
end
