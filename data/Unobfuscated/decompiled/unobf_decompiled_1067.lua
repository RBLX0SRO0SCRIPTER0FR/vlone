
local v1 = {}
local _TweenService = game:GetService('TweenService')
local _UserInputService = game:GetService('UserInputService')
local _ = game:GetService('Players').LocalPlayer
local _HttpService = game:GetService('HttpService')
local u5 = 'WoWTeamHub_Settings.json'

_G.savedStates = _G.savedStates or {}

local function u9()
    if writefile then
        local v7, v8 = pcall(function()
            local v6 = _HttpService

            writefile(u5, v6:JSONEncode(_G.savedStates))
        end)

        if v7 then
            print('[WoW Hub] \u{c9}tats sauvegard\u{e9}s')
        else
            warn('[WoW Hub] Erreur sauvegarde:', v8)
        end
    end
end

(function()
    if isfile and (readfile and isfile(u5)) then
        local v10, v11 = pcall(readfile, u5)

        if v10 then
            local v12, v13 = pcall(_HttpService.JSONDecode, _HttpService, v11)

            if v12 and type(v13) == 'table' then
                _G.savedStates = v13

                print('[WoW Hub] \u{c9}tats charg\u{e9}s:', #v13, 'entr\u{e9}es')
            end
        end
    end
end)()

local u14 = {
    Primary = Color3.fromRGB(34, 197, 94),
    Secondary = Color3.fromRGB(5, 150, 105),
    Accent = Color3.fromRGB(132, 204, 22),
    Success = Color3.fromRGB(16, 185, 129),
    Background = Color3.fromRGB(10, 12, 10),
    Surface = Color3.fromRGB(15, 20, 15),
    SurfaceLight = Color3.fromRGB(22, 28, 22),
    Text = Color3.fromRGB(235, 245, 235),
    TextSecondary = Color3.fromRGB(160, 175, 160),
    TextMuted = Color3.fromRGB(110, 120, 110),
    Border = Color3.fromRGB(40, 55, 40),
    Hover = Color3.fromRGB(30, 42, 30),
}

local function u23(p15, p16, p17, p18, p19)
    local v20 = p18 or Enum.EasingStyle.Quint
    local v21 = p19 or Enum.EasingDirection.Out
    local v22 = _TweenService:Create(p15, TweenInfo.new(p17 or 0.3, v20, v21), p16)

    v22:Play()

    return v22
end
local function u27(p24, p25, p26)
    return u23(p24, p25, p26 or 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end
local function u39(p28, p29)
    local u30 = false
    local u31 = nil
    local u32 = nil
    local u33 = nil

    p29.InputBegan:Connect(function(p34)
        if p34.UserInputType == Enum.UserInputType.MouseButton1 then
            u30 = true
            u32 = p34.Position
            u33 = p28.Position
        end
    end)
    p29.InputChanged:Connect(function(p35)
        if p35.UserInputType == Enum.UserInputType.MouseMovement then
            u31 = p35
        end
    end)
    _UserInputService.InputChanged:Connect(function(p36)
        if p36 == u31 and u30 then
            local v37 = p36.Position - u32

            p28.Position = UDim2.new(u33.X.Scale, u33.X.Offset + v37.X, u33.Y.Scale, u33.Y.Offset + v37.Y)
        end
    end)
    p29.InputEnded:Connect(function(p38)
        if p38.UserInputType == Enum.UserInputType.MouseButton1 then
            u30 = false
        end
    end)
end

function v1.CreateWindow(_, p40)
    local u41 = {
        Tabs = {},
        CurrentTab = nil,
    }
    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Name = 'WoWTeamHubV6'
    _ScreenGui.Parent = game.CoreGui
    _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _ScreenGui.ResetOnSpawn = false

    local _Frame = Instance.new('Frame')

    _Frame.Name = 'MainFrame'
    _Frame.Parent = _ScreenGui
    _Frame.BackgroundColor3 = u14.Background
    _Frame.BackgroundTransparency = 0.05
    _Frame.BorderSizePixel = 0
    _Frame.Position = UDim2.new(0.5, -300, 0.5, -225)
    _Frame.Size = UDim2.new(0, 0, 0, 0)
    _Frame.ClipsDescendants = true

    u27(_Frame, {
        Size = UDim2.new(0, 600, 0, 450),
    }, 0.6)

    local _UICorner = Instance.new('UICorner')

    _UICorner.CornerRadius = UDim.new(0, 20)
    _UICorner.Parent = _Frame

    local _UIStroke = Instance.new('UIStroke')

    _UIStroke.Parent = _Frame
    _UIStroke.Color = u14.Primary
    _UIStroke.Thickness = 2
    _UIStroke.Transparency = 0.5
    _UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    local _ImageLabel = Instance.new('ImageLabel')

    _ImageLabel.Name = 'Shadow'
    _ImageLabel.Parent = _Frame
    _ImageLabel.BackgroundTransparency = 1
    _ImageLabel.Position = UDim2.new(0, -20, 0, -20)
    _ImageLabel.Size = UDim2.new(1, 40, 1, 40)
    _ImageLabel.ZIndex = 0
    _ImageLabel.Image = 'rbxassetid://5028857084'
    _ImageLabel.ImageColor3 = Color3.fromRGB(0, 0, 0)
    _ImageLabel.ImageTransparency = 0.3

    local _Frame2 = Instance.new('Frame')

    _Frame2.Name = 'TopBar'
    _Frame2.Parent = _Frame
    _Frame2.BackgroundColor3 = u14.Surface
    _Frame2.BackgroundTransparency = 0.3
    _Frame2.BorderSizePixel = 0
    _Frame2.Size = UDim2.new(1, 0, 0, 60)

    local _UICorner2 = Instance.new('UICorner')

    _UICorner2.CornerRadius = UDim.new(0, 20)
    _UICorner2.Parent = _Frame2

    local _UIGradient = Instance.new('UIGradient')

    _UIGradient.Parent = _Frame2
    _UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, u14.Surface),
        ColorSequenceKeypoint.new(1, u14.SurfaceLight),
    })
    _UIGradient.Rotation = 90

    local _Frame3 = Instance.new('Frame')

    _Frame3.Name = 'LogoContainer'
    _Frame3.Parent = _Frame2
    _Frame3.BackgroundColor3 = u14.Primary
    _Frame3.BorderSizePixel = 0
    _Frame3.Position = UDim2.new(0, 15, 0.5, -18)
    _Frame3.Size = UDim2.new(0, 36, 0, 36)

    local _UICorner3 = Instance.new('UICorner')

    _UICorner3.CornerRadius = UDim.new(0, 10)
    _UICorner3.Parent = _Frame3

    local _ImageLabel2 = Instance.new('ImageLabel')

    _ImageLabel2.Parent = _Frame3
    _ImageLabel2.BackgroundTransparency = 1
    _ImageLabel2.Size = UDim2.new(1, 0, 1, 0)
    _ImageLabel2.Image = 'rbxassetid://101049740054441'
    _ImageLabel2.ScaleType = Enum.ScaleType.Fit

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Name = 'Title'
    _TextLabel.Parent = _Frame2
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Position = UDim2.new(0, 60, 0, 12)
    _TextLabel.Size = UDim2.new(0, 300, 0, 24)
    _TextLabel.Font = Enum.Font.GothamBold
    _TextLabel.Text = p40 or 'WoW Team Hub'
    _TextLabel.TextColor3 = u14.Text
    _TextLabel.TextSize = 18
    _TextLabel.TextXAlignment = Enum.TextXAlignment.Left

    local _Frame4 = Instance.new('Frame')

    _Frame4.Parent = _Frame2
    _Frame4.BackgroundColor3 = u14.Primary
    _Frame4.BorderSizePixel = 0
    _Frame4.Position = UDim2.new(0, 60, 0, 38)
    _Frame4.Size = UDim2.new(0, 45, 0, 16)

    local _UICorner4 = Instance.new('UICorner')

    _UICorner4.CornerRadius = UDim.new(0, 8)
    _UICorner4.Parent = _Frame4

    local _TextLabel2 = Instance.new('TextLabel')

    _TextLabel2.Parent = _Frame4
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Size = UDim2.new(1, 0, 1, 0)
    _TextLabel2.Font = Enum.Font.GothamBold
    _TextLabel2.Text = 'v6.0'
    _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel2.TextSize = 10

    local _Frame5 = Instance.new('Frame')

    _Frame5.Parent = _Frame2
    _Frame5.BackgroundTransparency = 1
    _Frame5.Position = UDim2.new(1, -100, 0.5, -15)
    _Frame5.Size = UDim2.new(0, 90, 0, 30)

    local _UIListLayout = Instance.new('UIListLayout')

    _UIListLayout.Parent = _Frame5
    _UIListLayout.FillDirection = Enum.FillDirection.Horizontal
    _UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
    _UIListLayout.Padding = UDim.new(0, 8)

    local _TextButton = Instance.new('TextButton')

    _TextButton.Name = 'MinimizeBtn'
    _TextButton.Parent = _Frame5
    _TextButton.BackgroundColor3 = u14.SurfaceLight
    _TextButton.BorderSizePixel = 0
    _TextButton.Size = UDim2.new(0, 30, 0, 30)
    _TextButton.Font = Enum.Font.GothamBold
    _TextButton.Text = '\u{2212}'
    _TextButton.TextColor3 = u14.Text
    _TextButton.TextSize = 18
    _TextButton.AutoButtonColor = false

    local _UICorner5 = Instance.new('UICorner')

    _UICorner5.CornerRadius = UDim.new(0, 8)
    _UICorner5.Parent = _TextButton

    local _Frame6 = Instance.new('Frame')

    _Frame6.Parent = _Frame
    _Frame6.BackgroundTransparency = 1
    _Frame6.Position = UDim2.new(0, 0, 0, 60)
    _Frame6.Size = UDim2.new(1, 0, 1, -60)

    local _ScrollingFrame = Instance.new('ScrollingFrame')

    _ScrollingFrame.Name = 'Sidebar'
    _ScrollingFrame.Parent = _Frame6
    _ScrollingFrame.BackgroundColor3 = u14.Surface
    _ScrollingFrame.BackgroundTransparency = 0.5
    _ScrollingFrame.BorderSizePixel = 0
    _ScrollingFrame.Position = UDim2.new(0, 10, 0, 10)
    _ScrollingFrame.Size = UDim2.new(0, 150, 1, -20)
    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    _ScrollingFrame.ScrollBarThickness = 4
    _ScrollingFrame.ScrollBarImageColor3 = u14.Primary
    _ScrollingFrame.ScrollBarImageTransparency = 0.5

    local _UICorner6 = Instance.new('UICorner')

    _UICorner6.CornerRadius = UDim.new(0, 12)
    _UICorner6.Parent = _ScrollingFrame

    local _UIListLayout2 = Instance.new('UIListLayout')

    _UIListLayout2.Parent = _ScrollingFrame
    _UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
    _UIListLayout2.Padding = UDim.new(0, 6)

    local v65 = _UIListLayout2

    _UIListLayout2.GetPropertyChangedSignal(v65, 'AbsoluteContentSize'):Connect(function()
        _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout2.AbsoluteContentSize.Y + 24)
    end)

    local _UIPadding = Instance.new('UIPadding')

    _UIPadding.Parent = _ScrollingFrame
    _UIPadding.PaddingTop = UDim.new(0, 12)
    _UIPadding.PaddingLeft = UDim.new(0, 8)
    _UIPadding.PaddingRight = UDim.new(0, 8)
    _UIPadding.PaddingBottom = UDim.new(0, 12)

    local _Frame7 = Instance.new('Frame')

    _Frame7.Name = 'ContentContainer'
    _Frame7.Parent = _Frame6
    _Frame7.BackgroundColor3 = u14.Surface
    _Frame7.BackgroundTransparency = 0.5
    _Frame7.BorderSizePixel = 0
    _Frame7.Position = UDim2.new(0, 170, 0, 10)
    _Frame7.Size = UDim2.new(1, -180, 1, -20)

    local _UICorner7 = Instance.new('UICorner')

    _UICorner7.CornerRadius = UDim.new(0, 12)
    _UICorner7.Parent = _Frame7

    local u69 = false
    local u70 = UDim2.new(0, 600, 0, 450)

    _TextButton.MouseButton1Click:Connect(function()
        u69 = not u69

        if u69 then
            u27(_Frame, {
                Size = UDim2.new(0, 600, 0, 60),
            }, 0.4)

            _TextButton.Text = '\u{25a1}'
        else
            u27(_Frame, {Size = u70}, 0.4)

            _TextButton.Text = '\u{2212}'
        end
    end)
    _TextButton.MouseEnter:Connect(function()
        u23(_TextButton, {
            BackgroundColor3 = u14.Hover,
        }, 0.2)
    end)
    _TextButton.MouseLeave:Connect(function()
        u23(_TextButton, {
            BackgroundColor3 = u14.SurfaceLight,
        }, 0.2)
    end)
    u39(_Frame, _Frame2)

    function u41.CreateTab(_, p71, _)
        local u72 = {Elements = {}}
        local _TextButton2 = Instance.new('TextButton')

        _TextButton2.Name = p71
        _TextButton2.Parent = _ScrollingFrame
        _TextButton2.BackgroundColor3 = u14.SurfaceLight
        _TextButton2.BorderSizePixel = 0
        _TextButton2.Size = UDim2.new(1, 0, 0, 38)
        _TextButton2.Font = Enum.Font.GothamSemibold
        _TextButton2.Text = '  ' .. p71
        _TextButton2.TextColor3 = u14.TextSecondary
        _TextButton2.TextSize = 13
        _TextButton2.TextXAlignment = Enum.TextXAlignment.Left
        _TextButton2.AutoButtonColor = false

        local _UICorner8 = Instance.new('UICorner')

        _UICorner8.CornerRadius = UDim.new(0, 10)
        _UICorner8.Parent = _TextButton2

        local _Frame8 = Instance.new('Frame')

        _Frame8.Name = 'ActiveIndicator'
        _Frame8.Parent = _TextButton2
        _Frame8.BackgroundColor3 = u14.Primary
        _Frame8.BorderSizePixel = 0
        _Frame8.Position = UDim2.new(0, 0, 0, 0)
        _Frame8.Size = UDim2.new(0, 0, 1, 0)

        local _UICorner9 = Instance.new('UICorner')

        _UICorner9.CornerRadius = UDim.new(0, 10)
        _UICorner9.Parent = _Frame8

        local _ScrollingFrame2 = Instance.new('ScrollingFrame')

        _ScrollingFrame2.Name = p71 .. 'Content'
        _ScrollingFrame2.Parent = _Frame7
        _ScrollingFrame2.BackgroundTransparency = 1
        _ScrollingFrame2.BorderSizePixel = 0
        _ScrollingFrame2.Size = UDim2.new(1, 0, 1, 0)
        _ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, 0)
        _ScrollingFrame2.ScrollBarThickness = 4
        _ScrollingFrame2.ScrollBarImageColor3 = u14.Primary
        _ScrollingFrame2.ScrollBarImageTransparency = 0.5
        _ScrollingFrame2.Visible = false

        local _UIListLayout3 = Instance.new('UIListLayout')

        _UIListLayout3.Parent = _ScrollingFrame2
        _UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
        _UIListLayout3.Padding = UDim.new(0, 10)

        local v79 = _UIListLayout3

        _UIListLayout3.GetPropertyChangedSignal(v79, 'AbsoluteContentSize'):Connect(function()
            _ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout3.AbsoluteContentSize.Y + 30)
        end)

        local _UIPadding2 = Instance.new('UIPadding')

        _UIPadding2.Parent = _ScrollingFrame2
        _UIPadding2.PaddingTop = UDim.new(0, 15)
        _UIPadding2.PaddingLeft = UDim.new(0, 15)
        _UIPadding2.PaddingRight = UDim.new(0, 15)
        _UIPadding2.PaddingBottom = UDim.new(0, 15)

        _TextButton2.MouseButton1Click:Connect(function()
            local v81, v82, v83 = pairs(u41.Tabs)

            while true do
                local v84

                v83, v84 = v81(v82, v83)

                if v83 == nil then
                    break
                end

                u23(v84.Button, {
                    BackgroundColor3 = u14.SurfaceLight,
                }, 0.2)
                u23(v84.Button, {
                    TextColor3 = u14.TextSecondary,
                }, 0.2)

                local _ActiveIndicator = v84.Button:FindFirstChild('ActiveIndicator')

                if _ActiveIndicator then
                    u23(_ActiveIndicator, {
                        Size = UDim2.new(0, 0, 1, 0),
                    }, 0.3)
                end

                v84.Content.Visible = false
            end

            u23(_TextButton2, {
                BackgroundColor3 = u14.Hover,
            }, 0.2)
            u23(_TextButton2, {
                TextColor3 = u14.Primary,
            }, 0.2)
            u27(_Frame8, {
                Size = UDim2.new(0, 3, 1, 0),
            }, 0.3)

            _ScrollingFrame2.Visible = true
            u41.CurrentTab = u72
        end)
        _TextButton2.MouseEnter:Connect(function()
            if _TextButton2.TextColor3 ~= u14.Primary then
                u23(_TextButton2, {
                    BackgroundColor3 = u14.Hover,
                }, 0.2)
            end
        end)
        _TextButton2.MouseLeave:Connect(function()
            if _TextButton2.TextColor3 ~= u14.Primary then
                u23(_TextButton2, {
                    BackgroundColor3 = u14.SurfaceLight,
                }, 0.2)
            end
        end)

        local v86 = {
            Button = _TextButton2,
            Content = _ScrollingFrame2,
            Manager = u72,
        }

        table.insert(u41.Tabs, v86)

        if #u41.Tabs == 1 then
            u23(_TextButton2, {
                BackgroundColor3 = u14.Hover,
            }, 0.2)
            u23(_TextButton2, {
                TextColor3 = u14.Primary,
            }, 0.2)
            u27(_Frame8, {
                Size = UDim2.new(0, 3, 1, 0),
            }, 0.3)

            _ScrollingFrame2.Visible = true
            u41.CurrentTab = u72
        end

        function u72.AddToggle(_, p87, p88, p89)
            local u90

            if _G.savedStates[p87] == nil then
                u90 = p88 or false
            else
                u90 = _G.savedStates[p87]
            end

            local _Frame9 = Instance.new('Frame')

            _Frame9.Name = p87
            _Frame9.Parent = _ScrollingFrame2
            _Frame9.BackgroundColor3 = u14.SurfaceLight
            _Frame9.BorderSizePixel = 0
            _Frame9.Size = UDim2.new(1, 0, 0, 44)

            local _UICorner10 = Instance.new('UICorner')

            _UICorner10.CornerRadius = UDim.new(0, 10)
            _UICorner10.Parent = _Frame9

            local _TextLabel3 = Instance.new('TextLabel')

            _TextLabel3.Parent = _Frame9
            _TextLabel3.BackgroundTransparency = 1
            _TextLabel3.Position = UDim2.new(0, 15, 0, 0)
            _TextLabel3.Size = UDim2.new(1, -80, 1, 0)
            _TextLabel3.Font = Enum.Font.GothamSemibold
            _TextLabel3.Text = p87
            _TextLabel3.TextColor3 = u14.Text
            _TextLabel3.TextSize = 14
            _TextLabel3.TextXAlignment = Enum.TextXAlignment.Left

            local _TextButton3 = Instance.new('TextButton')

            _TextButton3.Parent = _Frame9
            _TextButton3.BackgroundColor3 = u90 and u14.Primary or u14.Border
            _TextButton3.BorderSizePixel = 0
            _TextButton3.Position = UDim2.new(1, -55, 0.5, -12)
            _TextButton3.Size = UDim2.new(0, 48, 0, 24)
            _TextButton3.Text = ''
            _TextButton3.AutoButtonColor = false

            local _UICorner11 = Instance.new('UICorner')

            _UICorner11.CornerRadius = UDim.new(1, 0)
            _UICorner11.Parent = _TextButton3

            local _Frame10 = Instance.new('Frame')

            _Frame10.Parent = _TextButton3
            _Frame10.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _Frame10.BorderSizePixel = 0
            _Frame10.Position = u90 and UDim2.new(1, -20, 0.5, -10) or UDim2.new(0, 2, 0.5, -10)
            _Frame10.Size = UDim2.new(0, 20, 0, 20)

            local _UICorner12 = Instance.new('UICorner')

            _UICorner12.CornerRadius = UDim.new(1, 0)
            _UICorner12.Parent = _Frame10

            if u90 then
                pcall(p89, u90)
            end

            _TextButton3.MouseButton1Click:Connect(function()
                u90 = not u90

                u27(_TextButton3, {
                    BackgroundColor3 = u90 and u14.Primary or u14.Border,
                }, 0.3)
                u27(_Frame10, {
                    Position = u90 and UDim2.new(1, -20, 0.5, -10) or UDim2.new(0, 2, 0.5, -10),
                }, 0.3)

                _G.savedStates[p87] = u90

                u9()
                pcall(p89, u90)
            end)
            _Frame9.MouseEnter:Connect(function()
                u23(_Frame9, {
                    BackgroundColor3 = u14.Hover,
                }, 0.2)
            end)
            _Frame9.MouseLeave:Connect(function()
                u23(_Frame9, {
                    BackgroundColor3 = u14.SurfaceLight,
                }, 0.2)
            end)

            return _Frame9
        end
        function u72.AddButton(_, p98, p99)
            local _TextButton4 = Instance.new('TextButton')

            _TextButton4.Name = p98
            _TextButton4.Parent = _ScrollingFrame2
            _TextButton4.BackgroundColor3 = u14.SurfaceLight
            _TextButton4.BorderSizePixel = 0
            _TextButton4.Size = UDim2.new(1, 0, 0, 44)
            _TextButton4.Font = Enum.Font.GothamSemibold
            _TextButton4.Text = p98
            _TextButton4.TextColor3 = u14.Text
            _TextButton4.TextSize = 14
            _TextButton4.AutoButtonColor = false

            local _UICorner13 = Instance.new('UICorner')

            _UICorner13.CornerRadius = UDim.new(0, 10)
            _UICorner13.Parent = _TextButton4

            _TextButton4.MouseButton1Click:Connect(function()
                pcall(p99)
                u23(_TextButton4, {
                    BackgroundColor3 = u14.Primary,
                }, 0.1)
                wait(0.15)
                u23(_TextButton4, {
                    BackgroundColor3 = u14.SurfaceLight,
                }, 0.2)
            end)
            _TextButton4.MouseEnter:Connect(function()
                u23(_TextButton4, {
                    BackgroundColor3 = u14.Hover,
                }, 0.2)
            end)
            _TextButton4.MouseLeave:Connect(function()
                u23(_TextButton4, {
                    BackgroundColor3 = u14.SurfaceLight,
                }, 0.2)
            end)

            return _TextButton4
        end
        function u72.AddSlider(_, p102, p103, p104, p105, p106)
            local u107 = p105 or p103
            local _Frame11 = Instance.new('Frame')

            _Frame11.Name = p102
            _Frame11.Parent = _ScrollingFrame2
            _Frame11.BackgroundColor3 = u14.SurfaceLight
            _Frame11.BorderSizePixel = 0
            _Frame11.Size = UDim2.new(1, 0, 0, 60)

            local _UICorner14 = Instance.new('UICorner')

            _UICorner14.CornerRadius = UDim.new(0, 10)
            _UICorner14.Parent = _Frame11

            local _TextLabel4 = Instance.new('TextLabel')

            _TextLabel4.Parent = _Frame11
            _TextLabel4.BackgroundTransparency = 1
            _TextLabel4.Position = UDim2.new(0, 15, 0, 8)
            _TextLabel4.Size = UDim2.new(1, -80, 0, 18)
            _TextLabel4.Font = Enum.Font.GothamSemibold
            _TextLabel4.Text = p102
            _TextLabel4.TextColor3 = u14.Text
            _TextLabel4.TextSize = 14
            _TextLabel4.TextXAlignment = Enum.TextXAlignment.Left

            local _TextLabel5 = Instance.new('TextLabel')

            _TextLabel5.Parent = _Frame11
            _TextLabel5.BackgroundTransparency = 1
            _TextLabel5.Position = UDim2.new(1, -65, 0, 8)
            _TextLabel5.Size = UDim2.new(0, 50, 0, 18)
            _TextLabel5.Font = Enum.Font.GothamBold
            _TextLabel5.Text = tostring(u107)
            _TextLabel5.TextColor3 = u14.Primary
            _TextLabel5.TextSize = 14
            _TextLabel5.TextXAlignment = Enum.TextXAlignment.Right

            local _Frame12 = Instance.new('Frame')

            _Frame12.Parent = _Frame11
            _Frame12.BackgroundColor3 = u14.Border
            _Frame12.BorderSizePixel = 0
            _Frame12.Position = UDim2.new(0, 15, 1, -20)
            _Frame12.Size = UDim2.new(1, -30, 0, 8)

            local _UICorner15 = Instance.new('UICorner')

            _UICorner15.CornerRadius = UDim.new(1, 0)
            _UICorner15.Parent = _Frame12

            local _Frame13 = Instance.new('Frame')

            _Frame13.Parent = _Frame12
            _Frame13.BackgroundColor3 = u14.Primary
            _Frame13.BorderSizePixel = 0
            _Frame13.Size = UDim2.new((u107 - p103) / (p104 - p103), 0, 1, 0)

            local _UICorner16 = Instance.new('UICorner')

            _UICorner16.CornerRadius = UDim.new(1, 0)
            _UICorner16.Parent = _Frame13

            local _Frame14 = Instance.new('Frame')

            _Frame14.Parent = _Frame12
            _Frame14.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _Frame14.BorderSizePixel = 0
            _Frame14.Position = UDim2.new((u107 - p103) / (p104 - p103), -10, 0.5, -10)
            _Frame14.Size = UDim2.new(0, 20, 0, 20)

            local _UICorner17 = Instance.new('UICorner')

            _UICorner17.CornerRadius = UDim.new(1, 0)
            _UICorner17.Parent = _Frame14

            local _TextButton5 = Instance.new('TextButton')

            _TextButton5.Parent = _Frame12
            _TextButton5.BackgroundTransparency = 1
            _TextButton5.Size = UDim2.new(1, 0, 1, 0)
            _TextButton5.Text = ''

            local u119 = false

            _TextButton5.MouseButton1Down:Connect(function()
                u119 = true
            end)
            _UserInputService.InputEnded:Connect(function(p120)
                if p120.UserInputType == Enum.UserInputType.MouseButton1 then
                    u119 = false
                end
            end)
            _UserInputService.InputChanged:Connect(function(p121)
                if u119 and p121.UserInputType == Enum.UserInputType.MouseMovement then
                    local v122 = math.clamp((p121.Position.X - _Frame12.AbsolutePosition.X) / _Frame12.AbsoluteSize.X, 0, 1)

                    u107 = math.floor(p103 + (p104 - p103) * v122)
                    _Frame13.Size = UDim2.new(v122, 0, 1, 0)
                    _Frame14.Position = UDim2.new(v122, -10, 0.5, -10)
                    _TextLabel5.Text = tostring(u107)

                    pcall(p106, u107)
                end
            end)
            _Frame11.MouseEnter:Connect(function()
                u23(_Frame11, {
                    BackgroundColor3 = u14.Hover,
                }, 0.2)
            end)
            _Frame11.MouseLeave:Connect(function()
                u23(_Frame11, {
                    BackgroundColor3 = u14.SurfaceLight,
                }, 0.2)
            end)

            return _Frame11
        end
        function u72.AddDropdown(_, p123, p124, p125)
            local u126 = p124[1] or 'None'
            local _Frame15 = Instance.new('Frame')

            _Frame15.Name = p123
            _Frame15.Parent = _ScrollingFrame2
            _Frame15.BackgroundColor3 = u14.SurfaceLight
            _Frame15.BorderSizePixel = 0
            _Frame15.Size = UDim2.new(1, 0, 0, 44)
            _Frame15.ClipsDescendants = true

            local _UICorner18 = Instance.new('UICorner')

            _UICorner18.CornerRadius = UDim.new(0, 10)
            _UICorner18.Parent = _Frame15

            local _TextLabel6 = Instance.new('TextLabel')

            _TextLabel6.Parent = _Frame15
            _TextLabel6.BackgroundTransparency = 1
            _TextLabel6.Position = UDim2.new(0, 15, 0, 0)
            _TextLabel6.Size = UDim2.new(0.5, -20, 0, 44)
            _TextLabel6.Font = Enum.Font.GothamSemibold
            _TextLabel6.Text = p123
            _TextLabel6.TextColor3 = u14.Text
            _TextLabel6.TextSize = 14
            _TextLabel6.TextXAlignment = Enum.TextXAlignment.Left

            local _TextButton6 = Instance.new('TextButton')

            _TextButton6.Parent = _Frame15
            _TextButton6.BackgroundColor3 = u14.Hover
            _TextButton6.BorderSizePixel = 0
            _TextButton6.Position = UDim2.new(0.5, 5, 0, 7)
            _TextButton6.Size = UDim2.new(0.5, -20, 0, 30)
            _TextButton6.Font = Enum.Font.Gotham
            _TextButton6.Text = u126
            _TextButton6.TextColor3 = u14.Text
            _TextButton6.TextSize = 12
            _TextButton6.AutoButtonColor = false

            local _UICorner19 = Instance.new('UICorner')

            _UICorner19.CornerRadius = UDim.new(0, 8)
            _UICorner19.Parent = _TextButton6

            local _TextLabel7 = Instance.new('TextLabel')

            _TextLabel7.Parent = _TextButton6
            _TextLabel7.BackgroundTransparency = 1
            _TextLabel7.Position = UDim2.new(1, -20, 0, 0)
            _TextLabel7.Size = UDim2.new(0, 20, 1, 0)
            _TextLabel7.Font = Enum.Font.GothamBold
            _TextLabel7.Text = '\u{25bc}'
            _TextLabel7.TextColor3 = u14.Primary
            _TextLabel7.TextSize = 10

            local _Frame16 = Instance.new('Frame')

            _Frame16.Parent = _Frame15
            _Frame16.BackgroundTransparency = 1
            _Frame16.Position = UDim2.new(0, 0, 0, 44)
            _Frame16.Size = UDim2.new(1, 0, 0, #p124 * 36)

            local _UIListLayout4 = Instance.new('UIListLayout')

            _UIListLayout4.Parent = _Frame16
            _UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
            _UIListLayout4.Padding = UDim.new(0, 4)

            local _UIPadding3 = Instance.new('UIPadding')

            _UIPadding3.Parent = _Frame16
            _UIPadding3.PaddingLeft = UDim.new(0, 8)
            _UIPadding3.PaddingRight = UDim.new(0, 8)
            _UIPadding3.PaddingTop = UDim.new(0, 8)

            local v136, v137, v138 = ipairs(p124)
            local u139 = false

            while true do
                local u140

                v138, u140 = v136(v137, v138)

                if v138 == nil then
                    break
                end

                local _TextButton7 = Instance.new('TextButton')

                _TextButton7.Parent = _Frame16
                _TextButton7.BackgroundColor3 = u14.Hover
                _TextButton7.BorderSizePixel = 0
                _TextButton7.Size = UDim2.new(1, 0, 0, 32)
                _TextButton7.Font = Enum.Font.Gotham
                _TextButton7.Text = u140
                _TextButton7.TextColor3 = u14.TextSecondary
                _TextButton7.TextSize = 12
                _TextButton7.AutoButtonColor = false

                local _UICorner20 = Instance.new('UICorner')

                _UICorner20.CornerRadius = UDim.new(0, 8)
                _UICorner20.Parent = _TextButton7

                _TextButton7.MouseButton1Click:Connect(function()
                    u126 = u140
                    _TextButton6.Text = u126
                    u139 = false

                    u27(_Frame15, {
                        Size = UDim2.new(1, 0, 0, 44),
                    }, 0.3)
                    u23(_TextLabel7, {Rotation = 0}, 0.3)
                    pcall(p125, u126)
                end)
                _TextButton7.MouseEnter:Connect(function()
                    u23(_TextButton7, {
                        BackgroundColor3 = u14.Primary,
                    }, 0.2)
                    u23(_TextButton7, {
                        TextColor3 = Color3.fromRGB(255, 255, 255),
                    }, 0.2)
                end)
                _TextButton7.MouseLeave:Connect(function()
                    u23(_TextButton7, {
                        BackgroundColor3 = u14.Hover,
                    }, 0.2)
                    u23(_TextButton7, {
                        TextColor3 = u14.TextSecondary,
                    }, 0.2)
                end)
            end

            _TextButton6.MouseButton1Click:Connect(function()
                u139 = not u139

                if u139 then
                    u27(_Frame15, {
                        Size = UDim2.new(1, 0, 0, 44 + #p124 * 36 + 12),
                    }, 0.3)
                    u23(_TextLabel7, {Rotation = 180}, 0.3)
                else
                    u27(_Frame15, {
                        Size = UDim2.new(1, 0, 0, 44),
                    }, 0.3)
                    u23(_TextLabel7, {Rotation = 0}, 0.3)
                end
            end)

            return _Frame15
        end
        function u72.AddLabel(_, p143)
            local _TextLabel8 = Instance.new('TextLabel')

            _TextLabel8.Parent = _ScrollingFrame2
            _TextLabel8.BackgroundTransparency = 1
            _TextLabel8.Size = UDim2.new(1, 0, 0, 30)
            _TextLabel8.Font = Enum.Font.GothamBold
            _TextLabel8.Text = p143
            _TextLabel8.TextColor3 = u14.Primary
            _TextLabel8.TextSize = 16
            _TextLabel8.TextXAlignment = Enum.TextXAlignment.Left

            return _TextLabel8
        end
        function u72.AddParagraph(_, p145, p146)
            local _Frame17 = Instance.new('Frame')

            _Frame17.Name = p145
            _Frame17.Parent = _ScrollingFrame2
            _Frame17.BackgroundColor3 = u14.SurfaceLight
            _Frame17.BorderSizePixel = 0
            _Frame17.Size = UDim2.new(1, 0, 0, 90)

            local _UICorner21 = Instance.new('UICorner')

            _UICorner21.CornerRadius = UDim.new(0, 10)
            _UICorner21.Parent = _Frame17

            local _Frame18 = Instance.new('Frame')

            _Frame18.Parent = _Frame17
            _Frame18.BackgroundColor3 = u14.Primary
            _Frame18.BorderSizePixel = 0
            _Frame18.Size = UDim2.new(0, 4, 1, 0)

            local _UICorner22 = Instance.new('UICorner')

            _UICorner22.CornerRadius = UDim.new(0, 10)
            _UICorner22.Parent = _Frame18

            local _TextLabel9 = Instance.new('TextLabel')

            _TextLabel9.Parent = _Frame17
            _TextLabel9.BackgroundTransparency = 1
            _TextLabel9.Position = UDim2.new(0, 18, 0, 12)
            _TextLabel9.Size = UDim2.new(1, -36, 0, 22)
            _TextLabel9.Font = Enum.Font.GothamBold
            _TextLabel9.Text = p145
            _TextLabel9.TextColor3 = u14.Text
            _TextLabel9.TextSize = 15
            _TextLabel9.TextXAlignment = Enum.TextXAlignment.Left

            local _TextLabel10 = Instance.new('TextLabel')

            _TextLabel10.Parent = _Frame17
            _TextLabel10.BackgroundTransparency = 1
            _TextLabel10.Position = UDim2.new(0, 18, 0, 38)
            _TextLabel10.Size = UDim2.new(1, -36, 1, -50)
            _TextLabel10.Font = Enum.Font.Gotham
            _TextLabel10.Text = p146
            _TextLabel10.TextColor3 = u14.TextSecondary
            _TextLabel10.TextSize = 12
            _TextLabel10.TextXAlignment = Enum.TextXAlignment.Left
            _TextLabel10.TextYAlignment = Enum.TextYAlignment.Top
            _TextLabel10.TextWrapped = true

            _Frame17.MouseEnter:Connect(function()
                u23(_Frame17, {
                    BackgroundColor3 = u14.Hover,
                }, 0.2)
            end)
            _Frame17.MouseLeave:Connect(function()
                u23(_Frame17, {
                    BackgroundColor3 = u14.SurfaceLight,
                }, 0.2)
            end)

            return _Frame17
        end
        function u72.AddInput(_, p153, p154, p155)
            local _Frame19 = Instance.new('Frame')

            _Frame19.Name = p153
            _Frame19.Parent = _ScrollingFrame2
            _Frame19.BackgroundColor3 = u14.SurfaceLight
            _Frame19.BorderSizePixel = 0
            _Frame19.Size = UDim2.new(1, 0, 0, 75)

            local _UICorner23 = Instance.new('UICorner')

            _UICorner23.CornerRadius = UDim.new(0, 10)
            _UICorner23.Parent = _Frame19

            local _TextLabel11 = Instance.new('TextLabel')

            _TextLabel11.Parent = _Frame19
            _TextLabel11.BackgroundTransparency = 1
            _TextLabel11.Position = UDim2.new(0, 15, 0, 12)
            _TextLabel11.Size = UDim2.new(1, -30, 0, 20)
            _TextLabel11.Font = Enum.Font.GothamSemibold
            _TextLabel11.Text = p153
            _TextLabel11.TextColor3 = u14.Text
            _TextLabel11.TextSize = 14
            _TextLabel11.TextXAlignment = Enum.TextXAlignment.Left

            local _TextBox = Instance.new('TextBox')

            _TextBox.Parent = _Frame19
            _TextBox.BackgroundColor3 = u14.Background
            _TextBox.BorderSizePixel = 0
            _TextBox.Position = UDim2.new(0, 15, 0, 40)
            _TextBox.Size = UDim2.new(1, -30, 0, 28)
            _TextBox.Font = Enum.Font.Gotham
            _TextBox.PlaceholderText = p154 or 'Enter text...'
            _TextBox.PlaceholderColor3 = u14.TextMuted
            _TextBox.Text = ''
            _TextBox.TextColor3 = u14.Text
            _TextBox.TextSize = 13
            _TextBox.TextXAlignment = Enum.TextXAlignment.Left
            _TextBox.ClearTextOnFocus = false

            local _UICorner24 = Instance.new('UICorner')

            _UICorner24.CornerRadius = UDim.new(0, 8)
            _UICorner24.Parent = _TextBox

            local _UIStroke2 = Instance.new('UIStroke')

            _UIStroke2.Parent = _TextBox
            _UIStroke2.Color = u14.Border
            _UIStroke2.Thickness = 1
            _UIStroke2.Transparency = 0.5

            local _UIPadding4 = Instance.new('UIPadding')

            _UIPadding4.Parent = _TextBox
            _UIPadding4.PaddingLeft = UDim.new(0, 12)
            _UIPadding4.PaddingRight = UDim.new(0, 12)

            _TextBox.Focused:Connect(function()
                u23(_UIStroke2, {
                    Color = u14.Primary,
                    Thickness = 2,
                    Transparency = 0,
                }, 0.2)
            end)
            _TextBox.FocusLost:Connect(function(p163)
                u23(_UIStroke2, {
                    Color = u14.Border,
                    Thickness = 1,
                    Transparency = 0.5,
                }, 0.2)

                if p163 then
                    pcall(p155, _TextBox.Text)
                end
            end)
            _Frame19.MouseEnter:Connect(function()
                u23(_Frame19, {
                    BackgroundColor3 = u14.Hover,
                }, 0.2)
            end)
            _Frame19.MouseLeave:Connect(function()
                u23(_Frame19, {
                    BackgroundColor3 = u14.SurfaceLight,
                }, 0.2)
            end)

            return _Frame19
        end
        function u72.AddKeybind(_, p164, p165, p166)
            local u167 = p165 or Enum.KeyCode.E
            local u168 = false
            local _Frame20 = Instance.new('Frame')

            _Frame20.Name = p164
            _Frame20.Parent = _ScrollingFrame2
            _Frame20.BackgroundColor3 = u14.SurfaceLight
            _Frame20.BorderSizePixel = 0
            _Frame20.Size = UDim2.new(1, 0, 0, 44)

            local _UICorner25 = Instance.new('UICorner')

            _UICorner25.CornerRadius = UDim.new(0, 10)
            _UICorner25.Parent = _Frame20

            local _TextLabel12 = Instance.new('TextLabel')

            _TextLabel12.Parent = _Frame20
            _TextLabel12.BackgroundTransparency = 1
            _TextLabel12.Position = UDim2.new(0, 15, 0, 0)
            _TextLabel12.Size = UDim2.new(0.6, 0, 1, 0)
            _TextLabel12.Font = Enum.Font.GothamSemibold
            _TextLabel12.Text = p164
            _TextLabel12.TextColor3 = u14.Text
            _TextLabel12.TextSize = 14
            _TextLabel12.TextXAlignment = Enum.TextXAlignment.Left

            local _TextButton8 = Instance.new('TextButton')

            _TextButton8.Parent = _Frame20
            _TextButton8.BackgroundColor3 = u14.Primary
            _TextButton8.BorderSizePixel = 0
            _TextButton8.Position = UDim2.new(1, -105, 0.5, -16)
            _TextButton8.Size = UDim2.new(0, 95, 0, 32)
            _TextButton8.Font = Enum.Font.GothamBold
            _TextButton8.Text = u167.Name
            _TextButton8.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextButton8.TextSize = 13
            _TextButton8.AutoButtonColor = false

            local _UICorner26 = Instance.new('UICorner')

            _UICorner26.CornerRadius = UDim.new(0, 8)
            _UICorner26.Parent = _TextButton8

            _TextButton8.MouseButton1Click:Connect(function()
                u168 = true
                _TextButton8.Text = '...'
            end)
            _UserInputService.InputBegan:Connect(function(p174, p175)
                if u168 and p174.UserInputType == Enum.UserInputType.Keyboard then
                    u167 = p174.KeyCode
                    _TextButton8.Text = u167.Name
                    u168 = false
                end
                if not p175 and p174.KeyCode == u167 then
                    pcall(p166)
                    u23(_TextButton8, {
                        BackgroundColor3 = u14.Success,
                    }, 0.1)
                    wait(0.1)
                    u23(_TextButton8, {
                        BackgroundColor3 = u14.Primary,
                    }, 0.2)
                end
            end)
            _Frame20.MouseEnter:Connect(function()
                u23(_Frame20, {
                    BackgroundColor3 = u14.Hover,
                }, 0.2)
            end)
            _Frame20.MouseLeave:Connect(function()
                u23(_Frame20, {
                    BackgroundColor3 = u14.SurfaceLight,
                }, 0.2)
            end)

            return _Frame20
        end

        return u72
    end

    return u41
end

return v1
