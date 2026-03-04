
local _LocalPlayer = game:GetService('Players').LocalPlayer

if _LocalPlayer:WaitForChild('PlayerGui'):FindFirstChild('Sigma') then
    print('Sigma video GUI already exists')
else
    if not isfile('Sigma.mp4') then
        writefile('Sigma.mp4', game:HttpGet('https://github.com/Onihub-sigma/Onihub-Gojo/raw/refs/heads/main/Yujis%20Ult%20Demon%20Thing.mp4'))
    end

    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Name = 'Sigma'
    _ScreenGui.ResetOnSpawn = false
    _ScreenGui.IgnoreGuiInset = true
    _ScreenGui.Parent = _LocalPlayer:WaitForChild('PlayerGui')

    local _VideoFrame = Instance.new('VideoFrame', _ScreenGui)

    _VideoFrame.Name = 'Sigma'
    _VideoFrame.Size = UDim2.new(1, 0, 1, 0)
    _VideoFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    _VideoFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    _VideoFrame.Video = getcustomasset('Sigma.mp4')
    _VideoFrame.Volume = 1
    _VideoFrame.Looped = false
    _VideoFrame.Visible = false

    print('Sigma video imported successfully')
end
if game:GetService('SoundService'):FindFirstChild('ItadoriSpawn') then
    print('ItadoriSpawn sound already exists')
else
    writefile('ItadoriSpawn.mp3', game:HttpGet('https://github.com/Onihub-sigma/Sounds-For-Gojo-Hopefully-/raw/refs/heads/main/Yuji%20Spawn.mp3'))

    local _Sound = Instance.new('Sound', game:GetService('SoundService'))

    _Sound.Name = 'ItadoriSpawn'
    _Sound.SoundId = getcustomasset('ItadoriSpawn.mp3')
    _Sound.Volume = 1
    _Sound.Looped = false
    _Sound.Parent = game:GetService('SoundService')

    print('ItadoriSpawn sound imported successfully')
end
if game:GetService('SoundService'):FindFirstChild('BlackflashStart1') then
    print('BlackflashStart1 sound already exists')
else
    writefile('BlackflashStart1.mp3', game:HttpGet('https://github.com/Onihub-sigma/Sounds-For-Gojo-Hopefully-/raw/refs/heads/main/Black%20Flash%20One%20Start.mp3'))

    local _Sound2 = Instance.new('Sound', game:GetService('SoundService'))

    _Sound2.Name = 'BlackflashStart1'
    _Sound2.SoundId = getcustomasset('BlackflashStart1.mp3')
    _Sound2.Volume = 1
    _Sound2.Looped = false
    _Sound2.Parent = game:GetService('SoundService')

    print('BlackflashStart1 sound imported successfully')
end
if game:GetService('SoundService'):FindFirstChild('Blackflash1') then
    print('Blackflash1 sound already exists')
else
    writefile('Blackflash1.mp3', game:HttpGet('https://github.com/Onihub-sigma/Sounds-For-Gojo-Hopefully-/raw/refs/heads/main/Black%20Flash%20One.mp3'))

    local _Sound3 = Instance.new('Sound', game:GetService('SoundService'))

    _Sound3.Name = 'Blackflash1'
    _Sound3.SoundId = getcustomasset('Blackflash1.mp3')
    _Sound3.Volume = 1
    _Sound3.Looped = false
    _Sound3.Parent = game:GetService('SoundService')

    print('Blackflash1 sound imported successfully')
end
if game:GetService('SoundService'):FindFirstChild('Blackflash2') then
    print('Blackflash2 sound already exists')
else
    writefile('Blackflash2.mp3', game:HttpGet('https://github.com/Onihub-sigma/Sounds-For-Gojo-Hopefully-/raw/refs/heads/main/Black%20Flash%202.mp3'))

    local _Sound4 = Instance.new('Sound', game:GetService('SoundService'))

    _Sound4.Name = 'Blackflash2'
    _Sound4.SoundId = getcustomasset('Blackflash2.mp3')
    _Sound4.Volume = 1
    _Sound4.Looped = false
    _Sound4.Parent = game:GetService('SoundService')

    print('Blackflash2 sound imported successfully')
end
if game:GetService('SoundService'):FindFirstChild('Blackflash2Start') then
    print('Blackflash2Start sound already exists')
else
    writefile('Blackflash2Start.mp3', game:HttpGet('https://github.com/Onihub-sigma/Sounds-For-Gojo-Hopefully-/raw/refs/heads/main/Black%20Flash%202%20Start.mp3'))

    local _Sound5 = Instance.new('Sound', game:GetService('SoundService'))

    _Sound5.Name = 'Blackflash2Start'
    _Sound5.SoundId = getcustomasset('Blackflash2Start.mp3')
    _Sound5.Volume = 1
    _Sound5.Looped = false
    _Sound5.Parent = game:GetService('SoundService')

    print('Blackflash2Start sound imported successfully')
end
if game:GetService('SoundService'):FindFirstChild('Blackflash3') then
    print('Blackflash3 sound already exists')
else
    writefile('Blackflash3.mp3', game:HttpGet('https://github.com/Onihub-sigma/Sounds-For-Gojo-Hopefully-/raw/refs/heads/main/Blackflash%203.mp3'))

    local _Sound6 = Instance.new('Sound', game:GetService('SoundService'))

    _Sound6.Name = 'Blackflash3'
    _Sound6.SoundId = getcustomasset('Blackflash3.mp3')
    _Sound6.Volume = 1
    _Sound6.Looped = false
    _Sound6.Parent = game:GetService('SoundService')

    print('Blackflash3 sound imported successfully')
end
if game:GetService('SoundService'):FindFirstChild('Ult') then
    print('Ult sound already exists')
else
    writefile('Ult.mp3', game:HttpGet('https://github.com/Onihub-sigma/Sounds-For-Gojo-Hopefully-/raw/refs/heads/main/Yuji%20Sukuna%20Ult2.mp3'))

    local _Sound7 = Instance.new('Sound', game:GetService('SoundService'))

    _Sound7.Name = 'Ult'
    _Sound7.SoundId = getcustomasset('Ult.mp3')
    _Sound7.Volume = 1
    _Sound7.Looped = false
    _Sound7.Parent = game:GetService('SoundService')

    print('Ult sound imported successfully')
end

local _LocalPlayer2 = game.Players.LocalPlayer
local _ScreenGui2 = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')

_ScreenGui2.Parent = _LocalPlayer2:WaitForChild('PlayerGui')
_ScreenGui2.IgnoreGuiInset = true
_Frame.Parent = _ScreenGui2
_Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_Frame.Size = UDim2.new(1, 0, 1, 0)
_Frame.Position = UDim2.new(0, 0, 0, 0)
_Frame.BackgroundTransparency = 1

(function()
    local function v15()
        for v14 = 0, 1, 0.01 do
            _Frame.BackgroundTransparency = v14

            task.wait(0.01)
        end
    end

    (function()
        for v16 = 1, 0, -0.1 do
            _Frame.BackgroundTransparency = v16

            task.wait(0.01)
        end
    end)()
    task.delay(1.3, v15)
    task.delay(6, function()
        _ScreenGui2:Destroy()
    end)
end)()

local _ItadoriSpawn = game:GetService('SoundService'):WaitForChild('ItadoriSpawn');

(function(p18, p19, p20, p21)
    if _ItadoriSpawn then
        _ItadoriSpawn.TimePosition = p18 or 0
        _ItadoriSpawn.Volume = p19 or 10

        _ItadoriSpawn:Play()
        task.delay(p20, function()
            local v22 = _ItadoriSpawn.Volume / (p21 * 60)

            for _ = 1, p21 * 60 do
                if _ItadoriSpawn.Volume <= 0 then
                    _ItadoriSpawn:Stop()

                    break
                end

                _ItadoriSpawn.Volume = _ItadoriSpawn.Volume - v22

                task.wait(0.016666666666666666)
            end
        end)
    else
        warn('Sound not found!')
    end
end)(0.25, 4, 6, 2)
task.wait(1)

local _LocalPlayer3 = game.Players.LocalPlayer
local v24 = _LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait()
local _CurrentCamera = game.Workspace.CurrentCamera
local _HumanoidRootPart = v24:WaitForChild('HumanoidRootPart')

v24:WaitForChild('Humanoid')

_CurrentCamera.CameraType = Enum.CameraType.Scriptable

local _TweenService = game:GetService('TweenService')
local u28 = nil
local u29 = nil
local _BodyVelocity = Instance.new('BodyVelocity')

_BodyVelocity.MaxForce = Vector3.new(100000, 100000, 100000)
_BodyVelocity.Velocity = Vector3.new(0, 0, 0);

(function()
    local v31 = CFrame.new(_HumanoidRootPart.Position + Vector3.new(-5, 0, 5), _HumanoidRootPart.Position)
    local v32 = CFrame.new(_HumanoidRootPart.Position + Vector3.new(-5, 2, 3), _HumanoidRootPart.Position)

    _CurrentCamera.CFrame = v31
    u28 = _TweenService:Create(_CurrentCamera, TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, 0, true), {CFrame = v32})

    u28:Play()

    local v33 = Vector3.new(0, math.rad(135), 0)

    _HumanoidRootPart.CFrame = CFrame.new(_HumanoidRootPart.Position) * CFrame.Angles(v33.X, v33.Y, v33.Z)
    _BodyVelocity.Parent = _HumanoidRootPart
end)()
task.delay(3, function()
    if u28 then
        u28:Cancel()

        u29 = _CurrentCamera.CFrame
    end

    _CurrentCamera.CameraType = Enum.CameraType.Custom
    _CurrentCamera.CFrame = u29
    _BodyVelocity.Parent = nil
end)

local u34 = '119325239112989'
local u35 = 6
local u36 = 0.65

local function u43(p37, p38, p39)
    local _Animation = Instance.new('Animation')

    _Animation.AnimationId = 'rbxassetid://' .. u34

    local _Humanoid = p37:FindFirstChildOfClass('Humanoid')

    if _Humanoid then
        local u42 = _Humanoid:LoadAnimation(_Animation)

        u42:Play()
        u42:AdjustSpeed(p38 or 1)
        task.delay(p39 or u35, function()
            u42:Stop()
        end)
    else
        warn('Humanoid not found in character.')
    end
end
local function v45(p44)
    u43(p44, u36, u35)
end

if _LocalPlayer3.Character then
    v45(_LocalPlayer3.Character)
else
    _LocalPlayer3.CharacterAdded:Connect(v45)
end

game:GetService('Players').LocalPlayer.PlayerGui.ScreenGui.MagicHealth.Health.Bar.Bar.ImageColor3 = Color3.fromRGB(255, 0, 0)
game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('1').Base.ToolName.Text = 'Divergent Fist'
game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('2').Base.ToolName.Text = 'Left Right'
game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('3').Base.ToolName.Text = 'Off Me'
game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('4').Base.ToolName.Text = 'Goodnight'

local _PlayerGui = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')

local function v50()
    local _ScreenGui3 = _PlayerGui:FindFirstChild('ScreenGui')

    if _ScreenGui3 then
        local _MagicHealth = _ScreenGui3:FindFirstChild('MagicHealth')
        local v49 = _MagicHealth and _MagicHealth:FindFirstChild('TextLabel')

        if v49 then
            v49.Text = 'Last Resort'
        end
    end
end

_PlayerGui.DescendantAdded:Connect(v50)
v50()

local u51 = '10468665991'
local u52 = '18896127525'
local u53 = ''
local u54 = 2
local u55 = 0
local u56 = 1.75
local u57 = 1.7
local u58 = 0
local u59 = 0
local u60 = 0
local _LocalPlayer4 = game.Players.LocalPlayer
local _ = game:GetService('TextChatService')
local _ = game:GetService('ReplicatedStorage')

local function u96(p62, p63, p64, p65, p66, p67)
    local _Humanoid2 = p62:FindFirstChildOfClass('Humanoid')

    if _Humanoid2 then
        local function v75(p69, p70, p71)
            local _Animation2 = Instance.new('Animation')

            _Animation2.AnimationId = 'rbxassetid://' .. p69

            local _Animator = _Humanoid2:FindFirstChildOfClass('Animator')

            if not _Animator then
                return nil
            end

            local v74 = _Animator:LoadAnimation(_Animation2)

            v74:Play()
            v74:AdjustSpeed(p71 or 1)

            if p70 and 0 < p70 then
                v74.TimePosition = p70
            end

            return v74
        end

        local v76 = v75(u52, p67, p63)
        local _BlackflashStart1 = game:GetService('SoundService'):WaitForChild('BlackflashStart1');

        (function(p78, p79, p80, p81)
            if _BlackflashStart1 then
                _BlackflashStart1.TimePosition = p78 or 0
                _BlackflashStart1.Volume = p79 or 10

                _BlackflashStart1:Play()
                task.delay(p80, function()
                    local v82 = _BlackflashStart1.Volume / (p81 * 60)

                    for _ = 1, p81 * 60 do
                        if _BlackflashStart1.Volume <= 0 then
                            _BlackflashStart1:Stop()

                            break
                        end

                        _BlackflashStart1.Volume = _BlackflashStart1.Volume - v82

                        task.wait(0.016666666666666666)
                    end
                end)
            else
                warn('Sound not found!')
            end
        end)(0, 6, 19, 3)
        task.wait(0.65)

        local _Blackflash1 = game:GetService('SoundService'):WaitForChild('Blackflash1');

        (function(p84, p85, p86, p87)
            if _Blackflash1 then
                _Blackflash1.TimePosition = p84 or 0
                _Blackflash1.Volume = p85 or 10

                _Blackflash1:Play()
                task.delay(p86, function()
                    local v88 = _Blackflash1.Volume / (p87 * 60)

                    for _ = 1, p87 * 60 do
                        if _Blackflash1.Volume <= 0 then
                            _Blackflash1:Stop()

                            break
                        end

                        _Blackflash1.Volume = _Blackflash1.Volume - v88

                        task.wait(0.016666666666666666)
                    end
                end)
            else
                warn('Sound not found!')
            end
        end)(0, 6, 19, 3)

        local _Part = Instance.new('Part')

        game.Debris:AddItem(_Part, 5)

        _Part.CFrame = game.Players.LocalPlayer.Character['Right Arm'].CFrame

        local _ParticleEmitter = Instance.new('ParticleEmitter')
        local _ParticleEmitter2 = Instance.new('ParticleEmitter')
        local _ParticleEmitter3 = Instance.new('ParticleEmitter')
        local _ParticleEmitter4 = Instance.new('ParticleEmitter')
        local _ParticleEmitter5 = Instance.new('ParticleEmitter')

        _Part.Anchored = true
        _Part.BottomSurface = Enum.SurfaceType.Smooth
        _Part.CanCollide = false
        _Part.EnableFluidForces = false
        _Part.Size = Vector3.new(1, 1, 1)
        _Part.TopSurface = Enum.SurfaceType.Smooth
        _Part.Transparency = 1
        _Part.Name = 'BlackFlashHit'
        _Part.Parent = workspace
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
        _ParticleEmitter.Parent = _Part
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
        _ParticleEmitter2.Parent = _Part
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
        _ParticleEmitter3.Parent = _Part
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
        _ParticleEmitter4.Parent = _Part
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
        _ParticleEmitter5.Parent = _Part

        if v76 then
            task.wait(p65)
            v76:Stop()

            local v95 = v75(u53, p67, p64)

            if v95 then
                task.wait(p66)
                v95:Stop()
            end
        end
    end
end
local function u100(p97)
    local _Character = _LocalPlayer4.Character
    local v99 = _Character and _Character:FindFirstChild('HumanoidRootPart')

    if v99 then
        v99.Anchored = p97
    end
end
local function u103(p101)
    if p101 and (p101.Animation and p101.Animation.AnimationId == 'rbxassetid://' .. u51) then
        p101:Stop()

        local _Character2 = _LocalPlayer4.Character

        if _Character2 then
            u100(true)
            task.delay(u58, function()
                u100(false)
            end)
            task.wait(u59)
            u96(_Character2, u56, u57, u54, u55, u60)
        end
    end
end
local function v106(p104)
    local _Humanoid3 = p104:FindFirstChildOfClass('Humanoid')

    if _Humanoid3 then
        _Humanoid3.AnimationPlayed:Connect(u103)
    end
end

if _LocalPlayer4.Character then
    v106(_LocalPlayer4.Character)
end

_LocalPlayer4.CharacterAdded:Connect(v106)

local u107 = '10469493270'
local u108 = '13532562418'
local _LocalPlayer5 = game.Players.LocalPlayer

local function u113(p110)
    local _Animation3 = Instance.new('Animation')

    _Animation3.AnimationId = 'rbxassetid://' .. u108

    local _Humanoid4 = p110:FindFirstChildOfClass('Humanoid')

    if _Humanoid4 then
        _Humanoid4:LoadAnimation(_Animation3):Play()
    end
end
local function u116(p114)
    if p114 and (p114.Animation and p114.Animation.AnimationId == 'rbxassetid://' .. u107) then
        p114:Stop()

        local _Character3 = game.Players.LocalPlayer.Character

        if _Character3 then
            u113(_Character3)
        end
    end
end
local function v119(p117)
    local _Humanoid5 = p117:FindFirstChildOfClass('Humanoid')

    if _Humanoid5 then
        _Humanoid5.AnimationPlayed:Connect(u116)
    end
end

if _LocalPlayer5.Character then
    v119(_LocalPlayer5.Character)
end

_LocalPlayer5.CharacterAdded:Connect(v119)

local u120 = '10469630950'
local u121 = '100059874351664'
local _LocalPlayer6 = game.Players.LocalPlayer

local function u126(p123)
    local _Animation4 = Instance.new('Animation')

    _Animation4.AnimationId = 'rbxassetid://' .. u121

    local _Humanoid6 = p123:FindFirstChildOfClass('Humanoid')

    if _Humanoid6 then
        _Humanoid6:LoadAnimation(_Animation4):Play()
    end
end
local function u129(p127)
    if p127 and (p127.Animation and p127.Animation.AnimationId == 'rbxassetid://' .. u120) then
        p127:Stop()

        local _Character4 = game.Players.LocalPlayer.Character

        if _Character4 then
            u126(_Character4)
        end
    end
end
local function v132(p130)
    local _Humanoid7 = p130:FindFirstChildOfClass('Humanoid')

    if _Humanoid7 then
        _Humanoid7.AnimationPlayed:Connect(u129)
    end
end

if _LocalPlayer6.Character then
    v132(_LocalPlayer6.Character)
end

_LocalPlayer6.CharacterAdded:Connect(v132)

local u133 = '10469639222'
local u134 = '123005629431309'
local _LocalPlayer7 = game.Players.LocalPlayer

local function u139(p136)
    local _Animation5 = Instance.new('Animation')

    _Animation5.AnimationId = 'rbxassetid://' .. u134

    local _Humanoid8 = p136:FindFirstChildOfClass('Humanoid')

    if _Humanoid8 then
        _Humanoid8:LoadAnimation(_Animation5):Play()
    end
end
local function u142(p140)
    if p140 and (p140.Animation and p140.Animation.AnimationId == 'rbxassetid://' .. u133) then
        p140:Stop()

        local _Character5 = game.Players.LocalPlayer.Character

        if _Character5 then
            u139(_Character5)
        end
    end
end
local function v145(p143)
    local _Humanoid9 = p143:FindFirstChildOfClass('Humanoid')

    if _Humanoid9 then
        _Humanoid9.AnimationPlayed:Connect(u142)
    end
end

if _LocalPlayer7.Character then
    v145(_LocalPlayer7.Character)
end

_LocalPlayer7.CharacterAdded:Connect(v145)

local u146 = '10469643643'
local u147 = '13294471966'
local _LocalPlayer8 = game.Players.LocalPlayer

local function u155(p149)
    local _Humanoid10 = p149:FindFirstChildOfClass('Humanoid')

    if _Humanoid10 then
        local v151, v152, v153 = pairs(_Humanoid10:GetPlayingAnimationTracks())

        while true do
            local v154

            v153, v154 = v151(v152, v153)

            if v153 == nil then
                break
            end

            v154:Stop()
        end
    end
end
local function u159(p156)
    u155(p156)

    local _Animation6 = Instance.new('Animation')

    _Animation6.AnimationId = 'rbxassetid://' .. u147

    local _Humanoid11 = p156:FindFirstChildOfClass('Humanoid')

    if _Humanoid11 then
        _Humanoid11:LoadAnimation(_Animation6):Play()
    end
end
local function u162(p160)
    if p160 and (p160.Animation and p160.Animation.AnimationId == 'rbxassetid://' .. u146) then
        p160:Stop()

        local _Character6 = _LocalPlayer8.Character

        if _Character6 then
            u159(_Character6)
        end
    end
end
local function v165(p163)
    local _Humanoid12 = p163:FindFirstChildOfClass('Humanoid')

    if _Humanoid12 then
        _Humanoid12.AnimationPlayed:Connect(u162)
    end
end

if _LocalPlayer8.Character then
    v165(_LocalPlayer8.Character)
end

_LocalPlayer8.CharacterAdded:Connect(v165)

local u166 = '10466974800'
local u167 = '12273188754'
local u168 = ''
local u169 = 1.5
local u170 = 0
local u171 = 1.2
local u172 = 1
local u173 = 0
local u174 = 0
local u175 = 0
local _LocalPlayer9 = game.Players.LocalPlayer
local _ = game:GetService('TextChatService')
local _ = game:GetService('ReplicatedStorage')

local function u193(p177, p178, p179, p180, p181, p182)
    local _Humanoid13 = p177:FindFirstChildOfClass('Humanoid')

    if _Humanoid13 then
        local function v190(p184, p185, p186)
            local _Animation7 = Instance.new('Animation')

            _Animation7.AnimationId = 'rbxassetid://' .. p184

            local _Animator2 = _Humanoid13:FindFirstChildOfClass('Animator')

            if not _Animator2 then
                return nil
            end

            local v189 = _Animator2:LoadAnimation(_Animation7)

            v189:Play()
            v189:AdjustSpeed(p186 or 1)

            if p185 and 0 < p185 then
                v189.TimePosition = p185
            end

            return v189
        end

        local v191 = v190(u167, p182, p178)

        if v191 then
            task.wait(p180)
            v191:Stop()

            local v192 = v190(u168, p182, p179)

            if v192 then
                task.wait(p181)
                v192:Stop()
            end
        end
    end
end
local function u197(p194)
    local _Character7 = _LocalPlayer9.Character
    local v196 = _Character7 and _Character7:FindFirstChild('HumanoidRootPart')

    if v196 then
        v196.Anchored = p194
    end
end
local function u200(p198)
    if p198 and (p198.Animation and p198.Animation.AnimationId == 'rbxassetid://' .. u166) then
        p198:Stop()

        local _Character8 = _LocalPlayer9.Character

        if _Character8 then
            u197(true)
            task.delay(u173, function()
                u197(false)
            end)
            task.wait(u174)
            u193(_Character8, u171, u172, u169, u170, u175)
        end
    end
end
local function v203(p201)
    local _Humanoid14 = p201:FindFirstChildOfClass('Humanoid')

    if _Humanoid14 then
        _Humanoid14.AnimationPlayed:Connect(u200)
    end
end

if _LocalPlayer9.Character then
    v203(_LocalPlayer9.Character)
end

_LocalPlayer9.CharacterAdded:Connect(v203)

local u204 = '10471336737'
local u205 = '18181348446'
local u206 = ''
local u207 = 1.5
local u208 = 0
local u209 = 0.9
local u210 = 1
local u211 = 0
local u212 = 0
local u213 = 0
local _LocalPlayer10 = game.Players.LocalPlayer
local _ = game:GetService('TextChatService')
local _ = game:GetService('ReplicatedStorage')

local function u280(p215, p216, p217, p218, p219, p220)
    local _Humanoid15 = p215:FindFirstChildOfClass('Humanoid')

    if _Humanoid15 then
        local function v228(p222, p223, p224)
            local _Animation8 = Instance.new('Animation')

            _Animation8.AnimationId = 'rbxassetid://' .. p222

            local _Animator3 = _Humanoid15:FindFirstChildOfClass('Animator')

            if not _Animator3 then
                return nil
            end

            local v227 = _Animator3:LoadAnimation(_Animation8)

            v227:Play()
            v227:AdjustSpeed(p224 or 1)

            if p223 and 0 < p223 then
                v227.TimePosition = p223
            end

            return v227
        end

        local v229 = v228(u205, p220, p216)
        local _Blackflash2Start = game:GetService('SoundService'):WaitForChild('Blackflash2Start');

        (function(p231, p232, p233, p234)
            if _Blackflash2Start then
                _Blackflash2Start.TimePosition = p231 or 0
                _Blackflash2Start.Volume = p232 or 10

                _Blackflash2Start:Play()
                task.delay(p233, function()
                    local v235 = _Blackflash2Start.Volume / (p234 * 60)

                    for _ = 1, p234 * 60 do
                        if _Blackflash2Start.Volume <= 0 then
                            _Blackflash2Start:Stop()

                            break
                        end

                        _Blackflash2Start.Volume = _Blackflash2Start.Volume - v235

                        task.wait(0.016666666666666666)
                    end
                end)
            else
                warn('Sound not found!')
            end
        end)(0, 5, 19, 3)
        game:GetService('ReplicatedStorage')

        local _LocalPlayer11 = game:GetService('Players').LocalPlayer
        local u237 = 0.4
        local _R = Enum.KeyCode.R
        local _ScreenGui4 = Instance.new('ScreenGui', _LocalPlayer11.PlayerGui)
        local _TextLabel = Instance.new('TextLabel', _ScreenGui4)

        _TextLabel.Text = ''
        _TextLabel.Size = UDim2.new(0, 400, 0, 450)
        _TextLabel.Position = UDim2.new(0.5, -200, 0.5, -25)
        _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.TextSize = 48

        local function v274()
            _TextLabel.Visible = true

            local v241 = tick()

            while tick() - v241 < u237 do
                if game:GetService('UserInputService'):IsKeyDown(_R) then
                    _TextLabel.Text = ''
                    _TextLabel.TextColor3 = Color3.fromRGB(255, 0, 0)

                    local _Blackflash2 = game:GetService('SoundService'):WaitForChild('Blackflash2');

                    (function(p243, p244, p245, p246)
                        if _Blackflash2 then
                            _Blackflash2.TimePosition = p243 or 0
                            _Blackflash2.Volume = p244 or 10

                            _Blackflash2:Play()
                            task.delay(p245, function()
                                local v247 = _Blackflash2.Volume / (p246 * 60)

                                for _ = 1, p246 * 60 do
                                    if _Blackflash2.Volume <= 0 then
                                        _Blackflash2:Stop()

                                        break
                                    end

                                    _Blackflash2.Volume = _Blackflash2.Volume - v247

                                    task.wait(0.016666666666666666)
                                end
                            end)
                        else
                            warn('Sound not found!')
                        end
                    end)(0, 7, 19, 3)

                    local _Part2 = Instance.new('Part')

                    game.Debris:AddItem(_Part2, 5)

                    _Part2.CFrame = game.Players.LocalPlayer.Character['Left Leg'].CFrame

                    local _ParticleEmitter6 = Instance.new('ParticleEmitter')
                    local _ParticleEmitter7 = Instance.new('ParticleEmitter')
                    local _ParticleEmitter8 = Instance.new('ParticleEmitter')
                    local _ParticleEmitter9 = Instance.new('ParticleEmitter')
                    local _ParticleEmitter10 = Instance.new('ParticleEmitter')

                    _Part2.Anchored = true
                    _Part2.BottomSurface = Enum.SurfaceType.Smooth
                    _Part2.CanCollide = false
                    _Part2.EnableFluidForces = false
                    _Part2.Size = Vector3.new(1, 1, 1)
                    _Part2.TopSurface = Enum.SurfaceType.Smooth
                    _Part2.Transparency = 1
                    _Part2.Name = 'BlackFlashHit'
                    _Part2.Parent = workspace
                    _ParticleEmitter6.Acceleration = Vector3.new(0, 5, 0)
                    _ParticleEmitter6.Brightness = 15
                    _ParticleEmitter6.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0), 0),
                        ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0), 0),
                    })
                    _ParticleEmitter6.Drag = 7
                    _ParticleEmitter6.EmissionDirection = Enum.NormalId.Front
                    _ParticleEmitter6.Enabled = false
                    _ParticleEmitter6.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
                    _ParticleEmitter6.Lifetime = NumberRange.new(1, 2)
                    _ParticleEmitter6.Orientation = Enum.ParticleOrientation.VelocityParallel
                    _ParticleEmitter6.Rate = 400

                    _ParticleEmitter6:Emit(20)

                    _ParticleEmitter6.RotSpeed = NumberRange.new(-300, 300)
                    _ParticleEmitter6.Rotation = NumberRange.new(0, 360)
                    _ParticleEmitter6.Size = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 4, 2),
                        NumberSequenceKeypoint.new(1, 0, 0),
                    })
                    _ParticleEmitter6.Speed = NumberRange.new(20, 150)
                    _ParticleEmitter6.SpreadAngle = Vector2.new(360, 360)
                    _ParticleEmitter6.Texture = 'rbxassetid://17547405831'
                    _ParticleEmitter6.Name = 'Sparks2'
                    _ParticleEmitter6.Parent = _Part2
                    _ParticleEmitter7.Brightness = 10
                    _ParticleEmitter7.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0), 0),
                        ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0), 0),
                    })
                    _ParticleEmitter7.EmissionDirection = Enum.NormalId.Front
                    _ParticleEmitter7.Enabled = false
                    _ParticleEmitter7.Lifetime = NumberRange.new(0.05, 0.05)
                    _ParticleEmitter7.Orientation = Enum.ParticleOrientation.VelocityParallel
                    _ParticleEmitter7.Rate = 200

                    _ParticleEmitter7:Emit(20)

                    _ParticleEmitter7.Rotation = NumberRange.new(-360, 360)
                    _ParticleEmitter7.Size = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 10, 0),
                        NumberSequenceKeypoint.new(1, 62.2016, 0),
                    })
                    _ParticleEmitter7.Speed = NumberRange.new(0.1, 0.1)
                    _ParticleEmitter7.SpreadAngle = Vector2.new(360, 360)
                    _ParticleEmitter7.Squash = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, -3, 0),
                        NumberSequenceKeypoint.new(1, 2.5125, 0),
                    })
                    _ParticleEmitter7.Texture = 'rbxassetid://7994629137'
                    _ParticleEmitter7.Name = 'Blast'
                    _ParticleEmitter7.Parent = _Part2
                    _ParticleEmitter8.Brightness = 5
                    _ParticleEmitter8.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0), 0),
                        ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0), 0),
                    })
                    _ParticleEmitter8.Drag = 3
                    _ParticleEmitter8.Enabled = false
                    _ParticleEmitter8.FlipbookFramerate = NumberRange.new(20, 40)
                    _ParticleEmitter8.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
                    _ParticleEmitter8.FlipbookStartRandom = true
                    _ParticleEmitter8.Lifetime = NumberRange.new(0.2, 1.3)
                    _ParticleEmitter8.LockedToPart = true
                    _ParticleEmitter8.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
                    _ParticleEmitter8.Rate = 100

                    _ParticleEmitter8:Emit(20)

                    _ParticleEmitter8.Rotation = NumberRange.new(0, 360)
                    _ParticleEmitter8.Size = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0, 0),
                        NumberSequenceKeypoint.new(0.033642, 12.5435, 11.3034),
                        NumberSequenceKeypoint.new(0.075642, 16.0988, 11.5298),
                        NumberSequenceKeypoint.new(0.109642, 9.43785, 12.5917),
                        NumberSequenceKeypoint.new(0.177642, 14.175, 13.7364),
                        NumberSequenceKeypoint.new(1, 13.9192, 13.4744),
                    })
                    _ParticleEmitter8.Speed = NumberRange.new(0.001, 10)
                    _ParticleEmitter8.SpreadAngle = Vector2.new(360, 360)
                    _ParticleEmitter8.Texture = 'rbxassetid://14255829980'
                    _ParticleEmitter8.ZOffset = 2
                    _ParticleEmitter8.Name = 'Lightning'
                    _ParticleEmitter8.Parent = _Part2
                    _ParticleEmitter9.Brightness = 3
                    _ParticleEmitter9.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0), 0),
                        ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0), 0),
                    })
                    _ParticleEmitter9.Enabled = false
                    _ParticleEmitter9.Lifetime = NumberRange.new(0.1, 0.1)
                    _ParticleEmitter9.LightEmission = 1
                    _ParticleEmitter9.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
                    _ParticleEmitter9.Rate = 100

                    _ParticleEmitter9:Emit(20)

                    _ParticleEmitter9.Rotation = NumberRange.new(-360, 360)
                    _ParticleEmitter9.Size = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 80, 0),
                        NumberSequenceKeypoint.new(1, 80, 0),
                    })
                    _ParticleEmitter9.Speed = NumberRange.new(0.01, 0.01)
                    _ParticleEmitter9.SpreadAngle = Vector2.new(360, 360)
                    _ParticleEmitter9.Squash = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, -3, 0),
                        NumberSequenceKeypoint.new(1, 0, 0),
                    })
                    _ParticleEmitter9.Texture = 'rbxassetid://1053548563'
                    _ParticleEmitter9.Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0, 0),
                        NumberSequenceKeypoint.new(1, 1, 0),
                    })
                    _ParticleEmitter9.Name = 'Wind2'
                    _ParticleEmitter9.Parent = _Part2
                    _ParticleEmitter10.Brightness = 15
                    _ParticleEmitter10.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0), 0),
                        ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0), 0),
                    })
                    _ParticleEmitter10.Drag = 7
                    _ParticleEmitter10.EmissionDirection = Enum.NormalId.Front
                    _ParticleEmitter10.Enabled = false
                    _ParticleEmitter10.Lifetime = NumberRange.new(0.8, 1.3)
                    _ParticleEmitter10.Orientation = Enum.ParticleOrientation.VelocityParallel
                    _ParticleEmitter10.Rate = 400

                    _ParticleEmitter10:Emit(20)

                    _ParticleEmitter10.Rotation = NumberRange.new(90, 90)
                    _ParticleEmitter10.Size = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 4.02858, 3.04993),
                        NumberSequenceKeypoint.new(0.205642, 1.84193, 1.74011),
                        NumberSequenceKeypoint.new(1, 0, 0),
                    })
                    _ParticleEmitter10.Speed = NumberRange.new(40, 200)
                    _ParticleEmitter10.SpreadAngle = Vector2.new(360, 360)
                    _ParticleEmitter10.Squash = NumberSequence.new({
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
                    _ParticleEmitter10.Texture = 'rbxassetid://15407518755'
                    _ParticleEmitter10.Name = 'Sparks'
                    _ParticleEmitter10.Parent = _Part2

                    local _LocalPlayer12 = game.Players.LocalPlayer
                    local u255 = _LocalPlayer12.Character or _LocalPlayer12.CharacterAdded:Wait()
                    local v256 = u255
                    local u257 = u255.WaitForChild(v256, 'HumanoidRootPart')

                    local function v260(p258)
                        if p258 then
                            local v259 = p258.Position - p258.CFrame.LookVector * 5

                            u257.CFrame = CFrame.new(v259, p258.Position)
                        else
                            print('No humanoids found nearby.')
                        end
                    end

                    local v270 = (function(p261)
                        local v262, v263, v264 = ipairs(workspace:GetDescendants())
                        local v265 = p261 or 50
                        local v266 = nil

                        while true do
                            local v267

                            v264, v267 = v262(v263, v264)

                            if v264 == nil then
                                break
                            end
                            if v267:IsA('Humanoid') and v267.Parent ~= u255 then
                                local _HumanoidRootPart2 = v267.Parent:FindFirstChild('HumanoidRootPart')

                                if _HumanoidRootPart2 then
                                    local _Magnitude = (u257.Position - _HumanoidRootPart2.Position).Magnitude

                                    if _Magnitude < v265 then
                                        v266 = _HumanoidRootPart2
                                        v265 = _Magnitude
                                    end
                                end
                            end
                        end

                        return v266
                    end)(50)
                    local v271 = tick()

                    task.wait(0.5)

                    local v272 = 1.4
                    local v273 = 0

                    while tick() - v271 < v272 do
                        v260(v270)
                        task.wait(v273)
                    end

                    wait(1)

                    _TextLabel.Visible = false

                    return true
                end

                wait(0.1)
            end

            _TextLabel.Text = ''
            _TextLabel.TextColor3 = Color3.fromRGB(255, 0, 0)

            wait(1)

            _TextLabel.Visible = false

            return false
        end

        task.wait(0.225)

        local _LocalPlayer13 = game.Players.LocalPlayer
        local u276 = _LocalPlayer13.Character or _LocalPlayer13.CharacterAdded:Wait();

        (function(p277)
            local _Highlight = Instance.new('Highlight')

            _Highlight.Parent = u276
            _Highlight.Adornee = u276
            _Highlight.FillColor = Color3.fromRGB(255, 0, 0)
            _Highlight.FillTransparency = 0.5
            _Highlight.OutlineTransparency = 0

            task.delay(p277, function()
                _Highlight:Destroy()
            end)
        end)(0.5)
        v274()

        if v229 then
            task.wait(p218)
            v229:Stop()

            local v279 = v228(u206, p220, p217)

            if v279 then
                task.wait(p219)
                v279:Stop()
            end
        end
    end
end
local function u284(p281)
    local _Character9 = _LocalPlayer10.Character
    local v283 = _Character9 and _Character9:FindFirstChild('HumanoidRootPart')

    if v283 then
        v283.Anchored = p281
    end
end
local function u287(p285)
    if p285 and (p285.Animation and p285.Animation.AnimationId == 'rbxassetid://' .. u204) then
        p285:Stop()

        local _Character10 = _LocalPlayer10.Character

        if _Character10 then
            u284(true)
            task.delay(u211, function()
                u284(false)
            end)
            task.wait(u212)
            u280(_Character10, u209, u210, u207, u208, u213)
        end
    end
end
local function v290(p288)
    local _Humanoid16 = p288:FindFirstChildOfClass('Humanoid')

    if _Humanoid16 then
        _Humanoid16.AnimationPlayed:Connect(u287)
    end
end

if _LocalPlayer10.Character then
    v290(_LocalPlayer10.Character)
end

_LocalPlayer10.CharacterAdded:Connect(v290)

local u291 = '12510170988'
local u292 = '18179181663'
local u293 = ''
local u294 = 1.5
local u295 = 0
local u296 = 0.9
local u297 = 1
local u298 = 0.5
local u299 = 0
local u300 = 0
local _LocalPlayer14 = game.Players.LocalPlayer
local _ = game:GetService('TextChatService')
local _ = game:GetService('ReplicatedStorage')

local function u330(p302, p303, p304, p305, p306, p307)
    local _Humanoid17 = p302:FindFirstChildOfClass('Humanoid')

    if _Humanoid17 then
        local function v315(p309, p310, p311)
            local _Animation9 = Instance.new('Animation')

            _Animation9.AnimationId = 'rbxassetid://' .. p309

            local _Animator4 = _Humanoid17:FindFirstChildOfClass('Animator')

            if not _Animator4 then
                return nil
            end

            local v314 = _Animator4:LoadAnimation(_Animation9)

            v314:Play()
            v314:AdjustSpeed(p311 or 1)

            if p310 and 0 < p310 then
                v314.TimePosition = p310
            end

            return v314
        end

        local v316 = v315(u292, p307, p303)
        local _Blackflash3 = game:GetService('SoundService'):WaitForChild('Blackflash3');

        (function(p318, p319, p320, p321)
            if _Blackflash3 then
                _Blackflash3.TimePosition = p318 or 0
                _Blackflash3.Volume = p319 or 10

                _Blackflash3:Play()
                task.delay(p320, function()
                    local v322 = _Blackflash3.Volume / (p321 * 60)

                    for _ = 1, p321 * 60 do
                        if _Blackflash3.Volume <= 0 then
                            _Blackflash3:Stop()

                            break
                        end

                        _Blackflash3.Volume = _Blackflash3.Volume - v322

                        task.wait(0.016666666666666666)
                    end
                end)
            else
                warn('Sound not found!')
            end
        end)(0.1, 5, 19, 3)
        task.wait(0.55)

        local _Part3 = Instance.new('Part')

        game.Debris:AddItem(_Part3, 5)

        _Part3.CFrame = game.Players.LocalPlayer.Character['Left Leg'].CFrame

        local _ParticleEmitter11 = Instance.new('ParticleEmitter')
        local _ParticleEmitter12 = Instance.new('ParticleEmitter')
        local _ParticleEmitter13 = Instance.new('ParticleEmitter')
        local _ParticleEmitter14 = Instance.new('ParticleEmitter')
        local _ParticleEmitter15 = Instance.new('ParticleEmitter')

        _Part3.Anchored = true
        _Part3.BottomSurface = Enum.SurfaceType.Smooth
        _Part3.CanCollide = false
        _Part3.EnableFluidForces = false
        _Part3.Size = Vector3.new(1, 1, 1)
        _Part3.TopSurface = Enum.SurfaceType.Smooth
        _Part3.Transparency = 1
        _Part3.Name = 'BlackFlashHit'
        _Part3.Parent = workspace
        _ParticleEmitter11.Acceleration = Vector3.new(0, 5, 0)
        _ParticleEmitter11.Brightness = 15
        _ParticleEmitter11.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0), 0),
            ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0), 0),
        })
        _ParticleEmitter11.Drag = 7
        _ParticleEmitter11.EmissionDirection = Enum.NormalId.Front
        _ParticleEmitter11.Enabled = false
        _ParticleEmitter11.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
        _ParticleEmitter11.Lifetime = NumberRange.new(1, 2)
        _ParticleEmitter11.Orientation = Enum.ParticleOrientation.VelocityParallel
        _ParticleEmitter11.Rate = 400

        _ParticleEmitter11:Emit(20)

        _ParticleEmitter11.RotSpeed = NumberRange.new(-300, 300)
        _ParticleEmitter11.Rotation = NumberRange.new(0, 360)
        _ParticleEmitter11.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 4, 2),
            NumberSequenceKeypoint.new(1, 0, 0),
        })
        _ParticleEmitter11.Speed = NumberRange.new(20, 150)
        _ParticleEmitter11.SpreadAngle = Vector2.new(360, 360)
        _ParticleEmitter11.Texture = 'rbxassetid://17547405831'
        _ParticleEmitter11.Name = 'Sparks2'
        _ParticleEmitter11.Parent = _Part3
        _ParticleEmitter12.Brightness = 10
        _ParticleEmitter12.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0), 0),
            ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0), 0),
        })
        _ParticleEmitter12.EmissionDirection = Enum.NormalId.Front
        _ParticleEmitter12.Enabled = false
        _ParticleEmitter12.Lifetime = NumberRange.new(0.05, 0.05)
        _ParticleEmitter12.Orientation = Enum.ParticleOrientation.VelocityParallel
        _ParticleEmitter12.Rate = 200

        _ParticleEmitter12:Emit(20)

        _ParticleEmitter12.Rotation = NumberRange.new(-360, 360)
        _ParticleEmitter12.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 10, 0),
            NumberSequenceKeypoint.new(1, 62.2016, 0),
        })
        _ParticleEmitter12.Speed = NumberRange.new(0.1, 0.1)
        _ParticleEmitter12.SpreadAngle = Vector2.new(360, 360)
        _ParticleEmitter12.Squash = NumberSequence.new({
            NumberSequenceKeypoint.new(0, -3, 0),
            NumberSequenceKeypoint.new(1, 2.5125, 0),
        })
        _ParticleEmitter12.Texture = 'rbxassetid://7994629137'
        _ParticleEmitter12.Name = 'Blast'
        _ParticleEmitter12.Parent = _Part3
        _ParticleEmitter13.Brightness = 5
        _ParticleEmitter13.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0), 0),
            ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0), 0),
        })
        _ParticleEmitter13.Drag = 3
        _ParticleEmitter13.Enabled = false
        _ParticleEmitter13.FlipbookFramerate = NumberRange.new(20, 40)
        _ParticleEmitter13.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
        _ParticleEmitter13.FlipbookStartRandom = true
        _ParticleEmitter13.Lifetime = NumberRange.new(0.2, 1.3)
        _ParticleEmitter13.LockedToPart = true
        _ParticleEmitter13.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
        _ParticleEmitter13.Rate = 100

        _ParticleEmitter13:Emit(20)

        _ParticleEmitter13.Rotation = NumberRange.new(0, 360)
        _ParticleEmitter13.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0, 0),
            NumberSequenceKeypoint.new(0.033642, 12.5435, 11.3034),
            NumberSequenceKeypoint.new(0.075642, 16.0988, 11.5298),
            NumberSequenceKeypoint.new(0.109642, 9.43785, 12.5917),
            NumberSequenceKeypoint.new(0.177642, 14.175, 13.7364),
            NumberSequenceKeypoint.new(1, 13.9192, 13.4744),
        })
        _ParticleEmitter13.Speed = NumberRange.new(0.001, 10)
        _ParticleEmitter13.SpreadAngle = Vector2.new(360, 360)
        _ParticleEmitter13.Texture = 'rbxassetid://14255829980'
        _ParticleEmitter13.ZOffset = 2
        _ParticleEmitter13.Name = 'Lightning'
        _ParticleEmitter13.Parent = _Part3
        _ParticleEmitter14.Brightness = 3
        _ParticleEmitter14.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0), 0),
            ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0), 0),
        })
        _ParticleEmitter14.Enabled = false
        _ParticleEmitter14.Lifetime = NumberRange.new(0.1, 0.1)
        _ParticleEmitter14.LightEmission = 1
        _ParticleEmitter14.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
        _ParticleEmitter14.Rate = 100

        _ParticleEmitter14:Emit(20)

        _ParticleEmitter14.Rotation = NumberRange.new(-360, 360)
        _ParticleEmitter14.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 80, 0),
            NumberSequenceKeypoint.new(1, 80, 0),
        })
        _ParticleEmitter14.Speed = NumberRange.new(0.01, 0.01)
        _ParticleEmitter14.SpreadAngle = Vector2.new(360, 360)
        _ParticleEmitter14.Squash = NumberSequence.new({
            NumberSequenceKeypoint.new(0, -3, 0),
            NumberSequenceKeypoint.new(1, 0, 0),
        })
        _ParticleEmitter14.Texture = 'rbxassetid://1053548563'
        _ParticleEmitter14.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0, 0),
            NumberSequenceKeypoint.new(1, 1, 0),
        })
        _ParticleEmitter14.Name = 'Wind2'
        _ParticleEmitter14.Parent = _Part3
        _ParticleEmitter15.Brightness = 15
        _ParticleEmitter15.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0), 0),
            ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0), 0),
        })
        _ParticleEmitter15.Drag = 7
        _ParticleEmitter15.EmissionDirection = Enum.NormalId.Front
        _ParticleEmitter15.Enabled = false
        _ParticleEmitter15.Lifetime = NumberRange.new(0.8, 1.3)
        _ParticleEmitter15.Orientation = Enum.ParticleOrientation.VelocityParallel
        _ParticleEmitter15.Rate = 400

        _ParticleEmitter15:Emit(20)

        _ParticleEmitter15.Rotation = NumberRange.new(90, 90)
        _ParticleEmitter15.Size = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 4.02858, 3.04993),
            NumberSequenceKeypoint.new(0.205642, 1.84193, 1.74011),
            NumberSequenceKeypoint.new(1, 0, 0),
        })
        _ParticleEmitter15.Speed = NumberRange.new(40, 200)
        _ParticleEmitter15.SpreadAngle = Vector2.new(360, 360)
        _ParticleEmitter15.Squash = NumberSequence.new({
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
        _ParticleEmitter15.Texture = 'rbxassetid://15407518755'
        _ParticleEmitter15.Name = 'Sparks'
        _ParticleEmitter15.Parent = _Part3

        if v316 then
            task.wait(p305)
            v316:Stop()

            local v329 = v315(u293, p307, p304)

            if v329 then
                task.wait(p306)
                v329:Stop()
            end
        end
    end
end
local function u334(p331)
    local _Character11 = _LocalPlayer14.Character
    local u333 = _Character11 and _Character11:FindFirstChild('HumanoidRootPart')

    if u333 then
        task.delay(0.5, function()
            u333.Anchored = p331
        end)
    end
end
local function u337(p335)
    if p335 and (p335.Animation and p335.Animation.AnimationId == 'rbxassetid://' .. u291) then
        p335:Stop()

        local _Character12 = _LocalPlayer14.Character

        if _Character12 then
            u334(true)
            task.delay(u298, function()
                u334(false)
            end)
            task.wait(u299)
            u330(_Character12, u296, u297, u294, u295, u300)
        end
    end
end
local function v340(p338)
    local _Humanoid18 = p338:FindFirstChildOfClass('Humanoid')

    if _Humanoid18 then
        _Humanoid18.AnimationPlayed:Connect(u337)
    end
end

if _LocalPlayer14.Character then
    v340(_LocalPlayer14.Character)
end

_LocalPlayer14.CharacterAdded:Connect(v340)

local u341 = '12447707844'
local u342 = '17097745294'
local u343 = ''
local u344 = 3
local u345 = 0
local u346 = 0.775
local u347 = 1
local u348 = 2
local u349 = 0
local u350 = 0.575
local _LocalPlayer15 = game.Players.LocalPlayer
local _ = game:GetService('TextChatService')
local _ = game:GetService('ReplicatedStorage')

local function u419(p352, p353, p354, p355, p356, p357)
    local _Humanoid19 = p352:FindFirstChildOfClass('Humanoid')

    if _Humanoid19 then
        local function v365(p359, p360, p361)
            local _Animation10 = Instance.new('Animation')

            _Animation10.AnimationId = 'rbxassetid://' .. p359

            local _Animator5 = _Humanoid19:FindFirstChildOfClass('Animator')

            if not _Animator5 then
                return nil
            end

            local v364 = _Animator5:LoadAnimation(_Animation10)

            v364:Play()
            v364:AdjustSpeed(p361 or 1)

            if p360 and 0 < p360 then
                v364.TimePosition = p360
            end

            return v364
        end

        local v366 = v365(u342, p357, p353)

        if v366 then
            local _Ult = game:GetService('SoundService'):WaitForChild('Ult');

            (function(p368, p369, p370, p371)
                if _Ult then
                    _Ult.TimePosition = p368 or 0
                    _Ult.Volume = p369 or 10

                    _Ult:Play()
                    task.delay(p370, function()
                        local v372 = _Ult.Volume / (p371 * 60)

                        for _ = 1, p371 * 60 do
                            if _Ult.Volume <= 0 then
                                _Ult:Stop()

                                break
                            end

                            _Ult.Volume = _Ult.Volume - v372

                            task.wait(0.016666666666666666)
                        end
                    end)
                else
                    warn('Sound not found!')
                end
            end)(0, 7, 999999, 1)
            task.wait(0.45)

            local _Players = game:GetService('Players')
            local _TweenService2 = game:GetService('TweenService')
            local _ = _Players.LocalPlayer
            local _CurrentCamera2 = workspace.CurrentCamera
            local v376 = 0.75

            local function v379(p377, p378)
                _TweenService2:Create(_CurrentCamera2, TweenInfo.new(p378, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {FieldOfView = p377}):Play()
            end

            v379(5, v376)

            local _LocalPlayer16 = game.Players.LocalPlayer
            local _ScreenGui5 = Instance.new('ScreenGui')
            local _Frame2 = Instance.new('Frame')

            _ScreenGui5.Parent = _LocalPlayer16:WaitForChild('PlayerGui')
            _ScreenGui5.IgnoreGuiInset = true
            _ScreenGui5.DisplayOrder = 11
            _Frame2.Parent = _ScreenGui5
            _Frame2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            _Frame2.Size = UDim2.new(1, 0, 1, 0)
            _Frame2.Position = UDim2.new(0, 0, 0, 0)
            _Frame2.BackgroundTransparency = 1

            (function()
                local function v384()
                    for v383 = 0, 1, 0.01 do
                        _Frame2.BackgroundTransparency = v383

                        task.wait(0.001)
                    end
                end

                (function()
                    for v385 = 1, -1, -0.01 do
                        _Frame2.BackgroundTransparency = v385

                        task.wait(0.001)
                    end
                end)()
                task.delay(6.75, v384)
                task.delay(9, function()
                    _ScreenGui5:Destroy()
                end)
            end)()

            local _LocalPlayer17 = game.Players.LocalPlayer;

            (_LocalPlayer17.Character or _LocalPlayer17.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-164.739944, 675.706604, 366.508911, 0.68498224, 7.62936878e-8, -0.728559792, 4.23227231e-9, 1, 1.08697627e-7, 0.728559792, -7.75394042e-8, 0.68498224)

            local _Sigma = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui'):WaitForChild('Sigma')
            local _Sigma2 = _Sigma:FindFirstChild('Sigma')

            _Sigma.DisplayOrder = 12

            (function(p389, p390, p391)
                if _Sigma2 then
                    _Sigma2.TimePosition = p389 or 0
                    _Sigma2.Volume = p390 or 1
                    _Sigma2.Visible = true

                    _Sigma2:Play()
                    task.delay(p391, function()
                        _Sigma2:Pause()

                        _Sigma2.Visible = false

                        print('')
                    end)
                else
                    warn('Video not found!')
                end
            end)(0, 1, 5)
            task.wait(0)

            local _PlayerGui2 = game.Players.LocalPlayer:WaitForChild('PlayerGui')
            local _ScreenGui6 = Instance.new('ScreenGui')

            _ScreenGui6.Name = 'SubtitleGui'
            _ScreenGui6.Parent = _PlayerGui2
            _ScreenGui6.DisplayOrder = 13

            local _TextLabel2 = Instance.new('TextLabel')

            _TextLabel2.Size = UDim2.new(0.6, 0, 0.05, 0)
            _TextLabel2.Position = UDim2.new(0.2, 0, 0.8, 0)
            _TextLabel2.BackgroundTransparency = 1
            _TextLabel2.TextColor3 = Color3.new(1, 1, 1)
            _TextLabel2.Font = Enum.Font.SourceSansBold
            _TextLabel2.TextScaled = true
            _TextLabel2.TextTransparency = 1
            _TextLabel2.Parent = _ScreenGui6

            local _UIStroke = Instance.new('UIStroke')

            _UIStroke.Parent = _TextLabel2
            _UIStroke.Thickness = 2
            _UIStroke.Color = Color3.new(0, 0, 0)
            _UIStroke.Transparency = 1

            local function u404(p396, p397, p398)
                local _TextTransparency = p396.TextTransparency
                local _UIStroke2 = p396:FindFirstChild('UIStroke')
                local v401 = _UIStroke2 and (_UIStroke2.Transparency or 1) or 1
                local v402 = (p397 - _TextTransparency) / (p398 * 30)
                local v403 = _UIStroke2 and ((p397 - v401) / (p398 * 30) or 0) or 0

                for _ = 1, p398 * 30 do
                    p396.TextTransparency = p396.TextTransparency + v402

                    if _UIStroke2 then
                        _UIStroke2.Transparency = _UIStroke2.Transparency + v403
                    end

                    task.wait(0.03333333333333333)
                end

                p396.TextTransparency = p397

                if _UIStroke2 then
                    _UIStroke2.Transparency = p397
                end
            end
            local function u407(p405, p406)
                _TextLabel2.Text = p405

                u404(_TextLabel2, 0, 0.75)
                task.delay(p406, function()
                    u404(_TextLabel2, 1, 0.5)
                end)
            end

            task.delay(2.5, function()
                u407('Dont Look Inside Me Without Permission. I Hate It, Brat', 2.5)
            end)
            wait(6.65)

            local _LocalPlayer18 = game.Players.LocalPlayer;

            (_LocalPlayer18.Character or _LocalPlayer18.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(90.7040024, 439.510559, -112.626213, -0.930123031, 8.131393509999999e-8, -0.367248118, 5.53169279e-8, 1, 8.131393509999999e-8, 0.367248118, 5.53169279e-8, -0.930123031)
            game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('1').Base.ToolName.Text = '?'
            game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('2').Base.ToolName.Text = '?'
            game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('3').Base.ToolName.Text = 'Strong Dismantle Blast'
            game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('4').Base.ToolName.Text = '?'

            local _PlayerGui3 = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')

            local function v413()
                local _ScreenGui7 = _PlayerGui3:FindFirstChild('ScreenGui')

                if _ScreenGui7 then
                    local _MagicHealth2 = _ScreenGui7:FindFirstChild('MagicHealth')
                    local v412 = _MagicHealth2 and _MagicHealth2:FindFirstChild('TextLabel')

                    if v412 then
                        v412.Text = 'Last Resort'
                    end
                end
            end

            _PlayerGui3.DescendantAdded:Connect(v413)
            v413()
            v379(70, v376)

            local _LocalPlayer19 = game.Players.LocalPlayer
            local v415 = _LocalPlayer19.Character or _LocalPlayer19.CharacterAdded:Wait()
            local _Animation11 = Instance.new('Animation')

            _Animation11.AnimationId = 'rbxassetid://15957374019'

            local v417 = v415:WaitForChild('Humanoid'):LoadAnimation(_Animation11)

            v417:Play()

            v417.TimePosition = 0

            v417:AdjustSpeed(0.75)
            task.wait(p355)
            v366:Stop()

            local v418 = v365(u343, p357, p354)

            if v418 then
                task.wait(p356)
                v418:Stop()
            end
        end
    end
end
local function u423(p420)
    local _Character13 = _LocalPlayer15.Character
    local u422 = _Character13 and _Character13:FindFirstChild('HumanoidRootPart')

    if u422 then
        task.delay(0.5, function()
            u422.Anchored = p420
        end)
    end
end
local function u426(p424)
    if p424 and (p424.Animation and p424.Animation.AnimationId == 'rbxassetid://' .. u341) then
        p424:Stop()

        local _Character14 = _LocalPlayer15.Character

        if _Character14 then
            u423(true)
            task.delay(u348, function()
                u423(false)
            end)
            task.wait(u349)
            u419(_Character14, u346, u347, u344, u345, u350)
        end
    end
end
local function v429(p427)
    local _Humanoid20 = p427:FindFirstChildOfClass('Humanoid')

    if _Humanoid20 then
        _Humanoid20.AnimationPlayed:Connect(u426)
    end
end

if _LocalPlayer15.Character then
    v429(_LocalPlayer15.Character)
end

_LocalPlayer15.CharacterAdded:Connect(v429)

local u430 = '12983333733'
local u431 = '13073745835'
local u432 = ''
local u433 = 11
local u434 = 0
local u435 = 0.1
local u436 = 1
local u437 = 0
local u438 = 0
local u439 = 0
local _LocalPlayer20 = game.Players.LocalPlayer
local _ = game:GetService('TextChatService')
local _ = game:GetService('ReplicatedStorage')

local function u446()
    local _CurrentCamera3 = game.Workspace.CurrentCamera
    local _CFrame = _CurrentCamera3.CFrame

    _CurrentCamera3:Destroy()

    local _Character15 = _LocalPlayer20.Character
    local v444 = _Character15 and _Character15:FindFirstChildWhichIsA('Humanoid')

    if v444 then
        local _Camera = Instance.new('Camera')

        _Camera.Parent = game.Workspace
        game.Workspace.CurrentCamera = _Camera
        _Camera.CameraSubject = v444
        _Camera.CameraType = Enum.CameraType.Custom
        _Camera.CFrame = _CFrame
        _LocalPlayer20.CameraMinZoomDistance = 0.5
        _LocalPlayer20.CameraMaxZoomDistance = 400
        _LocalPlayer20.CameraMode = Enum.CameraMode.Classic

        if _Character15:FindFirstChild('Head') then
            _Character15.Head.Anchored = false
        end
    end
end
local function u481(p447, p448, p449, p450, p451, p452)
    local _Humanoid21 = p447:FindFirstChildOfClass('Humanoid')

    if _Humanoid21 then
        local function v460(p454, p455, p456)
            local _Animation12 = Instance.new('Animation')

            _Animation12.AnimationId = 'rbxassetid://' .. p454

            local _Animator6 = _Humanoid21:FindFirstChildOfClass('Animator')

            if not _Animator6 then
                return nil
            end

            local v459 = _Animator6:LoadAnimation(_Animation12)

            v459:Play()
            v459:AdjustSpeed(p456 or 1)

            if p455 and 0 < p455 then
                v459.TimePosition = p455
            end

            return v459
        end

        local v461 = v460(u431, p452, p448)

        if v461 then
            u446()

            local function u464(p462)
                local _NoRotate = (p462.Character or p462.CharacterAdded:Wait()):FindFirstChild('NoRotate')

                if _NoRotate and _NoRotate:IsA('Accessory') then
                    _NoRotate:Destroy()
                    print('')
                else
                    print('')
                end
            end

            if game.Players.LocalPlayer then
                local _LocalPlayer21 = game.Players.LocalPlayer

                _LocalPlayer21.CharacterAdded:Connect(function(_)
                    u464(_LocalPlayer21)
                end)

                if _LocalPlayer21.Character then
                    u464(_LocalPlayer21)
                end
            else
                game.Players.PlayerAdded:Connect(function(p466)
                    p466.CharacterAdded:Connect(function(_)
                        u464(p466)
                    end)

                    if p466.Character then
                        u464(p466)
                    end
                end)
            end

            local _Ult2 = game:GetService('SoundService'):WaitForChild('Ult');

            (function(p468, p469, p470, p471, p472)
                if _Ult2 then
                    _Ult2.TimePosition = p468 or 0
                    _Ult2.Volume = 0

                    _Ult2:Play()

                    local v473 = p469 / (p470 * 60)

                    for _ = 1, p470 * 60 do
                        if _Ult2.Volume >= p469 then
                            _Ult2.Volume = p469

                            break
                        end

                        _Ult2.Volume = _Ult2.Volume + v473

                        task.wait(0.016666666666666666)
                    end

                    task.delay(p471, function()
                        local v474 = _Ult2.Volume / (p472 * 60)

                        for _ = 1, p472 * 60 do
                            if _Ult2.Volume <= 0 then
                                _Ult2:Stop()

                                break
                            end

                            _Ult2.Volume = _Ult2.Volume - v474

                            task.wait(0.016666666666666666)
                        end
                    end)
                else
                    warn('Sound not found!')
                end
            end)(254.1, 6.5, 1, 11, 5)

            game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('1').Base.ToolName.Text = 'Divergent Fist'
            game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('2').Base.ToolName.Text = 'Left Right'
            game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('3').Base.ToolName.Text = 'Off Me'
            game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('4').Base.ToolName.Text = 'Goodnight'

            local _PlayerGui4 = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')

            local function v479()
                local _ScreenGui8 = _PlayerGui4:FindFirstChild('ScreenGui')

                if _ScreenGui8 then
                    local _MagicHealth3 = _ScreenGui8:FindFirstChild('MagicHealth')
                    local v478 = _MagicHealth3 and _MagicHealth3:FindFirstChild('TextLabel')

                    if v478 then
                        v478.Text = 'Last Resort'
                    end
                end
            end

            _PlayerGui4.DescendantAdded:Connect(v479)
            v479()
            task.wait(p450)
            v461:Stop()

            local v480 = v460(u432, p452, p449)

            if v480 then
                task.wait(p451)
                v480:Stop()
            end
        end
    end
end
local function u485(p482)
    local _Character16 = _LocalPlayer20.Character
    local v484 = _Character16 and _Character16:FindFirstChild('HumanoidRootPart')

    if v484 then
        v484.Anchored = p482
    end
end
local function u488(p486)
    if p486 and (p486.Animation and p486.Animation.AnimationId == 'rbxassetid://' .. u430) then
        p486:Stop()

        local _Character17 = _LocalPlayer20.Character

        if _Character17 then
            u485(true)
            task.delay(u437, function()
                u485(false)
            end)
            task.wait(u438)
            u481(_Character17, u435, u436, u433, u434, u439)
        end
    end
end
local function v491(p489)
    local _Humanoid22 = p489:FindFirstChildOfClass('Humanoid')

    if _Humanoid22 then
        _Humanoid22.AnimationPlayed:Connect(u488)
    end
end

if _LocalPlayer20.Character then
    v491(_LocalPlayer20.Character)
end

_LocalPlayer20.CharacterAdded:Connect(v491)
