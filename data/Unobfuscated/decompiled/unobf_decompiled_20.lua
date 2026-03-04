
local _CLUDEHUB = loadstring(game:HttpGet('https://raw.githubusercontent.com/CludeHub/SourceCludeLib/refs/heads/main/NerverLoseLibEdited.lua'))():AddWindow('CLUDEHUB', 'Brookhaven', 'dark')

_CLUDEHUB:AddTabLabel('Home')
_CLUDEHUB:AddTab('Home', 'home'):AddSection('Credits', 'left'):AddLabel('paulparasplaythis')
_CLUDEHUB:AddTabLabel('Names/Job')

local _BioName = _CLUDEHUB:AddTab('Bio/Name', 'bio')
local _Job = _CLUDEHUB:AddTab('Job', 'folder')

_CLUDEHUB:AddTabLabel('Vehicle')

local _Cars = _CLUDEHUB:AddTab('Cars', 'car')
local _Colors = _CLUDEHUB:AddTab('Colors', 'carcolor'):AddSection('Colors', 'left')
local _NonPremiumCars = _Cars:AddSection('Non Premium Cars', 'left')
local _NonPremiumCars2 = _Cars:AddSection('Non Premium Cars', 'right')
local _SelectJob = _Job:AddSection('Select Job', 'left')
local _PickBioColor = _BioName:AddSection('Pick Bio Color', 'left')
local _PickNameColor = _BioName:AddSection('Pick Name Color', 'right')

_CLUDEHUB:AddTabLabel('Avatar')

local _Color = _CLUDEHUB:AddTab('Color', 'avacolor')
local _SelectHead = _CLUDEHUB:AddTab('Head', 'user'):AddSection('Select Head', 'right')
local _Colors2 = _Color:AddSection('Colors', 'left')

_CLUDEHUB:AddTabLabel('House')

local _House = _CLUDEHUB:AddTab('House', 'home')
local _HouseColors = _House:AddSection('House Colors', 'left')
local _Other = _House:AddSection('Other', 'right')

_CLUDEHUB:AddTabLabel('Player')

local _Player = _CLUDEHUB:AddTab('Player', 'user')
local _ESP = _Player:AddSection('ESP', 'left')
local _ESPColorSelection = _Player:AddSection('ESP Color Selection', 'left')
local _SettingsPower = _Player:AddSection('Settings/Power', 'right')
local _BanUnbanPlayer = _Player:AddSection('Ban/Unban Player', 'right')
local _Other2 = _Player:AddSection('Other', 'right')

speeds = 2

local _LocalPlayer = game:GetService('Players').LocalPlayer
local _Character = game.Players.LocalPlayer.Character

if _Character then
    _Character:FindFirstChildWhichIsA('Humanoid')
end

nowe = false

_Other2:AddToggle('Fly', false, function(p25)
    if nowe ~= true then
        nowe = true

        for _ = 1, speeds do
            spawn(function()
                local _Heartbeat = game:GetService('RunService').Heartbeat

                tpwalking = true

                local _Character2 = game.Players.LocalPlayer.Character
                local v28

                if _Character2 then
                    v28 = _Character2:FindFirstChildWhichIsA('Humanoid')
                else
                    v28 = _Character2
                end

                while tpwalking and (_Heartbeat:Wait() and (_Character2 and (v28 and v28.Parent))) do
                    if v28.MoveDirection.Magnitude > 0 then
                        _Character2:TranslateBy(v28.MoveDirection)
                    end
                end
            end)
        end

        game.Players.LocalPlayer.Character.Animate.Disabled = true

        local _Character3 = game.Players.LocalPlayer.Character
        local v30 = _Character3:FindFirstChildOfClass('Humanoid') or _Character3:FindFirstChildOfClass('AnimationController')
        local v31 = next
        local v32, v33 = v30:GetPlayingAnimationTracks()

        while true do
            local v34

            v33, v34 = v31(v32, v33)

            if v33 == nil then
                break
            end

            v34:AdjustSpeed(0)
        end

        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing, false)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying, false)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall, false)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp, false)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed, false)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics, false)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, false)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running, false)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics, false)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics, false)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming, false)
        _LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Swimming)
    else
        nowe = false

        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Flying, true)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed, true)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Physics, true)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.PlatformStanding, true)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Running, true)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.RunningNoPhysics, true)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.StrafingNoPhysics, true)
        _LocalPlayer.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
        _LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.RunningNoPhysics)
    end
    if game:GetService('Players').LocalPlayer.Character:FindFirstChildOfClass('Humanoid').RigType ~= Enum.HumanoidRigType.R6 then
        local _LocalPlayer2 = game.Players.LocalPlayer
        local _UpperTorso = _LocalPlayer2.Character.UpperTorso
        local v37 = {
            f = 0,
            b = 0,
            l = 0,
            r = 0,
        }
        local v38 = {
            f = 0,
            b = 0,
            l = 0,
            r = 0,
        }
        local v39 = 50
        local v40 = 0
        local _BodyGyro = Instance.new('BodyGyro', _UpperTorso)

        _BodyGyro.P = 90000
        _BodyGyro.maxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
        _BodyGyro.cframe = _UpperTorso.CFrame

        local _BodyVelocity = Instance.new('BodyVelocity', _UpperTorso)

        _BodyVelocity.velocity = Vector3.new(0, 0.1, 0)
        _BodyVelocity.maxForce = Vector3.new(9000000000, 9000000000, 9000000000)

        if nowe == true then
            _LocalPlayer2.Character.Humanoid.PlatformStand = true
        end

        while nowe == true or game:GetService('Players').LocalPlayer.Character.Humanoid.Health == 0 do
            wait()

            if v37.l + v37.r ~= 0 or v37.f + v37.b ~= 0 then
                v40 = v40 + 0.5 + v40 / v39

                if v39 < v40 then
                    v40 = v39
                end
            elseif v37.l + v37.r == 0 and (v37.f + v37.b == 0 and v40 ~= 0) then
                local v43 = v40 - 1

                v40 = v43 < 0 and 0 or v43
            end
            if v37.l + v37.r ~= 0 or v37.f + v37.b ~= 0 then
                _BodyVelocity.velocity = (game.Workspace.CurrentCamera.CoordinateFrame.lookVector * (v37.f + v37.b) + (game.Workspace.CurrentCamera.CoordinateFrame * CFrame.new(v37.l + v37.r, (v37.f + v37.b) * 0.2, 0).p - game.Workspace.CurrentCamera.CoordinateFrame.p)) * v40
                v38 = {
                    f = v37.f,
                    b = v37.b,
                    l = v37.l,
                    r = v37.r,
                }
            elseif v37.l + v37.r ~= 0 or (v37.f + v37.b ~= 0 or v40 == 0) then
                _BodyVelocity.velocity = Vector3.new(0, 0, 0)
            else
                _BodyVelocity.velocity = (game.Workspace.CurrentCamera.CoordinateFrame.lookVector * (v38.f + v38.b) + (game.Workspace.CurrentCamera.CoordinateFrame * CFrame.new(v38.l + v38.r, (v38.f + v38.b) * 0.2, 0).p - game.Workspace.CurrentCamera.CoordinateFrame.p)) * v40
            end

            _BodyGyro.cframe = game.Workspace.CurrentCamera.CoordinateFrame * CFrame.Angles(-math.rad((v37.f + v37.b) * 50 * v40 / v39), 0, 0)
        end

        _BodyGyro:Destroy()
        _BodyVelocity:Destroy()

        _LocalPlayer2.Character.Humanoid.PlatformStand = false
        game.Players.LocalPlayer.Character.Animate.Disabled = false
        tpwalking = false
    else
        local _LocalPlayer3 = game.Players.LocalPlayer
        local _Torso = _LocalPlayer3.Character.Torso
        local v46 = {
            f = 0,
            b = 0,
            l = 0,
            r = 0,
        }
        local v47 = {
            f = 0,
            b = 0,
            l = 0,
            r = 0,
        }
        local v48 = 50
        local v49 = 0
        local _BodyGyro2 = Instance.new('BodyGyro', _Torso)

        _BodyGyro2.P = 90000
        _BodyGyro2.maxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
        _BodyGyro2.cframe = _Torso.CFrame

        local _BodyVelocity2 = Instance.new('BodyVelocity', _Torso)

        _BodyVelocity2.velocity = Vector3.new(0, 0.1, 0)
        _BodyVelocity2.maxForce = Vector3.new(9000000000, 9000000000, 9000000000)

        if nowe == true then
            _LocalPlayer3.Character.Humanoid.PlatformStand = true
        end

        while nowe == true or game:GetService('Players').LocalPlayer.Character.Humanoid.Health == 0 do
            game:GetService('RunService').RenderStepped:Wait()

            if v46.l + v46.r ~= 0 or v46.f + v46.b ~= 0 then
                v49 = v49 + 0.5 + v49 / v48

                if v48 < v49 then
                    v49 = v48
                end
            elseif v46.l + v46.r == 0 and (v46.f + v46.b == 0 and v49 ~= 0) then
                local v52 = v49 - 1

                v49 = v52 < 0 and 0 or v52
            end
            if v46.l + v46.r ~= 0 or v46.f + v46.b ~= 0 then
                _BodyVelocity2.velocity = (game.Workspace.CurrentCamera.CoordinateFrame.lookVector * (v46.f + v46.b) + (game.Workspace.CurrentCamera.CoordinateFrame * CFrame.new(v46.l + v46.r, (v46.f + v46.b) * 0.2, 0).p - game.Workspace.CurrentCamera.CoordinateFrame.p)) * v49
                v47 = {
                    f = v46.f,
                    b = v46.b,
                    l = v46.l,
                    r = v46.r,
                }
            elseif v46.l + v46.r ~= 0 or (v46.f + v46.b ~= 0 or v49 == 0) then
                _BodyVelocity2.velocity = Vector3.new(0, 0, 0)
            else
                _BodyVelocity2.velocity = (game.Workspace.CurrentCamera.CoordinateFrame.lookVector * (v47.f + v47.b) + (game.Workspace.CurrentCamera.CoordinateFrame * CFrame.new(v47.l + v47.r, (v47.f + v47.b) * 0.2, 0).p - game.Workspace.CurrentCamera.CoordinateFrame.p)) * v49
            end

            _BodyGyro2.cframe = game.Workspace.CurrentCamera.CoordinateFrame * CFrame.Angles(-math.rad((v46.f + v46.b) * 50 * v49 / v48), 0, 0)
        end

        _BodyGyro2:Destroy()
        _BodyVelocity2:Destroy()

        _LocalPlayer3.Character.Humanoid.PlatformStand = false
        game.Players.LocalPlayer.Character.Animate.Disabled = false
        tpwalking = false
    end

    print('Toggle', p25)
end)

local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _LocalPlayer4 = _Players.LocalPlayer
local u56 = nil

_Other2:AddToggle('Noclip', false, function(p57)
    if p57 then
        u56 = _RunService.Stepped:Connect(function()
            if _LocalPlayer4.Character and _LocalPlayer4.Character:FindFirstChild('Humanoid') then
                local v58, v59, v60 = ipairs(_LocalPlayer4.Character:GetDescendants())

                while true do
                    local v61

                    v60, v61 = v58(v59, v60)

                    if v60 == nil then
                        break
                    end
                    if v61:IsA('BasePart') then
                        v61.CanCollide = false
                    end
                end
            end
        end)
    else
        if u56 then
            u56:Disconnect()

            u56 = nil
        end
        if _LocalPlayer4.Character and _LocalPlayer4.Character:FindFirstChild('Humanoid') then
            local v62, v63, v64 = ipairs(_LocalPlayer4.Character:GetDescendants())

            while true do
                local v65

                v64, v65 = v62(v63, v64)

                if v64 == nil then
                    break
                end
                if v65:IsA('BasePart') then
                    v65.CanCollide = true
                end
            end
        end
    end
end)

local _Players2 = game:GetService('Players')

game:GetService('Lighting')

local _Workspace = game:GetService('Workspace')
local _LocalPlayer5 = _Players2.LocalPlayer
local u69 = {
    WalkSpeed = 16,
    JumpPower = 50,
    FOV = 70,
    Gravity = 196.2,
}
local _WalkSpeed = u69.WalkSpeed
local _JumpPower = u69.JumpPower
local _FOV = u69.FOV
local _Gravity = u69.Gravity

_SettingsPower:AddSlider('WalkSpeed', 1, 100, _WalkSpeed, function(p74)
    _WalkSpeed = p74
end)
_SettingsPower:AddSlider('JumpPower', 1, 150, _JumpPower, function(p75)
    _JumpPower = p75
end)
_SettingsPower:AddSlider('FOV', 1, 120, _FOV, function(p76)
    _FOV = p76
end)
_SettingsPower:AddSlider('Gravity', 0, 500, _Gravity, function(p77)
    _Gravity = p77
end)
_SettingsPower:AddButton('Apply', function()
    local _Humanoid = (_LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:Wait()):FindFirstChildOfClass('Humanoid')

    if _Humanoid then
        _Humanoid.WalkSpeed = _WalkSpeed
        _Humanoid.JumpPower = _JumpPower
    end

    _Workspace.CurrentCamera.FieldOfView = _FOV
    _Workspace.Gravity = _Gravity

    print('Applied: WS:', _WalkSpeed, 'JP:', _JumpPower, 'FOV:', _FOV, 'Gravity:', _Gravity)
end)
_SettingsPower:AddButton('Reset', function()
    _WalkSpeed = u69.WalkSpeed
    _JumpPower = u69.JumpPower
    _FOV = u69.FOV
    _Gravity = u69.Gravity

    local _Humanoid2 = (_LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:Wait()):FindFirstChildOfClass('Humanoid')

    if _Humanoid2 then
        _Humanoid2.WalkSpeed = _WalkSpeed
        _Humanoid2.JumpPower = _JumpPower
    end

    _Workspace.CurrentCamera.FieldOfView = _FOV
    _Workspace.Gravity = _Gravity

    print('Reset to default')
end)

local v80, v81, v82 = ipairs(game:GetService('Players'):GetPlayers())

while true do
    local v83, u84 = v80(v81, v82)

    if v83 == nil then
        break
    end

    v82 = v83

    if u84.Name ~= game.Players.LocalPlayer.Name then
        _BanUnbanPlayer:AddButton('Ban - ' .. u84.Name, function()
            print('Banning', u84.Name)

            local v85 = {
                game:GetService('Players'):WaitForChild(u84.Name),
            }

            workspace:WaitForChild('001_Lots'):WaitForChild('paulparasplaythisHouse'):WaitForChild('HousePickedByPlayer'):WaitForChild('HouseModel'):WaitForChild('Permissions:Disallow'):FireServer(unpack(v85))
        end)
    end
end

local _Players3 = game:GetService('Players')
local _RunService2 = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _CurrentCamera = workspace.CurrentCamera
local _LocalPlayer6 = _Players3.LocalPlayer
local u91 = false
local u92 = false
local u93 = Color3.fromRGB(255, 255, 255)
local u94 = false
local u95 = {}

local function u97()
    local v96 = tick() % 6 / 6

    return Color3.fromHSV(v96, 1, 1)
end

local u98 = {
    {
        'Head',
        'UpperTorso',
    },
    {
        'UpperTorso',
        'LowerTorso',
    },
    {
        'UpperTorso',
        'LeftUpperArm',
    },
    {
        'UpperTorso',
        'RightUpperArm',
    },
    {
        'LowerTorso',
        'LeftUpperLeg',
    },
    {
        'LowerTorso',
        'RightUpperLeg',
    },
    {
        'LeftUpperArm',
        'LeftLowerArm',
    },
    {
        'RightUpperArm',
        'RightLowerArm',
    },
    {
        'LeftLowerArm',
        'LeftHand',
    },
    {
        'RightLowerArm',
        'RightHand',
    },
    {
        'LeftUpperLeg',
        'LeftLowerLeg',
    },
    {
        'RightUpperLeg',
        'RightLowerLeg',
    },
    {
        'LeftLowerLeg',
        'LeftFoot',
    },
    {
        'RightLowerLeg',
        'RightFoot',
    },
}

local function u104(p99)
    if u95[p99] then
        local v100, v101, v102 = pairs(u95[p99])

        while true do
            local v103

            v102, v103 = v100(v101, v102)

            if v102 == nil then
                break
            end
            if v103 and v103.Remove then
                v103:Remove()
            end
        end

        u95[p99] = nil
    end
end
local function u107(p105)
    u95[p105] = {}

    for _ = 1, #u98 do
        local _Line = Drawing.new('Line')

        _Line.Visible = false
        _Line.Thickness = 2
        _Line.Transparency = 1
        _Line.ZIndex = 2

        table.insert(u95[p105], _Line)
    end
end

_RunService2.RenderStepped:Connect(function()
    local v108 = _Players3
    local v109, v110, v111 = pairs(v108:GetPlayers())

    while true do
        local v112

        v111, v112 = v109(v110, v111)

        if v111 == nil then
            break
        end
        if v112 == _LocalPlayer6 or not v112.Character or not v112.Character:FindFirstChild('HumanoidRootPart') then
            u104(v112)
        else
            if not u95[v112] then
                u107(v112)
            end

            local _Character4 = v112.Character
            local v114 = u95[v112]
            local v115 = 1
            local v116 = _UserInputService:GetFocusedTextBox()
            local v117 = u91

            if v117 then
                v117 = not v116
            end

            local v118, v119, v120 = pairs(u98)

            while true do
                local v121

                v120, v121 = v118(v119, v120)

                if v120 == nil then
                    break
                end

                local v122 = _Character4:FindFirstChild(v121[1])
                local v123 = _Character4:FindFirstChild(v121[2])
                local v124 = v114[v115]

                if v122 and (v123 and v124) then
                    local v125, v126 = _CurrentCamera:WorldToViewportPoint(v122.Position)
                    local v127, v128 = _CurrentCamera:WorldToViewportPoint(v123.Position)

                    if v126 and v128 then
                        v124.From = Vector2.new(v125.X, v125.Y)
                        v124.To = Vector2.new(v127.X, v127.Y)
                        v124.Color = u92 and u97() or u93
                        v124.Visible = v117
                        v124.ZIndex = u94 and 0 or 2
                    else
                        v124.Visible = false
                    end
                elseif v124 then
                    v124.Visible = false
                end

                v115 = v115 + 1
            end
        end
    end
end)
_Players3.PlayerRemoving:Connect(function(p129)
    u104(p129)
end)
_ESP:AddToggle('ESP Enabled', false, function(p130)
    u91 = p130
end)
_ESP:AddToggle('Though Walls', false, function(p131)
    u94 = p131
end)
_ESPColorSelection:AddToggle('Rainbow ESP', false, function(p132)
    u92 = p132
end)

local v133 = {
    Color3.fromRGB(255, 0, 0),
    Color3.fromRGB(0, 255, 0),
    Color3.fromRGB(0, 0, 255),
    Color3.fromRGB(255, 255, 0),
    Color3.fromRGB(255, 0, 255),
    Color3.fromRGB(0, 255, 255),
    Color3.fromRGB(255, 128, 0),
    Color3.fromRGB(128, 0, 255),
    Color3.fromRGB(255, 255, 255),
    Color3.fromRGB(128, 128, 128),
    Color3.fromRGB(0, 0, 0),
    Color3.fromRGB(128, 0, 0),
    Color3.fromRGB(0, 128, 0),
    Color3.fromRGB(0, 0, 128),
    Color3.fromRGB(128, 128, 0),
    Color3.fromRGB(0, 128, 128),
    Color3.fromRGB(128, 0, 128),
    Color3.fromRGB(255, 192, 203),
}
local v134, v135, v136 = ipairs(v133)
local u137 = u93
local u138 = u92

while true do
    local u139

    v136, u139 = v134(v135, v136)

    if v136 == nil then
        break
    end

    _ESPColorSelection:AddButton('Color ' .. v136, function()
        if not u138 then
            u137 = u139
        end
    end)
end

_Other:AddToggle('Auto Curtains', false, function(p140)
    if p140 then
        CurtainsLoop = true

        task.spawn(function()
            while CurtainsLoop do
                game:GetService('ReplicatedStorage'):WaitForChild('RE'):WaitForChild('1Player1sHous1e'):FireServer(unpack({
                    'Curtains',
                }))
                task.wait(5)
            end
        end)
    else
        CurtainsLoop = false
    end
end)
_Other:AddToggle('Auto Lock Door', false, function(p141)
    if p141 then
        LockLoop = true

        task.spawn(function()
            while LockLoop do
                game:GetService('ReplicatedStorage'):WaitForChild('RE'):WaitForChild('1Player1sHous1e'):FireServer(unpack({
                    'LockDoors',
                }))
                task.wait(5)
            end
        end)
    else
        LockLoop = false
    end
end)

local v142 = {
    {
        'Red',
        Color3.fromRGB(255, 0, 0),
    },
    {
        'Green',
        Color3.fromRGB(0, 255, 0),
    },
    {
        'Blue',
        Color3.fromRGB(0, 0, 255),
    },
    {
        'White',
        Color3.fromRGB(255, 255, 255),
    },
    {
        'Black',
        Color3.fromRGB(0, 0, 0),
    },
    {
        'Yellow',
        Color3.fromRGB(255, 255, 0),
    },
    {
        'Purple',
        Color3.fromRGB(128, 0, 128),
    },
    {
        'Orange',
        Color3.fromRGB(255, 165, 0),
    },
    {
        'Cyan',
        Color3.fromRGB(0, 255, 255),
    },
    {
        'Pink',
        Color3.fromRGB(255, 105, 180),
    },
    {
        'Brown',
        Color3.fromRGB(139, 69, 19),
    },
    {
        'Gray',
        Color3.fromRGB(128, 128, 128),
    },
    {
        'Lime',
        Color3.fromRGB(0, 255, 128),
    },
    {
        'Sky Blue',
        Color3.fromRGB(135, 206, 235),
    },
    {
        'Gold',
        Color3.fromRGB(255, 215, 0),
    },
    {
        'Navy',
        Color3.fromRGB(0, 0, 128),
    },
    {
        'Teal',
        Color3.fromRGB(0, 128, 128),
    },
    {
        'Magenta',
        Color3.fromRGB(255, 0, 255),
    },
    {
        'Lavender',
        Color3.fromRGB(230, 230, 250),
    },
    {
        'Beige',
        Color3.fromRGB(245, 245, 220),
    },
}
local v143, v144, v145 = pairs(v142)

while true do
    local v146, v147 = v143(v144, v145)

    if v146 == nil then
        break
    end

    v145 = v146

    local v148 = v147[1]
    local u149 = v147[2]

    _HouseColors:AddButton('Select Color - ' .. v148, function()
        local v150 = {
            'ColorPickHouse',
            u149,
        }

        game:GetService('ReplicatedStorage'):WaitForChild('RE'):WaitForChild('1Player1sHous1e'):FireServer(unpack(v150))
    end)
end

local u151 = false

_HouseColors:AddToggle('Select Color - Rainbow', false, function(p152)
    u151 = p152

    if p152 then
        task.spawn(function()
            while u151 do
                local v153 = tick() % 5 / 5
                local v154 = {
                    'ColorPickHouse',
                    (Color3.fromHSV(v153, 1, 1)),
                }

                game:GetService('ReplicatedStorage'):WaitForChild('RE'):WaitForChild('1Player1sHous1e'):FireServer(unpack(v154))
                task.wait(0.2)
            end
        end)
    end
end)

local v155, v156, v157 = pairs({
    {
        'Cheeks',
        746767604,
    },
    {
        'Headless Head',
        134082579,
    },
    {
        'City Life Woman - Head',
        2492679490,
    },
    {
        'Narrow',
        746774687,
    },
    {
        'Blockhead',
        6340101,
    },
    {
        'Roundy',
        6340213,
    },
    {
        'Trim',
        6340227,
    },
    {
        'Woman Head',
        86498113,
    },
    {
        'Man Head',
        86498048,
    },
    {
        'Blazeburner - Head',
        14960720067,
    },
    {
        'Chiseled',
        616387160,
    },
    {
        'Paragon',
        616398268,
    },
    {
        'Strong Jaw',
        616399508,
    },
    {
        'Knights of Redcliff: Paladin - Head',
        2493588193,
    },
    {
        'The High Seas: Beatrix The Pirate Queen - Head',
        2493720675,
    },
    {
        'Squad Ghouls: Drop Dead Tedd Head',
        2499654905,
    },
    {
        'Diamond',
        8330576,
    },
    {
        'Iron Bulb - Head',
        9107287520,
    },
    {
        'Junkbot - Head',
        4381826263,
    },
    {
        'Perfection',
        6340269,
    },
    {
        'Hex',
        6340141,
    },
    {
        'Noob Attack - Mech Mobility - Head',
        2936965931,
    },
    {
        'Peabrain',
        8330578,
    },
    {
        'Linlin - Head',
        6494064291,
    },
    {
        'Skylas, the Skyland Delivery Girl - Head',
        4656808098,
    },
    {
        'Roll',
        6340198,
    },
    {
        'Magma Fiend - Head',
        2608540431,
    },
    {
        'Elemental Crystal Golem - Head',
        4504230902,
    },
    {
        'Vanessa - Head',
        3669152260,
    },
    {
        'Grey - Head',
        7548990441,
    },
    {
        'Head',
        3643502288,
    },
    {
        'Korblox Deathwalker - Head',
        16580493236,
    },
    {
        'iBot Head',
        100302996,
    },
    {
        'Roblox Classic Head',
        2432102561,
    },
    {
        'Denny - Head',
        6445269791,
    },
    {
        'Rthro Normal Head',
        2553919570,
    },
    {
        'Classic Male v2 - Head',
        4637245706,
    },
    {
        'ROX BOX',
        6340154,
    },
    {
        'Old Town Road LNX - Lil Nas X - Head',
        5918575779,
    },
    {
        'Kid Nezha - Head',
        7065890916,
    },
    {
        'Simple Robo - Head',
        7145,
    },
})

while true do
    local v158, v159 = v155(v156, v157)

    if v158 == nil then
        break
    end

    v157 = v158

    local u160 = v159[1]
    local u161 = v159[2]

    _SelectHead:AddButton(u160, function()
        local v162 = {u161}

        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Wear'):InvokeServer(unpack(v162))
        print('Wearing', u160)
    end)
end

local v163, v164, v165 = ipairs({
    'Red',
    'Green',
    'Blue',
    'Yellow',
    'Light orange',
    'White',
    'Black',
    'Pink',
    'Purple',
    'Cyan',
})

while true do
    local u166

    v165, u166 = v163(v164, v165)

    if v165 == nil then
        break
    end

    _Colors2:AddButton(u166, function()
        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('ChangeBodyColor'):FireServer(u166)
    end)
end

local u167 = false
local u168 = nil

_Colors2:AddToggle('Rainbow Color', false, function(p169)
    u167 = p169

    if u167 then
        u168 = task.spawn(function()
            while true do
                if not u167 then
                    return
                end

                for v170 = 0, 255, 15 do
                    if not u167 then
                        break
                    end

                    local v171 = Color3.fromHSV(v170 / 255, 1, 1)

                    game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('ChangeBodyColor'):FireServer(tostring(v171))
                    task.wait(0.1)
                end
            end
        end)
    else
        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('ChangeBodyColor'):FireServer('Light orange')
    end
end)

local v172, v173, v174 = ipairs({
    {
        'Red',
        255,
        0,
        0,
    },
    {
        'Green',
        0,
        255,
        0,
    },
    {
        'Blue',
        0,
        0,
        255,
    },
    {
        'Yellow',
        255,
        255,
        0,
    },
    {
        'Cyan',
        0,
        255,
        255,
    },
    {
        'Magenta',
        255,
        0,
        255,
    },
    {
        'White',
        255,
        255,
        255,
    },
    {
        'Black',
        0,
        0,
        0,
    },
    {
        'Orange',
        255,
        165,
        0,
    },
    {
        'Purple',
        128,
        0,
        128,
    },
    {
        'Pink',
        255,
        105,
        180,
    },
    {
        'Gray',
        128,
        128,
        128,
    },
    {
        'Brown',
        139,
        69,
        19,
    },
    {
        'Lime',
        191,
        255,
        0,
    },
    {
        'Sky Blue',
        135,
        206,
        235,
    },
    {
        'Dark Red',
        139,
        0,
        0,
    },
    {
        'Dark Green',
        0,
        100,
        0,
    },
    {
        'Navy Blue',
        0,
        0,
        128,
    },
    {
        'Gold',
        255,
        215,
        0,
    },
    {
        'Silver',
        192,
        192,
        192,
    },
    {
        'Teal',
        0,
        128,
        128,
    },
    {
        'Olive',
        128,
        128,
        0,
    },
    {
        'Maroon',
        128,
        0,
        0,
    },
    {
        'Lavender',
        230,
        230,
        250,
    },
    {
        'Beige',
        245,
        245,
        220,
    },
    {
        'Mint',
        189,
        252,
        201,
    },
    {
        'Turquoise',
        64,
        224,
        208,
    },
    {
        'Peach',
        255,
        218,
        185,
    },
})

while true do
    local v175, v176 = v172(v173, v174)

    if v175 == nil then
        break
    end

    v174 = v175

    local v177, u178, u179, u180 = unpack(v176)

    _Colors:AddButton(v177 .. ' Car', function()
        game:GetService('ReplicatedStorage').RE:FindFirstChild('1Player1sCa1r'):FireServer('PickingCarColor', Color3.fromRGB(u178, u179, u180))
    end)
end

_Colors:AddToggle('Rainbow Car', false, function(p181)
    print('Toggle', p181)

    if p181 then
        task.spawn(function()
            while p181 and task.wait(1.1) do
                local v182 = {
                    Color3.fromRGB(0, 0, 255),
                    Color3.fromRGB(255, 0, 0),
                    Color3.fromRGB(0, 255, 0),
                    Color3.fromRGB(255, 255, 0),
                }
                local v183, v184, v185 = ipairs(v182)

                while true do
                    local v186

                    v185, v186 = v183(v184, v185)

                    if v185 == nil or not p181 then
                        break
                    end

                    game:GetService('ReplicatedStorage').RE:FindFirstChild('1Player1sCa1r'):FireServer('PickingCarColor', v186)
                    task.wait(0.3)
                end
            end
        end)
    end
end)

local v187, v188, v189 = ipairs({
    'GoKart',
    'GolfCart',
    'GolfCartElectric2',
    'SmartCar',
    'P50',
    'ModelT',
    'Oldy',
    'Whillies',
    'Beetle',
    'VWBus',
    '55Chevy',
    'GhostBusters',
    '67FordTruck',
    'Continental',
    'StationWagon',
    'Cadillac',
})

local function u191(p190)
    game:GetService('ReplicatedStorage'):WaitForChild('RE'):WaitForChild('1Ca1r'):FireServer(unpack({
        'PickingCar',
        p190,
    }))
end

local v192 = {
    'FordGT',
    'RV',
    'MailTruck',
    'FarmTruck',
    'TowTruck',
    'MoonBuggy',
    'ArmoredTruck',
    'SnowmobileStock',
    'StreetSweeper',
    'GarbageTruck',
    'OldHummer',
    'MilitaryTruck',
    'Tank',
    'SwanCarMiniCooper',
    'Jeep',
    'Challenger',
    'NascarTruck',
    'QuadStock',
    'CopUnderCoverSUV',
    'Bus',
    'Ambulance',
    'FireTruckSUVFire',
    'CopLambo',
    'Van',
    'SchoolBus',
    'CopSUV',
    'FoodTruckRaptor',
    'Hearse',
    'PoliceMotorcycle',
    'Semi',
    'Taxi',
    '350Z',
    'StudentDriverScooterVechicle',
    'NPHarleyDavison',
    'CopChallenger',
    'Lambo',
}

while true do
    local u193

    v189, u193 = v187(v188, v189)

    if v189 == nil then
        break
    end

    _NonPremiumCars2:AddButton('Spawn ' .. u193, function()
        u191(u193)
    end)
end

local v194, v195, v196 = ipairs(v192)

while true do
    local u197

    v196, u197 = v194(v195, v196)

    if v196 == nil then
        break
    end

    _NonPremiumCars:AddButton('Spawn ' .. u197, function()
        u191(u197)
    end)
end

local v198, v199, v200 = ipairs({
    'Police',
    'Hospital',
    'Firefighter',
    'Teacher',
    'Student',
    'Bank',
    'SWAT',
    'Actor',
    'Babysitter',
    'Club Brooks',
    'Driver',
    'Repairman',
    'Hair & Nails',
    'Sheriff',
    'Criminal',
    'Athlete',
    'Chef',
    'Model',
    'Singer',
    'Musician',
    'News',
    'YouTuber',
    'Principal',
    'Daycare',
    'Detective',
    'Gamer',
    'Ice Cream',
    'Lifeguard',
    'Maid',
    'Mayor',
    'Rockstar',
    'Bodyguard',
    'Brooks Diner',
    'Stables',
    'Military',
    'At-Home Dad',
    'At-Home Mom',
    'Church',
    'Flight Attendant',
    'Pilot',
    'Security',
    'Spy',
    'Writer',
    'Office Worker',
    'Mo\u{2019}s Pizza',
    'Burger Barn',
    'Taxi Driver',
    'Sell Houses',
    'Park Ranger',
    'Military Police',
    'Fitness Trainer',
    'Postal Worker',
    'Dentist',
    'Librarian',
    'Patient',
    'Janitor',
    'Adoption Worker',
    'Tow Truck Worker',
    'Volunteer Worker',
    'Referee',
    'Race Car Driver',
    'Movies',
    'State Trooper',
    'Paranormal Hunter',
    'Farmer',
    'Car Wash',
    'Astronaut',
    'Business Person',
    'Gardener',
    'Starbrooks',
    'Agency',
    'Lawyer',
    'Judge',
    'Fisherman',
    'Photographer',
    'Garbage Collector',
    'Construction',
    'Animal Rescue',
    'Veterinarian',
    'VIP \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
})

while true do
    local u201

    v200, u201 = v198(v199, v200)

    if v200 == nil then
        break
    end

    _SelectJob:AddButton("Select Job - '" .. u201 .. "'", function()
        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('GiveJobUIMenu'):FireServer(u201)
    end)
end

local v202 = {
    {
        'Red',
        Color3.fromRGB(255, 0, 0),
    },
    {
        'Green',
        Color3.fromRGB(0, 255, 0),
    },
    {
        'Blue',
        Color3.fromRGB(0, 0, 255),
    },
    {
        'Yellow',
        Color3.fromRGB(255, 255, 0),
    },
    {
        'Cyan',
        Color3.fromRGB(0, 255, 255),
    },
    {
        'Magenta',
        Color3.fromRGB(255, 0, 255),
    },
    {
        'White',
        Color3.fromRGB(255, 255, 255),
    },
    {
        'Black',
        Color3.fromRGB(0, 0, 0),
    },
    {
        'Gray',
        Color3.fromRGB(128, 128, 128),
    },
    {
        'Orange',
        Color3.fromRGB(255, 128, 0),
    },
    {
        'Pink',
        Color3.fromRGB(255, 105, 180),
    },
    {
        'Purple',
        Color3.fromRGB(128, 0, 128),
    },
    {
        'Lime',
        Color3.fromRGB(191, 255, 0),
    },
    {
        'Sky Blue',
        Color3.fromRGB(135, 206, 235),
    },
    {
        'Brown',
        Color3.fromRGB(139, 69, 19),
    },
}
local v203, v204, v205 = ipairs(v202)

while true do
    local v206, v207 = v203(v204, v205)

    if v206 == nil then
        break
    end

    v205 = v206

    local v208 = v207[1]
    local u209 = v207[2]

    _PickNameColor:AddButton('Color - ' .. v208, function()
        game:GetService('ReplicatedStorage'):WaitForChild('RE'):WaitForChild('1RPNam1eColo1r'):FireServer('PickingRPNameColor', u209)
    end)
    _PickBioColor:AddButton('Bio Color - ' .. v208, function()
        game:GetService('ReplicatedStorage'):WaitForChild('RE'):WaitForChild('1RPNam1eColo1r'):FireServer('PickingRPBioColor', u209)
    end)
end

_CLUDEHUB:AddTabLabel('Other')

local _Script = _CLUDEHUB:AddTab('Script', 'code')
local _Config = _CLUDEHUB:AddTab('Config', 'gear')
local _Graphics = _CLUDEHUB:AddTab('Graphics', 'sun')
local _Scripts = _Script:AddSection('Scripts', 'left')
local _Config2 = _Config:AddSection('Config', 'left')
local _Graphics2 = _Graphics:AddSection('Graphics', 'left')

_Scripts:AddButton('Lua Editor', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/CludeHub/GameScript/refs/heads/main/NEVERLOSE-LUA-EDITOR.lua'))()
end)
_Config2:AddButton('Save Config', function()
    print('button')
end)
_Config2:AddButton('Load Config', function()
    print('button')
end)
_Config2:AddButton('Delete Config', function()
    print('button')
end)
_Graphics2:AddButton('RTX Night', function()
    settings().Rendering.QualityLevel = Enum.QualityLevel.Level21

    local v216, v217, v218 = ipairs(workspace:GetDescendants())

    while true do
        local v219, v220 = v216(v217, v218)

        if v219 == nil then
            break
        end

        v218 = v219

        if v220:IsA('ParticleEmitter') then
            v220.Rate = math.max(v220.Rate, 6)
            v220.LightEmission = 0.6
            v220.LightInfluence = 0.3
        end
    end

    local _CurrentCamera2 = workspace.CurrentCamera
    local u222 = 10
    local u223 = 5
    local _LookVector = _CurrentCamera2.CFrame.LookVector
    local _BlurEffect = Instance.new('BlurEffect', _CurrentCamera2)
    local _RunService3 = game:GetService('RunService')

    workspace.Changed:Connect(function(p227)
        if p227 == 'CurrentCamera' then
            print('Changed')

            local _CurrentCamera3 = workspace.CurrentCamera

            if _BlurEffect and _BlurEffect.Parent then
                _BlurEffect.Parent = _CurrentCamera3
            else
                _BlurEffect = Instance.new('BlurEffect', _CurrentCamera3)
            end
        end
    end)
    _RunService3.Heartbeat:Connect(function()
        if not _BlurEffect or _BlurEffect.Parent == nil then
            _BlurEffect = Instance.new('BlurEffect', _CurrentCamera2)
        end

        local _magnitude = (_CurrentCamera2.CFrame.LookVector - _LookVector).magnitude

        _BlurEffect.Size = math.abs(_magnitude) * u222 * u223 / 2
        _LookVector = _CurrentCamera2.CFrame.LookVector
    end)

    local _Lighting = game:GetService('Lighting')

    _Lighting.ClockTime = 6
    _Lighting.ColorShift_Bottom = Color3.new(0, 0, 0)
    _Lighting.GlobalShadows = true
    _Lighting.EnvironmentSpecularScale = 0.255
    _Lighting.Technology = Enum.Technology.Future
    _Lighting.GeographicLatitude = -15.12
    _Lighting.Ambient = Color3.new(0.007843137718737125, 0.007843137718737125, 0.007843137718737125)
    _Lighting.OutdoorAmbient = Color3.new(0.2, 0.21176470816135406, 0.26274511218070984)
    _Lighting.ExposureCompensation = 0.85
    _Lighting.Brightness = 3.25
    _Lighting.ColorShift_Top = Color3.new(1, 0.9686274528503418, 0.929411768913269)
    _Lighting.EnvironmentDiffuseScale = 0.203
    _Lighting.FogStart = 10000000000
    _Lighting.FogEnd = 10000000000
    _Lighting.FogColor = Color3.new(1, 1, 1)

    local v231, v232, v233 = ipairs({
        'P9TC2',
        'vA5C3',
        'DR9ww',
        '0nurp',
        'R94w0',
        'cr0VR',
        '3ow3N',
        's0Gz6',
        '54hV8',
        'xB5jv',
        'E7FH3',
        'a6tIU',
        '78s6s',
        'q4f1X',
        'L8ely',
        '5Jdzo',
        'L1M60',
        'j2Csd',
        'HY59A',
        'OirQj',
        'ud7wD',
        '65fuz',
        '3x2n3',
        'EJ8Na',
        'hljqE',
        '2OXMt',
        'Nc4J9',
        'OdRmQ',
        'KvHse',
        'ypOq6',
        'Dj55d',
        'Y81g4',
        'MU2UJ',
        'q3H32',
        'lAF00',
    })

    while true do
        local v234

        v233, v234 = v231(v232, v233)

        if v233 == nil then
            break
        end

        local _IntValue = Instance.new('IntValue')

        _IntValue.Name = v234
        _IntValue.Parent = _Lighting
    end

    local function v238(p236)
        local v237 = Instance.new(p236)

        v237.Name = 'M8roY'
        v237.Parent = _Lighting

        return v237
    end

    v238('ColorCorrectionEffect').Brightness = 0.1

    v238('Atmosphere')
    v238('BloomEffect')
    v238('DepthOfFieldEffect')
    v238('Sky')
    v238('SunRaysEffect')

    local _Players4 = game:GetService('Players')
    local _RunService4 = game:GetService('RunService')
    local _UserInputService2 = game:GetService('UserInputService')
    local _LocalPlayer7 = _Players4.LocalPlayer
    local u243 = workspace:WaitForChild(_LocalPlayer7.Name)
    local v244 = u243
    local u245 = u243.WaitForChild(v244, 'Humanoid')
    local _CurrentCamera4 = workspace.CurrentCamera
    local u247 = 0

    local function u251(p248, p249, p250)
        return p248 + (p249 - p248) * p250
    end

    _RunService4.RenderStepped:Connect(function()
        if _CurrentCamera4.CameraType == Enum.CameraType.Custom then
            local _Head = u243:FindFirstChild('Head')

            if _Head then
                if (_CurrentCamera4.CFrame.Position - _Head.Position).Magnitude < 1 then
                    local v253 = tick()

                    if u245.MoveDirection.Magnitude <= 0 then
                        u245.CameraOffset = u245.CameraOffset * 0.75
                    else
                        local v254 = math.cos(v253 * 5) * 0.25
                        local v255 = math.abs(math.sin(v253 * 5)) * 0.25
                        local v256 = Vector3.new(v254, v255, 0)

                        u245.CameraOffset = u245.CameraOffset:Lerp(v256, 0.25)
                    end

                    local v257 = _UserInputService2:GetMouseDelta()

                    u247 = u251(u247, math.clamp(v257.X, -6, 6), 6 * _RunService4.RenderStepped:Wait())
                    _CurrentCamera4.CFrame = _CurrentCamera4.CFrame * CFrame.Angles(0, 0, math.rad(u247))
                else
                    u245.CameraOffset = Vector3.zero
                end
            else
                return
            end
        else
            return
        end
    end)
end)
_Graphics2:AddButton('RTX Day', function()
    settings().Rendering.QualityLevel = Enum.QualityLevel.Level21

    local v258, v259, v260 = ipairs(workspace:GetDescendants())

    while true do
        local v261, v262 = v258(v259, v260)

        if v261 == nil then
            break
        end

        v260 = v261

        if v262:IsA('ParticleEmitter') then
            v262.Rate = math.max(v262.Rate, 6)
            v262.LightEmission = 0.6
            v262.LightInfluence = 0.3
        end
    end

    local _CurrentCamera5 = workspace.CurrentCamera
    local u264 = 10
    local u265 = 5
    local _LookVector2 = _CurrentCamera5.CFrame.LookVector
    local _BlurEffect2 = Instance.new('BlurEffect', _CurrentCamera5)
    local _RunService5 = game:GetService('RunService')

    workspace.Changed:Connect(function(p269)
        if p269 == 'CurrentCamera' then
            local _CurrentCamera6 = workspace.CurrentCamera

            if _BlurEffect2 and _BlurEffect2.Parent then
                _BlurEffect2.Parent = _CurrentCamera6
            else
                _BlurEffect2 = Instance.new('BlurEffect', _CurrentCamera6)
            end
        end
    end)
    _RunService5.Heartbeat:Connect(function()
        if not _BlurEffect2 or _BlurEffect2.Parent == nil then
            _BlurEffect2 = Instance.new('BlurEffect', _CurrentCamera5)
        end

        local _magnitude2 = (_CurrentCamera5.CFrame.LookVector - _LookVector2).magnitude

        _BlurEffect2.Size = math.abs(_magnitude2) * u264 * u265 / 2
        _LookVector2 = _CurrentCamera5.CFrame.LookVector
    end)

    local _Lighting2 = game:GetService('Lighting')

    _Lighting2.ClockTime = 12
    _Lighting2.ColorShift_Bottom = Color3.new(0, 0, 0)
    _Lighting2.GlobalShadows = true
    _Lighting2.EnvironmentSpecularScale = 0.255
    _Lighting2.Technology = Enum.Technology.Future
    _Lighting2.GeographicLatitude = -15.12
    _Lighting2.Ambient = Color3.new(0.007843137718737125, 0.007843137718737125, 0.007843137718737125)
    _Lighting2.OutdoorAmbient = Color3.new(0.2, 0.21176470816135406, 0.26274511218070984)
    _Lighting2.ExposureCompensation = 0.85
    _Lighting2.Brightness = 3.25
    _Lighting2.ColorShift_Top = Color3.new(1, 0.9686274528503418, 0.929411768913269)
    _Lighting2.EnvironmentDiffuseScale = 0.203
    _Lighting2.FogStart = 10000000000
    _Lighting2.FogEnd = 10000000000
    _Lighting2.FogColor = Color3.new(1, 1, 1)

    local v273, v274, v275 = ipairs({
        'P9TC2',
        'vA5C3',
        'DR9ww',
        '0nurp',
        'R94w0',
        'cr0VR',
        '3ow3N',
        's0Gz6',
        '54hV8',
        'xB5jv',
        'E7FH3',
        'a6tIU',
        '78s6s',
        'q4f1X',
        'L8ely',
        '5Jdzo',
        'L1M60',
        'j2Csd',
        'HY59A',
        'OirQj',
        'ud7wD',
        '65fuz',
        '3x2n3',
        'EJ8Na',
        'hljqE',
        '2OXMt',
        'Nc4J9',
        'OdRmQ',
        'KvHse',
        'ypOq6',
        'Dj55d',
        'Y81g4',
        'MU2UJ',
        'q3H32',
        'lAF00',
    })

    while true do
        local v276

        v275, v276 = v273(v274, v275)

        if v275 == nil then
            break
        end

        local _IntValue2 = Instance.new('IntValue')

        _IntValue2.Name = v276
        _IntValue2.Parent = _Lighting2
    end

    local function v280(p278)
        local v279 = Instance.new(p278)

        v279.Name = 'M8roY'
        v279.Parent = _Lighting2

        return v279
    end

    v280('ColorCorrectionEffect').Brightness = 0.1

    v280('Atmosphere')
    v280('BloomEffect')
    v280('DepthOfFieldEffect')
    v280('Sky')
    v280('SunRaysEffect')

    local _Players5 = game:GetService('Players')
    local _RunService6 = game:GetService('RunService')
    local _UserInputService3 = game:GetService('UserInputService')
    local _LocalPlayer8 = _Players5.LocalPlayer
    local u285 = workspace:WaitForChild(_LocalPlayer8.Name)
    local v286 = u285
    local u287 = u285.WaitForChild(v286, 'Humanoid')
    local _CurrentCamera7 = workspace.CurrentCamera
    local u289 = 0

    local function u293(p290, p291, p292)
        return p290 + (p291 - p290) * p292
    end

    _RunService6.RenderStepped:Connect(function()
        if _CurrentCamera7.CameraType == Enum.CameraType.Custom then
            local _Head2 = u285:FindFirstChild('Head')

            if _Head2 then
                if (_CurrentCamera7.CFrame.Position - _Head2.Position).Magnitude < 1 then
                    local v295 = tick()

                    if u287.MoveDirection.Magnitude <= 0 then
                        u287.CameraOffset = u287.CameraOffset * 0.75
                    else
                        local v296 = math.cos(v295 * 5) * 0.25
                        local v297 = math.abs(math.sin(v295 * 5)) * 0.25
                        local v298 = Vector3.new(v296, v297, 0)

                        u287.CameraOffset = u287.CameraOffset:Lerp(v298, 0.25)
                    end

                    local v299 = _UserInputService3:GetMouseDelta()

                    u289 = u293(u289, math.clamp(v299.X, -6, 6), 6 * _RunService6.RenderStepped:Wait())
                    _CurrentCamera7.CFrame = _CurrentCamera7.CFrame * CFrame.Angles(0, 0, math.rad(u289))
                else
                    u287.CameraOffset = Vector3.zero
                end
            else
                return
            end
        else
            return
        end
    end)
end)
