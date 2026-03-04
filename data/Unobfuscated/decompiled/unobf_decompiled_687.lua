
local u1 = {
    RainbowColorValue = 0,
    HueSelectionPosition = 0,
}
local _UserInputService = game:GetService('UserInputService')
local _TweenService = game:GetService('TweenService')
local _RunService = game:GetService('RunService')
local u5 = game:GetService('Players').LocalPlayer:GetMouse()
local u6 = Color3.fromRGB(44, 120, 224)
local _RightControl = Enum.KeyCode.RightControl
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'KING HUB'
_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

coroutine.wrap(function()
    while wait() do
        u1.RainbowColorValue = u1.RainbowColorValue + 0.00392156862745098
        u1.HueSelectionPosition = u1.HueSelectionPosition + 1

        if u1.RainbowColorValue >= 1 then
            u1.RainbowColorValue = 0
        end
        if u1.HueSelectionPosition == 80 then
            u1.HueSelectionPosition = 0
        end
    end
end)()

local function u21(p9, p10)
    local u11 = nil
    local u12 = nil
    local u13 = nil
    local u14 = nil

    local function u17(p15)
        local v16 = p15.Position - u11

        p10.Position = UDim2.new(u12.X.Scale, u12.X.Offset + v16.X, u12.Y.Scale, u12.Y.Offset + v16.Y)
    end

    p9.InputBegan:Connect(function(p18)
        if p18.UserInputType == Enum.UserInputType.MouseButton1 or p18.UserInputType == Enum.UserInputType.Touch then
            u13 = true
            u11 = p18.Position
            u12 = p10.Position

            p18.Changed:Connect(function()
                if p18.UserInputState == Enum.UserInputState.End then
                    u13 = false
                end
            end)
        end
    end)
    p9.InputChanged:Connect(function(p19)
        if p19.UserInputType == Enum.UserInputType.MouseMovement or p19.UserInputType == Enum.UserInputType.Touch then
            u14 = p19
        end
    end)
    _UserInputService.InputChanged:Connect(function(p20)
        if p20 == u14 and u13 then
            u17(p20)
        end
    end)
end

function u1.Window(_, p22, p23, p24)
    _RightControl = p24 or Enum.KeyCode.RightControl
    u6 = p23 or Color3.fromRGB(44, 120, 224)
    fs = false

    local _Frame = Instance.new('Frame')
    local _Frame2 = Instance.new('Frame')
    local _UIListLayout = Instance.new('UIListLayout')
    local _TextLabel = Instance.new('TextLabel')
    local _Folder = Instance.new('Folder')
    local _Frame3 = Instance.new('Frame')

    _Frame.Name = 'Main'
    _Frame.Parent = _ScreenGui
    _Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    _Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    _Frame.BorderSizePixel = 0
    _Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    _Frame.Size = UDim2.new(0, 0, 0, 0)
    _Frame.ClipsDescendants = true
    _Frame2.Name = 'TabHold'
    _Frame2.Parent = _Frame
    _Frame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _Frame2.BackgroundTransparency = 1
    _Frame2.Position = UDim2.new(0.0339285731, 0, 0.147335425, 0)
    _Frame2.Size = UDim2.new(0, 107, 0, 254)
    _UIListLayout.Name = 'TabHoldLayout'
    _UIListLayout.Parent = _Frame2
    _UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    _UIListLayout.Padding = UDim.new(0, 11)
    _TextLabel.Name = 'Title'
    _TextLabel.Parent = _Frame
    _TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Position = UDim2.new(0.0339285731, 0, 0.0564263314, 0)
    _TextLabel.Size = UDim2.new(0, 200, 0, 23)
    _TextLabel.Font = Enum.Font.GothamSemibold
    _TextLabel.Text = p22
    _TextLabel.TextColor3 = Color3.fromRGB(68, 68, 68)
    _TextLabel.TextSize = 12
    _TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    _Frame3.Name = 'DragFrame'
    _Frame3.Parent = _Frame
    _Frame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _Frame3.BackgroundTransparency = 1
    _Frame3.Size = UDim2.new(0, 560, 0, 41)

    Instance.new('Frame')
    Instance.new('Frame')
    Instance.new('UICorner')
    Instance.new('TextLabel')
    Instance.new('TextLabel')

    _Frame.Visible = true

    local v31 = _Frame

    _Frame.TweenSize(v31, UDim2.new(0, 560, 0, 319), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.6, true)
    u21(_Frame3, _Frame)

    local u32 = false

    _UserInputService.InputBegan:Connect(function(p33, _)
        if p33.KeyCode == _RightControl then
            if u32 ~= false then
                _Frame:TweenSize(UDim2.new(0, 560, 0, 319), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.6, true)

                _ScreenGui.Enabled = true
                u32 = false
            else
                _Frame:TweenSize(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.6, true)

                u32 = true

                wait(0.5)

                _ScreenGui.Enabled = false
            end
        end
    end)

    _Folder.Name = 'TabFolder'
    _Folder.Parent = _Frame

    function u1.ChangePresetColor(_, p34)
        u6 = p34
    end
    function u1.Notification(_, p35, p36, p37)
        local _TextButton = Instance.new('TextButton')
        local _Frame4 = Instance.new('Frame')
        local _TextButton2 = Instance.new('TextButton')
        local _UICorner = Instance.new('UICorner')
        local _TextLabel2 = Instance.new('TextLabel')
        local _TextLabel3 = Instance.new('TextLabel')
        local _TextLabel4 = Instance.new('TextLabel')

        _TextButton.Name = 'NotificationHold'
        _TextButton.Parent = _Frame
        _TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        _TextButton.BackgroundTransparency = 1
        _TextButton.BorderSizePixel = 0
        _TextButton.Size = UDim2.new(0, 560, 0, 319)
        _TextButton.AutoButtonColor = false
        _TextButton.Font = Enum.Font.SourceSans
        _TextButton.Text = ''
        _TextButton.TextColor3 = Color3.fromRGB(0, 0, 0)
        _TextButton.TextSize = 14

        _TweenService:Create(_TextButton, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0.7}):Play()
        wait(0.4)

        _Frame4.Name = 'NotificationFrame'
        _Frame4.Parent = _TextButton
        _Frame4.AnchorPoint = Vector2.new(0.5, 0.5)
        _Frame4.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        _Frame4.BorderSizePixel = 0
        _Frame4.ClipsDescendants = true
        _Frame4.Position = UDim2.new(0.5, 0, 0.498432577, 0)

        local v45 = _Frame4

        _Frame4.TweenSize(v45, UDim2.new(0, 164, 0, 193), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.6, true)

        _TextButton2.Name = 'OkayBtn'
        _TextButton2.Parent = _Frame4
        _TextButton2.BackgroundColor3 = Color3.fromRGB(34, 34, 34)
        _TextButton2.Position = UDim2.new(0.0609756112, 0, 0.720207274, 0)
        _TextButton2.Size = UDim2.new(0, 144, 0, 42)
        _TextButton2.AutoButtonColor = false
        _TextButton2.Font = Enum.Font.SourceSans
        _TextButton2.Text = ''
        _TextButton2.TextColor3 = Color3.fromRGB(0, 0, 0)
        _TextButton2.TextSize = 14
        _UICorner.CornerRadius = UDim.new(0, 5)
        _UICorner.Name = 'OkayBtnCorner'
        _UICorner.Parent = _TextButton2
        _TextLabel2.Name = 'OkayBtnTitle'
        _TextLabel2.Parent = _TextButton2
        _TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel2.BackgroundTransparency = 1
        _TextLabel2.Position = UDim2.new(0.0763888881, 0, 0, 0)
        _TextLabel2.Size = UDim2.new(0, 181, 0, 42)
        _TextLabel2.Font = Enum.Font.Gotham
        _TextLabel2.Text = p37
        _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel2.TextSize = 14
        _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
        _TextLabel3.Name = 'NotificationTitle'
        _TextLabel3.Parent = _Frame4
        _TextLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel3.BackgroundTransparency = 1
        _TextLabel3.Position = UDim2.new(0.0670731738, 0, 0.0829015523, 0)
        _TextLabel3.Size = UDim2.new(0, 143, 0, 26)
        _TextLabel3.Font = Enum.Font.Gotham
        _TextLabel3.Text = p35
        _TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel3.TextSize = 18
        _TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
        _TextLabel4.Name = 'NotificationDesc'
        _TextLabel4.Parent = _Frame4
        _TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel4.BackgroundTransparency = 1
        _TextLabel4.Position = UDim2.new(0.0670000017, 0, 0.218999997, 0)
        _TextLabel4.Size = UDim2.new(0, 143, 0, 91)
        _TextLabel4.Font = Enum.Font.Gotham
        _TextLabel4.Text = p36
        _TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel4.TextSize = 15
        _TextLabel4.TextWrapped = true
        _TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
        _TextLabel4.TextYAlignment = Enum.TextYAlignment.Top

        _TextButton2.MouseEnter:Connect(function()
            _TweenService:Create(_TextButton2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundColor3 = Color3.fromRGB(37, 37, 37),
            }):Play()
        end)
        _TextButton2.MouseLeave:Connect(function()
            _TweenService:Create(_TextButton2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundColor3 = Color3.fromRGB(34, 34, 34),
            }):Play()
        end)
        _TextButton2.MouseButton1Click:Connect(function()
            _Frame4:TweenSize(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.6, true)
            wait(0.4)
            _TweenService:Create(_TextButton, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1}):Play()
            wait(0.3)
            _TextButton:Destroy()
        end)
    end

    return {
        Tab = function(_, p46)
            local _TextButton3 = Instance.new('TextButton')
            local _TextLabel5 = Instance.new('TextLabel')
            local _Frame5 = Instance.new('Frame')
            local _UICorner2 = Instance.new('UICorner')

            _TextButton3.Name = 'TabBtn'
            _TextButton3.Parent = _Frame2
            _TextButton3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _TextButton3.BackgroundTransparency = 1
            _TextButton3.Size = UDim2.new(0, 107, 0, 21)
            _TextButton3.Font = Enum.Font.SourceSans
            _TextButton3.Text = ''
            _TextButton3.TextColor3 = Color3.fromRGB(0, 0, 0)
            _TextButton3.TextSize = 14
            _TextLabel5.Name = 'TabTitle'
            _TextLabel5.Parent = _TextButton3
            _TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _TextLabel5.BackgroundTransparency = 1
            _TextLabel5.Size = UDim2.new(0, 107, 0, 21)
            _TextLabel5.Font = Enum.Font.Gotham
            _TextLabel5.Text = p46
            _TextLabel5.TextColor3 = Color3.fromRGB(150, 150, 150)
            _TextLabel5.TextSize = 14
            _TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
            _Frame5.Name = 'TabBtnIndicator'
            _Frame5.Parent = _TextButton3
            _Frame5.BackgroundColor3 = u6
            _Frame5.BorderSizePixel = 0
            _Frame5.Position = UDim2.new(0, 0, 1, 0)
            _Frame5.Size = UDim2.new(0, 0, 0, 2)
            _UICorner2.Name = 'TabBtnIndicatorCorner'
            _UICorner2.Parent = _Frame5

            coroutine.wrap(function()
                while wait() do
                    _Frame5.BackgroundColor3 = u6
                end
            end)()

            local _ScrollingFrame = Instance.new('ScrollingFrame')
            local _UIListLayout2 = Instance.new('UIListLayout')

            _ScrollingFrame.Name = 'Tab'
            _ScrollingFrame.Parent = _Folder
            _ScrollingFrame.Active = true
            _ScrollingFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _ScrollingFrame.BackgroundTransparency = 1
            _ScrollingFrame.BorderSizePixel = 0
            _ScrollingFrame.Position = UDim2.new(0.31400001, 0, 0.147, 0)
            _ScrollingFrame.Size = UDim2.new(0, 373, 0, 254)
            _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
            _ScrollingFrame.ScrollBarThickness = 3
            _ScrollingFrame.Visible = false
            _UIListLayout2.Name = 'TabLayout'
            _UIListLayout2.Parent = _ScrollingFrame
            _UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
            _UIListLayout2.Padding = UDim.new(0, 6)

            if fs == false then
                fs = true
                _Frame5.Size = UDim2.new(0, 13, 0, 2)
                _TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
                _ScrollingFrame.Visible = true
            end

            _TextButton3.MouseButton1Click:Connect(function()
                local v53 = next
                local v54, v55 = _Folder:GetChildren()

                while true do
                    local v56

                    v55, v56 = v53(v54, v55)

                    if v55 == nil then
                        break
                    end
                    if v56.Name == 'Tab' then
                        v56.Visible = false
                    end

                    _ScrollingFrame.Visible = true
                end

                local v57 = next
                local v58, v59 = _Frame2:GetChildren()

                while true do
                    local v60

                    v59, v60 = v57(v58, v59)

                    if v59 == nil then
                        break
                    end
                    if v60.Name == 'TabBtn' then
                        v60.TabBtnIndicator:TweenSize(UDim2.new(0, 0, 0, 2), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2, true)
                        _Frame5:TweenSize(UDim2.new(0, 13, 0, 2), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2, true)
                        _TweenService:Create(v60.TabTitle, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            TextColor3 = Color3.fromRGB(150, 150, 150),
                        }):Play()
                        _TweenService:Create(_TextLabel5, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            TextColor3 = Color3.fromRGB(255, 255, 255),
                        }):Play()
                    end
                end
            end)

            return {
                Button = function(_, p61, p62)
                    local _TextButton4 = Instance.new('TextButton')
                    local _UICorner3 = Instance.new('UICorner')
                    local _TextLabel6 = Instance.new('TextLabel')

                    _TextButton4.Name = 'Button'
                    _TextButton4.Parent = _ScrollingFrame
                    _TextButton4.BackgroundColor3 = Color3.fromRGB(34, 34, 34)
                    _TextButton4.Size = UDim2.new(0, 363, 0, 42)
                    _TextButton4.AutoButtonColor = false
                    _TextButton4.Font = Enum.Font.SourceSans
                    _TextButton4.Text = ''
                    _TextButton4.TextColor3 = Color3.fromRGB(0, 0, 0)
                    _TextButton4.TextSize = 14
                    _UICorner3.CornerRadius = UDim.new(0, 5)
                    _UICorner3.Name = 'ButtonCorner'
                    _UICorner3.Parent = _TextButton4
                    _TextLabel6.Name = 'ButtonTitle'
                    _TextLabel6.Parent = _TextButton4
                    _TextLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel6.BackgroundTransparency = 1
                    _TextLabel6.Position = UDim2.new(0.0358126722, 0, 0, 0)
                    _TextLabel6.Size = UDim2.new(0, 187, 0, 42)
                    _TextLabel6.Font = Enum.Font.Gotham
                    _TextLabel6.Text = p61
                    _TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel6.TextSize = 14
                    _TextLabel6.TextXAlignment = Enum.TextXAlignment.Left

                    _TextButton4.MouseEnter:Connect(function()
                        _TweenService:Create(_TextButton4, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            BackgroundColor3 = Color3.fromRGB(37, 37, 37),
                        }):Play()
                    end)
                    _TextButton4.MouseLeave:Connect(function()
                        _TweenService:Create(_TextButton4, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            BackgroundColor3 = Color3.fromRGB(34, 34, 34),
                        }):Play()
                    end)
                    _TextButton4.MouseButton1Click:Connect(function()
                        pcall(p62)
                    end)

                    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout2.AbsoluteContentSize.Y)
                end,
                Toggle = function(_, p66, p67, p68)
                    local u69 = false
                    local _TextButton5 = Instance.new('TextButton')
                    local _UICorner4 = Instance.new('UICorner')
                    local _TextLabel7 = Instance.new('TextLabel')
                    local _Frame6 = Instance.new('Frame')
                    local _UICorner5 = Instance.new('UICorner')
                    local _Frame7 = Instance.new('Frame')
                    local _UICorner6 = Instance.new('UICorner')
                    local _Frame8 = Instance.new('Frame')
                    local _UICorner7 = Instance.new('UICorner')
                    local _Frame9 = Instance.new('Frame')
                    local _UICorner8 = Instance.new('UICorner')

                    _TextButton5.Name = 'Toggle'
                    _TextButton5.Parent = _ScrollingFrame
                    _TextButton5.BackgroundColor3 = Color3.fromRGB(34, 34, 34)
                    _TextButton5.Position = UDim2.new(0.215625003, 0, 0.446271926, 0)
                    _TextButton5.Size = UDim2.new(0, 363, 0, 42)
                    _TextButton5.AutoButtonColor = false
                    _TextButton5.Font = Enum.Font.SourceSans
                    _TextButton5.Text = ''
                    _TextButton5.TextColor3 = Color3.fromRGB(0, 0, 0)
                    _TextButton5.TextSize = 14
                    _UICorner4.CornerRadius = UDim.new(0, 5)
                    _UICorner4.Name = 'ToggleCorner'
                    _UICorner4.Parent = _TextButton5
                    _TextLabel7.Name = 'ToggleTitle'
                    _TextLabel7.Parent = _TextButton5
                    _TextLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel7.BackgroundTransparency = 1
                    _TextLabel7.Position = UDim2.new(0.0358126722, 0, 0, 0)
                    _TextLabel7.Size = UDim2.new(0, 187, 0, 42)
                    _TextLabel7.Font = Enum.Font.Gotham
                    _TextLabel7.Text = p66
                    _TextLabel7.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel7.TextSize = 14
                    _TextLabel7.TextXAlignment = Enum.TextXAlignment.Left
                    _Frame6.Name = 'FrameToggle1'
                    _Frame6.Parent = _TextButton5
                    _Frame6.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
                    _Frame6.Position = UDim2.new(0.859504104, 0, 0.285714298, 0)
                    _Frame6.Size = UDim2.new(0, 37, 0, 18)
                    _UICorner5.Name = 'FrameToggle1Corner'
                    _UICorner5.Parent = _Frame6
                    _Frame7.Name = 'FrameToggle2'
                    _Frame7.Parent = _Frame6
                    _Frame7.BackgroundColor3 = Color3.fromRGB(34, 34, 34)
                    _Frame7.Position = UDim2.new(0.0489999987, 0, 0.0930000022, 0)
                    _Frame7.Size = UDim2.new(0, 33, 0, 14)
                    _UICorner6.Name = 'FrameToggle2Corner'
                    _UICorner6.Parent = _Frame7
                    _Frame8.Name = 'FrameToggle3'
                    _Frame8.Parent = _Frame6
                    _Frame8.BackgroundColor3 = u6
                    _Frame8.BackgroundTransparency = 1
                    _Frame8.Size = UDim2.new(0, 37, 0, 18)
                    _UICorner7.Name = 'FrameToggle3Corner'
                    _UICorner7.Parent = _Frame8
                    _Frame9.Name = 'FrameToggleCircle'
                    _Frame9.Parent = _Frame6
                    _Frame9.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
                    _Frame9.Position = UDim2.new(0.127000004, 0, 0.222000003, 0)
                    _Frame9.Size = UDim2.new(0, 10, 0, 10)
                    _UICorner8.Name = 'FrameToggleCircleCorner'
                    _UICorner8.Parent = _Frame9

                    coroutine.wrap(function()
                        while wait() do
                            _Frame8.BackgroundColor3 = u6
                        end
                    end)()
                    _TextButton5.MouseButton1Click:Connect(function()
                        if u69 ~= false then
                            _TweenService:Create(_TextButton5, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(34, 34, 34),
                            }):Play()
                            _TweenService:Create(_Frame6, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0}):Play()
                            _TweenService:Create(_Frame7, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0}):Play()
                            _TweenService:Create(_Frame8, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1}):Play()
                            _TweenService:Create(_Frame9, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(50, 50, 50),
                            }):Play()
                            _Frame9:TweenPosition(UDim2.new(0.127000004, 0, 0.222000003, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2, true)
                        else
                            _TweenService:Create(_TextButton5, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(37, 37, 37),
                            }):Play()
                            _TweenService:Create(_Frame6, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1}):Play()
                            _TweenService:Create(_Frame7, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1}):Play()
                            _TweenService:Create(_Frame8, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0}):Play()
                            _TweenService:Create(_Frame9, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                            }):Play()
                            _Frame9:TweenPosition(UDim2.new(0.587, 0, 0.222000003, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2, true)
                        end

                        u69 = not u69

                        pcall(p68, u69)
                    end)

                    if p67 == true then
                        _TweenService:Create(_TextButton5, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            BackgroundColor3 = Color3.fromRGB(37, 37, 37),
                        }):Play()
                        _TweenService:Create(_Frame6, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1}):Play()
                        _TweenService:Create(_Frame7, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1}):Play()
                        _TweenService:Create(_Frame8, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0}):Play()
                        _TweenService:Create(_Frame9, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                        }):Play()

                        local v81 = _Frame9

                        _Frame9.TweenPosition(v81, UDim2.new(0.587, 0, 0.222000003, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2, true)

                        u69 = not u69
                    end

                    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout2.AbsoluteContentSize.Y)
                end,
                Slider = function(_, p82, p83, p84, p85, p86)
                    local u87 = false
                    local _TextButton6 = Instance.new('TextButton')
                    local _UICorner9 = Instance.new('UICorner')
                    local _TextLabel8 = Instance.new('TextLabel')
                    local _TextLabel9 = Instance.new('TextLabel')
                    local _Frame10 = Instance.new('Frame')
                    local _Frame11 = Instance.new('Frame')
                    local _ImageButton = Instance.new('ImageButton')

                    _TextButton6.Name = 'Slider'
                    _TextButton6.Parent = _ScrollingFrame
                    _TextButton6.BackgroundColor3 = Color3.fromRGB(34, 34, 34)
                    _TextButton6.Position = UDim2.new(-0.48035714, 0, -0.570532918, 0)
                    _TextButton6.Size = UDim2.new(0, 363, 0, 60)
                    _TextButton6.AutoButtonColor = false
                    _TextButton6.Font = Enum.Font.SourceSans
                    _TextButton6.Text = ''
                    _TextButton6.TextColor3 = Color3.fromRGB(0, 0, 0)
                    _TextButton6.TextSize = 14
                    _UICorner9.CornerRadius = UDim.new(0, 5)
                    _UICorner9.Name = 'SliderCorner'
                    _UICorner9.Parent = _TextButton6
                    _TextLabel8.Name = 'SliderTitle'
                    _TextLabel8.Parent = _TextButton6
                    _TextLabel8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel8.BackgroundTransparency = 1
                    _TextLabel8.Position = UDim2.new(0.0358126722, 0, 0, 0)
                    _TextLabel8.Size = UDim2.new(0, 187, 0, 42)
                    _TextLabel8.Font = Enum.Font.Gotham
                    _TextLabel8.Text = p82
                    _TextLabel8.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel8.TextSize = 14
                    _TextLabel8.TextXAlignment = Enum.TextXAlignment.Left
                    _TextLabel9.Name = 'SliderValue'
                    _TextLabel9.Parent = _TextButton6
                    _TextLabel9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel9.BackgroundTransparency = 1
                    _TextLabel9.Position = UDim2.new(0.0358126722, 0, 0, 0)
                    _TextLabel9.Size = UDim2.new(0, 335, 0, 42)
                    _TextLabel9.Font = Enum.Font.Gotham
                    _TextLabel9.Text = tostring(p85 and (math.floor(p85 / p84 * (p84 - p83) + p83) or 0) or 0)
                    _TextLabel9.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel9.TextSize = 14
                    _TextLabel9.TextXAlignment = Enum.TextXAlignment.Right
                    _Frame10.Name = 'SlideFrame'
                    _Frame10.Parent = _TextButton6
                    _Frame10.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
                    _Frame10.BorderSizePixel = 0
                    _Frame10.Position = UDim2.new(0.0342647657, 0, 0.686091602, 0)
                    _Frame10.Size = UDim2.new(0, 335, 0, 3)
                    _Frame11.Name = 'CurrentValueFrame'
                    _Frame11.Parent = _Frame10
                    _Frame11.BackgroundColor3 = u6
                    _Frame11.BorderSizePixel = 0
                    _Frame11.Size = UDim2.new((p85 or 0) / p84, 0, 0, 3)
                    _ImageButton.Name = 'SlideCircle'
                    _ImageButton.Parent = _Frame10
                    _ImageButton.BackgroundColor3 = u6
                    _ImageButton.BackgroundTransparency = 1
                    _ImageButton.Position = UDim2.new((p85 or 0) / p84, -6, -1.30499995, 0)
                    _ImageButton.Size = UDim2.new(0, 11, 0, 11)
                    _ImageButton.Image = 'rbxassetid://3570695787'
                    _ImageButton.ImageColor3 = u6

                    coroutine.wrap(function()
                        while wait() do
                            _Frame11.BackgroundColor3 = u6
                            _ImageButton.ImageColor3 = u6
                        end
                    end)()

                    local function u98(p95)
                        local v96 = UDim2.new(math.clamp((p95.Position.X - _Frame10.AbsolutePosition.X) / _Frame10.AbsoluteSize.X, 0, 1), -6, -1.30499995, 0)

                        _Frame11:TweenSize(UDim2.new(math.clamp((p95.Position.X - _Frame10.AbsolutePosition.X) / _Frame10.AbsoluteSize.X, 0, 1), 0, 0, 3), 'Out', 'Sine', 0.1, true)
                        _ImageButton:TweenPosition(v96, 'Out', 'Sine', 0.1, true)

                        local v97 = math.floor(v96.X.Scale * p84 / p84 * (p84 - p83) + p83)

                        _TextLabel9.Text = tostring(v97)

                        pcall(p86, v97)
                    end

                    _ImageButton.InputBegan:Connect(function(p99)
                        if p99.UserInputType == Enum.UserInputType.MouseButton1 then
                            u87 = true
                        end
                    end)
                    _ImageButton.InputEnded:Connect(function(p100)
                        if p100.UserInputType == Enum.UserInputType.MouseButton1 then
                            u87 = false
                        end
                    end)
                    game:GetService('UserInputService').InputChanged:Connect(function(p101)
                        if u87 and p101.UserInputType == Enum.UserInputType.MouseMovement then
                            u98(p101)
                        end
                    end)

                    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout2.AbsoluteContentSize.Y)
                end,
                Dropdown = function(_, p102, p103, p104)
                    local u105 = false
                    local u106 = 0
                    local v107 = 0
                    local _Frame12 = Instance.new('Frame')
                    local _UICorner10 = Instance.new('UICorner')
                    local _TextButton7 = Instance.new('TextButton')
                    local _TextLabel10 = Instance.new('TextLabel')
                    local _ImageLabel = Instance.new('ImageLabel')
                    local _ScrollingFrame2 = Instance.new('ScrollingFrame')
                    local _UIListLayout3 = Instance.new('UIListLayout')

                    _Frame12.Name = 'Dropdown'
                    _Frame12.Parent = _ScrollingFrame
                    _Frame12.BackgroundColor3 = Color3.fromRGB(34, 34, 34)
                    _Frame12.ClipsDescendants = true
                    _Frame12.Position = UDim2.new(-0.541071415, 0, -0.532915354, 0)
                    _Frame12.Size = UDim2.new(0, 363, 0, 42)
                    _UICorner10.CornerRadius = UDim.new(0, 5)
                    _UICorner10.Name = 'DropdownCorner'
                    _UICorner10.Parent = _Frame12
                    _TextButton7.Name = 'DropdownBtn'
                    _TextButton7.Parent = _Frame12
                    _TextButton7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextButton7.BackgroundTransparency = 1
                    _TextButton7.Size = UDim2.new(0, 363, 0, 42)
                    _TextButton7.Font = Enum.Font.SourceSans
                    _TextButton7.Text = ''
                    _TextButton7.TextColor3 = Color3.fromRGB(0, 0, 0)
                    _TextButton7.TextSize = 14
                    _TextLabel10.Name = 'DropdownTitle'
                    _TextLabel10.Parent = _Frame12
                    _TextLabel10.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel10.BackgroundTransparency = 1
                    _TextLabel10.Position = UDim2.new(0.0358126722, 0, 0, 0)
                    _TextLabel10.Size = UDim2.new(0, 187, 0, 42)
                    _TextLabel10.Font = Enum.Font.Gotham
                    _TextLabel10.Text = p102
                    _TextLabel10.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel10.TextSize = 14
                    _TextLabel10.TextXAlignment = Enum.TextXAlignment.Left
                    _ImageLabel.Name = 'ArrowImg'
                    _ImageLabel.Parent = _TextLabel10
                    _ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _ImageLabel.BackgroundTransparency = 1
                    _ImageLabel.Position = UDim2.new(1.65240645, 0, 0.190476194, 0)
                    _ImageLabel.Size = UDim2.new(0, 26, 0, 26)
                    _ImageLabel.Image = 'http://www.roblox.com/asset/?id=6034818375'
                    _ScrollingFrame2.Name = 'DropItemHolder'
                    _ScrollingFrame2.Parent = _TextLabel10
                    _ScrollingFrame2.Active = true
                    _ScrollingFrame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _ScrollingFrame2.BackgroundTransparency = 1
                    _ScrollingFrame2.BorderSizePixel = 0
                    _ScrollingFrame2.Position = UDim2.new(-0.00400000019, 0, 1.04999995, 0)
                    _ScrollingFrame2.Size = UDim2.new(0, 342, 0, 0)
                    _ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, 0)
                    _ScrollingFrame2.ScrollBarThickness = 3
                    _UIListLayout3.Name = 'DropLayout'
                    _UIListLayout3.Parent = _ScrollingFrame2
                    _UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder

                    _TextButton7.MouseButton1Click:Connect(function()
                        if u105 ~= false then
                            _Frame12:TweenSize(UDim2.new(0, 363, 0, 42), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2, true)
                            _TweenService:Create(_ImageLabel, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Rotation = 0}):Play()
                            wait(0.2)

                            _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout2.AbsoluteContentSize.Y)
                        else
                            _Frame12:TweenSize(UDim2.new(0, 363, 0, 55 + u106), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2, true)
                            _TweenService:Create(_ImageLabel, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Rotation = 270}):Play()
                            wait(0.2)

                            _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout2.AbsoluteContentSize.Y)
                        end

                        u105 = not u105
                    end)

                    local v115 = next
                    local v116 = u106
                    local u117 = _Frame12
                    local u118 = _ImageLabel
                    local u119 = u105
                    local v120 = nil

                    while true do
                        local u121

                        v120, u121 = v115(p103, v120)

                        if v120 == nil then
                            break
                        end

                        v107 = v107 + 1

                        if v107 <= 3 then
                            u106 = v116 + 26
                            _ScrollingFrame2.Size = UDim2.new(0, 342, 0, u106)
                            v116 = u106
                        end

                        local _TextButton8 = Instance.new('TextButton')
                        local _UICorner11 = Instance.new('UICorner')

                        _TextButton8.Name = 'Item'
                        _TextButton8.Parent = _ScrollingFrame2
                        _TextButton8.BackgroundColor3 = Color3.fromRGB(34, 34, 34)
                        _TextButton8.ClipsDescendants = true
                        _TextButton8.Size = UDim2.new(0, 335, 0, 25)
                        _TextButton8.AutoButtonColor = false
                        _TextButton8.Font = Enum.Font.Gotham
                        _TextButton8.Text = u121
                        _TextButton8.TextColor3 = Color3.fromRGB(255, 255, 255)
                        _TextButton8.TextSize = 15
                        _UICorner11.CornerRadius = UDim.new(0, 4)
                        _UICorner11.Name = 'ItemCorner'
                        _UICorner11.Parent = _TextButton8

                        _TextButton8.MouseEnter:Connect(function()
                            _TweenService:Create(_TextButton8, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(37, 37, 37),
                            }):Play()
                        end)
                        _TextButton8.MouseLeave:Connect(function()
                            _TweenService:Create(_TextButton8, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(34, 34, 34),
                            }):Play()
                        end)
                        _TextButton8.MouseButton1Click:Connect(function()
                            u119 = not u119
                            _TextLabel10.Text = p102 .. ' - ' .. u121

                            pcall(p104, u121)
                            u117:TweenSize(UDim2.new(0, 363, 0, 42), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2, true)
                            _TweenService:Create(u118, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Rotation = 0}):Play()
                            wait(0.2)

                            _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout2.AbsoluteContentSize.Y)
                        end)

                        _ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout3.AbsoluteContentSize.Y)
                    end

                    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout2.AbsoluteContentSize.Y)
                end,
                Colorpicker = function(_, p124, p125, p126)
                    local u127 = false
                    local u128 = Color3.fromRGB(0, 0, 0)
                    local u129 = Color3.fromRGB(0, 0, 0)
                    local u130 = nil
                    local u131 = nil
                    local u132 = 1
                    local u133 = 1
                    local u134 = 1
                    local u135 = false
                    local u136 = nil
                    local u137 = nil
                    local _Frame13 = Instance.new('Frame')
                    local _UICorner12 = Instance.new('UICorner')
                    local _TextLabel11 = Instance.new('TextLabel')
                    local _Frame14 = Instance.new('Frame')
                    local _UICorner13 = Instance.new('UICorner')
                    local _TextButton9 = Instance.new('TextButton')
                    local _UICorner14 = Instance.new('UICorner')
                    local _TextLabel12 = Instance.new('TextLabel')
                    local _TextButton10 = Instance.new('TextButton')
                    local _TextButton11 = Instance.new('TextButton')
                    local _UICorner15 = Instance.new('UICorner')
                    local _TextLabel13 = Instance.new('TextLabel')
                    local _Frame15 = Instance.new('Frame')
                    local _UICorner16 = Instance.new('UICorner')
                    local _Frame16 = Instance.new('Frame')
                    local _UICorner17 = Instance.new('UICorner')
                    local _Frame17 = Instance.new('Frame')
                    local _UICorner18 = Instance.new('UICorner')
                    local _Frame18 = Instance.new('Frame')
                    local _UICorner19 = Instance.new('UICorner')
                    local _ImageLabel2 = Instance.new('ImageLabel')
                    local _UICorner20 = Instance.new('UICorner')
                    local _ImageLabel3 = Instance.new('ImageLabel')
                    local _ImageLabel4 = Instance.new('ImageLabel')
                    local _UICorner21 = Instance.new('UICorner')
                    local _UIGradient = Instance.new('UIGradient')
                    local _ImageLabel5 = Instance.new('ImageLabel')

                    _Frame13.Name = 'Colorpicker'
                    _Frame13.Parent = _ScrollingFrame
                    _Frame13.BackgroundColor3 = Color3.fromRGB(34, 34, 34)
                    _Frame13.ClipsDescendants = true
                    _Frame13.Position = UDim2.new(-0.541071415, 0, -0.532915354, 0)
                    _Frame13.Size = UDim2.new(0, 363, 0, 42)
                    _UICorner12.CornerRadius = UDim.new(0, 5)
                    _UICorner12.Name = 'ColorpickerCorner'
                    _UICorner12.Parent = _Frame13
                    _TextLabel11.Name = 'ColorpickerTitle'
                    _TextLabel11.Parent = _Frame13
                    _TextLabel11.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel11.BackgroundTransparency = 1
                    _TextLabel11.Position = UDim2.new(0.0358126722, 0, 0, 0)
                    _TextLabel11.Size = UDim2.new(0, 187, 0, 42)
                    _TextLabel11.Font = Enum.Font.Gotham
                    _TextLabel11.Text = p124
                    _TextLabel11.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel11.TextSize = 14
                    _TextLabel11.TextXAlignment = Enum.TextXAlignment.Left
                    _Frame14.Name = 'BoxColor'
                    _Frame14.Parent = _TextLabel11
                    _Frame14.BackgroundColor3 = Color3.fromRGB(255, 0, 4)
                    _Frame14.Position = UDim2.new(1.60427809, 0, 0.214285716, 0)
                    _Frame14.Size = UDim2.new(0, 41, 0, 23)
                    _UICorner13.CornerRadius = UDim.new(0, 5)
                    _UICorner13.Name = 'BoxColorCorner'
                    _UICorner13.Parent = _Frame14
                    _TextButton9.Name = 'ConfirmBtn'
                    _TextButton9.Parent = _TextLabel11
                    _TextButton9.BackgroundColor3 = Color3.fromRGB(34, 34, 34)
                    _TextButton9.Position = UDim2.new(1.25814295, 0, 1.09037197, 0)
                    _TextButton9.Size = UDim2.new(0, 105, 0, 32)
                    _TextButton9.AutoButtonColor = false
                    _TextButton9.Font = Enum.Font.SourceSans
                    _TextButton9.Text = ''
                    _TextButton9.TextColor3 = Color3.fromRGB(0, 0, 0)
                    _TextButton9.TextSize = 14
                    _UICorner14.CornerRadius = UDim.new(0, 5)
                    _UICorner14.Name = 'ConfirmBtnCorner'
                    _UICorner14.Parent = _TextButton9
                    _TextLabel12.Name = 'ConfirmBtnTitle'
                    _TextLabel12.Parent = _TextButton9
                    _TextLabel12.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel12.BackgroundTransparency = 1
                    _TextLabel12.Size = UDim2.new(0, 33, 0, 32)
                    _TextLabel12.Font = Enum.Font.Gotham
                    _TextLabel12.Text = 'Confirm'
                    _TextLabel12.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel12.TextSize = 14
                    _TextLabel12.TextXAlignment = Enum.TextXAlignment.Left
                    _TextButton10.Name = 'ColorpickerBtn'
                    _TextButton10.Parent = _TextLabel11
                    _TextButton10.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextButton10.BackgroundTransparency = 1
                    _TextButton10.Size = UDim2.new(0, 363, 0, 42)
                    _TextButton10.Font = Enum.Font.SourceSans
                    _TextButton10.Text = ''
                    _TextButton10.TextColor3 = Color3.fromRGB(0, 0, 0)
                    _TextButton10.TextSize = 14
                    _TextButton11.Name = 'RainbowToggle'
                    _TextButton11.Parent = _TextLabel11
                    _TextButton11.BackgroundColor3 = Color3.fromRGB(34, 34, 34)
                    _TextButton11.Position = UDim2.new(1.26349044, 0, 2.12684202, 0)
                    _TextButton11.Size = UDim2.new(0, 104, 0, 32)
                    _TextButton11.AutoButtonColor = false
                    _TextButton11.Font = Enum.Font.SourceSans
                    _TextButton11.Text = ''
                    _TextButton11.TextColor3 = Color3.fromRGB(0, 0, 0)
                    _TextButton11.TextSize = 14
                    _UICorner15.CornerRadius = UDim.new(0, 5)
                    _UICorner15.Name = 'RainbowToggleCorner'
                    _UICorner15.Parent = _TextButton11
                    _TextLabel13.Name = 'RainbowToggleTitle'
                    _TextLabel13.Parent = _TextButton11
                    _TextLabel13.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel13.BackgroundTransparency = 1
                    _TextLabel13.Size = UDim2.new(0, 33, 0, 32)
                    _TextLabel13.Font = Enum.Font.Gotham
                    _TextLabel13.Text = 'Rainbow'
                    _TextLabel13.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel13.TextSize = 14
                    _TextLabel13.TextXAlignment = Enum.TextXAlignment.Left
                    _Frame15.Name = 'FrameRainbowToggle1'
                    _Frame15.Parent = _TextButton11
                    _Frame15.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
                    _Frame15.Position = UDim2.new(0.649999976, 0, 0.186000004, 0)
                    _Frame15.Size = UDim2.new(0, 37, 0, 18)
                    _UICorner16.Name = 'FrameRainbowToggle1Corner'
                    _UICorner16.Parent = _Frame15
                    _Frame16.Name = 'FrameRainbowToggle2'
                    _Frame16.Parent = _Frame15
                    _Frame16.BackgroundColor3 = Color3.fromRGB(34, 34, 34)
                    _Frame16.Position = UDim2.new(0.0590000004, 0, 0.112999998, 0)
                    _Frame16.Size = UDim2.new(0, 33, 0, 14)
                    _UICorner17.Name = 'FrameRainbowToggle2'
                    _UICorner17.Parent = _Frame16
                    _Frame17.Name = 'FrameRainbowToggle3'
                    _Frame17.Parent = _Frame15
                    _Frame17.BackgroundColor3 = Color3.fromRGB(34, 34, 34)
                    _Frame17.BackgroundTransparency = 1
                    _Frame17.Size = UDim2.new(0, 37, 0, 18)
                    _UICorner18.Name = 'FrameToggle3'
                    _UICorner18.Parent = _Frame17
                    _Frame18.Name = 'FrameRainbowToggleCircle'
                    _Frame18.Parent = _Frame15
                    _Frame18.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
                    _Frame18.Position = UDim2.new(0.127000004, 0, 0.222000003, 0)
                    _Frame18.Size = UDim2.new(0, 10, 0, 10)
                    _UICorner19.Name = 'FrameRainbowToggleCircleCorner'
                    _UICorner19.Parent = _Frame18
                    _ImageLabel2.Name = 'Color'
                    _ImageLabel2.Parent = _TextLabel11
                    _ImageLabel2.BackgroundColor3 = Color3.fromRGB(255, 0, 4)
                    _ImageLabel2.Position = UDim2.new(0, 0, 0, 42)
                    _ImageLabel2.Size = UDim2.new(0, 194, 0, 80)
                    _ImageLabel2.ZIndex = 10
                    _ImageLabel2.Image = 'rbxassetid://4155801252'
                    _UICorner20.CornerRadius = UDim.new(0, 3)
                    _UICorner20.Name = 'ColorCorner'
                    _UICorner20.Parent = _ImageLabel2
                    _ImageLabel3.Name = 'ColorSelection'
                    _ImageLabel3.Parent = _ImageLabel2
                    _ImageLabel3.AnchorPoint = Vector2.new(0.5, 0.5)
                    _ImageLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _ImageLabel3.BackgroundTransparency = 1

                    local _new = UDim2.new
                    local v166

                    if p125 then
                        v166 = select(3, Color3.toHSV(p125))
                    else
                        v166 = p125
                    end

                    _ImageLabel3.Position = _new(v166)
                    _ImageLabel3.Size = UDim2.new(0, 18, 0, 18)
                    _ImageLabel3.Image = 'http://www.roblox.com/asset/?id=4805639000'
                    _ImageLabel3.ScaleType = Enum.ScaleType.Fit
                    _ImageLabel3.Visible = false
                    _ImageLabel4.Name = 'Hue'
                    _ImageLabel4.Parent = _TextLabel11
                    _ImageLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _ImageLabel4.Position = UDim2.new(0, 202, 0, 42)
                    _ImageLabel4.Size = UDim2.new(0, 25, 0, 80)
                    _UICorner21.CornerRadius = UDim.new(0, 3)
                    _UICorner21.Name = 'HueCorner'
                    _UICorner21.Parent = _ImageLabel4
                    _UIGradient.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 4)),
                        ColorSequenceKeypoint.new(0.2, Color3.fromRGB(234, 255, 0)),
                        ColorSequenceKeypoint.new(0.4, Color3.fromRGB(21, 255, 0)),
                        ColorSequenceKeypoint.new(0.6, Color3.fromRGB(0, 255, 255)),
                        ColorSequenceKeypoint.new(0.8, Color3.fromRGB(0, 17, 255)),
                        ColorSequenceKeypoint.new(0.9, Color3.fromRGB(255, 0, 251)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 4)),
                    })
                    _UIGradient.Rotation = 270
                    _UIGradient.Name = 'HueGradient'
                    _UIGradient.Parent = _ImageLabel4
                    _ImageLabel5.Name = 'HueSelection'
                    _ImageLabel5.Parent = _ImageLabel4
                    _ImageLabel5.AnchorPoint = Vector2.new(0.5, 0.5)
                    _ImageLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _ImageLabel5.BackgroundTransparency = 1
                    _ImageLabel5.Position = UDim2.new(0.48, 0, 1 - select(1, Color3.toHSV(p125)))
                    _ImageLabel5.Size = UDim2.new(0, 18, 0, 18)
                    _ImageLabel5.Image = 'http://www.roblox.com/asset/?id=4805639000'
                    _ImageLabel5.Visible = false

                    coroutine.wrap(function()
                        while wait() do
                            _Frame17.BackgroundColor3 = u6
                        end
                    end)()
                    _TextButton10.MouseButton1Click:Connect(function()
                        if u127 ~= false then
                            _ImageLabel3.Visible = false
                            _ImageLabel5.Visible = false

                            _Frame13:TweenSize(UDim2.new(0, 363, 0, 42), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2, true)
                            wait(0.2)

                            _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout2.AbsoluteContentSize.Y)
                        else
                            _ImageLabel3.Visible = true
                            _ImageLabel5.Visible = true

                            _Frame13:TweenSize(UDim2.new(0, 363, 0, 132), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2, true)
                            wait(0.2)

                            _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout2.AbsoluteContentSize.Y)
                        end

                        u127 = not u127
                    end)

                    local function u167(_)
                        _Frame14.BackgroundColor3 = Color3.fromHSV(u132, u133, u134)
                        _ImageLabel2.BackgroundColor3 = Color3.fromHSV(u132, 1, 1)

                        pcall(p126, _Frame14.BackgroundColor3)
                    end

                    local u168 = 1 - math.clamp(_ImageLabel5.AbsolutePosition.Y - _ImageLabel4.AbsolutePosition.Y, 0, _ImageLabel4.AbsoluteSize.Y) / _ImageLabel4.AbsoluteSize.Y
                    local u169 = math.clamp(_ImageLabel3.AbsolutePosition.X - _ImageLabel2.AbsolutePosition.X, 0, _ImageLabel2.AbsoluteSize.X) / _ImageLabel2.AbsoluteSize.X
                    local u170 = 1 - math.clamp(_ImageLabel3.AbsolutePosition.Y - _ImageLabel2.AbsolutePosition.Y, 0, _ImageLabel2.AbsoluteSize.Y) / _ImageLabel2.AbsoluteSize.Y

                    _Frame14.BackgroundColor3 = p125
                    _ImageLabel2.BackgroundColor3 = p125

                    pcall(p126, _Frame14.BackgroundColor3)
                    _ImageLabel2.InputBegan:Connect(function(p171)
                        if p171.UserInputType == Enum.UserInputType.MouseButton1 then
                            if u135 then
                                return
                            end
                            if u136 then
                                u136:Disconnect()
                            end

                            u136 = _RunService.RenderStepped:Connect(function()
                                local v172 = math.clamp(u5.X - _ImageLabel2.AbsolutePosition.X, 0, _ImageLabel2.AbsoluteSize.X) / _ImageLabel2.AbsoluteSize.X
                                local v173 = math.clamp(u5.Y - _ImageLabel2.AbsolutePosition.Y, 0, _ImageLabel2.AbsoluteSize.Y) / _ImageLabel2.AbsoluteSize.Y

                                _ImageLabel3.Position = UDim2.new(v172, 0, v173, 0)
                                u169 = v172
                                u170 = 1 - v173

                                u167(true)
                            end)
                        end
                    end)
                    _ImageLabel2.InputEnded:Connect(function(p174)
                        if p174.UserInputType == Enum.UserInputType.MouseButton1 and u136 then
                            u136:Disconnect()
                        end
                    end)
                    _ImageLabel4.InputBegan:Connect(function(p175)
                        if p175.UserInputType == Enum.UserInputType.MouseButton1 then
                            if u135 then
                                return
                            end
                            if u137 then
                                u137:Disconnect()
                            end

                            u137 = _RunService.RenderStepped:Connect(function()
                                local v176 = math.clamp(u5.Y - _ImageLabel4.AbsolutePosition.Y, 0, _ImageLabel4.AbsoluteSize.Y) / _ImageLabel4.AbsoluteSize.Y

                                _ImageLabel5.Position = UDim2.new(0.48, 0, v176, 0)
                                u168 = 1 - v176

                                u167(true)
                            end)
                        end
                    end)
                    _ImageLabel4.InputEnded:Connect(function(p177)
                        if p177.UserInputType == Enum.UserInputType.MouseButton1 and u137 then
                            u137:Disconnect()
                        end
                    end)
                    _TextButton11.MouseButton1Down:Connect(function()
                        u135 = not u135

                        if u136 then
                            u136:Disconnect()
                        end
                        if u137 then
                            u137:Disconnect()
                        end
                        if u135 then
                            _TweenService:Create(_Frame15, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1}):Play()
                            _TweenService:Create(_Frame16, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1}):Play()
                            _TweenService:Create(_Frame17, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0}):Play()
                            _TweenService:Create(_Frame18, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                            }):Play()
                            _Frame18:TweenPosition(UDim2.new(0.587, 0, 0.222000003, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2, true)

                            u128 = _Frame14.BackgroundColor3
                            u129 = _ImageLabel2.BackgroundColor3
                            u130 = _ImageLabel3.Position
                            u131 = _ImageLabel5.Position

                            while u135 do
                                _Frame14.BackgroundColor3 = Color3.fromHSV(u1.RainbowColorValue, 1, 1)
                                _ImageLabel2.BackgroundColor3 = Color3.fromHSV(u1.RainbowColorValue, 1, 1)
                                _ImageLabel3.Position = UDim2.new(1, 0, 0, 0)
                                _ImageLabel5.Position = UDim2.new(0.48, 0, 0, u1.HueSelectionPosition)

                                pcall(p126, _Frame14.BackgroundColor3)
                                wait()
                            end
                        elseif not u135 then
                            _TweenService:Create(_Frame15, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0}):Play()
                            _TweenService:Create(_Frame16, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0}):Play()
                            _TweenService:Create(_Frame17, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1}):Play()
                            _TweenService:Create(_Frame18, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(50, 50, 50),
                            }):Play()
                            _Frame18:TweenPosition(UDim2.new(0.127000004, 0, 0.222000003, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2, true)

                            _Frame14.BackgroundColor3 = u128
                            _ImageLabel2.BackgroundColor3 = u129
                            _ImageLabel3.Position = u130
                            _ImageLabel5.Position = u131

                            pcall(p126, _Frame14.BackgroundColor3)
                        end
                    end)
                    _TextButton9.MouseButton1Click:Connect(function()
                        _ImageLabel3.Visible = false
                        _ImageLabel5.Visible = false

                        _Frame13:TweenSize(UDim2.new(0, 363, 0, 42), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 0.2, true)
                        wait(0.2)

                        _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout2.AbsoluteContentSize.Y)
                    end)

                    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout2.AbsoluteContentSize.Y)
                end,
                Label = function(_, p178)
                    local _TextButton12 = Instance.new('TextButton')
                    local _UICorner22 = Instance.new('UICorner')
                    local _TextLabel14 = Instance.new('TextLabel')

                    _TextButton12.Name = 'Button'
                    _TextButton12.Parent = _ScrollingFrame
                    _TextButton12.BackgroundColor3 = Color3.fromRGB(34, 34, 34)
                    _TextButton12.Size = UDim2.new(0, 363, 0, 42)
                    _TextButton12.AutoButtonColor = false
                    _TextButton12.Font = Enum.Font.SourceSans
                    _TextButton12.Text = ''
                    _TextButton12.TextColor3 = Color3.fromRGB(0, 0, 0)
                    _TextButton12.TextSize = 14
                    _UICorner22.CornerRadius = UDim.new(0, 5)
                    _UICorner22.Name = 'ButtonCorner'
                    _UICorner22.Parent = _TextButton12
                    _TextLabel14.Name = 'ButtonTitle'
                    _TextLabel14.Parent = _TextButton12
                    _TextLabel14.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel14.BackgroundTransparency = 1
                    _TextLabel14.Position = UDim2.new(0.0358126722, 0, 0, 0)
                    _TextLabel14.Size = UDim2.new(0, 187, 0, 42)
                    _TextLabel14.Font = Enum.Font.Gotham
                    _TextLabel14.Text = p178
                    _TextLabel14.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel14.TextSize = 14
                    _TextLabel14.TextXAlignment = Enum.TextXAlignment.Left
                    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout2.AbsoluteContentSize.Y)
                end,
                Textbox = function(_, p182, p183, p184)
                    local _Frame19 = Instance.new('Frame')
                    local _UICorner23 = Instance.new('UICorner')
                    local _TextLabel15 = Instance.new('TextLabel')
                    local _Frame20 = Instance.new('Frame')
                    local _UICorner24 = Instance.new('UICorner')
                    local _TextBox = Instance.new('TextBox')

                    _Frame19.Name = 'Textbox'
                    _Frame19.Parent = _ScrollingFrame
                    _Frame19.BackgroundColor3 = Color3.fromRGB(34, 34, 34)
                    _Frame19.ClipsDescendants = true
                    _Frame19.Position = UDim2.new(-0.541071415, 0, -0.532915354, 0)
                    _Frame19.Size = UDim2.new(0, 363, 0, 42)
                    _UICorner23.CornerRadius = UDim.new(0, 5)
                    _UICorner23.Name = 'TextboxCorner'
                    _UICorner23.Parent = _Frame19
                    _TextLabel15.Name = 'TextboxTitle'
                    _TextLabel15.Parent = _Frame19
                    _TextLabel15.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel15.BackgroundTransparency = 1
                    _TextLabel15.Position = UDim2.new(0.0358126722, 0, 0, 0)
                    _TextLabel15.Size = UDim2.new(0, 187, 0, 42)
                    _TextLabel15.Font = Enum.Font.Gotham
                    _TextLabel15.Text = p182
                    _TextLabel15.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel15.TextSize = 14
                    _TextLabel15.TextXAlignment = Enum.TextXAlignment.Left
                    _Frame20.Name = 'TextboxFrame'
                    _Frame20.Parent = _TextLabel15
                    _Frame20.BackgroundColor3 = Color3.fromRGB(37, 37, 37)
                    _Frame20.Position = UDim2.new(1.28877008, 0, 0.214285716, 0)
                    _Frame20.Size = UDim2.new(0, 100, 0, 23)
                    _UICorner24.CornerRadius = UDim.new(0, 5)
                    _UICorner24.Name = 'TextboxFrameCorner'
                    _UICorner24.Parent = _Frame20
                    _TextBox.Parent = _Frame20
                    _TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextBox.BackgroundTransparency = 1
                    _TextBox.Size = UDim2.new(0, 100, 0, 23)
                    _TextBox.Font = Enum.Font.Gotham
                    _TextBox.Text = ''
                    _TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _TextBox.TextSize = 14

                    _TextBox.FocusLost:Connect(function(p191)
                        if p191 and #_TextBox.Text > 0 then
                            pcall(p184, _TextBox.Text)

                            if p183 then
                                _TextBox.Text = ''
                            end
                        end
                    end)

                    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout2.AbsoluteContentSize.Y)
                end,
                Bind = function(_, p192, p193, p194)
                    local u195 = false
                    local _Name = p193.Name
                    local _TextButton13 = Instance.new('TextButton')
                    local _UICorner25 = Instance.new('UICorner')
                    local _TextLabel16 = Instance.new('TextLabel')
                    local _TextLabel17 = Instance.new('TextLabel')

                    _TextButton13.Name = 'Bind'
                    _TextButton13.Parent = _ScrollingFrame
                    _TextButton13.BackgroundColor3 = Color3.fromRGB(34, 34, 34)
                    _TextButton13.Size = UDim2.new(0, 363, 0, 42)
                    _TextButton13.AutoButtonColor = false
                    _TextButton13.Font = Enum.Font.SourceSans
                    _TextButton13.Text = ''
                    _TextButton13.TextColor3 = Color3.fromRGB(0, 0, 0)
                    _TextButton13.TextSize = 14
                    _UICorner25.CornerRadius = UDim.new(0, 5)
                    _UICorner25.Name = 'BindCorner'
                    _UICorner25.Parent = _TextButton13
                    _TextLabel16.Name = 'BindTitle'
                    _TextLabel16.Parent = _TextButton13
                    _TextLabel16.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel16.BackgroundTransparency = 1
                    _TextLabel16.Position = UDim2.new(0.0358126722, 0, 0, 0)
                    _TextLabel16.Size = UDim2.new(0, 187, 0, 42)
                    _TextLabel16.Font = Enum.Font.Gotham
                    _TextLabel16.Text = p192
                    _TextLabel16.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel16.TextSize = 14
                    _TextLabel16.TextXAlignment = Enum.TextXAlignment.Left
                    _TextLabel17.Name = 'BindText'
                    _TextLabel17.Parent = _TextButton13
                    _TextLabel17.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel17.BackgroundTransparency = 1
                    _TextLabel17.Position = UDim2.new(0.0358126722, 0, 0, 0)
                    _TextLabel17.Size = UDim2.new(0, 337, 0, 42)
                    _TextLabel17.Font = Enum.Font.Gotham
                    _TextLabel17.Text = _Name
                    _TextLabel17.TextColor3 = Color3.fromRGB(255, 255, 255)
                    _TextLabel17.TextSize = 14
                    _TextLabel17.TextXAlignment = Enum.TextXAlignment.Right
                    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout2.AbsoluteContentSize.Y)

                    _TextButton13.MouseButton1Click:Connect(function()
                        _TextLabel17.Text = '...'
                        u195 = true

                        local v201 = game:GetService('UserInputService').InputBegan:wait()

                        if v201.KeyCode.Name == 'Unknown' then
                            u195 = false
                        else
                            _TextLabel17.Text = v201.KeyCode.Name
                            _Name = v201.KeyCode.Name
                            u195 = false
                        end
                    end)
                    game:GetService('UserInputService').InputBegan:connect(function(p202, p203)
                        if not p203 and (p202.KeyCode.Name == _Name and u195 == false) then
                            pcall(p194)
                        end
                    end)
                end,
            }
        end,
    }
end

return u1
