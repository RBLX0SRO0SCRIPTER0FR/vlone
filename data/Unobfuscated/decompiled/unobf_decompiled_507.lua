
getgenv().Ceplex = {
    Camlock = {
        Enabled = true,
        HitPart = 'Head',
        AirPart = 'LowerTorso',
        Prediction = 0.12588,
        Smoothness = 0.046,
        ShakeAmount = 0,
        AirPrediction = 0.14,
        AirSmoothness = 0.13,
        AutoPrediction = false,
    },
    TargetAim = {
        Enabled = true,
        TargetPart = 'UpperTorso',
        AirPartEnabled = true,
        AirPart = 'Head',
        Prediction = 0.12588,
        AirPrediction = 0.15,
        AirSmoothness = 0.13,
        UseHitChance = true,
        HitChance = 100,
    },
    Offsets = {
        Enabled = false,
        Jump = -1.9,
        Fall = 0.9,
    },
    Check = {KnockOut = false},
    Easing = {
        EasingStyle = Enum.EasingStyle.Elastic,
        EasingDirection = Enum.EasingDirection.In,
    },
}

loadstring(game:HttpGet('https://raw.githubusercontent.com/Pixeluted/adoniscries/main/Source.lua', true))()
assert(getrawmetatable)

grm = getrawmetatable(game)

setreadonly(grm, false)

old = grm.__namecall
grm.__namecall = newcclosure(function(p1, ...)
    local v2 = {...}

    if tostring(v2[1]) ~= 'TeleportDetect' then
        if tostring(v2[1]) ~= 'CHECKER_1' then
            if tostring(v2[1]) ~= 'CHECKER' then
                if tostring(v2[1]) ~= 'GUI_CHECK' then
                    if tostring(v2[1]) ~= 'OneMoreTime' then
                        if tostring(v2[1]) ~= 'checkingSPEED' then
                            if tostring(v2[1]) ~= 'BANREMOTE' then
                                if tostring(v2[1]) ~= 'PERMAIDBAN' then
                                    if tostring(v2[1]) ~= 'KICKREMOTE' then
                                        if tostring(v2[1]) ~= 'BR_KICKPC' then
                                            if tostring(v2[1]) ~= 'BR_KICKMOBILE' then
                                                return old(p1, ...)
                                            end
                                        end
                                    else
                                        return
                                    end
                                else
                                    return
                                end
                            else
                                return
                            end
                        else
                            return
                        end
                    else
                        return
                    end
                else
                    return
                end
            else
                return
            end
        else
            return
        end
    else
        return
    end
end)

local _ = getgenv().Ceplex
local u3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/ICantTapp/Ilikecorn/refs/heads/main/Library.lua'))()

loadstring(game:HttpGet('https://raw.githubusercontent.com/LionTheGreatRealFrFr/MobileLinoriaLib/main/addons/SaveManager.lua'))()
loadstring(game:HttpGet('https://raw.githubusercontent.com/LionTheGreatRealFrFr/MobileLinoriaLib/refs/heads/main/addons/ThemeManager.lua'))()

local v4 = u3

u3.Notify(v4, 'Ceplex Executed')
wait(1)

local v5 = u3

u3.Notify(v5, 'Ceplex Loading')
wait(1)

local v6 = u3

u3.Notify(v6, 'Ceplex Loaded Successfully')
wait(0)

local v7 = u3
local v8 = u3.CreateWindow(v7, {
    Title = 'Ceplex ( 0.0.2b )',
    Center = true,
    AutoShow = true,
    Size = UDim2.new(0, 400, 0, 400),
})
local v9 = {
    Main = v8:AddTab('Aim'),
    ['@xd1p'] = v8:AddTab('@xd1p'),
}
local v10 = u3

u3.SetWatermarkVisibility(v10, true)

local u11 = tick()
local u12 = 0
local u13 = 60
local u15 = game:GetService('RunService').RenderStepped:Connect(function()
    u12 = u12 + 1

    if tick() - u11 >= 1 then
        u13 = u12
        u11 = tick()
        u12 = 0
    end

    local _HMS = os.date('%H:%M:%S')

    u3:SetWatermark(('Ceplex | %s Frame Rate | %s Ping | Time: %s'):format(math.floor(u13), math.floor(game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValue()), _HMS))
end)
local v16 = u3

u3.OnUnload(v16, function()
    u15:Disconnect()
    print('Unloaded!')

    u3.Unloaded = true
end)

local _CamlockAssist = v9.Main:AddLeftGroupbox('Camlock Assist')
local _TargetAssist = v9.Main:AddRightGroupbox('Target Assist')
local _Air = v9.Main:AddLeftGroupbox('Air')
local _Offsets = v9.Main:AddRightGroupbox('Offsets')

_CamlockAssist:AddToggle('Enable Camlock', {
    Text = 'Enable Assist Camlock',
    Default = true,
    Tooltip = 'Toggle',
    Callback = function(p21)
        Ceplex.Camlock.Enabled = p21
    end,
})
_CamlockAssist:AddToggle('Enable Auto Prediction', {
    Text = 'Enable Auto Prediction',
    Default = false,
    Tooltip = 'Enable',
    Callback = function(p22)
        getgenv().Ceplex.Camlock.AutoPrediction = p22
    end,
})
_CamlockAssist:AddInput('Prediction', {
    Default = 'Prediction',
    Numeric = true,
    Finished = false,
    Text = 'Prediction',
    Tooltip = 'Change Prediction for Camlock',
    Placeholder = '0.1482',
    Callback = function(p23)
        getgenv().Ceplex.Camlock.Prediction = p23
    end,
})
_CamlockAssist:AddInput('Smoothness', {
    Default = 'Smoothness',
    Numeric = true,
    Finished = false,
    Text = 'Smoothness',
    Tooltip = 'Change Smoothness for Camlock',
    Placeholder = '0.19',
    Callback = function(p24)
        getgenv().Ceplex.Camlock.Smoothness = p24
    end,
})
_CamlockAssist:AddInput('Shake', {
    Default = 'Shake',
    Numeric = true,
    Finished = false,
    Text = 'Shake',
    Tooltip = 'Change Shake for Camlock',
    Placeholder = '0.1482',
    Callback = function(p25)
        getgenv().Ceplex.Camlock.ShakeAmount = p25
    end,
})
_CamlockAssist:AddDropdown('Hit Part', {
    Values = {
        'Head',
        'UpperTorso',
        'HumanoidRootPart',
        'LowerTorso',
        'LeftUpperArm',
        'RightUpperArm',
        'LeftLeg',
        'RightLeg',
    },
    Default = 1,
    Multi = false,
    Text = 'Hit-Part',
    Tooltip = 'Choose the Hit Part for Camlock',
    Callback = function(p26)
        getgenv().Ceplex.Camlock.HitPart = p26
    end,
})
_CamlockAssist:AddButton('Load Toggle Button', function()
    LoadButton()
end)
_CamlockAssist:AddButton('Load Tool', function()
    LoadTool()
end)
_TargetAssist:AddToggle('Enable Target Lock', {
    Text = 'Enable Assist Target',
    Default = true,
    Tooltip = 'Toggle',
    Callback = function(p27)
        getgenv().Ceplex.TargetAim.Enabled = p27
    end,
})
_TargetAssist:AddInput('Prediction', {
    Default = 'Prediction',
    Numeric = true,
    Finished = false,
    Text = 'Prediction',
    Tooltip = 'Change Prediction for Target',
    Placeholder = '0.1482',
    Callback = function(p28)
        getgenv().Ceplex.TargetAim.Prediction = p28
    end,
})
_TargetAssist:AddDropdown('Hit Part', {
    Values = {
        'Head',
        'UpperTorso',
        'HumanoidRootPart',
        'LowerTorso',
        'LeftUpperArm',
        'RightUpperArm',
        'LeftLeg',
        'RightLeg',
    },
    Default = 1,
    Multi = false,
    Text = 'Hit-Part',
    Tooltip = 'Choose the Hit Part for Camlock',
    Callback = function(p29)
        getgenv().Ceplex.TargetAim.TargetPart = p29
    end,
})
_Air:AddInput('Air Prediction', {
    Default = 'Air Prediction',
    Numeric = true,
    Finished = false,
    Text = 'Air Prediction',
    Tooltip = 'Change Air Prediction for Camlock and Target',
    Placeholder = '0.1',
    Callback = function(p30)
        getgenv().Ceplex.Camlock.AirPrediction = p30
        getgenv().Ceplex.TargetAim.AirPrediction = p30
    end,
})
_Air:AddInput('Air Smoothness', {
    Default = 'Air Smoothness',
    Numeric = true,
    Finished = false,
    Text = 'Air Smoothness',
    Tooltip = 'Change Smoothness for Camlock and Target',
    Placeholder = '0.1',
    Callback = function(p31)
        getgenv().Ceplex.Camlock.AirSmoothness = p31
        getgenv().Ceplex.TargetAim.AirSmoothness = p31
    end,
})
_Offsets:AddToggle('Enable Offset', {
    Text = 'Enable Offsets',
    Default = false,
    Tooltip = 'Toggle',
    Callback = function(p32)
        getgenv().Ceplex.Offsets.Enabled = p32
    end,
})
_Offsets:AddInput('Jump Offsets', {
    Default = 'Jump Offsets',
    Numeric = true,
    Finished = false,
    Text = 'Jump Offets',
    Tooltip = 'Change Jump Offsets for Camlock and Target',
    Placeholder = '0.33',
    Callback = function(p33)
        getgenv().Ceplex.Offsets.Jump = p33
    end,
})
_Offsets:AddInput('Fall Offsets', {
    Default = 'Fall Offsets',
    Numeric = true,
    Finished = false,
    Text = 'Fall Offets',
    Tooltip = 'Change Fall Offsets for Camlock and Target',
    Placeholder = '0.3',
    Callback = function(p34)
        getgenv().Ceplex.Offsets.Fall = p34
    end,
})

local u35 = {
    [2788229376] = {
        Remote = 'MainEvent',
        Argument = 'UpdateMousePosI2',
    },
    [12238627497] = {
        Remote = 'MainEvent',
        Argument = 'UpdateMousePos',
    },
    [5602055394] = {
        Remote = 'MAINEVENT',
        Argument = 'MousePos',
    },
    [17403265390] = {
        Remote = 'MAINEVENT',
        Argument = 'MOUSE',
    },
    [17403166075] = {
        Remote = 'MAINEVENT',
        Argument = 'MOUSE',
    },
    [18111448661] = {
        Remote = 'MAINEVENT',
        Argument = 'MOUSE',
    },
    [15186202290] = {
        Remote = 'MAINEVENT',
        Argument = 'MOUSE',
    },
    [11143225577] = {
        Remote = 'MainEvent',
        Argument = 'UpdateMousePos',
    },
    [15763494605] = {
        Remote = 'MAINEVENT',
        Argument = 'MOUSE',
    },
    [125825216602676] = {
        Remote = 'MAINEVENT',
        Argument = 'MOUSE',
    },
    [15166543806] = {
        Remote = 'MAINEVENT',
        Argument = 'MoonUpdateMousePos',
    },
    [17897702920] = {
        Remote = 'MainEvent',
        Argument = 'UpdateMousePos',
    },
    [16033173781] = {
        Remote = 'MainEvent',
        Argument = 'UpdateMousePosI2',
    },
    [7213786345] = {
        Remote = 'MainEvent',
        Argument = 'UpdateMousePosI2',
    },
    [9825515356] = {
        Remote = 'MainEvent',
        Argument = 'MousePosUpdate',
    },
    [16859411452] = {
        Remote = 'MainEvent',
        Argument = 'UpdateMousePos',
    },
    [117734153242642] = {
        Remote = 'MainEvent',
        Argument = 'UpdateMousePos',
    },
    [14277620939] = {
        Remote = 'MainEvent',
        Argument = 'UpdateMousePos',
    },
    [17344804827] = {
        Remote = 'MainEvent',
        Argument = 'UpdateMousePos',
    },
}
local _LocalPlayer = game.Players.LocalPlayer
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _Workspace = game:GetService('Workspace')

game:GetService('TweenService')

local _StarterGui = game:GetService('StarterGui')
local _ = game:GetService('Workspace').CurrentCamera
local _LocalPlayer2 = _Players.LocalPlayer
local _CurrentCamera = _Workspace.CurrentCamera
local u43 = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
local u44 = false
local u45 = nil
local u46 = nil

function Notify(p47)
    _StarterGui:SetCore('SendNotification', {
        Title = 'Notifications',
        Text = p47,
        Duration = 5,
    })
end

if getgenv().Loaded ~= true then
    getgenv().Loaded = true

    local function u48()
        if Ceplex.Camlock.Enabled then
            u44 = not u44

            if u44 then
                u45 = getClosest()
                u46 = u45

                if u45 then
                    if Ceplex.Camlock.Enabled then
                        u3:Notify('CamLock: Locked onto ' .. tostring(u45.Name), 5)
                    end
                    if Ceplex.TargetAim.Enabled then
                        u3:Notify('Target: Locked onto ' .. tostring(u46.Name), 5)
                    end
                else
                    if Ceplex.Camlock.Enabled then
                        u3:Notify('CamLock: No Enemy Found In FOV', 5)
                    end
                    if Ceplex.TargetAim.Enabled then
                        u3:Notify('Target: No Enemy Found In FOV', 5)
                    end
                end
            else
                u45 = nil
                u46 = nil

                if Ceplex.Camlock.Enabled then
                    u3:Notify('CamLock: Unlocked!', 5)
                end
                if Ceplex.TargetAim.Enabled then
                    u3:Notify('Target: Unlocked!', 5)
                end
            end
        elseif not Ceplex.Camlock.Enabled then
            u3:Notify('CamLock Is Not Enabled', 5)
        end
    end

    local _Circle = Drawing.new('Circle')

    _Circle.Filled = false
    _Circle.Transparency = 1
    _Circle.Thickness = 1
    _Circle.Color = Color3.fromRGB(255, 255, 255)
    _Circle.NumSides = 1000

    function LoadButton()
        local _ScreenGui = Instance.new('ScreenGui')
        local _ImageButton = Instance.new('ImageButton')

        _ScreenGui.Name = 'CamlockGui'
        _ScreenGui.Parent = _LocalPlayer2:WaitForChild('PlayerGui')
        _ScreenGui.ResetOnSpawn = false
        _ImageButton.Size = UDim2.new(0, 100, 0, 100)
        _ImageButton.Position = UDim2.new(0.5, -55, 0.5, -25)
        _ImageButton.BackgroundColor3 = Color3.fromRGB(0, 0, 255)
        _ImageButton.BackgroundTransparency = 1
        _ImageButton.Image = 'rbxassetid://82797902625849'
        _ImageButton.Parent = _ScreenGui
        _ImageButton.Active = true
        _ImageButton.Draggable = true

        local _UICorner = Instance.new('UICorner')

        _UICorner.CornerRadius = UDim.new(0.2, 0)
        _UICorner.Parent = _ImageButton

        local u53 = false
        local u54 = nil
        local u55 = nil

        _ImageButton.InputBegan:Connect(function(p56)
            if p56.UserInputType == Enum.UserInputType.MouseButton1 or p56.UserInputType == Enum.UserInputType.Touch then
                u53 = true
                u54 = p56.Position
                u55 = _ImageButton.Position

                p56.Changed:Connect(function()
                    if p56.UserInputState == Enum.UserInputState.End then
                        u53 = false
                    end
                end)
            end
        end)

        local _UICorner2 = Instance.new('UICorner')

        _UICorner2.CornerRadius = UDim.new(0.2, 0)
        _UICorner2.Parent = _ImageButton

        _ImageButton.MouseButton1Click:Connect(function()
            u48()
        end)
    end

    local u58 = nil

    function LoadTool()
        u58 = Instance.new('Tool')
        u58.RequiresHandle = false
        u58.Name = 'Lock Tool'
        u58.Parent = _LocalPlayer.Backpack
    end

    local _LocalPlayer3 = game.Players.LocalPlayer;

    (function()
        _LocalPlayer3.CharacterAdded:Connect(onCharacterAdded)
    end)()
    _LocalPlayer3.CharacterRemoving:Connect(function()
        u58.Parent = game.Players.LocalPlayer.Backpack
    end)

    function update()
        if _Circle then
            _Circle.Radius = 20
            _Circle.Visible = false
            _Circle.Position = u43
        end
    end
    function getClosest()
        local _huge = math.huge
        local v61, v62, v63 = pairs(game.Players:GetPlayers())
        local v64 = nil

        while true do
            local v65

            v63, v65 = v61(v62, v63)

            if v63 == nil then
                break
            end
            if v65 ~= _LocalPlayer2 then
                local _Character = v65.Character

                if _Character and (_Character:FindFirstChild('Humanoid') and _Character.Humanoid.Health > 0) then
                    local v67 = _Character:FindFirstChild(getgenv().Ceplex.Camlock.HitPart) or (_Character:FindFirstChild('Head') or _Character.PrimaryPart)

                    if v67 then
                        local v68 = _CurrentCamera:WorldToViewportPoint(v67.Position)
                        local _magnitude = (Vector2.new(v68.X, v68.Y) - u43).magnitude

                        if _Circle.Visible then
                            if _magnitude < _Circle.Radius then
                                if _magnitude < _huge then
                                    v64 = v65
                                    _huge = _magnitude
                                end
                            end
                        elseif _magnitude < _huge then
                            v64 = v65
                            _huge = _magnitude
                        end
                    end
                end
            end
        end

        return v64
    end

    if u58 then
        u58.Activated:Connect(function()
            if Ceplex.Camlock.Enabled then
                if u44 then
                    u44 = false
                    u45 = nil
                    u46 = nil
                else
                    u45 = getClosest()
                    u46 = u45

                    if u45 then
                        u44 = true

                        Notify('CamLock: Locked Onto: ' .. tostring(u45.Character.Humanoid.DisplayName))
                    else
                        Notify('No Enemy In FOV!')
                    end
                end
            end
        end)
    end

    function isVictimKOd(p70)
        local _BodyEffects = p70.Character:FindFirstChild('BodyEffects')

        if _BodyEffects then
            _BodyEffects = p70.Character.BodyEffects['K.O'].Value
        end

        return _BodyEffects
    end
    function isVictimHealthZero(p72)
        return p72.Character.Humanoid.Health <= 0
    end

    _RunService.RenderStepped:Connect(function()
        update()

        local v73 = Ceplex.Camlock.Enabled and (u44 and u45) and (u45.Character:FindFirstChild(getgenv().Ceplex.Camlock.HitPart) or (u45.Character:FindFirstChild('Head') or u45.Character.PrimaryPart))

        if v73 then
            local v74 = Ceplex.Check.KnockOut and u45.Character:FindFirstChild('BodyEffects')

            if v74 then
                v74 = u45.Character.BodyEffects['K.O'].Value
            end

            local _KnockOut = Ceplex.Check.KnockOut

            if _KnockOut then
                _KnockOut = isVictimHealthZero(u45)
            end
            if v74 or _KnockOut then
                u44 = false
                u45 = nil

                Notify('SMOKING ON YO GRAVE \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')
            else
                local v76 = Vector3.new(math.random(-getgenv().Ceplex.Camlock.ShakeAmount, getgenv().Ceplex.Camlock.ShakeAmount), math.random(-getgenv().Ceplex.Camlock.ShakeAmount, getgenv().Ceplex.Camlock.ShakeAmount), math.random(-getgenv().Ceplex.Camlock.ShakeAmount, getgenv().Ceplex.Camlock.ShakeAmount)) * 0.1
                local v77 = CFrame.new(_CurrentCamera.CFrame.p, v73.Position + Vector3.new(u45.Character.HumanoidRootPart.Velocity.X, u45.Character.HumanoidRootPart.AssemblyAngularVelocity.Y * 0.5, u45.Character.HumanoidRootPart.Velocity.Z) * getgenv().Ceplex.Camlock.Prediction) + v76

                _CurrentCamera.CFrame = _CurrentCamera.CFrame:Lerp(v77, getgenv().Ceplex.Camlock.Smoothness, getgenv().Ceplex.Easing.EasingStyle, getgenv().Ceplex.Easing.EasingDirection)
            end
        end
    end);
    (function()
        return u35[game.PlaceId] or {
            Remote = 'MainEvent',
            Argument = 'UpdateMousePos',
        }
    end)()

    local v78 = getrawmetatable(game)
    local ___namecall = v78.__namecall

    setreadonly(v78, false)

    v78.__namecall = newcclosure(function(p80, ...)
        local v81 = {...}
        local v82 = getnamecallmethod()

        if not checkcaller() and (v82 == 'FireServer' and Ceplex.TargetAim.Enabled) then
            local v83, v84, v85 = ipairs(v81)

            while true do
                local v86

                v85, v86 = v83(v84, v85)

                if v85 == nil then
                    break
                end
                if typeof(v86) == 'Vector3' and (u46 and u46.Character) then
                    local v87 = u46.Character[Ceplex.TargetAim.TargetPart]

                    if v87 then
                        v81[v85] = v87.Position + v87.Velocity * Ceplex.TargetAim.Prediction + Vector3.new(0, Ceplex.Offsets.Jump, 0)

                        return ___namecall(p80, unpack(v81))
                    end
                end
            end
        end

        return ___namecall(p80, ...)
    end)

    setreadonly(v78, true)

    local v88 = aimPart.Position + u45.Character.HumanoidRootPart.Velocity * Ceplex.Camlock.Prediction

    if getgenv().Ceplex.Offsets.Enabled and humanoid then
        if humanoid:GetState() ~= Enum.HumanoidStateType.Jumping then
            if humanoid:GetState() == Enum.HumanoidStateType.Freefall then
                local _ = v88 + Vector3.new(0, getgenv().Ceplex.Offsets.Fall, 0)
            end
        else
            local _ = v88 + Vector3.new(0, getgenv().Ceplex.Offsets.Jump, 0)
        end
    end
    if Ceplex.TargetAim.UseHitChance and (Ceplex.TargetAim.Enabled and u46) then
        (function()
            local v89 = 100 - (game.Workspace:FindFirstChild(Ceplex.TargetAim.TargetPart).Position - Vector3.new(0, 0, 0)).Magnitude / 10 * 10

            return math.clamp(v89, 0, 100) * (Ceplex.TargetAim.HitChance / 100)
        end)()
    end

    local v90 = next
    local v91, v92 = getconnections(workspace.CurrentCamera.Changed)

    while true do
        local v93

        v92, v93 = v90(v91, v92)

        if v92 == nil then
            break
        end

        task.wait()
        v93:Disable()
    end

    local v94 = next
    local v95, v96 = getconnections(workspace.CurrentCamera:GetPropertyChangedSignal('CFrame'))

    while true do
        local v97

        v96, v97 = v94(v95, v96)

        if v96 == nil then
            break
        end

        task.wait()
        v97:Disable()
    end
    while task.wait() do
        if getgenv().Ceplex.Camlock.Enabled and getgenv().Ceplex.Camlock.AutoPrediction then
            local v98 = game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValueString()
            local v99 = string.split(v98, '(')
            local v100 = tonumber(v99[1])

            if v100 < 200 then
                getgenv().Ceplex.Camlock.Prediction = 0.1973432432343325
            elseif v100 < 150 then
                getgenv().Ceplex.Camlock.Prediction = 0.1922
            elseif v100 < 90 then
                getgenv().Ceplex.Camlock.Prediction = 0.16
            elseif v100 < 80 then
                getgenv().Ceplex.Camlock.Prediction = 0.169
            elseif v100 < 70 then
                getgenv().Ceplex.Camlock.Prediction = 0.1355
            elseif v100 < 50 then
                getgenv().Ceplex.Camlock.Prediction = 0.125
            elseif v100 < 40 then
                getgenv().Ceplex.Camlock.Prediction = 0.12
            elseif v100 < 30 then
                getgenv().Ceplex.Camlock.Prediction = 0.12
            end
        end
    end
else
    Notify('YOU ALREADY LOAD THE BEST SCRIPT')
end
