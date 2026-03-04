
local v1 = game.Players.localPlayer:IsInGroup(14163561) and true or false

if game.CoreGui:FindFirstChild('KronHub') then
    game.CoreGui.KronHub:Destroy()
end

game:GetService('Players')

local _TweenService = game:GetService('TweenService')

game:GetService('RunService')

local _UserInputService = game:GetService('UserInputService')
local _UserInputService2 = game:GetService('UserInputService')
local _ViewportSize = workspace.CurrentCamera.ViewportSize
local u6 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
local u7 = {flags = {}}
local u8 = game.Players.LocalPlayer:GetMouse()
local u203 = {
    DraggingEnabled = function(_, p9, p10)
        local u11 = p10 or p9
        local u12 = false
        local u13 = nil
        local u14 = nil
        local u15 = nil

        p9.InputBegan:Connect(function(p16)
            if p16.UserInputType == Enum.UserInputType.MouseButton1 then
                u12 = true
                u14 = p16.Position
                u15 = u11.Position

                p16.Changed:Connect(function()
                    if p16.UserInputState == Enum.UserInputState.End then
                        u12 = false
                    end
                end)
            end
        end)
        p9.InputChanged:Connect(function(p17)
            if p17.UserInputType == Enum.UserInputType.MouseMovement then
                u13 = p17
            end
        end)
        _UserInputService2.InputChanged:Connect(function(p18)
            if p18 == u13 and u12 then
                local v19 = p18.Position - u14

                u11.Position = UDim2.new(u15.X.Scale, u15.X.Offset + v19.X, u15.Y.Scale, u15.Y.Offset + v19.Y)
            end
        end)
    end,
    validate = function(_, p20, p21)
        local v22, v23, v24 = pairs(p20)

        while true do
            local v25

            v24, v25 = v22(v23, v24)

            if v24 == nil then
                break
            end
            if p21[v24] == nil then
                p21[v24] = v25
            end
        end

        return p21
    end,
    tween = function(_, p26, p27, p28)
        local v29 = _TweenService:Create(p26, u6, p27)

        v29.Completed:Connect(p28 or function() end)
        v29:Play()
    end,
    Create = function(_, p30)
        local u31 = {CurrentTab = nil}
        local _ScreenGui = Instance.new('ScreenGui')
        local _Frame = Instance.new('Frame')
        local _UICorner = Instance.new('UICorner')
        local _Frame2 = Instance.new('Frame')
        local _ImageLabel = Instance.new('ImageLabel')
        local _ImageLabel2 = Instance.new('ImageLabel')
        local _ImageLabel3 = Instance.new('ImageLabel')
        local _Frame3 = Instance.new('Frame')
        local _UICorner2 = Instance.new('UICorner')
        local _Frame4 = Instance.new('Frame')
        local _ScrollingFrame = Instance.new('ScrollingFrame')
        local _UIListLayout = Instance.new('UIListLayout')
        local _ImageLabel4 = Instance.new('ImageLabel')
        local _Frame5 = Instance.new('Frame')
        local _Frame6 = Instance.new('Frame')
        local _Frame7 = Instance.new('Frame')
        local _Frame8 = Instance.new('Frame')
        local _UICorner3 = Instance.new('UICorner')

        _ScreenGui.Name = 'KronHub'
        _ScreenGui.Parent = game.CoreGui
        _Frame.Name = 'Main'
        _Frame.Parent = _ScreenGui
        _Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        _Frame.BackgroundColor3 = Color3.fromRGB(39, 39, 47)
        _Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame.BorderSizePixel = 0
        _Frame.Position = UDim2.fromOffset((_ViewportSize.X - _Frame.Size.X.Offset) / 2, (_ViewportSize.Y - _Frame.Size.Y.Offset) / 2 - 50)
        _Frame.Size = UDim2.new(0, 554, 0, 339)
        _UICorner.CornerRadius = UDim.new(0, 5)
        _UICorner.Name = 'MainC'
        _UICorner.Parent = _Frame
        _Frame2.Name = 'shadowHolder'
        _Frame2.Parent = _Frame
        _Frame2.BackgroundTransparency = 1
        _Frame2.Position = UDim2.new(-0.0119124316, 0, -0.0211184341, 0)
        _Frame2.Size = UDim2.new(1.02499998, 0, 1.03499997, 0)
        _Frame2.ZIndex = 0
        _ImageLabel.Name = 'umbraShadow'
        _ImageLabel.Parent = _Frame2
        _ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        _ImageLabel.BackgroundTransparency = 1
        _ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 2)
        _ImageLabel.Size = UDim2.new(1, 4, 1, 4)
        _ImageLabel.ZIndex = 0
        _ImageLabel.Image = 'rbxassetid://1316045217'
        _ImageLabel.ImageColor3 = Color3.fromRGB(0, 0, 0)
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
        _ImageLabel2.ImageColor3 = Color3.fromRGB(0, 0, 0)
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
        _ImageLabel3.ImageColor3 = Color3.fromRGB(0, 0, 0)
        _ImageLabel3.ImageTransparency = 0.88
        _ImageLabel3.ScaleType = Enum.ScaleType.Slice
        _ImageLabel3.SliceCenter = Rect.new(10, 10, 118, 118)
        _Frame3.Name = 'Bar'
        _Frame3.Parent = _Frame
        _Frame3.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
        _Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame3.BorderSizePixel = 0
        _Frame3.Position = UDim2.new(1.10171761e-7, 0, 0, 0)
        _Frame3.Size = UDim2.new(0, 11, 0, 339)
        _UICorner2.CornerRadius = UDim.new(0, 5)
        _UICorner2.Name = 'BarC'
        _UICorner2.Parent = _Frame3
        _Frame4.Name = 'BarBackgorund'
        _Frame4.Parent = _Frame3
        _Frame4.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
        _Frame4.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame4.BorderSizePixel = 0
        _Frame4.Position = UDim2.new(0.9, 0, 0, 0)
        _Frame4.Size = UDim2.new(0, 116, 0, 339)
        _ScrollingFrame.Name = 'ButtonsHolder'
        _ScrollingFrame.Parent = _Frame4
        _ScrollingFrame.Active = true
        _ScrollingFrame.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
        _ScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _ScrollingFrame.BorderSizePixel = 0
        _ScrollingFrame.Position = UDim2.new(0, 0, 0.291584581, 0)
        _ScrollingFrame.Size = UDim2.new(0, 114, 0, 238)
        _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
        _ScrollingFrame.ScrollBarThickness = 0
        _UIListLayout.Parent = _ScrollingFrame
        _UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        _UIListLayout.Padding = UDim.new(0, 10)
        _ImageLabel4.Name = 'Icon'
        _ImageLabel4.Parent = _Frame4
        _ImageLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _ImageLabel4.BackgroundTransparency = 1
        _ImageLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _ImageLabel4.BorderSizePixel = 0
        _ImageLabel4.Position = UDim2.new(-0.10576915, 0, 0.0265486725, 0)
        _ImageLabel4.Size = UDim2.new(0, 127, 0, 71)
        _ImageLabel4.Image = 'rbxassetid://' .. p30
        _Frame5.Name = 'Line'
        _Frame5.Parent = _Frame4
        _Frame5.BackgroundColor3 = Color3.fromRGB(39, 39, 47)
        _Frame5.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame5.BorderSizePixel = 0
        _Frame5.Position = UDim2.new(0, 0, 0.260314047, 0)
        _Frame5.Size = UDim2.new(0, 107, 0, -2)
        _Frame6.Name = 'Liner'
        _Frame6.Parent = _Frame3
        _Frame6.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
        _Frame6.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame6.BorderSizePixel = 0
        _Frame6.Position = UDim2.new(0.549998879, 0, 0, 0)
        _Frame6.Size = UDim2.new(0, 40, 0, 4)
        _Frame7.Name = 'Tabs'
        _Frame7.Parent = _Frame
        _Frame7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _Frame7.BackgroundTransparency = 1
        _Frame7.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame7.BorderSizePixel = 0
        _Frame7.Position = UDim2.new(0.227436826, 0, 0.0265486725, 0)
        _Frame7.Size = UDim2.new(0, 428, 0, 320)
        _Frame8.Name = 'TabName'
        _Frame8.Parent = _Frame7
        _Frame8.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
        _Frame8.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame8.BorderSizePixel = 0
        _Frame8.Position = UDim2.new(0.0189999994, 0, 0, 0)
        _Frame8.Size = UDim2.new(0, 413, 0, 320)
        _UICorner3.CornerRadius = UDim.new(0, 5)
        _UICorner3.Parent = _Frame8

        u203:DraggingEnabled(_Frame4, _Frame)

        local v50 = _UIListLayout

        _UIListLayout.GetPropertyChangedSignal(v50, 'AbsoluteContentSize'):Connect(function()
            _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout.AbsoluteContentSize.Y + 0)
        end)

        if not game:GetService('UserInputService').KeyboardEnabled then
            local _Frame9 = Instance.new('Frame')
            local _UIPadding = Instance.new('UIPadding')
            local _UIListLayout2 = Instance.new('UIListLayout')

            _Frame9.Name = 'NotifyHolder'
            _Frame9.Parent = _Frame
            _Frame9.AnchorPoint = Vector2.new(0.5, 0.5)
            _Frame9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _Frame9.BackgroundTransparency = 1
            _Frame9.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _Frame9.BorderSizePixel = 0
            _Frame9.Position = UDim2.new(0.3947, 0, 1.1722, 0)
            _Frame9.Size = UDim2.new(0, 439, 0, 117)
            _UIPadding.Parent = _Frame9
            _UIPadding.PaddingTop = UDim.new(0, 5)
            _UIListLayout2.Parent = _Frame9
            _UIListLayout2.FillDirection = Enum.FillDirection.Horizontal
            _UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
            _UIListLayout2.Padding = UDim.new(0, 5)

            function Notify(p54, p55, p56)
                task.spawn(function()
                    local _Frame10 = Instance.new('Frame')
                    local _UICorner4 = Instance.new('UICorner')
                    local _TextLabel = Instance.new('TextLabel')
                    local _UIPadding2 = Instance.new('UIPadding')
                    local _TextLabel2 = Instance.new('TextLabel')

                    _Frame10.Parent = _Frame9
                    _Frame10.BackgroundColor3 = Color3.fromRGB(39, 39, 47)
                    _Frame10.BorderColor3 = Color3.fromRGB(0, 0, 0)
                    _Frame10.BackgroundTransparency = 1
                    _Frame10.BorderSizePixel = 0
                    _Frame10.Size = UDim2.new(0, 218, 0, 42)
                    _UICorner4.CornerRadius = UDim.new(0, 5)
                    _UICorner4.Parent = _Frame10
                    _TextLabel.Parent = _Frame10
                    _TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel.BackgroundTransparency = 1
                    _TextLabel.Size = UDim2.new(0, 186, 0, 24)
                    _TextLabel.Font = Enum.Font.SourceSansBold
                    _TextLabel.Text = p54
                    _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel.TextSize = 14
                    _TextLabel.TextTransparency = 1
                    _TextLabel.TextXAlignment = Enum.TextXAlignment.Left
                    _UIPadding2.Parent = _Frame10
                    _UIPadding2.PaddingLeft = UDim.new(0, 10)
                    _TextLabel2.Parent = _Frame10
                    _TextLabel2.BackgroundTransparency = 1
                    _TextLabel2.Position = UDim2.new(0, 0, 0.428571433, 0)
                    _TextLabel2.Size = UDim2.new(0, 186, 0, 24)
                    _TextLabel2.Font = Enum.Font.SourceSans
                    _TextLabel2.Text = p55
                    _TextLabel2.TextTransparency = 1
                    _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel2.TextSize = 14
                    _TextLabel2.TextWrapped = true
                    _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left

                    local _TweenService2 = game:GetService('TweenService')

                    _TweenService2:Create(_TextLabel, TweenInfo.new(0.5), {TextTransparency = 0}):Play()
                    _TweenService2:Create(_TextLabel2, TweenInfo.new(0.5), {TextTransparency = 0}):Play()
                    _TweenService2:Create(_Frame10, TweenInfo.new(0.5), {BackgroundTransparency = 0}):Play()
                    task.wait(p56)
                    _TweenService2:Create(_TextLabel, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
                    _TweenService2:Create(_TextLabel2, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
                    _TweenService2:Create(_Frame10, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
                    task.wait(0.1)
                    _Frame10:Destroy()
                end)
            end
        end

        function u31.NewTab(_, p63, p64)
            local u65 = {
                Hover = false,
                Active = false,
            }
            local _ImageLabel5 = Instance.new('ImageLabel')
            local _TextButton = Instance.new('TextButton')
            local _TextLabel3 = Instance.new('TextLabel')
            local _ScrollingFrame2 = Instance.new('ScrollingFrame')
            local _UIPadding3 = Instance.new('UIPadding')
            local _UIListLayout3 = Instance.new('UIListLayout')

            _ImageLabel5.Name = 'Icon'
            _ImageLabel5.Parent = _ScrollingFrame
            _ImageLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _ImageLabel5.BackgroundTransparency = 1
            _ImageLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _ImageLabel5.BorderSizePixel = 0
            _ImageLabel5.Size = UDim2.new(0, 20, 0, 20)
            _ImageLabel5.Image = 'rbxassetid://' .. p64
            _ImageLabel5.ImageColor3 = Color3.fromRGB(200, 200, 200)
            _TextButton.Parent = _ImageLabel5
            _TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _TextButton.BackgroundTransparency = 1
            _TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _TextButton.BorderSizePixel = 0
            _TextButton.Size = UDim2.new(0, 115, 0, 20)
            _TextButton.AutoButtonColor = false
            _TextButton.Font = Enum.Font.SourceSans
            _TextButton.Text = ''
            _TextButton.TextColor3 = Color3.fromRGB(0, 0, 0)
            _TextButton.TextSize = 14
            _TextButton.TextTransparency = 1
            _TextLabel3.Parent = _ImageLabel5
            _TextLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _TextLabel3.BackgroundTransparency = 1
            _TextLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _TextLabel3.BorderSizePixel = 0
            _TextLabel3.Position = UDim2.new(1.40379024, 0, 0, 0)
            _TextLabel3.Size = UDim2.new(0, 85, 0, 20)
            _TextLabel3.Font = Enum.Font.SourceSansBold
            _TextLabel3.Text = p63
            _TextLabel3.TextColor3 = Color3.fromRGB(200, 200, 200)
            _TextLabel3.TextSize = 14
            _TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
            _ScrollingFrame2.Name = p63
            _ScrollingFrame2.Parent = _Frame8
            _ScrollingFrame2.Active = true
            _ScrollingFrame2.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
            _ScrollingFrame2.BackgroundTransparency = 1
            _ScrollingFrame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _ScrollingFrame2.BorderSizePixel = 0
            _ScrollingFrame2.Size = UDim2.new(0, 413, 0, 320)
            _ScrollingFrame2.Visible = false
            _ScrollingFrame2.ScrollBarThickness = 2
            _UIPadding3.Parent = _ScrollingFrame2
            _UIPadding3.PaddingTop = UDim.new(0, 5)
            _UIListLayout3.Parent = _ScrollingFrame2
            _UIListLayout3.HorizontalAlignment = Enum.HorizontalAlignment.Center
            _UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
            _UIListLayout3.Padding = UDim.new(0, 6)

            local v72 = _UIListLayout3

            _UIListLayout3.GetPropertyChangedSignal(v72, 'AbsoluteContentSize'):Connect(function()
                _ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout3.AbsoluteContentSize.Y + 8)
            end)

            function u65.Activate(_)
                if not u65.Active then
                    if u31.CurrentTab ~= nil then
                        u31.CurrentTab:Deactivate()
                    end

                    u65.Active = true

                    u203:tween(_TextLabel3, {
                        TextColor3 = Color3.fromRGB(0, 106, 255),
                    })
                    u203:tween(_ImageLabel5, {
                        ImageColor3 = Color3.fromRGB(0, 106, 255),
                    })

                    _ScrollingFrame2.Visible = true
                    u31.CurrentTab = u65
                end
            end
            function u65.Deactivate(_)
                if u65.Active then
                    u65.Active = false
                    u65.Hover = false

                    u203:tween(_TextLabel3, {
                        TextColor3 = Color3.fromRGB(200, 200, 200),
                    })
                    u203:tween(_ImageLabel5, {
                        ImageColor3 = Color3.fromRGB(200, 200, 200),
                    })

                    _ScrollingFrame2.Visible = false
                end
            end

            _TextButton.MouseEnter:Connect(function()
                u65.Hover = true

                if not u65.Active then
                    u203:tween(_TextLabel3, {
                        TextColor3 = Color3.fromRGB(255, 255, 255),
                    })
                    u203:tween(_ImageLabel5, {
                        ImageColor3 = Color3.fromRGB(255, 255, 255),
                    })
                end
            end)
            _TextButton.MouseLeave:Connect(function()
                u65.Hover = false

                if not u65.Active then
                    u203:tween(_TextLabel3, {
                        TextColor3 = Color3.fromRGB(200, 200, 200),
                    })
                    u203:tween(_ImageLabel5, {
                        ImageColor3 = Color3.fromRGB(200, 200, 200),
                    })
                end
            end)

            if game:GetService('UserInputService').KeyboardEnabled then
                _UserInputService.InputBegan:Connect(function(p73)
                    if p73.UserInputType == Enum.UserInputType.MouseButton1 and u65.Hover then
                        u65:Activate()
                    end
                end)
            else
                _TextButton.MouseButton1Click:Connect(function()
                    u65:Activate()
                end)
            end
            if u31.CurrentTab == nil then
                u65:Activate()
            end

            function u65.Section(_, p74)
                local _TextLabel4 = Instance.new('TextLabel')
                local _Frame11 = Instance.new('Frame')

                _TextLabel4.Name = 'Section'
                _TextLabel4.Parent = _ScrollingFrame2
                _TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel4.BackgroundTransparency = 1
                _TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _TextLabel4.BorderSizePixel = 0
                _TextLabel4.Position = UDim2.new(0.0278450362, 0, 0, 0)
                _TextLabel4.Size = UDim2.new(0, 381, 0, 18)
                _TextLabel4.Font = Enum.Font.SourceSansBold
                _TextLabel4.Text = p74
                _TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel4.TextSize = 14
                _TextLabel4.TextWrapped = true
                _TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
                _Frame11.Name = 'TextLiner'
                _Frame11.Parent = _TextLabel4
                _Frame11.BackgroundColor3 = Color3.fromRGB(39, 39, 47)
                _Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _Frame11.BorderSizePixel = 0
                _Frame11.Position = UDim2.new(-0.00499999989, 0, 1, 0)
                _Frame11.Size = UDim2.new(0, 44, 0, 2)
            end
            function u65.TextBox(_, p77)
                local _TextLabel5 = Instance.new('TextLabel')
                local _UICorner5 = Instance.new('UICorner')

                _TextLabel5.Name = 'TextBox'
                _TextLabel5.Parent = _ScrollingFrame2
                _TextLabel5.BackgroundColor3 = Color3.fromRGB(22, 22, 27)
                _TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _TextLabel5.BorderSizePixel = 0
                _TextLabel5.Position = UDim2.new(0.0314769968, 0, 0.0761904791, 0)
                _TextLabel5.Size = UDim2.new(0, 387, 0, 24)
                _TextLabel5.Font = Enum.Font.SourceSansBold
                _TextLabel5.Text = p77
                _TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel5.TextSize = 14
                _TextLabel5.TextWrapped = true
                _UICorner5.CornerRadius = UDim.new(0, 3)
                _UICorner5.Parent = _TextLabel5
            end
            function u65.Button(_, p80, p81)
                local u82 = p81 or function() end
                local _TextButton2 = Instance.new('TextButton')
                local _UICorner6 = Instance.new('UICorner')

                _TextButton2.Parent = _ScrollingFrame2
                _TextButton2.BackgroundColor3 = Color3.fromRGB(22, 22, 27)
                _TextButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _TextButton2.BorderSizePixel = 0
                _TextButton2.Position = UDim2.new(0.0314769968, 0, 0.247619048, 0)
                _TextButton2.Size = UDim2.new(0, 387, 0, 33)
                _TextButton2.AutoButtonColor = false
                _TextButton2.Font = Enum.Font.SourceSansBold
                _TextButton2.Text = p80
                _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextButton2.TextSize = 14
                _UICorner6.CornerRadius = UDim.new(0, 3)
                _UICorner6.Parent = _TextButton2

                _TextButton2.MouseButton1Click:Connect(function()
                    u203:tween(_TextButton2, {
                        BackgroundColor3 = Color3.fromRGB(0, 106, 255),
                    })
                    task.wait(0.1)
                    u203:tween(_TextButton2, {
                        BackgroundColor3 = Color3.fromRGB(22, 22, 27),
                    })
                    u82()
                end)
            end
            function u65.Toggle(_, p85, p86, p87)
                local u88 = p87 or function() end
                local v89 = p86 or false
                local u90 = p85

                u7.flags[u90] = v89

                local _TextButton3 = Instance.new('TextButton')
                local _UICorner7 = Instance.new('UICorner')
                local _TextLabel6 = Instance.new('TextLabel')
                local _Frame12 = Instance.new('Frame')
                local _UICorner8 = Instance.new('UICorner')
                local _Frame13 = Instance.new('Frame')
                local _UICorner9 = Instance.new('UICorner')

                _TextButton3.Name = 'Toggle'
                _TextButton3.Parent = _ScrollingFrame2
                _TextButton3.BackgroundColor3 = Color3.fromRGB(22, 22, 27)
                _TextButton3.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _TextButton3.BorderSizePixel = 0
                _TextButton3.Position = UDim2.new(0.0314769968, 0, 0.247619048, 0)
                _TextButton3.Size = UDim2.new(0, 387, 0, 33)
                _TextButton3.AutoButtonColor = false
                _TextButton3.Font = Enum.Font.SourceSansBold
                _TextButton3.Text = ''
                _TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextButton3.TextSize = 14
                _UICorner7.CornerRadius = UDim.new(0, 3)
                _UICorner7.Name = 'UICToggle'
                _UICorner7.Parent = _TextButton3
                _TextLabel6.Name = 'TextToggle'
                _TextLabel6.Parent = _TextButton3
                _TextLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel6.BackgroundTransparency = 1
                _TextLabel6.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _TextLabel6.BorderSizePixel = 0
                _TextLabel6.Position = UDim2.new(0.0232558139, 0, 0.212121218, 0)
                _TextLabel6.Size = UDim2.new(0, 200, 0, 18)
                _TextLabel6.Font = Enum.Font.SourceSansBold
                _TextLabel6.Text = p85
                _TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel6.TextSize = 14
                _TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
                _Frame12.Name = 'BackToggle'
                _Frame12.Parent = _TextButton3
                _Frame12.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
                _Frame12.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _Frame12.BorderSizePixel = 0
                _Frame12.Position = UDim2.new(0.860465288, 0, 0.212121218, 0)
                _Frame12.Size = UDim2.new(0, 40, 0, 18)
                _UICorner8.CornerRadius = UDim.new(1, 3)
                _UICorner8.Name = 'UIC1'
                _UICorner8.Parent = _Frame12
                _Frame13.Name = 'InToggle'
                _Frame13.Parent = _Frame12
                _Frame13.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _Frame13.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _Frame13.BorderSizePixel = 0
                _Frame13.Size = UDim2.new(0, 19, 0, 18)
                _UICorner9.CornerRadius = UDim.new(1, 3)
                _UICorner9.Name = 'UIC2'
                _UICorner9.Parent = _Frame13

                local u99 = {
                    Set = function(_, p98)
                        if p98 == nil then
                            p98 = not u7.flags[u90]
                        end

                        _Frame13:TweenPosition(p98 and UDim2.new(0.525, 0, 0, 0) or UDim2.new(0, 0, 0, 0), 'Out', 'Sine', 0.1, false)

                        u7.flags[u90] = p98

                        u88(p98)
                    end,
                }

                if v89 then
                    u99:Set(true)
                end

                _TextButton3.MouseButton1Click:Connect(function()
                    u99:Set()
                end)

                return u99
            end
            function u65.Slider(_, p100, p101, p102, p103, p104, p105)
                local u106 = p105 or function() end
                local u107 = p102 or 1
                local u108 = p103 or 10
                local u109 = p101 or u107
                local u110 = p104 or false
                local u111 = p100

                u7.flags[u111] = u109

                local _TextButton4 = Instance.new('TextButton')
                local _UICorner10 = Instance.new('UICorner')
                local _TextLabel7 = Instance.new('TextLabel')
                local _Frame14 = Instance.new('Frame')
                local _UICorner11 = Instance.new('UICorner')
                local _Frame15 = Instance.new('Frame')
                local _UICorner12 = Instance.new('UICorner')
                local _TextBox = Instance.new('TextBox')

                _TextButton4.Name = 'Slider'
                _TextButton4.Parent = _ScrollingFrame2
                _TextButton4.BackgroundColor3 = Color3.fromRGB(22, 22, 27)
                _TextButton4.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _TextButton4.BorderSizePixel = 0
                _TextButton4.Position = UDim2.new(0.0314769968, 0, 0, 0)
                _TextButton4.Size = UDim2.new(0, 387, 0, 47)
                _TextButton4.AutoButtonColor = false
                _TextButton4.Font = Enum.Font.SourceSansBold
                _TextButton4.Text = ''
                _TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextButton4.TextSize = 14
                _UICorner10.CornerRadius = UDim.new(0, 3)
                _UICorner10.Name = 'UICSlider'
                _UICorner10.Parent = _TextButton4
                _TextLabel7.Name = 'TextToggle'
                _TextLabel7.Parent = _TextButton4
                _TextLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel7.BackgroundTransparency = 1
                _TextLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _TextLabel7.BorderSizePixel = 0
                _TextLabel7.Position = UDim2.new(0.023, 0, 0.100000001, 0)
                _TextLabel7.Size = UDim2.new(0, 200, 0, 18)
                _TextLabel7.Font = Enum.Font.SourceSansBold
                _TextLabel7.Text = p100
                _TextLabel7.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel7.TextSize = 14
                _TextLabel7.TextXAlignment = Enum.TextXAlignment.Left
                _Frame14.Name = 'BackSlider'
                _Frame14.Parent = _TextButton4
                _Frame14.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
                _Frame14.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _Frame14.BorderSizePixel = 0
                _Frame14.Position = UDim2.new(0.0206719916, 0, 0.671212792, 0)
                _Frame14.Size = UDim2.new(0, 369, 0, 6)
                _UICorner11.CornerRadius = UDim.new(1, 3)
                _UICorner11.Name = 'UICS'
                _UICorner11.Parent = _Frame14
                _Frame15.Name = 'SliderLine'
                _Frame15.Parent = _Frame14
                _Frame15.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _Frame15.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _Frame15.BorderSizePixel = 0
                _Frame15.Size = UDim2.new(0.894, 0, 1, 0)
                _UICorner12.CornerRadius = UDim.new(1, 3)
                _UICorner12.Name = 'UIC1'
                _UICorner12.Parent = _Frame15
                _TextBox.Name = 'BoxSlider'
                _TextBox.Parent = _TextButton4
                _TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _TextBox.BackgroundTransparency = 1
                _TextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _TextBox.BorderSizePixel = 0
                _TextBox.Position = UDim2.new(0.899, 0, 0.1, 0)
                _TextBox.Size = UDim2.new(0, 28, 0, 18)
                _TextBox.Font = Enum.Font.SourceSansBold
                _TextBox.PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
                _TextBox.Text = '1'
                _TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextBox.TextSize = 14
                _TextBox.TextXAlignment = Enum.TextXAlignment.Right

                local u124 = {
                    Set = function(_, p120)
                        local v121 = (u8.X - _Frame14.AbsolutePosition.X) / _Frame14.AbsoluteSize.X

                        if p120 then
                            v121 = (p120 - u107) / (u108 - u107)
                        end

                        local v122 = math.clamp(v121, 0, 1)
                        local v123

                        if u110 then
                            v123 = p120 or tonumber(string.format('%.1f', tostring(u107 + (u108 - u107) * v122)))
                        else
                            v123 = p120 or math.floor(u107 + (u108 - u107) * v122)
                        end

                        u7.flags[u111] = tonumber(v123)
                        _TextBox.Text = tostring(v123)
                        _Frame15.Size = UDim2.new(v122, 0, 1, 0)

                        u106(tonumber(v123))
                    end,
                }
                local v125 = u124

                u124.Set(v125, tonumber(u109))

                local u126 = false
                local u127 = false
                local u128 = {
                    [''] = true,
                    ['-'] = true,
                }

                _TextButton4.InputBegan:Connect(function(p129)
                    if p129.UserInputType == Enum.UserInputType.MouseButton1 then
                        u124:Set()

                        u126 = true
                    end
                end)
                game:GetService('UserInputService').InputEnded:Connect(function(p130)
                    if u126 and p130.UserInputType == Enum.UserInputType.MouseButton1 then
                        u126 = false
                    end
                end)
                game:GetService('UserInputService').InputChanged:Connect(function(p131)
                    if u126 and p131.UserInputType == Enum.UserInputType.MouseMovement then
                        u124:Set()
                    end
                end)
                _TextBox.Focused:Connect(function()
                    u127 = true
                end)
                _TextBox.FocusLost:Connect(function()
                    u127 = false

                    if _TextBox.Text == '' then
                        u124:Set(u109)
                    end
                    if tonumber(_TextBox.Text) < u107 then
                        _TextBox.Text = u107
                        _TextBox.Text = tonumber(u107)
                    end
                end)

                local v132 = _TextBox

                _TextBox.GetPropertyChangedSignal(v132, 'Text'):Connect(function()
                    if u127 then
                        _TextBox.Text = _TextBox.Text:gsub('%D+', '')

                        local _Text = _TextBox.Text

                        if tonumber(_Text) then
                            if not u128[_Text] then
                                if u108 < tonumber(_Text) then
                                    _Text = u108
                                    _TextBox.Text = tostring(u108)
                                end
                                if u107 <= tonumber(_Text) then
                                    u124:Set(tonumber(_Text))
                                end
                            end
                        else
                            _TextBox.Text = _TextBox.Text:gsub('%D+', '')
                        end
                    end
                end)

                return u124
            end
            function u65.KeyBind(_, p134, p135, p136)
                local u137 = p136 or function() end

                if typeof(p135) == 'string' then
                    p135 = Enum.KeyCode[p135] or p135
                end

                local u138 = {
                    Return = true,
                    Space = true,
                    Tab = true,
                    Backquote = true,
                    CapsLock = true,
                    Escape = true,
                    Unknown = true,
                }
                local u139 = {
                    RightControl = 'Right Ctrl',
                    LeftControl = 'Left Ctrl',
                    LeftShift = 'Left Shift',
                    RightShift = 'Right Shift',
                    Semicolon = ';',
                    Quote = '"',
                    LeftBracket = '[',
                    RightBracket = ']',
                    Equals = '=',
                    Minus = '-',
                    RightAlt = 'Right Alt',
                    LeftAlt = 'Left Alt',
                }
                local u140 = not p135 or u139[p135.Name] or (p135.Name or 'None')
                local _Frame16 = Instance.new('Frame')
                local _TextLabel8 = Instance.new('TextLabel')
                local _UICorner13 = Instance.new('UICorner')
                local _TextButton5 = Instance.new('TextButton')
                local _UICorner14 = Instance.new('UICorner')

                _Frame16.Name = 'KeyBind'
                _Frame16.Parent = _ScrollingFrame2
                _Frame16.BackgroundColor3 = Color3.fromRGB(22, 22, 27)
                _Frame16.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _Frame16.BorderSizePixel = 0
                _Frame16.Position = UDim2.new(0.0314769968, 0, 0, 0)
                _Frame16.Size = UDim2.new(0, 387, 0, 38)
                _TextLabel8.Name = 'TextKey'
                _TextLabel8.Parent = _Frame16
                _TextLabel8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel8.BackgroundTransparency = 1
                _TextLabel8.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _TextLabel8.BorderSizePixel = 0
                _TextLabel8.Position = UDim2.new(0.0232558139, 0, 0.238437057, 0)
                _TextLabel8.Size = UDim2.new(0, 200, 0, 18)
                _TextLabel8.Font = Enum.Font.SourceSansBold
                _TextLabel8.Text = p134
                _TextLabel8.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel8.TextSize = 14
                _TextLabel8.TextXAlignment = Enum.TextXAlignment.Left
                _UICorner13.CornerRadius = UDim.new(0, 3)
                _UICorner13.Name = 'UICK'
                _UICorner13.Parent = _Frame16
                _TextButton5.Name = 'KeyButton'
                _TextButton5.Parent = _Frame16
                _TextButton5.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
                _TextButton5.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _TextButton5.BorderSizePixel = 0
                _TextButton5.Position = UDim2.new(0.818656325, 0, 0.238313377, 0)
                _TextButton5.Size = UDim2.new(0, 59, 0, 20)
                _TextButton5.AutoButtonColor = false
                _TextButton5.Font = Enum.Font.SourceSansBold
                _TextButton5.Text = 'LeftAlt'
                _TextButton5.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextButton5.TextSize = 12
                _UICorner14.CornerRadius = UDim.new(0, 3)
                _UICorner14.Name = 'UICK1'
                _UICorner14.Parent = _TextButton5

                game:GetService('UserInputService').InputBegan:Connect(function(p146, p147)
                    if p147 then
                        return
                    elseif p146.UserInputType == Enum.UserInputType.Keyboard then
                        if p146.KeyCode == p135 then
                            u137(p135.Name)
                        end
                    else
                        return
                    end
                end)
                _TextButton5.MouseButton1Click:Connect(function()
                    _TextButton5.Text = '...'

                    task.wait()

                    local v148, _ = game.UserInputService.InputEnded:Wait()
                    local v149 = tostring(v148.KeyCode.Name)

                    if v148.UserInputType == Enum.UserInputType.Keyboard then
                        if u138[v149] then
                            _TextButton5.Text = u140
                        else
                            task.wait()

                            p135 = Enum.KeyCode[v149]
                            _TextButton5.Text = u139[v149] or v149
                        end
                    else
                        _TextButton5.Text = u140

                        return
                    end
                end)
            end
            function u65.DropDown(_, p150, p151, p152, p153)
                local u154 = p153 or function() end
                local u155 = p152 or false
                local u156 = p150

                assert(p150, 'a name is required to create a dropdown')

                local _TextButton6 = Instance.new('TextButton')
                local _UICorner15 = Instance.new('UICorner')
                local _TextBox2 = Instance.new('TextBox')
                local _UIPadding4 = Instance.new('UIPadding')
                local _ImageButton = Instance.new('ImageButton')
                local _Frame17 = Instance.new('Frame')
                local _ScrollingFrame3 = Instance.new('ScrollingFrame')
                local _UIListLayout4 = Instance.new('UIListLayout')
                local _UICorner16 = Instance.new('UICorner')

                _TextButton6.Name = 'DropButton'
                _TextButton6.Parent = _ScrollingFrame2
                _TextButton6.BackgroundColor3 = Color3.fromRGB(22, 22, 27)
                _TextButton6.BorderSizePixel = 0
                _TextButton6.ClipsDescendants = true
                _TextButton6.Position = UDim2.new(0.0204359666, 0, 0.0790190771, 0)
                _TextButton6.Size = UDim2.new(0, 387, 0, 33)
                _TextButton6.AutoButtonColor = false
                _TextButton6.Font = Enum.Font.SourceSansBold
                _TextButton6.Text = p150
                _TextButton6.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextButton6.TextSize = 13
                _TextButton6.TextTransparency = 1
                _UICorner15.CornerRadius = UDim.new(0, 3)
                _UICorner15.Name = 'UIDrop'
                _UICorner15.Parent = _TextButton6
                _TextBox2.Name = 'BoxDrop'
                _TextBox2.Parent = _TextButton6
                _TextBox2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _TextBox2.BackgroundTransparency = 1
                _TextBox2.BorderColor3 = Color3.fromRGB(27, 42, 53)
                _TextBox2.BorderSizePixel = 0
                _TextBox2.Size = UDim2.new(0, 335, 0, 33)
                _TextBox2.Font = Enum.Font.SourceSansBold
                _TextBox2.Text = p150
                _TextBox2.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextBox2.TextSize = 13
                _TextBox2.TextXAlignment = Enum.TextXAlignment.Left
                _UIPadding4.Name = 'UIDrop'
                _UIPadding4.Parent = _TextBox2
                _UIPadding4.PaddingLeft = UDim.new(0, 6)
                _ImageButton.Name = 'Icon'
                _ImageButton.Parent = _TextButton6
                _ImageButton.BackgroundTransparency = 1
                _ImageButton.BorderSizePixel = 0
                _ImageButton.ClipsDescendants = true
                _ImageButton.Position = UDim2.new(0.93, 0, 0.151, 0)
                _ImageButton.Rotation = 0
                _ImageButton.Size = UDim2.new(0, 23, 0, 22)
                _ImageButton.ZIndex = 1
                _ImageButton.Image = 'rbxassetid://117983917327514'
                _ImageButton.SliceCenter = Rect.new(2, 2, 298, 298)
                _ImageButton.ImageColor3 = Color3.fromRGB(255, 255, 255)
                _Frame17.Name = 'DropHolder'
                _Frame17.Parent = _ScrollingFrame2
                _Frame17.BackgroundColor3 = Color3.fromRGB(39, 39, 47)
                _Frame17.BorderSizePixel = 0
                _Frame17.ClipsDescendants = true
                _Frame17.Position = UDim2.new(0.0204359666, 0, 0.398406386, 0)
                _Frame17.Size = UDim2.new(0, 387, 0, 0)
                _Frame17.Visible = false
                _ScrollingFrame3.Name = 'ScrollingFrame'
                _ScrollingFrame3.Parent = _Frame17
                _ScrollingFrame3.Active = true
                _ScrollingFrame3.BackgroundColor3 = Color3.fromRGB(39, 39, 47)
                _ScrollingFrame3.BorderSizePixel = 0
                _ScrollingFrame3.Position = UDim2.new(0, 0, 0.0413798429, 0)
                _ScrollingFrame3.Size = UDim2.new(0, 387, 0, 146)
                _ScrollingFrame3.CanvasSize = UDim2.new(0, 0, 0, 0)
                _ScrollingFrame3.ScrollBarThickness = 0
                _UIListLayout4.Name = 'UIListLayout'
                _UIListLayout4.Parent = _ScrollingFrame3
                _UIListLayout4.HorizontalAlignment = Enum.HorizontalAlignment.Center
                _UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
                _UIListLayout4.Padding = UDim.new(0, 5)
                _UICorner16.CornerRadius = UDim.new(0, 3)
                _UICorner16.Name = 'UIDrop'
                _UICorner16.Parent = _Frame17

                local v166 = _TextBox2

                _TextBox2.GetPropertyChangedSignal(v166, 'Text'):connect(function()
                    _TextBox2.TextXAlignment = _TextBox2.TextFits and Enum.TextXAlignment.Left or Enum.TextXAlignment.Right
                end)

                local function u171()
                    local v167 = next
                    local v168, v169 = _ScrollingFrame3:GetChildren()

                    while true do
                        local v170

                        v169, v170 = v167(v168, v169)

                        if v169 == nil then
                            break
                        end
                        if v170:IsA('TextButton') and v170.Name == 'DB' then
                            v170.Visible = true
                        end
                    end
                end
                local function u177(p172)
                    if p172 == '' then
                        u171()
                    end

                    local v173 = next
                    local v174, v175 = _ScrollingFrame3:GetChildren()

                    while true do
                        local v176

                        v175, v176 = v173(v174, v175)

                        if v175 == nil then
                            break
                        end
                        if v176:IsA('TextButton') and v176.Name == 'DB' then
                            if v176.Text:lower():match(p172:lower()) then
                                v176.Visible = true
                            else
                                v176.Visible = false
                            end
                        end
                    end
                end

                local u178 = false

                local function u180()
                    u178 = not u178

                    if u178 then
                        _Frame17.Visible = true
                    end

                    local v179 = {
                        Rotation = u178 and -90 or 0,
                    }

                    game:GetService('TweenService'):Create(_ImageButton, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), v179):Play()
                    _Frame17:TweenSize(UDim2.new(0, 387, 0, u178 and 160 or 0), 'Out', 'Sine', 0.3, false)
                    task.wait(0.15)

                    if not u178 then
                        _Frame17.Visible = false
                    end

                    u171()
                end

                local v181 = _TextBox2

                _TextBox2.GetPropertyChangedSignal(v181, 'Text'):Connect(function()
                    if u178 then
                        if _TextBox2.Text ~= p150 then
                            u177(_TextBox2.Text)
                        end
                    else
                        return
                    end
                end)

                local u182 = false

                _TextBox2.Focused:Connect(function()
                    if not u178 then
                        u180()
                    end

                    u182 = true
                end)
                _TextBox2.FocusLost:Connect(function()
                    if _TextBox2.Text == '' then
                        _TextBox2.Text = p150
                    end
                    if u155 then
                        if u182 then
                            return
                        end

                        _TextBox2.Text = p150
                    end
                    if u178 then
                        u180()
                    end
                end)
                _ImageButton.MouseButton1Click:Connect(function()
                    if not u7.locked then
                        u180()
                    end
                end)

                local v183 = _UIListLayout4

                _UIListLayout4.GetPropertyChangedSignal(v183, 'AbsoluteContentSize'):Connect(function()
                    _ScrollingFrame3.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout4.AbsoluteContentSize.Y + 0)
                end)

                local u184 = nil
                local u201 = {
                    AddOption = function(_, p185)
                        local _TextButton7 = Instance.new('TextButton')
                        local _UICorner17 = Instance.new('UICorner')

                        _TextButton7.Name = 'DB'
                        _TextButton7.Parent = _ScrollingFrame3
                        _TextButton7.BackgroundColor3 = Color3.fromRGB(22, 22, 27)
                        _TextButton7.BorderSizePixel = 0
                        _TextButton7.Position = UDim2.new(0.00997150969, 0, 0, 0)
                        _TextButton7.Size = UDim2.new(0, 369, 0, 33)
                        _TextButton7.AutoButtonColor = false
                        _TextButton7.Font = Enum.Font.SourceSansBold
                        _TextButton7.Text = p185
                        _TextButton7.TextColor3 = Color3.fromRGB(255, 255, 255)
                        _TextButton7.TextSize = 13
                        _UICorner17.CornerRadius = UDim.new(0, 3)
                        _UICorner17.Name = 'UI'
                        _UICorner17.Parent = _TextButton7

                        _TextButton7.MouseButton1Click:Connect(function()
                            u154(_TextButton7.Text)

                            u7.flags[u156] = _TextButton7.Text

                            u180()

                            u182 = false

                            if u155 then
                                _TextBox2.Text = p150
                            else
                                _TextBox2.Text = 'Selected: ' .. _TextButton7.Text

                                if u184 ~= nil then
                                    u184.TextColor3 = Color3.fromRGB(225, 225, 225)
                                end

                                _TextButton7.TextColor3 = Color3.fromRGB(0, 106, 255)
                                u184 = _TextButton7
                            end
                        end)
                    end,
                    SetList = function(_, p188)
                        local v189 = next
                        local v190, v191 = _ScrollingFrame3:GetChildren()

                        while true do
                            local v192

                            v191, v192 = v189(v190, v191)

                            if v191 == nil then
                                break
                            end
                            if v192:IsA('TextButton') and v192.Name == 'Option' then
                                v192:Destroy()
                            end
                        end

                        local v193 = next
                        local v194 = nil

                        while true do
                            local v195

                            v194, v195 = v193(p188, v194)

                            if v194 == nil then
                                break
                            end

                            u201:AddOption(v195)
                        end
                    end,
                    RemoveOption = function(_, p196)
                        local v197 = next
                        local v198, v199 = _ScrollingFrame3:GetChildren()

                        while true do
                            local v200

                            v199, v200 = v197(v198, v199)

                            if v199 == nil then
                                break
                            end
                            if v200:IsA('TextButton') and (v200.Name == 'Option' and v200.Text == p196) then
                                v200:Destroy()
                            end
                        end
                    end,
                }
                local v202 = u201

                u201.SetList(v202, p151)

                return u201
            end

            return u65
        end

        return u31
    end,
}
local v204

if game:GetService('UserInputService').KeyboardEnabled then
    local _ScreenGui2 = Instance.new('ScreenGui')
    local _Frame18 = Instance.new('Frame')
    local _UIPadding5 = Instance.new('UIPadding')
    local _UIListLayout5 = Instance.new('UIListLayout')

    _ScreenGui2.Name = 'NotifyGui'
    _ScreenGui2.Parent = game:GetService('CoreGui')
    _ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _Frame18.Name = 'NotifyHolder'
    _Frame18.Parent = _ScreenGui2
    _Frame18.AnchorPoint = Vector2.new(0.5, 0.5)
    _Frame18.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _Frame18.BackgroundTransparency = 1
    _Frame18.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame18.BorderSizePixel = 0
    _Frame18.Position = UDim2.new(0.936999977, 0, 0.879999995, 0)
    _Frame18.Size = UDim2.new(0, 168, 0, 229)
    _UIPadding5.Parent = _Frame18
    _UIPadding5.PaddingTop = UDim.new(0, 5)
    _UIListLayout5.Parent = _Frame18
    _UIListLayout5.HorizontalAlignment = Enum.HorizontalAlignment.Center
    _UIListLayout5.SortOrder = Enum.SortOrder.LayoutOrder
    _UIListLayout5.VerticalAlignment = Enum.VerticalAlignment.Bottom
    _UIListLayout5.Padding = UDim.new(0, 5)

    function Notify(p209, p210, p211)
        task.spawn(function()
            local _Frame19 = Instance.new('Frame')
            local _UICorner18 = Instance.new('UICorner')
            local _TextLabel9 = Instance.new('TextLabel')
            local _UIPadding6 = Instance.new('UIPadding')
            local _TextLabel10 = Instance.new('TextLabel')

            _Frame19.Parent = _Frame18
            _Frame19.BackgroundColor3 = Color3.fromRGB(39, 39, 47)
            _Frame19.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _Frame19.BorderSizePixel = 0
            _Frame19.BackgroundTransparency = 1
            _Frame19.Position = UDim2.new(-0.0432128906, 0, 0.8125, 0)
            _Frame19.Size = UDim2.new(0, 218, 0, 42)
            _UICorner18.CornerRadius = UDim.new(0, 5)
            _UICorner18.Name = 'MainC'
            _UICorner18.Parent = _Frame19
            _TextLabel9.Parent = _Frame19
            _TextLabel9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _TextLabel9.BackgroundTransparency = 1
            _TextLabel9.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _TextLabel9.BorderSizePixel = 0
            _TextLabel9.Size = UDim2.new(0, 186, 0, 24)
            _TextLabel9.Font = Enum.Font.SourceSansBold
            _TextLabel9.Text = p209
            _TextLabel9.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextLabel9.TextSize = 14
            _TextLabel9.TextTransparency = 1
            _TextLabel9.TextWrapped = true
            _TextLabel9.TextXAlignment = Enum.TextXAlignment.Left
            _UIPadding6.Parent = _Frame19
            _UIPadding6.PaddingLeft = UDim.new(0, 10)
            _TextLabel10.Parent = _Frame19
            _TextLabel10.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _TextLabel10.BackgroundTransparency = 1
            _TextLabel10.BorderColor3 = Color3.fromRGB(0, 0, 0)
            _TextLabel10.BorderSizePixel = 0
            _TextLabel10.Position = UDim2.new(0, 0, 0.428571433, 0)
            _TextLabel10.Size = UDim2.new(0, 186, 0, 24)
            _TextLabel10.Font = Enum.Font.SourceSans
            _TextLabel10.Text = p210
            _TextLabel10.TextTransparency = 1
            _TextLabel10.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextLabel10.TextSize = 14
            _TextLabel10.TextWrapped = true
            _TextLabel10.TextXAlignment = Enum.TextXAlignment.Left

            game:GetService('TweenService'):Create(_TextLabel9, TweenInfo.new(0.5), {TextTransparency = 0}):Play()
            game:GetService('TweenService'):Create(_TextLabel10, TweenInfo.new(0.5), {TextTransparency = 0}):Play()
            game:GetService('TweenService'):Create(_Frame19, TweenInfo.new(0.5), {BackgroundTransparency = 0}):Play()
            task.wait(p211)
            game:GetService('TweenService'):Create(_TextLabel9, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
            game:GetService('TweenService'):Create(_TextLabel10, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
            game:GetService('TweenService'):Create(_Frame19, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
            task.wait(0.1)
            _Frame19:Destroy()
        end)
    end

    v204 = u203
else
    v204 = u203
end

repeat
    task.wait()
until game:IsLoaded()

if v1 then
    UI = v204:Create('91615486582153')
else
    UI = v204:Create('99550526377485')
end

local _LocalPlayer = game.Players.LocalPlayer
local u218 = Vector3.new(0, 0, 0)

getgenv().AutoDig = false
getgenv().AutoFarm = false
getgenv().CollectTokens = false
getgenv().collectbubble = false
getgenv().placesprinkler = false
getgenv().convertballon = false
getgenv().TrainSnail = false
getgenv().Speed = 16
getgenv().AutoFarmSpeed = false

local _Pollen = _LocalPlayer.CoreStats.Pollen
local _Capacity = _LocalPlayer.CoreStats.Capacity
local _ = game.Players.LocalPlayer.Character
local _ = math.huge
local u221 = {
    PineTreeForest = {
        loc = Vector3.new(-327.4613037109375, 68.4471664428711, -183.5044708251953),
    },
    Dandelion = {
        loc = Vector3.new(-34.25540542602539, 4.447189807891846, 220.86524963378906),
    },
    Sunflower = {
        loc = Vector3.new(-216.62339782714844, 4.447189807891846, 177.5602264404297),
    },
    Mushroom = {
        loc = Vector3.new(-97.478515625, 4.447189807891846, 118.50936889648438),
    },
    Blue_Flower = {
        loc = Vector3.new(148.40052795410156, 4.447190284729004, 101.38568115234375),
    },
    Clover = {
        loc = Vector3.new(154.9808349609375, 33.94717788696289, 194.5747528076172),
    },
    Spider = {
        loc = Vector3.new(-45.04277420043945, 20.447187423706055, -5.353416442871094),
    },
    Strawberry = {
        loc = Vector3.new(-179.03378295898438, 20.447185516357422, -5.379249095916748),
    },
    Bamboo = {
        loc = Vector3.new(132.03982543945313, 20.447189331054688, -26.6138858795166),
    },
    Pineapple = {
        loc = Vector3.new(251.38278198242188, 68.4471664428711, -207.9362030029297),
    },
    Stump = {
        loc = Vector3.new(420.14105224609375, 96.42591857910156, -174.9627685546875),
    },
    Pumpkin = {
        loc = Vector3.new(-201.85940551757813, 68.4471664428711, -184.8004608154297),
    },
    Cactus = {
        loc = Vector3.new(-193.70953369140625, 68.4471664428711, -105.5277328491211),
    },
    Rose = {
        loc = Vector3.new(-326.4270324707031, 20.397188186645508, 126.5758056640625),
    },
    Mountain = {
        loc = Vector3.new(76.49232482910156, 176.4471435546875, -164.65086364746094),
    },
    Coconut = {
        loc = Vector3.new(-262.40863037109375, 71.89717102050781, 466.45220947265625),
    },
    Pepper = {
        loc = Vector3.new(-488.4244079589844, 123.648681640625, 535.5321655273438),
    },
}
local _Sunflower = u221.Sunflower
local _Sunflower2 = u221.Sunflower
local v224, v225, v226 = pairs(game:GetService('Workspace').Honeycombs:GetChildren())
local v227 = false
local v228 = nil

while true do
    local v229

    v226, v229 = v224(v225, v226)

    if v226 == nil then
        break
    end
    if v229:IsA('Model') and v229:FindFirstChild('patharrow') and (v229.patharrow:FindFirstChild('Base') and (v229:FindFirstChild('HiveID') and (v229:FindFirstChild('Owner') and v229.Owner.Value == _LocalPlayer))) then
        u218 = Vector3.new(v229.patharrow.Base.Position.X, v229.patharrow.Base.Position.Y, v229.patharrow.Base.Position.Z) + Vector3.new(0, 1, 0)
        v228 = v229.HiveID.Value
        v227 = true

        break
    end
end

local v230, v231, v232 = pairs(game:GetService('Workspace').Honeycombs:GetChildren())

while true do
    local v233

    v232, v233 = v230(v231, v232)

    if v232 == nil then
        break
    end
    if v233:IsA('Model') and v233:FindFirstChild('patharrow') and (v233.patharrow:FindFirstChild('Base') and (v233:FindFirstChild('HiveID') and (v233:FindFirstChild('Owner') and (v233.Owner.Value == nil and v227 == false)))) then
        u218 = Vector3.new(v233.patharrow.Base.Position.X, v233.patharrow.Base.Position.Y, v233.patharrow.Base.Position.Z) + Vector3.new(0, 1, 0)
        v228 = v233.HiveID.Value

        break
    end
end

game:GetService('ReplicatedStorage').Events.ClaimHive:FireServer(v228)

function Teleport_Bypass(p234)
    if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
        local v235 = CFrame.new(p234)
        local v236 = game:GetService('TweenService'):Create(_LocalPlayer.Character.HumanoidRootPart, TweenInfo.new(2, Enum.EasingStyle.Linear), {CFrame = v235})

        v236:Play()
        v236.Completed:Wait()
    end
end

local _ = ({
    ['The Den'] = CFrame.new(323, 49, 1930),
    Lighthouse = CFrame.new(1464.8, 356.3, 3257.2),
    Safari = CFrame.new(111.853, 11.0005, -998.805),
    Bridge = CFrame.new(112.308, 11.0005, -782.358),
    ["Bob's Shack"] = CFrame.new(260, 8, -2542),
    ['EndTimes Cave'] = CFrame.new(113, -214, -951),
    ['The Swamp'] = CFrame.new(-1209, 132, -801),
    ['The Cabin'] = CFrame.new(1244, 66, 2306),
    Volcano = CFrame.new(-1585, 625, 1140),
    ['Boxed Cars'] = CFrame.new(509, 5.2, -1463),
    ['Tiaga Peak'] = CFrame.new(1560, 410, 3274),
    ['Land Store'] = CFrame.new(258, 5, -99),
    ["Link's Logic"] = CFrame.new(4605, 3, -727),
    ['Palm Island'] = CFrame.new(2549, -5, -42),
    ['Palm Island 2'] = CFrame.new(1960, -5.9, -1501),
    ['Palm Island 3'] = CFrame.new(4344, -5.9, -1813),
    ['Fine Art Shop'] = CFrame.new(5207, -166, 719),
    ['SnowGlow Biome'] = CFrame.new(-1086.85, -5.89978, -945.316),
    Cave = CFrame.new(3581, -179, 430),
    ['Shrine Of Sight'] = CFrame.new(-1600, 195, 919),
    ['Fancy Furnishings'] = CFrame.new(491, 13, -1720),
    Docks = CFrame.new(1114, 3.2, -197),
    ['Strange Man'] = CFrame.new(1061, 20, 1131),
    ['Wood Dropoff'] = CFrame.new(323.406, -2.8, 134.734),
    ['Snow Biome'] = CFrame.new(889.955, 59.7999, 1195.55),
    ['Wood RUs'] = CFrame.new(265, 5, 57),
    ['Green Box'] = CFrame.new(-1668.05, 351.174, 1475.39),
    Spawn = CFrame.new(172, 2, 74),
    ['Cherry Meadow'] = CFrame.new(220.9, 59.8, 1305.8),
    ['Bird Cave'] = CFrame.new(4813.1, 33.5, -978.8),
}).Spawn

game.Players.LocalPlayer.CharacterAdded:Connect(function(p237)
    p237:WaitForChild('Humanoid')

    local v238, v239, v240 = pairs(Enum.HumanoidStateType:GetEnumItems())

    while true do
        local v241

        v240, v241 = v238(v239, v240)

        if v240 == nil then
            break
        end
        if v241 == Enum.HumanoidStateType.Ragdoll or v241 == Enum.HumanoidStateType.FallingDown then
            p237.Humanoid:SetStateEnabled(v241, false)
        end
    end
end)
game.Players.LocalPlayer.Character:WaitForChild('Humanoid')

local v242, v243, v244 = pairs(Enum.HumanoidStateType:GetEnumItems())

while true do
    local v245, v246 = v242(v243, v244)

    if v245 == nil then
        break
    end

    v244 = v245

    if v246 == Enum.HumanoidStateType.Ragdoll or v246 == Enum.HumanoidStateType.FallingDown then
        game.Players.LocalPlayer.Character.Humanoid:SetStateEnabled(v246, false)
    end
end

(game.Players.LocalPlayer.Character or game.Players.LocalPlayer.CharacterAdded:Wait()):WaitForChild('Humanoid')

function MakeHoney()
    game:GetService('ReplicatedStorage').Events.PlayerHiveCommand:FireServer(unpack({
        'ToggleHoneyMaking',
    }))
end

local u247 = nil
local _huge = math.huge
local u249 = nil
local _Part = Instance.new('Part', game:GetService('Workspace'))

_Part.Name = 'combatcrabpart'
_Part.Anchored = true
_Part.Transparency = 1
_Part.Size = Vector3.new(90, 1, 90)
_Part.Position = Vector3.new(-257.52117919922, 105.91863250732, 457.86791992188)
HomeTab = UI:NewTab('Home', '6035145364')

HomeTab:Section('Credits')
HomeTab:TextBox('Owner - .Kron')
HomeTab:TextBox('Version - 1.0')
HomeTab:Section('Settings')
HomeTab:Button('Rejoin Server', function(_)
    game:GetService('TeleportService'):Teleport(game.PlaceId, game:GetService('Players').LocalPlayer)
end)
HomeTab:Section('Discord')
HomeTab:Button('Copy Discord Server', function(_)
    setclipboard('https://discord.gg/QKFNzKyHbw')
    Notify('KronHub', 'Discord Server Copied', 3)
end)

Farming = UI:NewTab('Farming', '6035039429')

Farming:Section('Farming')
Farming:DropDown('Select Field', {
    'Sunflower',
    'Dandelion',
    'Mushroom',
    'Blue_Flower',
    'Clover',
    'Spider',
    'Strawberry',
    'Bamboo',
    'Pineapple',
    'Stump',
    'Pumpkin',
    'Cactus',
    'Rose',
    'PineTreeForest',
    'Mountain',
    'Coconut',
    'Pepper',
}, true, function(p251)
    _Sunflower = u221[p251]
    game:GetService('CoreGui').KronHub.Main.Tabs.TabName.Farming.TextBox.Text = 'Field: ' .. p251
end)
Farming:TextBox('Field: Sunflower')
Farming:Toggle('Autofarm', false, function(p252)
    getgenv().AutoFarm = p252

    if getgenv().AutoFarm ~= true then
        return
    end
    if _Pollen.Value >= _Capacity.Value then
        Teleport_Bypass(u218)
        task.wait(1)
        MakeHoney()

        while true do
            if (_LocalPlayer.Character.HumanoidRootPart.Position - u218).magnitude > 10 then
                if getgenv().AutoFarm == false then
                    return
                end

                Teleport_Bypass(u218)
                task.wait(1)

                if _LocalPlayer.PlayerGui.ScreenGui.ActivateButton.TextBox.Text == 'Make Honey' then
                    MakeHoney()
                end
            end

            task.wait()

            if _Pollen.Value == 0 then
                task.wait(5)
            end
        end
    end

    Teleport_Bypass(_Sunflower.loc)

    if getgenv().placesprinkler == true then
        task.wait(0.5)

        game.Players.LocalPlayer.Character.Humanoid.Jump = true

        game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer(unpack({
            {
                Name = 'Sprinkler Builder',
            },
        }))
        task.wait(0.5)
    end

    getgenv().AutoFarmSpeedOn = true
    getgenv().CollectTokens = true

    if (_LocalPlayer.Character.HumanoidRootPart.Position - _Sunflower.loc).magnitude > 65 then
        Teleport_Bypass(_Sunflower.loc)
    end
    if getgenv().AutoFarm == false then
        getgenv().CollectTokens = false
        getgenv().AutoFarmSpeedOn = false

        return
    end

    task.wait()

    if _Pollen.Value < _Capacity.Value then
    end

    Teleport_Bypass(u218)

    getgenv().AutoFarmSpeedOn = false
    getgenv().CollectTokens = false

    task.wait(1)
    MakeHoney()

    if getgenv().convertballon == true then
        local v253, v254, v255 = pairs(game.Workspace.Balloons.HiveBalloons:GetChildren())

        while true do
            local v256

            v255, v256 = v253(v254, v255)

            if v255 == nil then
                break
            end
            if v256.Name == 'HiveBalloonInstance' then
                u247 = (v256.BalloonBody.Position - _LocalPlayer.Character.HumanoidRootPart.Position).Magnitude

                if u247 <= 25 and u247 < _huge then
                    local v257 = u247

                    u249 = v256
                    _huge = v257
                end
            end
        end

        if u249 then
            repeat
                task.wait()
            until not u249.Parent

            u247 = nil

            local _huge2 = math.huge

            u249 = nil
            _huge = _huge2
        end
    end

    task.wait(5)

    if not task.wait() then
    end
    if getgenv().AutoFarm ~= true then
    else
    end
    if (_LocalPlayer.Character.HumanoidRootPart.Position - u218).magnitude > 10 then
        if getgenv().AutoFarm == false then
            return
        end

        Teleport_Bypass(u218)
        task.wait(1)

        if _LocalPlayer.PlayerGui.ScreenGui.ActivateButton.TextBox.Text == 'Make Honey' then
            MakeHoney()
        end
    end

    task.wait()

    if _Pollen.Value ~= 0 then
    else
    end
end)
Farming:Section('Settings')
Farming:Toggle('Auto Dig', false, function(p259)
    getgenv().AutoDig = p259
end)
Farming:Toggle('Sprinkler', false, function(p260)
    getgenv().placesprinkler = p260
end)
Farming:Toggle('Convert Ballons', false, function(p261)
    getgenv().convertballon = p261
end)
Farming:Section('Extra Settings')
Farming:Toggle('Farm Bubble', false, function(p262)
    getgenv().collectbubble = p262
end)

TabTeleport = UI:NewTab('Teleport', '6031154875')

TabTeleport:Section('Locations')
TabTeleport:DropDown('Select Location', {
    'Sunflower',
    'Dandelion',
    'Mushroom',
    'Blue_Flower',
    'Clover',
    'Spider',
    'Strawberry',
    'Bamboo',
    'Pineapple',
    'Stump',
    'Pumpkin',
    'Cactus',
    'Rose',
    'PineTreeForest',
    'Mountain',
    'Coconut',
    'Pepper',
}, true, function(p263)
    _Sunflower2 = u221[p263]
    game:GetService('CoreGui').KronHub.Main.Tabs.TabName.Teleport.TextBox.Text = 'Location: ' .. p263
end)
TabTeleport:TextBox('Location: Sunflower')
TabTeleport:Button('Teleport to Selected Location', function(_)
    Teleport_Bypass(_Sunflower2.loc)
end)
TabTeleport:Section('Your Hive')
TabTeleport:Button('Teleport to Hive', function(_)
    Teleport_Bypass(u218)
end)

Items = UI:NewTab('Items', '6034941708')

Items:Section('Items')
Items:Button('Use All Buffs [Blue Pollen]', function(_)
    game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer({
        Name = 'Blue Extract',
    })
    wait(0.01)
    game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer({
        Name = 'Glitter',
    })
    wait(0.01)
    game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer({
        Name = 'Glue',
    })
    wait(0.01)
    game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer({
        Name = 'Oil',
    })
    wait(0.01)
    game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer({
        Name = 'Enzymes',
    })
    wait(0.01)
    game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer({
        Name = 'Tropical TDrink',
    })
end)
Items:Button('Use All Buffs [Red Pollen]', function(_)
    game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer({
        Name = 'Red Extract',
    })
    wait(0.01)
    game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer({
        Name = 'Glitter',
    })
    wait(0.01)
    game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer({
        Name = 'Glue',
    })
    wait(0.01)
    game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer({
        Name = 'Oil',
    })
    wait(0.01)
    game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer({
        Name = 'Enzymes',
    })
    wait(0.01)
    game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer({
        Name = 'Tropical TDrink',
    })
end)
Items:Button('Use Blue Extract', function(_)
    game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer({
        Name = 'Blue Extract',
    })
end)
Items:Button('Use Red Extract', function(_)
    game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer({
        Name = 'Red Extract',
    })
end)
Items:Button('Use Glitter', function(_)
    game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer({
        Name = 'Glitter',
    })
end)
Items:Button('Use Glue', function(_)
    game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer({
        Name = 'Glue',
    })
end)
Items:Button('Use Oil', function(_)
    game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer({
        Name = 'Oil',
    })
end)
Items:Button('Use Enzymes', function(_)
    game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer({
        Name = 'Enzymes',
    })
end)
Items:Button('Use Tropical Drink', function(_)
    game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer({
        Name = 'Tropical Drink',
    })
end)
Items:Button('Use Purple Potion', function(_)
    game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer({
        Name = 'Purple Potion',
    })
end)
Items:Button('Use Super Smoothie', function(_)
    game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer({
        Name = 'Super Smoothie',
    })
end)
Items:Button('Use Marshmallow Bee', function(_)
    game:GetService('ReplicatedStorage').Events.PlayerActivesCommand:FireServer({
        Name = 'Marshmallow Bee',
    })
end)
Items:Section('Dispensers')
Items:Button('Use All Dispenserse', function(_)
    game:GetService('ReplicatedStorage').Events.ToyEvent:FireServer('Glue Dispenser')
    wait(0.01)
    game:GetService('ReplicatedStorage').Events.ToyEvent:FireServer('Wealth Clock')
    wait(0.01)
    game:GetService('ReplicatedStorage').Events.ToyEvent:FireServer('Coconut Dispenser')
    wait(0.01)
    game:GetService('ReplicatedStorage').Events.ToyEvent:FireServer('Strawberry Dispenser')
    wait(0.01)
    game:GetService('ReplicatedStorage').Events.ToyEvent:FireServer('Treat Dispenser')
    wait(0.01)
    game:GetService('ReplicatedStorage').Events.ToyEvent:FireServer('Free Ant Pass Dispenser')
    wait(0.01)
    game:GetService('ReplicatedStorage').Events.ToyEvent:FireServer('Blueberry Dispenser')
    wait(0.01)
    game:GetService('ReplicatedStorage').Events.ToyEvent:FireServer('Honey Dispenser')
    wait(0.01)
    game:GetService('ReplicatedStorage').Events.ToyEvent:FireServer('Free Royal Jelly Dispenser')
end)

Combat = UI:NewTab('Combat', '6034287525')

Combat:Section('Combat')
Combat:Toggle('Train Crab', false, function(p264)
    if p264 then
        game:GetService('Workspace'):FindFirstChild('combatcrabpart').CanCollide = true

        Teleport_Bypass(_Part.Position + Vector3.new(0, 4.7, 0))
    else
        game:GetService('Workspace'):FindFirstChild('combatcrabpart').CanCollide = false
    end
end)
Combat:Toggle('Train Snail', false, function(p265)
    if p265 then
        getgenv().TrainSnail = true
    else
        getgenv().TrainSnail = false
    end
end)

Tab6 = UI:NewTab('Setting', '6031280882')

Tab6:Section('Settings')
Tab6:KeyBind('Toggle UI', Enum.KeyCode.LeftAlt, function()
    if game:GetService('CoreGui').KronHub.Enabled then
        game:GetService('CoreGui').KronHub.Enabled = false
    else
        game:GetService('CoreGui').KronHub.Enabled = true
    end
end)
Tab6:Slider('AutoFarm Speed', 16, 16, 55, false, function(p266)
    getgenv().Speed = p266
end)
Tab6:Toggle('Loop AutoFarm Speed', false, function(p267)
    getgenv().AutoFarmSpeed = p267
end)
Notify('KronHub', 'Welcome back!', 3)
Teleport_Bypass(u218)

if not game:GetService('UserInputService').KeyboardEnabled then
    if game.CoreGui:FindFirstChild('DogentScreenGui') then
        game.CoreGui.DogentScreenGui:Destroy()
    end

    local _ScreenGui3 = Instance.new('ScreenGui')

    _ScreenGui3.Name = 'DogentScreenGui'
    _ScreenGui3.Parent = game:GetService('CoreGui')

    local _TextButton8 = Instance.new('TextButton')

    _TextButton8.Name = 'Open'
    _TextButton8.Parent = _ScreenGui3
    _TextButton8.BackgroundColor3 = Color3.fromRGB(29, 29, 35)
    _TextButton8.BorderColor3 = Color3.fromRGB(29, 29, 35)
    _TextButton8.Position = UDim2.new(0.00529315186, 0, 0.41107837, 0)
    _TextButton8.Size = UDim2.new(0, 61, 0, 32)
    _TextButton8.Font = Enum.Font.BuilderSansBold
    _TextButton8.Text = 'Open/Close'
    _TextButton8.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton8.TextSize = 11
    _TextButton8.Active = true
    _TextButton8.Draggable = false

    local _UICorner19 = Instance.new('UICorner')

    _UICorner19.CornerRadius = UDim.new(0, 3)
    _UICorner19.Parent = _TextButton8

    _TextButton8.MouseButton1Click:Connect(function()
        local _KronHub = game:GetService('CoreGui'):FindFirstChild('KronHub')

        if _KronHub then
            _KronHub.Enabled = not _KronHub.Enabled
        end
    end)
end

task.spawn(function()
    while task.wait() do
        if getgenv().AutoDig == true then
            game:GetService('ReplicatedStorage').Events.ToolCollect:FireServer()
        end
    end
end)
task.spawn(function()
    while task.wait() do
        if getgenv().AutoFarmSpeed == true and getgenv().AutoFarmSpeedOn == true then
            game.Players.LocalPlayer.Character:WaitForChild('Humanoid').WalkSpeed = getgenv().Speed
        end
    end
end)
task.spawn(function()
    repeat
        if not task.wait() then
            return
        end
    until getgenv().CollectTokens

    local v272, v273, v274 = pairs(game:GetService('Workspace').Collectibles:GetDescendants())

    if v279:IsA('Part') and (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v279.Position).Magnitude < 50 then
        game.Players.LocalPlayer.Character.Humanoid:MoveTo(v279.Position)

        if getgenv().collectbubble == true then
            local v275, v276, v277 = pairs(game:GetService('Workspace').Particles:GetChildren())

            while true do
                local v278

                v277, v278 = v275(v276, v277)

                if v277 == nil then
                    break
                end
                if v278:IsA('Part') and (v278.Name == 'Bubble' and (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v278.Position).Magnitude < 60) then
                    game.Players.LocalPlayer.Character.Humanoid:MoveTo(v278.Position)

                    break
                end
            end
        end
    end

    local v279

    v274, v279 = v272(v273, v274)

    if v274 ~= nil then
    else
    end

    task.wait(0.6)
end)
task.spawn(function()
    while task.wait() do
        if getgenv().TrainSnail == true and (_LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(422.6567687988281, 96.42591857910156, -175.72012329101563)).magnitude > 30 then
            Teleport_Bypass(Vector3.new(422.6567687988281, 96.42591857910156, -175.72012329101563))
        end
    end
end)

local _FieldDecos = workspace:FindFirstChild('FieldDecos')

if _FieldDecos then
    local v281 = {_FieldDecos}

    while#v281 > 0 do
        local v282 = table.remove(v281)
        local v283, v284, v285 = pairs(v282:GetChildren())

        while true do
            local v286

            v285, v286 = v283(v284, v285)

            if v285 == nil then
                break
            end
            if v286:IsA('BasePart') then
                v286.CanCollide = false
                v286.Transparency = 0.5
            elseif v286:IsA('Model') then
                table.insert(v281, v286)
            end
        end
    end
end

game:GetService('Players').LocalPlayer.Idled:connect(function()
    game:GetService('VirtualInputManager'):SendKeyEvent(true, 'W', false, game)
    task.wait()
    game:GetService('VirtualInputManager'):SendKeyEvent(false, 'W', false, game)
end)
