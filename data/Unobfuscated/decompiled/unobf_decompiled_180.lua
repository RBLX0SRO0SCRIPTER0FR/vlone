
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')

local v2 = 70
local u3 = false

local function v42()
    local _UI = _ScreenGui:FindFirstChild('UI')

    if _UI and u3 then
        _UI:Destroy()

        u3 = false
    else
        print('Techno is powered by tx3xploit')
        print('Techno has been loaded successfully')
        game:GetService('RunService').RenderStepped:Connect(mb_schedcycle)
        game:GetService('HttpService')
        game:GetService('TextService')

        local _TweenService = game:GetService('TweenService')
        local _UserInputService = game:GetService('UserInputService')
        local _CoreGui = game:GetService('CoreGui')
        local _ = game:GetService('Players').LocalPlayer
        local u8 = clonefunction(setclipboard)
        local u9 = {}
        local u10 = {}
        local u11 = {}
        local u12 = {
            Themes = {
                Default = {
                    text = Color3.fromRGB(238, 238, 240),
                    muted = Color3.fromRGB(79, 79, 86),
                    background = Color3.fromRGB(25, 25, 25),
                    primary = Color3.fromRGB(15, 15, 15),
                    secondary = Color3.fromRGB(30, 30, 30),
                    accent = Color3.fromRGB(10, 10, 10),
                    stroke = Color3.fromRGB(50, 50, 50),
                    activeColor = Color3.fromRGB(104, 255, 160),
                    errorColor = Color3.fromRGB(255, 96, 96),
                },
                Purple = {
                    text = Color3.fromRGB(238, 238, 240),
                    muted = Color3.fromRGB(79, 79, 86),
                    background = Color3.fromRGB(30, 30, 45),
                    primary = Color3.fromRGB(40, 40, 60),
                    secondary = Color3.fromRGB(60, 60, 80),
                    accent = Color3.fromRGB(60, 60, 80),
                    stroke = Color3.fromRGB(60, 60, 80),
                    activeColor = Color3.fromRGB(96, 255, 150),
                    errorColor = Color3.fromRGB(255, 96, 96),
                },
                XDie = {
                    text = Color3.fromRGB(238, 238, 240),
                    muted = Color3.fromRGB(79, 79, 86),
                    background = Color3.fromRGB(0, 0, 0),
                    primary = Color3.fromRGB(18, 18, 18),
                    secondary = Color3.fromRGB(60, 60, 80),
                    accent = Color3.fromRGB(0, 0, 0),
                    stroke = Color3.fromRGB(60, 60, 60),
                    activeColor = Color3.fromRGB(40, 40, 60),
                    errorColor = Color3.fromRGB(255, 96, 96),
                },
            },
            SelectedTheme = 'Default',
        }
        local u13 = false

        function u9.Tween(_, p14, p15, p16)
            local v17 = _TweenService:Create(p14, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), p15)

            v17.Completed:Connect(p16 or function() end)
            v17:Play()
        end
        function u9.Draggable(_, p18)
            local u19 = nil
            local u20 = nil
            local u21 = nil
            local u22 = nil

            local function u25(p23)
                local v24 = p23.Position - u19

                p18.Position = UDim2.new(u20.X.Scale, u20.X.Offset + v24.X, u20.Y.Scale, u20.Y.Offset + v24.Y)
            end

            p18.InputBegan:Connect(function(p26)
                if p26.UserInputType == Enum.UserInputType.MouseButton1 or p26.UserInputType == Enum.UserInputType.Touch then
                    u21 = true
                    u19 = p26.Position
                    u20 = p18.Position

                    p26.Changed:Connect(function()
                        if p26.UserInputState == Enum.UserInputState.End then
                            u21 = false
                        end
                    end)
                end
            end)
            p18.InputChanged:Connect(function(p27)
                if p27.UserInputType == Enum.UserInputType.MouseMovement or p27.UserInputType == Enum.UserInputType.Touch then
                    u22 = p27
                end
            end)
            _UserInputService.InputChanged:Connect(function(p28)
                if p28 == u22 and u21 then
                    u25(p28)
                end
            end)
        end
        function u9.DestroyUI(_)
            if _CoreGui:FindFirstChild('TechnoCheat') == nil then
                if gethui():FindFirstChild('TechnoCheat') ~= nil then
                    gethui():FindFirstChild('TechnoCheat'):Destroy()
                end
            else
                _CoreGui:FindFirstChild('TechnoCheat'):Destroy()
            end
        end

        local v29 = u9

        u9.DestroyUI(v29)

        function u10.create(_, p30, p31)
            local v32 = Instance.new(p30)
            local v33 = next
            local v34 = nil

            while true do
                local v35

                v34, v35 = v33(p31, v34)

                if v34 == nil then
                    break
                end

                v32[v34] = v35
            end

            return v32
        end
        function u10.MakeGUI(_)
            u11.GUI = u10:create('ScreenGui', {
                DisplayOrder = 11,
                IgnoreGuiInset = true,
                Name = 'TechnoCheat',
                Parent = _CoreGui,
                ResetOnSpawn = false,
            })
            u11.Hide = u10:create('Frame', {
                Name = 'Toggle',
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.new(0.5, 0, 0, 0),
                BackgroundTransparency = 1,
                Parent = u11.GUI,
                BorderSizePixel = 0,
                Size = UDim2.new(0, 40, 1, 0),
            })
            u11.Main = u10:create('Frame', {
                Name = 'TechnoMain',
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Size = UDim2.new(0, 350, 0, 200),
                Parent = u11.GUI,
                BackgroundColor3 = u12.Themes[u12.SelectedTheme].background,
            })
            u11.ImageToggle = u10:create('ImageButton', {
                Name = 'ConsoleButton',
                Parent = u11.Hide,
                BackgroundTransparency = 0.2,
                AnchorPoint = Vector2.new(1, 0),
                BackgroundColor3 = Color3.fromRGB(45, 45, 45),
                BorderColor3 = Color3.fromRGB(0, 0, 0),
                BorderSizePixel = 0,
                Image = 'rbxassetid://15762452703',
                Position = UDim2.new(0, 0, 1, 0),
                Size = UDim2.new(0, 32, 0, 32),
            })

            u10:create('UICorner', {
                Parent = u11.Hide,
                CornerRadius = UDim.new(0, 5),
            })

            u11.TabContainer = u10:create('Frame', {
                Name = 'container',
                AnchorPoint = Vector2.new(1, 0),
                BorderSizePixel = 0,
                Position = UDim2.new(1, 0.5, 0, 0),
                Size = UDim2.new(1, -121, 1, 0),
                BackgroundColor3 = u12.Themes[u12.SelectedTheme].primary,
                BackgroundTransparency = 0.5,
                Parent = u11.Main,
            })

            u10:create('UIStroke', {
                Color = u12.Themes[u12.SelectedTheme].stroke,
                Thickness = 1,
                Parent = u11.TabContainer,
            })
            u10:create('UIPadding', {
                PaddingTop = UDim.new(0, 1),
                PaddingBottom = UDim.new(0, 1),
                PaddingLeft = UDim.new(0, 1),
                PaddingRight = UDim.new(0, 1),
                Parent = u11.TabContainer,
            })
            u10:create('UIStroke', {
                Color = u12.Themes[u12.SelectedTheme].stroke,
                Thickness = 1,
                Parent = u11.Main,
            })
            u9:Draggable(u11.Main)
            u11.ImageToggle.MouseButton1Up:Connect(function()
                if u13 then
                    u11.Main.Enabled = false
                else
                    u11.Main.Enabled = true
                end

                u13 = not u13
            end)

            u11.Navigation = u10:create('Frame', {
                Name = 'navigation',
                BorderSizePixel = 0,
                Position = UDim2.new(0, 0, 0, 0),
                Size = UDim2.new(0, 120, 1, 0),
                BackgroundColor3 = u12.Themes[u12.SelectedTheme].primary,
                BackgroundTransparency = 0.5,
                Parent = u11.Main,
            })
            u11.Holder = u10:create('ScrollingFrame', {
                Name = 'Holder',
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Position = UDim2.new(0, 0, 0, 42),
                Size = UDim2.new(1, 0, 1, -43),
                ClipsDescendants = true,
                ScrollBarThickness = 0,
                Parent = u11.Navigation,
            })
            u11.Executor = u10:create('Frame', {
                Name = 'Executor',
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, 40),
                BackgroundColor3 = u12.Themes[u12.SelectedTheme].primary,
                BackgroundTransparency = 1,
                Parent = u11.Navigation,
            })

            u10:create('Frame', {
                Name = 'line',
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0, 1),
                Size = UDim2.new(1, 0, 0, 1),
                Position = UDim2.new(0, 0, 1, 0),
                Parent = u11.Executor,
                BackgroundColor3 = u12.Themes[u12.SelectedTheme].stroke,
            })
            u10:create('TextLabel', {
                Name = 'Title',
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, -5),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamBlack,
                TextColor3 = u12.Themes[u12.SelectedTheme].text,
                TextSize = 15,
                Text = 'Techno',
                Parent = u11.Executor,
            })
            u10:create('TextLabel', {
                Name = 'SubTitle',
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 6),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamBold,
                TextColor3 = u12.Themes[u12.SelectedTheme].activeColor,
                TextSize = 10,
                Text = 'Executor',
                Parent = u11.Executor,
            })
            u10:create('UIPadding', {
                PaddingTop = UDim.new(0, 8),
                PaddingBottom = UDim.new(0, 8),
                Parent = u11.Holder,
            })
            u10:create('UIListLayout', {
                Padding = UDim.new(0, 3),
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Parent = u11.Holder,
            })
            u10:create('UIStroke', {
                Color = u12.Themes[u12.SelectedTheme].stroke,
                Thickness = 1,
                Parent = u11.Navigation,
            })

            u11.TabContent = u10:create('Frame', {
                Name = 'Colokoy',
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 1, 0),
                BorderSizePixel = 0,
                Parent = u11.TabContainer,
                Visible = true,
            })

            u10:create('UIPadding', {
                PaddingTop = UDim.new(0, 10),
                PaddingBottom = UDim.new(0, 10),
                PaddingLeft = UDim.new(0, 10),
                PaddingRight = UDim.new(0, 10),
                Parent = u11.TabContent,
            })
            u10:create('UIListLayout', {
                Padding = UDim.new(0, 3),
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Parent = u11.TabContent,
            })

            u11.TextBox = u10:create('TextBox', {
                Name = 'TexyNox',
                TextColor3 = Color3.fromHex('b2b2b2'),
                TextSize = 11,
                TextTruncate = Enum.TextTruncate.AtEnd,
                TextWrap = true,
                TextWrapped = true,
                MultiLine = true,
                ClearTextOnFocus = false,
                FontFace = Font.new('rbxasset://fonts/families/Ubuntu.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                Size = UDim2.new(1, 0, 1, 0),
                AnchorPoint = Vector2.new(1, 0, 1, 0),
                Text = '',
                PlaceholderText = "print('hello, world')",
                BackgroundTransparency = 1,
                Parent = u11.TabContent,
            })
            u11.ExecuteButton = u10:create('Frame', {
                Name = 'ExecuteButton',
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, 30),
                BackgroundColor3 = u12.Themes[u12.SelectedTheme].primary,
                BackgroundTransparency = 0.5,
                Parent = u11.Holder,
            })
            u11.ExecuteLabel = u10:create('TextLabel', {
                Name = 'Title',
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamBold,
                TextColor3 = u12.Themes[u12.SelectedTheme].text,
                TextSize = 10,
                Text = 'Execute',
                TextXAlignment = Enum.TextXAlignment.Center,
                Parent = u11.ExecuteButton,
            })

            u10:create('UIStroke', {
                Name = 'Stroke',
                Color = u12.Themes[u12.SelectedTheme].stroke,
                Thickness = 0.6,
                Parent = u11.ExecuteButton,
            })
            u10:create('UIPadding', {
                PaddingRight = UDim.new(0, 5),
                PaddingLeft = UDim.new(0, 5),
                Parent = u11.Holder,
            })

            u11.CopyButton = u10:create('Frame', {
                Name = 'PasteButton',
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, 30),
                BackgroundColor3 = u12.Themes[u12.SelectedTheme].primary,
                BackgroundTransparency = 0.5,
                Parent = u11.Holder,
            })
            u11.CopyLabel = u10:create('TextLabel', {
                Name = 'Title',
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamBold,
                TextColor3 = u12.Themes[u12.SelectedTheme].text,
                TextSize = 10,
                Text = 'Copy',
                TextXAlignment = Enum.TextXAlignment.Center,
                Parent = u11.CopyButton,
            })

            u10:create('UIStroke', {
                Name = 'Stroke',
                Color = u12.Themes[u12.SelectedTheme].stroke,
                Thickness = 0.6,
                Parent = u11.CopyButton,
            })

            u11.ClearButton = u10:create('Frame', {
                Name = 'ClearButton',
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, 30),
                BackgroundColor3 = u12.Themes[u12.SelectedTheme].primary,
                BackgroundTransparency = 0.5,
                Parent = u11.Holder,
            })
            u11.ClearLabel = u10:create('TextLabel', {
                Name = 'Title',
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamBold,
                TextColor3 = u12.Themes[u12.SelectedTheme].text,
                TextSize = 10,
                Text = 'Clear',
                TextXAlignment = Enum.TextXAlignment.Center,
                Parent = u11.ClearButton,
            })

            u10:create('UIStroke', {
                Name = 'Stroke',
                Color = u12.Themes[u12.SelectedTheme].stroke,
                Thickness = 0.6,
                Parent = u11.ClearButton,
            })
            u11.ExecuteButton.InputBegan:Connect(function(p36)
                if p36.UserInputType == Enum.UserInputType.MouseButton1 or p36.UserInputType == Enum.UserInputType.Touch then
                    local _Text = u11.TextBox.Text

                    if _Text then
                        loadstring(_Text)()
                        u9:Tween(u11.ExecuteButton.Stroke, {
                            Color = u12.Themes[u12.SelectedTheme].activeColor,
                        })
                        wait(0.5)
                        u9:Tween(u11.ExecuteButton.Stroke, {
                            Color = u12.Themes[u12.SelectedTheme].stroke,
                        })
                    else
                        warn('No text')
                        u9:Tween(u11.ExecuteButton.Stroke, {
                            Color = u12.Themes[u12.SelectedTheme].errorColor,
                        })
                        wait(0.5)
                        u9:Tween(u11.ExecuteButton.Stroke, {
                            Color = u12.Themes[u12.SelectedTheme].stroke,
                        })
                    end
                end
            end)
            u11.CopyButton.InputBegan:Connect(function(p38)
                if p38.UserInputType == Enum.UserInputType.MouseButton1 or p38.UserInputType == Enum.UserInputType.Touch then
                    local _TextBox = u11.TextBox

                    if _TextBox.Text then
                        u8(_TextBox.Text)
                        u9:Tween(u11.CopyButton.Stroke, {
                            Color = u12.Themes[u12.SelectedTheme].activeColor,
                        })
                        wait(0.5)
                        u9:Tween(u11.CopyButton.Stroke, {
                            Color = u12.Themes[u12.SelectedTheme].stroke,
                        })
                    end
                end
            end)
            u11.ClearButton.InputBegan:Connect(function(p40)
                if p40.UserInputType == Enum.UserInputType.MouseButton1 or p40.UserInputType == Enum.UserInputType.Touch then
                    u11.TextBox.Text = ''

                    u9:Tween(u11.ClearButton.Stroke, {
                        Color = u12.Themes[u12.SelectedTheme].activeColor,
                    })
                    wait(0.5)
                    u9:Tween(u11.ClearButton.Stroke, {
                        Color = u12.Themes[u12.SelectedTheme].stroke,
                    })
                end
            end)
        end

        local v41 = u10

        u10.MakeGUI(v41)

        ui.Parent = _ScreenGui
        u3 = true
    end
end

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, v2, 0, 60)
_TextButton.Position = UDim2.new(0.5, -v2 / 2, 0, 10)
_TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.Active = true
_TextButton.Draggable = true

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 15)
_UICorner.Parent = _TextButton

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 1, 0)
_TextLabel.Text = 'T'
_TextLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
_TextLabel.Font = Enum.Font.SourceSansBold
_TextLabel.TextSize = 36
_TextLabel.BackgroundTransparency = 1
_TextLabel.Parent = _TextButton
_TextButton.Parent = _ScreenGui

_TextButton.MouseButton1Click:Connect(v42)

_TextButton.Text = ''
