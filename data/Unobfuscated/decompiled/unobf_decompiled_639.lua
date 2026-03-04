
local _Notify = loadstring(game:HttpGet('https://raw.githubusercontent.com/DozeIsOkLol/NotificationLibs/refs/heads/main/AkaliNotif/AkaliNotifSource.lua'))().Notify

wait(0.1)
_Notify({
    Title = 'HEWWO :3333',
    Description = 'This script was based on sudden changes sans',
    Duration = 5,
})
_Notify({
    Title = 'This Script was made by Wiretap on discord',
    Description = 'NOT GOLDENHEAD',
    Duration = 5,
})
_Notify({
    Title = 'Small note: there is no ult, and dont use omni too',
    Duration = 5,
})
_Notify({
    Title = 'BTW You can press P to turn on and off the music',
    Duration = 5,
})

local _LocalPlayer = game:GetService('Players').LocalPlayer
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'DecalWithTextAndSound'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.Parent = _LocalPlayer:WaitForChild('PlayerGui')

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 300, 0, 360)
_Frame.Position = UDim2.new(0.5, -150, 0.5, -180)
_Frame.BackgroundTransparency = 1
_Frame.Parent = _ScreenGui

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Size = UDim2.new(0, 300, 0, 300)
_ImageLabel.Position = UDim2.new(0, 0, 0, 0)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Image = 'rbxassetid://134107944741783'
_ImageLabel.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0, 50)
_TextLabel.Position = UDim2.new(0, 0, 1, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'tell goldenhead to kill himself'
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 24
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextStrokeTransparency = 0.2
_TextLabel.Parent = _Frame

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(1, 0, 0, 50)
_TextLabel2.Position = UDim2.new(0, 0, 1.2, 0)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Text = ''
_TextLabel2.Font = Enum.Font.GothamBold
_TextLabel2.TextSize = 24
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.TextStrokeTransparency = 0.2
_TextLabel2.Parent = _Frame

local _Sound = Instance.new('Sound')

_Sound.SoundId = 'rbxassetid://2084290015'
_Sound.Volume = 1
_Sound.PlaybackSpeed = 1
_Sound.TimePosition = 0
_Sound.Parent = workspace

_Sound:Play()

_ImageLabel.ImageTransparency = 1
_TextLabel2.TextTransparency = 1

for v9 = 1, 20 do
    local v10 = v9

    task.wait(0.05)

    _ImageLabel.ImageTransparency = 1 - v10 / 20
    _TextLabel2.TextTransparency = 1 - v10 / 20
end

task.wait(1)

for v11 = 1, 20 do
    local v12 = v11

    task.wait(0.05)

    _ImageLabel.ImageTransparency = v12 / 20
    _TextLabel2.TextTransparency = v12 / 20
end

_Sound:Stop()
_Frame:Destroy()

local _LocalPlayer2 = game:GetService('Players').LocalPlayer
local _RunService = game:GetService('RunService')
local _MagicHealth = _LocalPlayer2:WaitForChild('PlayerGui'):WaitForChild('Bar'):WaitForChild('MagicHealth')
local _Bar = _MagicHealth.Health.Bar.Bar
local _Glow = _MagicHealth.Health.Glow
local _TextLabel3 = _MagicHealth.TextLabel

_TextLabel3.RichText = true
_TextLabel3.Text = 'SUDDEN CHANGES'

_RunService.Heartbeat:Connect(function()
    _Bar.Image = 'rbxassetid://17136251960'
    _Glow.Image = 'rbxassetid://17136251821'
    _Bar.ImageColor3 = Color3.fromRGB(90, 0, 0)
end)

local v19 = 'Yes'
local v20 = 0
local v21 = 0
local v22 = 15316883289
local v23 = 0
local v24 = 0
local v25 = 0
local v26 = 0
local v27 = 0
local v28 = 0
local v29 = 0
local v30 = 0
local v31 = 0
local v32 = 0
local v33 = 0
local v34 = 0
local v35 = 0
local v36 = 0
local v37 = 0

local function v49(p38)
    if p38 == 0 then
        return
    else
        local v39 = game:GetObjects('rbxassetid://' .. p38)[1]

        if v39 and v39:IsA('Accessory') then
            if v39:FindFirstChild('Handle') then
                v39.Parent = game.Players.LocalPlayer.Character

                if v39:FindFirstChild('ThumbnailConfiguration') then
                    v39:FindFirstChild('ThumbnailConfiguration'):Destroy()
                end

                local v40, v41, v42 = ipairs(game.Players.LocalPlayer.Character:GetDescendants())

                while true do
                    local v43

                    v42, v43 = v40(v41, v42)

                    if v42 == nil then
                        break
                    end

                    local v44, v45, v46 = ipairs(v39:WaitForChild('Handle'):GetChildren())

                    while true do
                        local v47

                        v46, v47 = v44(v45, v46)

                        if v46 == nil then
                            break
                        end
                        if v47:IsA('Attachment') and v43:FindFirstChild(v47.Name) and v43:FindFirstChild(v47.Name):IsA('Attachment') then
                            local _Weld = Instance.new('Weld', v39.Handle)

                            _Weld.Name = 'AccessoryWeld'
                            _Weld.Part0 = v39:FindFirstChild('Handle')
                            _Weld.Part1 = v43
                            _Weld.C0 = v47.CFrame
                            _Weld.C1 = v43:FindFirstChild(v47.Name).CFrame

                            return
                        end
                    end
                end
            end
        else
            return
        end
    end
end
local function v61(p50)
    if p50 == 0 then
        return
    else
        local v51 = game:GetObjects('rbxassetid://' .. p50)[1]

        if v51 and v51:IsA('Accessory') then
            if v51:FindFirstChild('Handle') then
                game.Players.LocalPlayer.Character.Head.Transparency = 1
                game.Players.LocalPlayer.Character.Head:FindFirstChild('face').Transparency = 1
                v51.Parent = game.Players.LocalPlayer.Character

                if v51:FindFirstChild('ThumbnailConfiguration') then
                    v51:FindFirstChild('ThumbnailConfiguration'):Destroy()
                end

                local v52, v53, v54 = ipairs(game.Players.LocalPlayer.Character:GetDescendants())

                while true do
                    local v55

                    v54, v55 = v52(v53, v54)

                    if v54 == nil then
                        break
                    end

                    local v56, v57, v58 = ipairs(v51:WaitForChild('Handle'):GetChildren())

                    while true do
                        local v59

                        v58, v59 = v56(v57, v58)

                        if v58 == nil then
                            break
                        end
                        if v59:IsA('Attachment') and v55:FindFirstChild(v59.Name) and v55:FindFirstChild(v59.Name):IsA('Attachment') then
                            local _Weld2 = Instance.new('Weld', v51.Handle)

                            _Weld2.Name = 'AccessoryWeld'
                            _Weld2.Part0 = v51:FindFirstChild('Handle')
                            _Weld2.Part1 = v55
                            _Weld2.C0 = v59.CFrame
                            _Weld2.C1 = v55:FindFirstChild(v59.Name).CFrame

                            return
                        end
                    end
                end
            end
        else
            return
        end
    end
end
local function v68(p62, p63)
    if p62 == 0 then
        return
    else
        local v64 = game:GetObjects('rbxassetid://' .. p62)[1]

        if v64 and v64:IsA('Accessory') then
            if v64:FindFirstChild('Handle') then
                local _MeshId = v64.Handle.SpecialMesh.MeshId
                local _TextureId = v64.Handle.SpecialMesh.TextureId

                if game.Players.LocalPlayer.Character[p63]:FindFirstChildOfClass('SpecialMesh') then
                    game.Players.LocalPlayer.Character[p63]:FindFirstChildOfClass('SpecialMesh'):Destroy()
                end

                local _SpecialMesh = Instance.new('SpecialMesh', game.Players.LocalPlayer.Character[p63])

                _SpecialMesh.MeshId = _MeshId
                _SpecialMesh.TextureId = _TextureId
            end
        else
            return
        end
    end
end

if v20 ~= 0 then
    local v69 = game:GetObjects('rbxassetid://' .. v20)[1]

    if not v69:FindFirstChild('face') then
        return
    end

    game.Players.LocalPlayer.Character.Head.face.Texture = v69.face.Texture

    v69:Destroy()
end
if v19 == 'Yes' then
    local v70, v71, v72 = ipairs(game.Players.LocalPlayer.Character:GetDescendants())

    while true do
        local v73

        v72, v73 = v70(v71, v72)

        if v72 == nil then
            break
        end
        if v73:IsA('Accessory') and v73:FindFirstChild('Handle') then
            v73:Destroy()
        end
    end
end

v49(v21)
v49(v22)
v49(v23)
v49(v24)
v49(v25)
v49(v26)
v49(v27)
v49(v28)
v49(v29)
v49(v30)
v49(v31)
v61(v32)
v68(v33, 'Right Arm')
v68(v34, 'Left Arm')
v68(v35, 'Torso')
v68(v36, 'Right Leg')
v68(v37, 'Left Leg')

local _LocalPlayer3 = game.Players.LocalPlayer
local v75 = _LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait()
local _BodyColors = v75:FindFirstChild('Body Colors')

if _BodyColors then
    local _Reallyblack = BrickColor.new('Really black')

    BrickColor.new('Institutional white')

    _BodyColors.HeadColor = _Reallyblack
    _BodyColors.LeftArmColor = _Reallyblack
    _BodyColors.RightArmColor = _Reallyblack
    _BodyColors.LeftLegColor = _Reallyblack
    _BodyColors.RightLegColor = _Reallyblack
    _BodyColors.TorsoColor = _Reallyblack
end

(v75:FindFirstChildOfClass('Shirt') or Instance.new('Shirt', v75)).ShirtTemplate = 'http://www.roblox.com/asset/?id=113087428684625'
(v75:FindFirstChildOfClass('Pants') or Instance.new('Pants', v75)).PantsTemplate = 'http://www.roblox.com/asset/?id=113087428684625'

local function v90(p78, p79)
    local _Humanoid = game.Players.LocalPlayer.Character.Humanoid

    local function v89(p81)
        local v82 = tonumber(string.match(p81.Animation.AnimationId, '%d+'))
        local v83, v84, v85 = ipairs(p78)

        while true do
            local v86

            v85, v86 = v83(v84, v85)

            if v85 == nil then
                break
            end
            if v82 == v86 then
                p81:Stop()

                local _Animation = Instance.new('Animation')

                _Animation.AnimationId = 'rbxassetid://' .. p79

                local v88 = _Humanoid:LoadAnimation(_Animation)

                v88:Play()
                v88:AdjustSpeed(1.3)
            end
        end
    end

    _Humanoid.AnimationPlayed:Connect(v89)
end

v90({10469493270}, 13532600125)
v90({10469630950}, 17325510002)
v90({10469639222}, 17325522388)
v90({10469643643}, 17325537719)

local _LocalPlayer4 = game.Players.LocalPlayer
local u92 = _LocalPlayer4.Character or _LocalPlayer4.CharacterAdded:Wait()
local _RightArm = u92:FindFirstChild('Right Arm')

if _RightArm and u92:FindFirstChild('Left Arm') then
    (function(p94, p95, p96, p97)
        local _Part = Instance.new('Part')

        _Part.Name = p95
        _Part.BottomSurface = Enum.SurfaceType.Smooth
        _Part.TopSurface = Enum.SurfaceType.Smooth
        _Part.Size = Vector3.new(4, 1, 2)
        _Part.Anchored = false
        _Part.CanCollide = false

        local _SpecialMesh2 = Instance.new('SpecialMesh')

        _SpecialMesh2.Scale = Vector3.new(1.2, 1.2, 1.2)
        _SpecialMesh2.MeshId = 'rbxassetid://94505985198973'
        _SpecialMesh2.TextureId = 'rbxassetid://8867158779'
        _SpecialMesh2.MeshType = Enum.MeshType.FileMesh
        _SpecialMesh2.Parent = _Part

        local _Motor6D = Instance.new('Motor6D')

        _Motor6D.Part0 = p94
        _Motor6D.Part1 = _Part
        _Motor6D.Parent = p94
        _Motor6D.C0 = CFrame.new(p96.X, p96.Y, p96.Z) * CFrame.Angles(math.rad(p97.X), math.rad(p97.Y), math.rad(p97.Z))
        _Part.Parent = u92
    end)(_RightArm, 'Revolver', Vector3.new(0, -1.2, -0.4), Vector3.new(0, -90, 100))
    pcall(function()
        getgenv().Idle:Disconnect()
    end)

    getgenv().Idle = game.Players.LocalPlayer.Character.Humanoid.AnimationPlayed:Connect(function(p101)
        if p101.Animation.AnimationId == 'rbxassetid://14516273501' then
            local _Animation2 = Instance.new('Animation')

            _Animation2.AnimationId = 'rbxassetid://15957371124'

            local u103 = game.Players.LocalPlayer.Character.Humanoid:LoadAnimation(_Animation2)

            u103.Priority = Enum.AnimationPriority.Idle
            u103.Looped = true

            local v104 = u103

            u103.Play(v104, 0.3)

            local v105 = u103

            u103.AdjustSpeed(v105, 0)

            local u106 = 0.8
            local u107 = 0.9
            local u108 = 1.5
            local u109 = 0
            local v112 = game:GetService('RunService').Heartbeat:Connect(function(p110)
                u109 = (u109 + p110) % (u108 * 2)

                local v111 = (math.sin(u109 / u108 * math.pi - math.pi / 2) + 1) / 2

                u103.TimePosition = u106 + (u107 - u106) * v111
            end)

            p101.Stopped:Wait()

            local v113 = u103

            u103.Stop(v113, 0.3)
            v112:Disconnect()
        end
    end)
    game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('1').Base.ToolName.Text = 'Charged Shot'
    game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('2').Base.ToolName.Text = 'Bullet Blitz'
    game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('3').Base.ToolName.Text = 'Force Push'
    game.Players.LocalPlayer.PlayerGui:FindFirstChild('Hotbar'):FindFirstChild('Backpack'):FindFirstChild('Hotbar'):FindFirstChild('4').Base.ToolName.Text = 'Fatal Upper-Shot'

    local _PlayerGui = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')

    local function v118()
        local _ScreenGui2 = _PlayerGui:FindFirstChild('ScreenGui')

        if _ScreenGui2 then
            local _MagicHealth2 = _ScreenGui2:FindFirstChild('MagicHealth')
            local v117 = _MagicHealth2 and _MagicHealth2:FindFirstChild('TextLabel')

            if v117 then
                v117.Text = 'FIRE!'
            end
        end
    end

    _PlayerGui.DescendantAdded:Connect(v118)
    v118()

    local u119 = 10468665991
    local _LocalPlayer5 = game.Players.LocalPlayer;

    (_LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p121)
        if p121.Animation.AnimationId == 'rbxassetid://' .. u119 then
            local _Humanoid2 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
            local v123, v124, v125 = pairs(_Humanoid2:GetPlayingAnimationTracks())

            while true do
                local v126

                v125, v126 = v123(v124, v125)

                if v125 == nil then
                    break
                end

                v126:Stop()
            end

            local _Animation3 = Instance.new('Animation')

            _Animation3.AnimationId = 'rbxassetid://12618271998'

            local u128 = _Humanoid2:LoadAnimation(_Animation3)

            u128:Play()
            u128:AdjustSpeed(0.5)

            u128.TimePosition = 0

            u128:AdjustSpeed(1)
            task.wait(0.7)

            local v129 = game.ReplicatedStorage.Resources.SpinMoveVfx.SoftSlam.Attachment:Clone()

            v129.Parent = game.Players.LocalPlayer.Character['Right Arm']

            local v130, v131, v132 = ipairs(v129:GetChildren())

            while true do
                local v133

                v132, v133 = v130(v131, v132)

                if v132 == nil then
                    break
                end
                if v133:IsA('ParticleEmitter') then
                    v133:Emit(10)

                    v133.Color = ColorSequence.new(Color3.fromRGB(50, 50, 0))
                end
            end

            local _PlayerGui2 = _LocalPlayer5:WaitForChild('PlayerGui')
            local _ScreenGui3 = Instance.new('ScreenGui')

            _ScreenGui3.Parent = _PlayerGui2
            _ScreenGui3.ResetOnSpawn = false

            local _Frame2 = Instance.new('Frame')

            _Frame2.Size = UDim2.new(1, 0, 1, 0)
            _Frame2.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
            _Frame2.BackgroundTransparency = 0.7
            _Frame2.Position = UDim2.new(0, 0, 0, 0)
            _Frame2.Parent = _ScreenGui3

            task.delay(0.1, function()
                _ScreenGui3:Destroy()
            end)
            delay(1.8, function()
                u128:Stop()
            end)
        end
    end)

    local u137 = 10466974800
    local _LocalPlayer6 = game.Players.LocalPlayer;

    (_LocalPlayer6.Character or _LocalPlayer6.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p139)
        if p139.Animation.AnimationId == 'rbxassetid://' .. u137 then
            local _Humanoid3 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
            local v141, v142, v143 = pairs(_Humanoid3:GetPlayingAnimationTracks())

            while true do
                local v144

                v143, v144 = v141(v142, v143)

                if v143 == nil then
                    break
                end

                v144:Stop()
            end

            local _Animation4 = Instance.new('Animation')

            _Animation4.AnimationId = 'rbxassetid://13073745835'

            local v146 = _Humanoid3:LoadAnimation(_Animation4)

            v146:Play()
            v146:AdjustSpeed(0.9)

            v146.TimePosition = 0

            v146:AdjustSpeed(0.9)

            local _PlayerGui3 = _LocalPlayer6:WaitForChild('PlayerGui')
            local _ScreenGui4 = Instance.new('ScreenGui')

            _ScreenGui4.Parent = _PlayerGui3
            _ScreenGui4.ResetOnSpawn = false

            local _Frame3 = Instance.new('Frame')

            _Frame3.Size = UDim2.new(1, 0, 1, 0)
            _Frame3.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
            _Frame3.BackgroundTransparency = 0.7
            _Frame3.Position = UDim2.new(0, 0, 0, 0)
            _Frame3.Parent = _ScreenGui4

            task.delay(0.1, function()
                _ScreenGui4:Destroy()
            end)
            task.wait(0.2)

            local _PlayerGui4 = _LocalPlayer6:WaitForChild('PlayerGui')
            local _ScreenGui5 = Instance.new('ScreenGui')

            _ScreenGui5.Parent = _PlayerGui4
            _ScreenGui5.ResetOnSpawn = false

            local _Frame4 = Instance.new('Frame')

            _Frame4.Size = UDim2.new(1, 0, 1, 0)
            _Frame4.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
            _Frame4.BackgroundTransparency = 0.7
            _Frame4.Position = UDim2.new(0, 0, 0, 0)
            _Frame4.Parent = _ScreenGui5

            task.delay(0.1, function()
                _ScreenGui5:Destroy()
            end)
            task.wait(0.2)

            local _PlayerGui5 = _LocalPlayer6:WaitForChild('PlayerGui')
            local _ScreenGui6 = Instance.new('ScreenGui')

            _ScreenGui6.Parent = _PlayerGui5
            _ScreenGui6.ResetOnSpawn = false

            local _Frame5 = Instance.new('Frame')

            _Frame5.Size = UDim2.new(1, 0, 1, 0)
            _Frame5.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
            _Frame5.BackgroundTransparency = 0.7
            _Frame5.Position = UDim2.new(0, 0, 0, 0)
            _Frame5.Parent = _ScreenGui6

            task.delay(0.1, function()
                _ScreenGui6:Destroy()
            end)
            task.wait(0.3)

            local _PlayerGui6 = _LocalPlayer6:WaitForChild('PlayerGui')
            local _ScreenGui7 = Instance.new('ScreenGui')

            _ScreenGui7.Parent = _PlayerGui6
            _ScreenGui7.ResetOnSpawn = false

            local _Frame6 = Instance.new('Frame')

            _Frame6.Size = UDim2.new(1, 0, 1, 0)
            _Frame6.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
            _Frame6.BackgroundTransparency = 0.7
            _Frame6.Position = UDim2.new(0, 0, 0, 0)
            _Frame6.Parent = _ScreenGui7

            task.delay(0.1, function()
                _ScreenGui7:Destroy()
            end)
            task.wait(0.2)

            local _PlayerGui7 = _LocalPlayer6:WaitForChild('PlayerGui')
            local _ScreenGui8 = Instance.new('ScreenGui')

            _ScreenGui8.Parent = _PlayerGui7
            _ScreenGui8.ResetOnSpawn = false

            local _Frame7 = Instance.new('Frame')

            _Frame7.Size = UDim2.new(1, 0, 1, 0)
            _Frame7.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
            _Frame7.BackgroundTransparency = 0.7
            _Frame7.Position = UDim2.new(0, 0, 0, 0)
            _Frame7.Parent = _ScreenGui8

            task.delay(0.1, function()
                _ScreenGui8:Destroy()
            end)
        end
    end)

    local u162 = 10471336737
    local _LocalPlayer7 = game.Players.LocalPlayer
    local _Humanoid4 = (_LocalPlayer7.Character or _LocalPlayer7.CharacterAdded:Wait()):WaitForChild('Humanoid')

    local function v178(p165)
        if p165.Animation.AnimationId == 'rbxassetid://' .. u162 then
            local _Humanoid5 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
            local v167, v168, v169 = pairs(_Humanoid5:GetPlayingAnimationTracks())

            while true do
                local v170

                v169, v170 = v167(v168, v169)

                if v169 == nil then
                    break
                end

                v170:Stop()
            end

            local _Animation5 = Instance.new('Animation')

            _Animation5.AnimationId = 'rbxassetid://13295919399'

            local u172 = _Humanoid5:LoadAnimation(_Animation5)

            u172:Play()
            u172:AdjustSpeed(1)

            u172.TimePosition = 0

            u172:AdjustSpeed(0.7)
            task.wait(0.3)

            local v173 = game.ReplicatedStorage.Emotes.VFX.VfxMods.Flasher.vfx.BlackFlashFx.Main:Clone()

            v173.Parent = game.Players.LocalPlayer.Character.HumanoidRootPart

            local v174, v175, v176 = ipairs(v173:GetChildren())

            while true do
                local v177

                v176, v177 = v174(v175, v176)

                if v176 == nil then
                    break
                end
                if v177:IsA('ParticleEmitter') then
                    v177:Emit(2)
                end
            end

            delay(1.8, function()
                u172:Stop()
            end)
        end
    end

    _Humanoid4.AnimationPlayed:Connect(v178)

    local u179 = 12510170988
    local _LocalPlayer8 = game.Players.LocalPlayer;

    (_LocalPlayer8.Character or _LocalPlayer8.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p181)
        if p181.Animation then
            if p181.Animation.AnimationId == 'rbxassetid://' .. u179 then
                local _LocalPlayer9 = game.Players.LocalPlayer
                local _Character = _LocalPlayer9.Character

                if _Character then
                    _Character = _LocalPlayer9.Character:FindFirstChild('Humanoid')
                end
                if not _Character then
                    return
                end

                local v184, v185, v186 = pairs(_Character:GetPlayingAnimationTracks())

                while true do
                    local v187

                    v186, v187 = v184(v185, v186)

                    if v186 == nil then
                        break
                    end

                    v187:Stop()
                end

                local _Animation6 = Instance.new('Animation')

                _Animation6.AnimationId = 'rbxassetid://12971270638'

                local u189 = _Character:LoadAnimation(_Animation6)

                u189:Play()
                u189:AdjustSpeed(0.7)

                u189.TimePosition = 1.15

                task.wait(0.7)

                local _PlayerGui8 = _LocalPlayer7:WaitForChild('PlayerGui')
                local _ScreenGui9 = Instance.new('ScreenGui')

                _ScreenGui9.Parent = _PlayerGui8
                _ScreenGui9.ResetOnSpawn = false

                local _Frame8 = Instance.new('Frame')

                _Frame8.Size = UDim2.new(1, 0, 1, 0)
                _Frame8.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
                _Frame8.BackgroundTransparency = 0.7
                _Frame8.Position = UDim2.new(0, 0, 0, 0)
                _Frame8.Parent = _ScreenGui9

                task.delay(0.1, function()
                    _ScreenGui9:Destroy()
                end)

                local _, v194 = pcall(function()
                    local _ReplicatedStorage = game:GetService('ReplicatedStorage')

                    if _ReplicatedStorage and _ReplicatedStorage:FindFirstChild('Resources') and (_ReplicatedStorage.Resources:FindFirstChild('IcePath') and (_ReplicatedStorage.Resources.IcePath:FindFirstChild('Kick') and _ReplicatedStorage.Resources.IcePath.Kick:FindFirstChild('extra9'))) then
                        return _ReplicatedStorage.Resources.IcePath.Kick.extra9:Clone()
                    else
                        return nil
                    end
                end)

                if v194 then
                    v194.Parent = game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') or game.Players.LocalPlayer.Character

                    local v195, v196, v197 = ipairs(v194:GetChildren())

                    while true do
                        local u198

                        v197, u198 = v195(v196, v197)

                        if v197 == nil then
                            break
                        end
                        if u198:IsA('ParticleEmitter') then
                            u198:Emit(5)
                            pcall(function()
                                u198.Color = ColorSequence.new(Color3.fromRGB(255, 255, 0))
                            end)
                        end
                    end
                end

                delay(1.8, function()
                    if u189 and u189.IsPlaying then
                        u189:Stop()
                    end
                end)
            end
        end
    end)
    _Humanoid4.AnimationPlayed:Connect(v178)

    local u199 = 10470104242
    local _LocalPlayer10 = game.Players.LocalPlayer;

    (_LocalPlayer10.Character or _LocalPlayer10.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p201)
        if p201.Animation.AnimationId == 'rbxassetid://' .. u199 then
            local _Humanoid6 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
            local v203, v204, v205 = pairs(_Humanoid6:GetPlayingAnimationTracks())

            while true do
                local v206

                v205, v206 = v203(v204, v205)

                if v205 == nil then
                    break
                end

                v206:Stop()
            end

            local _Animation7 = Instance.new('Animation')

            _Animation7.AnimationId = 'rbxassetid://14798608838'

            local v208 = _Humanoid6:LoadAnimation(_Animation7)

            v208:Play()
            v208:AdjustSpeed(0)

            v208.TimePosition = 0.7

            v208:AdjustSpeed(1)
        end
    end)

    local _Humanoid7 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
    local v210, v211, v212 = pairs(_Humanoid7:GetPlayingAnimationTracks())

    while true do
        local v213

        v212, v213 = v210(v211, v212)

        if v212 == nil then
            break
        end

        v213:Stop()
    end

    local _Animation8 = Instance.new('Animation')

    _Animation8.AnimationId = 'rbxassetid://16136144568'

    local v215 = _Humanoid7:LoadAnimation(_Animation8)

    v215:Play()
    v215:AdjustSpeed(0)

    v215.TimePosition = 0

    v215:AdjustSpeed(0.7)
    game.Players.LocalPlayer.Character.Humanoid.AnimationPlayed:Connect(function(p216)
        task.wait(0)

        if p216.Animation and p216.Animation.AnimationId == 'rbxassetid://10468665991' then
            local _Sound2 = Instance.new('Sound')

            _Sound2.SoundId = 'rbxassetid://5685747665'
            _Sound2.Volume = 4
            _Sound2.Parent = game.Players.LocalPlayer.Character

            _Sound2:Play()
        end
    end)
    game.Players.LocalPlayer.Character.Humanoid.AnimationPlayed:Connect(function(p218)
        task.wait(0.6)

        if p218.Animation and p218.Animation.AnimationId == 'rbxassetid://10468665991' then
            local _Sound3 = Instance.new('Sound')

            _Sound3.SoundId = 'rbxassetid://5685745233'
            _Sound3.Volume = 4
            _Sound3.Parent = game.Players.LocalPlayer.Character

            _Sound3:Play()
        end
    end)
    game.Players.LocalPlayer.Character.Humanoid.AnimationPlayed:Connect(function(p220)
        task.wait(0)

        if p220.Animation and p220.Animation.AnimationId == 'rbxassetid://10466974800' then
            local _Sound4 = Instance.new('Sound')

            _Sound4.SoundId = 'rbxassetid://5685745233'
            _Sound4.Volume = 2
            _Sound4.Parent = game.Players.LocalPlayer.Character

            _Sound4:Play()
        end
    end)
    game.Players.LocalPlayer.Character.Humanoid.AnimationPlayed:Connect(function(p222)
        task.wait(0.1)

        if p222.Animation and p222.Animation.AnimationId == 'rbxassetid://10466974800' then
            local _Sound5 = Instance.new('Sound')

            _Sound5.SoundId = 'rbxassetid://5685745233'
            _Sound5.Volume = 2
            _Sound5.Parent = game.Players.LocalPlayer.Character

            _Sound5:Play()
        end
    end)
    game.Players.LocalPlayer.Character.Humanoid.AnimationPlayed:Connect(function(p224)
        task.wait(0.3)

        if p224.Animation and p224.Animation.AnimationId == 'rbxassetid://10466974800' then
            local _Sound6 = Instance.new('Sound')

            _Sound6.SoundId = 'rbxassetid://5685745233'
            _Sound6.Volume = 2
            _Sound6.Parent = game.Players.LocalPlayer.Character

            _Sound6:Play()
        end
    end)
    game.Players.LocalPlayer.Character.Humanoid.AnimationPlayed:Connect(function(p226)
        task.wait(0.5)

        if p226.Animation and p226.Animation.AnimationId == 'rbxassetid://10466974800' then
            local _Sound7 = Instance.new('Sound')

            _Sound7.SoundId = 'rbxassetid://5685745233'
            _Sound7.Volume = 2
            _Sound7.Parent = game.Players.LocalPlayer.Character

            _Sound7:Play()
        end
    end)
    game.Players.LocalPlayer.Character.Humanoid.AnimationPlayed:Connect(function(p228)
        task.wait(0.7)

        if p228.Animation and p228.Animation.AnimationId == 'rbxassetid://10466974800' then
            local _Sound8 = Instance.new('Sound')

            _Sound8.SoundId = 'rbxassetid://5685745233'
            _Sound8.Volume = 2
            _Sound8.Parent = game.Players.LocalPlayer.Character

            _Sound8:Play()
        end
    end)
    game.Players.LocalPlayer.Character.Humanoid.AnimationPlayed:Connect(function(p230)
        task.wait(0.9)

        if p230.Animation and p230.Animation.AnimationId == 'rbxassetid://10466974800' then
            local _Sound9 = Instance.new('Sound')

            _Sound9.SoundId = 'rbxassetid://5685745233'
            _Sound9.Volume = 2
            _Sound9.Parent = game.Players.LocalPlayer.Character

            _Sound9:Play()
        end
    end)
    game.Players.LocalPlayer.Character.Humanoid.AnimationPlayed:Connect(function(p232)
        task.wait(1)

        if p232.Animation and p232.Animation.AnimationId == 'rbxassetid://10466974800' then
            local _Sound10 = Instance.new('Sound')

            _Sound10.SoundId = 'rbxassetid://5685745233'
            _Sound10.Volume = 2
            _Sound10.Parent = game.Players.LocalPlayer.Character

            _Sound10:Play()
        end
    end)
    game.Players.LocalPlayer.Character.Humanoid.AnimationPlayed:Connect(function(p234)
        task.wait(0.1)

        if p234.Animation and p234.Animation.AnimationId == 'rbxassetid://10471336737' then
            local _Sound11 = Instance.new('Sound')

            _Sound11.SoundId = 'rbxassetid://6767836089'
            _Sound11.Volume = 6
            _Sound11.Parent = game.Players.LocalPlayer.Character

            _Sound11:Play()
        end
    end)
    game.Players.LocalPlayer.Character.Humanoid.AnimationPlayed:Connect(function(p236)
        task.wait(0.6)

        if p236.Animation and p236.Animation.AnimationId == 'rbxassetid://12510170988' then
            local _Sound12 = Instance.new('Sound')

            _Sound12.SoundId = 'rbxassetid://5685745233'
            _Sound12.Volume = 3
            _Sound12.Parent = game.Players.LocalPlayer.Character

            _Sound12:Play()
        end
    end)
    game.Players.LocalPlayer.Character.Humanoid.AnimationPlayed:Connect(function(p238)
        task.wait(0)

        if p238.Animation and p238.Animation.AnimationId == 'rbxassetid://12510170988' then
            local _Sound13 = Instance.new('Sound')

            _Sound13.SoundId = 'rbxassetid://5685747665'
            _Sound13.Volume = 2
            _Sound13.Parent = game.Players.LocalPlayer.Character

            _Sound13:Play()
        end
    end)

    local _Players = game:GetService('Players')
    local _UserInputService = game:GetService('UserInputService')
    local _LocalPlayer11 = _Players.LocalPlayer
    local _Sound14 = Instance.new('Sound')

    _Sound14.SoundId = 'rbxassetid://94087782316454'
    _Sound14.Volume = 3
    _Sound14.PlaybackSpeed = 0.07
    _Sound14.TimePosition = 0
    _Sound14.Looped = true
    _Sound14.Parent = workspace

    local u244 = false
    local u245 = nil
    local u246 = true

    local function u247()
        if _Sound14 then
            _Sound14:Stop()
            _Sound14:Destroy()
        end
        if u245 then
            u245:Destroy()

            u245 = nil
        end

        script:Destroy()
    end

    _UserInputService.InputBegan:Connect(function(p248, p249)
        if not p249 then
            if p248.KeyCode == Enum.KeyCode.P and u246 then
                u244 = not u244

                if u244 then
                    _Sound14:Play()

                    u245 = createGui()
                else
                    _Sound14:Stop()

                    if u245 then
                        u245:Destroy()

                        u245 = nil
                    end
                end
            end
        end
    end)

    local function v252(p250)
        local _Humanoid8 = p250:WaitForChild('Humanoid', 10)

        if _Humanoid8 then
            _Humanoid8.Died:Connect(function()
                u246 = false

                u247()
            end)
        end
    end

    spawn(function()
        local _LocalPlayer12 = game.Players.LocalPlayer
        local _BillboardGui = Instance.new('BillboardGui')
        local _Frame9 = Instance.new('Frame')
        local _Frame10 = Instance.new('Frame')
        local _Frame11 = Instance.new('Frame')
        local _Frame12 = Instance.new('Frame')
        local _TextLabel4 = Instance.new('TextLabel')
        local _TextLabel5 = Instance.new('TextLabel')
        local _Frame13 = Instance.new('Frame')
        local _Frame14 = Instance.new('Frame')
        local _ImageLabel2 = Instance.new('ImageLabel')
        local _TextLabel6 = Instance.new('TextLabel')

        _BillboardGui.Name = 'HealthBar'
        _BillboardGui.Parent = _LocalPlayer12.Character.Head
        _BillboardGui.ExtentsOffset = Vector3.new(0, 3, 0)
        _BillboardGui.Size = UDim2.new(3, 0, 2, 0)
        _Frame9.Parent = _BillboardGui
        _Frame9.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
        _Frame9.BackgroundTransparency = 1
        _Frame9.Size = UDim2.new(1, 0, 1, 0)
        _Frame10.Name = 'BackHealth'
        _Frame10.Parent = _Frame9
        _Frame10.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        _Frame10.Position = UDim2.new(0.230000004, 0, 0.25, 0)
        _Frame10.Selectable = true
        _Frame10.Size = UDim2.new(0.449999988, 0, 0.25, 0)
        _Frame11.Name = 'Health'
        _Frame11.Parent = _Frame9
        _Frame11.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
        _Frame11.Position = UDim2.new(0.230000004, 0, 0.25, 0)
        _Frame11.Selectable = true
        _Frame11.Size = UDim2.new(0.0001, 0, 0.25, 0)
        _Frame12.Name = 'PHealth'
        _Frame12.Parent = _Frame11
        _Frame12.Active = true
        _Frame12.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        _Frame12.Position = UDim2.new(1, 0, 0, 0)
        _Frame12.Selectable = true
        _Frame12.Size = UDim2.new(-1, 0, 1, 0)
        _Frame12.Visible = false
        _Frame12.ZIndex = 25
        _TextLabel4.Name = 'HP'
        _TextLabel4.Parent = _Frame9
        _TextLabel4.BackgroundColor3 = Color3.fromRGB(0, 16, 176)
        _TextLabel4.BackgroundTransparency = 1
        _TextLabel4.Position = UDim2.new(0, 0, 0.200000003, 0)
        _TextLabel4.Size = UDim2.new(0.300000012, 0, 0.300000012, 0)
        _TextLabel4.Font = Enum.Font.Arcade
        _TextLabel4.Text = 'HP'
        _TextLabel4.TextColor3 = Color3.fromRGB(0, 16, 176)
        _TextLabel4.TextScaled = true
        _TextLabel4.TextSize = 14
        _TextLabel4.TextTransparency = 1
        _TextLabel4.TextWrapped = true
        _TextLabel5.Name = 'HealthLabel'
        _TextLabel5.Parent = _Frame9
        _TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel5.BackgroundTransparency = 1
        _TextLabel5.Position = UDim2.new(0.699999988, 0, 0.200000003, 0)
        _TextLabel5.Size = UDim2.new(0.300000012, 0, 0.300000012, 0)
        _TextLabel5.Font = Enum.Font.Arcade

        local _Humanoid9 = _LocalPlayer12.Character.Humanoid

        spawn(function()
            while true do
                _TextLabel5.Text = '  ' .. _LocalPlayer12.Character.Humanoid.Health .. '/100'

                local v266 = 0.5 - 0.5 * ((_Humanoid9.MaxHealth - _Humanoid9.Health) / _Humanoid9.MaxHealth)

                game.TweenService:Create(_Frame11, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                    Size = UDim2.new(v266, 0, 0.25, 0),
                }):Play()
                task.wait(0.01)
            end
        end)

        _TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel5.TextScaled = true
        _TextLabel5.TextSize = 14
        _TextLabel5.TextTransparency = 0
        _TextLabel5.TextWrapped = true
        _TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
        _Frame13.Name = 'StaminaBar'
        _Frame13.Parent = _Frame9
        _Frame13.BackgroundColor3 = Color3.fromRGB(151, 0, 0)
        _Frame13.BorderSizePixel = 0
        _Frame13.Position = UDim2.new(0.224999994, 0, 0.550000012, 0)
        _Frame13.Size = UDim2.new(0.400000006, 0, 0.0399999991, 0)
        _Frame14.Name = 'Bar'
        _Frame14.Parent = _Frame13
        _Frame14.BackgroundColor3 = Color3.fromRGB(0, 255, 255)
        _Frame14.BorderSizePixel = 0
        _Frame14.Size = UDim2.new(1, 0, 1, 0)
        _ImageLabel2.Parent = _Frame13
        _ImageLabel2.BackgroundColor3 = Color3.fromRGB(151, 0, 0)
        _ImageLabel2.BackgroundTransparency = 1
        _ImageLabel2.Position = UDim2.new(-0.400000006, 0, -2.04699993, 0)
        _ImageLabel2.Size = UDim2.new(0.349999994, 0, 7, 0)
        _ImageLabel2.Image = 'http://www.roblox.com/asset/?id=4088151922'
        _ImageLabel2.ImageTransparency = 0.5
        _TextLabel6.Name = 'Chara'
        _TextLabel6.Parent = _Frame9
        _TextLabel6.Active = true
        _TextLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel6.BackgroundTransparency = 1
        _TextLabel6.Position = UDim2.new(0, 0, -0.300000012, 0)
        _TextLabel6.Size = UDim2.new(2, 0, 0.5, 0)
        _TextLabel6.Font = Enum.Font.Arcade
        _TextLabel6.Text = _LocalPlayer12.Name
        _TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel6.TextScaled = true
        _TextLabel6.TextSize = 5
        _TextLabel6.TextWrapped = true
        _TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
        _TextLabel6.TextYAlignment = Enum.TextYAlignment.Top
    end)
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Reapvitalized/Misc/refs/heads/main/TypewriterFu.lua'))():TypeWrite('\u{fffd}\u{fffd}\u{5929}, \u{771f}\u{662f}\u{7f8e}\u{597d}\u{7684}\u{4e00}\u{5929}\u{554a}... \u{4f60}\u{4e0d}\u{8fd9}\u{4e48}\u{8ba4}\u{4e3a}\u{5417}?', Color3.new(0.5, 0, 0), Color3.new(0, 0, 0), 'rbxassetid://5417004822', 35, 2, 0.3, 35, 35, 0.2, 0.2)

    if _LocalPlayer11.Character then
        v252(_LocalPlayer11.Character)
    end

    _LocalPlayer11.CharacterAdded:Connect(v252)

    local _LocalPlayer13 = game.Players.LocalPlayer

    local function u268()
        script:Destroy()
    end

    _LocalPlayer13.CharacterAdded:Connect(function(p269)
        p269:WaitForChild('Humanoid').Died:Connect(u268)
    end)

    while true do
        game.Players.LocalPlayer.Character:WaitForChild('BarrageBind'):Destroy()
        wait()
    end
else
    warn('Right or Left Arm not found! Ensure this is R6.')

    return
end
