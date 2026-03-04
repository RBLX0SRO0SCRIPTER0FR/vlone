
local _LocalPlayer = game:GetService('Players').LocalPlayer
local u2 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local _Humanoid = u2:WaitForChild('Humanoid')
local _HumanoidRootPart = u2:WaitForChild('HumanoidRootPart')
local _Animator = _Humanoid:WaitForChild('Animator')
local u6 = loadstring(game:HttpGet('https://raw.githubusercontent.com/skibiditoiletfan2007/ScriptPackages/refs/heads/main/ParticleHandlerAUT.lua'))()
local u7 = loadstring(game:HttpGet('https://raw.githubusercontent.com/skibiditoiletfan2007/ScriptPackages/refs/heads/main/Trove0_4_1.lua'))()

game:GetService('UserInputService')
game:GetService('RunService')
game:GetService('TweenService')
game:GetService('CollectionService')

getgenv().Cooldown6 = 30

workspace:SetAttribute('VIPServer', _LocalPlayer.UserId)
workspace:SetAttribute('VIPServerOwner', _LocalPlayer.Name)

local _PlayerGui = _LocalPlayer.PlayerGui
local v9 = nil

repeat
    game:GetService('RunService').RenderStepped:Wait()

    local v10, v11, v12 = pairs(_PlayerGui:GetDescendants())
    local v13

    v12, v13 = v10(v11, v12)

    if v12 ~= nil then
        if v13:IsA('Frame') and v13.Name == 'Hotbar' then
            if v13:FindFirstAncestor('Backpack') then
                v9 = v13
            end
        end
    end
until v9

local v14 = nil

while true do
    game:GetService('RunService').RenderStepped:Wait()

    local v15, v16, v17 = pairs(_PlayerGui:GetDescendants())
    local v18

    v17, v18 = v15(v16, v17)

    if v17 ~= nil then
        if v18:IsA('UIGradient') and v18.Name == 'Empty' then
            if v18:FindFirstAncestor('Bar') then
                v14 = v18
            end
        end
    end
    if v14 then
        local _Parent = v14.Parent
        local _Parent2 = _Parent.Parent
        local _Glow = _Parent2.Parent.Glow
        local _TextLabel = v14.Parent.Parent.Parent.Parent.TextLabel
        local _ = v14.Parent.Parent.Parent.Parent.Ult
        local u23 = {
            ['Normal Punch'] = 'Hamon Overdrive',
            ['Consecutive Punches'] = 'Optimum Tempest',
            Shove = 'Supersonic Slice',
            Uppercut = 'Molten Pillar',
        }

        local function u25(p24)
            if u23[p24.Name] then
                p24:SetAttribute('FakeName', u23[p24.Name])
            end
        end

        local v26 = 'ULF'

        makefolder(v26)

        local v27, v28, v29 = pairs({
            'backdash',
            'backdash_vl',
            'barrage',
            'barrage_flight',
            'barrage_flight_vl',
            'barrage_hit',
            'finisher2',
            'finisher2_slam',
            'finisher2_vl',
            'flight_ambient',
            'flight_impact1',
            'flight_m1',
            'flight_m2',
            'flight_m3',
            'flight_m4',
            'flight_startup',
            'flight_remove',
            'flight_remove_vl',
            'flight_vl',
            'frontdash',
            'frontdash_vl',
            'hamon',
            'hit1',
            'hit2',
            'hit3',
            'hit4',
            'm1',
            'm2',
            'm3',
            'm4',
            'm4_alt_vl',
            'm4_slam',
            'move1',
            'move1_flight',
            'move1_flight_vl',
            'move1_impact',
            'move1_vl',
            'move3',
            'move3_hit',
            'move3_vl',
            'move4',
            'move4_impact',
            'move4_vl',
            'sidedash',
            'ult_start',
            'ult',
            'ult_vl',
            'vl1',
            'vl2',
            'vl3',
            'vl4',
            'wallcombo',
            'wallcombo_start',
            'wallcombo_vl',
        })
        local v30 = 'ULFAssets'

        while true do
            local v31, v32 = v27(v28, v29)

            if v31 == nil then
                break
            end

            v29 = v31

            if not isfile(v26 .. '/' .. v32 .. '.mp3') then
                local v33 = tick()
                local _Body = request({
                    Url = 'https://github.com/OfficialAposty/' .. v30 .. '/raw/main/' .. v32 .. '.mp3',
                    Method = 'GET',
                }).Body

                if _Body then
                    print("'" .. v32 .. "' Downloaded in " .. string.format('%.2f', tick() - v33) .. 's.')
                    writefile(v26 .. '/' .. v32 .. '.mp3', _Body)
                else
                    warn("'" .. v32 .. "' failed to load.")
                end
            end
        end

        v14.Rotation = 90
        v14.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(136, 29, 194)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(186, 61, 173)),
        })
        _Parent.Image = 'rbxassetid://17136251960'
        _Parent.ImageColor3 = Color3.fromRGB(136, 29, 194)
        _Parent2.Image = 'rbxassetid://17136251960'
        _Glow.Image = 'rbxassetid://17136251821'
        _TextLabel.Font = Enum.Font.Merriweather
        _TextLabel.TextLabel.Font = Enum.Font.Merriweather
        _TextLabel.Text = '\u{300c}LIGHT DANCER\u{300d}'
        _TextLabel.TextLabel.Text = '\u{300c}LIGHT DANCER\u{300d}'

        local v35, v36, v37 = pairs(v9:GetChildren())

        while true do
            local v38, v39 = v35(v36, v37)

            if v38 == nil then
                break
            end

            v37 = v38

            local _Base = v39:FindFirstChild('Base')
            local v41

            if _Base then
                v41 = _Base:FindFirstChild('Number')
            else
                v41 = _Base
            end
            if _Base then
                _Base = _Base:FindFirstChild('ToolName')
            end
            if v41 then
                v41.Font = Enum.Font.Arimo
            end
            if _Base then
                _Base.Font = Enum.Font.Sarpanch
            end
        end

        local v42, v43, v44 = pairs(_LocalPlayer.Backpack:GetChildren())

        while true do
            local v45

            v44, v45 = v42(v43, v44)

            if v44 == nil then
                break
            end

            u25(v45)
        end

        local function u52(p46, p47)
            local v48, v49, v50 = pairs(p46:GetPlayingAnimationTracks())

            while true do
                local v51

                v50, v51 = v48(v49, v50)

                if v50 == nil then
                    break
                end
                if v51.Animation.AnimationId:match(p47) then
                    return v51
                end
            end
        end
        local function u60(p53, p54, p55, p56, p57, p58)
            local _Sound = Instance.new('Sound', workspace or p55)

            _Sound.SoundId = getcustomasset('ULF/' .. p53)
            _Sound.Name = p58 or 'Sound'
            _Sound.Volume = p54
            _Sound.TimePosition = p56 or 0
            _Sound.Looped = p57 or false

            _Sound:Play()
            _Sound.Ended:Connect(function()
                _Sound.Volume = 0

                game:GetService('RunService').RenderStepped:Wait()
                _Sound:Destroy()
            end)
        end
        local function u65(p61, p62)
            local v63 = 'rbxassetid://' .. tostring(p62):match('%d+')
            local _Animation = Instance.new('Animation')

            _Animation.AnimationId = v63

            return p61:LoadAnimation(_Animation)
        end

        getgenv().Connections = {}

        local function u70()
            local v66, v67, v68 = pairs(getgenv().Connections)

            while true do
                local v69

                v68, v69 = v66(v67, v68)

                if v68 == nil then
                    break
                end
                if typeof(v69) == 'RBXScriptConnection' then
                    v69:Disconnect()
                end
            end
        end

        function randomString()
            local v71 = {}

            for v72 = 1, math.random(10, 20)do
                v71[v72] = string.char(math.random(32, 126))
            end

            return table.concat(v71)
        end

        local function u76(p73, p74)
            local v75 = randomString()

            if getgenv().Connections then
                getgenv().Connections[p74 .. v75 or #getgenv().Connections + 1] = p73

                return p73
            end
        end

        local u77 = game:GetObjects('rbxassetid://121382074619336')[1]

        u77.Parent = game.ReplicatedStorage

        local v78 = game:GetObjects('rbxassetid://72521196383172')[1]
        local _LeftBlade = v78.LeftBlade

        _LeftBlade.Parent = u2['Left Arm']

        local _Handle = _LeftBlade.Handle

        _Handle.CFrame = u2['Left Arm'].CFrame

        local _Motor6D = Instance.new('Motor6D')

        _Motor6D.Part0 = u2['Left Arm']
        _Motor6D.Part1 = _Handle
        _Motor6D.Parent = u2['Left Arm']
        _Motor6D.C0 = CFrame.new(Vector3.new(-0.003, -0.477, 0.001)) * CFrame.Angles(math.rad(0), math.rad(180), math.rad(0))

        local _RightBlade = v78.RightBlade

        _RightBlade.Parent = u2['Right Arm']

        local _Handle2 = _RightBlade.Handle

        _Handle2.CFrame = u2['Right Arm'].CFrame

        local _Motor6D2 = Instance.new('Motor6D')

        _Motor6D2.Part0 = u2['Right Arm']
        _Motor6D2.Part1 = _Handle2
        _Motor6D2.Parent = u2['Right Arm']
        _Motor6D2.C0 = CFrame.new(Vector3.new(0.009, -0.477, 0.001)) * CFrame.Angles(math.rad(0), math.rad(180), math.rad(0))

        v78:Destroy()
        u2.Humanoid.Died:Connect(function()
            u70()
            pcall(function()
                game.ReplicatedStorage.ULF:Destroy()

                local _FlyingAmbient = workspace:FindFirstChild('FlyingAmbient')
                local _KarsUltAmbient = workspace:FindFirstChild('KarsUltAmbient')

                if _FlyingAmbient and _FlyingAmbient:IsA('Sound') then
                    _FlyingAmbient:Destroy()
                elseif _KarsUltAmbient and _KarsUltAmbient:IsA('Sound') then
                    _KarsUltAmbient:Destroy()
                end
            end)
        end)

        local u87 = u65(_Animator, 18897610765)

        u87.Priority = Enum.AnimationPriority.Idle
        u87.Looped = true

        u76(game:GetService('RunService').Heartbeat:Connect(function()
            if (function()
                return u2.Humanoid.MoveDirection.Magnitude > 0
            end)() then
                if u87.IsPlaying then
                    u87:Stop(0.15)
                end
            elseif not u87.IsPlaying then
                u87:Play(0.15)
            end
        end), 'Idle')
        u76(u2.Humanoid.AnimationPlayed:Connect(function(p88)
            if p88.Animation.AnimationId == 'rbxassetid://7807831448' then
                local v89 = u65(_Animator, 132132848099103)

                v89.Priority = Enum.AnimationPriority.Movement
                v89.Looped = true

                v89:Play(0.1)
                p88.Stopped:Wait()
                v89:Stop(0.15)
            end
        end), 'Walk')
        u76(u2.Humanoid.AnimationPlayed:Connect(function(p90)
            if p90.Animation.AnimationId == 'rbxassetid://7815618175' then
                local v91 = u65(_Animator, 17097035602)

                v91.Priority = Enum.AnimationPriority.Action2
                v91.Looped = true

                v91:Play(0.1)
                v91:AdjustSpeed(1.6)
                p90.Stopped:Wait()
                v91:Stop(0.15)
            end
        end), 'Run')
        u76(u2.Humanoid.AnimationPlayed:Connect(function(p92)
            if p92.Animation.AnimationId == 'rbxassetid://10469493270' then
                p92:AdjustWeight(-99999, 0)

                local v93 = u65(_Animator, 17889290569)

                v93.Priority = Enum.AnimationPriority.Action4

                v93:Play(0.1)
                u60('vl1.mp3', 1, _HumanoidRootPart)

                if u2:GetAttribute('Flying') then
                    u60('flight_m1.mp3', 1, _HumanoidRootPart)
                else
                    u60('m1.mp3', 1, _HumanoidRootPart)

                    local _SummonVFX = _LeftBlade.Handle.Blade.SummonVFX
                    local v95, v96, v97 = ipairs(_SummonVFX:GetDescendants())

                    while true do
                        local v98

                        v97, v98 = v95(v96, v97)

                        if v97 == nil then
                            break
                        end
                        if v98:IsA('ParticleEmitter') then
                            v98:Emit(v98:GetAttribute('EmitCount'))
                        end
                    end
                end
            end
        end), 'M1')
        u76(u2.Humanoid.AnimationPlayed:Connect(function(p99)
            if p99.Animation.AnimationId == 'rbxassetid://10469630950' then
                p99:AdjustWeight(-99999, 0)

                local v100 = _Humanoid
                local v101, v102, v103 = ipairs(v100:GetPlayingAnimationTracks())

                while true do
                    local v104

                    v103, v104 = v101(v102, v103)

                    if v103 == nil then
                        break
                    end
                    if v104.Animation.AnimationId == 'rbxassetid://17889290569' then
                        v104:Stop(0.15)
                    end
                end

                local v105 = u65(_Animator, 16515520431)

                v105.Priority = Enum.AnimationPriority.Action4

                v105:Play(0.1)
                u60('vl2.mp3', 1, _HumanoidRootPart)

                if u2:GetAttribute('Flying') then
                    u60('flight_m2.mp3', 1, _HumanoidRootPart)
                else
                    u60('m2.mp3', 1, _HumanoidRootPart)

                    local _SummonVFX2 = _LeftBlade.Handle.Blade.SummonVFX
                    local v107, v108, v109 = ipairs(_SummonVFX2:GetDescendants())

                    while true do
                        local v110

                        v109, v110 = v107(v108, v109)

                        if v109 == nil then
                            break
                        end
                        if v110:IsA('ParticleEmitter') then
                            v110:Emit(v110:GetAttribute('EmitCount'))
                        end
                    end
                end
            end
        end), 'M2')
        u76(u2.Humanoid.AnimationPlayed:Connect(function(p111)
            if p111.Animation.AnimationId == 'rbxassetid://10469639222' then
                p111:AdjustWeight(-99999, 0)

                local v112 = _Humanoid
                local v113, v114, v115 = ipairs(v112:GetPlayingAnimationTracks())

                while true do
                    local v116

                    v115, v116 = v113(v114, v115)

                    if v115 == nil then
                        break
                    end
                    if v116.Animation.AnimationId == 'rbxassetid://16515520431' then
                        v116:Stop(0.15)
                    end
                end

                local v117 = u65(_Animator, 16515448089)

                v117.Priority = Enum.AnimationPriority.Action4

                v117:Play(0.1)

                if u2:GetAttribute('Flying') then
                    u60('flight_m3.mp3', 1, _HumanoidRootPart)
                else
                    u60('m3.mp3', 1, _HumanoidRootPart)

                    local _SummonVFX3 = _RightBlade.Handle.Blade.SummonVFX
                    local v119, v120, v121 = ipairs(_SummonVFX3:GetDescendants())

                    while true do
                        local v122

                        v121, v122 = v119(v120, v121)

                        if v121 == nil then
                            break
                        end
                        if v122:IsA('ParticleEmitter') then
                            v122:Emit(v122:GetAttribute('EmitCount'))
                        end
                    end
                end

                u60('vl3.mp3', 1, _HumanoidRootPart)
            end
        end), 'M3')
        u76(u2.Humanoid.AnimationPlayed:Connect(function(p123)
            if p123.Animation.AnimationId == 'rbxassetid://10469643643' then
                p123:AdjustWeight(-99999, 0)

                local v124 = _Humanoid
                local v125, v126, v127 = ipairs(v124:GetPlayingAnimationTracks())

                while true do
                    local v128

                    v127, v128 = v125(v126, v127)

                    if v127 == nil then
                        break
                    end
                    if v128.Animation.AnimationId == 'rbxassetid://16515448089' then
                        v128:Stop(0.15)
                    end
                end

                u60('vl4.mp3', 1, _HumanoidRootPart)

                if u2:GetAttribute('Flying') then
                    local v129 = u65(_Animator, 17889458563)

                    v129.Priority = Enum.AnimationPriority.Action4

                    v129:Play(0.1)
                    u60('flight_m4.mp3', 1, _HumanoidRootPart)
                else
                    local v130 = u65(_Animator, 100558589307006)

                    v130.Priority = Enum.AnimationPriority.Action4

                    v130:Play(0.1)
                    v130:AdjustSpeed(1.8)
                    u60('m4.mp3', 1, _HumanoidRootPart)
                    task.delay(0.3, function()
                        local v131 = u77.GroundSlam:Clone()

                        v131.Parent = _HumanoidRootPart
                        v131.CFrame = _HumanoidRootPart.CFrame * CFrame.new(0, -2.5, 0) * CFrame.Angles(0, 0, -1.5707963267948966) + _HumanoidRootPart.CFrame.LookVector

                        local v132, v133, v134 = ipairs(v131:GetDescendants())

                        while true do
                            local v135

                            v134, v135 = v132(v133, v134)

                            if v134 == nil then
                                break
                            end
                            if v135:IsA('ParticleEmitter') then
                                v135:Emit(v135:GetAttribute('EmitCount'))
                            end
                        end

                        u60('m4_slam.mp3', 1, _HumanoidRootPart)
                        game.Debris:AddItem(v131, 3)
                    end)
                end
            end
        end), 'M4')
        u76(u2.DescendantAdded:Connect(function(p136)
            if p136:IsA('Sound') and p136.SoundId == 'rbxassetid://15955559676' then
                p136.Volume = 0

                game:GetService('RunService').RenderStepped:Wait()
                p136:Destroy()
            elseif p136:IsA('Accessory') and p136.Name == 'BarrageBind' and u2:GetAttribute('Flying') then
                p136:SetAttribute('Times', nil)
            end
        end), 'Remover')
        u76(u2.Humanoid.AnimationPlayed:Connect(function(p137)
            if p137.Animation.AnimationId == 'rbxassetid://15955393872' then
                p137:AdjustWeight(-99999, 0)

                local v138 = u65(_Animator, 76530443909428)

                v138.Priority = Enum.AnimationPriority.Action4

                v138:Play(0.2)

                v138.TimePosition = 0.5

                u60('wallcombo.mp3', 1)
                u60('wallcombo_vl.mp3', 1)
                u60('wallcombo_start.mp3', 1)

                local v139 = u77.Startup:Clone()

                v139.Parent = _HumanoidRootPart

                u6.AttachTo(v139, {
                    Part = _HumanoidRootPart,
                    Offset = CFrame.identity,
                })
                game.Debris:AddItem(v139, 3)

                local v140, v141, v142 = ipairs(v139:GetDescendants())

                while true do
                    local v143

                    v142, v143 = v140(v141, v142)

                    if v142 == nil then
                        break
                    end
                    if v143:IsA('ParticleEmitter') then
                        v143:Emit(v143:GetAttribute('EmitCount'))
                    end
                end

                task.wait(0.6)
                v138:Stop()

                local v144 = u65(_Animator, 15290930205)

                v144.Priority = Enum.AnimationPriority.Action4

                v144:Play(0.2)
                task.wait(0.5)

                local v145 = u77.WallCombo:Clone()

                v145.Parent = _HumanoidRootPart
                v145.Anchored = true
                v145.CFrame = _HumanoidRootPart.CFrame * CFrame.new(0, 0, -6.5)

                game.Debris:AddItem(v145, 3)

                local v146, v147, v148 = ipairs(v145:GetDescendants())

                while true do
                    local v149

                    v148, v149 = v146(v147, v148)

                    if v148 == nil then
                        break
                    end
                    if v149:IsA('ParticleEmitter') then
                        v149.Enabled = true
                    end
                end

                v144.Stopped:Wait()

                local v150, v151, v152 = ipairs(v145:GetDescendants())

                while true do
                    local v153

                    v152, v153 = v150(v151, v152)

                    if v152 == nil then
                        break
                    end
                    if v153:IsA('ParticleEmitter') then
                        v153.Enabled = false
                    end
                end
            end
        end), 'WallCombo')
        u76(u2.Humanoid.AnimationPlayed:Connect(function(p154)
            if p154.Animation.AnimationId == 'rbxassetid://10503381238' then
                p154:AdjustWeight(-99999, 0)

                local v155 = _Humanoid
                local v156, v157, v158 = ipairs(v155:GetPlayingAnimationTracks())

                while true do
                    local v159

                    v158, v159 = v156(v157, v158)

                    if v158 == nil then
                        break
                    end
                    if v159.Animation.AnimationId == 'rbxassetid://16515448089' then
                        v159:Stop(0.15)
                    end
                end

                local v160 = u65(_Animator, 18253337048)

                v160:Play(0.1)

                v160.Priority = Enum.AnimationPriority.Action4

                v160:AdjustSpeed(0.4)
                task.delay(0.2, v160.Stop, v160, 0.8)

                if not u2:GetAttribute('Flying') then
                    local _SummonVFX4 = _RightBlade.Handle.Blade.SummonVFX
                    local v162, v163, v164 = ipairs(_SummonVFX4:GetDescendants())

                    while true do
                        local v165

                        v164, v165 = v162(v163, v164)

                        if v164 == nil then
                            break
                        end
                        if v165:IsA('ParticleEmitter') then
                            v165:Emit(v165:GetAttribute('EmitCount'))
                        end
                    end

                    u60('m4.mp3', 1, _HumanoidRootPart)
                end
            end
        end), 'Uppercut')
        u76(u2.Humanoid.AnimationPlayed:Connect(function(p166)
            if p166.Animation.AnimationId == 'rbxassetid://10470104242' then
                p166:AdjustWeight(-99999, 0)

                local v167 = _Humanoid
                local v168, v169, v170 = ipairs(v167:GetPlayingAnimationTracks())

                while true do
                    local v171

                    v170, v171 = v168(v169, v170)

                    if v170 == nil then
                        break
                    end
                    if v171.Animation.AnimationId == 'rbxassetid://16515448089' then
                        v171:Stop(0.15)
                    end
                end

                local v172 = u65(_Animator, 18464356233)

                v172.Priority = Enum.AnimationPriority.Action4

                v172:Play(0.1)
                v172:AdjustSpeed(1.7)

                v172.TimePosition = 0.8

                task.delay(0.2, v172.Stop, v172, 0.8)
                u60('m4_alt_vl.mp3', 1, _HumanoidRootPart)

                if not u2:GetAttribute('Flying') then
                    u60('m4.mp3', 1, _HumanoidRootPart)
                    task.delay(0.3, function()
                        local v173 = u77.GroundSlam:Clone()

                        v173.Parent = _HumanoidRootPart
                        v173.CFrame = _HumanoidRootPart.CFrame * CFrame.new(0, -2.5, 0) * CFrame.Angles(0, 0, -1.5707963267948966) + _HumanoidRootPart.CFrame.LookVector

                        local v174, v175, v176 = ipairs(v173:GetDescendants())

                        while true do
                            local v177

                            v176, v177 = v174(v175, v176)

                            if v176 == nil then
                                break
                            end
                            if v177:IsA('ParticleEmitter') then
                                v177:Emit(v177:GetAttribute('EmitCount'))
                            end
                        end

                        u60('m4_slam.mp3', 1, _HumanoidRootPart)
                        game.Debris:AddItem(v173, 3)
                    end)
                end
            end
        end), 'Downslam')
        u76(u2:GetAttributeChangedSignal('LastM1Hitted'):Connect(function(_)
            local v178 = (u2:GetAttribute('LastM1Hitted') or ''):match('^(.-);;')
            local _HumanoidRootPart2 = workspace.Live:FindFirstChild(v178).HumanoidRootPart
            local v180 = u52(_Animator, 10469493270)
            local v181 = u52(_Animator, 10469630950)
            local v182 = u52(_Animator, 10469639222)
            local v183 = u52(_Animator, 10469643643)
            local v184 = u52(_Animator, 10470104242)

            if not u52(_Animator, 10503381238) then
                if v180 then
                    u60('hit1.mp3', 1.5)

                    local v185 = u77.Light:Clone()

                    v185.Parent = _HumanoidRootPart2
                    v185.CFrame = _HumanoidRootPart2.CFrame + _HumanoidRootPart.CFrame.LookVector

                    local v186, v187, v188 = ipairs(v185:GetDescendants())

                    while true do
                        local v189

                        v188, v189 = v186(v187, v188)

                        if v188 == nil then
                            break
                        end
                        if v189:IsA('ParticleEmitter') then
                            v189:Emit(v189:GetAttribute('EmitCount'))
                        end
                    end

                    game.Debris:AddItem(v185, 2)
                elseif v181 then
                    u60('hit2.mp3', 1.5)

                    local v190 = u77.Light:Clone()

                    v190.Parent = _HumanoidRootPart2
                    v190.CFrame = _HumanoidRootPart2.CFrame + _HumanoidRootPart.CFrame.LookVector

                    local v191, v192, v193 = ipairs(v190:GetDescendants())

                    while true do
                        local v194

                        v193, v194 = v191(v192, v193)

                        if v193 == nil then
                            break
                        end
                        if v194:IsA('ParticleEmitter') then
                            v194:Emit(v194:GetAttribute('EmitCount'))
                        end
                    end

                    game.Debris:AddItem(v190, 2)
                elseif v182 and not v181 then
                    u60('hit3.mp3', 1.5)

                    local v195 = u77.Light:Clone()

                    v195.Parent = _HumanoidRootPart2
                    v195.CFrame = _HumanoidRootPart2.CFrame + _HumanoidRootPart.CFrame.LookVector

                    local v196, v197, v198 = ipairs(v195:GetDescendants())

                    while true do
                        local v199

                        v198, v199 = v196(v197, v198)

                        if v198 == nil then
                            break
                        end
                        if v199:IsA('ParticleEmitter') then
                            v199:Emit(v199:GetAttribute('EmitCount'))
                        end
                    end

                    game.Debris:AddItem(v195, 2)
                elseif v183 and u2:GetAttribute('Flying') then
                    u60('hit4.mp3', 1.5)

                    local v200 = u77.Light:Clone()

                    v200.Parent = _HumanoidRootPart2
                    v200.CFrame = _HumanoidRootPart2.CFrame + _HumanoidRootPart.CFrame.LookVector

                    local v201, v202, v203 = ipairs(v200:GetDescendants())

                    while true do
                        local v204

                        v203, v204 = v201(v202, v203)

                        if v203 == nil then
                            break
                        end
                        if v204:IsA('ParticleEmitter') then
                            v204:Emit(v204:GetAttribute('EmitCount'))
                        end
                    end

                    game.Debris:AddItem(v200, 2)
                elseif v184 then
                    local v205 = u77.Heavy:Clone()

                    v205.Parent = _HumanoidRootPart2
                    v205.CFrame = _HumanoidRootPart2.CFrame + _HumanoidRootPart.CFrame.LookVector

                    local v206, v207, v208 = ipairs(v205:GetDescendants())

                    while true do
                        local v209

                        v208, v209 = v206(v207, v208)

                        if v208 == nil then
                            break
                        end
                        if v209:IsA('ParticleEmitter') then
                            v209:Emit(v209:GetAttribute('EmitCount'))
                        end
                    end

                    game.Debris:AddItem(v205, 2)
                end
            end
        end), 'Hits')
        u76(u2.Humanoid.AnimationPlayed:Connect(function(p210)
            if p210.Animation.AnimationId == 'rbxassetid://17859055671' then
                p210:AdjustWeight(-99999, 0)

                local v211 = u65(_Animator, 17838619895)

                v211.Priority = Enum.AnimationPriority.Action4

                v211:Play(0.1)
            end
        end), 'DownslamF')
        u76(u2.Humanoid.AnimationPlayed:Connect(function(p212)
            if p212.Animation.AnimationId == 'rbxassetid://17858997926' or p212.Animation.AnimationId == 'rbxassetid://17859015788' then
                p212:AdjustWeight(-99999, 0)
                u60('finisher2_vl.mp3', 1)
                u60('finisher2.mp3', 1)

                local v213 = u65(_Animator, 18182425133)

                v213.Priority = Enum.AnimationPriority.Action4

                v213:Play(0.1)
                v213:AdjustSpeed(3)

                local _Folder = Instance.new('Folder')

                _Folder.Parent = workspace.Thrown

                local v215 = u77.LotusGrip.Meshes:Clone()

                v215.Parent = _Folder

                v215:SetPrimaryPartCFrame(_HumanoidRootPart.CFrame)
                task.delay(2, v215.Destroy, v215)

                local v216, v217, v218 = v215:GetChildren()

                while true do
                    local v219, v220 = v216(v217, v218)

                    if v219 == nil then
                        break
                    end

                    v218 = v219

                    if v220.Name ~= 'Shockwave' then
                        if v220.Name == 'Coil' then
                            local _TweenService = game.TweenService
                            local v222 = TweenInfo.new(1.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
                            local v223 = {}
                            local _Orientation = v220.Orientation
                            local v225 = math.random(220, 360)

                            v223.Orientation = _Orientation + Vector3.new(0, v225, 0)

                            local _Position = v220.Position
                            local v227 = v220.Size.Y / 2

                            v223.Position = _Position + Vector3.new(0, v227, 0)
                            v223.Size = v220.Size * Vector3.new(0.5, 2, 0.5)
                            v223.Transparency = 1

                            _TweenService:Create(v220, v222, v223):Play()
                        end
                    else
                        game.TweenService:Create(v220, TweenInfo.new(1, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                            Size = v220.Size * Vector3.new(3, 0.15, 3),
                            Transparency = 1,
                        }):Play()
                    end
                end

                local v228 = u77.LotusGrip.Launch:Clone()

                v228.Parent = _HumanoidRootPart
                v228.CFrame = _HumanoidRootPart.CFrame * CFrame.Angles(1.5707963267948966, 0, 0)

                local v229, v230, v231 = ipairs(v228:GetDescendants())

                while true do
                    local v232, v233 = v229(v230, v231)

                    if v232 == nil then
                        break
                    end

                    v231 = v232

                    if v233:IsA('ParticleEmitter') then
                        v233:Emit(v233:GetAttribute('EmitCount'))
                    end
                end

                game.Debris:AddItem(v228, 1)

                local v234 = Random.new()

                for _ = 1, math.random(15, 20)do
                    local v235 = u77.LotusGrip.Line:Clone()

                    v235.Parent = _Folder

                    local _Angles = CFrame.Angles
                    local v237 = math.random(-360, 360)
                    local v238 = math.rad(v237)
                    local v239 = math.random(-360, 360)
                    local v240 = math.rad(v239)
                    local v241 = math.random(-360, 360)

                    v235.CFrame = u2.Torso.CFrame * _Angles(v238, v240, math.rad(v241))
                    v235.Color = Color3.fromRGB(255, 255, 255)

                    local v242 = v235.Size.X * v234:NextNumber(1, 1.25)
                    local v243 = v235.Size.Y * v234:NextNumber(0.9, 1.15)
                    local v244 = v235.Size.Z * v234:NextNumber(1, 1.25)

                    v235.Size = Vector3.new(v242, v243, v244) * 0.5
                    v235.Parent = _Folder

                    task.delay(0.33, v235.Destroy, v235)

                    local _TweenService2 = game.TweenService
                    local v246 = TweenInfo.new(0.33, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
                    local v247 = {}
                    local v248 = v235.Size.Y / 2

                    v247.Size = Vector3.new(0, v248, 0)
                    v247.CFrame = v235.CFrame * CFrame.new(0, v234:NextNumber(49, 69) * 0.5, 0)

                    _TweenService2:Create(v235, v246, v247):Play()
                end

                task.wait(0.75)

                local u249 = {}

                for v250 = 1, 4 do
                    local v251 = 0 + v250 / 4 * 2 * math.pi
                    local v252 = u77.LotusGrip.Trail:Clone()

                    v252.CFrame = CFrame.new(u2.Torso.Position) * CFrame.new(math.cos(v251) * 15, 0, -math.sin(v251) * 15)
                    v252.Parent = _Folder

                    table.insert(u249, v252)
                end

                local u253 = os.clock()
                local u254 = nil

                u254 = game:GetService('RunService').RenderStepped:Connect(function(p255)
                    if workspace.Thrown:IsDescendantOf(game) then
                        local v256 = math.pi * (os.clock() - u253) * 2.5

                        v19 = math.min(v256, 20)
                        v17 = 0 + v19 * p255 % (2 * math.pi)

                        local v257 = u249
                        local v258 = nil
                        local v259 = nil

                        while true do
                            local v260

                            v259, v260 = v257(v258, v259)

                            if v259 == nil then
                                break
                            end

                            local v261 = v17 + v259 / #u249 * 2 * math.pi

                            game.TweenService:Create(v260, TweenInfo.new(p255, Enum.EasingStyle.Linear), {
                                CFrame = CFrame.new(game.Players.LocalPlayer.Character.Torso.Position) * CFrame.new(math.cos(v261) * 15, 0, -math.sin(v261) * 15),
                            }):Play()
                        end
                    else
                        u254:Disconnect()

                        u254 = nil
                    end
                end)

                local v262 = u77.LotusGrip.SpeedBeams:Clone()

                v262.Parent = _Folder

                u6.AttachTo(v262.PrimaryPart, {
                    Part = u2.Torso,
                    Offset = CFrame.Angles(0, 0, 1.5707963267948966),
                })
                task.wait(0.3)

                local v263 = u254

                u254.Disconnect(v263)

                u254 = nil

                task.delay(0.2, function()
                    local v264 = _Folder
                    local v265, v266, v267 = ipairs(v264:GetDescendants())

                    while true do
                        local v268

                        v267, v268 = v265(v266, v267)

                        if v267 == nil then
                            break
                        end
                        if v268:IsA('Beam') or v268:IsA('ParticleEmitter') then
                            v268.Enabled = false
                        end
                    end
                end)
                u60('finisher2_slam.mp3', 1)

                local v269 = u77.LotusGrip.GroundSlam:Clone()

                v269.Parent = workspace.Thrown
                v269.CFrame = _HumanoidRootPart.CFrame * CFrame.new(0, -2.5, 0) + _HumanoidRootPart.CFrame.LookVector

                local v270, v271, v272 = ipairs(v269:GetDescendants())

                while true do
                    local v273

                    v272, v273 = v270(v271, v272)

                    if v272 == nil then
                        break
                    end
                    if v273:IsA('ParticleEmitter') then
                        v273:Emit(v273:GetAttribute('EmitCount'))
                    end
                end

                game.Debris:AddItem(v269, 3)
                task.delay(1, function()
                    _Folder:Destroy()
                end)
            end
        end), 'DownslamF1-2')
        u76(u2.Humanoid.AnimationPlayed:Connect(function(p274)
            if p274.Animation.AnimationId == 'rbxassetid://17858878027' then
                p274:AdjustWeight(-99999, 0)

                local v275 = u65(_Animator, 14798608838)

                v275.Priority = Enum.AnimationPriority.Action4

                v275:Play(0.1)
                v275:AdjustSpeed(1.5)
            end
        end), 'DownslamF3')
        u76(u2.Humanoid.AnimationPlayed:Connect(function(p276)
            if p276.Animation.AnimationId == 'rbxassetid://10470389827' then
                p276.Priority = Enum.AnimationPriority.Action4

                u60('hamon.mp3', 1)

                local v277 = u77.Charge:Clone()

                v277.Parent = _HumanoidRootPart
                v277.CFrame = _HumanoidRootPart.CFrame

                u6.AttachTo(v277, {
                    Part = _HumanoidRootPart,
                    Offset = CFrame.identity,
                })

                local v278, v279, v280 = ipairs(v277:GetDescendants())

                while true do
                    local v281

                    v280, v281 = v278(v279, v280)

                    if v280 == nil then
                        break
                    end
                    if v281:IsA('ParticleEmitter') then
                        v281.Enabled = true
                    end
                end

                p276.Stopped:Wait()

                local v282, v283, v284 = ipairs(v277:GetDescendants())

                while true do
                    local v285

                    v284, v285 = v282(v283, v284)

                    if v284 == nil then
                        break
                    end
                    if v285:IsA('ParticleEmitter') then
                        v285.Enabled = false
                    end
                end

                game.Debris:AddItem(v277, 3)
                game.Debris:AddItem(EVFX, 3)
            end
        end), 'HamonCharge')
        u76(u2.Humanoid.AnimationPlayed:Connect(function(p286)
            if p286.Animation.AnimationId ~= 'rbxassetid://10480793962' then
                if p286.Animation.AnimationId == 'rbxassetid://10480796021' then
                    local v287 = u65(_Animator, 13498249507)

                    v287.Priority = Enum.AnimationPriority.Action4

                    v287:Play(0.2)
                    v287:AdjustSpeed(1.2)

                    v287.Looped = false

                    u60('sidedash.mp3', 1)

                    local v288 = u77.Teleport:Clone()

                    v288.Parent = workspace.Thrown
                    v288.CFrame = _HumanoidRootPart.CFrame + _HumanoidRootPart.CFrame.LookVector

                    local v289, v290, v291 = ipairs(v288:GetDescendants())

                    while true do
                        local v292

                        v291, v292 = v289(v290, v291)

                        if v291 == nil then
                            break
                        end
                        if v292:IsA('ParticleEmitter') then
                            v292:Emit(v292:GetAttribute('EmitCount'))
                        end
                    end

                    game.Debris:AddItem(v288, 1)

                    local v293 = RaycastParams.new()

                    v293.FilterType = Enum.RaycastFilterType.Exclude
                    v293.FilterDescendantsInstances = {
                        u2,
                        workspace.Live,
                        workspace.Thrown,
                        workspace.Map,
                    }

                    local v294 = u2.Humanoid.MoveDirection == Vector3.new(0, 0, 0) and _HumanoidRootPart.CFrame.LookVector or u2.Humanoid.MoveDirection
                    local v295 = 15
                    local v296 = workspace:Raycast(_HumanoidRootPart.Position, v294 * v295, v293)

                    if v296 then
                        v295 = (_HumanoidRootPart.Position - v296.Position).Magnitude
                    end

                    local _ = _HumanoidRootPart.Position

                    _HumanoidRootPart.CFrame = _HumanoidRootPart.CFrame + CFrame.lookAt(_HumanoidRootPart.Position, _HumanoidRootPart.Position + v294).LookVector.Unit * v295
                end
            else
                local v297 = u65(_Animator, 13498239823)

                v297.Priority = Enum.AnimationPriority.Action4

                v297:Play(0.2)
                v297:AdjustSpeed(3)

                v297.Looped = false

                u60('sidedash.mp3', 1)

                local v298 = u77.Teleport:Clone()

                v298.Parent = workspace.Thrown
                v298.CFrame = _HumanoidRootPart.CFrame + _HumanoidRootPart.CFrame.LookVector

                local v299, v300, v301 = ipairs(v298:GetDescendants())

                while true do
                    local v302

                    v301, v302 = v299(v300, v301)

                    if v301 == nil then
                        break
                    end
                    if v302:IsA('ParticleEmitter') then
                        v302:Emit(v302:GetAttribute('EmitCount'))
                    end
                end

                game.Debris:AddItem(v298, 1)

                local v303 = RaycastParams.new()

                v303.FilterType = Enum.RaycastFilterType.Exclude
                v303.FilterDescendantsInstances = {
                    u2,
                    workspace.Live,
                    workspace.Thrown,
                    workspace.Map,
                }

                local v304 = u2.Humanoid.MoveDirection == Vector3.new(0, 0, 0) and _HumanoidRootPart.CFrame.LookVector or u2.Humanoid.MoveDirection
                local v305 = 15
                local v306 = workspace:Raycast(_HumanoidRootPart.Position, v304 * v305, v303)

                if v306 then
                    v305 = (_HumanoidRootPart.Position - v306.Position).Magnitude
                end

                local _ = _HumanoidRootPart.Position

                _HumanoidRootPart.CFrame = _HumanoidRootPart.CFrame + CFrame.lookAt(_HumanoidRootPart.Position, _HumanoidRootPart.Position + v304).LookVector.Unit * v305
            end
        end), 'SonicBlink')
        u76(u2.Humanoid.AnimationPlayed:Connect(function(p307)
            if p307.Animation.AnimationId == 'rbxassetid://10491993682' then
                u60('backdash.mp3', 1)
                u60('backdash_vl.mp3', 1)

                local u308 = u65(_Animator, 108974035701442)

                u308.Priority = Enum.AnimationPriority.Action4

                u308:Play(0.1)
                u308:AdjustSpeed(1.3)

                u308.TimePosition = 1.8

                local v309 = u77.BackdashVFX:Clone()

                v309.Parent = _HumanoidRootPart
                v309.CFrame = _HumanoidRootPart.CFrame

                game.Debris:AddItem(v309, 3)
                u6.AttachTo(v309, {
                    Part = _HumanoidRootPart,
                    Offset = CFrame.identity,
                })

                local v310, v311, v312 = ipairs(v309:GetDescendants())

                while true do
                    local v313

                    v312, v313 = v310(v311, v312)

                    if v312 == nil then
                        break
                    end
                    if v313:IsA('ParticleEmitter') then
                        v313.Enabled = true
                    end
                end

                task.delay(1.1, function()
                    u308:Stop(0.3)
                end)
                p307.Stopped:Wait()

                local v314, v315, v316 = ipairs(v309:GetDescendants())

                while true do
                    local v317

                    v316, v317 = v314(v315, v316)

                    if v316 == nil then
                        break
                    end
                    if v317:IsA('ParticleEmitter') then
                        v317.Enabled = false
                    end
                end
            end
        end), 'VisceralAnimosity')
        u76(u2.Humanoid.AnimationPlayed:Connect(function(p318)
            if p318.Animation.AnimationId == 'rbxassetid://10479335397' then
                p318:AdjustWeight(-99999, 0)

                local v319 = u65(_Animator, 72451715583225)

                v319.Priority = Enum.AnimationPriority.Action4

                v319:Play(0.1)
                v319:AdjustSpeed(0.2)

                v319.TimePosition = 0.3

                u60('frontdash.mp3', 1)
                u60('frontdash_vl.mp3', 1)

                if not u2:GetAttribute('Flying') then
                    local _SummonVFX5 = _RightBlade.Handle.Blade.SummonVFX
                    local v321, v322, v323 = ipairs(_SummonVFX5:GetDescendants())

                    while true do
                        local v324

                        v323, v324 = v321(v322, v323)

                        if v323 == nil then
                            break
                        end
                        if v324:IsA('ParticleEmitter') then
                            v324.Enabled = true
                        end
                    end
                end

                game:GetService('TweenService'):Create(workspace.CurrentCamera, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {FieldOfView = 105}):Play()
                task.wait(0.2)
                p318:AdjustSpeed(0)

                repeat
                    task.wait()
                until p318.TimePosition >= 0.3

                p318:AdjustSpeed(1)
                v319:AdjustSpeed(1.4)
                task.wait(0.1)
                game:GetService('TweenService'):Create(workspace.CurrentCamera, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {FieldOfView = 70}):Play()

                if not u2:GetAttribute('Flying') then
                    local _SummonVFX6 = _RightBlade.Handle.Blade.SummonVFX
                    local v326, v327, v328 = ipairs(_SummonVFX6:GetDescendants())

                    while true do
                        local v329

                        v328, v329 = v326(v327, v328)

                        if v328 == nil then
                            break
                        end
                        if v329:IsA('ParticleEmitter') then
                            v329.Enabled = false
                        end
                    end
                end

                local v330, v331, v332 = ipairs(workspace.Live:GetChildren())

                while true do
                    local v333

                    v332, v333 = v330(v331, v332)

                    if v332 == nil then
                        break
                    end
                    if v333:FindFirstChildOfClass('Humanoid') and v333 ~= u2 then
                        local _HumanoidRootPart3 = v333.HumanoidRootPart

                        if _HumanoidRootPart3 and (u2.Torso.Position - _HumanoidRootPart3.Position).Magnitude <= 15 then
                            u60('hit3.mp3', 1, _HumanoidRootPart3)

                            local v335 = u77.Light:Clone()

                            v335.Parent = _HumanoidRootPart3
                            v335.CFrame = _HumanoidRootPart3.CFrame + _HumanoidRootPart.CFrame.LookVector

                            local v336, v337, v338 = ipairs(v335:GetDescendants())

                            while true do
                                local v339

                                v338, v339 = v336(v337, v338)

                                if v338 == nil then
                                    break
                                end
                                if v339:IsA('ParticleEmitter') then
                                    v339:Emit(v339:GetAttribute('EmitCount'))
                                end
                            end

                            game.Debris:AddItem(v335, 1)
                        end
                    end
                end
            end
        end), 'LifeCreation')
        u76(u2.Humanoid.AnimationPlayed:Connect(function(p340)
            if p340.Animation.AnimationId == 'rbxassetid://10468665991' then
                p340:AdjustWeight(-99999, 0)

                if u2:GetAttribute('Flying') then
                    u60('move1_flight.mp3', 1, _HumanoidRootPart)
                    u60('move1_flight_vl.mp3', 1, _HumanoidRootPart)

                    local v341 = u65(_Animator, 17889080495)

                    v341.Priority = Enum.AnimationPriority.Action4

                    v341:Play(0.2)

                    v341.TimePosition = 1.5

                    v341:AdjustSpeed(2.5)

                    local _BodyVelocity = Instance.new('BodyVelocity')

                    _BodyVelocity.MaxForce = Vector3.new(1, 1, 1)
                    _BodyVelocity.Velocity = _HumanoidRootPart.CFrame.LookVector * 155
                    _BodyVelocity.Parent = _HumanoidRootPart

                    game.TweenService:Create(_BodyVelocity, TweenInfo.new(1.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), {
                        Velocity = Vector3.new(),
                    }):Play()
                    task.delay(0.5, function()
                        u60('flight_impact1.mp3', 1, _HumanoidRootPart)

                        local v343 = u77.VultureCharge:Clone()

                        v343.Parent = _HumanoidRootPart
                        v343.CFrame = _HumanoidRootPart.CFrame * CFrame.new(0, 0, -3) + _HumanoidRootPart.CFrame.LookVector

                        local v344, v345, v346 = ipairs(v343:GetDescendants())

                        while true do
                            local v347

                            v346, v347 = v344(v345, v346)

                            if v346 == nil then
                                break
                            end
                            if v347:IsA('ParticleEmitter') then
                                v347:Emit(v347:GetAttribute('EmitCount'))
                            end
                        end

                        _BodyVelocity:Destroy()
                    end)
                else
                    local v348 = u65(_Animator, 18896127525)

                    v348.Priority = Enum.AnimationPriority.Action4

                    v348:Play(0.1)
                    v348:AdjustSpeed(2)
                    u60('move1.mp3', 2)
                    u60('move1_vl.mp3', 2)

                    local v349 = u77.HamonPunch:Clone()

                    v349.Parent = u2['Right Arm']
                    v349.CFrame = u2['Right Arm'].CFrame

                    game.Debris:AddItem(v349, 3)
                    u6.AttachTo(v349, {
                        Part = u2['Right Arm'],
                        Offset = CFrame.identity,
                    })
                    task.wait(0.5)

                    local v350 = u77.HamonHit:Clone()

                    v350.Parent = _HumanoidRootPart
                    v350.CFrame = _HumanoidRootPart.CFrame

                    game.Debris:AddItem(v350, 2)
                    u6.AttachTo(v350, {
                        Part = _HumanoidRootPart,
                        Offset = CFrame.new(0, 0, 7),
                    })

                    local v351, v352, v353 = ipairs(v350:GetDescendants())

                    while true do
                        local v354

                        v353, v354 = v351(v352, v353)

                        if v353 == nil then
                            break
                        end
                        if v354:IsA('ParticleEmitter') then
                            v354:Emit(v354:GetAttribute('EmitCount'))
                        end
                    end

                    task.wait(0.1)
                    u60('move1_impact.mp3', 2)
                    v348.Stopped:Wait()

                    local v355, v356, v357 = ipairs(v349:GetDescendants())

                    while true do
                        local v358

                        v357, v358 = v355(v356, v357)

                        if v357 == nil then
                            break
                        end
                        if v358:IsA('ParticleEmitter') or v358:IsA('Trail') then
                            v358.Enabled = false
                        end
                    end
                end
            end
        end), 'HamonOverdrive')
        u76(u2.Humanoid.AnimationPlayed:Connect(function(p359)
            if p359.Animation.AnimationId == 'rbxassetid://10466974800' then
                p359:AdjustWeight(-99999, 0)

                if u2:GetAttribute('Flying') then
                    u60('barrage_flight.mp3', 3)
                    u60('barrage_flight_vl.mp3', 1)

                    local v360 = u65(_Animator, 15290930205)

                    v360.Priority = Enum.AnimationPriority.Action4

                    v360:Play(0.1)

                    local v361 = u77.BackdashVFX:Clone()

                    v361.Parent = _HumanoidRootPart
                    v361.CFrame = _HumanoidRootPart.CFrame

                    game.Debris:AddItem(v361, 3)
                    u6.AttachTo(v361, {
                        Part = _HumanoidRootPart,
                        Offset = CFrame.identity * CFrame.new(0, 0, 6),
                    })

                    local v362, v363, v364 = ipairs(v361:GetDescendants())

                    while true do
                        local v365

                        v364, v365 = v362(v363, v364)

                        if v364 == nil then
                            break
                        end
                        if v365:IsA('ParticleEmitter') then
                            v365.Enabled = true
                        end
                    end

                    p359.Stopped:Wait()

                    local v366, v367, v368 = ipairs(v361:GetDescendants())

                    while true do
                        local v369

                        v368, v369 = v366(v367, v368)

                        if v368 == nil then
                            break
                        end
                        if v369:IsA('ParticleEmitter') then
                            v369.Enabled = false
                        end
                    end
                else
                    local v370 = u65(_Animator, 18896229321)

                    v370.Priority = Enum.AnimationPriority.Action4

                    v370:Play(0.1)
                    v370:AdjustSpeed(2)
                    u60('barrage.mp3', 1)

                    local v371 = u77.Barrage:Clone()

                    v371.Parent = _HumanoidRootPart
                    v371.CFrame = _HumanoidRootPart.CFrame

                    game.Debris:AddItem(v371, 3)
                    u6.AttachTo(v371, {
                        Part = _HumanoidRootPart,
                        Offset = CFrame.Angles(math.rad(180), 0, math.rad(180)) * CFrame.new(0, 0, 6),
                    })

                    local v372, v373, v374 = ipairs(v371:GetDescendants())

                    while true do
                        local v375

                        v374, v375 = v372(v373, v374)

                        if v374 == nil then
                            break
                        end
                        if v375:IsA('ParticleEmitter') then
                            v375.Enabled = true
                        end
                    end

                    task.wait(1.3)

                    local v376, v377, v378 = ipairs(v371:GetDescendants())

                    while true do
                        local v379

                        v378, v379 = v376(v377, v378)

                        if v378 == nil then
                            break
                        end
                        if v379:IsA('ParticleEmitter') then
                            v379.Enabled = false
                        end
                    end

                    v370:Stop(0.2)

                    local v380 = u65(_Animator, 15295895753)

                    v380.Priority = Enum.AnimationPriority.Action4

                    v380:Play(0.2)
                    v380:AdjustSpeed(1.4)

                    v380.TimePosition = 1

                    task.wait(0.2)

                    local v381 = u77.BarrageFinisher:Clone()

                    v381.Parent = _HumanoidRootPart
                    v381.CFrame = _HumanoidRootPart.CFrame * CFrame.new(0, -2.5, -6)

                    game.Debris:AddItem(v381, 2)

                    local v382, v383, v384 = ipairs(v381:GetDescendants())

                    while true do
                        local v385

                        v384, v385 = v382(v383, v384)

                        if v384 == nil then
                            break
                        end
                        if v385:IsA('ParticleEmitter') then
                            v385:Emit(v385:GetAttribute('EmitCount'))
                        end
                    end

                    task.wait(0.3)
                end
            end
        end), 'OptimumTempest')
        u76(u2.Humanoid.AnimationPlayed:Connect(function(p386)
            if p386.Animation.AnimationId == 'rbxassetid://10471336737' then
                p386:AdjustWeight(-99999, 0)

                local v387 = u65(_Animator, 134494086123052)

                v387.Priority = Enum.AnimationPriority.Action4

                v387:Play(0.2)

                v387.TimePosition = 2.7

                task.delay(1, v387.Stop, v387, 0.3)
                u60('move3.mp3', 1)
                u60('move3_vl.mp3', 1)
                task.wait(0.2)

                local v388 = u77.SupersonicSlice:Clone()

                v388.Parent = _HumanoidRootPart
                v388.CFrame = _HumanoidRootPart.CFrame * CFrame.new(0, 0, -5)

                game.Debris:AddItem(v388, 2)

                local v389, v390, v391 = ipairs(v388:GetDescendants())

                while true do
                    local v392

                    v391, v392 = v389(v390, v391)

                    if v391 == nil then
                        break
                    end
                    if v392:IsA('ParticleEmitter') then
                        v392:Emit(v392:GetAttribute('EmitCount'))
                    end
                end

                local v393, v394, v395 = ipairs(workspace.Live:GetChildren())

                while true do
                    local v396

                    v395, v396 = v393(v394, v395)

                    if v395 == nil then
                        break
                    end
                    if v396:FindFirstChildOfClass('Humanoid') and v396 ~= u2 then
                        local _HumanoidRootPart4 = v396.HumanoidRootPart

                        if _HumanoidRootPart4 and (u2.Torso.Position - _HumanoidRootPart4.Position).Magnitude <= 8 then
                            u60('move3_hit.mp3', 2, _HumanoidRootPart4)

                            local v398 = u77.Heavy:Clone()

                            v398.Parent = _HumanoidRootPart4
                            v398.CFrame = _HumanoidRootPart4.CFrame + _HumanoidRootPart.CFrame.LookVector

                            local v399, v400, v401 = ipairs(v398:GetDescendants())

                            while true do
                                local v402

                                v401, v402 = v399(v400, v401)

                                if v401 == nil then
                                    break
                                end
                                if v402:IsA('ParticleEmitter') then
                                    v402:Emit(v402:GetAttribute('EmitCount'))
                                end
                            end

                            game.Debris:AddItem(v398, 1)
                        end
                    end
                end
            end
        end), 'SupersonicSlice')
        u76(u2.Humanoid.AnimationPlayed:Connect(function(p403)
            if p403.Animation.AnimationId == 'rbxassetid://12510170988' then
                p403:AdjustWeight(-99999, 0)

                _HumanoidRootPart.Anchored = true

                local v404 = u65(_Animator, 18897119503)

                v404.Priority = Enum.AnimationPriority.Action4

                v404:Play(0.2)
                v404:AdjustSpeed(1.2)

                v404.Looped = false

                u60('move4.mp3', 1)
                u60('move4_vl.mp3', 1)
                task.wait(0.45)
                u60('move4_impact.mp3', 1)

                local v405 = u77.Pillar:Clone()

                v405.Parent = _HumanoidRootPart

                u6.AttachTo(v405, {
                    Part = _HumanoidRootPart,
                    Offset = CFrame.identity * CFrame.new(0, 2.6, 2),
                })
                game.Debris:AddItem(v405, 3)

                local v406, v407, v408 = ipairs(v405:GetDescendants())

                while true do
                    local v409

                    v408, v409 = v406(v407, v408)

                    if v408 == nil then
                        break
                    end
                    if v409:IsA('ParticleEmitter') then
                        v409:Emit(v409:GetAttribute('EmitCount'))
                    end
                end

                task.wait(0.25)

                _HumanoidRootPart.Anchored = false
            end
        end), 'MoltenPillars')
        u76(u2.Humanoid.AnimationPlayed:Connect(function(p410)
            if p410.Animation.AnimationId == 'rbxassetid://12447707844' then
                p410:AdjustWeight(-99999, 0)

                _HumanoidRootPart.Anchored = true
                workspace.CurrentCamera.CameraType = 'Scriptable'

                u60('ult_start.mp3', 8)
                u60('ult_vl.mp3', 8)
                u60('ult.mp3', 2, _HumanoidRootPart, 0, false, 'KarsUltAmbient')

                local v411 = u77.User:Clone()

                v411.Parent = _HumanoidRootPart
                v411.CFrame = _HumanoidRootPart.CFrame

                game.Debris:AddItem(v411, 2)

                local v412, v413, v414 = ipairs(v411:GetDescendants())

                while true do
                    local v415

                    v414, v415 = v412(v413, v414)

                    if v414 == nil then
                        break
                    end
                    if v415:IsA('ParticleEmitter') then
                        v415:Emit(v415:GetAttribute('EmitCount'))
                    end
                end

                local v416 = u77.Shine:Clone()

                v416.Parent = _HumanoidRootPart
                v416.CFrame = _HumanoidRootPart.CFrame

                game.Debris:AddItem(v416, 2)

                local v417, v418, v419 = ipairs(v416:GetDescendants())

                while true do
                    local v420

                    v419, v420 = v417(v418, v419)

                    if v419 == nil then
                        break
                    end
                    if v420:IsA('ParticleEmitter') then
                        v420:Emit(v420:GetAttribute('EmitCount'))
                    end
                end

                local u421 = u65(_Animator, 114451374603244)

                u421.Priority = Enum.AnimationPriority.Action4

                local v422 = u421

                u421.Play(v422, 0.2)

                local v423 = u421

                u421.AdjustSpeed(v423, 1.2)
                task.delay(1, function()
                    u421:AdjustSpeed(0.2)
                    task.wait(0.2)
                    u421:Stop(0.5)
                end)

                local v424 = u77.AwkAura:Clone()

                v424.Parent = workspace

                local v425, v426, v427 = ipairs(v424:GetChildren())

                while true do
                    local v428

                    v427, v428 = v425(v426, v427)

                    if v427 == nil then
                        break
                    end
                    if v428:IsA('BasePart') then
                        local v429 = u2:FindFirstChild(v428.Name)

                        if v429 and v429:IsA('BasePart') then
                            local _Weld = Instance.new('Weld')

                            _Weld.Name = 'UltWeld_' .. v428.Name
                            _Weld.Part0 = v428
                            _Weld.Part1 = v429
                            _Weld.C0 = CFrame.new()
                            _Weld.C1 = CFrame.new()
                            _Weld.Parent = v428
                        end
                    end
                end

                p410.Stopped:Wait()
                u2.Communicate:FireServer(unpack({
                    {
                        Tool = _LocalPlayer.Backpack['Death Counter'],
                        Goal = 'Console Move',
                    },
                }))

                workspace.CurrentCamera.CameraType = 'Custom'
                _HumanoidRootPart.Anchored = false

                task.wait(0.5)

                local v431, v432, v433 = pairs(_LocalPlayer.Backpack:GetChildren())

                while true do
                    local v434

                    v433, v434 = v431(v432, v433)

                    if v433 == nil then
                        break
                    end

                    u25(v434)
                end

                task.wait(13)

                local _KarsUltAmbient2 = workspace:FindFirstChild('KarsUltAmbient')

                game.TweenService:Create(_KarsUltAmbient2, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Volume = 0}):Play()
                task.wait(1)

                if _KarsUltAmbient2 and _KarsUltAmbient2:IsA('Sound') then
                    _KarsUltAmbient2:Destroy()
                end

                v424:Destroy()
            end
        end), 'LightDancer')
        task.spawn(function()
            local _Cooldown = _LocalPlayer.PlayerGui.Hotbar.Backpack.LocalScript.Cooldown
            local _Base2 = _LocalPlayer.PlayerGui.Hotbar.Backpack.Hotbar['5'].Base
            local __5 = _LocalPlayer.PlayerGui.Hotbar.Backpack.Hotbar['5']
            local _TweenService3 = game:GetService('TweenService')
            local _UserInputService = game:GetService('UserInputService')
            local _RunService = game:GetService('RunService')
            local _CollectionService = game:GetService('CollectionService')

            __5.Visible = true
            _Base2.Reuse.Visible = false
            _Base2.ToolName.Text = 'Flight'

            if not _LocalPlayer:WaitForChild('Backpack'):FindFirstChild('Flight') then
                _LocalPlayer.Character:FindFirstChild('Flight')
            end

            local u443 = false
            local u444 = nil
            local u445 = nil
            local u446 = nil
            local u447 = {}
            local u448 = nil

            local function u455()
                if _HumanoidRootPart then
                    local v449 = _HumanoidRootPart
                    local v450, v451, v452 = ipairs(v449:GetDescendants())

                    while true do
                        local u453

                        v452, u453 = v450(v451, v452)

                        if v452 == nil then
                            break
                        end
                        if u453:IsA('Sound') and u453.Name == 'FlyingAmbient' then
                            pcall(function()
                                u453:Destroy()
                            end)
                        end
                    end
                end

                local _FlyingAmbient2 = workspace:FindFirstChild('FlyingAmbient')

                if _FlyingAmbient2 and _FlyingAmbient2:IsA('Sound') then
                    pcall(function()
                        _FlyingAmbient2:Destroy()
                    end)
                end
            end
            local function u460()
                workspace:SetAttribute('NoAwakening', false)
                u60('flight_remove.mp3', 1)
                u60('flight_remove_vl.mp3', 1)

                if u443 then
                    u443 = false

                    if u2 and u2.Parent then
                        u2:SetAttribute('Flying', false)
                    end
                    if u444 and u444.Connected then
                        u444:Disconnect()
                    end

                    u444 = nil

                    local v456, v457, v458 = pairs(u447)

                    while true do
                        local u459

                        v458, u459 = v456(v457, v458)

                        if v458 == nil then
                            break
                        end

                        pcall(function()
                            if u459 and u459.IsPlaying then
                                u459:Stop()
                            end
                        end)
                    end

                    u447 = {}

                    if u448 then
                        pcall(function()
                            if u448.IsPlaying then
                                u448:Stop()
                            end
                        end)

                        u448 = nil
                    end
                    if u445 then
                        pcall(function()
                            u445:Destroy()
                        end)

                        u445 = nil
                    end
                    if u446 and u446.Parent then
                        pcall(function()
                            u446:Destroy()
                        end)

                        u446 = nil
                    end

                    u455()
                    pcall(function()
                        if _HumanoidRootPart and _HumanoidRootPart:IsA('BasePart') then
                            _HumanoidRootPart.Anchored = false
                        end
                    end)
                end
            end
            local function u494()
                if not u443 then
                    u443 = true

                    if u2 and u2.Parent then
                        u2:SetAttribute('Flying', true)
                    end

                    local v461 = u7.new()

                    u445 = v461

                    local v462 = u77.Wings:Clone()

                    v462.Parent = u2

                    v462:SetAttribute('EmoteProperty', true)
                    _CollectionService:AddTag(v462, 'emoteendstuff' .. _LocalPlayer.Name)

                    u446 = v462

                    local _Animator2 = v462.AnimationController.Animator
                    local _m6d = v462.m6d

                    _m6d:SetAttribute('EmoteProperty', true)
                    _CollectionService:AddTag(_m6d, 'emoteendstuff' .. _LocalPlayer.Name)

                    _m6d.Part1 = v462['Cube.007']
                    _m6d.Part0 = u2:FindFirstChild('Torso') or (u2:FindFirstChild('UpperTorso') or _HumanoidRootPart)
                    _m6d.Parent = _m6d.Part0
                    _m6d.C0 = CFrame.new(0, 0.8, 0.85)

                    local v465 = u65(_Animator2, 136571320124330)

                    v465.Priority = Enum.AnimationPriority.Action4
                    v465.Looped = true

                    v465:Play(0)
                    v465:AdjustSpeed(0.7)

                    u448 = v465

                    workspace:SetAttribute('NoAwakening', true)
                    u60('flight_startup.mp3', 1)
                    u60('flight_vl.mp3', 1)
                    u60('flight_ambient.mp3', 1, _HumanoidRootPart, 0, true, 'FlyingAmbient')

                    local v466 = _LocalPlayer
                    local u467 = require(v466:WaitForChild('PlayerScripts').PlayerModule):GetControls()

                    v461:AttachToInstance(u2)

                    local u468 = v461:Clone(u77.Gyros.Position)

                    u468.Attachment0 = _HumanoidRootPart.RootAttachment
                    u468.Position = _HumanoidRootPart.Position
                    u468.Parent = _HumanoidRootPart.RootAttachment
                    u468.RigidityEnabled = true
                    u468.Enabled = true

                    local u469 = v461:Clone(u77.Gyros.Rotation)

                    u469.Attachment0 = _HumanoidRootPart.RootAttachment
                    u469.Parent = _HumanoidRootPart.RootAttachment

                    local v470, v471, v472 = pairs({
                        ['136571320124330'] = 'Idle',
                        ['17124067635'] = 'Backwards',
                        ['17124105294'] = 'Left',
                        ['17124112547'] = 'Right',
                        ['17124063826'] = 'Forward',
                    })
                    local u473 = {}

                    while true do
                        local v474

                        v472, v474 = v470(v471, v472)

                        if v472 == nil then
                            break
                        end

                        local _Animation2 = Instance.new('Animation')

                        _Animation2.AnimationId = 'rbxassetid://' .. v472

                        local v476 = _Animator:LoadAnimation(_Animation2)

                        v476.Priority = Enum.AnimationPriority.Action3
                        v476.Looped = true

                        v476:Play(0)
                        v476:AdjustWeight(0.00001)

                        u473[v474] = v476
                    end

                    u447 = u473

                    local v477, v478, v479 = pairs(u473)

                    while true do
                        local u480

                        v479, u480 = v477(v478, v479)

                        if v479 == nil then
                            break
                        end
                        if u480 then
                            u480.Stopped:Connect(function()
                                if u443 and (u2 and u2.Parent) then
                                    pcall(function()
                                        u480:Play(0)
                                        u480:AdjustWeight(1)
                                    end)
                                end
                            end)
                        end
                    end

                    if u448 then
                        u448.Stopped:Connect(function()
                            if u443 and (u2 and u2.Parent) then
                                pcall(function()
                                    u448:Play(0)
                                    u448:AdjustWeight(1)
                                end)
                            end
                        end)
                    end

                    local u481 = 3

                    u444 = _RunService.Heartbeat:Connect(function(p482)
                        if u443 then
                            if _HumanoidRootPart and _HumanoidRootPart.Parent then
                                local _CurrentCamera = workspace.CurrentCamera
                                local v484 = u467:GetMoveVector()
                                local _LookVector = _CurrentCamera.CFrame.LookVector
                                local _RightVector = _CurrentCamera.CFrame.RightVector
                                local _zero = Vector3.zero
                                local v488, v489, v490 = pairs({
                                    Forward = {
                                        Type = 'Z',
                                        Value = -1,
                                        Vec = _LookVector,
                                    },
                                    Backwards = {
                                        Type = 'Z',
                                        Value = 1,
                                        Vec = -_LookVector,
                                    },
                                    Left = {
                                        Type = 'X',
                                        Value = -1,
                                        Vec = -_RightVector,
                                    },
                                    Right = {
                                        Type = 'X',
                                        Value = 1,
                                        Vec = _RightVector,
                                    },
                                })
                                local v491 = false

                                while true do
                                    local v492

                                    v490, v492 = v488(v489, v490)

                                    if v490 == nil then
                                        break
                                    end

                                    local v493 = u473[v490]

                                    if v484[v492.Type] ~= v492.Value then
                                        if v493 then
                                            v493:AdjustWeight(0.00001)
                                        end
                                    else
                                        if v493 then
                                            v493:AdjustWeight(1)
                                        end

                                        _zero = _zero + v492.Vec
                                        v491 = true
                                    end
                                end

                                if v491 then
                                    if u473.Idle then
                                        u473.Idle:AdjustWeight(0.00001)
                                    end
                                elseif u473.Idle then
                                    u473.Idle:AdjustWeight(1)
                                end
                                if _zero.Magnitude > 0 then
                                    _zero = _zero.Unit
                                end

                                u468.Position = _HumanoidRootPart.Position + _zero * u481 * p482 * 60
                                u469.CFrame = CFrame.new(_HumanoidRootPart.Position, _HumanoidRootPart.Position + _LookVector)
                            end
                        else
                            return
                        end
                    end)
                end
            end
            local function u496()
                if not _Base2:FindFirstChild('Cooldown') then
                    local v495 = _Cooldown:Clone()

                    v495.Parent = _Base2

                    _TweenService3:Create(v495, TweenInfo.new(getgenv().Cooldown6 or 5, Enum.EasingStyle.Linear), {
                        Size = UDim2.new(1, 0, 0, 0),
                    }):Play()
                    task.wait(getgenv().Cooldown6 or 5)
                    v495:Destroy()
                end
            end

            u76(_UserInputService.InputBegan:Connect(function(p497, p498)
                if not p498 then
                    if p497.KeyCode == Enum.KeyCode.Five and not _Base2:FindFirstChild('Cooldown') then
                        if u443 then
                            u460()
                        else
                            u494()
                        end

                        u496()
                    end
                end
            end), 'FlightToggle')
            u76(_Base2.MouseButton1Click:Connect(function()
                if not _Base2:FindFirstChild('Cooldown') then
                    if u443 then
                        u460()
                    else
                        u494()
                    end

                    u496()
                end
            end), 'FlightButton')
        end)

        return
    end
end
