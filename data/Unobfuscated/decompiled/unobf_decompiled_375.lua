
game.CoreGui.TopBarApp.TopBarFrame.LeftFrame.Layout.VerticalAlignment = Enum.VerticalAlignment.Bottom

local _TweenService = game:GetService('TweenService')
local _HttpService = game:GetService('HttpService')

game:GetService('UserInputService')

if game.CoreGui:FindFirstChild('CHLibrary') then
    game.CoreGui:FindFirstChild('CHLibrary'):Destroy()
end

return {
    CreateWindow = function(_, p3)
        local v4 = 'rbxassetid://17267108755'
        local u5 = false
        local u6 = UDim2.new(0.5, 0, -1, 0)
        local u7 = false
        local _ScreenGui = Instance.new('ScreenGui')
        local _Frame = Instance.new('Frame')
        local _UIStroke = Instance.new('UIStroke')
        local _UICorner = Instance.new('UICorner')
        local _Frame2 = Instance.new('Frame')
        local _UICorner2 = Instance.new('UICorner')
        local _Frame3 = Instance.new('Frame')
        local _TextLabel = Instance.new('TextLabel')
        local _ImageButton = Instance.new('ImageButton')

        Instance.new('ImageButton')
        Instance.new('ImageButton')

        local _Frame4 = Instance.new('Frame')

        Instance.new('TextBox')

        local _Frame5 = Instance.new('Frame')
        local _Frame6 = Instance.new('Frame')
        local _UICorner3 = Instance.new('UICorner')
        local _Frame7 = Instance.new('Frame')

        Instance.new('Frame')
        Instance.new('Frame')

        local _ScrollingFrame = Instance.new('ScrollingFrame')
        local _UIPadding = Instance.new('UIPadding')
        local _UIListLayout = Instance.new('UIListLayout')
        local _LeftFrame = game.CoreGui.TopBarApp.TopBarFrame.LeftFrame
        local _ToggleGUIFrame = _LeftFrame:FindFirstChild('ToggleGUIFrame')

        if _ToggleGUIFrame then
            _ToggleGUIFrame:Destroy()
        end

        local _Frame8 = Instance.new('Frame')

        _Frame8.Name = 'ToggleGUIFrame'
        _Frame8.Size = UDim2.new(0, 32, 0, 32)
        _Frame8.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        _Frame8.BackgroundTransparency = 0.5
        _Frame8.BorderSizePixel = 0
        _Frame8.Parent = _LeftFrame

        local _UICorner4 = Instance.new('UICorner')

        _UICorner4.CornerRadius = UDim.new(0, 9)
        _UICorner4.Parent = _Frame8

        local _ImageButton2 = Instance.new('ImageButton')

        _ImageButton2.Size = UDim2.new(0, 32, 0, 32)
        _ImageButton2.BackgroundTransparency = 1
        _ImageButton2.Image = v4
        _ImageButton2.Parent = _Frame8

        _ImageButton2.MouseButton1Click:Connect(function()
            if u5 then
                _Frame:TweenPosition(u6, Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.5, true)

                _Frame8.BackgroundTransparency = 0.5
            else
                _Frame:TweenPosition(UDim2.new(0.5, 0, 0.5, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.5, true)

                _Frame8.BackgroundTransparency = 0.35
            end

            u5 = not u5
        end)

        _ScreenGui.Name = 'CHLibrary'
        _ScreenGui.Parent = game.CoreGui
        _ScreenGui.Enabled = true
        _Frame.Name = 'Main'
        _Frame.Parent = _ScreenGui
        _Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        _Frame.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
        _Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame.BorderSizePixel = 0
        _Frame.Position = UDim2.new(0.5, 0, -1, 0)
        _Frame.Size = UDim2.new(0, 363, 0, 229)
        _Frame.Active = true
        _Frame.Draggable = true
        _UIStroke.Parent = _Frame
        _UIStroke.Color = Color3.fromRGB(76, 76, 76)
        _UIStroke.Thickness = 1
        _UICorner.Parent = _Frame
        _Frame2.Name = 'TopBar'
        _Frame2.Parent = _Frame
        _Frame2.BackgroundColor3 = Color3.fromRGB(49, 49, 49)
        _Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame2.BorderSizePixel = 0
        _Frame2.Size = UDim2.new(0, 363, 0, 28)
        _UICorner2.Parent = _Frame2
        _Frame3.Name = 'TopBarExt'
        _Frame3.Parent = _Frame2
        _Frame3.BackgroundColor3 = Color3.fromRGB(49, 49, 49)
        _Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame3.BorderSizePixel = 0
        _Frame3.Position = UDim2.new(0, 0, 0.785714269, 0)
        _Frame3.Size = UDim2.new(0, 363, 0, 6)
        _TextLabel.Name = 'Title'
        _TextLabel.Parent = _Frame2
        _TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _TextLabel.BorderSizePixel = 0
        _TextLabel.Position = UDim2.new(0.0909090936, 0, 0, 0)
        _TextLabel.Size = UDim2.new(0, 181, 0, 28)
        _TextLabel.Font = Enum.Font.Gotham
        _TextLabel.Text = p3
        _TextLabel.TextColor3 = Color3.fromRGB(199, 199, 199)
        _TextLabel.TextSize = 14
        _TextLabel.TextXAlignment = Enum.TextXAlignment.Left

        local v30 = Color3.fromRGB(159, 159, 159)
        local v31 = Color3.fromRGB(199, 199, 199)

        _ImageButton.Name = 'TabHolderBtn'
        _ImageButton.Parent = _Frame2
        _ImageButton.Active = true
        _ImageButton.BackgroundColor3 = Color3.fromRGB(199, 199, 199)
        _ImageButton.BackgroundTransparency = 1
        _ImageButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _ImageButton.BorderSizePixel = 0
        _ImageButton.Position = UDim2.new(0.0192837473, 0, 0.178571433, 0)
        _ImageButton.Size = UDim2.new(0, 18, 0, 18)
        _ImageButton.Image = 'rbxassetid://17167622917'
        _ImageButton.ImageColor3 = Color3.fromRGB(199, 199, 199)

        local v32 = TweenInfo.new(0.2)
        local u33 = _TweenService:Create(_ImageButton, v32, {ImageColor3 = v30})
        local u34 = _TweenService:Create(_ImageButton, v32, {ImageColor3 = v31})

        _ImageButton.MouseButton1Click:Connect(function()
            u7 = not u7

            local v35 = u7 and UDim2.new(0, 119, 0, 199) or UDim2.new(0, 0, 0, 199)

            _TweenService:Create(_Frame6, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = v35}):Play()

            _ScrollingFrame.Visible = u7
            _Frame7.Visible = u7

            if u7 then
                u33:Play()
            else
                u34:Play()
            end
        end)

        _Frame4.Name = 'Line'
        _Frame4.Parent = _Frame2
        _Frame4.BackgroundColor3 = Color3.fromRGB(76, 76, 76)
        _Frame4.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame4.BorderSizePixel = 0
        _Frame4.Position = UDim2.new(0, 0, 1, 0)
        _Frame4.Size = UDim2.new(0, 363, 0, 1)
        _Frame5.Name = 'ElementsHolder'
        _Frame5.Parent = _Frame
        _Frame5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _Frame5.BackgroundTransparency = 1
        _Frame5.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame5.BorderSizePixel = 0
        _Frame5.Position = UDim2.new(0.0192837473, 0, 0.148471609, 0)
        _Frame5.Size = UDim2.new(0, 349, 0, 187)
        _Frame5.ClipsDescendants = true
        _Frame6.Name = 'TabHolder'
        _Frame6.Parent = _Frame
        _Frame6.BackgroundColor3 = Color3.fromRGB(49, 49, 49)
        _Frame6.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame6.BorderSizePixel = 0
        _Frame6.Position = UDim2.new(0, 0, 0.131004363, 0)
        _Frame6.Size = UDim2.new(0, 0, 0, 199)
        _Frame6.Visible = true
        _UICorner3.Parent = _Frame6
        _Frame7.Name = 'Line'
        _Frame7.Parent = _Frame6
        _Frame7.BackgroundColor3 = Color3.fromRGB(76, 76, 76)
        _Frame7.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame7.BorderSizePixel = 0
        _Frame7.Position = UDim2.new(1, 0, 0, 0)
        _Frame7.Size = UDim2.new(0, 1, 0, 199)
        _Frame7.Visible = false
        _ScrollingFrame.Name = 'Tabs'
        _ScrollingFrame.Parent = _Frame6
        _ScrollingFrame.Active = true
        _ScrollingFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _ScrollingFrame.BackgroundTransparency = 1
        _ScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _ScrollingFrame.BorderSizePixel = 0
        _ScrollingFrame.Position = UDim2.new(0.0252100844, 0, 0, 0)
        _ScrollingFrame.Size = UDim2.new(0, 113, 0, 194)
        _ScrollingFrame.ClipsDescendants = true
        _ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
        _ScrollingFrame.BottomImage = 'rbxasset://textures/ui/Scroll/scroll-bottom.png'
        _ScrollingFrame.CanvasPosition = Vector2.new(0, 0)
        _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0.5, 0)
        _ScrollingFrame.ElasticBehavior = Enum.ElasticBehavior.Never
        _ScrollingFrame.HorizontalScrollBarInset = Enum.ScrollBarInset.None
        _ScrollingFrame.MidImage = 'rbxasset://textures/ui/Scroll/scroll-middle.png'
        _ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(21, 21, 21)
        _ScrollingFrame.ScrollBarImageTransparency = 0
        _ScrollingFrame.ScrollBarThickness = 6
        _ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
        _ScrollingFrame.TopImage = 'rbxasset://textures/ui/Scroll/scroll-top.png'
        _ScrollingFrame.VerticalScrollBarInset = Enum.ScrollBarInset.None
        _ScrollingFrame.VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Right
        _ScrollingFrame.Visible = false
        _UIPadding.Parent = _ScrollingFrame
        _UIPadding.PaddingBottom = UDim.new(0, 2)
        _UIPadding.PaddingLeft = UDim.new(0, 5)
        _UIPadding.PaddingTop = UDim.new(0, 2)
        _UIListLayout.Parent = _ScrollingFrame
        _UIListLayout.Padding = UDim.new(0, 2)
        _UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder

        local v36 = {}
        local u37 = true
        local u38 = nil

        function v36.CreateTab(_, p39)
            local v40 = Color3.fromRGB(199, 199, 199)
            local u41 = Color3.fromRGB(138, 138, 138)
            local _TextButton = Instance.new('TextButton')
            local _Frame9 = Instance.new('Frame')
            local _ScrollingFrame2 = Instance.new('ScrollingFrame')
            local _UIListLayout2 = Instance.new('UIListLayout')
            local _UIPadding2 = Instance.new('UIPadding')

            _TextButton.Name = 'TabBtn'
            _TextButton.Parent = _ScrollingFrame
            _TextButton.Active = true
            _TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _TextButton.BackgroundTransparency = 1
            _TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _TextButton.BorderSizePixel = 0
            _TextButton.Size = UDim2.new(0, 99, 0, 20)
            _TextButton.Font = Enum.Font.Gotham
            _TextButton.Text = p39
            _TextButton.TextColor3 = Color3.fromRGB(138, 138, 138)
            _TextButton.TextSize = 13
            _TextButton.TextXAlignment = Enum.TextXAlignment.Left
            _Frame9.Name = 'Elements'
            _Frame9.Parent = _Frame5
            _Frame9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _Frame9.BackgroundTransparency = 1
            _Frame9.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _Frame9.BorderSizePixel = 0
            _Frame9.Size = UDim2.new(0, 349, 0, 187)
            _ScrollingFrame2.Name = 'Items'
            _ScrollingFrame2.Parent = _Frame9
            _ScrollingFrame2.Active = true
            _ScrollingFrame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _ScrollingFrame2.BackgroundTransparency = 1
            _ScrollingFrame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _ScrollingFrame2.BorderSizePixel = 0
            _ScrollingFrame2.Size = UDim2.new(0, 349, 0, 187)
            _ScrollingFrame2.ClipsDescendants = true
            _ScrollingFrame2.AutomaticCanvasSize = Enum.AutomaticSize.Y
            _ScrollingFrame2.BottomImage = 'rbxasset://textures/ui/Scroll/scroll-bottom.png'
            _ScrollingFrame2.CanvasPosition = Vector2.new(0, 0)
            _ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0.5, 0)
            _ScrollingFrame2.ElasticBehavior = Enum.ElasticBehavior.Never
            _ScrollingFrame2.HorizontalScrollBarInset = Enum.ScrollBarInset.None
            _ScrollingFrame2.MidImage = 'rbxasset://textures/ui/Scroll/scroll-middle.png'
            _ScrollingFrame2.ScrollBarImageColor3 = Color3.fromRGB(67, 67, 67)
            _ScrollingFrame2.ScrollBarImageTransparency = 0
            _ScrollingFrame2.ScrollBarThickness = 5
            _ScrollingFrame2.ScrollingDirection = Enum.ScrollingDirection.Y
            _ScrollingFrame2.TopImage = 'rbxasset://textures/ui/Scroll/scroll-top.png'
            _ScrollingFrame2.VerticalScrollBarInset = Enum.ScrollBarInset.None
            _ScrollingFrame2.VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Right
            _ScrollingFrame2.ScrollingEnabled = true
            _UIListLayout2.Parent = _ScrollingFrame2
            _UIListLayout2.Padding = UDim.new(0, 6)
            _UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
            _UIPadding2.Parent = _ScrollingFrame2
            _UIPadding2.PaddingBottom = UDim.new(0, 5)
            _UIPadding2.PaddingLeft = UDim.new(0, 5)
            _UIPadding2.PaddingTop = UDim.new(0, 5)

            local v47 = TweenInfo.new(0.2)
            local u48 = _TweenService:Create(_TextButton, v47, {TextColor3 = v40})
            local u49 = _TweenService:Create(_TextButton, v47, {TextColor3 = u41})

            if u37 then
                u37 = false
                _Frame9.Visible = true
                u38 = _TextButton

                u48:Play()
            else
                _Frame9.Visible = false
            end

            _TextButton.MouseButton1Click:Connect(function()
                if u38 then
                    u49:Play()
                end

                u48:Play()

                if u38 and u38 ~= _TextButton then
                    u38.TextColor3 = u41
                end

                u38 = _TextButton

                local v50 = next
                local v51, v52 = _Frame5:GetChildren()

                while true do
                    local v53

                    v52, v53 = v50(v51, v52)

                    if v52 == nil then
                        break
                    end

                    v53.Visible = false
                end

                _Frame9.Visible = true
            end)

            return {
                CreateSection = function(_, p54)
                    local _Frame10 = Instance.new('Frame')
                    local _TextLabel2 = Instance.new('TextLabel')
                    local _UIPadding3 = Instance.new('UIPadding')

                    _Frame10.Name = 'Section'
                    _Frame10.Parent = _ScrollingFrame2
                    _Frame10.BackgroundColor3 = Color3.fromRGB(49, 49, 49)
                    _Frame10.BackgroundTransparency = 1
                    _Frame10.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _Frame10.BorderSizePixel = 0
                    _Frame10.Position = UDim2.new(0, 0, 0.395480216, 0)
                    _Frame10.Size = UDim2.new(0, 331, 0, 25)
                    _TextLabel2.Name = 'SectionText'
                    _TextLabel2.Parent = _Frame10
                    _TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel2.BackgroundTransparency = 1
                    _TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _TextLabel2.BorderSizePixel = 0
                    _TextLabel2.Size = UDim2.new(0, 331, 0, 25)
                    _TextLabel2.Font = Enum.Font.Gotham
                    _TextLabel2.Text = p54
                    _TextLabel2.TextColor3 = Color3.fromRGB(199, 199, 199)
                    _TextLabel2.TextSize = 13
                    _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
                    _UIPadding3.Parent = _TextLabel2
                    _UIPadding3.PaddingLeft = UDim.new(0, 2)
                end,
                CreateButton = function(_, p58, p59)
                    local u60 = p59 or function() end
                    local v61 = Color3.fromRGB(55, 55, 55)
                    local v62 = Color3.fromRGB(49, 49, 49)
                    local _Frame11 = Instance.new('Frame')
                    local _UICorner5 = Instance.new('UICorner')
                    local _UIStroke2 = Instance.new('UIStroke')
                    local _TextButton2 = Instance.new('TextButton')

                    _Frame11.Name = 'Button'
                    _Frame11.Parent = _ScrollingFrame2
                    _Frame11.BackgroundColor3 = Color3.fromRGB(49, 49, 49)
                    _Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _Frame11.BorderSizePixel = 0
                    _Frame11.Position = UDim2.new(0, 0, 0.395480216, 0)
                    _Frame11.Size = UDim2.new(0, 331, 0, 25)
                    _UICorner5.Parent = _Frame11
                    _UICorner5.CornerRadius = UDim.new(0, 6)
                    _UIStroke2.Parent = _Frame11
                    _UIStroke2.Color = Color3.fromRGB(76, 76, 76)
                    _UIStroke2.Thickness = 1
                    _TextButton2.Name = 'ButtonBtn'
                    _TextButton2.Parent = _Frame11
                    _TextButton2.Active = true
                    _TextButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextButton2.BackgroundTransparency = 1
                    _TextButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _TextButton2.BorderSizePixel = 0
                    _TextButton2.Size = UDim2.new(0, 331, 0, 25)
                    _TextButton2.Font = Enum.Font.Gotham
                    _TextButton2.Text = p58
                    _TextButton2.TextColor3 = Color3.fromRGB(199, 199, 199)
                    _TextButton2.TextSize = 14

                    local v67 = TweenInfo.new(0.2)
                    local u68 = _TweenService:Create(_Frame11, v67, {BackgroundColor3 = v61})
                    local u69 = _TweenService:Create(_Frame11, v67, {BackgroundColor3 = v62})

                    _TextButton2.MouseButton1Click:Connect(function()
                        u68:Play()
                        wait(0.1)
                        u69:Play()
                        u60()
                    end)
                end,
                CreateToggle = function(_, p70, p71)
                    local u72 = p71 or function() end
                    local u73 = false
                    local u74 = false
                    local v75 = Color3.fromRGB(55, 55, 55)
                    local v76 = Color3.fromRGB(49, 49, 49)
                    local v77 = Color3.fromRGB(199, 199, 199)
                    local v78 = Color3.fromRGB(95, 95, 95)
                    local _Frame12 = Instance.new('Frame')
                    local _UICorner6 = Instance.new('UICorner')
                    local _UIStroke3 = Instance.new('UIStroke')
                    local _TextLabel3 = Instance.new('TextLabel')
                    local _UIPadding4 = Instance.new('UIPadding')
                    local _Frame13 = Instance.new('Frame')
                    local _UICorner7 = Instance.new('UICorner')
                    local _UIStroke4 = Instance.new('UIStroke')
                    local _TextButton3 = Instance.new('TextButton')
                    local _UIGradient = Instance.new('UIGradient')

                    _Frame12.Name = 'Toggle'
                    _Frame12.Parent = _ScrollingFrame2
                    _Frame12.BackgroundColor3 = Color3.fromRGB(49, 49, 49)
                    _Frame12.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _Frame12.BorderSizePixel = 0
                    _Frame12.Size = UDim2.new(0, 331, 0, 29)
                    _UICorner6.Parent = _Frame12
                    _UICorner6.CornerRadius = UDim.new(0, 6)
                    _UIStroke3.Parent = _Frame12
                    _UIStroke3.Color = Color3.fromRGB(76, 76, 76)
                    _UIStroke3.Thickness = 1
                    _TextLabel3.Name = 'ToggleText'
                    _TextLabel3.Parent = _Frame12
                    _TextLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel3.BackgroundTransparency = 1
                    _TextLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _TextLabel3.BorderSizePixel = 0
                    _TextLabel3.Size = UDim2.new(0, 276, 0, 29)
                    _TextLabel3.Font = Enum.Font.Gotham
                    _TextLabel3.Text = p70
                    _TextLabel3.TextColor3 = Color3.fromRGB(199, 199, 199)
                    _TextLabel3.TextSize = 14
                    _TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
                    _UIPadding4.Parent = _TextLabel3
                    _UIPadding4.PaddingLeft = UDim.new(0, 8)
                    _Frame13.Name = 'Toggler'
                    _Frame13.Parent = _Frame12
                    _Frame13.BackgroundColor3 = Color3.fromRGB(95, 95, 95)
                    _Frame13.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _Frame13.BorderSizePixel = 0
                    _Frame13.Position = UDim2.new(0.924471319, 0, 0.137931034, 0)
                    _Frame13.Size = UDim2.new(0, 20, 0, 20)
                    _UICorner7.Parent = _Frame13
                    _UICorner7.CornerRadius = UDim.new(0, 6)
                    _UIStroke4.Parent = _Frame13
                    _UIStroke4.Color = Color3.fromRGB(76, 76, 76)
                    _UIStroke4.Thickness = 1
                    _TextButton3.Name = 'TogglerBtn'
                    _TextButton3.Parent = _Frame13
                    _TextButton3.Active = true
                    _TextButton3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextButton3.BackgroundTransparency = 1
                    _TextButton3.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _TextButton3.BorderSizePixel = 0
                    _TextButton3.Size = UDim2.new(0, 20, 0, 20)
                    _TextButton3.Font = Enum.Font.SourceSans
                    _TextButton3.Text = ''
                    _TextButton3.TextSize = 14
                    _UIGradient.Parent = _Frame13
                    _UIGradient.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(213, 213, 213)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(154, 154, 154)),
                    })
                    _UIGradient.Rotation = 55

                    local v89 = TweenInfo.new(0.2)
                    local u90 = _TweenService:Create(_Frame13, v89, {BackgroundColor3 = v77})
                    local u91 = _TweenService:Create(_Frame13, v89, {BackgroundColor3 = v78})
                    local u92 = _TweenService:Create(_Frame12, v89, {BackgroundColor3 = v75})
                    local u93 = _TweenService:Create(_Frame12, v89, {BackgroundColor3 = v76})

                    _TextButton3.MouseButton1Click:Connect(function()
                        if u74 == false then
                            if u73 ~= false then
                                if u73 == true then
                                    u74 = true

                                    u93:Play()
                                    u91:Play()

                                    u74 = false
                                    u73 = false

                                    pcall(u72, u73)
                                end
                            else
                                u74 = true

                                u92:Play()
                                u90:Play()

                                u74 = false
                                u73 = true

                                pcall(u72, u73)
                            end
                        end
                    end)
                end,
                CreateSlider = function(_, p94, p95, p96, p97)
                    local v98 = Color3.fromRGB(55, 55, 55)
                    local v99 = Color3.fromRGB(49, 49, 49)
                    local _Frame14 = Instance.new('Frame')
                    local _UICorner8 = Instance.new('UICorner')
                    local _UIStroke5 = Instance.new('UIStroke')
                    local _TextLabel4 = Instance.new('TextLabel')
                    local _UIPadding5 = Instance.new('UIPadding')
                    local _Frame15 = Instance.new('Frame')
                    local _UICorner9 = Instance.new('UICorner')
                    local _UIStroke6 = Instance.new('UIStroke')
                    local _TextButton4 = Instance.new('TextButton')
                    local _Frame16 = Instance.new('Frame')
                    local _UICorner10 = Instance.new('UICorner')
                    local _TextLabel5 = Instance.new('TextLabel')

                    _Frame14.Name = 'Slider'
                    _Frame14.Parent = _ScrollingFrame2
                    _Frame14.BackgroundColor3 = Color3.fromRGB(49, 49, 49)
                    _Frame14.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _Frame14.BorderSizePixel = 0
                    _Frame14.Size = UDim2.new(0, 331, 0, 29)
                    _UICorner8.Parent = _Frame14
                    _UICorner8.CornerRadius = UDim.new(0, 6)
                    _UIStroke5.Parent = _Frame14
                    _UIStroke5.Color = Color3.fromRGB(76, 76, 76)
                    _UIStroke5.Thickness = 1
                    _TextLabel4.Name = 'SliderText'
                    _TextLabel4.Parent = _Frame14
                    _TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel4.BackgroundTransparency = 1
                    _TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _TextLabel4.BorderSizePixel = 0
                    _TextLabel4.Size = UDim2.new(0, 152, 0, 29)
                    _TextLabel4.Font = Enum.Font.Gotham
                    _TextLabel4.Text = p94
                    _TextLabel4.TextColor3 = Color3.fromRGB(199, 199, 199)
                    _TextLabel4.TextSize = 14
                    _TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
                    _UIPadding5.Parent = _TextLabel4
                    _UIPadding5.PaddingLeft = UDim.new(0, 8)
                    _Frame15.Name = 'SliderHolder'
                    _Frame15.Parent = _Frame14
                    _Frame15.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
                    _Frame15.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _Frame15.BorderSizePixel = 0
                    _Frame15.Position = UDim2.new(0.555891216, 0, 0.37931034, 0)
                    _Frame15.Size = UDim2.new(0, 142, 0, 6)
                    _UICorner9.Parent = _Frame15
                    _UICorner9.CornerRadius = UDim.new(0, 6)
                    _UIStroke6.Parent = _Frame15
                    _UIStroke6.Color = Color3.fromRGB(76, 76, 76)
                    _UIStroke6.Thickness = 1
                    _TextButton4.Name = 'SliderBtn'
                    _TextButton4.Parent = _Frame15
                    _TextButton4.Active = true
                    _TextButton4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextButton4.BackgroundTransparency = 1
                    _TextButton4.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _TextButton4.BorderSizePixel = 0
                    _TextButton4.Size = UDim2.new(0, 142, 0, 6)
                    _TextButton4.Font = Enum.Font.SourceSans
                    _TextButton4.Text = ''
                    _TextButton4.TextSize = 14
                    _Frame16.Name = 'SliderInner'
                    _Frame16.Parent = _TextButton4
                    _Frame16.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
                    _Frame16.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _Frame16.BorderSizePixel = 0
                    _Frame16.Size = UDim2.new(0, 0, 0, 6)
                    _UICorner10.Parent = _Frame16
                    _UICorner10.CornerRadius = UDim.new(0, 6)
                    _TextLabel5.Name = 'SliderValue'
                    _TextLabel5.Parent = _Frame14
                    _TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel5.BackgroundTransparency = 1
                    _TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _TextLabel5.BorderSizePixel = 0
                    _TextLabel5.Position = UDim2.new(0.395770401, 0, 0, 0)
                    _TextLabel5.Size = UDim2.new(0, 41, 0, 29)
                    _TextLabel5.Font = Enum.Font.Gotham
                    _TextLabel5.Text = p95
                    _TextLabel5.TextColor3 = Color3.fromRGB(199, 199, 199)
                    _TextLabel5.TextSize = 12
                    _TextLabel5.TextXAlignment = Enum.TextXAlignment.Right

                    local v112 = TweenInfo.new(0.2)
                    local u113 = _TweenService:Create(_Frame14, v112, {BackgroundColor3 = v98})
                    local u114 = _TweenService:Create(_Frame14, v112, {BackgroundColor3 = v99})
                    local u115 = false

                    _TextButton4.InputBegan:Connect(function(p116)
                        if p116.UserInputType == Enum.UserInputType.Touch or p116.UserInputType == Enum.UserInputType.MouseButton1 then
                            u115 = true

                            u113:Play()
                        end
                    end)
                    game:GetService('UserInputService').InputEnded:Connect(function(p117)
                        if p117.UserInputType == Enum.UserInputType.Touch or p117.UserInputType == Enum.UserInputType.MouseButton1 then
                            u115 = false

                            u114:Play()
                        end
                    end)
                    game:GetService('RunService').RenderStepped:Connect(function()
                        if u115 then
                            local v118 = game:GetService('UserInputService'):GetMouseLocation()
                            local _AbsolutePosition = _TextButton4.AbsolutePosition
                            local _X = _TextButton4.AbsoluteSize.X
                            local v121 = math.clamp(v118.X - _AbsolutePosition.X, 0, _X)

                            _Frame16.Size = UDim2.new(0, v121, 1, 0)

                            local v122 = v121 / _X
                            local v123 = p95 + (p96 - p95) * v122

                            _TextLabel5.Text = tostring(math.floor(v123 + 0.5))

                            p97(v123)
                        end
                    end)
                end,
                CreateBox = function(_, p124, p125)
                    local v126 = Color3.fromRGB(55, 55, 55)
                    local v127 = Color3.fromRGB(49, 49, 49)
                    local _Frame17 = Instance.new('Frame')
                    local _UICorner11 = Instance.new('UICorner')
                    local _UIStroke7 = Instance.new('UIStroke')
                    local _TextLabel6 = Instance.new('TextLabel')
                    local _UIPadding6 = Instance.new('UIPadding')
                    local _Frame18 = Instance.new('Frame')
                    local _UICorner12 = Instance.new('UICorner')
                    local _UIStroke8 = Instance.new('UIStroke')
                    local _TextBox = Instance.new('TextBox')

                    _Frame17.Name = 'Box'
                    _Frame17.Parent = _ScrollingFrame2
                    _Frame17.BackgroundColor3 = Color3.fromRGB(49, 49, 49)
                    _Frame17.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _Frame17.BorderSizePixel = 0
                    _Frame17.Size = UDim2.new(0, 331, 0, 29)
                    _UICorner11.Parent = _Frame17
                    _UICorner11.CornerRadius = UDim.new(0, 6)
                    _UIStroke7.Parent = _Frame17
                    _UIStroke7.Color = Color3.fromRGB(76, 76, 76)
                    _UIStroke7.Thickness = 1
                    _TextLabel6.Name = 'BoxText'
                    _TextLabel6.Parent = _Frame17
                    _TextLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel6.BackgroundTransparency = 1
                    _TextLabel6.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _TextLabel6.BorderSizePixel = 0
                    _TextLabel6.Size = UDim2.new(0, 228, 0, 29)
                    _TextLabel6.Font = Enum.Font.Gotham
                    _TextLabel6.Text = p124
                    _TextLabel6.TextColor3 = Color3.fromRGB(199, 199, 199)
                    _TextLabel6.TextSize = 14
                    _TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
                    _UIPadding6.Parent = _TextLabel6
                    _UIPadding6.PaddingLeft = UDim.new(0, 8)
                    _Frame18.Name = 'BoxHolder'
                    _Frame18.Parent = _Frame17
                    _Frame18.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
                    _Frame18.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _Frame18.BorderSizePixel = 0
                    _Frame18.Position = UDim2.new(0.725075543, 0, 0.137931034, 0)
                    _Frame18.Size = UDim2.new(0, 86, 0, 20)
                    _UICorner12.Parent = _Frame18
                    _UICorner12.CornerRadius = UDim.new(0, 6)
                    _UIStroke8.Parent = _Frame18
                    _UIStroke8.Color = Color3.fromRGB(76, 76, 76)
                    _UIStroke8.Thickness = 1
                    _TextBox.Parent = _Frame18
                    _TextBox.Active = true
                    _TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextBox.BackgroundTransparency = 1
                    _TextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _TextBox.BorderSizePixel = 0
                    _TextBox.CursorPosition = -1
                    _TextBox.Size = UDim2.new(0, 86, 0, 20)
                    _TextBox.Font = Enum.Font.Gotham
                    _TextBox.PlaceholderColor3 = Color3.fromRGB(199, 199, 199)
                    _TextBox.PlaceholderText = '...'
                    _TextBox.Text = ''
                    _TextBox.TextColor3 = Color3.fromRGB(199, 199, 199)
                    _TextBox.TextSize = 12

                    local v137 = TweenInfo.new(0.2)
                    local u138 = _TweenService:Create(_Frame17, v137, {BackgroundColor3 = v126})
                    local u139 = _TweenService:Create(_Frame17, v137, {BackgroundColor3 = v127})

                    _TextBox.FocusLost:Connect(function()
                        p125(_TextBox.Text)
                        u139:Play()
                    end)
                    _TextBox.Focused:Connect(function()
                        u138:Play()
                    end)
                end,
                CreateDropdown = function(_, p140, p141, p142)
                    local _Frame19 = Instance.new('Frame')

                    _Frame19.Name = 'Dropdown'
                    _Frame19.Parent = _ScrollingFrame2
                    _Frame19.BackgroundColor3 = Color3.fromRGB(49, 49, 49)
                    _Frame19.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _Frame19.BorderSizePixel = 0
                    _Frame19.Position = UDim2.new(0, 0, 0.401129931, 0)
                    _Frame19.Size = UDim2.new(0, 331, 0, 29)

                    local _UICorner13 = Instance.new('UICorner')

                    _UICorner13.Parent = _Frame19
                    _UICorner13.CornerRadius = UDim.new(0, 6)

                    local _UIStroke9 = Instance.new('UIStroke')

                    _UIStroke9.Parent = _Frame19
                    _UIStroke9.Color = Color3.fromRGB(76, 76, 76)
                    _UIStroke9.Thickness = 1

                    local _Frame20 = Instance.new('Frame')

                    _Frame20.Name = 'A_DropdownMainHolder'
                    _Frame20.Parent = _Frame19
                    _Frame20.BackgroundColor3 = Color3.fromRGB(49, 49, 49)
                    _Frame20.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _Frame20.BorderSizePixel = 0
                    _Frame20.Position = UDim2.new(-0.0755287036, 0, 0, 0)
                    _Frame20.Size = UDim2.new(0, 331, 0, 29)

                    local _UICorner14 = Instance.new('UICorner')

                    _UICorner14.Parent = _Frame20
                    _UICorner14.CornerRadius = UDim.new(0, 6)

                    local _UIStroke10 = Instance.new('UIStroke')

                    _UIStroke10.Parent = _Frame20
                    _UIStroke10.Color = Color3.fromRGB(76, 76, 76)
                    _UIStroke10.Thickness = 1

                    local _TextLabel7 = Instance.new('TextLabel')

                    _TextLabel7.Name = 'DropdownText'
                    _TextLabel7.Parent = _Frame20
                    _TextLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel7.BackgroundTransparency = 1
                    _TextLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _TextLabel7.BorderSizePixel = 0
                    _TextLabel7.Size = UDim2.new(0, 172, 0, 29)
                    _TextLabel7.Font = Enum.Font.Gotham
                    _TextLabel7.Text = p140
                    _TextLabel7.TextColor3 = Color3.fromRGB(199, 199, 199)
                    _TextLabel7.TextSize = 14
                    _TextLabel7.TextXAlignment = Enum.TextXAlignment.Left

                    local _UIPadding7 = Instance.new('UIPadding')

                    _UIPadding7.Parent = _TextLabel7
                    _UIPadding7.PaddingLeft = UDim.new(0, 8)

                    local _ImageButton3 = Instance.new('ImageButton')

                    _ImageButton3.Name = 'DropdownBtn'
                    _ImageButton3.Parent = _Frame20
                    _ImageButton3.Active = true
                    _ImageButton3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _ImageButton3.BackgroundTransparency = 1
                    _ImageButton3.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _ImageButton3.BorderSizePixel = 0
                    _ImageButton3.Position = UDim2.new(0.924471319, 0, 0.206896558, 0)
                    _ImageButton3.Size = UDim2.new(0, 17, 0, 17)
                    _ImageButton3.Image = 'rbxassetid://17251687270'
                    _ImageButton3.ImageColor3 = Color3.fromRGB(199, 199, 199)

                    local _TextLabel8 = Instance.new('TextLabel')

                    _TextLabel8.Name = 'SelectedOption'
                    _TextLabel8.Parent = _Frame20
                    _TextLabel8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel8.BackgroundTransparency = 1
                    _TextLabel8.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _TextLabel8.BorderSizePixel = 0
                    _TextLabel8.Position = UDim2.new(0.555891216, 0, 0.206896558, 0)
                    _TextLabel8.Size = UDim2.new(0, 114, 0, 17)
                    _TextLabel8.Font = Enum.Font.Gotham
                    _TextLabel8.Text = '...'
                    _TextLabel8.TextColor3 = Color3.fromRGB(199, 199, 199)
                    _TextLabel8.TextSize = 14
                    _TextLabel8.TextXAlignment = Enum.TextXAlignment.Right

                    local _Frame21 = Instance.new('Frame')

                    _Frame21.Name = 'B_DropdownItemsHolder'
                    _Frame21.Parent = _Frame19
                    _Frame21.BackgroundColor3 = Color3.fromRGB(49, 49, 49)
                    _Frame21.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _Frame21.BorderSizePixel = 0
                    _Frame21.Position = UDim2.new(0, 0, 0.243697479, 0)
                    _Frame21.Size = UDim2.new(0, 331, 0, 90)
                    _Frame21.Visible = false

                    local _UICorner15 = Instance.new('UICorner')

                    _UICorner15.Parent = _Frame21
                    _UICorner15.CornerRadius = UDim.new(0, 6)

                    local _UIStroke11 = Instance.new('UIStroke')

                    _UIStroke11.Parent = _Frame21
                    _UIStroke11.Color = Color3.fromRGB(76, 76, 76)
                    _UIStroke11.Thickness = 1

                    local _ScrollingFrame3 = Instance.new('ScrollingFrame')

                    _ScrollingFrame3.Name = 'DropdownOptions'
                    _ScrollingFrame3.Parent = _Frame21
                    _ScrollingFrame3.Active = true
                    _ScrollingFrame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _ScrollingFrame3.BackgroundTransparency = 1
                    _ScrollingFrame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _ScrollingFrame3.BorderSizePixel = 0
                    _ScrollingFrame3.Position = UDim2.new(0.0181268882, 0, 0.0666666701, 0)
                    _ScrollingFrame3.Size = UDim2.new(0, 320, 0, 78)
                    _ScrollingFrame3.ClipsDescendants = true
                    _ScrollingFrame3.AutomaticCanvasSize = Enum.AutomaticSize.Y
                    _ScrollingFrame3.BottomImage = 'rbxasset://textures/ui/Scroll/scroll-bottom.png'
                    _ScrollingFrame3.CanvasPosition = Vector2.new(0, 0)
                    _ScrollingFrame3.CanvasSize = UDim2.new(0, 0, 0.5, 0)
                    _ScrollingFrame3.ElasticBehavior = Enum.ElasticBehavior.Never
                    _ScrollingFrame3.HorizontalScrollBarInset = Enum.ScrollBarInset.None
                    _ScrollingFrame3.MidImage = 'rbxasset://textures/ui/Scroll/scroll-middle.png'
                    _ScrollingFrame3.ScrollBarImageColor3 = Color3.fromRGB(109, 109, 109)
                    _ScrollingFrame3.ScrollBarImageTransparency = 0
                    _ScrollingFrame3.ScrollBarThickness = 5
                    _ScrollingFrame3.ScrollingDirection = Enum.ScrollingDirection.Y
                    _ScrollingFrame3.TopImage = 'rbxasset://textures/ui/Scroll/scroll-top.png'
                    _ScrollingFrame3.VerticalScrollBarInset = Enum.ScrollBarInset.None
                    _ScrollingFrame3.VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Right

                    local _UIListLayout3 = Instance.new('UIListLayout')

                    _UIListLayout3.Parent = _ScrollingFrame3
                    _UIListLayout3.Padding = UDim.new(0, 6)
                    _UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder

                    local _UIPadding8 = Instance.new('UIPadding')

                    _UIPadding8.Parent = _ScrollingFrame3
                    _UIPadding8.PaddingBottom = UDim.new(0, 3)
                    _UIPadding8.PaddingLeft = UDim.new(0, 3)
                    _UIPadding8.PaddingTop = UDim.new(0, 3)

                    local _UIListLayout4 = Instance.new('UIListLayout')

                    _UIListLayout4.Parent = _Frame19
                    _UIListLayout4.SortOrder = Enum.SortOrder.Name

                    local u160 = false

                    local function u165()
                        u160 = not u160

                        local v161 = u160 and UDim2.new(0, 331, 0, 119) or UDim2.new(0, 331, 0, 29)
                        local v162 = u160 and -90 or 0
                        local v163 = _TweenService:Create(_Frame19, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = v161})
                        local v164 = _TweenService:Create(_ImageButton3, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Rotation = v162})

                        if u160 then
                            v163:Play()
                            v164:Play()
                            v163.Completed:Wait()

                            _Frame21.Visible = true
                        else
                            _Frame21.Visible = false

                            v163:Play()
                            v164:Play()
                        end
                    end

                    _ImageButton3.MouseButton1Click:Connect(u165)

                    local v166, v167, v168 = ipairs(p141)

                    while true do
                        local u169

                        v168, u169 = v166(v167, v168)

                        if v168 == nil then
                            break
                        end

                        local _Frame22 = Instance.new('Frame')

                        _Frame22.Name = 'OptionBtnHolder'
                        _Frame22.Parent = _ScrollingFrame3
                        _Frame22.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
                        _Frame22.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        _Frame22.BorderSizePixel = 0
                        _Frame22.Size = UDim2.new(0, 305, 0, 25)

                        local _UICorner16 = Instance.new('UICorner')

                        _UICorner16.Parent = _Frame22
                        _UICorner16.CornerRadius = UDim.new(0, 6)

                        local _TextButton5 = Instance.new('TextButton')

                        _TextButton5.Name = 'OptionBtn'
                        _TextButton5.Parent = _Frame22
                        _TextButton5.Active = true
                        _TextButton5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                        _TextButton5.BackgroundTransparency = 1
                        _TextButton5.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        _TextButton5.BorderSizePixel = 0
                        _TextButton5.Size = UDim2.new(0, 305, 0, 25)
                        _TextButton5.Font = Enum.Font.Gotham
                        _TextButton5.Text = u169
                        _TextButton5.TextColor3 = Color3.fromRGB(199, 199, 199)
                        _TextButton5.TextSize = 14

                        local _UIStroke12 = Instance.new('UIStroke')

                        _UIStroke12.Parent = _Frame22
                        _UIStroke12.Color = Color3.fromRGB(76, 76, 76)
                        _UIStroke12.Thickness = 1

                        _TextButton5.MouseButton1Click:Connect(function()
                            _TextLabel8.Text = u169

                            p142(u169)
                            u165()
                        end)
                    end
                end,
                CreateColorPicker = function(_, p174, _)
                    local _Frame23 = Instance.new('Frame')
                    local _UICorner17 = Instance.new('UICorner')
                    local _UIStroke13 = Instance.new('UIStroke')
                    local _Frame24 = Instance.new('Frame')
                    local _UICorner18 = Instance.new('UICorner')
                    local _UIStroke14 = Instance.new('UIStroke')
                    local _TextLabel9 = Instance.new('TextLabel')
                    local _UIPadding9 = Instance.new('UIPadding')
                    local _ImageButton4 = Instance.new('ImageButton')
                    local _UICorner19 = Instance.new('UICorner')
                    local _Frame25 = Instance.new('Frame')
                    local _UICorner20 = Instance.new('UICorner')
                    local _UIStroke15 = Instance.new('UIStroke')
                    local _ImageButton5 = Instance.new('ImageButton')
                    local _UICorner21 = Instance.new('UICorner')
                    local _ImageLabel = Instance.new('ImageLabel')
                    local _ImageButton6 = Instance.new('ImageButton')
                    local _UICorner22 = Instance.new('UICorner')
                    local _UIGradient2 = Instance.new('UIGradient')
                    local _ImageLabel2 = Instance.new('ImageLabel')
                    local _TextLabel10 = Instance.new('TextLabel')
                    local _TextLabel11 = Instance.new('TextLabel')
                    local _TextLabel12 = Instance.new('TextLabel')
                    local _UIListLayout5 = Instance.new('UIListLayout')

                    _Frame23.Name = 'ColorPicker'
                    _Frame23.Parent = _ScrollingFrame2
                    _Frame23.BackgroundColor3 = Color3.fromRGB(49, 49, 49)
                    _Frame23.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _Frame23.BorderSizePixel = 0
                    _Frame23.Position = UDim2.new(0, 0, 0.254237294, 0)
                    _Frame23.Size = UDim2.new(0, 331, 0, 29)
                    _UICorner17.Parent = _Frame23
                    _UICorner17.CornerRadius = UDim.new(0, 6)
                    _UIStroke13.Parent = _Frame23
                    _UIStroke13.Color = Color3.fromRGB(76, 76, 76)
                    _UIStroke13.Thickness = 1
                    _Frame24.Name = 'A_DropdownMainHolder'
                    _Frame24.Parent = _Frame23
                    _Frame24.BackgroundColor3 = Color3.fromRGB(49, 49, 49)
                    _Frame24.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _Frame24.BorderSizePixel = 0
                    _Frame24.Position = UDim2.new(-0.0755287036, 0, 0, 0)
                    _Frame24.Size = UDim2.new(0, 331, 0, 29)
                    _UICorner18.Parent = _Frame24
                    _UICorner18.CornerRadius = UDim.new(0, 6)
                    _UIStroke14.Parent = _Frame24
                    _UIStroke14.Color = Color3.fromRGB(76, 76, 76)
                    _UIStroke14.Thickness = 1
                    _TextLabel9.Name = 'DropdownText'
                    _TextLabel9.Parent = _Frame24
                    _TextLabel9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel9.BackgroundTransparency = 1
                    _TextLabel9.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _TextLabel9.BorderSizePixel = 0
                    _TextLabel9.Size = UDim2.new(0, 172, 0, 29)
                    _TextLabel9.Font = Enum.Font.Gotham
                    _TextLabel9.Text = p174
                    _TextLabel9.TextColor3 = Color3.fromRGB(199, 199, 199)
                    _TextLabel9.TextSize = 14
                    _TextLabel9.TextXAlignment = Enum.TextXAlignment.Left
                    _UIPadding9.Parent = _TextLabel9
                    _UIPadding9.PaddingLeft = UDim.new(0, 8)
                    _ImageButton4.Name = 'ColorBtn'
                    _ImageButton4.Parent = _Frame24
                    _ImageButton4.Active = true
                    _ImageButton4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _ImageButton4.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _ImageButton4.BorderSizePixel = 0
                    _ImageButton4.Position = UDim2.new(0.882175207, 0, 0.138034165, 0)
                    _ImageButton4.Size = UDim2.new(0, 31, 0, 19)
                    _UICorner19.Parent = _ImageButton4
                    _UICorner19.CornerRadius = UDim.new(0, 6)
                    _Frame25.Name = 'B_DropdownItemsHolder'
                    _Frame25.Parent = _Frame23
                    _Frame25.BackgroundColor3 = Color3.fromRGB(49, 49, 49)
                    _Frame25.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _Frame25.BorderSizePixel = 0
                    _Frame25.Position = UDim2.new(0, 0, 0.243697479, 0)
                    _Frame25.Size = UDim2.new(0, 331, 0, 116)
                    _Frame25.Visible = false
                    _UICorner20.Parent = _Frame25
                    _UICorner20.CornerRadius = UDim.new(0, 6)
                    _UIStroke15.Parent = _Frame25
                    _UIStroke15.Color = Color3.fromRGB(76, 76, 76)
                    _UIStroke15.Thickness = 1
                    _ImageButton5.Name = 'ColourWheel'
                    _ImageButton5.Parent = _Frame25
                    _ImageButton5.Active = true
                    _ImageButton5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _ImageButton5.BackgroundTransparency = 1
                    _ImageButton5.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _ImageButton5.BorderSizePixel = 0
                    _ImageButton5.Position = UDim2.new(0.531722069, 0, 0.068965517, 0)
                    _ImageButton5.Size = UDim2.new(0, 100, 0, 100)
                    _ImageButton5.Image = 'http://www.roblox.com/asset/?id=6020299385'
                    _UICorner21.Parent = _ImageButton5
                    _UICorner21.CornerRadius = UDim.new(0, 6)
                    _ImageLabel.Name = 'Picker'
                    _ImageLabel.Parent = _ImageButton5
                    _ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _ImageLabel.BackgroundTransparency = 1
                    _ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _ImageLabel.BorderSizePixel = 0
                    _ImageLabel.Position = UDim2.new(0.449999988, 0, 0.449999988, 0)
                    _ImageLabel.Size = UDim2.new(0, 10, 0, 10)
                    _ImageLabel.Image = 'rbxassetid://17270750669'
                    _ImageButton6.Name = 'DarknessPicker'
                    _ImageButton6.Parent = _Frame25
                    _ImageButton6.Active = true
                    _ImageButton6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _ImageButton6.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _ImageButton6.BorderSizePixel = 0
                    _ImageButton6.Position = UDim2.new(0.882175207, 0, 0.0862068981, 0)
                    _ImageButton6.Size = UDim2.new(0, 31, 0, 100)
                    _UICorner22.Parent = _ImageButton6
                    _UICorner22.CornerRadius = UDim.new(0, 6)
                    _UIGradient2.Parent = _ImageButton6
                    _UIGradient2.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
                    })
                    _UIGradient2.Rotation = 90
                    _ImageLabel2.Name = 'Slider'
                    _ImageLabel2.Parent = _ImageButton6
                    _ImageLabel2.AnchorPoint = Vector2.new(0.5, 0)
                    _ImageLabel2.BackgroundColor3 = Color3.fromRGB(255, 8, 0)
                    _ImageLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _ImageLabel2.BorderSizePixel = 0
                    _ImageLabel2.Position = UDim2.new(0.5, 0, 0, 0)
                    _ImageLabel2.Size = UDim2.new(0, 35, 0, 2)
                    _TextLabel10.Name = 'RLabel'
                    _TextLabel10.Parent = _Frame25
                    _TextLabel10.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel10.BackgroundTransparency = 1
                    _TextLabel10.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _TextLabel10.BorderSizePixel = 0
                    _TextLabel10.Position = UDim2.new(0.0392749235, 0, 0.103448279, 0)
                    _TextLabel10.Size = UDim2.new(0, 139, 0, 24)
                    _TextLabel10.Font = Enum.Font.GothamBold
                    _TextLabel10.Text = 'R: 255'
                    _TextLabel10.TextColor3 = Color3.fromRGB(199, 199, 199)
                    _TextLabel10.TextSize = 14
                    _TextLabel10.TextXAlignment = Enum.TextXAlignment.Left
                    _TextLabel11.Name = 'GLabel'
                    _TextLabel11.Parent = _Frame25
                    _TextLabel11.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel11.BackgroundTransparency = 1
                    _TextLabel11.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _TextLabel11.BorderSizePixel = 0
                    _TextLabel11.Position = UDim2.new(0.0392749235, 0, 0.396551728, 0)
                    _TextLabel11.Size = UDim2.new(0, 139, 0, 24)
                    _TextLabel11.Font = Enum.Font.GothamBold
                    _TextLabel11.Text = 'G: 255'
                    _TextLabel11.TextColor3 = Color3.fromRGB(199, 199, 199)
                    _TextLabel11.TextSize = 14
                    _TextLabel11.TextXAlignment = Enum.TextXAlignment.Left
                    _TextLabel12.Name = 'BLabel'
                    _TextLabel12.Parent = _Frame25
                    _TextLabel12.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel12.BackgroundTransparency = 1
                    _TextLabel12.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _TextLabel12.BorderSizePixel = 0
                    _TextLabel12.Position = UDim2.new(0.0392749235, 0, 0.672413766, 0)
                    _TextLabel12.Size = UDim2.new(0, 139, 0, 24)
                    _TextLabel12.Font = Enum.Font.GothamBold
                    _TextLabel12.Text = 'B: 255'
                    _TextLabel12.TextColor3 = Color3.fromRGB(199, 199, 199)
                    _TextLabel12.TextSize = 14
                    _TextLabel12.TextXAlignment = Enum.TextXAlignment.Left
                    _UIListLayout5.Parent = _Frame23
                    _UIListLayout5.SortOrder = Enum.SortOrder.Name

                    local u199 = false

                    local function v202()
                        u199 = not u199

                        local v200 = u199 and UDim2.new(0, 331, 0, 145) or UDim2.new(0, 331, 0, 29)
                        local v201 = _TweenService:Create(_Frame23, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = v200})

                        if u199 then
                            v201:Play()
                            v201.Completed:Wait()

                            _Frame25.Visible = true
                        else
                            _Frame25.Visible = false

                            v201:Play()
                        end
                    end

                    _ImageButton4.MouseButton1Click:Connect(v202)

                    local u203 = _ImageButton5
                    local u204 = _ImageLabel
                    local u205 = _ImageButton6
                    local u206 = _ImageLabel2
                    local u207 = _ImageButton4
                    local u208 = _TextLabel10
                    local u209 = _TextLabel11
                    local u210 = _TextLabel12
                    local _UserInputService = game:GetService('UserInputService')
                    local u212 = false
                    local u213 = false
                    local u214 = {_UIStroke}
                    local u215 = {_TextLabel}
                    local u216 = {_Frame7, _Frame4}
                    local u217 = 'savedColors.json'

                    local function u231(p218)
                        local v219, v220, v221 = ipairs(u214)

                        while true do
                            local v222

                            v221, v222 = v219(v220, v221)

                            if v221 == nil then
                                break
                            end

                            v222.Color = p218
                        end

                        local v223, v224, v225 = ipairs(u215)

                        while true do
                            local v226

                            v225, v226 = v223(v224, v225)

                            if v225 == nil then
                                break
                            end

                            v226.TextColor3 = p218
                        end

                        local v227, v228, v229 = ipairs(u216)

                        while true do
                            local v230

                            v229, v230 = v227(v228, v229)

                            if v229 == nil then
                                break
                            end

                            v230.BackgroundColor3 = p218
                        end
                    end
                    local function u234(p232)
                        local v233 = _HttpService:JSONEncode({
                            R = math.floor(p232.R * 255),
                            G = math.floor(p232.G * 255),
                            B = math.floor(p232.B * 255),
                        })

                        writefile(u217, v233)
                    end
                    local function v236()
                        if isfile(u217) then
                            local v235 = _HttpService:JSONDecode((readfile(u217)))

                            u231((Color3.fromRGB(v235.R, v235.G, v235.B)))
                        end
                    end
                    local function u243(p237)
                        local v238 = Vector2.new(u203.Picker.AbsolutePosition.X + u203.Picker.AbsoluteSize.X / 2, u203.Picker.AbsolutePosition.Y + u203.Picker.AbsoluteSize.Y / 2)
                        local v239 = (math.pi - math.atan2(v238.Y - p237.Y, v238.X - p237.X)) / (math.pi * 2)
                        local v240 = (p237 - v238).Magnitude / (u203.AbsoluteSize.X / 2)
                        local v241 = math.abs((u206.AbsolutePosition.Y - u205.AbsolutePosition.Y) / u205.AbsoluteSize.Y - 1)
                        local v242 = Color3.fromHSV(math.clamp(v239, 0, 1), math.clamp(v240, 0, 1), math.clamp(v241, 0, 1))

                        u207.BackgroundColor3 = v242
                        u205.UIGradient.Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, v242),
                            ColorSequenceKeypoint.new(1, Color3.new(0, 0, 0)),
                        })
                        u208.Text = 'R: ' .. tostring(math.floor(v242.R * 255))
                        u209.Text = 'G: ' .. tostring(math.floor(v242.G * 255))
                        u210.Text = 'B: ' .. tostring(math.floor(v242.B * 255))

                        u231(v242)
                        u234(v242)
                    end

                    u203.InputBegan:Connect(function(p244)
                        if p244.UserInputType == Enum.UserInputType.Touch or p244.UserInputType == Enum.UserInputType.MouseButton1 then
                            u212 = true
                            _ScrollingFrame2.ScrollingEnabled = false
                        end
                    end)
                    u205.InputBegan:Connect(function(p245)
                        if p245.UserInputType == Enum.UserInputType.Touch or p245.UserInputType == Enum.UserInputType.MouseButton1 then
                            u213 = true
                            _ScrollingFrame2.ScrollingEnabled = false
                        end
                    end)
                    _UserInputService.InputEnded:Connect(function(p246)
                        if p246.UserInputType == Enum.UserInputType.Touch or p246.UserInputType == Enum.UserInputType.MouseButton1 then
                            u212 = false
                            u213 = false
                            _ScrollingFrame2.ScrollingEnabled = true
                        end
                    end)
                    _UserInputService.InputChanged:Connect(function(p247)
                        if (p247.UserInputType == Enum.UserInputType.Touch or p247.UserInputType == Enum.UserInputType.MouseMovement) and (u212 or u213) then
                            local v248 = _UserInputService:GetMouseLocation() - Vector2.new(0, game:GetService('GuiService'):GetGuiInset().Y)
                            local v249 = Vector2.new(u203.AbsolutePosition.X + u203.AbsoluteSize.X / 2, u203.AbsolutePosition.Y + u203.AbsoluteSize.Y / 2)

                            if (v248 - v249).Magnitude > u203.AbsoluteSize.X / 2 or not u212 then
                                if u213 then
                                    u206.Position = UDim2.new(u206.Position.X.Scale, 0, 0, math.clamp(v248.Y - u205.AbsolutePosition.Y, 0, u205.AbsoluteSize.Y))
                                end
                            else
                                u204.Position = UDim2.new(0, v248.X - u203.AbsolutePosition.X, 0, v248.Y - u203.AbsolutePosition.Y)
                            end

                            u243(v249)
                        end
                    end)
                    v236()

                    return {}
                end,
            }
        end

        return v36
    end,
}
