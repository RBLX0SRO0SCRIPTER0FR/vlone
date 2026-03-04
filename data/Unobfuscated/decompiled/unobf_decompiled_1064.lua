
local u1 = {
    main_color = Color3.fromRGB(41, 74, 122),
    min_size = Vector2.new(400, 300),
    toggle_key = Enum.KeyCode.RightShift,
    can_resize = true,
}
local _imgui = game:GetService('CoreGui'):FindFirstChild('imgui')

if _imgui then
    _imgui:Destroy()
end

local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _TextLabel = Instance.new('TextLabel')
local _ImageLabel = Instance.new('ImageLabel')
local _Frame2 = Instance.new('Frame')
local _Frame3 = Instance.new('Frame')
local _ImageButton = Instance.new('ImageButton')
local _ImageLabel2 = Instance.new('ImageLabel')
local _ImageLabel3 = Instance.new('ImageLabel')
local _Frame4 = Instance.new('Frame')
local _TextLabel2 = Instance.new('TextLabel')
local _ImageLabel4 = Instance.new('ImageLabel')
local _Frame5 = Instance.new('Frame')
local _UIListLayout = Instance.new('UIListLayout')
local _Frame6 = Instance.new('Frame')
local _Frame7 = Instance.new('Frame')
local _UIListLayout2 = Instance.new('UIListLayout')
local _TextBox = Instance.new('TextBox')
local _ImageLabel5 = Instance.new('ImageLabel')
local _ImageLabel6 = Instance.new('ImageLabel')
local _TextLabel3 = Instance.new('TextLabel')
local _ImageLabel7 = Instance.new('ImageLabel')
local _TextLabel4 = Instance.new('TextLabel')
local _TextLabel5 = Instance.new('TextLabel')
local _TextLabel6 = Instance.new('TextLabel')
local _ImageLabel8 = Instance.new('ImageLabel')
local _UIListLayout3 = Instance.new('UIListLayout')
local _TextButton = Instance.new('TextButton')
local _ImageLabel9 = Instance.new('ImageLabel')
local _ImageButton2 = Instance.new('ImageButton')
local _ScrollingFrame = Instance.new('ScrollingFrame')
local _UIListLayout4 = Instance.new('UIListLayout')
local _ImageLabel10 = Instance.new('ImageLabel')
local _TextButton2 = Instance.new('TextButton')
local _ImageLabel11 = Instance.new('ImageLabel')
local _ImageLabel12 = Instance.new('ImageLabel')
local _TextButton3 = Instance.new('TextButton')
local _ImageLabel13 = Instance.new('ImageLabel')
local _ImageLabel14 = Instance.new('ImageLabel')
local _Frame8 = Instance.new('Frame')
local _UIListLayout5 = Instance.new('UIListLayout')
local _Frame9 = Instance.new('Frame')
local _UIListLayout6 = Instance.new('UIListLayout')
local _ImageLabel15 = Instance.new('ImageLabel')
local _ScrollingFrame2 = Instance.new('ScrollingFrame')
local _TextBox2 = Instance.new('TextBox')
local _TextLabel7 = Instance.new('TextLabel')
local _TextLabel8 = Instance.new('TextLabel')
local _TextLabel9 = Instance.new('TextLabel')
local _TextLabel10 = Instance.new('TextLabel')
local _TextLabel11 = Instance.new('TextLabel')
local _TextLabel12 = Instance.new('TextLabel')
local _TextLabel13 = Instance.new('TextLabel')
local _TextLabel14 = Instance.new('TextLabel')
local _TextLabel15 = Instance.new('TextLabel')
local _ImageLabel16 = Instance.new('ImageLabel')
local _ImageLabel17 = Instance.new('ImageLabel')
local _ImageLabel18 = Instance.new('ImageLabel')
local _ImageLabel19 = Instance.new('ImageLabel')
local _ImageLabel20 = Instance.new('ImageLabel')
local _Frame10 = Instance.new('Frame')
local _TextButton4 = Instance.new('TextButton')
local _ImageLabel21 = Instance.new('ImageLabel')
local _TextLabel16 = Instance.new('TextLabel')
local _TextButton5 = Instance.new('TextButton')
local _ImageLabel22 = Instance.new('ImageLabel')
local _TextButton6 = Instance.new('TextButton')
local _ImageLabel23 = Instance.new('ImageLabel')
local _TextLabel17 = Instance.new('TextLabel')
local _TextButton7 = Instance.new('TextButton')
local _ImageLabel24 = Instance.new('ImageLabel')
local _Frame11 = Instance.new('Frame')

_ScreenGui.Name = 'imgui'
_ScreenGui.Parent = game:GetService('CoreGui') or gethui()
_Frame.Name = 'Prefabs'
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.new(1, 1, 1)
_Frame.Size = UDim2.new(0, 100, 0, 100)
_Frame.Visible = false
_TextLabel.Name = 'Label'
_TextLabel.Parent = _Frame
_TextLabel.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Size = UDim2.new(0, 200, 0, 20)
_TextLabel.Font = Enum.Font.Garamond
_TextLabel.Text = 'Hello, world 123'
_TextLabel.TextColor3 = Color3.new(1, 1, 1)
_TextLabel.TextSize = 17
_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
_ImageLabel.Name = 'Window'
_ImageLabel.Parent = _Frame
_ImageLabel.Active = true
_ImageLabel.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.ClipsDescendants = true
_ImageLabel.Position = UDim2.new(0, 20, 0, 20)
_ImageLabel.Selectable = true
_ImageLabel.Size = UDim2.new(0, 200, 0, 200)
_ImageLabel.Image = 'rbxassetid://2851926732'
_ImageLabel.ImageColor3 = Color3.new(0.0823529, 0.0862745, 0.0901961)
_ImageLabel.ScaleType = Enum.ScaleType.Slice
_ImageLabel.SliceCenter = Rect.new(12, 12, 12, 12)
_Frame2.Name = 'Resizer'
_Frame2.Parent = _ImageLabel
_Frame2.Active = true
_Frame2.BackgroundColor3 = Color3.new(1, 1, 1)
_Frame2.BackgroundTransparency = 1
_Frame2.BorderSizePixel = 0
_Frame2.Position = UDim2.new(1, -20, 1, -20)
_Frame2.Size = UDim2.new(0, 20, 0, 20)
_Frame3.Name = 'Bar'
_Frame3.Parent = _ImageLabel
_Frame3.BackgroundColor3 = Color3.new(0.160784, 0.290196, 0.478431)
_Frame3.BorderSizePixel = 0
_Frame3.Position = UDim2.new(0, 0, 0, 5)
_Frame3.Size = UDim2.new(1, 0, 0, 15)
_ImageButton.Name = 'Toggle'
_ImageButton.Parent = _Frame3
_ImageButton.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageButton.BackgroundTransparency = 1
_ImageButton.Position = UDim2.new(0, 5, 0, -2)
_ImageButton.Rotation = 90
_ImageButton.Size = UDim2.new(0, 20, 0, 20)
_ImageButton.ZIndex = 2
_ImageButton.Image = 'https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4731371541'
_ImageLabel2.Name = 'Base'
_ImageLabel2.Parent = _Frame3
_ImageLabel2.BackgroundColor3 = Color3.new(0.160784, 0.290196, 0.478431)
_ImageLabel2.BorderSizePixel = 0
_ImageLabel2.Position = UDim2.new(0, 0, 0.800000012, 0)
_ImageLabel2.Size = UDim2.new(1, 0, 0, 10)
_ImageLabel2.Image = 'rbxassetid://2851926732'
_ImageLabel2.ImageColor3 = Color3.new(0.160784, 0.290196, 0.478431)
_ImageLabel2.ScaleType = Enum.ScaleType.Slice
_ImageLabel2.SliceCenter = Rect.new(12, 12, 12, 12)
_ImageLabel3.Name = 'Top'
_ImageLabel3.Parent = _Frame3
_ImageLabel3.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel3.BackgroundTransparency = 1
_ImageLabel3.Position = UDim2.new(0, 0, 0, -5)
_ImageLabel3.Size = UDim2.new(1, 0, 0, 10)
_ImageLabel3.Image = 'rbxassetid://2851926732'
_ImageLabel3.ImageColor3 = Color3.new(0.160784, 0.290196, 0.478431)
_ImageLabel3.ScaleType = Enum.ScaleType.Slice
_ImageLabel3.SliceCenter = Rect.new(12, 12, 12, 12)
_Frame4.Name = 'Tabs'
_Frame4.Parent = _ImageLabel
_Frame4.BackgroundColor3 = Color3.new(1, 1, 1)
_Frame4.BackgroundTransparency = 1
_Frame4.Position = UDim2.new(0, 15, 0, 60)
_Frame4.Size = UDim2.new(1, -30, 1, -60)
_TextLabel2.Name = 'Title'
_TextLabel2.Parent = _ImageLabel
_TextLabel2.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Position = UDim2.new(0, 30, 0, 3)
_TextLabel2.Size = UDim2.new(0, 200, 0, 20)
_TextLabel2.Font = Enum.Font.Garamond
_TextLabel2.Text = 'Gamer Time'
_TextLabel2.TextColor3 = Color3.new(1, 1, 1)
_TextLabel2.TextSize = 20
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
_ImageLabel4.Name = 'TabSelection'
_ImageLabel4.Parent = _ImageLabel
_ImageLabel4.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel4.BackgroundTransparency = 1
_ImageLabel4.Position = UDim2.new(0, 15, 0, 30)
_ImageLabel4.Size = UDim2.new(1, -30, 0, 25)
_ImageLabel4.Visible = false
_ImageLabel4.Image = 'rbxassetid://2851929490'
_ImageLabel4.ImageColor3 = Color3.new(0.145098, 0.14902, 0.156863)
_ImageLabel4.ScaleType = Enum.ScaleType.Slice
_ImageLabel4.SliceCenter = Rect.new(4, 4, 4, 4)
_Frame5.Name = 'TabButtons'
_Frame5.Parent = _ImageLabel4
_Frame5.BackgroundColor3 = Color3.new(1, 1, 1)
_Frame5.BackgroundTransparency = 1
_Frame5.Size = UDim2.new(1, 0, 1, 0)
_UIListLayout.Parent = _Frame5
_UIListLayout.FillDirection = Enum.FillDirection.Horizontal
_UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
_UIListLayout.Padding = UDim.new(0, 2)
_Frame6.Parent = _ImageLabel4
_Frame6.BackgroundColor3 = Color3.new(0.12549, 0.227451, 0.372549)
_Frame6.BorderColor3 = Color3.new(0.105882, 0.164706, 0.207843)
_Frame6.BorderSizePixel = 0
_Frame6.Position = UDim2.new(0, 0, 1, 0)
_Frame6.Size = UDim2.new(1, 0, 0, 2)
_Frame7.Name = 'Tab'
_Frame7.Parent = _Frame
_Frame7.BackgroundColor3 = Color3.new(1, 1, 1)
_Frame7.BackgroundTransparency = 1
_Frame7.Size = UDim2.new(1, 0, 1, 0)
_Frame7.Visible = false
_UIListLayout2.Parent = _Frame7
_UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
_UIListLayout2.Padding = UDim.new(0, 5)
_TextBox.Parent = _Frame
_TextBox.BackgroundColor3 = Color3.new(1, 1, 1)
_TextBox.BackgroundTransparency = 1
_TextBox.BorderSizePixel = 0
_TextBox.Size = UDim2.new(1, 0, 0, 20)
_TextBox.ZIndex = 2
_TextBox.Font = Enum.Font.Garamond
_TextBox.PlaceholderColor3 = Color3.new(0.698039, 0.698039, 0.698039)
_TextBox.PlaceholderText = 'Input Text'
_TextBox.Text = ''
_TextBox.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
_TextBox.TextSize = 17
_ImageLabel5.Name = 'TextBox_Roundify_4px'
_ImageLabel5.Parent = _TextBox
_ImageLabel5.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel5.BackgroundTransparency = 1
_ImageLabel5.Size = UDim2.new(1, 0, 1, 0)
_ImageLabel5.Image = 'rbxassetid://2851929490'
_ImageLabel5.ImageColor3 = Color3.new(0.203922, 0.207843, 0.219608)
_ImageLabel5.ScaleType = Enum.ScaleType.Slice
_ImageLabel5.SliceCenter = Rect.new(4, 4, 4, 4)
_ImageLabel6.Name = 'Slider'
_ImageLabel6.Parent = _Frame
_ImageLabel6.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel6.BackgroundTransparency = 1
_ImageLabel6.Position = UDim2.new(0, 0, 0.178571433, 0)
_ImageLabel6.Size = UDim2.new(1, 0, 0, 20)
_ImageLabel6.Image = 'rbxassetid://2851929490'
_ImageLabel6.ImageColor3 = Color3.new(0.145098, 0.14902, 0.156863)
_ImageLabel6.ScaleType = Enum.ScaleType.Slice
_ImageLabel6.SliceCenter = Rect.new(4, 4, 4, 4)
_TextLabel3.Name = 'Title'
_TextLabel3.Parent = _ImageLabel6
_TextLabel3.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Position = UDim2.new(0.5, 0, 0.5, -10)
_TextLabel3.Size = UDim2.new(0, 0, 0, 20)
_TextLabel3.ZIndex = 2
_TextLabel3.Font = Enum.Font.Garamond
_TextLabel3.Text = 'Slider'
_TextLabel3.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
_TextLabel3.TextSize = 17
_ImageLabel7.Name = 'Indicator'
_ImageLabel7.Parent = _ImageLabel6
_ImageLabel7.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel7.BackgroundTransparency = 1
_ImageLabel7.Size = UDim2.new(0, 0, 0, 20)
_ImageLabel7.Image = 'rbxassetid://2851929490'
_ImageLabel7.ImageColor3 = Color3.new(0.254902, 0.262745, 0.278431)
_ImageLabel7.ScaleType = Enum.ScaleType.Slice
_ImageLabel7.SliceCenter = Rect.new(4, 4, 4, 4)
_TextLabel4.Name = 'Value'
_TextLabel4.Parent = _ImageLabel6
_TextLabel4.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.Position = UDim2.new(1, -55, 0.5, -10)
_TextLabel4.Size = UDim2.new(0, 50, 0, 20)
_TextLabel4.Font = Enum.Font.Garamond
_TextLabel4.Text = '0%'
_TextLabel4.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
_TextLabel4.TextSize = 17
_TextLabel5.Parent = _ImageLabel6
_TextLabel5.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel5.BackgroundTransparency = 1
_TextLabel5.Position = UDim2.new(1, -20, -0.75, 0)
_TextLabel5.Size = UDim2.new(0, 26, 0, 50)
_TextLabel5.Font = Enum.Font.Garamond
_TextLabel5.Text = ']'
_TextLabel5.TextColor3 = Color3.new(0.627451, 0.627451, 0.627451)
_TextLabel5.TextSize = 17
_TextLabel6.Parent = _ImageLabel6
_TextLabel6.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel6.BackgroundTransparency = 1
_TextLabel6.Position = UDim2.new(1, -65, -0.75, 0)
_TextLabel6.Size = UDim2.new(0, 26, 0, 50)
_TextLabel6.Font = Enum.Font.Garamond
_TextLabel6.Text = '['
_TextLabel6.TextColor3 = Color3.new(0.627451, 0.627451, 0.627451)
_TextLabel6.TextSize = 17
_ImageLabel8.Name = 'Circle'
_ImageLabel8.Parent = _Frame
_ImageLabel8.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel8.BackgroundTransparency = 1
_ImageLabel8.Image = 'rbxassetid://266543268'
_ImageLabel8.ImageTransparency = 0.5
_UIListLayout3.Parent = _Frame
_UIListLayout3.FillDirection = Enum.FillDirection.Horizontal
_UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
_UIListLayout3.Padding = UDim.new(0, 20)
_TextButton.Name = 'Dropdown'
_TextButton.Parent = _Frame
_TextButton.BackgroundColor3 = Color3.new(1, 1, 1)
_TextButton.BackgroundTransparency = 1
_TextButton.BorderSizePixel = 0
_TextButton.Position = UDim2.new(-0.055555556, 0, 0.0833333284, 0)
_TextButton.Size = UDim2.new(0, 200, 0, 20)
_TextButton.ZIndex = 2
_TextButton.Font = Enum.Font.Garamond
_TextButton.Text = '      Dropdown'
_TextButton.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
_TextButton.TextSize = 14
_TextButton.TextXAlignment = Enum.TextXAlignment.Left
_ImageLabel9.Name = 'Indicator'
_ImageLabel9.Parent = _TextButton
_ImageLabel9.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel9.BackgroundTransparency = 1
_ImageLabel9.Position = UDim2.new(0.899999976, -10, 0.100000001, 0)
_ImageLabel9.Rotation = -90
_ImageLabel9.Size = UDim2.new(0, 15, 0, 15)
_ImageLabel9.ZIndex = 2
_ImageLabel9.Image = 'https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4744658743'
_ImageButton2.Name = 'Box'
_ImageButton2.Parent = _TextButton
_ImageButton2.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageButton2.BackgroundTransparency = 1
_ImageButton2.Position = UDim2.new(0, 0, 0, 25)
_ImageButton2.Size = UDim2.new(1, 0, 0, 150)
_ImageButton2.ZIndex = 3
_ImageButton2.Image = 'rbxassetid://2851929490'
_ImageButton2.ImageColor3 = Color3.new(0.129412, 0.133333, 0.141176)
_ImageButton2.ScaleType = Enum.ScaleType.Slice
_ImageButton2.SliceCenter = Rect.new(4, 4, 4, 4)
_ScrollingFrame.Name = 'Objects'
_ScrollingFrame.Parent = _ImageButton2
_ScrollingFrame.BackgroundColor3 = Color3.new(1, 1, 1)
_ScrollingFrame.BackgroundTransparency = 1
_ScrollingFrame.BorderSizePixel = 0
_ScrollingFrame.Size = UDim2.new(1, 0, 1, 0)
_ScrollingFrame.ZIndex = 3
_ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
_ScrollingFrame.ScrollBarThickness = 8
_UIListLayout4.Parent = _ScrollingFrame
_UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
_ImageLabel10.Name = 'TextButton_Roundify_4px'
_ImageLabel10.Parent = _TextButton
_ImageLabel10.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel10.BackgroundTransparency = 1
_ImageLabel10.Size = UDim2.new(1, 0, 1, 0)
_ImageLabel10.Image = 'rbxassetid://2851929490'
_ImageLabel10.ImageColor3 = Color3.new(0.203922, 0.207843, 0.219608)
_ImageLabel10.ScaleType = Enum.ScaleType.Slice
_ImageLabel10.SliceCenter = Rect.new(4, 4, 4, 4)
_TextButton2.Name = 'TabButton'
_TextButton2.Parent = _Frame
_TextButton2.BackgroundColor3 = Color3.new(0.160784, 0.290196, 0.478431)
_TextButton2.BackgroundTransparency = 1
_TextButton2.BorderSizePixel = 0
_TextButton2.Position = UDim2.new(0.185185179, 0, 0, 0)
_TextButton2.Size = UDim2.new(0, 71, 0, 20)
_TextButton2.ZIndex = 2
_TextButton2.Font = Enum.Font.Garamond
_TextButton2.Text = 'Test tab'
_TextButton2.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
_TextButton2.TextSize = 17
_ImageLabel11.Name = 'TextButton_Roundify_4px'
_ImageLabel11.Parent = _TextButton2
_ImageLabel11.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel11.BackgroundTransparency = 1
_ImageLabel11.Size = UDim2.new(1, 0, 1, 0)
_ImageLabel11.Image = 'rbxassetid://2851929490'
_ImageLabel11.ImageColor3 = Color3.new(0.203922, 0.207843, 0.219608)
_ImageLabel11.ScaleType = Enum.ScaleType.Slice
_ImageLabel11.SliceCenter = Rect.new(4, 4, 4, 4)
_ImageLabel12.Name = 'Folder'
_ImageLabel12.Parent = _Frame
_ImageLabel12.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel12.BackgroundTransparency = 1
_ImageLabel12.Position = UDim2.new(0, 0, 0, 50)
_ImageLabel12.Size = UDim2.new(1, 0, 0, 20)
_ImageLabel12.Image = 'rbxassetid://2851929490'
_ImageLabel12.ImageColor3 = Color3.new(0.0823529, 0.0862745, 0.0901961)
_ImageLabel12.ScaleType = Enum.ScaleType.Slice
_ImageLabel12.SliceCenter = Rect.new(4, 4, 4, 4)
_TextButton3.Name = 'Button'
_TextButton3.Parent = _ImageLabel12
_TextButton3.BackgroundColor3 = Color3.new(0.160784, 0.290196, 0.478431)
_TextButton3.BackgroundTransparency = 1
_TextButton3.BorderSizePixel = 0
_TextButton3.Size = UDim2.new(1, 0, 0, 20)
_TextButton3.ZIndex = 2
_TextButton3.Font = Enum.Font.Garamond
_TextButton3.Text = '      Folder'
_TextButton3.TextColor3 = Color3.new(1, 1, 1)
_TextButton3.TextSize = 17
_TextButton3.TextXAlignment = Enum.TextXAlignment.Left
_ImageLabel13.Name = 'TextButton_Roundify_4px'
_ImageLabel13.Parent = _TextButton3
_ImageLabel13.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel13.BackgroundTransparency = 1
_ImageLabel13.Size = UDim2.new(1, 0, 1, 0)
_ImageLabel13.Image = 'rbxassetid://2851929490'
_ImageLabel13.ImageColor3 = Color3.new(0.160784, 0.290196, 0.478431)
_ImageLabel13.ScaleType = Enum.ScaleType.Slice
_ImageLabel13.SliceCenter = Rect.new(4, 4, 4, 4)
_ImageLabel14.Name = 'Toggle'
_ImageLabel14.Parent = _TextButton3
_ImageLabel14.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel14.BackgroundTransparency = 1
_ImageLabel14.Position = UDim2.new(0, 5, 0, 0)
_ImageLabel14.Size = UDim2.new(0, 20, 0, 20)
_ImageLabel14.Image = 'https://www.roblox.com/Thumbs/Asset.ashx?width=420&height=420&assetId=4731371541'
_Frame8.Name = 'Objects'
_Frame8.Parent = _ImageLabel12
_Frame8.BackgroundColor3 = Color3.new(1, 1, 1)
_Frame8.BackgroundTransparency = 1
_Frame8.Position = UDim2.new(0, 10, 0, 25)
_Frame8.Size = UDim2.new(1, -10, 1, -25)
_Frame8.Visible = false
_UIListLayout5.Parent = _Frame8
_UIListLayout5.SortOrder = Enum.SortOrder.LayoutOrder
_UIListLayout5.Padding = UDim.new(0, 5)
_Frame9.Name = 'HorizontalAlignment'
_Frame9.Parent = _Frame
_Frame9.BackgroundColor3 = Color3.new(1, 1, 1)
_Frame9.BackgroundTransparency = 1
_Frame9.Size = UDim2.new(1, 0, 0, 20)
_UIListLayout6.Parent = _Frame9
_UIListLayout6.FillDirection = Enum.FillDirection.Horizontal
_UIListLayout6.SortOrder = Enum.SortOrder.LayoutOrder
_UIListLayout6.Padding = UDim.new(0, 5)
_ImageLabel15.Name = 'Console'
_ImageLabel15.Parent = _Frame
_ImageLabel15.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel15.BackgroundTransparency = 1
_ImageLabel15.Size = UDim2.new(1, 0, 0, 200)
_ImageLabel15.Image = 'rbxassetid://2851928141'
_ImageLabel15.ImageColor3 = Color3.new(0.129412, 0.133333, 0.141176)
_ImageLabel15.ScaleType = Enum.ScaleType.Slice
_ImageLabel15.SliceCenter = Rect.new(8, 8, 8, 8)
_ScrollingFrame2.Parent = _ImageLabel15
_ScrollingFrame2.BackgroundColor3 = Color3.new(1, 1, 1)
_ScrollingFrame2.BackgroundTransparency = 1
_ScrollingFrame2.BorderSizePixel = 0
_ScrollingFrame2.Size = UDim2.new(1, 0, 1, 1)
_ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, 0)
_ScrollingFrame2.ScrollBarThickness = 4
_TextBox2.Name = 'Source'
_TextBox2.Parent = _ScrollingFrame2
_TextBox2.BackgroundColor3 = Color3.new(1, 1, 1)
_TextBox2.BackgroundTransparency = 1
_TextBox2.Position = UDim2.new(0, 40, 0, 0)
_TextBox2.Size = UDim2.new(1, -40, 0, 10000)
_TextBox2.ZIndex = 3
_TextBox2.ClearTextOnFocus = false
_TextBox2.Font = Enum.Font.Code
_TextBox2.MultiLine = true
_TextBox2.PlaceholderColor3 = Color3.new(0.8, 0.8, 0.8)
_TextBox2.Text = ''
_TextBox2.TextColor3 = Color3.new(1, 1, 1)
_TextBox2.TextSize = 15
_TextBox2.TextStrokeColor3 = Color3.new(1, 1, 1)
_TextBox2.TextWrapped = true
_TextBox2.TextXAlignment = Enum.TextXAlignment.Left
_TextBox2.TextYAlignment = Enum.TextYAlignment.Top
_TextLabel7.Name = 'Comments'
_TextLabel7.Parent = _TextBox2
_TextLabel7.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel7.BackgroundTransparency = 1
_TextLabel7.Size = UDim2.new(1, 0, 1, 0)
_TextLabel7.ZIndex = 5
_TextLabel7.Font = Enum.Font.Code
_TextLabel7.Text = ''
_TextLabel7.TextColor3 = Color3.new(0.231373, 0.784314, 0.231373)
_TextLabel7.TextSize = 15
_TextLabel7.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel7.TextYAlignment = Enum.TextYAlignment.Top
_TextLabel8.Name = 'Globals'
_TextLabel8.Parent = _TextBox2
_TextLabel8.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel8.BackgroundTransparency = 1
_TextLabel8.Size = UDim2.new(1, 0, 1, 0)
_TextLabel8.ZIndex = 5
_TextLabel8.Font = Enum.Font.Code
_TextLabel8.Text = ''
_TextLabel8.TextColor3 = Color3.new(0.517647, 0.839216, 0.968628)
_TextLabel8.TextSize = 15
_TextLabel8.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel8.TextYAlignment = Enum.TextYAlignment.Top
_TextLabel9.Name = 'Keywords'
_TextLabel9.Parent = _TextBox2
_TextLabel9.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel9.BackgroundTransparency = 1
_TextLabel9.Size = UDim2.new(1, 0, 1, 0)
_TextLabel9.ZIndex = 5
_TextLabel9.Font = Enum.Font.Code
_TextLabel9.Text = ''
_TextLabel9.TextColor3 = Color3.new(0.972549, 0.427451, 0.486275)
_TextLabel9.TextSize = 15
_TextLabel9.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel9.TextYAlignment = Enum.TextYAlignment.Top
_TextLabel10.Name = 'RemoteHighlight'
_TextLabel10.Parent = _TextBox2
_TextLabel10.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel10.BackgroundTransparency = 1
_TextLabel10.Size = UDim2.new(1, 0, 1, 0)
_TextLabel10.ZIndex = 5
_TextLabel10.Font = Enum.Font.Code
_TextLabel10.Text = ''
_TextLabel10.TextColor3 = Color3.new(0, 0.568627, 1)
_TextLabel10.TextSize = 15
_TextLabel10.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel10.TextYAlignment = Enum.TextYAlignment.Top
_TextLabel11.Name = 'Strings'
_TextLabel11.Parent = _TextBox2
_TextLabel11.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel11.BackgroundTransparency = 1
_TextLabel11.Size = UDim2.new(1, 0, 1, 0)
_TextLabel11.ZIndex = 5
_TextLabel11.Font = Enum.Font.Code
_TextLabel11.Text = ''
_TextLabel11.TextColor3 = Color3.new(0.678431, 0.945098, 0.584314)
_TextLabel11.TextSize = 15
_TextLabel11.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel11.TextYAlignment = Enum.TextYAlignment.Top
_TextLabel12.Name = 'Tokens'
_TextLabel12.Parent = _TextBox2
_TextLabel12.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel12.BackgroundTransparency = 1
_TextLabel12.Size = UDim2.new(1, 0, 1, 0)
_TextLabel12.ZIndex = 5
_TextLabel12.Font = Enum.Font.Code
_TextLabel12.Text = ''
_TextLabel12.TextColor3 = Color3.new(1, 1, 1)
_TextLabel12.TextSize = 15
_TextLabel12.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel12.TextYAlignment = Enum.TextYAlignment.Top
_TextLabel13.Name = 'Numbers'
_TextLabel13.Parent = _TextBox2
_TextLabel13.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel13.BackgroundTransparency = 1
_TextLabel13.Size = UDim2.new(1, 0, 1, 0)
_TextLabel13.ZIndex = 4
_TextLabel13.Font = Enum.Font.Code
_TextLabel13.Text = ''
_TextLabel13.TextColor3 = Color3.new(1, 0.776471, 0)
_TextLabel13.TextSize = 15
_TextLabel13.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel13.TextYAlignment = Enum.TextYAlignment.Top
_TextLabel14.Name = 'Info'
_TextLabel14.Parent = _TextBox2
_TextLabel14.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel14.BackgroundTransparency = 1
_TextLabel14.Size = UDim2.new(1, 0, 1, 0)
_TextLabel14.ZIndex = 5
_TextLabel14.Font = Enum.Font.Code
_TextLabel14.Text = ''
_TextLabel14.TextColor3 = Color3.new(0, 0.635294, 1)
_TextLabel14.TextSize = 15
_TextLabel14.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel14.TextYAlignment = Enum.TextYAlignment.Top
_TextLabel15.Name = 'Lines'
_TextLabel15.Parent = _ScrollingFrame2
_TextLabel15.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel15.BackgroundTransparency = 1
_TextLabel15.BorderSizePixel = 0
_TextLabel15.Size = UDim2.new(0, 40, 0, 10000)
_TextLabel15.ZIndex = 4
_TextLabel15.Font = Enum.Font.Code
_TextLabel15.Text = '1\n'
_TextLabel15.TextColor3 = Color3.new(1, 1, 1)
_TextLabel15.TextSize = 15
_TextLabel15.TextWrapped = true
_TextLabel15.TextYAlignment = Enum.TextYAlignment.Top
_ImageLabel16.Name = 'ColorPicker'
_ImageLabel16.Parent = _Frame
_ImageLabel16.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel16.BackgroundTransparency = 1
_ImageLabel16.Size = UDim2.new(0, 180, 0, 110)
_ImageLabel16.Image = 'rbxassetid://2851929490'
_ImageLabel16.ImageColor3 = Color3.new(0.203922, 0.207843, 0.219608)
_ImageLabel16.ScaleType = Enum.ScaleType.Slice
_ImageLabel16.SliceCenter = Rect.new(4, 4, 4, 4)
_ImageLabel17.Name = 'Palette'
_ImageLabel17.Parent = _ImageLabel16
_ImageLabel17.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel17.BackgroundTransparency = 1
_ImageLabel17.Position = UDim2.new(0.0500000007, 0, 0.0500000007, 0)
_ImageLabel17.Size = UDim2.new(0, 100, 0, 100)
_ImageLabel17.Image = 'rbxassetid://698052001'
_ImageLabel17.ScaleType = Enum.ScaleType.Slice
_ImageLabel17.SliceCenter = Rect.new(4, 4, 4, 4)
_ImageLabel18.Name = 'Indicator'
_ImageLabel18.Parent = _ImageLabel17
_ImageLabel18.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel18.BackgroundTransparency = 1
_ImageLabel18.Size = UDim2.new(0, 5, 0, 5)
_ImageLabel18.ZIndex = 2
_ImageLabel18.Image = 'rbxassetid://2851926732'
_ImageLabel18.ImageColor3 = Color3.new(0, 0, 0)
_ImageLabel18.ScaleType = Enum.ScaleType.Slice
_ImageLabel18.SliceCenter = Rect.new(12, 12, 12, 12)
_ImageLabel19.Name = 'Sample'
_ImageLabel19.Parent = _ImageLabel16
_ImageLabel19.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel19.BackgroundTransparency = 1
_ImageLabel19.Position = UDim2.new(0.800000012, 0, 0.0500000007, 0)
_ImageLabel19.Size = UDim2.new(0, 25, 0, 25)
_ImageLabel19.Image = 'rbxassetid://2851929490'
_ImageLabel19.ScaleType = Enum.ScaleType.Slice
_ImageLabel19.SliceCenter = Rect.new(4, 4, 4, 4)
_ImageLabel20.Name = 'Saturation'
_ImageLabel20.Parent = _ImageLabel16
_ImageLabel20.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel20.Position = UDim2.new(0.649999976, 0, 0.0500000007, 0)
_ImageLabel20.Size = UDim2.new(0, 15, 0, 100)
_ImageLabel20.Image = 'rbxassetid://3641079629'
_Frame10.Name = 'Indicator'
_Frame10.Parent = _ImageLabel20
_Frame10.BackgroundColor3 = Color3.new(1, 1, 1)
_Frame10.BorderSizePixel = 0
_Frame10.Size = UDim2.new(0, 20, 0, 2)
_Frame10.ZIndex = 2
_TextButton4.Name = 'Switch'
_TextButton4.Parent = _Frame
_TextButton4.BackgroundColor3 = Color3.new(1, 1, 1)
_TextButton4.BackgroundTransparency = 1
_TextButton4.BorderSizePixel = 0
_TextButton4.Position = UDim2.new(0.229411766, 0, 0.20714286, 0)
_TextButton4.Size = UDim2.new(0, 20, 0, 20)
_TextButton4.ZIndex = 2
_TextButton4.Font = Enum.Font.Garamond
_TextButton4.Text = ''
_TextButton4.TextColor3 = Color3.new(1, 1, 1)
_TextButton4.TextSize = 18
_ImageLabel21.Name = 'TextButton_Roundify_4px'
_ImageLabel21.Parent = _TextButton4
_ImageLabel21.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel21.BackgroundTransparency = 1
_ImageLabel21.Size = UDim2.new(1, 0, 1, 0)
_ImageLabel21.Image = 'rbxassetid://2851929490'
_ImageLabel21.ImageColor3 = Color3.new(0.160784, 0.290196, 0.478431)
_ImageLabel21.ImageTransparency = 0.5
_ImageLabel21.ScaleType = Enum.ScaleType.Slice
_ImageLabel21.SliceCenter = Rect.new(4, 4, 4, 4)
_TextLabel16.Name = 'Title'
_TextLabel16.Parent = _TextButton4
_TextLabel16.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel16.BackgroundTransparency = 1
_TextLabel16.Position = UDim2.new(1.20000005, 0, 0, 0)
_TextLabel16.Size = UDim2.new(0, 20, 0, 20)
_TextLabel16.Font = Enum.Font.Garamond
_TextLabel16.Text = 'Switch'
_TextLabel16.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
_TextLabel16.TextSize = 17
_TextLabel16.TextXAlignment = Enum.TextXAlignment.Left
_TextButton5.Name = 'Button'
_TextButton5.Parent = _Frame
_TextButton5.BackgroundColor3 = Color3.new(0.160784, 0.290196, 0.478431)
_TextButton5.BackgroundTransparency = 1
_TextButton5.BorderSizePixel = 0
_TextButton5.Size = UDim2.new(0, 91, 0, 20)
_TextButton5.ZIndex = 2
_TextButton5.Font = Enum.Font.Garamond
_TextButton5.TextColor3 = Color3.new(1, 1, 1)
_TextButton5.TextSize = 17
_ImageLabel22.Name = 'TextButton_Roundify_4px'
_ImageLabel22.Parent = _TextButton5
_ImageLabel22.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel22.BackgroundTransparency = 1
_ImageLabel22.Size = UDim2.new(1, 0, 1, 0)
_ImageLabel22.Image = 'rbxassetid://2851929490'
_ImageLabel22.ImageColor3 = Color3.new(0.160784, 0.290196, 0.478431)
_ImageLabel22.ScaleType = Enum.ScaleType.Slice
_ImageLabel22.SliceCenter = Rect.new(4, 4, 4, 4)
_TextButton6.Name = 'DropdownButton'
_TextButton6.Parent = _Frame
_TextButton6.BackgroundColor3 = Color3.new(0.129412, 0.133333, 0.141176)
_TextButton6.BorderSizePixel = 0
_TextButton6.Size = UDim2.new(1, 0, 0, 20)
_TextButton6.ZIndex = 3
_TextButton6.Font = Enum.Font.Garamond
_TextButton6.Text = '      Button'
_TextButton6.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
_TextButton6.TextSize = 17
_TextButton6.TextXAlignment = Enum.TextXAlignment.Left
_ImageLabel23.Name = 'Keybind'
_ImageLabel23.Parent = _Frame
_ImageLabel23.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel23.BackgroundTransparency = 1
_ImageLabel23.Size = UDim2.new(0, 200, 0, 20)
_ImageLabel23.Image = 'rbxassetid://2851929490'
_ImageLabel23.ImageColor3 = Color3.new(0.203922, 0.207843, 0.219608)
_ImageLabel23.ScaleType = Enum.ScaleType.Slice
_ImageLabel23.SliceCenter = Rect.new(4, 4, 4, 4)
_TextLabel17.Name = 'Title'
_TextLabel17.Parent = _ImageLabel23
_TextLabel17.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel17.BackgroundTransparency = 1
_TextLabel17.Size = UDim2.new(0, 0, 1, 0)
_TextLabel17.Font = Enum.Font.Garamond
_TextLabel17.Text = 'Keybind'
_TextLabel17.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
_TextLabel17.TextSize = 17
_TextLabel17.TextXAlignment = Enum.TextXAlignment.Left
_TextButton7.Name = 'Input'
_TextButton7.Parent = _ImageLabel23
_TextButton7.BackgroundColor3 = Color3.new(1, 1, 1)
_TextButton7.BackgroundTransparency = 1
_TextButton7.BorderSizePixel = 0
_TextButton7.Position = UDim2.new(1, -85, 0, 2)
_TextButton7.Size = UDim2.new(0, 80, 1, -4)
_TextButton7.ZIndex = 2
_TextButton7.Font = Enum.Font.Garamond
_TextButton7.Text = 'RShift'
_TextButton7.TextColor3 = Color3.new(0.784314, 0.784314, 0.784314)
_TextButton7.TextSize = 12
_TextButton7.TextWrapped = true
_ImageLabel24.Name = 'Input_Roundify_4px'
_ImageLabel24.Parent = _TextButton7
_ImageLabel24.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel24.BackgroundTransparency = 1
_ImageLabel24.Size = UDim2.new(1, 0, 1, 0)
_ImageLabel24.Image = 'rbxassetid://2851929490'
_ImageLabel24.ImageColor3 = Color3.new(0.290196, 0.294118, 0.313726)
_ImageLabel24.ScaleType = Enum.ScaleType.Slice
_ImageLabel24.SliceCenter = Rect.new(4, 4, 4, 4)
_Frame11.Name = 'Windows'
_Frame11.Parent = _ScreenGui
_Frame11.BackgroundColor3 = Color3.new(1, 1, 1)
_Frame11.BackgroundTransparency = 1
_Frame11.Position = UDim2.new(0, 20, 0, 20)
_Frame11.Size = UDim2.new(1, 20, 1, -20)
script.Parent = _ScreenGui

local _UserInputService = game:GetService('UserInputService')
local _TweenService = game:GetService('TweenService')
local _RunService = game:GetService('RunService')
local u78 = game:GetService('Players').LocalPlayer:GetMouse()
local _Prefabs = script.Parent:WaitForChild('Prefabs')
local _Windows = script.Parent:FindFirstChild('Windows')
local u81 = {binding = false}

_UserInputService.InputBegan:Connect(function(p82, _)
    if p82.KeyCode == (typeof(u1.toggle_key) == 'EnumItem' and u1.toggle_key or Enum.KeyCode.RightShift) and (script.Parent and not u81.binding) then
        script.Parent.Enabled = not script.Parent.Enabled
    end
end)

local function u86(p83, p84, p85)
    _TweenService:Create(p83, TweenInfo.new(p85 or 0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), p84):Play()
end
local function u99(p87, p88, p89)
    local v90 = p87 / 255
    local v91 = p88 / 255
    local v92 = p89 / 255
    local v93 = math.max(v90, v91, v92)
    local v94 = math.min(v90, v91, v92)
    local v95 = nil
    local v96 = v93 - v94
    local v97 = v93 == 0 and 0 or v96 / v93
    local v98

    if v93 == v94 then
        v98 = 0
    else
        if v93 == v90 then
            v95 = (v91 - v92) / v96

            if v91 < v92 then
                v95 = v95 + 6
            end
        elseif v93 == v91 then
            v95 = (v92 - v90) / v96 + 2
        elseif v93 == v92 then
            v95 = (v90 - v91) / v96 + 4
        end

        v98 = v95 / 6
    end

    return v98, v97, v93
end
local function u104(p100, p101)
    local v102, v103 = pcall(function()
        return p100[tostring(p101)]
    end)

    if v102 then
        return v103
    end
end
local function u106(p105)
    return p105.TextBounds.X + 15
end
local function u109()
    local v107 = _UserInputService
    local v108 = _UserInputService

    return Vector2.new(v107:GetMouseLocation().X + 1, v108:GetMouseLocation().Y - 35)
end
local function u117(p110, p111, p112)
    spawn(function()
        p110.ClipsDescendants = true

        local v113 = _Prefabs:FindFirstChild('Circle'):Clone()

        v113.Parent = p110
        v113.ZIndex = 1000

        local v114 = p111 - v113.AbsolutePosition.X
        local v115 = p112 - v113.AbsolutePosition.Y

        v113.Position = UDim2.new(0, v114, 0, v115)

        local v116 = 0

        if p110.AbsoluteSize.X <= p110.AbsoluteSize.Y then
            if p110.AbsoluteSize.X >= p110.AbsoluteSize.Y then
                if p110.AbsoluteSize.X == p110.AbsoluteSize.Y then
                    v116 = p110.AbsoluteSize.X * 1.5
                end
            else
                v116 = p110.AbsoluteSize.Y * 1.5
            end
        else
            v116 = p110.AbsoluteSize.X * 1.5
        end

        v113:TweenSizeAndPosition(UDim2.new(0, v116, 0, v116), UDim2.new(0.5, -v116 / 2, 0.5, -v116 / 2), 'Out', 'Quad', 0.5, false, nil)
        u86(v113, {ImageTransparency = 1}, 0.5)
        wait(0.5)
        v113:Destroy()
    end)
end

local u118 = 0
local v119 = {}

local function u129()
    local v120 = _Prefabs:FindFirstChild('UIListLayout'):Clone()

    v120.Parent = _Windows

    local v121 = next
    local v122, v123 = _Windows:GetChildren()
    local v124 = {}

    while true do
        local v125

        v123, v125 = v121(v122, v123)

        if v123 == nil then
            break
        end
        if not v125:IsA('UIListLayout') then
            v124[v125] = v125.AbsolutePosition
        end
    end

    v120:Destroy()

    local v126 = next
    local v127 = nil

    while true do
        local v128

        v127, v128 = v126(v124, v127)

        if v127 == nil then
            break
        end

        v127.Position = UDim2.new(0, v128.X, 0, v128.Y)
    end
end

function v119.FormatWindows(_)
    u129()
end
function v119.AddWindow(_, p130, p131)
    u118 = u118 + 1

    local u132 = false
    local v133 = tostring(p130 or 'New Window')

    if typeof(p131) ~= 'table' or not p131 then
        p131 = u1
    end

    p131.tween_time = 0.1

    local u134 = _Prefabs:FindFirstChild('Window'):Clone()

    u134.Parent = _Windows

    local v135 = u134

    u134.FindFirstChild(v135, 'Title').Text = v133
    u134.Size = UDim2.new(0, p131.min_size.X, 0, p131.min_size.Y)
    u134.ZIndex = u134.ZIndex + u118 * 10

    local v136 = u134

    u134.FindFirstChild(v136, 'Title')

    local v137 = u134
    local u138 = u134.FindFirstChild(v137, 'Bar')
    local v139 = u138
    local u140 = u138.FindFirstChild(v139, 'Base')
    local v141 = u138
    local u142 = u138.FindFirstChild(v141, 'Top')
    local v143 = u134
    local _Frame12 = u134.FindFirstChild(v143, 'TabSelection'):FindFirstChild('Frame')
    local v145 = u138

    u138.FindFirstChild(v145, 'Toggle')
    spawn(function()
        while true do
            u138.BackgroundColor3 = p131.main_color
            u140.BackgroundColor3 = p131.main_color
            u140.ImageColor3 = p131.main_color
            u142.ImageColor3 = p131.main_color
            _Frame12.BackgroundColor3 = p131.main_color

            _RunService.Heartbeat:Wait()
        end
    end)

    local v146 = u134
    local u147 = u134.WaitForChild(v146, 'Resizer')
    local v148 = {}

    u134.Draggable = true

    local _Icon = u78.Icon
    local u150 = false

    u147.MouseEnter:Connect(function()
        u134.Draggable = false

        if p131.can_resize then
            _Icon = u78.Icon
        end

        u150 = true
    end)
    u147.MouseLeave:Connect(function()
        u150 = false

        if p131.can_resize then
            u78.Icon = _Icon
        end

        u134.Draggable = true
    end)

    local u151 = false

    _UserInputService.InputBegan:Connect(function(p152)
        if p152.UserInputType == Enum.UserInputType.MouseButton1 then
            u151 = true

            spawn(function()
                if u150 and (u147.Active and p131.can_resize) then
                    while u151 and u147.Active do
                        local v153 = u109()
                        local v154 = v153.X - u134.AbsolutePosition.X
                        local v155 = v153.Y - u134.AbsolutePosition.Y

                        if p131.min_size.X > v154 or p131.min_size.Y > v155 then
                            if p131.min_size.X > v154 then
                                if p131.min_size.Y > v155 then
                                    u86(u134, {
                                        Size = UDim2.new(0, p131.min_size.X, 0, p131.min_size.Y),
                                    }, p131.tween_time)
                                else
                                    u86(u134, {
                                        Size = UDim2.new(0, p131.min_size.X, 0, v155),
                                    }, p131.tween_time)
                                end
                            else
                                u86(u134, {
                                    Size = UDim2.new(0, v154, 0, p131.min_size.Y),
                                }, p131.tween_time)
                            end
                        else
                            u86(u134, {
                                Size = UDim2.new(0, v154, 0, v155),
                            }, p131.tween_time)
                        end

                        _RunService.Heartbeat:Wait()
                    end
                end
            end)
        end
    end)
    _UserInputService.InputEnded:Connect(function(p156)
        if p156.UserInputType == Enum.UserInputType.MouseButton1 then
            u151 = false
        end
    end)

    local v157 = u134
    local _Toggle = u134.FindFirstChild(v157, 'Bar'):FindFirstChild('Toggle')
    local u159 = true
    local u160 = true
    local u161 = {}
    local _Y = u134.AbsoluteSize.Y

    _Toggle.MouseButton1Click:Connect(function()
        if u160 then
            u160 = false

            if u159 then
                u161 = {}

                local v163 = next
                local v164, v165 = u134:FindFirstChild('Tabs'):GetChildren()

                while true do
                    local v166

                    v165, v166 = v163(v164, v165)

                    if v165 == nil then
                        break
                    end

                    u161[v166] = v166.Visible
                    v166.Visible = false
                end

                u147.Active = false
                _Y = u134.AbsoluteSize.Y

                u86(_Toggle, {Rotation = 0}, p131.tween_time)
                u86(u134, {
                    Size = UDim2.new(0, u134.AbsoluteSize.X, 0, 26),
                }, p131.tween_time)

                _Toggle.Parent:FindFirstChild('Base').Transparency = 1
            else
                local v167 = next
                local v168 = u161
                local v169 = nil

                while true do
                    local v170

                    v169, v170 = v167(v168, v169)

                    if v169 == nil then
                        break
                    end

                    v169.Visible = v170
                end

                u147.Active = true

                u86(_Toggle, {Rotation = 90}, p131.tween_time)
                u86(u134, {
                    Size = UDim2.new(0, u134.AbsoluteSize.X, 0, _Y),
                }, p131.tween_time)

                _Toggle.Parent:FindFirstChild('Base').Transparency = 0
            end

            u159 = not u159

            wait(p131.tween_time)

            u160 = true
        end
    end)

    local v171 = u134
    local u172 = u134.FindFirstChild(v171, 'Tabs')
    local v173 = u134
    local u174 = u134.FindFirstChild(v173, 'TabSelection')
    local v175 = u174
    local u176 = u174.FindFirstChild(v175, 'TabButtons')

    function v148.AddTab(_, p177)
        local u178 = {}
        local v179 = tostring(p177 or 'New Tab')

        u174.Visible = true

        local u180 = _Prefabs:FindFirstChild('TabButton'):Clone()

        u180.Parent = u176
        u180.Text = v179
        u180.Size = UDim2.new(0, u106(u180), 0, 20)
        u180.ZIndex = u180.ZIndex + u118 * 10

        local v181 = u180
        local v182 = u180

        u180.GetChildren(v181)[1].ZIndex = u180.GetChildren(v182)[1].ZIndex + u118 * 10

        local u183 = _Prefabs:FindFirstChild('Tab'):Clone()

        u183.Parent = u172
        u183.ZIndex = u183.ZIndex + u118 * 10

        local function u192()
            if not u132 then
                local v184 = next
                local v185, v186 = u176:GetChildren()

                while true do
                    local v187

                    v186, v187 = v184(v185, v186)

                    if v186 == nil then
                        break
                    end
                    if not v187:IsA('UIListLayout') then
                        v187:GetChildren()[1].ImageColor3 = Color3.fromRGB(52, 53, 56)

                        u86(v187, {
                            Size = UDim2.new(0, v187.AbsoluteSize.X, 0, 20),
                        }, p131.tween_time)
                    end
                end

                local v188 = next
                local v189, v190 = u172:GetChildren()

                while true do
                    local v191

                    v190, v191 = v188(v189, v190)

                    if v190 == nil then
                        break
                    end

                    v191.Visible = false
                end

                u86(u180, {
                    Size = UDim2.new(0, u180.AbsoluteSize.X, 0, 25),
                }, p131.tween_time)

                u180:GetChildren()[1].ImageColor3 = Color3.fromRGB(73, 75, 79)
                u183.Visible = true
            end
        end

        u180.MouseButton1Click:Connect(function()
            u192()
        end)

        function u178.Show(_)
            u192()
        end
        function u178.AddLabel(_, p193)
            local v194 = tostring(p193 or 'New Label')
            local v195 = _Prefabs:FindFirstChild('Label'):Clone()

            v195.Parent = u183
            v195.Text = v194
            v195.Size = UDim2.new(0, u106(v195), 0, 20)
            v195.ZIndex = v195.ZIndex + u118 * 10

            return v195
        end
        function u178.AddButton(_, p196, p197)
            local v198 = tostring(p196 or 'New Button')
            local u199 = (typeof(p197) ~= 'function' or not p197) and function() end or p197
            local u200 = _Prefabs:FindFirstChild('Button'):Clone()

            u200.Parent = u183
            u200.Text = v198
            u200.Size = UDim2.new(0, u106(u200), 0, 20)
            u200.ZIndex = u200.ZIndex + u118 * 10

            local v201 = u200
            local v202 = u200

            u200.GetChildren(v201)[1].ZIndex = u200.GetChildren(v202)[1].ZIndex + u118 * 10

            spawn(function()
                while true do
                    if u200 and u200:GetChildren()[1] then
                        u200:GetChildren()[1].ImageColor3 = p131.main_color
                    end

                    _RunService.Heartbeat:Wait()
                end
            end)
            u200.MouseButton1Click:Connect(function()
                u117(u200, u78.X, u78.Y)
                pcall(u199)
            end)

            return u200
        end
        function u178.AddSwitch(_, p203, p204)
            local v205 = {}
            local v206 = tostring(p203 or 'New Switch')
            local u207 = (typeof(p204) ~= 'function' or not p204) and function() end or p204
            local u208 = _Prefabs:FindFirstChild('Switch'):Clone()

            u208.Parent = u183

            local v209 = u208

            u208.FindFirstChild(v209, 'Title').Text = v206

            local v210 = u208
            local v211 = u208

            u208.FindFirstChild(v210, 'Title').ZIndex = u208.FindFirstChild(v211, 'Title').ZIndex + u118 * 10
            u208.ZIndex = u208.ZIndex + u118 * 10

            local v212 = u208
            local v213 = u208

            u208.GetChildren(v212)[1].ZIndex = u208.GetChildren(v213)[1].ZIndex + u118 * 10

            spawn(function()
                while true do
                    if u208 and u208:GetChildren()[1] then
                        u208:GetChildren()[1].ImageColor3 = p131.main_color
                    end

                    _RunService.Heartbeat:Wait()
                end
            end)

            local u214 = false

            u208.MouseButton1Click:Connect(function()
                u214 = not u214
                u208.Text = u214 and utf8.char(10003) or ''

                pcall(u207, u214)
            end)

            function v205.Set(_, p215)
                if typeof(p215) ~= 'boolean' or not p215 then
                    p215 = false
                end

                u214 = p215
                u208.Text = u214 and utf8.char(10003) or ''

                pcall(u207, u214)
            end

            return v205, u208
        end
        function u178.AddTextBox(_, p216, p217, p218)
            local v219 = tostring(p216 or 'New TextBox')
            local u220 = (typeof(p217) ~= 'function' or not p217) and function() end or p217
            local u221 = {
                clear = ((typeof(p218) ~= 'table' or not p218) and {clear = true} or p218).clear == true,
            }
            local u222 = _Prefabs:FindFirstChild('TextBox'):Clone()

            u222.Parent = u183
            u222.PlaceholderText = v219
            u222.ZIndex = u222.ZIndex + u118 * 10

            local v223 = u222
            local v224 = u222

            u222.GetChildren(v223)[1].ZIndex = u222.GetChildren(v224)[1].ZIndex + u118 * 10

            u222.FocusLost:Connect(function(p225)
                if p225 and #u222.Text > 0 then
                    pcall(u220, u222.Text)

                    if u221.clear then
                        u222.Text = ''
                    end
                end
            end)

            return u222
        end
        function u178.AddSlider(_, p226, p227, p228)
            local v229 = {}
            local v230 = tostring(p226 or 'New Slider')
            local u231 = (typeof(p227) ~= 'function' or not p227) and function() end or p227
            local v232 = (typeof(p228) ~= 'table' or not p228) and {} or p228
            local u233 = {
                min = v232.min or 0,
                max = v232.max or 100,
                readonly = v232.readonly or false,
            }
            local u234 = _Prefabs:FindFirstChild('Slider'):Clone()

            u234.Parent = u183
            u234.ZIndex = u234.ZIndex + u118 * 10

            local v235 = u234
            local v236 = u234.FindFirstChild(v235, 'Title')
            local v237 = u234
            local u238 = u234.FindFirstChild(v237, 'Indicator')
            local v239 = u234
            local u240 = u234.FindFirstChild(v239, 'Value')

            v236.ZIndex = v236.ZIndex + u118 * 10
            u238.ZIndex = u238.ZIndex + u118 * 10
            u240.ZIndex = u240.ZIndex + u118 * 10
            v236.Text = v230

            local u241 = false

            u234.MouseEnter:Connect(function()
                u241 = true
                u134.Draggable = false
            end)
            u234.MouseLeave:Connect(function()
                u241 = false
                u134.Draggable = true
            end)

            local u242 = false

            _UserInputService.InputBegan:Connect(function(p243)
                if p243.UserInputType == Enum.UserInputType.MouseButton1 then
                    u242 = true

                    spawn(function()
                        if u241 and not u233.readonly then
                            while u242 and not u132 do
                                local v244 = u109()
                                local v245 = (u234.AbsoluteSize.X - (u234.AbsoluteSize.X - (v244.X - u234.AbsolutePosition.X) + 1)) / u234.AbsoluteSize.X
                                local v246 = 0
                                local v247 = 1

                                if v246 <= v245 and v245 <= v247 then
                                    v247 = v245
                                elseif v245 < v246 then
                                    v247 = v246
                                elseif v247 >= v245 then
                                    v247 = v246
                                end

                                u86(u238, {
                                    Size = UDim2.new(v247 or v246, 0, 0, 20),
                                }, p131.tween_time)

                                local v248 = math.floor((v247 or v246) * 100)
                                local _max = u233.max
                                local _min = u233.min
                                local v251 = _max - _min
                                local v252 = math.floor(v251 / 100 * v248 + _min)

                                u240.Text = tostring(v252)

                                pcall(u231, v252)
                                _RunService.Heartbeat:Wait()
                            end
                        end
                    end)
                end
            end)
            _UserInputService.InputEnded:Connect(function(p253)
                if p253.UserInputType == Enum.UserInputType.MouseButton1 then
                    u242 = false
                end
            end)

            function v229.Set(_, p254)
                local v255 = tonumber(p254) or 0

                if 0 > v255 or v255 > 100 then
                    v255 = false
                end

                local v256 = v255 / 100

                u86(u238, {
                    Size = UDim2.new(v256 or 0, 0, 0, 20),
                }, p131.tween_time)

                local v257 = math.floor((v256 or 0) * 100)
                local _max2 = u233.max
                local _min2 = u233.min
                local v260 = _max2 - _min2
                local v261 = math.floor(v260 / 100 * v257 + _min2)

                u240.Text = tostring(v261)

                pcall(u231, v261)
            end

            v229:Set(u233.min)

            return v229, u234
        end
        function u178.AddKeybind(_, p262, p263, p264)
            local u265 = {}
            local v266 = tostring(p262 or 'New Keybind')
            local u267 = (typeof(p263) ~= 'function' or not p263) and function() end or p263
            local v268 = {
                standard = ((typeof(p264) ~= 'table' or not p264) and {} or p264).standard or Enum.KeyCode.RightShift,
            }
            local v269 = _Prefabs:FindFirstChild('Keybind'):Clone()
            local _Input = v269:FindFirstChild('Input')
            local _Title = v269:FindFirstChild('Title')

            v269.ZIndex = v269.ZIndex + u118 * 10
            _Input.ZIndex = _Input.ZIndex + u118 * 10

            local v272 = _Input
            local v273 = _Input

            _Input.GetChildren(v272)[1].ZIndex = _Input.GetChildren(v273)[1].ZIndex + u118 * 10
            _Title.ZIndex = _Title.ZIndex + u118 * 10
            v269.Parent = u183
            _Title.Text = '  ' .. v266
            v269.Size = UDim2.new(0, u106(_Title) + 80, 0, 20)

            local u274 = {
                RightControl = 'RightCtrl',
                LeftControl = 'LeftCtrl',
                LeftShift = 'LShift',
                RightShift = 'RShift',
                MouseButton1 = 'Mouse1',
                MouseButton2 = 'Mouse2',
            }
            local _standard = v268.standard

            function u265.SetKeybind(_, p276)
                _Input.Text = u274[p276.Name] or p276.Name
                _standard = p276
            end

            _UserInputService.InputBegan:Connect(function(p277, p278)
                if u81.binding then
                    spawn(function()
                        wait()

                        u81.binding = false
                    end)
                elseif p277.KeyCode == _standard and not p278 then
                    pcall(u267, _standard)
                end
            end)
            u265:SetKeybind(v268.standard)
            _Input.MouseButton1Click:Connect(function()
                if not u81.binding then
                    _Input.Text = '...'
                    u81.binding = true

                    local v279, _ = _UserInputService.InputBegan:Wait()

                    u265:SetKeybind(v279.KeyCode)
                end
            end)

            return u265, _standard
        end
        function u178.AddDropdown(_, p280, p281)
            local v282 = {}
            local v283 = tostring(p280 or 'New Dropdown')
            local u284 = (typeof(p281) ~= 'function' or not p281) and function() end or p281
            local u285 = _Prefabs:FindFirstChild('Dropdown'):Clone()
            local v286 = u285
            local u287 = u285.FindFirstChild(v286, 'Box')
            local v288 = u287
            local u289 = u287.FindFirstChild(v288, 'Objects')
            local v290 = u285
            local u291 = u285.FindFirstChild(v290, 'Indicator')

            u285.ZIndex = u285.ZIndex + u118 * 10
            u287.ZIndex = u287.ZIndex + u118 * 10
            u289.ZIndex = u289.ZIndex + u118 * 10
            u291.ZIndex = u291.ZIndex + u118 * 10

            local v292 = u285
            local v293 = u285

            u285.GetChildren(v292)[3].ZIndex = u285.GetChildren(v293)[3].ZIndex + u118 * 10
            u285.Parent = u183
            u285.Text = '      ' .. v283
            u287.Size = UDim2.new(1, 0, 0, 0)

            local u294 = false

            u285.MouseButton1Click:Connect(function()
                u294 = not u294

                local v295 = (#u289:GetChildren() - 1) * 20

                if #u289:GetChildren() - 1 >= 10 then
                    local v296 = u289

                    u289.CanvasSize = UDim2.new(0, 0, (#v296:GetChildren() - 1) * 0.1, 0)
                    v295 = 200
                end
                if u294 then
                    if u132 then
                        return
                    end

                    u132 = true

                    u86(u287, {
                        Size = UDim2.new(1, 0, 0, v295),
                    }, p131.tween_time)
                    u86(u291, {Rotation = 90}, p131.tween_time)
                else
                    u132 = false

                    u86(u287, {
                        Size = UDim2.new(1, 0, 0, 0),
                    }, p131.tween_time)
                    u86(u291, {
                        Rotation = -90,
                    }, p131.tween_time)
                end
            end)

            function v282.Add(_, p297)
                local v298 = {}
                local u299 = tostring(p297 or 'New Object')
                local u300 = _Prefabs:FindFirstChild('DropdownButton'):Clone()

                u300.Parent = u289
                u300.Text = u299
                u300.ZIndex = u300.ZIndex + u118 * 10

                u300.MouseEnter:Connect(function()
                    u300.BackgroundColor3 = p131.main_color
                end)
                u300.MouseLeave:Connect(function()
                    u300.BackgroundColor3 = Color3.fromRGB(33, 34, 36)
                end)

                if u294 then
                    local v301 = (#u289:GetChildren() - 1) * 20

                    if #u289:GetChildren() - 1 >= 10 then
                        local v302 = u289

                        u289.CanvasSize = UDim2.new(0, 0, (#v302:GetChildren() - 1) * 0.1, 0)
                        v301 = 200
                    end

                    u86(u287, {
                        Size = UDim2.new(1, 0, 0, v301),
                    }, p131.tween_time)
                end

                u300.MouseButton1Click:Connect(function()
                    if u132 then
                        u285.Text = '      [ ' .. u299 .. ' ]'
                        u132 = false
                        u294 = false

                        u86(u287, {
                            Size = UDim2.new(1, 0, 0, 0),
                        }, p131.tween_time)
                        u86(u291, {
                            Rotation = -90,
                        }, p131.tween_time)
                        pcall(u284, u299)
                    end
                end)

                function v298.Remove(_)
                    u300:Destroy()
                end

                return u300, v298
            end

            return v282, u285
        end
        function u178.AddColorPicker(_, p303)
            local v304 = {}
            local u305 = (typeof(p303) ~= 'function' or not p303) and function() end or p303
            local v306 = _Prefabs:FindFirstChild('ColorPicker'):Clone()

            v306.Parent = u183
            v306.ZIndex = v306.ZIndex + u118 * 10

            local _Palette = v306:FindFirstChild('Palette')
            local _Sample = v306:FindFirstChild('Sample')
            local _Saturation = v306:FindFirstChild('Saturation')

            _Palette.ZIndex = _Palette.ZIndex + u118 * 10
            _Sample.ZIndex = _Sample.ZIndex + u118 * 10
            _Saturation.ZIndex = _Saturation.ZIndex + u118 * 10

            local u310 = 0
            local u311 = 1
            local u312 = 1

            local function u314()
                local v313 = Color3.fromHSV(u310, u311, u312)

                _Sample.ImageColor3 = v313
                _Saturation.ImageColor3 = Color3.fromHSV(u310, 1, 1)

                pcall(u305, v313)
            end

            _Sample.ImageColor3 = Color3.fromHSV(u310, u311, u312)
            _Saturation.ImageColor3 = Color3.fromHSV(u310, 1, 1)

            local u315 = false
            local u316 = false

            _Palette.MouseEnter:Connect(function()
                u134.Draggable = false
                u315 = true
            end)
            _Palette.MouseLeave:Connect(function()
                u134.Draggable = true
                u315 = false
            end)
            _Saturation.MouseEnter:Connect(function()
                u134.Draggable = false
                u316 = true
            end)
            _Saturation.MouseLeave:Connect(function()
                u134.Draggable = true
                u316 = false
            end)

            local v317 = _Palette
            local u318 = _Palette.FindFirstChild(v317, 'Indicator')
            local v319 = _Saturation
            local u320 = _Saturation.FindFirstChild(v319, 'Indicator')

            u318.ZIndex = u318.ZIndex + u118 * 10
            u320.ZIndex = u320.ZIndex + u118 * 10

            local u321 = false

            _UserInputService.InputBegan:Connect(function(p322)
                if p322.UserInputType == Enum.UserInputType.MouseButton1 then
                    u321 = true

                    spawn(function()
                        while u321 and (u315 and not u132) do
                            local v323 = u109()
                            local v324 = _Palette.AbsoluteSize.X - (v323.X - _Palette.AbsolutePosition.X) + 1
                            local v325 = _Palette.AbsoluteSize.Y - (v323.Y - _Palette.AbsolutePosition.Y) + 1.5

                            Color3.fromHSV(v324 / 100, v325 / 100, 0)

                            u310 = v324 / 100
                            u311 = v325 / 100

                            u86(u318, {
                                Position = UDim2.new(0, math.abs(v324 - 100) - u318.AbsoluteSize.X / 2, 0, math.abs(v325 - 100) - u318.AbsoluteSize.Y / 2),
                            }, p131.tween_time)
                            u314()
                            _RunService.Heartbeat:Wait()
                        end
                        while u321 and (u316 and not u132) do
                            local v326 = u109()
                            local v327 = _Palette.AbsoluteSize.Y - (v326.Y - _Palette.AbsolutePosition.Y) + 1.5

                            u312 = v327 / 100

                            u86(u320, {
                                Position = UDim2.new(0, 0, 0, math.abs(v327 - 100)),
                            }, p131.tween_time)
                            u314()
                            _RunService.Heartbeat:Wait()
                        end
                    end)
                end
            end)
            _UserInputService.InputEnded:Connect(function(p328)
                if p328.UserInputType == Enum.UserInputType.MouseButton1 then
                    u321 = false
                end
            end)

            function v304.Set(_, p329)
                if typeof(p329) ~= 'Color3' or not p329 then
                    p329 = Color3.new(1, 1, 1)
                end

                local v330, _, _ = u99(p329.r * 255, p329.g * 255, p329.b * 255)

                _Sample.ImageColor3 = p329
                _Saturation.ImageColor3 = Color3.fromHSV(v330, 1, 1)

                pcall(u305, p329)
            end

            return v304, v306
        end
        function u178.AddConsole(_, p331)
            local v332 = (typeof(p331) ~= 'table' or not p331) and {
                readonly = true,
                full = false,
            } or p331
            local v333 = {
                y = tonumber(v332.y) or 200,
                source = v332.source or 'Logs',
                readonly = v332.readonly == true,
                full = v332.full == true,
            }
            local v334 = _Prefabs:FindFirstChild('Console'):Clone()

            v334.Parent = u183
            v334.ZIndex = v334.ZIndex + u118 * 10
            v334.Size = UDim2.new(1, 0, v333.full and 1 or 0, v333.y)

            local u335 = v334:GetChildren()[1]
            local _Source = u335:FindFirstChild('Source')
            local _Lines = u335:FindFirstChild('Lines')

            _Source.ZIndex = _Source.ZIndex + u118 * 10
            _Lines.ZIndex = _Lines.ZIndex + u118 * 10
            _Source.TextEditable = not v333.readonly

            local v338 = next
            local v339, v340 = _Source:GetChildren()
            local v341 = {}

            while true do
                local v342

                v340, v342 = v338(v339, v340)

                if v340 == nil then
                    break
                end

                v342.ZIndex = v342.ZIndex + u118 * 10 + 1
            end

            _Source.Comments.ZIndex = _Source.Comments.ZIndex + 1

            local u343 = {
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
            }
            local u344 = {
                'getrawmetatable',
                'newcclosure',
                'islclosure',
                'setclipboard',
                'game',
                'workspace',
                'script',
                'math',
                'string',
                'table',
                'print',
                'wait',
                'BrickColor',
                'Color3',
                'next',
                'pairs',
                'ipairs',
                'select',
                'unpack',
                'Instance',
                'Vector2',
                'Vector3',
                'CFrame',
                'Ray',
                'UDim2',
                'Enum',
                'assert',
                'error',
                'warn',
                'tick',
                'loadstring',
                '_G',
                'shared',
                'getfenv',
                'setfenv',
                'newproxy',
                'setmetatable',
                'getmetatable',
                'os',
                'debug',
                'pcall',
                'ypcall',
                'xpcall',
                'rawequal',
                'rawset',
                'rawget',
                'tonumber',
                'tostring',
                'type',
                'typeof',
                '_VERSION',
                'coroutine',
                'delay',
                'require',
                'spawn',
                'LoadLibrary',
                'settings',
                'stats',
                'time',
                'UserSettings',
                'version',
                'Axes',
                'ColorSequence',
                'Faces',
                'ColorSequenceKeypoint',
                'NumberRange',
                'NumberSequence',
                'NumberSequenceKeypoint',
                'gcinfo',
                'elapsedTime',
                'collectgarbage',
                'PhysicalProperties',
                'Rect',
                'Region3',
                'Region3int16',
                'UDim',
                'Vector2int16',
                'Vector3int16',
                'load',
                'fire',
                'Fire',
            }

            local function u355(p345, p346)
                local v347, v348, v349 = pairs(p346)
                local u350 = {}
                local u351 = {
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
                    ['%'] = true,
                    [';'] = true,
                    ['~'] = true,
                }

                while true do
                    local v352

                    v349, v352 = v347(v348, v349)

                    if v349 == nil then
                        break
                    end

                    u350[v352] = true
                end

                return p345:gsub('.', function(p353)
                    return u351[p353] ~= nil and ' ' or p353
                end):gsub('%S+', function(p354)
                    if u350[p354] == nil then
                        return (' '):rep(#p354)
                    else
                        return p354
                    end
                end)
            end
            local function u360(p356)
                local u357 = {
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
                    ['%'] = true,
                    [';'] = true,
                    ['~'] = true,
                }
                local u358 = ''

                p356:gsub('.', function(p359)
                    if u357[p359] == nil then
                        if p359 == '\n' then
                            u358 = u358 .. '\n'
                        elseif p359 == '\t' then
                            u358 = u358 .. '\t'
                        else
                            u358 = u358 .. ' '
                        end
                    else
                        u358 = u358 .. p359
                    end
                end)

                return u358
            end
            local function u365(p361)
                local u362 = ''
                local u363 = false

                p361:gsub('.', function(p364)
                    if u363 ~= false or p364 ~= '"' then
                        if u363 == true and p364 == '"' then
                            u363 = false
                        end
                    else
                        u363 = true
                    end
                    if u363 ~= false or p364 ~= '"' then
                        if p364 == '\n' then
                            u362 = u362 .. '\n'
                        elseif p364 == '\t' then
                            u362 = u362 .. '\t'
                        elseif u363 ~= true then
                            if u363 == false then
                                u362 = u362 .. ' '
                            end
                        else
                            u362 = u362 .. p364
                        end
                    else
                        u362 = u362 .. '"'
                    end
                end)

                return u362
            end
            local function u370(p366)
                local u367 = ''
                local u368 = false

                p366:gsub('.', function(p369)
                    if u368 ~= false or p369 ~= '[' then
                        if u368 == true and p369 == ']' then
                            u368 = false
                        end
                    else
                        u368 = true
                    end
                    if u368 ~= false or p369 ~= ']' then
                        if p369 == '\n' then
                            u367 = u367 .. '\n'
                        elseif p369 == '\t' then
                            u367 = u367 .. '\t'
                        elseif u368 ~= true then
                            if u368 == false then
                                u367 = u367 .. ' '
                            end
                        else
                            u367 = u367 .. p369
                        end
                    else
                        u367 = u367 .. ']'
                    end
                end)

                return u367
            end
            local function u377(p371)
                local u372 = ''

                p371:gsub('[^\r\n]+', function(p373)
                    local u374 = false
                    local u375 = 0

                    p373:gsub('.', function(p376)
                        u375 = u375 + 1

                        if p373:sub(u375, u375 + 1) == '--' then
                            u374 = true
                        end
                        if u374 ~= true then
                            u372 = u372 .. ' '
                        else
                            u372 = u372 .. p376
                        end
                    end)

                    u372 = u372
                end)

                return u372
            end
            local function u381(p378)
                local u379 = ''

                p378:gsub('.', function(p380)
                    if tonumber(p380) == nil then
                        if p380 == '\n' then
                            u379 = u379 .. '\n'
                        elseif p380 == '\t' then
                            u379 = u379 .. '\t'
                        else
                            u379 = u379 .. ' '
                        end
                    else
                        u379 = u379 .. p380
                    end
                end)

                return u379
            end
            local function v389(p382)
                if p382 == 'Text' then
                    _Source.Text = _Source.Text:gsub('\r', '')
                    _Source.Text = _Source.Text:gsub('\t', '      ')

                    local _Text = _Source.Text

                    _Source.Keywords.Text = u355(_Text, u343)
                    _Source.Globals.Text = u355(_Text, u344)
                    _Source.RemoteHighlight.Text = u355(_Text, {
                        'FireServer',
                        'fireServer',
                        'InvokeServer',
                        'invokeServer',
                    })
                    _Source.Tokens.Text = u360(_Text)
                    _Source.Numbers.Text = u381(_Text)
                    _Source.Strings.Text = u365(_Text)
                    _Source.Comments.Text = u377(_Text)

                    local u384 = 1

                    _Text:gsub('\n', function()
                        u384 = u384 + 1
                    end)

                    _Lines.Text = ''

                    local v385 = u384

                    for v386 = 1, u384 do
                        _Lines.Text = _Lines.Text .. v386 .. '\n'
                    end

                    u335.CanvasSize = UDim2.new(0, 0, v385 * 0.153846154, 0)
                end
                if p382 == 'Text' then
                    _Source.Text = _Source.Text:gsub('\r', '')
                    _Source.Text = _Source.Text:gsub('\t', '      ')

                    local _Text2 = _Source.Text

                    _Source.Info.Text = u370(_Text2)

                    local u388 = 1

                    _Text2:gsub('\n', function()
                        u388 = u388 + 1
                    end)

                    u335.CanvasSize = UDim2.new(0, 0, u388 * 0.153846154, 0)
                end
            end

            if v333.source ~= 'Lua' then
                if v333.source == 'Logs' then
                    _Lines.Visible = false

                    highlight_logs('Text')
                    _Source.Changed:Connect(highlight_logs)
                end
            else
                v389('Text')
                _Source.Changed:Connect(v389)
            end

            function v341.Set(_, p390)
                _Source.Text = tostring(p390)
            end
            function v341.Get(_)
                return _Source.Text
            end
            function v341.Log(_, p391)
                _Source.Text = _Source.Text .. '[*] ' .. tostring(p391) .. '\n'
            end

            return v341, v334
        end
        function u178.AddHorizontalAlignment(_)
            local v392 = {}
            local u393 = _Prefabs:FindFirstChild('HorizontalAlignment'):Clone()

            u393.Parent = u183

            function v392.AddButton(_, ...)
                local v394 = {
                    u178:AddButton(...),
                }

                if typeof(v394[1]) ~= 'table' then
                    local v395 = v394[1]

                    v395.Parent = u393

                    return v395
                end

                local v396 = v394[1]
                local v397 = v394[2]

                v397.Parent = u393

                return v396, v397
            end

            return v392, u393
        end
        function u178.AddFolder(_, p398)
            local v399 = {}
            local v400 = tostring(p398 or 'New Folder')
            local u401 = _Prefabs:FindFirstChild('Folder'):Clone()
            local v402 = u401
            local u403 = u401.FindFirstChild(v402, 'Button')
            local v404 = u401
            local u405 = u401.FindFirstChild(v404, 'Objects')
            local v406 = u403
            local u407 = u403.FindFirstChild(v406, 'Toggle')

            u401.ZIndex = u401.ZIndex + u118 * 10
            u403.ZIndex = u403.ZIndex + u118 * 10
            u405.ZIndex = u405.ZIndex + u118 * 10
            u407.ZIndex = u407.ZIndex + u118 * 10

            local v408 = u403
            local v409 = u403

            u403.GetChildren(v408)[1].ZIndex = u403.GetChildren(v409)[1].ZIndex + u118 * 10
            u401.Parent = u183
            u403.Text = '      ' .. v400

            spawn(function()
                while true do
                    if u403 and u403:GetChildren()[1] then
                        u403:GetChildren()[1].ImageColor3 = p131.main_color
                    end

                    _RunService.Heartbeat:Wait()
                end
            end)

            local function u415()
                local v410 = next
                local v411, v412 = u405:GetChildren()
                local v413 = 25

                while true do
                    local v414

                    v412, v414 = v410(v411, v412)

                    if v412 == nil then
                        break
                    end
                    if not v414:IsA('UIListLayout') then
                        v413 = v413 + v414.AbsoluteSize.Y + 5
                    end
                end

                return v413
            end

            local u416 = false

            u403.MouseButton1Click:Connect(function()
                if u416 then
                    u86(u407, {Rotation = 0}, p131.tween_time)

                    u405.Visible = false
                else
                    u86(u407, {Rotation = 90}, p131.tween_time)

                    u405.Visible = true
                end

                u416 = not u416
            end)
            spawn(function()
                while true do
                    u86(u401, {
                        Size = UDim2.new(1, 0, 0, u416 and u415() or 20),
                    }, p131.tween_time)
                    wait()
                end
            end)

            local v417 = next
            local v418 = u178
            local v419 = u401
            local u420 = u405
            local v421 = nil

            while true do
                local u422

                v421, u422 = v417(v418, v421)

                if v421 == nil then
                    break
                end

                v399[v421] = function(...)
                    local v423 = {
                        u422(...),
                    }

                    if typeof(v423[1]) ~= 'table' then
                        local v424 = v423[1]

                        v424.Parent = u420

                        return v424
                    end

                    local v425 = v423[1]
                    local v426 = v423[2]

                    v426.Parent = u420

                    return v425, v426
                end
            end

            return v399, v419
        end

        return u178, u183
    end

    local v427 = next
    local v428 = u134
    local v429, v430 = u134.GetDescendants(v428)
    local v431 = u134

    while true do
        local v432, v433 = v427(v429, v430)

        if v432 == nil then
            break
        end

        v430 = v432

        if u104(v433, 'ZIndex') then
            v433.ZIndex = v433.ZIndex + u118 * 10
        end
    end

    return v148, v431
end

return v119
