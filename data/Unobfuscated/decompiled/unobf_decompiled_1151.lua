
local _LocalPlayer = game.Players.LocalPlayer

if _LocalPlayer then
    local _Tool = Instance.new('Tool')

    _Tool.Name = 'jerk off'
    _Tool.ToolTip = 'KHEN.CC!'
    _Tool.RequiresHandle = false

    local u3 = _Tool:Clone()

    _Tool.Parent = _LocalPlayer:WaitForChild('Backpack')

    local u4 = false
    local u5 = nil
    local u6 = nil
    local u7 = nil
    local _Character = _LocalPlayer.Character

    if _Character then
        _Character = _LocalPlayer.Character:FindFirstChildWhichIsA('Humanoid')
    end

    local function u9()
        if _LocalPlayer.Character then
            _Character = _LocalPlayer.Character:WaitForChild('Humanoid')
        end
    end

    if not _Character then
        u9()
    end
    if _Character then
        local function u10()
            u4 = false

            if u5 then
                u5:Stop()

                u5 = nil
            end
            if u6 then
                u6:Destroy()

                u6 = nil
            end

            u7 = nil
        end
        local function u12(p11)
            return p11:FindFirstChildOfClass('Humanoid').RigType == Enum.HumanoidRigType.R15
        end
        local function u16()
            if u4 then
                local v13 = u12(_LocalPlayer.Character)

                if not u5 then
                    local _Animation = Instance.new('Animation')

                    _Animation.AnimationId = v13 and 'rbxassetid://698251653' or 'rbxassetid://72042024'

                    local v15 = _Character:FindFirstChildOfClass('Animator') or _Character:FindFirstChildWhichIsA('AnimationController')

                    if not v15 then
                        v15 = Instance.new('Animator')
                        v15.Parent = _Character
                    end

                    u5 = v15:LoadAnimation(_Animation)
                end
                if u5 then
                    u5:Play()
                    u5:AdjustSpeed(v13 and 0.7 or 0.65)

                    u5.TimePosition = 0.6

                    while u5 and u5.IsPlaying and u5.TimePosition < (v13 and 0.65 or 0.7) do
                        task.wait(0.1)
                    end

                    u5:Stop()

                    u5 = nil
                end
            end
        end
        local function u19()
            if _LocalPlayer.Character then
                local _Head = _LocalPlayer.Character:FindFirstChild('Head')

                if _Head then
                    u6 = Instance.new('BillboardGui')
                    u6.Parent = _Head
                    u6.Size = UDim2.new(4, 0, 1, 0)
                    u6.StudsOffset = Vector3.new(0, 3, 0)
                    u6.AlwaysOnTop = true

                    local _TextLabel = Instance.new('TextLabel')

                    _TextLabel.Parent = u6
                    _TextLabel.Size = UDim2.new(1, 0, 1, 0)
                    _TextLabel.BackgroundTransparency = 1
                    _TextLabel.Text = "I'm Horney..."
                    _TextLabel.TextColor3 = Color3.new(1, 1, 1)
                    _TextLabel.TextScaled = true
                    _TextLabel.Font = Enum.Font.GothamBlack
                end
            else
                return
            end
        end

        (function()
            local _ScreenGui = Instance.new('ScreenGui')

            _ScreenGui.Parent = _LocalPlayer.PlayerGui
            _ScreenGui.Name = 'IntroGui'

            local _TextLabel2 = Instance.new('TextLabel')

            _TextLabel2.Parent = _ScreenGui
            _TextLabel2.Size = UDim2.new(0.8, 0, 0.4, 0)
            _TextLabel2.Position = UDim2.new(0.1, 0, -0.4, 0)
            _TextLabel2.BackgroundTransparency = 1
            _TextLabel2.Text = 'by khen.cc'
            _TextLabel2.TextColor3 = Color3.new(1, 1, 1)
            _TextLabel2.TextScaled = true
            _TextLabel2.Font = Enum.Font.GothamBlack
            _TextLabel2.TextTransparency = 1

            local _TweenService = game:GetService('TweenService')
            local v23 = TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)
            local v24 = {
                Position = UDim2.new(0.1, 0, 0.3, 0),
                TextTransparency = 0,
            }
            local v25 = _TweenService
            local v26 = _TweenService.Create(v25, _TextLabel2, v23, v24)

            v26:Play()
            v26.Completed:Connect(function()
                task.wait(1)

                local v27 = _TweenService:Create(_TextLabel2, TweenInfo.new(0.7, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0), {TextTransparency = 1})

                v27:Play()
                v27.Completed:Connect(function()
                    _ScreenGui:Destroy()
                end)
            end)
        end)()
        _LocalPlayer.CharacterAdded:Connect(function(_)
            u9()

            local _Backpack = _LocalPlayer:WaitForChild('Backpack')

            task.wait(0.1)

            if not _Backpack:FindFirstChild('jerk off') then
                local v29 = u3:Clone()

                v29.Parent = _Backpack

                v29.Equipped:Connect(function()
                    u4 = true

                    u19()
                end)
                v29.Unequipped:Connect(u10)
                v29.Activated:Connect(function()
                    if u4 then
                        u16()
                    end
                end)
            end
        end)
        _Tool.Equipped:Connect(function()
            u4 = true

            u19()
        end)
        _Tool.Unequipped:Connect(u10)
        _Character.Died:Connect(u10)
        _Tool.Activated:Connect(function()
            if u4 then
                u16()
            end
        end)
        print('khen.cc')
    end
else
    return
end
