
local v1 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
local v2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
local v3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()
local v4 = v1:CreateWindow({
    Title = 'KGuestCheatsJ Hub ' .. identifyexecutor(),
    SubTitle = ' Main',
    TabWidth = 150,
    Size = UDim2.fromOffset(395, 205),
    Acrylic = false,
    Theme = 'amethyst',
    MinimizeKey = Enum.KeyCode.LeftControl,
})
local v5 = {
    Main = v4:AddTab({
        Title = 'Main',
        Icon = 'database',
    }),
    Settings = v4:AddTab({
        Title = 'GUI Settings',
        Icon = 'settings',
    }),
}

v5.Main:AddButton({
    Title = 'Auto Paint GUI PC',
    Description = '',
    Callback = function()
        local _Players = game:GetService('Players')
        local _UserInputService = game:GetService('UserInputService')
        local _LocalPlayer = _Players.LocalPlayer
        local _PlayerGui = _LocalPlayer:WaitForChild('PlayerGui')

        if _PlayerGui:FindFirstChild('KGuestCheatsJ_Hub') then
            _PlayerGui.KGuestCheatsJ_Hub:Destroy()
        end

        local _ScreenGui = Instance.new('ScreenGui')

        _ScreenGui.Name = 'KGuestCheatsJ_Hub'
        _ScreenGui.ResetOnSpawn = false
        _ScreenGui.Parent = _PlayerGui

        local _Frame = Instance.new('Frame')

        _Frame.Size = UDim2.new(0, 450, 0, 600)
        _Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
        _Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        _Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        _Frame.BorderSizePixel = 0
        _Frame.Parent = _ScreenGui

        local _UICorner = Instance.new('UICorner')

        _UICorner.CornerRadius = UDim.new(0, 12)
        _UICorner.Parent = _Frame

        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.Size = UDim2.new(1, 0, 0, 50)
        _TextLabel.Position = UDim2.new(0, 0, 0, 0)
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.Text = 'KGuestCheatsJ Hub'
        _TextLabel.Font = Enum.Font.GothamBold
        _TextLabel.TextSize = 24
        _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel.ZIndex = 2
        _TextLabel.Parent = _Frame

        local _TextButton = Instance.new('TextButton')

        _TextButton.Size = UDim2.new(0, 30, 0, 30)
        _TextButton.Position = UDim2.new(1, -40, 0, 10)
        _TextButton.Text = 'X'
        _TextButton.Font = Enum.Font.GothamBold
        _TextButton.TextSize = 18
        _TextButton.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
        _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton.ZIndex = 2
        _TextButton.Parent = _Frame

        local _UICorner2 = Instance.new('UICorner')

        _UICorner2.CornerRadius = UDim.new(0, 6)
        _UICorner2.Parent = _TextButton

        _TextButton.MouseEnter:Connect(function()
            _TextButton.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
        end)
        _TextButton.MouseLeave:Connect(function()
            _TextButton.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
        end)
        _TextButton.MouseButton1Click:Connect(function()
            _ScreenGui:Destroy()
        end)

        local u16 = nil
        local u17 = nil
        local u18 = nil
        local u19 = nil

        local function u22(p20)
            local v21 = p20.Position - u18

            _Frame.Position = UDim2.new(u19.X.Scale, u19.X.Offset + v21.X, u19.Y.Scale, u19.Y.Offset + v21.Y)
        end

        _Frame.InputBegan:Connect(function(p23)
            if p23.UserInputType == Enum.UserInputType.MouseButton1 then
                u16 = true
                u18 = p23.Position
                u19 = _Frame.Position

                p23.Changed:Connect(function()
                    if p23.UserInputState == Enum.UserInputState.End then
                        u16 = false
                    end
                end)
            end
        end)
        _Frame.InputChanged:Connect(function(p24)
            if p24.UserInputType == Enum.UserInputType.MouseMovement then
                u17 = p24
            end
        end)
        _UserInputService.InputChanged:Connect(function(p25)
            if p25 == u17 and u16 then
                u22(p25)
            end
        end)

        local u26 = {}
        local u27 = {}

        local function u30(p28)
            if not u27[p28] then
                local _Highlight = Instance.new('Highlight')

                _Highlight.Adornee = p28
                _Highlight.FillTransparency = 0.7
                _Highlight.OutlineColor = Color3.fromRGB(0, 255, 0)
                _Highlight.OutlineTransparency = 0
                _Highlight.Parent = p28
                u27[p28] = _Highlight
            end
        end
        local function u32(p31)
            if u27[p31] then
                u27[p31]:Destroy()

                u27[p31] = nil
            end
        end
        local function u34(p33)
            if u26[p33] then
                u26[p33] = nil

                u32(p33)
            else
                u26[p33] = p33

                u30(p33)
            end
        end

        local _ScrollingFrame = Instance.new('ScrollingFrame')

        _ScrollingFrame.Size = UDim2.new(0, 420, 0, 280)
        _ScrollingFrame.Position = UDim2.new(0, 15, 0, 60)
        _ScrollingFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        _ScrollingFrame.BorderSizePixel = 0
        _ScrollingFrame.ZIndex = 1
        _ScrollingFrame.Parent = _Frame
        _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)

        local _UIListLayout = Instance.new('UIListLayout')

        _UIListLayout.Padding = UDim.new(0, 5)
        _UIListLayout.Parent = _ScrollingFrame;

        (function()
            _ScrollingFrame:ClearAllChildren()

            local __2025map = workspace:WaitForChild('Maps'):WaitForChild('2025 map')
            local v38, v39, v40 = pairs(__2025map:GetChildren())
            local v41 = 0

            while true do
                local u42

                v40, u42 = v38(v39, v40)

                if v40 == nil then
                    break
                end

                local _TextButton2 = Instance.new('TextButton')

                _TextButton2.Size = UDim2.new(1, 0, 0, 35)
                _TextButton2.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
                _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextButton2.Font = Enum.Font.Gotham
                _TextButton2.TextSize = 16
                _TextButton2.Text = u42.Name
                _TextButton2.ZIndex = 2
                _TextButton2.Parent = _ScrollingFrame

                local _UICorner3 = Instance.new('UICorner')

                _UICorner3.CornerRadius = UDim.new(0, 6)
                _UICorner3.Parent = _TextButton2

                _TextButton2.MouseEnter:Connect(function()
                    _TextButton2.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
                end)
                _TextButton2.MouseLeave:Connect(function()
                    _TextButton2.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
                end)
                _TextButton2.MouseButton1Click:Connect(function()
                    u34(u42)
                end)

                v41 = v41 + 40
            end

            _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, v41)
        end)()

        local v45 = {
            {
                Name = 'Red',
                Color = Color3.fromRGB(255, 0, 0),
            },
            {
                Name = 'Blue',
                Color = Color3.fromRGB(0, 0, 255),
            },
            {
                Name = 'Green',
                Color = Color3.fromRGB(0, 255, 0),
            },
            {
                Name = 'Yellow',
                Color = Color3.fromRGB(255, 255, 0),
            },
            {
                Name = 'White',
                Color = Color3.fromRGB(255, 255, 255),
            },
            {
                Name = 'Black',
                Color = Color3.fromRGB(0, 0, 0),
            },
            {
                Name = 'Gray',
                Color = Color3.fromRGB(128, 128, 128),
            },
        }
        local u46 = Color3.fromRGB(255, 255, 255)
        local _TextLabel2 = Instance.new('TextLabel')

        _TextLabel2.Size = UDim2.new(0, 420, 0, 40)
        _TextLabel2.Position = UDim2.new(0, 15, 0, 350)
        _TextLabel2.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel2.Font = Enum.Font.Gotham
        _TextLabel2.TextSize = 16
        _TextLabel2.Text = 'Selected Color: White'
        _TextLabel2.ZIndex = 2
        _TextLabel2.Parent = _Frame

        local _UICorner4 = Instance.new('UICorner')

        _UICorner4.CornerRadius = UDim.new(0, 6)
        _UICorner4.Parent = _TextLabel2

        local v49, v50, v51 = pairs(v45)
        local u52 = _ScreenGui
        local u53 = u34
        local u54 = u32
        local u55 = u26
        local u56 = _Frame

        while true do
            local u57

            v51, u57 = v49(v50, v51)

            if v51 == nil then
                break
            end

            local _TextButton3 = Instance.new('TextButton')

            _TextButton3.Size = UDim2.new(0, 50, 0, 35)
            _TextButton3.Position = UDim2.new(0, 15 + (v51 - 1) * 60, 0, 400)
            _TextButton3.BackgroundColor3 = u57.Color
            _TextButton3.Text = ''
            _TextButton3.ZIndex = 2
            _TextButton3.Parent = u56

            local _UICorner5 = Instance.new('UICorner')

            _UICorner5.CornerRadius = UDim.new(0, 6)
            _UICorner5.Parent = _TextButton3

            _TextButton3.MouseButton1Click:Connect(function()
                u46 = u57.Color
                _TextLabel2.Text = 'Selected Color: ' .. u57.Name
            end)
        end

        local function v66(p60, p61, p62, p63)
            local _TextButton4 = Instance.new('TextButton')

            _TextButton4.Size = UDim2.new(0, 200, 0, 40)
            _TextButton4.Position = UDim2.new(0, p61, 0, p62)
            _TextButton4.BackgroundColor3 = p63
            _TextButton4.Text = p60
            _TextButton4.Font = Enum.Font.GothamBold
            _TextButton4.TextSize = 16
            _TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextButton4.ZIndex = 2
            _TextButton4.Parent = u56

            local _UICorner6 = Instance.new('UICorner')

            _UICorner6.CornerRadius = UDim.new(0, 6)
            _UICorner6.Parent = _TextButton4

            return _TextButton4
        end

        local _PaintAll = v66('Paint All', 15, 450, Color3.fromRGB(80, 180, 80))
        local _UnselectAll = v66('Unselect All', 235, 450, Color3.fromRGB(180, 80, 80))
        local _SelectParts = v66('Select Parts', 15, 510, Color3.fromRGB(80, 120, 200))
        local _AutoPaintOFF = v66('Auto Paint: OFF', 235, 510, Color3.fromRGB(100, 100, 180))
        local _TextBox = Instance.new('TextBox')

        _TextBox.Size = UDim2.new(0, 80, 0, 35)
        _TextBox.Position = UDim2.new(0, 185, 0, 570)
        _TextBox.PlaceholderText = '1'
        _TextBox.BackgroundColor3 = Color3.fromRGB(75, 75, 75)
        _TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextBox.Font = Enum.Font.Gotham
        _TextBox.TextSize = 16
        _TextBox.ZIndex = 2
        _TextBox.Parent = u56

        local _UICorner7 = Instance.new('UICorner')

        _UICorner7.CornerRadius = UDim.new(0, 6)
        _UICorner7.Parent = _TextBox

        local function u79()
            local _ServerControls = _LocalPlayer.Character:WaitForChild('PaintBucket'):WaitForChild('Remotes'):WaitForChild('ServerControls')
            local v74, v75, v76 = pairs(u55)

            while true do
                local v77

                v76, v77 = v74(v75, v76)

                if v76 == nil then
                    break
                end

                local v78 = {
                    'PaintPart',
                    {
                        Part = v76,
                        Color = u46,
                    },
                }

                _ServerControls:InvokeServer(unpack(v78))
                wait(0.03)
            end
        end

        _PaintAll.MouseButton1Click:Connect(u79)
        _UnselectAll.MouseButton1Click:Connect(function()
            local v80, v81, v82 = pairs(u55)

            while true do
                v82 = v80(v81, v82)

                if v82 == nil then
                    break
                end

                u54(v82)
            end

            u55 = {}
        end)

        local u83 = false

        _SelectParts.MouseButton1Click:Connect(function()
            u83 = not u83

            if u83 then
                _SelectParts.Text = 'Selecting...'
                _SelectParts.BackgroundColor3 = Color3.fromRGB(120, 180, 255)
            else
                _SelectParts.Text = 'Select Parts'
                _SelectParts.BackgroundColor3 = Color3.fromRGB(80, 120, 200)
            end
        end)

        local u84 = _LocalPlayer:GetMouse()

        u84.Button1Down:Connect(function()
            local v85 = u83 and u84.Target

            if v85 and v85:IsDescendantOf(workspace:WaitForChild('Maps'):WaitForChild('2025 map')) then
                u53(v85)
            end
        end)

        local u86 = false

        _AutoPaintOFF.MouseButton1Click:Connect(function()
            u86 = not u86
            _AutoPaintOFF.Text = u86 and 'Auto Paint: ON' or 'Auto Paint: OFF'
        end)
        spawn(function()
            while true do
                repeat
                    local v87 = tonumber(_TextBox.Text) or 0.05

                    wait(v87)
                until u86

                u79()
            end
        end)
        _LocalPlayer.CharacterAdded:Connect(function()
            wait(1)

            if not _PlayerGui:FindFirstChild('KGuestCheatsJ_Hub') then
                u52.Parent = _PlayerGui
            end
        end)
    end,
})
v5.Main:AddButton({
    Title = 'Auto Paint GUI Mobile',
    Description = '',
    Callback = function()
        local _Players2 = game:GetService('Players')
        local _UserInputService2 = game:GetService('UserInputService')
        local _LocalPlayer2 = _Players2.LocalPlayer
        local _PlayerGui2 = _LocalPlayer2:WaitForChild('PlayerGui')

        if _PlayerGui2:FindFirstChild('KGuestCheatsJ_Hub') then
            _PlayerGui2.KGuestCheatsJ_Hub:Destroy()
        end

        local _TouchEnabled = _UserInputService2.TouchEnabled
        local _ScreenGui2 = Instance.new('ScreenGui')

        _ScreenGui2.Name = 'KGuestCheatsJ_Hub'
        _ScreenGui2.ResetOnSpawn = false
        _ScreenGui2.Parent = _PlayerGui2

        local v94 = _TouchEnabled and 300 or 450
        local _Frame2 = Instance.new('Frame')

        _Frame2.Size = UDim2.new(0, v94, 0, _TouchEnabled and 500 or 600)
        _Frame2.Position = UDim2.new(0.5, 0, 0.5, 0)
        _Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
        _Frame2.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        _Frame2.BorderSizePixel = 0
        _Frame2.Parent = _ScreenGui2

        local _UICorner8 = Instance.new('UICorner')

        _UICorner8.CornerRadius = UDim.new(0, 12)
        _UICorner8.Parent = _Frame2

        local _TextLabel3 = Instance.new('TextLabel')

        _TextLabel3.Size = UDim2.new(1, 0, 0, 50)
        _TextLabel3.Position = UDim2.new(0, 0, 0, 0)
        _TextLabel3.BackgroundTransparency = 1
        _TextLabel3.Text = 'KGuestCheatsJ Hub'
        _TextLabel3.Font = Enum.Font.GothamBold
        _TextLabel3.TextSize = _TouchEnabled and 20 or 24
        _TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel3.ZIndex = 2
        _TextLabel3.Parent = _Frame2

        local _TextButton5 = Instance.new('TextButton')

        _TextButton5.Size = UDim2.new(0, 30, 0, 30)
        _TextButton5.Position = UDim2.new(1, -40, 0, 10)
        _TextButton5.Text = 'X'
        _TextButton5.Font = Enum.Font.GothamBold
        _TextButton5.TextSize = 18
        _TextButton5.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
        _TextButton5.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton5.ZIndex = 2
        _TextButton5.Parent = _Frame2

        local _UICorner9 = Instance.new('UICorner')

        _UICorner9.CornerRadius = UDim.new(0, 6)
        _UICorner9.Parent = _TextButton5

        _TextButton5.MouseEnter:Connect(function()
            _TextButton5.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
        end)
        _TextButton5.MouseLeave:Connect(function()
            _TextButton5.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
        end)
        _TextButton5.MouseButton1Click:Connect(function()
            _ScreenGui2:Destroy()
        end)

        local u100 = nil
        local u101 = nil
        local u102 = nil
        local u103 = nil

        local function u106(p104)
            local v105 = p104.Position - u102

            _Frame2.Position = UDim2.new(u103.X.Scale, u103.X.Offset + v105.X, u103.Y.Scale, u103.Y.Offset + v105.Y)
        end

        _Frame2.InputBegan:Connect(function(p107)
            if p107.UserInputType == Enum.UserInputType.MouseButton1 then
                u100 = true
                u102 = p107.Position
                u103 = _Frame2.Position

                p107.Changed:Connect(function()
                    if p107.UserInputState == Enum.UserInputState.End then
                        u100 = false
                    end
                end)
            end
        end)
        _Frame2.InputChanged:Connect(function(p108)
            if p108.UserInputType == Enum.UserInputType.MouseMovement then
                u101 = p108
            end
        end)
        _UserInputService2.InputChanged:Connect(function(p109)
            if p109 == u101 and u100 then
                u106(p109)
            end
        end)

        local u110 = {}
        local u111 = {}

        local function u114(p112)
            if not u111[p112] then
                local _Highlight2 = Instance.new('Highlight')

                _Highlight2.Adornee = p112
                _Highlight2.FillTransparency = 0.7
                _Highlight2.OutlineColor = Color3.fromRGB(0, 255, 0)
                _Highlight2.OutlineTransparency = 0
                _Highlight2.Parent = p112
                u111[p112] = _Highlight2
            end
        end
        local function u116(p115)
            if u111[p115] then
                u111[p115]:Destroy()

                u111[p115] = nil
            end
        end
        local function u118(p117)
            if u110[p117] then
                u110[p117] = nil

                u116(p117)
            else
                u110[p117] = {Part = p117}

                u114(p117)
            end
        end

        local _ScrollingFrame2 = Instance.new('ScrollingFrame')

        _ScrollingFrame2.Size = UDim2.new(0, v94 - 30, 0, _TouchEnabled and 180 or 280)
        _ScrollingFrame2.Position = UDim2.new(0, 15, 0, 60)
        _ScrollingFrame2.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        _ScrollingFrame2.BorderSizePixel = 0
        _ScrollingFrame2.ZIndex = 1
        _ScrollingFrame2.Parent = _Frame2
        _ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, 0)

        local _UIListLayout2 = Instance.new('UIListLayout')

        _UIListLayout2.Padding = UDim.new(0, 5)
        _UIListLayout2.Parent = _ScrollingFrame2

        local __1492map = workspace:WaitForChild('Maps'):WaitForChild('1492 map');

        (function()
            _ScrollingFrame2:ClearAllChildren()

            local v122 = __1492map
            local v123, v124, v125 = pairs(v122:GetChildren())
            local v126 = 0

            while true do
                local u127

                v125, u127 = v123(v124, v125)

                if v125 == nil then
                    break
                end

                local _TextButton6 = Instance.new('TextButton')

                _TextButton6.Size = UDim2.new(1, 0, 0, _TouchEnabled and 30 or 35)
                _TextButton6.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
                _TextButton6.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextButton6.Font = Enum.Font.Gotham
                _TextButton6.TextSize = _TouchEnabled and 14 or 16
                _TextButton6.Text = u127.Name
                _TextButton6.ZIndex = 2
                _TextButton6.Parent = _ScrollingFrame2

                local _UICorner10 = Instance.new('UICorner')

                _UICorner10.CornerRadius = UDim.new(0, 6)
                _UICorner10.Parent = _TextButton6

                _TextButton6.MouseEnter:Connect(function()
                    _TextButton6.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
                end)
                _TextButton6.MouseLeave:Connect(function()
                    _TextButton6.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
                end)
                _TextButton6.MouseButton1Click:Connect(function()
                    u118(u127)
                end)

                v126 = v126 + (_TouchEnabled and 35 or 40)
            end

            _ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, v126)
        end)()

        local v130 = {
            {
                Name = 'Red',
                Color = Color3.fromRGB(255, 0, 0),
            },
            {
                Name = 'Blue',
                Color = Color3.fromRGB(0, 0, 255),
            },
            {
                Name = 'Green',
                Color = Color3.fromRGB(0, 255, 0),
            },
            {
                Name = 'Yellow',
                Color = Color3.fromRGB(255, 255, 0),
            },
            {
                Name = 'White',
                Color = Color3.fromRGB(255, 255, 255),
            },
            {
                Name = 'Black',
                Color = Color3.fromRGB(0, 0, 0),
            },
            {
                Name = 'Gray',
                Color = Color3.fromRGB(128, 128, 128),
            },
        }
        local u131 = Color3.fromRGB(255, 255, 255)
        local _TextLabel4 = Instance.new('TextLabel')

        _TextLabel4.Size = UDim2.new(0, v94 - 30, 0, 35)
        _TextLabel4.Position = UDim2.new(0, 15, 0, _TouchEnabled and 250 or 350)
        _TextLabel4.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        _TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel4.Font = Enum.Font.Gotham
        _TextLabel4.TextSize = _TouchEnabled and 14 or 16
        _TextLabel4.Text = 'Selected Color: White'
        _TextLabel4.ZIndex = 2
        _TextLabel4.Parent = _Frame2

        local _UICorner11 = Instance.new('UICorner')

        _UICorner11.CornerRadius = UDim.new(0, 6)
        _UICorner11.Parent = _TextLabel4

        local v134, v135, v136 = pairs(v130)
        local u137 = __1492map
        local u138 = u110
        local u139 = u116
        local u140 = {}

        while true do
            local u141

            v136, u141 = v134(v135, v136)

            if v136 == nil then
                break
            end

            local _TextButton7 = Instance.new('TextButton')

            _TextButton7.Size = UDim2.new(0, _TouchEnabled and 40 or 50, 0, _TouchEnabled and 30 or 35)
            _TextButton7.Position = UDim2.new(0, 15 + (v136 - 1) * (_TouchEnabled and 50 or 60), 0, _TouchEnabled and 290 or 400)
            _TextButton7.BackgroundColor3 = u141.Color
            _TextButton7.Text = ''
            _TextButton7.ZIndex = 2
            _TextButton7.Parent = _Frame2

            local _UICorner12 = Instance.new('UICorner')

            _UICorner12.CornerRadius = UDim.new(0, 6)
            _UICorner12.Parent = _TextButton7

            _TextButton7.MouseButton1Click:Connect(function()
                u131 = u141.Color
                _TextLabel4.Text = 'Selected Color: ' .. u141.Name
            end)
            table.insert(u140, _TextButton7)
        end

        local function v150(p144, p145, p146, p147)
            local _TextButton8 = Instance.new('TextButton')

            _TextButton8.Size = UDim2.new(0, _TouchEnabled and 150 or 200, 0, _TouchEnabled and 35 or 40)
            _TextButton8.Position = UDim2.new(0, p145, 0, p146)
            _TextButton8.BackgroundColor3 = p147
            _TextButton8.Text = p144
            _TextButton8.Font = Enum.Font.GothamBold
            _TextButton8.TextSize = _TouchEnabled and 14 or 16
            _TextButton8.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextButton8.ZIndex = 2
            _TextButton8.Parent = _Frame2

            local _UICorner13 = Instance.new('UICorner')

            _UICorner13.CornerRadius = UDim.new(0, 6)
            _UICorner13.Parent = _TextButton8

            return _TextButton8
        end

        local _PaintAll2 = v150('Paint All', 15, _TouchEnabled and 330 or 450, Color3.fromRGB(80, 180, 80))
        local _UnselectAll2 = v150('Unselect All', _TouchEnabled and 170 or 235, _TouchEnabled and 330 or 450, Color3.fromRGB(180, 80, 80))
        local _SelectParts2 = v150('Select Parts', 15, _TouchEnabled and 380 or 510, Color3.fromRGB(80, 120, 200))
        local _AutoPaintOFF2 = v150('Auto Paint: OFF', _TouchEnabled and 170 or 235, _TouchEnabled and 380 or 510, Color3.fromRGB(100, 100, 180))
        local _TextBox2 = Instance.new('TextBox')

        _TextBox2.Size = UDim2.new(0, _TouchEnabled and 60 or 80, 0, _TouchEnabled and 30 or 35)
        _TextBox2.Position = UDim2.new(0, _TouchEnabled and 100 or 185, 0, _TouchEnabled and 420 or 570)
        _TextBox2.PlaceholderText = '0.05'
        _TextBox2.BackgroundColor3 = Color3.fromRGB(75, 75, 75)
        _TextBox2.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextBox2.Font = Enum.Font.Gotham
        _TextBox2.TextSize = _TouchEnabled and 14 or 16
        _TextBox2.ZIndex = 2
        _TextBox2.Parent = _Frame2

        local _UICorner14 = Instance.new('UICorner')

        _UICorner14.CornerRadius = UDim.new(0, 6)
        _UICorner14.Parent = _TextBox2

        local function u162()
            local _ServerControls2 = _LocalPlayer2:WaitForChild('Backpack'):WaitForChild('PaintBucket'):WaitForChild('Remotes'):WaitForChild('ServerControls')
            local v158, v159, v160 = pairs(u138)

            while true do
                local v161

                v160, v161 = v158(v159, v160)

                if v160 == nil then
                    break
                end

                v161.Color = u131

                _ServerControls2:InvokeServer('PaintPart', v161)
                task.wait(0.05)
            end
        end

        _PaintAll2.MouseButton1Click:Connect(u162)
        _UnselectAll2.MouseButton1Click:Connect(function()
            local v163, v164, v165 = pairs(u138)

            while true do
                local v166

                v165, v166 = v163(v164, v165)

                if v165 == nil then
                    break
                end

                u139(v165)
            end

            u138 = {}
        end)

        local u167 = false

        _SelectParts2.MouseButton1Click:Connect(function()
            u167 = not u167

            if u167 then
                _SelectParts2.Text = 'Selecting...'
                _SelectParts2.BackgroundColor3 = Color3.fromRGB(120, 180, 255)
            else
                _SelectParts2.Text = 'Select Parts'
                _SelectParts2.BackgroundColor3 = Color3.fromRGB(80, 120, 200)
            end
        end)

        local u168 = _LocalPlayer2:GetMouse()

        u168.Button1Down:Connect(function()
            if u167 then
                local _Target = u168.Target

                if _Target and _Target:IsDescendantOf(u137) then
                    u118(_Target)
                end
            end
        end)

        local u170 = false

        _AutoPaintOFF2.MouseButton1Click:Connect(function()
            u170 = not u170
            _AutoPaintOFF2.Text = u170 and 'Auto Paint: ON' or 'Auto Paint: OFF'
        end)
        spawn(function()
            while true do
                repeat
                    local v171 = tonumber(_TextBox2.Text) or 0.05

                    task.wait(v171)
                until u170

                u162()
            end
        end)
        _LocalPlayer2.CharacterAdded:Connect(function()
            task.wait(1)

            if not _PlayerGui2:FindFirstChild('KGuestCheatsJ_Hub') then
                _ScreenGui2.Parent = _PlayerGui2
            end
        end)

        local _Frame3 = Instance.new('Frame')

        _Frame3.Size = UDim2.new(0, 20, 0, 20)
        _Frame3.Position = UDim2.new(1, -20, 1, -20)
        _Frame3.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
        _Frame3.BorderSizePixel = 0
        _Frame3.ZIndex = 3
        _Frame3.Parent = _Frame2

        local _UICorner15 = Instance.new('UICorner')

        _UICorner15.CornerRadius = UDim.new(0, 4)
        _UICorner15.Parent = _Frame3

        local u174 = false
        local u175 = nil
        local u176 = nil

        _Frame3.InputBegan:Connect(function(p177)
            if p177.UserInputType == Enum.UserInputType.MouseButton1 then
                u174 = true
                u175 = _Frame2.Size
                u176 = p177.Position

                p177.Changed:Connect(function()
                    if p177.UserInputState == Enum.UserInputState.End then
                        u174 = false
                    end
                end)
            end
        end)
        _UserInputService2.InputChanged:Connect(function(p178)
            if u174 and p178.UserInputType == Enum.UserInputType.MouseMovement then
                local v179 = p178.Position - u176
                local v180 = math.max(200, u175.X.Offset + v179.X)
                local v181 = math.max(300, u175.Y.Offset + v179.Y)

                _Frame2.Size = UDim2.new(0, v180, 0, v181)
                _ScrollingFrame2.Size = UDim2.new(0, v180 - 30, _ScrollingFrame2.Size.Y.Scale, _ScrollingFrame2.Size.Y.Offset)
                _TextLabel4.Size = UDim2.new(0, v180 - 30, _TextLabel4.Size.Y.Scale, _TextLabel4.Size.Y.Offset)
                _TextBox2.Position = UDim2.new(0, v180 / 3, 0, _TextBox2.Position.Y.Offset)

                local v182, v183, v184 = pairs(u140)

                while true do
                    local v185

                    v184, v185 = v182(v183, v184)

                    if v184 == nil then
                        break
                    end

                    v185.Position = UDim2.new(0, 15 + (v184 - 1) * (_TouchEnabled and 50 or 60), 0, v185.Position.Y.Offset)
                end

                _PaintAll2.Position = UDim2.new(0, 15, 0, _PaintAll2.Position.Y.Offset)
                _UnselectAll2.Position = UDim2.new(0, v180 / 2, 0, _UnselectAll2.Position.Y.Offset)
                _SelectParts2.Position = UDim2.new(0, 15, 0, _SelectParts2.Position.Y.Offset)
                _AutoPaintOFF2.Position = UDim2.new(0, v180 / 2, 0, _AutoPaintOFF2.Position.Y.Offset)
                _Frame3.Position = UDim2.new(1, -20, 1, -20)
            end
        end)
    end,
})
v2:SetLibrary(v1)
v3:SetLibrary(v1)
v2:IgnoreThemeSettings()
v2:SetIgnoreIndexes({})
v3:SetFolder('FluentScriptHub')
v2:SetFolder('FluentScriptHub/specific-game')
v3:BuildInterfaceSection(v5.Settings)
v2:BuildConfigSection(v5.Settings)
v4:SelectTab(3)
v1:Notify({
    Title = 'KGuestCheatsJ',
    Content = 'The script has been Succesfully Loaded.',
    Duration = 10,
})
v2:LoadAutoloadConfig()
