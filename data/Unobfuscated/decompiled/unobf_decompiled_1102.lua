
getgenv().keytoclick = 'T'
tool = Instance.new('Tool')
tool.RequiresHandle = false
tool.Name = keytoclick

tool.Activated:connect(function()
    game:service('VirtualInputManager'):SendKeyEvent(true, keytoclick, false, game)
end)

tool.Parent = game.Players.LocalPlayer.Backpack

wait(0.2)
loadstring(game:HttpGet('https://raw.githubusercontent.com/Kinlei/Dynissimo/main/Scripts/AkaliNotif.lua'))().Notify({
    Description = 'the tool named  T  is used to do Anime Teleport or if your on PC u can just click T',
    Title = 'Osaka made cool',
    Duration = 10,
})

local _LocalPlayer = game.Players.LocalPlayer
local v2 = _LocalPlayer
local u3 = _LocalPlayer.GetMouse(v2)
local _T = Enum.KeyCode.T
local u5 = 0
local u6 = true
local u7 = 'rbxassetid://15957361339'
local u8 = 'rbxassetid://15956555583'

local function u13()
    local _Character = _LocalPlayer.Character
    local v10 = _Character and _Character:FindFirstChildOfClass('Humanoid')

    if v10 then
        local _Animation = Instance.new('Animation')

        _Animation.AnimationId = u7

        local _Animator = v10:FindFirstChildOfClass('Animator')

        if not _Animator then
            _Animator = Instance.new('Animator')
            _Animator.Parent = v10
        end

        _Animator:LoadAnimation(_Animation):Play()
    end
end
local function u16()
    local _Character2 = _LocalPlayer.Character

    if _Character2 then
        local _Sound = Instance.new('Sound')

        _Sound.SoundId = u8
        _Sound.Volume = 1
        _Sound.Parent = _Character2:FindFirstChild('HumanoidRootPart')

        _Sound:Play()
    end
end
local function u21()
    local _Character3 = _LocalPlayer.Character

    if _Character3 then
        local _p = u3.Hit.p
        local v19 = Vector3.new(_p.X, _p.Y + 5, _p.Z)
        local _HumanoidRootPart = _Character3:FindFirstChild('HumanoidRootPart')

        if _HumanoidRootPart then
            _HumanoidRootPart.CFrame = CFrame.new(v19)
        end
    end
end
local function u22()
    if u6 then
        u6 = false

        u13()
        u16()
        u21()
        wait(u5)

        u6 = true
    end
end

game:GetService('UserInputService').InputBegan:Connect(function(p23, p24)
    if not p24 and p23.KeyCode == _T then
        u22()
    end
end)

local _LocalPlayer2 = game.Players.LocalPlayer
local _Character4 = _LocalPlayer2.Character
local _Humanoid = _Character4.Humanoid
local _ = _Character4.HumanoidRootPart
local _Hotbar = _LocalPlayer2.PlayerGui:WaitForChild('Hotbar'):WaitForChild('Backpack'):WaitForChild('Hotbar')
local _RunService = game:GetService('RunService')

local function u34(p30, p31)
    local _ToolName = p30.ToolName

    if p30:FindFirstChild('SkibidiGame') then
        if p30:FindFirstChild('SkibidiGame') and p30:FindFirstChild('SkibidiGame').Text ~= p31 then
            _ToolName.Visible = false
            p30:FindFirstChild('SkibidiGame').Text = p31
        end
    else
        _ToolName.Visible = false

        local v33 = _ToolName:Clone()

        v33.Name = 'SkibidiGame'
        v33.Parent = p30
        v33.Text = p31
        v33.Visible = true
    end
end

local u35 = false

_Character4.AttributeChanged:Connect(function(p36)
    if p36 == 'HoldingSpace' then
        u35 = _Character4:GetAttribute(p36)
    end
end)

function Emit(p37)
    task.wait(0.001)

    local v38, v39, v40 = pairs(p37:GetDescendants())

    while true do
        local u41

        v40, u41 = v38(v39, v40)

        if v40 == nil then
            break
        end

        task.delay(u41:GetAttribute('EmitDelay'), function()
            if u41:IsA('ParticleEmitter') then
                u41:Emit(u41:GetAttribute('EmitCount'))
            end
            if u41:GetAttribute('EmitDuration') then
                if u41:GetAttribute('EmitDuration') > 0 then
                    task.defer(function()
                        u41.Enabled = true

                        local v42 = u41

                        task.wait(v42:GetAttribute('EmitDuration'))

                        u41.Enabled = false
                    end)
                end
            elseif u41:IsA('ParticleEmitter') then
                u41:Emit(u41:GetAttribute('EmitCount'))
            end
        end)
    end
end

local _MagicHealth = _LocalPlayer2.PlayerGui:WaitForChild('ScreenGui'):WaitForChild('MagicHealth')
local _TextLabel = _LocalPlayer2.PlayerGui:WaitForChild('ScreenGui'):WaitForChild('MagicHealth'):WaitForChild('TextLabel')

_TextLabel.Visible = false

local u45 = _TextLabel:Clone()

u45.Visible = true
u45.Name = 'OnlyRizzlersKnowMeYuh'
u45.Parent = _MagicHealth

task.spawn(function()
    u45.Text = 'Ultra Instinct Sign II'

    local v46 = _Hotbar
    local v47, v48, v49 = ipairs(v46:GetChildren())

    if v51:FindFirstChild('Base') and v51.Base:FindFirstChild('ToolName') then
        local _Text = v51.Base.ToolName.Text

        if _Text == 'Flowing Water' then
            u34(v51.Base, 'Meteor Combination')
        elseif _Text == 'Lethal Whirlwind Stream' then
            u34(v51.Base, 'God Bind')
        elseif _Text == "Hunter's Grasp" then
            u34(v51.Base, 'Dragon Fist')
        elseif _Text == "Prey's Peril" then
            u34(v51.Base, 'Embodied Light')
        elseif _Text == 'Water Stream Rock Smashing Fist' then
            u34(v51.Base, 'Godly Strike')
        elseif _Text == 'The Final Hunt' then
            u34(v51.Base, 'Rising Heat')
        elseif _Text == 'Rock Splitting Fist' then
            u34(v51.Base, 'Godly Display')
        elseif _Text == 'Crushed Rock' then
            u34(v51.Base, 'Kiai Rush')
        end
    end

    local v51

    v49, v51 = v47(v48, v49)

    if v49 ~= nil then
    else
    end

    task.wait(1)
end)
_Humanoid.AnimationPlayed:Connect(function(p52)
    local function v59(p53, p54, p55)
        local _Character5 = game.Players.LocalPlayer.Character
        local _Animation2 = Instance.new('Animation')

        _Animation2.AnimationId = p53

        local v58 = _Character5:FindFirstChildOfClass('Humanoid'):LoadAnimation(_Animation2)

        v58.Priority = Enum.AnimationPriority.Action4

        v58:Play()

        if p54 then
            v58:AdjustSpeed(p54)
        end
        if p55 then
            v58.TimePosition = p55
        end

        return v58
    end

    if p52.Animation.AnimationId ~= 'rbxassetid://12272894215' then
        if p52.Animation.AnimationId ~= 'rbxassetid://12273188754' then
            if p52.Animation.AnimationId ~= 'rbxassetid://12296882427' then
                if p52.Animation.AnimationId ~= 'rbxassetid://12296113986' then
                    if p52.Animation.AnimationId ~= 'rbxassetid://12309835105' then
                        if p52.Animation.AnimationId ~= 'rbxassetid://13603396939' then
                            if p52.Animation.AnimationId ~= 'rbxassetid://12342141464' then
                                if p52.Animation.AnimationId ~= 'rbxassetid://13630786846' then
                                    if p52.Animation.AnimationId ~= 'rbxassetid://13813099821' then
                                        if p52.Animation.AnimationId ~= 'rbxassetid://14057231976' then
                                            if p52.Animation.AnimationId ~= 'rbxassetid://12463072679' then
                                                if p52.Animation.AnimationId ~= 'rbxassetid://12460977270' then
                                                    if p52.Animation.AnimationId ~= 'rbxassetid://12467789963' then
                                                        if p52.Animation.AnimationId ~= 'rbxassetid://13532562418' then
                                                            if p52.Animation.AnimationId ~= 'rbxassetid://13532600125' then
                                                                if p52.Animation.AnimationId ~= 'rbxassetid://13532604085' then
                                                                    if p52.Animation.AnimationId ~= 'rbxassetid://13294471966' then
                                                                        if p52.Animation.AnimationId == 'rbxassetid://16310343179' then
                                                                            local _Character6 = game.Players.LocalPlayer.Character
                                                                            local _Animation3 = Instance.new('Animation')

                                                                            _Animation3.AnimationId = 'rbxassetid://18181589384'

                                                                            local v62 = _Character6:FindFirstChildOfClass('Humanoid'):LoadAnimation(_Animation3)

                                                                            v62.Priority = Enum.AnimationPriority.Action4

                                                                            v62:Play()
                                                                        end
                                                                    else
                                                                        local _Character7 = game.Players.LocalPlayer.Character
                                                                        local _Animation4 = Instance.new('Animation')

                                                                        _Animation4.AnimationId = 'rbxassetid://17889290569'

                                                                        local v65 = _Character7:FindFirstChildOfClass('Humanoid'):LoadAnimation(_Animation4)

                                                                        v65.Priority = Enum.AnimationPriority.Action4

                                                                        v65:Play()
                                                                    end
                                                                else
                                                                    local _Character8 = game.Players.LocalPlayer.Character
                                                                    local _Animation5 = Instance.new('Animation')

                                                                    _Animation5.AnimationId = 'rbxassetid://17889471098'

                                                                    local v68 = _Character8:FindFirstChildOfClass('Humanoid'):LoadAnimation(_Animation5)

                                                                    v68.Priority = Enum.AnimationPriority.Action4

                                                                    v68:Play()
                                                                end
                                                            else
                                                                local _Character9 = game.Players.LocalPlayer.Character
                                                                local _Animation6 = Instance.new('Animation')

                                                                _Animation6.AnimationId = 'rbxassetid://17889461810'

                                                                local v71 = _Character9:FindFirstChildOfClass('Humanoid'):LoadAnimation(_Animation6)

                                                                v71.Priority = Enum.AnimationPriority.Action4

                                                                v71:Play()
                                                            end
                                                        else
                                                            local _Character10 = game.Players.LocalPlayer.Character
                                                            local _Animation7 = Instance.new('Animation')

                                                            _Animation7.AnimationId = 'rbxassetid://17889458563'

                                                            local v74 = _Character10:FindFirstChildOfClass('Humanoid'):LoadAnimation(_Animation7)

                                                            v74.Priority = Enum.AnimationPriority.Action4

                                                            v74:Play()
                                                        end
                                                    else
                                                        v59('rbxassetid://18896229321', 1).TimePosition = 4.5
                                                    end
                                                else
                                                    local _Character11 = game.Players.LocalPlayer.Character
                                                    local _Animation8 = Instance.new('Animation')

                                                    _Animation8.AnimationId = 'rbxassetid://17799224866'

                                                    local v77 = _Character11:FindFirstChildOfClass('Humanoid'):LoadAnimation(_Animation8)

                                                    v77.Priority = Enum.AnimationPriority.Action4

                                                    v77:Play()
                                                    v77:AdjustSpeed(2)
                                                    _RunService.Heartbeat:Wait()

                                                    local v83 = game:GetService('RunService').Heartbeat:Connect(function()
                                                        local v78 = _Character4
                                                        local v79, v80, v81 = pairs(v78:GetDescendants())

                                                        while true do
                                                            local v82

                                                            v81, v82 = v79(v80, v81)

                                                            if v81 == nil then
                                                                break
                                                            end
                                                            if v82:IsA('BodyVelocity') then
                                                                v82.Parent.Velocity = Vector3.new(0, 0, 0)

                                                                v82:Destroy()
                                                            end
                                                        end
                                                    end)

                                                    task.wait(1.5)
                                                    v77:Stop()
                                                    v83:Disconnect()
                                                end
                                            else
                                                local _Character12 = game.Players.LocalPlayer.Character
                                                local _Animation9 = Instance.new('Animation')

                                                _Animation9.AnimationId = 'rbxassetid://18464356233'

                                                local v86 = _Character12:FindFirstChildOfClass('Humanoid'):LoadAnimation(_Animation9)

                                                v86.Priority = Enum.AnimationPriority.Action4

                                                v86:Play()
                                                v86:AdjustSpeed(2.6)
                                                task.wait(0.9)
                                                v86:Stop()
                                            end
                                        else
                                            local _Character13 = game.Players.LocalPlayer.Character
                                            local _Animation10 = Instance.new('Animation')

                                            _Animation10.AnimationId = 'rbxassetid://17838006839'

                                            local v89 = _Character13:FindFirstChildOfClass('Humanoid'):LoadAnimation(_Animation10)

                                            v89.Priority = Enum.AnimationPriority.Action4

                                            v89:Play()
                                            v89:AdjustSpeed(0.5)
                                            task.wait(1.9)
                                            v89:Stop()
                                        end
                                    else
                                        local _Character14 = game.Players.LocalPlayer.Character
                                        local _Animation11 = Instance.new('Animation')

                                        _Animation11.AnimationId = 'rbxassetid://18182425133'

                                        local v92 = _Character14:FindFirstChildOfClass('Humanoid'):LoadAnimation(_Animation11)

                                        v92.Priority = Enum.AnimationPriority.Action4

                                        v92:Play()
                                        v92:AdjustSpeed(2)
                                        task.wait(2.7)
                                        v92:Stop()
                                    end
                                else
                                    p52:Stop()

                                    local _Character15 = game.Players.LocalPlayer.Character
                                    local _Animation12 = Instance.new('Animation')

                                    _Animation12.AnimationId = 'rbxassetid://17838619895'

                                    local v95 = _Character15:FindFirstChildOfClass('Humanoid'):LoadAnimation(_Animation12)

                                    v95.Priority = Enum.AnimationPriority.Action3

                                    v95:Play()
                                    v95:AdjustSpeed(1)
                                    task.wait(1.4)
                                    v95:Stop()
                                end
                            else
                                v59('rbxassetid://17292505729', 0.5)
                                p52:Stop()
                                game.Players.LocalPlayer.PlayerGui:WaitForChild('LastTheme'):Destroy()
                                wait(1.1)

                                local _Sound2 = Instance.new('Sound')

                                _Sound2.Parent = game.Workspace
                                _Sound2.SoundId = 'rbxassetid://3367974639'
                                _Sound2.Playing = true
                                _Sound2.Looped = false
                                _Sound2.Volume = 9

                                local _Part = Instance.new('Part')

                                _Part.Name = 'Center'
                                _Part.Size = Vector3.new(10.637483596801758, 10.637483596801758, 10.637483596801758)
                                _Part.Color = Color3.new(0.666667, 0.333333, 1)
                                _Part.Transparency = 1
                                _Part.CanCollide = false

                                local _Attachment = Instance.new('Attachment')

                                _Attachment.Name = 'Attachment'
                                _Attachment.Position = Vector3.new(0, -0.305999755859375, 0)
                                _Attachment.Orientation = Vector3.new(0, 0, 0)
                                _Attachment.Parent = _Part

                                local _ParticleEmitter = Instance.new('ParticleEmitter')

                                _ParticleEmitter.Name = 'Vortex1'
                                _ParticleEmitter.Acceleration = Vector3.new(0, 0, 0)
                                _ParticleEmitter.Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Color3.new(0.133333, 0.247059, 1)),
                                    ColorSequenceKeypoint.new(1, Color3.new(0.133333, 0.247059, 1)),
                                })
                                _ParticleEmitter.Drag = 1
                                _ParticleEmitter.EmissionDirection = Enum.NormalId.Top
                                _ParticleEmitter.Enabled = true
                                _ParticleEmitter.Lifetime = NumberRange.new(2, 2)
                                _ParticleEmitter.LightEmission = 1
                                _ParticleEmitter.LightInfluence = 0
                                _ParticleEmitter.LockedToPart = false
                                _ParticleEmitter.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
                                _ParticleEmitter.Rate = 3
                                _ParticleEmitter.Rotation = NumberRange.new(-1000, 1000)
                                _ParticleEmitter.RotSpeed = NumberRange.new(-50, -25)
                                _ParticleEmitter.Size = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 300),
                                    NumberSequenceKeypoint.new(1, 300),
                                })
                                _ParticleEmitter.Speed = NumberRange.new(0.0010000000474974513, 0.0010000000474974513)
                                _ParticleEmitter.SpreadAngle = Vector2.new(5, 5)
                                _ParticleEmitter.Squash = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 0),
                                    NumberSequenceKeypoint.new(1, 0),
                                })
                                _ParticleEmitter.Texture = 'rbxassetid://15011471927'
                                _ParticleEmitter.Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 1),
                                    NumberSequenceKeypoint.new(0.29800498485565186, 0),
                                    NumberSequenceKeypoint.new(0.6708229780197144, 0.06874996423721313),
                                    NumberSequenceKeypoint.new(0.7418952584266663, 0.13749998807907104),
                                    NumberSequenceKeypoint.new(0.7830424308776855, 0.21875),
                                    NumberSequenceKeypoint.new(0.8416458964347839, 0.36250001192092896),
                                    NumberSequenceKeypoint.new(0.8802992701530457, 0.512499988079071),
                                    NumberSequenceKeypoint.new(0.9027431607246399, 0.75),
                                    NumberSequenceKeypoint.new(0.9364089965820313, 0.8812500238418579),
                                    NumberSequenceKeypoint.new(0.9600997567176819, 0.949999988079071),
                                    NumberSequenceKeypoint.new(1, 1),
                                })
                                _ParticleEmitter.VelocityInheritance = 0
                                _ParticleEmitter.ZOffset = 1
                                _ParticleEmitter.FlipbookFramerate = NumberRange.new(40, 40)
                                _ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
                                _ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
                                _ParticleEmitter.Parent = _Attachment

                                local _ParticleEmitter2 = Instance.new('ParticleEmitter')

                                _ParticleEmitter2.Name = 'Vortex2'
                                _ParticleEmitter2.Acceleration = Vector3.new(0, 0, 0)
                                _ParticleEmitter2.Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Color3.new(0.403922, 0.32549, 1)),
                                    ColorSequenceKeypoint.new(1, Color3.new(0.403922, 0.32549, 1)),
                                })
                                _ParticleEmitter2.Drag = 1
                                _ParticleEmitter2.EmissionDirection = Enum.NormalId.Top
                                _ParticleEmitter2.Enabled = true
                                _ParticleEmitter2.Lifetime = NumberRange.new(2, 2)
                                _ParticleEmitter2.LightEmission = 1
                                _ParticleEmitter2.LightInfluence = 0
                                _ParticleEmitter2.LockedToPart = false
                                _ParticleEmitter2.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
                                _ParticleEmitter2.Rate = 2
                                _ParticleEmitter2.Rotation = NumberRange.new(-1000, 1000)
                                _ParticleEmitter2.RotSpeed = NumberRange.new(-50, -25)
                                _ParticleEmitter2.Size = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 400),
                                    NumberSequenceKeypoint.new(1, 400),
                                })
                                _ParticleEmitter2.Speed = NumberRange.new(0.0010000000474974513, 0.0010000000474974513)
                                _ParticleEmitter2.SpreadAngle = Vector2.new(5, 5)
                                _ParticleEmitter2.Squash = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 0),
                                    NumberSequenceKeypoint.new(1, 0),
                                })
                                _ParticleEmitter2.Texture = 'rbxassetid://15011471927'
                                _ParticleEmitter2.Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 1),
                                    NumberSequenceKeypoint.new(0.29800498485565186, 0),
                                    NumberSequenceKeypoint.new(0.6708229780197144, 0.06874996423721313),
                                    NumberSequenceKeypoint.new(0.7418952584266663, 0.13749998807907104),
                                    NumberSequenceKeypoint.new(0.7830424308776855, 0.21875),
                                    NumberSequenceKeypoint.new(0.8416458964347839, 0.36250001192092896),
                                    NumberSequenceKeypoint.new(0.8802992701530457, 0.512499988079071),
                                    NumberSequenceKeypoint.new(0.9027431607246399, 0.75),
                                    NumberSequenceKeypoint.new(0.9364089965820313, 0.8812500238418579),
                                    NumberSequenceKeypoint.new(0.9600997567176819, 0.949999988079071),
                                    NumberSequenceKeypoint.new(1, 1),
                                })
                                _ParticleEmitter2.VelocityInheritance = 0
                                _ParticleEmitter2.ZOffset = -1
                                _ParticleEmitter2.FlipbookFramerate = NumberRange.new(40, 40)
                                _ParticleEmitter2.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
                                _ParticleEmitter2.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
                                _ParticleEmitter2.Parent = _Attachment

                                local _ParticleEmitter3 = Instance.new('ParticleEmitter')

                                _ParticleEmitter3.Name = 'Waves'
                                _ParticleEmitter3.Acceleration = Vector3.new(0, 0, 0)
                                _ParticleEmitter3.Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Color3.new(0.537255, 0.921569, 1)),
                                    ColorSequenceKeypoint.new(1, Color3.new(0.537255, 0.921569, 1)),
                                })
                                _ParticleEmitter3.Drag = 1
                                _ParticleEmitter3.EmissionDirection = Enum.NormalId.Top
                                _ParticleEmitter3.Enabled = true
                                _ParticleEmitter3.Lifetime = NumberRange.new(2, 2)
                                _ParticleEmitter3.LightEmission = 0
                                _ParticleEmitter3.LightInfluence = 0
                                _ParticleEmitter3.LockedToPart = false
                                _ParticleEmitter3.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
                                _ParticleEmitter3.Rate = 10
                                _ParticleEmitter3.Rotation = NumberRange.new(-360, 360)
                                _ParticleEmitter3.RotSpeed = NumberRange.new(-2, -1)
                                _ParticleEmitter3.Size = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 500),
                                    NumberSequenceKeypoint.new(1, 500),
                                })
                                _ParticleEmitter3.Speed = NumberRange.new(0.0010000000474974513, 0.0010000000474974513)
                                _ParticleEmitter3.SpreadAngle = Vector2.new(15, 15)
                                _ParticleEmitter3.Squash = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 0),
                                    NumberSequenceKeypoint.new(1, 0),
                                })
                                _ParticleEmitter3.Texture = 'rbxassetid://12602224662'
                                _ParticleEmitter3.Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 1),
                                    NumberSequenceKeypoint.new(0.5, 0),
                                    NumberSequenceKeypoint.new(1, 1),
                                })
                                _ParticleEmitter3.VelocityInheritance = 0
                                _ParticleEmitter3.ZOffset = -6
                                _ParticleEmitter3.FlipbookFramerate = NumberRange.new(40, 40)
                                _ParticleEmitter3.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid8x8
                                _ParticleEmitter3.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
                                _ParticleEmitter3.Parent = _Attachment

                                local _ParticleEmitter4 = Instance.new('ParticleEmitter')

                                _ParticleEmitter4.Name = 'Curves'
                                _ParticleEmitter4.Acceleration = Vector3.new(0, 0, 0)
                                _ParticleEmitter4.Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Color3.new(0.501961, 0.466667, 1)),
                                    ColorSequenceKeypoint.new(1, Color3.new(0.501961, 0.466667, 1)),
                                })
                                _ParticleEmitter4.Drag = 0
                                _ParticleEmitter4.EmissionDirection = Enum.NormalId.Top
                                _ParticleEmitter4.Enabled = true
                                _ParticleEmitter4.Lifetime = NumberRange.new(1, 1.2000000476837158)
                                _ParticleEmitter4.LightEmission = 1
                                _ParticleEmitter4.LightInfluence = 0
                                _ParticleEmitter4.LockedToPart = false
                                _ParticleEmitter4.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
                                _ParticleEmitter4.Rate = 20
                                _ParticleEmitter4.Rotation = NumberRange.new(-180, 180)
                                _ParticleEmitter4.RotSpeed = NumberRange.new(-200, 200)
                                _ParticleEmitter4.Size = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 400),
                                    NumberSequenceKeypoint.new(1, 400),
                                })
                                _ParticleEmitter4.Speed = NumberRange.new(0.0010000000474974513, 0.0010000000474974513)
                                _ParticleEmitter4.SpreadAngle = Vector2.new(45, 45)
                                _ParticleEmitter4.Squash = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 0),
                                    NumberSequenceKeypoint.new(1, 0),
                                })
                                _ParticleEmitter4.Texture = 'rbxassetid://15011464541'
                                _ParticleEmitter4.Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 0),
                                    NumberSequenceKeypoint.new(1, 0),
                                })
                                _ParticleEmitter4.VelocityInheritance = 0
                                _ParticleEmitter4.ZOffset = 0
                                _ParticleEmitter4.FlipbookFramerate = NumberRange.new(1, 1)
                                _ParticleEmitter4.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid8x8
                                _ParticleEmitter4.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
                                _ParticleEmitter4.Parent = _Attachment

                                local _ParticleEmitter5 = Instance.new('ParticleEmitter')

                                _ParticleEmitter5.Name = 'Vortex3'
                                _ParticleEmitter5.Acceleration = Vector3.new(0, 0, 0)
                                _ParticleEmitter5.Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Color3.new(0.670588, 0.803922, 1)),
                                    ColorSequenceKeypoint.new(1, Color3.new(0.670588, 0.803922, 1)),
                                })
                                _ParticleEmitter5.Drag = 0
                                _ParticleEmitter5.EmissionDirection = Enum.NormalId.Top
                                _ParticleEmitter5.Enabled = true
                                _ParticleEmitter5.Lifetime = NumberRange.new(4, 4)
                                _ParticleEmitter5.LightEmission = 0.10000000149011612
                                _ParticleEmitter5.LightInfluence = 0
                                _ParticleEmitter5.LockedToPart = true
                                _ParticleEmitter5.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
                                _ParticleEmitter5.Rate = 5
                                _ParticleEmitter5.Rotation = NumberRange.new(-360, 360)
                                _ParticleEmitter5.RotSpeed = NumberRange.new(-150, -50)
                                _ParticleEmitter5.Size = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 800),
                                    NumberSequenceKeypoint.new(1, 80.81501770019531),
                                })
                                _ParticleEmitter5.Speed = NumberRange.new(0.0005806107074022293, 0.0005806107074022293)
                                _ParticleEmitter5.SpreadAngle = Vector2.new(5, 5)
                                _ParticleEmitter5.Squash = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 0),
                                    NumberSequenceKeypoint.new(1, 0),
                                })
                                _ParticleEmitter5.Texture = 'http://www.roblox.com/asset/?id=6700005265'
                                _ParticleEmitter5.Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 1),
                                    NumberSequenceKeypoint.new(0.5, 0),
                                    NumberSequenceKeypoint.new(1, 1),
                                })
                                _ParticleEmitter5.VelocityInheritance = 0
                                _ParticleEmitter5.ZOffset = -2
                                _ParticleEmitter5.FlipbookFramerate = NumberRange.new(1, 1)
                                _ParticleEmitter5.FlipbookMode = Enum.ParticleFlipbookMode.Loop
                                _ParticleEmitter5.Parent = _Attachment

                                local _ParticleEmitter6 = Instance.new('ParticleEmitter')

                                _ParticleEmitter6.Name = 'Shine'
                                _ParticleEmitter6.Acceleration = Vector3.new(0, 0, 0)
                                _ParticleEmitter6.Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Color3.new(0.470588, 0.54902, 1)),
                                    ColorSequenceKeypoint.new(1, Color3.new(0.470588, 0.54902, 1)),
                                })
                                _ParticleEmitter6.Drag = 0
                                _ParticleEmitter6.EmissionDirection = Enum.NormalId.Top
                                _ParticleEmitter6.Enabled = true
                                _ParticleEmitter6.Lifetime = NumberRange.new(0.25, 0.25)
                                _ParticleEmitter6.LightEmission = 1
                                _ParticleEmitter6.LightInfluence = 0
                                _ParticleEmitter6.LockedToPart = false
                                _ParticleEmitter6.Orientation = Enum.ParticleOrientation.FacingCameraWorldUp
                                _ParticleEmitter6.Rate = 20
                                _ParticleEmitter6.Rotation = NumberRange.new(44, 46)
                                _ParticleEmitter6.RotSpeed = NumberRange.new(0, 0)
                                _ParticleEmitter6.Size = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 501.239990234375),
                                    NumberSequenceKeypoint.new(1, 500),
                                })
                                _ParticleEmitter6.Speed = NumberRange.new(0.0010000000474974513, 0.0010000000474974513)
                                _ParticleEmitter6.SpreadAngle = Vector2.new(5, 5)
                                _ParticleEmitter6.Squash = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 0),
                                    NumberSequenceKeypoint.new(1, 0),
                                })
                                _ParticleEmitter6.Texture = 'rbxassetid://7216848832'
                                _ParticleEmitter6.Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 1),
                                    NumberSequenceKeypoint.new(0.5, 0),
                                    NumberSequenceKeypoint.new(1, 1),
                                })
                                _ParticleEmitter6.VelocityInheritance = 0
                                _ParticleEmitter6.ZOffset = 0
                                _ParticleEmitter6.FlipbookFramerate = NumberRange.new(1, 1)
                                _ParticleEmitter6.FlipbookMode = Enum.ParticleFlipbookMode.Loop
                                _ParticleEmitter6.Parent = _Attachment

                                local _ParticleEmitter7 = Instance.new('ParticleEmitter')

                                _ParticleEmitter7.Name = 'Shine2'
                                _ParticleEmitter7.Acceleration = Vector3.new(0, 0, 0)
                                _ParticleEmitter7.Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Color3.new(0.470588, 0.54902, 1)),
                                    ColorSequenceKeypoint.new(1, Color3.new(0.470588, 0.54902, 1)),
                                })
                                _ParticleEmitter7.Drag = 0
                                _ParticleEmitter7.EmissionDirection = Enum.NormalId.Top
                                _ParticleEmitter7.Enabled = true
                                _ParticleEmitter7.Lifetime = NumberRange.new(0.25, 0.25)
                                _ParticleEmitter7.LightEmission = 1
                                _ParticleEmitter7.LightInfluence = 0
                                _ParticleEmitter7.LockedToPart = false
                                _ParticleEmitter7.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
                                _ParticleEmitter7.Rate = 20
                                _ParticleEmitter7.Rotation = NumberRange.new(44, 46)
                                _ParticleEmitter7.RotSpeed = NumberRange.new(0, 0)
                                _ParticleEmitter7.Size = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 501.239990234375),
                                    NumberSequenceKeypoint.new(1, 500),
                                })
                                _ParticleEmitter7.Speed = NumberRange.new(0.0010000000474974513, 0.0010000000474974513)
                                _ParticleEmitter7.SpreadAngle = Vector2.new(180, 180)
                                _ParticleEmitter7.Squash = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 0),
                                    NumberSequenceKeypoint.new(1, 0),
                                })
                                _ParticleEmitter7.Texture = 'rbxassetid://7216848832'
                                _ParticleEmitter7.Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 1),
                                    NumberSequenceKeypoint.new(0.5, 0),
                                    NumberSequenceKeypoint.new(1, 1),
                                })
                                _ParticleEmitter7.VelocityInheritance = 0
                                _ParticleEmitter7.ZOffset = 0
                                _ParticleEmitter7.FlipbookFramerate = NumberRange.new(1, 1)
                                _ParticleEmitter7.FlipbookMode = Enum.ParticleFlipbookMode.Loop
                                _ParticleEmitter7.Parent = _Attachment

                                local _Attachment2 = Instance.new('Attachment')

                                _Attachment2.Name = 'Below'
                                _Attachment2.Position = Vector3.new(0, -26.7998046875, 0)
                                _Attachment2.Orientation = Vector3.new(0, 0, 0)
                                _Attachment2.Parent = _Part

                                local _ParticleEmitter8 = Instance.new('ParticleEmitter')

                                _ParticleEmitter8.Name = 'Singular Rays'
                                _ParticleEmitter8.Acceleration = Vector3.new(0, 0, 0)
                                _ParticleEmitter8.Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
                                    ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1)),
                                })
                                _ParticleEmitter8.Drag = 0
                                _ParticleEmitter8.EmissionDirection = Enum.NormalId.Top
                                _ParticleEmitter8.Enabled = true
                                _ParticleEmitter8.Lifetime = NumberRange.new(1, 1)
                                _ParticleEmitter8.LightEmission = 1
                                _ParticleEmitter8.LightInfluence = 0
                                _ParticleEmitter8.LockedToPart = true
                                _ParticleEmitter8.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
                                _ParticleEmitter8.Rate = 30
                                _ParticleEmitter8.Rotation = NumberRange.new(-360, 360)
                                _ParticleEmitter8.RotSpeed = NumberRange.new(-15, 15)
                                _ParticleEmitter8.Size = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 300),
                                    NumberSequenceKeypoint.new(1, 600),
                                })
                                _ParticleEmitter8.Speed = NumberRange.new(0.0010000000474974513, 0.0010000000474974513)
                                _ParticleEmitter8.SpreadAngle = Vector2.new(0, 0)
                                _ParticleEmitter8.Squash = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 0),
                                    NumberSequenceKeypoint.new(1, 0),
                                })
                                _ParticleEmitter8.Texture = 'rbxassetid://1053548563'
                                _ParticleEmitter8.Transparency = NumberSequence.new({
                                    NumberSequenceKeypoint.new(0, 1),
                                    NumberSequenceKeypoint.new(0.5, 0),
                                    NumberSequenceKeypoint.new(1, 1),
                                })
                                _ParticleEmitter8.VelocityInheritance = 0
                                _ParticleEmitter8.ZOffset = -75
                                _ParticleEmitter8.FlipbookFramerate = NumberRange.new(1, 1)
                                _ParticleEmitter8.FlipbookMode = Enum.ParticleFlipbookMode.Loop
                                _ParticleEmitter8.Parent = _Attachment2
                                _Part.Parent = workspace
                                _Part.Anchored = true
                                _Part.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame

                                function GetGitSoundID(p108, p109)
                                    local v110 = tostring(p109)

                                    FileName = tostring(v110)

                                    writefile('customObject_Sound_' .. FileName .. '.mp3', game:HttpGet(p108))

                                    return (getcustomasset or getsynasset)('customObject_Sound_' .. FileName .. '.mp3')
                                end

                                local _httpsgithubcomJayXSamaraymakkrawmainultimaet20battelmp3 = GetGitSoundID('https://github.com/JayXSama/ray-makk/raw/main/ultimaet%20battel.mp3', 'Sound')
                                local _Sound3 = Instance.new('Sound')

                                _Sound3.SoundId = _httpsgithubcomJayXSamaraymakkrawmainultimaet20battelmp3
                                _Sound3.Parent = game.Workspace
                                _Sound3.Volume = 3

                                _Sound3:Play()
                                game.Debris:AddItem(_Sound3, 40.2)
                                task.wait(2)

                                local v113, v114, v115 = pairs(_Part:GetDescendants())

                                while true do
                                    local v116

                                    v115, v116 = v113(v114, v115)

                                    if v115 == nil then
                                        break
                                    end
                                    if v116:IsA('ParticleEmitter') then
                                        v116.Enabled = false
                                    end
                                end

                                task.wait(2)

                                local v117, v118, v119 = pairs(_Part:GetDescendants())

                                while true do
                                    local v120

                                    v119, v120 = v117(v118, v119)

                                    if v119 == nil then
                                        break
                                    end
                                    if v120:IsA('ParticleEmitter') then
                                        v120.Enabled = true
                                    end
                                end

                                task.wait(2)

                                local v121, v122, v123 = pairs(_Part:GetDescendants())

                                while true do
                                    local v124

                                    v123, v124 = v121(v122, v123)

                                    if v123 == nil then
                                        break
                                    end
                                    if v124:IsA('ParticleEmitter') then
                                        v124.Enabled = false
                                    end
                                end
                            end
                        else
                            p52:Stop()

                            local _Character16 = game.Players.LocalPlayer.Character
                            local _Animation13 = Instance.new('Animation')

                            _Animation13.AnimationId = 'rbxassetid://18464372850'

                            local v127 = _Character16:FindFirstChildOfClass('Humanoid'):LoadAnimation(_Animation13)

                            v127.Priority = Enum.AnimationPriority.Action4

                            v127:Play()
                            v127:AdjustSpeed(1)
                            task.wait(2.3)
                            v127:Stop()
                        end
                    else
                        p52:Stop()

                        local _Character17 = game.Players.LocalPlayer.Character
                        local _Animation14 = Instance.new('Animation')

                        _Animation14.AnimationId = 'rbxassetid://18464362124'

                        local v130 = _Character17:FindFirstChildOfClass('Humanoid'):LoadAnimation(_Animation14)

                        v130.Priority = Enum.AnimationPriority.Action4

                        v130:Play()
                        v130:AdjustSpeed(2.5)
                        task.wait(1.8)
                        v130:Stop()
                    end
                else
                    p52:Stop()

                    local _Character18 = game.Players.LocalPlayer.Character
                    local _Animation15 = Instance.new('Animation')

                    _Animation15.AnimationId = 'rbxassetid://18182425133'

                    local v133 = _Character18:FindFirstChildOfClass('Humanoid'):LoadAnimation(_Animation15)

                    v133.Priority = Enum.AnimationPriority.Action4

                    v133:Play()
                    v133:AdjustSpeed(2)
                    task.wait(1.8)
                    v133:Stop()
                end
            else
                local _rbxassetid18179181663 = v59('rbxassetid://18179181663', 1.5)

                p52.Stopped:Wait()
                task.wait(0.1)
                _rbxassetid18179181663:Stop()
            end
        else
            p52:Stop()

            local _Character19 = game.Players.LocalPlayer.Character
            local _Animation16 = Instance.new('Animation')

            _Animation16.AnimationId = 'rbxassetid://17799224866'

            local v137 = _Character19:FindFirstChildOfClass('Humanoid'):LoadAnimation(_Animation16)

            v137.Priority = Enum.AnimationPriority.Action4

            v137:Play()
            v137:AdjustSpeed(1.5)
            _RunService.Heartbeat:Wait()

            local v142 = game:GetService('RunService').RenderStepped:Connect(function()
                local v138, v139, v140 = pairs(_Character4.HumanoidRootPart:GetChildren())

                while true do
                    local v141

                    v140, v141 = v138(v139, v140)

                    if v140 == nil then
                        break
                    end
                    if v141:IsA('BodyVelocity') then
                        v141.Parent.Velocity = Vector3.new(0, 0, 0)

                        v141:Destroy()
                    end
                end
            end)

            task.wait(1.8)
            v142:Disconnect()
        end
    else
        local _rbxassetid18896232119 = v59('rbxassetid://18896232119', 1)

        p52.Stopped:Wait()
        task.wait(0.1)
        _rbxassetid18896232119:Stop()
    end
end)
wait(0.2)
game.StarterGui:SetCore('SendNotification', {
    Title = 'Halo',
    Text = 'yeah uh credits to nilauraz for making this script , discord.gg/kyrascripts',
    Duration = 14,
})

if identifyexecutor() ~= 'Celery' then
    wait(0.2)
    game.StarterGui:SetCore('SendNotification', {
        Title = 'trash ahh pc',
        Text = 'yeah uh your Executor is KINDA ASS , so the script might break when doing ultimate',
        Duration = 11,
    })
end
if identifyexecutor() ~= 'Solara' then
    wait(0.2)
    game.StarterGui:SetCore('SendNotification', {
        Title = 'trash ahh pc',
        Text = 'yeah uh your Executor is KINDA ASS , so the script might break when doing ultimate',
        Duration = 11,
    })
end
if identifyexecutor() ~= 'MantiWPF' then
    wait(0.2)
    game.StarterGui:SetCore('SendNotification', {
        Title = 'trash ahh pc',
        Text = 'yeah uh your Executor is KINDA ASS , so the script might break when doing ultimate',
        Duration = 11,
    })
end
