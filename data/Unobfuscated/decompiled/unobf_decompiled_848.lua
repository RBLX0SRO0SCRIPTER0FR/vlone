
local function u42()
    if not getgenv().KillerfishSetting then
        getgenv().KillerfishSetting = {
            KillerfishPower = 90,
            KillerfishNoCooldown = false,
        }
    end

    local _LocalPlayer = game:GetService('Players').LocalPlayer
    local u2 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()

    local function u4()
        local _Power = u2:FindFirstChild('Power')

        if not _Power then
            _Power = Instance.new('IntValue')
            _Power.Name = 'Power'
            _Power.Parent = u2
        end

        _Power.Value = getgenv().KillerfishSetting.KillerfishPower
    end

    u4()
    task.spawn(function()
        while task.wait(0.5) do
            u4()
        end
    end)
    game.StarterGui:SetCore('SendNotification', {
        Title = 'Made by KIET',
        Text = 'Have Fun:)',
        Icon = '',
        Duration = '10',
        Button1 = 'Ok:)',
    })
    game:GetService('Players')

    local _TweenService = game:GetService('TweenService')
    local _UserInputService = game:GetService('UserInputService')

    game:GetService('RunService')

    local _PlayerGui = _LocalPlayer:WaitForChild('PlayerGui')
    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Parent = _PlayerGui

    local u9 = {}
    local u10 = 0
    local _Sound = Instance.new('Sound')

    _Sound.SoundId = 'rbxassetid://10066936758'
    _Sound.Volume = 1
    _Sound.PlaybackSpeed = 1
    _Sound.Parent = _ScreenGui

    local _Sound2 = Instance.new('Sound')

    _Sound2.SoundId = 'rbxassetid://10066942189'
    _Sound2.Volume = 1
    _Sound2.PlaybackSpeed = 1
    _Sound2.Parent = _ScreenGui

    local function u17(p13, p14)
        if u9[p13] then
            u9[p13]:Cancel()
        end

        local u15 = _TweenService:Create(p13, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), p14)

        u9[p13] = u15

        local v16 = u15

        u15.Play(v16)
        u15.Completed:Connect(function()
            if u9[p13] == u15 then
                u9[p13] = nil
            end
        end)
    end

    function AddButton(p18, p19, p20, p21)
        u10 = u10 + 1

        local _Frame = Instance.new('Frame')

        _Frame.Size = UDim2.new(0.3, 0, 0.5, 0)
        _Frame.Position = p21
        _Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        _Frame.BackgroundTransparency = 1
        _Frame.Parent = _ScreenGui
        Instance.new('UIAspectRatioConstraint').Parent = _Frame

        local _ImageButton = Instance.new('ImageButton')

        _ImageButton.Name = p18 .. '_Button'
        _ImageButton.Size = UDim2.new(0.45, 0, 0.45, 0)
        _ImageButton.AnchorPoint = Vector2.new(0.5, 0.5)
        _ImageButton.Position = UDim2.new(0.5, 0, 0.5, 0)
        _ImageButton.BackgroundTransparency = 1
        _ImageButton.Image = 'rbxassetid://' .. p19
        _ImageButton.ImageColor3 = Color3.fromRGB(255, 255, 255)
        _ImageButton.ImageTransparency = 1
        _ImageButton.Parent = _Frame

        local _ImageLabel = Instance.new('ImageLabel')

        _ImageLabel.Name = p18 .. '_Label'
        _ImageLabel.Size = UDim2.new(0.65, 0, 0.65, 0)
        _ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        _ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
        _ImageLabel.BackgroundTransparency = 1
        _ImageLabel.Image = 'rbxassetid://' .. p20
        _ImageLabel.ImageColor3 = Color3.fromRGB(255, 255, 255)
        _ImageLabel.Parent = _ImageButton

        local u25 = UDim2.new(0.45, 0, 0.45, 0)
        local u26 = Color3.fromRGB(255, 255, 255)

        _ImageButton.MouseButton1Down:Connect(function()
            u17(_ImageButton, {
                Size = UDim2.new(0.45, -3, 0.45, -3),
                ImageColor3 = Color3.fromRGB(200, 200, 200),
            })
            u17(_ImageLabel, {
                ImageColor3 = Color3.fromRGB(117, 117, 117),
            })
            _Sound2:Stop()
            _Sound:Play()
        end)
        _ImageButton.MouseButton1Up:Connect(function()
            u17(_ImageButton, {
                Size = UDim2.new(0.45, 35, 0.45, 35),
                ImageColor3 = u26,
            })
            u17(_ImageLabel, {ImageColor3 = u26})
            task.delay(0.9, function()
                u17(_ImageButton, {
                    Size = u25,
                    ImageColor3 = u26,
                })
            end)
            _Sound:Stop()
            _Sound2:Play()
        end)
        _ImageButton.MouseLeave:Connect(function()
            u17(_ImageButton, {
                Size = u25,
                ImageColor3 = u26,
            })
            u17(_ImageLabel, {ImageColor3 = u26})
        end)

        return _ImageButton
    end

    local _HumanoidRootPart = (game.Players.LocalPlayer.Character or game.Players.LocalPlayer.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')

    local function u32(p28, p29)
        local _Sound3 = Instance.new('Sound')

        _Sound3.SoundId = 'rbxassetid://' .. p28
        _Sound3.Volume = p29
        _Sound3.Parent = _HumanoidRootPart

        local v31 = _Sound3

        _Sound3.Play(v31)
        _Sound3.Ended:Connect(function()
            _Sound3:Destroy()
        end)
    end

    local u33 = 0
    local u34 = 0.5

    local function u39()
        if getgenv().KillerfishSetting.KillerfishNoCooldown or tick() - u33 >= u34 then
            local _LookVector = workspace.CurrentCamera.CFrame.LookVector
            local _Unit = Vector3.new(_LookVector.X, 0, _LookVector.Z).Unit
            local v37 = {}
            local v38 = {
                Direction = Vector3.new(_Unit.X, 0.5, _Unit.Z).Unit,
                Force = u2:FindFirstChild('Power') and u2.Power.Value or getgenv().KillerfishSetting.KillerfishPower,
            }

            v37[1] = v38

            game:GetService('ReplicatedStorage').SelfKnockback:FireServer(unpack(v37))
            u32(8317474498, 1.5)

            u33 = tick()
        end
    end

    AddButton('TButton', '97166444', '104952241285295', UDim2.new(0.76, 0, 0.3, 0)).MouseButton1Click:Connect(u39)
    _UserInputService.InputBegan:Connect(function(p40, p41)
        if not p41 and p40.KeyCode == Enum.KeyCode.T then
            u39()
        end
    end)
end

task.spawn(function()
    while task.wait(1) do
        local _FishArea = workspace:FindFirstChild('FishArea')

        if _FishArea and _FishArea:FindFirstChild('fish') then
            local _fish = _FishArea.fish

            if _fish:FindFirstChild('ClickDetector') then
                _fish.ClickDetector:Destroy()
            end
            if not _fish:FindFirstChild('ClickDetector') then
                local _ClickDetector = Instance.new('ClickDetector')

                _ClickDetector.Parent = _fish

                _ClickDetector.MouseClick:Connect(function(p46)
                    if p46 == game.Players.LocalPlayer then
                        u42()

                        local _Lobby = workspace:FindFirstChild('Lobby')

                        if _Lobby then
                            _Lobby = workspace.Lobby:FindFirstChild('Teleport1')
                        end

                        local v48 = _Lobby and (p46.Character or p46.CharacterAdded:Wait()):FindFirstChild('HumanoidRootPart')

                        if v48 then
                            v48.CFrame = _Lobby.CFrame
                        end
                    end
                end)
            end
        end
    end
end)
