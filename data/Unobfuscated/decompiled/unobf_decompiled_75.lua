
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'Script Creator',
    Text = 'Script By Slicer Get More Scripts At: https://scriptblox.com/u/Slicer_X_Scripts',
    Icon = 'rbxassetid://73702669568479',
})

Duration = 3

loadstring(game:HttpGet('https://pastebin.com/raw/WLhJHg7f'))()
loadstring(game:HttpGet('https://raw.githubusercontent.com/Ahma174/Tool/refs/heads/main/Regen%20Coil'))()
loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-Super-Coil-29937'))()
loadstring(game:HttpGet('https://raw.githubusercontent.com/Ahma174/Tool/refs/heads/main/Fusion%20Coil'))()

local v1 = game:GetObjects('rbxassetid://18714132')[1]

v1.Parent = game.Players.LocalPlayer.Backpack
v1.TextureId = 'rbxassetid://112491587500465'

local _UserInputService = game:GetService('UserInputService')
local _LocalPlayer = game.Players.LocalPlayer
local _Humanoid = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('Humanoid')
local u5 = nil

v1.Equipped:Connect(function()
    u5 = _UserInputService.JumpRequest:Connect(function()
        if _Humanoid and _Humanoid.Health > 0 then
            _Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end)
end)
v1.Unequipped:Connect(function()
    if u5 then
        u5:Disconnect()

        u5 = nil
    end
end)

_G.boomboxb = game:GetObjects('rbxassetid://740618400')[1]
_G.boomboxb.Parent = game:GetService('Players').LocalPlayer.Backpack

loadstring(_G.boomboxb.Client.Source)()
loadstring(_G.boomboxb.Server.Source)()

local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _LocalPlayer2 = _Players.LocalPlayer
local u9 = 2
local u10 = 2
local u11 = false
local u12 = 'FlyVelocity'
local u13 = 'FlyGyro'
local u14 = false
local u15 = nil
local u16 = nil
local u17 = nil
local u18 = game:GetObjects('rbxassetid://225921000')[1]

u18.Parent = _LocalPlayer2.Backpack

local u19 = CFrame.new(-1.5, 0.5, -0.75, -1.00000024, 0, 0, 0, -1.1920929000000002e-7, 1.00000012, 0, 1.00000012, -1.1920929000000002e-7)
local u20 = CFrame.new(-1.5, 0, 0, 0, 0, -1, -1, 0, 0, 0, 1, 0)

u18.Grip = u20

local function u22(p21)
    if p21 then
        p21 = p21:FindFirstChild('HumanoidRootPart')
    end

    return p21
end
local function u23()
    if u17 then
        u17:Stop()
        u17:Destroy()

        u17 = nil
    end
end
local function u27()
    local _Character = _LocalPlayer2.Character

    if _Character then
        _Character = _Character:FindFirstChildOfClass('Humanoid')
    end
    if _Character then
        local v25 = _Character.RigType == Enum.HumanoidRigType.R15 and 1239927101 or 225279725
        local _Animation = Instance.new('Animation')

        _Animation.AnimationId = 'rbxassetid://' .. v25
        u17 = _Character:LoadAnimation(_Animation)

        u17:Play()
    end
end
local function u46()
    u14 = true
    u18.Grip = u19

    u27()

    local v28 = u22(_LocalPlayer2.Character)
    local _ = workspace.CurrentCamera
    local _zero = Vector3.zero
    local _zero2 = Vector3.zero
    local u31 = Vector3.new(9000000000, 9000000000, 9000000000)
    local u32 = require(_LocalPlayer2.PlayerScripts:WaitForChild('PlayerModule'):WaitForChild('ControlModule'))
    local _BodyVelocity = Instance.new('BodyVelocity')

    _BodyVelocity.Name = u12
    _BodyVelocity.MaxForce = _zero2
    _BodyVelocity.Velocity = _zero2
    _BodyVelocity.Parent = v28

    local _BodyGyro = Instance.new('BodyGyro')

    _BodyGyro.Name = u13
    _BodyGyro.MaxTorque = u31
    _BodyGyro.P = 1000
    _BodyGyro.D = 50
    _BodyGyro.Parent = v28
    u15 = _LocalPlayer2.CharacterAdded:Connect(function(p35)
        local v36 = u22(p35)

        if v36 then
            local _BodyVelocity2 = Instance.new('BodyVelocity')

            _BodyVelocity2.Name = u12
            _BodyVelocity2.MaxForce = _zero2
            _BodyVelocity2.Velocity = _zero2
            _BodyVelocity2.Parent = v36

            local _BodyGyro2 = Instance.new('BodyGyro')

            _BodyGyro2.Name = u13
            _BodyGyro2.MaxTorque = u31
            _BodyGyro2.P = 1000
            _BodyGyro2.D = 50
            _BodyGyro2.Parent = v36
        end
    end)
    u16 = _RunService.RenderStepped:Connect(function()
        local v39 = u22(_LocalPlayer2.Character)

        if v39 then
            local _CurrentCamera = workspace.CurrentCamera
            local v41 = v39:FindFirstChild(u12)
            local v42 = v39:FindFirstChild(u13)
            local _Humanoid2 = _LocalPlayer2.Character:FindFirstChildWhichIsA('Humanoid')

            if v41 and (v42 and _Humanoid2) then
                v41.MaxForce = u31
                v42.MaxTorque = u31

                if not u11 then
                    _Humanoid2.PlatformStand = true
                end

                v42.CFrame = _CurrentCamera.CFrame
                v41.Velocity = _zero

                local v44 = u32:GetMoveVector()
                local v45 = (u11 and u10 or u9) * 50

                v41.Velocity = v41.Velocity + _CurrentCamera.CFrame.RightVector * (v44.X * v45)
                v41.Velocity = v41.Velocity - _CurrentCamera.CFrame.LookVector * (v44.Z * v45)
            end
        end
    end)
end
local function u51()
    u14 = false
    u18.Grip = u20

    u23()

    local v47 = u22(_LocalPlayer2.Character)

    if v47 then
        local v48 = v47:FindFirstChild(u12)
        local v49 = v47:FindFirstChild(u13)

        if v48 then
            v48:Destroy()
        end
        if v49 then
            v49:Destroy()
        end
    end
    if u15 then
        u15:Disconnect()
    end
    if u16 then
        u16:Disconnect()
    end

    local _Character2 = _LocalPlayer2.Character

    if _Character2 then
        _Character2 = _LocalPlayer2.Character:FindFirstChildWhichIsA('Humanoid')
    end
    if _Character2 then
        _Character2.PlatformStand = false
    end
end

u18.Activated:Connect(function()
    if u14 then
        u51()
    else
        u46()
    end
end)
u18.Unequipped:Connect(function()
    if u14 then
        u51()
    end
end)

local _Players2 = game:GetService('Players')
local _RunService2 = game:GetService('RunService')
local _LocalPlayer3 = _Players2.LocalPlayer
local u55 = 2
local u56 = 2
local u57 = false
local u58 = 'FlyVelocity'
local u59 = 'FlyGyro'
local u60 = false
local u61 = nil
local u62 = nil
local u63 = nil
local u64 = game:GetObjects('rbxassetid://1016183873')[1]

u64.Parent = _LocalPlayer3.Backpack

local u65 = CFrame.new(-1.5, 0.5, -0.75, -1.00000024, 0, 0, 0, -1.1920929000000002e-7, 1.00000012, 0, 1.00000012, -1.1920929000000002e-7)
local u66 = CFrame.new(-1.5, 0, 0, 0, 0, -1, -1, 0, 0, 0, 1, 0)

u64.Grip = u66

local function u68(p67)
    if p67 then
        p67 = p67:FindFirstChild('HumanoidRootPart')
    end

    return p67
end
local function u69()
    if u63 then
        u63:Stop()
        u63:Destroy()

        u63 = nil
    end
end
local function u73()
    local _Character3 = _LocalPlayer3.Character

    if _Character3 then
        _Character3 = _Character3:FindFirstChildOfClass('Humanoid')
    end
    if _Character3 then
        local v71 = _Character3.RigType == Enum.HumanoidRigType.R15 and 1239927101 or 225279725
        local _Animation2 = Instance.new('Animation')

        _Animation2.AnimationId = 'rbxassetid://' .. v71
        u63 = _Character3:LoadAnimation(_Animation2)

        u63:Play()
    end
end
local function u92()
    u60 = true
    u64.Grip = u65

    u73()

    local v74 = u68(_LocalPlayer3.Character)
    local _ = workspace.CurrentCamera
    local _zero3 = Vector3.zero
    local _zero4 = Vector3.zero
    local u77 = Vector3.new(9000000000, 9000000000, 9000000000)
    local u78 = require(_LocalPlayer3.PlayerScripts:WaitForChild('PlayerModule'):WaitForChild('ControlModule'))
    local _BodyVelocity3 = Instance.new('BodyVelocity')

    _BodyVelocity3.Name = u58
    _BodyVelocity3.MaxForce = _zero4
    _BodyVelocity3.Velocity = _zero4
    _BodyVelocity3.Parent = v74

    local _BodyGyro3 = Instance.new('BodyGyro')

    _BodyGyro3.Name = u59
    _BodyGyro3.MaxTorque = u77
    _BodyGyro3.P = 1000
    _BodyGyro3.D = 50
    _BodyGyro3.Parent = v74
    u61 = _LocalPlayer3.CharacterAdded:Connect(function(p81)
        local v82 = u68(p81)

        if v82 then
            local _BodyVelocity4 = Instance.new('BodyVelocity')

            _BodyVelocity4.Name = u58
            _BodyVelocity4.MaxForce = _zero4
            _BodyVelocity4.Velocity = _zero4
            _BodyVelocity4.Parent = v82

            local _BodyGyro4 = Instance.new('BodyGyro')

            _BodyGyro4.Name = u59
            _BodyGyro4.MaxTorque = u77
            _BodyGyro4.P = 1000
            _BodyGyro4.D = 50
            _BodyGyro4.Parent = v82
        end
    end)
    u62 = _RunService2.RenderStepped:Connect(function()
        local v85 = u68(_LocalPlayer3.Character)

        if v85 then
            local _CurrentCamera2 = workspace.CurrentCamera
            local v87 = v85:FindFirstChild(u58)
            local v88 = v85:FindFirstChild(u59)
            local _Humanoid3 = _LocalPlayer3.Character:FindFirstChildWhichIsA('Humanoid')

            if v87 and (v88 and _Humanoid3) then
                v87.MaxForce = u77
                v88.MaxTorque = u77

                if not u57 then
                    _Humanoid3.PlatformStand = true
                end

                v88.CFrame = _CurrentCamera2.CFrame
                v87.Velocity = _zero3

                local v90 = u78:GetMoveVector()
                local v91 = (u57 and u56 or u55) * 40

                v87.Velocity = v87.Velocity + _CurrentCamera2.CFrame.RightVector * (v90.X * v91)
                v87.Velocity = v87.Velocity - _CurrentCamera2.CFrame.LookVector * (v90.Z * v91)
            end
        end
    end)
end
local function u97()
    u60 = false
    u64.Grip = u66

    u69()

    local v93 = u68(_LocalPlayer3.Character)

    if v93 then
        local v94 = v93:FindFirstChild(u58)
        local v95 = v93:FindFirstChild(u59)

        if v94 then
            v94:Destroy()
        end
        if v95 then
            v95:Destroy()
        end
    end
    if u61 then
        u61:Disconnect()
    end
    if u62 then
        u62:Disconnect()
    end

    local _Character4 = _LocalPlayer3.Character

    if _Character4 then
        _Character4 = _LocalPlayer3.Character:FindFirstChildWhichIsA('Humanoid')
    end
    if _Character4 then
        _Character4.PlatformStand = false
    end
end

u64.Activated:Connect(function()
    if u60 then
        u97()
    else
        u92()
    end
end)
u64.Unequipped:Connect(function()
    if u60 then
        u97()
    end
end)

local _Tool = Instance.new('Tool')

_Tool.Name = 'PompousTheCloud'
_Tool.TextureId = 'rbxassetid://107431702'
_Tool.ToolTip = 'Fly like the wind!'
_Tool.RequiresHandle = false
_Tool.Parent = game.Players.LocalPlayer.Backpack

local u99 = false
local u100 = 60
local _LocalPlayer4 = game.Players.LocalPlayer
local v102 = _LocalPlayer4.Character or _LocalPlayer4.CharacterAdded:Wait()
local _Humanoid4 = v102:WaitForChild('Humanoid')
local _HumanoidRootPart = v102:WaitForChild('HumanoidRootPart')
local u105 = nil
local u106 = nil
local u107 = nil
local _Sound = Instance.new('Sound')

_Sound.SoundId = 'rbxassetid://96481249'
_Sound.Looped = true
_Sound.Volume = 1
_Sound.Parent = _HumanoidRootPart

local function u110()
    local _Animation3 = Instance.new('Animation')

    if _Humanoid4.RigType ~= Enum.HumanoidRigType.R15 then
        _Animation3.AnimationId = 'rbxassetid://348519760'
        u107 = _Humanoid4:LoadAnimation(_Animation3)

        u107:Play()
    else
        _Animation3.AnimationId = 'rbxassetid://698545987'
        u107 = _Humanoid4:LoadAnimation(_Animation3)
        u107.Looped = true

        u107:Play()
    end
end
local function u111()
    if u107 then
        u107:Stop()

        u107 = nil
    end
end
local function u112()
    if not u99 then
        u99 = true

        u110()
        _Sound:Play()

        u105 = Instance.new('BodyVelocity')
        u105.Velocity = Vector3.new(0, 0, 0)
        u105.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        u105.Parent = _HumanoidRootPart
        u106 = Instance.new('BodyGyro')
        u106.CFrame = _HumanoidRootPart.CFrame
        u106.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
        u106.Parent = _HumanoidRootPart

        game:GetService('RunService').Heartbeat:Connect(function()
            if u99 then
                u105.Velocity = workspace.CurrentCamera.CFrame.LookVector * u100
                u106.CFrame = workspace.CurrentCamera.CFrame
            end
        end)
    end
end
local function u113()
    if u99 then
        u99 = false

        u111()
        _Sound:Stop()

        if u105 then
            u105:Destroy()
        end
        if u106 then
            u106:Destroy()
        end
    end
end

_Tool.Activated:Connect(function()
    if u99 then
        u113()
    else
        u112()
    end
end)

local v114 = game:GetObjects('rbxassetid://30393548')[1]

v114.Parent = game.Players.LocalPlayer.Backpack

v114.Activated:connect(function()
    local _LocalPlayer5 = game.Players.LocalPlayer
    local _HumanoidRootPart2 = (_LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
    local _Position = _LocalPlayer5:GetMouse().Hit.Position
    local _Magnitude = (_Position - _HumanoidRootPart2.Position).Magnitude
    local v119 = math.clamp(_Magnitude / 100, 0.5, 3)
    local _TweenService = game:GetService('TweenService')
    local v121 = {
        CFrame = CFrame.new(_Position),
    }

    _TweenService:Create(_HumanoidRootPart2, TweenInfo.new(v119, Enum.EasingStyle.Linear), v121):Play()

    local _Sound2 = Instance.new('Sound')

    _Sound2.Parent = game.Workspace
    _Sound2.SoundId = 'rbxassetid://16211041'
    _Sound2.Playing = true
    _Sound2.Looped = false
    _Sound2.Volume = 1

    wait(0.3)

    local _Sound3 = Instance.new('Sound')

    _Sound3.Parent = game.Workspace
    _Sound3.SoundId = 'rbxassetid://13510737'
    _Sound3.Playing = true
    _Sound3.Looped = false
    _Sound3.Volume = 1
end)

local u124 = {
    '16720508',
    '16720502',
    '16720281',
}
local u125 = '37885243'
local v126 = game:GetObjects('rbxassetid://16722267')[1]

v126.Parent = game.Players.LocalPlayer.Backpack

local _Handle = v126:WaitForChild('Handle')

v126.Activated:Connect(function()
    local v128, v129, v130 = ipairs(u124)

    while true do
        local v131

        v130, v131 = v128(v129, v130)

        if v130 == nil then
            break
        end

        local _Sound4 = Instance.new('Sound')

        _Sound4.SoundId = 'rbxassetid://' .. v131
        _Sound4.Parent = _Handle

        _Sound4:Play()
    end

    for _ = 1, 3 do
        local v133 = game:GetObjects('rbxassetid://' .. u125)[1]

        v133.Parent = game.Workspace
        v133.Position = _Handle.Position + Vector3.new(0, 5, 0)

        game:GetService('Debris'):AddItem(v133, 5)
    end
end)

local u134 = game:GetObjects('rbxassetid://639345143')[1]

u134.Parent = game.Players.LocalPlayer.Backpack

local u135 = 15
local u136 = 30
local u137 = 0.5
local u138 = 0
local _Sound5 = Instance.new('Sound')

_Sound5.SoundId = 'rbxassetid://106018135'
_Sound5.Volume = 1
_Sound5.Parent = u134

local u140 = CFrame.new(0, 0.2, -2.1)

local function u147(p141, p142)
    local _Part = Instance.new('Part')

    _Part.Anchored = true
    _Part.CanCollide = false
    _Part.Material = Enum.Material.Neon
    _Part.BrickColor = BrickColor.new('Lime green')
    _Part.Size = Vector3.new(0.5, 0.5, (p141 - p142).Magnitude)
    _Part.CFrame = CFrame.new(p141, p142) * CFrame.new(0, 0, -_Part.Size.Z / 2)
    _Part.Transparency = 0
    _Part.Parent = workspace

    local v144 = 0.3
    local v145 = 0.05

    for v146 = 0, v144, v145 do
        _Part.Transparency = v146 / v144

        task.wait(v145)
    end

    _Part:Destroy()
end

u134.Activated:Connect(function()
    if tick() - u138 >= u137 then
        u138 = tick()

        local v148 = u134.Handle.CFrame:PointToWorldSpace(u140.Position)
        local v149 = (game.Players.LocalPlayer:GetMouse().Hit.p - v148).Unit * u136

        u147(v148, v148 + v149)
        _Sound5:Play()

        local v150 = RaycastParams.new()

        v150.FilterDescendantsInstances = {
            game.Players.LocalPlayer.Character,
        }
        v150.FilterType = Enum.RaycastFilterType.Blacklist

        local v151 = workspace:Raycast(v148, v149, v150)

        if v151 then
            local _Instance = v151.Instance
            local v153 = _Instance.Parent:FindFirstChildOfClass('Humanoid') or _Instance.Parent.Parent:FindFirstChildOfClass('Humanoid')

            if v153 then
                v153:TakeDamage(u135)
            end
        end
    end
end)

local _LocalPlayer6 = game.Players.LocalPlayer
local _Tool2 = Instance.new('Tool', _LocalPlayer6.Backpack)

_Tool2.Name = 'Punch'
_Tool2.RequiresHandle = false
_Tool2.CanBeDropped = true
_Tool2.TextureId = 'rbxassetid://2839147391'

local _Sound6 = Instance.new('Sound', _Tool2)

_Sound6.SoundId = 'rbxassetid://9116939458'
_Sound6.Volume = 1

local _Animation4 = Instance.new('Animation')

_Animation4.AnimationId = 'rbxassetid://204062532'

local _Animation5 = Instance.new('Animation')

_Animation5.AnimationId = 'rbxassetid://846744780'

local function u160()
    local _Character5 = _LocalPlayer6.Character

    if _Character5 then
        _Character5 = _LocalPlayer6.Character:FindFirstChildOfClass('Humanoid')
    end

    return _Character5 and _Character5.RigType == Enum.HumanoidRigType.R15 and 'R15' or 'R6'
end
local function u164()
    local _Character6 = _LocalPlayer6.Character

    if _Character6 then
        _Character6 = _LocalPlayer6.Character:FindFirstChild('HumanoidRootPart') or _LocalPlayer6.Character:FindFirstChild('UpperTorso')
    end
    if _Character6 then
        local _Velocity = _Character6.Velocity
        local v163 = 0.1

        for _ = 1, 5 do
            game:GetService('RunService').Heartbeat:Wait()

            _Character6.Velocity = _Velocity * 10000 + Vector3.new(0, 10000, 0)

            game:GetService('RunService').RenderStepped:Wait()

            _Character6.Velocity = _Velocity

            game:GetService('RunService').Stepped:Wait()

            _Character6.Velocity = _Velocity + Vector3.new(0, v163, 0)
            v163 = -v163
        end
    end
end

_Tool2.Activated:Connect(function()
    _Sound6:Play()

    local _Character7 = _LocalPlayer6.Character

    if _Character7 then
        _Character7 = _LocalPlayer6.Character:FindFirstChildOfClass('Humanoid')
    end
    if _Character7 then
        _Character7:LoadAnimation(u160() == 'R15' and _Animation5 or _Animation4):Play()

        local _Character8 = _LocalPlayer6.Character

        if _Character8 then
            _Character8 = _LocalPlayer6.Character:FindFirstChild('HumanoidRootPart')
        end
        if _Character8 then
            local _Part2 = Instance.new('Part')

            _Part2.Size = Vector3.new(3, 3, 3)
            _Part2.CFrame = _Character8.CFrame * CFrame.new(0, 0, -3)
            _Part2.Transparency = 1
            _Part2.Anchored = true
            _Part2.CanCollide = false
            _Part2.Parent = workspace

            local u168 = nil

            u168 = _Part2.Touched:Connect(function(p169)
                local _Parent = p169.Parent

                if _Parent then
                    _Parent = p169.Parent:FindFirstChild('Humanoid')
                end
                if _Parent and (p169:IsDescendantOf(workspace) and p169.Parent.Name ~= _LocalPlayer6.Name) then
                    u168:Disconnect()
                    u164(p169.Parent)
                end
            end)

            game:GetService('Debris'):AddItem(_Part2, 0.2)
        end
    else
        return
    end
end)
loadstring(game:HttpGet('https://raw.githubusercontent.com/Ahma174/Tool-giver-/refs/heads/main/Linked%20Sword'))()

local _LocalPlayer7 = game:GetService('Players').LocalPlayer
local u172 = 16
local u173 = 60
local u174 = false
local u175 = false
local u176 = false

local function v202()
    if not u174 then
        u174 = true

        local _Tool3 = Instance.new('Tool')

        _Tool3.Name = 'FastPotion'
        _Tool3.TextureId = 'rbxassetid://153977064'
        _Tool3.RequiresHandle = true

        local _Part3 = Instance.new('Part')

        _Part3.Name = 'Handle'
        _Part3.Size = Vector3.new(1, 2, 1)
        _Part3.Color = Color3.new(0.5, 0, 1)
        _Part3.Material = Enum.Material.SmoothPlastic
        _Part3.Parent = _Tool3

        local _SpecialMesh = Instance.new('SpecialMesh', _Part3)

        _SpecialMesh.MeshType = Enum.MeshType.FileMesh
        _SpecialMesh.MeshId = 'rbxassetid://153977106'
        _SpecialMesh.TextureId = 'rbxassetid://153977084'
        _SpecialMesh.Scale = Vector3.new(1, 1, 1)

        local _Sound7 = Instance.new('Sound', _Part3)

        _Sound7.SoundId = 'rbxassetid://12722532'
        _Sound7.Volume = 1

        local _Animation6 = Instance.new('Animation')

        _Animation6.AnimationId = 'rbxassetid://94700140'

        local _Animation7 = Instance.new('Animation')

        _Animation7.AnimationId = 'rbxassetid://668704468'

        local function v201()
            if u175 or u176 then
                return
            else
                u175 = true

                local _Character9 = _LocalPlayer7.Character

                if _Character9 then
                    local _Humanoid5 = _Character9:FindFirstChildOfClass('Humanoid')
                    local v185 = _Humanoid5 and (_Humanoid5:FindFirstChildOfClass('Animator') or _Humanoid5:WaitForChild('Animator', 2))

                    if v185 then
                        local v186 = _Humanoid5.RigType == Enum.HumanoidRigType.R15 and v185:LoadAnimation(_Animation7) or v185:LoadAnimation(_Animation6)

                        v186:Play()
                        v186.Stopped:Wait()
                        _Sound7:Play()
                        _Sound7.Ended:Wait()

                        _Humanoid5.WalkSpeed = u173

                        local _Sparkles = Instance.new('Sparkles')

                        _Sparkles.Color = Color3.new(1, 0.4, 0.8)
                        _Sparkles.Parent = _Character9:FindFirstChild('Torso') or _Character9:FindFirstChild('UpperTorso')

                        local v188, v189, v190 = ipairs(_Character9:GetDescendants())
                        local u191 = {}

                        while true do
                            local v192

                            v190, v192 = v188(v189, v190)

                            if v190 == nil then
                                break
                            end
                            if v192:IsA('BasePart') then
                                u191[v192] = v192.Color
                                v192.Color = Color3.new(0.5, 0, 1)
                            elseif v192:IsA('Accessory') then
                                local v193, v194, v195 = ipairs(v192:GetDescendants())

                                while true do
                                    local v196

                                    v195, v196 = v193(v194, v195)

                                    if v195 == nil then
                                        break
                                    end
                                    if v196:IsA('BasePart') then
                                        u191[v196] = v196.Color
                                        v196.Color = Color3.new(0.5, 0, 1)
                                    end
                                end
                            elseif v192:IsA('Shirt') or (v192:IsA('Pants') or v192:IsA('ShirtGraphic')) then
                                u191[v192] = v192:Clone()

                                v192:Destroy()
                            elseif v192:IsA('Decal') and v192.Name == 'face' then
                                u191[v192] = v192.Texture
                                v192.Texture = ''
                            end
                        end

                        task.delay(30, function()
                            if _Character9 and _Humanoid5 then
                                local v197, v198, v199 = pairs(u191)

                                while true do
                                    local v200

                                    v199, v200 = v197(v198, v199)

                                    if v199 == nil then
                                        break
                                    end
                                    if typeof(v200) ~= 'Instance' then
                                        if typeof(v200) ~= 'Color3' or not v199:IsA('BasePart') then
                                            if typeof(v200) == 'string' and v199:IsA('Decal') then
                                                v199.Texture = v200
                                            end
                                        else
                                            v199.Color = v200
                                        end
                                    else
                                        v200.Parent = _Character9
                                    end
                                end

                                if _Sparkles then
                                    _Sparkles:Destroy()
                                end

                                _Humanoid5.WalkSpeed = u172
                            end

                            u176 = false
                            u175 = false
                        end)

                        u176 = true
                    end
                end
            end
        end

        _Tool3.Activated:Connect(v201)

        _Tool3.Parent = _LocalPlayer7.Backpack
    end
end
local function v205(p203)
    task.wait(1)

    local _Humanoid6 = p203:FindFirstChildOfClass('Humanoid')

    if _Humanoid6 then
        _Humanoid6.WalkSpeed = u172
    end

    u174 = false
    u175 = false
    u176 = false
end

_LocalPlayer7.CharacterAdded:Connect(v205)

if _LocalPlayer7.Character then
    v202()
end

loadstring(game:HttpGet('https://pastebin.com/raw/8KrWxdNj'))()
loadstring(game:HttpGet('https://raw.githubusercontent.com/Ahma174/Tool/refs/heads/main/Torch%20V2', true))()
loadstring(game:HttpGet('https://pastebin.com/raw/hpwugTm0'))()

local v206 = game:GetObjects('rbxassetid://2190016098')[1]

v206.Parent = game.Players.LocalPlayer.Backpack

local _LocalPlayer8 = game.Players.LocalPlayer
local v208 = _LocalPlayer8.Character or _LocalPlayer8.CharacterAdded:Wait()
local _HumanoidRootPart3 = v208:WaitForChild('HumanoidRootPart')
local _Humanoid7 = v208:WaitForChild('Humanoid')
local u211 = false
local u212 = 16
local u213 = nil
local _Sound8 = Instance.new('Sound')

_Sound8.SoundId = 'rbxassetid://30624262'
_Sound8.Volume = 1
_Sound8.Parent = v206

local function u217()
    if not u211 then
        u211 = true

        _Sound8:Play()

        u213 = Instance.new('BodyVelocity')
        u213.Velocity = Vector3.new(0, 70, 0)
        u213.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        u213.Parent = _HumanoidRootPart3

        local u215 = nil

        u215 = game:GetService('RunService').RenderStepped:Connect(function()
            if u211 then
                local _MoveDirection = _Humanoid7.MoveDirection

                u213.Velocity = Vector3.new(_MoveDirection.X * u212, 30, _MoveDirection.Z * u212)
            else
                u215:Disconnect()
            end
        end)
    end
end
local function u218()
    if u211 then
        u211 = false

        _Sound8:Play()

        if u213 then
            u213:Destroy()
        end
    end
end

v206.Activated:Connect(function()
    if u211 then
        u218()
    else
        u217()
    end
end)
v206.Unequipped:Connect(function()
    if u211 then
        u218()
    end
end)

local v219 = game:GetObjects('rbxassetid://47582')[1]

v219.Parent = game.Players.LocalPlayer.Backpack

local _LocalPlayer9 = game.Players.LocalPlayer
local u221 = _LocalPlayer9:GetMouse()
local u222 = true
local u223 = game:GetObjects('rbxassetid://13989235345')[1]
local _Sound9 = Instance.new('Sound')

_Sound9.SoundId = 'rbxasset://sounds/bass.wav'
_Sound9.Volume = 1
_Sound9.Parent = v219

local _Folder = Instance.new('Folder')

_Folder.Name = 'Animations'
_Folder.Parent = v219

local _Animation8 = Instance.new('Animation')

_Animation8.Name = 'Idle'
_Animation8.AnimationId = 'rbxassetid://6516424098'
_Animation8.Parent = _Folder

local _Character10 = _LocalPlayer9.Character

if _Character10 then
    _Character10 = _LocalPlayer9.Character:FindFirstChild('Humanoid')
end

local u228

if _Character10 then
    u228 = _Character10:FindFirstChild('Animator')
else
    u228 = _Character10
end

local u229 = nil

v219.Equipped:Connect(function()
    local _Character11 = _LocalPlayer9.Character

    if _Character11 then
        _Character11 = _LocalPlayer9.Character:FindFirstChild('Humanoid')
    end

    _Character10 = _Character11

    local v231 = _Character10

    if v231 then
        v231 = _Character10:FindFirstChild('Animator')
    end

    u228 = v231

    if u228 and not u229 then
        u229 = u228:LoadAnimation(_Animation8)

        u229:Play()
    end
end)
v219.Unequipped:Connect(function()
    if u229 then
        u229:Stop()

        u229 = nil
    end
end)
v219.Activated:Connect(function()
    if u222 then
        u222 = false

        if u221.Hit then
            _Sound9:Play()

            local u232 = u223:Clone()

            u232.Parent = game.Workspace

            local v233, v234, v235 = ipairs(u232:GetChildren())
            local v236 = {}

            while true do
                local v237

                v235, v237 = v233(v234, v235)

                if v235 == nil then
                    break
                end
                if v237:IsA('BasePart') then
                    table.insert(v236, v237)
                end
            end

            if #v236 > 0 then
                local _BrickColor = v236[math.random(1, #v236)].BrickColor
                local v239, v240, v241 = ipairs(v236)

                while true do
                    local v242

                    v241, v242 = v239(v240, v241)

                    if v241 == nil then
                        break
                    end

                    v242.BrickColor = _BrickColor
                end
            end

            local v243 = u232

            u232.MoveTo(v243, u221.Hit.p)
            task.delay(5, function()
                if u232 then
                    u232:Destroy()
                end
            end)
            task.delay(1, function()
                u222 = true
            end)
        end
    else
        return
    end
end)

local _Players3 = game:GetService('Players')
local _LocalPlayer10 = _Players3.LocalPlayer

if not _LocalPlayer10.Character then
    _LocalPlayer10.CharacterAdded:Wait()
end

local u246 = game:GetObjects('rbxassetid://47586')[1]

u246.Parent = _LocalPlayer10.Backpack

local _Sound10 = Instance.new('Sound')

_Sound10.SoundId = 'rbxassetid://12221976'
_Sound10.Parent = u246

local _Sound11 = Instance.new('Sound')

_Sound11.SoundId = 'rbxassetid://12222084'
_Sound11.Parent = u246
_Sound11.Volume = 2

u246.Activated:Connect(function()
    local v249, v250 = pcall(function()
        return game:GetObjects('rbxassetid://10723549343')[1]
    end)

    if v249 and v250 then
        v250.Parent = workspace

        local _Handle2 = u246:FindFirstChild('Handle')

        if _Handle2 then
            v250:PivotTo(_Handle2.CFrame * CFrame.new(0, 0, -0.5))

            local v252, v253, v254 = pairs(v250:GetDescendants())

            while true do
                local v255

                v254, v255 = v252(v253, v254)

                if v254 == nil then
                    break
                end
                if v255:IsA('BasePart') then
                    v255.Anchored = false
                    v255.CanCollide = true
                end
            end
        end

        for _ = 1, 7 do
            _Sound10:Play()
            task.wait(0.4)
        end

        _Sound11:Play()

        local _Explosion = Instance.new('Explosion')

        _Explosion.Position = v250:GetPivot().Position
        _Explosion.BlastRadius = 0
        _Explosion.BlastPressure = 0
        _Explosion.Parent = v250

        local v257 = _Players3
        local v258, v259, v260 = pairs(v257:GetPlayers())

        while true do
            local v261

            v260, v261 = v258(v259, v260)

            if v260 == nil then
                break
            end
            if v261.Character and v261.Character:FindFirstChild('Humanoid') then
                local _Humanoid8 = v261.Character:FindFirstChild('Humanoid')

                if _Humanoid8 and (v261.Character.PrimaryPart.Position - v250:GetPivot().Position).Magnitude < 10 then
                    _Humanoid8.Health = 0
                end
            end
        end

        task.wait(0.7)
        v250:Destroy()
    end
end)
loadstring(game:HttpGet('https://raw.githubusercontent.com/Ahma174/Tool-giver-/refs/heads/main/Classic%20Rocket%20Launcher'))()
