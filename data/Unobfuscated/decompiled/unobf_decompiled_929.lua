
local _LocalPlayer = game.Players.LocalPlayer
local _PlayerGui = _LocalPlayer:FindFirstChild('PlayerGui')

if _PlayerGui then
    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.IgnoreGuiInset = true
    _ScreenGui.Parent = _PlayerGui

    local _ImageLabel = Instance.new('ImageLabel')

    _ImageLabel.Parent = _ScreenGui
    _ImageLabel.Size = UDim2.new(0, 0, 0, 0)
    _ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
    _ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    _ImageLabel.BackgroundTransparency = 1
    _ImageLabel.Image = 'rbxassetid://13879097036'
    _ImageLabel.ScaleType = Enum.ScaleType.Fit
    _ImageLabel.BorderSizePixel = 0
    _ImageLabel.ImageTransparency = 0

    local _Sound = Instance.new('Sound')

    _Sound.SoundId = 'rbxassetid://1592708450'
    _Sound.Parent = _LocalPlayer.Character or _LocalPlayer:WaitForChild('Character')

    _Sound:Play()

    local u6 = 1
    local u7 = 10
    local u8 = 0.7
    local u9 = 0.5

    task.spawn(function()
        local v10 = tick()

        while tick() - v10 < u6 do
            _ImageLabel.Rotation = _ImageLabel.Rotation + u7

            task.wait(0.01)
        end
    end)
    task.spawn(function()
        local v11 = tick()

        while tick() - v11 < u8 do
            local v12 = (tick() - v11) / u8 * 1.2

            _ImageLabel.Size = UDim2.new(v12, 0, v12, 0)

            if u9 <= v12 then
                local v13 = (v12 - u9) / (1.2 - u9)

                _ImageLabel.ImageTransparency = math.clamp(v13, 0, 1)
            end

            task.wait(0.01)
        end

        _ImageLabel.Size = UDim2.new(1.2, 0, 1.2, 0)
        _ImageLabel.ImageTransparency = 1
    end)
    task.delay(u6, function()
        _ScreenGui:Destroy()
    end)

    local _ScreenGui2 = Instance.new('ScreenGui')

    _ScreenGui2.IgnoreGuiInset = true
    _ScreenGui2.ResetOnSpawn = false
    _ScreenGui2.Parent = _PlayerGui

    local _Frame = Instance.new('Frame')

    _Frame.Parent = _ScreenGui2
    _Frame.Size = UDim2.new(1, 0, 1, 0)
    _Frame.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    _Frame.BackgroundTransparency = 0.4
    _Frame.ZIndex = 0

    local _UIGradient = Instance.new('UIGradient')

    _UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 60, 60)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(180, 0, 0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 60, 60)),
    })
    _UIGradient.Rotation = 0
    _UIGradient.Parent = _Frame

    task.spawn(function()
        while _Frame.Parent do
            _UIGradient.Rotation = (_UIGradient.Rotation + 1) % 360

            task.wait(0.02)
        end
    end)

    local _ImageLabel2 = Instance.new('ImageLabel')

    _ImageLabel2.Parent = _ScreenGui2
    _ImageLabel2.Size = UDim2.new(0, 0, 0, 0)
    _ImageLabel2.Position = UDim2.new(0.5, 0, 0.5, 0)
    _ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
    _ImageLabel2.BackgroundTransparency = 1
    _ImageLabel2.Image = 'rbxassetid://13879097036'
    _ImageLabel2.ScaleType = Enum.ScaleType.Fit
    _ImageLabel2.BorderSizePixel = 0
    _ImageLabel2.ImageTransparency = 0

    local _Sound2 = Instance.new('Sound')

    _Sound2.SoundId = 'rbxassetid://1592708450'
    _Sound2.Parent = _LocalPlayer.Character or _LocalPlayer:WaitForChild('Character')

    _Sound2:Play()

    local u19 = 4.2
    local u20 = 2
    local u21 = 0
    local u22 = 12
    local u23 = 0.2
    local u24 = 1.5

    task.spawn(function()
        local v25 = tick()

        while _ImageLabel2.Parent do
            if tick() - v25 >= u19 - u24 then
                u21 = math.max(u21 - u23, 0)
            else
                u21 = math.min(u21 + u23, u22)
            end

            _ImageLabel2.Rotation = _ImageLabel2.Rotation + u21

            task.wait(0.01)
        end
    end)
    task.spawn(function()
        local v26 = tick()

        while tick() - v26 < u20 do
            local v27 = (tick() - v26) / u20

            _ImageLabel2.Size = UDim2.new(v27, 0, v27, 0)

            task.wait(0.01)
        end

        _ImageLabel2.Size = UDim2.new(1, 0, 1, 0)
    end)
    task.spawn(function()
        task.wait(u19 - u24)

        local v28 = u24
        local v29 = tick()

        while tick() - v29 < v28 do
            local v30 = (tick() - v29) / v28

            _ImageLabel2.ImageTransparency = v30
            _Frame.BackgroundTransparency = 0.4 + v30 * 0.6
            _UIGradient.Transparency = NumberSequence.new(v30)

            task.wait(0.01)
        end
    end)
    task.delay(u19, function()
        _ScreenGui2:Destroy()
    end)
end
