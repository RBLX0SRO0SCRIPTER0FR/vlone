
local _UserInputService = game:GetService('UserInputService')

function isMobile()
    return _UserInputService.TouchEnabled or _UserInputService.GamepadEnabled
end

if isMobile() then
    print('User is on a mobile device')

    local _Players = game:GetService('Players')

    game:GetService('UserInputService')

    local _RunService = game:GetService('RunService')
    local _CoreGui = game:GetService('CoreGui')
    local _LocalPlayer = _Players.LocalPlayer
    local u6 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
    local _CurrentCamera = workspace.CurrentCamera
    local u8 = false
    local u9 = CFrame.new()
    local _RimHome = workspace:WaitForChild('Court'):WaitForChild('Rims'):WaitForChild('RimHome')
    local _RimAway = workspace:WaitForChild('Court'):WaitForChild('Rims'):WaitForChild('RimAway')
    local _ScreenGui = Instance.new('ScreenGui')
    local _Frame = Instance.new('Frame')
    local _UICorner = Instance.new('UICorner')
    local _TextButton = Instance.new('TextButton')
    local _UICorner2 = Instance.new('UICorner')
    local _TextLabel = Instance.new('TextLabel')
    local _TextButton2 = Instance.new('TextButton')
    local _UICorner3 = Instance.new('UICorner')

    _ScreenGui.Parent = _CoreGui
    _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _Frame.Parent = _ScreenGui
    _Frame.BackgroundColor3 = Color3.fromRGB(44, 62, 80)
    _Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame.BorderSizePixel = 0
    _Frame.Position = UDim2.new(0.5, -200, 0.5, -100)
    _Frame.Size = UDim2.new(0, 135, 0, 60)

    local u20 = _Frame
    local u21 = nil
    local u22 = nil
    local u23 = nil
    local u24 = nil

    local function u27(p25)
        local v26 = p25.Position - u23

        u20.Position = UDim2.new(u24.X.Scale, u24.X.Offset + v26.X, u24.Y.Scale, u24.Y.Offset + v26.Y)
    end

    u20.InputBegan:Connect(function(p28)
        if p28.UserInputType == Enum.UserInputType.MouseButton1 or p28.UserInputType == Enum.UserInputType.Touch then
            u21 = true
            u23 = p28.Position
            u24 = u20.Position

            p28.Changed:Connect(function()
                if p28.UserInputState == Enum.UserInputState.End then
                    u21 = false
                end
            end)
        end
    end)
    u20.InputChanged:Connect(function(p29)
        if p29.UserInputType == Enum.UserInputType.MouseMovement or p29.UserInputType == Enum.UserInputType.Touch then
            u22 = p29
        end
    end)
    game:GetService('UserInputService').InputChanged:Connect(function(p30)
        if p30 == u22 and u21 then
            u27(p30)
        end
    end)

    _UICorner.CornerRadius = UDim.new(0, 6)
    _UICorner.Parent = _Frame
    _TextButton.Parent = _Frame
    _TextButton.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
    _TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton.BorderSizePixel = 0
    _TextButton.Position = UDim2.new(0.164983228, 0, 0.377777874, 0)
    _TextButton.Size = UDim2.new(0, 90, 0, 28)
    _TextButton.Font = Enum.Font.ArialBold
    _TextButton.Text = 'Off'
    _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton.TextSize = 14
    _UICorner2.CornerRadius = UDim.new(0, 4)
    _UICorner2.Parent = _TextButton
    _TextLabel.Parent = _Frame
    _TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel.BorderSizePixel = 0
    _TextLabel.Size = UDim2.new(0, 135, 0, 22)
    _TextLabel.Font = Enum.Font.ArialBold
    _TextLabel.Text = 'Kirby.lol'
    _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.TextSize = 14
    _TextButton2.Parent = _Frame
    _TextButton2.BackgroundColor3 = Color3.fromRGB(192, 57, 43)
    _TextButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton2.BorderSizePixel = 0
    _TextButton2.Position = UDim2.new(0.881481469, 0, -0.166666672, 0)
    _TextButton2.Size = UDim2.new(0, 23, 0, 23)
    _TextButton2.Font = Enum.Font.ArialBold
    _TextButton2.Text = 'X'
    _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton2.TextScaled = true
    _TextButton2.TextSize = 14
    _TextButton2.TextWrapped = true

    _TextButton2.MouseButton1Click:Connect(function()
        _Frame:Destroy()
    end)

    _UICorner3.CornerRadius = UDim.new(0, 4)
    _UICorner3.Parent = _TextButton2

    local function u34()
        if u8 then
            local v31 = _LocalPlayer.Team and (_LocalPlayer.Team.Name == 'Home' and _RimHome) or _RimAway

            if v31 then
                local v32

                if v31:IsA('BasePart') then
                    v32 = v31.Position
                else
                    if not (v31:IsA('Model') and v31.PrimaryPart) then
                        warn('Could not get position of targetRim')

                        return
                    end

                    v32 = v31.PrimaryPart.Position
                end

                local _Position = _CurrentCamera.CFrame.Position

                _CurrentCamera.CFrame = CFrame.new(_Position, v32)
            end
        end
    end
    local function u35()
        u8 = not u8

        if u8 then
            u9 = _CurrentCamera.CFrame

            _RunService:BindToRenderStep('BasketFocus', Enum.RenderPriority.Camera.Value, u34)

            _TextButton.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
            _TextButton.Text = 'On'
        else
            _RunService:UnbindFromRenderStep('BasketFocus')

            _TextButton.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
            _TextButton.Text = 'Off'
        end
    end

    _TextButton.MouseButton1Click:Connect(function()
        u35()
    end)
    _LocalPlayer.CharacterAdded:Connect(function(p36)
        u6 = p36
    end)
else
    print('User is on a PC')

    local _Players2 = game:GetService('Players')
    local _UserInputService2 = game:GetService('UserInputService')
    local _RunService2 = game:GetService('RunService')
    local _LocalPlayer2 = _Players2.LocalPlayer
    local u41 = _LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()
    local _CurrentCamera2 = workspace.CurrentCamera
    local u43 = false
    local u44 = CFrame.new()
    local _RimHome2 = workspace:WaitForChild('Court'):WaitForChild('Rims'):WaitForChild('RimHome')
    local _RimAway2 = workspace:WaitForChild('Court'):WaitForChild('Rims'):WaitForChild('RimAway')

    local function u50()
        if u43 then
            local v47 = _LocalPlayer2.Team and (_LocalPlayer2.Team.Name == 'Home' and _RimHome2) or _RimAway2

            if v47 then
                local v48

                if v47:IsA('BasePart') then
                    v48 = v47.Position
                else
                    if not (v47:IsA('Model') and v47.PrimaryPart) then
                        warn('Could not get position of targetRim')

                        return
                    end

                    v48 = v47.PrimaryPart.Position
                end

                local _Position2 = _CurrentCamera2.CFrame.Position

                _CurrentCamera2.CFrame = CFrame.new(_Position2, v48)
            end
        end
    end
    local function u51()
        u43 = not u43

        if u43 then
            u44 = _CurrentCamera2.CFrame

            _RunService2:BindToRenderStep('BasketFocus', Enum.RenderPriority.Camera.Value, u50)
        else
            _RunService2:UnbindFromRenderStep('BasketFocus')
        end
    end

    _UserInputService2.InputBegan:Connect(function(p52, p53)
        if not p53 then
            if p52.KeyCode == Enum.KeyCode.G then
                u51()
            end
        end
    end)
    _LocalPlayer2.CharacterAdded:Connect(function(p54)
        u41 = p54
    end)
end
