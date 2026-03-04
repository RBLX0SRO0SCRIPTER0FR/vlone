
local _LocalPlayer = game.Players.LocalPlayer
local _CoreGui = game:GetService('CoreGui')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')

if not _CoreGui:FindFirstChild('VylikUI') then
    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Name = 'VylikUI'
    _ScreenGui.ResetOnSpawn = false
    _ScreenGui.IgnoreGuiInset = true
    _ScreenGui.Parent = _CoreGui

    local _ImageLabel = Instance.new('ImageLabel')

    _ImageLabel.Name = 'Shadow'
    _ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    _ImageLabel.Size = UDim2.new(0, 375, 0, 285)
    _ImageLabel.Position = UDim2.new(0.5, 10, 0.5, 20)
    _ImageLabel.BackgroundTransparency = 1
    _ImageLabel.Image = 'rbxassetid://74771295424400'
    _ImageLabel.ImageTransparency = 0
    _ImageLabel.ImageColor3 = Color3.fromRGB(5, 5, 5)
    _ImageLabel.ZIndex = 0
    _ImageLabel.Parent = _ScreenGui

    local _Frame = Instance.new('Frame')

    _Frame.Size = UDim2.new(0, 230, 0, 200)
    _Frame.Position = UDim2.new(0.5, -105, 0.5, -80)
    _Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    _Frame.BackgroundTransparency = 0
    _Frame.BorderSizePixel = 0
    _Frame.Active = true
    _Frame.Draggable = false
    _Frame.Name = 'MainFrame'
    _Frame.ZIndex = 1
    _Frame.Parent = _ScreenGui
    Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 12)

    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(0, 120, 0, 35)
    _TextButton.Position = UDim2.new(1, -190, 0, 8)
    _TextButton.Text = 'Hide GUI'
    _TextButton.Font = Enum.Font.Gotham
    _TextButton.TextSize = 22
    _TextButton.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    _TextButton.TextColor3 = Color3.new(1, 1, 1)
    _TextButton.Parent = _ScreenGui
    Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 8)

    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Size = UDim2.new(0, 22.5, 0, 22.5)
    _TextButton2.Position = UDim2.new(1, -28, 0, 5)
    _TextButton2.Text = '\u{fffd}\u{fffd}\u{fe0f}'
    _TextButton2.Font = Enum.Font.Gotham
    _TextButton2.TextSize = 14
    _TextButton2.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    _TextButton2.TextColor3 = Color3.new(1, 1, 1)
    _TextButton2.Parent = _Frame
    Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 8)

    _TextButton2.MouseButton1Click:Connect(function()
        _ScreenGui:Destroy()
    end)

    local u9 = false

    _TextButton.MouseButton1Click:Connect(function()
        u9 = not u9
        _Frame.Visible = not u9
        _ImageLabel.Visible = not u9

        if not u9 then
            _Frame.Position = UDim2.new(0.5, -105, 0.5, -80)
            _ImageLabel.Position = UDim2.new(0.5, 10, 0.5, 20)
        end

        _TextButton.Text = u9 and 'Show GUI' or 'Hide GUI'
    end)

    local u10 = nil
    local u11 = nil
    local u12 = nil
    local u13 = nil
    local _UserInputService = game:GetService('UserInputService')

    _Frame.InputBegan:Connect(function(p15)
        if p15.UserInputType == Enum.UserInputType.MouseButton1 or p15.UserInputType == Enum.UserInputType.Touch then
            u10 = true
            u12 = p15.Position
            u13 = _Frame.Position

            p15.Changed:Connect(function()
                if p15.UserInputState == Enum.UserInputState.End then
                    u10 = false
                end
            end)
        end
    end)
    _Frame.InputChanged:Connect(function(p16)
        if p16.UserInputType == Enum.UserInputType.MouseMovement or p16.UserInputType == Enum.UserInputType.Touch then
            u11 = p16
        end
    end)
    _UserInputService.InputChanged:Connect(function(p17)
        if p17 == u11 and u10 then
            local v18 = p17.Position - u12

            _Frame.Position = UDim2.new(u13.X.Scale, u13.X.Offset + v18.X, u13.Y.Scale, u13.Y.Offset + v18.Y)
            _ImageLabel.Position = UDim2.new(0.5, _Frame.Position.X.Offset + 115, 0.5, _Frame.Position.Y.Offset + 100)
        end
    end)

    local function v22(p19, p20)
        local _TextButton3 = Instance.new('TextButton')

        _TextButton3.Size = UDim2.new(0, 200, 0, 35)
        _TextButton3.Position = UDim2.new(0.5, -100, 0, p20)
        _TextButton3.Text = p19
        _TextButton3.Font = Enum.Font.Gotham
        _TextButton3.TextSize = 20
        _TextButton3.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
        _TextButton3.TextColor3 = Color3.new(1, 1, 1)
        _TextButton3.Parent = _Frame
        Instance.new('UICorner', _TextButton3).CornerRadius = UDim.new(0, 10)

        return _TextButton3
    end

    local _AutoWinOFF = v22('Auto Win [OFF \u{274c}\u{fe0f}]', 35)
    local _GetFreeTools = v22('Get Free Tools', 80)
    local _GetGamepassTools = v22('Get Gamepass Tools', 125)
    local u26 = false

    _AutoWinOFF.MouseButton1Click:Connect(function()
        u26 = not u26
        _AutoWinOFF.Text = u26 and 'Auto Win [ON \u{2705}\u{fe0f}]' or 'Auto Win [OFF \u{274c}\u{fe0f}]'

        if u26 then
            task.spawn(function()
                while u26 and _ScreenGui.Parent do
                    task.wait(0.2)

                    local _Character = _LocalPlayer.Character
                    local _Fin = workspace:FindFirstChild('Fin')

                    if _Character and (_Character:FindFirstChild('HumanoidRootPart') and _Fin) then
                        _Character:MoveTo(_Fin.Position + Vector3.new(0, 3, 0))
                    end
                end
            end)
        end
    end)

    local u29 = {
        'Big Glove',
        'Long Glove',
        'MetallGlove',
    }

    _GetFreeTools.MouseButton1Click:Connect(function()
        task.spawn(function()
            local v30, v31, v32 = ipairs(u29)

            while true do
                local v33

                v32, v33 = v30(v31, v32)

                if v32 == nil then
                    break
                end

                _ReplicatedStorage:WaitForChild('Remotes'):WaitForChild('GiveFree'):FireServer(unpack({v33}))
                task.wait(0.15)
            end
        end)
    end)

    local u34 = {
        'Rainbow Carpet',
        'Admin Hammer',
        'Black Hole Slap Hand',
        'Das Ist Depricated',
        'Jump Coil',
        'Speed Coil',
        'Ultra Long Slap Hand',
    }

    _GetGamepassTools.MouseButton1Click:Connect(function()
        task.spawn(function()
            local v35, v36, v37 = ipairs(u34)

            while true do
                local v38

                v37, v38 = v35(v36, v37)

                if v37 == nil then
                    break
                end

                _ReplicatedStorage:WaitForChild('Remotes'):WaitForChild('GiveFree'):FireServer(unpack({v38}))
                task.wait(0.15)
            end
        end)
    end)

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Size = UDim2.new(1, 0, 0, 18)
    _TextLabel.Position = UDim2.new(0, 0, 1, -30)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Text = 'YouTube: VylikGylik Scripts'
    _TextLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
    _TextLabel.TextTransparency = 0.1
    _TextLabel.TextSize = 23
    _TextLabel.Font = Enum.Font.SourceSans
    _TextLabel.Parent = _Frame

    local _TextLabel2 = Instance.new('TextLabel')

    _TextLabel2.Size = UDim2.new(1, 0, 0, 18)
    _TextLabel2.Position = UDim2.new(0, -10, 1, -193)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Text = 'Anime Slap Tower'
    _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel2.TextTransparency = 0.1
    _TextLabel2.TextSize = 28.5
    _TextLabel2.FontFace = Font.new('rbxassetid://12187375716')
    _TextLabel2.Parent = _Frame
end
