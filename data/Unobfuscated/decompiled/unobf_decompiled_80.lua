
local v1 = 'https://raw.githubusercontent.com/mstudio45/LinoriaLib/main/'
local u2 = loadstring(game:HttpGet(v1 .. 'Library.lua'))()
local v3 = loadstring(game:HttpGet(v1 .. 'addons/ThemeManager.lua'))()
local v4 = loadstring(game:HttpGet(v1 .. 'addons/SaveManager.lua'))()
local _Options = u2.Options
local _Toggles = u2.Toggles
local _RunService = game:GetService('RunService')
local _LocalPlayer = game.Players.LocalPlayer
local v9 = u2:CreateWindow({
    Title = 'Dinamic V2 | Arsenal | https://dinamic.semp.cloud',
    Center = true,
    AutoShow = true,
    TabPadding = 8,
    MenuFadeTime = 0.2,
})
local v10 = {
    Combat = v9:AddTab('Combat'),
    Blatant = v9:AddTab('Blatant'),
    Visuals = v9:AddTab('Visuals'),
    Misc = v9:AddTab('Misc'),
    Settings = v9:AddTab('Settings'),
    Info = v9:AddTab('Info'),
}
local u11 = Color3.fromHSV(tick() % 5 / 5, 1, 1)

spawn(function()
    while wait() do
        u11 = Color3.fromHSV(tick() % 5 / 5, 1, 1)
    end
end)

local _PlayerGui = game:GetService('Players').LocalPlayer:FindFirstChildOfClass('PlayerGui')
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = _PlayerGui

local function v20(p14, p15, p16, p17)
    local _Frame = Instance.new('Frame')

    _Frame.Size = p16
    _Frame.Position = p15
    _Frame.BackgroundTransparency = 1
    _Frame.Parent = _ScreenGui
    _Frame.BorderSizePixel = p17
    _Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Parent = _Frame
    _TextLabel.Text = p14
    _TextLabel.Size = UDim2.new(1, 0, 1, 0)
    _TextLabel.Position = UDim2.new(0, 0, 0, 0)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.TextScaled = true
    _TextLabel.Font = Enum.Font.SourceSansBold
    _TextLabel.TextColor3 = Color3.fromHSV(tick() % 5 / 5, 1, 1)
    _TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel.TextStrokeTransparency = 0

    return _Frame, _TextLabel
end

local _, u21 = v20('Dinamic Arsenal V2.0', UDim2.new(1, -210, 1, -100), UDim2.new(0, 200, 0, 50), 2)
local _, u22 = v20('Get Dinamic from https://dinamic.semp.cloud/', UDim2.new(1, -310, 1, -60), UDim2.new(0, 300, 0, 30), 2)

spawn(function()
    while wait() do
        local v23 = Color3.fromHSV(tick() % 5 / 5, 1, 1)

        u21.TextColor3 = v23
        u22.TextColor3 = v23
    end
end)

local _Players = game:GetService('Players')
local _RunService2 = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _Workspace = game:GetService('Workspace')

game:GetService('ReplicatedStorage')

local _LocalPlayer2 = _Players.LocalPlayer
local v29 = _LocalPlayer2
local u30 = _LocalPlayer2.GetMouse(v29)
local u31 = nil
local u32 = nil
local u33 = 50
local u34 = false
local u35 = false
local u36 = false
local u37 = false

local function u42()
    local v38, v39, v40 = pairs(game:GetChildren())

    while true do
        local v41

        v40, v41 = v38(v39, v40)

        if v40 == nil then
            break
        end
        if v41.ClassName == 'Players' then
            return v41.Name
        end
    end
end
local function u50(p43, p44, p45)
    local _Position = _Workspace.CurrentCamera.CFrame.Position
    local v47 = p44 - _Position
    local v48 = RaycastParams.new()

    v48.FilterType = Enum.RaycastFilterType.Exclude
    v48.FilterDescendantsInstances = {p45}

    local v49 = _Workspace:Raycast(_Position, v47, v48)

    return not v49 and true or _Players:GetPlayerFromCharacter((v49.Instance:FindFirstAncestorOfClass('Model'))) == p43
end

local u51 = nil
local u52 = 1.5

local function u57(p53)
    local v54, v55 = _Workspace.CurrentCamera:WorldToViewportPoint(p53)
    local v56 = Vector2.new(_Workspace.CurrentCamera.ViewportSize.X / 2, _Workspace.CurrentCamera.ViewportSize.Y / 2)

    return (Vector2.new(v54.X, v54.Y) - v56).Magnitude, v55
end
local function u73()
    local _LocalPlayer3 = _Players.LocalPlayer

    if not (_LocalPlayer3 and _LocalPlayer3.Character and _LocalPlayer3.Character:FindFirstChild('Head')) then
        return nil
    end

    local _ = _Workspace.CurrentCamera
    local v59 = nil
    local _huge = math.huge
    local v61

    if u51 and u51.Character and u51.Character:FindFirstChild('Head') then
        local _Position2 = u51.Character.Head.Position
        local v63

        v61, v63 = u57(_Position2)

        local v64 = not u37 and true or u50(u51, _Position2, _LocalPlayer3.Character)

        if v63 and (v61 <= u33 * u52 and v64) then
            v59 = u51
        else
            v61 = _huge
        end
    else
        v61 = _huge
    end

    local v65 = _Players
    local v66, v67, v68 = pairs(v65:GetPlayers())

    while true do
        local v69

        v68, v69 = v66(v67, v68)

        if v68 == nil then
            break
        end
        if v69 ~= _LocalPlayer3 and (v69.Team ~= _LocalPlayer3.Team and v69.Character) and v69.Character:FindFirstChild('Head') then
            local _Position3 = v69.Character.Head.Position
            local v71, v72 = u57(_Position3)

            if v72 and v71 <= u33 and (not u37 or u50(v69, _Position3, _LocalPlayer3.Character)) then
                if v71 < v61 then
                    v59 = v69
                    v61 = v71
                end
            end
        end
    end

    u51 = v59

    return v59
end

v10.Combat:AddLeftGroupbox('SilentAim'):AddToggle('SilentAim', {
    Text = 'Silent Aim',
    Default = false,
    Tooltip = 'Automatically aims at enemies',
    Callback = function(p74)
        if p74 then
            local u75 = u42()
            local _LocalPlayer4 = game[u75].LocalPlayer

            if u31 then
                u31:Disconnect()
            end

            u31 = _RunService2.RenderStepped:Connect(function()
                local v77, v78, v79 = pairs(game[u75]:GetPlayers())

                while true do
                    local v80

                    v79, v80 = v77(v78, v79)

                    if v79 == nil then
                        break
                    end
                    if v80.Name ~= _LocalPlayer4.Name and v80.Character then
                        local v81, v82, v83 = pairs({
                            v80.Character:FindFirstChild('RightUpperLeg'),
                            v80.Character:FindFirstChild('LeftUpperLeg'),
                            v80.Character:FindFirstChild('HeadHB'),
                            v80.Character:FindFirstChild('HumanoidRootPart'),
                        })

                        while true do
                            local v84

                            v83, v84 = v81(v82, v83)

                            if v83 == nil then
                                break
                            end
                            if v84 then
                                v84.CanCollide = false
                                v84.Transparency = 1
                                v84.Size = Vector3.new(20, 20, 20)
                            end
                        end
                    end
                end
            end)
        else
            if u31 then
                u31:Disconnect()
            end

            local v85 = u42()
            local v86, v87, v88 = pairs(game[v85]:GetPlayers())

            while true do
                local v89

                v88, v89 = v86(v87, v88)

                if v88 == nil then
                    break
                end
                if v89.Character then
                    local v90, v91, v92 = pairs({
                        v89.Character:FindFirstChild('RightUpperLeg'),
                        v89.Character:FindFirstChild('LeftUpperLeg'),
                        v89.Character:FindFirstChild('HeadHB'),
                        v89.Character:FindFirstChild('HumanoidRootPart'),
                    })

                    while true do
                        local v93

                        v92, v93 = v90(v91, v92)

                        if v92 == nil then
                            break
                        end
                        if v93 then
                            v93.CanCollide = false
                            v93.Transparency = 1
                            v93.Size = Vector3.new(2, 2, 2)
                        end
                    end
                end
            end
        end
    end,
})

local _Aimbot = v10.Combat:AddLeftGroupbox('Aimbot')

_Aimbot:AddToggle('Aimbot', {
    Text = 'Aimbot',
    Default = false,
    Callback = function(p95)
        u34 = p95
    end,
})
_Aimbot:AddToggle('RightClickAimbot', {
    Text = 'MB2 To Aimbot',
    Default = false,
    Callback = function(p96)
        u35 = p96
    end,
})
_Aimbot:AddToggle('WallCheck', {
    Text = 'Wall Check',
    Default = false,
    Callback = function(p97)
        u37 = p97
    end,
})
_RunService2.RenderStepped:Connect(function()
    if u34 then
        if not u35 and true or _UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
            local v98 = u73()

            if v98 and v98.Character and v98.Character:FindFirstChild('Head') then
                _Workspace.CurrentCamera.CFrame = CFrame.new(_Workspace.CurrentCamera.CFrame.Position, v98.Character.Head.Position)
            end
        end
    end
end)
v10.Combat:AddRightGroupbox('Wallbang'):AddToggle('WallBang', {
    Text = 'WallBang',
    Default = false,
    Callback = function()
        print('patched as of 04/06/25')
    end,
})
v10.Combat:AddLeftGroupbox('Trigger Bot'):AddToggle('Triggerbot', {
    Text = 'Triggerbot',
    Default = false,
    Callback = function(p99)
        if p99 then
            u32 = _RunService2.RenderStepped:Connect(function()
                local _Target = u30.Target

                if _Target and _Target.Parent:FindFirstChild('Humanoid') then
                    local v101 = _Players:GetPlayerFromCharacter(_Target.Parent)

                    if v101 and (v101 ~= _LocalPlayer2 and v101.Team ~= _LocalPlayer2.Team) then
                        mouse1press()
                        wait()
                        mouse1release()
                    end
                end
            end)
        elseif u32 then
            u32:Disconnect()

            u32 = nil
        end
    end,
})

local _KillAll = v10.Combat:AddRightGroupbox('Kill All')
local _Players2 = game:GetService('Players')
local _RunService3 = game:GetService('RunService')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _Workspace2 = game:GetService('Workspace')
local _LocalPlayer5 = _Players2.LocalPlayer
local _CurrentCamera = _Workspace2.CurrentCamera
local u109 = false
local u110 = nil

_KillAll:AddToggle('KillAll', {
    Text = 'Enable',
    Default = false,
    Callback = function(p111)
        u109 = p111

        if p111 then
            u110 = task.spawn(function()
                while u109 do
                    local v112 = _Players2
                    local v113, v114, v115 = ipairs(v112:GetPlayers())

                    while true do
                        local v116

                        v115, v116 = v113(v114, v115)

                        if v115 == nil or not u109 then
                            break
                        end
                        if v116 ~= _LocalPlayer5 and v116.Team ~= _LocalPlayer5.Team then
                            local _Character = v116.Character
                            local _Character2 = _LocalPlayer5.Character

                            if _Character and (_Character:FindFirstChild('HumanoidRootPart') and (_Character:FindFirstChild('Head') and (_Character2 and _Character2:FindFirstChild('HumanoidRootPart')))) then
                                local v119 = tick()

                                while tick() - v119 < 1 and u109 do
                                    local _HumanoidRootPart = _Character.HumanoidRootPart
                                    local _Head = _Character.Head
                                    local v122 = _HumanoidRootPart.Position - _HumanoidRootPart.CFrame.LookVector * 3
                                    local v123 = CFrame.new(v122, _Head.Position)

                                    _Character2.HumanoidRootPart.CFrame = v123
                                    _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, _Head.Position)

                                    task.wait()
                                end

                                local _Tool = _Character2:FindFirstChildOfClass('Tool')
                                local _FireEvent = _ReplicatedStorage:FindFirstChild('FireEvent')

                                if _Tool and _FireEvent then
                                    _FireEvent:FireServer()
                                elseif _Tool then
                                    _Tool:Activate()
                                end
                            end
                        end
                    end

                    task.wait()
                end
            end)
        elseif u110 then
            task.cancel(u110)

            u110 = nil
        end
    end,
})

local _Fov = v10.Combat:AddLeftGroupbox('Fov')

_Fov:AddToggle('ShowFov', {
    Text = 'Show Fov',
    Default = false,
    Callback = function(p127)
        u36 = p127

        local _Circle = Drawing.new('Circle')

        _Circle.Thickness = 2
        _Circle.NumSides = 64
        _Circle.Filled = false
        _Circle.Visible = true

        local _ViewportSize = _Workspace2.CurrentCamera.ViewportSize
        local u130 = Vector2.new(_ViewportSize.X / 2, _ViewportSize.Y / 2)
        local u131 = nil

        u131 = _RunService3.RenderStepped:Connect(function()
            if u36 then
                _Circle.Position = u130
                _Circle.Color = Color3.fromHSV(tick() % 5 / 5, 1, 1)
                _Circle.Radius = u33
            else
                u131:Disconnect()
                _Circle:Remove()
            end
        end)
    end,
})
_Fov:AddSlider('FovSize', {
    Text = 'Fov Size',
    Default = 50,
    Min = 10,
    Max = 500,
    Rounding = 0,
    Callback = function(p132)
        u33 = p132
    end,
})

local _AntiAim = v10.Blatant:AddRightGroupbox('Anti Aim')

_AntiAim:AddToggle('AntiAim', {
    Text = 'Anti Aim',
    Default = false,
    Callback = function(p134)
        local _Character3 = game.Players.LocalPlayer.Character

        if _Character3 then
            _Character3 = _Character3:FindFirstChild('HumanoidRootPart')
        end

        local v136 = nil

        if p134 then
            game:GetService('Players').LocalPlayer.PlayerGui.GUI.Client.Variables.thirdperson.Value = true

            if _Character3 then
                local _BodyAngularVelocity = Instance.new('BodyAngularVelocity')

                _BodyAngularVelocity.Name = 'AntiAimSpin'
                _BodyAngularVelocity.AngularVelocity = Vector3.new(0, 1000, 0)
                _BodyAngularVelocity.MaxTorque = Vector3.new(0, math.huge, 0)
                _BodyAngularVelocity.P = 500000
                _BodyAngularVelocity.Parent = _Character3

                local _BodyGyro = Instance.new('BodyGyro')

                _BodyGyro.Name = 'AntiAimGyro'
                _BodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
                _BodyGyro.CFrame = _Character3.CFrame
                _BodyGyro.P = 3000
                _BodyGyro.Parent = _Character3
            end
        else
            game:GetService('Players').LocalPlayer.PlayerGui.GUI.Client.Variables.thirdperson.Value = false

            if _Character3 then
                local _AntiAimSpin = _Character3:FindFirstChild('AntiAimSpin')

                if _AntiAimSpin then
                    _AntiAimSpin:Destroy()
                end
                if v136 then
                    v136:Destroy()
                end
            end
        end
    end,
})
_AntiAim:AddSlider('AntiAimSpeed', {
    Text = 'Anti Aim Speed',
    Default = 30,
    Min = 0,
    Max = 100,
    Rounding = 0,
    Callback = function(p140)
        spinSpeed = p140

        local _Character4 = game.Players.LocalPlayer.Character

        if _Character4 then
            _Character4 = _Character4:FindFirstChild('HumanoidRootPart')
        end

        local v142 = _Character4 and _Character4:FindFirstChild('AntiAimSpin')

        if v142 then
            v142.AngularVelocity = Vector3.new(0, spinSpeed, 0)
        end
    end,
})

local u143 = 50
local u144 = false
local u145 = nil
local _JumpPower = v10.Blatant:AddLeftGroupbox('Jump Power')

_JumpPower:AddToggle('JumpPower', {
    Text = 'JumpPower',
    Default = false,
    Callback = function(p147)
        u144 = p147

        if u145 then
            u145:Disconnect()

            u145 = nil
        end
        if p147 then
            u145 = _RunService.RenderStepped:Connect(function()
                local _Character5 = _LocalPlayer.Character

                if _Character5 then
                    local _Humanoid = _Character5:FindFirstChildOfClass('Humanoid')

                    if _Humanoid then
                        _Humanoid.UseJumpPower = true
                        _Humanoid.JumpPower = u143
                    end
                end
            end)
        else
            local _Character6 = _LocalPlayer.Character
            local v151 = _Character6 and _Character6:FindFirstChildOfClass('Humanoid')

            if v151 then
                v151.JumpPower = 21
                v151.UseJumpPower = true
            end
        end
    end,
})
_JumpPower:AddSlider('JumpPowerValue', {
    Text = 'JumpPower Value',
    Default = 50,
    Min = 1,
    Max = 200,
    Rounding = 0,
    Callback = function(p152)
        u143 = p152
    end,
})

local u153 = false
local u154 = 1.2

spawn(function()
    while true do
        if u153 then
            local _Character7 = _LocalPlayer.Character

            if _Character7 and _Character7:FindFirstChildOfClass('Humanoid') then
                local _Humanoid2 = _Character7:FindFirstChildOfClass('Humanoid')

                if _Humanoid2.FloorMaterial ~= Enum.Material.Air then
                    _Humanoid2:ChangeState(Enum.HumanoidStateType.Jumping)
                    wait(u154 or 1.2)
                end
            end
        end

        _RunService.RenderStepped:Wait()
    end
end)

local u157 = false

game:GetService('RunService')

local _ = game.Players.LocalPlayer
local _UserInputService2 = game:GetService('UserInputService')
local _RunService4 = game:GetService('RunService')
local _LocalPlayer6 = game.Players.LocalPlayer
local u161 = false
local u162 = 0.2
local u163 = 0.4
local u164 = false

_UserInputService2.InputBegan:Connect(function(p165, p166)
    if not p166 and p165.KeyCode == Enum.KeyCode.Space then
        u164 = true
    end
end)
_UserInputService2.InputEnded:Connect(function(p167)
    if p167.KeyCode == Enum.KeyCode.Space then
        u164 = false
    end
end)
_RunService4.Heartbeat:Connect(function()
    if u161 then
        local _Character8 = _LocalPlayer6.Character

        if _Character8 then
            local _Humanoid3 = _Character8:FindFirstChildOfClass('Humanoid')
            local _HumanoidRootPart2 = _Character8:FindFirstChild('HumanoidRootPart')

            if _Humanoid3 and _HumanoidRootPart2 then
                if u164 and _Humanoid3.FloorMaterial ~= Enum.Material.Air then
                    _Humanoid3:ChangeState(Enum.HumanoidStateType.Jumping)

                    _HumanoidRootPart2.Velocity = Vector3.new(_HumanoidRootPart2.Velocity.X, u163 * 50, _HumanoidRootPart2.Velocity.Z)
                end
                if _Humanoid3.FloorMaterial == Enum.Material.Air and _Humanoid3.MoveDirection.Magnitude > 0 then
                    local _Unit = _Humanoid3.MoveDirection.Unit

                    _HumanoidRootPart2.Velocity = Vector3.new(_Unit.X * 50 * u162, _HumanoidRootPart2.Velocity.Y, _Unit.Z * 50 * u162)
                end
            end
        else
            return
        end
    else
        return
    end
end)

local _BunnyHop = v10.Blatant:AddLeftGroupbox('Bunny Hop')

_BunnyHop:AddToggle('BunnyHop', {
    Text = 'Bunny Hop',
    Default = false,
    Tooltip = 'Speed-boosted bunny hopping',
}):OnChanged(function(p173)
    u161 = p173
end)
_BunnyHop:AddSlider('BunnyHopSpeed', {
    Text = 'BunnyHop Speed',
    Min = 0,
    Max = 3,
    Default = u162,
    Rounding = 1,
    Compact = false,
}):OnChanged(function(p174)
    u162 = p174
end)
v10.Blatant:AddLeftGroupbox('Auto Jump'):AddToggle('AutoJump', {
    Text = 'AutoJump',
    Default = false,
    Callback = function(p175)
        u157 = p175

        spawn(function()
            while u157 do
                local _Character9 = _LocalPlayer6.Character

                if _Character9 then
                    _Character9 = _Character9:FindFirstChildOfClass('Humanoid')
                end
                if _Character9 and _Character9.FloorMaterial ~= Enum.Material.Air then
                    _Character9:ChangeState(Enum.HumanoidStateType.Jumping)
                end

                _RunService4.RenderStepped:Wait()
            end
        end)
    end,
})
v10.Blatant:AddRightGroupbox('No Clip'):AddToggle('NoClip', {
    Text = 'No Clip',
    Default = false,
    Callback = function(p177)
        local _Character10 = game.Players.LocalPlayer.Character

        if _Character10 and _Character10:FindFirstChild('Humanoid') then
            local _Humanoid4 = _Character10.Humanoid

            if p177 then
                _Humanoid4.PlatformStand = true

                local v180, v181, v182 = pairs(_Character10:GetChildren())

                while true do
                    local v183

                    v182, v183 = v180(v181, v182)

                    if v182 == nil then
                        break
                    end
                    if v183:IsA('BasePart') then
                        v183.CanCollide = false
                    end
                end
            else
                _Humanoid4.PlatformStand = false

                local v184, v185, v186 = pairs(_Character10:GetChildren())

                while true do
                    local v187

                    v186, v187 = v184(v185, v186)

                    if v186 == nil then
                        break
                    end
                    if v187:IsA('BasePart') then
                        v187.CanCollide = true
                    end
                end
            end
        end
    end,
})

local u188 = {
    Recoil = {},
    FireRate = {},
    ReloadTime = {},
    EReloadTime = {},
    Spread = {},
    Auto = {},
    GunColor = {},
}
local _GunMods = v10.Blatant:AddLeftGroupbox('Gun Mods')

_GunMods:AddToggle('AntiRecoil', {
    Text = 'Anti Recoil',
    Default = false,
    Tooltip = 'Removes recoil by setting recoil values to 0.',
    Callback = function(p190)
        local v191, v192, v193 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())

        while true do
            local v194

            v193, v194 = v191(v192, v193)

            if v193 == nil then
                break
            end
            if v194:IsA('NumberValue') and (v194.Name == 'Recoil' or v194.Name == 'RecoilControl') then
                if p190 then
                    u188.Recoil[v194] = u188.Recoil[v194] or v194.Value
                    v194.Value = 0
                else
                    v194.Value = u188.Recoil[v194] or 1
                end
            end
        end
    end,
})
_GunMods:AddToggle('RapidFire', {
    Text = 'Rapid Fire',
    Default = false,
    Tooltip = 'Fires bullets rapidly.',
    Callback = function(p195)
        local v196, v197, v198 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())

        while true do
            local v199

            v198, v199 = v196(v197, v198)

            if v198 == nil then
                break
            end
            if v199:IsA('NumberValue') and (v199.Name == 'FireRate' or v199.Name == 'BFireRate') then
                if p195 then
                    u188.FireRate[v199] = u188.FireRate[v199] or v199.Value
                    v199.Value = 0.02
                else
                    v199.Value = u188.FireRate[v199] or 0.8
                end
            end
        end
    end,
})
_GunMods:AddToggle('InstantReload', {
    Text = 'Instant Reload',
    Default = false,
    Tooltip = 'Reloads instantly.',
    Callback = function(p200)
        local v201, v202, v203 = pairs(game.ReplicatedStorage.Weapons:GetChildren())

        while true do
            local v204

            v203, v204 = v201(v202, v203)

            if v203 == nil then
                break
            end

            local _ReloadTime = v204:FindFirstChild('ReloadTime')
            local _EReloadTime = v204:FindFirstChild('EReloadTime')

            if _ReloadTime and _ReloadTime:IsA('NumberValue') then
                u188.ReloadTime[_ReloadTime] = u188.ReloadTime[_ReloadTime] or _ReloadTime.Value
                _ReloadTime.Value = p200 and 0.01 or (u188.ReloadTime[_ReloadTime] or 0.8)
            end
            if _EReloadTime and _EReloadTime:IsA('NumberValue') then
                u188.EReloadTime[_EReloadTime] = u188.EReloadTime[_EReloadTime] or _EReloadTime.Value
                _EReloadTime.Value = p200 and 0.01 or (u188.EReloadTime[_EReloadTime] or 0.8)
            end
        end
    end,
})
_GunMods:AddToggle('AntiSpread', {
    Text = 'Anti Spread',
    Default = false,
    Tooltip = 'Removes bullet spread.',
    Callback = function(p207)
        local v208, v209, v210 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())

        while true do
            local v211

            v210, v211 = v208(v209, v210)

            if v210 == nil then
                break
            end
            if v211:IsA('NumberValue') and (v211.Name == 'Spread' or (v211.Name == 'MaxSpread' or v211.Name == 'SpreadControl')) then
                u188.Spread[v211] = u188.Spread[v211] or v211.Value
                v211.Value = p207 and 0 or (u188.Spread[v211] or 1)
            end
        end
    end,
})
_GunMods:AddToggle('AlwaysAuto', {
    Text = 'Always Auto',
    Default = false,
    Tooltip = 'Makes all guns fully automatic.',
    Callback = function(p212)
        local v213, v214, v215 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())

        while true do
            local v216

            v215, v216 = v213(v214, v215)

            if v215 == nil then
                break
            end
            if v216:IsA('BoolValue') and v216.Name:lower():find('auto') then
                if p212 then
                    u188.Auto[v216] = v216.Value
                    v216.Value = true
                elseif u188.Auto[v216] ~= nil then
                    v216.Value = u188.Auto[v216]
                end
            end
        end
    end,
})

local u217 = false

_GunMods:AddToggle('InfiniteAmmo', {
    Text = 'Inf Ammo',
    Default = false,
    Callback = function(p218)
        u217 = p218

        if p218 then
            task.spawn(function()
                while u217 do
                    task.wait(0.01)

                    local _PlayerGui2 = _LocalPlayer5:FindFirstChild('PlayerGui')

                    if _PlayerGui2 then
                        local v220 = _PlayerGui2:FindFirstChild('GUI') and _PlayerGui2.GUI:FindFirstChild('Client')

                        if v220 then
                            v220 = _PlayerGui2.GUI.Client:FindFirstChild('Variables')
                        end
                        if v220 and (v220:FindFirstChild('ammocount') and v220:FindFirstChild('ammocount2')) then
                            if not u188.Ammo1 then
                                u188.Ammo1 = v220.ammocount.Value
                                u188.Ammo2 = v220.ammocount2.Value
                            end

                            v220.ammocount.Value = 30
                            v220.ammocount2.Value = 60
                        end
                    end
                end
            end)
        else
            local _PlayerGui3 = _LocalPlayer5:FindFirstChild('PlayerGui')

            if _PlayerGui3 then
                local v222 = _PlayerGui3:FindFirstChild('GUI') and _PlayerGui3.GUI:FindFirstChild('Client')

                if v222 then
                    v222 = _PlayerGui3.GUI.Client:FindFirstChild('Variables')
                end
                if v222 and (u188.Ammo1 and u188.Ammo2) then
                    v222.ammocount.Value = u188.Ammo1
                    v222.ammocount2.Value = u188.Ammo2
                end
            end

            u188.Ammo1 = nil
            u188.Ammo2 = nil
        end
    end,
})

local u223 = {
    Enabled = false,
    Connection = nil,
}

local function u229()
    if u223.Enabled then
        local _Arms = game.Workspace.Camera:FindFirstChild('Arms')

        if _Arms then
            local v225, v226, v227 = pairs(_Arms:GetDescendants())

            while true do
                local v228

                v227, v228 = v225(v226, v227)

                if v227 == nil then
                    break
                end
                if v228:IsA('BasePart') or v228:IsA('MeshPart') then
                    if not u188.GunColor[v228] then
                        u188.GunColor[v228] = v228.Color
                    end

                    v228.Color = Color3.fromHSV(tick() % 5 / 5, 1, 1)
                end
            end
        end
    else
        return
    end
end

_GunMods:AddToggle('RainbowGun', {
    Text = 'Rainbow Gun',
    Default = false,
    Callback = function(p230)
        u223.Enabled = p230

        if p230 then
            u223.Connection = game:GetService('RunService').RenderStepped:Connect(u229)
        else
            if u223.Connection then
                u223.Connection:Disconnect()

                u223.Connection = nil
            end

            local _Arms2 = game.Workspace.Camera:FindFirstChild('Arms')

            if _Arms2 then
                local v232, v233, v234 = pairs(_Arms2:GetDescendants())

                while true do
                    local v235

                    v234, v235 = v232(v233, v234)

                    if v234 == nil then
                        break
                    end
                    if (v235:IsA('BasePart') or v235:IsA('MeshPart')) and u188.GunColor[v235] then
                        v235.Color = u188.GunColor[v235]
                    end
                end
            end
        end
    end,
})

local u236 = {
    Enabled = false,
    Connection = nil,
}

_GunMods:AddToggle('TransparentGun', {
    Text = 'Transparent Gun',
    Default = false,
    Callback = function(p237)
        u236.Enabled = p237

        if p237 then
            u236.Connection = game:GetService('RunService').RenderStepped:Connect(function()
                local _Arms3 = game.Workspace.Camera:FindFirstChild('Arms')

                if _Arms3 then
                    local v239, v240, v241 = pairs(_Arms3:GetDescendants())

                    while true do
                        local v242

                        v241, v242 = v239(v240, v241)

                        if v241 == nil then
                            break
                        end
                        if v242:IsA('BasePart') or v242:IsA('MeshPart') then
                            v242.Transparency = 0.8

                            local _SurfaceAppearance = v242:FindFirstChildOfClass('SurfaceAppearance')

                            if _SurfaceAppearance then
                                _SurfaceAppearance:Destroy()
                            end
                        end
                    end
                end
            end)
        else
            if u236.Connection then
                u236.Connection:Disconnect()

                u236.Connection = nil
            end

            local _Arms4 = game.Workspace.Camera:FindFirstChild('Arms')

            if _Arms4 then
                local v245, v246, v247 = pairs(_Arms4:GetDescendants())

                while true do
                    local v248

                    v247, v248 = v245(v246, v247)

                    if v247 == nil then
                        break
                    end
                    if v248:IsA('BasePart') or v248:IsA('MeshPart') then
                        v248.Transparency = 0
                    end
                end
            end
        end
    end,
})

local _Fly = v10.Blatant:AddRightGroupbox('Fly')
local u250 = {
    fly = false,
    flyspeed = 50,
}
local u251 = nil
local u252 = nil
local u253 = nil
local u254 = nil
local u255 = nil
local u256 = nil
local _LocalPlayer7 = game.Players.LocalPlayer
local u258 = {
    W = false,
    S = false,
    A = false,
    D = false,
    Moving = false,
}

local function u269()
    if _LocalPlayer7.Character and (_LocalPlayer7.Character.Head and not u256) then
        u251 = _LocalPlayer7.Character
        u252 = u251.Humanoid
        u252.PlatformStand = true
        u255 = workspace:WaitForChild('Camera')
        u253 = Instance.new('BodyVelocity')
        u254 = Instance.new('BodyAngularVelocity')

        local v259 = u253
        local v260 = u253
        local v261 = u253
        local v262 = Vector3.new(0, 0, 0)
        local v263 = Vector3.new(10000, 10000, 10000)

        v261.P = 1000
        v260.MaxForce = v263
        v259.Velocity = v262

        local v264 = u254
        local v265 = u254
        local v266 = u254
        local v267 = Vector3.new(0, 0, 0)
        local v268 = Vector3.new(10000, 10000, 10000)

        v266.P = 1000
        v265.MaxTorque = v268
        v264.AngularVelocity = v267
        u253.Parent = u251.Head
        u254.Parent = u251.Head
        u256 = true

        u252.Died:connect(function()
            u256 = false
        end)
    end
end
local function u270()
    if _LocalPlayer7.Character and u256 then
        u252.PlatformStand = false

        u253:Destroy()
        u254:Destroy()

        u256 = false
    end
end

game:GetService('UserInputService').InputBegan:connect(function(p271, p272)
    if not p272 then
        local v273, v274, v275 = pairs(u258)

        while true do
            local v276

            v275, v276 = v273(v274, v275)

            if v275 == nil then
                break
            end
            if v275 ~= 'Moving' and p271.KeyCode == Enum.KeyCode[v275] then
                u258[v275] = true
                u258.Moving = true
            end
        end
    end
end)
game:GetService('UserInputService').InputEnded:connect(function(p277, p278)
    if not p278 then
        local v279, v280, v281 = pairs(u258)
        local v282 = false

        while true do
            local v283

            v281, v283 = v279(v280, v281)

            if v281 == nil then
                break
            end
            if v281 ~= 'Moving' then
                if p277.KeyCode == Enum.KeyCode[v281] then
                    u258[v281] = false
                end
                if u258[v281] then
                    v282 = true
                end
            end
        end

        u258.Moving = v282
    end
end)

local function u285(p284)
    return p284 * (u250.flyspeed / p284.Magnitude)
end

game:GetService('RunService').Heartbeat:connect(function(p286)
    if u256 and (u251 and u251.PrimaryPart) then
        local _Position4 = u251.PrimaryPart.Position
        local _CFrame = u255.CFrame
        local v289, v290, v291 = _CFrame:toEulerAnglesXYZ()

        u251:SetPrimaryPartCFrame(CFrame.new(_Position4.x, _Position4.y, _Position4.z) * CFrame.Angles(v289, v290, v291))

        if u258.Moving then
            local v292 = Vector3.new()

            if u258.W then
                v292 = v292 + u285(_CFrame.lookVector)
            end
            if u258.S then
                v292 = v292 - u285(_CFrame.lookVector)
            end
            if u258.A then
                v292 = v292 - u285(_CFrame.rightVector)
            end
            if u258.D then
                v292 = v292 + u285(_CFrame.rightVector)
            end

            u251:TranslateBy(v292 * p286)
        end
    end
end)
_Fly:AddToggle('Fly', {
    Text = 'Fly',
    Default = false,
    Callback = function(p293)
        if p293 then
            u269()
        else
            u270()
        end
    end,
})
_Fly:AddSlider('FlySpeed', {
    Text = 'Fly Speed',
    Default = 30,
    Min = 0,
    Max = 500,
    Rounding = 0,
    Callback = function(p294)
        u250.flyspeed = p294
    end,
})
v10.Blatant:AddRightGroupbox('Infinite Jump'):AddToggle('InfiniteJump', {
    Text = 'Infinite Jump',
    Default = false,
    Callback = function(p295)
        _G.InfiniteJump = p295

        game:GetService('UserInputService').JumpRequest:Connect(function()
            if _G.InfiniteJump then
                game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
            end
        end)
    end,
})

local _SpeedHack = v10.Blatant:AddRightGroupbox('Speed Hack')

_SpeedHack:AddToggle('SpeedHack', {
    Text = 'SpeedHack',
    Default = false,
    Callback = function(p297)
        speedActive = p297

        spawn(function()
            while speedActive do
                local _LocalPlayer8 = game.Players.LocalPlayer

                if _LocalPlayer8 and _LocalPlayer8.Character and _LocalPlayer8.Character:FindFirstChild('HumanoidRootPart') then
                    local _HumanoidRootPart3 = _LocalPlayer8.Character.HumanoidRootPart
                    local _MoveDirection = _LocalPlayer8.Character:FindFirstChildOfClass('Humanoid').MoveDirection

                    if _MoveDirection.Magnitude <= 0 then
                        _HumanoidRootPart3.Velocity = Vector3.new(0, _HumanoidRootPart3.Velocity.Y, 0)
                    else
                        _HumanoidRootPart3.Velocity = Vector3.new(_MoveDirection.X * speedValue * 10, _HumanoidRootPart3.Velocity.Y, _MoveDirection.Z * speedValue * 10)
                    end
                end

                _RunService4.RenderStepped:Wait()
            end
        end)
    end,
})
_SpeedHack:AddSlider('SpeedHackVolume', {
    Text = 'SpeedHack Volume',
    Default = 3,
    Min = 1,
    Max = 50,
    Rounding = 0,
    Callback = function(p301)
        speedValue = p301
    end,
})

backDistance = backDistance or 5
jitterAmount = jitterAmount or 0.5
heightOffset = heightOffset or 2
headLock = headLock or true

local u302 = ''

snipePlayerActive = snipePlayerActive or false

game:GetService('RunService').Stepped:Connect(function()
    if snipePlayerActive and u302 ~= '' then
        local _Players3 = game:GetService('Players')
        local _LocalPlayer9 = _Players3.LocalPlayer
        local v305 = _Players3:FindFirstChild(u302)

        if v305 then
            if v305.Character then
                local _HumanoidRootPart4 = v305.Character:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart4 then
                    local _Head2 = v305.Character:FindFirstChild('Head')
                    local _Character11 = _LocalPlayer9.Character

                    if _Character11 and _Character11:FindFirstChild('HumanoidRootPart') then
                        local _HumanoidRootPart5 = _Character11.HumanoidRootPart
                        local _CurrentCamera2 = workspace.CurrentCamera
                        local v311 = -_HumanoidRootPart4.CFrame.LookVector.Unit * backDistance
                        local v312 = Vector3.new(math.random(-100, 100) / 100 * jitterAmount, 0, math.random(-100, 100) / 100 * jitterAmount)
                        local v313 = _HumanoidRootPart4.Position + v311 + v312 + Vector3.new(0, heightOffset, 0)
                        local v314 = headLock and _Head2 and _Head2.Position or _HumanoidRootPart4.Position
                        local _Unit2 = (v314 - v313).Unit
                        local v316 = math.atan2(_Unit2.X, _Unit2.Z)

                        _HumanoidRootPart5.CFrame = CFrame.new(v313) * CFrame.Angles(0, v316, 0)
                        _CurrentCamera2.CFrame = CFrame.new(_CurrentCamera2.CFrame.Position, v314)

                        print('cam cframe pos: ' .. tostring(_CurrentCamera2.CFrame.Position))
                    end
                else
                    print('humanoid missing on target')

                    snipePlayerActive = false

                    return
                end
            else
                print('target character not found')

                snipePlayerActive = false

                return
            end
        else
            print('target player not found')

            snipePlayerActive = false

            return
        end
    else
        return
    end
end)

local _SnipePlayer = v10.Blatant:AddRightGroupbox('Snipe Player')

_SnipePlayer:AddToggle('SnipePlayer', {
    Text = 'Snipe Player',
    Default = false,
    Callback = function(p318)
        snipePlayerActive = p318

        if snipePlayerActive then
            local _ = u302 ~= ''
        end
    end,
})
_SnipePlayer:AddInput('Target Name', {
    Default = '',
    Numeric = false,
    Finished = false,
    Text = 'Enter Target to Snipe',
    Tooltip = 'Enter player name to snipe',
    Callback = function(p319)
        u302 = p319

        print('target set: ' .. u302)
    end,
})

local _ESP = v10.Visuals:AddLeftGroupbox('ESP')
local u321 = {
    tracers = {
        enabled = false,
        thickness = 2,
        transparency = 0.7,
    },
    box = {
        enabled = false,
        width = 30,
        height = 60,
        thickness = 1.5,
        cornerLength = 8,
        offsetY = -10,
    },
    healthbar = {
        enabled = false,
        width = 5,
        offset = 5,
    },
    name = {
        enabled = false,
        size = 18,
    },
    headPos = false,
    distance = false,
    speed = false,
    cham = {
        enabled = false,
        fillTransparency = 0.5,
        outlineTransparency = 0,
    },
    skeleton = {enabled = false},
    teamCheck = false,
}

if u321.healthbar.enabled then
    drawHealthbar(rootPos, healthPercent, u11)
end

local u322 = {}
local u323 = {}

local function u331(p324, p325)
    local v326 = Drawing.new(p324)
    local v327, v328, v329 = pairs(p325)

    while true do
        local v330

        v329, v330 = v327(v328, v329)

        if v329 == nil then
            break
        end

        v326[v329] = v330
    end

    table.insert(u322, v326)

    return v326
end
local function u336()
    local v332, v333, v334 = pairs(u322)

    while true do
        local v335

        v334, v335 = v332(v333, v334)

        if v334 == nil then
            break
        end

        v335:Remove()
    end

    u322 = {}
end
local function u341()
    local v337, v338, v339 = pairs(game.Players:GetPlayers())

    while true do
        local v340

        v339, v340 = v337(v338, v339)

        if v339 == nil then
            break
        end
        if v340 == game.Players.LocalPlayer or not v340.Character then
            if u323[v340.Name] then
                u323[v340.Name].Enabled = false
            end
        elseif u321.teamCheck and v340.Team == game.Players.LocalPlayer.Team then
            if u323[v340.Name] then
                u323[v340.Name].Enabled = false
            end
        else
            if not u323[v340.Name] then
                u323[v340.Name] = Instance.new('Highlight')
                u323[v340.Name].Name = v340.Name
                u323[v340.Name].DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                u323[v340.Name].Parent = game:GetService('CoreGui')
            end

            u323[v340.Name].Enabled = u321.cham.enabled
            u323[v340.Name].FillTransparency = u321.cham.fillTransparency
            u323[v340.Name].OutlineTransparency = u321.cham.outlineTransparency
            u323[v340.Name].FillColor = u11
            u323[v340.Name].OutlineColor = u11
            u323[v340.Name].Adornee = v340.Character
        end
    end
end
local function u364(p342, p343)
    if p342 then
        local _Humanoid5 = p342:FindFirstChildOfClass('Humanoid')

        if _Humanoid5 and _Humanoid5.Health > 0 then
            local _HumanoidRootPart6 = p342:FindFirstChild('HumanoidRootPart')
            local _Head3 = p342:FindFirstChild('Head')
            local v347 = p342:FindFirstChild('LeftUpperArm') or p342:FindFirstChild('LeftArm')
            local v348 = p342:FindFirstChild('RightUpperArm') or p342:FindFirstChild('RightArm')
            local v349 = p342:FindFirstChild('LeftUpperLeg') or p342:FindFirstChild('LeftLeg')
            local v350 = p342:FindFirstChild('RightUpperLeg') or p342:FindFirstChild('RightLeg')

            if _HumanoidRootPart6 and _Head3 then
                local function v355(p351, p352)
                    if p351 and p352 then
                        local v353 = workspace.CurrentCamera:WorldToViewportPoint(p351.Position)
                        local v354 = workspace.CurrentCamera:WorldToViewportPoint(p352.Position)

                        if v353.Z > 0 and v354.Z > 0 then
                            u331('Line', {
                                From = Vector2.new(v353.X, v353.Y),
                                To = Vector2.new(v354.X, v354.Y),
                                Color = p343,
                                Thickness = 2,
                                Visible = true,
                            })
                        end
                    end
                end

                v355(_Head3, _HumanoidRootPart6)

                if v347 then
                    v355(_HumanoidRootPart6, v347)

                    local _LeftLowerArm = p342:FindFirstChild('LeftLowerArm')

                    if _LeftLowerArm then
                        v355(v347, _LeftLowerArm)

                        local _LeftHand = p342:FindFirstChild('LeftHand')

                        if _LeftHand then
                            v355(_LeftLowerArm, _LeftHand)
                        end
                    end
                end
                if v348 then
                    v355(_HumanoidRootPart6, v348)

                    local _RightLowerArm = p342:FindFirstChild('RightLowerArm')

                    if _RightLowerArm then
                        v355(v348, _RightLowerArm)

                        local _RightHand = p342:FindFirstChild('RightHand')

                        if _RightHand then
                            v355(_RightLowerArm, _RightHand)
                        end
                    end
                end
                if v349 then
                    v355(_HumanoidRootPart6, v349)

                    local _LeftLowerLeg = p342:FindFirstChild('LeftLowerLeg')

                    if _LeftLowerLeg then
                        v355(v349, _LeftLowerLeg)

                        local _LeftFoot = p342:FindFirstChild('LeftFoot')

                        if _LeftFoot then
                            v355(_LeftLowerLeg, _LeftFoot)
                        end
                    end
                end
                if v350 then
                    v355(_HumanoidRootPart6, v350)

                    local _RightLowerLeg = p342:FindFirstChild('RightLowerLeg')

                    if _RightLowerLeg then
                        v355(v350, _RightLowerLeg)

                        local _RightFoot = p342:FindFirstChild('RightFoot')

                        if _RightFoot then
                            v355(_RightLowerLeg, _RightFoot)
                        end
                    end
                end
            end
        else
            return
        end
    else
        return
    end
end
local function u378(_, p365, p366, p367, _, p368)
    if p365 and (p366 and p367) then
        local _Humanoid6 = p365:FindFirstChildOfClass('Humanoid')
        local _Head4 = p365:FindFirstChild('Head')
        local _HumanoidRootPart7 = p365:FindFirstChild('HumanoidRootPart')

        if _Humanoid6 and (_Head4 and _HumanoidRootPart7) then
            local v372 = p367.Y - _Head4.Size.Y / 2 - 10
            local v373 = _HumanoidRootPart7.Position - Vector3.new(0, _Humanoid6.HipHeight, 0)
            local v374 = workspace.CurrentCamera:WorldToViewportPoint(v373).Y + 10
            local v375 = (v374 - v372) * 0.5
            local v376 = p366.X - v375 / 2
            local v377 = p366.X + v375 / 2

            u331('Line', {
                From = Vector2.new(v376, v372),
                To = Vector2.new(v377, v372),
                Color = p368,
                Thickness = 2,
                Visible = true,
            })
            u331('Line', {
                From = Vector2.new(v376, v374),
                To = Vector2.new(v377, v374),
                Color = p368,
                Thickness = 2,
                Visible = true,
            })
            u331('Line', {
                From = Vector2.new(v376, v372),
                To = Vector2.new(v376, v374),
                Color = p368,
                Thickness = 2,
                Visible = true,
            })
            u331('Line', {
                From = Vector2.new(v377, v372),
                To = Vector2.new(v377, v374),
                Color = p368,
                Thickness = 2,
                Visible = true,
            })
        end
    else
        return
    end
end
local function u386(p379, p380, p381)
    local v382 = 6
    local v383 = 80
    local v384 = 8
    local v385 = 40

    u331('Square', {
        Size = Vector2.new(v382 + 2, v383 + 2),
        Position = Vector2.new(p379.X - v385 / 2 - v382 - v384, p379.Y - v383 / 2 - 1),
        Color = Color3.new(0, 0, 0),
        Filled = true,
        Visible = true,
    })
    u331('Square', {
        Size = Vector2.new(v382, v383 * p380),
        Position = Vector2.new(p379.X - v385 / 2 - v382 - v384 + 1, p379.Y + v383 / 2 - v383 * p380),
        Color = p381,
        Filled = true,
        Visible = true,
    })
end
local function u389(p387, p388)
    u331('Line', {
        From = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2),
        To = Vector2.new(p387.X, p387.Y),
        Color = p388,
        Thickness = u321.tracers.thickness,
        Transparency = u321.tracers.transparency,
        Visible = true,
    })
end

_RunService3.RenderStepped:Connect(function()
    u336()

    if u321.tracers.enabled or (u321.box.enabled or (u321.healthbar.enabled or (u321.name.enabled or (u321.skeleton.enabled or (u321.headPos or (u321.distance or u321.speed)))))) then
        local _LocalPlayer10 = game.Players.LocalPlayer
        local _CurrentCamera3 = workspace.CurrentCamera
        local v392, v393, v394 = pairs(game.Players:GetPlayers())

        while true do
            local v395

            v394, v395 = v392(v393, v394)

            if v394 == nil then
                break
            end
            if v395 ~= _LocalPlayer10 and v395.Character and (not u321.teamCheck or (v395.Team == nil or (_LocalPlayer10.Team == nil or v395.Team ~= _LocalPlayer10.Team))) then
                local _Character12 = v395.Character
                local _Humanoid7 = _Character12:FindFirstChildOfClass('Humanoid')
                local _HumanoidRootPart8 = _Character12:FindFirstChild('HumanoidRootPart')
                local _Head5 = _Character12:FindFirstChild('Head')

                if _Humanoid7 and (_Humanoid7.Health > 0 and (_HumanoidRootPart8 and _Head5)) then
                    local v400, v401 = _CurrentCamera3:WorldToViewportPoint(_HumanoidRootPart8.Position)
                    local v402, v403 = _CurrentCamera3:WorldToViewportPoint(_Head5.Position)

                    if v401 and v403 then
                        local _Magnitude = (_CurrentCamera3.CFrame.Position - _HumanoidRootPart8.Position).Magnitude
                        local v405 = math.clamp(1 / (_Magnitude / 15), 0.7, 1.5)

                        if u321.box.enabled then
                            u378(v395, _Character12, v400, v402, v405, u11)
                        end

                        local v406 = _CurrentCamera3:WorldToViewportPoint(_HumanoidRootPart8.Position - Vector3.new(0, _Humanoid7.HipHeight, 0))
                        local v407 = v402.Y - _Head5.Size.Y / 2 - 10
                        local v408 = v406.Y + 10

                        if u321.name.enabled then
                            u331('Text', {
                                Text = v395.Name,
                                Size = 13,
                                Color = u11,
                                Position = Vector2.new(v400.X, v407 - 15),
                                Center = true,
                                Outline = true,
                                OutlineColor = Color3.new(0, 0, 0),
                                Font = 2,
                                Visible = true,
                            })
                        end
                        if u321.headPos then
                            u331('Circle', {
                                Radius = 5,
                                NumSides = 20,
                                Filled = true,
                                Color = u11,
                                Position = Vector2.new(v402.X, v402.Y),
                                Thickness = 1,
                                Visible = true,
                            })
                        end
                        if u321.distance then
                            u331('Text', {
                                Text = string.format('%.1f m', _Magnitude),
                                Size = 17,
                                Color = u11,
                                Position = Vector2.new(v400.X, v408 + 5),
                                Center = true,
                                Outline = true,
                                OutlineColor = Color3.new(0, 0, 0),
                                Font = 2,
                                Visible = true,
                            })
                        end
                        if u321.speed then
                            u331('Text', {
                                Text = string.format('%.1f spd', _HumanoidRootPart8.Velocity.Magnitude),
                                Size = 17,
                                Color = u11,
                                Position = Vector2.new(v400.X, v408 + 25),
                                Center = true,
                                Outline = true,
                                OutlineColor = Color3.new(0, 0, 0),
                                Font = 2,
                                Visible = true,
                            })
                        end
                        if u321.skeleton.enabled then
                            u364(_Character12, u11)
                        end
                        if u321.tracers.enabled then
                            u389(v400, u11)
                        end
                        if u321.healthbar.enabled then
                            u386(v400, _Humanoid7.Health / _Humanoid7.MaxHealth, u11)
                        end
                    end
                end
            end
        end
    end
end)
spawn(function()
    while wait() do
        u11 = Color3.fromHSV(tick() % 5 / 5, 1, 1)

        if u321.cham.enabled then
            u341()
        end
    end
end)
game:GetService('Players').PlayerRemoving:Connect(function(p409)
    if p409 == game.Players.LocalPlayer then
        u336()

        local v410, v411, v412 = pairs(u323)

        while true do
            local v413

            v412, v413 = v410(v411, v412)

            if v412 == nil then
                break
            end

            v413:Destroy()
        end

        u323 = {}
    end
end)
_ESP:AddToggle('Tracers', {
    Text = 'Tracers',
    Default = false,
    Callback = function(p414)
        u321.tracers.enabled = p414
    end,
})
_ESP:AddToggle('BoxESP', {
    Text = 'Box ESP',
    Default = false,
    Callback = function(p415)
        u321.box.enabled = p415
    end,
})
_ESP:AddToggle('ChamESP', {
    Text = 'Cham ESP',
    Default = false,
    Callback = function(p416)
        u321.cham.enabled = p416

        u341()
    end,
})
_ESP:AddToggle('SkeletonESP', {
    Text = 'Skeleton ESP',
    Default = false,
    Callback = function(p417)
        u321.skeleton.enabled = p417
    end,
})
_ESP:AddToggle('TeamCheck', {
    Text = 'Disable For Teammates',
    Default = false,
    Callback = function(p418)
        u321.teamCheck = p418

        u341()
    end,
})
_ESP:AddToggle('NameESP', {
    Text = 'Name ESP',
    Default = false,
    Callback = function(p419)
        u321.name.enabled = p419
    end,
})
_ESP:AddToggle('HeadPosESP', {
    Text = 'Head Position',
    Default = false,
    Callback = function(p420)
        u321.headPos = p420
    end,
})
_ESP:AddToggle('DistanceESP', {
    Text = 'Show Distance',
    Default = false,
    Callback = function(p421)
        u321.distance = p421
    end,
})
_ESP:AddToggle('SpeedESP', {
    Text = 'Show Speed',
    Default = false,
    Callback = function(p422)
        u321.speed = p422
    end,
})

local _RunService5 = game:GetService('RunService')
local _Workspace3 = game:GetService('Workspace')
local _ = game:GetService('Players').LocalPlayer
local _UserInputService3 = game:GetService('UserInputService')
local _Trails = v10.Visuals:AddRightGroupbox('Trails')
local u427 = {
    Enabled = false,
    RainbowMode = false,
    Width = 10,
    Transparency = 0,
    Lifetime = 0.8,
    FadeTime = 0.75,
    Material = Enum.Material.Neon,
    Tracers = {},
    FireRate = 200,
}
local u428 = 0

local function u429()
    u428 = (u428 + 0.005) % 1

    return Color3.fromHSV(u428, 1, 1)
end

local u430 = Color3.new(1, 1, 1)

local function u435(p431, p432)
    local _Magnitude2 = (p431 - p432).Magnitude
    local _Part = Instance.new('Part')

    _Part.Anchored = true
    _Part.CanCollide = false
    _Part.Material = u427.Material
    _Part.Transparency = u427.Transparency
    _Part.Color = u427.RainbowMode and u429() or u430
    _Part.Size = Vector3.new(u427.Width / 10, u427.Width / 10, _Magnitude2)
    _Part.CFrame = CFrame.new(p431, p432) * CFrame.new(0, 0, -_Magnitude2 / 2)
    _Part.Parent = _Workspace3

    table.insert(u427.Tracers, {
        Part = _Part,
        CreateTime = tick(),
        Lifetime = u427.Lifetime,
        FadeTime = u427.FadeTime,
        StartTransparency = u427.Transparency,
    })
end
local function u440()
    local v436, v437, v438 = ipairs(u427.Tracers)

    while true do
        local v439

        v438, v439 = v436(v437, v438)

        if v438 == nil then
            break
        end
        if v439.Part and v439.Part.Parent then
            v439.Part:Destroy()
        end
    end

    u427.Tracers = {}
end

_RunService5.Heartbeat:Connect(function()
    if u427.Enabled then
        local v441 = tick()

        for v442 = #u427.Tracers, 1, -1 do
            local v443 = u427.Tracers[v442]
            local v444 = v441 - v443.CreateTime

            if u427.RainbowMode and v443.Part then
                v443.Part.Color = u429()
            end
            if v443.Lifetime >= v444 then
                if v443.Lifetime - v443.FadeTime < v444 then
                    local v445 = (v444 - (v443.Lifetime - v443.FadeTime)) / v443.FadeTime

                    if v443.Part then
                        v443.Part.Transparency = v443.StartTransparency + (1 - v443.StartTransparency) * v445
                    end
                end
            else
                if v443.Part then
                    v443.Part:Destroy()
                end

                table.remove(u427.Tracers, v442)
            end
        end
    end
end)
_Trails:AddToggle('Enabled', {
    Text = 'Enabled',
    Default = false,
    Callback = function(p446)
        u427.Enabled = p446

        if not p446 then
            u440()
        end
    end,
})
_Trails:AddToggle('Rainbow', {
    Text = 'Rainbow Tracers',
    Default = false,
    Callback = function(p447)
        u427.RainbowMode = p447
    end,
})
_Trails:AddSlider('Width', {
    Text = 'Width',
    Default = 10,
    Min = 1,
    Max = 20,
    Rounding = 0,
    Callback = function(p448)
        u427.Width = p448
    end,
})
_Trails:AddSlider('Transparency', {
    Text = 'Transparency',
    Default = 0,
    Min = 0,
    Max = 1,
    Rounding = 2,
    Callback = function(p449)
        u427.Transparency = p449
    end,
})
_Trails:AddSlider('Lifetime', {
    Text = 'Lifetime (ms)',
    Default = 800,
    Min = 100,
    Max = 2000,
    Rounding = 0,
    Callback = function(p450)
        u427.Lifetime = p450 / 1000
    end,
})
_Trails:AddSlider('TracerFadeTime', {
    Text = 'Fade Time (ms)',
    Default = 750,
    Min = 0,
    Max = 2000,
    Rounding = 0,
    Callback = function(p451)
        u427.FadeTime = p451 / 1000
    end,
})
_Trails:AddSlider('FireRate', {
    Text = 'Fire Rate (ms)',
    Default = 200,
    Min = 50,
    Max = 1000,
    Rounding = 0,
    Callback = function(p452)
        u427.FireRate = p452
    end,
})

local u453 = 0

_Trails:AddDropdown('TracerMaterial', {
    Text = 'Material',
    Default = 3,
    Values = {
        'Asphalt',
        'Concrete',
        'Neon',
        'ForceField',
        'Glass',
        'Ice',
        'Metal',
        'WoodPlanks',
        'Slate',
        'Foil',
    },
    Callback = function(p454)
        u427.Material = Enum.Material[p454]
    end,
})

local u455 = false
local u456 = 1
local u457 = false

_UserInputService3.InputBegan:Connect(function(p458, p459)
    if not p459 then
        if p458.KeyCode ~= Enum.KeyCode.One then
            if p458.KeyCode ~= Enum.KeyCode.Two then
                if p458.KeyCode ~= Enum.KeyCode.Three then
                    if p458.UserInputType == Enum.UserInputType.MouseWheel then
                        if not u457 then
                            u457 = true

                            return
                        end

                        u457 = false
                    end
                else
                    u456 = 3
                    u457 = false
                end
            else
                u456 = 2
                u457 = false
            end
        else
            u456 = 1
            u457 = false
        end
        if p458.UserInputType == Enum.UserInputType.MouseButton1 and u427.Enabled then
            if u456 == 3 or u457 then
                return
            end

            u455 = true

            coroutine.wrap(function()
                while u455 do
                    local v460 = tick()

                    if (v460 - u453) * 1000 >= u427.FireRate then
                        u453 = v460

                        local _CurrentCamera4 = _Workspace3.CurrentCamera
                        local _Position5 = _CurrentCamera4.CFrame.Position

                        u435(_Position5, _Position5 + _CurrentCamera4.CFrame.LookVector * 100)
                    end

                    wait(0.01)
                end
            end)()
        end
    end
end)

local _Players4 = game:GetService('Players')
local _RunService6 = game:GetService('RunService')
local _LocalPlayer11 = _Players4.LocalPlayer
local _AuraRing = v10.Visuals:AddRightGroupbox('Aura Ring')
local u467 = {
    enabled = false,
    glow = false,
    rainbow = false,
    animated = false,
    radius = 6,
    segments = 80,
    parts = {},
}

local function u475()
    local v468, v469, v470 = ipairs(u467.parts)

    while true do
        local v471

        v470, v471 = v468(v469, v470)

        if v470 == nil then
            break
        end
        if v471 and v471.Parent then
            v471:Destroy()
        end
    end

    u467.parts = {}

    local v472 = 2 * math.pi * u467.radius / u467.segments

    for v473 = 1, u467.segments do
        local _Part2 = Instance.new('Part')

        _Part2.Anchored = true
        _Part2.CanCollide = false
        _Part2.CastShadow = false
        _Part2.Size = Vector3.new(v472, 0.2, 0.2)
        _Part2.Material = u467.glow and Enum.Material.Neon or Enum.Material.Plastic
        _Part2.Color = Color3.new(1, 1, 1)
        _Part2.Transparency = 0.3
        _Part2.Parent = workspace
        u467.parts[v473] = _Part2
    end
end
local function u480()
    local v476, v477, v478 = ipairs(u467.parts)

    while true do
        local v479

        v478, v479 = v476(v477, v478)

        if v478 == nil then
            break
        end
        if v479 and v479.Parent then
            v479:Destroy()
        end
    end

    u467.parts = {}
end

_RunService6.RenderStepped:Connect(function()
    if u467.enabled then
        local _Character13 = _LocalPlayer11.Character

        if _Character13 then
            _Character13 = _Character13:FindFirstChild('HumanoidRootPart')
        end
        if _Character13 then
            local v482 = _Character13.Position + Vector3.new(0, -3, 0)
            local v483 = u467.animated and (math.sin(tick() * 3) + 1) / 2 or 1
            local v484 = u467.radius + (u467.animated and (v483 * 0.4 or 0) or 0)
            local v485 = u467.animated and 1 - v483 * 0.7 or 0.3
            local v486 = u467.rainbow and Color3.fromHSV(tick() * 0.2 % 1, 1, 1) or u430
            local v487 = 2 * math.pi / u467.segments
            local v488, v489, v490 = ipairs(u467.parts)

            while true do
                local v491

                v490, v491 = v488(v489, v490)

                if v490 == nil then
                    break
                end

                local v492 = v487 * (v490 - 1)
                local v493 = v482 + Vector3.new(math.cos(v492) * v484, 0, math.sin(v492) * v484)
                local v494 = v482 + Vector3.new(-math.sin(v492), 0, math.cos(v492))

                v491.CFrame = CFrame.lookAt(v493, v494)
                v491.Material = u467.glow and Enum.Material.Neon or Enum.Material.Plastic
                v491.Color = v486
                v491.Transparency = v485
            end
        end
    else
        return
    end
end)
_AuraRing:AddToggle('AuraEnable', {
    Text = 'Enable Aura',
    Default = false,
    Callback = function(p495)
        u467.enabled = p495

        if p495 then
            u475()
        else
            u480()
        end
    end,
})
_AuraRing:AddToggle('AuraGlow', {
    Text = 'Glow',
    Default = false,
    Callback = function(p496)
        u467.glow = p496

        local v497, v498, v499 = ipairs(u467.parts)

        while true do
            local v500

            v499, v500 = v497(v498, v499)

            if v499 == nil then
                break
            end
            if v500 then
                v500.Material = p496 and Enum.Material.Neon or Enum.Material.Plastic
            end
        end
    end,
})
_AuraRing:AddToggle('AuraRainbow', {
    Text = 'Rainbow',
    Default = false,
    Callback = function(p501)
        u467.rainbow = p501
    end,
})
_AuraRing:AddToggle('AuraAnimated', {
    Text = 'Pulse',
    Default = false,
    Tooltip = 'Makes the ring pulse in and out',
    Callback = function(p502)
        u467.animated = p502
    end,
})
_AuraRing:AddSlider('AuraRadius', {
    Text = 'Radius',
    Default = 6,
    Min = 2,
    Max = 20,
    Rounding = 1,
    Callback = function(p503)
        u467.radius = p503
    end,
})
_UserInputService3.InputEnded:Connect(function(p504)
    if p504.UserInputType == Enum.UserInputType.MouseButton1 then
        u455 = false
    end
end)
game:GetService('Lighting')

local _RunService7 = game:GetService('RunService')
local _Workspace4 = game:GetService('Workspace')
local _Lighting = v10.Visuals:AddLeftGroupbox('Lighting')
local u508 = {
    Enabled = false,
    RainbowMode = false,
    Brightness = 2,
}
local _ = Color3.fromRGB(170, 255, 255)
local _ = {}
local u509 = 0

local function u510()
    u509 = (u509 + 0.005) % 1

    return Color3.fromHSV(u509, 1, 1)
end

_Lighting:AddToggle('Enable', {
    Text = 'Enable',
    Default = false,
    Callback = function(p511)
        u508.Enabled = p511

        UpdateLighting()
    end,
})

local _RunService8 = game:GetService('RunService')
local _Lighting2 = game:GetService('Lighting')
local u514 = false
local u515 = nil
local u516 = {}
local u517 = {}
local u518 = false
local _Map = v10.Visuals:AddLeftGroupbox('Map')

_Map:AddToggle('RainbowMap', {
    Text = 'Rainbow Map',
    Default = false,
    Callback = function(p520)
        if p520 then
            if u518 then
                _Toggles.NightMapToggle:SetValue(false)
            end

            u516 = {}

            local v521 = _Workspace4
            local v522, v523, v524 = pairs(v521:GetDescendants())

            while true do
                local v525

                v524, v525 = v522(v523, v524)

                if v524 == nil then
                    break
                end
                if v525:IsA('BasePart') then
                    u516[v525] = v525.Color
                end
            end

            u515 = _RunService8.RenderStepped:Connect(function()
                local v526 = Color3.fromHSV(tick() % 5 / 5, 1, 1):lerp(Color3.new(1, 1, 1), 0.7)
                local v527, v528, v529 = pairs(u516)

                while true do
                    v529 = v527(v528, v529)

                    if v529 == nil then
                        break
                    end
                    if v529 and v529:IsA('BasePart') then
                        v529.Color = v526
                    end
                end
            end)
            u514 = true
        else
            if u515 then
                u515:Disconnect()

                u515 = nil
            end

            local v530, v531, v532 = pairs(u516)

            while true do
                local v533

                v532, v533 = v530(v531, v532)

                if v532 == nil then
                    break
                end
                if v532 and v532:IsA('BasePart') then
                    v532.Color = v533
                end
            end

            u514 = false
        end
    end,
})

local u534 = {
    Brightness = _Lighting2.Brightness,
    Ambient = _Lighting2.Ambient,
    OutdoorAmbient = _Lighting2.OutdoorAmbient,
    ClockTime = _Lighting2.ClockTime,
}

_Map:AddToggle('NightMapToggle', {
    Text = 'Night Map',
    Default = false,
    Callback = function(p535)
        if p535 then
            if u514 then
                _Toggles.RainbowMap:SetValue(false)
            end

            u517 = {}

            local v536 = _Workspace4
            local v537, v538, v539 = pairs(v536:GetDescendants())

            while true do
                local v540

                v539, v540 = v537(v538, v539)

                if v539 == nil then
                    break
                end
                if v540:IsA('BasePart') then
                    u517[v540] = v540.Color
                    v540.Color = v540.Color:lerp(Color3.new(0, 0, 0), 0.5)
                end
            end

            _Lighting2.ClockTime = 0
            _Lighting2.Brightness = 0.5
            _Lighting2.Ambient = Color3.fromRGB(20, 20, 40)
            _Lighting2.OutdoorAmbient = Color3.fromRGB(10, 10, 20)
            u518 = true
        else
            local v541, v542, v543 = pairs(u517)

            while true do
                local v544

                v543, v544 = v541(v542, v543)

                if v543 == nil then
                    break
                end
                if v543 and v543:IsA('BasePart') then
                    v543.Color = v544
                end
            end

            _Lighting2.ClockTime = u534.ClockTime
            _Lighting2.Brightness = u534.Brightness
            _Lighting2.Ambient = u534.Ambient
            _Lighting2.OutdoorAmbient = u534.OutdoorAmbient
            u518 = false
        end
    end,
})
_Lighting:AddToggle('Rainbow Lighting', {
    Text = 'Rainbow Lighting',
    Default = false,
    Callback = function(p545)
        u508.RainbowMode = p545

        UpdateLighting()
    end,
})
_Lighting:AddSlider('Brightness', {
    Text = 'Brightness',
    Default = u508.Brightness,
    Min = 0,
    Max = 10,
    Rounding = 1,
    Callback = function(p546)
        u508.Brightness = p546

        UpdateLighting()
    end,
})
_RunService7.Heartbeat:Connect(function()
    if u508.Enabled and u508.RainbowMode then
        _Lighting2.Ambient = u510()
    end
end)

local _Troll = v10.Misc:AddLeftGroupbox('Troll')
local u548 = false

_Troll:AddToggle('BulletAnnoy', {
    Text = 'Bullet Annoy',
    Default = false,
    Callback = function(p549)
        u548 = p549

        if p549 then
            task.spawn(function()
                while u548 do
                    local v550, v551, v552 = pairs(game:GetService('Players'):GetPlayers())

                    while true do
                        local v553

                        v552, v553 = v550(v551, v552)

                        if v552 == nil then
                            break
                        end

                        game:GetService('ReplicatedStorage').Events.Whizz:FireServer(v553)
                    end

                    task.wait(0.1)
                end
            end)
        end
    end,
})

local u554 = false

_Troll:AddToggle('FE Sunglasses', {
    Text = 'FE Sunglasses',
    Default = false,
    Callback = function(p555)
        u554 = p555

        if p555 then
            task.spawn(function()
                while u554 do
                    game:GetService('ReplicatedStorage').Events.Sunglasses:FireServer()
                    task.wait(0.1)
                end
            end)
        else
            game:GetService('ReplicatedStorage').Events.KillMe:FireServer()
        end
    end,
})
_Troll:AddButton('Crash Server', function()
    while wait(0.6) do
        game:GetService('NetworkClient'):SetOutgoingKBPSLimit(math.huge)

        local function u558(p556)
            local v557 = 499999

            if type(p556) == 'number' then
                return v557 / (p556 + 2)
            else
                return nil
            end
        end

        (function(p559, p560)
            local v561 = {}

            table.insert(v561, {})

            z = v561[1]

            local v562 = {}

            for _ = 1, p559 do
                local v563 = {}

                table.insert(z, v563)

                z = v563
            end
            for _ = 1, u558(p559) or 999999 do
                table.insert(v562, v561)
            end
            for _ = 1, p560 do
                game.RobloxReplicatedStorage.SetPlayerBlockList:FireServer(v562)
            end
        end)(250, 2)
    end
end)

local _FE = v10.Misc:AddRightGroupbox('FE')
local u565 = false
local u566 = {}

_FE:AddToggle('[FE] ShowCases', {
    Text = '[FE] HiddenCratesExploit',
    Default = false,
    Callback = function(p567)
        u565 = p567

        local v568 = game:GetService('Players').LocalPlayer.PlayerGui.Menew.Shop.Cases:GetChildren()
        local v569, v570, v571 = pairs(v568)

        while true do
            local v572

            v571, v572 = v569(v570, v571)

            if v571 == nil then
                break
            end
            if v572:IsA('ImageButton') or v572:IsA('ImageLabel') then
                if p567 then
                    if u566[v572] == nil then
                        u566[v572] = v572.Visible
                    end

                    v572.Visible = true
                elseif u566[v572] ~= nil then
                    v572.Visible = u566[v572]
                end
            end
        end

        if not p567 then
            u566 = {}
        end
    end,
})

local _Chat = v10.Misc:AddLeftGroupbox('Chat')

_Chat:AddToggle('IsChad', {
    Text = 'IsChad',
    Default = false,
    Callback = function(p574)
        if game.Players.LocalPlayer:FindFirstChild('IsChad') then
            game.Players.LocalPlayer.IsChad:Destroy()
        elseif p574 then
            Instance.new('IntValue', game.Players.LocalPlayer).Name = 'IsChad'
        end
    end,
})
_Chat:AddToggle('VIP', {
    Text = 'VIP',
    Default = false,
    Callback = function(p575)
        if game.Players.LocalPlayer:FindFirstChild('VIP') then
            game.Players.LocalPlayer.VIP:Destroy()
        elseif p575 then
            Instance.new('IntValue', game.Players.LocalPlayer).Name = 'VIP'
        end
    end,
})
_Chat:AddToggle('Romin', {
    Text = 'Romin',
    Default = false,
    Callback = function(p576)
        if game.Players.LocalPlayer:FindFirstChild('Romin') then
            game.Players.LocalPlayer.Romin:Destroy()
        elseif p576 then
            Instance.new('IntValue', game.Players.LocalPlayer).Name = 'Romin'
        end
    end,
})
_Chat:AddToggle('IsAdmin', {
    Text = 'IsAdmin',
    Default = false,
    Callback = function(p577)
        if game.Players.LocalPlayer:FindFirstChild('IsAdmin') then
            game.Players.LocalPlayer.IsAdmin:Destroy()
        elseif p577 then
            Instance.new('IntValue', game.Players.LocalPlayer).Name = 'IsAdmin'
        end
    end,
})
_Chat:AddToggle('GroupMember', {
    Text = 'GroupMember',
    Default = false,
    Callback = function(p578)
        if game.Players.LocalPlayer:FindFirstChild('IsAdmin') then
            game.Players.LocalPlayer.GroupMember:Destroy()
        elseif p578 then
            Instance.new('IntValue', game.Players.LocalPlayer).Name = 'GroupMember'
        end
    end,
})
_Chat:AddToggle('Workshop', {
    Text = 'Workshop',
    Default = false,
    Callback = function(p579)
        if game.Players.LocalPlayer:FindFirstChild('Workshop') then
            game.Players.LocalPlayer.Workshop:Destroy()
        elseif p579 then
            Instance.new('IntValue', game.Players.LocalPlayer).Name = 'Workshop'
        end
    end,
})
_Chat:AddToggle('OldVIP', {
    Text = 'OldVIP',
    Default = false,
    Callback = function(p580)
        if game.Players.LocalPlayer:FindFirstChild('OldVIP') then
            game.Players.LocalPlayer.OldVIP:Destroy()
        elseif p580 then
            Instance.new('IntValue', game.Players.LocalPlayer).Name = 'OldVIP'
        end
    end,
})

local _Settings = v10.Settings:AddLeftGroupbox('Settings')
local u582 = false

_Settings:AddToggle('HideAd', {
    Text = 'Hide dinamic site ad (FOR SHOWCASERS)',
    Default = false,
    Callback = function(p583)
        u582 = p583

        if u582 then
            u21.Text = ''
            u22.Text = ''
        else
            u21.Text = 'Dinamic Arsenal V2.0'
            u22.Text = 'Get Dinamic from https://dinamic.semp.cloud/'
        end
    end,
})

local _Info = v10.Info:AddLeftGroupbox('Info')

_Info:AddLabel('Made by SupremeDoritos')
_Info:AddLabel('Thanks to akri.main')
_Info:AddLabel('Please report bugs')
_Info:AddLabel('https://dinamic.semp.cloud/')

local _Menu = v10['UI Settings']:AddLeftGroupbox('Menu')

_Menu:AddButton('Unload', function()
    u2:Unload()
end)
_Menu:AddLabel('Menu bind'):AddKeyPicker('MenuKeybind', {
    Default = 'End',
    NoUI = true,
    Text = 'Menu keybind',
})

u2.ToggleKeybind = _Options.MenuKeybind

v3:SetLibrary(u2)
v4:SetLibrary(u2)
v4:IgnoreThemeSettings()
v4:SetIgnoreIndexes({
    'MenuKeybind',
})
v3:SetFolder('Dinamic')
v4:SetFolder('Dinamic')
v4:BuildConfigSection(v10['UI Settings'])
v3:ApplyToTab(v10['UI Settings'])
v4:LoadAutoloadConfig()

local _RunService9 = game:GetService('RunService')
local u587 = false
local u588 = 150
local u589 = false
local _Players5 = game:GetService('Players')
local _UserInputService4 = game:GetService('UserInputService')
local _Workspace5 = game:GetService('Workspace')
local u593 = 52
local u594 = false
local u595 = false
local u596 = 0.5
local u597 = 1.2

local function u613()
    local _LocalPlayer12 = _Players5.LocalPlayer

    if not (_LocalPlayer12 and _LocalPlayer12.Character and _LocalPlayer12.Character:FindFirstChild('Head')) then
        return nil
    end

    local v599 = u588
    local v600 = _Players5
    local v601, v602, v603 = pairs(v600:GetPlayers())
    local v604 = nil

    while true do
        local v605

        v603, v605 = v601(v602, v603)

        if v603 == nil then
            break
        end
        if v605 ~= _LocalPlayer12 and (v605.Team ~= _LocalPlayer12.Team and v605.Character) and v605.Character:FindFirstChild('Head') then
            local _Head6 = v605.Character.Head
            local v607, v608 = _Workspace5.CurrentCamera:WorldToViewportPoint(_Head6.Position)
            local _Magnitude3 = (_Head6.Position - _LocalPlayer12.Character.Head.Position).Magnitude

            if v608 and _Magnitude3 < v599 then
                local v610 = Vector2.new(_Workspace5.CurrentCamera.ViewportSize.X / 2, _Workspace5.CurrentCamera.ViewportSize.Y / 2)

                if (Vector2.new(v607.X, v607.Y) - v610).Magnitude <= u593 then
                    if u37 then
                        local v611 = RaycastParams.new()

                        v611.FilterType = Enum.RaycastFilterType.Exclude
                        v611.FilterDescendantsInstances = {
                            _LocalPlayer12.Character,
                        }

                        local v612 = _Workspace5:Raycast(_Workspace5.CurrentCamera.CFrame.Position, (_Head6.Position - _Workspace5.CurrentCamera.CFrame.Position).Unit * _Magnitude3, v611)

                        if v612 and v612.Instance then
                            if _Players5:GetPlayerFromCharacter(v612.Instance.Parent) == v605 then
                                v604 = v605
                                v599 = _Magnitude3
                            end
                        end
                    else
                        v604 = v605
                        v599 = _Magnitude3
                    end
                end
            end
        end
    end

    return v604
end

game:GetService('UserInputService').InputBegan:connect(function(p614, p615)
    if not p615 then
        local v616, v617, v618 = pairs(u258)

        while true do
            local v619

            v618, v619 = v616(v617, v618)

            if v618 == nil then
                break
            end
            if v618 ~= 'Moving' and p614.KeyCode == Enum.KeyCode[v618] then
                u258[v618] = true
                u258.Moving = true
            end
        end
    end
end)
game:GetService('UserInputService').InputEnded:connect(function(p620, p621)
    if not p621 then
        local v622, v623, v624 = pairs(u258)
        local v625 = false

        while true do
            local v626

            v624, v626 = v622(v623, v624)

            if v624 == nil then
                break
            end
            if v624 ~= 'Moving' then
                if p620.KeyCode == Enum.KeyCode[v624] then
                    u258[v624] = false
                end
                if u258[v624] then
                    v625 = true
                end
            end
        end

        u258.Moving = v625
    end
end)
_RunService9.RenderStepped:Connect(function()
    if u587 then
        if not u589 and true or _UserInputService4:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
            local v627 = u613()

            if v627 and v627.Character and v627.Character:FindFirstChild('Head') then
                _Workspace5.CurrentCamera.CFrame = CFrame.new(_Workspace5.CurrentCamera.CFrame.Position, v627.Character.Head.Position)
            end
        end
    end
end)
game:GetService('Players').PlayerRemoving:Connect(function(p628)
    if p628 == game.Players.LocalPlayer then
        u336()

        local v629, v630, v631 = pairs(u323)

        while true do
            local v632

            v631, v632 = v629(v630, v631)

            if v631 == nil then
                break
            end

            v632:Destroy()
        end

        u323 = {}
    end
end)

local _UserInputService5 = game:GetService('UserInputService')

_UserInputService5.InputBegan:Connect(function(p634, _)
    if p634.KeyCode == Enum.KeyCode.Space then
        u595 = true
    end
end)
_UserInputService5.InputEnded:Connect(function(p635, _)
    if p635.KeyCode == Enum.KeyCode.Space then
        u595 = false
    end
end)
_RunService8.Heartbeat:Connect(function()
    if u594 then
        local _Character14 = _LocalPlayer6.Character

        if _Character14 then
            local _Humanoid8 = _Character14:FindFirstChildOfClass('Humanoid')
            local _HumanoidRootPart9 = _Character14:FindFirstChild('HumanoidRootPart')

            if _Humanoid8 and _HumanoidRootPart9 then
                if u595 and _Humanoid8.FloorMaterial ~= Enum.Material.Air then
                    _Humanoid8:ChangeState(Enum.HumanoidStateType.Jumping)

                    _HumanoidRootPart9.Velocity = Vector3.new(_HumanoidRootPart9.Velocity.X, u596 * 50, _HumanoidRootPart9.Velocity.Z)
                end
                if _Humanoid8.FloorMaterial == Enum.Material.Air and _Humanoid8.MoveDirection.Magnitude > 0 then
                    local _Unit3 = _Humanoid8.MoveDirection.Unit

                    _HumanoidRootPart9.Velocity = Vector3.new(_Unit3.X * 50 * u597, _HumanoidRootPart9.Velocity.Y, _Unit3.Z * 50 * u597)
                end
            end
        else
            return
        end
    else
        return
    end
end)
