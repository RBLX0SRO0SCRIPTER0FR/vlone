
if game:GetService('SoundService'):FindFirstChild('Red') then
    print('Red sound already exists')
else
    writefile('Red.mp3', game:HttpGet('https://github.com/Onihub-sigma/Sounds-For-Gojo-Hopefully-/raw/refs/heads/main/Gojo%20Red%20SFX.mp3'))

    local _Sound = Instance.new('Sound', game:GetService('SoundService'))

    _Sound.Name = 'Red'
    _Sound.SoundId = getcustomasset('Red.mp3')
    _Sound.Volume = 1
    _Sound.Looped = false
    _Sound.Parent = game:GetService('SoundService')

    print('Red sound imported successfully')
end
if game:GetService('SoundService'):FindFirstChild('Spawn') then
    print('Spawn sound already exists')
else
    writefile('Spawn.mp3', game:HttpGet('https://github.com/Onihub-sigma/Sounds-For-Gojo-Hopefully-/raw/refs/heads/main/Gojo%20Spawn.mp3'))

    local _Sound2 = Instance.new('Sound', game:GetService('SoundService'))

    _Sound2.Name = 'Spawn'
    _Sound2.SoundId = getcustomasset('Spawn.mp3')
    _Sound2.Volume = 1
    _Sound2.Looped = false
    _Sound2.Parent = game:GetService('SoundService')

    print('Spawn sound imported successfully')
end
if game:GetService('SoundService'):FindFirstChild('Ult') then
    print('Ult sound already exists')
else
    writefile('Ult.mp3', game:HttpGet('https://github.com/Onihub-sigma/Sounds-For-Gojo-Hopefully-/raw/refs/heads/main/Gojos%20Ult.mp3'))

    local _Sound3 = Instance.new('Sound', game:GetService('SoundService'))

    _Sound3.Name = 'Ult'
    _Sound3.SoundId = getcustomasset('Ult.mp3')
    _Sound3.Volume = 1
    _Sound3.Looped = false
    _Sound3.Parent = game:GetService('SoundService')

    print('Ult sound imported successfully')
end
if game:GetService('SoundService'):FindFirstChild('Black Flash') then
    print('Black Flash sound already exists')
else
    writefile('Black Flash.mp3', game:HttpGet('https://github.com/Onihub-sigma/Sounds-For-Gojo-Hopefully-/raw/refs/heads/main/Serious%20Black%20Flash.mp3'))

    local _Sound4 = Instance.new('Sound', game:GetService('SoundService'))

    _Sound4.Name = 'Black Flash'
    _Sound4.SoundId = getcustomasset('Black Flash.mp3')
    _Sound4.Volume = 1
    _Sound4.Looped = false
    _Sound4.Parent = game:GetService('SoundService')

    print('Black Flash sound imported successfully')
end

local _LocalPlayer = game.Players.LocalPlayer
local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')

_ScreenGui.Parent = _LocalPlayer:WaitForChild('PlayerGui')
_ScreenGui.IgnoreGuiInset = true
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_Frame.Size = UDim2.new(1, 0, 1, 0)
_Frame.Position = UDim2.new(0, 0, 0, 0)
_Frame.BackgroundTransparency = 1

(function()
    local function v9()
        for v8 = 0, 1, 0.01 do
            _Frame.BackgroundTransparency = v8

            task.wait(0.01)
        end
    end

    (function()
        for v10 = 1, 0, -0.1 do
            _Frame.BackgroundTransparency = v10

            task.wait(0.01)
        end
    end)()
    task.delay(1.3, v9)
    task.delay(6, function()
        _ScreenGui:Destroy()
    end)
end)()
task.wait(1)

local _Spawn = game:GetService('SoundService'):WaitForChild('Spawn');

(function(p12, p13, p14, p15)
    if _Spawn then
        _Spawn.TimePosition = p12 or 0
        _Spawn.Volume = p13 or 10

        _Spawn:Play()
        task.delay(p14, function()
            local v16 = _Spawn.Volume / (p15 * 60)

            for _ = 1, p15 * 60 do
                if _Spawn.Volume <= 0 then
                    _Spawn:Stop()

                    break
                end

                _Spawn.Volume = _Spawn.Volume - v16

                task.wait(0.016666666666666666)
            end
        end)
    else
        warn('Sound not found!')
    end
end)(0, 3, 3, 3)

local _LocalPlayer2 = game.Players.LocalPlayer
local v18 = _LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()
local _CurrentCamera = game.Workspace.CurrentCamera
local _HumanoidRootPart = v18:WaitForChild('HumanoidRootPart')

v18:WaitForChild('Humanoid')

_CurrentCamera.CameraType = Enum.CameraType.Scriptable

local _TweenService = game:GetService('TweenService')
local u22 = nil
local u23 = nil
local _BodyVelocity = Instance.new('BodyVelocity')

_BodyVelocity.MaxForce = Vector3.new(100000, 100000, 100000)
_BodyVelocity.Velocity = Vector3.new(0, 0, 0);

(function()
    local v25 = CFrame.new(_HumanoidRootPart.Position + Vector3.new(10, 15, 5), _HumanoidRootPart.Position)
    local v26 = CFrame.new(_HumanoidRootPart.Position + Vector3.new(-5, 2, 5), _HumanoidRootPart.Position)

    _CurrentCamera.CFrame = v25
    u22 = _TweenService:Create(_CurrentCamera, TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, true), {CFrame = v26})

    u22:Play()

    local v27 = Vector3.new(0, math.rad(135), 0)

    _HumanoidRootPart.CFrame = CFrame.new(_HumanoidRootPart.Position) * CFrame.Angles(v27.X, v27.Y, v27.Z)
    _BodyVelocity.Parent = _HumanoidRootPart
end)()
task.delay(3, function()
    if u22 then
        u22:Cancel()

        u23 = _CurrentCamera.CFrame
    end

    _CurrentCamera.CameraType = Enum.CameraType.Custom
    _CurrentCamera.CFrame = u23
    _BodyVelocity.Parent = nil
end)

local u28 = '16136144568'
local u29 = 6
local u30 = 0.45

local function u37(p31, p32, p33)
    local _Animation = Instance.new('Animation')

    _Animation.AnimationId = 'rbxassetid://' .. u28

    local _Humanoid = p31:FindFirstChildOfClass('Humanoid')

    if _Humanoid then
        local u36 = _Humanoid:LoadAnimation(_Animation)

        u36:Play()
        u36:AdjustSpeed(p32 or 1)
        task.delay(p33 or u29, function()
            u36:Stop()
        end)
    else
        warn('Humanoid not found in character.')
    end
end
local function v39(p38)
    u37(p38, u30, u29)
end

if _LocalPlayer2.Character then
    v39(_LocalPlayer2.Character)
else
    _LocalPlayer2.CharacterAdded:Connect(v39)
end

game:GetService('Players').LocalPlayer.PlayerGui.ScreenGui.MagicHealth.Health.Bar.Bar.ImageColor3 = Color3.fromRGB(0, 255, 255)
game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('1').Base.ToolName.Text = 'Crushing Red'
game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('2').Base.ToolName.Text = 'Endless Combo'
game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('3').Base.ToolName.Text = 'Flashy Kick'
game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('4').Base.ToolName.Text = 'Skull Breaker'

local _PlayerGui = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')

local function v44()
    local _ScreenGui2 = _PlayerGui:FindFirstChild('ScreenGui')

    if _ScreenGui2 then
        local _MagicHealth = _ScreenGui2:FindFirstChild('MagicHealth')
        local v43 = _MagicHealth and _MagicHealth:FindFirstChild('TextLabel')

        if v43 then
            v43.Text = 'Lets Get A Little Rough!'
        end
    end
end

_PlayerGui.DescendantAdded:Connect(v44)
v44()

local u45 = '10468665991'
local u46 = '13073745835'
local u47 = ''
local u48 = 2
local u49 = 0
local u50 = 0.85
local u51 = 1.7
local u52 = 0
local u53 = 0
local _LocalPlayer3 = game.Players.LocalPlayer
local _UserInputService = game:GetService('UserInputService')
local u56 = _LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait()

local function u66()
    local _HumanoidRootPart2 = u56:WaitForChild('HumanoidRootPart')
    local _huge = math.huge
    local v59, v60, v61 = ipairs(workspace:GetDescendants())
    local v62 = nil

    while true do
        local v63

        v61, v63 = v59(v60, v61)

        if v61 == nil then
            break
        end
        if v63:IsA('Humanoid') and v63.Parent ~= u56 then
            local _HumanoidRootPart3 = v63.Parent:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart3 then
                local _Magnitude = (_HumanoidRootPart2.Position - _HumanoidRootPart3.Position).Magnitude

                if _Magnitude < _huge then
                    v62 = v63
                    _huge = _Magnitude
                end
            end
        end
    end

    return v62
end
local function u73(p67)
    local _HumanoidRootPart4 = u56:WaitForChild('HumanoidRootPart')
    local v69 = tick()
    local _BodyVelocity2 = Instance.new('BodyVelocity')

    _BodyVelocity2.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    _BodyVelocity2.Velocity = Vector3.zero
    _BodyVelocity2.Parent = _HumanoidRootPart4

    while tick() - v69 < 1 do
        local v71 = p67 and p67.Parent:FindFirstChild('HumanoidRootPart')

        if v71 then
            local v72 = v71.Position + Vector3.new(0, 5, 0)

            _HumanoidRootPart4.CFrame = CFrame.new(v72) * CFrame.Angles(math.rad(-90), 0, 0)
        end

        task.wait(0)
    end

    task.wait(0.25)
    _BodyVelocity2:Destroy()
end
local function u96(p74, p75, p76, p77, p78, p79)
    local _Humanoid2 = p74:FindFirstChildOfClass('Humanoid')

    if _Humanoid2 then
        local function v87(p81, p82, p83)
            local _Animation2 = Instance.new('Animation')

            _Animation2.AnimationId = 'rbxassetid://' .. p81

            local _Animator = _Humanoid2:FindFirstChildOfClass('Animator')

            if not _Animator then
                return nil
            end

            local v86 = _Animator:LoadAnimation(_Animation2)

            v86:Play()
            v86:AdjustSpeed(p83 or 1)

            if p82 and 0 < p82 then
                v86.TimePosition = p82
            end

            return v86
        end

        local v88 = v87(u46, p79, p75)
        local _Red = game:GetService('SoundService'):WaitForChild('Red');

        (function(p90, p91, p92, p93)
            if _Red then
                _Red.TimePosition = p90 or 0
                _Red.Volume = p91 or 10

                _Red:Play()
                task.delay(p92, function()
                    local v94 = _Red.Volume / (p93 * 60)

                    for _ = 1, p93 * 60 do
                        if _Red.Volume <= 0 then
                            _Red:Stop()

                            break
                        end

                        _Red.Volume = _Red.Volume - v94

                        task.wait(0.016666666666666666)
                    end
                end)
            else
                warn('Sound not found!')
            end
        end)(0, 3, 3, 3)

        if v88 then
            task.wait(p77)
            v88:Stop()

            local v95 = v87(u47, p79, p76)

            if v95 then
                task.wait(p78)
                v95:Stop()
            end
        end
    end
end
local function u104(p97)
    if p97 and (p97.Animation and p97.Animation.AnimationId == 'rbxassetid://' .. u45) then
        p97:Stop()

        local _Character = _LocalPlayer3.Character

        if _Character then
            local u99 = u66();

            (function()
                local u100 = tick()
                local u101 = nil

                u101 = _UserInputService.InputBegan:Connect(function(p102, p103)
                    if not p103 then
                        if p102.KeyCode == Enum.KeyCode.R and tick() - u100 <= 2 then
                            u73(u99)
                            u101:Disconnect()
                        end
                    end
                end)
            end)()
            task.wait(u52)
            u96(_Character, u50, u51, u48, u49, u53)
        end
    end
end
local function v107(p105)
    local _Humanoid3 = p105:FindFirstChildOfClass('Humanoid')

    if _Humanoid3 then
        _Humanoid3.AnimationPlayed:Connect(u104)
    end
end

if _LocalPlayer3.Character then
    v107(_LocalPlayer3.Character)
end

_LocalPlayer3.CharacterAdded:Connect(v107)

local u108 = '10466974800'
local u109 = '13560306510'
local u110 = ''
local u111 = 1.8
local u112 = 0
local u113 = 2.75
local u114 = 0
local u115 = 0
local u116 = 0
local u117 = 0
local _LocalPlayer4 = game.Players.LocalPlayer
local _ = game:GetService('TextChatService')
local _ = game:GetService('ReplicatedStorage')

local function u135(p119, p120, p121, p122, p123, p124)
    local _Humanoid4 = p119:FindFirstChildOfClass('Humanoid')

    if _Humanoid4 then
        local function v132(p126, p127, p128)
            local _Animation3 = Instance.new('Animation')

            _Animation3.AnimationId = 'rbxassetid://' .. p126

            local _Animator2 = _Humanoid4:FindFirstChildOfClass('Animator')

            if not _Animator2 then
                return nil
            end

            local v131 = _Animator2:LoadAnimation(_Animation3)

            v131:Play()
            v131:AdjustSpeed(p128 or 1)

            if p127 and 0 < p127 then
                v131.TimePosition = p127
            end

            return v131
        end

        local v133 = v132(u109, p124, p120)

        if v133 then
            task.wait(p122)
            v133:Stop()

            local v134 = v132(u110, p124, p121)

            if v134 then
                task.wait(p123)
                v134:Stop()
            end
        end
    end
end
local function u139(p136)
    local _Character2 = _LocalPlayer4.Character
    local v138 = _Character2 and _Character2:FindFirstChild('HumanoidRootPart')

    if v138 then
        v138.Anchored = p136
    end
end
local function u142(p140)
    if p140 and (p140.Animation and p140.Animation.AnimationId == 'rbxassetid://' .. u108) then
        p140:Stop()

        local _Character3 = _LocalPlayer4.Character

        if _Character3 then
            u139(true)
            task.delay(u115, function()
                u139(false)
            end)
            task.wait(u116)
            u135(_Character3, u113, u114, u111, u112, u117)
        end
    end
end
local function v145(p143)
    local _Humanoid5 = p143:FindFirstChildOfClass('Humanoid')

    if _Humanoid5 then
        _Humanoid5.AnimationPlayed:Connect(u142)
    end
end

if _LocalPlayer4.Character then
    v145(_LocalPlayer4.Character)
end

_LocalPlayer4.CharacterAdded:Connect(v145)

local u146 = '10471336737'
local u147 = '18181348446'
local u148 = ''
local u149 = 2
local u150 = 0
local u151 = 1.1
local u152 = 0
local u153 = 0
local u154 = 0
local u155 = 0
local _LocalPlayer5 = game.Players.LocalPlayer
local _ = game:GetService('TextChatService')
local _ = game:GetService('ReplicatedStorage')

local function u203(p157, p158, p159, p160, p161, p162)
    local _Humanoid6 = p157:FindFirstChildOfClass('Humanoid')

    if _Humanoid6 then
        local function v170(p164, p165, p166)
            local _Animation4 = Instance.new('Animation')

            _Animation4.AnimationId = 'rbxassetid://' .. p164

            local _Animator3 = _Humanoid6:FindFirstChildOfClass('Animator')

            if not _Animator3 then
                return nil
            end

            local v169 = _Animator3:LoadAnimation(_Animation4)

            v169:Play()
            v169:AdjustSpeed(p166 or 1)

            if p165 and 0 < p165 then
                v169.TimePosition = p165
            end

            return v169
        end

        local v171 = v170(u147, p162, p158)

        if v171 then
            task.wait(0.35)

            local v172 = game.ReplicatedStorage.Resources.KJEffects.DropkickExtra.firstHit.Attachment:Clone()

            if math.random() < 1 then
                v172.Parent = game.Players.LocalPlayer.Character.Hitbox_LeftLeg

                local _SoundService = game:GetService('SoundService')
                local _Sound5 = Instance.new('Sound', _SoundService)

                _Sound5.SoundId = 'rbxassetid://18443813318'
                _Sound5.Volume = 1

                _Sound5:Play()

                local _SoundService2 = game:GetService('SoundService')
                local _Sound6 = Instance.new('Sound', _SoundService2)

                _Sound6.SoundId = 'rbxassetid://6339560679'
                _Sound6.Volume = 1

                _Sound6:Play()

                local v177, v178, v179 = ipairs(v172:GetChildren())

                while true do
                    local v180, v181 = v177(v178, v179)

                    if v180 == nil then
                        break
                    end

                    v179 = v180

                    if v181:IsA('ParticleEmitter') then
                        v181:Emit(1)
                    end
                end

                local _LocalPlayer6 = game.Players.LocalPlayer
                local u183 = _LocalPlayer6.Character or _LocalPlayer6.CharacterAdded:Wait()
                local v184 = u183
                local u185 = u183.WaitForChild(v184, 'HumanoidRootPart')

                local function v188(p186)
                    if p186 then
                        local v187 = p186.Position - p186.CFrame.LookVector * 5

                        u185.CFrame = CFrame.new(v187, p186.Position)
                    else
                        print('No humanoids found nearby.')
                    end
                end

                local v198 = (function(p189)
                    local v190, v191, v192 = ipairs(workspace:GetDescendants())
                    local v193 = p189 or 50
                    local v194 = nil

                    while true do
                        local v195

                        v192, v195 = v190(v191, v192)

                        if v192 == nil then
                            break
                        end
                        if v195:IsA('Humanoid') and v195.Parent ~= u183 then
                            local _HumanoidRootPart5 = v195.Parent:FindFirstChild('HumanoidRootPart')

                            if _HumanoidRootPart5 then
                                local _Magnitude2 = (u185.Position - _HumanoidRootPart5.Position).Magnitude

                                if _Magnitude2 < v193 then
                                    v194 = _HumanoidRootPart5
                                    v193 = _Magnitude2
                                end
                            end
                        end
                    end

                    return v194
                end)(50)
                local v199 = tick()

                task.wait(0.5)

                local v200 = 1.4
                local v201 = 0

                while tick() - v199 < v200 do
                    v188(v198)
                    task.wait(v201)
                end
            end

            task.wait(p160)
            v171:Stop()

            local v202 = v170(u148, p162, p159)

            if v202 then
                task.wait(p161)
                v202:Stop()
            end
        end
    end
end
local function u207(p204)
    local _Character4 = _LocalPlayer5.Character
    local v206 = _Character4 and _Character4:FindFirstChild('HumanoidRootPart')

    if v206 then
        v206.Anchored = p204
    end
end
local function u210(p208)
    if p208 and (p208.Animation and p208.Animation.AnimationId == 'rbxassetid://' .. u146) then
        p208:Stop()

        local _Character5 = _LocalPlayer5.Character

        if _Character5 then
            u207(true)
            task.delay(u153, function()
                u207(false)
            end)
            task.wait(u154)
            u203(_Character5, u151, u152, u149, u150, u155)
        end
    end
end
local function v213(p211)
    local _Humanoid7 = p211:FindFirstChildOfClass('Humanoid')

    if _Humanoid7 then
        _Humanoid7.AnimationPlayed:Connect(u210)
    end
end

if _LocalPlayer5.Character then
    v213(_LocalPlayer5.Character)
end

_LocalPlayer5.CharacterAdded:Connect(v213)

local u214 = '12510170988'
local u215 = '18179181663'
local u216 = ''
local u217 = 3
local u218 = 0
local u219 = 0.95
local u220 = 0
local u221 = 1
local u222 = 0
local u223 = 0
local _LocalPlayer7 = game.Players.LocalPlayer
local _ = game:GetService('TextChatService')
local _ = game:GetService('ReplicatedStorage')

local function u241(p225, p226, p227, p228, p229, p230)
    local _Humanoid8 = p225:FindFirstChildOfClass('Humanoid')

    if _Humanoid8 then
        local function v238(p232, p233, p234)
            local _Animation5 = Instance.new('Animation')

            _Animation5.AnimationId = 'rbxassetid://' .. p232

            local _Animator4 = _Humanoid8:FindFirstChildOfClass('Animator')

            if not _Animator4 then
                return nil
            end

            local v237 = _Animator4:LoadAnimation(_Animation5)

            v237:Play()
            v237:AdjustSpeed(p234 or 1)

            if p233 and 0 < p233 then
                v237.TimePosition = p233
            end

            return v237
        end

        local v239 = v238(u215, p230, p226)

        if v239 then
            task.wait(p228)
            v239:Stop()

            local v240 = v238(u216, p230, p227)

            if v240 then
                task.wait(p229)
                v240:Stop()
            end
        end
    end
end
local function u246(p242)
    local _Character6 = _LocalPlayer7.Character
    local v244 = _Character6 and _Character6:FindFirstChild('HumanoidRootPart')

    if v244 then
        local _BodyVelocity3 = Instance.new('BodyVelocity')

        _BodyVelocity3.MaxForce = Vector3.new(400000, 400000, 400000)
        _BodyVelocity3.Velocity = Vector3.zero
        _BodyVelocity3.Parent = v244

        task.delay(p242, function()
            if _BodyVelocity3.Parent then
                _BodyVelocity3:Destroy()
            end
        end)
    end
end
local function u249(p247)
    if p247 and (p247.Animation and p247.Animation.AnimationId == 'rbxassetid://' .. u214) then
        p247:Stop()

        local _Character7 = _LocalPlayer7.Character

        if _Character7 then
            u246(u221)
            task.wait(u222)
            u241(_Character7, u219, u220, u217, u218, u223)
        end
    end
end
local function v252(p250)
    local _Humanoid9 = p250:FindFirstChildOfClass('Humanoid')

    if _Humanoid9 then
        _Humanoid9.AnimationPlayed:Connect(u249)
    end
end

if _LocalPlayer7.Character then
    v252(_LocalPlayer7.Character)
end

_LocalPlayer7.CharacterAdded:Connect(v252)

local u253 = '12447707844'
local u254 = '18897551628'
local u255 = ''
local u256 = 5
local u257 = 0
local u258 = 0.35
local u259 = 0
local u260 = 2
local u261 = 0
local u262 = 0
local _LocalPlayer8 = game.Players.LocalPlayer
local _ = game:GetService('TextChatService')
local _ = game:GetService('ReplicatedStorage')

local function u351(p264, p265, p266, p267, p268, p269)
    local _Humanoid10 = p264:FindFirstChildOfClass('Humanoid')

    if _Humanoid10 then
        local v277 = (function(p271, p272, p273)
            local _Animation6 = Instance.new('Animation')

            _Animation6.AnimationId = 'rbxassetid://' .. p271

            local _Animator5 = _Humanoid10:FindFirstChildOfClass('Animator')

            if not _Animator5 then
                return nil
            end

            local v276 = _Animator5:LoadAnimation(_Animation6)

            v276:Play()
            v276:AdjustSpeed(p273 or 1)

            if p272 and 0 < p272 then
                v276.TimePosition = p272
            end

            return v276
        end)(u254, p269, p265)
        local _Ult = game:GetService('SoundService'):WaitForChild('Ult');

        (function(p279, p280, p281, p282)
            if _Ult then
                _Ult.TimePosition = p279 or 0
                _Ult.Volume = p280 or 10

                _Ult:Play()
                task.delay(p281, function()
                    local v283 = _Ult.Volume / (p282 * 60)

                    for _ = 1, p282 * 60 do
                        if _Ult.Volume <= 0 then
                            _Ult:Stop()

                            break
                        end

                        _Ult.Volume = _Ult.Volume - v283

                        task.wait(0.016666666666666666)
                    end
                end)
            else
                warn('Sound not found!')
            end
        end)(0, 5, 18, 3)
        task.wait(2)

        local _Part = Instance.new('Part')

        _Part.Size = Vector3.new(4, 4, 4)
        _Part.Anchored = true
        _Part.Transparency = 1
        _Part.CFrame = CFrame.new(186.690247, 792.828674, 140.851807, 0.941763043, -3.67054014e-8, 0.336277246, 3.37792407e-8, 1, 1.45515582e-8, -0.336277246, -2.34492914e-9, 0.941763043)
        _Part.Parent = game.Workspace

        task.delay(15, function()
            if _Part and _Part.Parent then
                _Part:Destroy()
            end
        end)

        local _LocalPlayer9 = game.Players.LocalPlayer
        local _ScreenGui3 = Instance.new('ScreenGui')
        local _Frame2 = Instance.new('Frame')

        _ScreenGui3.Parent = _LocalPlayer9:WaitForChild('PlayerGui')
        _ScreenGui3.IgnoreGuiInset = true
        _Frame2.Parent = _ScreenGui3
        _Frame2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        _Frame2.Size = UDim2.new(1, 0, 1, 0)
        _Frame2.Position = UDim2.new(0, 0, 0, 0)
        _Frame2.BackgroundTransparency = 1

        (function()
            local function v289()
                for v288 = 0, 1, 0.01 do
                    _Frame2.BackgroundTransparency = v288

                    task.wait(0.01)
                end
            end

            (function()
                for v290 = 1, 0, -0.1 do
                    _Frame2.BackgroundTransparency = v290

                    task.wait(0.01)
                end
            end)()
            task.delay(1.3, v289)
            task.delay(6, function()
                _ScreenGui3:Destroy()
            end)
        end)()
        task.wait(1)

        game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('1').Base.ToolName.Text = '?'
        game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('2').Base.ToolName.Text = '?'
        game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('3').Base.ToolName.Text = 'Black Flash'
        game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('4').Base.ToolName.Text = '?'

        local _PlayerGui2 = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')

        local function v295()
            local _ScreenGui4 = _PlayerGui2:FindFirstChild('ScreenGui')

            if _ScreenGui4 then
                local _MagicHealth2 = _ScreenGui4:FindFirstChild('MagicHealth')
                local v294 = _MagicHealth2 and _MagicHealth2:FindFirstChild('TextLabel')

                if v294 then
                    v294.Text = 'Lets Get A Little Rough!'
                end
            end
        end

        _PlayerGui2.DescendantAdded:Connect(v295)
        v295()

        local _LocalPlayer10 = game.Players.LocalPlayer
        local _HumanoidRootPart6 = (_LocalPlayer10.Character or _LocalPlayer10.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')

        _HumanoidRootPart6.CFrame = CFrame.new(186.690247, 797.328491, 140.851807, 0.941763043, 3.49868863e-8, 0.336277246, -3.21846549e-8, 1, -1.39068792e-8, -0.336277246, 2.27401742e-9, 0.941763043)

        local _LocalPlayer11 = game.Players.LocalPlayer
        local v299 = _LocalPlayer11.Character or _LocalPlayer11.CharacterAdded:Wait()
        local _CurrentCamera2 = game.Workspace.CurrentCamera
        local _HumanoidRootPart7 = v299:WaitForChild('HumanoidRootPart')

        v299:WaitForChild('Humanoid')

        _CurrentCamera2.CameraType = Enum.CameraType.Scriptable

        local _TweenService2 = game:GetService('TweenService')
        local u303 = nil
        local u304 = nil
        local _BodyVelocity4 = Instance.new('BodyVelocity')

        _BodyVelocity4.MaxForce = Vector3.new(100000, 100000, 100000)
        _BodyVelocity4.Velocity = Vector3.new(0, 0, 0);

        (function()
            local v306 = CFrame.new(_HumanoidRootPart7.Position + Vector3.new(-0, 10, 15), _HumanoidRootPart7.Position)
            local v307 = CFrame.new(_HumanoidRootPart7.Position + Vector3.new(-3, 8, 14), _HumanoidRootPart7.Position)

            _CurrentCamera2.CFrame = v306
            u303 = _TweenService2:Create(_CurrentCamera2, TweenInfo.new(6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -0, true), {CFrame = v307})

            u303:Play()

            local v308 = Vector3.new(-0, math.rad(380), -0)

            _HumanoidRootPart7.CFrame = CFrame.new(_HumanoidRootPart7.Position) * CFrame.Angles(v308.X, v308.Y, v308.Z)
            _BodyVelocity4.Parent = _HumanoidRootPart7
        end)()
        task.delay(6, function()
            if u303 then
                u303:Cancel()

                u304 = _CurrentCamera2.CFrame
            end

            _CurrentCamera2.CameraType = Enum.CameraType.Custom
            _CurrentCamera2.CFrame = u304
            _BodyVelocity4.Parent = nil
        end)

        local u309 = '16136144568'
        local u310 = 6
        local u311 = 0

        local function u318(p312, p313, p314)
            local _Animation7 = Instance.new('Animation')

            _Animation7.AnimationId = 'rbxassetid://' .. u309

            local _Humanoid11 = p312:FindFirstChildOfClass('Humanoid')

            if _Humanoid11 then
                local v317 = _Humanoid11:LoadAnimation(_Animation7)

                v317:Play()
                v317:AdjustSpeed(p313 or 1)
                wait(p314 or u310)
                v317:Stop()
            else
                warn('Humanoid not found in character.')
            end
        end
        local function v320(p319)
            u318(p319, u311, u310)
        end

        if _LocalPlayer11.Character then
            v320(_LocalPlayer11.Character)
        else
            _LocalPlayer11.CharacterAdded:Connect(v320)
        end

        task.wait(0)

        local _LocalPlayer12 = game.Players.LocalPlayer
        local v322 = _LocalPlayer12.Character or _LocalPlayer12.CharacterAdded:Wait()
        local _CurrentCamera3 = game.Workspace.CurrentCamera
        local _HumanoidRootPart8 = v322:WaitForChild('HumanoidRootPart')

        v322:WaitForChild('Humanoid')

        _CurrentCamera3.CameraType = Enum.CameraType.Scriptable

        local _TweenService3 = game:GetService('TweenService')
        local u326 = nil
        local u327 = nil
        local _BodyVelocity5 = Instance.new('BodyVelocity')

        _BodyVelocity5.MaxForce = Vector3.new(100000, 100000, 100000)
        _BodyVelocity5.Velocity = Vector3.new(0, 0, 0);

        (function()
            local v329 = CFrame.new(_HumanoidRootPart8.Position + Vector3.new(-2, 3, -2), _HumanoidRootPart8.Position)
            local v330 = CFrame.new(_HumanoidRootPart8.Position + Vector3.new(-2.5, 2.5, -2), _HumanoidRootPart8.Position)

            _CurrentCamera3.CFrame = v329
            u326 = _TweenService3:Create(_CurrentCamera3, TweenInfo.new(6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, true), {CFrame = v330})

            u326:Play()

            local v331 = Vector3.new(0, math.rad(380), 0)

            _HumanoidRootPart8.CFrame = CFrame.new(_HumanoidRootPart8.Position) * CFrame.Angles(v331.X, v331.Y, v331.Z)
            _BodyVelocity5.Parent = _HumanoidRootPart8
        end)()
        task.delay(7, function()
            if u326 then
                u326:Cancel()

                u327 = _CurrentCamera3.CFrame
            end

            _CurrentCamera3.CameraType = Enum.CameraType.Custom
            _CurrentCamera3.CFrame = u327
            _BodyVelocity5.Parent = nil
        end)

        local u332 = '16136144568'
        local u333 = 6
        local u334 = 0.5

        local function u341(p335, p336, p337)
            local _Animation8 = Instance.new('Animation')

            _Animation8.AnimationId = 'rbxassetid://' .. u332

            local _Humanoid12 = p335:FindFirstChildOfClass('Humanoid')

            if _Humanoid12 then
                local v340 = _Humanoid12:LoadAnimation(_Animation8)

                v340:Play()
                v340:AdjustSpeed(p336 or 1)
                wait(p337 or u333)
                v340:Stop()
            else
                warn('Humanoid not found in character.')
            end
        end
        local function v343(p342)
            u341(p342, u334, u333)
        end

        if _LocalPlayer12.Character then
            v343(_LocalPlayer12.Character)
        else
            _LocalPlayer12.CharacterAdded:Connect(v343)
        end

        local _LocalPlayer13 = game.Players.LocalPlayer
        local _ScreenGui5 = Instance.new('ScreenGui')
        local _Frame3 = Instance.new('Frame')

        _ScreenGui5.Parent = _LocalPlayer13:WaitForChild('PlayerGui')
        _ScreenGui5.IgnoreGuiInset = true
        _Frame3.Parent = _ScreenGui5
        _Frame3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        _Frame3.Size = UDim2.new(1, 0, 1, 0)
        _Frame3.Position = UDim2.new(0, 0, 0, 0)
        _Frame3.BackgroundTransparency = 1

        (function()
            local function v348()
                for v347 = 0, 1, 0.01 do
                    _Frame3.BackgroundTransparency = v347

                    task.wait(0.01)
                end
            end

            (function()
                for v349 = 1, 0, -0.1 do
                    _Frame3.BackgroundTransparency = v349

                    task.wait(0.01)
                end
            end)()
            task.delay(1.3, v348)
            task.delay(6, function()
                _ScreenGui5:Destroy()
            end)
        end)()
        task.wait(1)

        _HumanoidRootPart6.CFrame = CFrame.new(191.471863, 439.510559, 132.181076, 0.925278604, 1.82600921e-8, 0.379288197, -7.51556506e-9, 1, -2.9808734999999995e-8, -0.379288197, 2.47308183e-8, 0.925278604)

        if v277 then
            task.wait(p267)
            v277:Stop()

            local v350 = u341(u255, p269, p266)

            if v350 then
                task.wait(p268)
                v350:Stop()
            end
        end
    end
end
local function u355(p352)
    local _Character8 = _LocalPlayer8.Character
    local v354 = _Character8 and _Character8:FindFirstChild('HumanoidRootPart')

    if v354 then
        v354.Anchored = p352
    end
end
local function u358(p356)
    if p356 and (p356.Animation and p356.Animation.AnimationId == 'rbxassetid://' .. u253) then
        p356:Stop()

        local _Character9 = _LocalPlayer8.Character

        if _Character9 then
            u355(true)
            task.delay(u260, function()
                u355(false)
            end)
            task.wait(u261)
            u351(_Character9, u258, u259, u256, u257, u262)
        end
    end
end
local function v361(p359)
    local _Humanoid13 = p359:FindFirstChildOfClass('Humanoid')

    if _Humanoid13 then
        _Humanoid13.AnimationPlayed:Connect(u358)
    end
end

if _LocalPlayer8.Character then
    v361(_LocalPlayer8.Character)
end

_LocalPlayer8.CharacterAdded:Connect(v361)

local u362 = '12983333733'
local _LocalPlayer14 = game.Players.LocalPlayer
local _ = game:GetService('TextChatService')
local _ = game:GetService('ReplicatedStorage')

local function u369()
    local _CurrentCamera4 = game.Workspace.CurrentCamera
    local _CFrame = _CurrentCamera4.CFrame

    _CurrentCamera4:Destroy()

    local _Character10 = _LocalPlayer14.Character
    local v367 = _Character10 and _Character10:FindFirstChildWhichIsA('Humanoid')

    if v367 then
        local _Camera = Instance.new('Camera')

        _Camera.Parent = game.Workspace
        game.Workspace.CurrentCamera = _Camera
        _Camera.CameraSubject = v367
        _Camera.CameraType = Enum.CameraType.Custom
        _Camera.CFrame = _CFrame
        _LocalPlayer14.CameraMinZoomDistance = 0.5
        _LocalPlayer14.CameraMaxZoomDistance = 400
        _LocalPlayer14.CameraMode = Enum.CameraMode.Classic

        if _Character10:FindFirstChild('Head') then
            _Character10.Head.Anchored = false
        end
    end
end
local function u371()
    local _Hotbar = _LocalPlayer14.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar')

    _Hotbar:FindFirstChild('1').Base.ToolName.Text = 'Crushing Red'
    _Hotbar:FindFirstChild('2').Base.ToolName.Text = 'Endless Combo'
    _Hotbar:FindFirstChild('3').Base.ToolName.Text = 'Flashy Kick'
    _Hotbar:FindFirstChild('4').Base.ToolName.Text = 'Skull Breaker'
end
local function u375()
    local _ScreenGui6 = _LocalPlayer14:WaitForChild('PlayerGui'):FindFirstChild('ScreenGui')

    if _ScreenGui6 then
        local _MagicHealth3 = _ScreenGui6:FindFirstChild('MagicHealth')
        local v374 = _MagicHealth3 and _MagicHealth3:FindFirstChild('TextLabel')

        if v374 then
            v374.Text = 'Lets Get A Little Rough!'
        end
    end
end
local function v377()
    _LocalPlayer14.PlayerGui.DescendantAdded:Connect(function(p376)
        if p376.Name == 'ScreenGui' then
            u375()
        end
    end)
    u375()
end
local function u411(p378)
    if p378 and (p378.Animation and p378.Animation.AnimationId == 'rbxassetid://' .. u362) then
        if not p378.IsPlaying then
            p378:Play()
        end

        u369()
        task.delay(6, function()
            local _Part2 = Instance.new('Part')

            game.Debris:AddItem(_Part2, 5)

            _Part2.CFrame = game.Players.LocalPlayer.Character['Right Arm'].CFrame

            local _ParticleEmitter = Instance.new('ParticleEmitter')
            local _ParticleEmitter2 = Instance.new('ParticleEmitter')
            local _ParticleEmitter3 = Instance.new('ParticleEmitter')
            local _ParticleEmitter4 = Instance.new('ParticleEmitter')
            local _ParticleEmitter5 = Instance.new('ParticleEmitter')

            _Part2.Anchored = true
            _Part2.BottomSurface = Enum.SurfaceType.Smooth
            _Part2.CanCollide = false
            _Part2.EnableFluidForces = false
            _Part2.Size = Vector3.new(1, 1, 1)
            _Part2.TopSurface = Enum.SurfaceType.Smooth
            _Part2.Transparency = 1
            _Part2.Name = 'BlackFlashHit'
            _Part2.Parent = workspace
            _ParticleEmitter.Acceleration = Vector3.new(0, 5, 0)
            _ParticleEmitter.Brightness = 15
            _ParticleEmitter.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0), 0),
                ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0), 0),
            })
            _ParticleEmitter.Drag = 7
            _ParticleEmitter.EmissionDirection = Enum.NormalId.Front
            _ParticleEmitter.Enabled = false
            _ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
            _ParticleEmitter.Lifetime = NumberRange.new(1, 2)
            _ParticleEmitter.Orientation = Enum.ParticleOrientation.VelocityParallel
            _ParticleEmitter.Rate = 400

            _ParticleEmitter:Emit(20)

            _ParticleEmitter.RotSpeed = NumberRange.new(-300, 300)
            _ParticleEmitter.Rotation = NumberRange.new(0, 360)
            _ParticleEmitter.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 4, 2),
                NumberSequenceKeypoint.new(1, 0, 0),
            })
            _ParticleEmitter.Speed = NumberRange.new(20, 150)
            _ParticleEmitter.SpreadAngle = Vector2.new(360, 360)
            _ParticleEmitter.Texture = 'rbxassetid://17547405831'
            _ParticleEmitter.Name = 'Sparks2'
            _ParticleEmitter.Parent = _Part2
            _ParticleEmitter2.Brightness = 10
            _ParticleEmitter2.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0), 0),
                ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0), 0),
            })
            _ParticleEmitter2.EmissionDirection = Enum.NormalId.Front
            _ParticleEmitter2.Enabled = false
            _ParticleEmitter2.Lifetime = NumberRange.new(0.05, 0.05)
            _ParticleEmitter2.Orientation = Enum.ParticleOrientation.VelocityParallel
            _ParticleEmitter2.Rate = 200

            _ParticleEmitter2:Emit(20)

            _ParticleEmitter2.Rotation = NumberRange.new(-360, 360)
            _ParticleEmitter2.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 10, 0),
                NumberSequenceKeypoint.new(1, 62.2016, 0),
            })
            _ParticleEmitter2.Speed = NumberRange.new(0.1, 0.1)
            _ParticleEmitter2.SpreadAngle = Vector2.new(360, 360)
            _ParticleEmitter2.Squash = NumberSequence.new({
                NumberSequenceKeypoint.new(0, -3, 0),
                NumberSequenceKeypoint.new(1, 2.5125, 0),
            })
            _ParticleEmitter2.Texture = 'rbxassetid://7994629137'
            _ParticleEmitter2.Name = 'Blast'
            _ParticleEmitter2.Parent = _Part2
            _ParticleEmitter3.Brightness = 5
            _ParticleEmitter3.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0), 0),
                ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0), 0),
            })
            _ParticleEmitter3.Drag = 3
            _ParticleEmitter3.Enabled = false
            _ParticleEmitter3.FlipbookFramerate = NumberRange.new(20, 40)
            _ParticleEmitter3.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
            _ParticleEmitter3.FlipbookStartRandom = true
            _ParticleEmitter3.Lifetime = NumberRange.new(0.2, 1.3)
            _ParticleEmitter3.LockedToPart = true
            _ParticleEmitter3.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
            _ParticleEmitter3.Rate = 100

            _ParticleEmitter3:Emit(20)

            _ParticleEmitter3.Rotation = NumberRange.new(0, 360)
            _ParticleEmitter3.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0, 0),
                NumberSequenceKeypoint.new(0.033642, 12.5435, 11.3034),
                NumberSequenceKeypoint.new(0.075642, 16.0988, 11.5298),
                NumberSequenceKeypoint.new(0.109642, 9.43785, 12.5917),
                NumberSequenceKeypoint.new(0.177642, 14.175, 13.7364),
                NumberSequenceKeypoint.new(1, 13.9192, 13.4744),
            })
            _ParticleEmitter3.Speed = NumberRange.new(0.001, 10)
            _ParticleEmitter3.SpreadAngle = Vector2.new(360, 360)
            _ParticleEmitter3.Texture = 'rbxassetid://14255829980'
            _ParticleEmitter3.ZOffset = 2
            _ParticleEmitter3.Name = 'Lightning'
            _ParticleEmitter3.Parent = _Part2
            _ParticleEmitter4.Brightness = 3
            _ParticleEmitter4.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0), 0),
                ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0), 0),
            })
            _ParticleEmitter4.Enabled = false
            _ParticleEmitter4.Lifetime = NumberRange.new(0.1, 0.1)
            _ParticleEmitter4.LightEmission = 1
            _ParticleEmitter4.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
            _ParticleEmitter4.Rate = 100

            _ParticleEmitter4:Emit(20)

            _ParticleEmitter4.Rotation = NumberRange.new(-360, 360)
            _ParticleEmitter4.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 80, 0),
                NumberSequenceKeypoint.new(1, 80, 0),
            })
            _ParticleEmitter4.Speed = NumberRange.new(0.01, 0.01)
            _ParticleEmitter4.SpreadAngle = Vector2.new(360, 360)
            _ParticleEmitter4.Squash = NumberSequence.new({
                NumberSequenceKeypoint.new(0, -3, 0),
                NumberSequenceKeypoint.new(1, 0, 0),
            })
            _ParticleEmitter4.Texture = 'rbxassetid://1053548563'
            _ParticleEmitter4.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0, 0),
                NumberSequenceKeypoint.new(1, 1, 0),
            })
            _ParticleEmitter4.Name = 'Wind2'
            _ParticleEmitter4.Parent = _Part2
            _ParticleEmitter5.Brightness = 15
            _ParticleEmitter5.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0), 0),
                ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0), 0),
            })
            _ParticleEmitter5.Drag = 7
            _ParticleEmitter5.EmissionDirection = Enum.NormalId.Front
            _ParticleEmitter5.Enabled = false
            _ParticleEmitter5.Lifetime = NumberRange.new(0.8, 1.3)
            _ParticleEmitter5.Orientation = Enum.ParticleOrientation.VelocityParallel
            _ParticleEmitter5.Rate = 400

            _ParticleEmitter5:Emit(20)

            _ParticleEmitter5.Rotation = NumberRange.new(90, 90)
            _ParticleEmitter5.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 4.02858, 3.04993),
                NumberSequenceKeypoint.new(0.205642, 1.84193, 1.74011),
                NumberSequenceKeypoint.new(1, 0, 0),
            })
            _ParticleEmitter5.Speed = NumberRange.new(40, 200)
            _ParticleEmitter5.SpreadAngle = Vector2.new(360, 360)
            _ParticleEmitter5.Squash = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0, 0),
                NumberSequenceKeypoint.new(0.231642, 5.1956, 0),
                NumberSequenceKeypoint.new(0.32206, 0.844828, 0),
                NumberSequenceKeypoint.new(0.46806, 4.5586, 0),
                NumberSequenceKeypoint.new(0.49206, 0.000789245, 0),
                NumberSequenceKeypoint.new(0.51806, 3.78691, 0),
                NumberSequenceKeypoint.new(0.56206, 1.97825, 0),
                NumberSequenceKeypoint.new(0.64006, 2.28498, 0),
                NumberSequenceKeypoint.new(0.72006, 0.104659, 0),
                NumberSequenceKeypoint.new(1, -1.15485, 0),
            })
            _ParticleEmitter5.Texture = 'rbxassetid://15407518755'
            _ParticleEmitter5.Name = 'Sparks'
            _ParticleEmitter5.Parent = _Part2
        end)

        local _BlackFlash = game:GetService('SoundService'):WaitForChild('Black Flash');

        (function(p386, p387, p388, p389)
            if _BlackFlash then
                _BlackFlash.TimePosition = p386 or 0
                _BlackFlash.Volume = p387 or 10

                _BlackFlash:Play()
                task.delay(p388, function()
                    local v390 = _BlackFlash.Volume / (p389 * 60)

                    for _ = 1, p389 * 60 do
                        if _BlackFlash.Volume <= 0 then
                            _BlackFlash:Stop()

                            break
                        end

                        _BlackFlash.Volume = _BlackFlash.Volume - v390

                        task.wait(0.016666666666666666)
                    end
                end)
            else
                warn('Sound not found!')
            end
        end)(0, 2, 9, 3)

        local _LocalPlayer15 = game.Players.LocalPlayer
        local u392 = _LocalPlayer15.Character or _LocalPlayer15.CharacterAdded:Wait()
        local v393 = u392
        local u394 = u392.WaitForChild(v393, 'HumanoidRootPart')

        local function v397(p395)
            if p395 then
                local v396 = p395.Position - p395.CFrame.LookVector * 5

                u394.CFrame = CFrame.new(v396, p395.Position)
            else
                print('No humanoids found nearby.')
            end
        end

        local v407 = (function(p398)
            local v399, v400, v401 = ipairs(workspace:GetDescendants())
            local v402 = p398 or 50
            local v403 = nil

            while true do
                local v404

                v401, v404 = v399(v400, v401)

                if v401 == nil then
                    break
                end
                if v404:IsA('Humanoid') and v404.Parent ~= u392 then
                    local _HumanoidRootPart9 = v404.Parent:FindFirstChild('HumanoidRootPart')

                    if _HumanoidRootPart9 then
                        local _Magnitude3 = (u394.Position - _HumanoidRootPart9.Position).Magnitude

                        if _Magnitude3 < v402 then
                            v403 = _HumanoidRootPart9
                            v402 = _Magnitude3
                        end
                    end
                end
            end

            return v403
        end)(50)
        local v408 = tick()

        task.wait(2)

        local v409 = 5.5
        local v410 = 0

        while tick() - v408 < v409 do
            v397(v407)
            task.wait(v410)
        end

        task.wait(4)
        u371()
        u375()
    end
end
local function v414(p412)
    local _Humanoid14 = p412:FindFirstChildOfClass('Humanoid')

    if _Humanoid14 then
        _Humanoid14.AnimationPlayed:Connect(u411)
    end
end

if _LocalPlayer14.Character then
    v414(_LocalPlayer14.Character)
end

_LocalPlayer14.CharacterAdded:Connect(v414)
v377()
