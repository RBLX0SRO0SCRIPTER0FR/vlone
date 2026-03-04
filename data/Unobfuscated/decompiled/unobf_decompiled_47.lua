
local _Players = game:GetService('Players')
local _UserInputService = game:GetService('UserInputService')
local _RunService = game:GetService('RunService')
local _TweenService = game:GetService('TweenService')
local _CurrentCamera = workspace.CurrentCamera
local _LocalPlayer = _Players.LocalPlayer
local u7 = '102622695004986'
local u8 = '99694231408564'
local u9 = '130912259300899'
local u10 = '130912259300899'
local u11 = '4211219390'
local u12 = '656115606'
local u13 = '102622695004986'
local u14 = '18537367238'
local u15 = '18537367238'
local u16 = '127415121971326'
local u17 = '122936996769771'
local u18 = '90407021407981'
local u19 = 70
local u20 = 16
local u21 = 120
local u22 = 0.08
local u23 = 100
local u24 = 3
local u25 = 0.2
local u26 = 50
local u27 = 0.2
local u28 = 6
local u29 = 16
local u30 = Color3.fromRGB(255, 0, 0)
local u31 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local v32 = u31
local u33 = u31.WaitForChild(v32, 'Humanoid')
local v34 = u31
local u35 = u31.WaitForChild(v34, 'HumanoidRootPart')
local u36 = {}
local u37 = false
local u38 = false
local u39 = false
local u40 = false
local u41 = false
local u42 = nil
local u43 = 0
local u44 = 0
local u45 = 3
local u46 = 50
local u47 = 100
local u48 = 0
local u49 = false
local u50 = nil
local u51 = nil

local function u57()
    local v52 = u33

    if v52 then
        local v53, v54, v55 = ipairs(v52:GetPlayingAnimationTracks())

        while true do
            local v56

            v55, v56 = v53(v54, v55)

            if v55 == nil then
                break
            end

            v56:Stop(0)
        end
    end
end
local function u58()
    u33:ChangeState(Enum.HumanoidStateType.Freefall)
end
local function u60()
    u57()
    pcall(function()
        local _Animate = u31.Animate

        _Animate.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=0'
        _Animate.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=0'
    end)
end
local function u61()
    u57()
    pcall(function()
        u31.Animate.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=0'
    end)
end
local function u62()
    u57()
    pcall(function()
        u31.Animate.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=0'
    end)
end
local function u63()
    u57()
    pcall(function()
        u31.Animate.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=0'
    end)
end
local function u64()
    u57()
    pcall(function()
        u31.Animate.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=0'
    end)
end
local function u70()
    u33.PlatformStand = true

    task.spawn(function()
        local v65 = u31
        local v66, v67, v68 = ipairs(v65:GetDescendants())

        while true do
            local v69

            v68, v69 = v66(v67, v68)

            if v68 == nil then
                break
            end
            if v69:IsA('BasePart') and not v69.Anchored then
                v69.Anchored = true
            end
        end
    end)
end
local function u76()
    u33.PlatformStand = false

    task.spawn(function()
        local v71 = u31
        local v72, v73, v74 = ipairs(v71:GetDescendants())

        while true do
            local v75

            v74, v75 = v72(v73, v74)

            if v74 == nil then
                break
            end
            if v75:IsA('BasePart') and v75.Anchored then
                v75.Anchored = false
            end
            if v75:IsA('BodyVelocity') then
                v75:Destroy()
            end
        end
    end)
end

function setAnimation(p77, p78)
    if u31 and u31:FindFirstChild('Animate') then
        u70()
        task.wait(0.1)
        pcall(function()
            if p77 ~= 'Idle' then
                if p77 ~= 'Walk' then
                    if p77 ~= 'Run' then
                        if p77 ~= 'Jump' then
                            if p77 == 'Fall' then
                                u64()

                                u31.Animate.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=' .. p78

                                u58()
                            end
                        else
                            u63()

                            u31.Animate.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=' .. p78

                            u58()
                        end
                    else
                        u62()

                        u31.Animate.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=' .. p78

                        u58()
                    end
                else
                    u61()

                    u31.Animate.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=' .. p78

                    u58()
                end
            else
                u60()

                local _Animate2 = u31.Animate

                _Animate2.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=' .. p78[1]
                _Animate2.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=' .. p78[2]

                u58()
            end
        end)
        task.wait(0.1)
        u76()
    end
end

local function u81()
    if u31 and u31:FindFirstChild('Animate') then
        task.spawn(function()
            local v80 = {u9, u10}

            setAnimation('Idle', v80)
            task.wait(0.2)
            setAnimation('Walk', u7)
            task.wait(0.2)
            setAnimation('Run', u13)
            task.wait(0.2)
            setAnimation('Jump', u11)
            task.wait(0.2)
            setAnimation('Fall', u12)
        end)
    end
end
local function u88()
    u36 = {}

    local v82 = {
        DoubleJump = u14,
        Spin = u15,
        Laugh = u16,
    }
    local v83, v84, v85 = pairs(v82)

    while true do
        local v86

        v85, v86 = v83(v84, v85)

        if v85 == nil then
            break
        end

        local _Animation = Instance.new('Animation')

        _Animation.AnimationId = 'rbxassetid://' .. v86
        u36[v85] = u33:LoadAnimation(_Animation)
    end

    if u36.Spin then
        u36.Spin:AdjustSpeed(u24)
    end
end

u88()

local v89 = u31
local u90 = u31.FindFirstChild(v89, 'Head') or u35
local _Sound = Instance.new('Sound', u90)

_Sound.SoundId = 'rbxassetid://8620459552'

local _Sound2 = Instance.new('Sound', u90)

_Sound2.SoundId = 'rbxassetid://7699333859'

local _Sound3 = Instance.new('Sound', u90)

_Sound3.SoundId = 'rbxassetid://6606602837'

local _Sound4 = Instance.new('Sound', u90)

_Sound4.SoundId = 'rbxassetid://88921486254759'

local _Sound5 = Instance.new('Sound', u90)

_Sound5.SoundId = 'rbxassetid://930613220'

local _Sound6 = Instance.new('Sound', u90)

_Sound6.SoundId = 'rbxassetid://18379039436'

local _Sound7 = Instance.new('Sound', u90)

_Sound7.SoundId = 'rbxassetid://8857145543'

local u98 = 0
local u99 = 2
local u100 = tick()

local function u102()
    if u50 then
        u50:Disconnect()
    end
    if u51 then
        u51:Disconnect()
    end

    u50 = u33.StateChanged:Connect(function(_, p101)
        if p101 == Enum.HumanoidStateType.Landed then
            u98 = 0

            if u36.DoubleJump and u36.DoubleJump.IsPlaying then
                u36.DoubleJump:Stop()
            end
        end
    end)
    u51 = u33:GetPropertyChangedSignal('MoveDirection'):Connect(function()
        u49 = u33.MoveDirection.Magnitude > 0
    end)
end

_UserInputService.JumpRequest:Connect(function()
    if u98 < u99 and tick() - u100 > 0.2 then
        u100 = tick()
        u98 = u98 + 1

        u33:ChangeState(Enum.HumanoidStateType.Jumping)

        if u98 ~= 1 then
            if u98 == 2 then
                _Sound2:Play()

                if u36.DoubleJump then
                    u36.DoubleJump:Play()
                end
            end
        else
            _Sound:Play()
        end
    end
end)

local _ParticleEmitter = Instance.new('ParticleEmitter', u35)

_ParticleEmitter.Name = 'SpinDust'
_ParticleEmitter.Texture = 'rbxassetid://11745241946'
_ParticleEmitter.Rate = 0
_ParticleEmitter.Lifetime = NumberRange.new(0.3, 0.6)
_ParticleEmitter.Speed = NumberRange.new(10, 18)
_ParticleEmitter.Rotation = NumberRange.new(0, 360)
_ParticleEmitter.RotSpeed = NumberRange.new(80, 150)
_ParticleEmitter.Size = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 2.5),
    NumberSequenceKeypoint.new(0.5, 2),
    NumberSequenceKeypoint.new(1, 0),
})
_ParticleEmitter.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.8, 0.4),
    NumberSequenceKeypoint.new(1, 1),
})
_ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(200, 200, 200), Color3.fromRGB(255, 255, 255))
_ParticleEmitter.EmissionDirection = Enum.NormalId.Back
_ParticleEmitter.Orientation = Enum.ParticleOrientation.VelocityParallel

local u104 = nil
local u105 = nil
local u106 = nil
local u107 = nil
local u108 = nil
local u109 = nil

local function u112()
    local v110 = u31:FindFirstChild('LeftFoot') or u31:FindFirstChild('Left Leg')
    local v111 = u31:FindFirstChild('RightFoot') or u31:FindFirstChild('Right Leg')

    if v110 and v111 then
        if u104 then
            u104:Destroy()
        end
        if u105 then
            u105:Destroy()
        end
        if u106 then
            u106:Destroy()
        end
        if u107 then
            u107:Destroy()
        end
        if u108 then
            u108:Destroy()
        end
        if u109 then
            u109:Destroy()
        end

        u106 = Instance.new('Attachment', v110)
        u106.Position = Vector3.new(0, 0.2, 0.2)
        u107 = Instance.new('Attachment', v110)
        u107.Position = Vector3.new(0, -0.2, -0.2)
        u108 = Instance.new('Attachment', v111)
        u108.Position = Vector3.new(0, 0.2, 0.2)
        u109 = Instance.new('Attachment', v111)
        u109.Position = Vector3.new(0, -0.2, -0.2)
        u104 = Instance.new('Trail', v110)
        u104.Attachment0 = u106
        u104.Attachment1 = u107
        u104.Color = ColorSequence.new(Color3.fromRGB(120, 0, 0), Color3.fromRGB(255, 50, 50))
        u104.Transparency = NumberSequence.new(0.2, 1)
        u104.Lifetime = 0.25
        u104.LightEmission = 0.5
        u104.Enabled = false
        u105 = Instance.new('Trail', v111)
        u105.Attachment0 = u108
        u105.Attachment1 = u109
        u105.Color = ColorSequence.new(Color3.fromRGB(120, 0, 0), Color3.fromRGB(255, 50, 50))
        u105.Transparency = NumberSequence.new(0.2, 1)
        u105.Lifetime = 0.25
        u105.LightEmission = 0.5
        u105.Enabled = false
    end
end

u112()
u102()

local function u113()
    if not (u40 or u41) then
        u40 = true
        u43 = tick()

        if u36.Spin then
            u36.Spin:Play()
            u36.Spin:AdjustSpeed(u24)
        end

        _Sound3:Play()

        if _ParticleEmitter then
            _ParticleEmitter.Enabled = true
            _ParticleEmitter.Rate = 50
        end

        u42 = Instance.new('BodyVelocity')
        u42.MaxForce = Vector3.new(100000, 0, 100000)
        u42.Velocity = Vector3.new(0, 0, 0)
        u42.P = 1250
        u42.Parent = u35
    end
end
local function u118()
    if u40 then
        u40 = false

        local v114 = tick() - u43

        u44 = math.min(v114 / u45, 1)

        local v115 = u46 + (u47 - u46) * u44

        if u36.Spin then
            u36.Spin:Stop()
        end

        _Sound4:Play()

        if _ParticleEmitter then
            _ParticleEmitter.Enabled = false
            _ParticleEmitter.Rate = 0
        end
        if u42 then
            u42:Destroy()

            u42 = nil
        end

        u48 = u48 + v115

        if u35 then
            local _LookVector = u35.CFrame.LookVector
            local v117 = 100 + u44 * 40

            u35.AssemblyLinearVelocity = Vector3.new(_LookVector.X * v117, u35.AssemblyLinearVelocity.Y, _LookVector.Z * v117)
        end
    end
end
local function u119()
    if not (u41 or u40) then
        u41 = true

        if u36.Laugh then
            u36.Laugh:Play()
        end

        _Sound6:Play()
        _Sound6.Ended:Once(function()
            if u36.Laugh then
                u36.Laugh:Stop()
            end

            u41 = false
        end)
    end
end
local function u124(p120, p121, p122)
    if p120 and p120.Character then
        local _GetReal = p120.Character:FindFirstChild('GetReal')

        if p121 then
            if not _GetReal then
                _GetReal = Instance.new('Highlight')
                _GetReal.Name = 'GetReal'
                _GetReal.Adornee = p120.Character
                _GetReal.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                _GetReal.Parent = p120.Character
            end

            _GetReal.FillColor = p122
            _GetReal.Enabled = true
        elseif _GetReal then
            _GetReal.Enabled = false
        end
    end
end
local function u130()
    local v125 = _Players
    local v126, v127, v128 = pairs(v125:GetPlayers())

    while true do
        local v129

        v128, v129 = v126(v127, v128)

        if v128 == nil then
            break
        end
        if v129 ~= _LocalPlayer then
            u124(v129, false)
        end
    end
end

local u131 = nil
local u132 = nil

local function u134()
    if not (u39 or u38) then
        u38 = true
        u39 = true

        _Sound7:Play()

        if u131 then
            u131.ImageColor3 = Color3.fromRGB(100, 100, 100)
            u131.AutoButtonColor = false
        end

        task.delay(u28, function()
            u38 = false

            u130()
        end)
        task.delay(u29, function()
            u39 = false

            if u131 then
                u131.ImageColor3 = Color3.fromRGB(255, 255, 255)
                u131.AutoButtonColor = true
            end
        end)

        if u132 then
            task.spawn(function()
                local v133 = u29

                while 0 < v133 and u39 do
                    u132.Text = tostring(v133)

                    task.wait(1)

                    v133 = v133 - 1
                end

                u132.Text = ''
            end)
        end
    end
end

local u135, u136

if _UserInputService.TouchEnabled then
    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Name = 'SpinDashGui'
    _ScreenGui.ResetOnSpawn = false
    _ScreenGui.Parent = _LocalPlayer:WaitForChild('PlayerGui')

    local _ImageButton = Instance.new('ImageButton')

    _ImageButton.Name = 'SpinDashButton'
    _ImageButton.AnchorPoint = Vector2.new(0, 1)
    _ImageButton.BackgroundTransparency = 1
    _ImageButton.Image = 'rbxassetid://85644708385390'
    _ImageButton.Parent = _ScreenGui
    u135 = Instance.new('Frame')
    u135.Name = 'ChargeBar'
    u135.Size = UDim2.new(0, 20, 0, 0)
    u135.Position = UDim2.new(0, -30, 1, 0)
    u135.AnchorPoint = Vector2.new(0, 1)
    u135.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    u135.BorderSizePixel = 0
    u135.BackgroundTransparency = 1
    u135.Parent = _ImageButton
    Instance.new('UICorner', u135).CornerRadius = UDim.new(0, 8)

    local _UIGradient = Instance.new('UIGradient', u135)

    _UIGradient.Rotation = 90
    _UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(140, 0, 0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
    })

    local v140 = TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    local v141 = TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
    local u142 = _TweenService:Create(u135, v140, {BackgroundTransparency = 0.15})
    local u143 = _TweenService:Create(u135, v141, {BackgroundTransparency = 1})

    _ImageButton.MouseButton1Down:Connect(function()
        if not (u41 or u40) then
            _ImageButton.Image = 'rbxassetid://71426466409929'
        end

        u113()
        u142:Play()
    end)
    _ImageButton.MouseButton1Up:Connect(function()
        _ImageButton.Image = 'rbxassetid://85644708385390'

        u118()
        u143:Play()
    end)

    local _ImageButton2 = Instance.new('ImageButton')

    _ImageButton2.Name = 'LaughButton'
    _ImageButton2.AnchorPoint = Vector2.new(0, 1)
    _ImageButton2.BackgroundTransparency = 1
    _ImageButton2.Image = 'rbxassetid://102196707847978'
    _ImageButton2.Parent = _ScreenGui

    _ImageButton2.MouseButton1Down:Connect(function()
        if not (u41 or u40) then
            _ImageButton2.Image = 'rbxassetid://116441510417309'
        end

        u119()
    end)
    _ImageButton2.MouseButton1Up:Connect(function()
        _ImageButton2.Image = 'rbxassetid://102196707847978'
    end)

    u131 = Instance.new('ImageButton')
    u131.Name = 'ESPButton'
    u131.AnchorPoint = Vector2.new(0, 1)
    u131.BackgroundTransparency = 1
    u131.Image = 'rbxassetid://' .. u17
    u131.Parent = _ScreenGui
    u132 = Instance.new('TextLabel')
    u132.Name = 'CooldownLabel'
    u132.Size = UDim2.new(1, 0, 1, 0)
    u132.Position = UDim2.new(0, 0, 0, 0)
    u132.BackgroundTransparency = 1
    u132.TextColor3 = Color3.fromRGB(255, 255, 0)
    u132.TextScaled = true
    u132.FontFace = Font.new('rbxassetid://12187371622')
    u132.Text = ''
    u132.Parent = u131

    u131.MouseButton1Down:Connect(function()
        if not u39 then
            u131.Image = 'rbxassetid://' .. u18
        end

        u134()
    end)
    u131.MouseButton1Up:Connect(function()
        u131.Image = 'rbxassetid://' .. u17
    end)
    _RunService.RenderStepped:Connect(function()
        local _TouchGui = _LocalPlayer.PlayerGui:FindFirstChild('TouchGui')

        if _TouchGui then
            local _TouchControlFrame = _TouchGui:FindFirstChild('TouchControlFrame')

            if _TouchControlFrame then
                local _JumpButton = _TouchControlFrame:FindFirstChild('JumpButton')

                if _JumpButton and (_ImageButton and (_ImageButton2 and u131)) then
                    local _AbsolutePosition = _JumpButton.AbsolutePosition
                    local _AbsoluteSize = _JumpButton.AbsoluteSize

                    _ImageButton.Position = UDim2.new(0, _AbsolutePosition.X - _AbsoluteSize.X - 10, 0, _AbsolutePosition.Y + _AbsoluteSize.Y)
                    _ImageButton.Size = UDim2.new(0, _AbsoluteSize.X, 0, _AbsoluteSize.Y)
                    _ImageButton2.Position = UDim2.new(0, _AbsolutePosition.X, 0, _AbsolutePosition.Y - 10)
                    _ImageButton2.Size = UDim2.new(0, _AbsoluteSize.X, 0, _AbsoluteSize.Y)
                    u131.Position = UDim2.new(0, _AbsolutePosition.X - _AbsoluteSize.X - 10, 0, _AbsolutePosition.Y - 10)
                    u131.Size = UDim2.new(0, _AbsoluteSize.X, 0, _AbsoluteSize.Y)
                end
            end
        else
            return
        end
    end)

    u136 = _ImageButton
else
    u136 = nil
    u135 = nil
end

_RunService.Heartbeat:Connect(function()
    if u40 and (u135 and u136) then
        local v150 = tick() - u43
        local v151 = math.min(v150 / u45, 1)
        local _Y = u136.AbsoluteSize.Y

        u135.Size = UDim2.new(0, 20, 0, _Y * v151)
    end
end)

local function u158()
    local _ScreenGui2 = Instance.new('ScreenGui')

    _ScreenGui2.Name = 'SpeedFlashGui'
    _ScreenGui2.ResetOnSpawn = false
    _ScreenGui2.Parent = _LocalPlayer:WaitForChild('PlayerGui')
    _ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _ScreenGui2.IgnoreGuiInset = true

    local _Frame = Instance.new('Frame', _ScreenGui2)

    _Frame.Size = UDim2.new(1, 0, 1, 0)
    _Frame.Position = UDim2.new(0, 0, 0, 0)
    _Frame.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    _Frame.BackgroundTransparency = 1
    _Frame.BorderSizePixel = 0

    local v155 = TweenInfo.new(u25 / 2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    local v156 = _TweenService:Create(_Frame, v155, {BackgroundTransparency = 0.5})
    local v157 = _TweenService:Create(_Frame, v155, {BackgroundTransparency = 1})

    v156:Play()
    v156.Completed:Wait()
    v157:Play()
    task.spawn(function()
        task.wait(u25)

        if _ScreenGui2 then
            _ScreenGui2:Destroy()
        end
    end)
end

local u159 = false

_RunService.Heartbeat:Connect(function(p160)
    if not u40 then
        if u49 and not u41 then
            u48 = u48 + (u48 < 20 and 10 or 50) * p160
        else
            u48 = 0
        end
    end

    u33.WalkSpeed = u41 and 0 or u48

    if u41 or not u49 then
        if not u49 and u37 then
            task.spawn(function()
                setAnimation('Run', u13)
            end)

            u37 = false
        end
    elseif u23 > u48 or u37 then
        if u48 < u23 and u37 then
            task.spawn(function()
                setAnimation('Run', u13)
            end)

            u37 = false
        end
    else
        task.spawn(function()
            setAnimation('Run', u8)
        end)

        u37 = true
    end
    if u23 > u48 then
        u159 = false
    elseif not u159 then
        u159 = true

        _Sound5:Play()
        task.spawn(u158)

        local _FieldOfView = _CurrentCamera.FieldOfView
        local v162 = TweenInfo.new(u27, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
        local u163 = TweenInfo.new(u27 * 2, Enum.EasingStyle.Cubic, Enum.EasingDirection.In)

        _TweenService:Create(_CurrentCamera, v162, {FieldOfView = u26}):Play()
        task.delay(u27, function()
            _TweenService:Create(_CurrentCamera, u163, {FieldOfView = _FieldOfView}):Play()
        end)
    end
    if u104 and u105 then
        u104.Enabled = u23 <= u48
        u105.Enabled = u23 <= u48
    end

    local v164 = math.clamp(u48 / 100, 0, 1)
    local v165 = u19 + (u21 - u20) * v164

    _CurrentCamera.FieldOfView = _CurrentCamera.FieldOfView + (v165 - _CurrentCamera.FieldOfView) * u22

    if u38 then
        local v166 = _Players
        local v167, v168, v169 = pairs(v166:GetPlayers())

        while true do
            local v170

            v169, v170 = v167(v168, v169)

            if v169 == nil then
                break
            end
            if v170 ~= _LocalPlayer then
                u124(v170, true, u30)
            end
        end
    end
end)
_LocalPlayer.CharacterAdded:Connect(function(p171)
    u130()

    u31 = p171
    u33 = u31:WaitForChild('Humanoid')
    u35 = u31:WaitForChild('HumanoidRootPart')

    u76()

    _CurrentCamera.FieldOfView = u19
    u90 = u31:FindFirstChild('Head') or u35
    _Sound.Parent = u90
    _Sound2.Parent = u90
    _Sound3.Parent = u90
    _Sound4.Parent = u90
    _Sound5.Parent = u90
    _Sound6.Parent = u90
    _Sound7.Parent = u90

    u88()
    u81()
    u112()
    u102()

    u98 = 0
    u48 = 0
    u40 = false
    u44 = 0

    if u42 then
        u42:Destroy()

        u42 = nil
    end

    u159 = false
    u41 = false
    u37 = false
    u38 = false
    u39 = false

    if u131 then
        u131.ImageColor3 = Color3.fromRGB(255, 255, 255)
        u131.AutoButtonColor = true
        u131.Image = 'rbxassetid://' .. u17
    end
    if u132 then
        u132.Text = ''
    end
    if _ParticleEmitter.Parent ~= u35 then
        _ParticleEmitter.Parent = u35
    end
end)
u81()

local function u184(p172, p173, p174)
    local v175 = Instance.new(p172)
    local v176 = next
    local v177 = p173 or {}
    local v178 = nil

    while true do
        local v179

        v178, v179 = v176(v177, v178)

        if v178 == nil then
            break
        end

        v175[v178] = v179
    end

    local v180 = next
    local v181 = p174 or {}
    local v182 = nil

    while true do
        local v183

        v182, v183 = v180(v181, v182)

        if v182 == nil then
            break
        end

        v183.Parent = v175
    end

    return v175
end

(function(p185, p186, p187)
    if not getrenv then
        return warn(p186)
    end

    local _Default = getrenv().require(game.CoreGui:WaitForChild('RobloxGui'):WaitForChild('Modules'):WaitForChild('ErrorPrompt')).new('Default', {HideErrorCode = true})
    local _ScreenGui3 = u184('ScreenGui', {
        Parent = game.CoreGui,
        ResetOnSpawn = false,
    })

    if p187 then
        p187 = coroutine.running()
    end

    _Default:setParent(_ScreenGui3)
    _Default:setErrorTitle(p185)
    _Default:updateButtons({
        {
            Text = 'OK',
            Callback = function()
                _Default:_close()
                _ScreenGui3:Destroy()

                if p187 then
                    coroutine.resume(p187)
                end
            end,
            Primary = true,
        },
    }, 'Default')
    _Default:_open(p186)

    if p187 then
        coroutine.yield()
    end
end)('Creator Script: AzizAnz', 'Subscribe to my Channel: @AzizAnzofficiall, ScriptBlox account: AzScripter', true)
