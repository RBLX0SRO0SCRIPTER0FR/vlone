
local _Players = game:GetService('Players')
local _TweenService = game:GetService('TweenService')
local _PlayerGui = _Players.LocalPlayer:WaitForChild('PlayerGui')
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'BeeconHubGUI'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.Parent = _PlayerGui

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 320, 0, 50)
_Frame.Position = UDim2.new(0.5, -160, 0.3, -35)
_Frame.BackgroundColor3 = Color3.fromRGB(193, 90, 68)
_Frame.BorderSizePixel = 0
_Frame.ClipsDescendants = true
_Frame.Active = true
_Frame.Draggable = true
_Frame.Parent = _ScreenGui
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 10)

local _UIStroke = Instance.new('UIStroke', _Frame)

_UIStroke.Thickness = 1.5
_UIStroke.Color = Color3.fromRGB(160, 60, 40)

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, -70, 0, 40)
_TextLabel.Position = UDim2.new(0, 10, 0, 5)
_TextLabel.Text = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Beecon Hub - Game Support'
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextColor3 = Color3.new(1, 1, 1)
_TextLabel.TextSize = 18
_TextLabel.BackgroundTransparency = 1
_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel.Parent = _Frame

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 24, 0, 24)
_TextButton.Position = UDim2.new(1, -58, 0, 10)
_TextButton.Text = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}'
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextColor3 = Color3.new(1, 1, 1)
_TextButton.TextSize = 14
_TextButton.BackgroundColor3 = Color3.fromRGB(120, 80, 80)
_TextButton.Parent = _Frame
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 6)

local _UIStroke2 = Instance.new('UIStroke', _TextButton)

_UIStroke2.Thickness = 1.2
_UIStroke2.Color = Color3.fromRGB(255, 255, 255)

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0, 24, 0, 24)
_TextButton2.Position = UDim2.new(1, -30, 0, 10)
_TextButton2.Text = '\u{fffd}\u{fffd}'
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.TextColor3 = Color3.new(1, 1, 1)
_TextButton2.TextSize = 14
_TextButton2.BackgroundColor3 = Color3.fromRGB(170, 50, 50)
_TextButton2.Parent = _Frame
Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 6)

local _UIStroke3 = Instance.new('UIStroke', _TextButton2)

_UIStroke3.Thickness = 1.5
_UIStroke3.Color = Color3.fromRGB(255, 255, 255)

local _ScrollingFrame = Instance.new('ScrollingFrame')

_ScrollingFrame.Size = UDim2.new(1, 0, 1, -80)
_ScrollingFrame.Position = UDim2.new(0, 0, 0, 80)
_ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
_ScrollingFrame.BackgroundTransparency = 0
_ScrollingFrame.BackgroundColor3 = Color3.fromRGB(224, 158, 102)
_ScrollingFrame.ScrollBarThickness = 6
_ScrollingFrame.Visible = false
_ScrollingFrame.Parent = _Frame
Instance.new('UICorner', _ScrollingFrame).CornerRadius = UDim.new(0, 12)

local _UIStroke4 = Instance.new('UIStroke', _ScrollingFrame)

_UIStroke4.Thickness = 1.2
_UIStroke4.Color = Color3.fromRGB(200, 120, 70)

local _UIListLayout = Instance.new('UIListLayout', _ScrollingFrame)

_UIListLayout.Padding = UDim.new(0, 4)
_UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder

local _TextBox = Instance.new('TextBox')

_TextBox.Size = UDim2.new(1, -10, 0, 30)
_TextBox.Position = UDim2.new(0, 5, 0, 45)
_TextBox.PlaceholderText = 'Search Games...'
_TextBox.Font = Enum.Font.Gotham
_TextBox.TextColor3 = Color3.new(1, 1, 1)
_TextBox.TextSize = 14
_TextBox.BackgroundColor3 = Color3.fromRGB(255, 184, 138)
_TextBox.ClearTextOnFocus = true
_TextBox.Text = ''
_TextBox.Visible = false
_TextBox.Parent = _Frame
Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 6)

local u16 = {}

local function u31(p17)
    local v18, v19, v20 = ipairs(u16)

    while true do
        local v21

        v20, v21 = v18(v19, v20)

        if v20 == nil then
            break
        end

        v21:Destroy()
    end

    table.clear(u16)

    local v22, v23, v24 = ipairs(_G.games)
    local v25 = false

    while true do
        local v26

        v24, v26 = v22(v23, v24)

        if v24 == nil then
            break
        end
        if p17 == nil or string.find(v26:lower(), p17:lower()) then
            local _TextLabel2 = Instance.new('TextLabel')

            _TextLabel2.Size = UDim2.new(1, -10, 0, 26)
            _TextLabel2.Text = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} ' .. v26
            _TextLabel2.Font = Enum.Font.Gotham
            _TextLabel2.TextColor3 = Color3.new(0, 0, 0)
            _TextLabel2.TextSize = 14
            _TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 207, 153)
            _TextLabel2.BackgroundTransparency = 0.05
            _TextLabel2.Parent = _ScrollingFrame
            Instance.new('UICorner', _TextLabel2).CornerRadius = UDim.new(0, 6)

            local _UIStroke5 = Instance.new('UIStroke', _TextLabel2)

            _UIStroke5.Color = Color3.fromRGB(230, 170, 120)
            _UIStroke5.Thickness = 1

            table.insert(u16, _TextLabel2)

            v25 = true
        end
    end

    if not v25 then
        local _TextLabel3 = Instance.new('TextLabel')

        _TextLabel3.Size = UDim2.new(1, -10, 0, 26)
        _TextLabel3.Text = '\u{fffd}\u{fffd} Game not supported'
        _TextLabel3.Font = Enum.Font.Gotham
        _TextLabel3.TextColor3 = Color3.new(1, 1, 1)
        _TextLabel3.TextSize = 14
        _TextLabel3.BackgroundColor3 = Color3.fromRGB(200, 100, 80)
        _TextLabel3.BackgroundTransparency = 0.1
        _TextLabel3.Parent = _ScrollingFrame
        Instance.new('UICorner', _TextLabel3).CornerRadius = UDim.new(0, 6)

        local _UIStroke6 = Instance.new('UIStroke', _TextLabel3)

        _UIStroke6.Color = Color3.fromRGB(255, 255, 255)
        _UIStroke6.Thickness = 1

        table.insert(u16, _TextLabel3)
    end

    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout.AbsoluteContentSize.Y + 10)
end

local v32 = _TextBox

_TextBox.GetPropertyChangedSignal(v32, 'Text'):Connect(function()
    u31(_TextBox.Text)
end)
_TextButton2.MouseButton1Click:Connect(function()
    _ScreenGui:Destroy()
end)

local u33 = false

local function u34()
    _TweenService:Create(_Frame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 320, 0, 400),
    }):Play()
    task.delay(0.3, function()
        _ScrollingFrame.Visible = true
        _TextBox.Visible = true

        u31('')
        _TextBox:CaptureFocus()
    end)
end
local function u35()
    _TweenService:Create(_Frame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 320, 0, 50),
    }):Play()
    task.delay(0.25, function()
        _ScrollingFrame.Visible = false
        _TextBox.Visible = false

        _TextBox:ReleaseFocus()
    end)
end

_TextButton.MouseButton1Click:Connect(function()
    u33 = not u33

    if u33 then
        u34()
    else
        u35()
    end
end)
u31(nil)
