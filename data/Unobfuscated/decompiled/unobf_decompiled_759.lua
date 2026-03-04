
repeat
    task.wait()
until game:IsLoaded()

local u1 = {}
local u2 = false

u1.currentTab = nil
u1.flags = {}

local u4 = setmetatable({}, {
    __index = function(_, p3)
        return game.GetService(game, p3)
    end,
})
local u5 = u4.Players.LocalPlayer:GetMouse()

function Tween(p6, p7, p8)
    u4.TweenService:Create(p6, TweenInfo.new(p7[1], Enum.EasingStyle[p7[2] ], Enum.EasingDirection[p7[3] ]), p8):Play()

    return true
end
function Ripple(p9)
    spawn(function()
        if p9.ClipsDescendants ~= true then
            p9.ClipsDescendants = true
        end

        local _ImageLabel = Instance.new('ImageLabel')

        _ImageLabel.Name = 'Ripple'
        _ImageLabel.Parent = p9
        _ImageLabel.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
        _ImageLabel.BackgroundTransparency = 1
        _ImageLabel.ZIndex = 8
        _ImageLabel.Image = 'rbxassetid://123097590035361'
        _ImageLabel.ImageTransparency = 0.8
        _ImageLabel.ScaleType = Enum.ScaleType.Fit
        _ImageLabel.ImageColor3 = Color3.fromRGB(135, 206, 235)
        _ImageLabel.Position = UDim2.new((u5.X - _ImageLabel.AbsolutePosition.X) / p9.AbsoluteSize.X, 0, (u5.Y - _ImageLabel.AbsolutePosition.Y) / p9.AbsoluteSize.Y, 0)

        Tween(_ImageLabel, {
            0.3,
            'Linear',
            'InOut',
        }, {
            Position = UDim2.new(-5.5, 0, -5.5, 0),
            Size = UDim2.new(12, 0, 12, 0),
        })
        wait(0.15)
        Tween(_ImageLabel, {
            0.3,
            'Linear',
            'InOut',
        }, {ImageTransparency = 1})
        wait(0.3)
        _ImageLabel:Destroy()
    end)
end

local u11 = false
local u12 = false

function switchTab(p13)
    if u12 then
        return
    else
        local _currentTab = u1.currentTab

        if _currentTab == nil then
            p13[2].Visible = true
            u1.currentTab = p13

            u4.TweenService:Create(p13[1], TweenInfo.new(0.1), {ImageTransparency = 0}):Play()
            u4.TweenService:Create(p13[1].TabText, TweenInfo.new(0.1), {TextTransparency = 0}):Play()

            return
        elseif _currentTab[1] ~= p13[1] then
            u12 = true
            u1.currentTab = p13

            u4.TweenService:Create(_currentTab[1], TweenInfo.new(0.1), {ImageTransparency = 0.2}):Play()
            u4.TweenService:Create(p13[1], TweenInfo.new(0.1), {ImageTransparency = 0}):Play()
            u4.TweenService:Create(_currentTab[1].TabText, TweenInfo.new(0.1), {TextTransparency = 0.2}):Play()
            u4.TweenService:Create(p13[1].TabText, TweenInfo.new(0.1), {TextTransparency = 0}):Play()

            _currentTab[2].Visible = false
            p13[2].Visible = true

            task.wait(0.1)

            u12 = false
        end
    end
end
function drag(p15, p16)
    local u17 = nil
    local u18 = nil
    local u19 = nil
    local u20 = nil

    local function u23(p21)
        local v22 = p21.Position - u19

        p15.Position = UDim2.new(u20.X.Scale, u20.X.Offset + v22.X, u20.Y.Scale, u20.Y.Offset + v22.Y)
    end

    (p16 or p15).InputBegan:Connect(function(p24)
        if p24.UserInputType == Enum.UserInputType.MouseButton1 then
            u17 = true
            u19 = p24.Position
            u20 = p15.Position

            p24.Changed:Connect(function()
                if p24.UserInputState == Enum.UserInputState.End then
                    u17 = false
                end
            end)
        end
    end)
    p15.InputChanged:Connect(function(p25)
        if p25.UserInputType == Enum.UserInputType.MouseMovement then
            u18 = p25
        end
    end)
    u4.UserInputService.InputChanged:Connect(function(p26)
        if p26 == u18 and u17 then
            u23(p26)
        end
    end)
end
function u1.new(p27, p28, p29)
    local v30 = next
    local v31, v32 = u4.CoreGui:GetChildren()

    while true do
        local v33, v34 = v30(v31, v32)

        if v33 == nil then
            break
        end

        v32 = v33

        if v34.Name == 'frosty' then
            v34:Destroy()
        end
    end

    ALTransparency = 0.6
    ALcolor = Color3.fromRGB(255, 192, 203)

    if p29 == 'dark' then
        Color = Color3.fromRGB(25, 25, 25)
        Background = Color3.fromRGB(25, 25, 25)
        zyColor = Color3.fromRGB(25, 25, 25)
        beijingColor = Color3.fromRGB(25, 25, 25)
    else
        MainColor = Color3.fromRGB(25, 25, 25)
        Background = Color3.fromRGB(25, 25, 25)
        zyColor = Color3.fromRGB(25, 25, 25)
        beijingColor = Color3.fromRGB(25, 25, 25)
    end

    local _ScreenGui = Instance.new('ScreenGui')
    local _Frame = Instance.new('Frame')
    local _Frame2 = Instance.new('Frame')
    local _UICorner = Instance.new('UICorner')
    local _Frame3 = Instance.new('Frame')
    local _UICorner2 = Instance.new('UICorner')
    local _Frame4 = Instance.new('Frame')
    local _UIGradient = Instance.new('UIGradient')
    local _ScrollingFrame = Instance.new('ScrollingFrame')
    local _UIListLayout = Instance.new('UIListLayout')
    local _TextLabel = Instance.new('TextLabel')
    local _UIGradient2 = Instance.new('UIGradient')
    local _ImageButton = Instance.new('ImageButton')
    local _UIGradient3 = Instance.new('UIGradient')
    local _Frame5 = Instance.new('Frame')
    local _ImageLabel2 = Instance.new('ImageLabel')
    local _UICorner3 = Instance.new('UICorner')
    local _UIGradient4 = Instance.new('UIGradient')
    local _UIGradient5 = Instance.new('UIGradient')
    local _Frame6 = Instance.new('Frame')
    local _UICorner4 = Instance.new('UICorner')
    local _UICorner5 = Instance.new('UICorner')

    if syn and syn.protect_gui then
        syn.protect_gui(_ScreenGui)
    end

    _ScreenGui.Name = 'frosty'
    _ScreenGui.Parent = u4.CoreGui

    function UiDestroy()
        _ScreenGui:Destroy()
    end
    function ToggleUILib()
        if u2 then
            u2 = false
            _ScreenGui.Enabled = true
        else
            _ScreenGui.Enabled = false
            u2 = true
        end
    end

    _Frame.Name = 'Main'
    _Frame.Parent = _ScreenGui
    _Frame.Name = 'Main'
    _Frame.ClipsDescendants = true
    _Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    _Frame.BackgroundColor3 = Background
    _Frame.BorderColor3 = MainColor
    _Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    _Frame.Size = UDim2.new(0, 572, 0, 353)
    _Frame.ZIndex = 1
    _Frame.Active = true
    _Frame.Draggable = true
    _Frame.Transparency = 1

    u4.UserInputService.InputEnded:Connect(function(p57)
        if p57.KeyCode == Enum.KeyCode.LeftControl then
            if _Frame.Visible ~= true then
                _Frame.Visible = true
            else
                _Frame.Visible = false
            end
        end
    end)
    drag(_Frame)

    _UICorner3.Parent = _Frame
    _UICorner3.CornerRadius = UDim.new(0, 10)

    local _TextButton = Instance.new('TextButton')

    _TextButton.Name = 'CloseButton'
    _TextButton.Parent = _Frame
    _TextButton.BackgroundTransparency = 1
    _TextButton.Text = 'X'
    _TextButton.TextColor3 = Color3.fromRGB(255, 80, 80)
    _TextButton.TextSize = 20
    _TextButton.Font = Enum.Font.GothamBold
    _TextButton.Size = UDim2.new(0, 30, 0, 30)
    _TextButton.Position = UDim2.new(1, -35, 0, 5)
    _TextButton.ZIndex = 5
    _TextButton.TextTransparency = 0

    _TextButton.MouseButton1Click:Connect(function()
        _ScreenGui:Destroy()
    end)

    _Frame5.Name = 'DropShadowHolder'
    _Frame5.Parent = _Frame
    _Frame5.BackgroundTransparency = 1
    _Frame5.BorderSizePixel = 0
    _Frame5.Size = UDim2.new(1, 0, 1, 0)
    _Frame5.BorderColor3 = Color3.fromRGB(255, 255, 255)
    _Frame5.ZIndex = 0
    _ImageLabel2.Name = 'DropShadow'
    _ImageLabel2.Parent = _Frame5
    _ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
    _ImageLabel2.BackgroundTransparency = 1
    _ImageLabel2.Position = UDim2.new(0.5, 0, 0.5, 0)
    _ImageLabel2.Size = UDim2.new(1, -10, 1, -10)
    _ImageLabel2.ZIndex = -1
    _ImageLabel2.Image = 'rbxassetid://118534129318519'
    _ImageLabel2.ImageColor3 = Color3.fromRGB(255, 255, 255)
    _ImageLabel2.SliceCenter = Rect.new(49, 49, 450, 450)

    local _ImageLabel3 = Instance.new('ImageLabel')

    _ImageLabel3.Name = 'BackgroundImage'
    _ImageLabel3.Image = 'rbxassetid://\u{4f60}\u{7684}\u{56fe}\u{7247}ID'
    _ImageLabel3.Size = UDim2.new(1, 0, 1, 0)
    _ImageLabel3.BackgroundTransparency = 0
    _ImageLabel3.ZIndex = -1
    _ImageLabel3.Parent = _Frame

    local _UICorner6 = Instance.new('UICorner')

    _UICorner6.CornerRadius = UDim.new(0, 10)
    _UICorner6.Parent = _ImageLabel3
    _UIGradient4.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
        ColorSequenceKeypoint.new(0.1, Color3.fromRGB(255, 127, 0)),
        ColorSequenceKeypoint.new(0.2, Color3.fromRGB(255, 255, 0)),
        ColorSequenceKeypoint.new(0.3, Color3.fromRGB(135, 206, 235)),
        ColorSequenceKeypoint.new(0.4, Color3.fromRGB(0, 255, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 0, 255)),
        ColorSequenceKeypoint.new(0.6, Color3.fromRGB(135, 206, 235)),
        ColorSequenceKeypoint.new(0.7, Color3.fromRGB(255, 0, 0)),
        ColorSequenceKeypoint.new(0.8, Color3.fromRGB(255, 127, 0)),
        ColorSequenceKeypoint.new(0.9, Color3.fromRGB(255, 255, 0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(135, 206, 235)),
    })

    game:GetService('TweenService'):Create(_UIGradient4, TweenInfo.new(7, Enum.EasingStyle.Linear, Enum.EasingDirection.In, -1), {Rotation = 360}):Play()

    function toggleui()
        u11 = not u11

        spawn(function()
            if u11 then
                wait(0.3)
            end
        end)
        Tween(_Frame, {
            0.3,
            'Sine',
            'InOut',
        }, {
            Size = UDim2.new(0, 609, 0, u11 and 505 or 0),
        })
    end

    _Frame2.Name = 'TabMain'
    _Frame2.Parent = _Frame
    _Frame2.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
    _Frame2.BackgroundTransparency = 1
    _Frame2.Position = UDim2.new(0.217000037, 0, 0, 3)
    _Frame2.Size = UDim2.new(0, 448, 0, 353)
    _Frame2.Transparency = 1
    _UICorner.CornerRadius = UDim.new(0, 5.5)
    _UICorner.Name = 'MainC'
    _UICorner.Parent = _Frame6
    _Frame3.Name = 'SB'
    _Frame3.Parent = _Frame
    _Frame3.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
    _Frame3.BorderColor3 = MainColor
    _Frame3.Size = UDim2.new(0, 8, 0, 353)
    _Frame3.Transparency = 1
    _UICorner2.CornerRadius = UDim.new(0, 6)
    _UICorner2.Name = 'SBC'
    _UICorner2.Parent = _Frame3
    _Frame4.Name = 'Side'
    _Frame4.Parent = _Frame3
    _Frame4.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
    _Frame4.BorderColor3 = Color3.fromRGB(135, 206, 235)
    _Frame4.BorderSizePixel = 0
    _Frame4.ClipsDescendants = true
    _Frame4.Position = UDim2.new(1, 0, 0, 0)
    _Frame4.Size = UDim2.new(0, 110, 0, 353)
    _Frame4.Transparency = 1
    _UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, zyColor),
        ColorSequenceKeypoint.new(1, zyColor),
    })
    _UIGradient.Rotation = 90
    _UIGradient.Name = 'SideG'
    _UIGradient.Parent = _Frame4
    _ScrollingFrame.Name = 'TabBtns'
    _ScrollingFrame.Parent = _Frame4
    _ScrollingFrame.Active = true
    _ScrollingFrame.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
    _ScrollingFrame.BackgroundTransparency = 1
    _ScrollingFrame.BorderSizePixel = 0
    _ScrollingFrame.Position = UDim2.new(0, 0, 0.0973535776, 0)
    _ScrollingFrame.Size = UDim2.new(0, 110, 0, 318)
    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 1, 0)
    _ScrollingFrame.ScrollBarThickness = 0
    _UIListLayout.Name = 'TabBtnsL'
    _UIListLayout.Parent = _ScrollingFrame
    _UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    _UIListLayout.Padding = UDim.new(0, 12)
    _TextLabel.Name = 'ScriptTitle'
    _TextLabel.Parent = _Frame4
    _TextLabel.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Position = UDim2.new(0, 0, 0.00953488424, 0)
    _TextLabel.Size = UDim2.new(0, 102, 0, 20)
    _TextLabel.Font = Enum.Font.GothamSemibold
    _TextLabel.Text = p28
    _TextLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
    _TextLabel.TextSize = 14
    _TextLabel.TextScaled = true
    _TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    _UIGradient5.Parent = _TextLabel

    coroutine.wrap(function()
        local _UIGradient6 = Instance.new('LocalScript', _TextLabel).Parent.UIGradient
        local u62 = game:GetService('TweenService'):Create(_UIGradient6, TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
            Offset = Vector2.new(1, 0),
        })
        local u63 = Vector2.new(-1, 0)
        local u64 = {}
        local _new = ColorSequence.new
        local _new2 = ColorSequenceKeypoint.new
        local u67 = 'down'

        _UIGradient6.Offset = u63;

        (function()
            local v68 = 255
            local v69 = 255

            for v70 = 1, 10 do
                local v71 = v70 * 17

                table.insert(u64, Color3.fromHSV(v71 / 255, v68 / 255, v69 / 255))
            end
        end)()

        _UIGradient6.Color = _new({
            _new2(0, u64[#u64]),
            _new2(0.5, u64[#u64 - 1]),
            _new2(1, u64[#u64 - 2]),
        })

        local u72 = #u64

        local function u73()
            u62:Play()
            u62.Completed:Wait()

            _UIGradient6.Offset = u63
            _UIGradient6.Rotation = 180

            if u72 ~= #u64 - 1 or u67 ~= 'down' then
                if u72 ~= #u64 or u67 ~= 'down' then
                    if u72 <= #u64 - 2 and u67 == 'down' then
                        _UIGradient6.Color = _new({
                            _new2(0, _UIGradient6.Color.Keypoints[1].Value),
                            _new2(0.5, u64[u72 + 1]),
                            _new2(1, u64[u72 + 2]),
                        })
                        u72 = u72 + 2
                        u67 = 'up'
                    end
                else
                    _UIGradient6.Color = _new({
                        _new2(0, _UIGradient6.Color.Keypoints[1].Value),
                        _new2(0.5, u64[1]),
                        _new2(1, u64[2]),
                    })
                    u72 = 2
                    u67 = 'up'
                end
            else
                _UIGradient6.Color = _new({
                    _new2(0, _UIGradient6.Color.Keypoints[1].Value),
                    _new2(0.5, u64[#u64]),
                    _new2(1, u64[1]),
                })
                u72 = 1
                u67 = 'up'
            end

            u62:Play()
            u62.Completed:Wait()

            _UIGradient6.Offset = u63
            _UIGradient6.Rotation = 0

            if u72 ~= #u64 - 1 or u67 ~= 'up' then
                if u72 ~= #u64 or u67 ~= 'up' then
                    if u72 <= #u64 - 2 and u67 == 'up' then
                        _UIGradient6.Color = _new({
                            _new2(0, u64[u72 + 2]),
                            _new2(0.5, u64[u72 + 1]),
                            _new2(1, _UIGradient6.Color.Keypoints[3].Value),
                        })
                        u72 = u72 + 2
                        u67 = 'down'
                    end
                else
                    _UIGradient6.Color = _new({
                        _new2(0, u64[2]),
                        _new2(0.5, u64[1]),
                        _new2(1, _UIGradient6.Color.Keypoints[3].Value),
                    })
                    u72 = 2
                    u67 = 'down'
                end
            else
                _UIGradient6.Color = _new({
                    _new2(0, u64[1]),
                    _new2(0.5, u64[#u64]),
                    _new2(1, _UIGradient6.Color.Keypoints[3].Value),
                })
                u72 = 1
                u67 = 'down'
            end

            u73()
        end

        u73()
    end)()

    _UIGradient2.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, zyColor),
        ColorSequenceKeypoint.new(1, zyColor),
    })
    _UIGradient2.Rotation = 90
    _UIGradient2.Name = 'SBG'
    _UIGradient2.Parent = _Frame3

    _UIListLayout:GetPropertyChangedSignal('AbsoluteContentSize'):Connect(function()
        _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout.AbsoluteContentSize.Y + 18)
    end)

    _Frame6.Parent = _ScreenGui
    _Frame6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _Frame6.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame6.BorderSizePixel = 0
    _Frame6.Position = UDim2.new(0.00829315186, 0, 0.31107837, 0)
    _Frame6.Size = UDim2.new(0, 50, 0, 50)
    _Frame6.BackgroundTransparency = 1
    _UICorner4.CornerRadius = UDim.new(0, 90)
    _UICorner4.Parent = _Frame6
    _ImageButton.Parent = _Frame6
    _ImageButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _ImageButton.BorderColor3 = Color3.fromRGB(135, 206, 235)
    _ImageButton.BorderSizePixel = 0
    _ImageButton.Size = UDim2.new(0, 50, 0, 50)
    _ImageButton.Active = true
    _ImageButton.Draggable = true
    _ImageButton.Image = 'rbxassetid://123097590035361'

    _ImageButton.MouseButton1Click:Connect(function()
        _Frame.Visible = not _Frame.Visible
        _ImageButton.Image = _Frame.Visible and 'rbxassetid://125169554049330' or 'rbxassetid://78614661389908'
    end)

    _UICorner5.CornerRadius = UDim.new(0, 90)
    _UICorner5.Parent = _ImageButton
    _UIGradient3.Parent = _ImageButton

    return {
        Tab = function(_, p74, p75)
            local _ScrollingFrame2 = Instance.new('ScrollingFrame')
            local _ImageLabel4 = Instance.new('ImageLabel')
            local _TextLabel2 = Instance.new('TextLabel')
            local _TextButton2 = Instance.new('TextButton')
            local _UIListLayout2 = Instance.new('UIListLayout')

            _ScrollingFrame2.Name = 'Tab'
            _ScrollingFrame2.Parent = _Frame2
            _ScrollingFrame2.Active = true
            _ScrollingFrame2.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
            _ScrollingFrame2.BackgroundTransparency = 1
            _ScrollingFrame2.Size = UDim2.new(1, 0, 1, 0)
            _ScrollingFrame2.ScrollBarThickness = 2
            _ScrollingFrame2.Visible = false
            _ImageLabel4.Name = 'TabIco'
            _ImageLabel4.Parent = _ScrollingFrame
            _ImageLabel4.BackgroundTransparency = 1
            _ImageLabel4.BorderSizePixel = 0
            _ImageLabel4.Size = UDim2.new(0, 24, 0, 24)

            local v81 = 'rbxassetid://123097590035361'

            if v81 then
                p75 = v81
            elseif p75 then
                p75 = 'rbxassetid://' .. p75
            end

            _ImageLabel4.Image = p75
            _ImageLabel4.ImageTransparency = 0.2
            _TextLabel2.Name = 'TabText'
            _TextLabel2.Parent = _ImageLabel4
            _TextLabel2.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
            _TextLabel2.BackgroundTransparency = 1
            _TextLabel2.Position = UDim2.new(1.41666663, 0, 0, 0)
            _TextLabel2.Size = UDim2.new(0, 76, 0, 24)
            _TextLabel2.Font = Enum.Font.GothamSemibold
            _TextLabel2.Text = p74
            _TextLabel2.TextColor3 = ALcolor
            _TextLabel2.TextSize = 14
            _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
            _TextLabel2.TextTransparency = 0.2
            _TextButton2.Name = 'TabBtn'
            _TextButton2.Parent = _ImageLabel4
            _TextButton2.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
            _TextButton2.BackgroundTransparency = 1
            _TextButton2.BorderSizePixel = 0
            _TextButton2.Size = UDim2.new(0, 110, 0, 24)
            _TextButton2.AutoButtonColor = false
            _TextButton2.Font = Enum.Font.SourceSans
            _TextButton2.Text = ''
            _TextButton2.TextColor3 = Color3.fromRGB(255, 0, 0)
            _TextButton2.TextSize = 14
            _UIListLayout2.Name = 'TabL'
            _UIListLayout2.Parent = _ScrollingFrame2
            _UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
            _UIListLayout2.Padding = UDim.new(0, 4)

            _TextButton2.MouseButton1Click:Connect(function()
                spawn(function()
                    Ripple(_TextButton2)
                end)

                local v82 = {_ImageLabel4, _ScrollingFrame2}

                switchTab(v82)
            end)

            if p27.currentTab == nil then
                switchTab({_ImageLabel4, _ScrollingFrame2})
            end

            _UIListLayout2:GetPropertyChangedSignal('AbsoluteContentSize'):Connect(function()
                _ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout2.AbsoluteContentSize.Y + 8)
            end)

            local _Sound = Instance.new('Sound')

            _Sound.SoundId = 'rbxassetid://6797864253'
            _Sound.Parent = game.Workspace

            _Sound:Play()

            return {
                section = function(_, p84, p85)
                    local _Frame7 = Instance.new('Frame')
                    local _UICorner7 = Instance.new('UICorner')
                    local _TextLabel3 = Instance.new('TextLabel')
                    local _ImageLabel5 = Instance.new('ImageLabel')
                    local _ImageLabel6 = Instance.new('ImageLabel')
                    local _ImageButton2 = Instance.new('ImageButton')
                    local _Frame8 = Instance.new('Frame')
                    local _UIListLayout3 = Instance.new('UIListLayout')

                    _Frame7.Name = 'Section'
                    _Frame7.Parent = _ScrollingFrame2
                    _Frame7.BackgroundColor3 = zyColor
                    _Frame7.BackgroundTransparency = 1
                    _Frame7.BorderSizePixel = 0
                    _Frame7.ClipsDescendants = true
                    _Frame7.Size = UDim2.new(0.981000006, 0, 0, 36)
                    _UICorner7.CornerRadius = UDim.new(0, 6)
                    _UICorner7.Name = 'SectionC'
                    _UICorner7.Parent = _Frame7
                    _TextLabel3.Name = 'SectionText'
                    _TextLabel3.Parent = _Frame7
                    _TextLabel3.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
                    _TextLabel3.BackgroundTransparency = 1
                    _TextLabel3.Position = UDim2.new(0.0887396261, 0, 0, 0)
                    _TextLabel3.Size = UDim2.new(0, 401, 0, 36)
                    _TextLabel3.Font = Enum.Font.GothamSemibold
                    _TextLabel3.Text = p84
                    _TextLabel3.TextColor3 = ALcolor
                    _TextLabel3.TextSize = 16
                    _TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
                    _ImageLabel5.Name = 'SectionOpen'
                    _ImageLabel5.Parent = _TextLabel3
                    _ImageLabel5.BackgroundTransparency = 1
                    _ImageLabel5.BorderSizePixel = 0
                    _ImageLabel5.Position = UDim2.new(0, -33, 0, 5)
                    _ImageLabel5.Size = UDim2.new(0, 26, 0, 26)
                    _ImageLabel5.Image = 'rbxassetid://123097590035361'
                    _ImageLabel6.Name = 'SectionOpened'
                    _ImageLabel6.Parent = _ImageLabel5
                    _ImageLabel6.BackgroundTransparency = 1
                    _ImageLabel6.BorderSizePixel = 0
                    _ImageLabel6.Size = UDim2.new(0, 26, 0, 26)
                    _ImageLabel6.Image = 'rbxassetid://123097590035361'
                    _ImageLabel6.ImageTransparency = 1
                    _ImageButton2.Name = 'SectionToggle'
                    _ImageButton2.Parent = _ImageLabel5
                    _ImageButton2.BackgroundTransparency = 1
                    _ImageButton2.BorderSizePixel = 0
                    _ImageButton2.Size = UDim2.new(0, 26, 0, 26)
                    _Frame8.Name = 'Objs'
                    _Frame8.Parent = _Frame7
                    _Frame8.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
                    _Frame8.BackgroundTransparency = 1
                    _Frame8.BorderSizePixel = 0
                    _Frame8.Position = UDim2.new(0, 6, 0, 36)
                    _Frame8.Size = UDim2.new(0.986347735, 0, 0, 0)
                    _UIListLayout3.Name = 'ObjsL'
                    _UIListLayout3.Parent = _Frame8
                    _UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
                    _UIListLayout3.Padding = UDim.new(0, 8)

                    local u94 = p85

                    if p85 ~= false then
                        _Frame7.Size = UDim2.new(0.981000006, 0, 0, u94 and (36 + _UIListLayout3.AbsoluteContentSize.Y + 8 or 36) or 36)
                        _ImageLabel6.ImageTransparency = u94 and 0 or 1
                        _ImageLabel5.ImageTransparency = u94 and 1 or 0
                    end

                    _ImageButton2.MouseButton1Click:Connect(function()
                        u94 = not u94
                        _Frame7.Size = UDim2.new(0.981000006, 0, 0, u94 and 36 + _UIListLayout3.AbsoluteContentSize.Y + 8 or 36)
                        _ImageLabel6.ImageTransparency = u94 and 0 or 1
                        _ImageLabel5.ImageTransparency = u94 and 1 or 0
                    end)
                    _UIListLayout3:GetPropertyChangedSignal('AbsoluteContentSize'):Connect(function()
                        if u94 then
                            _Frame7.Size = UDim2.new(0.981000006, 0, 0, 36 + _UIListLayout3.AbsoluteContentSize.Y + 8)
                        end
                    end)

                    return {
                        Button = function(_, p95, p96)
                            local u97 = p96 or function() end
                            local _Frame9 = Instance.new('Frame')
                            local _TextButton3 = Instance.new('TextButton')
                            local _UICorner8 = Instance.new('UICorner')

                            _Frame9.Name = 'BtnModule'
                            _Frame9.Parent = _Frame8
                            _Frame9.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
                            _Frame9.BackgroundTransparency = 1
                            _Frame9.BorderSizePixel = 0
                            _Frame9.Position = UDim2.new(0, 0, 0, 0)
                            _Frame9.Size = UDim2.new(0, 428, 0, 38)
                            _Frame9.Transparency = 0.75
                            _TextButton3.Name = 'Btn'
                            _TextButton3.Parent = _Frame9
                            _TextButton3.BackgroundColor3 = zyColor
                            _TextButton3.BorderSizePixel = 0
                            _TextButton3.Size = UDim2.new(0, 428, 0, 38)
                            _TextButton3.AutoButtonColor = false
                            _TextButton3.Font = Enum.Font.GothamSemibold
                            _TextButton3.Text = '   ' .. p95
                            _TextButton3.TextColor3 = ALcolor
                            _TextButton3.TextSize = 16
                            _TextButton3.TextXAlignment = Enum.TextXAlignment.Left
                            _TextButton3.BackgroundTransparency = ALTransparency
                            _UICorner8.CornerRadius = UDim.new(0, 12)
                            _UICorner8.Name = 'BtnC'
                            _UICorner8.Parent = _TextButton3

                            _TextButton3.MouseButton1Click:Connect(function()
                                spawn(function()
                                    Ripple(_TextButton3)
                                end)
                                spawn(u97)
                            end)
                        end,
                        Label = function(_, p101)
                            local _Frame10 = Instance.new('Frame')
                            local _TextLabel4 = Instance.new('TextLabel')
                            local _UICorner9 = Instance.new('UICorner')

                            _Frame10.Name = 'LabelModule'
                            _Frame10.Parent = _Frame8
                            _Frame10.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
                            _Frame10.BackgroundTransparency = 1
                            _Frame10.BorderSizePixel = 0
                            _Frame10.Position = UDim2.new(0, 0, NAN, 0)
                            _Frame10.Size = UDim2.new(0, 428, 0, 19)
                            _TextLabel4.Parent = _Frame10
                            _TextLabel4.BackgroundColor3 = zyColor
                            _TextLabel4.Size = UDim2.new(0, 428, 0, 22)
                            _TextLabel4.Font = Enum.Font.GothamSemibold
                            _TextLabel4.Text = p101
                            _TextLabel4.TextColor3 = ALcolor
                            _TextLabel4.BackgroundTransparency = ALTransparency
                            _TextLabel4.TextSize = 14
                            _UICorner9.CornerRadius = UDim.new(0, 18)
                            _UICorner9.Name = 'LabelC'
                            _UICorner9.Parent = _TextLabel4

                            return _TextLabel4
                        end,
                        Toggle = function(_, p105, p106, p107, p108)
                            local u109 = p108 or function() end
                            local v110 = p107 or false

                            assert(p105, 'No text provided')
                            assert(p106, 'No flag provided')

                            p27.flags[p106] = v110

                            local _Frame11 = Instance.new('Frame')
                            local _TextButton4 = Instance.new('TextButton')
                            local _UICorner10 = Instance.new('UICorner')
                            local _Frame12 = Instance.new('Frame')
                            local _Frame13 = Instance.new('Frame')
                            local _UICorner11 = Instance.new('UICorner')
                            local _UICorner12 = Instance.new('UICorner')

                            _Frame11.Name = 'ToggleModule'
                            _Frame11.Parent = _Frame8
                            _Frame11.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
                            _Frame11.BackgroundTransparency = 1
                            _Frame11.BorderSizePixel = 0
                            _Frame11.Position = UDim2.new(0, 0, 0, 0)
                            _Frame11.Size = UDim2.new(0, 428, 0, 38)
                            _TextButton4.Name = 'ToggleBtn'
                            _TextButton4.Parent = _Frame11
                            _TextButton4.BackgroundColor3 = zyColor
                            _TextButton4.BackgroundTransparency = ALTransparency
                            _TextButton4.BorderSizePixel = 0
                            _TextButton4.Size = UDim2.new(0, 428, 0, 38)
                            _TextButton4.AutoButtonColor = false
                            _TextButton4.Font = Enum.Font.GothamSemibold
                            _TextButton4.Text = '   ' .. p105
                            _TextButton4.TextColor3 = ALcolor
                            _TextButton4.TextSize = 16
                            _TextButton4.TextXAlignment = Enum.TextXAlignment.Left
                            _UICorner10.CornerRadius = UDim.new(0, 18)
                            _UICorner10.Name = 'ToggleBtnC'
                            _UICorner10.Parent = _TextButton4
                            _Frame12.Name = 'ToggleDisable'
                            _Frame12.Parent = _TextButton4
                            _Frame12.BackgroundColor3 = Background
                            _Frame12.BackgroundTransparency = 0.5
                            _Frame12.BorderSizePixel = 0
                            _Frame12.Position = UDim2.new(0.901869178, 0, 0.208881587, 0)
                            _Frame12.Size = UDim2.new(0, 36, 0, 22)
                            _Frame13.Name = 'ToggleSwitch'
                            _Frame13.Parent = _Frame12
                            _Frame13.BackgroundColor3 = beijingColor
                            _Frame13.Size = UDim2.new(0, 24, 0, 22)
                            _UICorner11.CornerRadius = UDim.new(0, 18)
                            _UICorner11.Name = 'ToggleSwitchC'
                            _UICorner11.Parent = _Frame13
                            _UICorner12.CornerRadius = UDim.new(0, 9)
                            _UICorner12.Name = 'ToggleDisableC'
                            _UICorner12.Parent = _Frame12

                            local u119 = {
                                SetState = function(_, p118)
                                    if p118 == nil then
                                        p118 = not p27.flags[p106]
                                    end
                                    if p27.flags[p106] ~= p118 then
                                        u4.TweenService:Create(_Frame13, TweenInfo.new(0.2), {
                                            Position = UDim2.new(0, p118 and _Frame13.Size.X.Offset / 2 or 0, 0, 0),
                                            BackgroundColor3 = p118 and Color3.fromRGB(135, 206, 235) or beijingColor,
                                        }):Play()

                                        p27.flags[p106] = p118

                                        u109(p118)
                                    end
                                end,
                                Module = _Frame11,
                            }

                            if v110 ~= false then
                                u119:SetState(p106, true)
                            end

                            _TextButton4.MouseButton1Click:Connect(function()
                                u119:SetState()
                            end)

                            return u119
                        end,
                        Keybind = function(_, p120, p121, p122)
                            local u123 = p122 or function() end

                            assert(p120, 'No text provided')
                            assert(p121, 'No default key provided')

                            if typeof(p121) == 'string' then
                                p121 = Enum.KeyCode[p121] or p121
                            end

                            local u124 = {
                                Return = true,
                                Space = true,
                                Tab = true,
                                Backquote = true,
                                CapsLock = true,
                                Escape = true,
                                Unknown = true,
                            }
                            local u125 = {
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
                            local u126 = not p121 or u125[p121.Name] or (p121.Name or 'None')
                            local _Frame14 = Instance.new('Frame')
                            local _TextButton5 = Instance.new('TextButton')
                            local _UICorner13 = Instance.new('UICorner')
                            local _TextButton6 = Instance.new('TextButton')
                            local _UICorner14 = Instance.new('UICorner')
                            local _UIListLayout4 = Instance.new('UIListLayout')
                            local _UIPadding = Instance.new('UIPadding')

                            _Frame14.Name = 'KeybindModule'
                            _Frame14.Parent = _Frame8
                            _Frame14.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
                            _Frame14.BackgroundTransparency = 1
                            _Frame14.BorderSizePixel = 0
                            _Frame14.Position = UDim2.new(0, 0, 0, 0)
                            _Frame14.Size = UDim2.new(0, 428, 0, 38)
                            _TextButton5.Name = 'KeybindBtn'
                            _TextButton5.Parent = _Frame14
                            _TextButton5.BackgroundColor3 = zyColor
                            _TextButton5.BorderSizePixel = 0
                            _TextButton5.Size = UDim2.new(0, 428, 0, 38)
                            _TextButton5.AutoButtonColor = false
                            _TextButton5.Font = Enum.Font.GothamSemibold
                            _TextButton5.Text = '   ' .. p120
                            _TextButton5.TextColor3 = ALcolor
                            _TextButton5.TextSize = 16
                            _TextButton5.TextXAlignment = Enum.TextXAlignment.Left
                            _UICorner13.CornerRadius = UDim.new(0, 6)
                            _UICorner13.Name = 'KeybindBtnC'
                            _UICorner13.Parent = _TextButton5
                            _TextButton6.Name = 'KeybindValue'
                            _TextButton6.Parent = _TextButton5
                            _TextButton6.BackgroundColor3 = Background
                            _TextButton6.BorderSizePixel = 0
                            _TextButton6.Position = UDim2.new(0.763033211, 0, 0.289473683, 0)
                            _TextButton6.Size = UDim2.new(0, 100, 0, 28)
                            _TextButton6.AutoButtonColor = false
                            _TextButton6.Font = Enum.Font.Gotham
                            _TextButton6.Text = u126
                            _TextButton6.TextColor3 = Color3.fromRGB(255, 0, 0)
                            _TextButton6.TextSize = 14
                            _UICorner14.CornerRadius = UDim.new(0, 6)
                            _UICorner14.Name = 'KeybindValueC'
                            _UICorner14.Parent = _TextButton6
                            _UIListLayout4.Name = 'KeybindL'
                            _UIListLayout4.Parent = _TextButton5
                            _UIListLayout4.HorizontalAlignment = Enum.HorizontalAlignment.Right
                            _UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
                            _UIListLayout4.VerticalAlignment = Enum.VerticalAlignment.Center
                            _UIPadding.Parent = _TextButton5
                            _UIPadding.PaddingRight = UDim.new(0, 6)

                            u4.UserInputService.InputBegan:Connect(function(p134, p135)
                                if p135 then
                                    return
                                elseif p134.UserInputType == Enum.UserInputType.Keyboard then
                                    if p134.KeyCode == p121 then
                                        u123(p121.Name)
                                    end
                                else
                                    return
                                end
                            end)
                            _TextButton6.MouseButton1Click:Connect(function()
                                _TextButton6.Text = '...'

                                wait()

                                local v136, _ = u4.UserInputService.InputEnded:Wait()
                                local v137 = tostring(v136.KeyCode.Name)

                                if v136.UserInputType == Enum.UserInputType.Keyboard then
                                    if u124[v137] then
                                        _TextButton6.Text = u126
                                    else
                                        wait()

                                        p121 = Enum.KeyCode[v137]
                                        _TextButton6.Text = u125[v137] or v137
                                    end
                                else
                                    _TextButton6.Text = u126

                                    return
                                end
                            end)

                            local v138 = _TextButton6

                            _TextButton6.GetPropertyChangedSignal(v138, 'TextBounds'):Connect(function()
                                _TextButton6.Size = UDim2.new(0, _TextButton6.TextBounds.X + 30, 0, 28)
                            end)

                            _TextButton6.Size = UDim2.new(0, _TextButton6.TextBounds.X + 30, 0, 28)
                        end,
                        Textbox = function(_, p139, p140, p141, p142)
                            local u143 = p142 or function() end

                            assert(p139, 'No text provided')
                            assert(p140, 'No flag provided')
                            assert(p141, 'No default text provided')

                            p27.flags[p140] = p141

                            local _Frame15 = Instance.new('Frame')
                            local _TextButton7 = Instance.new('TextButton')
                            local _UICorner15 = Instance.new('UICorner')
                            local _TextButton8 = Instance.new('TextButton')
                            local _UICorner16 = Instance.new('UICorner')
                            local _TextBox = Instance.new('TextBox')
                            local _UIListLayout5 = Instance.new('UIListLayout')
                            local _UIPadding2 = Instance.new('UIPadding')

                            _Frame15.Name = 'TextboxModule'
                            _Frame15.Parent = _Frame8
                            _Frame15.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
                            _Frame15.BackgroundTransparency = 1
                            _Frame15.BorderSizePixel = 0
                            _Frame15.Position = UDim2.new(0, 0, 0, 0)
                            _Frame15.Size = UDim2.new(0, 428, 0, 38)
                            _TextButton7.Name = 'TextboxBack'
                            _TextButton7.Parent = _Frame15
                            _TextButton7.BackgroundColor3 = zyColor
                            _TextButton7.BackgroundTransparency = ALTransparency
                            _TextButton7.BorderSizePixel = 0
                            _TextButton7.Size = UDim2.new(0, 428, 0, 38)
                            _TextButton7.AutoButtonColor = false
                            _TextButton7.Font = Enum.Font.GothamSemibold
                            _TextButton7.Text = '   ' .. p139
                            _TextButton7.TextColor3 = ALcolor
                            _TextButton7.TextSize = 16
                            _TextButton7.TextXAlignment = Enum.TextXAlignment.Left
                            _UICorner15.CornerRadius = UDim.new(0, 12)
                            _UICorner15.Name = 'TextboxBackC'
                            _UICorner15.Parent = _TextButton7
                            _TextButton8.Name = 'BoxBG'
                            _TextButton8.Parent = _TextButton7
                            _TextButton8.BackgroundColor3 = Background
                            _TextButton8.BorderSizePixel = 0
                            _TextButton8.Position = UDim2.new(0.763033211, 0, 0.289473683, 0)
                            _TextButton8.Size = UDim2.new(0, 100, 0, 28)
                            _TextButton8.AutoButtonColor = false
                            _TextButton8.Font = Enum.Font.Gotham
                            _TextButton8.Text = ''
                            _TextButton8.TextColor3 = Color3.fromRGB(255, 0, 0)
                            _TextButton8.TextSize = 14
                            _UICorner16.CornerRadius = UDim.new(0, 12)
                            _UICorner16.Name = 'BoxBGC'
                            _UICorner16.Parent = _TextButton8
                            _TextBox.Parent = _TextButton8
                            _TextBox.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                            _TextBox.BackgroundTransparency = 1
                            _TextBox.BorderSizePixel = 0
                            _TextBox.Size = UDim2.new(1, 0, 1, 0)
                            _TextBox.Font = Enum.Font.Gotham
                            _TextBox.Text = p141
                            _TextBox.TextColor3 = Color3.fromRGB(255, 0, 0)
                            _TextBox.TextSize = 14
                            _UIListLayout5.Name = 'TextboxBackL'
                            _UIListLayout5.Parent = _TextButton7
                            _UIListLayout5.HorizontalAlignment = Enum.HorizontalAlignment.Right
                            _UIListLayout5.SortOrder = Enum.SortOrder.LayoutOrder
                            _UIListLayout5.VerticalAlignment = Enum.VerticalAlignment.Center
                            _UIPadding2.Name = 'TextboxBackP'
                            _UIPadding2.Parent = _TextButton7
                            _UIPadding2.PaddingRight = UDim.new(0, 12)

                            _TextBox.FocusLost:Connect(function()
                                if _TextBox.Text == '' then
                                    _TextBox.Text = p141
                                end

                                p27.flags[p140] = _TextBox.Text

                                u143(_TextBox.Text)
                            end)

                            local v152 = _TextBox

                            _TextBox.GetPropertyChangedSignal(v152, 'TextBounds'):Connect(function()
                                _TextButton8.Size = UDim2.new(0, _TextBox.TextBounds.X + 30, 0, 28)
                            end)

                            _TextButton8.Size = UDim2.new(0, _TextBox.TextBounds.X + 30, 0, 28)
                        end,
                        Slider = function(_, p153, p154, p155, p156, p157, p158, p159)
                            local u160 = p159 or function() end
                            local u161 = p156 or 1
                            local u162 = p157 or 10
                            local u163 = p155 or u161
                            local u164 = p158 or false

                            p27.flags[p154] = u163

                            assert(p153, 'No text provided')
                            assert(p154, 'No flag provided')
                            assert(u163, 'No default value provided')

                            local _Frame16 = Instance.new('Frame')
                            local _TextButton9 = Instance.new('TextButton')
                            local _UICorner17 = Instance.new('UICorner')
                            local _Frame17 = Instance.new('Frame')
                            local _UICorner18 = Instance.new('UICorner')
                            local _Frame18 = Instance.new('Frame')
                            local _UICorner19 = Instance.new('UICorner')
                            local _TextButton10 = Instance.new('TextButton')
                            local _UICorner20 = Instance.new('UICorner')
                            local _TextBox2 = Instance.new('TextBox')
                            local _TextButton11 = Instance.new('TextButton')
                            local _TextButton12 = Instance.new('TextButton')

                            _Frame16.Name = 'SliderModule'
                            _Frame16.Parent = _Frame8
                            _Frame16.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
                            _Frame16.BackgroundTransparency = 1
                            _Frame16.BorderSizePixel = 0
                            _Frame16.Position = UDim2.new(0, 0, 0, 0)
                            _Frame16.Size = UDim2.new(0, 428, 0, 38)
                            _TextButton9.Name = 'SliderBack'
                            _TextButton9.Parent = _Frame16
                            _TextButton9.BackgroundColor3 = zyColor
                            _TextButton9.BackgroundTransparency = ALTransparency
                            _TextButton9.BorderSizePixel = 0
                            _TextButton9.Size = UDim2.new(0, 428, 0, 38)
                            _TextButton9.AutoButtonColor = false
                            _TextButton9.Font = Enum.Font.GothamSemibold
                            _TextButton9.Text = '   ' .. p153
                            _TextButton9.TextColor3 = ALcolor
                            _TextButton9.TextSize = 16
                            _TextButton9.TextXAlignment = Enum.TextXAlignment.Left
                            _UICorner17.CornerRadius = UDim.new(0, 12)
                            _UICorner17.Name = 'SliderBackC'
                            _UICorner17.Parent = _TextButton9
                            _Frame17.Name = 'SliderBar'
                            _Frame17.Parent = _TextButton9
                            _Frame17.AnchorPoint = Vector2.new(0, 0.5)
                            _Frame17.BackgroundColor3 = Background
                            _Frame17.BackgroundTransparency = ALTransparency
                            _Frame17.BorderSizePixel = 0
                            _Frame17.Position = UDim2.new(0.369000018, 40, 0.5, 0)
                            _Frame17.Size = UDim2.new(0, 140, 0, 12)
                            _UICorner18.CornerRadius = UDim.new(0, 12)
                            _UICorner18.Name = 'SliderBarC'
                            _UICorner18.Parent = _Frame17
                            _Frame18.Name = 'SliderPart'
                            _Frame18.Parent = _Frame17
                            _Frame18.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
                            _Frame18.BorderSizePixel = 0
                            _Frame18.Size = UDim2.new(0, 54, 0, 13)
                            _UICorner19.CornerRadius = UDim.new(0, 4)
                            _UICorner19.Name = 'SliderPartC'
                            _UICorner19.Parent = _Frame18
                            _TextButton10.Name = 'SliderValBG'
                            _TextButton10.Parent = _TextButton9
                            _TextButton10.BackgroundColor3 = Background
                            _TextButton10.BackgroundTransparency = ALTransparency
                            _TextButton10.BorderSizePixel = 0
                            _TextButton10.Position = UDim2.new(0.883177578, 0, 0.131578952, 0)
                            _TextButton10.Size = UDim2.new(0, 44, 0, 28)
                            _TextButton10.AutoButtonColor = false
                            _TextButton10.Font = Enum.Font.Gotham
                            _TextButton10.Text = ''
                            _TextButton10.TextColor3 = Color3.fromRGB(255, 0, 0)
                            _TextButton10.TextSize = 14
                            _UICorner20.CornerRadius = UDim.new(0, 6)
                            _UICorner20.Name = 'SliderValBGC'
                            _UICorner20.Parent = _TextButton10
                            _TextBox2.Name = 'SliderValue'
                            _TextBox2.Parent = _TextButton10
                            _TextBox2.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
                            _TextBox2.BackgroundTransparency = 1
                            _TextBox2.BorderSizePixel = 0
                            _TextBox2.Size = UDim2.new(1, 0, 1, 0)
                            _TextBox2.Font = Enum.Font.Gotham
                            _TextBox2.Text = '1000'
                            _TextBox2.TextColor3 = Color3.fromRGB(255, 0, 0)
                            _TextBox2.TextSize = 14
                            _TextButton11.Name = 'MinSlider'
                            _TextButton11.Parent = _Frame16
                            _TextButton11.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
                            _TextButton11.BackgroundTransparency = 1
                            _TextButton11.BorderSizePixel = 0
                            _TextButton11.Position = UDim2.new(0.296728969, 40, 0.236842096, 0)
                            _TextButton11.Size = UDim2.new(0, 20, 0, 20)
                            _TextButton11.Font = Enum.Font.Gotham
                            _TextButton11.Text = '-'
                            _TextButton11.TextColor3 = ALcolor
                            _TextButton11.TextSize = 24
                            _TextButton11.TextWrapped = true
                            _TextButton12.Name = 'AddSlider'
                            _TextButton12.Parent = _Frame16
                            _TextButton12.AnchorPoint = Vector2.new(0, 0.5)
                            _TextButton12.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
                            _TextButton12.BackgroundTransparency = 1
                            _TextButton12.BorderSizePixel = 0
                            _TextButton12.Position = UDim2.new(0.810906529, 0, 0.5, 0)
                            _TextButton12.Size = UDim2.new(0, 20, 0, 20)
                            _TextButton12.Font = Enum.Font.Gotham
                            _TextButton12.Text = '+'
                            _TextButton12.TextColor3 = ALcolor
                            _TextButton12.TextSize = 24
                            _TextButton12.TextWrapped = true

                            local u181 = {
                                SetValue = function(_, p177)
                                    local v178 = (u5.X - _Frame17.AbsolutePosition.X) / _Frame17.AbsoluteSize.X

                                    if p177 then
                                        v178 = (p177 - u161) / (u162 - u161)
                                    end

                                    local v179 = math.clamp(v178, 0, 1)
                                    local v180

                                    if u164 then
                                        v180 = p177 or tonumber(string.format('%.1f', tostring(u161 + (u162 - u161) * v179)))
                                    else
                                        v180 = p177 or math.floor(u161 + (u162 - u161) * v179)
                                    end

                                    p27.flags[p154] = tonumber(v180)
                                    _TextBox2.Text = tostring(v180)
                                    _Frame18.Size = UDim2.new(v179, 0, 1, 0)

                                    u160(tonumber(v180))
                                end,
                            }

                            _TextButton11.MouseButton1Click:Connect(function()
                                local v182 = p27.flags[p154]

                                u181:SetValue((math.clamp(v182 - 1, u161, u162)))
                            end)
                            _TextButton12.MouseButton1Click:Connect(function()
                                local v183 = p27.flags[p154]

                                u181:SetValue((math.clamp(v183 + 1, u161, u162)))
                            end)

                            local v184 = u181

                            u181.SetValue(v184, u163)

                            local u185 = false
                            local u186 = false
                            local u187 = {
                                [''] = true,
                                ['-'] = true,
                            }

                            _Frame17.InputBegan:Connect(function(p188)
                                if p188.UserInputType == Enum.UserInputType.MouseButton1 then
                                    u181:SetValue()

                                    u185 = true
                                end
                            end)
                            u4.UserInputService.InputEnded:Connect(function(p189)
                                if u185 and p189.UserInputType == Enum.UserInputType.MouseButton1 then
                                    u185 = false
                                end
                            end)
                            u4.UserInputService.InputChanged:Connect(function(p190)
                                if u185 and p190.UserInputType == Enum.UserInputType.MouseMovement then
                                    u181:SetValue()
                                end
                            end)
                            _Frame17.InputBegan:Connect(function(p191)
                                if p191.UserInputType == Enum.UserInputType.Touch then
                                    u181:SetValue()

                                    u185 = true
                                end
                            end)
                            u4.UserInputService.InputEnded:Connect(function(p192)
                                if u185 and p192.UserInputType == Enum.UserInputType.Touch then
                                    u185 = false
                                end
                            end)
                            u4.UserInputService.InputChanged:Connect(function(p193)
                                if u185 and p193.UserInputType == Enum.UserInputType.Touch then
                                    u181:SetValue()
                                end
                            end)
                            _TextBox2.Focused:Connect(function()
                                u186 = true
                            end)
                            _TextBox2.FocusLost:Connect(function()
                                u186 = false

                                if _TextBox2.Text == '' then
                                    u181:SetValue(u163)
                                end
                            end)

                            local v194 = _TextBox2

                            _TextBox2.GetPropertyChangedSignal(v194, 'Text'):Connect(function()
                                if u186 then
                                    _TextBox2.Text = _TextBox2.Text:gsub('%D+', '')

                                    local _Text = _TextBox2.Text

                                    if tonumber(_Text) then
                                        if not u187[_Text] then
                                            if u162 < tonumber(_Text) then
                                                _Text = u162
                                                _TextBox2.Text = tostring(u162)
                                            end

                                            u181:SetValue(tonumber(_Text))
                                        end
                                    else
                                        _TextBox2.Text = _TextBox2.Text:gsub('%D+', '')
                                    end
                                end
                            end)

                            return u181
                        end,
                        Dropdown = function(_, p196, p197, p198, p199)
                            local u200 = p199 or function() end

                            assert(p196, 'No text provided')
                            assert(p197, 'No flag provided')

                            p27.flags[p197] = nil

                            local _Frame19 = Instance.new('Frame')
                            local _TextButton13 = Instance.new('TextButton')
                            local _UICorner21 = Instance.new('UICorner')
                            local _TextButton14 = Instance.new('TextButton')
                            local _TextBox3 = Instance.new('TextBox')
                            local _UIListLayout6 = Instance.new('UIListLayout')

                            Instance.new('TextButton')
                            Instance.new('UICorner')

                            _Frame19.Name = 'DropdownModule'
                            _Frame19.Parent = _Frame8
                            _Frame19.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
                            _Frame19.BackgroundTransparency = 1
                            _Frame19.BorderSizePixel = 0
                            _Frame19.ClipsDescendants = true
                            _Frame19.Position = UDim2.new(0, 0, 0, 0)
                            _Frame19.Size = UDim2.new(0, 428, 0, 38)
                            _TextButton13.Name = 'DropdownTop'
                            _TextButton13.Parent = _Frame19
                            _TextButton13.BackgroundColor3 = zyColor
                            _TextButton13.BackgroundTransparency = ALTransparency
                            _TextButton13.BorderSizePixel = 0
                            _TextButton13.Size = UDim2.new(0, 428, 0, 38)
                            _TextButton13.AutoButtonColor = false
                            _TextButton13.Font = Enum.Font.GothamSemibold
                            _TextButton13.Text = ''
                            _TextButton13.TextColor3 = ALcolor
                            _TextButton13.TextSize = 16
                            _TextButton13.TextXAlignment = Enum.TextXAlignment.Left
                            _UICorner21.CornerRadius = UDim.new(0, 12)
                            _UICorner21.Name = 'DropdownTopC'
                            _UICorner21.Parent = _TextButton13
                            _TextButton14.Name = 'DropdownOpen'
                            _TextButton14.Parent = _TextButton13
                            _TextButton14.AnchorPoint = Vector2.new(0, 0.5)
                            _TextButton14.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
                            _TextButton14.BackgroundTransparency = 1
                            _TextButton14.BorderSizePixel = 0
                            _TextButton14.Position = UDim2.new(0.918383181, 0, 0.5, 0)
                            _TextButton14.Size = UDim2.new(0, 20, 0, 20)
                            _TextButton14.Font = Enum.Font.Gotham
                            _TextButton14.Text = '+'
                            _TextButton14.TextColor3 = ALcolor
                            _TextButton14.TextSize = 24
                            _TextButton14.TextWrapped = true
                            _TextBox3.Name = 'DropdownText'
                            _TextBox3.Parent = _TextButton13
                            _TextBox3.BackgroundColor3 = Color3.fromRGB(135, 206, 235)
                            _TextBox3.BackgroundTransparency = 1
                            _TextBox3.BorderSizePixel = 0
                            _TextBox3.Position = UDim2.new(0.0373831764, 0, 0, 0)
                            _TextBox3.Size = UDim2.new(0, 184, 0, 38)
                            _TextBox3.Font = Enum.Font.GothamSemibold
                            _TextBox3.PlaceholderColor3 = Color3.fromRGB(135, 206, 235)
                            _TextBox3.PlaceholderText = p196
                            _TextBox3.Text = ''
                            _TextBox3.TextColor3 = Color3.fromRGB(255, 0, 0)
                            _TextBox3.TextSize = 16
                            _TextBox3.TextXAlignment = Enum.TextXAlignment.Left
                            _UIListLayout6.Name = 'DropdownModuleL'
                            _UIListLayout6.Parent = _Frame19
                            _UIListLayout6.SortOrder = Enum.SortOrder.LayoutOrder
                            _UIListLayout6.Padding = UDim.new(0, 8)

                            local function u210()
                                local v207 = _Frame19:GetChildren()

                                for v208 = 1, #v207 do
                                    local v209 = v207[v208]

                                    if v209:IsA('TextButton') then
                                        if v209.Name:match('Option_') then
                                            v209.Visible = true
                                        end
                                    end
                                end
                            end
                            local function u215(p211)
                                local v212 = _Frame19:GetChildren()

                                for v213 = 1, #v212 do
                                    local v214 = v212[v213]

                                    if p211 == '' then
                                        u210()
                                    elseif v214:IsA('TextButton') then
                                        if v214.Name:match('Option_') then
                                            if v214.Text:lower():match(p211:lower()) then
                                                v214.Visible = true
                                            else
                                                v214.Visible = false
                                            end
                                        end
                                    end
                                end
                            end

                            local u216 = false

                            local function u217()
                                u216 = not u216

                                if u216 then
                                    u210()
                                end

                                _TextButton14.Text = u216 and '-' or '+'
                                _Frame19.Size = UDim2.new(0, 428, 0, u216 and _UIListLayout6.AbsoluteContentSize.Y + 4 or 38)
                            end

                            _TextButton14.MouseButton1Click:Connect(u217)
                            _TextBox3.Focused:Connect(function()
                                if not u216 then
                                    u217()
                                end
                            end)

                            local v218 = _TextBox3

                            _TextBox3.GetPropertyChangedSignal(v218, 'Text'):Connect(function()
                                if u216 then
                                    u215(_TextBox3.Text)
                                end
                            end)

                            local v219 = _UIListLayout6

                            _UIListLayout6.GetPropertyChangedSignal(v219, 'AbsoluteContentSize'):Connect(function()
                                if u216 then
                                    _Frame19.Size = UDim2.new(0, 428, 0, _UIListLayout6.AbsoluteContentSize.Y + 4)
                                end
                            end)

                            local u233 = {
                                AddOption = function(_, p220)
                                    local _TextButton15 = Instance.new('TextButton')
                                    local _UICorner22 = Instance.new('UICorner')

                                    _TextButton15.Name = 'Option_' .. p220
                                    _TextButton15.Parent = _Frame19
                                    _TextButton15.BackgroundColor3 = zyColor
                                    _TextButton15.BorderSizePixel = 0
                                    _TextButton15.Position = UDim2.new(0, 0, 0.328125, 0)
                                    _TextButton15.Size = UDim2.new(0, 428, 0, 26)
                                    _TextButton15.AutoButtonColor = false
                                    _TextButton15.Font = Enum.Font.Gotham
                                    _TextButton15.Text = p220
                                    _TextButton15.TextColor3 = ALcolor
                                    _TextButton15.TextSize = 14
                                    _UICorner22.CornerRadius = UDim.new(0, 6)
                                    _UICorner22.Name = 'OptionC'
                                    _UICorner22.Parent = _TextButton15

                                    _TextButton15.MouseButton1Click:Connect(function()
                                        u217()
                                        u200(_TextButton15.Text)

                                        _TextBox3.Text = _TextButton15.Text
                                        p27.flags[p197] = _TextButton15.Text
                                    end)
                                end,
                                RemoveOption = function(_, p223)
                                    local v224 = _Frame19:FindFirstChild('Option_' .. p223)

                                    if v224 then
                                        v224:Destroy()
                                    end
                                end,
                                SetOptions = function(_, p225)
                                    local v226 = next
                                    local v227, v228 = _Frame19:GetChildren()

                                    while true do
                                        local v229

                                        v228, v229 = v226(v227, v228)

                                        if v228 == nil then
                                            break
                                        end
                                        if v229.Name:match('Option_') then
                                            v229:Destroy()
                                        end
                                    end

                                    local v230 = next
                                    local v231 = nil

                                    while true do
                                        local v232

                                        v231, v232 = v230(p225, v231)

                                        if v231 == nil then
                                            break
                                        end

                                        u233:AddOption(v232)
                                    end
                                end,
                            }
                            local v234 = u233

                            u233.SetOptions(v234, p198 or {})

                            return u233
                        end,
                    }
                end,
            }
        end,
    }
end

return u1
