
if _G.xcza == true then
    game:GetService('StarterGui'):SetCore('SendNotification', {
        Title = '\u{63d0}\u{793a}',
        Text = '\u{8bf7}\u{4e0d}\u{8981}\u{91cd}\u{590d}\u{6267}\u{884c}',
        Duration = 3,
    })
else
    _G.xcza = true

    game:GetService('Players')
    game:GetService('UserInputService')

    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Parent = game.Players.LocalPlayer.PlayerGui
    _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global

    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(0, 240, 0, 240)
    _TextButton.Position = UDim2.new(0.18, 0, 0.5, -120)
    _TextButton.BackgroundColor3 = Color3.fromRGB(52, 62, 72)
    _TextButton.Text = 'ZS I'
    _TextButton.TextScaled = true
    _TextButton.Parent = _ScreenGui

    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Size = UDim2.new(0, 240, 0, 240)
    _TextButton2.Position = UDim2.new(0.5, 0, 0.5, -120)
    _TextButton2.BackgroundColor3 = Color3.fromRGB(52, 62, 72)
    _TextButton2.Text = 'ZS II'
    _TextButton2.TextScaled = true
    _TextButton2.Parent = _ScreenGui

    _TextButton.MouseButton1Click:Connect(function()
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = '\u{63d0}\u{793a}',
            Text = '\u{52a0}\u{8f7d}\u{4e2d}',
            Duration = 3,
        })
        _TextButton:Destroy()
        _TextButton2:Destroy()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/zuohongjian/bjb/main/ZS%20I', true))()
    end)
    _TextButton2.MouseButton1Click:Connect(function()
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = '\u{63d0}\u{793a}',
            Text = '\u{52a0}\u{8f7d}\u{4e2d}',
            Duration = 3,
        })
        _TextButton:Destroy()
        _TextButton2:Destroy()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/zuohongjian/bjb/main/ZS%20II', true))()
    end)
end
