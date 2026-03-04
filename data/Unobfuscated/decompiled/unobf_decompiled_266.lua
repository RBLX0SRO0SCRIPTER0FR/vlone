
local u1 = {
    ['1'] = Instance.new('ScreenGui', game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')),
}

u1['1'].Name = 'Evon'
u1['1'].ZIndexBehavior = Enum.ZIndexBehavior.Sibling
u1['1'].ResetOnSpawn = false
u1['2'] = Instance.new('Frame', u1['1'])
u1['2'].ZIndex = 0
u1['2'].BorderSizePixel = 0
u1['2'].BackgroundColor3 = Color3.fromRGB(15, 15, 15)
u1['2'].AnchorPoint = Vector2.new(0.5, 0.5)
u1['2'].Size = UDim2.new(0, 518, 0, 289)
u1['2'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['2'].Position = UDim2.new(0.5, 0, 5, 0)
u1['2'].Name = 'Background'
u1['3'] = Instance.new('UICorner', u1['2'])
u1['4'] = Instance.new('TextButton', u1['2'])
u1['4'].BorderSizePixel = 0
u1['4'].BackgroundColor3 = Color3.fromRGB(24, 24, 24)
u1['4'].TextSize = 14
u1['4'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['4'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['4'].Size = UDim2.new(0, 83, 0, 18)
u1['4'].Name = 'EditorBTN'
u1['4'].BorderColor3 = Color3.fromRGB(255, 255, 255)
u1['4'].Text = 'Editor'
u1['4'].Position = UDim2.new(0.3068893551826477, 0, 0.05283018946647644, 0)
u1['5'] = Instance.new('UICorner', u1['4'])
u1['5'].CornerRadius = UDim.new(0, 4)
u1['6'] = Instance.new('UIStroke', u1['4'])
u1['6'].Color = Color3.fromRGB(129, 2, 255)
u1['6'].Thickness = 1.5
u1['6'].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1['7'] = Instance.new('LocalScript', u1['4'])
u1['7'].Name = 'Clicked'
u1['8'] = Instance.new('TextButton', u1['2'])
u1['8'].BorderSizePixel = 0
u1['8'].BackgroundColor3 = Color3.fromRGB(24, 24, 24)
u1['8'].TextSize = 14
u1['8'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['8'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['8'].Size = UDim2.new(0, 83, 0, 18)
u1['8'].Name = 'ScriptsBTN'
u1['8'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['8'].Text = 'Scripts'
u1['8'].Position = UDim2.new(0.519832968711853, 0, 0.05283018946647644, 0)
u1['8'].BackgroundTransparency = 1
u1['9'] = Instance.new('UICorner', u1['8'])
u1['9'].CornerRadius = UDim.new(0, 4)
u1.a = Instance.new('UIStroke', u1['8'])
u1.a.Color = Color3.fromRGB(24, 24, 24)
u1.a.Thickness = 1.5
u1.a.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1.b = Instance.new('LocalScript', u1['8'])
u1.b.Name = 'Clicked'
u1.c = Instance.new('UIStroke', u1['2'])
u1.c.Color = Color3.fromRGB(129, 2, 255)
u1.c.Thickness = 1.5
u1.c.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1.d = Instance.new('Frame', u1['2'])
u1.d.BorderSizePixel = 0
u1.d.BackgroundColor3 = Color3.fromRGB(37, 37, 37)
u1.d.BackgroundTransparency = 0.5
u1.d.Size = UDim2.new(0, 495, 0, 226)
u1.d.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.d.Position = UDim2.new(0.026000000536441803, 0, 0.15000000596046448, 0)
u1.d.Visible = false
u1.d.Name = 'Scripts'
u1.e = Instance.new('UIStroke', u1.d)
u1.e.Color = Color3.fromRGB(129, 2, 255)
u1.e.Thickness = 1.5
u1.e.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1.f = Instance.new('ScrollingFrame', u1.d)
u1.f.Active = true
u1.f.BorderSizePixel = 0
u1.f.CanvasSize = UDim2.new(0, 0, 0, 5)
u1.f.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1.f.VerticalScrollBarInset = Enum.ScrollBarInset.Always
u1.f.BackgroundTransparency = 1
u1.f.Size = UDim2.new(0, 495, 0, 188)
u1.f.ScrollBarImageColor3 = Color3.fromRGB(132, 2, 255)
u1.f.BorderColor3 = Color3.fromRGB(0, 0, 0)
u1.f.Position = UDim2.new(-6.165167576455133e-8, 0, 0.15095189213752747, 0)
u1['10'] = Instance.new('UIPadding', u1.f)
u1['10'].PaddingTop = UDim.new(0, 12)
u1['10'].PaddingLeft = UDim.new(0, 15)
u1['11'] = Instance.new('UIGridLayout', u1.f)
u1['11'].HorizontalAlignment = Enum.HorizontalAlignment.Center
u1['11'].SortOrder = Enum.SortOrder.LayoutOrder
u1['11'].CellSize = UDim2.new(0, 150, 0, 150)
u1['12'] = Instance.new('Folder', u1.f)
u1['13'] = Instance.new('Frame', u1['12'])
u1['13'].BorderSizePixel = 0
u1['13'].BackgroundColor3 = Color3.fromRGB(43, 43, 43)
u1['13'].Size = UDim2.new(0, 135, 0, 108)
u1['13'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['13'].Position = UDim2.new(0.34166666865348816, 0, 0, 0)
u1['13'].Visible = false
u1['13'].Name = 'Script'
u1['14'] = Instance.new('ImageLabel', u1['13'])
u1['14'].BorderSizePixel = 0
u1['14'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['14'].Size = UDim2.new(0, 150, 0, 102)
u1['14'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['14'].Name = 'Thumbnail'
u1['14'].BackgroundTransparency = 1
u1['14'].Position = UDim2.new(0, 0, 0.0012589518446475267, 0)
u1['15'] = Instance.new('UICorner', u1['14'])
u1['15'].CornerRadius = UDim.new(0, 4)
u1['16'] = Instance.new('UICorner', u1['13'])
u1['16'].CornerRadius = UDim.new(0, 4)
u1['17'] = Instance.new('TextLabel', u1['13'])
u1['17'].TextTruncate = Enum.TextTruncate.AtEnd
u1['17'].BorderSizePixel = 0
u1['17'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['17'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['17'].TextSize = 15
u1['17'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['17'].Size = UDim2.new(0, 150, 0, 20)
u1['17'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['17'].Text = 'Blux Fruit'
u1['17'].Name = 'ScriptName'
u1['17'].BackgroundTransparency = 1
u1['17'].Position = UDim2.new(0, 0, 0.6800000071525574, 0)
u1['18'] = Instance.new('ImageButton', u1['13'])
u1['18'].ZIndex = 2
u1['18'].ImageColor3 = Color3.fromRGB(132, 2, 255)
u1['18'].LayoutOrder = 1
u1['18'].Image = 'rbxassetid://3926307971'
u1['18'].ImageRectSize = Vector2.new(36, 36)
u1['18'].Size = UDim2.new(0, 20, 0, 20)
u1['18'].Name = 'Execute'
u1['18'].ImageRectOffset = Vector2.new(44, 284)
u1['18'].Position = UDim2.new(0.8330000042915344, 0, 0.8389999866485596, 0)
u1['18'].BackgroundTransparency = 1
u1['19'] = Instance.new('TextBox', u1['13'])
u1['19'].BorderSizePixel = 0
u1['19'].TextSize = 14
u1['19'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['19'].TextColor3 = Color3.fromRGB(0, 0, 0)
u1['19'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['19'].BackgroundTransparency = 1
u1['19'].Size = UDim2.new(0, 10, 0, 50)
u1['19'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['19'].Text = 'code'
u1['19'].Visible = false
u1['19'].Name = 'Script'
u1['1a'] = Instance.new('TextBox', u1.d)
u1['1a'].PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
u1['1a'].BorderSizePixel = 0
u1['1a'].TextSize = 10
u1['1a'].TextWrapped = true
u1['1a'].TextTruncate = Enum.TextTruncate.AtEnd
u1['1a'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['1a'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['1a'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['1a'].BackgroundTransparency = 1
u1['1a'].PlaceholderText = 'Search'
u1['1a'].Size = UDim2.new(0, 120, 0, 22)
u1['1a'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['1a'].Text = ''
u1['1a'].Position = UDim2.new(0.3818182051181793, 0, 0.0398230105638504, 0)
u1['1a'].Name = 'SearchBox'
u1['1b'] = Instance.new('UIStroke', u1['1a'])
u1['1b'].Color = Color3.fromRGB(129, 2, 255)
u1['1b'].Thickness = 1.5
u1['1b'].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1['1c'] = Instance.new('UICorner', u1['1a'])
u1['1c'].CornerRadius = UDim.new(0, 4)
u1['1d'] = Instance.new('UICorner', u1.d)
u1['1d'].CornerRadius = UDim.new(0, 4)
u1['1e'] = Instance.new('LocalScript', u1.d)
u1['1e'].Name = 'Searcher'
u1['1f'] = Instance.new('Frame', u1['2'])
u1['1f'].BorderSizePixel = 0
u1['1f'].BackgroundColor3 = Color3.fromRGB(37, 37, 37)
u1['1f'].BackgroundTransparency = 0.5
u1['1f'].Size = UDim2.new(0, 492, 0, 225)
u1['1f'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['1f'].Position = UDim2.new(0.026000000536441803, 0, 0.15000000596046448, 0)
u1['1f'].Name = 'Editor'
u1['20'] = Instance.new('ScrollingFrame', u1['1f'])
u1['20'].Active = true
u1['20'].BorderSizePixel = 0
u1['20'].CanvasSize = UDim2.new(0, 0, 1, 0)
u1['20'].ElasticBehavior = Enum.ElasticBehavior.Never
u1['20'].BackgroundColor3 = Color3.fromRGB(37, 37, 37)
u1['20'].BackgroundTransparency = 1
u1['20'].Size = UDim2.new(0, 447, 0, 225)
u1['20'].ScrollBarImageColor3 = Color3.fromRGB(132, 2, 255)
u1['20'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['20'].Position = UDim2.new(0, 0, -3.3908420959960495e-8, 0)
u1['20'].Name = 'container'
u1['21'] = Instance.new('UIPadding', u1['20'])
u1['21'].PaddingTop = UDim.new(0, 5)
u1['21'].PaddingRight = UDim.new(0, 5)
u1['21'].PaddingBottom = UDim.new(0, 5)
u1['21'].PaddingLeft = UDim.new(0, 5)
u1['22'] = Instance.new('TextLabel', u1['20'])
u1['22'].TextWrapped = true
u1['22'].BorderSizePixel = 0
u1['22'].RichText = true
u1['22'].TextYAlignment = Enum.TextYAlignment.Top
u1['22'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['22'].TextXAlignment = Enum.TextXAlignment.Left
u1['22'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['22'].TextSize = 15
u1['22'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['22'].Size = UDim2.new(0, 425, 0, 217)
u1['22'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['22'].Text = ''
u1['22'].Name = 'DisplayCode'
u1['22'].BackgroundTransparency = 1
u1['22'].Position = UDim2.new(0.03890160098671913, 0, 0.013953488320112228, 0)
u1['23'] = Instance.new('TextBox', u1['20'])
u1['23'].BorderSizePixel = 0
u1['23'].TextSize = 15
u1['23'].TextXAlignment = Enum.TextXAlignment.Left
u1['23'].TextTransparency = 1
u1['23'].TextYAlignment = Enum.TextYAlignment.Top
u1['23'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['23'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['23'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['23'].MultiLine = true
u1['23'].BackgroundTransparency = 1
u1['23'].Size = UDim2.new(0, 425, 0, 217)
u1['23'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['23'].Text = ''
u1['23'].Position = UDim2.new(0.03890160098671913, 0, 0.013953488320112228, 0)
u1['23'].Name = 'WriteCode'
u1['23'].ClearTextOnFocus = false
u1['24'] = Instance.new('TextLabel', u1['20'])
u1['24'].TextWrapped = true
u1['24'].BorderSizePixel = 0
u1['24'].RichText = true
u1['24'].TextYAlignment = Enum.TextYAlignment.Top
u1['24'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['24'].FontFace = Font.new('rbxasset://fonts/families/Inconsolata.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['24'].TextSize = 15
u1['24'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['24'].Size = UDim2.new(0, 23, 0, 215)
u1['24'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['24'].Text = '1\r\n'
u1['24'].Name = 'LineNumbers'
u1['24'].BackgroundTransparency = 1
u1['24'].Position = UDim2.new(-0.012000000104308128, 0, 0.014000000432133675, 0)
u1['25'] = Instance.new('UIStroke', u1['1f'])
u1['25'].Color = Color3.fromRGB(129, 2, 255)
u1['25'].Thickness = 1.5
u1['25'].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1['26'] = Instance.new('UICorner', u1['1f'])
u1['26'].CornerRadius = UDim.new(0, 4)
u1['27'] = Instance.new('LocalScript', u1['1f'])
u1['27'].Name = 'Editor'
u1['28'] = Instance.new('UIAspectRatioConstraint', u1['2'])
u1['28'].AspectRatio = 1.7923874855041504
u1['29'] = Instance.new('LocalScript', u1['2'])
u1['29'].Name = 'Dragging'
u1['2a'] = Instance.new('Frame', u1['1'])
u1['2a'].BorderSizePixel = 0
u1['2a'].BackgroundColor3 = Color3.fromRGB(15, 15, 15)
u1['2a'].AnchorPoint = Vector2.new(0.5, 0)
u1['2a'].Size = UDim2.new(0, 148, 0, 41)
u1['2a'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['2a'].Position = UDim2.new(0.5, 0, -5, 0)
u1['2a'].Name = 'Controls'
u1['2b'] = Instance.new('Frame', u1['2a'])
u1['2b'].BorderSizePixel = 0
u1['2b'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['2b'].BackgroundTransparency = 1
u1['2b'].Size = UDim2.new(0, 92, 0, 20)
u1['2b'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['2b'].Position = UDim2.new(0.30026009678840637, 0, -0.011197489686310291, 0)
u1['2b'].Name = 'BtnContainer'
u1['2c'] = Instance.new('ImageButton', u1['2b'])
u1['2c'].ZIndex = 2
u1['2c'].ImageColor3 = Color3.fromRGB(132, 2, 255)
u1['2c'].LayoutOrder = 4
u1['2c'].Image = 'rbxassetid://3926307971'
u1['2c'].ImageRectSize = Vector2.new(36, 36)
u1['2c'].Size = UDim2.new(0, 20, 0, 20)
u1['2c'].Name = 'Clear'
u1['2c'].BorderColor3 = Color3.fromRGB(27, 43, 53)
u1['2c'].ImageRectOffset = Vector2.new(84, 84)
u1['2c'].Position = UDim2.new(0.5, 0, 0.5, 0)
u1['2c'].BackgroundTransparency = 1
u1['2d'] = Instance.new('ImageButton', u1['2b'])
u1['2d'].ZIndex = 2
u1['2d'].ImageColor3 = Color3.fromRGB(132, 2, 255)
u1['2d'].LayoutOrder = 1
u1['2d'].Image = 'rbxassetid://3926307971'
u1['2d'].ImageRectSize = Vector2.new(36, 36)
u1['2d'].Size = UDim2.new(0, 20, 0, 20)
u1['2d'].Name = 'Execute'
u1['2d'].ImageRectOffset = Vector2.new(44, 284)
u1['2d'].Position = UDim2.new(0.5, 0, 0.5, 0)
u1['2d'].BackgroundTransparency = 1
u1['2e'] = Instance.new('LocalScript', u1['2d'])
u1['2e'].Name = 'Execute'
u1['2f'] = Instance.new('UIPadding', u1['2b'])
u1['2f'].PaddingRight = UDim.new(0, 3)
u1['30'] = Instance.new('UIListLayout', u1['2b'])
u1['30'].FillDirection = Enum.FillDirection.Horizontal
u1['30'].Padding = UDim.new(0, 10)
u1['30'].SortOrder = Enum.SortOrder.LayoutOrder
u1['31'] = Instance.new('ImageButton', u1['2b'])
u1['31'].ZIndex = 2
u1['31'].ImageColor3 = Color3.fromRGB(132, 2, 255)
u1['31'].Image = 'rbxassetid://3926305904'
u1['31'].ImageRectSize = Vector2.new(36, 36)
u1['31'].Size = UDim2.new(0, 20, 0, 20)
u1['31'].Name = 'WindowOpen'
u1['31'].ImageRectOffset = Vector2.new(44, 644)
u1['31'].Position = UDim2.new(0.18571428954601288, 0, -0.0357142873108387, 0)
u1['31'].BackgroundTransparency = 1
u1['32'] = Instance.new('LocalScript', u1['31'])
u1['32'].Name = 'Open'
u1['33'] = Instance.new('Frame', u1['2a'])
u1['33'].BorderSizePixel = 0
u1['33'].BackgroundColor3 = Color3.fromRGB(132, 2, 255)
u1['33'].Size = UDim2.new(0, 29, 0, 2)
u1['33'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['33'].Position = UDim2.new(0.15000000596046448, 0, 0.2990322709083557, 0)
u1['33'].Rotation = 90
u1['33'].Name = 'Separator'
u1['34'] = Instance.new('UICorner', u1['33'])
u1['34'].CornerRadius = UDim.new(1, 0)
u1['35'] = Instance.new('UICorner', u1['2a'])
u1['36'] = Instance.new('UIPadding', u1['2a'])
u1['36'].PaddingTop = UDim.new(0, 10)
u1['36'].PaddingLeft = UDim.new(0, 5)
u1['37'] = Instance.new('UIStroke', u1['2a'])
u1['37'].Color = Color3.fromRGB(129, 2, 255)
u1['37'].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1['38'] = Instance.new('ImageButton', u1['2a'])
u1['38'].BorderSizePixel = 0
u1['38'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['38'].Image = 'rbxassetid://15509574978'
u1['38'].Size = UDim2.new(0, 29, 0, 27)
u1['38'].Name = 'EvonLogo'
u1['38'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['38'].Position = UDim2.new(0.017735900357365608, 0, -0.09677419066429138, 0)
u1['38'].BackgroundTransparency = 1
u1['39'] = Instance.new('UICorner', u1['38'])
u1['39'].CornerRadius = UDim.new(1, 0)
u1['3a'] = Instance.new('LocalScript', u1['38'])
u1['3a'].Name = 'Minimize'
u1['3b'] = Instance.new('LocalScript', u1['2a'])
u1['3b'].Name = 'Dragging'
u1['3c'] = Instance.new('Frame', u1['1'])
u1['3c'].BorderSizePixel = 0
u1['3c'].BackgroundColor3 = Color3.fromRGB(15, 15, 15)
u1['3c'].AnchorPoint = Vector2.new(0.5, 0.5)
u1['3c'].Size = UDim2.new(0, 332, 0, 200)
u1['3c'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['3c'].Position = UDim2.new(0.5, 0, -5, 0)
u1['3c'].Name = 'KeyS'
u1['3d'] = Instance.new('UICorner', u1['3c'])
u1['3e'] = Instance.new('UIStroke', u1['3c'])
u1['3e'].Color = Color3.fromRGB(129, 2, 255)
u1['3e'].Thickness = 1.5
u1['3e'].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1['3f'] = Instance.new('ImageButton', u1['3c'])
u1['3f'].BorderSizePixel = 0
u1['3f'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['3f'].Image = 'rbxassetid://15517910778'
u1['3f'].Size = UDim2.new(0, 60, 0, 60)
u1['3f'].Name = 'EvonLogo'
u1['3f'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['3f'].Position = UDim2.new(0.40930211544036865, 0, 0.07822570949792862, 0)
u1['3f'].BackgroundTransparency = 1
u1['40'] = Instance.new('TextButton', u1['3c'])
u1['40'].BorderSizePixel = 0
u1['40'].BackgroundColor3 = Color3.fromRGB(129, 2, 255)
u1['40'].TextSize = 12
u1['40'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['40'].Size = UDim2.new(0, 108, 0, 28)
u1['40'].Name = 'VerifyKey'
u1['40'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['40'].Text = 'Verify Key'
u1['40'].Position = UDim2.new(0.08132530003786087, 0, 0.7649999856948853, 0)
u1['41'] = Instance.new('UICorner', u1['40'])
u1['41'].CornerRadius = UDim.new(0, 4)
u1['42'] = Instance.new('TextButton', u1['3c'])
u1['42'].BorderSizePixel = 0
u1['42'].BackgroundColor3 = Color3.fromRGB(129, 2, 255)
u1['42'].TextSize = 12
u1['42'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['42'].Size = UDim2.new(0, 108, 0, 28)
u1['42'].Name = 'GetKey'
u1['42'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['42'].Text = 'Get Key'
u1['42'].Position = UDim2.new(0.5873494148254395, 0, 0.7649999856948853, 0)
u1['42'].BackgroundTransparency = 1
u1['43'] = Instance.new('UICorner', u1['42'])
u1['43'].CornerRadius = UDim.new(0, 4)
u1['44'] = Instance.new('UIStroke', u1['42'])
u1['44'].Color = Color3.fromRGB(129, 2, 255)
u1['44'].Thickness = 1.5
u1['44'].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1['45'] = Instance.new('TextBox', u1['3c'])
u1['45'].BorderSizePixel = 0
u1['45'].TextSize = 12
u1['45'].TextWrapped = true
u1['45'].TextTruncate = Enum.TextTruncate.AtEnd
u1['45'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u1['45'].TextColor3 = Color3.fromRGB(255, 255, 255)
u1['45'].FontFace = Font.new('rbxasset://fonts/families/Roboto.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u1['45'].BackgroundTransparency = 1
u1['45'].PlaceholderText = 'Input Key Here'
u1['45'].Size = UDim2.new(0, 200, 0, 31)
u1['45'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['45'].Text = ''
u1['45'].Position = UDim2.new(0.19879518449306488, 0, 0.5099999904632568, 0)
u1['46'] = Instance.new('UICorner', u1['45'])
u1['46'].CornerRadius = UDim.new(0, 4)
u1['47'] = Instance.new('UIStroke', u1['45'])
u1['47'].Color = Color3.fromRGB(129, 2, 255)
u1['47'].Thickness = 1.5
u1['47'].ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u1['48'] = Instance.new('Frame', u1['3c'])
u1['48'].BorderSizePixel = 0
u1['48'].BackgroundColor3 = Color3.fromRGB(129, 2, 255)
u1['48'].Size = UDim2.new(0, 50, 0, -2)
u1['48'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u1['48'].Position = UDim2.new(0.4246987998485565, 0, 0.4300000071525574, 0)
u1['48'].Name = 'Separator'
u1['49'] = Instance.new('UICorner', u1['48'])
u1['4a'] = Instance.new('LocalScript', u1['3c'])
u1['4a'].Name = 'PandaAuth'
u1['4b'] = Instance.new('UIAspectRatioConstraint', u1['3c'])
u1['4b'].AspectRatio = 1.659999966621399
u1['4c'] = Instance.new('LocalScript', u1['3c'])
u1['4c'].Name = 'Dragging'

local function v10()
    local __7 = u1['7']
    local u3 = {}

    task.spawn(function()
        local v4 = __7
        local _ = require
        local _Parent = v4.Parent.Parent
        local _ScriptsBTN = _Parent.ScriptsBTN
        local _EditorBTN = _Parent.EditorBTN
        local _Editor = _Parent.Editor
        local _Scripts = _Parent.Scripts

        _EditorBTN.MouseButton1Click:Connect(function()
            if _EditorBTN then
                game:GetService('TweenService'):Create(_EditorBTN.UIStroke, TweenInfo.new(0.5), {
                    Color = Color3.fromRGB(128, 1, 255),
                }):Play()
                game:GetService('TweenService'):Create(_ScriptsBTN.UIStroke, TweenInfo.new(0.5), {
                    Color = Color3.fromRGB(23, 23, 23),
                }):Play()

                _Scripts.Visible = false
                _Editor.Visible = true

                wait(0.2)
                game:GetService('TweenService'):Create(_Scripts, TweenInfo.new(0.4), {
                    Position = UDim2.new(0.023, 0, 0.179, 0),
                }):Play()
                game:GetService('TweenService'):Create(_Editor, TweenInfo.new(0.4), {
                    Position = UDim2.new(0.023, 0, 0.179, 0),
                }):Play()

                _Editor.Visible = true
            end
        end)
    end)
end

task.spawn(v10)

local function v19()
    local _b = u1.b
    local u12 = {}

    task.spawn(function()
        local v13 = _b
        local _ = require
        local _Parent2 = v13.Parent.Parent
        local _ScriptsBTN2 = _Parent2.ScriptsBTN
        local _EditorBTN2 = _Parent2.EditorBTN
        local _Editor2 = _Parent2.Editor
        local _Scripts2 = _Parent2.Scripts

        _ScriptsBTN2.MouseButton1Click:Connect(function()
            if _ScriptsBTN2 then
                game:GetService('TweenService'):Create(_ScriptsBTN2.UIStroke, TweenInfo.new(1), {
                    Color = Color3.fromRGB(128, 1, 255),
                }):Play()
                game:GetService('TweenService'):Create(_EditorBTN2.UIStroke, TweenInfo.new(1), {
                    Color = Color3.fromRGB(23, 23, 23),
                }):Play()

                _Scripts2.Visible = true
                _Editor2.Visible = false
            end
        end)
    end)
end

task.spawn(v19)

local function v42()
    local __1e = u1['1e']

    local function u29(p21, p22, p23)
        local _ScrollingFrame = __1e.Parent.ScrollingFrame
        local v25 = _ScrollingFrame.Folder.Script:Clone()
        local _Execute = v25.Execute
        local _ScriptName = v25.ScriptName
        local _Thumbnail = v25.Thumbnail

        v25.Name = p22
        v25.Parent = _ScrollingFrame
        v25.Visible = true
        _Thumbnail.Image = p21
        _ScriptName.Text = p22

        _Execute.MouseButton1Click:Connect(function()
            loadstring(p23)()
        end)
    end

    local _HttpService = game:GetService('HttpService')

    __1e.Parent.Searcher.FocusLost:Connect(function()
        local _Text = __1e.Parent.Searcher.Text
        local v32, v33, v34 = ipairs(__1e.Parent.ScrollingFrame:GetChildren())

        while true do
            local v35

            v34, v35 = v32(v33, v34)

            if v34 == nil then
                break
            end
            if v35:IsA('Frame') then
                v35:Destroy()
            end
        end

        local v36 = 'https://scriptblox.com/api/script/search?filters=free&q=' .. _Text
        local v37 = _HttpService:JSONDecode((game:HttpGetAsync(v36)))
        local v38, v39, v40 = pairs(v37.result.scripts)

        while true do
            local v41

            v40, v41 = v38(v39, v40)

            if v40 == nil then
                break
            end
            if v41.isUniversal ~= true then
                u29('https://assetgame.roblox.com/Game/Tools/ThumbnailAsset.ashx?aid=' .. v41.game.gameId .. '&fmt=png&wd=420&ht=420', v41.title, v41.script)
            else
                u29('rbxassetid://15117873611', v41.title, v41.script)
            end
        end
    end)
end

task.spawn(v42)

local function v73()
    local __27 = u1['27']
    local u44 = {}

    task.spawn(function()
        local v45 = __27
        local _ = require

        game:GetService('UserInputService')

        local _container = v45.Parent.container
        local _LineNumbers = _container.LineNumbers
        local _WriteCode = _container.WriteCode
        local _DisplayCode = _container.DisplayCode
        local _Clear = v45.Parent.Parent.Parent.Controls.BtnContainer.Clear

        local function u56()
            local v51 = string.split(_WriteCode.Text, '\n')

            _LineNumbers.Text = ''

            local v52, v53, v54 = ipairs(v51)

            while true do
                local v55

                v54, v55 = v52(v53, v54)

                if v54 == nil then
                    break
                end

                _LineNumbers.Text = _LineNumbers.Text .. v54 .. '\n'
            end
        end
        local function u69()
            local _Text2 = _WriteCode.Text

            _DisplayCode.Text = ''

            local v58 = string.gsub(_Text2, '([%a_][%w_]*)%s*%(', '<font color="rgb(90, 189, 247)">%1</font>(')
            local v59 = string.gsub(v58, 'print%s*%(', '<font color="rgb(255, 255, 255)"><b>print</b></font>(')
            local v60, v61, v62 = ipairs({
                'function',
                'if',
                'else',
                'end',
                'local',
                'for',
                'while',
                'do',
                'repeat',
                'until',
                'then',
            })
            local v63 = {
                'and',
                'or',
                'not',
                'true',
                'false',
            }

            while true do
                local v64

                v62, v64 = v60(v61, v62)

                if v62 == nil then
                    break
                end

                v59 = string.gsub(v59, '%f[%a]' .. v64 .. '%f[%A]', '<font color="rgb(248, 109, 124)"><b>' .. v64 .. '</b></font>')
            end

            local v65, v66, v67 = ipairs(v63)

            while true do
                local v68

                v67, v68 = v65(v66, v67)

                if v67 == nil then
                    break
                end

                v59 = string.gsub(v59, '%f[%a]' .. v68 .. '%f[%A]', '<font color="rgb(255, 198, 0)">' .. v68 .. '</font>')
            end

            _DisplayCode.Text = v59
        end

        _WriteCode.InputBegan:Connect(function(p70, p71)
            if p70.KeyCode == Enum.KeyCode.Return and not p71 then
                _WriteCode.Text = _WriteCode.Text .. '\n'

                u56()
                u69()
            end
        end)

        local v72 = _WriteCode

        _WriteCode.GetPropertyChangedSignal(v72, 'Text'):Connect(function()
            u56()
            u69()
        end)
        _Clear.MouseButton1Click:Connect(function()
            _WriteCode.Text = ''
            _DisplayCode.Text = ''
        end)
        u56()
        u69()
    end)
end

task.spawn(v73)

local function v89()
    local __29 = u1['29']
    local u75 = {}

    task.spawn(function()
        local v76 = __29
        local _ = require
        local _Parent3 = v76.Parent
        local u78 = nil
        local u79 = nil

        local function u81(p80)
            u78 = p80.Position
            u79 = _Parent3.Position
        end
        local function u84(p82)
            if u78 and u79 then
                local v83 = p82.Position - u78

                _Parent3.Position = UDim2.new(u79.X.Scale, u79.X.Offset + v83.X, u79.Y.Scale, u79.Y.Offset + v83.Y)
            end
        end
        local function u85()
            u78 = nil
            u79 = nil
        end

        _Parent3.InputBegan:Connect(function(p86)
            if p86.UserInputType == Enum.UserInputType.Touch then
                u81(p86)
            end
        end)
        _Parent3.InputChanged:Connect(function(p87)
            if p87.UserInputType == Enum.UserInputType.Touch then
                u84(p87)
            end
        end)
        _Parent3.InputEnded:Connect(function(p88)
            if p88.UserInputType == Enum.UserInputType.Touch then
                u85()
            end
        end)
    end)
end

task.spawn(v89)

local function v94()
    local __2e = u1['2e']
    local u91 = {}

    task.spawn(function()
        local v92 = __2e
        local _ = require
        local _WriteCode2 = v92.Parent.Parent.Parent.Parent.Background.Editor.container.WriteCode

        v92.Parent.MouseButton1Click:Connect(function()
            loadstring(_WriteCode2.Text)()
        end)
    end)
end

task.spawn(v94)

local function v99()
    local __32 = u1['32']
    local u96 = {}

    task.spawn(function()
        local v97 = __32
        local _ = require
        local _Background = v97.Parent.Parent.Parent.Parent.Background

        v97.Parent.MouseButton1Click:Connect(function()
            if _Background.Position.Y.Scale ~= 0.5 then
                game:GetService('TweenService'):Create(_Background, TweenInfo.new(0.5), {
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                }):Play()
            else
                game:GetService('TweenService'):Create(_Background, TweenInfo.new(0.5), {
                    Position = UDim2.new(0.5, 0, 5, 0),
                }):Play()
            end
        end)
    end)
end

task.spawn(v99)

local function v119()
    local __3a = u1['3a']
    local u101 = {}

    task.spawn(function()
        local v102 = __3a
        local _ = require
        local _Parent4 = v102.Parent.Parent
        local _EvonLogo = _Parent4.EvonLogo
        local _Scale = _Parent4.Size.Y.Scale
        local _Offset = _Parent4.Size.Y.Offset
        local u107 = UDim2.new(0, 44, _Scale, _Offset)
        local u108 = UDim2.new(0, 148, _Scale, _Offset)
        local u109 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

        local function u115(p110)
            local v111 = next
            local v112, v113 = _Parent4:GetChildren()

            while true do
                local v114

                v113, v114 = v111(v112, v113)

                if v113 == nil then
                    break
                end
                if v114:IsA('Frame') or v114:IsA('TextButton') then
                    v114.Visible = p110
                end
            end
        end
        local function v118()
            if _Parent4.Size ~= u108 then
                local v116 = {Size = u108}

                game:GetService('TweenService'):Create(_Parent4, u109, v116):Play()
                task.wait(0.5)
                u115(true)
            else
                local v117 = {Size = u107}

                game:GetService('TweenService'):Create(_Parent4, u109, v117):Play()
                u115(false)
            end
        end

        _EvonLogo.MouseButton1Click:Connect(v118)
    end)
end

task.spawn(v119)

local function v135()
    local __3b = u1['3b']
    local u121 = {}

    task.spawn(function()
        local v122 = __3b
        local _ = require
        local _Parent5 = v122.Parent
        local u124 = nil
        local u125 = nil

        local function u127(p126)
            u124 = p126.Position
            u125 = _Parent5.Position
        end
        local function u130(p128)
            if u124 and u125 then
                local v129 = p128.Position - u124

                _Parent5.Position = UDim2.new(u125.X.Scale, u125.X.Offset + v129.X, u125.Y.Scale, u125.Y.Offset + v129.Y)
            end
        end
        local function u131()
            u124 = nil
            u125 = nil
        end

        _Parent5.InputBegan:Connect(function(p132)
            if p132.UserInputType == Enum.UserInputType.Touch then
                u127(p132)
            end
        end)
        _Parent5.InputChanged:Connect(function(p133)
            if p133.UserInputType == Enum.UserInputType.Touch then
                u130(p133)
            end
        end)
        _Parent5.InputEnded:Connect(function(p134)
            if p134.UserInputType == Enum.UserInputType.Touch then
                u131()
            end
        end)
    end)
end

task.spawn(v135)

local function v149()
    local __4a = u1['4a']
    local u137 = {}

    game:GetService('TweenService'):Create(__4a.Parent.Parent.Controls, TweenInfo.new(1), {
        Position = UDim2.new(0.5, 0, 0, 0),
    }):Play()
    __4a.Parent:Destroy()
    task.spawn(function()
        local function u139(p138)
            game.StarterGui:SetCore('SendNotification', {
                Title = 'Evon Android',
                Text = p138,
                Icon = 'rbxassetid://15509574978',
                Duration = 5,
            })
        end
        local function u142()
            print('Custom Features successfully loaded...')

            getgenv().EvonHTTPConnect = function(p140)
                loadstring(game:HttpGet('https://pandadevelopment.net/servicelib?service=evon&core=roblox&param=v2'))():SetHTTPProtocol(p140)
            end
            getgenv().EvonWebsocket = function(p141)
                loadstring(game:HttpGet('https://pandadevelopment.net/servicelib?service=evon&core=roblox&param=v2'))():SetWebsocket(p141)
            end
        end

        local u143 = __4a
        local _ = require
        local u144 = loadstring(game:HttpGet('https://pandadevelopment.net/servicelib?service=evon&core=roblox&param=v2'))()
        local _GetKey = u143.Parent.GetKey
        local _VerifyKey = u143.Parent.VerifyKey
        local _TextBox = u143.Parent.TextBox
        local _ = u143.Parent.Parent.Controls

        if isfile('pandaAuthKey.txt') then
            u139('Autosave Key detected...')

            if u144:ValidateKey('evon', (readfile('pandaAuthKey.txt'))) then
                u139('Successfully Validated')
                u142()
                game:GetService('TweenService'):Create(u143.Parent.Parent.Controls, TweenInfo.new(1), {
                    Position = UDim2.new(0.5, 0, 0, 0),
                }):Play()
                u143.Parent:Destroy()
            else
                delfile('pandaAuthKey.txt')
            end
        end

        _VerifyKey.MouseButton1Click:Connect(function()
            if u144:ValidateKey('evon', _TextBox.Text) then
                u139('Successfully Validated')
                writefile('pandaAuthKey.txt', _TextBox.Text)
                u142()
                game:GetService('TweenService'):Create(u143.Parent.Parent.Controls, TweenInfo.new(1), {
                    Position = UDim2.new(0.5, 0, 0, 0),
                }):Play()
                u143.Parent:Destroy()
            else
                u139('The Key is Invalid, Please Try Again')
            end
        end)
        _GetKey.MouseButton1Click:Connect(function()
            local v148 = u144

            setclipboard(v148:GetLink('evon'))

            _TextBox.PlaceholderText = 'Link Copied to Clipboard'

            u139('Link Copied to Clipboard')
        end)
    end)
end

task.spawn(v149)

local function v165()
    local __4c = u1['4c']
    local u151 = {}

    task.spawn(function()
        local v152 = __4c
        local _ = require
        local _Parent6 = v152.Parent
        local u154 = nil
        local u155 = nil

        local function u157(p156)
            u154 = p156.Position
            u155 = _Parent6.Position
        end
        local function u160(p158)
            if u154 and u155 then
                local v159 = p158.Position - u154

                _Parent6.Position = UDim2.new(u155.X.Scale, u155.X.Offset + v159.X, u155.Y.Scale, u155.Y.Offset + v159.Y)
            end
        end
        local function u161()
            u154 = nil
            u155 = nil
        end

        _Parent6.InputBegan:Connect(function(p162)
            if p162.UserInputType == Enum.UserInputType.Touch then
                u157(p162)
            end
        end)
        _Parent6.InputChanged:Connect(function(p163)
            if p163.UserInputType == Enum.UserInputType.Touch then
                u160(p163)
            end
        end)
        _Parent6.InputEnded:Connect(function(p164)
            if p164.UserInputType == Enum.UserInputType.Touch then
                u161()
            end
        end)
    end)
end

task.spawn(v165)

return u1['1'], require
