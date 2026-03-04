
local _Builder = plugin:CreateToolbar('Kron Hub'):CreateButton('Builder', 'Toggle the build tool', 'rbxassetid://99550526377485')
local _Selection = game:GetService('Selection')
local u3 = plugin:GetMouse()
local u4 = false
local u5 = Color3.fromRGB(204, 142, 105)
local _Wood = Enum.Material.Wood

local function u12(p7)
    local v8, v9, v10 = ipairs(p7:GetDescendants())

    while true do
        local v11

        v10, v11 = v8(v9, v10)

        if v10 == nil then
            break
        end
        if v11:IsA('BasePart') then
            v11.Color = u5
            v11.Material = _Wood
        end
    end
end

local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _UICorner = Instance.new('UICorner')
local _Frame2 = Instance.new('Frame')
local _ImageLabel = Instance.new('ImageLabel')
local _ImageLabel2 = Instance.new('ImageLabel')
local _ImageLabel3 = Instance.new('ImageLabel')
local _Frame3 = Instance.new('Frame')
local _UICorner2 = Instance.new('UICorner')
local _UIGradient = Instance.new('UIGradient')
local _Frame4 = Instance.new('Frame')
local _ImageLabel4 = Instance.new('ImageLabel')
local _ScrollingFrame = Instance.new('ScrollingFrame')
local _UIListLayout = Instance.new('UIListLayout')
local _Frame5 = Instance.new('Frame')
local _UICorner3 = Instance.new('UICorner')
local _ImageLabel5 = Instance.new('ImageLabel')
local _Frame6 = Instance.new('Frame')
local _UICorner4 = Instance.new('UICorner')
local _TextButton = Instance.new('TextButton')
local _TextButton2 = Instance.new('TextButton')
local _Frame7 = Instance.new('Frame')
local _UICorner5 = Instance.new('UICorner')
local _ScrollingFrame2 = Instance.new('ScrollingFrame')
local _UIPadding = Instance.new('UIPadding')
local _UIListLayout2 = Instance.new('UIListLayout')
local _Frame8 = Instance.new('Frame')
local _TextLabel = Instance.new('TextLabel')
local _UICorner6 = Instance.new('UICorner')
local _Frame9 = Instance.new('Frame')
local _UICorner7 = Instance.new('UICorner')
local _TextLabel2 = Instance.new('TextLabel')
local _UICorner8 = Instance.new('UICorner')
local _TextButton3 = Instance.new('TextButton')
local _UICorner9 = Instance.new('UICorner')
local _UIStroke = Instance.new('UIStroke')
local _Frame10 = Instance.new('Frame')
local _TextLabel3 = Instance.new('TextLabel')
local _UICorner10 = Instance.new('UICorner')
local _Frame11 = Instance.new('Frame')
local _UICorner11 = Instance.new('UICorner')
local _ImageButton = Instance.new('ImageButton')
local _TextLabel4 = Instance.new('TextLabel')
local _UICorner12 = Instance.new('UICorner')
local _UICorner13 = Instance.new('UICorner')
local _ImageButton2 = Instance.new('ImageButton')
local _TextLabel5 = Instance.new('TextLabel')
local _UICorner14 = Instance.new('UICorner')
local _UICorner15 = Instance.new('UICorner')
local _ImageButton3 = Instance.new('ImageButton')
local _TextLabel6 = Instance.new('TextLabel')
local _UICorner16 = Instance.new('UICorner')
local _UICorner17 = Instance.new('UICorner')
local _ImageButton4 = Instance.new('ImageButton')
local _TextLabel7 = Instance.new('TextLabel')
local _UICorner18 = Instance.new('UICorner')
local _UICorner19 = Instance.new('UICorner')
local _ImageButton5 = Instance.new('ImageButton')
local _TextLabel8 = Instance.new('TextLabel')
local _UICorner20 = Instance.new('UICorner')
local _UICorner21 = Instance.new('UICorner')
local _ImageButton6 = Instance.new('ImageButton')
local _TextLabel9 = Instance.new('TextLabel')
local _UICorner22 = Instance.new('UICorner')
local _UICorner23 = Instance.new('UICorner')
local _ImageButton7 = Instance.new('ImageButton')
local _TextLabel10 = Instance.new('TextLabel')
local _UICorner24 = Instance.new('UICorner')
local _UICorner25 = Instance.new('UICorner')
local _ImageButton8 = Instance.new('ImageButton')
local _TextLabel11 = Instance.new('TextLabel')
local _UICorner26 = Instance.new('UICorner')
local _UICorner27 = Instance.new('UICorner')
local _ImageButton9 = Instance.new('ImageButton')
local _TextLabel12 = Instance.new('TextLabel')
local _UICorner28 = Instance.new('UICorner')
local _UICorner29 = Instance.new('UICorner')
local _ImageButton10 = Instance.new('ImageButton')
local _TextLabel13 = Instance.new('TextLabel')
local _UICorner30 = Instance.new('UICorner')
local _UICorner31 = Instance.new('UICorner')
local _ImageButton11 = Instance.new('ImageButton')
local _TextLabel14 = Instance.new('TextLabel')
local _UICorner32 = Instance.new('UICorner')
local _UICorner33 = Instance.new('UICorner')
local _ImageButton12 = Instance.new('ImageButton')
local _TextLabel15 = Instance.new('TextLabel')
local _UICorner34 = Instance.new('UICorner')
local _UICorner35 = Instance.new('UICorner')
local _ImageButton13 = Instance.new('ImageButton')
local _TextLabel16 = Instance.new('TextLabel')
local _UICorner36 = Instance.new('UICorner')
local _UICorner37 = Instance.new('UICorner')
local _ImageButton14 = Instance.new('ImageButton')
local _TextLabel17 = Instance.new('TextLabel')
local _UICorner38 = Instance.new('UICorner')
local _UICorner39 = Instance.new('UICorner')
local _ImageButton15 = Instance.new('ImageButton')
local _TextLabel18 = Instance.new('TextLabel')
local _UICorner40 = Instance.new('UICorner')
local _UICorner41 = Instance.new('UICorner')
local _ImageButton16 = Instance.new('ImageButton')
local _TextLabel19 = Instance.new('TextLabel')
local _UICorner42 = Instance.new('UICorner')
local _UICorner43 = Instance.new('UICorner')
local _ImageButton17 = Instance.new('ImageButton')
local _TextLabel20 = Instance.new('TextLabel')
local _UICorner44 = Instance.new('UICorner')
local _UICorner45 = Instance.new('UICorner')
local _ImageButton18 = Instance.new('ImageButton')
local _TextLabel21 = Instance.new('TextLabel')
local _UICorner46 = Instance.new('UICorner')
local _UICorner47 = Instance.new('UICorner')
local _Frame12 = Instance.new('Frame')
local _UICorner48 = Instance.new('UICorner')
local _Frame13 = Instance.new('Frame')
local _UICorner49 = Instance.new('UICorner')
local _TextLabel22 = Instance.new('TextLabel')
local _UICorner50 = Instance.new('UICorner')
local _TextButton4 = Instance.new('TextButton')
local _Frame14 = Instance.new('Frame')
local _Frame15 = Instance.new('Frame')
local _UICorner51 = Instance.new('UICorner')
local _TextLabel23 = Instance.new('TextLabel')

_ScreenGui.Name = 'NewGui'
_ScreenGui.Parent = game:GetService('CoreGui')
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui.Enabled = false
_Frame.Parent = _ScreenGui
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.BackgroundColor3 = Color3.fromRGB(39, 39, 47)
_Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame.BorderSizePixel = 0
_Frame.Position = UDim2.new(0.842227817, 0, 0.498757243, 0)
_Frame.Size = UDim2.new(0, 467, 0, 361)
_UICorner.CornerRadius = UDim.new(0, 5)
_UICorner.Name = 'MainC'
_UICorner.Parent = _Frame
_Frame2.Name = 'shadowHolder'
_Frame2.Parent = _Frame
_Frame2.BackgroundTransparency = 1
_Frame2.Position = UDim2.new(-0.0115676653, 0, -0.0183483344, 0)
_Frame2.Size = UDim2.new(1.02817142, 0, 1.03500009, 0)
_Frame2.ZIndex = 0
_ImageLabel.Name = 'umbraShadow'
_ImageLabel.Parent = _Frame2
_ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 2)
_ImageLabel.Size = UDim2.new(1, 4, 1, 4)
_ImageLabel.ZIndex = 0
_ImageLabel.Image = 'rbxassetid://1316045217'
_ImageLabel.ImageColor3 = Color3.fromRGB(35, 35, 35)
_ImageLabel.ImageTransparency = 0.86
_ImageLabel.ScaleType = Enum.ScaleType.Slice
_ImageLabel.SliceCenter = Rect.new(10, 10, 118, 118)
_ImageLabel2.Name = 'penumbraShadow'
_ImageLabel2.Parent = _Frame2
_ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageLabel2.BackgroundTransparency = 1
_ImageLabel2.Position = UDim2.new(0.5, 0, 0.5, 2)
_ImageLabel2.Size = UDim2.new(1, 4, 1, 4)
_ImageLabel2.ZIndex = 0
_ImageLabel2.Image = 'rbxassetid://1316045217'
_ImageLabel2.ImageColor3 = Color3.fromRGB(35, 35, 35)
_ImageLabel2.ImageTransparency = 0.88
_ImageLabel2.ScaleType = Enum.ScaleType.Slice
_ImageLabel2.SliceCenter = Rect.new(10, 10, 118, 118)
_ImageLabel3.Name = 'ambientShadow'
_ImageLabel3.Parent = _Frame2
_ImageLabel3.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageLabel3.BackgroundTransparency = 1
_ImageLabel3.Position = UDim2.new(0.5, 0, 0.5, 2)
_ImageLabel3.Size = UDim2.new(1, 4, 1, 4)
_ImageLabel3.ZIndex = 0
_ImageLabel3.Image = 'rbxassetid://1316045217'
_ImageLabel3.ImageColor3 = Color3.fromRGB(35, 35, 35)
_ImageLabel3.ImageTransparency = 0.88
_ImageLabel3.ScaleType = Enum.ScaleType.Slice
_ImageLabel3.SliceCenter = Rect.new(10, 10, 118, 118)
_Frame3.Name = 'MainHolder'
_Frame3.Parent = _Frame
_Frame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame3.BorderSizePixel = 0
_Frame3.Position = UDim2.new(0, 0, 8.45362251e-8, 0)
_Frame3.Size = UDim2.new(0, 467, 0, 361)
_UICorner2.CornerRadius = UDim.new(0, 5)
_UICorner2.Name = 'MainC'
_UICorner2.Parent = _Frame3
_UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(39, 39, 47)),
    ColorSequenceKeypoint.new(0.54, Color3.fromRGB(43, 43, 53)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(32, 32, 39)),
})
_UIGradient.Rotation = 90
_UIGradient.Parent = _Frame3
_Frame4.Name = 'LeftBar'
_Frame4.Parent = _Frame3
_Frame4.BackgroundColor3 = Color3.fromRGB(33, 33, 40)
_Frame4.BackgroundTransparency = 0.5
_Frame4.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame4.BorderSizePixel = 0
_Frame4.Size = UDim2.new(0, 55, 0, 361)
_ImageLabel4.Name = 'Icon'
_ImageLabel4.Parent = _Frame4
_ImageLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageLabel4.BackgroundTransparency = 1
_ImageLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageLabel4.BorderSizePixel = 0
_ImageLabel4.Position = UDim2.new(-0.100000001, 0, 0.0130000003, 0)
_ImageLabel4.Size = UDim2.new(0, 69, 0, 39)
_ImageLabel4.Image = 'http://www.roblox.com/asset/?id=99550526377485'
_ScrollingFrame.Name = 'ButtonsHolder'
_ScrollingFrame.Parent = _Frame4
_ScrollingFrame.Active = true
_ScrollingFrame.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_ScrollingFrame.BackgroundTransparency = 1
_ScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ScrollingFrame.BorderSizePixel = 0
_ScrollingFrame.Position = UDim2.new(0, 0, 0.138999954, 0)
_ScrollingFrame.Size = UDim2.new(0, 54, 0, 310)
_ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
_ScrollingFrame.ScrollBarThickness = 0
_UIListLayout.Parent = _ScrollingFrame
_UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
_UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
_UIListLayout.Padding = UDim.new(0, 5)
_Frame5.Name = 'TabList'
_Frame5.Parent = _ScrollingFrame
_Frame5.BackgroundColor3 = Color3.fromRGB(33, 33, 40)
_Frame5.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame5.BorderSizePixel = 0
_Frame5.Position = UDim2.new(-0.408976197, 0, 1.20365703, 0)
_Frame5.Size = UDim2.new(0, 36, 0, 34)
_UICorner3.CornerRadius = UDim.new(0, 4)
_UICorner3.Parent = _Frame5
_ImageLabel5.Name = 'Icon'
_ImageLabel5.Parent = _Frame5
_ImageLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageLabel5.BackgroundTransparency = 1
_ImageLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageLabel5.BorderSizePixel = 0
_ImageLabel5.Position = UDim2.new(0.0694664866, 0, 0.0730842128, 0)
_ImageLabel5.Size = UDim2.new(0, 30, 0, 28)
_ImageLabel5.Image = 'rbxassetid://6035145364'
_ImageLabel5.ImageColor3 = Color3.fromRGB(87, 123, 255)
_Frame6.Name = 'On'
_Frame6.Parent = _Frame5
_Frame6.BackgroundColor3 = Color3.fromRGB(87, 123, 255)
_Frame6.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame6.BorderSizePixel = 0
_Frame6.Position = UDim2.new(1.12511194, 0, 0.190731272, 0)
_Frame6.Size = UDim2.new(0, 4, 0, 21)
_UICorner4.Parent = _Frame6
_TextButton.Name = 'Tb'
_TextButton.Parent = _Frame5
_TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.BackgroundTransparency = 1
_TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.BorderSizePixel = 0
_TextButton.Position = UDim2.new(-0.25, 0, 0, 0)
_TextButton.Size = UDim2.new(0, 55, 0, 34)
_TextButton.Font = Enum.Font.SourceSans
_TextButton.Text = ''
_TextButton.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.TextSize = 14
_TextButton2.Name = 'BackToMain'
_TextButton2.Parent = _Frame4
_TextButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.BackgroundTransparency = 1
_TextButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.BorderSizePixel = 0
_TextButton2.Size = UDim2.new(0, 55, 0, 41)
_TextButton2.Font = Enum.Font.SourceSans
_TextButton2.Text = ''
_TextButton2.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.TextSize = 14
_Frame7.Name = 'BackGround'
_Frame7.Parent = _Frame3
_Frame7.BackgroundColor3 = Color3.fromRGB(33, 33, 40)
_Frame7.BackgroundTransparency = 0.5
_Frame7.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame7.BorderSizePixel = 0
_Frame7.Position = UDim2.new(0.135974303, 0, 0.11503318, 0)
_Frame7.Size = UDim2.new(0, 392, 0, 312)
_UICorner5.CornerRadius = UDim.new(0, 2)
_UICorner5.Parent = _Frame7
_ScrollingFrame2.Name = 'TabHolder'
_ScrollingFrame2.Parent = _Frame7
_ScrollingFrame2.Active = true
_ScrollingFrame2.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_ScrollingFrame2.BackgroundTransparency = 1
_ScrollingFrame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ScrollingFrame2.BorderSizePixel = 0
_ScrollingFrame2.Position = UDim2.new(0, 0, 0.00694235787, 0)
_ScrollingFrame2.Size = UDim2.new(0, 392, 0, 309)
_ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 1.5, 0)
_ScrollingFrame2.ScrollBarThickness = 3
_UIPadding.Parent = _ScrollingFrame2
_UIPadding.PaddingTop = UDim.new(0, 5)
_UIListLayout2.Parent = _ScrollingFrame2
_UIListLayout2.HorizontalAlignment = Enum.HorizontalAlignment.Center
_UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
_UIListLayout2.Padding = UDim.new(0, 5)
_Frame8.Name = 'Section'
_Frame8.Parent = _ScrollingFrame2
_Frame8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_Frame8.BackgroundTransparency = 1
_Frame8.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame8.BorderSizePixel = 0
_Frame8.Position = UDim2.new(0.0191326533, 0, 0, 0)
_Frame8.Size = UDim2.new(0, 377, 0, 28)
_TextLabel.Name = 'Text'
_TextLabel.Parent = _Frame8
_TextLabel.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextLabel.BackgroundTransparency = 1
_TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.BorderSizePixel = 0
_TextLabel.Position = UDim2.new(0.0053050397, 0, 0.0976191908, 0)
_TextLabel.Size = UDim2.new(0, 375, 0, 22)
_TextLabel.Font = Enum.Font.SourceSansBold
_TextLabel.Text = 'Build Plugin'
_TextLabel.TextColor3 = Color3.fromRGB(241, 241, 241)
_TextLabel.TextSize = 15
_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
_UICorner6.CornerRadius = UDim.new(0, 2)
_UICorner6.Parent = _TextLabel
_Frame9.Name = 'ExportBack'
_Frame9.Parent = _ScrollingFrame2
_Frame9.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_Frame9.BackgroundTransparency = 0.5
_Frame9.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame9.BorderSizePixel = 0
_Frame9.Position = UDim2.new(0.0191326533, 0, 0.3125, 0)
_Frame9.Size = UDim2.new(0, 377, 0, 37)
_UICorner7.CornerRadius = UDim.new(0, 2)
_UICorner7.Parent = _Frame9
_TextLabel2.Name = 'Text'
_TextLabel2.Parent = _Frame9
_TextLabel2.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel2.BorderSizePixel = 0
_TextLabel2.Position = UDim2.new(0.0238726791, 0, 0.187387004, 0)
_TextLabel2.Size = UDim2.new(0, 368, 0, 22)
_TextLabel2.Font = Enum.Font.SourceSansBold
_TextLabel2.Text = 'Export Base'
_TextLabel2.TextColor3 = Color3.fromRGB(230, 230, 230)
_TextLabel2.TextSize = 14
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
_UICorner8.CornerRadius = UDim.new(0, 2)
_UICorner8.Parent = _TextLabel2
_TextButton3.Name = 'ExportBT'
_TextButton3.Parent = _Frame9
_TextButton3.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextButton3.BackgroundTransparency = 0.2
_TextButton3.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton3.BorderSizePixel = 0
_TextButton3.Position = UDim2.new(0.815915048, 0, 0.189026698, 0)
_TextButton3.Size = UDim2.new(0, 64, 0, 22)
_TextButton3.Font = Enum.Font.SourceSansBold
_TextButton3.Text = 'Process'
_TextButton3.TextColor3 = Color3.fromRGB(220, 220, 220)
_TextButton3.TextSize = 14
_UICorner9.CornerRadius = UDim.new(0, 4)
_UICorner9.Parent = _TextButton3
_UIStroke.Parent = _TextButton3
_UIStroke.Color = Color3.fromRGB(27, 27, 33)
_UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_Frame10.Name = 'Section'
_Frame10.Parent = _ScrollingFrame2
_Frame10.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_Frame10.BackgroundTransparency = 1
_Frame10.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame10.BorderSizePixel = 0
_Frame10.Position = UDim2.new(0.0191326533, 0, 0, 0)
_Frame10.Size = UDim2.new(0, 377, 0, 28)
_TextLabel3.Name = 'Text'
_TextLabel3.Parent = _Frame10
_TextLabel3.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel3.BorderSizePixel = 0
_TextLabel3.Position = UDim2.new(0.0053050397, 0, 0.0976191908, 0)
_TextLabel3.Size = UDim2.new(0, 375, 0, 22)
_TextLabel3.Font = Enum.Font.SourceSansBold
_TextLabel3.Text = 'Fill Color'
_TextLabel3.TextColor3 = Color3.fromRGB(241, 241, 241)
_TextLabel3.TextSize = 15
_TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
_UICorner10.CornerRadius = UDim.new(0, 2)
_UICorner10.Parent = _TextLabel3
_Frame11.Name = 'Picker'
_Frame11.Parent = _ScrollingFrame2
_Frame11.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_Frame11.BackgroundTransparency = 0.5
_Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame11.BorderSizePixel = 0
_Frame11.Position = UDim2.new(0.0191326533, 0, 0.1875, 0)
_Frame11.Size = UDim2.new(0, 377, 0, 315)
_UICorner11.CornerRadius = UDim.new(0, 2)
_UICorner11.Parent = _Frame11
_ImageButton.Name = 'GenericBT'
_ImageButton.Parent = _Frame11
_ImageButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageButton.BackgroundTransparency = 1
_ImageButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton.BorderSizePixel = 0
_ImageButton.Position = UDim2.new(0.0132625997, 0, 0.0504587144, 0)
_ImageButton.Size = UDim2.new(0, 67, 0, 65)
_ImageButton.Image = 'http://www.roblox.com/asset/?id=116805966283866'

_ImageButton.MouseButton1Click:Connect(function()
    u5 = Color3.fromRGB(204, 142, 105)
    _Wood = Enum.Material.Wood
end)

_TextLabel4.Name = 'Text'
_TextLabel4.Parent = _ImageButton
_TextLabel4.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel4.BorderSizePixel = 0
_TextLabel4.Position = UDim2.new(0.0245060716, 0, 0.316929758, 0)
_TextLabel4.Size = UDim2.new(0, 65, 0, 22)
_TextLabel4.Font = Enum.Font.SourceSansBold
_TextLabel4.Text = 'Generic'
_TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel4.TextSize = 15
_TextLabel4.TextStrokeTransparency = 0.52
_TextLabel4.TextWrapped = true
_UICorner12.CornerRadius = UDim.new(0, 2)
_UICorner12.Parent = _TextLabel4
_UICorner13.Parent = _ImageButton
_ImageButton2.Name = 'OakBT'
_ImageButton2.Parent = _Frame11
_ImageButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageButton2.BackgroundTransparency = 1
_ImageButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton2.BorderSizePixel = 0
_ImageButton2.Position = UDim2.new(0.213262662, 0, 0.0504128002, 0)
_ImageButton2.Size = UDim2.new(0, 67, 0, 65)
_ImageButton2.Image = 'http://www.roblox.com/asset/?id=82688710976257'

_ImageButton2.MouseButton1Click:Connect(function()
    u5 = Color3.fromRGB(234, 184, 146)
    _Wood = Enum.Material.Wood
end)

_TextLabel5.Name = 'Text'
_TextLabel5.Parent = _ImageButton2
_TextLabel5.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextLabel5.BackgroundTransparency = 1
_TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel5.BorderSizePixel = 0
_TextLabel5.Position = UDim2.new(0.0245060716, 0, 0.316929758, 0)
_TextLabel5.Size = UDim2.new(0, 65, 0, 22)
_TextLabel5.Font = Enum.Font.SourceSansBold
_TextLabel5.Text = 'Oak'
_TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel5.TextSize = 15
_TextLabel5.TextStrokeTransparency = 0.52
_TextLabel5.TextWrapped = true
_UICorner14.CornerRadius = UDim.new(0, 2)
_UICorner14.Parent = _TextLabel5
_UICorner15.Parent = _ImageButton2
_ImageButton3.Name = 'FirBT'
_ImageButton3.Parent = _Frame11
_ImageButton3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageButton3.BackgroundTransparency = 1
_ImageButton3.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton3.BorderSizePixel = 0
_ImageButton3.Position = UDim2.new(0.615262568, 0, 0.0504128002, 0)
_ImageButton3.Size = UDim2.new(0, 67, 0, 65)
_ImageButton3.Image = 'http://www.roblox.com/asset/?id=134508596741531'

_ImageButton3.MouseButton1Click:Connect(function()
    u5 = Color3.fromRGB(215, 197, 154)
    _Wood = Enum.Material.Wood
end)

_TextLabel6.Name = 'Text'
_TextLabel6.Parent = _ImageButton3
_TextLabel6.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextLabel6.BackgroundTransparency = 1
_TextLabel6.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel6.BorderSizePixel = 0
_TextLabel6.Position = UDim2.new(0.0245060716, 0, 0.316929758, 0)
_TextLabel6.Size = UDim2.new(0, 65, 0, 22)
_TextLabel6.Font = Enum.Font.SourceSansBold
_TextLabel6.Text = 'Fir'
_TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel6.TextSize = 15
_TextLabel6.TextStrokeTransparency = 0.52
_TextLabel6.TextWrapped = true
_UICorner16.CornerRadius = UDim.new(0, 2)
_UICorner16.Parent = _TextLabel6
_UICorner17.Parent = _ImageButton3
_ImageButton4.Name = 'CherryBT'
_ImageButton4.Parent = _Frame11
_ImageButton4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageButton4.BackgroundTransparency = 1
_ImageButton4.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton4.BorderSizePixel = 0
_ImageButton4.Position = UDim2.new(0.413262576, 0, 0.0504128002, 0)
_ImageButton4.Size = UDim2.new(0, 67, 0, 65)
_ImageButton4.Image = 'http://www.roblox.com/asset/?id=83776238906008'

_ImageButton4.MouseButton1Click:Connect(function()
    u5 = Color3.fromRGB(163, 75, 75)
    _Wood = Enum.Material.Wood
end)

_TextLabel7.Name = 'Text'
_TextLabel7.Parent = _ImageButton4
_TextLabel7.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextLabel7.BackgroundTransparency = 1
_TextLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel7.BorderSizePixel = 0
_TextLabel7.Position = UDim2.new(0.0245060716, 0, 0.316929758, 0)
_TextLabel7.Size = UDim2.new(0, 65, 0, 22)
_TextLabel7.Font = Enum.Font.SourceSansBold
_TextLabel7.Text = 'Cherry'
_TextLabel7.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel7.TextSize = 15
_TextLabel7.TextStrokeTransparency = 0.52
_TextLabel7.TextWrapped = true
_UICorner18.CornerRadius = UDim.new(0, 2)
_UICorner18.Parent = _TextLabel7
_UICorner19.Parent = _ImageButton4
_ImageButton5.Name = 'BirchBT'
_ImageButton5.Parent = _Frame11
_ImageButton5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageButton5.BackgroundTransparency = 1
_ImageButton5.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton5.BorderSizePixel = 0
_ImageButton5.Position = UDim2.new(0.813262701, 0, 0.0504128002, 0)
_ImageButton5.Size = UDim2.new(0, 67, 0, 65)
_ImageButton5.Image = 'http://www.roblox.com/asset/?id=71173406782938'

_ImageButton5.MouseButton1Click:Connect(function()
    u5 = Color3.fromRGB(205, 205, 205)
    _Wood = Enum.Material.Wood
end)

_TextLabel8.Name = 'Text'
_TextLabel8.Parent = _ImageButton5
_TextLabel8.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextLabel8.BackgroundTransparency = 1
_TextLabel8.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel8.BorderSizePixel = 0
_TextLabel8.Position = UDim2.new(0.0245060716, 0, 0.316929758, 0)
_TextLabel8.Size = UDim2.new(0, 65, 0, 22)
_TextLabel8.Font = Enum.Font.SourceSansBold
_TextLabel8.Text = 'Birch'
_TextLabel8.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel8.TextSize = 15
_TextLabel8.TextStrokeTransparency = 0.52
_TextLabel8.TextWrapped = true
_UICorner20.CornerRadius = UDim.new(0, 2)
_UICorner20.Parent = _TextLabel8
_UICorner21.Parent = _ImageButton5
_ImageButton6.Name = 'KoaBT'
_ImageButton6.Parent = _Frame11
_ImageButton6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageButton6.BackgroundTransparency = 1
_ImageButton6.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton6.BorderSizePixel = 0
_ImageButton6.Position = UDim2.new(0.210610151, 0, 0.283687919, 0)
_ImageButton6.Size = UDim2.new(0, 67, 0, 65)
_ImageButton6.Image = 'http://www.roblox.com/asset/?id=125469157018857'

_ImageButton6.MouseButton1Click:Connect(function()
    u5 = Color3.fromRGB(143, 76, 42)
    _Wood = Enum.Material.Wood
end)

_TextLabel9.Name = 'Text'
_TextLabel9.Parent = _ImageButton6
_TextLabel9.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextLabel9.BackgroundTransparency = 1
_TextLabel9.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel9.BorderSizePixel = 0
_TextLabel9.Position = UDim2.new(0.0245060716, 0, 0.316929758, 0)
_TextLabel9.Size = UDim2.new(0, 65, 0, 22)
_TextLabel9.Font = Enum.Font.SourceSansBold
_TextLabel9.Text = 'Koa'
_TextLabel9.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel9.TextSize = 15
_TextLabel9.TextStrokeTransparency = 0.52
_TextLabel9.TextWrapped = true
_UICorner22.CornerRadius = UDim.new(0, 2)
_UICorner22.Parent = _TextLabel9
_UICorner23.Parent = _ImageButton6
_ImageButton7.Name = 'GreenBT'
_ImageButton7.Parent = _Frame11
_ImageButton7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageButton7.BackgroundTransparency = 1
_ImageButton7.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton7.BorderSizePixel = 0
_ImageButton7.Position = UDim2.new(0.612610042, 0, 0.283687919, 0)
_ImageButton7.Size = UDim2.new(0, 67, 0, 65)
_ImageButton7.Image = 'http://www.roblox.com/asset/?id=135431667289690'

_ImageButton7.MouseButton1Click:Connect(function()
    u5 = Color3.fromRGB(52, 142, 64)
    _Wood = Enum.Material.Wood
end)

_TextLabel10.Name = 'Text'
_TextLabel10.Parent = _ImageButton7
_TextLabel10.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextLabel10.BackgroundTransparency = 1
_TextLabel10.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel10.BorderSizePixel = 0
_TextLabel10.Position = UDim2.new(9.1097246e-7, 0, 0.316929758, 0)
_TextLabel10.Size = UDim2.new(0, 66, 0, 22)
_TextLabel10.Font = Enum.Font.SourceSansBold
_TextLabel10.Text = 'GreenSwampy'
_TextLabel10.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel10.TextScaled = true
_TextLabel10.TextSize = 14
_TextLabel10.TextStrokeTransparency = 0.52
_TextLabel10.TextWrapped = true
_UICorner24.CornerRadius = UDim.new(0, 2)
_UICorner24.Parent = _TextLabel10
_UICorner25.Parent = _ImageButton7
_ImageButton8.Name = 'VolcanoBT'
_ImageButton8.Parent = _Frame11
_ImageButton8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageButton8.BackgroundTransparency = 1
_ImageButton8.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton8.BorderSizePixel = 0
_ImageButton8.Position = UDim2.new(0.41061005, 0, 0.283687919, 0)
_ImageButton8.Size = UDim2.new(0, 67, 0, 65)
_ImageButton8.Image = 'http://www.roblox.com/asset/?id=70376518687807'

_ImageButton8.MouseButton1Click:Connect(function()
    u5 = Color3.fromRGB(255, 0, 0)
    _Wood = Enum.Material.Wood
end)

_TextLabel11.Name = 'Text'
_TextLabel11.Parent = _ImageButton8
_TextLabel11.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextLabel11.BackgroundTransparency = 1
_TextLabel11.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel11.BorderSizePixel = 0
_TextLabel11.Position = UDim2.new(0.0245060716, 0, 0.316929758, 0)
_TextLabel11.Size = UDim2.new(0, 65, 0, 22)
_TextLabel11.Font = Enum.Font.SourceSansBold
_TextLabel11.Text = 'Volcano'
_TextLabel11.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel11.TextSize = 15
_TextLabel11.TextStrokeTransparency = 0.52
_TextLabel11.TextWrapped = true
_UICorner26.CornerRadius = UDim.new(0, 2)
_UICorner26.Parent = _TextLabel11
_UICorner27.Parent = _ImageButton8
_ImageButton9.Name = 'GoldBT'
_ImageButton9.Parent = _Frame11
_ImageButton9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageButton9.BackgroundTransparency = 1
_ImageButton9.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton9.BorderSizePixel = 0
_ImageButton9.Position = UDim2.new(0.810610175, 0, 0.283687919, 0)
_ImageButton9.Size = UDim2.new(0, 67, 0, 65)
_ImageButton9.Image = 'http://www.roblox.com/asset/?id=99845512094841'

_ImageButton9.MouseButton1Click:Connect(function()
    u5 = Color3.fromRGB(226, 155, 64)
    _Wood = Enum.Material.Wood
end)

_TextLabel12.Name = 'Text'
_TextLabel12.Parent = _ImageButton9
_TextLabel12.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextLabel12.BackgroundTransparency = 1
_TextLabel12.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel12.BorderSizePixel = 0
_TextLabel12.Position = UDim2.new(0, 0, 0.316929758, 0)
_TextLabel12.Size = UDim2.new(0, 66, 0, 22)
_TextLabel12.Font = Enum.Font.SourceSansBold
_TextLabel12.Text = 'GoldSwampy'
_TextLabel12.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel12.TextScaled = true
_TextLabel12.TextSize = 15
_TextLabel12.TextStrokeTransparency = 0.52
_TextLabel12.TextWrapped = true
_UICorner28.CornerRadius = UDim.new(0, 2)
_UICorner28.Parent = _TextLabel12
_UICorner29.Parent = _ImageButton9
_ImageButton10.Name = 'WalnutBT'
_ImageButton10.Parent = _Frame11
_ImageButton10.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageButton10.BackgroundTransparency = 1
_ImageButton10.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton10.BorderSizePixel = 0
_ImageButton10.Position = UDim2.new(0.0106100794, 0, 0.283733845, 0)
_ImageButton10.Size = UDim2.new(0, 67, 0, 65)
_ImageButton10.Image = 'http://www.roblox.com/asset/?id=96248898979920'

_ImageButton10.MouseButton1Click:Connect(function()
    u5 = Color3.fromRGB(105, 64, 40)
    _Wood = Enum.Material.Wood
end)

_TextLabel13.Name = 'Text'
_TextLabel13.Parent = _ImageButton10
_TextLabel13.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextLabel13.BackgroundTransparency = 1
_TextLabel13.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel13.BorderSizePixel = 0
_TextLabel13.Position = UDim2.new(0.0245060716, 0, 0.316929758, 0)
_TextLabel13.Size = UDim2.new(0, 65, 0, 22)
_TextLabel13.Font = Enum.Font.SourceSansBold
_TextLabel13.Text = 'Walnut'
_TextLabel13.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel13.TextSize = 15
_TextLabel13.TextStrokeTransparency = 0.52
_TextLabel13.TextWrapped = true
_UICorner30.CornerRadius = UDim.new(0, 2)
_UICorner30.Parent = _TextLabel13
_UICorner31.Parent = _ImageButton10
_ImageButton11.Name = 'PalmBT'
_ImageButton11.Parent = _Frame11
_ImageButton11.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageButton11.BackgroundTransparency = 1
_ImageButton11.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton11.BorderSizePixel = 0
_ImageButton11.Position = UDim2.new(0.0132625997, 0, 0.522659183, 0)
_ImageButton11.Size = UDim2.new(0, 67, 0, 65)
_ImageButton11.Image = 'http://www.roblox.com/asset/?id=78805291043255'

_ImageButton11.MouseButton1Click:Connect(function()
    u5 = Color3.fromRGB(226, 220, 188)
    _Wood = Enum.Material.Wood
end)

_TextLabel14.Name = 'Text'
_TextLabel14.Parent = _ImageButton11
_TextLabel14.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextLabel14.BackgroundTransparency = 1
_TextLabel14.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel14.BorderSizePixel = 0
_TextLabel14.Position = UDim2.new(0.0245060716, 0, 0.316929758, 0)
_TextLabel14.Size = UDim2.new(0, 65, 0, 22)
_TextLabel14.Font = Enum.Font.SourceSansBold
_TextLabel14.Text = 'Palm'
_TextLabel14.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel14.TextSize = 15
_TextLabel14.TextStrokeTransparency = 0.52
_TextLabel14.TextWrapped = true
_UICorner32.CornerRadius = UDim.new(0, 2)
_UICorner32.Parent = _TextLabel14
_UICorner33.Parent = _ImageButton11
_ImageButton12.Name = 'SnowGlowBT'
_ImageButton12.Parent = _Frame11
_ImageButton12.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
_ImageButton12.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton12.BorderSizePixel = 0
_ImageButton12.Position = UDim2.new(0.213262662, 0, 0.522613227, 0)
_ImageButton12.Size = UDim2.new(0, 67, 0, 65)

_ImageButton12.MouseButton1Click:Connect(function()
    u5 = Color3.fromRGB(255, 255, 0)
    _Wood = Enum.Material.SmoothPlastic
end)

_TextLabel15.Name = 'Text'
_TextLabel15.Parent = _ImageButton12
_TextLabel15.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextLabel15.BackgroundTransparency = 1
_TextLabel15.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel15.BorderSizePixel = 0
_TextLabel15.Position = UDim2.new(0.0245060716, 0, 0.316929758, 0)
_TextLabel15.Size = UDim2.new(0, 65, 0, 22)
_TextLabel15.Font = Enum.Font.SourceSansBold
_TextLabel15.Text = 'SnowGlow'
_TextLabel15.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel15.TextSize = 15
_TextLabel15.TextStrokeTransparency = 0.52
_TextLabel15.TextWrapped = true
_UICorner34.CornerRadius = UDim.new(0, 2)
_UICorner34.Parent = _TextLabel15
_UICorner35.Parent = _ImageButton12
_ImageButton13.Name = 'FrostBT'
_ImageButton13.Parent = _Frame11
_ImageButton13.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageButton13.BackgroundTransparency = 1
_ImageButton13.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton13.BorderSizePixel = 0
_ImageButton13.Position = UDim2.new(0.413262576, 0, 0.522613227, 0)
_ImageButton13.Size = UDim2.new(0, 67, 0, 65)
_ImageButton13.Image = 'http://www.roblox.com/asset/?id=104813022525128'

_ImageButton13.MouseButton1Click:Connect(function()
    u5 = Color3.fromRGB(159, 243, 233)
    _Wood = Enum.Material.Ice
end)

_TextLabel16.Name = 'Text'
_TextLabel16.Parent = _ImageButton13
_TextLabel16.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextLabel16.BackgroundTransparency = 1
_TextLabel16.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel16.BorderSizePixel = 0
_TextLabel16.Position = UDim2.new(0.0245060716, 0, 0.316929758, 0)
_TextLabel16.Size = UDim2.new(0, 65, 0, 22)
_TextLabel16.Font = Enum.Font.SourceSansBold
_TextLabel16.Text = 'Frost'
_TextLabel16.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel16.TextSize = 15
_TextLabel16.TextStrokeTransparency = 0.52
_TextLabel16.TextWrapped = true
_UICorner36.CornerRadius = UDim.new(0, 2)
_UICorner36.Parent = _TextLabel16
_UICorner37.Parent = _ImageButton13
_ImageButton14.Name = 'CaveBT'
_ImageButton14.Parent = _Frame11
_ImageButton14.BackgroundColor3 = Color3.fromRGB(16, 42, 220)
_ImageButton14.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton14.BorderSizePixel = 0
_ImageButton14.Position = UDim2.new(0.615262568, 0, 0.522613227, 0)
_ImageButton14.Size = UDim2.new(0, 67, 0, 65)

_ImageButton14.MouseButton1Click:Connect(function()
    u5 = Color3.fromRGB(16, 42, 220)
    _Wood = Enum.Material.Neon
end)

_TextLabel17.Name = 'Text'
_TextLabel17.Parent = _ImageButton14
_TextLabel17.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextLabel17.BackgroundTransparency = 1
_TextLabel17.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel17.BorderSizePixel = 0
_TextLabel17.Position = UDim2.new(0.00958069786, 0, 0.316929758, 0)
_TextLabel17.Size = UDim2.new(0, 66, 0, 22)
_TextLabel17.Font = Enum.Font.SourceSansBold
_TextLabel17.Text = 'CaveCrawler'
_TextLabel17.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel17.TextScaled = true
_TextLabel17.TextSize = 14
_TextLabel17.TextStrokeTransparency = 0.52
_TextLabel17.TextWrapped = true
_UICorner38.CornerRadius = UDim.new(0, 2)
_UICorner38.Parent = _TextLabel17
_UICorner39.Parent = _ImageButton14
_ImageButton15.Name = 'BlueSpBT'
_ImageButton15.Parent = _Frame11
_ImageButton15.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageButton15.BackgroundTransparency = 1
_ImageButton15.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton15.BorderSizePixel = 0
_ImageButton15.Position = UDim2.new(0.813262701, 0, 0.522613227, 0)
_ImageButton15.Size = UDim2.new(0, 67, 0, 65)
_ImageButton15.Image = 'http://www.roblox.com/asset/?id=88770236820699'

_ImageButton15.MouseButton1Click:Connect(function()
    u5 = Color3.fromRGB(159, 173, 192)
    _Wood = Enum.Material.Wood
end)

_TextLabel18.Name = 'Text'
_TextLabel18.Parent = _ImageButton15
_TextLabel18.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextLabel18.BackgroundTransparency = 1
_TextLabel18.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel18.BorderSizePixel = 0
_TextLabel18.Position = UDim2.new(0.0245060716, 0, 0.316929758, 0)
_TextLabel18.Size = UDim2.new(0, 65, 0, 22)
_TextLabel18.Font = Enum.Font.SourceSansBold
_TextLabel18.Text = 'BlueSpruce'
_TextLabel18.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel18.TextSize = 15
_TextLabel18.TextStrokeTransparency = 0.52
_TextLabel18.TextWrapped = true
_UICorner40.CornerRadius = UDim.new(0, 2)
_UICorner40.Parent = _TextLabel18
_UICorner41.Parent = _ImageButton15
_ImageButton16.Name = 'LoneCaveBT'
_ImageButton16.Parent = _Frame11
_ImageButton16.BackgroundColor3 = Color3.fromRGB(248, 248, 248)
_ImageButton16.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton16.BorderSizePixel = 0
_ImageButton16.Position = UDim2.new(0.0106100794, 0, 0.757579803, 0)
_ImageButton16.Size = UDim2.new(0, 67, 0, 65)

_ImageButton16.MouseButton1Click:Connect(function()
    u5 = Color3.fromRGB(248, 248, 248)
    _Wood = Enum.Material.Foil
end)

_TextLabel19.Name = 'Text'
_TextLabel19.Parent = _ImageButton16
_TextLabel19.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextLabel19.BackgroundTransparency = 1
_TextLabel19.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel19.BorderSizePixel = 0
_TextLabel19.Position = UDim2.new(0.0245060716, 0, 0.316929758, 0)
_TextLabel19.Size = UDim2.new(0, 65, 0, 22)
_TextLabel19.Font = Enum.Font.SourceSansBold
_TextLabel19.Text = 'LoneCave'
_TextLabel19.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel19.TextSize = 15
_TextLabel19.TextStrokeTransparency = 0.52
_TextLabel19.TextWrapped = true
_UICorner42.CornerRadius = UDim.new(0, 2)
_UICorner42.Parent = _TextLabel19
_UICorner43.Parent = _ImageButton16
_ImageButton17.Name = 'SpookyBT'
_ImageButton17.Parent = _Frame11
_ImageButton17.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageButton17.BackgroundTransparency = 1
_ImageButton17.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton17.BorderSizePixel = 0
_ImageButton17.Position = UDim2.new(0.210610151, 0, 0.757533848, 0)
_ImageButton17.Size = UDim2.new(0, 67, 0, 65)
_ImageButton17.Image = 'http://www.roblox.com/asset/?id=115961115250362'

_ImageButton17.MouseButton1Click:Connect(function()
    u5 = Color3.fromRGB(165, 83, 0)
    _Wood = Enum.Material.Granite
end)

_TextLabel20.Name = 'Text'
_TextLabel20.Parent = _ImageButton17
_TextLabel20.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextLabel20.BackgroundTransparency = 1
_TextLabel20.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel20.BorderSizePixel = 0
_TextLabel20.Position = UDim2.new(0.0245060716, 0, 0.316929758, 0)
_TextLabel20.Size = UDim2.new(0, 65, 0, 22)
_TextLabel20.Font = Enum.Font.SourceSansBold
_TextLabel20.Text = 'Spooky'
_TextLabel20.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel20.TextSize = 15
_TextLabel20.TextStrokeTransparency = 0.52
_TextLabel20.TextWrapped = true
_UICorner44.CornerRadius = UDim.new(0, 2)
_UICorner44.Parent = _TextLabel20
_UICorner45.Parent = _ImageButton17
_ImageButton18.Name = 'SpookyNeonBT'
_ImageButton18.Parent = _Frame11
_ImageButton18.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageButton18.BackgroundTransparency = 1
_ImageButton18.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton18.BorderSizePixel = 0
_ImageButton18.Position = UDim2.new(0.41061005, 0, 0.757533848, 0)
_ImageButton18.Size = UDim2.new(0, 67, 0, 65)
_ImageButton18.Image = 'http://www.roblox.com/asset/?id=138579744213785'

_ImageButton18.MouseButton1Click:Connect(function()
    u5 = Color3.fromRGB(255, 90, 35)
    _Wood = Enum.Material.Neon
end)

_TextLabel21.Name = 'Text'
_TextLabel21.Parent = _ImageButton18
_TextLabel21.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextLabel21.BackgroundTransparency = 1
_TextLabel21.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel21.BorderSizePixel = 0
_TextLabel21.Position = UDim2.new(0.0149253728, 0, 0.316930205, 0)
_TextLabel21.Size = UDim2.new(0, 65, 0, 22)
_TextLabel21.Font = Enum.Font.SourceSansBold
_TextLabel21.Text = 'SpookyNeon'
_TextLabel21.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel21.TextScaled = true
_TextLabel21.TextSize = 15
_TextLabel21.TextStrokeTransparency = 0.52
_TextLabel21.TextWrapped = true
_UICorner46.CornerRadius = UDim.new(0, 2)
_UICorner46.Parent = _TextLabel21
_UICorner47.Parent = _ImageButton18
_Frame12.Name = 'Back'
_Frame12.Parent = _Frame11
_Frame12.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_Frame12.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame12.BorderSizePixel = 0
_Frame12.Position = UDim2.new(0.750610054, 0, 0.77998358, 0)
_Frame12.Size = UDim2.new(0, 46, 0, 26)
_UICorner48.CornerRadius = UDim.new(1, 0)
_UICorner48.Parent = _Frame12
_Frame13.Name = 'ToMove'
_Frame13.Parent = _Frame11
_Frame13.BackgroundColor3 = Color3.fromRGB(54, 54, 67)
_Frame13.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame13.BorderSizePixel = 0
_Frame13.Position = UDim2.new(0.757, 0, 0.786, 0)
_Frame13.Size = UDim2.new(0, 22, 0, 22)
_Frame13.ZIndex = 2
_UICorner49.CornerRadius = UDim.new(1, 0)
_UICorner49.Parent = _Frame13
_TextLabel22.Name = 'Text'
_TextLabel22.Parent = _Frame11
_TextLabel22.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
_TextLabel22.BackgroundTransparency = 1
_TextLabel22.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel22.BorderSizePixel = 0
_TextLabel22.Position = UDim2.new(0.717999995, 0, 0.871999979, 0)
_TextLabel22.Size = UDim2.new(0, 74, 0, 22)
_TextLabel22.Font = Enum.Font.SourceSansBold
_TextLabel22.Text = 'Fill Parts'
_TextLabel22.TextColor3 = Color3.fromRGB(230, 230, 230)
_TextLabel22.TextSize = 14
_UICorner50.CornerRadius = UDim.new(0, 2)
_UICorner50.Parent = _TextLabel22
_TextButton4.Name = 'fillToggle'
_TextButton4.Parent = _Frame11
_TextButton4.BackgroundColor3 = Color3.fromRGB(33, 34, 47)
_TextButton4.BackgroundTransparency = 0.99
_TextButton4.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton4.BorderSizePixel = 0
_TextButton4.Position = UDim2.new(0.750610054, 0, 0.777777672, 0)
_TextButton4.Size = UDim2.new(0, 46, 0, 29)
_TextButton4.ZIndex = 55
_TextButton4.Font = Enum.Font.SourceSans
_TextButton4.Text = ''
_TextButton4.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton4.TextSize = 14

_TextButton4.MouseButton1Click:Connect(function()
    u4 = not u4

    _Builder:SetActive(u4)
    game:GetService('TweenService'):Create(_Frame13, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), u4 and {
        Position = UDim2.new(0.802, 0, 0.786, 0),
        BackgroundColor3 = Color3.fromRGB(128, 128, 159),
    } or {
        Position = UDim2.new(0.757, 0, 0.786, 0),
        BackgroundColor3 = Color3.fromRGB(54, 54, 67),
    }):Play()
end)

_Frame14.Name = 'Top'
_Frame14.Parent = _Frame3
_Frame14.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_Frame14.BackgroundTransparency = 1
_Frame14.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame14.BorderSizePixel = 0
_Frame14.Position = UDim2.new(0, 0, 0.0166204982, 0)
_Frame14.Size = UDim2.new(0, 467, 0, 35)
_Frame15.Name = 'TabName'
_Frame15.Parent = _Frame14
_Frame15.BackgroundColor3 = Color3.fromRGB(33, 33, 40)
_Frame15.BackgroundTransparency = 0.5
_Frame15.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame15.BorderSizePixel = 0
_Frame15.Position = UDim2.new(0.135974303, 0, 0.45714286, 0)
_Frame15.Size = UDim2.new(0, 86, 0, 19)
_UICorner51.CornerRadius = UDim.new(0, 2)
_UICorner51.Parent = _Frame15
_TextLabel23.Parent = _Frame15
_TextLabel23.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel23.BackgroundTransparency = 1
_TextLabel23.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel23.BorderSizePixel = 0
_TextLabel23.Position = UDim2.new(0.0988372117, 0, 0, 0)
_TextLabel23.Size = UDim2.new(0, 68, 0, 22)
_TextLabel23.Font = Enum.Font.SourceSansBold
_TextLabel23.Text = 'HomeTab'
_TextLabel23.TextColor3 = Color3.fromRGB(241, 241, 241)
_TextLabel23.TextSize = 14
_TextLabel23.TextWrapped = true

_Builder.Click:Connect(function()
    _ScreenGui.Enabled = not _ScreenGui.Enabled
end)
_TextButton3.MouseButton1Click:Connect(function()
    local _Base = workspace:FindFirstChild('Base')
    local u138 = 190000
    local u139 = {}
    local u140 = 1
    local u141 = 0
    local u142 = {}
    local u143 = {
        [Color3.fromRGB(204, 142, 105)] = 'Generic',
        [Color3.fromRGB(234, 184, 146)] = 'Oak',
        [Color3.fromRGB(163, 75, 75)] = 'Cherry',
        [Color3.fromRGB(215, 197, 154)] = 'Fir',
        [Color3.fromRGB(205, 205, 205)] = 'Birch',
        [Color3.fromRGB(105, 64, 40)] = 'Walnut',
        [Color3.fromRGB(143, 76, 42)] = 'Koa',
        [Color3.fromRGB(255, 0, 0)] = 'Volcano',
        [Color3.fromRGB(52, 142, 64)] = 'GreenSwampy',
        [Color3.fromRGB(226, 155, 64)] = 'GoldSwampy',
        [Color3.fromRGB(226, 220, 188)] = 'Palm',
        [Color3.fromRGB(255, 255, 0)] = 'SnowGlow',
        [Color3.fromRGB(159, 243, 233)] = 'Frost',
        [Color3.fromRGB(16, 42, 220)] = 'CaveCrawler',
        [Color3.fromRGB(159, 173, 192)] = 'BlueSpruce',
        [Color3.fromRGB(248, 248, 248)] = 'LoneCave',
        [Color3.fromRGB(165, 83, 0)] = 'Spooky',
        [Color3.fromRGB(255, 90, 35)] = 'SpookyNeon',
        [Color3.fromRGB(163, 162, 165)] = 'Birch',
    }

    local function v149(p144)
        local v145, v146, v147 = pairs(u143)

        while true do
            local v148

            v147, v148 = v145(v146, v147)

            if v147 == nil then
                break
            end
            if (v147.R - p144.R) ^ 2 + (v147.G - p144.G) ^ 2 + (v147.B - p144.B) ^ 2 <= 0.001 then
                return v148
            end
        end

        return 'Unknown'
    end
    local function v152(p150)
        local _CFrameCFramenewsNamesTreeValues = string.format("    {CFrame = CFrame.new(%s), Name = '%s', TreeValue = '%s'},\n", tostring(p150.CFrame), p150.Name, p150.TreeValue)

        if u138 < u141 + #_CFrameCFramenewsNamesTreeValues then
            table.insert(u139, u142)

            u142 = {}
            u141 = 0
            u140 = u140 + 1
        end

        table.insert(u142, _CFrameCFramenewsNamesTreeValues)

        u141 = u141 + #_CFrameCFramenewsNamesTreeValues
    end

    local v153, v154, v155 = ipairs(_Base:GetChildren())
    local v156 = u142
    local v157 = u139

    while true do
        local v158

        v155, v158 = v153(v154, v155)

        if v155 == nil then
            break
        end
        if v158:IsA('Model') then
            local _Main = v158:FindFirstChild('Main')

            if _Main then
                local v160 = v149(_Main.Color)

                v152({
                    CFrame = _Main.CFrame,
                    Name = v158.Name,
                    TreeValue = v160,
                })
            end
        end
    end

    table.insert(v157, v156)

    local v161, v162, v163 = ipairs(v157)

    while true do
        local v164

        v163, v164 = v161(v162, v163)

        if v163 == nil then
            break
        end

        local v165 = ('local partTable = {\n' .. table.concat(v164) .. '}\n\n') .. '\r\nlocal previewFolder = workspace:FindFirstChild("Builds") or Instance.new("Folder", workspace)\r\npreviewFolder.Name = "Builds"\r\n\r\nfor _, v in pairs(partTable) do\r\n    local part = game.ReplicatedStorage.ClientItemInfo:FindFirstChild(v.Name):FindFirstChildOfClass(\'Model\'):Clone()\r\n    part.Parent = previewFolder\r\n    part:SetPrimaryPartCFrame(v.CFrame)\r\n    part.Name = v.Name\r\n    local treeValue = Instance.new("StringValue", part)\r\n    treeValue.Name = "TreeValue"\r\n    treeValue.Value = v.TreeValue\r\n\r\n\tif v.TreeValue == "Generic" then part.BuildDependentWood.Color = Color3.fromRGB(204, 142, 105) elseif v.TreeValue == "Oak" then part.BuildDependentWood.Color = Color3.fromRGB(234, 184, 146) elseif v.TreeValue == "Cherry" then part.BuildDependentWood.Color = Color3.fromRGB(163, 75, 75) elseif v.TreeValue == "Fir" then part.BuildDependentWood.Color = Color3.fromRGB(215, 197, 154) elseif v.TreeValue == "Birch" then part.BuildDependentWood.Color = Color3.fromRGB(205, 205, 205) elseif v.TreeValue == "Walnut" then part.BuildDependentWood.Color = Color3.fromRGB(105, 64, 40) elseif v.TreeValue == "Koa" then part.BuildDependentWood.Color = Color3.fromRGB(143, 76, 42) elseif v.TreeValue == "Volcano" then part.BuildDependentWood.Color = Color3.fromRGB(255, 0, 0) elseif v.TreeValue == "GreenSwampy" then part.BuildDependentWood.Color = Color3.fromRGB(52, 142, 64) elseif v.TreeValue == "GoldSwampy" then part.BuildDependentWood.Color = Color3.fromRGB(226, 155, 64) elseif v.TreeValue == "Palm" then part.BuildDependentWood.Color = Color3.fromRGB(226, 220, 188) elseif v.TreeValue == "SnowGlow" then part.BuildDependentWood.Color = Color3.fromRGB(255, 255, 0) elseif v.TreeValue == "Frost" then part.BuildDependentWood.Color = Color3.fromRGB(159, 243, 233) elseif v.TreeValue == "CaveCrawler" then part.BuildDependentWood.Color = Color3.fromRGB(16, 42, 220) elseif v.TreeValue == "BlueSpruce" then part.BuildDependentWood.Color = Color3.fromRGB(159, 173, 192) elseif v.TreeValue == "LoneCave" then part.BuildDependentWood.Color = Color3.fromRGB(248, 248, 248) elseif v.TreeValue == "Spooky" then part.BuildDependentWood.Material = Enum.Material.Granite part.BuildDependentWood.Color = Color3.fromRGB(170, 85, 0) elseif v.TreeValue == "SpookyNeon" then part.BuildDependentWood.Material = Enum.Material.Neon part.BuildDependentWood.Color = Color3.fromRGB(170, 85, 0) elseif v.TreeValue == "Birch" then part.BuildDependentWood.Color = Color3.fromRGB(163, 162, 165) end\r\n\r\n    for _, _Part in pairs(part:GetChildren()) do\r\n        if _Part:IsA(\'BasePart\') and _Part.Transparency == 0 then\r\n            _Part.Transparency = 0.3\r\n        end\r\n    end\r\nend\r\n'
        local _Script = Instance.new('Script')

        _Script.Name = 'Export_' .. v163
        _Script.Source = v165
        _Script.Parent = workspace
    end
end)
u3.Button1Down:Connect(function()
    if u4 then
        local _Target = u3.Target

        if _Target then
            u12(_Target:FindFirstAncestorOfClass('Model') or _Target)
        end
    end
end)
_Selection.SelectionChanged:Connect(function()
    if u4 then
        local v168 = _Selection:Get()
        local v169, v170, v171 = ipairs(v168)

        while true do
            local v172

            v171, v172 = v169(v170, v171)

            if v171 == nil then
                break
            end

            local v173 = v172:IsA('Model') and v172 and v172 or v172:FindFirstAncestorOfClass('Model')

            if v173 then
                u12(v173)
            elseif v172:IsA('BasePart') then
                u12(v172)
            end
        end
    end
end)
