
local v1 = loadstring(game:HttpGet('https://pastebin.com/raw/6rxcghPm'))():MakeWindow({
    Name = 'null hub',
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = 'OrionTest',
    IntroIcon = 'expensive',
})
local v2 = v1:MakeTab({
    Name = 'Islands',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v2:AddSection({
    Name = 'Islands',
})
v2:AddButton({
    Name = 'Island C',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1836.83154, 12.7487278, -4516.1123, -0.615653634, 0.0000218266505, -0.788016856, 0.0000141538094, 1, 0.0000166402606, 0.788016856, -9.08803656e-7, -0.615653634)
    end,
})
v2:AddButton({
    Name = 'Island B',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-3166.58008, 12.7427483, -44.1914787, 0.527632713, -0.0000227661149, 0.849472582, 1.73233286e-6, 1, 0.00002572429, -0.849472582, -0.0000121014082, 0.527632713)
    end,
})
v2:AddButton({
    Name = 'Island A',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(288.122498, 12.7431993, 4577.15771, 0.515062332, -0.0000115682215, -0.8571527, 6.61708282e-6, 1, -9.51990387e-6, 0.8571527, -7.68506709e-7, 0.515062332)
    end,
})

local v3 = v1:MakeTab({
    Name = 'Bases',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v3:AddSection({
    Name = 'Bases',
})
v3:AddButton({
    Name = 'America',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(100.166107, 22.4965496, 8141.51807, 0.0741857812, 0.000172525062, 0.997244537, -6.40828421e-6, 1, -0.000172525077, -0.997244537, 6.40828057e-6, 0.0741857812)
    end,
})
v3:AddButton({
    Name = 'Japan',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-0.520538986, 22.4981327, -8141.59424, -0.245020479, 0.00073716155, -0.969517648, -8.053320020000001e-6, 0.999999702, 0.000762373558, 0.969517887, 0.00019460496, -0.245020404)
    end,
})

local v4 = v1:MakeTab({
    Name = 'Movement',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v4:AddSection({
    Name = 'Movement',
})
v4:AddSlider({
    Name = 'Speed',
    Min = 16,
    Max = 100,
    Default = 16,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = 'Speed slider',
    Callback = function(p5)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p5
    end,
})
v4:AddSlider({
    Name = 'JumpPower',
    Min = 50,
    Max = 200,
    Default = 50,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = 'JumpPower Slider',
    Callback = function(p6)
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = p6
    end,
})
v4:AddSlider({
    Name = 'Spin Bot',
    Min = 0,
    Max = 50,
    Default = 0,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = 'SpinBot Slider',
    Callback = function(p7)
        local _LocalPlayer = game:GetService('Players').LocalPlayer

        repeat
            task.wait()
        until _LocalPlayer.Character

        local _HumanoidRootPart = _LocalPlayer.Character:WaitForChild('HumanoidRootPart')

        _LocalPlayer.Character:WaitForChild('Humanoid').AutoRotate = false

        local _AngularVelocity = Instance.new('AngularVelocity')

        _AngularVelocity.Attachment0 = _HumanoidRootPart:WaitForChild('RootAttachment')
        _AngularVelocity.MaxTorque = math.huge
        _AngularVelocity.AngularVelocity = Vector3.new(0, p7, 0)
        _AngularVelocity.Parent = _HumanoidRootPart
        _AngularVelocity.Name = 'Spinbot'
    end,
})
v4:AddButton({
    Name = 'Fly',
    Callback = function()
        repeat
            wait()
        until game.Players.LocalPlayer and game.Players.LocalPlayer.Character and (game.Players.LocalPlayer.Character:findFirstChild('Torso') and game.Players.LocalPlayer.Character:findFirstChild('Humanoid'))

        local v11 = game.Players.LocalPlayer:GetMouse()

        repeat
            wait()
        until v11

        local _LocalPlayer2 = game.Players.LocalPlayer
        local _Torso = _LocalPlayer2.Character.Torso
        local u14 = true
        local u15 = {
            f = 0,
            b = 0,
            l = 0,
            r = 0,
        }
        local u16 = {
            f = 0,
            b = 0,
            l = 0,
            r = 0,
        }
        local u17 = 50
        local u18 = 0

        function Fly()
            local _BodyGyro = Instance.new('BodyGyro', _Torso)

            _BodyGyro.P = 90000
            _BodyGyro.maxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
            _BodyGyro.cframe = _Torso.CFrame

            local _BodyVelocity = Instance.new('BodyVelocity', _Torso)

            _BodyVelocity.velocity = Vector3.new(0, 0.1, 0)
            _BodyVelocity.maxForce = Vector3.new(9000000000, 9000000000, 9000000000)

            while true do
                wait()

                _LocalPlayer2.Character.Humanoid.PlatformStand = true

                if u15.l + u15.r ~= 0 or u15.f + u15.b ~= 0 then
                    u18 = u18 + 0.5 + u18 / u17

                    if u17 < u18 then
                        u18 = u17
                    end
                elseif u15.l + u15.r == 0 and (u15.f + u15.b == 0 and u18 ~= 0) then
                    u18 = u18 - 1

                    if u18 < 0 then
                        u18 = 0
                    end
                end
                if u15.l + u15.r ~= 0 or u15.f + u15.b ~= 0 then
                    _BodyVelocity.velocity = (game.Workspace.CurrentCamera.CoordinateFrame.lookVector * (u15.f + u15.b) + (game.Workspace.CurrentCamera.CoordinateFrame * CFrame.new(u15.l + u15.r, (u15.f + u15.b) * 0.2, 0).p - game.Workspace.CurrentCamera.CoordinateFrame.p)) * u18
                    u16 = {
                        f = u15.f,
                        b = u15.b,
                        l = u15.l,
                        r = u15.r,
                    }
                elseif u15.l + u15.r ~= 0 or (u15.f + u15.b ~= 0 or u18 == 0) then
                    _BodyVelocity.velocity = Vector3.new(0, 0.1, 0)
                else
                    _BodyVelocity.velocity = (game.Workspace.CurrentCamera.CoordinateFrame.lookVector * (u16.f + u16.b) + (game.Workspace.CurrentCamera.CoordinateFrame * CFrame.new(u16.l + u16.r, (u16.f + u16.b) * 0.2, 0).p - game.Workspace.CurrentCamera.CoordinateFrame.p)) * u18
                end

                _BodyGyro.cframe = game.Workspace.CurrentCamera.CoordinateFrame * CFrame.Angles(-math.rad((u15.f + u15.b) * 50 * u18 / u17), 0, 0)

                if not u14 then
                    u15 = {
                        f = 0,
                        b = 0,
                        l = 0,
                        r = 0,
                    }
                    u16 = {
                        f = 0,
                        b = 0,
                        l = 0,
                        r = 0,
                    }
                    u18 = 0

                    _BodyGyro:Destroy()
                    _BodyVelocity:Destroy()

                    _LocalPlayer2.Character.Humanoid.PlatformStand = false

                    return
                end
            end
        end

        v11.KeyDown:connect(function(p21)
            if p21:lower() ~= 'e' then
                if p21:lower() ~= 'w' then
                    if p21:lower() ~= 's' then
                        if p21:lower() ~= 'a' then
                            if p21:lower() == 'd' then
                                u15.r = 1
                            end
                        else
                            u15.l = -1
                        end
                    else
                        u15.b = -1
                    end
                else
                    u15.f = 1
                end
            elseif u14 then
                u14 = false
            else
                u14 = true

                Fly()
            end
        end)
        v11.KeyUp:connect(function(p22)
            if p22:lower() ~= 'w' then
                if p22:lower() ~= 's' then
                    if p22:lower() ~= 'a' then
                        if p22:lower() == 'd' then
                            u15.r = 0
                        end
                    else
                        u15.l = 0
                    end
                else
                    u15.b = 0
                end
            else
                u15.f = 0
            end
        end)
        Fly()
    end,
})

local v23 = v1:MakeTab({
    Name = 'Visual',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v23:AddSection({
    Name = 'Visual',
})
v23:AddButton({
    Name = 'ESP',
    Callback = function()
        while wait(0.2) do
            local v24, v25, v26 = ipairs(workspace:GetDescendants())

            while true do
                local v27

                v26, v27 = v24(v25, v26)

                if v26 == nil then
                    break
                end
                if v27:FindFirstChild('Humanoid') and (not v27:FindFirstChild('EspBox') and v27 ~= game.Players.LocalPlayer.Character) then
                    local _BoxHandleAdornment = Instance.new('BoxHandleAdornment', v27)

                    _BoxHandleAdornment.Adornee = v27
                    _BoxHandleAdornment.ZIndex = 0
                    _BoxHandleAdornment.Size = Vector3.new(4, 5, 1)
                    _BoxHandleAdornment.Transparency = 0.65
                    _BoxHandleAdornment.Color3 = Color3.fromRGB(255, 48, 48)
                    _BoxHandleAdornment.AlwaysOnTop = true
                    _BoxHandleAdornment.Name = 'EspBox'
                end
            end
        end
    end,
})

local v29 = v1:MakeTab({
    Name = 'AimBot',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v29:AddSection({
    Name = 'AimBot',
})
v29:AddButton({
    Name = 'Aim ( keycode E )',
    Callback = function()
        local u30 = {
            TeamCheck = false,
            FOV = 150,
            Smoothing = 1,
            KeyToToggle = Enum.KeyCode.E,
        }
        local _RunService = game:GetService('RunService')
        local _UserInputService = game:GetService('UserInputService')
        local _Circle = Drawing.new('Circle')

        _Circle.Visible = true
        _Circle.Thickness = 1.5
        _Circle.Radius = u30.FOV
        _Circle.Transparency = 1
        _Circle.Color = Color3.fromRGB(255, 128, 128)
        _Circle.Position = workspace.CurrentCamera.ViewportSize / 2

        local function u45(p34)
            local v35 = Ray.new(p34.CFrame.Position, p34.CFrame.LookVector)
            local _huge = math.huge
            local v37, v38, v39 = pairs(game.Players:GetPlayers())
            local v40 = nil

            while true do
                local v41

                v39, v41 = v37(v38, v39)

                if v39 == nil then
                    break
                end
                if v41 ~= game.Players.LocalPlayer then
                    local _Character = v41.Character

                    if _Character and _Character:FindFirstChild('Head') then
                        local _Position = _Character.Head.Position
                        local _Magnitude = (v35:ClosestPoint(_Position) - _Position).Magnitude

                        if _Magnitude < _huge then
                            v40 = v41
                            _huge = _Magnitude
                        end
                    end
                end
            end

            return v40
        end

        local u46 = false

        local function u47()
            u46 = not u46
            _Circle.Visible = u46
        end
        local function u53()
            if u46 then
                local _CurrentCamera = workspace.CurrentCamera
                local v49 = _CurrentCamera.ViewportSize / 2
                local v50 = u45(_CurrentCamera)

                if v50 then
                    local _Position2 = v50.Character.Head.Position
                    local v52 = _CurrentCamera:WorldToScreenPoint(_Position2)

                    if (Vector2.new(v52.X, v52.Y) - v49).Magnitude < u30.FOV then
                        _CurrentCamera.CFrame = _CurrentCamera.CFrame:Lerp(CFrame.new(_CurrentCamera.CFrame.Position, _Position2), u30.Smoothing)
                    end
                end
            end
        end

        _UserInputService.InputBegan:Connect(function(p54)
            if p54.KeyCode == u30.KeyToToggle then
                u47()
            end
        end)

        local u55 = nil

        _UserInputService.InputBegan:Connect(function(p56)
            if p56.KeyCode == u30.KeyToToggle then
                if u46 then
                    _Circle:Remove()
                    u55:Disconnect()
                else
                    _Circle.Position = workspace.CurrentCamera.ViewportSize / 2
                    _Circle.Radius = u30.FOV
                    u55 = _RunService.RenderStepped:Connect(u53)
                end
            end
        end)
    end,
})
