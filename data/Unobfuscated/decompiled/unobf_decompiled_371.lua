
(function()
    game:GetService('StarterGui'):SetCore('SendNotification', {
        Title = 'Credits',
        Text = 'Made By Veux and qaid',
        Icon = 'rbxassetid://0',
    })
    wait(2)
end)();
(function()
    game:GetService('StarterGui'):SetCore('SendNotification', {
        Title = '// UPDATE  v2 \26//',
        Text = 'Detecting Paths...',
        Icon = 'rbxassetid://0',
    })
    wait(2)
end)()
wait(3)

local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _Frame2 = Instance.new('Frame')
local _TextLabel = Instance.new('TextLabel')

Instance.new('ScrollingFrame')
Instance.new('UIListLayout')

local _ImageButton = Instance.new('ImageButton')
local _TextButton = Instance.new('TextButton')
local _TextButton2 = Instance.new('TextButton')
local _TextButton3 = Instance.new('TextButton')
local _TextButton4 = Instance.new('TextButton')
local _TextButton5 = Instance.new('TextButton')
local _TextButton6 = Instance.new('TextButton')
local _UIStroke = Instance.new('UIStroke')
local _Frame3 = Instance.new('Frame')
local u14 = true

_ScreenGui.Parent = game:GetService('CoreGui')
_ScreenGui.Name = 'VFXLoggerGUI'
_Frame.Name = 'MainFrame'
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_Frame.BorderSizePixel = 1
_Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame.Size = UDim2.new(0, 300, 0, 400)
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.Position = UDim2.new(0.5, -55, 0.5, 0)

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 12)
_UICorner.Parent = _Frame
_Frame2.Name = 'TitleBar'
_Frame2.Parent = _Frame
_Frame2.BackgroundColor3 = Color3.fromRGB(245, 245, 245)
_Frame2.BorderSizePixel = 1
_Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame2.Size = UDim2.new(1, 0, 0, 40)
_TextLabel.Name = 'TitleText'
_TextLabel.Parent = _Frame2
_TextLabel.BackgroundTransparency = 1
_TextLabel.Size = UDim2.new(1, 0, 1, 0)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.Text = 'VEUX Logger [V2] Free Version'
_TextLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.TextSize = 16

local _ScrollingFrame = Instance.new('ScrollingFrame')

_ScrollingFrame.Name = 'ScrollingFrame'
_ScrollingFrame.Parent = _Frame
_ScrollingFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ScrollingFrame.BorderSizePixel = 1
_ScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ScrollingFrame.Position = UDim2.new(0, 5, 0, 70)
_ScrollingFrame.Size = UDim2.new(1, -10, 1, -50)
_ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
_ScrollingFrame.ScrollBarThickness = 5

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 12)
_UICorner2.Parent = _ScrollingFrame

local _UIListLayout = Instance.new('UIListLayout')

_UIListLayout.Parent = _ScrollingFrame
_UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
_UIListLayout.Padding = UDim.new(0, 5)

local v19 = _UIListLayout

_UIListLayout.GetPropertyChangedSignal(v19, 'AbsoluteContentSize'):Connect(function()
    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout.AbsoluteContentSize.Y)
end)

local _UICorner3 = Instance.new('UICorner')

_UICorner3.CornerRadius = UDim.new(0, 12)
_UICorner3.Parent = _ScrollingFrame
_ImageButton.Name = 'CloseIcon'
_ImageButton.Parent = _ScreenGui
_ImageButton.BackgroundTransparency = 1
_ImageButton.Size = UDim2.new(0, 40, 0, 40)
_ImageButton.Position = UDim2.new(0, 10, 0.5, 0)
_ImageButton.Image = 'rbxassetid://118787860753936'
_ImageButton.ImageColor3 = Color3.fromRGB(255, 255, 255)

local u21 = false
local u22 = nil
local u23 = nil

_ImageButton.InputBegan:Connect(function(p24)
    if p24.UserInputType == Enum.UserInputType.MouseButton1 then
        u21 = true
        u22 = p24.Position
        u23 = _ImageButton.Position
    end
end)
_ImageButton.InputChanged:Connect(function(p25)
    if u21 and p25.UserInputType == Enum.UserInputType.MouseMovement then
        local v26 = p25.Position - u22

        _ImageButton.Position = UDim2.new(u23.X.Scale, u23.X.Offset + v26.X, u23.Y.Scale, u23.Y.Offset + v26.Y)
    end
end)
_ImageButton.InputEnded:Connect(function(p27)
    if p27.UserInputType == Enum.UserInputType.MouseButton1 then
        u21 = false
    end
end)
_ImageButton.MouseButton1Click:Connect(function()
    u14 = not u14
    _Frame.Visible = u14
end)

_TextButton.Name = 'MoreButton'
_TextButton.Parent = _Frame
_TextButton.Text = '\26\u{2699}\u{fe0f}'
_TextButton.Size = UDim2.new(0, 40, 0, 40)
_TextButton.Position = UDim2.new(1, -40, 0, -1)
_TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_Frame3.Parent = _Frame
_Frame3.BackgroundTransparency = 1
_Frame3.Size = UDim2.new(0, 300, 0, 100)
_Frame3.Position = UDim2.new(0, 0, 0, 60)
_Frame3.Visible = false

local _UICorner4 = Instance.new('UICorner')

_UICorner4.CornerRadius = UDim.new(0, 12)
_UICorner4.Parent = _Frame3

_TextButton.MouseButton1Click:Connect(function()
    _Frame3.Visible = not _Frame3.Visible
end)

_TextButton2.Name = 'VFXLoggerButton'
_TextButton2.Parent = _Frame3
_TextButton2.Text = 'VFX Logger: ON'
_TextButton2.Size = UDim2.new(0, 100, 0, 40)
_TextButton2.Position = UDim2.new(1, -105, 0, 0)
_TextButton2.BackgroundColor3 = Color3.fromRGB(245, 245, 245)
_TextButton3.Name = 'ResizeButton'
_TextButton3.Parent = _Frame3
_TextButton3.BackgroundColor3 = Color3.fromRGB(245, 245, 245)
_TextButton3.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton3.Size = UDim2.new(0, 100, 0, 40)
_TextButton3.Position = UDim2.new(1, -105, 0, 50)
_TextButton3.Text = 'Fullscreen'
_TextButton3.Font = Enum.Font.GothamBold
_TextButton3.TextSize = 14

local _Position = _Frame.Position

_TextButton3.MouseButton1Click:Connect(function()
    if _Frame.Size ~= UDim2.new(0, 300, 0, 400) then
        _Frame.Size = UDim2.new(0, 300, 0, 400)
        _Frame.Position = _Position
    else
        _Frame.Size = UDim2.new(0, 600, 0, 400)
        _Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    end
end)

local function u39(p30)
    if not _ScrollingFrame:FindFirstChild(p30) then
        local _TextButton7 = Instance.new('TextButton')

        _TextButton7.Name = p30
        _TextButton7.Parent = _ScrollingFrame
        _TextButton7.BackgroundColor3 = Color3.fromRGB(245, 245, 245)
        _TextButton7.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _TextButton7.Size = UDim2.new(1, -10, 0, 40)
        _TextButton7.Font = Enum.Font.GothamBold
        _TextButton7.Text = 'game.' .. p30
        _ScrollingFrame.Position = UDim2.new(0, 5, 0, 80)
        _TextButton7.TextColor3 = Color3.fromRGB(0, 0, 0)
        _TextButton7.TextSize = 14

        local _UICorner5 = Instance.new('UICorner')

        _UICorner5.CornerRadius = UDim.new(0, 12)
        _UICorner5.Parent = _TextButton7

        _TextButton7.MouseButton1Click:Connect(function()
            setclipboard('game.' .. p30)

            local v33 = game:FindFirstChild(p30)

            if v33 then
                local u34 = v33:Clone()

                u34.Parent = game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

                local v35, v36, v37 = ipairs(u34:GetChildren())

                while true do
                    local v38

                    v37, v38 = v35(v36, v37)

                    if v37 == nil then
                        break
                    end
                    if v38:IsA('ParticleEmitter') then
                        v38.Color = ColorSequence.new(Color3.fromRGB(0, 255, 255))

                        v38:Emit(15)

                        v38.Enabled = true
                    end
                end

                task.delay(5, function()
                    if u34 then
                        u34:Destroy()
                    end
                end)
            end
        end)
    end
end

(function()
    local v40, v41, v42 = ipairs(game:GetDescendants())

    while true do
        local u43

        v42, u43 = v40(v41, v42)

        if v42 == nil then
            break
        end
        if u43:IsA('Attachment') and u43:FindFirstChildOfClass('ParticleEmitter') then
            local v44, v45 = pcall(function()
                return u43:GetFullName()
            end)

            if v44 then
                u39(v45)
            end
        end
    end
end)()
game.DescendantAdded:Connect(function(p46)
    if p46:IsA('Attachment') and p46:FindFirstChildOfClass('ParticleEmitter') then
        local v47, v48 = pcall(function()
            return p46:GetFullName()
        end)

        if v47 then
            u39(v48)
        end
    end
end)

_Frame.Name = 'MainFrame'
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_Frame.BorderSizePixel = 1
_Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame.Size = UDim2.new(0, 300, 0, 400)
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.Position = UDim2.new(0.5, -40, 0.5, 0)

local _UICorner6 = Instance.new('UICorner')

_UICorner6.CornerRadius = UDim.new(0, 10)
_UICorner6.Parent = _Frame

local _UIStroke2 = Instance.new('UIStroke')

_UIStroke2.Thickness = 2
_UIStroke2.Color = Color3.fromRGB(0, 0, 0)
_UIStroke2.Parent = _Frame
_Frame2.Name = 'TitleBar'
_Frame2.Parent = _Frame
_Frame2.BackgroundColor3 = Color3.fromRGB(245, 245, 245)
_Frame2.BorderSizePixel = 1
_Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame2.Size = UDim2.new(1, 0, 0, 40)

local _UICorner7 = Instance.new('UICorner')

_UICorner7.CornerRadius = UDim.new(0, 5)
_UICorner7.Parent = _Frame2

local _UIStroke3 = Instance.new('UIStroke')

_UIStroke3.Thickness = 2
_UIStroke3.Color = Color3.fromRGB(0, 0, 0)
_UIStroke3.Parent = _Frame2
_TextLabel.Name = 'TitleText'
_TextLabel.Parent = _Frame2
_TextLabel.BackgroundTransparency = 1
_TextLabel.Size = UDim2.new(1, 0, 1, 0)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.Text = 'Veux Logger [V2](Free Version)'
_TextLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.TextSize = 16
_ScrollingFrame.Name = 'ScrollingFrame'
_ScrollingFrame.Parent = _Frame
_ScrollingFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ScrollingFrame.BorderSizePixel = 1
_ScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ScrollingFrame.Position = UDim2.new(0, 5, 0, 45)
_ScrollingFrame.Size = UDim2.new(1, -10, 1, -50)
_ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
_ScrollingFrame.ScrollBarThickness = 5

local _UICorner8 = Instance.new('UICorner')

_UICorner8.CornerRadius = UDim.new(0, 5)
_UICorner8.Parent = _ScrollingFrame

local _UIStroke4 = Instance.new('UIStroke')

_UIStroke4.Thickness = 2
_UIStroke4.Color = Color3.fromRGB(0, 0, 0)
_UIStroke4.Parent = _ScrollingFrame
_Frame3.Parent = _Frame
_Frame3.BackgroundTransparency = 1
_Frame3.Size = UDim2.new(0, 300, 0, 100)
_Frame3.Position = UDim2.new(0, 0, 0, 60)
_Frame3.Visible = false

local _UICorner9 = Instance.new('UICorner')

_UICorner9.CornerRadius = UDim.new(0, 5)
_UICorner9.Parent = _Frame3
_ImageButton.Name = 'CloseIcon'
_ImageButton.Parent = _ScreenGui
_ImageButton.BackgroundTransparency = 1
_ImageButton.Size = UDim2.new(0, 40, 0, 40)
_ImageButton.Position = UDim2.new(0, 10, 0.5, 0)
_ImageButton.Image = 'rbxassetid://118787860753936'
_ImageButton.ImageColor3 = Color3.fromRGB(255, 255, 255)

local _UICorner10 = Instance.new('UICorner')

_UICorner10.CornerRadius = UDim.new(0, 5)
_UICorner10.Parent = _ImageButton

local _UIStroke5 = Instance.new('UIStroke')

_UIStroke5.Thickness = 2
_UIStroke5.Color = Color3.fromRGB(0, 0, 0)
_UIStroke5.Parent = _ImageButton
_TextButton.Name = 'MoreButton'
_TextButton.Parent = _Frame
_TextButton.Text = '\26\u{2699}\u{fe0f}'
_TextButton.Size = UDim2.new(0, 40, 0, 40)
_TextButton.Position = UDim2.new(1, -40, 0, -1)
_TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)

local _UICorner11 = Instance.new('UICorner')

_UICorner11.CornerRadius = UDim.new(0, 5)
_UICorner11.Parent = _TextButton
_TextButton3.Name = 'ResizeButton'
_TextButton3.Parent = _Frame3
_TextButton3.BackgroundColor3 = Color3.fromRGB(245, 245, 245)
_TextButton3.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton3.Size = UDim2.new(0, 100, 0, 40)
_TextButton3.Position = UDim2.new(1, -105, 0, 50)
_TextButton3.Text = 'Fullscreen'
_TextButton3.Font = Enum.Font.SourceSans
_TextButton3.TextSize = 14

local _UICorner12 = Instance.new('UICorner')

_UICorner12.CornerRadius = UDim.new(0, 5)
_UICorner12.Parent = _TextButton3

local u60 = nil

local function u78()
    u60 = Instance.new('ScreenGui')
    u60.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')

    local _Frame4 = Instance.new('Frame')

    _Frame4.Size = UDim2.new(0, 250, 0, 150)
    _Frame4.Position = UDim2.new(1, -255, 0.35, -75)
    _Frame4.BackgroundColor3 = Color3.new(1, 1, 1)
    _Frame4.BorderSizePixel = 2
    _Frame4.BorderColor3 = Color3.new(0, 0, 0)
    _Frame4.Parent = u60

    local _TextBox = Instance.new('TextBox')

    _TextBox.Size = UDim2.new(0.9, 0, 0.3, 0)
    _TextBox.Position = UDim2.new(0.05, 0, 0.1, 0)
    _TextBox.BackgroundColor3 = Color3.new(1, 1, 1)
    _TextBox.BorderSizePixel = 2
    _TextBox.BorderColor3 = Color3.new(0, 0, 0)
    _TextBox.Text = 'Enter Code Here'
    _TextBox.Parent = _Frame4

    local _TextButton8 = Instance.new('TextButton')

    _TextButton8.Size = UDim2.new(0.4, -5, 0.2, 0)
    _TextButton8.Position = UDim2.new(0.05, 0, 0.5, 0)
    _TextButton8.BackgroundColor3 = Color3.new(1, 1, 1)
    _TextButton8.BorderSizePixel = 2
    _TextButton8.BorderColor3 = Color3.new(0, 0, 0)
    _TextButton8.Text = 'Run'
    _TextButton8.Parent = _Frame4

    local _TextButton9 = Instance.new('TextButton')

    _TextButton9.Size = UDim2.new(0.4, -5, 0.2, 0)
    _TextButton9.Position = UDim2.new(0.55, 0, 0.5, 0)
    _TextButton9.BackgroundColor3 = Color3.new(1, 1, 1)
    _TextButton9.BorderSizePixel = 2
    _TextButton9.BorderColor3 = Color3.new(0, 0, 0)
    _TextButton9.Text = 'Generate Script'
    _TextButton9.Parent = _Frame4

    local function u66(p65)
        return '\r\nlocal Test = ' .. p65 .. '\r\n\r\nlocal test = Test:Clone()\r\ntest.Parent = game.Players.LocalPlayer.Character:WaitForChild("HumanoidRootPart")\r\n\r\nfor _, child in ipairs(test:GetChildren()) do\r\n    if child:IsA("ParticleEmitter") then\r\n        child:Emit(15)\r\n        child.Enabled = true\r\n    end\r\nend\r\n'
    end

    local u67 = nil

    _TextButton8.MouseButton1Click:Connect(function()
        if _TextButton8.Text ~= 'Run' then
            if _TextButton8.Text == 'Stop VFX' then
                if u67 then
                    u67:Destroy()

                    u67 = nil
                end

                _TextButton8.Text = 'Run'
            end
        else
            local u68 = nil
            local v69, v70 = pcall(function()
                u68 = loadstring('return ' .. _TextBox.Text)()
            end)

            if v69 and u68 then
                local v71 = u68

                u67 = u68.Clone(v71)
                u67.Parent = game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

                local v72 = u67
                local v73, v74, v75 = ipairs(v72:GetChildren())

                while true do
                    local v76

                    v75, v76 = v73(v74, v75)

                    if v75 == nil then
                        break
                    end
                    if v76:IsA('ParticleEmitter') then
                        v76:Emit(15)

                        v76.Enabled = true
                    end
                end

                _TextButton8.Text = 'Stop VFX'
            else
                warn('Error:', v70)
                game:GetService('StarterGui'):SetCore('SendNotification', {
                    Title = 'Error',
                    Text = 'Vfx is not working :(' .. (v70 or 'Invalid input'),
                    Icon = 'rbxassetid://1234567890',
                })
            end
        end
    end)
    _TextButton9.MouseButton1Click:Connect(function()
        local v77 = u66(_TextBox.Text)

        setclipboard(v77)
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = '\26',
            Text = 'Copied your generated Script \26',
            Icon = 'rbxassetid://1234567890',
        })
        print('Script copied to clipboard!')
    end)
end

_TextButton2.MouseButton1Click:Connect(function()
    if u60 then
        u60.Enabled = not u60.Enabled
    else
        u78()
    end
end)

_TextButton2.Name = 'VFXLoggerButton'
_TextButton2.Parent = _Frame3
_TextButton2.Text = 'VFX Run'
_TextButton2.Size = UDim2.new(0, 100, 0, 40)
_TextButton2.Position = UDim2.new(1, -105, 0, 0)
_TextButton2.BackgroundColor3 = Color3.fromRGB(245, 245, 245)

local _UICorner13 = Instance.new('UICorner')

_UICorner13.CornerRadius = UDim.new(0, 5)
_UICorner13.Parent = _TextButton2
_TextButton4.Name = 'imma touch u'
_TextButton4.Parent = _Frame3
_TextButton4.Text = 'Vfx Stealer'
_TextButton4.Size = UDim2.new(0, 100, 0, 40)
_TextButton4.Position = UDim2.new(1, -105, 0, 100)
_TextButton4.BackgroundColor3 = Color3.fromRGB(245, 245, 245)

local _UICorner14 = Instance.new('UICorner')

_UICorner14.CornerRadius = UDim.new(0, 5)
_UICorner14.Parent = _TextButton4

local _PlayerGui = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')
local _ScreenGui2 = Instance.new('ScreenGui')

_ScreenGui2.Parent = _PlayerGui

local _Frame5 = Instance.new('Frame')

_Frame5.Size = UDim2.new(0.3, 0, 0.5, 0)
_Frame5.Position = UDim2.new(0.7, 0, 0.13, 0)
_Frame5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_Frame5.BorderSizePixel = 2
_Frame5.Visible = false
_Frame5.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame5.Parent = _ScreenGui2

local _UICorner15 = Instance.new('UICorner')

_UICorner15.CornerRadius = UDim.new(0.1, 0)
_UICorner15.Parent = _Frame5

local _TextBox2 = Instance.new('TextBox')

_TextBox2.Size = UDim2.new(0.8, 0, 0.2, 0)
_TextBox2.Position = UDim2.new(0.1, 0, 0.2, 0)
_TextBox2.Text = 'Enter ur path'
_TextBox2.TextColor3 = Color3.fromRGB(250, 250, 250)
_TextBox2.BackgroundTransparency = 0.3
_TextBox2.Parent = _Frame5

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(0.8, 0, 0.2, 0)
_TextLabel2.Position = UDim2.new(0.1, 0, 0.8, 0)
_TextLabel2.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
_TextLabel2.Text = 'Ui Made by - Veux and 6euros '
_TextLabel2.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel2.TextSize = 10
_TextLabel2.Font = Enum.Font.Bangers
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Parent = _Frame5

local _TextButton10 = Instance.new('TextButton')

_TextButton10.Size = UDim2.new(0.8, 0, 0.2, 0)
_TextButton10.Position = UDim2.new(0.1, 0, 0.5, 0)
_TextButton10.Text = 'Run generate \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}'
_TextButton10.BackgroundColor3 = Color3.fromRGB(250, 235, 215)
_TextButton10.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton10.Parent = _Frame5

_TextButton10.MouseButton1Click:Connect(function()
    local _Text = _TextBox2.Text

    if _Text and _Text ~= '' then
        local v89 = string.gsub(_Text, '^game%.ReplicatedStorage%.', '')
        local _ReplicatedStorage = game:GetService('ReplicatedStorage')
        local v91, v92, v93 = string.gmatch(v89, '[^%.]+')

        while true do
            v93 = v91(v92, v93)

            if v93 == nil then
                break
            end

            _ReplicatedStorage = _ReplicatedStorage:FindFirstChild(v93)

            if not _ReplicatedStorage then
                warn('Invalid VFX path: ' .. v89)

                return
            end
        end

        local function u105(p94)
            if typeof(p94) ~= 'Color3' then
                if typeof(p94) ~= 'Vector2' then
                    if typeof(p94) ~= 'NumberRange' then
                        if typeof(p94) ~= 'NumberSequence' then
                            if typeof(p94) ~= 'ColorSequence' then
                                if typeof(p94) ~= 'Vector3' then
                                    if typeof(p94) ~= 'boolean' then
                                        if typeof(p94) ~= 'number' then
                                            if typeof(p94) ~= 'string' then
                                                if typeof(p94) ~= 'EnumItem' then
                                                    return tostring(p94)
                                                else
                                                    return tostring(p94)
                                                end
                                            else
                                                return string.format('"%s"', p94)
                                            end
                                        else
                                            return tostring(p94)
                                        end
                                    else
                                        return tostring(p94)
                                    end
                                else
                                    return string.format('Vector3.new(%f, %f, %f)', p94.X, p94.Y, p94.Z)
                                end
                            else
                                local v95, v96, v97 = ipairs(p94.Keypoints)
                                local v98 = {}

                                while true do
                                    local v99

                                    v97, v99 = v95(v96, v97)

                                    if v97 == nil then
                                        break
                                    end

                                    table.insert(v98, string.format('ColorSequenceKeypoint.new(%f, Color3.new(%f, %f, %f))', v99.Time, v99.Value.R, v99.Value.G, v99.Value.B))
                                end

                                return 'ColorSequence.new({' .. table.concat(v98, ', ') .. '})'
                            end
                        else
                            local v100, v101, v102 = ipairs(p94.Keypoints)
                            local v103 = {}

                            while true do
                                local v104

                                v102, v104 = v100(v101, v102)

                                if v102 == nil then
                                    break
                                end

                                table.insert(v103, string.format('NumberSequenceKeypoint.new(%f, %f)', v104.Time, v104.Value))
                            end

                            return 'NumberSequence.new({' .. table.concat(v103, ', ') .. '})'
                        end
                    else
                        return string.format('NumberRange.new(%f, %f)', p94.Min, p94.Max)
                    end
                else
                    return string.format('Vector2.new(%f, %f)', p94.X, p94.Y)
                end
            else
                return string.format('Color3.new(%f, %f, %f)', p94.R, p94.G, p94.B)
            end
        end
        local function u114(p106)
            local v107, v108, v109 = ipairs({
                'Acceleration',
                'Brightness',
                'Color',
                'Drag',
                'EmissionDirection',
                'Enabled',
                'FlipbookFramerate',
                'FlipbookIncompatible',
                'FlipbookLayout',
                'FlipbookMode',
                'FlipbookStartRandom',
                'Lifetime',
                'LightEmission',
                'LightInfluence',
                'LockedToPart',
                'Orientation',
                'Rate',
                'RotSpeed',
                'Rotation',
                'Shape',
                'ShapeInOut',
                'ShapePartial',
                'ShapeStyle',
                'Size',
                'Speed',
                'SpreadAngle',
                'Squash',
                'Texture',
                'TimeScale',
                'Transparency',
                'VelocityInheritance',
                'ZOffset',
                'CastShadows',
                'SpreadAngleMax',
                'Visibility',
                'WindInfluence',
                'VelocitySpread',
                'StartSize',
                'StartSpeed',
                'StartTransparency',
                'StartSquash',
                'StartRotation',
                'StartColor',
                'SizeVariation',
                'RotationVariation',
                'RollbackSetting',
                'ParticleThickness',
                'MaxParticles',
                'ForceResample',
                'EmitterSize',
                'EmitterShape',
                'EmitterRotation',
                'EmitterRadius',
                'EmitterOffset',
                'EmitterMaterial',
                'EmitterLifetime',
                'EmitterHeight',
                'EmitterDirection',
                'CustomEmitterSettings',
                'BurstMode',
                'BurstLifetime',
                'BurstCount',
            })
            local v110 = {}

            while true do
                local u111

                v109, u111 = v107(v108, v109)

                if v109 == nil then
                    break
                end

                local v112, v113 = pcall(function()
                    return p106[u111]
                end)

                if v112 then
                    v110[u111] = u105(v113)
                end
            end

            return v110
        end
        local function u116(p115)
            return p115:IsA('GuiObject') or p115:IsA('UIComponent') or (p115:IsA('LayerCollector') or p115:IsA('UIBase'))
        end
        local function u126(p117, p118, p119)
            local v120 = p118 or {}
            local v121 = p119 or p117:GetFullName()

            if u116(p117) then
                return v120
            end
            if p117:IsA('ParticleEmitter') then
                v120[p117:GetFullName():gsub(v121 .. '.', '')] = u114(p117)
            end

            local v122, v123, v124 = ipairs(p117:GetChildren())

            while true do
                local v125

                v124, v125 = v122(v123, v124)

                if v124 == nil then
                    break
                end

                u126(v125, v120, v121)
            end

            return v120
        end

        local v127 = u126(_ReplicatedStorage)
        local v128, v129, v130 = pairs(v127)
        local v131 = '\r\n        local Players = game:GetService("Players")\r\n        local RunService = game:GetService("RunService")\r\n\r\n        if not RunService:IsClient() then return end\r\n\r\n        local player = Players.LocalPlayer\r\n        local character = player.Character or player.CharacterAdded:Wait()\r\n        local humanoidRootPart = character:WaitForChild("HumanoidRootPart")\r\n\r\n        local effectPart = Instance.new("Part")\r\n        effectPart.Anchored = true\r\n        effectPart.CanCollide = false\r\n        effectPart.Transparency = 1\r\n        effectPart.Parent = workspace\r\n\r\n        local forward = humanoidRootPart.CFrame.LookVector\r\n        local effectCFrame = CFrame.new(\r\n            humanoidRootPart.Position + (forward * 5),\r\n            humanoidRootPart.Position + (forward * 5) + forward\r\n        )\r\n        effectPart.CFrame = effectCFrame\r\n\r\n        local function createFolderPath(parent, path)\r\n            if not path or path == "" then return parent end\r\n            \r\n            local current = parent\r\n            for _, name in ipairs(string.split(path, ".")) do\r\n                local existing = current:FindFirstChild(name)\r\n                if not existing then\r\n                    local new = Instance.new("Folder")\r\n                    new.Name = name\r\n                    new.Parent = current\r\n                    current = new\r\n                else\r\n                    current = existing\r\n                end\r\n            end\r\n            return current\r\n        end\r\n\r\n        local particles = {}\r\n    '

        while true do
            local v132

            v130, v132 = v128(v129, v130)

            if v130 == nil then
                break
            end

            local v133, _ = v130:match('(.-)%.?([^%.]+)$')
            local v134 = v131 .. string.format('\r\n            do\r\n                local particle = Instance.new("ParticleEmitter")\r\n                local parent = effectPart\r\n        ')

            if v133 and v133 ~= '' then
                v134 = v134 .. string.format('\r\n                parent = createFolderPath(effectPart, %q)\r\n            ', v133)
            end

            local v135, v136, v137 = pairs(v132)

            while true do
                local v138

                v137, v138 = v135(v136, v137)

                if v137 == nil then
                    break
                end

                v134 = v134 .. string.format('                particle.%s = %s\n', v137, v138)
            end

            v131 = v134 .. '\r\n                particle.Parent = parent\r\n                table.insert(particles, particle)\r\n            end\r\n        '
        end

        local v139 = v131 .. '\r\n        for _, particle in ipairs(particles) do\r\n            particle.Enabled = true\r\n        end\r\n\r\n        local maxLifetime = 0\r\n        for _, particle in ipairs(particles) do\r\n            maxLifetime = math.max(maxLifetime, particle.Lifetime.Max)\r\n        end\r\n\r\n        task.wait(maxLifetime * 1.5)\r\n\r\n        for _, particle in ipairs(particles) do\r\n            particle.Enabled = false\r\n        end\r\n\r\n        task.wait(1)\r\n        effectPart:Destroy()\r\n    '

        setclipboard(v139)
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Information ',
            Text = 'Done generated + Copied! \u{2705}',
            Icon = 'rbxassetid://1234567890',
        })
    else
        warn('Please enter a VFX path!')
    end
end)
_TextButton4.MouseButton1Click:Connect(function()
    _Frame5.Visible = not _Frame5.Visible
end)

local _TextBox3 = Instance.new('TextBox')

_TextBox3.Name = 'SearchTextBox'
_TextBox3.Parent = _Frame
_TextBox3.Size = UDim2.new(0.8, 0, 0, 30)
_TextBox3.Position = UDim2.new(0.1, 0, 0, 45)
_TextBox3.BackgroundColor3 = Color3.fromRGB(245, 245, 245)
_TextBox3.BorderSizePixel = 1
_TextBox3.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextBox3.Text = ''
_TextBox3.PlaceholderText = 'Search...'
_TextBox3.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextBox3.TextSize = 14
_TextBox3.ClearTextOnFocus = false

local _UICorner16 = Instance.new('UICorner')

_UICorner16.CornerRadius = UDim.new(0, 5)
_UICorner16.Parent = _TextBox3

local function u148(p142)
    local v143 = _ScrollingFrame
    local v144, v145, v146 = ipairs(v143:GetChildren())

    while true do
        local v147

        v146, v147 = v144(v145, v146)

        if v146 == nil then
            break
        end
        if v147:IsA('TextButton') then
            if p142 == '' or string.find(string.lower(v147.Text), string.lower(p142)) then
                v147.Visible = true
            else
                v147.Visible = false
            end
        end
    end
end

local v149 = _TextBox3

_TextBox3.GetPropertyChangedSignal(v149, 'Text'):Connect(function()
    u148(_TextBox3.Text)
end)

_TextButton5.Name = 'prooo'
_TextButton5.Parent = _Frame3
_TextButton5.Text = 'Premium Version \u{2604}'
_TextButton5.Size = UDim2.new(0, 100, 0, 40)
_TextButton5.Position = UDim2.new(1, -105, 0, 150)
_TextButton5.BackgroundColor3 = Color3.fromRGB(245, 245, 245)

local _UICorner17 = Instance.new('UICorner')

_UICorner17.CornerRadius = UDim.new(0, 5)
_UICorner17.Parent = _TextButton5
_UIStroke.Thickness = 2
_UIStroke.Color = Color3.fromRGB(255, 0, 0)

local _ScreenGui3 = Instance.new('ScreenGui')

_ScreenGui3.Parent = game.Players.LocalPlayer.PlayerGui
_ScreenGui3.Name = 'B'

local _Frame6 = Instance.new('Frame')

_Frame6.Parent = _ScreenGui3
_Frame6.Name = 'form'
_Frame6.BackgroundColor3 = Color3.fromRGB(242, 243, 243)
_Frame6.BorderSizePixel = 1
_Frame6.BorderColor3 = Color3.fromRGB(17, 17, 17)
_Frame6.Position = UDim2.new(0.2, 0, 0.1)
_Frame6.Size = UDim2.new(0.6, 0, 0.7)
_Frame6.Visible = false
_Frame6.Active = true
_Frame6.Draggable = true

local _TextButton11 = Instance.new('TextButton')

_TextButton11.Parent = _Frame6
_TextButton11.Size = UDim2.new(0.1, 0, 0.05, 0)
_TextButton11.Position = UDim2.new(-0.12, 0, 0, 0)
_TextButton11.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
_TextButton11.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton11.Text = 'X'
_TextButton11.Font = Enum.Font.SourceSansBold
_TextButton11.TextScaled = true

_TextButton11.MouseButton1Click:Connect(function()
    _Frame6.Visible = false
end)

local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Parent = _Frame6
_TextLabel3.Name = 'Title'
_TextLabel3.BackgroundColor3 = Color3.fromRGB(17, 17, 17)
_TextLabel3.Position = UDim2.new(0.2, 0, 0.05)
_TextLabel3.Size = UDim2.new(0.6, 0, 0.1, 0)
_TextLabel3.Font = Enum.Font.Cartoon
_TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.TextScaled = true
_TextLabel3.Text = 'Premium Version Of Vfx Logger'

local _UIStroke6 = Instance.new('UIStroke')

_UIStroke6.Thickness = 2
_UIStroke6.Color = Color3.fromRGB(255, 215, 0)
_UIStroke6.Parent = _TextLabel3

local _TextLabel4 = Instance.new('TextLabel')

_TextLabel4.Parent = _Frame6
_TextLabel4.Position = UDim2.new(0.2, 0, 0.2)
_TextLabel4.Size = UDim2.new(0.6, 0, 0.3, 0)
_TextLabel4.Font = Enum.Font.SourceSans
_TextLabel4.TextColor3 = Color3.fromRGB(17, 17, 17)
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.TextScaled = true
_TextLabel4.TextWrapped = true
_TextLabel4.Text = 'Cost - 1,500,000 Coins\nRequired - Premium Role\n\nBy Premium Version, you can unlock Custom VFX Maker and Local Player Running VFX Logging. Not only that, also auto Model Inserter  and Model early access to every version.'

local _TextLabel5 = Instance.new('TextLabel')

_TextLabel5.Parent = _Frame6
_TextLabel5.Position = UDim2.new(0.2, 0, 0.55)
_TextLabel5.Size = UDim2.new(0.6, 0, 0.2, 0)
_TextLabel5.Font = Enum.Font.SourceSansBold
_TextLabel5.TextColor3 = Color3.fromRGB(255, 85, 0)
_TextLabel5.BackgroundTransparency = 1
_TextLabel5.TextScaled = true
_TextLabel5.TextWrapped = true
_TextLabel5.Text = 'How to Get Coins?\n- Get it by typing the command /Spin in Discord and use /Balance to check your coins./nNote : If u Brought it Then u might have to wait/nSome Days'

_TextButton5.MouseButton1Click:Connect(function()
    _Frame6.Visible = not _Frame6.Visible
    _Frame.Visible = false
end)

_TextButton6.Name = 'u are Gay if u are watching This'
_TextButton6.Parent = _Frame3
_TextButton6.Text = 'Update Log \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}'
_TextButton6.Size = UDim2.new(0, 100, 0, 40)
_TextButton6.Position = UDim2.new(1, -105, 0, 200)
_TextButton6.BackgroundColor3 = Color3.fromRGB(245, 245, 245)

local _UICorner18 = Instance.new('UICorner')

_UICorner18.CornerRadius = UDim.new(0, 5)
_UICorner18.Parent = _TextButton6

local _ScreenGui4 = Instance.new('ScreenGui')

_ScreenGui4.Parent = game.Players.LocalPlayer.PlayerGui

local _Frame7 = Instance.new('Frame')

_Frame7.Size = UDim2.new(0, 400, 0, 300)
_Frame7.Position = UDim2.new(0.5, -200, 0.5, -150)
_Frame7.Visible = false
_Frame7.Parent = _ScreenGui4
_Frame7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)

local _Frame8 = Instance.new('Frame')

_Frame8.Size = UDim2.new(1, 0, 0, 40)
_Frame8.Position = UDim2.new(0, 0, 0, -40)
_Frame8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_Frame8.Parent = _Frame7

local _TextLabel6 = Instance.new('TextLabel')

_TextLabel6.Size = UDim2.new(1, 0, 1, 0)
_TextLabel6.Text = 'Update Log'
_TextLabel6.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel6.TextScaled = true
_TextLabel6.BackgroundTransparency = 1
_TextLabel6.Parent = _Frame8

local _TextLabel7 = Instance.new('TextLabel')

_TextLabel7.Size = UDim2.new(1, 0, 1, -40)
_TextLabel7.Position = UDim2.new(0, 0, 0, 40)
_TextLabel7.Text = 'Added Search Button and Vfx Stealer.. Pls no blaming For No so many features'
_TextLabel7.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel7.TextSize = 14
_TextLabel7.TextWrapped = true
_TextLabel7.BackgroundTransparency = 1
_TextLabel7.Parent = _Frame7

local _UICorner19 = Instance.new('UICorner')

_UICorner19.CornerRadius = UDim.new(0, 12)
_UICorner19.Parent = _Frame7

local _UIStroke7 = Instance.new('UIStroke')

_UIStroke7.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_UIStroke7.Color = Color3.fromRGB(0, 0, 0)
_UIStroke7.Thickness = 2
_UIStroke7.Parent = _Frame7

local _UICorner20 = Instance.new('UICorner')

_UICorner20.CornerRadius = UDim.new(0, 12)
_UICorner20.Parent = _Frame8

local _UIStroke8 = Instance.new('UIStroke')

_UIStroke8.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_UIStroke8.Color = Color3.fromRGB(0, 0, 0)
_UIStroke8.Thickness = 2
_UIStroke8.Parent = _Frame8

_TextButton6.MouseButton1Click:Connect(function()
    _Frame7.Visible = not _Frame7.Visible
end)

local v168 = 'https://discord.com/api/webhooks/1343557151032872990/CaBnuXogyxohUGmu45qQEUNo7cQDBKI6s0Gh3BAYP9vtoUsilRta8lXsnQwrylTGYdHx'
local v169 = request or http_request or (syn.request or fluxus.request)

if v169 then
    local v170 = {
        Url = v168,
        Method = 'POST',
        Headers = {
            ['Content-Type'] = 'application/json',
        },
        Body = game:GetService('HttpService'):JSONEncode({
            content = 'Someone Used Veux Logger/Vfx Logger [{EXECUTE LOGS}]',
        }),
    }
    local v171 = v169(v170)

    if v171 and v171.StatusCode == 204 then
        print('Thanks for using my script :)')
    else
        print('Failed to send message to Discord. Response: ' .. (v171.Body or 'No response body'))
    end
else
    print('HTTP requests are not supported.')
end
