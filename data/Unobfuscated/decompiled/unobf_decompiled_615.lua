
local u1 = {}

u1.__index = u1

local _Players = game:GetService('Players')

game:GetService('RunService')
game:GetService('TweenService')

local _LocalPlayer = _Players.LocalPlayer

function u1.CreateWindow(_, p4)
    local v5 = p4 or {}
    local v6 = v5.Title or 'Crusty Hub'
    local v7 = v5.Subtitle or 'by platin'
    local v8 = v5.Size or UDim2.new(0, 250, 0, 200)
    local _ViewportSize = workspace.CurrentCamera.ViewportSize
    local v10 = _ViewportSize.X * 0.9
    local v11 = _ViewportSize.Y * 0.85
    local v12 = math.min(v8.X.Offset, v10)
    local v13 = math.min(v8.Y.Offset, v11)
    local v14 = UDim2.new(0, v12, 0, v13)
    local u15 = setmetatable({}, u1)

    u15.ScreenGui = Instance.new('ScreenGui')
    u15.ScreenGui.Name = 'CrustyHub_' .. tostring(math.random(1000, 9999))
    u15.ScreenGui.ResetOnSpawn = false
    u15.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    local v16 = _LocalPlayer

    u15.ScreenGui.Parent = v16:WaitForChild('PlayerGui')
    u15.MainFrame = Instance.new('Frame')
    u15.MainFrame.Name = 'MainFrame'
    u15.MainFrame.Size = v14
    u15.MainFrame.Position = UDim2.new(0.5, -v14.X.Offset / 2, 0.1, 0)
    u15.MainFrame.BackgroundColor3 = Color3.fromRGB(20, 0, 40)
    u15.MainFrame.BackgroundTransparency = 0.5
    u15.MainFrame.BorderSizePixel = 0
    u15.MainFrame.Active = true
    u15.MainFrame.Draggable = true
    u15.MainFrame.Parent = u15.ScreenGui

    local _UICorner = Instance.new('UICorner')

    _UICorner.CornerRadius = UDim.new(0, 15)
    _UICorner.Parent = u15.MainFrame
    u15.Stroke = Instance.new('UIStroke')
    u15.Stroke.Color = Color3.fromRGB(255, 0, 255)
    u15.Stroke.Thickness = 2
    u15.Stroke.Transparency = 0.3
    u15.Stroke.Parent = u15.MainFrame

    local _Frame = Instance.new('Frame')

    _Frame.Name = 'TitleBar'
    _Frame.Size = UDim2.new(1, 0, 0, 55)
    _Frame.BackgroundColor3 = Color3.fromRGB(255, 0, 255)
    _Frame.BackgroundTransparency = 0.3
    _Frame.BorderSizePixel = 0
    _Frame.Parent = u15.MainFrame

    local _UICorner2 = Instance.new('UICorner')

    _UICorner2.CornerRadius = UDim.new(0, 15)
    _UICorner2.Parent = _Frame

    local _UIStroke = Instance.new('UIStroke')

    _UIStroke.Color = Color3.fromRGB(0, 255, 255)
    _UIStroke.Thickness = 1.5
    _UIStroke.Transparency = 0.5
    _UIStroke.Parent = _Frame

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Size = UDim2.new(1, -60, 0, 28)
    _TextLabel.Position = UDim2.new(0, 12, 0, 5)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Text = v6
    _TextLabel.Font = Enum.Font.Arcade
    _TextLabel.TextSize = 20
    _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel.TextStrokeTransparency = 0
    _TextLabel.TextStrokeColor3 = Color3.fromRGB(255, 0, 255)
    _TextLabel.Parent = _Frame

    local _TextLabel2 = Instance.new('TextLabel')

    _TextLabel2.Size = UDim2.new(1, -60, 0, 18)
    _TextLabel2.Position = UDim2.new(0, 12, 0, 33)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Text = v7
    _TextLabel2.Font = Enum.Font.Arcade
    _TextLabel2.TextSize = 11
    _TextLabel2.TextColor3 = Color3.fromRGB(0, 255, 255)
    _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel2.TextStrokeTransparency = 0.5
    _TextLabel2.Parent = _Frame

    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(0, 40, 0, 40)
    _TextButton.Position = UDim2.new(1, -47, 0, 7)
    _TextButton.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
    _TextButton.BackgroundTransparency = 0.3
    _TextButton.Text = 'X'
    _TextButton.Font = Enum.Font.Arcade
    _TextButton.TextSize = 18
    _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton.TextStrokeTransparency = 0
    _TextButton.BorderSizePixel = 0
    _TextButton.Parent = _Frame

    local _UICorner3 = Instance.new('UICorner')

    _UICorner3.CornerRadius = UDim.new(0, 10)
    _UICorner3.Parent = _TextButton
    u15.ScrollingFrame = Instance.new('ScrollingFrame')
    u15.ScrollingFrame.Size = UDim2.new(1, -24, 1, -70)
    u15.ScrollingFrame.Position = UDim2.new(0, 12, 0, 60)
    u15.ScrollingFrame.BackgroundTransparency = 1
    u15.ScrollingFrame.BorderSizePixel = 0
    u15.ScrollingFrame.ScrollBarThickness = 6
    u15.ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(255, 0, 255)
    u15.ScrollingFrame.ScrollBarImageTransparency = 0.3
    u15.ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    u15.ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    u15.ScrollingFrame.Parent = u15.MainFrame
    u15.ContentFrame = Instance.new('Frame')
    u15.ContentFrame.Size = UDim2.new(1, -12, 0, 0)
    u15.ContentFrame.Position = UDim2.new(0, 0, 0, 0)
    u15.ContentFrame.BackgroundTransparency = 1
    u15.ContentFrame.AutomaticSize = Enum.AutomaticSize.Y
    u15.ContentFrame.Parent = u15.ScrollingFrame

    local _UIListLayout = Instance.new('UIListLayout')

    _UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    _UIListLayout.Padding = UDim.new(0, 10)
    _UIListLayout.Parent = u15.ContentFrame

    _TextButton.MouseEnter:Connect(function()
        _TextButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    end)
    _TextButton.MouseLeave:Connect(function()
        _TextButton.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
    end)
    _TextButton.MouseButton1Click:Connect(function()
        u15:Destroy()
    end)
    spawn(function()
        while u15.Stroke and u15.Stroke.Parent do
            u15.Stroke.Transparency = 0.3 + math.sin(tick() * 3) * 0.2

            wait(0.05)
        end
    end)

    u15.ButtonCount = 0

    return u15
end
function u1.CreateButton(p26, p27)
    local v28 = p27 or {}
    local v29 = v28.Text or 'Button'
    local v30 = v28.Color or Color3.fromRGB(0, 255, 100)
    local v31 = v28.StrokeColor or v30
    local v32 = v28.TextStrokeColor or Color3.fromRGB(0, 100, 0)
    local u33 = v28.Callback or function() end
    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Size = UDim2.new(1, 0, 0, 50)
    _TextButton2.BackgroundColor3 = v30
    _TextButton2.BackgroundTransparency = 0.2
    _TextButton2.Text = v29
    _TextButton2.Font = Enum.Font.Arcade
    _TextButton2.TextSize = 18
    _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton2.TextStrokeTransparency = 0
    _TextButton2.TextStrokeColor3 = v32
    _TextButton2.BorderSizePixel = 0
    _TextButton2.LayoutOrder = p26.ButtonCount
    _TextButton2.Parent = p26.ContentFrame
    p26.ButtonCount = p26.ButtonCount + 1

    local _UICorner4 = Instance.new('UICorner')

    _UICorner4.CornerRadius = UDim.new(0, 12)
    _UICorner4.Parent = _TextButton2

    local _UIStroke2 = Instance.new('UIStroke')

    _UIStroke2.Color = v31
    _UIStroke2.Thickness = 2
    _UIStroke2.Transparency = 0.3
    _UIStroke2.Parent = _TextButton2

    local u37 = v30

    _TextButton2.MouseEnter:Connect(function()
        _TextButton2.BackgroundColor3 = Color3.fromRGB(math.min(u37.R * 255 + 50, 255), math.min(u37.G * 255 + 50, 255), math.min(u37.B * 255 + 50, 255))
    end)
    _TextButton2.MouseLeave:Connect(function()
        _TextButton2.BackgroundColor3 = u37
    end)
    _TextButton2.MouseButton1Click:Connect(function()
        u33()
    end)

    return _TextButton2
end
function u1.CreateToggle(p38, p39)
    local v40 = p39 or {}
    local u41 = v40.Text or 'Toggle'
    local u42 = v40.Color or Color3.fromRGB(0, 255, 100)
    local u43 = v40.ColorActive or Color3.fromRGB(255, 0, 50)
    local u44 = v40.StrokeColor or u42
    local u45 = v40.StrokeColorActive or u43
    local u46 = v40.TextStrokeColor or Color3.fromRGB(0, 100, 0)
    local u47 = v40.TextStrokeColorActive or Color3.fromRGB(100, 0, 0)
    local u48 = v40.Callback or function(_) end
    local u49 = false
    local _TextButton3 = Instance.new('TextButton')

    _TextButton3.Size = UDim2.new(1, 0, 0, 50)
    _TextButton3.BackgroundColor3 = u42
    _TextButton3.BackgroundTransparency = 0.2
    _TextButton3.Text = u41
    _TextButton3.Font = Enum.Font.Arcade
    _TextButton3.TextSize = 18
    _TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton3.TextStrokeTransparency = 0
    _TextButton3.TextStrokeColor3 = u46
    _TextButton3.BorderSizePixel = 0
    _TextButton3.LayoutOrder = p38.ButtonCount
    _TextButton3.Parent = p38.ContentFrame
    p38.ButtonCount = p38.ButtonCount + 1

    local _UICorner5 = Instance.new('UICorner')

    _UICorner5.CornerRadius = UDim.new(0, 12)
    _UICorner5.Parent = _TextButton3

    local _UIStroke3 = Instance.new('UIStroke')

    _UIStroke3.Color = u44
    _UIStroke3.Thickness = 2
    _UIStroke3.Transparency = 0.3
    _UIStroke3.Parent = _TextButton3

    local function v53()
        u49 = not u49

        if u49 then
            _TextButton3.BackgroundColor3 = u43
            _TextButton3.Text = 'STOP'
            _UIStroke3.Color = u45
            _TextButton3.TextStrokeColor3 = u47
        else
            _TextButton3.BackgroundColor3 = u42
            _TextButton3.Text = u41
            _UIStroke3.Color = u44
            _TextButton3.TextStrokeColor3 = u46
        end

        u48(u49)
    end

    _TextButton3.MouseEnter:Connect(function()
        if u49 then
            _TextButton3.BackgroundColor3 = Color3.fromRGB(255, 50, 100)
        else
            local v54 = u42

            _TextButton3.BackgroundColor3 = Color3.fromRGB(math.min(v54.R * 255 + 50, 255), math.min(v54.G * 255 + 50, 255), math.min(v54.B * 255 + 50, 255))
        end
    end)
    _TextButton3.MouseLeave:Connect(function()
        if u49 then
            _TextButton3.BackgroundColor3 = u43
        else
            _TextButton3.BackgroundColor3 = u42
        end
    end)
    _TextButton3.MouseButton1Click:Connect(v53)

    return _TextButton3
end
function u1.CreateLabel(p55, p56)
    local v57 = p56 or {}
    local v58 = v57.Text or 'Label'
    local v59 = v57.TextSize or 16
    local v60 = v57.TextColor or Color3.fromRGB(255, 255, 255)
    local _TextLabel3 = Instance.new('TextLabel')

    _TextLabel3.Size = UDim2.new(1, 0, 0, 30)
    _TextLabel3.BackgroundTransparency = 1
    _TextLabel3.Text = v58
    _TextLabel3.Font = Enum.Font.Arcade
    _TextLabel3.TextSize = v59
    _TextLabel3.TextColor3 = v60
    _TextLabel3.TextXAlignment = Enum.TextXAlignment.Center
    _TextLabel3.TextStrokeTransparency = 0.5
    _TextLabel3.LayoutOrder = p55.ButtonCount
    _TextLabel3.Parent = p55.ContentFrame
    p55.ButtonCount = p55.ButtonCount + 1

    return _TextLabel3
end
function u1.Destroy(p62)
    if p62.ScreenGui then
        p62.ScreenGui:Destroy()
    end
end

return u1
