
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'FE C00lkidd',
    Text = 'inspired from forsaken made by Noli and Alice',
    Icon = 'http://www.roblox.com/asset/?id=84896687734008',
    Duration = 3,
})

local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _LocalPlayer = _Players.LocalPlayer
local _Humanoid = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('Humanoid')
local _Animator = _Humanoid:WaitForChild('Animator')
local v7, v8, v9 = ipairs({
    {
        id = 'rbxassetid://21633130',
        speed = 0,
        timePosition = 1,
    },
    {
        id = 'rbxassetid://94853940',
        speed = 0,
        timePosition = 1,
    },
    {
        id = 'rbxassetid://31319431',
        speed = 0,
        timePosition = 1,
    },
})
local u10 = {}

while true do
    local v11

    v9, v11 = v7(v8, v9)

    if v9 == nil then
        break
    end

    local _Animation = Instance.new('Animation')

    _Animation.AnimationId = v11.id

    local v13 = _Animator:LoadAnimation(_Animation)

    v13.Looped = true

    table.insert(u10, {
        track = v13,
        speed = v11.speed,
        timePosition = v11.timePosition,
    })
end

local v14, v15, v16 = ipairs({
    {
        id = 'rbxassetid://21633130',
        speed = 1,
        timePosition = 0,
    },
    {
        id = 'rbxassetid://248335946',
        speed = 1,
        timePosition = 0,
    },
    {
        id = 'rbxassetid://204328711',
        speed = 0.5,
        timePosition = 0,
    },
    {
        id = 'rbxassetid://214748382',
        speed = 0.35,
        timePosition = 0,
    },
    {
        id = 'rbxassetid://31319431',
        speed = 0,
        timePosition = 0.5,
    },
    {
        id = 'rbxassetid://126741747',
        speed = 0,
        timePosition = 0.5,
    },
    {
        id = 'rbxassetid://190071033',
        speed = 0.5,
        timePosition = 0,
    },
})
local u17 = {}

while true do
    local v18

    v16, v18 = v14(v15, v16)

    if v16 == nil then
        break
    end

    local _Animation2 = Instance.new('Animation')

    _Animation2.AnimationId = v18.id

    local v20 = _Humanoid:LoadAnimation(_Animation2)

    v20.Looped = true

    table.insert(u17, {
        track = v20,
        speed = v18.speed,
        timePosition = v18.timePosition,
    })
end

local u21 = 0.3
local u22 = 0
local u23 = false
local u24 = false
local u25 = false
local u26 = 'rbxassetid://129967478'

local function u37(p27)
    local v28 = p27 and u22 or u21
    local v29, v30, v31 = ipairs(u10)

    while true do
        local v32

        v31, v32 = v29(v30, v31)

        if v31 == nil then
            break
        end

        v32.track:Stop(v28)
    end

    local v33, v34, v35 = ipairs(u17)

    while true do
        local v36

        v35, v36 = v33(v34, v35)

        if v35 == nil then
            break
        end

        v36.track:Stop(v28)
    end

    u23 = false
    u24 = false
end
local function u46()
    if not (u23 or u25) then
        local v38, v39, v40 = ipairs(u17)

        while true do
            local v41

            v40, v41 = v38(v39, v40)

            if v40 == nil then
                break
            end

            v41.track:Stop(u21)
        end

        local v42, v43, v44 = ipairs(u10)

        while true do
            local v45

            v44, v45 = v42(v43, v44)

            if v44 == nil then
                break
            end

            v45.track:Play(u21)

            v45.track.TimePosition = v45.timePosition

            v45.track:AdjustSpeed(v45.speed)
        end

        u23 = true
        u24 = false
    end
end
local function u55()
    if not (u24 or u25) then
        local v47, v48, v49 = ipairs(u10)

        while true do
            local v50

            v49, v50 = v47(v48, v49)

            if v49 == nil then
                break
            end

            v50.track:Stop(u21)
        end

        local v51, v52, v53 = ipairs(u17)

        while true do
            local v54

            v53, v54 = v51(v52, v53)

            if v53 == nil then
                break
            end

            v54.track:Play(u21)

            v54.track.TimePosition = v54.timePosition

            v54.track:AdjustSpeed(v54.speed)
        end

        u24 = true
        u23 = false
    end
end
local function u62()
    local v56 = _Humanoid
    local v57, v58, v59 = pairs(v56:GetPlayingAnimationTracks())

    while true do
        local v60

        v59, v60 = v57(v58, v59)

        if v59 == nil then
            break
        end

        local _Animation3 = v60.Animation

        if _Animation3 and _Animation3.AnimationId == u26 then
            return true
        end
    end

    return false
end

_RunService.Heartbeat:Connect(function()
    if u62() then
        if not u25 then
            u25 = true

            u37(true)
        end

        return
    else
        if u25 then
            u25 = false
        end
        if not u25 then
            if _Humanoid.MoveDirection.Magnitude ~= 0 then
                u55()
            else
                u46()
            end
        end
    end
end)
_Humanoid.AnimationPlayed:Connect(function(p63)
    if u25 then
        return
    else
        local v64 = p63.Animation and (p63.Animation.AnimationId or '') or ''

        if v64 and v64 ~= '' then
            if p63:IsDescendantOf(_Animator) then
                if v64 ~= u26 then
                    u25 = true

                    u37(true)
                    task.spawn(function()
                        p63.Stopped:Wait()

                        u25 = false
                    end)
                end
            else
                return
            end
        else
            return
        end
    end
end)

local u65 = 110
local u66 = u65
local u67 = 25
local u68 = 15
local u69 = 2
local u70 = false
local u71 = 16
local u72 = u71 * u69
local _PlayerGui = _LocalPlayer:WaitForChild('PlayerGui')
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'SprintGui'
_ScreenGui.Parent = _PlayerGui
_ScreenGui.ResetOnSpawn = false

local _KeyboardEnabled = _UserInputService.KeyboardEnabled

if _KeyboardEnabled then
    _KeyboardEnabled = not _UserInputService.TouchEnabled
end

local _ImageButton = Instance.new('ImageButton')

_ImageButton.Name = 'SprintButton'
_ImageButton.Image = 'https://www.roblox.com/asset/?id=132640025048316'
_ImageButton.BackgroundTransparency = 1
_ImageButton.BorderSizePixel = 0
_ImageButton.Size = UDim2.new(0, 70, 0, 70)
_ImageButton.AnchorPoint = Vector2.new(1, 1)
_ImageButton.Position = UDim2.new(1, -20, 1, -20)
_ImageButton.Parent = _ScreenGui
_ImageButton.Visible = not _KeyboardEnabled
_ImageButton.AutoButtonColor = false

if not _KeyboardEnabled then
    local u77 = false
    local u78 = nil
    local u79 = nil
    local u80 = nil

    local function u83(p81)
        local v82 = p81.Position - u79

        _ImageButton.Position = UDim2.new(math.clamp(u80.X.Scale + v82.X / _ImageButton.Parent.AbsoluteSize.X, 0, 1), 0, math.clamp(u80.Y.Scale + v82.Y / _ImageButton.Parent.AbsoluteSize.Y, 0, 1), 0)
    end

    _ImageButton.InputBegan:Connect(function(p84)
        if p84.UserInputType == Enum.UserInputType.MouseButton1 or p84.UserInputType == Enum.UserInputType.Touch then
            u77 = true
            u79 = p84.Position
            u80 = _ImageButton.Position

            p84.Changed:Connect(function()
                if p84.UserInputState == Enum.UserInputState.End then
                    u77 = false
                end
            end)
        end
    end)
    _ImageButton.InputChanged:Connect(function(p85)
        if p85.UserInputType == Enum.UserInputType.MouseMovement or p85.UserInputType == Enum.UserInputType.Touch then
            u78 = p85
        end
    end)
    _UserInputService.InputChanged:Connect(function(p86)
        if p86 == u78 and u77 then
            u83(p86)
        end
    end)
    _ImageButton.MouseButton1Click:Connect(function()
        if u66 > 0 then
            u70 = not u70
            _ImageButton.ImageColor3 = u70 and Color3.fromRGB(0, 170, 255) or Color3.new(1, 1, 1)
        end
    end)
end

_UserInputService.InputBegan:Connect(function(p87, p88)
    if not p88 then
        if p87.KeyCode == Enum.KeyCode.LeftShift and (_KeyboardEnabled and u66 > 0) then
            u70 = true
        end
    end
end)
_UserInputService.InputEnded:Connect(function(p89, p90)
    if not p90 then
        if p89.KeyCode == Enum.KeyCode.LeftShift and _KeyboardEnabled then
            u70 = false
        end
    end
end)

local _Frame = Instance.new('Frame')

_Frame.Name = 'StaminaFrame'
_Frame.AnchorPoint = Vector2.new(0, 1)
_Frame.Position = UDim2.new(0, 10, 1, -10)
_Frame.Size = UDim2.new(0, 150, 0, 15)
_Frame.BackgroundColor3 = Color3.new(0, 0, 0)
_Frame.BorderSizePixel = 0
_Frame.Parent = _ScreenGui

local _Frame2 = Instance.new('Frame')

_Frame2.Name = 'StaminaBar'
_Frame2.BackgroundColor3 = Color3.new(1, 1, 1)
_Frame2.BorderSizePixel = 0
_Frame2.Size = UDim2.new(1, 0, 1, 0)
_Frame2.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Name = 'StaminaText'
_TextLabel.Size = UDim2.new(0, 80, 1, 0)
_TextLabel.Position = UDim2.new(1, 10, 0, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.TextColor3 = Color3.new(1, 1, 1)
_TextLabel.Font = Enum.Font.SourceSansBold
_TextLabel.TextSize = 18
_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel.Text = string.format('%d / %d', u66, u65)
_TextLabel.Parent = _Frame

local function u101()
    local v94 = 1

    if u70 then
        v94 = u69 or v94
    end

    local v95, v96, v97 = ipairs(u17)

    while true do
        local v98

        v97, v98 = v95(v96, v97)

        if v97 == nil then
            break
        end

        local v99 = v98.track.Speed or 1
        local v100 = v99 + (v94 - v99) * 0.1

        v98.track:AdjustSpeed(v100)
    end
end

_RunService.Heartbeat:Connect(function(p102)
    local v103 = _Humanoid.MoveDirection.Magnitude > 0

    if u70 and (u66 > 0 and v103) then
        _Humanoid.WalkSpeed = u72
        u66 = math.max(u66 - u67 * p102, 0)

        if u66 == 0 then
            u70 = false
            _ImageButton.ImageColor3 = Color3.new(1, 1, 1)
            _Humanoid.WalkSpeed = u71
        end
    else
        _Humanoid.WalkSpeed = u71
        u66 = math.min(u66 + u68 * p102, u65)
    end

    local v104 = u66 / u65

    _Frame2.Size = UDim2.new(v104, 0, 1, 0)
    _TextLabel.Text = string.format('%d / %d', math.floor(u66), u65)

    u101()
end)
_LocalPlayer.CharacterRemoving:Connect(function()
    if _ScreenGui then
        _ScreenGui:Destroy()
    end
end)

local _Players2 = game:GetService('Players')
local _RunService2 = game:GetService('RunService')
local _Debris = game:GetService('Debris')
local _TweenService = game:GetService('TweenService')
local _LocalPlayer2 = _Players2.LocalPlayer
local u110 = _LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()
local v111 = u110
local u112 = u110.WaitForChild(v111, 'Humanoid')
local u113 = 'rbxassetid://129967478'
local u114 = {
    'rbxassetid://137599783866468',
    'rbxassetid://129911400031350',
}
local u115 = 'rbxassetid://136678976484766'
local u116 = {
    'rbxassetid://118512462005633',
    'rbxassetid://91773092849340',
}
local u117 = 'rbxassetid://111130120943737'
local u118 = 'rbxassetid://104859502529902'
local u119 = 'rbxassetid://7028556002'
local _Tool = Instance.new('Tool')

_Tool.Name = 'Walkspeed Override'
_Tool.RequiresHandle = false
_Tool.TextureId = 'https://www.roblox.com/asset/?id=95769134819237'
_Tool.Parent = _LocalPlayer2:WaitForChild('Backpack')

local u121 = false
local u122 = false
local u123 = nil
local u124 = nil
local u125 = nil

local function u129(p126, p127)
    local _Sound = Instance.new('Sound')

    _Sound.SoundId = p126
    _Sound.Looped = false
    _Sound.Volume = 1
    _Sound.Parent = p127

    _Sound:Play()
    _Debris:AddItem(_Sound, 5)

    return _Sound
end
local function u131(p130)
    if p130 and (p130:FindFirstChild('Humanoid') and (p130:IsA('Model') and p130 ~= u110)) then
        return not _Players2:GetPlayerFromCharacter(p130)
    else
        return false
    end
end
local function u138(p132)
    local v133, v134, v135 = pairs(p132:GetDescendants())

    while true do
        local v136

        v135, v136 = v133(v134, v135)

        if v135 == nil then
            break
        end
        if v136:IsA('BasePart') then
            local _Fire = Instance.new('Fire', v136)

            _Fire.Heat = 10
            _Fire.Size = 6
            _Fire.Color = Color3.fromRGB(255, 100, 0)
            _Fire.SecondaryColor = Color3.fromRGB(0, 0, 0)

            _Debris:AddItem(_Fire, 3)
        end
    end
end
local function u142(p139)
    local _Humanoid2 = p139:FindFirstChild('Humanoid')

    if _Humanoid2 then
        _Humanoid2.Health = 0
    end

    local _HumanoidRootPart = p139:FindFirstChild('HumanoidRootPart')

    if _HumanoidRootPart then
        _TweenService:Create(_HumanoidRootPart, TweenInfo.new(1, Enum.EasingStyle.Linear), {
            Position = _HumanoidRootPart.Position - Vector3.new(0, 10, 0),
        }):Play()
    end
end
local function u151()
    local v143, v144, v145 = ipairs({
        {
            Id = 'rbxassetid://243662996',
            Fade = 0.2,
            Pos = 0,
            Speed = 1.3,
            Duration = 1,
        },
        {
            Id = 'rbxassetid://243641880',
            Fade = 0.5,
            Pos = 0.5,
            Speed = 1,
            Duration = 1,
        },
        {
            Id = 'rbxassetid://94097701',
            Fade = 0.5,
            Pos = 0,
            Speed = 0.9,
            Duration = 0.5,
        },
        {
            Id = 'rbxassetid://218504594',
            Fade = 0.5,
            Pos = 0,
            Speed = 1,
            Duration = 1,
        },
    })

    while true do
        local u146

        v145, u146 = v143(v144, v145)

        if v145 == nil then
            break
        end

        local _Animation4 = Instance.new('Animation')

        _Animation4.AnimationId = u146.Id

        local u148 = u112:LoadAnimation(_Animation4)
        local v149 = u148

        u148.Play(v149, u146.Fade)

        u148.TimePosition = u146.Pos

        local v150 = u148

        u148.AdjustSpeed(v150, u146.Speed)
        task.delay(u146.Duration, function()
            u148:Stop(u146.Fade)
        end)
    end
end
local function u156()
    local v152 = u110:FindFirstChild('RightHand') or u110:FindFirstChild('Right Arm')

    if v152 then
        local v153 = game:GetObjects(u119)[1]

        if v153 then
            v153.Parent = v152

            local v154 = not v153:IsA('Model') or v153.PrimaryPart or (v153:FindFirstChildWhichIsA('BasePart') or v153)

            if v154 then
                if v153:IsA('Tool') and v153:FindFirstChild('Handle') then
                    v154 = v153.Handle
                end

                v154.Anchored = false
                v154.CFrame = v152.CFrame * CFrame.Angles(0, math.rad(180), -180) * CFrame.new(-1, 0.5, 1.4)

                local _WeldConstraint = Instance.new('WeldConstraint')

                _WeldConstraint.Part0 = v152
                _WeldConstraint.Part1 = v154
                _WeldConstraint.Parent = v154

                _Debris:AddItem(v153, 3)
            end
        else
            return
        end
    else
        return
    end
end
local function u160(p157)
    local _Part = Instance.new('Part')

    _Part.Size = Vector3.new(1, 1, 1)
    _Part.Anchored = true
    _Part.CanCollide = false
    _Part.Transparency = 1
    _Part.Position = p157
    _Part.Parent = workspace

    local _ParticleEmitter = Instance.new('ParticleEmitter')

    _ParticleEmitter.Texture = 'rbxasset://textures/particles/sparkles_main.dds'
    _ParticleEmitter.Color = ColorSequence.new(Color3.new(1, 1, 1))
    _ParticleEmitter.LightEmission = 1
    _ParticleEmitter.Rate = 100
    _ParticleEmitter.Lifetime = NumberRange.new(0.3)
    _ParticleEmitter.Speed = NumberRange.new(15, 25)
    _ParticleEmitter.SpreadAngle = Vector2.new(360, 360)
    _ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 2),
        NumberSequenceKeypoint.new(1, 0),
    })
    _ParticleEmitter.Parent = _Part

    _ParticleEmitter:Emit(20)
    _Debris:AddItem(_Part, 1)
end
local function u161()
    u121 = false

    if u123 then
        u123:Disconnect()
    end
    if u124 then
        u124:Stop()
    end

    u112.WalkSpeed = 16
end
local function u174()
    u121 = true
    u125 = tick()

    local _Animation5 = Instance.new('Animation')

    _Animation5.AnimationId = u113

    local u163 = u112:LoadAnimation(_Animation5)

    u163.Looped = true

    u163:Play()

    u124 = u129(u114[math.random(1, #u114)], u110)
    u112.WalkSpeed = 60

    local v164 = u110:FindFirstChild('Torso') or u110:FindFirstChild('UpperTorso')

    if v164 then
        local _Attachment = Instance.new('Attachment', v164)
        local _Attachment2 = Instance.new('Attachment', v164)

        _Attachment.Position = Vector3.new(0, 1.5, 0)
        _Attachment2.Position = Vector3.new(0, -1.5, 0)

        local _Trail = Instance.new('Trail')

        _Trail.Attachment0 = _Attachment
        _Trail.Attachment1 = _Attachment2
        _Trail.Color = ColorSequence.new(v164.Color)
        _Trail.Lifetime = 0.2
        _Trail.LightEmission = 1
        _Trail.WidthScale = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 2),
            NumberSequenceKeypoint.new(1, 0),
        })
        _Trail.Parent = v164

        task.delay(3, function()
            _Trail.Enabled = false

            _Debris:AddItem(_Trail, 1)
            _Attachment:Destroy()
            _Attachment2:Destroy()
        end)
    end

    local _HumanoidRootPart2 = u110:WaitForChild('HumanoidRootPart')

    u123 = _RunService2.RenderStepped:Connect(function()
        if u121 then
            if tick() - u125 <= 3 then
                _HumanoidRootPart2.CFrame = _HumanoidRootPart2.CFrame * CFrame.new(0, 0, -1)

                local v169, v170, v171 = pairs(workspace:GetPartBoundsInBox(_HumanoidRootPart2.CFrame, Vector3.new(3, 5, 3)))

                while true do
                    local v172

                    v171, v172 = v169(v170, v171)

                    if v171 == nil then
                        break
                    end

                    local _Model = v172:FindFirstAncestorOfClass('Model')

                    if u131(_Model) then
                        u129(u115, u110)
                        u129(u116[math.random(1, #u116)], u110)
                        u138(_Model)
                        u142(_Model)

                        if _Model:FindFirstChild('HumanoidRootPart') then
                            u160(_Model.HumanoidRootPart.Position)
                        end

                        u156()
                        u151()
                        u161()
                        u163:Stop()

                        return
                    end
                    if v172:IsA('BasePart') and not v172:IsDescendantOf(u110) then
                        u129(u118, u110)
                        u161()
                        u163:Stop()

                        return
                    end
                end
            else
                u129(u117, u110)
                u161()
                u163:Stop()
            end
        else
            return
        end
    end)
end

_Tool.Activated:Connect(function()
    if not (u121 or u122) then
        u121 = true
        u122 = true
        _Tool.Enabled = false

        u174()
        task.delay(8, function()
            u122 = false
            u121 = false
            _Tool.Enabled = true
        end)
    end
end)

local _Players3 = game:GetService('Players')
local _Debris2 = game:GetService('Debris')
local _LocalPlayer3 = _Players3.LocalPlayer
local u178 = _LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait()
local v179 = u178
local u180 = u178.WaitForChild(v179, 'Humanoid')
local _Tool2 = Instance.new('Tool')

_Tool2.Name = 'Punch'
_Tool2.RequiresHandle = false
_Tool2.TextureId = 'https://www.roblox.com/asset/?id=90873227244620'
_Tool2.Parent = _LocalPlayer3:WaitForChild('Backpack')

local u182 = false

local function u184()
    local _Sound2 = Instance.new('Sound')

    _Sound2.SoundId = 'rbxassetid://85747753544264'
    _Sound2.Volume = 1
    _Sound2.Looped = false
    _Sound2.Parent = u178:FindFirstChild('HumanoidRootPart') or u178

    _Sound2:Play()
    _Debris2:AddItem(_Sound2, 3)
end
local function u197()
    local _Animation6 = Instance.new('Animation')

    _Animation6.AnimationId = 'rbxassetid://207107855'

    local u186 = u180:LoadAnimation(_Animation6)
    local v187 = u186

    u186.Play(v187, 0.1)

    u186.TimePosition = 0

    local v188 = u186

    u186.AdjustSpeed(v188, 0.5)
    task.delay(1, function()
        u186:Stop(0.1)
    end)

    local _Animation7 = Instance.new('Animation')

    _Animation7.AnimationId = 'rbxassetid://188853932'

    local u190 = u180:LoadAnimation(_Animation7)
    local v191 = u190

    u190.Play(v191, 0.2)

    u190.TimePosition = 0

    local v192 = u190

    u190.AdjustSpeed(v192, 1)
    task.delay(1, function()
        u190:Stop(0.2)
    end)

    local _Animation8 = Instance.new('Animation')

    _Animation8.AnimationId = 'rbxassetid://233036587'

    local u194 = u180:LoadAnimation(_Animation8)
    local v195 = u194

    u194.Play(v195, 0.3)

    u194.TimePosition = 0

    local v196 = u194

    u194.AdjustSpeed(v196, 0.4)
    task.delay(0.2, function()
        u194:Stop(0.3)
    end)
end
local function u206()
    local _HumanoidRootPart3 = u178:FindFirstChild('HumanoidRootPart')

    if _HumanoidRootPart3 then
        local v199, v200, v201 = ipairs(workspace:GetDescendants())

        while true do
            local v202

            v201, v202 = v199(v200, v201)

            if v201 == nil then
                break
            end

            local v203 = v202:IsA('BasePart') and v202:FindFirstAncestorOfClass('Model') or nil

            if v203 and (v203 ~= u178 and v203:FindFirstChild('Humanoid')) then
                local _Humanoid3 = v203:FindFirstChild('Humanoid')
                local _HumanoidRootPart4 = v203:FindFirstChild('HumanoidRootPart')

                if _Humanoid3 and (_HumanoidRootPart4 and (not _Players3:GetPlayerFromCharacter(v203) and (_HumanoidRootPart3.Position - _HumanoidRootPart4.Position).Magnitude <= 5)) then
                    _Humanoid3:TakeDamage(20)
                end
            end
        end
    end
end

_Tool2.Activated:Connect(function()
    if not u182 then
        u182 = true
        _Tool2.Enabled = false

        u184()
        u197()
        task.wait(0.2)
        u206()
        task.delay(2, function()
            u182 = false
            _Tool2.Enabled = true
        end)
    end
end)

local _Players4 = game:GetService('Players')
local _TweenService2 = game:GetService('TweenService')
local _Debris3 = game:GetService('Debris')
local _RunService3 = game:GetService('RunService')
local _LocalPlayer4 = _Players4.LocalPlayer
local u212 = _LocalPlayer4.Character or _LocalPlayer4.CharacterAdded:Wait()
local _Tool3 = Instance.new('Tool')

_Tool3.Name = 'Pizza Delivery'
_Tool3.RequiresHandle = false
_Tool3.TextureId = 'http://www.roblox.com/asset/?id=129376879745624'
_Tool3.Parent = _LocalPlayer4:WaitForChild('Backpack')

local u214 = {
    'http://www.roblox.com/asset/?id=81547863237038',
    'http://www.roblox.com/asset/?id=94262129366372',
    'http://www.roblox.com/asset/?id=137669567470321',
    'http://www.roblox.com/asset/?id=130256686795578',
}
local u215 = {
    'http://www.roblox.com/asset/?id=108040909444723',
    'http://www.roblox.com/asset/?id=112464343982876',
}

local function u223(p216, p217, p218, p219)
    local _Humanoid4 = u212:WaitForChild('Humanoid')

    u212:WaitForChild('HumanoidRootPart')

    local _Animation9 = Instance.new('Animation')

    _Animation9.AnimationId = 'rbxassetid://' .. p216

    local u222 = _Humanoid4:LoadAnimation(_Animation9)

    u222:Play(0.5)

    u222.TimePosition = p217 or 0

    u222:AdjustSpeed(p218 or 1)
    task.delay(p219 or 1, function()
        u222:Stop(0.5)
    end)

    return u222
end
local function u229()
    u223(2954124238, 0, 1, 1)
    u223(287325678, 0.5, 0, 1)
    u223(204295235, 1.5, 0, 1)
    task.spawn(function()
        local v224 = u223(180436334, 0, 0.01)
        local _HumanoidRootPart5 = u212:WaitForChild('HumanoidRootPart')
        local _CFrame = _HumanoidRootPart5.CFrame
        local v227 = tick()

        while tick() - v227 < 1.3 do
            task.wait()

            _HumanoidRootPart5.CFrame = _CFrame * CFrame.Angles(math.rad(-35), 0, 0) * CFrame.new(0, -0.5, 0)

            local _zero = Vector3.zero

            _HumanoidRootPart5.RotVelocity = Vector3.zero
            _HumanoidRootPart5.Velocity = _zero
        end

        v224:Stop()
    end)
end
local function u255()
    local _Model2 = Instance.new('Model')

    _Model2.Name = _LocalPlayer4.Name .. '_Clone'

    local v231 = {
        {
            'Head',
            Vector3.new(2, 1, 1),
        },
        {
            'Torso',
            Vector3.new(2, 2, 1),
        },
        {
            'Left Arm',
            Vector3.new(1, 2, 1),
        },
        {
            'Right Arm',
            Vector3.new(1, 2, 1),
        },
        {
            'Left Leg',
            Vector3.new(1, 2, 1),
        },
        {
            'Right Leg',
            Vector3.new(1, 2, 1),
        },
    }
    local v232 = u212
    local v233 = {
        Head = v232:FindFirstChild('Head') and v232.Head.BrickColor or BrickColor.Gray(),
        Torso = v232:FindFirstChild('Torso') and v232.Torso.BrickColor or BrickColor.Gray(),
        ['Left Arm'] = v232:FindFirstChild('Left Arm') and v232['Left Arm'].BrickColor or BrickColor.Gray(),
        ['Right Arm'] = v232:FindFirstChild('Right Arm') and v232['Right Arm'].BrickColor or BrickColor.Gray(),
        ['Left Leg'] = v232:FindFirstChild('Left Leg') and v232['Left Leg'].BrickColor or BrickColor.Gray(),
        ['Right Leg'] = v232:FindFirstChild('Right Leg') and v232['Right Leg'].BrickColor or BrickColor.Gray(),
    }
    local v234, v235, v236 = ipairs(v231)

    local function v242(p237, p238, p239)
        local _Part2 = Instance.new('Part')

        _Part2.Name = p237
        _Part2.Size = p238
        _Part2.Anchored = false
        _Part2.CanCollide = true
        _Part2.Massless = false
        _Part2.BrickColor = p239
        _Part2.TopSurface = Enum.SurfaceType.Smooth
        _Part2.BottomSurface = Enum.SurfaceType.Smooth

        if p237 == 'Head' then
            local _SpecialMesh = Instance.new('SpecialMesh', _Part2)

            _SpecialMesh.MeshType = Enum.MeshType.Head
            _SpecialMesh.Scale = Vector3.new(1.23, 1.23, 1.23)
        end

        return _Part2
    end

    local v243 = {}

    while true do
        local v244

        v236, v244 = v234(v235, v236)

        if v236 == nil then
            break
        end

        local v245 = v244[1]
        local v246 = v242(v245, v244[2], v233[v245])

        v246.Parent = _Model2
        v243[v245] = v246
    end

    local function v251(p247, p248, p249)
        local _WeldConstraint2 = Instance.new('WeldConstraint')

        _WeldConstraint2.Part0 = p247
        _WeldConstraint2.Part1 = p248
        _WeldConstraint2.Parent = p247
        p248.CFrame = p247.CFrame * (p249 or CFrame.new())
    end

    local _Torso = v243.Torso

    v251(_Torso, v243.Head, CFrame.new(0, 1.5, 0))
    v251(_Torso, v243['Left Arm'], CFrame.new(-1.5, 0, 0))
    v251(_Torso, v243['Right Arm'], CFrame.new(1.5, 0, 0))
    v251(_Torso, v243['Left Leg'], CFrame.new(-0.5, -2, 0))
    v251(_Torso, v243['Right Leg'], CFrame.new(0.5, -2, 0))

    _Torso.Name = 'HumanoidRootPart'

    local _Humanoid5 = Instance.new('Humanoid')

    _Humanoid5.Health = 100
    _Humanoid5.MaxHealth = 100
    _Humanoid5.WalkSpeed = 16
    _Humanoid5.NameDisplayDistance = 0
    _Humanoid5.HealthDisplayDistance = 0
    _Humanoid5.Parent = _Model2

    local _BoolValue = Instance.new('BoolValue')

    _BoolValue.Name = 'IsClone'
    _BoolValue.Parent = _Model2
    _Model2.PrimaryPart = _Torso

    return _Model2
end
local function u261(p256)
    if p256 and (p256:FindFirstChildOfClass('Humanoid') and not p256:FindFirstChild('Burning')) then
        Instance.new('BoolValue', p256).Name = 'Burning'

        local _Humanoid6 = p256:FindFirstChildOfClass('Humanoid')

        if _Humanoid6 then
            _Humanoid6.Died:Connect(function()
                local _Burning = p256:FindFirstChild('Burning')

                if _Burning then
                    _Burning:Destroy()
                end
            end)
        end

        local _Sound3 = Instance.new('Sound', p256:FindFirstChild('HumanoidRootPart') or p256)

        _Sound3.SoundId = u215[math.random(1, #u215)]
        _Sound3.Volume = 3

        _Sound3:Play()
        _Debris3:AddItem(_Sound3, 4)

        local _Fire2 = Instance.new('Fire')

        _Fire2.Size = 5
        _Fire2.Heat = 10
        _Fire2.Parent = p256:FindFirstChild('HumanoidRootPart') or p256

        _Debris3:AddItem(_Fire2, 3)

        _Humanoid6.Health = 0
    end
end
local function u277(p262)
    local _Humanoid7 = p262:FindFirstChildOfClass('Humanoid')
    local _HumanoidRootPart6 = p262:FindFirstChild('HumanoidRootPart')

    if _Humanoid7 and _HumanoidRootPart6 then
        local u265 = tick()
        local u266 = nil

        u266 = _RunService3.Heartbeat:Connect(function()
            if p262 and p262.Parent then
                if tick() - u265 <= 20 then
                    local _huge = math.huge
                    local v268, v269, v270 = pairs(workspace:GetDescendants())
                    local v271 = nil

                    while true do
                        local v272

                        v270, v272 = v268(v269, v270)

                        if v270 == nil then
                            break
                        end
                        if v272:IsA('Model') and (v272 ~= p262 and (v272 ~= u212 and not v272:FindFirstChild('IsClone'))) and not _Players4:GetPlayerFromCharacter(v272) then
                            local _Humanoid8 = v272:FindFirstChildOfClass('Humanoid')
                            local _HumanoidRootPart7 = v272:FindFirstChild('HumanoidRootPart')

                            if _Humanoid8 and (_HumanoidRootPart7 and (_Humanoid8.Health > 0 and not v272:FindFirstChild('Burning'))) then
                                local _Magnitude = (_HumanoidRootPart7.Position - _HumanoidRootPart6.Position).Magnitude

                                if _Magnitude < _huge then
                                    v271 = v272
                                    _huge = _Magnitude
                                end
                            end
                        end
                    end

                    local v276 = v271 and v271:FindFirstChild('HumanoidRootPart')

                    if v276 then
                        _Humanoid7:MoveTo(v276.Position)

                        if (v276.Position - _HumanoidRootPart6.Position).Magnitude < 4 then
                            u261(v271)
                            p262:Destroy()
                            u266:Disconnect()
                        end
                    end
                else
                    p262:Destroy()
                    u266:Disconnect()
                end
            else
                u266:Disconnect()

                return
            end
        end)

        _Debris3:AddItem(p262, 20)
    end
end

local u278 = false

_Tool3.Activated:Connect(function()
    if not u278 then
        u278 = true

        u229()

        local _Sound4 = Instance.new('Sound', workspace)

        _Sound4.SoundId = u214[math.random(1, #u214)]
        _Sound4.Volume = 3

        _Sound4:Play()
        _Debris3:AddItem(_Sound4, 5)

        for v280 = 1, 2 do
            local v281 = u255()

            v281.Parent = workspace

            local v282 = Vector3.new(v280 == 1 and -5 or 5, -1, -4)
            local _HumanoidRootPart8 = u212:FindFirstChild('HumanoidRootPart')
            local v284 = _HumanoidRootPart8 and _HumanoidRootPart8.Position + v282 or Vector3.new(0, 5, 0)

            v281:SetPrimaryPartCFrame(CFrame.new(v284 - Vector3.new(0, 4, 0)))

            local v285 = {
                CFrame = CFrame.new(v284),
            }

            _TweenService2:Create(v281.PrimaryPart, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v285):Play()
            u277(v281)
        end

        task.delay(10, function()
            u278 = false
        end)
    end
end)

local _Players5 = game:GetService('Players')
local _Debris4 = game:GetService('Debris')
local _LocalPlayer5 = _Players5.LocalPlayer
local u289 = _LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:Wait()
local v290 = u289
local u291 = u289.WaitForChild(v290, 'Humanoid')
local _Tool4 = Instance.new('Tool')

_Tool4.Name = 'Corrupt Nature'
_Tool4.RequiresHandle = false
_Tool4.TextureId = 'https://www.roblox.com/asset/?id=87036098416335'
_Tool4.Parent = _LocalPlayer5:WaitForChild('Backpack')

local u293 = false

local function u304()
    local _HumanoidRootPart9 = u289:FindFirstChild('HumanoidRootPart')

    if _HumanoidRootPart9 then
        local _Part3 = Instance.new('Part')

        _Part3.Size = Vector3.new(1.5, 1.5, 1.5)
        _Part3.Position = _HumanoidRootPart9.Position + Vector3.new(0, 0.5, 0)
        _Part3.BrickColor = BrickColor.new('Medium stone grey')
        _Part3.Material = Enum.Material.Plastic
        _Part3.Anchored = false
        _Part3.CanCollide = false
        _Part3.Name = 'CorruptBrick'
        _Part3.Parent = workspace

        local _BodyVelocity = Instance.new('BodyVelocity')

        _BodyVelocity.Velocity = _HumanoidRootPart9.CFrame.LookVector * 100
        _BodyVelocity.MaxForce = Vector3.new(100000, 100000, 100000)
        _BodyVelocity.Parent = _Part3

        local _BodyAngularVelocity = Instance.new('BodyAngularVelocity')

        _BodyAngularVelocity.AngularVelocity = Vector3.new(10, 10, 10) * math.pi
        _BodyAngularVelocity.MaxTorque = Vector3.new(100000, 100000, 100000)
        _BodyAngularVelocity.Parent = _Part3

        local u298 = {}

        _Part3.Touched:Connect(function(p299)
            local _Model3 = p299:FindFirstAncestorOfClass('Model')

            if _Model3 and (_Model3 ~= u289 and (_Model3:FindFirstChild('Humanoid') and not u298[_Model3])) then
                if _Players5:GetPlayerFromCharacter(_Model3) then
                    return
                end

                u298[_Model3] = true

                local _Humanoid9 = _Model3.Humanoid

                if _Humanoid9 and _Humanoid9.Health > 0 then
                    _Humanoid9:TakeDamage(50)

                    local _Fire3 = Instance.new('Fire')

                    _Fire3.Heat = 15
                    _Fire3.Size = 8
                    _Fire3.Parent = _Model3:FindFirstChild('HumanoidRootPart') or _Model3:FindFirstChildWhichIsA('BasePart')

                    _Debris4:AddItem(_Fire3, 5)

                    for v303 = 1, 3 do
                        task.delay(v303 * 2, function()
                            if _Humanoid9 and _Humanoid9.Health > 0 then
                                _Humanoid9:TakeDamage(10)
                            end
                        end)
                    end
                end
            end
        end)
        _Debris4:AddItem(_Part3, 5)
    end
end
local function u306()
    local _Sound5 = Instance.new('Sound')

    _Sound5.SoundId = 'rbxassetid://71318435938517'
    _Sound5.Volume = 1
    _Sound5.Looped = false
    _Sound5.Parent = u289:FindFirstChild('HumanoidRootPart') or u289

    _Sound5:Play()
    _Debris4:AddItem(_Sound5, 3)
end
local function v324()
    if not u293 then
        u293 = true
        _Tool4.Enabled = false

        u306()

        local _Animation10 = Instance.new('Animation')

        _Animation10.AnimationId = 'rbxassetid://218508052'

        local u308 = u291:LoadAnimation(_Animation10)
        local u309 = 0.5
        local v310 = u308

        u308.Play(v310, u309)

        u308.TimePosition = 0.1

        local v311 = u308

        u308.AdjustSpeed(v311, 0.9)
        task.delay(1, function()
            u308:Stop(u309)
        end)

        local _Animation11 = Instance.new('Animation')

        _Animation11.AnimationId = 'rbxassetid://233329237'

        local u313 = u291:LoadAnimation(_Animation11)
        local v314 = u313

        u313.Play(v314, u309)

        u313.TimePosition = 0

        local v315 = u313

        u313.AdjustSpeed(v315, 0.6)
        task.delay(1, function()
            u313:Stop(u309)
        end)
        wait(0.5)

        local _Animation12 = Instance.new('Animation')

        _Animation12.AnimationId = 'rbxassetid://218504594'

        local u317 = u291:LoadAnimation(_Animation12)
        local v318 = u317

        u317.Play(v318, u309)

        u317.TimePosition = 0.9

        local v319 = u317

        u317.AdjustSpeed(v319, -1)
        task.delay(1, function()
            u317:Stop(u309)
        end)

        local _Animation13 = Instance.new('Animation')

        _Animation13.AnimationId = 'rbxassetid://209875013'

        local u321 = u291:LoadAnimation(_Animation13)
        local v322 = u321

        u321.Play(v322, u309)

        u321.TimePosition = 0

        local v323 = u321

        u321.AdjustSpeed(v323, 1)
        task.delay(1, function()
            u321:Stop(u309)
        end)
        wait(0.8)
        u304()
        task.delay(5, function()
            u293 = false
            _Tool4.Enabled = true
        end)
    end
end

_Tool4.Activated:Connect(v324)
