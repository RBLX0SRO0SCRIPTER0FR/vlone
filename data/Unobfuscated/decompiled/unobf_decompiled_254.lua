
local u1 = {}

game:GetService('RunService')
game:GetService('Players').LocalPlayer:GetMouse()

local _UserInputService = game:GetService('UserInputService')
local _TweenService = game:GetService('TweenService')
local _new = TweenInfo.new

game:GetService('LocalizationService')
game:GetService('HttpService')

local _ = game:GetService('Players').LocalPlayer
local _Name = game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId).Name
local u9 = {
    Tween = function(_, p6, p7, p8, ...)
        _TweenService:Create(p6, _new(p8, ...), p7):Play()
    end,
}
local u10 = {}
local u11 = 'BTConfig.JSON'

pcall(function()
    if not pcall(function()
        readfile(u11)
    end) then
        writefile(u11, game:service('HttpService'):JSONEncode(u10))
    end

    Settings = game:service('HttpService'):JSONEncode(readfile(u11))
end)

local u12 = tostring(math.random(1, 100)) .. tostring(math.random(1, 50)) .. tostring(math.random(1, 100))

function u1.ToggleUI(_)
    if game.CoreGui[u12].Enabled then
        game.CoreGui[u12].Enabled = false
    else
        game.CoreGui[u12].Enabled = true
    end
end
function u1.DestroyGui(_)
    if game.CoreGui[u12] then
        game.CoreGui[u12]:Destroy()
    end
end
function u1.CreateWindow(_, p13)
    table.insert(u1, p13)

    local v14, v15, v16 = pairs(game.CoreGui:GetChildren())

    while true do
        local v17

        v16, v17 = v14(v15, v16)

        if v16 == nil then
            break
        end
        if v17:IsA('ScreenGui') and v17.Name == p13 then
            v17:Destroy()
        end
    end

    local _ScreenGui = Instance.new('ScreenGui')
    local _Frame = Instance.new('Frame')
    local _UICorner = Instance.new('UICorner')
    local _TextLabel = Instance.new('TextLabel')
    local _TextButton = Instance.new('TextButton')
    local _TextButton2 = Instance.new('TextButton')
    local _UICorner2 = Instance.new('UICorner')
    local _ImageLabel = Instance.new('ImageLabel')
    local _TextLabel2 = Instance.new('TextLabel')
    local _TextLabel3 = Instance.new('TextLabel')

    Instance.new('TextLabel')

    local _Frame2 = Instance.new('Frame')
    local _UIGradient = Instance.new('UIGradient')
    local _Frame3 = Instance.new('Frame')
    local _UICorner3 = Instance.new('UICorner')
    local _ImageButton = Instance.new('ImageButton')

    _ScreenGui.Name = u12
    _ScreenGui.Parent = game.CoreGui
    _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global

    game:GetService('UserInputService').InputBegan:connect(function(p33)
        if p33.KeyCode == Enum.KeyCode.LeftControl then
            u1:ToggleUI()
        end
    end)

    _Frame.Name = 'Body'
    _Frame.Parent = _ScreenGui
    _Frame.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
    _Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame.BorderSizePixel = 0
    _Frame.Position = UDim2.new(0.258427024, 0, 0.217948765, 0)
    _Frame.Size = UDim2.new(0, 600, 0, 350)
    _Frame.ClipsDescendants = true
    _UICorner.CornerRadius = UDim.new(0, 5)
    _UICorner.Name = 'Body_Corner'
    _UICorner.Parent = _Frame
    _TextLabel.Name = 'Title_Hub'
    _TextLabel.Parent = _Frame
    _TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel.BorderSizePixel = 0
    _TextLabel.Position = UDim2.new(0, 5, 0, 0)
    _TextLabel.Size = UDim2.new(0, 558, 0, 30)
    _TextLabel.Font = Enum.Font.SourceSansBold
    _TextLabel.Text = p13 .. ' - ' .. _Name
    _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.TextSize = 15
    _TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    _TextButton.Name = 'MInimize_Button'
    _TextButton.Parent = _Frame
    _TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton.BackgroundTransparency = 1
    _TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton.BorderSizePixel = 0
    _TextButton.Position = UDim2.new(0, 570, 0, 0)
    _TextButton.Rotation = -315
    _TextButton.Size = UDim2.new(0, 30, 0, 30)
    _TextButton.AutoButtonColor = false
    _TextButton.Font = Enum.Font.SourceSans
    _TextButton.Text = '+'
    _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton.TextSize = 40
    _TextButton.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton2.Name = 'YTB'
    _TextButton2.Parent = _Frame
    _TextButton2.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    _TextButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton2.BorderSizePixel = 0
    _TextButton2.Position = UDim2.new(0, 5, 0, 320)
    _TextButton2.Size = UDim2.new(0, 85, 0, 25)
    _TextButton2.AutoButtonColor = false
    _TextButton2.Font = Enum.Font.SourceSans
    _TextButton2.Text = ''
    _TextButton2.TextColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton2.TextSize = 14
    _UICorner2.CornerRadius = UDim.new(0, 5)
    _UICorner2.Parent = _TextButton2
    _ImageLabel.Name = 'YT_Logo'
    _ImageLabel.Parent = _TextButton2
    _ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _ImageLabel.BackgroundTransparency = 1
    _ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _ImageLabel.BorderSizePixel = 0
    _ImageLabel.Position = UDim2.new(0, 5, 0, 1)
    _ImageLabel.Size = UDim2.new(0, 23, 0, 23)
    _ImageLabel.Image = 'http://www.roblox.com/asset/?id=81127365331139'
    _TextLabel2.Name = 'YT_Title'
    _TextLabel2.Parent = _TextButton2
    _TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel2.BorderSizePixel = 0
    _TextLabel2.Position = UDim2.new(0, 35, 0, 0)
    _TextLabel2.Size = UDim2.new(0, 40, 0, 25)
    _TextLabel2.Font = Enum.Font.SourceSansSemibold
    _TextLabel2.Text = 'YTB'
    _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel2.TextSize = 14
    _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left

    _TextButton2.MouseEnter:Connect(function()
        u9:Tween(_TextButton2, {
            BackgroundColor3 = Color3.fromRGB(30, 30, 30),
        }, 0.15)
        u9:Tween(_ImageLabel, {ImageTransparency = 0.7}, 0.15)
        u9:Tween(_TextLabel2, {TextTransparency = 0.7}, 0.15)
    end)
    _TextButton2.MouseLeave:connect(function()
        u9:Tween(_TextButton2, {
            BackgroundColor3 = Color3.fromRGB(40, 40, 40),
        }, 0.15)
        u9:Tween(_ImageLabel, {ImageTransparency = 0}, 0.15)
        u9:Tween(_TextLabel2, {TextTransparency = 0}, 0.15)
    end)
    _TextButton2.MouseButton1Click:Connect(function()
        (setclipboard or toclipboard)('https://discord.gg/qE5CM9Sp3A')
        wait(0.1)
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Th\u{f4}ng B\u{e1}o !',
            Text = '\u{fffd}\u{e3} Sao Ch\u{e9}p Link K\u{ea}nh YTB',
            Button1 = 'Oke',
            Duration = 20,
        })
    end)

    _TextLabel3.Name = 'Server_Time'
    _TextLabel3.Parent = _Frame
    _TextLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel3.BackgroundTransparency = 1
    _TextLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel3.BorderSizePixel = 0
    _TextLabel3.Position = UDim2.new(0, 100, 0, 320)
    _TextLabel3.Size = UDim2.new(0, 120, 0, 25)
    _TextLabel3.Font = Enum.Font.SourceSansSemibold
    _TextLabel3.Text = ''
    _TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel3.TextSize = 14
    _TextLabel3.TextXAlignment = Enum.TextXAlignment.Left

    local u35 = {
        Refresh = function(_, p34)
            _TextLabel3.Text = p34
        end,
    }

    function UpdateTime()
        local v36 = math.floor(workspace.DistributedGameTime + 0.5)
        local v37 = math.floor(v36 / 3600) % 24
        local v38 = math.floor(v36 / 60) % 60
        local v39 = math.floor(v36 / 1) % 60

        u35:Refresh('Game Time : ' .. string.format('%02d.%02d.%02d', v37, v38, v39))
    end

    spawn(function()
        while game:GetService('RunService').Heartbeat:Wait() do
            UpdateTime()
        end
    end)

    _Frame2.Name = 'List_Tile'
    _Frame2.Parent = _Frame
    _Frame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame2.BorderSizePixel = 0
    _Frame2.Position = UDim2.new(0, 0, 0, 30)
    _Frame2.Size = UDim2.new(1, 0, 0, 2)
    _UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
        ColorSequenceKeypoint.new(0.3, Color3.fromRGB(255, 255, 0)),
        ColorSequenceKeypoint.new(0.7, Color3.fromRGB(255, 255, 0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
    })
    _UIGradient.Name = 'Tile_Gradient'
    _UIGradient.Parent = _Frame2
    _Frame3.Name = 'Toggle'
    _Frame3.Parent = _ScreenGui
    _Frame3.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    _Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame3.BorderSizePixel = 0
    _Frame3.Position = UDim2.new(0.0160791595, 0, 0.219451368, 0)
    _Frame3.Size = UDim2.new(0, 40, 0, 40)
    _UICorner3.Name = 'toggle_corner'
    _UICorner3.Parent = _Frame3
    _ImageButton.Name = 'toggle_Image'
    _ImageButton.Parent = _Frame3
    _ImageButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _ImageButton.BackgroundTransparency = 1
    _ImageButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _ImageButton.BorderSizePixel = 0
    _ImageButton.Size = UDim2.new(0, 50, 0, 47)
    _ImageButton.Image = 'rbxassetid://81127365331139'
    _ImageButton.ImageColor3 = Color3.fromRGB(255, 255, 255)

    local u40 = false

    _TextButton.MouseButton1Click:Connect(function()
        if u40 then
            u9:Tween(_Frame, {
                Size = UDim2.new(0, 600, 0, 350),
            }, 0.3)
            u9:Tween(_TextButton, {
                Rotation = -315,
            }, 0.3)
        else
            u9:Tween(_Frame, {
                Size = UDim2.new(0, 600, 0, 32),
            }, 0.3)
            u9:Tween(_TextButton, {Rotation = 360}, 0.3)
        end

        u40 = not u40
    end)

    local u41 = false

    _ImageButton.MouseEnter:Connect(function()
        u9:Tween(_Frame3, {
            BackgroundColor3 = Color3.fromRGB(30, 30, 30),
        }, 0.15)
    end)
    _ImageButton.MouseLeave:Connect(function()
        u9:Tween(_Frame3, {
            BackgroundColor3 = Color3.fromRGB(60, 60, 60),
        }, 0.15)
    end)
    _ImageButton.MouseButton1Click:Connect(function()
        if u41 then
            _Frame.Visible = true
        else
            _Frame.Visible = false
        end

        u41 = not u41
    end)

    local function v53()
        local _Parent = Instance.new('LocalScript', _Frame).Parent
        local u43 = false
        local u44 = nil
        local u45 = nil
        local u46 = nil

        local function u49(p47)
            local v48 = p47.Position - u45

            _Parent.Position = UDim2.new(u46.X.Scale, u46.X.Offset + v48.X, u46.Y.Scale, u46.Y.Offset + v48.Y)
        end

        _Parent.InputBegan:Connect(function(p50)
            if p50.UserInputType == Enum.UserInputType.MouseButton1 or p50.UserInputType == Enum.UserInputType.Touch then
                u43 = true
                u45 = p50.Position
                u46 = _Parent.Position

                p50.Changed:Connect(function()
                    if p50.UserInputState == Enum.UserInputState.End then
                        u43 = false
                    end
                end)
            end
        end)
        _Parent.InputChanged:Connect(function(p51)
            if p51.UserInputType == Enum.UserInputType.MouseMovement or p51.UserInputType == Enum.UserInputType.Touch then
                u44 = p51
            end
        end)
        _UserInputService.InputChanged:Connect(function(p52)
            if p52 == u44 and u43 then
                u49(p52)
            end
        end)
    end

    coroutine.wrap(v53)()

    local _Frame4 = Instance.new('Frame')
    local _Frame5 = Instance.new('Frame')
    local _UIGradient2 = Instance.new('UIGradient')
    local _ScrollingFrame = Instance.new('ScrollingFrame')
    local _UIListLayout = Instance.new('UIListLayout')
    local _Frame6 = Instance.new('Frame')
    local _Folder = Instance.new('Folder')

    _Frame4.Name = 'Tab_Container'
    _Frame4.Parent = _Frame
    _Frame4.BackgroundColor3 = Color3.fromRGB(64, 64, 95)
    _Frame4.BackgroundTransparency = 1
    _Frame4.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame4.BorderSizePixel = 0
    _Frame4.ClipsDescendants = true
    _Frame4.Position = UDim2.new(0, 0, 0, 36)
    _Frame4.Size = UDim2.new(1, 0, 0, 30)
    _Frame5.Name = 'Tab_List'
    _Frame5.Parent = _Frame4
    _Frame5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _Frame5.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame5.BorderSizePixel = 0
    _Frame5.Position = UDim2.new(0, 0, 0, 28)
    _Frame5.Size = UDim2.new(1, 0, 0, 2)
    _UIGradient2.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
        ColorSequenceKeypoint.new(0.3, Color3.fromRGB(255, 255, 0)),
        ColorSequenceKeypoint.new(0.7, Color3.fromRGB(255, 255, 0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
    })
    _UIGradient2.Name = 'TabList_Gradient'
    _UIGradient2.Parent = _Frame5
    _ScrollingFrame.Name = 'Tab_Scroll'
    _ScrollingFrame.Parent = _Frame4
    _ScrollingFrame.Active = true
    _ScrollingFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _ScrollingFrame.BackgroundTransparency = 1
    _ScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _ScrollingFrame.BorderSizePixel = 0
    _ScrollingFrame.Position = UDim2.new(0, 10, 0, 0)
    _ScrollingFrame.Size = UDim2.new(1, -20, 0, 30)
    _ScrollingFrame.CanvasPosition = Vector2.new(0, 150)
    _ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
    _ScrollingFrame.ScrollBarThickness = 0
    _UIListLayout.Name = 'Tab_Scroll_Layout'
    _UIListLayout.Parent = _ScrollingFrame
    _UIListLayout.FillDirection = Enum.FillDirection.Horizontal
    _UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    _UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
    _UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    _UIListLayout.Padding = UDim.new(0, 5)

    local v61 = _UIListLayout

    _UIListLayout.GetPropertyChangedSignal(v61, 'AbsoluteContentSize'):Connect(function()
        _ScrollingFrame.CanvasSize = UDim2.new(0, 0 + _UIListLayout.Padding.Offset + _UIListLayout.AbsoluteContentSize.X, 0, 0)
    end)
    _ScrollingFrame.ChildAdded:Connect(function()
        _ScrollingFrame.CanvasSize = UDim2.new(0, 0 + _UIListLayout.Padding.Offset + _UIListLayout.AbsoluteContentSize.X, 0, 0)
    end)

    _Frame6.Name = 'Main_Container'
    _Frame6.Parent = _Frame
    _Frame6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _Frame6.BackgroundTransparency = 1
    _Frame6.BorderSizePixel = 0
    _Frame6.Position = UDim2.new(0, 5, 0, 70)
    _Frame6.Size = UDim2.new(0, 590, 0, 245)

    local _UIGradient3 = Instance.new('UIGradient')

    _UIGradient3.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(100, 0, 0)),
        ColorSequenceKeypoint.new(0.3, Color3.fromRGB(255, 255, 0)),
        ColorSequenceKeypoint.new(0.7, Color3.fromRGB(255, 255, 0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(100, 0, 0)),
    })
    _UIGradient3.Name = 'ContainerGradients'
    _UIGradient3.Parent = _Frame6
    _Folder.Name = 'Container'
    _Folder.Parent = _Frame6

    local v63 = {}
    local u64 = true

    function v63.addTab(_, p65)
        local _TextButton3 = Instance.new('TextButton')
        local _UICorner4 = Instance.new('UICorner')

        _TextButton3.Name = 'Tab_Items'
        _TextButton3.Parent = _ScrollingFrame
        _TextButton3.BackgroundColor3 = Color3.fromRGB(0, 123, 255)
        _TextButton3.BackgroundTransparency = 1
        _TextButton3.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _TextButton3.BorderSizePixel = 0
        _TextButton3.Size = UDim2.new(0, 0, 0, 0)
        _TextButton3.AutoButtonColor = false
        _TextButton3.Font = Enum.Font.SourceSansSemibold
        _TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton3.TextSize = 14
        _TextButton3.Text = p65
        _UICorner4.Name = 'Tab_Item_Corner'
        _UICorner4.CornerRadius = UDim.new(0, 4)
        _UICorner4.Parent = _TextButton3

        u9:Tween(_TextButton3, {
            Size = UDim2.new(0, 25 + _TextButton3.TextBounds.X, 0, 24),
        }, 0.15)

        local _ScrollingFrame2 = Instance.new('ScrollingFrame')
        local _UIListLayout2 = Instance.new('UIListLayout')

        _ScrollingFrame2.Name = 'ScrollingFrame'
        _ScrollingFrame2.Parent = _Folder
        _ScrollingFrame2.Active = true
        _ScrollingFrame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _ScrollingFrame2.BackgroundTransparency = 1
        _ScrollingFrame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _ScrollingFrame2.BorderSizePixel = 0
        _ScrollingFrame2.Position = UDim2.new(0, 0, 0, 0)
        _ScrollingFrame2.Size = UDim2.new(1, 0, 1, 0)
        _ScrollingFrame2.ScrollBarImageColor3 = Color3.fromRGB(0, 0, 0)
        _ScrollingFrame2.ScrollBarThickness = 0
        _ScrollingFrame2.Visible = false
        _UIListLayout2.Name = 'Scrolling_Layout'
        _UIListLayout2.Parent = _ScrollingFrame2
        _UIListLayout2.FillDirection = Enum.FillDirection.Horizontal
        _UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
        _UIListLayout2.Padding = UDim.new(0, 19)

        local v70 = _UIListLayout2

        _UIListLayout2.GetPropertyChangedSignal(v70, 'AbsoluteContentSize'):Connect(function()
            _ScrollingFrame2.CanvasSize = UDim2.new(0, _UIListLayout2.AbsoluteContentSize.X, 0, 0)
        end)
        _ScrollingFrame2.ChildAdded:Connect(function()
            _ScrollingFrame2.CanvasSize = UDim2.new(0, _UIListLayout2.AbsoluteContentSize.X, 0, 0)
        end)

        if u64 then
            u64 = false

            u9:Tween(_TextButton3, {BackgroundTransparency = 0.5}, 0.3)

            _ScrollingFrame2.Visible = true
        end

        _TextButton3.MouseButton1Click:Connect(function()
            local v71 = next
            local v72, v73 = _ScrollingFrame:GetChildren()

            while true do
                local v74

                v73, v74 = v71(v72, v73)

                if v73 == nil then
                    break
                end
                if v74:IsA('TextButton') then
                    u9:Tween(v74, {BackgroundTransparency = 1}, 0.3)
                end
            end

            u9:Tween(_TextButton3, {BackgroundTransparency = 0.5}, 0.3)

            local v75 = next
            local v76, v77 = _Folder:GetChildren()

            while true do
                local v78

                v77, v78 = v75(v76, v77)

                if v77 == nil then
                    break
                end
                if v78.Name == 'ScrollingFrame' then
                    v78.Visible = false
                end
            end

            _ScrollingFrame2.Visible = true
        end)

        return {
            addSection = function(_)
                local _ScrollingFrame3 = Instance.new('ScrollingFrame')
                local _UIListLayout3 = Instance.new('UIListLayout')

                _ScrollingFrame3.Name = 'SectionScroll'
                _ScrollingFrame3.Parent = _ScrollingFrame2
                _ScrollingFrame3.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                _ScrollingFrame3.BackgroundTransparency = 1
                _ScrollingFrame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _ScrollingFrame3.BorderSizePixel = 0
                _ScrollingFrame3.Size = UDim2.new(0, 285, 0, 245)
                _ScrollingFrame3.ScrollBarImageColor3 = Color3.fromRGB(0, 123, 255)
                _ScrollingFrame3.ScrollBarThickness = 4
                _UIListLayout3.Parent = _ScrollingFrame3
                _UIListLayout3.HorizontalAlignment = Enum.HorizontalAlignment.Center
                _UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
                _UIListLayout3.Padding = UDim.new(0, 6)

                local v81 = _UIListLayout3

                _UIListLayout3.GetPropertyChangedSignal(v81, 'AbsoluteContentSize'):Connect(function()
                    _ScrollingFrame3.CanvasSize = UDim2.new(0, 0, 0, 5 + _UIListLayout3.Padding.Offset + _UIListLayout3.AbsoluteContentSize.Y)
                end)
                _ScrollingFrame3.ChildAdded:Connect(function()
                    _ScrollingFrame3.CanvasSize = UDim2.new(0, 0, 0, 5 + _UIListLayout3.Padding.Offset + _UIListLayout3.AbsoluteContentSize.Y)
                end)

                return {
                    addMenu = function(_, p82)
                        local _Frame7 = Instance.new('Frame')
                        local _Frame8 = Instance.new('Frame')
                        local _UIListLayout4 = Instance.new('UIListLayout')
                        local _UICorner5 = Instance.new('UICorner')
                        local _Frame9 = Instance.new('Frame')
                        local _UIGradient4 = Instance.new('UIGradient')
                        local _UIGradient5 = Instance.new('UIGradient')
                        local _TextLabel4 = Instance.new('TextLabel')

                        _Frame7.Name = 'Section' or p82
                        _Frame7.Parent = _ScrollingFrame3
                        _Frame7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                        _Frame7.BackgroundTransparency = 1
                        _Frame7.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        _Frame7.BorderSizePixel = 0
                        _Frame7.Size = UDim2.new(1, 0, 0, 25)
                        _Frame8.Name = 'Section_Inner'
                        _Frame8.Parent = _Frame7
                        _Frame8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                        _Frame8.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        _Frame8.BorderSizePixel = 0
                        _Frame8.Position = UDim2.new(0, 5, 0, 0)
                        _Frame8.Size = UDim2.new(1, -10, 0, 25)
                        _UIGradient5.Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
                            ColorSequenceKeypoint.new(0.3, Color3.fromRGB(20, 20, 20)),
                            ColorSequenceKeypoint.new(0.7, Color3.fromRGB(20, 20, 20)),
                            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
                        })
                        _UIGradient5.Parent = _Frame8
                        _UIListLayout4.Parent = _Frame8
                        _UIListLayout4.HorizontalAlignment = Enum.HorizontalAlignment.Center
                        _UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
                        _UIListLayout4.Padding = UDim.new(0, 3)
                        _UICorner5.CornerRadius = UDim.new(0, 4)
                        _UICorner5.Parent = _Frame8
                        _TextLabel4.Parent = _Frame8
                        _TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                        _TextLabel4.BackgroundTransparency = 1
                        _TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        _TextLabel4.BorderSizePixel = 0
                        _TextLabel4.Size = UDim2.new(1, 0, 0, 20)
                        _TextLabel4.Font = Enum.Font.SourceSansSemibold
                        _TextLabel4.Text = p82
                        _TextLabel4.TextColor3 = Color3.fromRGB(0, 123, 255)
                        _TextLabel4.TextSize = 14
                        _Frame9.Name = 'List'
                        _Frame9.Parent = _Frame8
                        _Frame9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                        _Frame9.BorderColor3 = Color3.fromRGB(0, 0, 0)
                        _Frame9.BorderSizePixel = 0
                        _Frame9.Size = UDim2.new(1, 0, 0, 1)
                        _UIGradient4.Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 30, 30)),
                            ColorSequenceKeypoint.new(0.3, Color3.fromRGB(255, 255, 0)),
                            ColorSequenceKeypoint.new(0.7, Color3.fromRGB(255, 255, 0)),
                            ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 30, 30)),
                        })
                        _UIGradient4.Parent = _Frame9
                        _Frame7.Size = UDim2.new(1, 0, 0, _UIListLayout4.AbsoluteContentSize.Y + _UIListLayout4.Padding.Offset + 5)
                        _Frame8.Size = UDim2.new(1, -10, 0, _UIListLayout4.AbsoluteContentSize.Y + _UIListLayout4.Padding.Offset + 5)

                        _UIListLayout4:GetPropertyChangedSignal('AbsoluteContentSize'):Connect(function()
                            _Frame7.Size = UDim2.new(1, 0, 0, _UIListLayout4.AbsoluteContentSize.Y + _UIListLayout4.Padding.Offset + 5)
                            _Frame8.Size = UDim2.new(1, -10, 0, _UIListLayout4.AbsoluteContentSize.Y + _UIListLayout4.Padding.Offset + 5)
                        end);
                        (function()
                            local _Y = _UIListLayout4.AbsoluteContentSize.Y

                            _ScrollingFrame3.CanvasSize = UDim2.new(0, 0, 0, _Y + _UIListLayout4.Padding.Offset + 5)
                        end)();
                        (function()
                            _Frame7.Size = UDim2.new(1, 0, 0, _UIListLayout4.AbsoluteContentSize.Y + _UIListLayout4.Padding.Offset + 5)
                            _Frame8.Size = UDim2.new(1, -10, 0, _UIListLayout4.AbsoluteContentSize.Y + _UIListLayout4.Padding.Offset + 5)
                        end)()

                        return {
                            addButton = function(_, p92, p93)
                                local u94 = p93 or function() end
                                local _TextButton4 = Instance.new('TextButton')
                                local _UICorner6 = Instance.new('UICorner')

                                _TextButton4.Parent = _Frame8
                                _TextButton4.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
                                _TextButton4.BorderColor3 = Color3.fromRGB(0, 0, 0)
                                _TextButton4.BorderSizePixel = 0
                                _TextButton4.Size = UDim2.new(1, -10, 0, 25)
                                _TextButton4.AutoButtonColor = false
                                _TextButton4.Font = Enum.Font.SourceSansSemibold
                                _TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
                                _TextButton4.TextSize = 12
                                _TextButton4.Text = p92
                                _UICorner6.CornerRadius = UDim.new(0, 4)
                                _UICorner6.Parent = _TextButton4

                                _TextButton4.MouseEnter:Connect(function()
                                    u9:Tween(_TextButton4, {
                                        BackgroundColor3 = Color3.fromRGB(30, 30, 30),
                                    }, 0.15)
                                    u9:Tween(_TextButton4, {
                                        TextColor3 = Color3.fromRGB(180, 180, 180),
                                    }, 0.15)
                                end)
                                _TextButton4.MouseLeave:Connect(function()
                                    u9:Tween(_TextButton4, {
                                        BackgroundColor3 = Color3.fromRGB(40, 40, 40),
                                    }, 0.15)
                                    u9:Tween(_TextButton4, {
                                        TextColor3 = Color3.fromRGB(255, 255, 255),
                                    }, 0.15)
                                end)
                                _TextButton4.MouseButton1Down:Connect(function()
                                    u9:Tween(_TextButton4, {
                                        TextColor3 = Color3.fromRGB(186, 83, 255),
                                    }, 0.15)
                                    u9:Tween(_TextButton4, {
                                        Size = UDim2.new(1, -25, 0, 15),
                                    }, 0.15)
                                end)
                                _TextButton4.MouseButton1Up:Connect(function()
                                    u9:Tween(_TextButton4, {
                                        TextColor3 = Color3.fromRGB(255, 255, 255),
                                    }, 1)
                                    u9:Tween(_TextButton4, {
                                        Size = UDim2.new(1, -10, 0, 25),
                                    }, 0.15)
                                end)
                                _TextButton4.MouseButton1Click:Connect(function()
                                    u94()
                                end)
                            end,
                            addToggle = function(_, p97, p98, p99)
                                local u100 = p99 or function(_) end
                                local _Frame10 = Instance.new('Frame')
                                local _TextLabel5 = Instance.new('TextLabel')
                                local _ImageButton2 = Instance.new('ImageButton')
                                local _UICorner7 = Instance.new('UICorner')

                                _Frame10.Parent = _Frame8
                                _Frame10.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
                                _Frame10.BorderColor3 = Color3.fromRGB(0, 0, 0)
                                _Frame10.BorderSizePixel = 0
                                _Frame10.Size = UDim2.new(1, -10, 0, 25)
                                _TextLabel5.Parent = _Frame10
                                _TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                _TextLabel5.BackgroundTransparency = 1
                                _TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
                                _TextLabel5.BorderSizePixel = 0
                                _TextLabel5.Position = UDim2.new(0, 5, 0, 0)
                                _TextLabel5.Size = UDim2.new(1, -30, 0, 25)
                                _TextLabel5.Font = Enum.Font.SourceSansSemibold
                                _TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
                                _TextLabel5.TextSize = 12
                                _TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
                                _TextLabel5.Text = p97
                                _ImageButton2.Parent = _Frame10
                                _ImageButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                _ImageButton2.BackgroundTransparency = 1
                                _ImageButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
                                _ImageButton2.BorderSizePixel = 0
                                _ImageButton2.Position = UDim2.new(0, 242, 0, 2)
                                _ImageButton2.Size = UDim2.new(0, 20, 0, 20)
                                _ImageButton2.Image = 'rbxassetid://3926311105'
                                _ImageButton2.ImageRectOffset = Vector2.new(940, 784)
                                _ImageButton2.ImageRectSize = Vector2.new(48, 48)
                                _UICorner7.CornerRadius = UDim.new(0, 4)
                                _UICorner7.Parent = _Frame10

                                local u105 = false

                                if p98 or false then
                                    _ImageButton2.ImageRectOffset = Vector2.new(4, 836)
                                    _ImageButton2.ImageColor3 = Color3.fromRGB(186, 83, 255)
                                    _TextLabel5.TextColor3 = Color3.fromRGB(186, 83, 255)
                                    u105 = not u105

                                    u100(u105)
                                end

                                _ImageButton2.MouseEnter:Connect(function()
                                    u9:Tween(_TextLabel5, {TextTransparency = 0.5}, 0.15)
                                    u9:Tween(_ImageButton2, {ImageTransparency = 0.5}, 0.15)
                                    u9:Tween(_Frame10, {
                                        BackgroundColor3 = Color3.fromRGB(30, 30, 30),
                                    }, 0.15)
                                end)
                                _ImageButton2.MouseLeave:Connect(function()
                                    u9:Tween(_TextLabel5, {TextTransparency = 0}, 0.15)
                                    u9:Tween(_ImageButton2, {ImageTransparency = 0}, 0.15)
                                    u9:Tween(_Frame10, {
                                        BackgroundColor3 = Color3.fromRGB(40, 40, 40),
                                    }, 0.15)
                                end)
                                _ImageButton2.MouseButton1Click:Connect(function()
                                    if u105 then
                                        _ImageButton2.ImageRectOffset = Vector2.new(940, 784)

                                        u9:Tween(_ImageButton2, {
                                            ImageColor3 = Color3.fromRGB(255, 255, 255),
                                        }, 0.3)
                                        u9:Tween(_TextLabel5, {
                                            TextColor3 = Color3.fromRGB(255, 255, 255),
                                        }, 0.3)
                                    else
                                        _ImageButton2.ImageRectOffset = Vector2.new(4, 836)

                                        u9:Tween(_ImageButton2, {
                                            ImageColor3 = Color3.fromRGB(186, 83, 255),
                                        }, 0.3)
                                        u9:Tween(_TextLabel5, {
                                            TextColor3 = Color3.fromRGB(186, 83, 255),
                                        }, 0.3)
                                    end

                                    u105 = not u105

                                    u100(u105)
                                end)
                            end,
                            addDropdown = function(_, p106, p107, p108, p109)
                                local v110 = p107 or ''
                                local v111 = p108 or {}
                                local u112 = p109 or function(_) end
                                local _Frame11 = Instance.new('Frame')
                                local _UICorner8 = Instance.new('UICorner')
                                local _TextLabel6 = Instance.new('TextLabel')
                                local _ImageButton3 = Instance.new('ImageButton')

                                _Frame11.Parent = _Frame8
                                _Frame11.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
                                _Frame11.BorderColor3 = Color3.fromRGB(0, 0, 0)
                                _Frame11.BorderSizePixel = 0
                                _Frame11.Size = UDim2.new(1, -10, 0, 25)
                                _UICorner8.CornerRadius = UDim.new(0, 4)
                                _UICorner8.Parent = _Frame11
                                _TextLabel6.Parent = _Frame11
                                _TextLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                _TextLabel6.BackgroundTransparency = 1
                                _TextLabel6.BorderColor3 = Color3.fromRGB(0, 0, 0)
                                _TextLabel6.BorderSizePixel = 0
                                _TextLabel6.Position = UDim2.new(0, 5, 0, 0)
                                _TextLabel6.Size = UDim2.new(1, -40, 0, 25)
                                _TextLabel6.Font = Enum.Font.SourceSansSemibold
                                _TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
                                _TextLabel6.TextSize = 12
                                _TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
                                _TextLabel6.Text = p106
                                _ImageButton3.Parent = _Frame11
                                _ImageButton3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                _ImageButton3.BackgroundTransparency = 1
                                _ImageButton3.BorderColor3 = Color3.fromRGB(0, 0, 0)
                                _ImageButton3.BorderSizePixel = 0
                                _ImageButton3.Position = UDim2.new(0, 242, 0, 1)
                                _ImageButton3.Size = UDim2.new(0, 21, 0, 22)
                                _ImageButton3.Image = 'rbxassetid://14834203285'

                                if v110 then
                                    local v117, v118, v119 = pairs(v111)

                                    while true do
                                        local v120, v121 = v117(v118, v119)

                                        if v120 == nil then
                                            break
                                        end

                                        v119 = v120

                                        if v121 == v110 then
                                            _TextLabel6.Text = p106 .. ' - ' .. v121

                                            u112(v121)
                                        end
                                    end
                                end

                                _ImageButton3.MouseEnter:Connect(function()
                                    u9:Tween(_TextLabel6, {TextTransparency = 0.5}, 0.15)
                                    u9:Tween(_ImageButton3, {ImageTransparency = 0.5}, 0.15)
                                    u9:Tween(_Frame11, {
                                        BackgroundColor3 = Color3.fromRGB(30, 30, 30),
                                    }, 0.15)
                                end)
                                _ImageButton3.MouseLeave:Connect(function()
                                    u9:Tween(_TextLabel6, {TextTransparency = 0}, 0.15)
                                    u9:Tween(_ImageButton3, {ImageTransparency = 0}, 0.15)
                                    u9:Tween(_Frame11, {
                                        BackgroundColor3 = Color3.fromRGB(40, 40, 40),
                                    }, 0.15)
                                end)

                                local _Frame12 = Instance.new('Frame')
                                local _UIListLayout5 = Instance.new('UIListLayout')
                                local _UICorner9 = Instance.new('UICorner')

                                _Frame12.Name = 'ScrollDown'
                                _Frame12.Parent = _Frame8
                                _Frame12.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
                                _Frame12.BorderColor3 = Color3.fromRGB(0, 0, 0)
                                _Frame12.BorderSizePixel = 0
                                _Frame12.ClipsDescendants = true
                                _Frame12.Size = UDim2.new(1, -10, 0, 0)
                                _UIListLayout5.Parent = _Frame12
                                _UIListLayout5.HorizontalAlignment = Enum.HorizontalAlignment.Center
                                _UIListLayout5.SortOrder = Enum.SortOrder.LayoutOrder
                                _UIListLayout5.Padding = UDim.new(0, 3)
                                _UICorner9.CornerRadius = UDim.new(0, 4)
                                _UICorner9.Parent = _Frame12

                                local u125 = false

                                _ImageButton3.MouseButton1Click:Connect(function()
                                    if u125 then
                                        u9:Tween(_Frame12, {
                                            Size = UDim2.new(1, -10, 0, 0),
                                        }, 0.15)
                                        u9:Tween(_ImageButton3, {
                                            ImageColor3 = Color3.fromRGB(255, 255, 255),
                                        }, 0.15)
                                        u9:Tween(_TextLabel6, {
                                            TextColor3 = Color3.fromRGB(255, 255, 255),
                                        }, 0.15)
                                    else
                                        u9:Tween(_Frame12, {
                                            Size = UDim2.new(1, -10, 0, 0 + _UIListLayout5.AbsoluteContentSize.Y + 5),
                                        }, 0.15)
                                        u9:Tween(_ImageButton3, {
                                            ImageColor3 = Color3.fromRGB(186, 83, 255),
                                        }, 0.15)
                                        u9:Tween(_TextLabel6, {
                                            TextColor3 = Color3.fromRGB(186, 83, 255),
                                        }, 0.15)
                                    end

                                    u125 = not u125
                                end)

                                local v126, v127, v128 = pairs(v111)
                                local u129 = u125
                                local u130 = _Frame12

                                while true do
                                    local u131

                                    v128, u131 = v126(v127, v128)

                                    if v128 == nil then
                                        break
                                    end

                                    local _TextButton5 = Instance.new('TextButton')

                                    _TextButton5.Parent = u130
                                    _TextButton5.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
                                    _TextButton5.BackgroundTransparency = 1
                                    _TextButton5.BorderSizePixel = 0
                                    _TextButton5.Size = UDim2.new(1, 0, 0, 25)
                                    _TextButton5.Position = UDim2.new(0, 5, 0, 0)
                                    _TextButton5.Font = Enum.Font.SourceSansSemibold
                                    _TextButton5.AutoButtonColor = false
                                    _TextButton5.TextSize = 12
                                    _TextButton5.Text = u131
                                    _TextButton5.TextColor3 = Color3.fromRGB(255, 255, 255)

                                    _TextButton5.MouseEnter:Connect(function()
                                        u9:Tween(_TextButton5, {TextSize = 9}, 0.15)
                                        u9:Tween(_TextButton5, {
                                            TextColor3 = Color3.fromRGB(186, 83, 255),
                                        }, 0.15)
                                    end)
                                    _TextButton5.MouseLeave:Connect(function()
                                        u9:Tween(_TextButton5, {TextSize = 12}, 0.15)
                                        u9:Tween(_TextButton5, {
                                            TextColor3 = Color3.fromRGB(255, 255, 255),
                                        }, 0.15)
                                    end)
                                    _TextButton5.MouseButton1Click:Connect(function()
                                        u129 = false
                                        _TextLabel6.Text = p106 .. ' - ' .. u131

                                        u112(u131)
                                        u9:Tween(u130, {
                                            Size = UDim2.new(1, -10, 0, 0),
                                        }, 0.15)
                                        u9:Tween(_ImageButton3, {
                                            ImageColor3 = Color3.fromRGB(255, 255, 255),
                                        }, 0.15)
                                        u9:Tween(_TextLabel6, {
                                            TextColor3 = Color3.fromRGB(255, 255, 255),
                                        }, 0.15)
                                    end)
                                end

                                return {
                                    Clear = function(_)
                                        local v133 = u130
                                        local v134, v135, v136 = pairs(v133:GetChildren())

                                        while true do
                                            local v137

                                            v136, v137 = v134(v135, v136)

                                            if v136 == nil then
                                                break
                                            end
                                            if v137:IsA('TextButton') then
                                                v137:Destroy()

                                                u129 = false
                                                _TextLabel6.Text = p106

                                                u112(v137)
                                                u9:Tween(u130, {
                                                    Size = UDim2.new(1, -10, 0, 0),
                                                }, 0.15)
                                            end
                                        end
                                    end,
                                    Refresh = function(_, p138)
                                        local v139, v140, v141 = pairs(p138 or {})

                                        while true do
                                            local u142

                                            v141, u142 = v139(v140, v141)

                                            if v141 == nil then
                                                break
                                            end

                                            local _TextButton6 = Instance.new('TextButton')

                                            _TextButton6.Parent = u130
                                            _TextButton6.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
                                            _TextButton6.BackgroundTransparency = 1
                                            _TextButton6.BorderSizePixel = 0
                                            _TextButton6.Size = UDim2.new(1, 0, 0, 25)
                                            _TextButton6.Position = UDim2.new(0, 5, 0, 0)
                                            _TextButton6.Font = Enum.Font.SourceSansSemibold
                                            _TextButton6.AutoButtonColor = false
                                            _TextButton6.TextSize = 12
                                            _TextButton6.Text = u142
                                            _TextButton6.TextColor3 = Color3.fromRGB(255, 255, 255)

                                            _TextButton6.MouseEnter:Connect(function()
                                                u9:Tween(_TextButton6, {TextSize = 9}, 0.15)
                                                u9:Tween(_TextButton6, {
                                                    TextColor3 = Color3.fromRGB(186, 83, 255),
                                                }, 0.15)
                                            end)
                                            _TextButton6.MouseLeave:Connect(function()
                                                u9:Tween(_TextButton6, {TextSize = 12}, 0.15)
                                                u9:Tween(_TextButton6, {
                                                    TextColor3 = Color3.fromRGB(255, 255, 255),
                                                }, 0.15)
                                            end)
                                            _TextButton6.MouseButton1Click:Connect(function()
                                                u129 = false
                                                _TextLabel6.Text = p106 .. ' - ' .. u142

                                                u112(u142)
                                                u9:Tween(u130, {
                                                    Size = UDim2.new(1, -10, 0, 0),
                                                }, 0.15)
                                                u9:Tween(_ImageButton3, {
                                                    ImageColor3 = Color3.fromRGB(255, 255, 255),
                                                }, 0.15)
                                                u9:Tween(_TextLabel6, {
                                                    TextColor3 = Color3.fromRGB(255, 255, 255),
                                                }, 0.15)
                                            end)
                                        end
                                    end,
                                }
                            end,
                            addTextbox = function(_, p144, p145, p146)
                                local u147 = p146 or function(_) end
                                local _Frame13 = Instance.new('Frame')
                                local _UICorner10 = Instance.new('UICorner')
                                local _TextLabel7 = Instance.new('TextLabel')
                                local _TextBox = Instance.new('TextBox')

                                _Frame13.Parent = _Frame8
                                _Frame13.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
                                _Frame13.BorderColor3 = Color3.fromRGB(0, 0, 0)
                                _Frame13.BorderSizePixel = 0
                                _Frame13.Size = UDim2.new(1, -10, 0, 25)
                                _UICorner10.CornerRadius = UDim.new(0, 4)
                                _UICorner10.Parent = _Frame13
                                _TextLabel7.Parent = _Frame13
                                _TextLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                _TextLabel7.BackgroundTransparency = 1
                                _TextLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
                                _TextLabel7.BorderSizePixel = 0
                                _TextLabel7.Position = UDim2.new(0, 5, 0, 0)
                                _TextLabel7.Size = UDim2.new(0, 150, 0, 25)
                                _TextLabel7.Font = Enum.Font.SourceSansSemibold
                                _TextLabel7.TextColor3 = Color3.fromRGB(255, 255, 255)
                                _TextLabel7.TextSize = 12
                                _TextLabel7.TextXAlignment = Enum.TextXAlignment.Left
                                _TextLabel7.Text = p144
                                _TextBox.Parent = _Frame13
                                _TextBox.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
                                _TextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
                                _TextBox.BorderSizePixel = 0
                                _TextBox.Position = UDim2.new(0, 190, 0, 2)
                                _TextBox.Size = UDim2.new(0, 70, 0, 20)
                                _TextBox.Font = Enum.Font.SourceSansSemibold
                                _TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
                                _TextBox.TextSize = 12
                                _TextBox.Text = p145 or 'Type Here'

                                local function v153(p152, _)
                                    if p152 then
                                        u147(_TextBox.Text)
                                        u9:Tween(_TextBox, {
                                            TextColor3 = Color3.fromRGB(186, 83, 255),
                                        }, 0.1)
                                        u9:Tween(_TextLabel7, {
                                            TextColor3 = Color3.fromRGB(186, 83, 255),
                                        }, 0.1)
                                        wait(0.1)
                                        u9:Tween(_TextBox, {
                                            TextColor3 = Color3.fromRGB(255, 255, 255),
                                        }, 0.5)
                                        u9:Tween(_TextLabel7, {
                                            TextColor3 = Color3.fromRGB(255, 255, 255),
                                        }, 0.5)
                                    end
                                end

                                _TextBox.FocusLost:Connect(v153)
                            end,
                            addKeybind = function(_, p154, p155, p156)
                                local u157 = p156 or function(_) end
                                local _Frame14 = Instance.new('Frame')
                                local _UICorner11 = Instance.new('UICorner')
                                local _TextLabel8 = Instance.new('TextLabel')
                                local _TextButton7 = Instance.new('TextButton')
                                local _UICorner12 = Instance.new('UICorner')

                                _Frame14.Parent = _Frame8
                                _Frame14.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
                                _Frame14.BorderColor3 = Color3.fromRGB(0, 0, 0)
                                _Frame14.BorderSizePixel = 0
                                _Frame14.Size = UDim2.new(1, -10, 0, 25)
                                _UICorner11.CornerRadius = UDim.new(0, 4)
                                _UICorner11.Parent = _Frame14
                                _TextLabel8.Parent = _Frame14
                                _TextLabel8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                _TextLabel8.BackgroundTransparency = 1
                                _TextLabel8.BorderColor3 = Color3.fromRGB(0, 0, 0)
                                _TextLabel8.BorderSizePixel = 0
                                _TextLabel8.Position = UDim2.new(0, 5, 0, 0)
                                _TextLabel8.Size = UDim2.new(0, 150, 0, 25)
                                _TextLabel8.Font = Enum.Font.SourceSansSemibold
                                _TextLabel8.TextColor3 = Color3.fromRGB(255, 255, 255)
                                _TextLabel8.TextSize = 12
                                _TextLabel8.TextXAlignment = Enum.TextXAlignment.Left
                                _TextLabel8.Text = p154
                                _TextButton7.Parent = _Frame14
                                _TextButton7.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
                                _TextButton7.BorderColor3 = Color3.fromRGB(0, 0, 0)
                                _TextButton7.BorderSizePixel = 0
                                _TextButton7.Position = UDim2.new(0, 190, 0, 3)
                                _TextButton7.Size = UDim2.new(0, 70, 0, 20)
                                _TextButton7.AutoButtonColor = false
                                _TextButton7.Font = Enum.Font.SourceSansSemibold
                                _TextButton7.TextColor3 = Color3.fromRGB(255, 255, 255)
                                _TextButton7.TextSize = 14
                                _TextButton7.Text = p155.Name
                                _UICorner12.CornerRadius = UDim.new(0, 4)
                                _UICorner12.Parent = _TextButton7

                                _TextButton7.MouseButton1Click:Connect(function()
                                    _TextButton7.Text = '. . .'

                                    local v163 = _UserInputService.InputBegan:wait()

                                    if v163.KeyCode.Name ~= p155.Name then
                                        _TextButton7.Text = 'Invald...'
                                        Key = v163.KeyCode.Name

                                        u157()
                                        u9:Tween(_TextButton7, {
                                            TextColor3 = Color3.fromRGB(0, 123, 255),
                                        }, 0.1)
                                        u9:Tween(_TextLabel8, {
                                            TextColor3 = Color3.fromRGB(0, 123, 255),
                                        }, 0.1)
                                        wait(0.1)
                                        u9:Tween(_TextButton7, {
                                            TextColor3 = Color3.fromRGB(255, 255, 255),
                                        }, 1)
                                        u9:Tween(_TextLabel8, {
                                            TextColor3 = Color3.fromRGB(255, 255, 255),
                                        }, 1)
                                    else
                                        _TextButton7.Text = v163.KeyCode.Name
                                        Key = v163.KeyCode.Name

                                        u157(Key)
                                        u9:Tween(_TextButton7, {
                                            TextColor3 = Color3.fromRGB(186, 83, 255),
                                        }, 0.1)
                                        u9:Tween(_TextLabel8, {
                                            TextColor3 = Color3.fromRGB(186, 83, 255),
                                        }, 0.1)
                                        wait(0.1)
                                        u9:Tween(_TextButton7, {
                                            TextColor3 = Color3.fromRGB(255, 255, 255),
                                        }, 1)
                                        u9:Tween(_TextLabel8, {
                                            TextColor3 = Color3.fromRGB(255, 255, 255),
                                        }, 1)
                                    end
                                end)
                            end,
                            addLabel = function(_, p164)
                                local v165 = {}
                                local _TextLabel9 = Instance.new('TextLabel')

                                _TextLabel9.Parent = _Frame8
                                _TextLabel9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                _TextLabel9.BackgroundTransparency = 1
                                _TextLabel9.BorderColor3 = Color3.fromRGB(0, 0, 0)
                                _TextLabel9.BorderSizePixel = 0
                                _TextLabel9.Size = UDim2.new(1, -20, 0, 15)
                                _TextLabel9.Font = Enum.Font.SourceSansSemibold
                                _TextLabel9.TextColor3 = Color3.fromRGB(255, 255, 255)
                                _TextLabel9.TextSize = 12
                                _TextLabel9.TextXAlignment = Enum.TextXAlignment.Left
                                _TextLabel9.Text = p164

                                function v165.Refresh(_, p167)
                                    if _TextLabel9.Text ~= p167 then
                                        _TextLabel9.Text = p167
                                    end
                                end

                                return v165
                            end,
                            addChangelog = function(_, p168)
                                local v169 = {}
                                local _TextLabel10 = Instance.new('TextLabel')

                                _TextLabel10.Parent = _Frame8
                                _TextLabel10.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                _TextLabel10.BackgroundTransparency = 1
                                _TextLabel10.BorderColor3 = Color3.fromRGB(0, 0, 0)
                                _TextLabel10.BorderSizePixel = 0
                                _TextLabel10.Size = UDim2.new(1, -20, 0, 15)
                                _TextLabel10.Font = Enum.Font.SourceSansSemibold
                                _TextLabel10.TextColor3 = Color3.fromRGB(85, 170, 255)
                                _TextLabel10.TextSize = 12
                                _TextLabel10.TextXAlignment = Enum.TextXAlignment.Left
                                _TextLabel10.Text = p168

                                function v169.Refresh(_, p171)
                                    if _TextLabel10.Text ~= p171 then
                                        _TextLabel10.Text = p171
                                    end
                                end

                                return v169
                            end,
                            addLog = function(_, p172)
                                local v173 = {}
                                local _TextLabel11 = Instance.new('TextLabel')

                                _TextLabel11.Parent = _Frame8
                                _TextLabel11.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                _TextLabel11.BackgroundTransparency = 1
                                _TextLabel11.BorderColor3 = Color3.fromRGB(0, 0, 0)
                                _TextLabel11.BorderSizePixel = 0
                                _TextLabel11.Font = Enum.Font.SourceSansSemibold
                                _TextLabel11.Text = p172
                                _TextLabel11.TextColor3 = Color3.fromRGB(255, 255, 0)
                                _TextLabel11.TextSize = 12
                                _TextLabel11.TextXAlignment = Enum.TextXAlignment.Left
                                _TextLabel11.TextYAlignment = Enum.TextYAlignment.Top
                                _TextLabel11.Size = UDim2.new(1, -20, 0, _TextLabel11.Text:len() + 15)

                                local v175 = _TextLabel11

                                _TextLabel11.GetPropertyChangedSignal(v175, 'Text'):Connect(function()
                                    _TextLabel11.Size = UDim2.new(1, -20, 0, _TextLabel11.Text:len() + 15)
                                end)

                                function v173.Refresh(_, p176)
                                    if _TextLabel11.Text ~= p176 then
                                        _TextLabel11.Text = p176
                                    end
                                end

                                return v173
                            end,
                        }
                    end,
                }
            end,
        }
    end

    return v63
end

return u1
