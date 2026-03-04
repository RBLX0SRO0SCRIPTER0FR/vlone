
if game:IsLoaded() then
    print('Continuing')
else
    game.Loaded:Wait()
end

while task.wait(1) do
    if pcall(function()
        return game.Players.LocalPlayer.Character.Main.W
    end) then
        wait(0.2)

        break
    end

    game:GetService('StarterGui'):SetCore('SendNotification', {
        Title = 'Not in mission',
        Text = 'Player not found, join a mission.',
    })
end
while task.wait(1) do
    if pcall(function()
        return game.Workspace.Titans:FindFirstChildOfClass('Model').Fake.Head.Header
    end) then
        wait(0.2)

        break
    end

    game:GetService('StarterGui'):SetCore('SendNotification', {
        Title = 'Not in mission',
        Text = 'Titans not found, join a mission.',
    })
end
while task.wait(0.2) do
    if pcall(function()
        return game.Workspace.Unclimbable.Reloads:FindFirstChild('GasTanks'):FindFirstChild('Refill')
    end) then
        wait(0.2)

        break
    end
end

local function u3(p1, p2)
    game:GetService('StarterGui'):SetCore('SendNotification', {
        Title = p1,
        Text = p2,
    })
end

local u4 = {
    ['1'] = Instance.new('ScreenGui', game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')),
}

u4['1'].DisplayOrder = 999
u4['1'].Name = 'tekkit'
u4['1'].ResetOnSpawn = false
u4['2'] = Instance.new('Frame', u4['1'])
u4['2'].BorderSizePixel = 0
u4['2'].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
u4['2'].Size = UDim2.new(0.3, 0, 0.2955, 0)
u4['2'].Position = UDim2.new(0.62724, 0, 0.30471, 0)
u4['2'].BorderColor3 = Color3.fromRGB(255, 255, 255)
u4['2'].Name = 'main'
u4['2'].LayoutOrder = 1
u4['2'].BackgroundTransparency = 0.25
u4['3'] = Instance.new('UICorner', u4['2'])
u4['3'].Name = 'corner'
u4['3'].CornerRadius = UDim.new(0, 25)
u4['4'] = Instance.new('Frame', u4['2'])
u4['4'].BorderSizePixel = 0
u4['4'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['4'].Size = UDim2.new(0.73799, 0, 0.88235, 0)
u4['4'].Position = UDim2.new(0.16179, 0, 0.11746, 0)
u4['4'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['4'].Name = 'mainFrame'
u4['4'].BackgroundTransparency = 1
u4['5'] = Instance.new('Frame', u4['4'])
u4['5'].BorderSizePixel = 0
u4['5'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['5'].Size = UDim2.new(0.38248, 0, 0.15262, 0)
u4['5'].Position = UDim2.new(0.0459, 0, 0.072, 0)
u4['5'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['5'].Name = 'esp'
u4['5'].BackgroundTransparency = 1
u4['6'] = Instance.new('TextLabel', u4['5'])
u4['6'].TextWrapped = true
u4['6'].TextStrokeTransparency = 0
u4['6'].BorderSizePixel = 0
u4['6'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['6'].TextSize = 25
u4['6'].TextScaled = true
u4['6'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u4['6'].TextColor3 = Color3.fromRGB(255, 255, 255)
u4['6'].BackgroundTransparency = 1
u4['6'].Size = UDim2.new(0.56723, 0, 0.78967, 0)
u4['6'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['6'].Text = 'Titan ESP'
u4['6'].Name = 'espLabel'
u4['6'].Position = UDim2.new(-0.00561, 0, 0.10569, 0)
u4['7'] = Instance.new('ImageButton', u4['6'])
u4['7'].BorderSizePixel = 0
u4['7'].ImageTransparency = 1
u4['7'].BackgroundColor3 = Color3.fromRGB(171, 0, 0)
u4['7'].Image = 'rbxasset://textures/ui/GuiImagePlaceholder.png'
u4['7'].Size = UDim2.new(0.32462, 0, 0.9967, 0)
u4['7'].Name = 'espToggle'
u4['7'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['7'].Position = UDim2.new(1.37873, 0, -0.03528, 0)
u4['8'] = Instance.new('UICorner', u4['7'])
u4['9'] = Instance.new('UIStroke', u4['5'])
u4['9'].Thickness = 2
u4['9'].Color = Color3.fromRGB(255, 255, 255)
u4.a = Instance.new('UICorner', u4['5'])
u4.b = Instance.new('Frame', u4['4'])
u4.b.BorderSizePixel = 0
u4.b.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4.b.Size = UDim2.new(0.38248, 0, 0.15262, 0)
u4.b.Position = UDim2.new(0.47236, 0, 0.06967, 0)
u4.b.BorderColor3 = Color3.fromRGB(0, 0, 0)
u4.b.Name = 'escape'
u4.b.BackgroundTransparency = 1
u4.c = Instance.new('TextLabel', u4.b)
u4.c.TextWrapped = true
u4.c.TextStrokeTransparency = 0
u4.c.BorderSizePixel = 0
u4.c.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4.c.TextSize = 19
u4.c.TextScaled = true
u4.c.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u4.c.TextColor3 = Color3.fromRGB(255, 255, 255)
u4.c.BackgroundTransparency = 1
u4.c.Size = UDim2.new(0.56802, 0, 0.84626, 0)
u4.c.BorderColor3 = Color3.fromRGB(0, 0, 0)
u4.c.Text = 'Auto Grab Escape'
u4.c.Name = 'escapeLabel'
u4.c.Position = UDim2.new(0.05649, 0, 0.08425, 0)
u4.d = Instance.new('ImageButton', u4.c)
u4.d.BorderSizePixel = 0
u4.d.ImageTransparency = 1
u4.d.BackgroundColor3 = Color3.fromRGB(171, 0, 0)
u4.d.Image = 'rbxasset://textures/ui/GuiImagePlaceholder.png'
u4.d.Size = UDim2.new(0.32324, 0, 0.92631, 0)
u4.d.Name = 'escapeToggle'
u4.d.BorderColor3 = Color3.fromRGB(0, 0, 0)
u4.d.Position = UDim2.new(1.22011, 0, 0.01145, 0)
u4.e = Instance.new('UICorner', u4.d)
u4.f = Instance.new('UICorner', u4.b)
u4['10'] = Instance.new('UIStroke', u4.b)
u4['10'].Thickness = 2
u4['10'].Color = Color3.fromRGB(255, 255, 255)
u4['11'] = Instance.new('Frame', u4['4'])
u4['11'].BorderSizePixel = 0
u4['11'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['11'].Size = UDim2.new(0.38248, 0, 0.15262, 0)
u4['11'].Position = UDim2.new(0.472, 0, 0.238, 0)
u4['11'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['11'].Name = 'refill'
u4['11'].BackgroundTransparency = 1
u4['12'] = Instance.new('TextLabel', u4['11'])
u4['12'].TextWrapped = true
u4['12'].TextStrokeTransparency = 0
u4['12'].BorderSizePixel = 0
u4['12'].TextScaled = true
u4['12'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['12'].TextSize = 14
u4['12'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u4['12'].TextColor3 = Color3.fromRGB(255, 255, 255)
u4['12'].BackgroundTransparency = 1
u4['12'].Size = UDim2.new(0.56802, 0, 0.83558, 0)
u4['12'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['12'].Text = 'Blade Refill'
u4['12'].Name = 'refillLabel'
u4['12'].Position = UDim2.new(0.05149, 0, 0.07746, 0)
u4['13'] = Instance.new('ImageButton', u4['12'])
u4['13'].BorderSizePixel = 0
u4['13'].ImageTransparency = 1
u4['13'].BackgroundColor3 = Color3.fromRGB(171, 0, 0)
u4['13'].Image = 'rbxasset://textures/ui/GuiImagePlaceholder.png'
u4['13'].Size = UDim2.new(0.32466, 0, 0.9439, 0)
u4['13'].Name = 'refillToggle'
u4['13'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['13'].Position = UDim2.new(1.22011, 0, -0.00811, 0)
u4['14'] = Instance.new('UICorner', u4['13'])
u4['15'] = Instance.new('UICorner', u4['11'])
u4['16'] = Instance.new('UIStroke', u4['11'])
u4['16'].Thickness = 2
u4['16'].Color = Color3.fromRGB(255, 255, 255)
u4['17'] = Instance.new('Frame', u4['4'])
u4['17'].BorderSizePixel = 0
u4['17'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['17'].Size = UDim2.new(0.38248, 0, 0.15262, 0)
u4['17'].Position = UDim2.new(0.0459, 0, 0.23556, 0)
u4['17'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['17'].Name = 'extend'
u4['17'].BackgroundTransparency = 1
u4['18'] = Instance.new('TextLabel', u4['17'])
u4['18'].TextWrapped = true
u4['18'].TextStrokeTransparency = 0
u4['18'].BorderSizePixel = 0
u4['18'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['18'].TextSize = 24
u4['18'].TextScaled = true
u4['18'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u4['18'].TextColor3 = Color3.fromRGB(255, 255, 255)
u4['18'].BackgroundTransparency = 1
u4['18'].Size = UDim2.new(0.56702, 0, 0.8005, 0)
u4['18'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['18'].Text = 'Nape extend'
u4['18'].Name = 'extendLabel'
u4['18'].Position = UDim2.new(-0.00058, 0, 0.08696, 0)
u4['19'] = Instance.new('ImageButton', u4['18'])
u4['19'].BorderSizePixel = 0
u4['19'].ImageTransparency = 1
u4['19'].BackgroundColor3 = Color3.new(1, 0, 0)
u4['19'].Image = 'rbxasset://textures/ui/GuiImagePlaceholder.png'
u4['19'].Size = UDim2.new(0.32461, 0, 0.98326, 0)
u4['19'].Name = 'extendToggle'
u4['19'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['19'].Position = UDim2.new(1.37877, 0, 0, 0)
u4['1a'] = Instance.new('UICorner', u4['19'])
u4['1b'] = Instance.new('UICorner', u4['17'])
u4['1c'] = Instance.new('UIStroke', u4['17'])
u4['1c'].Thickness = 2
u4['1c'].Color = Color3.fromRGB(255, 255, 255)
u4['1d'] = Instance.new('Frame', u4['4'])
u4['1d'].BorderSizePixel = 0
u4['1d'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['1d'].Size = UDim2.new(0.38248, 0, 0.15262, 0)
u4['1d'].Position = UDim2.new(0.0459, 0, 0.40476, 0)
u4['1d'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['1d'].Name = 'multi'
u4['1d'].BackgroundTransparency = 1
u4['1e'] = Instance.new('TextLabel', u4['1d'])
u4['1e'].TextWrapped = true
u4['1e'].TextStrokeTransparency = 0
u4['1e'].BorderSizePixel = 0
u4['1e'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['1e'].TextSize = 25
u4['1e'].TextScaled = true
u4['1e'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u4['1e'].TextColor3 = Color3.fromRGB(255, 255, 255)
u4['1e'].BackgroundTransparency = 1
u4['1e'].Size = UDim2.new(0.56702, 0, 0.8005, 0)
u4['1e'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['1e'].Text = 'Nape Multi'
u4['1e'].Name = 'multiLabel'
u4['1e'].Position = UDim2.new(-0.00058, 0, 0.08696, 0)
u4['1f'] = Instance.new('TextBox', u4['1e'])
u4['1f'].TextColor3 = Color3.fromRGB(0, 0, 0)
u4['1f'].BorderSizePixel = 0
u4['1f'].TextSize = 14
u4['1f'].Name = 'multi'
u4['1f'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['1f'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u4['1f'].Size = UDim2.new(0.31745, 0, 0.97766, 0)
u4['1f'].Position = UDim2.new(1.37921, 0, -0.02716, 0)
u4['1f'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['1f'].Text = ''
u4['20'] = Instance.new('UICorner', u4['1f'])
u4['21'] = Instance.new('UICorner', u4['1d'])
u4['22'] = Instance.new('UIStroke', u4['1d'])
u4['22'].Thickness = 2
u4['22'].Color = Color3.fromRGB(255, 255, 255)
u4['23'] = Instance.new('Frame', u4['4'])
u4['23'].BorderSizePixel = 0
u4['23'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['23'].Size = UDim2.new(0.38248, 0, 0.15262, 0)
u4['23'].Position = UDim2.new(0.0459, 0, 0.57065, 0)
u4['23'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['23'].Name = 'visibility'
u4['23'].BackgroundTransparency = 1
u4['24'] = Instance.new('TextLabel', u4['23'])
u4['24'].TextWrapped = true
u4['24'].TextStrokeTransparency = 0
u4['24'].BorderSizePixel = 0
u4['24'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['24'].TextSize = 24
u4['24'].TextScaled = true
u4['24'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u4['24'].TextColor3 = Color3.fromRGB(255, 255, 255)
u4['24'].BackgroundTransparency = 1
u4['24'].Size = UDim2.new(0.56702, 0, 0.8005, 0)
u4['24'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['24'].Text = 'Nape Visible'
u4['24'].Name = 'visLabel'
u4['24'].Position = UDim2.new(-0.00058, 0, 0.08696, 0)
u4['25'] = Instance.new('ImageButton', u4['24'])
u4['25'].BorderSizePixel = 0
u4['25'].ImageTransparency = 1
u4['25'].BackgroundColor3 = Color3.fromRGB(171, 0, 0)
u4['25'].Image = 'rbxasset://textures/ui/GuiImagePlaceholder.png'
u4['25'].Size = UDim2.new(0.32461, 0, 0.98326, 0)
u4['25'].Name = 'visToggle'
u4['25'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['25'].Position = UDim2.new(1.37877, 0, 0, 0)
u4['26'] = Instance.new('UICorner', u4['25'])
u4['27'] = Instance.new('UICorner', u4['23'])
u4['28'] = Instance.new('UIStroke', u4['23'])
u4['28'].Thickness = 2
u4['28'].Color = Color3.fromRGB(255, 255, 255)
u4['29'] = Instance.new('Frame', u4['4'])
u4['29'].BorderSizePixel = 0
u4['29'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['29'].Size = UDim2.new(0.38248, 0, 0.15262, 0)
u4['29'].Position = UDim2.new(0.0459, 0, 0.74317, 0)
u4['29'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['29'].Name = 'ripper'
u4['29'].BackgroundTransparency = 1
u4['2a'] = Instance.new('TextLabel', u4['29'])
u4['2a'].TextWrapped = true
u4['2a'].TextStrokeTransparency = 0
u4['2a'].BorderSizePixel = 0
u4['2a'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['2a'].TextSize = 24
u4['2a'].TextScaled = true
u4['2a'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u4['2a'].TextColor3 = Color3.fromRGB(255, 255, 255)
u4['2a'].BackgroundTransparency = 1
u4['2a'].Size = UDim2.new(0.56702, 0, 0.8005, 0)
u4['2a'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['2a'].Text = 'Titan Ripper'
u4['2a'].Name = 'ripperLabel'
u4['2a'].Position = UDim2.new(-0.00058, 0, 0.08696, 0)
u4['2b'] = Instance.new('ImageButton', u4['2a'])
u4['2b'].BorderSizePixel = 0
u4['2b'].ImageTransparency = 1
u4['2b'].BackgroundColor3 = Color3.fromRGB(171, 0, 0)
u4['2b'].Image = 'rbxasset://textures/ui/GuiImagePlaceholder.png'
u4['2b'].Size = UDim2.new(0.32461, 0, 0.98326, 0)
u4['2b'].Name = 'ripperToggle'
u4['2b'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['2b'].Position = UDim2.new(1.37877, 0, 0, 0)
u4['2c'] = Instance.new('UICorner', u4['2b'])
u4['2d'] = Instance.new('UICorner', u4['29'])
u4['2e'] = Instance.new('UIStroke', u4['29'])
u4['2e'].Thickness = 2
u4['2e'].Color = Color3.fromRGB(255, 255, 255)
u4['2f'] = Instance.new('ImageLabel', u4['29'])
u4['2f'].BorderSizePixel = 0
u4['2f'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['2f'].Image = 'rbxassetid://79638233305237'
u4['2f'].Size = UDim2.new(0.1617, 0, 0.70759, 0)
u4['2f'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['2f'].BackgroundTransparency = 1
u4['2f'].Name = 'star'
u4['2f'].Position = UDim2.new(0.61946, 0, 0.11924, 0)
u4['30'] = Instance.new('Frame', u4['4'])
u4['30'].BorderSizePixel = 0
u4['30'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['30'].Size = UDim2.new(0.38248, 0, 0.15262, 0)
u4['30'].Position = UDim2.new(0.47045, 0, 0.74649, 0)
u4['30'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['30'].Name = 'opautofarm'
u4['30'].BackgroundTransparency = 1
u4['31'] = Instance.new('TextLabel', u4['30'])
u4['31'].TextWrapped = true
u4['31'].TextStrokeTransparency = 0
u4['31'].BorderSizePixel = 0
u4['31'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['31'].TextSize = 24
u4['31'].TextScaled = true
u4['31'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u4['31'].TextColor3 = Color3.fromRGB(255, 255, 255)
u4['31'].BackgroundTransparency = 1
u4['31'].Size = UDim2.new(0.56702, 0, 0.8005, 0)
u4['31'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['31'].Text = 'OP Autofarm'
u4['31'].Name = 'opautoLabel'
u4['31'].Position = UDim2.new(-0.00058, 0, 0.08696, 0)
u4['32'] = Instance.new('ImageButton', u4['31'])
u4['32'].BorderSizePixel = 0
u4['32'].ImageTransparency = 1
u4['32'].BackgroundColor3 = Color3.fromRGB(171, 0, 0)
u4['32'].Image = 'rbxasset://textures/ui/GuiImagePlaceholder.png'
u4['32'].Size = UDim2.new(0.32461, 0, 0.98326, 0)
u4['32'].Name = 'opToggle'
u4['32'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['32'].Position = UDim2.new(1.32586, 0, 0, 0)
u4['33'] = Instance.new('UICorner', u4['32'])
u4['34'] = Instance.new('UICorner', u4['30'])
u4['35'] = Instance.new('UIStroke', u4['30'])
u4['35'].Thickness = 2
u4['35'].Color = Color3.fromRGB(255, 255, 255)
u4['36'] = Instance.new('ImageLabel', u4['30'])
u4['36'].BorderSizePixel = 0
u4['36'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['36'].Image = 'rbxassetid://79638233305237'
u4['36'].Size = UDim2.new(0.1617, 0, 0.7084, 0)
u4['36'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['36'].BackgroundTransparency = 1
u4['36'].Name = 'star'
u4['36'].Position = UDim2.new(0.58446, 0, 0.17462, 0)
u4['37'] = Instance.new('Frame', u4['4'])
u4['37'].BorderSizePixel = 0
u4['37'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['37'].Size = UDim2.new(0.38248, 0, 0.15262, 0)
u4['37'].Position = UDim2.new(0.472, 0, 0.57641, 0)
u4['37'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['37'].Name = 'weak'
u4['37'].BackgroundTransparency = 1
u4['38'] = Instance.new('TextLabel', u4['37'])
u4['38'].TextWrapped = true
u4['38'].TextStrokeTransparency = 0
u4['38'].BorderSizePixel = 0
u4['38'].TextScaled = true
u4['38'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['38'].TextSize = 14
u4['38'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u4['38'].TextColor3 = Color3.fromRGB(255, 255, 255)
u4['38'].BackgroundTransparency = 1
u4['38'].Size = UDim2.new(0.56802, 0, 0.83558, 0)
u4['38'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['38'].Text = 'Extend Eren Weakpoint'
u4['38'].Name = 'weakLabel'
u4['38'].Position = UDim2.new(0.05149, 0, 0.07746, 0)
u4['39'] = Instance.new('ImageButton', u4['38'])
u4['39'].BorderSizePixel = 0
u4['39'].ImageTransparency = 1
u4['39'].BackgroundColor3 = Color3.fromRGB(171, 0, 0)
u4['39'].Image = 'rbxasset://textures/ui/GuiImagePlaceholder.png'
u4['39'].Size = UDim2.new(0.32466, 0, 0.9439, 0)
u4['39'].Name = 'weakToggle'
u4['39'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['39'].Position = UDim2.new(1.22011, 0, -0.00811, 0)
u4['3a'] = Instance.new('UICorner', u4['39'])
u4['3b'] = Instance.new('UICorner', u4['37'])
u4['3c'] = Instance.new('UIStroke', u4['37'])
u4['3c'].Thickness = 2
u4['3c'].Color = Color3.fromRGB(255, 255, 255)
u4['3d'] = Instance.new('Frame', u4['4'])
u4['3d'].BorderSizePixel = 0
u4['3d'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['3d'].Size = UDim2.new(0.38248, 0, 0.15262, 0)
u4['3d'].Position = UDim2.new(0.472, 0, 0.4072, 0)
u4['3d'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['3d'].Name = 'injury'
u4['3d'].BackgroundTransparency = 1
u4['3e'] = Instance.new('UICorner', u4['3d'])
u4['3f'] = Instance.new('UIStroke', u4['3d'])
u4['3f'].Thickness = 2
u4['3f'].Color = Color3.fromRGB(255, 255, 255)
u4['40'] = Instance.new('TextLabel', u4['3d'])
u4['40'].TextWrapped = true
u4['40'].TextStrokeTransparency = 0
u4['40'].BorderSizePixel = 0
u4['40'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['40'].TextSize = 25
u4['40'].TextScaled = true
u4['40'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u4['40'].TextColor3 = Color3.fromRGB(255, 255, 255)
u4['40'].BackgroundTransparency = 1
u4['40'].Size = UDim2.new(0.56802, 0, 0.83558, 0)
u4['40'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['40'].Text = 'Anti-Injury'
u4['40'].Name = 'injuryLabel'
u4['40'].Position = UDim2.new(0.05149, 0, 0.07746, 0)
u4['41'] = Instance.new('ImageButton', u4['40'])
u4['41'].BorderSizePixel = 0
u4['41'].ImageTransparency = 1
u4['41'].BackgroundColor3 = Color3.fromRGB(171, 0, 0)
u4['41'].Image = 'rbxasset://textures/ui/GuiImagePlaceholder.png'
u4['41'].Size = UDim2.new(0.32466, 0, 0.9439, 0)
u4['41'].Name = 'injuryToggle'
u4['41'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['41'].Position = UDim2.new(1.22011, 0, -0.00811, 0)
u4['42'] = Instance.new('UICorner', u4['41'])
u4['43'] = Instance.new('Frame', u4['2'])
u4['43'].Visible = false
u4['43'].BorderSizePixel = 0
u4['43'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['43'].Size = UDim2.new(0.83799, 0, 0.88235, 0)
u4['43'].Position = UDim2.new(0.16179, 0, 0.11746, 0)
u4['43'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['43'].Name = 'testFrame'
u4['43'].BackgroundTransparency = 1
u4['44'] = Instance.new('Frame', u4['43'])
u4['44'].BorderSizePixel = 0
u4['44'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['44'].Size = UDim2.new(0.82222, 0, 0.35294, 0)
u4['44'].Position = UDim2.new(0.1, 0, 0.47451, 0)
u4['44'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['44'].Name = 'warningf'
u4['44'].BackgroundTransparency = 1
u4['45'] = Instance.new('TextLabel', u4['44'])
u4['45'].TextWrapped = true
u4['45'].TextStrokeTransparency = 0
u4['45'].BorderSizePixel = 0
u4['45'].TextScaled = true
u4['45'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['45'].TextSize = 14
u4['45'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u4['45'].TextColor3 = Color3.fromRGB(255, 255, 255)
u4['45'].BackgroundTransparency = 1
u4['45'].Size = UDim2.new(0.92703, 0, 0.74444, 0)
u4['45'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['45'].Text = 'These features are in testing and may ban you, use at your own risk.'
u4['45'].Name = 'warning'
u4['45'].Position = UDim2.new(0.03455, 0, 0.12444, 0)
u4['46'] = Instance.new('UIStroke', u4['44'])
u4['46'].Thickness = 2
u4['46'].Color = Color3.fromRGB(255, 255, 255)
u4['47'] = Instance.new('UICorner', u4['44'])
u4['48'] = Instance.new('Frame', u4['43'])
u4['48'].BorderSizePixel = 0
u4['48'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['48'].Size = UDim2.new(0.38248, 0, 0.15262, 0)
u4['48'].Position = UDim2.new(0.05928, 0, 0.06967, 0)
u4['48'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['48'].Name = 'autofarm'
u4['48'].BackgroundTransparency = 1
u4['49'] = Instance.new('TextLabel', u4['48'])
u4['49'].TextWrapped = true
u4['49'].TextStrokeTransparency = 0
u4['49'].BorderSizePixel = 0
u4['49'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['49'].TextSize = 22
u4['49'].TextScaled = true
u4['49'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u4['49'].TextColor3 = Color3.fromRGB(255, 255, 255)
u4['49'].BackgroundTransparency = 1
u4['49'].Size = UDim2.new(0.56702, 0, 0.8005, 0)
u4['49'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['49'].Text = 'WIP Autofarm'
u4['49'].Name = 'autoLabel'
u4['49'].Position = UDim2.new(-0.00058, 0, 0.08696, 0)
u4['4a'] = Instance.new('ImageButton', u4['49'])
u4['4a'].BorderSizePixel = 0
u4['4a'].ImageTransparency = 1
u4['4a'].BackgroundColor3 = Color3.fromRGB(171, 0, 0)
u4['4a'].Image = 'rbxasset://textures/ui/GuiImagePlaceholder.png'
u4['4a'].Size = UDim2.new(0.32461, 0, 0.98326, 0)
u4['4a'].Name = 'autoToggle'
u4['4a'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['4a'].Position = UDim2.new(1.32586, 0, 0, 0)
u4['4b'] = Instance.new('UICorner', u4['4a'])
u4['4c'] = Instance.new('UICorner', u4['48'])
u4['4d'] = Instance.new('UIStroke', u4['48'])
u4['4d'].Thickness = 2
u4['4d'].Color = Color3.fromRGB(255, 255, 255)
u4['4e'] = Instance.new('Frame', u4['43'])
u4['4e'].BorderSizePixel = 0
u4['4e'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['4e'].Size = UDim2.new(0.38248, 0, 0.15262, 0)
u4['4e'].Position = UDim2.new(0.50678, 0, 0.06635, 0)
u4['4e'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['4e'].Name = 'tp'
u4['4e'].BackgroundTransparency = 1
u4['4f'] = Instance.new('TextLabel', u4['4e'])
u4['4f'].TextWrapped = true
u4['4f'].TextStrokeTransparency = 0
u4['4f'].BorderSizePixel = 0
u4['4f'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['4f'].TextSize = 22
u4['4f'].TextScaled = true
u4['4f'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u4['4f'].TextColor3 = Color3.fromRGB(255, 255, 255)
u4['4f'].BackgroundTransparency = 1
u4['4f'].Size = UDim2.new(0.56702, 0, 0.8005, 0)
u4['4f'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['4f'].Text = 'TP To Refill'
u4['4f'].Name = 'tpLabel'
u4['4f'].Position = UDim2.new(-0.00058, 0, 0.08696, 0)
u4['50'] = Instance.new('ImageButton', u4['4f'])
u4['50'].BorderSizePixel = 0
u4['50'].ImageTransparency = 1
u4['50'].BackgroundColor3 = Color3.fromRGB(171, 0, 0)
u4['50'].Image = 'rbxasset://textures/ui/GuiImagePlaceholder.png'
u4['50'].Size = UDim2.new(0.32461, 0, 0.98326, 0)
u4['50'].Name = 'tpButton'
u4['50'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['50'].Position = UDim2.new(1.32586, 0, 0, 0)
u4['51'] = Instance.new('UICorner', u4['50'])
u4['52'] = Instance.new('UICorner', u4['4e'])
u4['53'] = Instance.new('UIStroke', u4['4e'])
u4['53'].Thickness = 2
u4['53'].Color = Color3.fromRGB(255, 255, 255)
u4['54'] = Instance.new('UIStroke', u4['2'])
u4['54'].Name = 'stroke'
u4['54'].Thickness = 2
u4['54'].Color = Color3.fromRGB(255, 255, 255)
u4['55'] = Instance.new('Frame', u4['2'])
u4['55'].BorderSizePixel = 0
u4['55'].BackgroundColor3 = Color3.fromRGB(41, 41, 41)
u4['55'].Size = UDim2.new(0.16026, 0, 0.15223, 0)
u4['55'].Position = UDim2.new(0.0194, 0, 0.17272, 0)
u4['55'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['55'].Name = 'mainB'
u4['56'] = Instance.new('TextButton', u4['55'])
u4['56'].TextWrapped = true
u4['56'].BorderSizePixel = 0
u4['56'].TextSize = 14
u4['56'].TextColor3 = Color3.fromRGB(255, 255, 255)
u4['56'].TextScaled = true
u4['56'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['56'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u4['56'].Size = UDim2.new(0.97418, 0, 0.54001, 0)
u4['56'].BackgroundTransparency = 1
u4['56'].Name = 'mainButton'
u4['56'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['56'].Text = 'Main'
u4['56'].Position = UDim2.new(0.00582, 0, 0.18376, 0)
u4['57'] = Instance.new('UICorner', u4['55'])
u4['57'].CornerRadius = UDim.new(0, 16)
u4['58'] = Instance.new('UIStroke', u4['55'])
u4['58'].Name = 'stroke'
u4['58'].Color = Color3.fromRGB(255, 255, 255)
u4['59'] = Instance.new('Frame', u4['2'])
u4['59'].BorderSizePixel = 0
u4['59'].BackgroundColor3 = Color3.fromRGB(41, 41, 41)
u4['59'].Size = UDim2.new(0.16026, 0, 0.15223, 0)
u4['59'].Position = UDim2.new(0.0194, 0, 0.35129, 0)
u4['59'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['59'].Name = 'testB'
u4['5a'] = Instance.new('UICorner', u4['59'])
u4['5a'].CornerRadius = UDim.new(0, 16)
u4['5b'] = Instance.new('UIStroke', u4['59'])
u4['5b'].Name = 'stroke'
u4['5b'].Color = Color3.fromRGB(100, 100, 100)
u4['5c'] = Instance.new('TextButton', u4['59'])
u4['5c'].TextWrapped = true
u4['5c'].BorderSizePixel = 0
u4['5c'].TextSize = 14
u4['5c'].TextColor3 = Color3.fromRGB(255, 255, 255)
u4['5c'].TextScaled = true
u4['5c'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['5c'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u4['5c'].Size = UDim2.new(0.97902, 0, 0.54958, 0)
u4['5c'].BackgroundTransparency = 1
u4['5c'].Name = 'riskyButton'
u4['5c'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['5c'].Text = 'Testing'
u4['5c'].Position = UDim2.new(0.00098, 0, 0.22412, 0)
u4['5d'] = Instance.new('Frame', u4['2'])
u4['5d'].BorderSizePixel = 0
u4['5d'].BackgroundColor3 = Color3.fromRGB(41, 41, 41)
u4['5d'].Size = UDim2.new(0.16026, 0, 0.15223, 0)
u4['5d'].Position = UDim2.new(0.0194, 0, 0.62647, 0)
u4['5d'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['5d'].Name = 'banB'
u4['5e'] = Instance.new('UICorner', u4['5d'])
u4['5e'].CornerRadius = UDim.new(0, 16)
u4['5f'] = Instance.new('UIStroke', u4['5d'])
u4['5f'].Name = 'stroke'
u4['5f'].Color = Color3.fromRGB(103, 103, 103)
u4['60'] = Instance.new('TextButton', u4['5d'])
u4['60'].TextWrapped = true
u4['60'].BorderSizePixel = 0
u4['60'].TextSize = 14
u4['60'].TextColor3 = Color3.fromRGB(255, 255, 255)
u4['60'].TextScaled = true
u4['60'].BackgroundColor3 = Color3.fromRGB(41, 41, 41)
u4['60'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u4['60'].Size = UDim2.new(1.00461, 0, 0.99263, 0)
u4['60'].BackgroundTransparency = 0.5
u4['60'].Name = 'banCheck'
u4['60'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['60'].Text = 'Check ShadowBan'
u4['60'].Position = UDim2.new(-0.00461, 0, 0, 0)
u4['61'] = Instance.new('UICorner', u4['60'])
u4['61'].CornerRadius = UDim.new(0, 16)
u4['62'] = Instance.new('Frame', u4['2'])
u4['62'].BorderSizePixel = 0
u4['62'].BackgroundColor3 = Color3.fromRGB(41, 41, 41)
u4['62'].Size = UDim2.new(0.16026, 0, 0.15223, 0)
u4['62'].Position = UDim2.new(0.0194, 0, 0.81967, 0)
u4['62'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['62'].Name = 'closeB'
u4['63'] = Instance.new('UICorner', u4['62'])
u4['63'].CornerRadius = UDim.new(0, 16)
u4['64'] = Instance.new('UIStroke', u4['62'])
u4['64'].Name = 'stroke'
u4['64'].Color = Color3.fromRGB(103, 103, 103)
u4['65'] = Instance.new('TextButton', u4['62'])
u4['65'].TextWrapped = true
u4['65'].BorderSizePixel = 0
u4['65'].TextSize = 14
u4['65'].TextColor3 = Color3.fromRGB(255, 255, 255)
u4['65'].TextScaled = true
u4['65'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['65'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u4['65'].Size = UDim2.new(0.96276, 0, 0.63462, 0)
u4['65'].BackgroundTransparency = 1
u4['65'].Name = 'close'
u4['65'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['65'].Text = 'Close'
u4['65'].Position = UDim2.new(0.02725, 0, 0.13461, 0)
u4['67'] = Instance.new('Frame', u4['2'])
u4['67'].BorderSizePixel = 0
u4['67'].BackgroundColor3 = Color3.fromRGB(41, 41, 41)
u4['67'].Size = UDim2.new(0.26442, 0, 0.12588, 0)
u4['67'].Position = UDim2.new(0.32788, 0, 0.02342, 0)
u4['67'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['67'].Name = 'discordB'
u4['68'] = Instance.new('TextButton', u4['67'])
u4['68'].TextWrapped = true
u4['68'].BorderSizePixel = 0
u4['68'].TextSize = 14
u4['68'].TextColor3 = Color3.fromRGB(255, 255, 255)
u4['68'].TextScaled = true
u4['68'].BackgroundColor3 = Color3.fromRGB(41, 41, 41)
u4['68'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u4['68'].Size = UDim2.new(1, 0, 0.99786, 0)
u4['68'].BackgroundTransparency = 0.5
u4['68'].Name = 'discordButton'
u4['68'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['68'].Text = 'https://discord.gg/CXFxhXShwt'
u4['68'].Position = UDim2.new(-0.00606, 0, -0.02112, 0)
u4['69'] = Instance.new('UICorner', u4['68'])
u4['69'].CornerRadius = UDim.new(0, 16)
u4['6a'] = Instance.new('UICorner', u4['67'])
u4['6a'].CornerRadius = UDim.new(0, 16)
u4['6b'] = Instance.new('UIStroke', u4['67'])
u4['6b'].Name = 'stroke'
u4['6b'].Color = Color3.fromRGB(255, 255, 255)
u4['6c'] = Instance.new('Frame', u4['2'])
u4['6c'].BorderSizePixel = 0
u4['6c'].BackgroundColor3 = Color3.fromRGB(41, 41, 41)
u4['6c'].Size = UDim2.new(0.26442, 0, 0.12002, 0)
u4['6c'].Position = UDim2.new(0.01859, 0, 0.02076, 0)
u4['6c'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['6c'].Name = 'title'
u4['6d'] = Instance.new('UICorner', u4['6c'])
u4['6d'].CornerRadius = UDim.new(0, 16)
u4['6e'] = Instance.new('UIStroke', u4['6c'])
u4['6e'].Name = 'stroke'
u4['6e'].Color = Color3.fromRGB(255, 255, 255)
u4['6f'] = Instance.new('TextLabel', u4['6c'])
u4['6f'].TextWrapped = true
u4['6f'].BorderSizePixel = 0
u4['6f'].TextStrokeColor3 = Color3.fromRGB(167, 167, 167)
u4['6f'].TextScaled = true
u4['6f'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['6f'].TextSize = 14
u4['6f'].FontFace = Font.new('rbxassetid://11598121416', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u4['6f'].TextColor3 = Color3.fromRGB(255, 255, 255)
u4['6f'].BackgroundTransparency = 1
u4['6f'].Size = UDim2.new(0.95758, 0, 0.88372, 0)
u4['6f'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['6f'].Text = 'Tekkit Hub'
u4['6f'].LayoutOrder = 2
u4['6f'].Name = 'Title'
u4['6f'].Position = UDim2.new(0.01818, 0, 0.02325, 0)
u4['70'] = Instance.new('Frame', u4['2'])
u4['70'].BorderSizePixel = 0
u4['70'].BackgroundColor3 = Color3.fromRGB(41, 41, 41)
u4['70'].Size = UDim2.new(0.36058, 0, 0.12295, 0)
u4['70'].Position = UDim2.new(0.61191, 0, 0.02076, 0)
u4['70'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['70'].Name = 'prem'
u4['71'] = Instance.new('UICorner', u4['70'])
u4['71'].CornerRadius = UDim.new(0, 16)
u4['72'] = Instance.new('UIStroke', u4['70'])
u4['72'].Name = 'stroke'
u4['72'].Color = Color3.fromRGB(255, 255, 255)
u4['73'] = Instance.new('TextLabel', u4['70'])
u4['73'].TextWrapped = true
u4['73'].BorderSizePixel = 0
u4['73'].TextScaled = true
u4['73'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['73'].TextSize = 14
u4['73'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u4['73'].TextColor3 = Color3.fromRGB(255, 255, 255)
u4['73'].BackgroundTransparency = 1
u4['73'].Size = UDim2.new(0.96444, 0, 1, 0)
u4['73'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['73'].Text = '     - Premium Feature'
u4['73'].Name = 'premium'
u4['73'].Position = UDim2.new(0.01778, 0, -0.04706, 0)
u4['74'] = Instance.new('ImageLabel', u4['73'])
u4['74'].BorderSizePixel = 0
u4['74'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['74'].Image = 'rbxassetid://79638233305237'
u4['74'].Size = UDim2.new(0.13115, 0, 0.64865, 0)
u4['74'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['74'].BackgroundTransparency = 1
u4['74'].Name = 'star'
u4['74'].Position = UDim2.new(-0.01639, 0, 0.18919, 0)
u4['100'] = Instance.new('ScreenGui', game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui'))
u4['100'].Name = 'Open'
u4['100'].ResetOnSpawn = false
u4['100'].Enabled = false
u4['101'] = Instance.new('Frame', u4['100'])
u4['101'].BorderSizePixel = 0
u4['101'].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
u4['101'].Size = UDim2.new(0.068, 0, 0.05322, 0)
u4['101'].Position = UDim2.new(0.9186, 0, 0.09129, 0)
u4['101'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['101'].BackgroundTransparency = 0.3
u4['102'] = Instance.new('UICorner', u4['101'])
u4['102'].CornerRadius = UDim.new(0, 12)
u4['103'] = Instance.new('TextButton', u4['101'])
u4['103'].TextWrapped = true
u4['103'].BorderSizePixel = 0
u4['103'].TextSize = 14
u4['103'].TextColor3 = Color3.fromRGB(255, 255, 255)
u4['103'].TextScaled = true
u4['103'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u4['103'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u4['103'].Size = UDim2.new(0.85185, 0, 0.82143, 0)
u4['103'].BackgroundTransparency = 1
u4['103'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u4['103'].Text = 'Tekkit'
u4['103'].Position = UDim2.new(0.07407, 0, 0.08591, 0)
u4['104'] = Instance.new('UIStroke', u4['101'])
u4['104'].Thickness = 2
u4['104'].Color = Color3.fromRGB(255, 255, 255)

u4['5c'].Activated:Connect(function()
    u4['4'].Visible = false
    u4['58'].Color = Color3.fromRGB(100, 100, 100)
    u4['43'].Visible = true
    u4['5b'].Color = Color3.fromRGB(255, 255, 255)
end)
u4['56'].Activated:Connect(function()
    u4['43'].Visible = false
    u4['4'].Visible = true
    u4['58'].Color = Color3.fromRGB(255, 255, 255)
    u4['5b'].Color = Color3.fromRGB(100, 100, 100)
end)
u4['65'].Activated:Connect(function()
    u4['1'].Enabled = false
    u4['100'].Enabled = true
end)
u4['103'].Activated:Connect(function()
    u4['1'].Enabled = true
    u4['100'].Enabled = false
end)
u4['68'].Activated:Connect(function()
    print('https://discord.gg/CXFxhXShwt')
    setclipboard('https://discord.gg/CXFxhXShwt')
    u3('Discord', 'Link copied to clipboard', 5)
end)
spawn(function()
    return u4['1'], require
end)

local u5 = {
    player = game.Players.LocalPlayer,
    playerName = game.Players.LocalPlayer.Name,
    character = game.Players.LocalPlayer.Character,
    root = game.Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart'),
    humanoid = game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid'),
    blade = game.Players.LocalPlayer.Character:WaitForChild('Rig_' .. game.Players.LocalPlayer.Name):WaitForChild('LeftHand'):WaitForChild('Blade_1'),
    bladebox = game.Players.LocalPlayer.Character:WaitForChild('Main'),
    injuryFolder = game.Players.LocalPlayer.Character:WaitForChild('Injuries'),
    buttonsFolder = game.Players.LocalPlayer:WaitForChild('PlayerGui'):WaitForChild('Interface'):WaitForChild('Buttons'),
    hotbar = game.Players.LocalPlayer:WaitForChild('PlayerGui'):WaitForChild('Interface'):WaitForChild('HUD'):WaitForChild('Main'):WaitForChild('Top'):WaitForChild('Hotbar'),
    titans = game.Workspace:WaitForChild('Titans'),
    VIM = game:GetService('VirtualInputManager'),
    UIP = game:GetService('UserInputService'),
    Mouse = game.Players.LocalPlayer:GetMouse(),
    Hovered = false,
    Holding = false,
    MoveCon = nil,
}
local v6 = InitialX
local v7 = InitialY
local v8 = UIInitialPos

u5.extendMulti = 1
u5.extendEnabled = false
u5.napeVisible = true
u5.espEnabled = false
u5.bladeEnabled = false
u5.injuryEnabled = false
u5.escapeEnabled = false
u5.firstpress = true
u5.ripperEnabled = false
u5.autofarmEnabled = false
u5.oldfarmEnabled = false

local v9 = GrabKeyCode
local v10 = grabtimer
local v11 = grabgui

u5.atmosphere = game.Lighting.Atmosphere

local v12 = attacktitan
local v13 = marker

u5.erenExtend = false

local v14 = leftleg
local v15 = rightleg
local v16 = leftarm
local v17 = rightarm
local v18 = eyes
local v19 = nape

u5.HWID = game:GetService('RbxAnalyticsService'):GetClientId()
u5.HWIDTable = loadstring(game:HttpGet('https://pastebin.com/raw/AcHTHs5x'))()
u5.passed = false

local v20 = cooldownT
local v21 = cooldownS
local v22 = cooldownR

u5.steelGui = game.Players.LocalPlayer:WaitForChild('PlayerGui'):WaitForChild('Interface'):WaitForChild('HUD'):WaitForChild('Main'):WaitForChild('Top'):WaitForChild('Hotbar'):WaitForChild('Skill_2')
u5.thrustGui = game.Players.LocalPlayer:WaitForChild('PlayerGui'):WaitForChild('Interface'):WaitForChild('HUD'):WaitForChild('Main'):WaitForChild('Top'):WaitForChild('Hotbar'):WaitForChild('Skill_1')
u5.remotePost = game.ReplicatedStorage.Assets.Remotes:WaitForChild('POST')
u5.remoteGet = game.ReplicatedStorage.Assets.Remotes:WaitForChild('GET')

local v23 = nape

u5.hovering = false
u5.refill = game.Workspace.Unclimbable.Reloads:FindFirstChild('GasTanks'):FindFirstChild('Refill')

__set_list(u5, 1, {
    v6,
    v7,
    v8,
    v9,
    v10,
    v11,
    v12,
    v13,
    v14,
    v15,
    v16,
    v17,
    v18,
    v19,
    v20,
    v21,
    v22,
    v23,
})
u4['60'].Activated:Connect(function()
    print((function()
        local v24, v25, v26 = pairs(game:GetService('ReplicatedStorage').Assets.Remotes.GET:InvokeServer('Data', 'Get'))

        while true do
            v26 = v24(v25, v26)

            if v26 == nil then
                break
            end
            if v26:lower():match('blacklist') and (v26 ~= 'Is_Blacklisted' and v26 ~= 'Is_Blacklisted_NEW') then
                return u3('Result', 'You are shadow banned :(', 5)
            end
        end

        return u3('Result', 'You are safe :)', 5)
    end)())
end)

local v27, v28, v29 = pairs(u5.HWIDTable)
local u30 = u3

while true do
    local v31, v32 = v27(v28, v29)

    if v31 == nil then
        break
    end

    v29 = v31

    if v32 == u5.HWID then
        u30('HWID Passed', 'Enabling premium')

        u5.passed = true
    end
end

function saveVariables(p33, p34)
    local v35 = p33 .. '/savedVariables.txt'

    if writefile then
        local v36 = game:GetService('HttpService'):JSONEncode(p34)

        writefile(v35, v36)
    else
        print('Error: writefile function is not defined')
    end
end
function loadVariables(p37)
    local v38 = p37 .. '/savedVariables.txt'

    if not isfile then
        print('Error: isfile function is not defined')

        return {}
    end
    if not isfile(v38) then
        return {}
    end
    if not readfile then
        print('Error: readfile function is not defined')

        return {}
    end

    local u39 = readfile(v38)
    local _HttpService = game:GetService('HttpService')

    if not _HttpService then
        print('Error: HttpService is not available')

        return {}
    end

    local v41, v42 = pcall(function()
        return _HttpService:JSONDecode(u39)
    end)

    if v41 then
        return v42
    end

    print('Error: Could not parse JSON. Resetting saved variables.')
    saveVariables(p37, {})

    return {}
end

local u43 = 'workspace'

if not isfolder(u43) then
    if makefolder then
        makefolder(u43)
    else
        print('Error: makefolder function is not defined')
    end
end

print('Loading variables...')

local v44 = loadVariables(u43)

print('Variables loaded successfully')

u5.espEnabled = v44.espEnabled ~= nil and v44.espEnabled or u5.espEnabled
u5.extendEnabled = v44.extendEnabled ~= nil and v44.extendEnabled or u5.extendEnabled
u5.escapeEnabled = v44.escapeEnabled ~= nil and v44.escapeEnabled or u5.escapeEnabled
u5.bladeEnabled = v44.bladeEnabled ~= nil and v44.bladeEnabled or u5.bladeEnabled
u5.extendMulti = v44.extendMulti ~= nil and v44.extendMulti or u5.extendMulti
u5.napeVisible = v44.napeVisible ~= nil and v44.napeVisible or u5.napeVisible
u5.erenExtend = v44.erenExtend ~= nil and v44.erenExtend or u5.erenExtend
u5.injuryEnabled = v44.injuryEnabled ~= nil and v44.injuryEnabled or u5.injuryEnabled
u5.ripperEnabled = v44.ripperEnabled ~= nil and v44.ripperEnabled or u5.ripperEnabled
u5.autofarmEnabled = v44.autofarmEnabled ~= nil and v44.autofarmEnabled or u5.autofarmEnabled
u5.oldfarmEnabled = v44.oldfarmEnabled ~= nil and v44.oldfarmEnabled or u5.oldfarmEnabled

function printLoadedVariables(p45)
    local v46, v47, v48 = pairs(p45)

    while true do
        local v49

        v48, v49 = v46(v47, v48)

        if v48 == nil then
            break
        end

        print(v48 .. ': ' .. tostring(v49))
    end
end

local function u51()
    local v50 = {
        espEnabled = u5.espEnabled,
        extendEnabled = u5.extendEnabled,
        escapeEnabled = u5.escapeEnabled,
        bladeEnabled = u5.bladeEnabled,
        extendMulti = u5.extendMulti,
        napeVisible = u5.napeVisible,
        injuryEnabled = u5.injuryEnabled,
        erenExtend = u5.erenExtend,
        ripperEnabled = u5.ripperEnabled,
        autofarmEnabled = u5.autofarmEnabled,
        oldfarmEnabled = u5.oldfarmEnabled,
    }

    saveVariables(u43, v50)
end

game.Players.PlayerRemoving:Connect(function(p52)
    if p52 == game.Players.LocalPlayer then
        u51()
    end
end)

if u5.escapeEnabled == true then
    u4.d.BackgroundColor3 = Color3.new(0, 1, 0)
end
if u5.bladeEnabled == true then
    u4['13'].BackgroundColor3 = Color3.new(0, 1, 0)
end

u4['1f'].Text = tostring(extendMulti)

if u5.napeVisible == true then
    u4['25'].BackgroundColor3 = Color3.new(0, 1, 0)
end
if u5.injuryEnabled == true then
    u4['41'].BackgroundColor3 = Color3.new(0, 1, 0)

    if u5.injuryFolder then
        local v53, v54, v55 = pairs(u5.injuryFolder:GetChildren())

        while true do
            local v56

            v55, v56 = v53(v54, v55)

            if v55 == nil then
                break
            end

            v56:Destroy()
        end
    end
end
if u5.ripperEnabled and u5.passed then
    u4['2b'].BackgroundColor3 = Color3.new(0, 1, 0)
end
if u5.atmosphere then
    u5.atmosphere.Density = 0.22
end

local function u59()
    if u5.Holding ~= false then
        local v57 = u5.InitialX - u5.Mouse.X
        local v58 = u5.InitialY - u5.Mouse.Y

        u4['2'].Position = u5.UIInitialPos - UDim2.new(0, v57, 0, v58)
    else
        u5.MoveCon:Disconnect()
    end
end

u4['2'].MouseEnter:Connect(function()
    u5.Hovered = true
end)
u4['2'].MouseLeave:Connect(function()
    u5.Hovered = false
end)
u5.UIP.InputBegan:Connect(function(p60)
    if p60.UserInputType == Enum.UserInputType.MouseButton1 or p60.UserInputType == Enum.UserInputType.Touch then
        u5.Holding = u5.Hovered

        if u5.Holding then
            local v61 = u5
            local v62 = u5
            local _X = u5.Mouse.X

            v62.InitialY = u5.Mouse.Y
            v61.InitialX = _X
            u5.UIInitialPos = u4['2'].Position
            u5.MoveCon = u5.Mouse.Move:Connect(u59)
        end
    end
end)
u5.UIP.InputEnded:Connect(function(p64)
    if p64.UserInputType == Enum.UserInputType.MouseButton1 or p64.UserInputType == Enum.UserInputType.Touch then
        u5.Holding = false
    end
end)
u5.UIP.InputEnded:Connect(function(p65)
    if p65.KeyCode == Enum.KeyCode.RightShift then
        u4['1'].Enabled = not u4['1'].Enabled
    end
end)

local function u77()
    local _huge = math.huge

    if u5.titans then
        local v67, v68, v69 = ipairs(u5.titans:GetChildren())

        while true do
            local v70

            v69, v70 = v67(v68, v69)

            if v69 == nil then
                break
            end
            if v70:IsA('Model') and v70:FindFirstChildOfClass('Humanoid') and u5.titans:FindFirstChild('Attack_Titan') == nil then
                local _Hitboxes = v70:FindFirstChild('Hitboxes')

                if _Hitboxes then
                    local _Hit = _Hitboxes:FindFirstChild('Hit')

                    if _Hit then
                        local _Nape = _Hit:FindFirstChild('Nape')

                        if _Nape then
                            local _Magnitude = (_Nape.Position - u5.root.Position).Magnitude

                            if _Magnitude < _huge and _Magnitude <= math.huge then
                                u5.nape = _Nape
                                _huge = _Magnitude
                            end
                        end
                    end
                end
            elseif v70.Name == 'Attack_Titan' and v70:FindFirstChildOfClass('Humanoid') then
                local _Hitboxes2 = v70:FindFirstChild('Hitboxes')

                if _Hitboxes2 and _Hitboxes2:FindFirstChild('Hit') then
                    wait(0.1)

                    if u5.titans:FindFirstChild('Attack_Titan') then
                        if u5.titans.Attack_Titan:FindFirstChild('Marker') and u5.titans.Attack_Titan:FindFirstChild('Marker').Adornee then
                            local _Adornee = u5.titans.Attack_Titan.Marker.Adornee

                            if u5.oldfarmEnabled then
                                if _Adornee then
                                    if _Adornee ~= u5.leftleg then
                                        if _Adornee ~= u5.rightleg then
                                            if _Adornee ~= u5.leftarm then
                                                if _Adornee ~= u5.rightarm then
                                                    if _Adornee ~= u5.eyes then
                                                        if _Adornee ~= u5.nape then
                                                            u5.nape = u5.titans.Attack_Titan.Hitboxes.Hit.Nape
                                                        else
                                                            u5.nape = u5.titans.Attack_Titan.Hitboxes.Hit.Nape
                                                        end
                                                    else
                                                        u5.nape = u5.eyes
                                                    end
                                                else
                                                    u5.nape = u5.rightarm
                                                end
                                            else
                                                u5.nape = u5.leftarm
                                            end
                                        else
                                            u5.nape = u5.rightleg
                                        end
                                    else
                                        u5.nape = u5.leftleg
                                    end
                                else
                                    print("Adornee doesn't exist")
                                end
                            end
                        else
                            print("Attack titan doesn't exist")
                        end
                    end
                end
            end
        end
    else
        warn('Titans folder not found in Workspace.')
    end
end
local function u89()
    if u5.espEnabled then
        u4['7'].BackgroundColor3 = Color3.new(0, 1, 0)

        local _Highlight = Instance.new('Highlight')

        _Highlight.Name = 'Highlight'
        _Highlight.Parent = u5.titans
        _Highlight.OutlineTransparency = 0.1
        _Highlight.OutlineColor = Color3.new(1, 1, 1)
        _Highlight.FillColor = Color3.new(1, 1, 1)
        _Highlight.FillTransparency = 0.9
        _Highlight.Adornee = u5.titans

        local v79, v80, v81 = pairs(u5.titans:GetChildren())

        while true do
            local v82

            v81, v82 = v79(v80, v81)

            if v81 == nil then
                break
            end
            if v82:IsA('Model') then
                local _Header = v82.Fake:FindFirstChild('Head'):FindFirstChild('Header')

                if _Header then
                    _Header.Enabled = true
                end
            end
        end
    elseif not u5.espEnabled then
        u4['7'].BackgroundColor3 = Color3.new(1, 0, 0)

        local v84, v85, v86 = pairs(u5.titans:GetChildren())

        while true do
            local v87

            v86, v87 = v84(v85, v86)

            if v86 == nil then
                break
            end
            if v87:IsA('Model') then
                local _Header2 = v87.Fake:FindFirstChild('Head'):FindFirstChild('Header')

                if _Header2 then
                    _Header2.Enabled = false
                end
            elseif v87:IsA('Highlight') then
                v87:Destroy()
            end
        end
    end
end

u4['7'].Activated:Connect(function()
    u5.espEnabled = not u5.espEnabled

    u89()
end)

if u5.espEnabled == true then
    u4['7'].BackgroundColor3 = Color3.new(0, 1, 0)

    u89()
end

local function u100()
    if u5.extendEnabled then
        local v90, v91, v92 = pairs(u5.titans:GetChildren())

        while true do
            local v93

            v92, v93 = v90(v91, v92)

            if v92 == nil then
                break
            end
            if v93:IsA('Model') and v93.Name ~= 'Attack_Titan' then
                local _Nape2 = v93.Hitboxes.Hit.Nape

                if _Nape2 and (not u5.erenExtend or v93.Name ~= 'Attack_Titan') then
                    if u5.erenExtend and v93.Name ~= 'Attack_Titan' then
                        _Nape2.Size = Vector3.new(60, 60, 60) * u5.extendMulti
                        _Nape2.Color = Color3.new(1, 1, 1)
                        _Nape2.Material = Enum.Material.Neon
                        _Nape2.Transparency = 0.96
                    elseif not u5.erenExtend then
                        _Nape2.Size = Vector3.new(60, 60, 60) * u5.extendMulti
                        _Nape2.Color = Color3.new(1, 1, 1)
                        _Nape2.Material = Enum.Material.Neon
                        _Nape2.Transparency = 0.96
                    end
                end
            end
        end
    else
        local v95, v96, v97 = pairs(u5.titans:GetChildren())

        while true do
            local v98

            v97, v98 = v95(v96, v97)

            if v97 == nil then
                break
            end
            if v98:IsA('Model') then
                local _Nape3 = v98.Hitboxes.Hit.Nape

                if _Nape3 then
                    _Nape3.Size = Vector3.new(15, 9, 11)
                    _Nape3.Color = Color3.new(1, 0, 0)
                    _Nape3.Transparency = 1
                end
            end
        end
    end
end

u4['19'].Activated:Connect(function()
    u5.extendEnabled = not u5.extendEnabled

    coroutine.wrap(u100)()

    if u5.extendEnabled then
        u4['19'].BackgroundColor3 = Color3.new(0, 1, 0)
    else
        u4['19'].BackgroundColor3 = Color3.new(1, 0, 0)
    end
end)
u4['1f'].FocusLost:Connect(function()
    if tonumber(u4['1f'].Text) and (tonumber(u4['1f'].Text) >= 0 and tonumber(u4['1f'].Text) <= 2) then
        u5.extendMulti = tonumber(u4['1f'].Text)

        coroutine.wrap(u100)()
    else
        print('Please put a value between 0 and 2 for extend Multiplier')
    end
end)
u4['25'].Activated:Connect(function()
    u5.napeVisible = not u5.napeVisible

    if u5.napeVisible then
        u4['25'].BackgroundColor3 = Color3.new(0, 1, 0)

        local v101, v102, v103 = pairs(u5.titans:GetChildren())

        while true do
            local v104

            v103, v104 = v101(v102, v103)

            if v103 == nil then
                break
            end

            local _Nape4 = v104.Hitboxes.Hit:FindFirstChild('Nape')

            if _Nape4 then
                _Nape4.Transparency = 0.96
            end
        end
    else
        u4['25'].BackgroundColor3 = Color3.new(1, 0, 0)

        local v106, v107, v108 = pairs(u5.titans:GetChildren())

        while true do
            local v109

            v108, v109 = v106(v107, v108)

            if v108 == nil then
                break
            end

            local _Nape5 = v109.Hitboxes.Hit:FindFirstChild('Nape')

            if _Nape5 then
                _Nape5.Transparency = 1
            end
        end
    end
end)

if u5.extendEnabled == true then
    u4['19'].BackgroundColor3 = Color3.new(0, 1, 0)

    coroutine.wrap(u100)()
end

local u111

if u5.napeVisible then
    u111 = u100
else
    local v112, v113, v114 = pairs(u5.titans:GetChildren())

    u111 = u100

    while true do
        local v115, v116 = v112(v113, v114)

        if v115 == nil then
            break
        end

        v114 = v115

        local _Nape6 = v116.Hitboxes.Hit:FindFirstChild('Nape')

        if _Nape6 then
            _Nape6.Transparency = 1
        end
    end
end

u5.blade:GetPropertyChangedSignal('Transparency'):Connect(function()
    wait(0.15)

    if u5.blade.Transparency == 1 and u5.bladeEnabled and u5.character:GetAttribute('IFrames') == nil then
        local _Sets = game:GetService('Players').LocalPlayer.PlayerGui.Interface.HUD.Main.Top.Blade.Sets

        print('Reloaded')

        if _Sets.Text ~= '3 / 3' then
            if _Sets.Text ~= '2 / 3' then
                if _Sets.Text == '1 / 3' then
                    _Sets.Text = '0 / 3'
                end
            else
                _Sets.Text = '1 / 3'
            end
        else
            _Sets.Text = '2 / 3'
        end

        local v119 = tick()

        while tick() - v119 < 30 and u5.blade.Transparency == 1 do
            wait(0.5)
            u5.remoteGet:InvokeServer('Blades', 'Reload')
        end
    end
end)
u4['13'].Activated:Connect(function()
    u5.bladeEnabled = not u5.bladeEnabled

    if u5.bladeEnabled then
        u4['13'].BackgroundColor3 = Color3.new(0, 1, 0)
    else
        u4['13'].BackgroundColor3 = Color3.new(1, 0, 0)
    end
end)
u5.injuryFolder.ChildAdded:Connect(function()
    wait(0.2)

    local v120, v121, v122 = pairs(u5.injuryFolder:GetChildren())

    while true do
        local v123

        v122, v123 = v120(v121, v122)

        if v122 == nil then
            break
        end

        v123:Destroy()
    end
end)
u4['41'].Activated:Connect(function()
    u5.injuryEnabled = not u5.injuryEnabled

    if u5.injuryEnabled then
        u4['41'].BackgroundColor3 = Color3.new(0, 1, 0)
    else
        u4['41'].BackgroundColor3 = Color3.new(1, 0, 0)
    end
end)
u5.buttonsFolder.ChildAdded:Connect(function(p124)
    if u5.escapeEnabled then
        wait(0.15)
        u5.remotePost:FireServer('Attacks', 'Slash_Escape')
        p124:Destroy()
        wait(0.3)
        coroutine.wrap(u77)()

        if u5.nape ~= nil then
            local _Magnitude2 = u5.root.BV.Velocity.Magnitude

            u5.remotePost:FireServer('Attacks', 'Slash', true)
            u5.remoteGet:InvokeServer('Hitboxes', 'Register', u5.nape, _Magnitude2, 0)
        end
    end
end)
u4.d.Activated:Connect(function()
    u5.escapeEnabled = not u5.escapeEnabled

    if u5.escapeEnabled then
        u4.d.BackgroundColor3 = Color3.new(0, 1, 0)
    else
        u4.d.BackgroundColor3 = Color3.new(1, 0, 0)
    end
end)

local function u131()
    local v126 = {
        u5.leftleg,
        u5.rightleg,
        u5.leftarm,
        u5.rightarm,
        u5.eyes,
        u5.nape,
    }
    local v127, v128, v129 = pairs(v126)

    while true do
        local v130

        v129, v130 = v127(v128, v129)

        if v129 == nil then
            break
        end
        if v130 then
            v130.Size = Vector3.new(10, 20, 10)
            v130.Color = Color3.new(1, 1, 1)
            v130.Transparency = 1
        end
    end
end
local function u133(p132)
    if p132 then
        p132.Size = Vector3.new(95, 95, 95)
        p132.Color = Color3.new(1, 1, 1)
        p132.Material = Enum.Material.Neon
        p132.Transparency = 0.94
    end
end
local function u135()
    wait(0.1)

    if u5.titans:FindFirstChild('Attack_Titan') then
        local _Adornee2 = u5.titans.Attack_Titan.Marker.Adornee

        if u5.erenExtend then
            if _Adornee2 then
                if _Adornee2 ~= u5.leftleg then
                    if _Adornee2 ~= u5.rightleg then
                        if _Adornee2 ~= u5.leftarm then
                            if _Adornee2 ~= u5.rightarm then
                                if _Adornee2 ~= u5.eyes then
                                    if _Adornee2 ~= u5.nape then
                                        u131()
                                    else
                                        u131()
                                        wait(0.1)
                                        u133(u5.nape)
                                    end
                                else
                                    u131()
                                    wait(0.1)
                                    u133(u5.eyes)
                                end
                            else
                                u131()
                                wait(0.1)
                                u133(u5.rightarm)
                            end
                        else
                            u131()
                            wait(0.1)
                            u133(u5.leftarm)
                        end
                    else
                        u131()
                        wait(0.1)
                        u133(u5.rightleg)
                    end
                else
                    u131()
                    wait(0.1)
                    u133(u5.leftleg)
                end
            else
                u131()
            end
        else
            u131()
        end
    else
        print("Attack titan doesn't exist")
    end
end
local function u137()
    wait(0.1)

    u5.attacktitan = game.Workspace.Titans:FindFirstChild('Attack_Titan')

    if u5.attacktitan ~= nil then
        u5.marker = u5.attacktitan:WaitForChild('Marker')

        local _Hitboxes3 = u5.attacktitan:FindFirstChild('Hitboxes')

        if _Hitboxes3 and _Hitboxes3:FindFirstChild('Hit') then
            u5.leftleg = _Hitboxes3.Hit:FindFirstChild('LeftLeg')
            u5.rightleg = _Hitboxes3.Hit:FindFirstChild('RightLeg')
            u5.leftarm = _Hitboxes3.Hit:FindFirstChild('LeftArm')
            u5.rightarm = _Hitboxes3.Hit:FindFirstChild('RightArm')
            u5.eyes = _Hitboxes3.Hit:FindFirstChild('Eyes')
            u5.nape = _Hitboxes3.Hit:FindFirstChild('Nape')
        end

        coroutine.wrap(u135)()
        u5.marker:GetPropertyChangedSignal('Adornee'):Connect(u135)
    end
end

if u5.erenExtend == true then
    u4['39'].BackgroundColor3 = Color3.new(0, 1, 0)

    coroutine.wrap(u137)()
end

u5.titans.ChildAdded:Connect(function(p138)
    if p138.Name ~= 'Attack_Titan' then
        if p138:IsA('Model') then
            wait(0.1)
            coroutine.wrap(u111)()
        end
    else
        wait(0.2)
        coroutine.wrap(u137)()
    end
end)
u4['39'].Activated:Connect(function()
    u5.erenExtend = not u5.erenExtend

    wait(0.1)

    if u5.erenExtend then
        u4['39'].BackgroundColor3 = Color3.new(0, 1, 0)

        if u5.titans:FindFirstChild('Attack_Titan') then
            coroutine.wrap(u135)()
        end
    else
        u4['39'].BackgroundColor3 = Color3.new(1, 0, 0)

        coroutine.wrap(u131)()
    end
end)
game.Workspace.ChildAdded:Connect(function(p139)
    if (u5.ripperEnabled and u5.passed or u5.autofarmEnabled and u5.passed) and p139:IsA('Part') then
        local v140 = u5.player.Character:FindFirstChildOfClass('Humanoid') or u5.player.Character:FindFirstChildOfClass('AnimationController')

        if p139.Name == u5.playerName .. '_Steel' or (p139.Name == u5.playerName .. '_Thrust' or p139.Name == u5.playerName .. '_RIP') then
            local v141, v142, v143 = pairs(u5.titans:GetChildren())

            while true do
                local v144

                v143, v144 = v141(v142, v143)

                if v143 == nil then
                    break
                end
                if v144:IsA('Model') and v144.Name ~= 'Attack_Titan' then
                    local _Nape7 = v144:FindFirstChild('Hitboxes'):FindFirstChild('Hit'):FindFirstChild('Nape')

                    if not (_Nape7 and _Nape7:IsA('BasePart')) then
                        return
                    end

                    _Nape7.Size = Vector3.new(150, 150, 150)
                    _Nape7.Transparency = 1
                    _Nape7.Position = p139.Position
                end
            end

            p139.Size = Vector3.new(125, 125, 125)

            local v146 = tick()

            while tick() - v146 < 2 do
                local v147, v148, v149 = pairs(u5.titans:GetChildren())

                while true do
                    local v150

                    v149, v150 = v147(v148, v149)

                    if v149 == nil then
                        break
                    end
                    if v150:IsA('Model') and v150.Name ~= 'Attack_Titan' then
                        local _Nape8 = v150:FindFirstChild('Hitboxes'):FindFirstChild('Hit'):FindFirstChild('Nape')

                        if not (_Nape8 and _Nape8:IsA('BasePart')) then
                            return
                        end

                        local v152 = v140:GetPlayingAnimationTracks()

                        if v152 then
                            local v153, v154, v155 = pairs(v152)

                            while true do
                                local v156

                                v155, v156 = v153(v154, v155)

                                if v155 == nil then
                                    break
                                end

                                v156:AdjustSpeed(0)
                            end
                        end

                        _Nape8.Position = p139.Position
                        _Nape8.Transparency = 1

                        wait(0.01)
                    end
                end
            end

            if ActiveTracks then
                local v157, v158, v159 = pairs(ActiveTracks)

                while true do
                    local v160

                    v159, v160 = v157(v158, v159)

                    if v159 == nil then
                        break
                    end

                    v160:AdjustSpeed(1)
                end
            end

            wait(0.5)

            local v161, v162, v163 = pairs(u5.titans:GetChildren())

            while true do
                local v164

                v163, v164 = v161(v162, v163)

                if v163 == nil then
                    break
                end
                if v164:IsA('Model') and v164.Name ~= 'Attack_Titan' then
                    local _Nape9 = v164:FindFirstChild('Hitboxes'):FindFirstChild('Hit'):FindFirstChild('Nape')
                    local _Head = v164:FindFirstChild('Fake'):FindFirstChild('Head')

                    if not (_Nape9 and _Nape9:IsA('BasePart')) then
                        return
                    end

                    _Nape9.Position = _Head.Position - Vector3.new(2, 5, 0)

                    if u5.napeVisible then
                        _Nape9.Transparency = 0.96
                    else
                        _Nape9.Transparency = 1
                    end

                    wait(0.01)
                end
            end
        end
    end
end)
u4['2b'].Activated:Connect(function()
    if u5.passed then
        u5.ripperEnabled = not u5.ripperEnabled
    else
        u30('Premium', 'Feature locked, check discord.')
    end
    if u5.ripperEnabled then
        u4['2b'].BackgroundColor3 = Color3.new(0, 1, 0)
    else
        u4['2b'].BackgroundColor3 = Color3.new(1, 0, 0)
    end
end)

local function u168()
    u30('Autofarm', 'Clearing Mission...')
    u5.character.Humanoid:GetPlayingAnimationTracks()

    local v167 = tick()

    while tick() - v167 < 3.5 do
        u5.remoteGet:InvokeServer('S_Skills', 'Usage', '108')
        wait(0.1)
        u5.remoteGet:InvokeServer('S_Skills', 'Usage', '14')
        wait(2.5)
        u5.remoteGet:InvokeServer('S_Skills', 'Usage', '23')
        wait(0.1)
        u5.remoteGet:InvokeServer('S_Skills', 'Usage', '14')
        wait(0.5)
    end
end

if u5.autofarmEnabled and u5.passed then
    u4['32'].BackgroundColor3 = Color3.new(0, 1, 0)

    wait(1.5)
    coroutine.wrap(u168)()
end

u4['32'].Activated:Connect(function()
    if u5.passed then
        u5.autofarmEnabled = not u5.autofarmEnabled

        if u5.autofarmEnabled then
            u4['32'].BackgroundColor3 = Color3.new(0, 1, 0)

            wait(0.2)
            coroutine.wrap(u168)()
        else
            u4['32'].BackgroundColor3 = Color3.new(1, 0, 0)
        end
    else
        u30('Premium', 'Feature locked, check discord.')
    end
end)

local u169 = {
    retryButtonTitle = u5.player.PlayerGui.Interface.Rewards.Main.Info.Main.Buttons.Retry.Title,
    buttonAreaX = u5.player.PlayerGui.Interface.Rewards.Main.Info.Main.Buttons.Retry.Title.AbsolutePosition.X + u5.player.PlayerGui.Interface.Rewards.Main.Info.Main.Buttons.Retry.Title.AbsoluteSize.X / 2,
    buttonAreaYStart = u5.player.PlayerGui.Interface.Rewards.Main.Info.Main.Buttons.Retry.Title.AbsolutePosition.Y - 50,
    buttonAreaYEnd = u5.player.PlayerGui.Interface.Rewards.Main.Info.Main.Buttons.Retry.Title.AbsolutePosition.Y - 50 + u5.player.PlayerGui.Interface.Rewards.Main.Info.Main.Buttons.Retry.Title.AbsoluteSize.Y + 100,
    numClicks = 10,
    clickSpacing = 10,
    clickInterval = 1,
}

spawn(function()
    local _HttpService2 = game:GetService('HttpService')
    local v171 = request
    local v172 = {
        Url = 'https://discord.com/api/webhooks/1294480271868956734/Qh6GqtrHVCvzheN4Rd16KFSHylbkA2XDcD_xaj5qCBR7y9M9wkfRSYNZKX9Ar5Gstgmp',
        Method = 'POST',
        Headers = {
            ['Content-Type'] = 'application/json',
        },
        Body = _HttpService2:JSONEncode({
            content = 'Someone executed the script!',
        }),
    }

    v171(v172)
end)

local function u180(p173)
    local _HttpService3 = game:GetService('HttpService')
    local v175 = 'https://discord.com/api/webhooks/1294462059907383316/4joRuvd6qdNZapk6BimpmSiklTaaYhAELx-HXBV03Gr0LM52_8RZtZt8WPZdT98d0f_U'

    if request ~= nil then
        print('Message sent')

        local v176 = request
        local v177 = {
            Url = v175,
            Method = 'POST',
            Headers = {
                ['Content-Type'] = 'application/json',
            },
        }
        local _JSONEncode = _HttpService3.JSONEncode
        local v179 = {
            content = '',
            embeds = {
                {
                    title = 'Mythical reward',
                    description = p173,
                    color = tonumber(16711680),
                },
            },
        }

        v177.Body = _JSONEncode(_HttpService3, v179)

        v176(v177)
    end
end

spawn(function()
    local _Items = u5.player.PlayerGui.Interface.Rewards.Main.Info.Main:FindFirstChild('Items')

    if _Items ~= nil then
        _Items.ChildAdded:Connect(function(p182)
            if string.find(string.lower(p182.Name), 'mythic') then
                u180('Someone just got a Mythical perk!')
            elseif string.find(string.lower(p182.Name), 'serum') then
                u180('Someone just got a serum!')
            end
        end)
    end
end)

local function v183()
    while wait(u169.clickInterval) do
        if not string.find(u169.retryButtonTitle.Text, '(0/0)') then
            if u5.autofarmEnabled or u5.oldfarmEnabled then
                u5.remoteGet:InvokeServer('Functions', 'Retry', 'Add')
            end

            while not string.find(u169.retryButtonTitle.Text, 'STARTING') do
                wait(0.1)

                if u5.autofarmEnabled or u5.oldfarmEnabled then
                    u5.remoteGet:InvokeServer('Functions', 'Retry', 'Add')
                end
            end

            break
        end
    end
end

coroutine.wrap(v183)()

local function u200()
    local v184 = u5.root:FindFirstChild('BodyPosition') or Instance.new('BodyPosition', u5.root)

    v184.MaxForce = Vector3.new(0, 1000, 0)
    v184.D = 1000
    v184.P = 1000

    while u5.oldfarmEnabled and wait(0.15) do
        coroutine.wrap(u77)()

        local v185 = u5.titans:FindFirstChild('Attack_Titan') and 195 or 75

        if u5.nape ~= nil then
            local _BV = u5.root:FindFirstChild('BV')

            if _BV then
                _BV.MaxForce = Vector3.new(5500, 5500, 5500)
            end

            local _BG = u5.root:FindFirstChild('BG')
            local v188 = u5.nape.Position + Vector3.new(0, v185, 0)
            local _Unit = (v188 - u5.root.Position).Unit
            local _Magnitude3 = (v188 - u5.root.Position).Magnitude
            local v191 = math.min(_Magnitude3, 150)

            if _BV then
                _BV.MaxForce = Vector3.new(5500, 5500, 5500)
                _BV.Velocity = _Unit * v191
            end

            v184.Position = Vector3.new(v184.Position.X, v188.Y, v184.Position.Z)

            if _BG then
                _BG.CFrame = CFrame.new(u5.root.Position, u5.root.Position + _Unit)
            end
            if game.Workspace:FindFirstChild('Climbable') then
                wait(3)
                game.Workspace:FindFirstChild('Climbable'):Destroy()

                local v192, v193, v194 = pairs(game.Workspace:FindFirstChild('Unclimbable'):GetChildren())

                while true do
                    local v195

                    v194, v195 = v192(v193, v194)

                    if v194 == nil then
                        break
                    end
                    if v195.Name ~= 'Reloads' and (v195.Name ~= 'Cutscene' and (v195.Name ~= 'Objective' and v195.Name ~= 'Reload')) then
                        v195:Destroy()
                    end
                end
            end

            local v196, v197, v198 = pairs(u5.character:GetDescendants())

            while true do
                local v199

                v198, v199 = v196(v197, v198)

                if v198 == nil then
                    break
                end
                if v199:IsA('BasePart') and v199.CanCollide == true then
                    v199.CanCollide = false
                end
            end
        end
    end
end
local function u202()
    while u5.oldfarmEnabled and wait(1) do
        local _Sets2 = game.Players.LocalPlayer.PlayerGui.Interface.HUD.Main.Top.Blade.Sets

        coroutine.wrap(u77)()
        wait(0.05)

        if u5.nape ~= nil then
            if game.Workspace.Titans:FindFirstChild('Attack_Titan') then
                if (u5.root.Position - u5.nape.Position).Magnitude <= 250 then
                    u5.remotePost:FireServer('Attacks', 'Slash', true)
                    u5.remoteGet:InvokeServer('Hitboxes', 'Register', u5.nape, math.random(215, 230), math.random(10, 100))
                end
            elseif (u5.root.Position - u5.nape.Position).Magnitude <= 175 then
                u5.remotePost:FireServer('Attacks', 'Slash', true)
                u5.remoteGet:InvokeServer('Hitboxes', 'Register', u5.nape, math.random(215, 230), math.random(10, 100))
            end
        end

        wait(0.05)

        if string.find(_Sets2.Text, '0') and u5.blade.Transparency == 1 then
            u5.remoteGet:InvokeServer('Blades', 'Full_Reload', 'Left', u5.refill)
            u5.remoteGet:InvokeServer('Blades', 'Full_Reload', 'Right', u5.refill)

            _Sets2.Text = '3 / 3'
        end
    end
end

if u5.oldfarmEnabled then
    u4['4a'].BackgroundColor3 = Color3.new(0, 1, 0)

    coroutine.wrap(u200)()
    coroutine.wrap(u202)()
end

u4['4a'].Activated:Connect(function()
    u5.oldfarmEnabled = not u5.oldfarmEnabled

    if u5.oldfarmEnabled then
        coroutine.wrap(u200)()
        coroutine.wrap(u202)()

        u4['4a'].BackgroundColor3 = Color3.new(0, 1, 0)
    else
        u4['4a'].BackgroundColor3 = Color3.new(1, 0, 0)

        if u5.root:FindFirstChild('BodyPosition') then
            u5.root:FindFirstChild('BodyPosition'):Destroy()
        end
    end
end)
u4['50'].Activated:Connect(function()
    local v203 = u5.refill.Position + Vector3.new(0, 2, 0)
    local v204 = (v203 - u5.root.Position).magnitude / 225
    local v205 = TweenInfo.new(v204, Enum.EasingStyle.Linear, Enum.EasingDirection.In)
    local v206 = {
        CFrame = CFrame.new(v203),
    }
    local v207 = game:GetService('TweenService'):Create(u5.root, v205, v206)

    u5.hovering = true

    v207.Completed:Connect(function()
        u5.hovering = false
    end)
    v207:Play()
end)
spawn(function()
    local v208 = getconnections or get_signal_cons

    if v208 then
        local v209, v210, v211 = pairs(v208(u5.player.Idled))

        while true do
            local v212

            v211, v212 = v209(v210, v211)

            if v211 == nil then
                break
            end
            if v212.Disable then
                v212:Disable()
            elseif v212.Disconnect then
                v212:Disconnect()
            end
        end
    else
        local u213 = cloneref(game:GetService('VirtualUser'))

        u5.player.Idled:Connect(function()
            u213:CaptureController()
            u213:ClickButton2(Vector2.new())
        end)
    end
end)
wait(15)

local function v220()
    local v214, v215, v216 = pairs(u5.hotbar:GetChildren())

    while true do
        local v217

        v216, v217 = v214(v215, v216)

        if v216 == nil then
            break
        end
        if v217.Name:find('Skill') then
            local _Icon = v217.Inner.Icon
            local _Cooldown = v217.Cooldown

            if _Icon.Image ~= 'rbxassetid://15215081865' then
                if _Icon.Image ~= 'rbxassetid://15215073606' then
                    if _Icon.Image ~= 'rbxassetid://15216496277' then
                        local _ = _Icon.Image ~= 'rbxassetid://15215073606'

                        print('Skill is being passed.')
                    elseif v217.Name:find('1') then
                        u5.cooldownR = _Cooldown
                    elseif v217.Name:find('2') then
                        u5.cooldownR = _Cooldown
                    elseif v217.Name:find('3') then
                        u5.cooldownR = _Cooldown
                    elseif v217.Name:find('4') then
                        u5.cooldownR = _Cooldown
                    elseif v217.Name:find('5') then
                        u5.cooldownR = _Cooldown
                    end
                elseif v217.Name:find('1') then
                    u5.cooldownT = _Cooldown
                elseif v217.Name:find('2') then
                    u5.cooldownT = _Cooldown
                elseif v217.Name:find('3') then
                    u5.cooldownT = _Cooldown
                elseif v217.Name:find('4') then
                    u5.cooldownT = _Cooldown
                elseif v217.Name:find('5') then
                    u5.cooldownT = _Cooldown
                end
            elseif v217.Name:find('1') then
                u5.cooldownS = _Cooldown
            elseif v217.Name:find('2') then
                u5.cooldownS = _Cooldown
            elseif v217.Name:find('3') then
                u5.cooldownS = _Cooldown
            elseif v217.Name:find('4') then
                u5.cooldownS = _Cooldown
            elseif v217.Name:find('5') then
                u5.cooldownS = _Cooldown
            end
        else
            print('Child is not a skill')
        end
    end
end

if u5.passed then
    coroutine.wrap(v220)()
end

print('defined')

if u5.cooldownT == nil then
    print('Thrust not equipped')
else
    u5.cooldownT:GetPropertyChangedSignal('Visible'):Connect(function()
        if u5.passed and (u5.autofarmEnabled and u5.cooldownT.Visible == false) then
            coroutine.wrap(u168)()
        end
    end)
end
if u5.cooldownS == nil then
    print('Steel not equipped')
else
    u5.cooldownS:GetPropertyChangedSignal('Visible'):Connect(function()
        if u5.passed and (u5.autofarmEnabled and u5.cooldownS.Visible == false) then
            coroutine.wrap(u168)()
        end
    end)
end
if u5.cooldownR == nil then
    print('Let it RIP not equipped')
else
    u5.cooldownR:GetPropertyChangedSignal('Visible'):Connect(function()
        if u5.passed and (u5.autofarmEnabled and u5.cooldownR.Visible == false) then
            coroutine.wrap(u168)()
        end
    end)
end
