
local u1 = {
    ['1'] = Instance.new('ScreenGui', game:GetService('CoreGui')),
}

u1['1'].IgnoreGuiInset = true
u1['1'].Enabled = false
u1['1'].ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
u1['1'].Name = 'Cubix'
u1['1'].ZIndexBehavior = Enum.ZIndexBehavior.Sibling
u1['2'] = Instance.new('Frame', u1['1'])
u1['2'].ZIndex = 9
u1['2'].BorderSizePixel = 0
u1['2'].BackgroundColor3 = Color3.fromRGB(17, 11, 23)
u1['2'].Size = UDim2.new(0.99926, 0, 0.07519, 0)
u1['2'].Position = UDim2.new(0, 0, 0.92356, 0)
u1['2'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['2'].Name = 'down'
u1['3'] = Instance.new('Frame', u1['2'])
u1['3'].ZIndex = 999
u1['3'].BorderSizePixel = 0
u1['3'].BackgroundColor3 = Color3.fromRGB(55, 46, 69)
u1['3'].Size = UDim2.new(0.034, 0, 0.735, 0)
u1['3'].Position = UDim2.new(0.42487, 0, 0.13421, 0)
u1['3'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['3'].Name = 'Executor'
u1['3'].BackgroundTransparency = 1
u1['4'] = Instance.new('ImageButton', u1['3'])
u1['4'].BorderSizePixel = 0
u1['4'].BackgroundColor3 = Color3.fromRGB(55, 46, 69)
u1['4'].Image = 'rbxassetid://17370961088'
u1['4'].Size = UDim2.new(0.8, 0, 0.8, 0)
u1['4'].BackgroundTransparency = 1
u1['4'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['4'].Position = UDim2.new(0.1, 0, 0.1, 0)
u1['5'] = Instance.new('UICorner', u1['3'])
u1['5'].CornerRadius = UDim.new(0.3, 0)
u1['6'] = Instance.new('UIAspectRatioConstraint', u1['3'])
u1['6'].AspectRatio = 1.04775
u1['7'] = Instance.new('Frame', u1['2'])
u1['7'].ZIndex = 999
u1['7'].BorderSizePixel = 0
u1['7'].BackgroundColor3 = Color3.fromRGB(24, 20, 30)
u1['7'].Size = UDim2.new(0.03411, 0, 0.73496, 0)
u1['7'].Position = UDim2.new(0.52092, 0, 0.13421, 0)
u1['7'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['7'].Name = 'ScriptHub'
u1['7'].BackgroundTransparency = 1
u1['8'] = Instance.new('UICorner', u1['7'])
u1['8'].CornerRadius = UDim.new(0.3, 0)
u1['9'] = Instance.new('ImageButton', u1['7'])
u1['9'].BorderSizePixel = 0
u1['9'].BackgroundColor3 = Color3.fromRGB(55, 46, 69)
u1['9'].Image = 'rbxassetid://17396048026'
u1['9'].Size = UDim2.new(0.59, 0, 0.6, 0)
u1['9'].BackgroundTransparency = 1
u1['9'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['9'].Position = UDim2.new(0.19549, 0, 0.17611, 0)
u1.a = Instance.new('UIAspectRatioConstraint', u1['7'])
u1.a.AspectRatio = 1.05109
u1.b = Instance.new('Frame', u1['2'])
u1.b.ZIndex = 999
u1.b.BorderSizePixel = 0
u1.b.BackgroundColor3 = Color3.fromRGB(24, 20, 30)
u1.b.Size = UDim2.new(0.034, 0, 0.735, 0)
u1.b.Position = UDim2.new(0.47413, 0, 0.149, 0)
u1.b.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.b.Name = 'ScriptCloud'
u1.b.BackgroundTransparency = 1
u1.c = Instance.new('UICorner', u1.b)
u1.c.CornerRadius = UDim.new(0.3, 0)
u1.d = Instance.new('ImageButton', u1.b)
u1.d.BorderSizePixel = 0
u1.d.BackgroundColor3 = Color3.fromRGB(55, 46, 69)
u1.d.Image = 'rbxassetid://17371007130'
u1.d.Size = UDim2.new(1, 0, 0.8, 0)
u1.d.BackgroundTransparency = 1
u1.d.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.d.Position = UDim2.new(0, 0, 0.1, 0)
u1.e = Instance.new('UIAspectRatioConstraint', u1.b)
u1.e.AspectRatio = 1.04775
u1.f = Instance.new('Frame', u1['2'])
u1.f.BorderSizePixel = 0
u1.f.BackgroundColor3 = Color3.fromRGB(24, 20, 30)
u1.f.Size = UDim2.new(0.03693, 0, 0.83333, 0)
u1.f.Position = UDim2.new(0.95707, 0, 0.05251, 0)
u1.f.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.f.Name = 'Settings'
u1.f.BackgroundTransparency = 1
u1['10'] = Instance.new('UICorner', u1.f)
u1['10'].CornerRadius = UDim.new(0.3, 0)
u1['11'] = Instance.new('ImageButton', u1.f)
u1['11'].BorderSizePixel = 0
u1['11'].BackgroundColor3 = Color3.fromRGB(55, 46, 69)
u1['11'].Image = 'rbxassetid://17371011329'
u1['11'].Size = UDim2.new(0.9, 0, 0.8, 0)
u1['11'].BackgroundTransparency = 1
u1['11'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['11'].Position = UDim2.new(0.1, 0, 0.1, 0)
u1['12'] = Instance.new('Folder', u1['2'])
u1['13'] = Instance.new('Frame', u1['12'])
u1['13'].BorderSizePixel = 0
u1['13'].BackgroundColor3 = Color3.fromRGB(22, 18, 28)
u1['13'].Size = UDim2.new(0.03323, 0, 0.75, 0)
u1['13'].Position = UDim2.new(0.00631, 0, 0.11856, 0)
u1['13'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['14'] = Instance.new('UICorner', u1['13'])
u1['14'].CornerRadius = UDim.new(0.3, 0)
u1['15'] = Instance.new('TextLabel', u1['13'])
u1['15'].TextWrapped = true
u1['15'].BorderSizePixel = 0
u1['15'].TextScaled = true
u1['15'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['15'].TextSize = 20
u1['15'].FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u1['15'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['15'].BackgroundTransparency = 1
u1['15'].Size = UDim2.new(3.02222, 0, 0.44444, 0)
u1['15'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['15'].Text = 'Cubix Android'
u1['15'].Position = UDim2.new(1.31335, 0, 0.28538, 0)
u1['16'] = Instance.new('UITextSizeConstraint', u1['15'])
u1['16'].MaxTextSize = 20
u1['17'] = Instance.new('ImageButton', u1['13'])
u1['17'].BorderSizePixel = 0
u1['17'].BackgroundColor3 = Color3.fromRGB(22, 18, 28)
u1['17'].Image = 'rbxassetid://17363232722'
u1['17'].Size = UDim2.new(2.067, 0, 1.178, 0)
u1['17'].BackgroundTransparency = 1
u1['17'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['17'].Position = UDim2.new(-0.533, 0, -0.089, 0)
u1['18'] = Instance.new('Frame', u1['1'])
u1['18'].BorderSizePixel = 0
u1['18'].BackgroundColor3 = Color3.fromRGB(22, 18, 28)
u1['18'].Size = UDim2.new(0.0384, 0, 0.06454, 0)
u1['18'].Position = UDim2.new(0.94797, 0, 0.15741, 0)
u1['18'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['19'] = Instance.new('UICorner', u1['18'])
u1['19'].CornerRadius = UDim.new(0.3, 0)
u1['1a'] = Instance.new('ImageButton', u1['18'])
u1['1a'].BorderSizePixel = 0
u1['1a'].BackgroundColor3 = Color3.fromRGB(22, 18, 28)
u1['1a'].Image = 'rbxassetid://17363232722'
u1['1a'].Size = UDim2.new(2.067, 0, 1.178, 0)
u1['1a'].BackgroundTransparency = 1
u1['1a'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['1a'].Position = UDim2.new(-0.533, 0, -0.089, 0)
u1['1b'] = Instance.new('UIAspectRatioConstraint', u1['1a'])
u1['1b'].AspectRatio = 1.70628
u1['1c'] = Instance.new('UIAspectRatioConstraint', u1['18'])
u1['1c'].AspectRatio = 0.97242
u1['1d'] = Instance.new('Frame', u1['1'])
u1['1d'].BorderSizePixel = 0
u1['1d'].BackgroundColor3 = Color3.fromRGB(31, 31, 31)
u1['1d'].Size = UDim2.new(1.00074, 0, 1, 0)
u1['1d'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['1d'].Name = 'UI'
u1['1d'].BackgroundTransparency = 0.1
u1['1e'] = Instance.new('Frame', u1['1d'])
u1['1e'].BorderSizePixel = 0
u1['1e'].BackgroundColor3 = Color3.fromRGB(24, 19, 30)
u1['1e'].Size = UDim2.new(0.77196, 0, 0.89098, 0)
u1['1e'].Position = UDim2.new(0.09668, 0, 0.09273, 0)
u1['1e'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['1e'].Name = 'Executor'
u1['1e'].BackgroundTransparency = 1
u1['1f'] = Instance.new('Frame', u1['1e'])
u1['1f'].BorderSizePixel = 0
u1['1f'].BackgroundColor3 = Color3.fromRGB(24, 19, 30)
u1['1f'].Size = UDim2.new(1, 0, 0.09621, 0)
u1['1f'].Position = UDim2.new(0.00786, 0, 0.00025, 0)
u1['1f'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['1f'].Name = 'Executor'
u1['20'] = Instance.new('UICorner', u1['1f'])
u1['20'].CornerRadius = UDim.new(0.15, 0)
u1['21'] = Instance.new('TextLabel', u1['1f'])
u1['21'].TextWrapped = true
u1['21'].BorderSizePixel = 0
u1['21'].TextScaled = true
u1['21'].BackgroundColor3 = Color3.fromRGB(22, 18, 28)
u1['21'].TextSize = 15
u1['21'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u1['21'].TextColor3 = Color3.fromRGB(151, 134, 154)
u1['21'].BackgroundTransparency = 1
u1['21'].Size = UDim2.new(0.17838, 0, 0.68503, 0)
u1['21'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['21'].Text = 'Script Editor'
u1['21'].Position = UDim2.new(0.38314, 0, 0.14754, 0)
u1['22'] = Instance.new('UITextSizeConstraint', u1['21'])
u1['22'].MaxTextSize = 20
u1['23'] = Instance.new('Frame', u1['1f'])
u1['23'].BorderSizePixel = 0
u1['23'].BackgroundColor3 = Color3.fromRGB(24, 19, 30)
u1['23'].Size = UDim2.new(1, 0, 0.09726, 0)
u1['23'].Position = UDim2.new(0, 0, 0.91803, 0)
u1['23'].Name = 'Shadow'
u1['24'] = Instance.new('Frame', u1['1e'])
u1['24'].ZIndex = 9
u1['24'].BorderSizePixel = 0
u1['24'].BackgroundColor3 = Color3.fromRGB(17, 11, 23)
u1['24'].Size = UDim2.new(0.12907, 0, 0.39117, 0)
u1['24'].Position = UDim2.new(1.02478, 0, 0.24143, 0)
u1['24'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['24'].Name = 'Buttons'
u1['25'] = Instance.new('UICorner', u1['24'])
u1['25'].CornerRadius = UDim.new(0.15, 0)
u1['26'] = Instance.new('Frame', u1['24'])
u1['26'].BorderSizePixel = 0
u1['26'].BackgroundColor3 = Color3.fromRGB(24, 14, 37)
u1['26'].Size = UDim2.new(0.31933, 0, 0.15323, 0)
u1['26'].Position = UDim2.new(0.08232, 0, 0.02678, 0)
u1['26'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['26'].Name = 'Execute'
u1['27'] = Instance.new('UICorner', u1['26'])
u1['27'].CornerRadius = UDim.new(0.34, 0)
u1['28'] = Instance.new('TextLabel', u1['26'])
u1['28'].TextWrapped = true
u1['28'].BorderSizePixel = 0
u1['28'].TextScaled = true
u1['28'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['28'].TextSize = 13
u1['28'].FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u1['28'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['28'].BackgroundTransparency = 1
u1['28'].Size = UDim2.new(1.55263, 0, 0.52632, 0)
u1['28'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['28'].Text = 'Execute'
u1['28'].Position = UDim2.new(1.09464, 0, 0.23684, 0)
u1['29'] = Instance.new('UITextSizeConstraint', u1['28'])
u1['29'].MaxTextSize = 13
u1['2a'] = Instance.new('ImageButton', u1['26'])
u1['2a'].BorderSizePixel = 0
u1['2a'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['2a'].ImageColor3 = Color3.fromRGB(126, 39, 206)
u1['2a'].Image = 'rbxassetid://15115194626'
u1['2a'].Size = UDim2.new(1.171, 0, 1.211, 0)
u1['2a'].BackgroundTransparency = 1
u1['2a'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['2a'].Position = UDim2.new(-0.056, 0, -0.105, 0)
u1['2b'] = Instance.new('Frame', u1['24'])
u1['2b'].BorderSizePixel = 0
u1['2b'].BackgroundColor3 = Color3.fromRGB(24, 14, 37)
u1['2b'].Size = UDim2.new(0.31933, 0, 0.15323, 0)
u1['2b'].Position = UDim2.new(0.08232, 0, 0.2324, 0)
u1['2b'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['2b'].Name = 'Clear'
u1['2c'] = Instance.new('UICorner', u1['2b'])
u1['2c'].CornerRadius = UDim.new(0.34, 0)
u1['2d'] = Instance.new('TextLabel', u1['2b'])
u1['2d'].TextWrapped = true
u1['2d'].BorderSizePixel = 0
u1['2d'].TextScaled = true
u1['2d'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['2d'].TextSize = 13
u1['2d'].FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u1['2d'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['2d'].BackgroundTransparency = 1
u1['2d'].Size = UDim2.new(1.55263, 0, 0.52632, 0)
u1['2d'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['2d'].Text = 'Clear'
u1['2d'].Position = UDim2.new(1.09464, 0, 0.23684, 0)
u1['2e'] = Instance.new('UITextSizeConstraint', u1['2d'])
u1['2e'].MaxTextSize = 13
u1['2f'] = Instance.new('ImageButton', u1['2b'])
u1['2f'].BorderSizePixel = 0
u1['2f'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['2f'].Image = 'rbxassetid://17371137758'
u1['2f'].Size = UDim2.new(0.841, 0, 0.737, 0)
u1['2f'].BackgroundTransparency = 1
u1['2f'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['2f'].Position = UDim2.new(0.079, 0, 0.132, 0)
u1['30'] = Instance.new('Frame', u1['24'])
u1['30'].BorderSizePixel = 0
u1['30'].BackgroundColor3 = Color3.fromRGB(24, 14, 37)
u1['30'].Size = UDim2.new(0.31933, 0, 0.15323, 0)
u1['30'].Position = UDim2.new(0.08232, 0, 0.623, 0)
u1['30'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['30'].Name = 'Paste'
u1['31'] = Instance.new('UICorner', u1['30'])
u1['31'].CornerRadius = UDim.new(0.34, 0)
u1['32'] = Instance.new('TextLabel', u1['30'])
u1['32'].TextWrapped = true
u1['32'].BorderSizePixel = 0
u1['32'].TextScaled = true
u1['32'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['32'].TextSize = 13
u1['32'].FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u1['32'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['32'].BackgroundTransparency = 1
u1['32'].Size = UDim2.new(1.55263, 0, 0.52632, 0)
u1['32'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['32'].Text = 'Paste'
u1['32'].Position = UDim2.new(1.09464, 0, 0.23684, 0)
u1['33'] = Instance.new('UITextSizeConstraint', u1['32'])
u1['33'].MaxTextSize = 13
u1['34'] = Instance.new('ImageButton', u1['30'])
u1['34'].BorderSizePixel = 0
u1['34'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['34'].Image = 'rbxassetid://17371207595'
u1['34'].Size = UDim2.new(0.841, 0, 0.737, 0)
u1['34'].BackgroundTransparency = 1
u1['34'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['34'].Position = UDim2.new(0.079, 0, 0.132, 0)
u1['35'] = Instance.new('Frame', u1['24'])
u1['35'].BorderSizePixel = 0
u1['35'].BackgroundColor3 = Color3.fromRGB(24, 14, 37)
u1['35'].Size = UDim2.new(0.31933, 0, 0.15323, 0)
u1['35'].Position = UDim2.new(0.08232, 0, 0.80941, 0)
u1['35'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['35'].Name = 'Clipbaord'
u1['36'] = Instance.new('UICorner', u1['35'])
u1['36'].CornerRadius = UDim.new(0.34, 0)
u1['37'] = Instance.new('TextLabel', u1['35'])
u1['37'].TextWrapped = true
u1['37'].BorderSizePixel = 0
u1['37'].TextScaled = true
u1['37'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['37'].TextSize = 13
u1['37'].FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u1['37'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['37'].BackgroundTransparency = 1
u1['37'].Size = UDim2.new(1.55263, 0, 0.52632, 0)
u1['37'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['37'].Text = 'Clipbaord'
u1['37'].Position = UDim2.new(1.09464, 0, 0.23684, 0)
u1['38'] = Instance.new('UITextSizeConstraint', u1['37'])
u1['38'].MaxTextSize = 13
u1['39'] = Instance.new('ImageButton', u1['35'])
u1['39'].BorderSizePixel = 0
u1['39'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['39'].Image = 'rbxassetid://17371144983'
u1['39'].Size = UDim2.new(0.841, 0, 0.737, 0)
u1['39'].BackgroundTransparency = 1
u1['39'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['39'].Position = UDim2.new(0.079, 0, 0.132, 0)
u1['3a'] = Instance.new('Frame', u1['24'])
u1['3a'].BorderSizePixel = 0
u1['3a'].BackgroundColor3 = Color3.fromRGB(24, 14, 37)
u1['3a'].Size = UDim2.new(0.31933, 0, 0.15323, 0)
u1['3a'].Position = UDim2.new(0.08232, 0, 0.42683, 0)
u1['3a'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['3a'].Name = 'Copy'
u1['3b'] = Instance.new('UICorner', u1['3a'])
u1['3b'].CornerRadius = UDim.new(0.34, 0)
u1['3c'] = Instance.new('TextLabel', u1['3a'])
u1['3c'].TextWrapped = true
u1['3c'].BorderSizePixel = 0
u1['3c'].TextScaled = true
u1['3c'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['3c'].TextSize = 13
u1['3c'].FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u1['3c'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['3c'].BackgroundTransparency = 1
u1['3c'].Size = UDim2.new(1.55263, 0, 0.52632, 0)
u1['3c'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['3c'].Text = 'Copy'
u1['3c'].Position = UDim2.new(1.09464, 0, 0.23684, 0)
u1['3d'] = Instance.new('UITextSizeConstraint', u1['3c'])
u1['3d'].MaxTextSize = 13
u1['3e'] = Instance.new('ImageButton', u1['3a'])
u1['3e'].BorderSizePixel = 0
u1['3e'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['3e'].Image = 'rbxassetid://17371207595'
u1['3e'].Size = UDim2.new(0.841, 0, 0.737, 0)
u1['3e'].BackgroundTransparency = 1
u1['3e'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['3e'].Position = UDim2.new(0.079, 0, 0.132, 0)
u1['3f'] = Instance.new('UIStroke', u1['24'])
u1['3f'].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1['3f'].Thickness = 4
u1['3f'].Color = Color3.fromRGB(26, 16, 35)
u1['40'] = Instance.new('Frame', u1['1e'])
u1['40'].BorderSizePixel = 0
u1['40'].BackgroundColor3 = Color3.fromRGB(17, 11, 23)
u1['40'].Size = UDim2.new(1, 0, 0.718, 0)
u1['40'].Position = UDim2.new(0.00808, 0, 0.09646, 0)
u1['40'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['40'].Name = 'ExecutorPage'
u1['41'] = Instance.new('UICorner', u1['40'])
u1['42'] = Instance.new('ScrollingFrame', u1['40'])
u1['42'].Active = true
u1['42'].BorderSizePixel = 0
u1['42'].CanvasSize = UDim2.new(0, 0, 5, 0)
u1['42'].BackgroundColor3 = Color3.fromRGB(17, 11, 23)
u1['42'].Size = UDim2.new(0.99271, 0, 0.99795, 0)
u1['42'].ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
u1['42'].Position = UDim2.new(0, 0, 0.00205, 0)
u1['42'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['42'].BackgroundTransparency = 1
u1['43'] = Instance.new('Frame', u1['42'])
u1['43'].Visible = false
u1['43'].BorderSizePixel = 0
u1['43'].BackgroundColor3 = Color3.fromRGB(32, 31, 32)
u1['43'].Size = UDim2.new(0.17, 0, 2, 0)
u1['43'].Position = UDim2.new(0.803, 0, 0, 0)
u1['43'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['44'] = Instance.new('LocalScript', u1['43'])
u1['45'] = Instance.new('TextLabel', u1['43'])
u1['45'].TextWrapped = true
u1['45'].ZIndex = 5
u1['45'].TextXAlignment = Enum.TextXAlignment.Left
u1['45'].TextYAlignment = Enum.TextYAlignment.Top
u1['45'].TextScaled = true
u1['45'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['45'].TextSize = 5
u1['45'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['45'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['45'].BackgroundTransparency = 1
u1['45'].Size = UDim2.new(1, 0, 2, 0)
u1['45'].ClipsDescendants = true
u1['45'].Text = ''
u1['45'].Name = 'Tokens_'
u1['45'].Position = UDim2.new(0, 0, 0, 0)
u1['46'] = Instance.new('UITextSizeConstraint', u1['45'])
u1['46'].MaxTextSize = 5
u1['47'] = Instance.new('TextLabel', u1['43'])
u1['47'].TextWrapped = true
u1['47'].ZIndex = 5
u1['47'].TextXAlignment = Enum.TextXAlignment.Left
u1['47'].TextYAlignment = Enum.TextYAlignment.Top
u1['47'].TextScaled = true
u1['47'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['47'].TextSize = 5
u1['47'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['47'].TextColor3 = Color3.fromRGB(174, 242, 150)
u1['47'].BackgroundTransparency = 1
u1['47'].Size = UDim2.new(1, 0, 2, 0)
u1['47'].ClipsDescendants = true
u1['47'].Text = ''
u1['47'].Name = 'Strings_'
u1['47'].Position = UDim2.new(0, 0, 0, 0)
u1['48'] = Instance.new('UITextSizeConstraint', u1['47'])
u1['48'].MaxTextSize = 5
u1['49'] = Instance.new('TextLabel', u1['43'])
u1['49'].TextWrapped = true
u1['49'].ZIndex = 5
u1['49'].TextXAlignment = Enum.TextXAlignment.Left
u1['49'].TextYAlignment = Enum.TextYAlignment.Top
u1['49'].TextScaled = true
u1['49'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['49'].TextSize = 5
u1['49'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['49'].TextColor3 = Color3.fromRGB(0, 145, 255)
u1['49'].BackgroundTransparency = 1
u1['49'].Size = UDim2.new(1, 0, 2, 0)
u1['49'].ClipsDescendants = true
u1['49'].Text = ''
u1['49'].Name = 'RemoteHighlight_'
u1['49'].Position = UDim2.new(0, 0, 0, 0)
u1['4a'] = Instance.new('UITextSizeConstraint', u1['49'])
u1['4a'].MaxTextSize = 5
u1['4b'] = Instance.new('TextLabel', u1['43'])
u1['4b'].TextWrapped = true
u1['4b'].ZIndex = 5
u1['4b'].TextXAlignment = Enum.TextXAlignment.Left
u1['4b'].TextYAlignment = Enum.TextYAlignment.Top
u1['4b'].TextScaled = true
u1['4b'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['4b'].TextSize = 5
u1['4b'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['4b'].TextColor3 = Color3.fromRGB(255, 199, 0)
u1['4b'].BackgroundTransparency = 1
u1['4b'].Size = UDim2.new(1, 0, 2, 0)
u1['4b'].ClipsDescendants = true
u1['4b'].Text = ''
u1['4b'].Name = 'Numbers_'
u1['4b'].Position = UDim2.new(0, 0, 0, 0)
u1['4c'] = Instance.new('UITextSizeConstraint', u1['4b'])
u1['4c'].MaxTextSize = 5
u1['4d'] = Instance.new('TextLabel', u1['43'])
u1['4d'].TextWrapped = true
u1['4d'].ZIndex = 5
u1['4d'].TextXAlignment = Enum.TextXAlignment.Left
u1['4d'].TextYAlignment = Enum.TextYAlignment.Top
u1['4d'].TextScaled = true
u1['4d'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['4d'].TextSize = 5
u1['4d'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['4d'].TextColor3 = Color3.fromRGB(249, 110, 125)
u1['4d'].BackgroundTransparency = 1
u1['4d'].Size = UDim2.new(1, 0, 2, 0)
u1['4d'].ClipsDescendants = true
u1['4d'].Text = ''
u1['4d'].Name = 'Keywords_'
u1['4d'].Position = UDim2.new(0, 0, 0, 0)
u1['4e'] = Instance.new('UITextSizeConstraint', u1['4d'])
u1['4e'].MaxTextSize = 5
u1['4f'] = Instance.new('TextLabel', u1['43'])
u1['4f'].TextWrapped = true
u1['4f'].ZIndex = 5
u1['4f'].TextXAlignment = Enum.TextXAlignment.Left
u1['4f'].TextYAlignment = Enum.TextYAlignment.Top
u1['4f'].TextScaled = true
u1['4f'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['4f'].TextSize = 5
u1['4f'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['4f'].TextColor3 = Color3.fromRGB(133, 215, 248)
u1['4f'].BackgroundTransparency = 1
u1['4f'].Size = UDim2.new(1, 0, 2, 0)
u1['4f'].ClipsDescendants = true
u1['4f'].Text = ''
u1['4f'].Name = 'Globals_'
u1['4f'].Position = UDim2.new(0, 0, 0, 0)
u1['50'] = Instance.new('UITextSizeConstraint', u1['4f'])
u1['50'].MaxTextSize = 5
u1['51'] = Instance.new('TextLabel', u1['43'])
u1['51'].TextWrapped = true
u1['51'].ZIndex = 5
u1['51'].TextXAlignment = Enum.TextXAlignment.Left
u1['51'].TextYAlignment = Enum.TextYAlignment.Top
u1['51'].TextScaled = true
u1['51'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['51'].TextSize = 5
u1['51'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['51'].TextColor3 = Color3.fromRGB(60, 201, 60)
u1['51'].BackgroundTransparency = 1
u1['51'].Size = UDim2.new(1, 0, 2, 0)
u1['51'].ClipsDescendants = true
u1['51'].Text = ''
u1['51'].Name = 'Comments_'
u1['51'].Position = UDim2.new(0, 0, 0, 0)
u1['52'] = Instance.new('UITextSizeConstraint', u1['51'])
u1['52'].MaxTextSize = 5
u1['53'] = Instance.new('TextLabel', u1['43'])
u1['53'].TextWrapped = true
u1['53'].BorderSizePixel = 0
u1['53'].TextXAlignment = Enum.TextXAlignment.Left
u1['53'].TextYAlignment = Enum.TextYAlignment.Top
u1['53'].TextScaled = true
u1['53'].BackgroundColor3 = Color3.fromRGB(32, 31, 32)
u1['53'].TextSize = 5
u1['53'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['53'].TextColor3 = Color3.fromRGB(255, 253, 255)
u1['53'].BackgroundTransparency = 1
u1['53'].Size = UDim2.new(1, 0, 2, 0)
u1['53'].ClipsDescendants = true
u1['53'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['53'].Text = ''
u1['53'].Name = 'lol'
u1['53'].Position = UDim2.new(0.00065, 0, 0, 0)
u1['54'] = Instance.new('UITextSizeConstraint', u1['53'])
u1['54'].MaxTextSize = 5
u1['55'] = Instance.new('TextBox', u1['42'])
u1['55'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['55'].PlaceholderColor3 = Color3.fromRGB(151, 134, 154)
u1['55'].ZIndex = 3
u1['55'].TextXAlignment = Enum.TextXAlignment.Left
u1['55'].TextWrapped = true
u1['55'].TextSize = 15
u1['55'].Name = 'Source'
u1['55'].TextYAlignment = Enum.TextYAlignment.Top
u1['55'].BackgroundColor3 = Color3.fromRGB(17, 11, 23)
u1['55'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['55'].MultiLine = true
u1['55'].ClearTextOnFocus = false
u1['55'].ClipsDescendants = true
u1['55'].PlaceholderText = 'print("Cubical")'
u1['55'].Size = UDim2.new(0.93945, 0, 6826.96338, 0)
u1['55'].Position = UDim2.new(0.043, 0, 0, 0)
u1['55'].Text = ''
u1['55'].BackgroundTransparency = 1
u1['56'] = Instance.new('Folder', u1['55'])
u1['56'].Name = 'backup'
u1['57'] = Instance.new('TextLabel', u1['56'])
u1['57'].TextWrapped = true
u1['57'].ZIndex = 4
u1['57'].TextXAlignment = Enum.TextXAlignment.Left
u1['57'].TextYAlignment = Enum.TextYAlignment.Top
u1['57'].TextScaled = true
u1['57'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['57'].TextSize = 15
u1['57'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['57'].TextColor3 = Color3.fromRGB(255, 199, 0)
u1['57'].BackgroundTransparency = 1
u1['57'].Size = UDim2.new(1, 0, 1, 0)
u1['57'].ClipsDescendants = true
u1['57'].Text = ''
u1['57'].Name = 'Numbers_'
u1['57'].Position = UDim2.new(0, 0, 0, 0)
u1['58'] = Instance.new('UITextSizeConstraint', u1['57'])
u1['58'].MaxTextSize = 15
u1['59'] = Instance.new('TextLabel', u1['56'])
u1['59'].TextWrapped = true
u1['59'].ZIndex = 5
u1['59'].TextXAlignment = Enum.TextXAlignment.Left
u1['59'].TextYAlignment = Enum.TextYAlignment.Top
u1['59'].TextScaled = true
u1['59'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['59'].TextSize = 15
u1['59'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['59'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['59'].BackgroundTransparency = 1
u1['59'].Size = UDim2.new(1, 0, 1, 0)
u1['59'].ClipsDescendants = true
u1['59'].Text = ''
u1['59'].Name = 'Tokens_'
u1['59'].Position = UDim2.new(0, 0, 0, 0)
u1['5a'] = Instance.new('UITextSizeConstraint', u1['59'])
u1['5a'].MaxTextSize = 15
u1['5b'] = Instance.new('TextLabel', u1['56'])
u1['5b'].TextWrapped = true
u1['5b'].ZIndex = 5
u1['5b'].TextXAlignment = Enum.TextXAlignment.Left
u1['5b'].TextYAlignment = Enum.TextYAlignment.Top
u1['5b'].TextScaled = true
u1['5b'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['5b'].TextSize = 15
u1['5b'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['5b'].TextColor3 = Color3.fromRGB(174, 242, 150)
u1['5b'].BackgroundTransparency = 1
u1['5b'].Size = UDim2.new(1, 0, 1, 0)
u1['5b'].ClipsDescendants = true
u1['5b'].Text = ''
u1['5b'].Name = 'Strings_'
u1['5b'].Position = UDim2.new(0, 0, 0, 0)
u1['5c'] = Instance.new('UITextSizeConstraint', u1['5b'])
u1['5c'].MaxTextSize = 15
u1['5d'] = Instance.new('TextLabel', u1['56'])
u1['5d'].TextWrapped = true
u1['5d'].ZIndex = 5
u1['5d'].TextXAlignment = Enum.TextXAlignment.Left
u1['5d'].TextYAlignment = Enum.TextYAlignment.Top
u1['5d'].TextScaled = true
u1['5d'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['5d'].TextSize = 15
u1['5d'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['5d'].TextColor3 = Color3.fromRGB(0, 145, 255)
u1['5d'].BackgroundTransparency = 1
u1['5d'].Size = UDim2.new(1, 0, 1, 0)
u1['5d'].ClipsDescendants = true
u1['5d'].Text = ''
u1['5d'].Name = 'RemoteHighlight_'
u1['5d'].Position = UDim2.new(0, 0, 0, 0)
u1['5e'] = Instance.new('UITextSizeConstraint', u1['5d'])
u1['5e'].MaxTextSize = 15
u1['5f'] = Instance.new('TextLabel', u1['56'])
u1['5f'].TextWrapped = true
u1['5f'].ZIndex = 5
u1['5f'].TextXAlignment = Enum.TextXAlignment.Left
u1['5f'].TextYAlignment = Enum.TextYAlignment.Top
u1['5f'].TextScaled = true
u1['5f'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['5f'].TextSize = 15
u1['5f'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['5f'].TextColor3 = Color3.fromRGB(249, 110, 125)
u1['5f'].BackgroundTransparency = 1
u1['5f'].Size = UDim2.new(1, 0, 1, 0)
u1['5f'].ClipsDescendants = true
u1['5f'].Text = ''
u1['5f'].Name = 'Keywords_'
u1['5f'].Position = UDim2.new(0, 0, 0, 0)
u1['60'] = Instance.new('UITextSizeConstraint', u1['5f'])
u1['60'].MaxTextSize = 15
u1['61'] = Instance.new('TextLabel', u1['56'])
u1['61'].TextWrapped = true
u1['61'].ZIndex = 5
u1['61'].TextXAlignment = Enum.TextXAlignment.Left
u1['61'].TextYAlignment = Enum.TextYAlignment.Top
u1['61'].TextScaled = true
u1['61'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['61'].TextSize = 15
u1['61'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['61'].TextColor3 = Color3.fromRGB(133, 215, 248)
u1['61'].BackgroundTransparency = 1
u1['61'].Size = UDim2.new(1, 0, 1, 0)
u1['61'].ClipsDescendants = true
u1['61'].Text = ''
u1['61'].Name = 'Globals_'
u1['61'].Position = UDim2.new(0, 0, 0, 0)
u1['62'] = Instance.new('UITextSizeConstraint', u1['61'])
u1['62'].MaxTextSize = 15
u1['63'] = Instance.new('TextLabel', u1['56'])
u1['63'].TextWrapped = true
u1['63'].ZIndex = 5
u1['63'].TextXAlignment = Enum.TextXAlignment.Left
u1['63'].TextYAlignment = Enum.TextYAlignment.Top
u1['63'].TextScaled = true
u1['63'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['63'].TextSize = 15
u1['63'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['63'].TextColor3 = Color3.fromRGB(60, 201, 60)
u1['63'].BackgroundTransparency = 1
u1['63'].Size = UDim2.new(1, 0, 1, 0)
u1['63'].ClipsDescendants = true
u1['63'].Text = ''
u1['63'].Name = 'Comments_'
u1['64'] = Instance.new('UITextSizeConstraint', u1['63'])
u1['64'].MaxTextSize = 15
u1['65'] = Instance.new('TextBox', u1['55'])
u1['65'].Interactable = false
u1['65'].TextColor3 = Color3.fromRGB(60, 201, 60)
u1['65'].ZIndex = 5
u1['65'].TextEditable = false
u1['65'].TextXAlignment = Enum.TextXAlignment.Left
u1['65'].TextWrapped = true
u1['65'].TextSize = 15
u1['65'].Name = 'Comments_'
u1['65'].TextYAlignment = Enum.TextYAlignment.Top
u1['65'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['65'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['65'].ClipsDescendants = true
u1['65'].Size = UDim2.new(1, 0, 1, 0)
u1['65'].Text = ''
u1['65'].BackgroundTransparency = 1
u1['66'] = Instance.new('TextBox', u1['55'])
u1['66'].Interactable = false
u1['66'].TextColor3 = Color3.fromRGB(133, 215, 248)
u1['66'].ZIndex = 5
u1['66'].TextEditable = false
u1['66'].TextXAlignment = Enum.TextXAlignment.Left
u1['66'].TextWrapped = true
u1['66'].TextSize = 15
u1['66'].Name = 'Globals_'
u1['66'].TextYAlignment = Enum.TextYAlignment.Top
u1['66'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['66'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['66'].ClipsDescendants = true
u1['66'].Size = UDim2.new(1, 0, 1, 0)
u1['66'].Position = UDim2.new(0, 0, 0, 0)
u1['66'].Text = ''
u1['66'].BackgroundTransparency = 1
u1['67'] = Instance.new('TextBox', u1['55'])
u1['67'].Interactable = false
u1['67'].TextColor3 = Color3.fromRGB(249, 110, 125)
u1['67'].ZIndex = 5
u1['67'].TextEditable = false
u1['67'].TextXAlignment = Enum.TextXAlignment.Left
u1['67'].TextWrapped = true
u1['67'].TextSize = 15
u1['67'].Name = 'Keywords_'
u1['67'].TextYAlignment = Enum.TextYAlignment.Top
u1['67'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['67'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['67'].ClipsDescendants = true
u1['67'].Size = UDim2.new(1, 0, 1, 0)
u1['67'].Position = UDim2.new(0, 0, 0, 0)
u1['67'].Text = ''
u1['67'].BackgroundTransparency = 1
u1['68'] = Instance.new('TextBox', u1['55'])
u1['68'].Interactable = false
u1['68'].TextColor3 = Color3.fromRGB(255, 199, 0)
u1['68'].ZIndex = 4
u1['68'].TextEditable = false
u1['68'].TextXAlignment = Enum.TextXAlignment.Left
u1['68'].TextWrapped = true
u1['68'].TextSize = 15
u1['68'].Name = 'Numbers_'
u1['68'].TextYAlignment = Enum.TextYAlignment.Top
u1['68'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['68'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['68'].ClipsDescendants = true
u1['68'].Size = UDim2.new(1, 0, 1, 0)
u1['68'].Position = UDim2.new(0, 0, 0, 0)
u1['68'].Text = ''
u1['68'].BackgroundTransparency = 1
u1['69'] = Instance.new('TextBox', u1['55'])
u1['69'].Interactable = false
u1['69'].TextColor3 = Color3.fromRGB(0, 145, 255)
u1['69'].ZIndex = 5
u1['69'].TextEditable = false
u1['69'].TextXAlignment = Enum.TextXAlignment.Left
u1['69'].TextWrapped = true
u1['69'].TextSize = 15
u1['69'].Name = 'RemoteHighlight_'
u1['69'].TextYAlignment = Enum.TextYAlignment.Top
u1['69'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['69'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['69'].ClipsDescendants = true
u1['69'].Size = UDim2.new(1, 0, 1, 0)
u1['69'].Position = UDim2.new(0, 0, 0, 0)
u1['69'].Text = ''
u1['69'].BackgroundTransparency = 1
u1['6a'] = Instance.new('TextBox', u1['55'])
u1['6a'].Interactable = false
u1['6a'].TextColor3 = Color3.fromRGB(174, 242, 150)
u1['6a'].ZIndex = 5
u1['6a'].TextEditable = false
u1['6a'].TextXAlignment = Enum.TextXAlignment.Left
u1['6a'].TextWrapped = true
u1['6a'].TextSize = 15
u1['6a'].Name = 'Strings_'
u1['6a'].TextYAlignment = Enum.TextYAlignment.Top
u1['6a'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['6a'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['6a'].ClipsDescendants = true
u1['6a'].Size = UDim2.new(1, 0, 1, 0)
u1['6a'].Position = UDim2.new(0, 0, 0, 0)
u1['6a'].Text = ''
u1['6a'].BackgroundTransparency = 1
u1['6b'] = Instance.new('TextBox', u1['55'])
u1['6b'].Interactable = false
u1['6b'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['6b'].ZIndex = 5
u1['6b'].TextEditable = false
u1['6b'].TextXAlignment = Enum.TextXAlignment.Left
u1['6b'].TextWrapped = true
u1['6b'].TextSize = 15
u1['6b'].Name = 'Tokens_'
u1['6b'].TextYAlignment = Enum.TextYAlignment.Top
u1['6b'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['6b'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['6b'].ClipsDescendants = true
u1['6b'].Size = UDim2.new(1, 0, 1, 0)
u1['6b'].Position = UDim2.new(0, 0, 0, 0)
u1['6b'].Text = ''
u1['6b'].BackgroundTransparency = 1
u1['6c'] = Instance.new('TextLabel', u1['42'])
u1['6c'].TextWrapped = true
u1['6c'].BorderSizePixel = 0
u1['6c'].TextYAlignment = Enum.TextYAlignment.Top
u1['6c'].BackgroundColor3 = Color3.fromRGB(22, 18, 28)
u1['6c'].TextSize = 15
u1['6c'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['6c'].TextColor3 = Color3.fromRGB(151, 134, 154)
u1['6c'].Size = UDim2.new(0.03758, 0, 10.32159, 0)
u1['6c'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['6c'].Text = '1'
u1['6c'].Position = UDim2.new(0, 0, 0, 0)
u1['6d'] = Instance.new('UITextSizeConstraint', u1['6c'])
u1['6d'].MaxTextSize = 15
u1['6e'] = Instance.new('UICorner', u1['42'])
u1['6f'] = Instance.new('Frame', u1['1d'])
u1['6f'].Visible = false
u1['6f'].BorderSizePixel = 0
u1['6f'].BackgroundColor3 = Color3.fromRGB(24, 19, 30)
u1['6f'].Size = UDim2.new(0.68044, 0, 0.79449, 0)
u1['6f'].Position = UDim2.new(0.15867, 0, 0.15288, 0)
u1['6f'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['6f'].Name = 'ScriptHub'
u1['6f'].BackgroundTransparency = 1
u1['70'] = Instance.new('Frame', u1['6f'])
u1['70'].BorderSizePixel = 0
u1['70'].BackgroundColor3 = Color3.fromRGB(24, 19, 30)
u1['70'].Size = UDim2.new(1, 0, 0.09621, 0)
u1['70'].Position = UDim2.new(0.01713, 0, -0.00273, 0)
u1['70'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['70'].Name = 'Executor'
u1['71'] = Instance.new('UICorner', u1['70'])
u1['71'].CornerRadius = UDim.new(0.15, 0)
u1['72'] = Instance.new('TextLabel', u1['70'])
u1['72'].TextWrapped = true
u1['72'].BorderSizePixel = 0
u1['72'].TextScaled = true
u1['72'].BackgroundColor3 = Color3.fromRGB(22, 18, 28)
u1['72'].TextSize = 15
u1['72'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u1['72'].TextColor3 = Color3.fromRGB(151, 134, 154)
u1['72'].BackgroundTransparency = 1
u1['72'].Size = UDim2.new(0.17838, 0, 0.68503, 0)
u1['72'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['72'].Text = 'Scripts Hub'
u1['72'].Position = UDim2.new(0.40158, 0, 0.14754, 0)
u1['73'] = Instance.new('UITextSizeConstraint', u1['72'])
u1['73'].MaxTextSize = 20
u1['74'] = Instance.new('Frame', u1['70'])
u1['74'].BorderSizePixel = 0
u1['74'].BackgroundColor3 = Color3.fromRGB(24, 19, 30)
u1['74'].Size = UDim2.new(1, 0, 0.09726, 0)
u1['74'].Position = UDim2.new(0, 0, 0.91803, 0)
u1['74'].Name = 'Shadow'
u1['75'] = Instance.new('Frame', u1['6f'])
u1['75'].BorderSizePixel = 0
u1['75'].BackgroundColor3 = Color3.fromRGB(17, 11, 23)
u1['75'].Size = UDim2.new(1, 0, 0.718, 0)
u1['75'].Position = UDim2.new(0.01627, 0, 0.09348, 0)
u1['75'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['75'].Name = 'ExecutorPage'
u1['76'] = Instance.new('UICorner', u1['75'])
u1['77'] = Instance.new('ScrollingFrame', u1['75'])
u1['77'].Active = true
u1['77'].BorderSizePixel = 0
u1['77'].BackgroundColor3 = Color3.fromRGB(16, 16, 17)
u1['77'].Name = 'SearchPage'
u1['77'].Size = UDim2.new(0.99978, 0, 0.99795, 0)
u1['77'].ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
u1['77'].Position = UDim2.new(0, 0, 0.00205, 0)
u1['77'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['77'].BackgroundTransparency = 1
u1['78'] = Instance.new('Frame', u1['77'])
u1['78'].BorderSizePixel = 0
u1['78'].BackgroundColor3 = Color3.fromRGB(16, 16, 17)
u1['78'].Size = UDim2.new(1, 0, 1, 0)
u1['78'].Position = UDim2.new(0, 0, 0.06, 0)
u1['78'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['78'].Name = 'mAIN'
u1['78'].BackgroundTransparency = 1
u1['79'] = Instance.new('Folder', u1['78'])
u1['7a'] = Instance.new('Frame', u1['79'])
u1['7a'].Visible = false
u1['7a'].BorderSizePixel = 0
u1['7a'].BackgroundColor3 = Color3.fromRGB(17, 11, 23)
u1['7a'].Size = UDim2.new(0.29516, 0, 0.45614, 0)
u1['7a'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['7a'].Name = 'ui9'
u1['7b'] = Instance.new('UICorner', u1['7a'])
u1['7b'].CornerRadius = UDim.new(0, 6)
u1['7c'] = Instance.new('ImageLabel', u1['7a'])
u1['7c'].BorderSizePixel = 0
u1['7c'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['7c'].Image = 'rbxassetid://17383983244'
u1['7c'].Size = UDim2.new(0.9899, 0, 0.82294, 0)
u1['7c'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['7c'].BackgroundTransparency = 1
u1['7c'].Position = UDim2.new(0, 0, 0, 0)
u1['7d'] = Instance.new('TextLabel', u1['7a'])
u1['7d'].TextWrapped = true
u1['7d'].BorderSizePixel = 0
u1['7d'].TextXAlignment = Enum.TextXAlignment.Left
u1['7d'].TextScaled = true
u1['7d'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['7d'].TextSize = 25
u1['7d'].FontFace = Font.new('rbxassetid://12187377099', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u1['7d'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['7d'].BackgroundTransparency = 1
u1['7d'].Size = UDim2.new(0.952, 0, 0.09986, 0)
u1['7d'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['7d'].Text = 'Script.Lua'
u1['7d'].Name = 'scriptname'
u1['7d'].Position = UDim2.new(0.04101, 0, 0.8464, 0)
u1['7e'] = Instance.new('UITextSizeConstraint', u1['7d'])
u1['7e'].MaxTextSize = 25
u1['7f'] = Instance.new('UIStroke', u1['7a'])
u1['7f'].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1['7f'].Color = Color3.fromRGB(119, 119, 119)
u1['80'] = Instance.new('TextLabel', u1['7a'])
u1['80'].TextWrapped = true
u1['80'].BorderSizePixel = 0
u1['80'].BackgroundColor3 = Color3.fromRGB(255, 40, 137)
u1['80'].TextSize = 25
u1['80'].FontFace = Font.new('rbxassetid://12187377099', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u1['80'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['80'].Size = UDim2.new(0.256, 0, 0.11538, 0)
u1['80'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['80'].Text = 'Scripts'
u1['80'].Name = 'Universal'
u1['80'].Position = UDim2.new(0.69, 0, 0.055, 0)
u1['81'] = Instance.new('UICorner', u1['80'])
u1['81'].CornerRadius = UDim.new(0, 5)
u1['82'] = Instance.new('UIStroke', u1['80'])
u1['82'].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1['82'].Color = Color3.fromRGB(73, 73, 73)
u1['83'] = Instance.new('UIAspectRatioConstraint', u1['80'])
u1['83'].AspectRatio = 2.13333
u1['84'] = Instance.new('Frame', u1['7a'])
u1['84'].BorderSizePixel = 0
u1['84'].BackgroundColor3 = Color3.fromRGB(24, 14, 37)
u1['84'].Size = UDim2.new(0.1467, 0, 0.14666, 0)
u1['84'].Position = UDim2.new(0.82632, 0, 0.82294, 0)
u1['84'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['84'].Name = 'load'
u1['85'] = Instance.new('UICorner', u1['84'])
u1['85'].CornerRadius = UDim.new(0.34, 0)
u1['86'] = Instance.new('ImageButton', u1['84'])
u1['86'].BorderSizePixel = 0
u1['86'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['86'].ImageColor3 = Color3.fromRGB(126, 39, 206)
u1['86'].Image = 'rbxassetid://15115194626'
u1['86'].Size = UDim2.new(1.171, 0, 1.211, 0)
u1['86'].BackgroundTransparency = 1
u1['86'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['86'].Position = UDim2.new(-0.056, 0, -0.105, 0)
u1['87'] = Instance.new('UIAspectRatioConstraint', u1['78'])
u1['87'].AspectRatio = 1.24162
u1['88'] = Instance.new('UIGridLayout', u1['78'])
u1['88'].HorizontalAlignment = Enum.HorizontalAlignment.Center
u1['88'].CellSize = UDim2.new(0.281, 0, 0.349, 0)
u1['88'].SortOrder = Enum.SortOrder.LayoutOrder
u1['88'].CellPadding = UDim2.new(0, 10, 0, 10)
u1['89'] = Instance.new('UIAspectRatioConstraint', u1['77'])
u1['89'].AspectRatio = 2.02914
u1['8a'] = Instance.new('Frame', u1['75'])
u1['8a'].BorderSizePixel = 0
u1['8a'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['8a'].Size = UDim2.new(0.98482, 0, 0.10764, 0)
u1['8a'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['8a'].Name = 'UP'
u1['8a'].BackgroundTransparency = 1
u1['8b'] = Instance.new('TextBox', u1['8a'])
u1['8b'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['8b'].BorderSizePixel = 0
u1['8b'].TextXAlignment = Enum.TextXAlignment.Left
u1['8b'].TextWrapped = true
u1['8b'].TextSize = 20
u1['8b'].Name = 'nm'
u1['8b'].BackgroundColor3 = Color3.fromRGB(9, 6, 12)
u1['8b'].FontFace = Font.new('rbxassetid://12187377099', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['8b'].PlaceholderText = 'Script Name For Expample: (script.lua'
u1['8b'].Size = UDim2.new(0.19934, 0, 0.61224, 0)
u1['8b'].Position = UDim2.new(0.01045, 0, 0.18367, 0)
u1['8b'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['8b'].Text = ''
u1['8c'] = Instance.new('UICorner', u1['8b'])
u1['8c'].CornerRadius = UDim.new(0, 6)
u1['8d'] = Instance.new('UIStroke', u1['8b'])
u1['8d'].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1['8d'].Color = Color3.fromRGB(26, 16, 35)
u1['8e'] = Instance.new('UITextSizeConstraint', u1['8b'])
u1['8e'].MaxTextSize = 25
u1['8f'] = Instance.new('TextButton', u1['8a'])
u1['8f'].TextWrapped = true
u1['8f'].BorderSizePixel = 0
u1['8f'].TextSize = 25
u1['8f'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['8f'].TextScaled = true
u1['8f'].BackgroundColor3 = Color3.fromRGB(9, 6, 12)
u1['8f'].FontFace = Font.new('rbxassetid://12187377099', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['8f'].Size = UDim2.new(0.06075, 0, 0.61224, 0)
u1['8f'].Name = 'Search'
u1['8f'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['8f'].Text = 'Add'
u1['8f'].Position = UDim2.new(0.92991, 0, 0.18367, 0)
u1['90'] = Instance.new('UICorner', u1['8f'])
u1['90'].CornerRadius = UDim.new(0, 5)
u1['91'] = Instance.new('UIStroke', u1['8f'])
u1['91'].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1['91'].Color = Color3.fromRGB(26, 16, 35)
u1['92'] = Instance.new('UITextSizeConstraint', u1['8f'])
u1['92'].MaxTextSize = 25
u1['93'] = Instance.new('TextBox', u1['8a'])
u1['93'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['93'].BorderSizePixel = 0
u1['93'].TextXAlignment = Enum.TextXAlignment.Left
u1['93'].TextWrapped = true
u1['93'].TextSize = 20
u1['93'].Name = 'dt'
u1['93'].TextScaled = true
u1['93'].BackgroundColor3 = Color3.fromRGB(9, 6, 12)
u1['93'].FontFace = Font.new('rbxassetid://12187377099', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['93'].PlaceholderText = 'script Here For Example: loadstring(game:HttpGet("https://raw.githubusercontent.com/NoTwistedHere/Roblox/main/AntiAFK.lua"))()'
u1['93'].Size = UDim2.new(0.69053, 0, 0.61224, 0)
u1['93'].Position = UDim2.new(0.2291, 0, 0.18367, 0)
u1['93'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['93'].Text = ''
u1['94'] = Instance.new('UICorner', u1['93'])
u1['94'].CornerRadius = UDim.new(0, 6)
u1['95'] = Instance.new('UIStroke', u1['93'])
u1['95'].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1['95'].Color = Color3.fromRGB(26, 16, 35)
u1['96'] = Instance.new('UITextSizeConstraint', u1['93'])
u1['96'].MaxTextSize = 25
u1['97'] = Instance.new('UIAspectRatioConstraint', u1['6f'])
u1['97'].AspectRatio = 1.45426
u1['98'] = Instance.new('Frame', u1['1d'])
u1['98'].Visible = false
u1['98'].BorderSizePixel = 0
u1['98'].BackgroundColor3 = Color3.fromRGB(24, 19, 30)
u1['98'].Size = UDim2.new(0.68044, 0, 0.79449, 0)
u1['98'].Position = UDim2.new(0.15867, 0, 0.15288, 0)
u1['98'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['98'].Name = 'ScriptCloud'
u1['98'].BackgroundTransparency = 1
u1['99'] = Instance.new('Frame', u1['98'])
u1['99'].BorderSizePixel = 0
u1['99'].BackgroundColor3 = Color3.fromRGB(24, 19, 30)
u1['99'].Size = UDim2.new(1, 0, 0.09621, 0)
u1['99'].Position = UDim2.new(0.01713, 0, -0.00273, 0)
u1['99'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['99'].Name = 'Executor'
u1['9a'] = Instance.new('UICorner', u1['99'])
u1['9a'].CornerRadius = UDim.new(0.15, 0)
u1['9b'] = Instance.new('TextLabel', u1['99'])
u1['9b'].TextWrapped = true
u1['9b'].BorderSizePixel = 0
u1['9b'].TextScaled = true
u1['9b'].BackgroundColor3 = Color3.fromRGB(22, 18, 28)
u1['9b'].TextSize = 15
u1['9b'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u1['9b'].TextColor3 = Color3.fromRGB(151, 134, 154)
u1['9b'].BackgroundTransparency = 1
u1['9b'].Size = UDim2.new(0.17838, 0, 0.68503, 0)
u1['9b'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['9b'].Text = 'Scripts Cloud'
u1['9b'].Position = UDim2.new(0.40158, 0, 0.14754, 0)
u1['9c'] = Instance.new('UITextSizeConstraint', u1['9b'])
u1['9c'].MaxTextSize = 20
u1['9d'] = Instance.new('Frame', u1['99'])
u1['9d'].BorderSizePixel = 0
u1['9d'].BackgroundColor3 = Color3.fromRGB(24, 19, 30)
u1['9d'].Size = UDim2.new(1, 0, 0.09726, 0)
u1['9d'].Position = UDim2.new(0, 0, 0.91803, 0)
u1['9d'].Name = 'Shadow'
u1['9e'] = Instance.new('Frame', u1['98'])
u1['9e'].BorderSizePixel = 0
u1['9e'].BackgroundColor3 = Color3.fromRGB(17, 11, 23)
u1['9e'].Size = UDim2.new(1, 0, 0.718, 0)
u1['9e'].Position = UDim2.new(0.01627, 0, 0.09348, 0)
u1['9e'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['9e'].Name = 'ExecutorPage'
u1['9f'] = Instance.new('UICorner', u1['9e'])
u1.a0 = Instance.new('ScrollingFrame', u1['9e'])
u1.a0.Active = true
u1.a0.BorderSizePixel = 0
u1.a0.BackgroundColor3 = Color3.fromRGB(16, 16, 17)
u1.a0.Name = 'SearchPage'
u1.a0.Size = UDim2.new(0.99978, 0, 0.99795, 0)
u1.a0.ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
u1.a0.Position = UDim2.new(0, 0, 0.00205, 0)
u1.a0.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.a0.BackgroundTransparency = 1
u1.a1 = Instance.new('Frame', u1.a0)
u1.a1.BorderSizePixel = 0
u1.a1.BackgroundColor3 = Color3.fromRGB(16, 16, 17)
u1.a1.Size = UDim2.new(1, 0, 1, 0)
u1.a1.Position = UDim2.new(0, 0, 0.06, 0)
u1.a1.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.a1.Name = 'mAIN'
u1.a1.BackgroundTransparency = 1
u1.a2 = Instance.new('Folder', u1.a1)
u1.a3 = Instance.new('Frame', u1.a2)
u1.a3.Visible = false
u1.a3.BorderSizePixel = 0
u1.a3.BackgroundColor3 = Color3.fromRGB(17, 11, 23)
u1.a3.Size = UDim2.new(0.27121, 0, 0.28558, 0)
u1.a3.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.a3.Name = 'ui'
u1.a4 = Instance.new('UICorner', u1.a3)
u1.a4.CornerRadius = UDim.new(0, 6)
u1.a5 = Instance.new('ImageLabel', u1.a3)
u1.a5.BorderSizePixel = 0
u1.a5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.a5.Image = 'rbxassetid://17383983244'
u1.a5.Size = UDim2.new(1, 0, 0.64231, 0)
u1.a5.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.a5.BackgroundTransparency = 1
u1.a6 = Instance.new('UIAspectRatioConstraint', u1.a5)
u1.a6.AspectRatio = 1.49701
u1.a7 = Instance.new('TextLabel', u1.a3)
u1.a7.TextWrapped = true
u1.a7.BorderSizePixel = 0
u1.a7.TextScaled = true
u1.a7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.a7.TextSize = 25
u1.a7.FontFace = Font.new('rbxassetid://12187377099', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u1.a7.TextColor3 = Color3.fromRGB(255, 255, 255)
u1.a7.BackgroundTransparency = 1
u1.a7.Size = UDim2.new(0.32, 0, 0.07692, 0)
u1.a7.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.a7.Text = 'views: ???'
u1.a7.Position = UDim2.new(0.0518, 0, 0.86874, 0)
u1.a8 = Instance.new('UITextSizeConstraint', u1.a7)
u1.a8.MaxTextSize = 25
u1.a9 = Instance.new('UIAspectRatioConstraint', u1.a7)
u1.a9.AspectRatio = 4
u1.aa = Instance.new('TextLabel', u1.a3)
u1.aa.TextWrapped = true
u1.aa.BorderSizePixel = 0
u1.aa.TextScaled = true
u1.aa.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.aa.TextSize = 25
u1.aa.FontFace = Font.new('rbxassetid://12187377099', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u1.aa.TextColor3 = Color3.fromRGB(255, 255, 255)
u1.aa.BackgroundTransparency = 1
u1.aa.Size = UDim2.new(0.528, 0, 0.07692, 0)
u1.aa.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.aa.Text = 'Created: ??/??/????'
u1.aa.Position = UDim2.new(0.0278, 0, 0.79182, 0)
u1.ab = Instance.new('UITextSizeConstraint', u1.aa)
u1.ab.MaxTextSize = 25
u1.ac = Instance.new('UIAspectRatioConstraint', u1.aa)
u1.ac.AspectRatio = 6.6
u1.ad = Instance.new('TextLabel', u1.a3)
u1.ad.TextWrapped = true
u1.ad.BorderSizePixel = 0
u1.ad.TextXAlignment = Enum.TextXAlignment.Left
u1.ad.TextScaled = true
u1.ad.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.ad.TextSize = 25
u1.ad.FontFace = Font.new('rbxassetid://12187377099', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u1.ad.TextColor3 = Color3.fromRGB(255, 255, 255)
u1.ad.BackgroundTransparency = 1
u1.ad.Size = UDim2.new(0.872, 0, 0.07692, 0)
u1.ad.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.ad.Text = 'Anya BETTER'
u1.ad.Name = 'scriptname'
u1.ad.Position = UDim2.new(0.109, 0, 0.715, 0)
u1.ae = Instance.new('UITextSizeConstraint', u1.ad)
u1.ae.MaxTextSize = 25
u1.af = Instance.new('UIAspectRatioConstraint', u1.ad)
u1.af.AspectRatio = 10.9
u1.b0 = Instance.new('UIStroke', u1.a3)
u1.b0.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1.b0.Color = Color3.fromRGB(119, 119, 119)
u1.b1 = Instance.new('TextLabel', u1.a3)
u1.b1.TextWrapped = true
u1.b1.BorderSizePixel = 0
u1.b1.TextScaled = true
u1.b1.BackgroundColor3 = Color3.fromRGB(255, 40, 137)
u1.b1.TextSize = 20
u1.b1.FontFace = Font.new('rbxassetid://12187377099', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u1.b1.TextColor3 = Color3.fromRGB(255, 255, 255)
u1.b1.Size = UDim2.new(0.256, 0, 0.11538, 0)
u1.b1.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.b1.Text = 'Anya UI'
u1.b1.Name = 'Universal'
u1.b1.Position = UDim2.new(0.69, 0, 0.055, 0)
u1.b2 = Instance.new('UICorner', u1.b1)
u1.b2.CornerRadius = UDim.new(0, 5)
u1.b3 = Instance.new('UIStroke', u1.b1)
u1.b3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1.b3.Color = Color3.fromRGB(73, 73, 73)
u1.b4 = Instance.new('UIAspectRatioConstraint', u1.b1)
u1.b4.AspectRatio = 2.13333
u1.b5 = Instance.new('UITextSizeConstraint', u1.b1)
u1.b5.MaxTextSize = 20
u1.b6 = Instance.new('UIAspectRatioConstraint', u1.a3)
u1.b6.AspectRatio = 0.96154
u1.b7 = Instance.new('Frame', u1.a3)
u1.b7.BorderSizePixel = 0
u1.b7.BackgroundColor3 = Color3.fromRGB(24, 14, 37)
u1.b7.Size = UDim2.new(0.152, 0, 0.14615, 0)
u1.b7.Position = UDim2.new(0.81432, 0, 0.83447, 0)
u1.b7.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.b7.Name = 'load'
u1.b8 = Instance.new('UICorner', u1.b7)
u1.b8.CornerRadius = UDim.new(0.34, 0)
u1.b9 = Instance.new('ImageButton', u1.b7)
u1.b9.BorderSizePixel = 0
u1.b9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.b9.ImageColor3 = Color3.fromRGB(126, 39, 206)
u1.b9.Image = 'rbxassetid://15115194626'
u1.b9.Size = UDim2.new(1.171, 0, 1.211, 0)
u1.b9.BackgroundTransparency = 1
u1.b9.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.b9.Position = UDim2.new(-0.056, 0, -0.105, 0)
u1.ba = Instance.new('UIGridLayout', u1.a1)
u1.ba.HorizontalAlignment = Enum.HorizontalAlignment.Center
u1.ba.CellSize = UDim2.new(0.271, 0, 0.286, 0)
u1.ba.SortOrder = Enum.SortOrder.LayoutOrder
u1.ba.CellPadding = UDim2.new(0, 10, 0, 10)
u1.bb = Instance.new('Frame', u1['9e'])
u1.bb.BorderSizePixel = 0
u1.bb.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.bb.Size = UDim2.new(0.98482, 0, 0.10764, 0)
u1.bb.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.bb.Name = 'UP'
u1.bb.BackgroundTransparency = 1
u1.bc = Instance.new('TextBox', u1.bb)
u1.bc.TextColor3 = Color3.fromRGB(255, 255, 255)
u1.bc.BorderSizePixel = 0
u1.bc.TextXAlignment = Enum.TextXAlignment.Left
u1.bc.TextWrapped = true
u1.bc.TextSize = 25
u1.bc.TextScaled = true
u1.bc.BackgroundColor3 = Color3.fromRGB(9, 6, 12)
u1.bc.FontFace = Font.new('rbxassetid://12187377099', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1.bc.PlaceholderText = ',,,,,,,,,,,,,,,,,,,,,,,'
u1.bc.Size = UDim2.new(0.91011, 0, 0.61224, 0)
u1.bc.Position = UDim2.new(0.01045, 0, 0.18367, 0)
u1.bc.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.bc.Text = ''
u1.bd = Instance.new('UICorner', u1.bc)
u1.bd.CornerRadius = UDim.new(0, 6)
u1.be = Instance.new('UIStroke', u1.bc)
u1.be.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1.be.Color = Color3.fromRGB(26, 16, 35)
u1.bf = Instance.new('UITextSizeConstraint', u1.bc)
u1.bf.MaxTextSize = 25
u1.c0 = Instance.new('TextButton', u1.bb)
u1.c0.TextWrapped = true
u1.c0.BorderSizePixel = 0
u1.c0.TextSize = 25
u1.c0.TextColor3 = Color3.fromRGB(255, 255, 255)
u1.c0.TextScaled = true
u1.c0.BackgroundColor3 = Color3.fromRGB(9, 6, 12)
u1.c0.FontFace = Font.new('rbxassetid://12187377099', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1.c0.Size = UDim2.new(0.06075, 0, 0.61224, 0)
u1.c0.Name = 'Search'
u1.c0.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.c0.Text = 'Search'
u1.c0.Position = UDim2.new(0.92991, 0, 0.18367, 0)
u1.c1 = Instance.new('UICorner', u1.c0)
u1.c1.CornerRadius = UDim.new(0, 5)
u1.c2 = Instance.new('UIStroke', u1.c0)
u1.c2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1.c2.Color = Color3.fromRGB(26, 16, 35)
u1.c3 = Instance.new('UITextSizeConstraint', u1.c0)
u1.c3.MaxTextSize = 25
u1.c4 = Instance.new('UIAspectRatioConstraint', u1['98'])
u1.c4.AspectRatio = 1.45426
u1.c5 = Instance.new('LocalScript', u1['1d'])
u1.c6 = Instance.new('Frame', u1['1d'])
u1.c6.Visible = false
u1.c6.BorderSizePixel = 0
u1.c6.BackgroundColor3 = Color3.fromRGB(24, 19, 30)
u1.c6.Size = UDim2.new(0.68044, 0, 0.79449, 0)
u1.c6.Position = UDim2.new(0.15867, 0, 0.15288, 0)
u1.c6.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.c6.Name = 'Settings'
u1.c6.BackgroundTransparency = 1
u1.c7 = Instance.new('Frame', u1.c6)
u1.c7.BorderSizePixel = 0
u1.c7.BackgroundColor3 = Color3.fromRGB(24, 19, 30)
u1.c7.Size = UDim2.new(0.49263, 0, 0.09621, 0)
u1.c7.Position = UDim2.new(0.27093, 0, 0.02881, 0)
u1.c7.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.c7.Name = 'Executor'
u1.c8 = Instance.new('UICorner', u1.c7)
u1.c8.CornerRadius = UDim.new(0.15, 0)
u1.c9 = Instance.new('Frame', u1.c7)
u1.c9.BorderSizePixel = 0
u1.c9.BackgroundColor3 = Color3.fromRGB(24, 19, 30)
u1.c9.Size = UDim2.new(1, 0, 0.09726, 0)
u1.c9.Position = UDim2.new(0, 0, 0.91803, 0)
u1.c9.Name = 'Shadow'
u1.ca = Instance.new('TextLabel', u1.c7)
u1.ca.TextWrapped = true
u1.ca.BorderSizePixel = 0
u1.ca.TextScaled = true
u1.ca.BackgroundColor3 = Color3.fromRGB(22, 18, 28)
u1.ca.TextSize = 15
u1.ca.FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u1.ca.TextColor3 = Color3.fromRGB(151, 134, 154)
u1.ca.BackgroundTransparency = 1
u1.ca.Size = UDim2.new(0.99892, 0, 0.68503, 0)
u1.ca.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.ca.Text = 'Settings'
u1.ca.Position = UDim2.new(0.00108, 0, 0.14754, 0)
u1.cb = Instance.new('UITextSizeConstraint', u1.ca)
u1.cb.MaxTextSize = 20
u1.cc = Instance.new('Frame', u1.c6)
u1.cc.BorderSizePixel = 0
u1.cc.BackgroundColor3 = Color3.fromRGB(17, 11, 23)
u1.cc.Size = UDim2.new(0.4921, 0, 0.72589, 0)
u1.cc.Position = UDim2.new(0.27146, 0, 0.11714, 0)
u1.cc.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.cc.Name = 'Settings'
u1.cd = Instance.new('UICorner', u1.cc)
u1.ce = Instance.new('Frame', u1.cc)
u1.ce.BorderSizePixel = 0
u1.ce.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.ce.Size = UDim2.new(0.80164, 0, 0.13037, 0)
u1.ce.Position = UDim2.new(0.08816, 0, 0.13472, 0)
u1.ce.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.ce.Name = 'fpsValue'
u1.ce.BackgroundTransparency = 1
u1.cf = Instance.new('Frame', u1.ce)
u1.cf.BorderSizePixel = 0
u1.cf.BackgroundColor3 = Color3.fromRGB(151, 134, 154)
u1.cf.AnchorPoint = Vector2.new(0.5, 1)
u1.cf.Size = UDim2.new(0.97383, 0, 0.06667, 0)
u1.cf.Position = UDim2.new(0.50288, 0, 0.61667, 0)
u1.cf.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.cf.Name = 'FPS'
u1.d0 = Instance.new('UICorner', u1.cf)
u1.d0.Name = 'corner'
u1.d0.CornerRadius = UDim.new(1, 0)
u1.d1 = Instance.new('Frame', u1.cf)
u1.d1.BorderSizePixel = 0
u1.d1.BackgroundColor3 = Color3.fromRGB(126, 38, 208)
u1.d1.AnchorPoint = Vector2.new(0, 0.5)
u1.d1.Size = UDim2.new(0.01703, 0, 0.5, 0)
u1.d1.Position = UDim2.new(0, 0, 0.5, 0)
u1.d1.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.d1.Name = 'indicator'
u1.d2 = Instance.new('UICorner', u1.d1)
u1.d2.Name = 'corner'
u1.d2.CornerRadius = UDim.new(1, 0)
u1.d3 = Instance.new('Frame', u1.d1)
u1.d3.BorderSizePixel = 0
u1.d3.BackgroundColor3 = Color3.fromRGB(126, 38, 208)
u1.d3.AnchorPoint = Vector2.new(0.5, 0.5)
u1.d3.Size = UDim2.new(0, 15, 0, 15)
u1.d3.Position = UDim2.new(1, 0, 0.5, 0)
u1.d3.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.d3.Name = 'dot'
u1.d4 = Instance.new('UICorner', u1.d3)
u1.d4.Name = 'corner'
u1.d4.CornerRadius = UDim.new(1, 0)
u1.d5 = Instance.new('LocalScript', u1.cf)
u1.d6 = Instance.new('TextLabel', u1.ce)
u1.d6.TextWrapped = true
u1.d6.BorderSizePixel = 0
u1.d6.TextXAlignment = Enum.TextXAlignment.Left
u1.d6.TextScaled = true
u1.d6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.d6.TextSize = 16
u1.d6.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.Medium, Enum.FontStyle.Normal)
u1.d6.TextColor3 = Color3.fromRGB(151, 134, 154)
u1.d6.BackgroundTransparency = 1
u1.d6.Size = UDim2.new(0.0927, 0, 0.36667, 0)
u1.d6.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.d6.Text = '0'
u1.d6.Name = 'FPSValue'
u1.d6.Position = UDim2.new(0.9128, 0, -0.01667, 0)
u1.d7 = Instance.new('UITextSizeConstraint', u1.d6)
u1.d7.MaxTextSize = 16
u1.d8 = Instance.new('TextLabel', u1.ce)
u1.d8.TextWrapped = true
u1.d8.BorderSizePixel = 0
u1.d8.TextXAlignment = Enum.TextXAlignment.Left
u1.d8.TextScaled = true
u1.d8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.d8.TextSize = 16
u1.d8.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.Medium, Enum.FontStyle.Normal)
u1.d8.TextColor3 = Color3.fromRGB(151, 134, 154)
u1.d8.BackgroundTransparency = 1
u1.d8.Size = UDim2.new(0.38468, 0, 0.6, 0)
u1.d8.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.d8.Text = 'Jump Power'
u1.d8.Name = 'text'
u1.d8.Position = UDim2.new(0.011, 0, 2.1, 0)
u1.d9 = Instance.new('UITextSizeConstraint', u1.d8)
u1.d9.MaxTextSize = 16
u1.da = Instance.new('Frame', u1.ce)
u1.da.BorderSizePixel = 0
u1.da.BackgroundColor3 = Color3.fromRGB(151, 134, 154)
u1.da.AnchorPoint = Vector2.new(0.5, 1)
u1.da.Size = UDim2.new(0.97383, 0, 0.06667, 0)
u1.da.Position = UDim2.new(0.50838, 0, 2.85, 0)
u1.da.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.da.Name = 'Jump'
u1.db = Instance.new('UICorner', u1.da)
u1.db.Name = 'corner'
u1.db.CornerRadius = UDim.new(1, 0)
u1.dc = Instance.new('Frame', u1.da)
u1.dc.BorderSizePixel = 0
u1.dc.BackgroundColor3 = Color3.fromRGB(126, 38, 208)
u1.dc.AnchorPoint = Vector2.new(0, 0.5)
u1.dc.Size = UDim2.new(0.01703, 0, 0.5, 0)
u1.dc.Position = UDim2.new(0, 0, 0.5, 0)
u1.dc.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.dc.Name = 'indicator'
u1.dd = Instance.new('UICorner', u1.dc)
u1.dd.Name = 'corner'
u1.dd.CornerRadius = UDim.new(1, 0)
u1.de = Instance.new('Frame', u1.dc)
u1.de.BorderSizePixel = 0
u1.de.BackgroundColor3 = Color3.fromRGB(126, 38, 208)
u1.de.AnchorPoint = Vector2.new(0.5, 0.5)
u1.de.Size = UDim2.new(0, 12, 0, 12)
u1.de.Position = UDim2.new(1, 0, 0.5, 0)
u1.de.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.de.Name = 'dot'
u1.df = Instance.new('UICorner', u1.de)
u1.df.Name = 'corner'
u1.df.CornerRadius = UDim.new(1, 0)
u1.e0 = Instance.new('TextLabel', u1.ce)
u1.e0.TextWrapped = true
u1.e0.BorderSizePixel = 0
u1.e0.TextXAlignment = Enum.TextXAlignment.Left
u1.e0.TextScaled = true
u1.e0.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.e0.TextSize = 16
u1.e0.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.Medium, Enum.FontStyle.Normal)
u1.e0.TextColor3 = Color3.fromRGB(151, 134, 154)
u1.e0.BackgroundTransparency = 1
u1.e0.Size = UDim2.new(0.0927, 0, 0.36667, 0)
u1.e0.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.e0.Text = '100'
u1.e0.Name = 'jumpvalue'
u1.e0.Position = UDim2.new(0.9183, 0, 2.21667, 0)
u1.e1 = Instance.new('UITextSizeConstraint', u1.e0)
u1.e1.MaxTextSize = 16
u1.e2 = Instance.new('TextLabel', u1.ce)
u1.e2.TextWrapped = true
u1.e2.BorderSizePixel = 0
u1.e2.TextXAlignment = Enum.TextXAlignment.Left
u1.e2.TextScaled = true
u1.e2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.e2.TextSize = 16
u1.e2.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.Medium, Enum.FontStyle.Normal)
u1.e2.TextColor3 = Color3.fromRGB(151, 134, 154)
u1.e2.BackgroundTransparency = 1
u1.e2.Size = UDim2.new(0.31925, 0, 0.6, 0)
u1.e2.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.e2.Text = 'SpeedHack'
u1.e2.Name = 'text'
u1.e2.Position = UDim2.new(0.011, 0, 3.41667, 0)
u1.e3 = Instance.new('UITextSizeConstraint', u1.e2)
u1.e3.MaxTextSize = 16
u1.e4 = Instance.new('Frame', u1.ce)
u1.e4.BorderSizePixel = 0
u1.e4.BackgroundColor3 = Color3.fromRGB(151, 134, 154)
u1.e4.AnchorPoint = Vector2.new(0.5, 1)
u1.e4.Size = UDim2.new(0.97383, 0, 0.06667, 0)
u1.e4.Position = UDim2.new(0.50838, 0, 4.16667, 0)
u1.e4.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.e4.Name = 'Speed'
u1.e5 = Instance.new('UICorner', u1.e4)
u1.e5.Name = 'corner'
u1.e5.CornerRadius = UDim.new(1, 0)
u1.e6 = Instance.new('Frame', u1.e4)
u1.e6.BorderSizePixel = 0
u1.e6.BackgroundColor3 = Color3.fromRGB(126, 38, 208)
u1.e6.AnchorPoint = Vector2.new(0, 0.5)
u1.e6.Size = UDim2.new(0.01703, 0, 0.5, 0)
u1.e6.Position = UDim2.new(0, 0, 0.5, 0)
u1.e6.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.e6.Name = 'indicator'
u1.e7 = Instance.new('UICorner', u1.e6)
u1.e7.Name = 'corner'
u1.e7.CornerRadius = UDim.new(1, 0)
u1.e8 = Instance.new('Frame', u1.e6)
u1.e8.BorderSizePixel = 0
u1.e8.BackgroundColor3 = Color3.fromRGB(126, 38, 208)
u1.e8.AnchorPoint = Vector2.new(0.5, 0.5)
u1.e8.Size = UDim2.new(0, 12, 0, 12)
u1.e8.Position = UDim2.new(1, 0, 0.5, 0)
u1.e8.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.e8.Name = 'dot'
u1.e9 = Instance.new('UICorner', u1.e8)
u1.e9.Name = 'corner'
u1.e9.CornerRadius = UDim.new(1, 0)
u1.ea = Instance.new('TextLabel', u1.ce)
u1.ea.TextWrapped = true
u1.ea.BorderSizePixel = 0
u1.ea.TextXAlignment = Enum.TextXAlignment.Left
u1.ea.TextScaled = true
u1.ea.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.ea.TextSize = 16
u1.ea.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.Medium, Enum.FontStyle.Normal)
u1.ea.TextColor3 = Color3.fromRGB(151, 134, 154)
u1.ea.BackgroundTransparency = 1
u1.ea.Size = UDim2.new(0.0927, 0, 0.36667, 0)
u1.ea.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.ea.Text = '100'
u1.ea.Name = 'speedvalue'
u1.ea.Position = UDim2.new(0.9183, 0, 3.53333, 0)
u1.eb = Instance.new('UITextSizeConstraint', u1.ea)
u1.eb.MaxTextSize = 16
u1.ec = Instance.new('TextLabel', u1.ce)
u1.ec.TextWrapped = true
u1.ec.BorderSizePixel = 0
u1.ec.TextXAlignment = Enum.TextXAlignment.Left
u1.ec.TextScaled = true
u1.ec.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.ec.TextSize = 16
u1.ec.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.Medium, Enum.FontStyle.Normal)
u1.ec.TextColor3 = Color3.fromRGB(151, 134, 154)
u1.ec.BackgroundTransparency = 1
u1.ec.Size = UDim2.new(0.25216, 0, 0.6, 0)
u1.ec.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.ec.Text = 'FPS Value'
u1.ec.Name = 'text'
u1.ec.Position = UDim2.new(0.0055, 0, -0.13333, 0)
u1.ed = Instance.new('UITextSizeConstraint', u1.ec)
u1.ed.MaxTextSize = 16
u1.ee = Instance.new('TextButton', u1.cc)
u1.ee.TextWrapped = true
u1.ee.BorderSizePixel = 0
u1.ee.TextSize = 25
u1.ee.TextColor3 = Color3.fromRGB(255, 255, 255)
u1.ee.TextScaled = true
u1.ee.BackgroundColor3 = Color3.fromRGB(9, 6, 12)
u1.ee.FontFace = Font.new('rbxassetid://12187377099', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1.ee.Size = UDim2.new(0.19299, 0, 0.08423, 0)
u1.ee.Name = 'hop server'
u1.ee.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.ee.Text = 'hop server'
u1.ee.Position = UDim2.new(0.40535, 0, 0.87901, 0)
u1.ef = Instance.new('UICorner', u1.ee)
u1.ef.CornerRadius = UDim.new(0, 5)
u1.f0 = Instance.new('UIStroke', u1.ee)
u1.f0.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1.f0.Color = Color3.fromRGB(26, 16, 35)
u1.f1 = Instance.new('UITextSizeConstraint', u1.ee)
u1.f1.MaxTextSize = 25
u1.f2 = Instance.new('LocalScript', u1.ee)
u1.f3 = Instance.new('TextButton', u1.cc)
u1.f3.TextWrapped = true
u1.f3.BorderSizePixel = 0
u1.f3.TextSize = 25
u1.f3.TextColor3 = Color3.fromRGB(255, 255, 255)
u1.f3.TextScaled = true
u1.f3.BackgroundColor3 = Color3.fromRGB(9, 6, 12)
u1.f3.FontFace = Font.new('rbxassetid://12187377099', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1.f3.Size = UDim2.new(0.19299, 0, 0.08423, 0)
u1.f3.Name = 'rj'
u1.f3.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.f3.Text = 'Rejoin'
u1.f3.Position = UDim2.new(0.40535, 0, 0.77688, 0)
u1.f4 = Instance.new('UICorner', u1.f3)
u1.f4.CornerRadius = UDim.new(0, 5)
u1.f5 = Instance.new('UIStroke', u1.f3)
u1.f5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1.f5.Color = Color3.fromRGB(26, 16, 35)
u1.f6 = Instance.new('UITextSizeConstraint', u1.f3)
u1.f6.MaxTextSize = 25
u1.f7 = Instance.new('LocalScript', u1.f3)
u1.f8 = Instance.new('UIAspectRatioConstraint', u1.c6)
u1.f8.AspectRatio = 1.45426
u1.f9 = Instance.new('ImageLabel', u1['1'])
u1.f9.BorderSizePixel = 0
u1.f9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.f9.ImageTransparency = 1
u1.f9.Image = 'rbxassetid://17360996086'
u1.f9.Size = UDim2.new(1, 0, 1, 0)
u1.f9.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.f9.BackgroundTransparency = 1
u1.fa = Instance.new('ScreenGui', u1['1'])
u1.fa.IgnoreGuiInset = true
u1.fa.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
u1.fa.Name = 'CubiXIntro'
u1.fa.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
u1.fb = Instance.new('Frame', u1.fa)
u1.fb.BorderSizePixel = 0
u1.fb.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
u1.fb.AnchorPoint = Vector2.new(0.5, 0.5)
u1.fb.Size = UDim2.new(2, 0, 2, 0)
u1.fb.Position = UDim2.new(0.5, 0, 0.5, 0)
u1.fb.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.fc = Instance.new('ImageLabel', u1.fb)
u1.fc.BorderSizePixel = 0
u1.fc.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.fc.AnchorPoint = Vector2.new(0.5, 0.5)
u1.fc.Image = 'rbxassetid://16646719798'
u1.fc.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.fc.BackgroundTransparency = 1
u1.fc.Rotation = 360
u1.fc.Name = 'LogoImage'
u1.fc.Position = UDim2.new(0.49996, 0, 0.49957, 0)
u1.fd = Instance.new('UIAspectRatioConstraint', u1.fc)
u1.fe = Instance.new('ImageLabel', u1.fb)
u1.fe.BorderSizePixel = 0
u1.fe.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.fe.AnchorPoint = Vector2.new(0.5, 0.5)
u1.fe.Image = 'rbxassetid://16646719798'
u1.fe.Size = UDim2.new(0.06562, 0, 0.12223, 0)
u1.fe.Visible = false
u1.fe.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.fe.BackgroundTransparency = 1
u1.fe.Position = UDim2.new(0.45622, 0, 0.49957, 0)
u1.ff = Instance.new('UIAspectRatioConstraint', u1.fe)
u1['100'] = Instance.new('TextLabel', u1.fb)
u1['100'].TextWrapped = true
u1['100'].Active = true
u1['100'].BorderSizePixel = 0
u1['100'].TextXAlignment = Enum.TextXAlignment.Left
u1['100'].TextScaled = true
u1['100'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['100'].TextSize = 46
u1['100'].FontFace = Font.new('rbxassetid://11702779517', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u1['100'].TextColor3 = Color3.fromRGB(246, 246, 246)
u1['100'].BackgroundTransparency = 1
u1['100'].AnchorPoint = Vector2.new(0.5, 0.5)
u1['100'].Size = UDim2.new(0.11588, 0, 0.06068, 0)
u1['100'].Visible = false
u1['100'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['100'].Text = 'CubiX'
u1['100'].Selectable = true
u1['100'].Name = 'TextButton'
u1['100'].Position = UDim2.new(0.54987, 0, 0.49957, 0)
u1['101'] = Instance.new('UIGradient', u1['100'])
u1['101'].Rotation = 51
u1['101'].Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.15, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(137, 137, 137)),
})
u1['102'] = Instance.new('TextLabel', u1.fb)
u1['102'].TextWrapped = true
u1['102'].Active = true
u1['102'].BorderSizePixel = 0
u1['102'].TextXAlignment = Enum.TextXAlignment.Left
u1['102'].TextTransparency = 1
u1['102'].TextScaled = true
u1['102'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['102'].TextSize = 46
u1['102'].FontFace = Font.new('rbxassetid://11702779517', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u1['102'].TextColor3 = Color3.fromRGB(246, 246, 246)
u1['102'].BackgroundTransparency = 1
u1['102'].AnchorPoint = Vector2.new(0.5, 0.5)
u1['102'].Size = UDim2.new(0.11588, 0, 0.06068, 0)
u1['102'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['102'].Text = ''
u1['102'].Selectable = true
u1['102'].Name = 'LogoText'
u1['102'].Position = UDim2.new(0.54708, 0, 0.49957, 0)
u1['103'] = Instance.new('UIGradient', u1['102'])
u1['103'].Rotation = 51
u1['103'].Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.15, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(137, 137, 137)),
})
u1['104'] = Instance.new('LocalScript', u1.fa)

local function v5()
    local __44 = u1['44']
    local _lol = __44.Parent.lol
    local _Source = __44.Parent.Parent.Source

    while wait() do
        _lol.Text = _Source.Text
    end
end

task.spawn(v5)

local function v126()
    local _c5 = u1.c5
    local _ImageButton = _c5.Parent.Parent.Frame.ImageButton
    local _Parent = _c5.Parent
    local _down = _c5.Parent.Parent.down

    _Parent.Position = UDim2.new(0, 0, -1, 0)
    _down.Position = UDim2.new(0, 0, 1, 0)
    _ImageButton.Parent.Position = UDim2.new(0.948, 0, 0.157, 0)

    wait(3)

    local _ImageButton2 = _down.Executor.ImageButton
    local _ImageButton3 = _down.ScriptHub.ImageButton
    local _ImageButton4 = _down.ScriptCloud.ImageButton
    local _ImageButton5 = _down.Settings.ImageButton
    local _ImageButton6 = _down.Folder.Frame.ImageButton
    local _Executor = _Parent.Executor
    local _ScriptHub = _Parent.ScriptHub
    local _ScriptCloud = _Parent.ScriptCloud
    local _Settings = _Parent.Settings
    local _TweenService = game:GetService('TweenService')
    local u20 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    local function u23(p21, p22)
        return _TweenService:Create(p21, u20, {BackgroundTransparency = p22})
    end

    _ImageButton2.MouseButton1Click:Connect(function()
        u23(_ImageButton2.Parent, 0):Play()
        u23(_ImageButton3.Parent, 1):Play()
        u23(_ImageButton4.Parent, 1):Play()
        u23(_ImageButton5.Parent, 1):Play()

        _Executor.Visible = true
        _ScriptHub.Visible = false
        _ScriptCloud.Visible = false
        _Settings.Visible = false
    end)
    _ImageButton3.MouseButton1Click:Connect(function()
        u23(_ImageButton2.Parent, 1):Play()
        u23(_ImageButton3.Parent, 0):Play()
        u23(_ImageButton4.Parent, 1):Play()
        u23(_ImageButton5.Parent, 1):Play()

        _Executor.Visible = false
        _ScriptHub.Visible = true
        _ScriptCloud.Visible = false
        _Settings.Visible = false
    end)
    _ImageButton4.MouseButton1Click:Connect(function()
        u23(_ImageButton2.Parent, 1):Play()
        u23(_ImageButton3.Parent, 1):Play()
        u23(_ImageButton4.Parent, 0):Play()
        u23(_ImageButton5.Parent, 1):Play()

        _Executor.Visible = false
        _ScriptHub.Visible = false
        _ScriptCloud.Visible = true
        _Settings.Visible = false
    end)
    _ImageButton5.MouseButton1Click:Connect(function()
        u23(_ImageButton2.Parent, 1):Play()
        u23(_ImageButton3.Parent, 1):Play()
        u23(_ImageButton4.Parent, 1):Play()
        u23(_ImageButton5.Parent, 0):Play()

        _Executor.Visible = false
        _ScriptHub.Visible = false
        _ScriptCloud.Visible = false
        _Settings.Visible = true
    end)
    _ImageButton6.MouseButton1Click:Connect(function()
        game.TweenService:Create(_down, TweenInfo.new(1), {
            Position = UDim2.new(0, 0, 1, 0),
        }):Play()
        game.TweenService:Create(_Parent, TweenInfo.new(1), {
            Position = UDim2.new(0, 0, -1, 0),
        }):Play()
        game.TweenService:Create(_ImageButton.Parent, TweenInfo.new(1), {
            Position = UDim2.new(0.948, 0, 0.157, 0),
        }):Play()
    end)
    _ImageButton.MouseButton1Click:Connect(function()
        game.TweenService:Create(_down, TweenInfo.new(1), {
            Position = UDim2.new(0, 0, 0.924, 0),
        }):Play()
        game.TweenService:Create(_Parent, TweenInfo.new(1), {
            Position = UDim2.new(0, 0, 0, 0),
        }):Play()
        game.TweenService:Create(_ImageButton.Parent, TweenInfo.new(1), {
            Position = UDim2.new(2, 0, 0.157, 0),
        }):Play()
    end)

    local _Source2 = _Executor.ExecutorPage.ScrollingFrame.Source
    local _ImageButton7 = _Executor.Buttons.Execute.ImageButton
    local _ImageButton8 = _Executor.Buttons.Clear.ImageButton
    local _ImageButton9 = _Executor.Buttons.Copy.ImageButton
    local _ImageButton10 = _Executor.Buttons.Paste.ImageButton

    _ImageButton7.MouseButton1Click:Connect(function()
        loadstring(_Source2.Text)()
    end)
    _ImageButton8.MouseButton1Click:Connect(function()
        _Source2.Text = ''
    end)
    _ImageButton9.MouseButton1Click:Connect(function(_)
        setclipboard(_Source2.Text)
    end)
    _ImageButton10.MouseButton1Click:Connect(function()
        local v29 = getclipboard()

        if v29 then
            local v30, v31 = pcall(loadstring(v29))

            if not v30 then
                print('Error executing clipboard content: ' .. v31)
            end
        end
    end)

    local u32 = {
        'and',
        'break',
        'do',
        'else',
        'elseif',
        'end',
        'false',
        'for',
        'function',
        'goto',
        'if',
        'in',
        'local',
        'nil',
        'not',
        'or',
        'repeat',
        'return',
        'then',
        'true',
        'until',
        'while',
        'assert',
        'collectgarbage',
        'coroutine',
        'debug',
        'dofile',
        'error',
        'getfenv',
        'getmetatable',
        'ipairs',
        'load',
        'loadfile',
        'loadstring',
        'next',
        'pairs',
        'pcall',
        'print',
        'rawequal',
        'rawget',
        'rawset',
        'select',
        'setfenv',
        'setmetatable',
        'tonumber',
        'tostring',
        'type',
        'xpcall',
    }
    local u33 = {
        'game',
        'workspace',
        'Players',
        'StarterGui',
        'ReplicatedStorage',
        'ReplicatedFirst',
        'StarterPack',
        'StarterCharacterScripts',
        'Lighting',
        'SoundService',
        'PathfindingService',
        'UserInputService',
        'RunService',
        'TweenService',
        'Debris',
        'HttpService',
        'LocalizationService',
        'Teams',
        'Camera',
        'GuiService',
        'CoreGui',
        'PhysicsService',
        'VRService',
        'AnalyticsService',
        'TeleportService',
        'MessagingService',
        'CollectionService',
        'Terrain',
        'TestService',
        'VirtualInputManager',
        'Vector3',
        'Vector2',
        'UDim2',
        'CFrame',
        'Color3',
        'BrickColor',
        'Enum',
        'TweenInfo',
        'Ray',
        'Animation',
        'AnimationTrack',
        'Keyframe',
        'Motor6D',
        'BasePart',
        'Instance',
        'BindableEvent',
        'BindableFunction',
        'Player',
        'Humanoid',
        'Model',
        'Part',
        'Script',
        'ModuleScript',
        'ImageLabel',
        'ImageButton',
        'ScrollingFrame',
        'TextLabel',
        'TextButton',
        'TextBox',
        'SurfaceGui',
        'UIListLayout',
        'UIGridLayout',
        'UICorner',
        'UISizeConstraint',
        'Sound',
        'VideoFrame',
        'SpecialMesh',
        'MeshPart',
        'SpawnLocation',
        'Accessory',
        'Hat',
        'Mesh',
        'SurfaceAppearance',
        'ProximityPrompt',
        'CameraMode',
        'CameraType',
        'HingeConstraint',
        'WeldConstraint',
        'BallSocketConstraint',
        'SliderConstraint',
        'CylindricalConstraint',
        'TorqueConstraint',
        'StringValue',
        'NumberValue',
        'IntValue',
        'BoolValue',
        'ObjectValue',
        'Vector3Value',
        'Color3Value',
        'Frame',
        'ScreenGui',
        'BillboardGui',
        'TextButton',
        'ScrollingFrame',
        'ViewportFrame',
        'Viewport',
        'BadgeService',
        'PluginService',
        'ContentProvider',
        'User',
        'RemoteEvent',
        'RemoteFunction',
        'DockWidgetPluginGui',
        'PluginToolbar',
        'PluginAction',
        'ToolbarButton',
    }
    local v34 = _Executor
    local _Source3 = v34.ExecutorPage.ScrollingFrame.Source
    local _TextLabel = v34.ExecutorPage.ScrollingFrame.TextLabel
    local u37 = _Source3

    game:GetService('TextService')
    game:GetService('RunService')

    local function u48(p38, p39)
        local v40, v41, v42 = pairs(p39)
        local u43 = {}
        local u44 = {
            ['='] = true,
            ['.'] = true,
            [','] = true,
            ['('] = true,
            [')'] = true,
            ['['] = true,
            [']'] = true,
            ['{'] = true,
            ['}'] = true,
            [':'] = true,
            ['*'] = true,
            ['/'] = true,
            ['+'] = true,
            ['-'] = true,
            ['--'] = true,
            ['[['] = true,
            [']]'] = true,
            ['%'] = true,
            [';'] = true,
            ['~'] = true,
        }

        while true do
            local v45

            v42, v45 = v40(v41, v42)

            if v42 == nil then
                break
            end

            u43[v45] = true
        end

        return p38:gsub('.', function(p46)
            return u44[p46] ~= nil and ' ' or p46
        end):gsub('%S+', function(p47)
            if u43[p47] == nil then
                return (' '):rep(#p47)
            else
                return p47
            end
        end)
    end
    local function u53(p49)
        local u50 = ''
        local u51 = false

        p49:gsub('.', function(p52)
            if u51 ~= false or p52 ~= '"' then
                if u51 == true and p52 == '"' then
                    u51 = false
                end
            else
                u51 = true
            end
            if u51 ~= false or p52 ~= '"' then
                if p52 == '\n' then
                    u50 = u50 .. '\n'
                elseif p52 == '\t' then
                    u50 = u50 .. '\t'
                elseif u51 ~= true then
                    if u51 == false then
                        u50 = u50 .. ' '
                    end
                else
                    u50 = u50 .. p52
                end
            else
                u50 = u50 .. '"'
            end
        end)

        return u50
    end
    local function u57(p54)
        local u55 = ''

        p54:gsub('.', function(p56)
            if tonumber(p56) == nil then
                if p56 == '\n' then
                    u55 = u55 .. '\n'
                elseif p56 == '\t' then
                    u55 = u55 .. '\t'
                else
                    u55 = u55 .. ' '
                end
            else
                u55 = u55 .. p56
            end
        end)

        return u55
    end
    local function v60(p58)
        if p58 == 'Text' then
            u37.Text = _Source3.Text:gsub('\r', '')
            u37.Text = _Source3.Text:gsub('\t', '')

            local _Text = u37.Text

            u37.Keywords_.Text = u48(_Text, u32)
            u37.Globals_.Text = u48(_Text, u33)
            u37.RemoteHighlight_.Text = u48(_Text, {
                'FireServer',
                'fireServer',
                'InvokeServer',
                'invokeServer',
            })
            u37.Numbers_.Text = u57(_Text)
            u37.Strings_.Text = u53(_Text)
        end
    end

    v60('Text')
    u37.Changed:Connect(v60)

    local v61 = _Executor
    local _ScrollingFrame = v61.ExecutorPage.ScrollingFrame
    local _Source4 = _ScrollingFrame.Source
    local _ = _ScrollingFrame.Frame.lol
    local _ScrollingFrame2 = v61.ExecutorPage.ScrollingFrame
    local u65 = 1000
    local u66 = 500

    local function v73()
        local _AbsoluteSize = _ScrollingFrame2.AbsoluteSize

        if _AbsoluteSize.X >= u65 or _AbsoluteSize.Y >= u66 then
            print('Screen is larger than thresholds.')
            print('Screen Size:', _AbsoluteSize.X, 'x', _AbsoluteSize.Y)
        else
            print('Screen is smaller than thresholds. Reducing text size.')

            local v68 = _ScrollingFrame2
            local v69, v70, v71 = ipairs(v68:GetDescendants())

            while true do
                local v72

                v71, v72 = v69(v70, v71)

                if v71 == nil then
                    break
                end
                if v72:IsA('TextLabel') or v72:IsA('TextBox') then
                    v72.TextSize = 10
                end
            end
        end
    end

    v73()

    local v74 = _ScrollingFrame2

    _ScrollingFrame2.GetPropertyChangedSignal(v74, 'AbsoluteSize'):Connect(v73)

    local function v75()
        _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _Source4.TextBounds.Y)
    end

    local v76 = _Source4

    _Source4.GetPropertyChangedSignal(v76, 'Text'):Connect(v75)
    v75()

    local _ScrollingFrame3 = v61.ExecutorPage.ScrollingFrame
    local _lol2 = _ScrollingFrame3.Frame.lol
    local _Frame = _ScrollingFrame3.Frame

    local function v84(p80)
        if p80 == 'Text' then
            _lol2.Text = _Source3.Text:gsub('\r', '')
            _lol2.Text = _Source3.Text:gsub('\t', '      ')

            local _Text2 = _lol2.Text

            _Frame.Keywords_.Text = u48(_Text2, u32)
            _Frame.Globals_.Text = u48(_Text2, u33)
            _Frame.RemoteHighlight_.Text = u48(_Text2, {
                'FireServer',
                'fireServer',
                'InvokeServer',
                'invokeServer',
            })
            _Frame.Numbers_.Text = u57(_Text2)
            _Frame.Strings_.Text = u53(_Text2)

            local u82 = 1

            _Text2:gsub('\n', function()
                u82 = u82 + 1
            end)

            _TextLabel.Text = ''

            for v83 = 1, u82 do
                _TextLabel.Text = _TextLabel.Text .. v83 .. '\n'
            end
        end
    end

    v84('Text')
    _lol2.Changed:Connect(v84)
    print('bugs founded (0)!')

    local v85, v86, v87 = pairs(v61.ExecutorPage.ScrollingFrame:GetDescendants())
    local u88 = _ScriptHub
    local u89 = _ScriptCloud

    while true do
        local v90, v91 = v85(v86, v87)

        if v90 == nil then
            break
        end

        v87 = v90

        if v91:IsA('TextBox') or v91:IsA('TextLabel') then
            v91.FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json')
        end
    end

    local _Search = u89.ExecutorPage.UP.Search

    local function u101(p93, p94, p95)
        local _mAIN = u89.ExecutorPage.SearchPage.mAIN
        local v97 = _mAIN.Folder.ui:Clone()
        local _ImageButton11 = v97.load.ImageButton
        local _scriptname = v97.scriptname
        local _ImageLabel = v97.ImageLabel

        v97.Name = p94
        v97.Parent = _mAIN
        v97.Visible = true
        _ImageLabel.Image = p93
        _scriptname.Text = p94

        _ImageButton11.MouseButton1Click:Connect(function()
            loadstring(p95)()
        end)
    end

    local _HttpService = game:GetService('HttpService')

    _Search.MouseButton1Click:Connect(function()
        local v103, v104, v105 = ipairs(u89.ExecutorPage.SearchPage.mAIN:GetChildren())

        while true do
            local v106

            v105, v106 = v103(v104, v105)

            if v105 == nil then
                break
            end
            if v106:IsA('Frame') then
                v106:Destroy()
            end
        end

        local v107 = 'https://scriptblox.com/api/script/search?filters=free&q=' .. u89.ExecutorPage.UP.TextBox.Text
        local v108 = _HttpService:JSONDecode((game:HttpGetAsync(v107)))
        local v109, v110, v111 = pairs(v108.result.scripts)

        while true do
            local v112

            v111, v112 = v109(v110, v111)

            if v111 == nil then
                break
            end
            if v112.isUniversal ~= true then
                u101('rbxassetid://15117873611', v112.title, v112.script)
            else
                u101('rbxassetid://15117873611', v112.title, v112.script)
            end
        end
    end)

    local _Search2 = u88.ExecutorPage.UP.Search

    local function u120(p114, p115)
        writefile('Cubix/' .. p114, p115)

        local _mAIN2 = u88.ExecutorPage.SearchPage.mAIN
        local v117 = _mAIN2.Folder.ui9:Clone()
        local _scriptname2 = v117.scriptname
        local _ImageButton12 = v117.load.ImageButton

        v117.Parent = _mAIN2
        _scriptname2.Text = p114
        v117.Visible = true

        _ImageButton12.MouseButton1Click:Connect(function()
            loadstring(p115)()
        end)
    end

    _Search2.MouseButton1Click:Connect(function()
        u120(u88.ExecutorPage.UP.nm.Text, u88.ExecutorPage.UP.dt.Text, false)

        u88.ExecutorPage.UP.dt.Text = ''
        u88.ExecutorPage.UP.nm.Tex = ''
    end)

    local v121, v122, v123 = ipairs(listfiles('Cubix'))
    local v124 = u120

    while true do
        local v125

        v123, v125 = v121(v122, v123)

        if v123 == nil then
            break
        end

        v124(v125:sub(22, #v125), readfile(v125), true)
    end
end

task.spawn(v126)

local function v169()
    local _d5 = u1.d5

    local function v163(p128)
        local _bar = p128.bar
        local _value = p128.value
        local u131 = p128.limit or 100
        local v132 = p128.started or 0
        local _func = p128.func
        local _indicator = _bar:FindFirstChild('indicator')
        local v135 = _indicator
        local u136 = _indicator.FindFirstChild(v135, 'dot')
        local _UserInputService = game:GetService('UserInputService')
        local u138 = false
        local u139 = nil
        local u140 = nil
        local u141 = false
        local _Frame2 = Instance.new('Frame')

        _Frame2.Size = UDim2.new(0, 20, 0, 20)
        _Frame2.Position = UDim2.new(0.5, -10, 0.5, -10)
        _Frame2.BackgroundTransparency = 1
        _Frame2.Parent = u136

        local function v147()
            local _X = _bar.AbsoluteSize.X

            if _X == 0 then
                warn('Bar has zero width, check its size or layout.')

                return
            else
                local v144 = tonumber(_value.Text)

                if v144 == nil then
                    warn('Failed to convert valueTextLabel to number.')
                else
                    local v145 = math.clamp(v144 / u131, 0, 1)
                    local v146 = _X * v145

                    u136.Position = UDim2.new(0, v146, 0.5, 0)
                    _indicator.Size = UDim2.new(v145, 0, 1, 0)
                end
            end
        end
        local function v154(p148, p149)
            if not p149 then
                u138 = true
                u139 = p148.Position
                u140 = u136.Position

                local _X2 = _bar.AbsoluteSize.X
                local v151 = p148.Position.X - _bar.AbsolutePosition.X
                local v152 = math.clamp(v151, 0, _X2)

                u136.Position = UDim2.new(0, v152, 0.5, 0)

                local v153 = v152 / _X2

                _indicator.Size = UDim2.new(v153, 0, 1, 0)
                _value.Text = tostring(math.floor(v153 * u131))
            end
        end
        local function v160(p155)
            if p155.UserInputType == Enum.UserInputType.MouseMovement and u138 then
                local _X3 = _bar.AbsoluteSize.X
                local v157 = p155.Position.X - _bar.AbsolutePosition.X
                local v158 = math.clamp(v157, 0, _X3)

                u136.Position = UDim2.new(0, v158, 0.5, 0)

                local v159 = v158 / _X3

                _indicator.Size = UDim2.new(v159, 0, 1, 0)
                _value.Text = tostring(math.floor(v159 * u131))
            end
        end
        local function v162(p161)
            if p161.UserInputType == Enum.UserInputType.MouseButton1 then
                u138 = false

                if not u141 then
                    u141 = true

                    wait(1)
                    _func((tonumber(_value.Text)))

                    u141 = false
                end
            end
        end

        _bar.InputBegan:Connect(v154)
        _bar.InputChanged:Connect(v160)
        _UserInputService.InputEnded:Connect(v162)

        _value.Text = tostring(v132)

        v147()
    end

    v163({
        bar = _d5.Parent.Parent.Speed,
        value = _d5.Parent.Parent.speedvalue,
        limit = 250,
        started = 16,
        func = function(p164)
            local _LocalPlayer = game.Players.LocalPlayer

            if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChildOfClass('Humanoid') then
                _LocalPlayer.Character.Humanoid.WalkSpeed = p164
            end
        end,
    })
    v163({
        bar = _d5.Parent.Parent.Jump,
        value = _d5.Parent.Parent.jumpvalue,
        limit = 500,
        started = 50,
        func = function(p166)
            local _LocalPlayer2 = game.Players.LocalPlayer

            if _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChildOfClass('Humanoid') then
                _LocalPlayer2.Character.Humanoid.JumpPower = p166
            end
        end,
    })
    v163({
        bar = _d5.Parent.Parent.FPS,
        value = _d5.Parent.Parent.FPSValue,
        limit = 999,
        started = 60,
        func = function(p168)
            setfpscap(p168)
        end,
    })
end

task.spawn(v169)

local function v179()
    u1.f2.Parent.MouseButton1Click:Connect(function()
        local _LocalPlayer3 = game.Players.LocalPlayer
        local u171 = 'https://games.roblox.com/v1/games/'
        local _PlaceId = game.PlaceId

        local function v174(p173)
            return game:GetService('HttpService'):JSONDecode(game:HttpGet(u171 .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100' .. (p173 and '&cursor=' .. p173 or '')))
        end

        local v175 = _PlaceId
        local v176 = nil

        repeat
            task.wait()

            local v177 = v174(v176)
            local v178 = v177.data[1]

            v176 = v177.nextPageCursor
        until v178

        game:GetService('TeleportService'):TeleportToPlaceInstance(v175, v178.id, _LocalPlayer3)
    end)
end

task.spawn(v179)

local function v180()
    u1.f7.Parent.MouseButton1Click:Connect(function()
        game:GetService('TeleportService'):Teleport(game.PlaceId, game:GetService('Players').LocalPlayer)
    end)
end

task.spawn(v180)

local function v190()
    local __104 = u1['104']

    while not game.Loaded do end

    local _TweenService2 = game:GetService('TweenService')
    local _Frame3 = __104.Parent.Frame

    local function v185(...)
        local v184 = _TweenService2:Create(...)

        v184:Play()

        return v184
    end

    _Frame3.LogoText.Position = _Frame3.TextButton.Position

    v185(_Frame3.LogoImage, TweenInfo.new(1.7, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {Rotation = 0})
    v185(_Frame3.LogoImage, TweenInfo.new(1.7, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
        Size = _Frame3.ImageLabel.Size,
    })
    wait(1.7)
    v185(_Frame3.LogoImage, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {
        Position = _Frame3.ImageLabel.Position,
    })
    v185(_Frame3.LogoText, TweenInfo.new(1, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {TextTransparency = 0})
    wait(0.5);
    (function(p186, p187, p188)
        local v189 = 1

        repeat
            wait(p188)

            p186.Text = p186.Text .. p187:sub(v189, v189)
            v189 = v189 + 1
        until #p187 < v189
    end)(_Frame3.LogoText, 'CubiX', 0.1)
    wait(1)
    v185(_Frame3.LogoImage, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {ImageTransparency = 1})
    v185(_Frame3.LogoText, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 1})
    v185(_Frame3, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1})
    wait(1.1)

    __104.Parent.Parent.Parent.Cubix.Enabled = true
    __104.Parent.Parent.Parent.Cubix.UI.LocalScript.Enabled = true

    __104.Parent:Destroy()
end

task.spawn(v190)

return u1['1'], require
