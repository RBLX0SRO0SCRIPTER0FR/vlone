
local u1 = {
    ['1'] = Instance.new('ScreenGui', game:GetService('CoreGui')),
}

u1['1'].IgnoreGuiInset = true
u1['1'].ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
u1['1'].Name = 'LittExec'
u1['1'].ZIndexBehavior = Enum.ZIndexBehavior.Sibling
u1['2'] = Instance.new('Frame', u1['1'])
u1['2'].Active = true
u1['2'].BorderSizePixel = 0
u1['2'].BackgroundColor3 = Color3.fromRGB(14, 14, 14)
u1['2'].AutomaticSize = Enum.AutomaticSize.XY
u1['2'].Size = UDim2.new(0, 546, 0, 274)
u1['2'].Position = UDim2.new(0.32136, 0, 0.28009, 0)
u1['2'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['2'].Name = 'Window'
u1['3'] = Instance.new('UICorner', u1['2'])
u1['3'].CornerRadius = UDim.new(0, 6)
u1['4'] = Instance.new('TextLabel', u1['2'])
u1['4'].TextWrapped = true
u1['4'].BorderSizePixel = 0
u1['4'].TextScaled = true
u1['4'].BackgroundColor3 = Color3.fromRGB(13, 13, 13)
u1['4'].TextSize = 14
u1['4'].FontFace = Font.new('rbxasset://fonts/families/PermanentMarker.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['4'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['4'].Size = UDim2.new(0, 312, 0, 50)
u1['4'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['4'].Text = 'LittExec '
u1['4'].Name = 'Title'
u1['5'] = Instance.new('TextLabel', u1['2'])
u1['5'].TextWrapped = true
u1['5'].BorderSizePixel = 0
u1['5'].TextScaled = true
u1['5'].BackgroundColor3 = Color3.fromRGB(14, 14, 14)
u1['5'].TextSize = 14
u1['5'].FontFace = Font.new('rbxasset://fonts/families/FredokaOne.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['5'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['5'].Size = UDim2.new(0, 60, 0, 50)
u1['5'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['5'].Text = '</>'
u1['5'].Name = 'Logo'
u1['5'].Position = UDim2.new(0.01832, 0, 0, 0)
u1['6'] = Instance.new('ScrollingFrame', u1['2'])
u1['6'].Active = true
u1['6'].BorderSizePixel = 0
u1['6'].CanvasSize = UDim2.new(0, 0, 0, 0)
u1['6'].BackgroundColor3 = Color3.fromRGB(32, 32, 32)
u1['6'].Name = 'TBSF'
u1['6'].AutomaticCanvasSize = Enum.AutomaticSize.XY
u1['6'].Size = UDim2.new(0, 521, 0, 181)
u1['6'].ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
u1['6'].Position = UDim2.new(0.02061, 0, 0.16804, 0)
u1['6'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['7'] = Instance.new('TextBox', u1['6'])
u1['7'].CursorPosition = -1
u1['7'].TextColor3 = Color3.fromRGB(137, 166, 134)
u1['7'].BorderSizePixel = 0
u1['7'].TextXAlignment = Enum.TextXAlignment.Left
u1['7'].TextSize = 16
u1['7'].TextDirection = Enum.TextDirection.LeftToRight
u1['7'].TextYAlignment = Enum.TextYAlignment.Top
u1['7'].BackgroundColor3 = Color3.fromRGB(32, 32, 32)
u1['7'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['7'].AutomaticSize = Enum.AutomaticSize.XY
u1['7'].MultiLine = true
u1['7'].ClearTextOnFocus = false
u1['7'].PlaceholderText = 'print("Hello World!")'
u1['7'].Size = UDim2.new(0, 520, 0, 181)
u1['7'].Position = UDim2.new(0.00187, 0, -0.00198, 0)
u1['7'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['7'].Text = ''
u1['8'] = Instance.new('ImageButton', u1['2'])
u1['8'].BorderSizePixel = 0
u1['8'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['8'].Image = 'rbxassetid://5173558738'
u1['8'].Size = UDim2.new(0, 33, 0, 33)
u1['8'].BackgroundTransparency = 1
u1['8'].Name = 'Execute'
u1['8'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['8'].Position = UDim2.new(0.92674, 0, 0.86861, 0)
u1['9'] = Instance.new('UICorner', u1['8'])
u1.a = Instance.new('UIStroke', u1['8'])
u1.a.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1.a.Thickness = 0.7
u1.a.Color = Color3.fromRGB(209, 209, 209)
u1.b = Instance.new('LocalScript', u1['8'])
u1.c = Instance.new('ImageButton', u1['2'])
u1.c.BorderSizePixel = 0
u1.c.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.c.Image = 'rbxassetid://9348208337'
u1.c.Size = UDim2.new(0, 33, 0, 33)
u1.c.BackgroundTransparency = 1
u1.c.Name = 'Clear'
u1.c.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.c.Position = UDim2.new(0.84249, 0, 0.86861, 0)
u1.d = Instance.new('UICorner', u1.c)
u1.e = Instance.new('UIStroke', u1.c)
u1.e.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1.e.Thickness = 0.7
u1.e.Color = Color3.fromRGB(209, 209, 209)
u1.f = Instance.new('LocalScript', u1.c)
u1['10'] = Instance.new('LocalScript', u1['2'])
u1['10'].Name = 'HotKey'
u1['11'] = Instance.new('LocalScript', u1['2'])
u1['11'].Name = 'Drag'
u1['12'] = Instance.new('ImageButton', u1['2'])
u1['12'].BorderSizePixel = 0
u1['12'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['12'].Image = 'rbxassetid://4859271243'
u1['12'].Size = UDim2.new(0, 33, 0, 33)
u1['12'].BackgroundTransparency = 1
u1['12'].Name = 'SettingsInfo'
u1['12'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['12'].Position = UDim2.new(0.01832, 0, 0.86861, 0)
u1['13'] = Instance.new('UICorner', u1['12'])
u1['14'] = Instance.new('UIStroke', u1['12'])
u1['14'].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1['14'].Thickness = 0.7
u1['14'].Color = Color3.fromRGB(209, 209, 209)
u1['15'] = Instance.new('LocalScript', u1['12'])
u1['16'] = Instance.new('ImageLabel', u1['2'])
u1['16'].BorderSizePixel = 0
u1['16'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['16'].Image = 'rbxassetid://14134158045'
u1['16'].Size = UDim2.new(0, 60, 0, 50)
u1['16'].Visible = false
u1['16'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['16'].BackgroundTransparency = 1
u1['16'].Name = 'Logo2'
u1['16'].Position = UDim2.new(0.01282, 0, 0.0219, 0)
u1['17'] = Instance.new('TextButton', u1['2'])
u1['17'].TextWrapped = true
u1['17'].BorderSizePixel = 0
u1['17'].TextSize = 14
u1['17'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['17'].TextScaled = true
u1['17'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['17'].FontFace = Font.new('rbxasset://fonts/families/FredokaOne.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['17'].Size = UDim2.new(0, 33, 0, 33)
u1['17'].BackgroundTransparency = 1
u1['17'].Name = 'Executor'
u1['17'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['17'].Text = '</>'
u1['17'].Visible = false
u1['17'].Position = UDim2.new(0.01832, 0, 0.86861, 0)
u1['18'] = Instance.new('UICorner', u1['17'])
u1['19'] = Instance.new('UIStroke', u1['17'])
u1['19'].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1['19'].Thickness = 0.7
u1['19'].Color = Color3.fromRGB(255, 255, 255)
u1['1a'] = Instance.new('LocalScript', u1['17'])
u1['1b'] = Instance.new('TextLabel', u1['2'])
u1['1b'].TextWrapped = true
u1['1b'].BorderSizePixel = 0
u1['1b'].TextScaled = true
u1['1b'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['1b'].TextSize = 14
u1['1b'].FontFace = Font.new('rbxasset://fonts/families/FredokaOne.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['1b'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['1b'].BackgroundTransparency = 1
u1['1b'].Size = UDim2.new(0, 140, 0, 30)
u1['1b'].Visible = false
u1['1b'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['1b'].Text = 'HotKey:'
u1['1b'].Name = 'HotKeySet'
u1['1b'].Position = UDim2.new(0.50549, 0, 0.84672, 0)
u1['1c'] = Instance.new('TextBox', u1['2'])
u1['1c'].Visible = false
u1['1c'].TextColor3 = Color3.fromRGB(180, 180, 180)
u1['1c'].BorderSizePixel = 0
u1['1c'].TextWrapped = true
u1['1c'].TextSize = 14
u1['1c'].Name = 'HotKeySetBox'
u1['1c'].TextScaled = true
u1['1c'].BackgroundColor3 = Color3.fromRGB(59, 59, 59)
u1['1c'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['1c'].Size = UDim2.new(0, 128, 0, 37)
u1['1c'].Position = UDim2.new(0.7326, 0, 0.83577, 0)
u1['1c'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['1c'].Text = 'z'
u1['1d'] = Instance.new('UICorner', u1['1c'])
u1['1e'] = Instance.new('TextButton', u1['2'])
u1['1e'].TextWrapped = true
u1['1e'].BorderSizePixel = 0
u1['1e'].TextSize = 14
u1['1e'].TextColor3 = Color3.fromRGB(189, 189, 189)
u1['1e'].TextScaled = true
u1['1e'].BackgroundColor3 = Color3.fromRGB(75, 75, 75)
u1['1e'].FontFace = Font.new('rbxasset://fonts/families/FredokaOne.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['1e'].Size = UDim2.new(0, 128, 0, 39)
u1['1e'].Name = 'DestroyB'
u1['1e'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['1e'].Text = 'Destroy UI'
u1['1e'].Visible = false
u1['1e'].Position = UDim2.new(0.7326, 0, 0.64964, 0)
u1['1f'] = Instance.new('UICorner', u1['1e'])
u1['20'] = Instance.new('LocalScript', u1['1e'])
u1['21'] = Instance.new('Folder', u1['2'])
u1['21'].Name = 'PlayerInfo'
u1['22'] = Instance.new('TextLabel', u1['21'])
u1['22'].BorderSizePixel = 0
u1['22'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['22'].TextSize = 18
u1['22'].FontFace = Font.new('rbxasset://fonts/families/FredokaOne.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['22'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['22'].BackgroundTransparency = 1
u1['22'].Size = UDim2.new(0, 142, 0, 50)
u1['22'].Visible = false
u1['22'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['22'].Text = 'Username: PlaceHolder'
u1['22'].Name = 'User'
u1['22'].Position = UDim2.new(0.70696, 0, 0.20141, 0)
u1['23'] = Instance.new('LocalScript', u1['22'])
u1['24'] = Instance.new('TextLabel', u1['21'])
u1['24'].BorderSizePixel = 0
u1['24'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['24'].TextSize = 18
u1['24'].FontFace = Font.new('rbxasset://fonts/families/FredokaOne.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['24'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['24'].BackgroundTransparency = 1
u1['24'].Size = UDim2.new(0, 142, 0, 50)
u1['24'].Visible = false
u1['24'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['24'].Text = 'Rank: Guest'
u1['24'].Name = 'Rank'
u1['24'].Position = UDim2.new(0.73993, 0, 0.32291, 0)
u1['25'] = Instance.new('LocalScript', u1['24'])
u1['26'] = Instance.new('ImageButton', u1['2'])
u1['26'].BorderSizePixel = 0
u1['26'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['26'].Image = 'rbxassetid://13866917357'
u1['26'].Size = UDim2.new(0, 33, 0, 33)
u1['26'].BackgroundTransparency = 1
u1['26'].Name = 'ScriptHub'
u1['26'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['26'].Position = UDim2.new(0.09524, 0, 0.86861, 0)
u1['27'] = Instance.new('UICorner', u1['26'])
u1['28'] = Instance.new('UIStroke', u1['26'])
u1['28'].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1['28'].Thickness = 0.7
u1['28'].Color = Color3.fromRGB(209, 209, 209)
u1['29'] = Instance.new('LocalScript', u1['26'])
u1['2a'] = Instance.new('ImageLabel', u1['2'])
u1['2a'].BorderSizePixel = 0
u1['2a'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['2a'].Image = 'rbxassetid://13866917357'
u1['2a'].Size = UDim2.new(0, 60, 0, 50)
u1['2a'].Visible = false
u1['2a'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['2a'].BackgroundTransparency = 1
u1['2a'].Name = 'Logo3'
u1['2a'].Position = UDim2.new(0.01282, 0, 0.0219, 0)
u1['2b'] = Instance.new('ScrollingFrame', u1['2'])
u1['2b'].Visible = false
u1['2b'].Active = true
u1['2b'].BorderSizePixel = 0
u1['2b'].CanvasSize = UDim2.new(0, 0, 0, 0)
u1['2b'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['2b'].Name = 'SHScrollingFrame'
u1['2b'].Size = UDim2.new(0, 546, 0, 160)
u1['2b'].ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
u1['2b'].Position = UDim2.new(0, 0, 0.20438, 0)
u1['2b'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['2b'].BackgroundTransparency = 1
u1['2c'] = Instance.new('ImageLabel', u1['2b'])
u1['2c'].BorderSizePixel = 0
u1['2c'].BackgroundColor3 = Color3.fromRGB(80, 105, 61)
u1['2c'].Image = 'rbxassetid://15725587012'
u1['2c'].Size = UDim2.new(0, 100, 0, 88)
u1['2c'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['2c'].Name = 'CloudScript'
u1['2c'].Position = UDim2.new(0.02381, 0, 0.075, 0)
u1['2d'] = Instance.new('ImageButton', u1['2c'])
u1['2d'].BorderSizePixel = 0
u1['2d'].BackgroundColor3 = Color3.fromRGB(86, 91, 88)
u1['2d'].Image = 'rbxassetid://5173558738'
u1['2d'].Size = UDim2.new(0, 100, 0, 45)
u1['2d'].Name = 'ExecuteC'
u1['2d'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['2d'].Position = UDim2.new(0, 0, 1, 0)
u1['2e'] = Instance.new('LocalScript', u1['2d'])
u1['2f'] = Instance.new('ImageLabel', u1['2b'])
u1['2f'].BorderSizePixel = 0
u1['2f'].BackgroundColor3 = Color3.fromRGB(80, 105, 61)
u1['2f'].Image = 'rbxassetid://15986036058'
u1['2f'].Size = UDim2.new(0, 100, 0, 88)
u1['2f'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['2f'].Name = 'IYield'
u1['2f'].Position = UDim2.new(0.27656, 0, 0.075, 0)
u1['30'] = Instance.new('ImageButton', u1['2f'])
u1['30'].BorderSizePixel = 0
u1['30'].BackgroundColor3 = Color3.fromRGB(86, 91, 88)
u1['30'].Image = 'rbxassetid://5173558738'
u1['30'].Size = UDim2.new(0, 100, 0, 45)
u1['30'].Name = 'ExecuteC'
u1['30'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['30'].Position = UDim2.new(0, 0, 1, 0)
u1['31'] = Instance.new('LocalScript', u1['30'])
u1['32'] = Instance.new('ImageLabel', u1['2b'])
u1['32'].BorderSizePixel = 0
u1['32'].BackgroundColor3 = Color3.fromRGB(80, 105, 61)
u1['32'].Image = 'rbxassetid://2672831313'
u1['32'].Size = UDim2.new(0, 100, 0, 88)
u1['32'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['32'].Name = 'SOON'
u1['32'].Position = UDim2.new(0.54029, 0, 0.075, 0)
u1['33'] = Instance.new('ImageButton', u1['32'])
u1['33'].BorderSizePixel = 0
u1['33'].BackgroundColor3 = Color3.fromRGB(86, 91, 88)
u1['33'].Image = 'rbxassetid://5173558738'
u1['33'].Size = UDim2.new(0, 100, 0, 45)
u1['33'].Name = 'ExecuteC'
u1['33'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['33'].Position = UDim2.new(0, 0, 1, 0)
u1['34'] = Instance.new('ImageLabel', u1['2b'])
u1['34'].BorderSizePixel = 0
u1['34'].BackgroundColor3 = Color3.fromRGB(80, 105, 61)
u1['34'].Image = 'rbxassetid://2672831313'
u1['34'].Size = UDim2.new(0, 100, 0, 88)
u1['34'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['34'].Name = 'SOON2'
u1['34'].Position = UDim2.new(0.8022, 0, 0.075, 0)
u1['35'] = Instance.new('ImageButton', u1['34'])
u1['35'].BorderSizePixel = 0
u1['35'].BackgroundColor3 = Color3.fromRGB(86, 91, 88)
u1['35'].Image = 'rbxassetid://5173558738'
u1['35'].Size = UDim2.new(0, 100, 0, 45)
u1['35'].Name = 'ExecuteC'
u1['35'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['35'].Position = UDim2.new(0, 0, 1, 0)
u1['36'] = Instance.new('TextButton', u1['2'])
u1['36'].TextWrapped = true
u1['36'].BorderSizePixel = 0
u1['36'].TextSize = 14
u1['36'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['36'].TextScaled = true
u1['36'].BackgroundColor3 = Color3.fromRGB(59, 59, 59)
u1['36'].FontFace = Font.new('rbxasset://fonts/families/FredokaOne.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['36'].Size = UDim2.new(0, 531, 0, 41)
u1['36'].Name = 'BTE'
u1['36'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['36'].Text = 'Back To Executor'
u1['36'].Visible = false
u1['36'].Position = UDim2.new(0.01282, 0, 0.81022, 0)
u1['37'] = Instance.new('LocalScript', u1['36'])
u1['38'] = Instance.new('TextLabel', u1['2'])
u1['38'].TextWrapped = true
u1['38'].BorderSizePixel = 0
u1['38'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['38'].TextSize = 33
u1['38'].FontFace = Font.new('rbxasset://fonts/families/FredokaOne.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['38'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['38'].BackgroundTransparency = 1
u1['38'].Size = UDim2.new(0, 227, 0, 50)
u1['38'].Visible = false
u1['38'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['38'].Text = 'Credits: Littmsn'
u1['38'].Name = 'Credits'
u1['38'].Position = UDim2.new(0.07875, 0, 0.83224, 0)
u1['39'] = Instance.new('TextLabel', u1['2'])
u1['39'].TextWrapped = true
u1['39'].BorderSizePixel = 0
u1['39'].TextScaled = true
u1['39'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['39'].TextSize = 33
u1['39'].FontFace = Font.new('rbxasset://fonts/families/FredokaOne.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['39'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['39'].BackgroundTransparency = 1
u1['39'].Size = UDim2.new(0, 206, 0, 50)
u1['39'].Visible = false
u1['39'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['39'].Text = 'UIToggleButton:'
u1['39'].Name = 'UIToggle'
u1['39'].Position = UDim2.new(0, 0, 0.1867, 0)
u1['3a'] = Instance.new('TextButton', u1['39'])
u1['3a'].BorderSizePixel = 0
u1['3a'].TextSize = 14
u1['3a'].TextColor3 = Color3.fromRGB(0, 0, 0)
u1['3a'].BackgroundColor3 = Color3.fromRGB(0, 255, 39)
u1['3a'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['3a'].Size = UDim2.new(0, 33, 0, 33)
u1['3a'].Name = 'On'
u1['3a'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['3a'].Text = ''
u1['3a'].Position = UDim2.new(1, 0, 0.16, 0)
u1['3b'] = Instance.new('UICorner', u1['3a'])
u1['3c'] = Instance.new('LocalScript', u1['3a'])
u1['3d'] = Instance.new('TextButton', u1['39'])
u1['3d'].BorderSizePixel = 0
u1['3d'].TextSize = 14
u1['3d'].TextColor3 = Color3.fromRGB(0, 0, 0)
u1['3d'].BackgroundColor3 = Color3.fromRGB(255, 0, 0)
u1['3d'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['3d'].Size = UDim2.new(0, 33, 0, 33)
u1['3d'].Name = 'Off'
u1['3d'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['3d'].Text = ''
u1['3d'].Position = UDim2.new(1, 0, 0.16, 0)
u1['3e'] = Instance.new('UICorner', u1['3d'])
u1['3f'] = Instance.new('LocalScript', u1['3d'])
u1['40'] = Instance.new('TextButton', u1['1'])
u1['40'].TextWrapped = true
u1['40'].BorderSizePixel = 0
u1['40'].TextSize = 14
u1['40'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['40'].TextScaled = true
u1['40'].BackgroundColor3 = Color3.fromRGB(0, 0, 0)
u1['40'].FontFace = Font.new('rbxasset://fonts/families/FredokaOne.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['40'].Size = UDim2.new(0, 33, 0, 33)
u1['40'].Name = 'UIToggleButton'
u1['40'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['40'].Text = '</>'
u1['40'].Visible = false
u1['40'].Position = UDim2.new(0.48855, 0, 0.06402, 0)
u1['41'] = Instance.new('UICorner', u1['40'])
u1['42'] = Instance.new('UIStroke', u1['40'])
u1['42'].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1['42'].Color = Color3.fromRGB(255, 255, 255)
u1['43'] = Instance.new('LocalScript', u1['40'])
u1['44'] = Instance.new('LocalScript', u1['40'])
u1['44'].Name = 'Drag'

local function v5()
    local _b = u1.b
    local _Parent = _b.Parent
    local _TextBox = _b.Parent.Parent.TBSF.TextBox

    _Parent.MouseButton1Click:Connect(function()
        if _TextBox.Text ~= '' then
            loadstring(_TextBox.Text)()
        else
            print('Hello World!')
        end
    end)
end

task.spawn(v5)

local function v7()
    local _f = u1.f

    _f.Parent.MouseButton1Click:Connect(function()
        _f.Parent.Parent.TBSF.TextBox.Text = ''
    end)
end

task.spawn(v7)

local function v10()
    local __10 = u1['10']

    game.Players.LocalPlayer:GetMouse().KeyDown:Connect(function(p9)
        if p9 == __10.Parent.HotKeySetBox.Text then
            __10.Parent.Visible = not __10.Parent.Visible
        end
    end)
end

task.spawn(v10)

local function v12()
    local __11 = u1['11']

    __11.Parent.Draggable = true
    __11.Parent.Active = true
end

task.spawn(v12)

local function v14()
    local __15 = u1['15']

    __15.Parent.MouseButton1Click:Connect(function()
        __15.Parent.Parent.PlayerInfo.User.Visible = true
        __15.Parent.Parent.PlayerInfo.Rank.Visible = true
        __15.Parent.Parent.Clear.Visible = false
        __15.Parent.Parent.SettingsInfo.Visible = false
        __15.Parent.Parent.Execute.Visible = false
        __15.Parent.Parent.Executor.Visible = true
        __15.Parent.Parent.TBSF.Visible = false
        __15.Parent.Parent.HotKeySetBox.Visible = true
        __15.Parent.Parent.DestroyB.Visible = true
        __15.Parent.Parent.Logo2.Visible = true
        __15.Parent.Parent.Logo.Visible = false
        __15.Parent.Parent.HotKeySet.Visible = true
        __15.Parent.Parent.ScriptHub.Visible = false
        __15.Parent.Parent.Credits.Visible = true
        __15.Parent.Parent.UIToggle.Visible = true
    end)
end

task.spawn(v14)

local function v16()
    local __1a = u1['1a']

    __1a.Parent.MouseButton1Click:Connect(function()
        __1a.Parent.Parent.PlayerInfo.User.Visible = false
        __1a.Parent.Parent.PlayerInfo.Rank.Visible = false
        __1a.Parent.Parent.Clear.Visible = true
        __1a.Parent.Parent.SettingsInfo.Visible = true
        __1a.Parent.Parent.Execute.Visible = true
        __1a.Parent.Parent.Executor.Visible = false
        __1a.Parent.Parent.TBSF.Visible = true
        __1a.Parent.Parent.HotKeySetBox.Visible = false
        __1a.Parent.Parent.DestroyB.Visible = false
        __1a.Parent.Parent.Logo2.Visible = false
        __1a.Parent.Parent.Logo.Visible = true
        __1a.Parent.Parent.HotKeySet.Visible = false
        __1a.Parent.Parent.ScriptHub.Visible = true
        __1a.Parent.Parent.Credits.Visible = false
        __1a.Parent.Parent.UIToggle.Visible = false
    end)
end

task.spawn(v16)

local function v18()
    local __20 = u1['20']

    __20.Parent.MouseButton1Click:Connect(function()
        __20.Parent.Parent.Parent.Parent.LittExec:Destroy()
    end)
end

task.spawn(v18)

local function v19()
    u1['23'].Parent.Text = 'Username: ' .. game.Players.LocalPlayer.Name
end

task.spawn(v19)

local function v21()
    local __25 = u1['25']

    if game.Players.Littmsn then
        __25.Parent.Text = 'Rank: Owner'
    end
end

task.spawn(v21)

local function v24()
    local __29 = u1['29']
    local _Window = __29.Parent.Parent.Parent.Window

    __29.Parent.MouseButton1Click:Connect(function()
        _Window.SHScrollingFrame.Visible = true
        _Window.Clear.Visible = false
        _Window.Execute.Visible = false
        _Window.SettingsInfo.Visible = false
        _Window.ScriptHub.Visible = false
        _Window.TBSF.Visible = false
        _Window.Logo3.Visible = true
        _Window.Logo.Visible = false
        _Window.BTE.Visible = true
    end)
end

task.spawn(v24)

local function v25()
    u1['2e'].Parent.MouseButton1Down:Connect(function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/laderite/scripts/main/Cloudscripts.lua'))()
    end)
end

task.spawn(v25)

local function v26()
    u1['31'].Parent.MouseButton1Down:Connect(function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/LynoForWindows/scripts/main/Infiniteyieldworkswithwave.lua'))()
    end)
end

task.spawn(v26)

local function v29()
    local __37 = u1['37']
    local _Window2 = __37.Parent.Parent.Parent.Window

    __37.Parent.MouseButton1Click:Connect(function()
        _Window2.SHScrollingFrame.Visible = false
        _Window2.Clear.Visible = true
        _Window2.Execute.Visible = true
        _Window2.SettingsInfo.Visible = true
        _Window2.ScriptHub.Visible = true
        _Window2.TBSF.Visible = true
        _Window2.Logo3.Visible = false
        _Window2.Logo.Visible = true
        _Window2.BTE.Visible = false
    end)
end

task.spawn(v29)

local function v31()
    local __3c = u1['3c']

    __3c.Parent.MouseButton1Click:Connect(function()
        __3c.Parent.Parent.Off.Visible = true
        __3c.Parent.Parent.Parent.Parent.UIToggleButton.Visible = false
    end)
end

task.spawn(v31)

local function v33()
    local __3f = u1['3f']

    __3f.Parent.MouseButton1Click:Connect(function()
        __3f.Parent.Visible = false
        __3f.Parent.Parent.Parent.Parent.UIToggleButton.Visible = true
    end)
end

task.spawn(v33)

local function v35()
    local __43 = u1['43']

    __43.Parent.MouseButton1Click:Connect(function()
        __43.Parent.Parent.Window.Visible = not __43.Parent.Parent.Window.Visible
    end)
end

task.spawn(v35)

local function v37()
    local __44 = u1['44']

    __44.Parent.Draggable = true
    __44.Parent.Active = true
end

task.spawn(v37)

return u1['1'], require
