
local _LocalPlayer = game:GetService('Players').LocalPlayer
local u2 = 34479814

local function u18()
    local u3 = 'Devinja89'

    pcall(function()
        local _FollowGui = _LocalPlayer:WaitForChild('PlayerGui'):FindFirstChild('FollowGui')

        if _FollowGui then
            _FollowGui:Destroy()
        end
    end)

    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Name = 'FollowGui'
    _ScreenGui.ResetOnSpawn = false
    _ScreenGui.IgnoreGuiInset = true
    _ScreenGui.Parent = _LocalPlayer:WaitForChild('PlayerGui')

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Size = UDim2.new(0, 360, 0, 30)
    _TextLabel.Position = UDim2.new(0.5, 0, 0.5, -95)
    _TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    _TextLabel.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    _TextLabel.BackgroundTransparency = 0.25
    _TextLabel.Text = 'Follow my friend and join my group to open script'
    _TextLabel.Font = Enum.Font.GothamBold
    _TextLabel.TextSize = 18
    _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.TextStrokeTransparency = 0.2
    _TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel.Parent = _ScreenGui
    Instance.new('UICorner', _TextLabel).CornerRadius = UDim.new(0, 10)

    local _Frame = Instance.new('Frame')

    _Frame.Size = UDim2.new(0, 340, 0, 140)
    _Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    _Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    _Frame.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
    _Frame.BorderSizePixel = 0
    _Frame.Parent = _ScreenGui
    Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 14)

    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(0, 24, 0, 24)
    _TextButton.Position = UDim2.new(1, -28, 0, 4)
    _TextButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    _TextButton.Text = 'X'
    _TextButton.Font = Enum.Font.GothamBold
    _TextButton.TextSize = 14
    _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton.Parent = _Frame
    Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 6)

    _TextButton.MouseButton1Click:Connect(function()
        _ScreenGui:Destroy()
    end)

    local _ImageLabel = Instance.new('ImageLabel')

    _ImageLabel.Size = UDim2.new(0, 80, 0, 80)
    _ImageLabel.Position = UDim2.new(0, 15, 0.5, -40)
    _ImageLabel.BackgroundTransparency = 1
    _ImageLabel.Image = 'https://www.roblox.com/headshot-thumbnail/image?userId=' .. 6027385792 .. '&width=100&height=100&format=png'
    _ImageLabel.Parent = _Frame

    local _TextLabel2 = Instance.new('TextLabel')

    _TextLabel2.Size = UDim2.new(1, -110, 0, 25)
    _TextLabel2.Position = UDim2.new(0, 110, 0, 5)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Text = 'group on my roblox profile: FaDhenGaming'
    _TextLabel2.Font = Enum.Font.GothamSemibold
    _TextLabel2.TextSize = 17
    _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel2.Parent = _Frame

    local _TextBox = Instance.new('TextBox')

    _TextBox.Size = UDim2.new(1, -120, 0, 30)
    _TextBox.Position = UDim2.new(0, 110, 0, 30)
    _TextBox.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
    _TextBox.Text = u3
    _TextBox.Font = Enum.Font.Gotham
    _TextBox.TextSize = 16
    _TextBox.TextColor3 = Color3.fromRGB(20, 20, 20)
    _TextBox.ClearTextOnFocus = false

    pcall(function()
        _TextBox.TextEditable = false
    end)

    _TextBox.Parent = _Frame
    Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 8)

    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Size = UDim2.new(1, -120, 0, 28)
    _TextButton2.Position = UDim2.new(0, 110, 0, 66)
    _TextButton2.BackgroundColor3 = Color3.fromRGB(0, 145, 255)
    _TextButton2.Text = 'Copy Username'
    _TextButton2.Font = Enum.Font.GothamBold
    _TextButton2.TextSize = 15
    _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton2.Parent = _Frame
    Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 8)

    local _TextButton3 = Instance.new('TextButton')

    _TextButton3.Size = UDim2.new(1, -120, 0, 28)
    _TextButton3.Position = UDim2.new(0, 110, 0, 100)
    _TextButton3.BackgroundColor3 = Color3.fromRGB(30, 200, 100)
    _TextButton3.Text = 'Open Script'
    _TextButton3.Font = Enum.Font.GothamBold
    _TextButton3.TextSize = 15
    _TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton3.Parent = _Frame
    Instance.new('UICorner', _TextButton3).CornerRadius = UDim.new(0, 8)

    local function v17(p14, p15, p16)
        p14.MouseEnter:Connect(function()
            p14.BackgroundColor3 = p16
        end)
        p14.MouseLeave:Connect(function()
            p14.BackgroundColor3 = p15
        end)
    end

    v17(_TextButton2, Color3.fromRGB(0, 145, 255), Color3.fromRGB(0, 120, 220))
    v17(_TextButton3, Color3.fromRGB(30, 200, 100), Color3.fromRGB(25, 180, 90))
    v17(_TextButton, Color3.fromRGB(200, 50, 50), Color3.fromRGB(180, 30, 30))
    _TextButton2.MouseButton1Click:Connect(function()
        if setclipboard then
            setclipboard(u3)

            _TextButton2.Text = '\u{fffd}\u{fffd} Copied!'

            wait(1.5)

            _TextButton2.Text = 'Copy Username'
        else
            _TextButton2.Text = '\u{fffd}\u{fffd} Clipboard Error'
        end
    end)
    _TextButton3.MouseButton1Click:Connect(function()
        game.StarterGui:SetCore('SendNotification', {
            Title = 'Follow and join group',
            Text = "Join 'Faden Studios' from FaDhenGaming's profile",
            Duration = 8,
        })
    end)
end

(function()
    if _LocalPlayer:IsInGroup(u2) then
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Akbar123s/Script-Roblox-/refs/heads/main/nabaruBrainrot'))()
    else
        u18()
    end
end)()
