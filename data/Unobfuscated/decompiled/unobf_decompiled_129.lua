
local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _Frame2 = Instance.new('Frame')
local _Frame3 = Instance.new('Frame')
local _TextButton = Instance.new('TextButton')
local _TextButton2 = Instance.new('TextButton')
local _TextLabel = Instance.new('TextLabel')
local _ScrollingFrame = Instance.new('ScrollingFrame')

Instance.new('UIListLayout')

local _TextBox = Instance.new('TextBox')
local _TextButton3 = Instance.new('TextButton')
local _TextLabel2 = Instance.new('TextLabel')
local _TextButton4 = Instance.new('TextButton')
local _ScrollingFrame2 = Instance.new('ScrollingFrame')
local _ScrollingFrame3 = Instance.new('ScrollingFrame')
local _TextButton5 = Instance.new('TextButton')
local _UICorner = Instance.new('UICorner')
local _UICorner2 = Instance.new('UICorner')
local _UICorner3 = Instance.new('UICorner')
local _UICorner4 = Instance.new('UICorner')
local _UICorner5 = Instance.new('UICorner')

Instance.new('TextButton')

local _UICorner6 = Instance.new('UICorner')
local _UICorner7 = Instance.new('UICorner')
local _UICorner8 = Instance.new('UICorner')
local _UICorner9 = Instance.new('UICorner')
local _TextButton6 = Instance.new('TextButton')
local _UICorner10 = Instance.new('UICorner')
local _Frame4 = Instance.new('Frame')
local _Frame5 = Instance.new('Frame')
local _UICorner11 = Instance.new('UICorner')
local _TextButton7 = Instance.new('TextButton')
local _UICorner12 = Instance.new('UICorner')
local _TextLabel3 = Instance.new('TextLabel')
local _TextButton8 = Instance.new('TextButton')
local _TextButton9 = Instance.new('TextButton')
local _UICorner13 = Instance.new('UICorner')
local _UICorner14 = Instance.new('UICorner')

Instance.new('UICorner')

local _UICorner15 = Instance.new('UICorner')
local _Frame6 = Instance.new('Frame')
local _Frame7 = Instance.new('Frame')
local _UICorner16 = Instance.new('UICorner')
local u41 = {}
local u42 = {}

_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ScreenGui.ResetOnSpawn = false
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_Frame.BackgroundTransparency = 0.2
_Frame.Size = UDim2.new(0, 426, 0, 258)
_Frame.Position = UDim2.new(0.6, -200, 0.8, -300)
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_UICorner7.Parent = _Frame
_UICorner7.CornerRadius = UDim.new(0, 10)

local _UserInputService = game:GetService('UserInputService')
local u44 = nil
local u45 = nil
local u46 = nil
local u47 = nil

local function u50(p48)
    local v49 = p48.Position - u46

    _Frame.Position = UDim2.new(u47.X.Scale, u47.X.Offset + v49.X, u47.Y.Scale, u47.Y.Offset + v49.Y)
end

_Frame.InputBegan:Connect(function(p51)
    if p51.UserInputType == Enum.UserInputType.MouseButton1 or p51.UserInputType == Enum.UserInputType.Touch then
        u44 = true
        u46 = p51.Position
        u47 = _Frame.Position

        p51.Changed:Connect(function()
            if p51.UserInputState == Enum.UserInputState.End then
                u44 = false
            end
        end)
    end
end)
_Frame.InputChanged:Connect(function(p52)
    if p52.UserInputType == Enum.UserInputType.MouseMovement or p52.UserInputType == Enum.UserInputType.Touch then
        u45 = p52
    end
end)
_UserInputService.InputChanged:Connect(function(p53)
    if p53 == u45 and u44 then
        u50(p53)
    end
end)

_Frame2.Parent = _Frame
_Frame2.BackgroundColor3 = Color3.fromRGB(100, 30, 30)
_Frame2.Size = UDim2.new(1, 0, 0, 31)
_UICorner8.Parent = _Frame2
_UICorner8.CornerRadius = UDim.new(0, 10)
_Frame3.Parent = _Frame
_Frame3.BackgroundColor3 = Color3.fromRGB(100, 30, 30)
_Frame3.Size = UDim2.new(1, 0, 0, 30)
_Frame3.Position = UDim2.new(0, 0, 1, -31)
_UICorner6.Parent = _Frame3
_UICorner6.CornerRadius = UDim.new(0, 10)
_Frame4.Parent = _TextLabel2
_Frame4.BackgroundColor3 = Color3.fromRGB(100, 30, 30)
_Frame4.Size = UDim2.new(1.5, 0, 0, 30)
_Frame4.Position = UDim2.new(0, 0, 1, -31)
_UICorner10.Parent = _Frame4
_UICorner10.CornerRadius = UDim.new(0, 10)
_Frame5.Parent = _TextLabel2
_Frame5.BackgroundColor3 = Color3.fromRGB(100, 30, 30)
_Frame5.Size = UDim2.new(1.5, 0, 0, 31)
_Frame5.Position = UDim2.new(0, 0, 0, -30)
_UICorner11.Parent = _Frame5
_UICorner11.CornerRadius = UDim.new(0, 10)
_Frame6.Parent = _TextLabel3
_Frame6.BackgroundColor3 = Color3.fromRGB(100, 30, 30)
_Frame6.Size = UDim2.new(1, 0, 0, 30)
_Frame6.Position = UDim2.new(0, 0, 1, -31)
_Frame6.BackgroundTransparency = 0.5
_UICorner15.Parent = _Frame6
_UICorner15.CornerRadius = UDim.new(0, 10)
_Frame7.Parent = _TextLabel3
_Frame7.BackgroundColor3 = Color3.fromRGB(100, 30, 30)
_Frame7.Size = UDim2.new(1, 0, 0, 31)
_Frame7.BackgroundTransparency = 0.5
_UICorner16.Parent = _Frame7
_UICorner16.CornerRadius = UDim.new(0, 10)

local _TextBox2 = Instance.new('TextBox')
local _UICorner17 = Instance.new('UICorner')

_TextBox2.Parent = _Frame3
_TextBox2.Size = UDim2.new(0.4, 0, 1, 0)
_TextBox2.Position = UDim2.new(0.3, 0, 0, 0)
_TextBox2.PlaceholderText = 'Enter speed (1 = normal)'
_TextBox2.TextScaled = true
_TextBox2.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
_TextBox2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox2.Text = ''
_UICorner17.Parent = _TextBox2
_UICorner17.CornerRadius = UDim.new(0, 10)

_TextBox2.FocusLost:Connect(function(p56)
    local v57 = p56 and tonumber(_TextBox2.Text)

    if v57 then
        local v58, v59, v60 = pairs(u41)

        while true do
            local v61

            v60, v61 = v58(v59, v60)

            if v60 == nil then
                break
            end
            if v61 and v61:IsPlaying() then
                v61:AdjustSpeed(v57)
            end
        end
    end
end)

_TextBox.Parent = _Frame2
_TextBox.Size = UDim2.new(0.4, 0, 1, 0)
_TextBox.Position = UDim2.new(0.6, -60, 0, 0)
_TextBox.PlaceholderText = 'Search animations'
_TextBox.TextScaled = true
_TextBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.Text = ''
_UICorner2.Parent = _TextBox
_UICorner2.CornerRadius = UDim.new(0, 10)

local v62 = _TextBox

_TextBox.GetPropertyChangedSignal(v62, 'Text'):Connect(function()
    local v63 = string.lower(_TextBox.Text)
    local v64, v65, v66 = pairs(u42)

    while true do
        local v67

        v66, v67 = v64(v65, v66)

        if v66 == nil then
            break
        end
        if string.find(string.lower(v67.Text), v63) then
            v67.Visible = true
        else
            v67.Visible = false
        end
    end
end)

_TextButton3.Parent = _Frame3
_TextButton3.BackgroundTransparency = 0.4
_TextButton3.Size = UDim2.new(0, 50, 0, 30)
_TextButton3.Position = UDim2.new(0, 70, 0, 0)
_TextButton3.Text = 'More'
_TextButton3.Font = Enum.Font.Cartoon
_TextButton3.TextScaled = true
_TextButton3.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton3.BorderColor3 = Color3.fromRGB(0, 150, 0)
_TextButton3.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
_TextLabel2.Visible = false
_UICorner5.Parent = _TextButton3
_UICorner5.CornerRadius = UDim.new(0, 10)

_TextButton3.MouseButton1Click:Connect(function()
    _TextLabel2.Visible = not _TextLabel2.Visible
end)

_TextLabel2.Name = 'TabContainer'
_TextLabel2.Parent = _Frame
_TextLabel2.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_TextLabel2.Position = UDim2.new(0, -100, 0, 30)
_TextLabel2.Size = UDim2.new(0, 100, 1, -30)
_TextLabel2.BackgroundTransparency = 0.2
_UICorner.Parent = _TextLabel2
_UICorner.CornerRadius = UDim.new(0, 10)
_TextLabel.Parent = _Frame2
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'Animatrix'
_TextLabel.Font = Enum.Font.Cartoon
_TextLabel.TextSize = 25
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.Size = UDim2.new(0.3, -90, 1, 0)
_TextLabel.Position = UDim2.new(0.4, -75, 0, 0)
_TextButton.Parent = _Frame2
_TextButton.BackgroundTransparency = 1
_TextButton.Text = 'X'
_TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
_TextButton.Size = UDim2.new(0, 30, 1, 0)
_TextButton.Position = UDim2.new(1, -30, 0, 0)
_TextButton.TextScaled = true
_TextButton.TextColor3 = Color3.fromRGB(255, 0, 0)

_TextButton.MouseButton1Click:Connect(function()
    _ScreenGui:Destroy()
end)

_TextButton4.Name = 'OtherTab'
_TextButton4.Parent = _TextLabel2
_TextButton4.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
_TextButton4.Position = UDim2.new(0, 0, 0, 30)
_TextButton4.Size = UDim2.new(1, 0, 0, 30)
_TextButton4.Font = Enum.Font.Cartoon
_TextButton4.Text = 'Bundle-Anim'
_TextButton4.TextWrapped = true
_TextButton4.TextColor3 = Color3.new(0, 0, 0)
_TextButton4.TextSize = 20
_TextButton4.BackgroundTransparency = 0.4
_UICorner3.CornerRadius = UDim.new(0, 9)
_UICorner3.Parent = _TextButton4
_TextButton5.Name = 'MainTab'
_TextButton5.Parent = _TextLabel2
_TextButton5.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
_TextButton5.Position = UDim2.new(0, 0, 0, 0)
_TextButton5.Size = UDim2.new(1, 0, 0, 30)
_TextButton5.Font = Enum.Font.Cartoon
_TextButton5.Text = 'Main'
_TextButton5.TextWrapped = true
_TextButton5.TextColor3 = Color3.new(0, 0, 0)
_TextButton5.TextSize = 25
_TextButton5.BackgroundTransparency = 0.4
_UICorner4.CornerRadius = UDim.new(0, 9)
_UICorner4.Parent = _TextButton5
_TextButton6.Name = 'AnimTab'
_TextButton6.Parent = _TextLabel2
_TextButton6.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
_TextButton6.Position = UDim2.new(0, 0, 0, 60)
_TextButton6.Size = UDim2.new(1, 0, 0, 30)
_TextButton6.Font = Enum.Font.Cartoon
_TextButton6.Text = 'Anim Scripts'
_TextButton6.TextWrapped = true
_TextButton6.TextColor3 = Color3.new(0, 0, 0)
_TextButton6.TextSize = 20
_TextButton6.BackgroundTransparency = 0.4
_UICorner9.CornerRadius = UDim.new(0, 9)
_UICorner9.Parent = _TextButton6
_TextButton7.Name = 'AnimTab'
_TextButton7.Parent = _TextLabel2
_TextButton7.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
_TextButton7.Position = UDim2.new(0, 0, 0, 165)
_TextButton7.Size = UDim2.new(1, 0, 0, 30)
_TextButton7.Font = Enum.Font.Cartoon
_TextButton7.Text = 'Museum'
_TextButton7.TextWrapped = true
_TextButton7.TextColor3 = Color3.new(0, 0, 0)
_TextButton7.TextSize = 23
_TextButton7.BackgroundTransparency = 0.4

_TextButton7.MouseButton1Click:Connect(function()
    _TextLabel3.Visible = true
end)

_UICorner12.CornerRadius = UDim.new(0, 9)
_UICorner12.Parent = _TextButton7
_TextLabel3.Name = 'MuseumFrameWarn'
_TextLabel3.Parent = _ScreenGui
_TextLabel3.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_TextLabel3.Position = UDim2.new(0.38, 10, 0.32, 40)
_TextLabel3.Size = UDim2.new(0.14, 100, 0.27, -30)
_TextLabel3.Text = 'Are You Sure You Want To Join \nMuseum Of Roblox Animations?'
_TextLabel3.TextSize = 28
_TextLabel3.TextColor3 = Color3.new(255, 255, 255)
_TextLabel3.Font = Enum.Font.Cartoon
_TextLabel3.Visible = false
_TextLabel3.BackgroundTransparency = 0
_UICorner13.CornerRadius = UDim.new(0, 10)
_UICorner13.Parent = _TextLabel3
_TextButton9.TextScaled = true
_TextButton9.TextWrapped = true
_TextButton9.Font = Enum.Font.Cartoon
_TextButton9.BackgroundTransparency = 0.3
_TextButton9.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
_TextButton9.Text = 'No'
_TextButton9.Size = UDim2.new(0.3, 0, 0, 40)
_TextButton9.Position = UDim2.new(0.6, 0, 0.7, 0)
_TextButton9.Parent = _TextLabel3
_UICorner14.CornerRadius = UDim.new(0, 10)
_UICorner14.Parent = _TextButton9

_TextButton9.MouseButton1Click:Connect(function()
    _TextLabel3.Visible = false
end)

_TextButton8.TextScaled = true
_TextButton8.TextWrapped = true
_TextButton8.Font = Enum.Font.Cartoon
_TextButton8.BackgroundTransparency = 0.3
_TextButton8.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
_TextButton8.Text = 'Join'
_TextButton8.Size = UDim2.new(0.3, 0, 0, 40)
_TextButton8.Position = UDim2.new(0.1, 0, 0.7, 0)
_TextButton8.Parent = _TextLabel3

local _UICorner18 = Instance.new('UICorner')

_UICorner18.CornerRadius = UDim.new(0, 10)
_UICorner18.Parent = _TextButton8

local u69 = 17238090666

_TextButton8.MouseButton1Click:Connect(function()
    _TextButton8.Text = 'Joining.'

    wait(0.3)

    _TextButton8.Text = 'Joining..'

    wait(0.3)

    _TextButton8.Text = 'Joining...'

    wait(0.3)

    if syn and syn.queue_on_teleport then
        syn.queue_on_teleport("print('Teleporting to game ID " .. u69 .. "')")
    end

    game:GetService('TeleportService'):Teleport(u69)
end)

_ScrollingFrame2.Name = 'OtherFrame'
_ScrollingFrame2.Parent = _Frame
_ScrollingFrame2.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
_ScrollingFrame2.Position = UDim2.new(0, 10, 0, 40)
_ScrollingFrame2.Size = UDim2.new(1, -20, 1, -70)
_ScrollingFrame2.BackgroundTransparency = 1
_ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 1, 0)
_ScrollingFrame2.AutomaticCanvasSize = Enum.AutomaticSize.Y
_ScrollingFrame2.ScrollBarThickness = 10
_ScrollingFrame3.Name = 'ContentFrame'
_ScrollingFrame3.Parent = _Frame
_ScrollingFrame3.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
_ScrollingFrame3.Position = UDim2.new(0, 10, 0, 40)
_ScrollingFrame3.Size = UDim2.new(1, -20, 1, -70)
_ScrollingFrame3.BackgroundTransparency = 1
_ScrollingFrame3.CanvasSize = UDim2.new(0, 0, 1, 0)
_ScrollingFrame3.AutomaticCanvasSize = Enum.AutomaticSize.Y
_ScrollingFrame3.ScrollBarThickness = 10
_TextButton2.Parent = _Frame2
_TextButton2.BackgroundTransparency = 1
_TextButton2.Text = 'v'
_TextButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
_TextButton2.Size = UDim2.new(0, 30, 1, 0)
_TextButton2.Position = UDim2.new(1, -60, 0, 0)
_TextButton2.TextScaled = true
_TextButton2.TextColor3 = Color3.fromRGB(0, 0, 255)

local u70 = false

_TextButton2.MouseButton1Click:Connect(function()
    u70 = not u70

    if u70 then
        _ScrollingFrame.Visible = false
        _Frame3.Visible = false
        _Frame.Size = UDim2.new(0, 426, 0, 31)
        _TextButton2.Text = '^'
    else
        _ScrollingFrame.Visible = true
        _Frame3.Visible = true
        _Frame.Size = UDim2.new(0, 426, 0, 258)
        _TextButton2.Text = 'v'
    end
end)

local u71 = 'Main'
local u72 = false
local u73 = {
    {
        name = 'Main',
        frame = _ScrollingFrame,
    },
    {
        name = 'Bundle-Anim',
        frame = _ScrollingFrame2,
    },
    {
        name = 'Anim-Scripts',
        frame = _ScrollingFrame3,
    },
}

local function u83(p74)
    if not u72 then
        local v75, v76, v77 = pairs(u73)

        while true do
            local v78

            v77, v78 = v75(v76, v77)

            if v77 == nil then
                break
            end

            v78.frame.Visible = false
        end

        local v79, v80, v81 = pairs(u73)

        while true do
            local v82

            v81, v82 = v79(v80, v81)

            if v81 == nil then
                break
            end
            if v82.name == p74 then
                v82.frame.Visible = true
            end
        end

        u71 = p74
    end
end

_TextButton2.MouseButton1Click:Connect(function()
    u72 = not u72

    if u72 then
        _Frame.Size = UDim2.new(0, 300, 0, 30)

        local v84 = _Frame
        local v85, v86, v87 = pairs(v84:GetChildren())

        while true do
            local v88

            v87, v88 = v85(v86, v87)

            if v87 == nil then
                break
            end
            if v88 ~= TitleBar then
                v88.Visible = false
            end
        end

        _TextButton2.Text = '+'
    else
        _Frame.Size = UDim2.new(0, 300, 0, 200)

        u83(u71)

        _TextButton2.Text = '-'
    end
end)
_TextButton5.MouseButton1Click:Connect(function()
    u83('Main')
end)
_TextButton4.MouseButton1Click:Connect(function()
    u83('Bundle-Anim')
end)
_TextButton6.MouseButton1Click:Connect(function()
    u83('Anim-Scripts')
end)
u83('Main')

_ScrollingFrame.Parent = _Frame
_ScrollingFrame.Size = UDim2.new(1, -20, 1, -70)
_ScrollingFrame.Position = UDim2.new(0, 10, 0, 40)
_ScrollingFrame.BackgroundTransparency = 1
_ScrollingFrame.CanvasSize = UDim2.new(0, 0, 8, 0)
_ScrollingFrame.ScrollBarThickness = 10
_ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y

local _UIGridLayout = Instance.new('UIGridLayout')

_UIGridLayout.Parent = _ScrollingFrame
_UIGridLayout.SortOrder = Enum.SortOrder.LayoutOrder
_UIGridLayout.CellSize = UDim2.new(0, 120, 0, 40)
_UIGridLayout.CellPadding = UDim2.new(0, 10, 0, 10)
_UIGridLayout.FillDirectionMaxCells = 3

local _UIGridLayout2 = Instance.new('UIGridLayout')

_UIGridLayout2.Parent = _ScrollingFrame2
_UIGridLayout2.SortOrder = Enum.SortOrder.LayoutOrder
_UIGridLayout2.CellSize = UDim2.new(0, 120, 0, 40)
_UIGridLayout2.CellPadding = UDim2.new(0, 10, 0, 10)
_UIGridLayout2.FillDirectionMaxCells = 3

local _UIGridLayout3 = Instance.new('UIGridLayout')

_UIGridLayout3.Parent = _ScrollingFrame3
_UIGridLayout3.SortOrder = Enum.SortOrder.LayoutOrder
_UIGridLayout3.CellSize = UDim2.new(0, 120, 0, 40)
_UIGridLayout3.CellPadding = UDim2.new(0, 10, 0, 10)
_UIGridLayout3.FillDirectionMaxCells = 3

local u92 = {}

local function v110(p93, p94)
    local _TextButton10 = Instance.new('TextButton')
    local _UICorner19 = Instance.new('UICorner')

    _TextButton10.Parent = _ScrollingFrame
    _TextButton10.Text = p93
    _TextButton10.Font = Enum.Font.Cartoon
    _TextButton10.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
    _TextButton10.TextScaled = true
    _TextButton10.TextColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton10.BackgroundTransparency = 0.2
    _TextButton10.AutoButtonColor = true
    _TextButton10.BorderSizePixel = 0
    _TextButton10.TextWrapped = true
    _UICorner19.Parent = _TextButton10
    _UICorner19.CornerRadius = UDim.new(0, 7)

    table.insert(u42, _TextButton10)
    _TextButton10.MouseButton1Click:Connect(function()
        local _Humanoid = game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid')

        if _Humanoid then
            local v98 = type(p94) == 'table' and p94 or {p94}
            local v99, v100, v101 = ipairs(v98)
            local v102 = false

            while true do
                local v103

                v101, v103 = v99(v100, v101)

                if v101 == nil then
                    break
                end
                if u92[v103] then
                    u92[v103]:Stop()

                    u92[v103] = nil
                else
                    local _Animation = Instance.new('Animation')

                    _Animation.AnimationId = 'rbxassetid://' .. v103

                    local v105 = _Humanoid:LoadAnimation(_Animation)

                    v105.Looped = true

                    v105:Play()

                    u92[v103] = v105
                    v102 = true
                end
            end

            if v102 then
                _TextButton10.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
            else
                _TextButton10.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
            end

            local v106, v107, v108 = ipairs(v98)

            while true do
                local v109

                v108, v109 = v106(v107, v108)

                if v108 == nil then
                    break
                end
                if u92[v109] then
                    u92[v109]:AdjustSpeed(tonumber(_TextBox2.Text) or 1)
                end
            end
        end
    end)
end
local function v115(p111, p112)
    local _TextButton11 = Instance.new('TextButton')
    local _UICorner20 = Instance.new('UICorner')

    _TextButton11.Parent = _ScrollingFrame3
    _TextButton11.Size = UDim2.new(0.9, 0, 0, 50)
    _TextButton11.Position = UDim2.new(0.05, 0, 0, 0)
    _TextButton11.Text = p111
    _TextButton11.Font = Enum.Font.Cartoon
    _TextButton11.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
    _TextButton11.TextScaled = true
    _TextButton11.TextColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton11.BackgroundTransparency = 0.2
    _TextButton11.BorderSizePixel = 0
    _UICorner20.Parent = _TextButton11
    _UICorner20.CornerRadius = UDim.new(0, 7)

    _TextButton11.MouseButton1Click:Connect(function()
        _TextButton11.Text = 'Executing.'

        wait(0.3)

        _TextButton11.Text = 'Executing..'

        wait(0.3)

        _TextButton11.Text = 'Executing...'

        wait(0.3)

        _TextButton11.Text = p111

        pcall(p112)
    end)
end

v115('Jerk Off By Gio', function()
    loadstring(game:HttpGet('https://pastefy.app/wa3v2Vgm/raw'))()
end)
v115('Dash Anim By Gio', function()
    loadstring(game:HttpGet('https://pastefy.app/ZhKVgCK3/raw'))()
end)
v115('R6 Psycho Anim By Gio', function()
    loadstring(game:HttpGet('https://pastefy.app/YJITpCRA/raw'))()
end)
v115('R6 Killer Anim By Gio', function()
    loadstring(game:HttpGet('https://pastefy.app/riYch0rX/raw'))()
end)
v115('Motion Hub', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/MotionHubBeta/BetaMotion/refs/heads/main/MotionHubBeta'))()
end)
v115('Classic Anim', function()
    loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-Fe-Classic-Animations-2971'))()
end)
v115('Monster Mash Tool', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/zerpharix/utrenklpleaserapeme/refs/heads/main/monstermashpotion'))()
end)

local function v132(p116, p117)
    local _TextButton12 = Instance.new('TextButton')
    local _UICorner21 = Instance.new('UICorner')

    _TextButton12.Parent = _ScrollingFrame2
    _TextButton12.Size = UDim2.new(0.9, 0, 0, 50)
    _TextButton12.Position = UDim2.new(0.05, 0, 0, 0)
    _TextButton12.Text = p116
    _TextButton12.Font = Enum.Font.Cartoon
    _TextButton12.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
    _TextButton12.TextScaled = true
    _TextButton12.TextColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton12.BackgroundTransparency = 0.2
    _TextButton12.BorderSizePixel = 0
    _UICorner21.Parent = _TextButton12
    _UICorner21.CornerRadius = UDim.new(0, 7)

    local function u131()
        local _LocalPlayer = game.Players.LocalPlayer
        local _Animate = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('Animate')
        local v122, v123, v124 = pairs(p117)

        while true do
            local v125

            v124, v125 = v122(v123, v124)

            if v124 == nil then
                break
            end
            if _Animate:FindFirstChild(v124) then
                local v126, v127, v128 = ipairs(_Animate[v124]:GetChildren())

                while true do
                    local v129

                    v128, v129 = v126(v127, v128)

                    if v128 == nil then
                        break
                    end
                    if v129:IsA('Animation') then
                        v129.AnimationId = v125
                    end
                end
            end
        end

        local _TextLabel4 = Instance.new('TextLabel')

        _TextLabel4.Text = 'Animations Replaced!'
        _TextLabel4.Size = UDim2.new(0.3, 0, 0.1, 0)
        _TextLabel4.Position = UDim2.new(0.35, 0, 0.45, 0)
        _TextLabel4.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
        _TextLabel4.Font = Enum.Font.Cartoon
        _TextLabel4.TextScaled = true
        _TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel4.Parent = script.Parent

        wait(2)
        _TextLabel4:Destroy()
    end

    _TextButton12.MouseButton1Click:Connect(function()
        u131()
    end)
end

v132('Bloxikin Animation', {
    idle = 'rbxassetid://248332713',
    idleAlt = 'rbxassetid://248332713',
    walk = 'rbxassetid://248335946',
    run = 'rbxassetid://248335946',
    jump = 'rbxassetid://248336294',
    fall = 'rbxassetid://248336163',
    climb = 'rbxassetid://248336677',
})
v132('2013 Animation', {
    idle = 'rbxassetid://161100084',
    idleAlt = 'rbxassetid://161100084',
    walk = 'rbxassetid://161210451',
    run = 'rbxassetid://161210451',
    jump = 'rbxassetid://165167557',
    fall = 'rbxassetid://165167632',
    climb = 'rbxassetid://161235826',
})
v132('Sai Animation', {
    idle = 'rbxassetid://204055750',
    idleAlt = 'rbxassetid://204055750',
    walk = 'rbxassetid://28440069',
    run = 'rbxassetid://28440069',
    jump = 'rbxassetid://233064613',
    fall = 'rbxassetid://233322916',
})
v132('Reaper Animation', {
    idle = 'rbxassetid://27744947',
    idleAlt = 'rbxassetid://27744947',
    walk = 'rbxassetid://27759319',
    run = 'rbxassetid://27759319',
    jump = 'rbxassetid://80979216',
    fall = 'rbxassetid://73033721',
})
v110('2013 Dance', '161099825')
v110('Dance', '182435998')
v110('Classic Dance', '27789359')
v110('Wave', '128777973')
v110('Laugh', '129423131')
v110('Balloon Float', '148840371')
v110('Barrel Throw', '31020869')
v110('Bike Riding Stance', '189854234')
v110('Guitar Equip', '192906348')
v110('saxtest', '30257281')
v110('Soccer Kick', '28458752')
v110('drink', '29517689')
v110('Goal Dance', '28488254')
v110('Hold', '1119816160')
v110('Pluck', '99198989')
v110('Coasting Pose', '160737288')
v110('Board Kick', '160737244')
v110('Right Turn', '160737408')
v110('Left Turn', '160737355')
v110('Throw From Bag', '30188122')
v110('Wand Cast', '31665427')
v110('Left Slash', '74894663')
v110('Right Slash', '74813494')
v110('Bloxster Motorcycle', '185299570')
v110('Drink Anim', '61914540')
v110('Hyperbike Pose', '214738896')
v110('RoPed Stand Up', '180270832')
v110('Large Gun Hold', '941134851')
v110('Slash', '186934658')
v110('SprayPaint', '78494810')
v110('Bang Sus', '106772613')
v110('Tool Slash', '129967390')
v110('Rocket Throw', '162861977')
v110('Lamp Anim', '71012326')
v110('Plant Anim', '74897796')
v110('Drink Hot Sauce', '29517689')
v110('Staff up', '27432691')
v110('Launch Hand', '33323745')
v110('Tool Lunge', '129967478')
v110('Fast Sword Slash', '41824837')
v110('Pitch Fork', '164025878')
v110('Fire Gun', '123896085')
v110('Staff Spin', '27763939')
v110('something', '123101323')
v110('Reload Gun', '190070243')
v110('Fly Wings', '90828653')
v110('Wave Tool', '160725720')
v110('FlameThrower Hold', '168086975')
v110('flaem', '116690317')
v110('Thrust', '93633158')
v110('StaffPound', '93696468')
v110('holdplz2', '116690317')
v110('Ollie', '160737450')
v110('Whack', '32659706')
v110('Ban Hammer Hold', '48138189')
v110('Cannon', '176177529')
v110('Laser Gun Equip', '182631367')
v110('Light Firethrower', '75322014')
v110('Toss', '75321266')
v110('BeatBox', '45504977')
v110('sword swing jump', '32659699')
v110('twohandswordswing', '32659706')
v110('Floor Crawl', '282574440')
v110('Dab', '183412246')
v110('Super Faint', '181525546')
v110('Dino Walk', '204328711')
v110('Loop Slam', '204295235')
v110('Float Sit', '179224234')
v110('Barrel Roll', '136801964')
v110('Jumping Jacks', '429681631')
v110('Weird Move', '215384594')
v110('Floating Head', '121572214')
v110('Levitate', '313762630')
v110('Hero Jump', '184574340')
v110('Head Throw', '35154961')
v110('Moon Dance', '45834924')
v110('Slap', '204062532')
v110('Crouch', '182724289')
v110('Walking Dance', '429703734')
v110('Spinner', '188632011')
v110('Holding Gun', '182393478')
v110('Grenade Throw', '168160500')
v110('Drive Thru', '168138731')
v110('Flute', '52154760')
v110('TableFlip', '111898867')
v110('Slash Ice', '223624106')
v110('zmobie', '223623937')
v110('Begin Smash', '120735709')
v110('End Smash', '120735762')
v110('Standing', '158821881')
v110('QuickSlash', '49815113')
v110('Sword Equip', '94160581')
v110('Begin Charge', '252394340')
v110('Charge', '252395365')
v110('Release Charge', '252395746')
v110('BDB Idle', '214747217')
v110('BDB Walk', '214748382')
v110('BDB Slash', '214744167')
v110('BDb Staff', '214744412')
v110('Weird Swing', '59085834')
v110('High Slash', '1098424552')
v110('Rock Sword Equip', '317460113')
v110('Bash', '193343548')
v110('StaffSlash', '46756384')
v110('Tank Guitar', '265084639')
v110('RHK2 Kick Ninja', '45738282')
v110('FireCast', '32326240')
v110('Sword Thrust', '32659703')
v110('Grim Walk', '27759788')
v110('Grim Double Hit', '27763344')
v110('Grim Strike', '27761123')
v110('Hold Grim', '27758613')
v110('Gravity Slam', '33169573')
v110('Wand Swing', '35978913')
v110('Shake Hand', '177443776')
v110('Eat', '103822775')
v110('Throw', '209875013')
v110('Holding Gun', '264034706')
v110('Shoot', '97884303')
v110('Reloading Gun', '97885754')
v110('Chop', '186934753')
v110('Slash', '186934658')
v110('Sword Pump Up', '85723345')
v110('Ninja Sword Slash', '45873069')
v110('Shoot Cannon', '182463144')
v110('Button Press', '75322014')
v110('Sword Shield', '94789762')
v110('Electric Guitar', '99200153')
v110('Pluck Guitar Electric', '99198989')
v110('Cheers', '314726307')
v110('OverHeadSwing', '74897796')
v110('ChopPunch', '181263498')
v110('UpperPunch', '181263202')
v110('SlingShot', '33248324')
v110('Rage', '72635723')
v110('Spin Arms', '233087184')
v110('Two Hand Hold Out', '233077885')
v110('Spin Arms 2', '259438880')
v110('Arm', '259440107')
v110('Arms Out Spin', '235542946')
v110('SlashAnim', '63718551')
v110('Kick Hit', '188443632')
v110('Clap', '54456096')
v110('idk what that is', '69427277')
v110('slowly arms out', '69427262')
v110('Salute', '186673959')
v110('StandStill', '167272039')
v110('Throw Candy', '181437419')
v110('Hands Shaking', '93711728')
v110('Shield', '49763871')
v110('ShieldBash', '49907410')
v110('Dance', '248263260')
v110('Slap Face', '46182987')
v110('Robot Dance', '466755434')
v110('Horn Potion Run', '126707392')
v110('On Fire', '90117804')
v110('Horse Ride', '321277423')
v110('Flower', '80395075')
v110('Hands', '159223413')
v110('Swing Thonas Hand', '243827693')
v110('Motorcycle', '247487116')
v110('Sword Crit Up', '66703957')
v110('Sword', '66702743')
v110('Ice Bucket Throw', '173673979')
v110('Holding Object', '151316061')
v110('Glider Fly', '90872539')
v110('Kick Legs', '60882887')
v110('Wave', '55270038')
v110('Idle', '94108418')
v110('Probably Dance', '94161088')
v110('Spin', '188632011')
v110('Weird Thrust', '94161333')
v110('OverHeadSwing', '94160738')
v110('Gun', '95383474')
v110('Shoot', '95383980')
v110('Shake', '99807079')
v110('Tuck Ski', '142890187')
v110('Dancing Jacks', {
    '204328711',
    '429681631',
})
v110('Playing Piano', '673670051')
v110('GOONMAX\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}', {
    '95383980',
    '167272039',
    '99807079',
    '106772613',
})
v110('BackPack Head', '68339848')
v110('Crying', '180612465')
v110('Weird Legs', '248336459')
v110('Kick Back', '33686061')
v110('WereWolf Curl', '42070810')
v110('Saxphone', '45036843')
v110('RHK', '45733005')
v110('Penguin Jump', '46196309')
v110('Staff Taunt', '46700863')
v110('Praying', '48137861')
v110('Flute Dance', '52155014')
v110('Shaking Hand', '52414165')
v110('Test1', '54145508')
v110('Stroking It', '55786615')
v110('Stroking It Fast', '55791140')
v110('Scream', '73137648')
v110('Sword Fire', '74815981')
v110('moon charge', '74909500')
v110('Start Rest', '75356030')
v110('Tapping Head', '75477112')
v110('Swing Hand', '78394786')
v110('Testzzzzz', '79418964')
v110('anim walk', '80979216')
v110('anim stand', '80979207')
v110('Wavy Hands', '85568863')
v110('Head Swing', '85570603')
v110('Sports Jump', '85837259')
v110('Call me', '86614939')
v110('Idle Fencing', '87983681')
v110('Lunge Fencing', '87985027')
v110('Shaking Legs', '87986341')
v110('Head Right Position', '88016955')
v110('Psycho Arms', '90814669')
v110('Self Harm', '91346946')
v110('Enrage', '93648331')
v110('Summon', '93693205')
v110('Throw', '94157627')
v110('Slam Leg', '94190213')
v110('Execute', '94790629')
v110('Fall Panic', '95424077')
v110('Spartain Kick', '96619712')
v110('Looking Up', '97169019')
v110('Jump Jets', '97170520')
v110('Landing Jets', '97171309')
v110('nothinbg', '98454170')
v110('yay Falling money', '99815141')
v110('Run Charge', '100348530')
v110('Football Dance', '101862746')
v110('Arm Test', '102492689')
v110('ArmTest 2', '103744157')
v110('ArmTest 3', '103798833')
v110('Laying While Snipe Gun', '113246235')
v110('Laying Down', '181526230')
v110('Faint', '181525546')
v110('Laser Gun Crawl', '182749109')
v110('BEND OVER!!!', '182789003')
v110('Cover Face', '183696478')
v110('DinoWalk', '190075311')
v110('Sai Fall', '233322916')
v110('SideStep UpperSlash', '247744115')
v110('Crouch', '287325678')
v110('Sleep', '327324663')
v110('Throw', '28604759')
v110('Monster Mash Dance', '35634514')
v110('Monster Mash Dance 2', '35654637')
v110('Listening Boombox', '122342062')
v110('Cannon Up', '56146409')
v110('Cannon Down', '56153856')
v110('Beating Chest', '72635328')
v110('Shaking Arms Ig', '73177702')
v110('Arm Slash Sides', '74909569')
v110('Calling Someone', '87684948')
v110('Hockey Check', '142495255')
v110('Arms Up', '187951261')
v110('Arms Out ', '188242481')
v110('Bomb Hold', '94861246')
v110('Shiver', '216937924')
v110('MRBEAST MEME POINT', '243656287')
