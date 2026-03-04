
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'Made by KenjakuTSB yt',
    Text = 'discord.gg/8VPE8quf3c',
    Duration = 30,
    Icon = 'rbxassetid://15694209259',
})

local _Players = game:GetService('Players')
local _Workspace = game:GetService('Workspace')
local _LocalPlayer = _Players.LocalPlayer
local _HumanoidRootPart = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')

local function u8()
    local _Part = Instance.new('Part')

    _Part.Size = Vector3.new(0.1, 0.1, 0.1)
    _Part.Shape = Enum.PartType.Ball
    _Part.Color = Color3.fromRGB(255, 0, 0)
    _Part.Anchored = true
    _Part.CanCollide = false
    _Part.Parent = _Workspace

    local _LookVector = _HumanoidRootPart.CFrame.LookVector

    _Part.Position = _HumanoidRootPart.Position + _LookVector * 5

    local _ParticleEmitter = Instance.new('ParticleEmitter')

    _ParticleEmitter.Parent = _Part
    _ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
    _ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
    _ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(241, 162, 249), Color3.fromRGB(154, 210, 209), Color3.fromRGB(154, 210, 209))
    _ParticleEmitter.Lifetime = NumberRange.new(0.3, 0.6)
    _ParticleEmitter.Texture = 'rbxassetid://13856026435'
    _ParticleEmitter.Rotation = NumberRange.new(0, 360)
    _ParticleEmitter.RotSpeed = NumberRange.new(60, 360)
    _ParticleEmitter.Rate = 1
    _ParticleEmitter.LightEmission = 0.5
    _ParticleEmitter.Speed = NumberRange.new(0.1, 3)
    _ParticleEmitter.LockedToPart = true
    _ParticleEmitter.Size = NumberSequence.new(4)

    _ParticleEmitter:Emit(5)
    delay(0.8, function()
        _Part:Destroy()
    end)
end

local u9 = game.Players.LocalPlayer:GetMouse()
local _Tool = Instance.new('Tool')

_Tool.RequiresHandle = false
_Tool.Name = 'Limitless Cursed Technique'

local u11 = 'rbxassetid://17292579443'

local function u16(p12)
    local _Humanoid = p12:FindFirstChildOfClass('Humanoid')

    if _Humanoid then
        local _Animation = Instance.new('Animation')

        _Animation.AnimationId = u11

        local v15 = _Humanoid:LoadAnimation(_Animation)

        v15:Play()

        return v15
    end
end
local function u21()
    local _LocalPlayer2 = game.Players.LocalPlayer
    local _ScreenGui = Instance.new('ScreenGui', _LocalPlayer2.PlayerGui)
    local _ImageLabel = Instance.new('ImageLabel')

    _ImageLabel.Size = UDim2.new(1, 0, 1, 0)
    _ImageLabel.Position = UDim2.new(0, 0, 0, 0)
    _ImageLabel.Image = 'rbxassetid://18758031029'
    _ImageLabel.BackgroundTransparency = 1
    _ImageLabel.ImageTransparency = 0
    _ImageLabel.Parent = _ScreenGui

    for v20 = 0.5, 1, 0.05 do
        wait(0.001)

        _ImageLabel.ImageTransparency = v20
    end

    _ScreenGui:Destroy()
end

local u22 = true
local u23 = 15

_Tool.Activated:Connect(function()
    if u22 then
        local _Character = game.Players.LocalPlayer.Character

        if _Character then
            u16(_Character)
            wait(0.5)

            local v25 = u9.Hit + Vector3.new(0, 2.5, 0)
            local v26 = CFrame.new(v25.X, v25.Y, v25.Z)

            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v26

            local v27, v28, v29 = ipairs({
                'rbxassetid://2612674531',
                'rbxassetid://12697200119',
                'rbxassetid://17173354974',
            })

            while true do
                local v30

                v29, v30 = v27(v28, v29)

                if v29 == nil then
                    break
                end

                local _Sound = Instance.new('Sound')

                _Sound.SoundId = v30
                _Sound.Volume = 1
                _Sound.Parent = workspace

                _Sound:Play()
            end

            local v32 = game.ReplicatedStorage.Resources.KJEffects.SpinningSmoke.Smoke:Clone()

            v32.Parent = game.Players.LocalPlayer.Character.Torso

            local v33, v34, v35 = ipairs(v32:GetChildren())

            while true do
                local v36

                v35, v36 = v33(v34, v35)

                if v35 == nil then
                    break
                end
                if v36:IsA('ParticleEmitter') then
                    v36:Emit(100)
                end
            end

            local _Character2 = game.Players.LocalPlayer.Character

            if _Character2 then
                local v38 = game.ReplicatedStorage.Resources.KJEffects.tpthing:Clone()

                v38.Rate = 10
                v38.Parent = _Character2['Left Arm']

                local v39, v40, v41 = ipairs(v38:GetChildren())

                while true do
                    local v42

                    v41, v42 = v39(v40, v41)

                    if v41 == nil then
                        break
                    end
                    if v42:IsA('ParticleEmitter') then
                        v42.Color = ColorSequence.new(Color3.fromRGB(0, 0, 0))

                        v42:Emit(100)
                    end
                end

                u21()
                v38:Destroy()
            end

            u22 = false

            wait(u23)

            u22 = true
        end
    else
        return
    end
end)

_Tool.Parent = game.Players.LocalPlayer.Backpack

local _Players2 = game:GetService('Players')
local _Workspace2 = game:GetService('Workspace')
local _LocalPlayer3 = _Players2.LocalPlayer
local _HumanoidRootPart2 = (_LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')

local function u50()
    local _Part2 = Instance.new('Part')

    _Part2.Size = Vector3.new(1, 1, 1)
    _Part2.Shape = Enum.PartType.Ball
    _Part2.Transparency = 1
    _Part2.Color = Color3.fromRGB(255, 0, 0)
    _Part2.Anchored = true
    _Part2.CanCollide = false
    _Part2.Parent = _Workspace2

    local v48 = Vector3.new(0, 5, 5)

    _Part2.Position = _HumanoidRootPart2.Position + _HumanoidRootPart2.CFrame:VectorToWorldSpace(v48)

    local _ParticleEmitter2 = Instance.new('ParticleEmitter')

    _ParticleEmitter2.Parent = _Part2
    _ParticleEmitter2.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))
    _ParticleEmitter2.Lifetime = NumberRange.new(1)
    _ParticleEmitter2.Rate = 1
    _ParticleEmitter2.Speed = NumberRange.new(0, 0)
    _ParticleEmitter2.Texture = 'rbxassetid://116918831092222'
    _ParticleEmitter2.Size = NumberSequence.new(10)
    _ParticleEmitter2.Rotation = NumberRange.new(-360, 360)
    _ParticleEmitter2.RotSpeed = NumberRange.new(10, 10)

    delay(8.5, function()
        _Part2:Destroy()
    end)
end
local function u66()
    local _PlayerGui = game.Players.LocalPlayer:WaitForChild('PlayerGui')

    local function v59(p52, p53)
        local _Hotbar = _PlayerGui:FindFirstChild('Hotbar')

        if _Hotbar then
            local _Backpack = _Hotbar:FindFirstChild('Backpack')
            local v56 = _Backpack and _Backpack:FindFirstChild('Hotbar')

            if v56 then
                local _Base = v56:FindFirstChild(tostring(p52)).Base
                local v58 = _Base and _Base:FindFirstChild('ToolName')

                if v58 then
                    v58.Text = p53
                end
            end
        end
    end

    v59(1, 'Reversal Red MAX')
    v59(2, 'Lapse Blue MAX')
    v59(3, 'Hollow Purple')
    v59(4, 'Unlimited Void')

    local function v63()
        local _ScreenGui2 = _PlayerGui:FindFirstChild('ScreenGui')

        if _ScreenGui2 then
            local _MagicHealth = _ScreenGui2:FindFirstChild('MagicHealth')
            local v62 = _MagicHealth and _MagicHealth:FindFirstChild('TextLabel')

            if v62 then
                v62.Text = 'Six Eyes'
            end
        end
    end
    local function v65()
        local _Bar = _PlayerGui:WaitForChild('ScreenGui'):WaitForChild('MagicHealth'):WaitForChild('Health'):WaitForChild('Bar'):FindFirstChild('Bar')

        if _Bar then
            _Bar.ImageColor3 = Color3.fromRGB(0, 255, 255)
        end
    end

    _PlayerGui.DescendantAdded:Connect(v63)
    v63()
    v65()
end
local function u81()
    local _PlayerGui2 = game.Players.LocalPlayer:WaitForChild('PlayerGui')

    local function v75(p68, p69)
        local _Hotbar2 = _PlayerGui2:FindFirstChild('Hotbar')

        if _Hotbar2 then
            local _Backpack2 = _Hotbar2:FindFirstChild('Backpack')
            local v72 = _Backpack2 and _Backpack2:FindFirstChild('Hotbar')

            if v72 then
                local _Base2 = v72:FindFirstChild(tostring(p68)).Base
                local v74 = _Base2 and _Base2:FindFirstChild('ToolName')

                if v74 then
                    v74.Text = p69
                end
            end
        end
    end

    v75(1, 'Reversal Red')
    v75(2, 'Rapid Punches')
    v75(3, 'Twofold Kick')
    v75(4, 'Lapse Blue')

    local function v77()
        local _Bar2 = _PlayerGui2:WaitForChild('ScreenGui'):WaitForChild('MagicHealth'):WaitForChild('Health'):WaitForChild('Bar'):FindFirstChild('Bar')

        if _Bar2 then
            _Bar2.ImageColor3 = Color3.fromRGB(0, 255, 255)
        end
    end

    (function()
        local _ScreenGui3 = _PlayerGui2:FindFirstChild('ScreenGui')

        if _ScreenGui3 then
            local _MagicHealth2 = _ScreenGui3:FindFirstChild('MagicHealth')
            local v80 = _MagicHealth2 and _MagicHealth2:FindFirstChild('TextLabel')

            if v80 then
                v80.Text = 'Six Eyes'
            end
        end
    end)()
    v77()
end

u81()

local u82 = 10468665991
local _LocalPlayer4 = game.Players.LocalPlayer
local _Humanoid2 = (_LocalPlayer4.Character or _LocalPlayer4.CharacterAdded:Wait()):WaitForChild('Humanoid')

local function u109()
    local _Humanoid3 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
    local v86, v87, v88 = pairs(_Humanoid3:GetPlayingAnimationTracks())

    while true do
        local v89

        v88, v89 = v86(v87, v88)

        if v88 == nil then
            break
        end

        v89:Stop()
    end

    local _Animation2 = Instance.new('Animation')

    _Animation2.AnimationId = 'rbxassetid://17275150809'

    local v91 = _Humanoid3:LoadAnimation(_Animation2)

    v91:Play()

    local _Sound2 = Instance.new('Sound')

    _Sound2.SoundId = 'rbxassetid://13558438668'
    _Sound2.Volume = 1
    _Sound2.Parent = workspace

    _Sound2:Play()
    v91:AdjustSpeed(1)

    v91.TimePosition = 0

    v91:AdjustSpeed(1)

    local _Players3 = game:GetService('Players')

    game:GetService('RunService')

    local _LocalPlayer5 = _Players3.LocalPlayer
    local _HumanoidRootPart3 = (_LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')

    local function u97()
        local _Part3 = Instance.new('Part')

        _Part3.Size = Vector3.new(1, 1, 1)
        _Part3.BrickColor = BrickColor.new('White')
        _Part3.Material = Enum.Material.Neon
        _Part3.Anchored = true
        _Part3.CanCollide = false

        return _Part3
    end

    (function()
        local v98 = u97()
        local _LookVector2 = _HumanoidRootPart3.CFrame.LookVector

        v98.Position = _HumanoidRootPart3.Position + _LookVector2 * 5
        v98.Parent = workspace

        local _Attachment = Instance.new('Attachment')

        _Attachment.Parent = v98
        _Attachment.Name = 'ReversalRedProjectile'

        local _ParticleEmitter3 = Instance.new('ParticleEmitter')

        _ParticleEmitter3.Brightness = 1000
        _ParticleEmitter3.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0)),
            ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0)),
        })
        _ParticleEmitter3.Drag = 3
        _ParticleEmitter3.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
        _ParticleEmitter3.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
        _ParticleEmitter3.Lifetime = NumberRange.new(0.5, 0.5)
        _ParticleEmitter3.LightEmission = 0
        _ParticleEmitter3.LockedToPart = true
        _ParticleEmitter3.Rate = 500
        _ParticleEmitter3.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 2),
            NumberSequenceKeypoint.new(1, 2),
        })
        _ParticleEmitter3.Speed = NumberRange.new(0, 0)
        _ParticleEmitter3.Texture = 'rbxassetid://8733226116'
        _ParticleEmitter3.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.2, 0.5),
            NumberSequenceKeypoint.new(0.5, 0.5),
            NumberSequenceKeypoint.new(0.8, 0.5),
            NumberSequenceKeypoint.new(1, 1),
        })
        _ParticleEmitter3.ZOffset = -1
        _ParticleEmitter3.Parent = _Attachment

        local v102 = 0

        while v102 < 0.3 do
            v98.Position = v98.Position + _LookVector2 * 2
            v98.CFrame = v98.CFrame * CFrame.Angles(0, math.rad(120), 0)
            v102 = v102 + 0.016666666666666666

            wait(0.016666666666666666)
        end

        local v103 = game.ReplicatedStorage.Resources.KJEffects.ImpactEffect2.Attachment:Clone()

        v103.Parent = v98

        local v104, v105, v106 = ipairs(v103:GetChildren())

        while true do
            local v107

            v106, v107 = v104(v105, v106)

            if v106 == nil then
                break
            end
            if v107:IsA('ParticleEmitter') then
                v107:Emit(10)

                local _Sound3 = Instance.new('Sound')

                _Sound3.SoundId = 'rbxassetid://12617038262'
                _Sound3.Volume = 1
                _Sound3.Parent = workspace

                _Sound3:Play()
            end
        end

        wait(0.1)

        v98.Transparency = 1

        _ParticleEmitter3:Destroy()
        wait(0.6)
        v98:Destroy()
    end)()
end
local function u142()
    local _Humanoid4 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
    local v111, v112, v113 = pairs(_Humanoid4:GetPlayingAnimationTracks())

    while true do
        local v114

        v113, v114 = v111(v112, v113)

        if v113 == nil then
            break
        end

        v114:Stop()
    end

    local _Animation3 = Instance.new('Animation')

    _Animation3.AnimationId = 'rbxassetid://13073745835'

    local v116 = _Humanoid4:LoadAnimation(_Animation3)

    v116:Play()
    v116:AdjustSpeed(0.1)

    v116.TimePosition = 0

    v116:AdjustSpeed(1)

    local _Players4 = game:GetService('Players')
    local _TweenService = game:GetService('TweenService')
    local _ScreenGui4 = Instance.new('ScreenGui')
    local _Frame = Instance.new('Frame')

    _ScreenGui4.Name = 'RedOverlayGui'
    _ScreenGui4.Parent = _Players4.LocalPlayer:WaitForChild('PlayerGui')
    _Frame.Name = 'RedOverlay'
    _Frame.BackgroundColor3 = Color3.new(1, 0, 0)
    _Frame.BackgroundTransparency = 1
    _Frame.Size = UDim2.new(1, 0, 1, 0)
    _Frame.Position = UDim2.new(0, 0, 0, 0)
    _Frame.Parent = _ScreenGui4

    local function u128()
        local v121 = _TweenService:Create(_Frame, TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {BackgroundTransparency = 0.5})

        v121:Play()

        local _Sound4 = Instance.new('Sound')

        _Sound4.SoundId = 'rbxassetid://13558438668'
        _Sound4.Volume = 1
        _Sound4.Parent = workspace

        _Sound4:Play()

        local v123 = game.ReplicatedStorage.Resources.KJEffects.SpinningSmoke.Smoke:Clone()

        v123.Parent = game.Players.LocalPlayer.Character['Right Arm']

        local v124, v125, v126 = ipairs(v123:GetChildren())

        while true do
            local v127

            v126, v127 = v124(v125, v126)

            if v126 == nil then
                break
            end
            if v127:IsA('ParticleEmitter') then
                v127.Color = ColorSequence.new(Color3.fromRGB(255, 200, 200))

                v127:Emit(2000)
            end
        end

        v121.Completed:Wait()
    end
    local function u130()
        local v129 = _TweenService:Create(_Frame, TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {BackgroundTransparency = 1})

        v129:Play()
        v129.Completed:Wait()
    end

    (function()
        u128()

        local v131 = game.ReplicatedStorage.Resources.FiveSeasonsFX.CharFX.EyeEmit:Clone()

        v131.Parent = game.Players.LocalPlayer.Character.Head

        local v132, v133, v134 = ipairs(v131:GetChildren())

        while true do
            local v135, v136 = v132(v133, v134)

            if v135 == nil then
                break
            end

            v134 = v135

            if v136:IsA('ParticleEmitter') then
                v136.Color = ColorSequence.new(Color3.fromRGB(255, 0, 0))

                v136:Emit(20)
            end
        end

        local _LocalPlayer6 = game.Players.LocalPlayer
        local _HumanoidRootPart4 = (_LocalPlayer6.Character or _LocalPlayer6.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart');

        (function()
            local _Part4 = Instance.new('Part')

            _Part4.Size = Vector3.new(0.7, 0.7, 0.7)
            _Part4.Color = Color3.fromRGB(255, 0, 0)
            _Part4.Material = Enum.Material.Neon
            _Part4.CanCollide = false
            _Part4.Anchored = true

            local _LookVector3 = _HumanoidRootPart4.CFrame.LookVector

            _Part4.Position = _HumanoidRootPart4.Position + _LookVector3 * 5
            _Part4.Parent = workspace

            wait(0.5)
            _Part4:Destroy()

            local _Sound5 = Instance.new('Sound')

            _Sound5.SoundId = 'rbxassetid://13072974662'
            _Sound5.Volume = 1
            _Sound5.Parent = workspace

            _Sound5:Play()
        end)()
        u130()
    end)()
end
local function v144(p143)
    if p143.Animation.AnimationId == 'rbxassetid://' .. u82 then
        if math.random(1, 2) ~= 1 then
            u142()
        else
            u109()
        end
    end
end

_Humanoid2.AnimationPlayed:Connect(v144)

local _LocalPlayer7 = game.Players.LocalPlayer;

(_LocalPlayer7.Character or _LocalPlayer7.CharacterAdded:Wait()):WaitForChild('Humanoid')

local u146 = 10466974800
local _LocalPlayer8 = game.Players.LocalPlayer
local _Humanoid5 = (_LocalPlayer8.Character or _LocalPlayer8.CharacterAdded:Wait()):WaitForChild('Humanoid')

local function u162()
    local _Humanoid6 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
    local v150, v151, v152 = pairs(_Humanoid6:GetPlayingAnimationTracks())

    while true do
        local v153

        v152, v153 = v150(v151, v152)

        if v152 == nil then
            break
        end

        v153:Stop()
    end

    local _Animation4 = Instance.new('Animation')

    _Animation4.AnimationId = 'rbxassetid://12273188754'

    local v155 = _Humanoid6:LoadAnimation(_Animation4)

    v155:Play()
    v155:AdjustSpeed(1)

    v155.TimePosition = 0

    v155:AdjustSpeed(1)
    Wait(1.5)

    local v156 = game.ReplicatedStorage.Resources.KJEffects.spinnerthing.spinningpartysmoke:Clone()

    v156.Parent = game.Players.LocalPlayer.Character.Torso

    local v157, v158, v159 = ipairs(v156:GetChildren())

    while true do
        local v160

        v159, v160 = v157(v158, v159)

        if v159 == nil then
            break
        end
        if v160:IsA('ParticleEmitter') then
            v160:Emit(40)
        end
    end

    local _Sound6 = Instance.new('Sound')

    _Sound6.SoundId = 'rbxassetid://12697200119'
    _Sound6.Volume = 1
    _Sound6.Parent = workspace

    _Sound6:Play()
end
local function u178()
    local _Humanoid7 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
    local v164, v165, v166 = pairs(_Humanoid7:GetPlayingAnimationTracks())

    while true do
        local v167

        v166, v167 = v164(v165, v166)

        if v166 == nil then
            break
        end

        v167:Stop()
    end

    local _Animation5 = Instance.new('Animation')

    _Animation5.AnimationId = 'rbxassetid://13560306510'

    local u169 = _Humanoid7:LoadAnimation(_Animation5)
    local v170 = u169

    u169.Play(v170)

    local v171 = u169

    u169.AdjustSpeed(v171, 1)

    u169.TimePosition = 0

    local v172 = u169

    u169.AdjustSpeed(v172, 2)
    delay(1.5, function()
        u169:Stop()
    end)

    local v173 = game.ReplicatedStorage.Resources.FiveSeasonsFX.CharFX.EyeEmit:Clone()

    v173.Parent = game.Players.LocalPlayer.Character.Head

    local v174, v175, v176 = ipairs(v173:GetChildren())

    while true do
        local v177

        v176, v177 = v174(v175, v176)

        if v176 == nil then
            break
        end
        if v177:IsA('ParticleEmitter') then
            v177.Color = ColorSequence.new(Color3.fromRGB(70, 102, 255))

            v177:Emit(20)
        end
    end
end
local function v180(p179)
    if p179.Animation.AnimationId == 'rbxassetid://' .. u146 then
        if math.random(1, 2) ~= 1 then
            u178()
        else
            u162()
        end
    end
end

_Humanoid5.AnimationPlayed:Connect(v180)

local _LocalPlayer9 = game.Players.LocalPlayer;

(_LocalPlayer9.Character or _LocalPlayer9.CharacterAdded:Wait()):WaitForChild('Humanoid')

local _LocalPlayer10 = game.Players.LocalPlayer
local _Humanoid8 = (_LocalPlayer10.Character or _LocalPlayer10.CharacterAdded:Wait()):WaitForChild('Humanoid')
local u184 = 10471336737
local u200 = {
    function()
        local _Animation6 = Instance.new('Animation')

        _Animation6.AnimationId = 'rbxassetid://17838006839'

        local u186 = _Humanoid8:LoadAnimation(_Animation6)
        local v187 = u186

        u186.Play(v187)

        local v188 = u186

        u186.AdjustSpeed(v188, 0)

        u186.TimePosition = 0.5

        local v189 = u186

        u186.AdjustSpeed(v189, 1)
        delay(1.8, function()
            u186:Stop()
        end)
    end,
    function()
        local _Animation7 = Instance.new('Animation')

        _Animation7.AnimationId = 'rbxassetid://17889471098'

        local u191 = _Humanoid8:LoadAnimation(_Animation7)
        local v192 = u191

        u191.Play(v192)

        local v193 = u191

        u191.AdjustSpeed(v193, 0)

        u191.TimePosition = 0

        local v194 = u191

        u191.AdjustSpeed(v194, 0.7)
        delay(1, function()
            u191:Stop()
        end)
    end,
    function()
        local _Animation8 = Instance.new('Animation')

        _Animation8.AnimationId = 'rbxassetid://13294471966'

        local u196 = _Humanoid8:LoadAnimation(_Animation8)
        local v197 = u196

        u196.Play(v197)

        local v198 = u196

        u196.AdjustSpeed(v198, 0)

        u196.TimePosition = 0

        local v199 = u196

        u196.AdjustSpeed(v199, 1)
        delay(1.8, function()
            u196:Stop()
        end)
    end,
}

local function v218(p201)
    if p201.Animation.AnimationId == 'rbxassetid://' .. u184 then
        local v202 = _Humanoid8
        local v203, v204, v205 = pairs(v202:GetPlayingAnimationTracks())

        while true do
            local v206

            v205, v206 = v203(v204, v205)

            if v205 == nil then
                break
            end

            v206:Stop()
        end

        u200[math.random(1, #u200)]()
        wait(0.3)

        local _Players5 = game:GetService('Players')

        game:GetService('Workspace')

        local _LocalPlayer11 = _Players5.LocalPlayer;

        (_LocalPlayer11.Character or _LocalPlayer11.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')

        local _Workspace3 = game.Workspace

        game:GetService('Players')

        local v210 = game:GetObjects('rbxassetid://97824975628319')[1]
        local _HumanoidRootPart5 = (_LocalPlayer11.Character or _LocalPlayer11.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
        local _HardHit = v210:FindFirstChild('HardHit')
        local _ = game:GetService('TweenService')

        game:GetService('Debris')

        _HardHit.Parent = _Workspace3
        _HardHit.Anchored = true
        _HardHit.CFrame = _HumanoidRootPart5.CFrame * CFrame.new(0, 0, -2)
        _HardHit.Transparency = 0

        (function(p213)
            local v214, v215, v216 = pairs(p213:GetDescendants())

            while true do
                local v217

                v216, v217 = v214(v215, v216)

                if v216 == nil then
                    break
                end
                if v217:IsA('ParticleEmitter') or v217:IsA('Beam') then
                    v217.Enabled = true
                end
            end
        end)(_HardHit)
        wait(0.2)
        _HardHit:Destroy()
    end
end

_Humanoid8.AnimationPlayed:Connect(v218)
_Humanoid8.AnimationPlayed:Connect(v218)

local u219 = 14809836765
local _LocalPlayer12 = game.Players.LocalPlayer;

(_LocalPlayer12.Character or _LocalPlayer12.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p221)
    if p221.Animation.AnimationId == 'rbxassetid://' .. u219 then
        local _Humanoid9 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
        local v223, v224, v225 = pairs(_Humanoid9:GetPlayingAnimationTracks())

        while true do
            local v226

            v225, v226 = v223(v224, v225)

            if v225 == nil then
                break
            end

            v226:Stop()
        end

        local _Animation9 = Instance.new('Animation')

        _Animation9.AnimationId = 'rbxassetid://13294790250'

        local u228 = _Humanoid9:LoadAnimation(_Animation9)
        local v229 = u228

        u228.Play(v229)

        local v230 = u228

        u228.AdjustSpeed(v230, 0)

        u228.TimePosition = 0

        local v231 = u228

        u228.AdjustSpeed(v231, 1.3)
        delay(1.8, function()
            u228:Stop()
        end)
    end
end)

local u232 = 12510170988
local _LocalPlayer13 = game.Players.LocalPlayer;

(_LocalPlayer13.Character or _LocalPlayer13.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p234)
    if p234.Animation.AnimationId == 'rbxassetid://' .. u232 then
        local _Humanoid10 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
        local v236, v237, v238 = pairs(_Humanoid10:GetPlayingAnimationTracks())

        while true do
            local v239

            v238, v239 = v236(v237, v238)

            if v238 == nil then
                break
            end

            v239:Stop()
        end

        local _Animation10 = Instance.new('Animation')

        _Animation10.AnimationId = 'rbxassetid://17450393107'

        local v241 = _Humanoid10:LoadAnimation(_Animation10)

        v241:Play()

        local _Sound7 = Instance.new('Sound')

        _Sound7.SoundId = 'rbxassetid://14296780312'
        _Sound7.Volume = 1
        _Sound7.Parent = workspace

        _Sound7:Play()
        u8()

        local v243 = game.ReplicatedStorage.Resources.KJEffects.SpinningSmoke.Smoke:Clone()

        v243.Parent = game.Players.LocalPlayer.Character['Right Leg']

        local v244, v245, v246 = ipairs(v243:GetChildren())
        local v247 = 0

        while true do
            local v248

            v246, v248 = v244(v245, v246)

            if v246 == nil then
                break
            end
            if v248:IsA('ParticleEmitter') then
                v248.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))

                v248:Emit(200)
            end
        end

        v241:AdjustSpeed(0)

        v241.TimePosition = v247

        v241:AdjustSpeed(1)
        wait(0.4)

        local _Animation11 = Instance.new('Animation')

        _Animation11.AnimationId = 'rbxassetid://17889471098'

        local v250 = _Humanoid10:LoadAnimation(_Animation11)

        v250:Play()

        local _Sound8 = Instance.new('Sound')

        _Sound8.SoundId = 'rbxassetid://13064223291'
        _Sound8.Volume = 1
        _Sound8.Parent = workspace

        _Sound8:Play()
        v250:AdjustSpeed(0)

        v250.TimePosition = 0

        v250:AdjustSpeed(1)
    end
end)

local u252 = 11343318134
local _LocalPlayer14 = game.Players.LocalPlayer;

(_LocalPlayer14.Character or _LocalPlayer14.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p254)
    if p254.Animation.AnimationId == 'rbxassetid://' .. u252 then
        local _Humanoid11 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
        local v256, v257, v258 = pairs(_Humanoid11:GetPlayingAnimationTracks())

        while true do
            local v259

            v258, v259 = v256(v257, v258)

            if v258 == nil then
                break
            end

            v259:Stop()
        end

        local _Animation12 = Instance.new('Animation')

        _Animation12.AnimationId = 'rbxassetid://13073745835'

        local v261 = _Humanoid11:LoadAnimation(_Animation12)

        v261:Play()
        v261:AdjustSpeed(0)

        v261.TimePosition = 0

        v261:AdjustSpeed(0.1)
    end
end)

local u262 = 11365563255
local _LocalPlayer15 = game.Players.LocalPlayer;

(_LocalPlayer15.Character or _LocalPlayer15.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p264)
    if p264.Animation.AnimationId == 'rbxassetid://' .. u262 then
        local _Humanoid12 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
        local v266, v267, v268 = pairs(_Humanoid12:GetPlayingAnimationTracks())

        while true do
            local v269

            v268, v269 = v266(v267, v268)

            if v268 == nil then
                break
            end

            v269:Stop()
        end

        local _Animation13 = Instance.new('Animation')

        _Animation13.AnimationId = 'rbxassetid://15121659862'

        local v271 = _Humanoid12:LoadAnimation(_Animation13)

        v271:Play()
        v271:AdjustSpeed(0)

        v271.TimePosition = 0

        v271:AdjustSpeed(0.6)

        local _Sound9 = Instance.new('Sound')

        _Sound9.SoundId = 'rbxassetid://15122701904'
        _Sound9.Volume = 1
        _Sound9.Parent = workspace

        _Sound9:Play()

        local _LocalPlayer16 = game.Players.LocalPlayer
        local u274 = _LocalPlayer16.Character or _LocalPlayer16.CharacterAdded:Wait()
        local v275 = u274
        local u276 = u274.WaitForChild(v275, 'HumanoidRootPart')
        local _RunService = game:GetService('RunService')
        local _CurrentCamera = workspace.CurrentCamera

        u276.Anchored = false

        local function v280()
            if u274 and u276 then
                local _LookVector4 = _CurrentCamera.CFrame.LookVector

                u276.CFrame = CFrame.new(u276.Position, u276.Position + _LookVector4)
            end
        end

        local v281 = _RunService.RenderStepped:Connect(v280)
        local _Players6 = game:GetService('Players')
        local _RunService2 = game:GetService('RunService')

        local function u286(p284)
            local _ParticleEmitter4 = Instance.new('ParticleEmitter')

            _ParticleEmitter4.Brightness = 5
            _ParticleEmitter4.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.new(0, 0, 1)),
                ColorSequenceKeypoint.new(1, Color3.new(0, 0, 1)),
            })
            _ParticleEmitter4.Drag = 3
            _ParticleEmitter4.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
            _ParticleEmitter4.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
            _ParticleEmitter4.Lifetime = NumberRange.new(0.5, 0.75)
            _ParticleEmitter4.LightEmission = 0
            _ParticleEmitter4.LockedToPart = true
            _ParticleEmitter4.Rate = 200
            _ParticleEmitter4.Size = NumberSequence.new(10, 1)
            _ParticleEmitter4.Speed = NumberRange.new(0.1, 5)
            _ParticleEmitter4.Texture = 'rbxassetid://15269497616'
            _ParticleEmitter4.Rotation = NumberRange.new(-360, 360)
            _ParticleEmitter4.RotSpeed = NumberRange.new(-400, 400)
            _ParticleEmitter4.ZOffset = -1
            _ParticleEmitter4.Parent = p284

            delay(9, function()
                _ParticleEmitter4:Destroy()
            end)
        end
        local function u289(p287)
            local _ParticleEmitter5 = Instance.new('ParticleEmitter')

            _ParticleEmitter5.Brightness = 2
            _ParticleEmitter5.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.new(0.7, 0.7, 0.7)),
                ColorSequenceKeypoint.new(1, Color3.new(0.7, 0.7, 0.7)),
            })
            _ParticleEmitter5.Texture = 'rbxassetid://6700006778'
            _ParticleEmitter5.Lifetime = NumberRange.new(0.2, 0.3)
            _ParticleEmitter5.Rotation = NumberRange.new(-360, 360)
            _ParticleEmitter5.RotSpeed = NumberRange.new(4000, 4000)
            _ParticleEmitter5.Rate = 40
            _ParticleEmitter5.Speed = NumberRange.new(0.1)
            _ParticleEmitter5.Parent = p287
            _ParticleEmitter5.Size = NumberSequence.new(35, 1)
            _ParticleEmitter5.LockedToPart = false
            _ParticleEmitter5.ZOffset = -5

            _ParticleEmitter5:Emit(1)
        end

        (function(p290)
            local _HumanoidRootPart6 = (p290.Character or p290.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
            local _Part5 = Instance.new('Part')

            _Part5.Size = Vector3.new(8, 8, 8)
            _Part5.Color = Color3.fromRGB(255, 255, 255)
            _Part5.Material = Enum.Material.Neon
            _Part5.Shape = Enum.PartType.Ball
            _Part5.Anchored = true
            _Part5.CanCollide = true
            _Part5.Position = _HumanoidRootPart6.Position + _HumanoidRootPart6.CFrame.LookVector * 5
            _Part5.Parent = workspace

            local _Part6 = Instance.new('Part')

            _Part6.Size = Vector3.new(12, 12, 12)
            _Part6.Color = Color3.fromRGB(0, 0, 255)
            _Part6.Material = Enum.Material.SmoothPlastic
            _Part6.Shape = Enum.PartType.Ball
            _Part6.Anchored = true
            _Part6.CanCollide = false
            _Part6.Position = _Part5.Position
            _Part6.Transparency = 1
            _Part6.Parent = workspace

            u286(_Part6)
            u289(_Part6);
            (function()
                local v294 = 0
                local v295 = 1.5

                while v294 < v295 do
                    local v296 = _HumanoidRootPart6.CFrame.LookVector * (100 * _RunService2.Heartbeat:Wait())

                    _Part5.Position = _Part5.Position + v296
                    _Part6.Position = _Part6.Position + v296
                    v294 = v294 + _RunService2.Heartbeat:Wait()
                end

                wait(3)
                _Part5:Destroy()
                _Part6:Destroy()
            end)()
        end)(_Players6.LocalPlayer)
        v281:Disconnect()

        u276.Anchored = false

        coroutine.wrap(function()
            local _PlayerGui3 = _LocalPlayer16:WaitForChild('PlayerGui')
            local _ScreenGui5 = Instance.new('ScreenGui', _PlayerGui3)
            local _Frame2 = Instance.new('Frame', _ScreenGui5)

            _Frame2.Size = UDim2.new(1, 0, 1, 0)
            _Frame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _Frame2.BackgroundTransparency = 1

            for v300 = 0, 1, 0.01 do
                _Frame2.BackgroundTransparency = v300

                wait(0.01)
            end

            _ScreenGui5:Destroy()
        end)()
    end
end)

local u301 = 12983333733
local _LocalPlayer17 = game.Players.LocalPlayer;

(_LocalPlayer17.Character or _LocalPlayer17.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p303)
    if p303.Animation.AnimationId == 'rbxassetid://' .. u301 then
        local _Humanoid13 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
        local v305, v306, v307 = pairs(_Humanoid13:GetPlayingAnimationTracks())

        while true do
            local v308

            v307, v308 = v305(v306, v307)

            if v307 == nil then
                break
            end

            v308:Stop()
        end

        local _Animation14 = Instance.new('Animation')

        _Animation14.AnimationId = 'rbxassetid://13071982935'

        local v310 = _Humanoid13:LoadAnimation(_Animation14)

        v310:Play()
        v310:AdjustSpeed(0)

        v310.TimePosition = 0

        v310:AdjustSpeed(100)

        local _Workspace4 = game.Workspace

        _Players2 = game:GetService('Players')

        local _LocalPlayer18 = _Players2.LocalPlayer

        _Workspace4.CurrentCamera:remove()
        wait(0.001)

        _Workspace4.CurrentCamera.CameraSubject = _LocalPlayer18.Character:FindFirstChildWhichIsA('Humanoid')
        _Workspace4.CurrentCamera.CameraType = 'Custom'
        _LocalPlayer18.CameraMinZoomDistance = 0.5
        _LocalPlayer18.CameraMaxZoomDistance = 400
        _LocalPlayer18.CameraMode = 'Classic'
        _LocalPlayer18.Character.Head.Anchored = false

        local v313 = game:GetObjects('rbxassetid://133573249136368')[1]
        local v314 = _LocalPlayer17.Character or _LocalPlayer17.CharacterAdded:Wait()
        local _HumanoidRootPart7 = v314:WaitForChild('HumanoidRootPart')
        local _RedOrb = v313:FindFirstChild('Red Orb')
        local _BlueOrb = v313:FindFirstChild('Blue Orb')
        local _HollowPurple = v313:FindFirstChild('HollowPurple')
        local _TweenService2 = game:GetService('TweenService')

        game:GetService('Debris')

        local function v325(p320)
            local v321, v322, v323 = pairs(p320:GetDescendants())

            while true do
                local v324

                v323, v324 = v321(v322, v323)

                if v323 == nil then
                    break
                end
                if v324:IsA('ParticleEmitter') or v324:IsA('Beam') then
                    v324.Enabled = true
                end
            end
        end
        local function v331(p326)
            local v327, v328, v329 = pairs(p326:GetDescendants())

            while true do
                local v330

                v329, v330 = v327(v328, v329)

                if v329 == nil then
                    break
                end
                if v330:IsA('ParticleEmitter') or v330:IsA('Beam') then
                    v330.Enabled = false
                end
            end
        end
        local function u337(p332, p333, p334)
            local _Position = p332.Position
            local v336 = 0

            while v336 < p334 do
                v336 = v336 + game:GetService('RunService').Heartbeat:Wait()
                p332.Position = _Position:Lerp(p333, v336 / p334)
            end

            p332.Position = p333
        end
        local function v342(p338, p339, p340)
            local _unit = (p339.Position - p338.Position).unit

            if p340 then
                _unit = -_unit
            end

            p338.CFrame = CFrame.new(p338.Position, p338.Position + _unit)
        end
        local function v346(p343, p344, p345)
            _TweenService2:Create(p343, TweenInfo.new(p345, Enum.EasingStyle.Linear), {
                Position = p343.Position + _HumanoidRootPart7.CFrame.LookVector * p344,
            }):Play()
        end

        local _Animation15 = Instance.new('Animation')

        _Animation15.AnimationId = 'rbxassetid://13071982935'

        local v348 = v314.Humanoid:LoadAnimation(_Animation15)

        v348:Play()
        v348:AdjustSpeed(0.75)

        _RedOrb.Parent = _Workspace4
        _BlueOrb.Parent = _Workspace4
        _HollowPurple.Parent = _Workspace4
        _RedOrb.Anchored = true
        _BlueOrb.Anchored = true
        _HollowPurple.Anchored = true
        _RedOrb.CFrame = _HumanoidRootPart7.CFrame * CFrame.new(-5, 0, -5)
        _BlueOrb.CFrame = _HumanoidRootPart7.CFrame * CFrame.new(5, 0, -5)
        _HollowPurple.CFrame = _HumanoidRootPart7.CFrame * CFrame.new(0, 0, -10)

        local _Sound10 = Instance.new('Sound')

        _Sound10.SoundId = 'rbxassetid://14296780312'
        _Sound10.Volume = 1
        _Sound10.Parent = _Workspace4

        _Sound10:Play()

        _HollowPurple.Transparency = 1

        v331(_HollowPurple)
        v342(_BlueOrb, _RedOrb)
        v342(_RedOrb, _BlueOrb, true)
        wait(1)
        v325(_RedOrb)

        local _Sound11 = Instance.new('Sound')

        _Sound11.SoundId = 'rbxassetid://13072456071'
        _Sound11.Volume = 1
        _Sound11.Parent = _Workspace4

        _Sound11:Play()
        wait(1.5)

        local u351 = (_RedOrb.Position + _BlueOrb.Position) / 2

        spawn(function()
            u337(_RedOrb, u351, 0.5)
        end)
        spawn(function()
            u337(_BlueOrb, u351, 0.5)
        end)
        wait(0.5)

        _HollowPurple.Transparency = 0

        v325(_HollowPurple)
        v331(_BlueOrb)
        v331(_RedOrb)
        wait(1.5)

        local v352 = _RedOrb

        _RedOrb.Destroy(v352)

        local v353 = _BlueOrb

        _BlueOrb.Destroy(v353)
        wait(1)

        _HollowPurple.Anchored = false

        v346(_HollowPurple, 800, 5)

        local _Sound12 = Instance.new('Sound')

        _Sound12.SoundId = 'rbxassetid://13072974662'
        _Sound12.Volume = 1
        _Sound12.Parent = _Workspace4

        _Sound12:Play()
        task.wait(6)

        local v355 = _TweenService2

        _TweenService2.Create(v355, music, TweenInfo.new(1), {Volume = 0}):Play()
        task.wait(1)
        music:Destroy()
    end
end)

local u356 = 13927612951
local _LocalPlayer19 = game.Players.LocalPlayer;

(_LocalPlayer19.Character or _LocalPlayer19.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p358)
    if p358.Animation.AnimationId == 'rbxassetid://' .. u356 then
        local _Humanoid14 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
        local v360, v361, v362 = pairs(_Humanoid14:GetPlayingAnimationTracks())

        while true do
            local v363

            v362, v363 = v360(v361, v362)

            if v362 == nil then
                break
            end

            v363:Stop()
        end

        local _Animation16 = Instance.new('Animation')

        _Animation16.AnimationId = 'rbxassetid://15020965094'

        local v365 = _Humanoid14:LoadAnimation(_Animation16)

        v365:Play()
        v365:AdjustSpeed(0)

        v365.TimePosition = 0

        v365:AdjustSpeed(1)

        local _Sound13 = Instance.new('Sound')

        _Sound13.SoundId = 'rbxassetid://6667923288'
        _Sound13.Volume = 1
        _Sound13.Parent = workspace

        _Sound13:Play()

        local _LocalPlayer20 = game.Players.LocalPlayer
        local u368 = _LocalPlayer20.Character or _LocalPlayer20.CharacterAdded:Wait()
        local v369 = u368
        local u370 = u368.WaitForChild(v369, 'HumanoidRootPart')
        local _CurrentCamera2 = workspace.CurrentCamera

        u370.Anchored = false

        local function v373()
            if u368 and u370 then
                local _LookVector5 = _CurrentCamera2.CFrame.LookVector

                u370.CFrame = CFrame.new(u370.Position, u370.Position + _LookVector5)
            end
        end

        local v374 = game:GetService('RunService').RenderStepped:Connect(v373)

        game:GetService('Players')

        local _TweenService3 = game:GetService('TweenService')

        local function v400(p376)
            local v377 = p376.Character or p376.CharacterAdded:Wait()
            local _RightArm = v377:WaitForChild('Right Arm')
            local _LeftArm = v377:WaitForChild('Left Arm')
            local _BillboardGui = Instance.new('BillboardGui')

            _BillboardGui.Adornee = _RightArm
            _BillboardGui.Size = UDim2.new(0, 120, 0, 50)
            _BillboardGui.StudsOffset = Vector3.new(0, 1, 0)
            _BillboardGui.AlwaysOnTop = true

            local _Frame3 = Instance.new('Frame')

            _Frame3.Size = UDim2.new(0, 130, 0, 210)
            _Frame3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            _Frame3.Position = UDim2.new(0, -10, 0, 0)
            _Frame3.Parent = _BillboardGui

            local _Frame4 = Instance.new('Frame')

            _Frame4.Size = UDim2.new(0, 120, 0, 200)
            _Frame4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _Frame4.BorderSizePixel = 0
            _Frame4.Position = UDim2.new(0, 5, 0, 5)
            _Frame4.Parent = _Frame3

            local _TextLabel = Instance.new('TextLabel')

            _TextLabel.Size = UDim2.new(1, 0, 1, 0)
            _TextLabel.Position = UDim2.new(0, 0, 0, 0)
            _TextLabel.Text = 'DOMAIN EXPANSION...'
            _TextLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
            _TextLabel.TextScaled = true
            _TextLabel.BackgroundTransparency = 1
            _TextLabel.Parent = _Frame4
            _TextLabel.Font = Enum.Font.PermanentMarker
            _BillboardGui.Parent = _RightArm
            _Frame3.BackgroundTransparency = 1
            _Frame4.BackgroundTransparency = 1
            _TextLabel.TextTransparency = 1

            local v384 = _TweenService3:Create(_Frame3, TweenInfo.new(1), {BackgroundTransparency = 0})
            local v385 = _TweenService3:Create(_Frame4, TweenInfo.new(1), {BackgroundTransparency = 0})
            local v386 = _TweenService3:Create(_TextLabel, TweenInfo.new(1), {TextTransparency = 0})

            v384:Play()
            v385:Play()
            v386:Play()
            wait(0.6)

            local _BillboardGui2 = Instance.new('BillboardGui')

            _BillboardGui2.Adornee = _LeftArm
            _BillboardGui2.Size = UDim2.new(0, 120, 0, 50)
            _BillboardGui2.StudsOffset = Vector3.new(0, 0, 0)
            _BillboardGui2.AlwaysOnTop = true

            local _Frame5 = Instance.new('Frame')

            _Frame5.Size = UDim2.new(0, 130, 0, 210)
            _Frame5.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            _Frame5.Position = UDim2.new(0, -10, 0, 10)
            _Frame5.Parent = _BillboardGui2

            local _Frame6 = Instance.new('Frame')

            _Frame6.Size = UDim2.new(0, 120, 0, 200)
            _Frame6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _Frame6.BorderSizePixel = 0
            _Frame6.Position = UDim2.new(0, 5, 0, 5)
            _Frame6.Parent = _Frame5

            local _TextLabel2 = Instance.new('TextLabel')

            _TextLabel2.Size = UDim2.new(1, 0, 1, 0)
            _TextLabel2.Position = UDim2.new(0, 0, 0, 0)
            _TextLabel2.Text = 'UNLIMITED VOID!'
            _TextLabel2.TextColor3 = Color3.fromRGB(0, 0, 0)
            _TextLabel2.TextScaled = true
            _TextLabel2.BackgroundTransparency = 1
            _TextLabel2.Font = Enum.Font.SourceSans
            _TextLabel2.Parent = _Frame6
            _TextLabel2.Font = Enum.Font.PermanentMarker
            _BillboardGui2.Parent = _LeftArm
            _Frame5.BackgroundTransparency = 1
            _Frame6.BackgroundTransparency = 1
            _TextLabel2.TextTransparency = 1

            local v391 = _TweenService3:Create(_Frame5, TweenInfo.new(1), {BackgroundTransparency = 0})
            local v392 = _TweenService3:Create(_Frame6, TweenInfo.new(1), {BackgroundTransparency = 0})
            local v393 = _TweenService3:Create(_TextLabel2, TweenInfo.new(1), {TextTransparency = 0})

            v391:Play()
            v392:Play()
            v393:Play()
            wait(1.5)

            _TextLabel.Font = Enum.Font.PermanentMarker
            _TextLabel2.Font = Enum.Font.PermanentMarker

            local v394 = _TweenService3:Create(_Frame5, TweenInfo.new(1), {BackgroundTransparency = 1})
            local v395 = _TweenService3:Create(_Frame6, TweenInfo.new(1), {BackgroundTransparency = 1})
            local v396 = _TweenService3:Create(_TextLabel2, TweenInfo.new(1), {TextTransparency = 1})

            v394:Play()
            v395:Play()
            v396:Play()

            local v397 = _TweenService3:Create(_Frame3, TweenInfo.new(1), {BackgroundTransparency = 1})
            local v398 = _TweenService3:Create(_Frame4, TweenInfo.new(1), {BackgroundTransparency = 1})
            local v399 = _TweenService3:Create(_TextLabel, TweenInfo.new(1), {TextTransparency = 1})

            v397:Play()
            v398:Play()
            v399:Play()
            v397.Completed:Wait()
            _BillboardGui:Destroy()
            v394.Completed:Wait()
            _BillboardGui2:Destroy()
        end

        u50()
        v400(_LocalPlayer20)
        Wait(6)
        v374:Disconnect()

        u370.Anchored = false
    end
end)

local u401 = 15955393872
local _LocalPlayer21 = game.Players.LocalPlayer;

(_LocalPlayer21.Character or _LocalPlayer21.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p403)
    if p403.Animation.AnimationId == 'rbxassetid://' .. u401 then
        local _Humanoid15 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
        local v405, v406, v407 = pairs(_Humanoid15:GetPlayingAnimationTracks())

        while true do
            local v408

            v407, v408 = v405(v406, v407)

            if v407 == nil then
                break
            end

            v408:Stop()
        end

        local _Animation17 = Instance.new('Animation')

        _Animation17.AnimationId = 'rbxassetid://18903642853'

        local v410 = _Humanoid15:LoadAnimation(_Animation17)

        v410:Play()
        v410:AdjustSpeed(0)

        v410.TimePosition = 1.3

        v410:AdjustSpeed(1)
    end
end)

local u411 = 12447707844
local _LocalPlayer22 = game.Players.LocalPlayer;

(_LocalPlayer22.Character or _LocalPlayer22.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p413)
    if p413.Animation.AnimationId == 'rbxassetid://' .. u411 then
        local _Humanoid16 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
        local v415, v416, v417 = pairs(_Humanoid16:GetPlayingAnimationTracks())

        while true do
            local v418

            v417, v418 = v415(v416, v417)

            if v417 == nil then
                break
            end

            v418:Stop()
        end

        local _Animation18 = Instance.new('Animation')

        _Animation18.AnimationId = 'rbxassetid://12447707844'

        local v420 = _Humanoid16:LoadAnimation(_Animation18)

        v420:Play()
        v420:AdjustSpeed(0)

        v420.TimePosition = 0

        v420:AdjustSpeed(1)
        game:GetService('Players')

        local _TweenService4 = game:GetService('TweenService')

        local function v446(p422)
            local v423 = p422.Character or p422.CharacterAdded:Wait()
            local _RightArm2 = v423:WaitForChild('Right Arm')
            local _LeftArm2 = v423:WaitForChild('Left Arm')
            local _BillboardGui3 = Instance.new('BillboardGui')

            _BillboardGui3.Adornee = _RightArm2
            _BillboardGui3.Size = UDim2.new(0, 120, 0, 50)
            _BillboardGui3.StudsOffset = Vector3.new(0, 1, 0)
            _BillboardGui3.AlwaysOnTop = true

            local _Frame7 = Instance.new('Frame')

            _Frame7.Size = UDim2.new(0, 130, 0, 210)
            _Frame7.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            _Frame7.Position = UDim2.new(0, -10, 0, 0)
            _Frame7.Parent = _BillboardGui3

            local _Frame8 = Instance.new('Frame')

            _Frame8.Size = UDim2.new(0, 120, 0, 200)
            _Frame8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _Frame8.BorderSizePixel = 0
            _Frame8.Position = UDim2.new(0, 5, 0, 5)
            _Frame8.Parent = _Frame7

            local _TextLabel3 = Instance.new('TextLabel')

            _TextLabel3.Size = UDim2.new(1, 0, 1, 0)
            _TextLabel3.Position = UDim2.new(0, 0, 0, 0)
            _TextLabel3.Text = 'LETS GET...'
            _TextLabel3.TextColor3 = Color3.fromRGB(0, 0, 0)
            _TextLabel3.TextScaled = true
            _TextLabel3.BackgroundTransparency = 1
            _TextLabel3.Parent = _Frame8
            _TextLabel3.Font = Enum.Font.PermanentMarker
            _BillboardGui3.Parent = _RightArm2
            _Frame7.BackgroundTransparency = 1
            _Frame8.BackgroundTransparency = 1
            _TextLabel3.TextTransparency = 1

            local v430 = _TweenService4:Create(_Frame7, TweenInfo.new(1), {BackgroundTransparency = 0})
            local v431 = _TweenService4:Create(_Frame8, TweenInfo.new(1), {BackgroundTransparency = 0})
            local v432 = _TweenService4:Create(_TextLabel3, TweenInfo.new(1), {TextTransparency = 0})

            v430:Play()
            v431:Play()
            v432:Play()
            wait(0.6)

            local _BillboardGui4 = Instance.new('BillboardGui')

            _BillboardGui4.Adornee = _LeftArm2
            _BillboardGui4.Size = UDim2.new(0, 120, 0, 50)
            _BillboardGui4.StudsOffset = Vector3.new(0, 0, 0)
            _BillboardGui4.AlwaysOnTop = true

            local _Frame9 = Instance.new('Frame')

            _Frame9.Size = UDim2.new(0, 130, 0, 210)
            _Frame9.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            _Frame9.Position = UDim2.new(0, -10, 0, 10)
            _Frame9.Parent = _BillboardGui4

            local _Frame10 = Instance.new('Frame')

            _Frame10.Size = UDim2.new(0, 120, 0, 200)
            _Frame10.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _Frame10.BorderSizePixel = 0
            _Frame10.Position = UDim2.new(0, 5, 0, 5)
            _Frame10.Parent = _Frame9

            local _TextLabel4 = Instance.new('TextLabel')

            _TextLabel4.Size = UDim2.new(1, 0, 1, 0)
            _TextLabel4.Position = UDim2.new(0, 0, 0, 0)
            _TextLabel4.Text = '...A LITTLE CRAZY'
            _TextLabel4.TextColor3 = Color3.fromRGB(0, 0, 0)
            _TextLabel4.TextScaled = true
            _TextLabel4.BackgroundTransparency = 1
            _TextLabel4.Font = Enum.Font.SourceSans
            _TextLabel4.Parent = _Frame10
            _TextLabel4.Font = Enum.Font.PermanentMarker
            _BillboardGui4.Parent = _LeftArm2
            _Frame9.BackgroundTransparency = 1
            _Frame10.BackgroundTransparency = 1
            _TextLabel4.TextTransparency = 1

            local v437 = _TweenService4:Create(_Frame9, TweenInfo.new(1), {BackgroundTransparency = 0})
            local v438 = _TweenService4:Create(_Frame10, TweenInfo.new(1), {BackgroundTransparency = 0})
            local v439 = _TweenService4:Create(_TextLabel4, TweenInfo.new(1), {TextTransparency = 0})

            v437:Play()
            v438:Play()
            v439:Play()
            wait(1.5)

            _TextLabel3.Font = Enum.Font.PermanentMarker
            _TextLabel4.Font = Enum.Font.PermanentMarker

            local v440 = _TweenService4:Create(_Frame9, TweenInfo.new(1), {BackgroundTransparency = 1})
            local v441 = _TweenService4:Create(_Frame10, TweenInfo.new(1), {BackgroundTransparency = 1})
            local v442 = _TweenService4:Create(_TextLabel4, TweenInfo.new(1), {TextTransparency = 1})

            v440:Play()
            v441:Play()
            v442:Play()

            local v443 = _TweenService4:Create(_Frame7, TweenInfo.new(1), {BackgroundTransparency = 1})
            local v444 = _TweenService4:Create(_Frame8, TweenInfo.new(1), {BackgroundTransparency = 1})
            local v445 = _TweenService4:Create(_TextLabel3, TweenInfo.new(1), {TextTransparency = 1})

            v443:Play()
            v444:Play()
            v445:Play()
            v443.Completed:Wait()
            _BillboardGui3:Destroy()
            v440.Completed:Wait()
            _BillboardGui4:Destroy()
        end

        u66()
        v446(_LocalPlayer22)

        local _Players7 = game:GetService('Players')
        local _UserInputService = game:GetService('UserInputService')
        local _LocalPlayer23 = _Players7.LocalPlayer
        local _Head = (_LocalPlayer23.Character or _LocalPlayer23.CharacterAdded:Wait()):WaitForChild('Head')
        local u451 = game.ReplicatedStorage.Resources.FiveSeasonsFX.CharFX.EyeEmit:Clone()

        u451.Parent = _Head

        local v452, v453, v454 = ipairs(u451:GetChildren())

        while true do
            local v455, v456 = v452(v453, v454)

            if v455 == nil then
                break
            end

            v454 = v455

            if v456:IsA('ParticleEmitter') then
                v456.Color = ColorSequence.new(Color3.fromRGB(102, 178, 255))
            end
        end

        u66()

        local u457 = true

        local function v463()
            while u457 do
                local v458 = u451
                local v459, v460, v461 = ipairs(v458:GetChildren())

                while true do
                    local v462

                    v461, v462 = v459(v460, v461)

                    if v461 == nil then
                        break
                    end
                    if v462:IsA('ParticleEmitter') then
                        v462:Emit(20)
                        u66()
                    end
                end

                wait(0.5)
            end
        end
        local function u464()
            u457 = false

            u451:Destroy()
        end
        local function v467(p465, p466)
            if not p466 and (p465.UserInputType == Enum.UserInputType.Keyboard and (p465.KeyCode == Enum.KeyCode.One or (p465.KeyCode == Enum.KeyCode.Two or (p465.KeyCode == Enum.KeyCode.Three or p465.KeyCode == Enum.KeyCode.Four)))) then
                u464()
                wait(1)
                u81()
            end
        end

        _UserInputService.InputBegan:Connect(v467)
        v463()
    end
end)

local u468 = 10479335397
local _LocalPlayer24 = game.Players.LocalPlayer;

(_LocalPlayer24.Character or _LocalPlayer24.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p470)
    if p470.Animation.AnimationId == 'rbxassetid://' .. u468 then
        local _Humanoid17 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
        local v472, v473, v474 = pairs(_Humanoid17:GetPlayingAnimationTracks())

        while true do
            local v475

            v474, v475 = v472(v473, v474)

            if v474 == nil then
                break
            end

            v475:Stop()
        end

        local _Animation19 = Instance.new('Animation')

        _Animation19.AnimationId = 'rbxassetid://17838006839'

        local u477 = _Humanoid17:LoadAnimation(_Animation19)
        local v478 = u477

        u477.Play(v478)

        local v479 = u477

        u477.AdjustSpeed(v479, 0)

        u477.TimePosition = 0

        local v480 = u477

        u477.AdjustSpeed(v480, 1.3)
        delay(1.8, function()
            u477:Stop()
        end)
    end
end)

local u481 = 10503381238
local _LocalPlayer25 = game.Players.LocalPlayer;

(_LocalPlayer25.Character or _LocalPlayer25.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p483)
    if p483.Animation.AnimationId == 'rbxassetid://' .. u481 then
        local _Humanoid18 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
        local v485, v486, v487 = pairs(_Humanoid18:GetPlayingAnimationTracks())

        while true do
            local v488

            v487, v488 = v485(v486, v487)

            if v487 == nil then
                break
            end

            v488:Stop()
        end

        local _Animation20 = Instance.new('Animation')

        _Animation20.AnimationId = 'rbxassetid://13501296372'

        local v490 = _Humanoid18:LoadAnimation(_Animation20)

        v490:Play()
        v490:AdjustSpeed(0)

        v490.TimePosition = 0

        v490:AdjustSpeed(1.5)
    end
end)

local u491 = 10470104242
local _LocalPlayer26 = game.Players.LocalPlayer
local v493 = _LocalPlayer26.Character or _LocalPlayer26.CharacterAdded:Wait()
local _Humanoid19 = v493:WaitForChild('Humanoid')

local function u499(p495)
    local _Attachment2 = Instance.new('Attachment')

    _Attachment2.Parent = p495
    _Attachment2.Position = Vector3.new(0, 0, 0)

    local _Attachment3 = Instance.new('Attachment')

    _Attachment3.Parent = p495
    _Attachment3.Position = Vector3.new(0, 0, 1)

    local _Trail = Instance.new('Trail')

    _Trail.Color = ColorSequence.new(Color3.fromRGB(2, 200, 255))
    _Trail.Lifetime = 0.2
    _Trail.Texture = 'rbxassetid://4480871448'
    _Trail.Attachment0 = _Attachment2
    _Trail.Attachment1 = _Attachment3
    _Trail.Parent = p495

    wait(0.5)
    _Trail:Destroy()
end

local _RightArm3 = v493:WaitForChild('Right Arm')
local _LeftArm3 = v493:WaitForChild('Left Arm')

u499(_RightArm3)
u499(_LeftArm3)
_Humanoid19.AnimationPlayed:Connect(function(p502)
    if p502.Animation.AnimationId == 'rbxassetid://' .. u491 then
        local _Humanoid20 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
        local v504, v505, v506 = pairs(_Humanoid20:GetPlayingAnimationTracks())

        while true do
            local v507

            v506, v507 = v504(v505, v506)

            if v506 == nil then
                break
            end

            v507:Stop()
        end

        local _Animation21 = Instance.new('Animation')

        _Animation21.AnimationId = 'rbxassetid://13294790250'

        local v509 = _Humanoid20:LoadAnimation(_Animation21)

        v509:Play()
        v509:AdjustSpeed(0)

        v509.TimePosition = 0.3

        v509:AdjustSpeed(1.5)
    end
end)

local _LocalPlayer27 = game:GetService('Players').LocalPlayer
local _Humanoid21 = (_LocalPlayer27.Character or _LocalPlayer27.CharacterAdded:Wait()):WaitForChild('Humanoid')
local u512 = {
    [17859015788] = true,
    [10469493270] = true,
    [10469630950] = true,
    [10469639222] = true,
    [10469643643] = true,
}
local u513 = {
    ['10469493270'] = 'rbxassetid://13532562418',
    ['10469630950'] = 'rbxassetid://13532600125',
    ['10469639222'] = 'rbxassetid://13532600125',
    ['10469643643'] = 'rbxassetid://13532562418',
    ['17859015788'] = 'rbxassetid://12684185971',
    ['11365563255'] = 'rbxassetid://14516273501',
}
local u514 = {}
local u515 = false

local function u520(p516)
    if u515 then
        table.insert(u514, p516)
    else
        u515 = true

        local v517 = u513[tostring(p516)]

        if v517 then
            local _Animation22 = Instance.new('Animation')

            _Animation22.AnimationId = v517

            local v519 = _Humanoid21:LoadAnimation(_Animation22)

            v519:Play()
            v519.Stopped:Connect(function()
                u515 = false

                if #u514 > 0 then
                    u520((table.remove(u514, 1)))
                end
            end)
        else
            u515 = false
        end
    end
end
local function u526()
    local v521 = _Humanoid21
    local v522, v523, v524 = ipairs(v521:GetPlayingAnimationTracks())

    while true do
        local v525

        v524, v525 = v522(v523, v524)

        if v524 == nil then
            break
        end
        if u512[tonumber(v525.Animation.AnimationId:match('%d+'))] then
            v525:Stop()
        end
    end
end
local function v529(p527)
    local v528 = tonumber(p527.Animation.AnimationId:match('%d+'))

    if u512[v528] then
        u526()
        p527:Stop()

        if u513[tostring(v528)] then
            u520(v528)
            u499(_RightArm3)
            u499(_LeftArm3)
        end
    end
end

_Humanoid21.AnimationPlayed:Connect(v529)

local _LocalPlayer28 = game.Players.LocalPlayer
local u531 = _LocalPlayer28.Character or _LocalPlayer28.CharacterAdded:Wait()
local _HumanoidRootPart8 = u531:WaitForChild('HumanoidRootPart')

local function u534(p533)
    if p533:IsA('BodyVelocity') then
        p533.Velocity = Vector3.new(p533.Velocity.X, 0, p533.Velocity.Z)
    end
end

u531.DescendantAdded:Connect(u534)

local v535, v536, v537 = pairs(u531:GetDescendants())

while true do
    local v538

    v537, v538 = v535(v536, v537)

    if v537 == nil then
        break
    end

    u534(v538)
end

_LocalPlayer28.CharacterAdded:Connect(function(p539)
    u531 = p539
    _HumanoidRootPart8 = u531:WaitForChild('HumanoidRootPart')

    u531.DescendantAdded:Connect(u534)

    local v540 = u531
    local v541, v542, v543 = pairs(v540:GetDescendants())

    while true do
        local v544

        v543, v544 = v541(v542, v543)

        if v543 == nil then
            break
        end

        u534(v544)
    end
end)
