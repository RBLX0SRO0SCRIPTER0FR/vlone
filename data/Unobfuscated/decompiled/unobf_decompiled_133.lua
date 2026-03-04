
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))():MakeWindow({
    Name = 'Rivals | Phantom HUB NEW RELEASE',
    HidePremium = false,
    SaveConfig = false,
    IntroEnabled = false,
})

game:GetService('RunService')

local u2 = 0.1
local v3 = v1:MakeTab({
    Name = 'Trigger bot',
})

v3:AddDropdown({
    Name = 'HitPart',
    Default = 'Head',
    Options = {
        'Head',
        'Torso',
        'LeftArm',
        'RightArm',
    },
    Callback = function(p4)
        getgenv().Hitpart = p4
    end,
})
v3:AddToggle({
    Name = 'Triggerbot',
    Default = false,
    Callback = function(p5)
        getgenv().autoshoot = p5
    end,
})
v3:AddSlider({
    Name = 'Sensitivity',
    Min = 1,
    Max = 20,
    Default = 7,
    Increment = 1,
    Callback = function(p6)
        getgenv().Sensitivity = p6
    end,
})
v3:AddBind({
    Name = 'Aim key',
    Default = Enum.KeyCode.X,
    Hold = true,
    Callback = function()
        getgenv().StewartLittle = true

        local _LocalPlayer = game:GetService('Players').LocalPlayer
        local _Players = game:GetService('Players')
        local _Workspace = game:GetService('Workspace')
        local _CurrentCamera = _Workspace.CurrentCamera
        local _ViewportSize = _CurrentCamera.ViewportSize

        local function v21()
            local v12 = _Players
            local v13, v14, v15 = ipairs(v12:GetPlayers())

            while true do
                local v16

                v15, v16 = v13(v14, v15)

                if v15 == nil then
                    break
                end
                if v16.Name ~= _LocalPlayer.Name and v16.Character and v16.Character:FindFirstChild(getgenv().Hitpart) then
                    local v17 = _CurrentCamera:WorldToViewportPoint(v16.Character[getgenv().Hitpart].Position)
                    local v18 = math.abs(getgenv().Sensitivity / (_CurrentCamera.FieldOfView * (_ViewportSize.X / _ViewportSize.Y) / _ViewportSize.X))

                    if v17.Z > 0 and (Vector2.new(_ViewportSize.X / 2, _ViewportSize.Y / 2) - Vector2.new(v17.X, v17.Y)).Magnitude <= v18 / 2 then
                        local _LookVector = CFrame.lookAt(_LocalPlayer.Character.Head.Position, v16.Character[getgenv().Hitpart].Position).LookVector
                        local v20 = RaycastParams.new()

                        v20.FilterDescendantsInstances = {
                            _LocalPlayer.Character,
                            _Workspace.CurrentCamera,
                        }
                        v20.FilterType = Enum.RaycastFilterType.Blacklist
                        v20.RespectCanCollide = false

                        if _Workspace:Raycast(_LocalPlayer.Character.Head.Position, _LookVector * 1000, v20) and getgenv().autoshoot then
                            mouse1press()
                            task.wait()
                            mouse1release()
                        end
                    end
                end
            end
        end

        local v22 = _LocalPlayer

        while getgenv().StewartLittle do
            if v22.Character and v22.Character:FindFirstChild('Head') then
                v21()
            end

            task.wait(u2)
        end

        getgenv().StewartLittle = false
    end,
})

local v23 = v1:MakeTab({
    Name = 'Speed/jump',
})

v23:AddSlider({
    Name = 'Speed',
    Min = 1,
    Max = 100,
    Default = 50,
    Increment = 1,
    Callback = function(p24)
        getgenv().SpeedSpeed = p24
    end,
})
v23:AddToggle({
    Name = 'Speed',
    Default = false,
    Callback = function(p25)
        getgenv().Speed = p25

        local _LocalPlayer2 = game:GetService('Players').LocalPlayer

        _LocalPlayer2.CharacterAdded:Connect(function()
            local _Humanoid = _LocalPlayer2.Character:WaitForChild('Humanoid')
            local v28 = _Humanoid

            _Humanoid.GetPropertyChangedSignal(v28, 'WalkSpeed'):Connect(function()
                if getgenv().Speed then
                    _Humanoid.WalkSpeed = getgenv().SpeedSpeed
                end
            end)

            _Humanoid.WalkSpeed = getgenv().SpeedSpeed
        end)
    end,
})
v23:AddSlider({
    Name = 'Jump height',
    Min = 0.1,
    Max = 10,
    Increment = 0.1,
    Callback = function(p29)
        getgenv().HighJumpJump = p29
    end,
})
v23:AddBind({
    Name = 'High Jump',
    Default = Enum.KeyCode.RightBracket,
    Hold = true,
    Callback = function(p30)
        getgenv().HighJump = p30

        local _LocalPlayer3 = game:GetService('Players').LocalPlayer

        while getgenv().HighJump do
            if _LocalPlayer3.Character and _LocalPlayer3.Character:FindFirstChild('HumanoidRootPart') then
                _LocalPlayer3.Character.HumanoidRootPart.CFrame = _LocalPlayer3.Character.HumanoidRootPart.CFrame + Vector3.new(0, getgenv().HighJumpJump, 0)
                _LocalPlayer3.Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
            end

            task.wait(u2)
        end
    end,
})

local v32 = v1:MakeTab({
    Name = 'OP Stuff',
})

v32:AddSlider({
    Name = 'Spinbot',
    Min = 1,
    Max = 40,
    Default = 25,
    Increment = 1,
    Callback = function(p33)
        getgenv().SpinSpeed = p33
    end,
})
v32:AddToggle({
    Name = 'Spin',
    Default = false,
    Callback = function(p34)
        getgenv().Run = p34

        local _LocalPlayer4 = game:GetService('Players').LocalPlayer

        while getgenv().Run do
            if _LocalPlayer4.Character and _LocalPlayer4.Character:FindFirstChild('HumanoidRootPart') then
                _LocalPlayer4.Character.Humanoid.AutoRotate = false
                _LocalPlayer4.Character.HumanoidRootPart.CFrame = _LocalPlayer4.Character.HumanoidRootPart.CFrame * CFrame.Angles(0, math.rad(getgenv().SpinSpeed), 0)
            end

            task.wait(u2)
        end

        _LocalPlayer4.Character.Humanoid.AutoRotate = true
    end,
})
v32:AddToggle({
    Name = 'Silent Aim \u{2713}',
    Default = false,
    Callback = function(p36)
        getgenv().SilentAim = p36

        local _Players2 = game:GetService('Players')
        local _LocalPlayer5 = _Players2.LocalPlayer
        local _CurrentCamera2 = workspace.CurrentCamera
        local v40 = _LocalPlayer5
        local u41 = _LocalPlayer5.GetMouse(v40)

        local function u52()
            local _huge = math.huge
            local v43 = _Players2
            local v44, v45, v46 = ipairs(v43:GetPlayers())
            local v47 = nil

            while true do
                local v48

                v46, v48 = v44(v45, v46)

                if v46 == nil then
                    break
                end
                if v48 ~= _LocalPlayer5 and v48.Character and v48.Character:FindFirstChild('Head') then
                    local _Head = v48.Character.Head
                    local v50 = _CurrentCamera2:WorldToViewportPoint(_Head.Position)
                    local _Magnitude = (Vector2.new(u41.X, u41.Y) - Vector2.new(v50.X, v50.Y)).Magnitude

                    if v50.Z > 0 then
                        if _Magnitude < _huge then
                            v47 = _Head
                            _huge = _Magnitude
                        end
                    end
                end
            end

            return v47
        end

        local u53 = nil

        u53 = hookmetamethod(game, '__namecall', function(...)
            local v54 = {...}
            local v55 = (getnamecallmethod() == 'Raycast' and getgenv().SilentAim and true or false) and u52()

            if v55 then
                v54[3] = (v55.Position - v54[2]).Unit * 1000
            end

            return u53(unpack(v54))
        end)
    end,
})
