
local u1 = loadstring(game:HttpGet('https://api.irisapp.ca/Scripts/IrisBetterNotifications.lua'))()
local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _UICorner = Instance.new('UICorner')
local _Frame2 = Instance.new('Frame')
local _UICorner2 = Instance.new('UICorner')
local _Frame3 = Instance.new('Frame')
local _TextLabel = Instance.new('TextLabel')
local _UIPadding = Instance.new('UIPadding')
local _ImageLabel = Instance.new('ImageLabel')
local _TextButton = Instance.new('TextButton')
local _Frame4 = Instance.new('Frame')
local _Frame5 = Instance.new('Frame')
local _ImageLabel2 = Instance.new('ImageLabel')
local _Frame6 = Instance.new('Frame')
local _Frame7 = Instance.new('Frame')
local _UIGradient = Instance.new('UIGradient')
local _ScrollingFrame = Instance.new('ScrollingFrame')
local _Frame8 = Instance.new('Frame')
local _UICorner3 = Instance.new('UICorner')
local _TextLabel2 = Instance.new('TextLabel')
local _UIPadding2 = Instance.new('UIPadding')
local _UIPadding3 = Instance.new('UIPadding')
local _UIListLayout = Instance.new('UIListLayout')
local _Frame9 = Instance.new('Frame')
local _UICorner4 = Instance.new('UICorner')
local _TextLabel3 = Instance.new('TextLabel')
local _TextBox = Instance.new('TextBox')
local _UICorner5 = Instance.new('UICorner')
local _UIPadding4 = Instance.new('UIPadding')
local _Frame10 = Instance.new('Frame')
local _UICorner6 = Instance.new('UICorner')
local _TextLabel4 = Instance.new('TextLabel')
local _UIPadding5 = Instance.new('UIPadding')
local _ImageLabel3 = Instance.new('ImageLabel')
local _UIPadding6 = Instance.new('UIPadding')
local _Frame11 = Instance.new('Frame')
local _UICorner7 = Instance.new('UICorner')
local _TextLabel5 = Instance.new('TextLabel')
local _UIPadding7 = Instance.new('UIPadding')
local _ImageLabel4 = Instance.new('ImageLabel')
local _UIPadding8 = Instance.new('UIPadding')
local _Frame12 = Instance.new('Frame')
local _TextLabel6 = Instance.new('TextLabel')
local _TextButton2 = Instance.new('TextButton')
local _UICorner8 = Instance.new('UICorner')
local _UIPadding9 = Instance.new('UIPadding')

_ScreenGui.Name = 'MyLibrary'
_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_Frame.Name = 'Main'
_Frame.Parent = _ScreenGui
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_Frame.Position = UDim2.new(0.499453962, 0, 0.566486716, 0)
_Frame.Size = UDim2.new(0, 400, 0, 300)
_UICorner.CornerRadius = UDim.new(0, 6)
_UICorner.Parent = _Frame
_Frame2.Name = 'TopBar'
_Frame2.Parent = _Frame
_Frame2.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
_Frame2.Size = UDim2.new(1, 0, 0, 30)
_UICorner2.CornerRadius = UDim.new(0, 6)
_UICorner2.Parent = _Frame2
_Frame3.Name = 'Extension'
_Frame3.Parent = _Frame2
_Frame3.AnchorPoint = Vector2.new(0, 1)
_Frame3.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
_Frame3.BorderSizePixel = 0
_Frame3.Position = UDim2.new(0, 0, 1, 0)
_Frame3.Size = UDim2.new(1, 0, 0.5, 0)
_TextLabel.Name = 'Title'
_TextLabel.Parent = _Frame2
_TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Size = UDim2.new(0.5, 0, 1, 0)
_TextLabel.Font = Enum.Font.Gotham
_TextLabel.Text = 'DX'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextSize = 14
_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
_UIPadding.Parent = _TextLabel
_UIPadding.PaddingLeft = UDim.new(0, 8)
_UIPadding.PaddingTop = UDim.new(0, 1)
_ImageLabel.Name = 'Close'
_ImageLabel.Parent = _Frame2
_ImageLabel.AnchorPoint = Vector2.new(1, 0.5)
_ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Position = UDim2.new(1, -8, 0.5, 0)
_ImageLabel.Size = UDim2.new(0, 14, 0, 14)
_ImageLabel.Image = 'rbxassetid://10884453403'
_TextButton.Parent = _ImageLabel
_TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.BackgroundTransparency = 1
_TextButton.Size = UDim2.new(0, 14, 0, 15)
_TextButton.Font = Enum.Font.SourceSans
_TextButton.Text = ''
_TextButton.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.TextSize = 14
_Frame4.Name = 'Line'
_Frame4.Parent = _Frame2
_Frame4.AnchorPoint = Vector2.new(0, 1)
_Frame4.BackgroundColor3 = Color3.fromRGB(81, 81, 81)
_Frame4.BorderSizePixel = 0
_Frame4.Position = UDim2.new(0, 0, 1, 0)
_Frame4.Size = UDim2.new(1, 0, 0, 1)
_Frame5.Name = 'DropShadowHolder'
_Frame5.Parent = _Frame
_Frame5.BackgroundTransparency = 1
_Frame5.BorderSizePixel = 0
_Frame5.Size = UDim2.new(1, 0, 1, 0)
_Frame5.ZIndex = 0
_ImageLabel2.Name = 'DropShadow'
_ImageLabel2.Parent = _Frame5
_ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageLabel2.BackgroundTransparency = 1
_ImageLabel2.BorderSizePixel = 0
_ImageLabel2.Position = UDim2.new(0.5, 0, 0.5, 0)
_ImageLabel2.Size = UDim2.new(1, 44, 1, 44)
_ImageLabel2.ZIndex = 0
_ImageLabel2.Image = 'rbxassetid://6015897843'
_ImageLabel2.ImageColor3 = Color3.fromRGB(0, 0, 0)
_ImageLabel2.ImageTransparency = 0.5
_ImageLabel2.ScaleType = Enum.ScaleType.Slice
_ImageLabel2.SliceCenter = Rect.new(49, 49, 450, 450)
_Frame6.Name = 'ContentContainer'
_Frame6.Parent = _Frame
_Frame6.AnchorPoint = Vector2.new(1, 0)
_Frame6.BackgroundColor3 = Color3.fromRGB(54, 54, 54)
_Frame6.BackgroundTransparency = 1
_Frame6.Position = UDim2.new(1, -6, 0, 36)
_Frame6.Size = UDim2.new(1, -133, 1, -42)
_Frame7.Name = 'Fade'
_Frame7.Parent = _Frame6
_Frame7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_Frame7.BorderSizePixel = 0
_Frame7.Size = UDim2.new(1, 0, 0, 30)
_Frame7.Visible = false
_Frame7.ZIndex = 10
_UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 40, 40)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 40, 40)),
})
_UIGradient.Rotation = 90
_UIGradient.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.34, 0.24),
    NumberSequenceKeypoint.new(1, 1),
})
_UIGradient.Parent = _Frame7
_ScrollingFrame.Name = 'HomeTab'
_ScrollingFrame.Parent = _Frame6
_ScrollingFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ScrollingFrame.BackgroundTransparency = 1
_ScrollingFrame.BorderSizePixel = 0
_ScrollingFrame.Selectable = false
_ScrollingFrame.Size = UDim2.new(1, 0, 1, 0)
_ScrollingFrame.ScrollBarThickness = 0
_Frame8.Name = 'Warning'
_Frame8.Parent = _ScrollingFrame
_Frame8.BackgroundColor3 = Color3.fromRGB(43, 36, 3)
_Frame8.Position = UDim2.new(-0.656603754, 0, 0, 0)
_Frame8.Size = UDim2.new(0.630188644, 0, 0, 26)
_Frame8.SizeConstraint = Enum.SizeConstraint.RelativeXX
_UICorner3.CornerRadius = UDim.new(0, 4)
_UICorner3.Parent = _Frame8
_TextLabel2.Name = 'Title'
_TextLabel2.Parent = _Frame8
_TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Position = UDim2.new(0.277419418, 0, 0, 0)
_TextLabel2.Size = UDim2.new(0.473768532, 0, 1, 0)
_TextLabel2.Font = Enum.Font.Gotham
_TextLabel2.Text = '\u{fffd}\u{fffd}\u{5bc6}\u{7cfb}\u{7edf}'
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.TextSize = 14
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
_UIPadding2.Parent = _TextLabel2
_UIPadding2.PaddingLeft = UDim.new(0, 8)
_UIPadding2.PaddingTop = UDim.new(0, 1)
_UIPadding3.Parent = _ScrollingFrame
_UIPadding3.PaddingBottom = UDim.new(0, 1)
_UIPadding3.PaddingLeft = UDim.new(0, 1)
_UIPadding3.PaddingRight = UDim.new(0, 1)
_UIPadding3.PaddingTop = UDim.new(0, 1)
_UIListLayout.Parent = _ScrollingFrame
_UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
_UIListLayout.Padding = UDim.new(0, 6)
_Frame9.Name = 'DropdownOpen'
_Frame9.Parent = _Frame
_Frame9.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
_Frame9.ClipsDescendants = true
_Frame9.Position = UDim2.new(0, 0, 0.25666666, 0)
_Frame9.Size = UDim2.new(1, 0, 0, 54)
_UICorner4.CornerRadius = UDim.new(0, 4)
_UICorner4.Parent = _Frame9
_TextLabel3.Name = 'Title'
_TextLabel3.Parent = _Frame9
_TextLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Position = UDim2.new(0.440721661, 0, 0, 0)
_TextLabel3.Size = UDim2.new(1, -20, 0, 20)
_TextLabel3.Font = Enum.Font.Ubuntu
_TextLabel3.Text = '\u{fffd}\u{fffd}\u{8f93}\u{5165}\u{5361}\u{5bc6}'
_TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.TextSize = 14
_TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
_TextBox.Parent = _Frame9
_TextBox.BackgroundColor3 = Color3.fromRGB(85, 85, 85)
_TextBox.Position = UDim2.new(0, 0, 0.476190478, 0)
_TextBox.Size = UDim2.new(0, 386, 0, 22)
_TextBox.Font = Enum.Font.SourceSans
_TextBox.Text = ''
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.TextSize = 14
_UICorner5.CornerRadius = UDim.new(0, 2)
_UICorner5.Parent = _TextBox
_UIPadding4.Parent = _Frame9
_UIPadding4.PaddingBottom = UDim.new(0, 6)
_UIPadding4.PaddingLeft = UDim.new(0, 6)
_UIPadding4.PaddingRight = UDim.new(0, 6)
_UIPadding4.PaddingTop = UDim.new(0, 6)
_Frame10.Name = 'Info'
_Frame10.Parent = _Frame
_Frame10.BackgroundColor3 = Color3.fromRGB(3, 32, 43)
_Frame10.Position = UDim2.new(0.0124999993, 0, 0.600000024, 0)
_Frame10.Size = UDim2.new(0.965000153, 0, 0, 26)
_UICorner6.CornerRadius = UDim.new(0, 4)
_UICorner6.Parent = _Frame10
_TextLabel4.Name = 'Title'
_TextLabel4.Parent = _Frame10
_TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.Position = UDim2.new(0.311855674, 0, 0.0714285746, 0)
_TextLabel4.Size = UDim2.new(1, 0, 1, 0)
_TextLabel4.Font = Enum.Font.Ubuntu
_TextLabel4.Text = '\u{fffd}\u{fffd}\u{5bc6}\u{8bf7}\u{5bfb}\u{627e}\u{811a}\u{672c}\u{4f5c}\u{8005}\u{83b7}\u{53d6}   |' .. getgenv().find
_TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel4.TextSize = 14
_TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
_UIPadding5.Parent = _TextLabel4
_UIPadding5.PaddingLeft = UDim.new(0, 20)
_ImageLabel3.Name = 'Icon'
_ImageLabel3.Parent = _TextLabel4
_ImageLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageLabel3.BackgroundTransparency = 1
_ImageLabel3.Position = UDim2.new(0, -20, 0, 0)
_ImageLabel3.Size = UDim2.new(0, 14, 0, 14)
_ImageLabel3.Image = 'rbxassetid://10889391188'
_ImageLabel3.ImageColor3 = Color3.fromRGB(12, 170, 218)
_UIPadding6.Parent = _Frame10
_UIPadding6.PaddingBottom = UDim.new(0, 6)
_UIPadding6.PaddingLeft = UDim.new(0, 6)
_UIPadding6.PaddingRight = UDim.new(0, 6)
_UIPadding6.PaddingTop = UDim.new(0, 6)
_Frame11.Name = 'Label'
_Frame11.Parent = _Frame
_Frame11.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
_Frame11.Position = UDim2.new(0.0175000001, 0, 0.723333359, 0)
_Frame11.Size = UDim2.new(0.965000212, 0, 0, 26)
_UICorner7.CornerRadius = UDim.new(0, 4)
_UICorner7.Parent = _Frame11
_TextLabel5.Name = 'Title'
_TextLabel5.Parent = _Frame11
_TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel5.BackgroundTransparency = 1
_TextLabel5.Position = UDim2.new(0.399484545, 0, 0, 0)
_TextLabel5.Size = UDim2.new(1, 0, 1, 0)
_TextLabel5.Font = Enum.Font.Ubuntu
_TextLabel5.Text = '\u{fffd}\u{fffd}\u{8bd5}\u{4e2d}'
_TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel5.TextSize = 14
_TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
_UIPadding7.Parent = _TextLabel5
_UIPadding7.PaddingLeft = UDim.new(0, 20)
_ImageLabel4.Name = 'Icon'
_ImageLabel4.Parent = _TextLabel5
_ImageLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageLabel4.BackgroundTransparency = 1
_ImageLabel4.Position = UDim2.new(0, -20, 0, 0)
_ImageLabel4.Size = UDim2.new(0, 14, 0, 14)
_ImageLabel4.Image = 'rbxassetid://10889394367'
_ImageLabel4.ImageColor3 = Color3.fromRGB(127, 127, 127)
_UIPadding8.Parent = _Frame11
_UIPadding8.PaddingBottom = UDim.new(0, 6)
_UIPadding8.PaddingLeft = UDim.new(0, 6)
_UIPadding8.PaddingRight = UDim.new(0, 6)
_UIPadding8.PaddingTop = UDim.new(0, 6)
_Frame12.Name = 'Button'
_Frame12.Parent = _Frame
_Frame12.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
_Frame12.Position = UDim2.new(0.0125000002, 0, 0.469999999, 0)
_Frame12.Size = UDim2.new(0.970000327, 0, 0, 32)
_TextLabel6.Name = 'Title'
_TextLabel6.Parent = _Frame12
_TextLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel6.BackgroundTransparency = 1
_TextLabel6.Position = UDim2.new(0.0292553082, 0, 0, 0)
_TextLabel6.Size = UDim2.new(1, -20, 1, 0)
_TextLabel6.Font = Enum.Font.Ubuntu
_TextLabel6.Text = '\u{fffd}\u{fffd}\u{5b9a}'
_TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel6.TextSize = 14
_TextButton2.Parent = _Frame12
_TextButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.BackgroundTransparency = 1
_TextButton2.Position = UDim2.new(0.00468853675, 0, 0, 0)
_TextButton2.Size = UDim2.new(0, 385, 0, 32)
_TextButton2.Font = Enum.Font.SourceSans
_TextButton2.Text = ''
_TextButton2.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.TextSize = 14
_TextButton2.TextTransparency = 1
_TextButton2.TextWrapped = true
_UICorner8.CornerRadius = UDim.new(0, 4)
_UICorner8.Parent = _TextButton2
_UIPadding9.Parent = _TextButton2
_UIPadding9.PaddingBottom = UDim.new(0, 6)
_UIPadding9.PaddingLeft = UDim.new(0, 6)
_UIPadding9.PaddingRight = UDim.new(0, 6)
_UIPadding9.PaddingTop = UDim.new(0, 6)

local function v49()
    local _LocalScript = Instance.new('LocalScript', _TextButton)

    _LocalScript.Parent.MouseButton1Click:Connect(function()
        _LocalScript.Parent.Parent.Parent.Parent:Destroy()
    end)
end

coroutine.wrap(v49)()

local function v63()
    local _LocalScript2 = Instance.new('LocalScript', _Frame)
    local _UserInputService = game:GetService('UserInputService')
    local _Parent = _LocalScript2.Parent
    local u53 = nil
    local u54 = nil
    local u55 = nil
    local u56 = nil

    local function u59(p57)
        local v58 = p57.Position - u55

        _Parent:TweenPosition(UDim2.new(u56.X.Scale, u56.X.Offset + v58.X, u56.Y.Scale, u56.Y.Offset + v58.Y), Enum.EasingDirection.InOut, Enum.EasingStyle.Sine, 0.04, true)
    end

    _Parent.InputBegan:Connect(function(p60)
        if p60.UserInputType == Enum.UserInputType.MouseButton1 or p60.UserInputType == Enum.UserInputType.Touch then
            u53 = true
            u55 = p60.Position
            u56 = _Parent.Position

            p60.Changed:Connect(function()
                if p60.UserInputState == Enum.UserInputState.End then
                    u53 = false
                end
            end)
        end
    end)
    _Parent.InputChanged:Connect(function(p61)
        if p61.UserInputType == Enum.UserInputType.MouseMovement or p61.UserInputType == Enum.UserInputType.Touch then
            u54 = p61
        end
    end)
    _UserInputService.InputChanged:Connect(function(p62)
        if p62 == u54 and u53 then
            u59(p62)
        end
    end)
end

coroutine.wrap(v63)()

local function v69()
    local _LocalScript3 = Instance.new('LocalScript', _TextButton2)

    _LocalScript3.Parent.MouseButton1Down:connect(function()
        if _LocalScript3.Parent.Parent.Parent.DropdownOpen.TextBox.Text ~= getgenv().key then
            _Frame.Visible = false

            local _WallNotification = u1.WallNotification
            local v66 = {
                MainSettings = {
                    Orientation = 'Left',
                    VisibleSize = UDim2.new(0.5, 0, 0.5, 0),
                    HiddenSize = UDim2.new(0, 0, 0.5, 0),
                    TweenTime = 0.8,
                },
            }

            _WallNotification('\u{fffd}\u{fffd}\u{5bc6}\u{9519}\u{8bef}', '\u{fffd}\u{fffd}\u{91cd}\u{65b0}\u{8f93}\u{5165}', v66)

            _Frame.Visible = true
        else
            _LocalScript3.Parent.Parent.Parent:Destroy()

            local _WallNotification2 = u1.WallNotification
            local v68 = {
                MainSettings = {
                    Orientation = 'Left',
                    VisibleSize = UDim2.new(0.5, 0, 0.5, 0),
                    HiddenSize = UDim2.new(0, 0, 0.5, 0),
                    TweenTime = 0.8,
                },
            }

            _WallNotification2('\u{fffd}\u{fffd}\u{5bc6}\u{6b63}\u{786e}', '\u{fffd}\u{fffd}\u{5728}\u{52a0}\u{8f7d}', v68)
            wait(2)
            SCRIPT()
        end
    end)
end

coroutine.wrap(v69)()
