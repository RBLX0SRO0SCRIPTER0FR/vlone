
local _UserInputService = game:GetService('UserInputService')
local _TweenService = game:GetService('TweenService')
local _RunService = game:GetService('RunService')
local _LocalPlayer = game:GetService('Players').LocalPlayer
local u5 = _LocalPlayer:GetMouse()
local _HttpService = game:GetService('HttpService')
local u7 = {
    Elements = {},
    ThemeObjects = {},
    Connections = {},
    Flags = {},
    Themes = {
        Blue = {
            Main = Color3.fromRGB(24, 27, 40),
            Second = Color3.fromRGB(30, 33, 50),
            Stroke = Color3.fromRGB(45, 50, 75),
            Divider = Color3.fromRGB(45, 50, 75),
            Text = Color3.fromRGB(220, 230, 255),
            TextDark = Color3.fromRGB(150, 160, 200),
        },
    },
    SelectedTheme = 'Blue',
    Folder = nil,
    SaveCfg = false,
}
local u8 = {}

local function u10(p9)
    if u8[p9] == nil then
        return nil
    else
        return u8[p9]
    end
end

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'Orion'

if syn then
    syn.protect_gui(_ScreenGui)

    _ScreenGui.Parent = game.CoreGui
else
    _ScreenGui.Parent = gethui() or game.CoreGui
end
if gethui then
    local v12, v13, v14 = ipairs(gethui():GetChildren())

    while true do
        local v15, v16 = v12(v13, v14)

        if v15 == nil then
            break
        end

        v14 = v15

        if v16.Name == _ScreenGui.Name and v16 ~= _ScreenGui then
            v16:Destroy()
        end
    end
else
    local v17, v18, v19 = ipairs(game.CoreGui:GetChildren())

    while true do
        local v20, v21 = v17(v18, v19)

        if v20 == nil then
            break
        end

        v19 = v20

        if v21.Name == _ScreenGui.Name and v21 ~= _ScreenGui then
            v21:Destroy()
        end
    end
end

function u7.IsRunning(_)
    if gethui then
        return _ScreenGui.Parent == gethui()
    else
        return _ScreenGui.Parent == game:GetService('CoreGui')
    end
end

local function u25(p22, p23)
    if u7:IsRunning() then
        local v24 = p22:Connect(p23)

        table.insert(u7.Connections, v24)

        return v24
    end
end

task.spawn(function()
    while u7:IsRunning() do
        wait()
    end

    local v26 = next
    local _Connections = u7.Connections
    local v28 = nil

    while true do
        local v29

        v28, v29 = v26(_Connections, v28)

        if v28 == nil then
            break
        end

        v29:Disconnect()
    end
end)

local function u42(p30, p31)
    pcall(function()
        local u32 = false
        local u33 = nil
        local u34 = nil
        local u35 = nil

        p30.InputBegan:Connect(function(p36)
            if p36.UserInputType == Enum.UserInputType.MouseButton1 or p36.UserInputType == Enum.UserInputType.Touch then
                u32 = true
                u34 = p36.Position
                u35 = p31.Position

                p36.Changed:Connect(function()
                    if p36.UserInputState == Enum.UserInputState.End then
                        u32 = false
                    end
                end)
            end
        end)
        p30.InputChanged:Connect(function(p37)
            if p37.UserInputType == Enum.UserInputType.MouseMovement or p37.UserInputType == Enum.UserInputType.Touch then
                u33 = p37
            end
        end)
        _UserInputService.InputChanged:Connect(function(p38)
            if p38 == u33 and u32 then
                local v39 = p38.Position - u34
                local v40 = _TweenService
                local v41 = {
                    Position = UDim2.new(u35.X.Scale, u35.X.Offset + v39.X, u35.Y.Scale, u35.Y.Offset + v39.Y),
                }

                v40:Create(p31, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v41):Play()
            end
        end)
    end)
end
local function u55(p43, p44, p45)
    local v46 = Instance.new(p43)
    local v47 = next
    local v48 = p44 or {}
    local v49 = nil

    while true do
        local v50

        v49, v50 = v47(v48, v49)

        if v49 == nil then
            break
        end

        v46[v49] = v50
    end

    local v51 = next
    local v52 = p45 or {}
    local v53 = nil

    while true do
        local v54

        v53, v54 = v51(v52, v53)

        if v53 == nil then
            break
        end

        v54.Parent = v46
    end

    return v46
end
local function v58(p56, p57)
    u7.Elements[p56] = function(...)
        return p57(...)
    end
end
local function u60(p59, ...)
    return u7.Elements[p59](...)
end
local function u65(p61, p62)
    table.foreach(p62, function(p63, p64)
        p61[p63] = p64
    end)

    return p61
end
local function u69(p66, p67)
    table.foreach(p67, function(_, p68)
        p68.Parent = p66
    end)

    return p66
end
local function u73(p70, p71)
    local v72 = math.floor(p70 / p71 + math.sign(p70) * 0.5) * p71

    if v72 < 0 then
        v72 = v72 + p71
    end

    return v72
end
local function u75(p74)
    if p74:IsA('Frame') or p74:IsA('TextButton') then
        return 'BackgroundColor3'
    end
    if p74:IsA('ScrollingFrame') then
        return 'ScrollBarImageColor3'
    end
    if p74:IsA('UIStroke') then
        return 'Color'
    end
    if p74:IsA('TextLabel') or p74:IsA('TextBox') then
        return 'TextColor3'
    end
    if p74:IsA('ImageLabel') or p74:IsA('ImageButton') then
        return 'ImageColor3'
    end
end
local function u78(p76, p77)
    if not u7.ThemeObjects[p77] then
        u7.ThemeObjects[p77] = {}
    end

    table.insert(u7.ThemeObjects[p77], p76)

    p76[u75(p76)] = u7.Themes[u7.SelectedTheme][p77]

    return p76
end
local function u80(p79)
    return {
        R = p79.R * 255,
        G = p79.G * 255,
        B = p79.B * 255,
    }
end
local function u82(p81)
    return Color3.fromRGB(p81.R, p81.G, p81.B)
end
local function u87(p83)
    local v84 = _HttpService:JSONDecode(p83)

    table.foreach(v84, function(p85, p86)
        if u7.Flags[p85] then
            spawn(function()
                if u7.Flags[p85].Type ~= 'Colorpicker' then
                    u7.Flags[p85]:Set(p86)
                else
                    u7.Flags[p85]:Set(u82(p86))
                end
            end)
        else
            warn('Orion Library Config Loader - Could not find ', p85, p86)
        end
    end)
end
local function u95(p88)
    local v89, v90, v91 = pairs(u7.Flags)
    local v92 = {}

    while true do
        local v93

        v91, v93 = v89(v90, v91)

        if v91 == nil then
            break
        end
        if v93.Save then
            if v93.Type ~= 'Colorpicker' then
                v92[v91] = v93.Value
            else
                v92[v91] = u80(v93.Value)
            end
        end
    end

    local v94 = _HttpService

    writefile(u7.Folder .. '/' .. p88 .. '.txt', tostring(v94:JSONEncode(v92)))
end

local u96 = {
    Enum.UserInputType.MouseButton1,
    Enum.UserInputType.MouseButton2,
    Enum.UserInputType.MouseButton3,
}
local u97 = {
    Enum.KeyCode.Unknown,
    Enum.KeyCode.W,
    Enum.KeyCode.A,
    Enum.KeyCode.S,
    Enum.KeyCode.D,
    Enum.KeyCode.Up,
    Enum.KeyCode.Left,
    Enum.KeyCode.Down,
    Enum.KeyCode.Right,
    Enum.KeyCode.Slash,
    Enum.KeyCode.Tab,
    Enum.KeyCode.Backspace,
    Enum.KeyCode.Escape,
}

local function u103(p98, p99)
    local v100 = next
    local v101 = nil

    while true do
        local v102

        v101, v102 = v100(p98, v101)

        if v101 == nil then
            break
        end
        if v102 == p99 then
            return true
        end
    end
end

v58('Corner', function(p104, p105)
    return u55('UICorner', {
        CornerRadius = UDim.new(p104 or 0, p105 or 10),
    })
end)
v58('Stroke', function(p106, p107)
    return u55('UIStroke', {
        Color = p106 or Color3.fromRGB(255, 255, 255),
        Thickness = p107 or 1,
    })
end)
v58('List', function(p108, p109)
    return u55('UIListLayout', {
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(p108 or 0, p109 or 0),
    })
end)
v58('Padding', function(p110, p111, p112, p113)
    return u55('UIPadding', {
        PaddingBottom = UDim.new(0, p110 or 4),
        PaddingLeft = UDim.new(0, p111 or 4),
        PaddingRight = UDim.new(0, p112 or 4),
        PaddingTop = UDim.new(0, p113 or 4),
    })
end)
v58('TFrame', function()
    return u55('Frame', {BackgroundTransparency = 1})
end)
v58('Frame', function(p114)
    return u55('Frame', {
        BackgroundColor3 = p114 or Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
    })
end)
v58('RoundFrame', function(p115, p116, p117)
    return u55('Frame', {
        BackgroundColor3 = p115 or Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
    }, {
        u55('UICorner', {
            CornerRadius = UDim.new(p116, p117),
        }),
    })
end)
v58('Button', function()
    return u55('TextButton', {
        Text = '',
        AutoButtonColor = false,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
    })
end)
v58('ScrollFrame', function(p118, p119)
    return u55('ScrollingFrame', {
        BackgroundTransparency = 1,
        MidImage = 'rbxassetid://7445543667',
        BottomImage = 'rbxassetid://7445543667',
        TopImage = 'rbxassetid://7445543667',
        ScrollBarImageColor3 = p118,
        BorderSizePixel = 0,
        ScrollBarThickness = p119,
        CanvasSize = UDim2.new(0, 0, 0, 0),
    })
end)
v58('Image', function(p120)
    local _ImageLabel = u55('ImageLabel', {
        Image = p120,
        BackgroundTransparency = 1,
    })

    if u10(p120) ~= nil then
        _ImageLabel.Image = u10(p120)
    end

    return _ImageLabel
end)
v58('ImageButton', function(p122)
    return u55('ImageButton', {
        Image = p122,
        BackgroundTransparency = 1,
    })
end)
v58('Label', function(p123, p124, p125)
    return u55('TextLabel', {
        Text = p123 or '',
        TextColor3 = Color3.fromRGB(240, 240, 240),
        TextTransparency = p125 or 0,
        TextSize = p124 or 15,
        Font = Enum.Font.Gotham,
        RichText = true,
        BackgroundTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
end)

local u126 = u65(u69(u60('TFrame'), {
    u65(u60('List'), {
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
        Padding = UDim.new(0, 5),
    }),
}), {
    Position = UDim2.new(1, -25, 1, -25),
    Size = UDim2.new(0, 300, 1, -25),
    AnchorPoint = Vector2.new(1, 1),
    Parent = _ScreenGui,
})

function u7.MakeNotification(_, p127)
    spawn(function()
        p127.Name = p127.Name or 'Notification'
        p127.Content = p127.Content or 'Test'
        p127.Image = p127.Image or 'rbxassetid://4384403532'
        p127.Time = p127.Time or 15

        local v128 = u65(u60('TFrame'), {
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Parent = u126,
        })
        local v129 = u69(u65(u60('RoundFrame', Color3.fromRGB(24, 27, 40), 0, 10), {
            Parent = v128,
            Size = UDim2.new(1, 0, 0, 0),
            Position = UDim2.new(1, -55, 0, 0),
            BackgroundTransparency = 0,
            AutomaticSize = Enum.AutomaticSize.Y,
        }), {
            u60('Stroke', Color3.fromRGB(45, 50, 75), 1.2),
            u60('Padding', 12, 12, 12, 12),
            u65(u60('Image', p127.Image), {
                Size = UDim2.new(0, 20, 0, 20),
                ImageColor3 = Color3.fromRGB(220, 230, 255),
                Name = 'Icon',
            }),
            u65(u60('Label', p127.Name, 15), {
                Size = UDim2.new(1, -30, 0, 20),
                Position = UDim2.new(0, 30, 0, 0),
                Font = Enum.Font.GothamBold,
                Name = 'Title',
                TextColor3 = Color3.fromRGB(220, 230, 255),
            }),
            u65(u60('Label', p127.Content, 14), {
                Size = UDim2.new(1, 0, 0, 0),
                Position = UDim2.new(0, 0, 0, 25),
                Font = Enum.Font.GothamSemibold,
                Name = 'Content',
                AutomaticSize = Enum.AutomaticSize.Y,
                TextColor3 = Color3.fromRGB(150, 160, 200),
                TextWrapped = true,
            }),
        })

        _TweenService:Create(v129, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {
            Position = UDim2.new(0, 0, 0, 0),
        }):Play()
        wait(p127.Time - 0.88)
        _TweenService:Create(v129.Icon, TweenInfo.new(0.4, Enum.EasingStyle.Quint), {ImageTransparency = 1}):Play()
        _TweenService:Create(v129, TweenInfo.new(0.8, Enum.EasingStyle.Quint), {BackgroundTransparency = 0.6}):Play()
        wait(0.3)
        _TweenService:Create(v129.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Quint), {Transparency = 0.9}):Play()
        _TweenService:Create(v129.Title, TweenInfo.new(0.6, Enum.EasingStyle.Quint), {TextTransparency = 0.4}):Play()
        _TweenService:Create(v129.Content, TweenInfo.new(0.6, Enum.EasingStyle.Quint), {TextTransparency = 0.5}):Play()
        wait(0.05)
        v129:TweenPosition(UDim2.new(1, 20, 0, 0), 'In', 'Quint', 0.8, true)
        wait(1.35)
        v129:Destroy()
    end)
end
function u7.Init(_)
    if u7.SaveCfg then
        pcall(function()
            if isfile(u7.Folder .. '/' .. game.GameId .. '.txt') then
                u87(readfile(u7.Folder .. '/' .. game.GameId .. '.txt'))
                u7:MakeNotification({
                    Name = 'Configuration',
                    Content = 'Auto-loaded configuration for the game ' .. game.GameId .. '.',
                    Time = 5,
                })
            end
        end)
    end
end
function u7.MakeWindow(_, p130)
    local u131 = true
    local u132 = false
    local u133 = false
    local u134 = p130 or {}

    u134.Name = u134.Name or 'Solara Hub'
    u134.ConfigFolder = u134.ConfigFolder or u134.Name
    u134.SaveConfig = u134.SaveConfig or false
    u134.HidePremium = u134.HidePremium or false

    if u134.IntroEnabled == nil then
        u134.IntroEnabled = true
    end

    u134.IntroText = u134.IntroText or 'Solara Hub'
    u134.CloseCallback = u134.CloseCallback or function() end
    u134.ShowIcon = u134.ShowIcon or false
    u134.Icon = u134.Icon or 'rbxassetid://7734068321'
    u134.IntroIcon = u134.IntroIcon or 'rbxassetid://7734068321'
    u7.Folder = u134.ConfigFolder
    u7.SaveCfg = u134.SaveConfig

    if u134.SaveConfig and not isfolder(u134.ConfigFolder) then
        makefolder(u134.ConfigFolder)
    end

    local u135 = u78(u69(u65(u60('ScrollFrame', Color3.fromRGB(255, 255, 255), 4), {
        Size = UDim2.new(1, 0, 1, -50),
    }), {
        u60('List'),
        u60('Padding', 8, 0, 0, 8),
    }), 'Divider')

    u25(u135.UIListLayout:GetPropertyChangedSignal('AbsoluteContentSize'), function()
        u135.CanvasSize = UDim2.new(0, 0, 0, u135.UIListLayout.AbsoluteContentSize.Y + 16)
    end)

    local v136 = u69(u65(u60('Button'), {
        Size = UDim2.new(0.5, 0, 1, 0),
        Position = UDim2.new(0.5, 0, 0, 0),
        BackgroundTransparency = 1,
    }), {
        u78(u65(u60('Image', 'rbxassetid://7072725342'), {
            Position = UDim2.new(0, 9, 0, 6),
            Size = UDim2.new(0, 18, 0, 18),
        }), 'Text'),
    })
    local u137 = u69(u65(u60('Button'), {
        Size = UDim2.new(0.5, 0, 1, 0),
        BackgroundTransparency = 1,
    }), {
        u78(u65(u60('Image', 'rbxassetid://7072719338'), {
            Position = UDim2.new(0, 9, 0, 6),
            Size = UDim2.new(0, 18, 0, 18),
            Name = 'Ico',
        }), 'Text'),
    })
    local v138 = u65(u60('TFrame'), {
        Size = UDim2.new(1, 0, 0, 50),
    })
    local u139 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 10), {
        Size = UDim2.new(0, 150, 1, -50),
        Position = UDim2.new(0, 0, 0, 50),
    }), {
        u78(u65(u60('Frame'), {
            Size = UDim2.new(1, 0, 0, 10),
            Position = UDim2.new(0, 0, 0, 0),
        }), 'Second'),
        u78(u65(u60('Frame'), {
            Size = UDim2.new(0, 10, 1, 0),
            Position = UDim2.new(1, -10, 0, 0),
        }), 'Second'),
        u78(u65(u60('Frame'), {
            Size = UDim2.new(0, 1, 1, 0),
            Position = UDim2.new(1, -1, 0, 0),
        }), 'Stroke'),
        u135,
        u69(u65(u60('TFrame'), {
            Size = UDim2.new(1, 0, 0, 50),
            Position = UDim2.new(0, 0, 1, -50),
        }), {
            u78(u65(u60('Frame'), {
                Size = UDim2.new(1, 0, 0, 1),
            }), 'Stroke'),
            u78(u69(u65(u60('Frame'), {
                AnchorPoint = Vector2.new(0, 0.5),
                Size = UDim2.new(0, 32, 0, 32),
                Position = UDim2.new(0, 10, 0.5, 0),
            }), {
                u65(u60('Image', 'https://www.roblox.com/headshot-thumbnail/image?userId=' .. _LocalPlayer.UserId .. '&width=420&height=420&format=png'), {
                    Size = UDim2.new(1, 0, 1, 0),
                }),
                u78(u65(u60('Image', 'rbxassetid://4031889928'), {
                    Size = UDim2.new(1, 0, 1, 0),
                }), 'Second'),
                u60('Corner', 1),
            }), 'Divider'),
            u69(u65(u60('TFrame'), {
                AnchorPoint = Vector2.new(0, 0.5),
                Size = UDim2.new(0, 32, 0, 32),
                Position = UDim2.new(0, 10, 0.5, 0),
            }), {
                u78(u60('Stroke'), 'Stroke'),
                u60('Corner', 1),
            }),
            u78(u65(u60('Label', _LocalPlayer.DisplayName, u134.HidePremium and 14 or 13), {
                Size = UDim2.new(1, -60, 0, 13),
                Position = u134.HidePremium and UDim2.new(0, 50, 0, 19) or UDim2.new(0, 50, 0, 12),
                Font = Enum.Font.GothamBold,
                ClipsDescendants = true,
            }), 'Text'),
            u78(u65(u60('Label', '', 12), {
                Size = UDim2.new(1, -60, 0, 12),
                Position = UDim2.new(0, 50, 1, -25),
                Visible = not u134.HidePremium,
            }), 'TextDark'),
        }),
    }), 'Second')
    local u140 = u78(u65(u60('Label', u134.Name, 14), {
        Size = UDim2.new(1, -30, 2, 0),
        Position = UDim2.new(0, 25, 0, -24),
        Font = Enum.Font.GothamBlack,
        TextSize = 20,
    }), 'Text')
    local u141 = u78(u65(u60('Frame'), {
        Size = UDim2.new(1, 0, 0, 1),
        Position = UDim2.new(0, 0, 1, -1),
    }), 'Stroke')
    local u142 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 10), {
        Parent = _ScreenGui,
        Position = UDim2.new(0.5, -307, 0.5, -172),
        Size = UDim2.new(0, 615, 0, 344),
        ClipsDescendants = true,
    }), {
        u69(u65(u60('TFrame'), {
            Size = UDim2.new(1, 0, 0, 50),
            Name = 'TopBar',
        }), {
            u140,
            u141,
            u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 7), {
                Size = UDim2.new(0, 70, 0, 30),
                Position = UDim2.new(1, -90, 0, 10),
            }), {
                u78(u60('Stroke'), 'Stroke'),
                u78(u65(u60('Frame'), {
                    Size = UDim2.new(0, 1, 1, 0),
                    Position = UDim2.new(0.5, 0, 0, 0),
                }), 'Stroke'),
                v136,
                u137,
            }), 'Second'),
        }),
        v138,
        u139,
    }), 'Main')

    if u134.ShowIcon then
        u140.Position = UDim2.new(0, 50, 0, -24)
        u65(u60('Image', u134.Icon), {
            Size = UDim2.new(0, 20, 0, 20),
            Position = UDim2.new(0, 25, 0, 15),
        }).Parent = u142.TopBar
    end

    u42(v138, u142)
    u25(v136.MouseButton1Up, function()
        u142.Visible = false
        u133 = true

        u7:MakeNotification({
            Name = 'Interface Hidden',
            Content = 'Tap RightShift to reopen the interface',
            Time = 5,
        })
        u134.CloseCallback()
    end)
    u25(_UserInputService.InputBegan, function(p143)
        if p143.KeyCode == Enum.KeyCode.RightShift and u133 then
            u142.Visible = true
        end
    end)
    u25(u137.MouseButton1Up, function()
        if u132 then
            _TweenService:Create(u142, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Size = UDim2.new(0, 615, 0, 344),
            }):Play()

            u137.Ico.Image = 'rbxassetid://7072719338'

            wait(0.02)

            u142.ClipsDescendants = false
            u139.Visible = true
            u141.Visible = true
        else
            u142.ClipsDescendants = true
            u141.Visible = false
            u137.Ico.Image = 'rbxassetid://7072720870'

            _TweenService:Create(u142, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Size = UDim2.new(0, u140.TextBounds.X + 140, 0, 50),
            }):Play()
            wait(0.1)

            u139.Visible = false
        end

        u132 = not u132
    end)

    local function v146()
        u142.Visible = false

        local v144 = u65(u60('Image', u134.IntroIcon), {
            Parent = _ScreenGui,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.4, 0),
            Size = UDim2.new(0, 28, 0, 28),
            ImageColor3 = Color3.fromRGB(255, 255, 255),
            ImageTransparency = 1,
        })
        local v145 = u65(u60('Label', u134.IntroText, 14), {
            Parent = _ScreenGui,
            Size = UDim2.new(1, 0, 1, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 19, 0.5, 0),
            TextXAlignment = Enum.TextXAlignment.Center,
            Font = Enum.Font.GothamBold,
            TextTransparency = 1,
        })

        _TweenService:Create(v144, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ImageTransparency = 0,
            Position = UDim2.new(0.5, 0, 0.5, 0),
        }):Play()
        wait(0.8)
        _TweenService:Create(v144, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = UDim2.new(0.5, -(v145.TextBounds.X / 2), 0.5, 0),
        }):Play()
        wait(0.3)
        _TweenService:Create(v145, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()
        wait(2)
        _TweenService:Create(v145, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 1}):Play()

        u142.Visible = true

        v144:Destroy()
        v145:Destroy()
    end

    if u134.IntroEnabled then
        v146()
    end

    return {
        MakeTab = function(_, p147)
            local v148 = p147 or {}

            v148.Name = v148.Name or 'Tab'
            v148.Icon = v148.Icon or ''
            v148.PremiumOnly = v148.PremiumOnly or false

            local u149 = u69(u65(u60('Button'), {
                Size = UDim2.new(1, 0, 0, 30),
                Parent = u135,
            }), {
                u78(u65(u60('Image', v148.Icon), {
                    AnchorPoint = Vector2.new(0, 0.5),
                    Size = UDim2.new(0, 18, 0, 18),
                    Position = UDim2.new(0, 10, 0.5, 0),
                    ImageTransparency = 0.4,
                    Name = 'Ico',
                }), 'Text'),
                u78(u65(u60('Label', v148.Name, 14), {
                    Size = UDim2.new(1, -35, 1, 0),
                    Position = UDim2.new(0, 35, 0, 0),
                    Font = Enum.Font.GothamSemibold,
                    TextTransparency = 0.4,
                    Name = 'Title',
                }), 'Text'),
            })

            if u10(v148.Icon) ~= nil then
                u149.Ico.Image = u10(v148.Icon)
            end

            local u150 = u78(u69(u65(u60('ScrollFrame', Color3.fromRGB(255, 255, 255), 5), {
                Size = UDim2.new(1, -150, 1, -50),
                Position = UDim2.new(0, 150, 0, 50),
                Parent = u142,
                Visible = false,
                Name = 'ItemContainer',
            }), {
                u60('List', 0, 6),
                u60('Padding', 15, 10, 10, 15),
            }), 'Divider')

            u25(u150.UIListLayout:GetPropertyChangedSignal('AbsoluteContentSize'), function()
                u150.CanvasSize = UDim2.new(0, 0, 0, u150.UIListLayout.AbsoluteContentSize.Y + 30)
            end)

            if u131 then
                u131 = false
                u149.Ico.ImageTransparency = 0
                u149.Title.TextTransparency = 0
                u149.Title.Font = Enum.Font.GothamBlack
                u150.Visible = true
            end

            u25(u149.MouseButton1Click, function()
                local v151 = next
                local v152, v153 = u135:GetChildren()

                while true do
                    local v154

                    v153, v154 = v151(v152, v153)

                    if v153 == nil then
                        break
                    end
                    if v154:IsA('TextButton') then
                        v154.Title.Font = Enum.Font.GothamSemibold

                        _TweenService:Create(v154.Ico, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {ImageTransparency = 0.4}):Play()
                        _TweenService:Create(v154.Title, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {TextTransparency = 0.4}):Play()
                    end
                end

                local v155 = next
                local v156, v157 = u142:GetChildren()

                while true do
                    local v158

                    v157, v158 = v155(v156, v157)

                    if v157 == nil then
                        break
                    end
                    if v158.Name == 'ItemContainer' then
                        v158.Visible = false
                    end
                end

                _TweenService:Create(u149.Ico, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {ImageTransparency = 0}):Play()
                _TweenService:Create(u149.Title, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()

                u149.Title.Font = Enum.Font.GothamBlack
                u150.Visible = true
            end)

            local function u270(p159)
                return {
                    AddLabel = function(_, p160)
                        local u161 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 5), {
                            Size = UDim2.new(1, 0, 0, 30),
                            BackgroundTransparency = 0.7,
                            Parent = p159,
                        }), {
                            u78(u65(u60('Label', p160, 15), {
                                Size = UDim2.new(1, -12, 1, 0),
                                Position = UDim2.new(0, 12, 0, 0),
                                Font = Enum.Font.GothamBold,
                                Name = 'Content',
                            }), 'Text'),
                            u78(u60('Stroke'), 'Stroke'),
                        }), 'Second')

                        return {
                            Set = function(_, p162)
                                u161.Content.Text = p162
                            end,
                        }
                    end,
                    AddParagraph = function(_, p163, p164)
                        local u165 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 5), {
                            Size = UDim2.new(1, 0, 0, 30),
                            BackgroundTransparency = 0.7,
                            Parent = p159,
                        }), {
                            u78(u65(u60('Label', p163 or 'Text', 15), {
                                Size = UDim2.new(1, -12, 0, 14),
                                Position = UDim2.new(0, 12, 0, 10),
                                Font = Enum.Font.GothamBold,
                                Name = 'Title',
                            }), 'Text'),
                            u78(u65(u60('Label', '', 13), {
                                Size = UDim2.new(1, -24, 0, 0),
                                Position = UDim2.new(0, 12, 0, 26),
                                Font = Enum.Font.GothamSemibold,
                                Name = 'Content',
                                TextWrapped = true,
                            }), 'TextDark'),
                            u78(u60('Stroke'), 'Stroke'),
                        }), 'Second')

                        u25(u165.Content:GetPropertyChangedSignal('Text'), function()
                            u165.Content.Size = UDim2.new(1, -24, 0, u165.Content.TextBounds.Y)
                            u165.Size = UDim2.new(1, 0, 0, u165.Content.TextBounds.Y + 35)
                        end)

                        u165.Content.Text = p164 or 'Content'

                        return {
                            Set = function(_, p166)
                                u165.Content.Text = p166
                            end,
                        }
                    end,
                    AddButton = function(_, p167)
                        local u168 = p167 or {}

                        u168.Name = u168.Name or 'Button'
                        u168.Callback = u168.Callback or function() end
                        u168.Icon = u168.Icon or 'rbxassetid://3944703587'

                        local v169 = {}
                        local v170 = u65(u60('Button'), {
                            Size = UDim2.new(1, 0, 1, 0),
                        })
                        local u171 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 5), {
                            Size = UDim2.new(1, 0, 0, 33),
                            Parent = p159,
                        }), {
                            u78(u65(u60('Label', u168.Name, 15), {
                                Size = UDim2.new(1, -12, 1, 0),
                                Position = UDim2.new(0, 12, 0, 0),
                                Font = Enum.Font.GothamBold,
                                Name = 'Content',
                            }), 'Text'),
                            u78(u65(u60('Image', u168.Icon), {
                                Size = UDim2.new(0, 20, 0, 20),
                                Position = UDim2.new(1, -30, 0, 7),
                            }), 'TextDark'),
                            u78(u60('Stroke'), 'Stroke'),
                            v170,
                        }), 'Second')

                        u25(v170.MouseEnter, function()
                            _TweenService:Create(u171, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 3, u7.Themes[u7.SelectedTheme].Second.G * 255 + 3, u7.Themes[u7.SelectedTheme].Second.B * 255 + 3),
                            }):Play()
                        end)
                        u25(v170.MouseLeave, function()
                            _TweenService:Create(u171, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = u7.Themes[u7.SelectedTheme].Second,
                            }):Play()
                        end)
                        u25(v170.MouseButton1Up, function()
                            _TweenService:Create(u171, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 3, u7.Themes[u7.SelectedTheme].Second.G * 255 + 3, u7.Themes[u7.SelectedTheme].Second.B * 255 + 3),
                            }):Play()
                            spawn(function()
                                u168.Callback()
                            end)
                        end)
                        u25(v170.MouseButton1Down, function()
                            _TweenService:Create(u171, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 6, u7.Themes[u7.SelectedTheme].Second.G * 255 + 6, u7.Themes[u7.SelectedTheme].Second.B * 255 + 6),
                            }):Play()
                        end)

                        function v169.Set(_, p172)
                            u171.Content.Text = p172
                        end

                        return v169
                    end,
                    AddToggle = function(_, p173)
                        local u174 = p173 or {}

                        u174.Name = u174.Name or 'Toggle'
                        u174.Default = u174.Default or false
                        u174.Callback = u174.Callback or function() end
                        u174.Color = u174.Color or Color3.fromRGB(9, 99, 195)
                        u174.Flag = u174.Flag or nil
                        u174.Save = u174.Save or false

                        local u175 = {
                            Value = u174.Default,
                            Save = u174.Save,
                        }
                        local v176 = u65(u60('Button'), {
                            Size = UDim2.new(1, 0, 1, 0),
                        })
                        local u177 = u69(u65(u60('RoundFrame', u174.Color, 0, 4), {
                            Size = UDim2.new(0, 24, 0, 24),
                            Position = UDim2.new(1, -24, 0.5, 0),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                        }), {
                            u65(u60('Stroke'), {
                                Color = u174.Color,
                                Name = 'Stroke',
                                Transparency = 0.5,
                            }),
                            u65(u60('Image', 'rbxassetid://3944680095'), {
                                Size = UDim2.new(0, 20, 0, 20),
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                Position = UDim2.new(0.5, 0, 0.5, 0),
                                ImageColor3 = Color3.fromRGB(255, 255, 255),
                                Name = 'Ico',
                            }),
                        })
                        local u178 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 5), {
                            Size = UDim2.new(1, 0, 0, 38),
                            Parent = p159,
                        }), {
                            u78(u65(u60('Label', u174.Name, 15), {
                                Size = UDim2.new(1, -12, 1, 0),
                                Position = UDim2.new(0, 12, 0, 0),
                                Font = Enum.Font.GothamBold,
                                Name = 'Content',
                            }), 'Text'),
                            u78(u60('Stroke'), 'Stroke'),
                            u177,
                            v176,
                        }), 'Second')

                        function u175.Set(_, p179)
                            u175.Value = p179

                            _TweenService:Create(u177, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = u175.Value and u174.Color or u7.Themes.Default.Divider,
                            }):Play()
                            _TweenService:Create(u177.Stroke, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                Color = u175.Value and u174.Color or u7.Themes.Default.Stroke,
                            }):Play()
                            _TweenService:Create(u177.Ico, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                ImageTransparency = u175.Value and 0 or 1,
                                Size = u175.Value and UDim2.new(0, 20, 0, 20) or UDim2.new(0, 8, 0, 8),
                            }):Play()
                            u174.Callback(u175.Value)
                        end

                        local v180 = u175

                        u175.Set(v180, u175.Value)
                        u25(v176.MouseEnter, function()
                            _TweenService:Create(u178, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 3, u7.Themes[u7.SelectedTheme].Second.G * 255 + 3, u7.Themes[u7.SelectedTheme].Second.B * 255 + 3),
                            }):Play()
                        end)
                        u25(v176.MouseLeave, function()
                            _TweenService:Create(u178, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = u7.Themes[u7.SelectedTheme].Second,
                            }):Play()
                        end)
                        u25(v176.MouseButton1Up, function()
                            _TweenService:Create(u178, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 3, u7.Themes[u7.SelectedTheme].Second.G * 255 + 3, u7.Themes[u7.SelectedTheme].Second.B * 255 + 3),
                            }):Play()
                            u95(game.GameId)
                            u175:Set(not u175.Value)
                        end)
                        u25(v176.MouseButton1Down, function()
                            _TweenService:Create(u178, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 6, u7.Themes[u7.SelectedTheme].Second.G * 255 + 6, u7.Themes[u7.SelectedTheme].Second.B * 255 + 6),
                            }):Play()
                        end)

                        if u174.Flag then
                            u7.Flags[u174.Flag] = u175
                        end

                        return u175
                    end,
                    AddSlider = function(_, p181)
                        local u182 = p181 or {}

                        u182.Name = u182.Name or 'Slider'
                        u182.Min = u182.Min or 0
                        u182.Max = u182.Max or 100
                        u182.Increment = u182.Increment or 1
                        u182.Default = u182.Default or 50
                        u182.Callback = u182.Callback or function() end
                        u182.ValueName = u182.ValueName or ''
                        u182.Color = u182.Color or Color3.fromRGB(9, 149, 98)
                        u182.Flag = u182.Flag or nil
                        u182.Save = u182.Save or false

                        local u183 = {
                            Value = u182.Default,
                            Save = u182.Save,
                        }
                        local u184 = false
                        local u185 = u69(u65(u60('RoundFrame', u182.Color, 0, 5), {
                            Size = UDim2.new(0, 0, 1, 0),
                            BackgroundTransparency = 0.3,
                            ClipsDescendants = true,
                        }), {
                            u78(u65(u60('Label', 'value', 13), {
                                Size = UDim2.new(1, -12, 0, 14),
                                Position = UDim2.new(0, 12, 0, 6),
                                Font = Enum.Font.GothamBold,
                                Name = 'Value',
                                TextTransparency = 0,
                            }), 'Text'),
                        })
                        local u186 = u69(u65(u60('RoundFrame', u182.Color, 0, 5), {
                            Size = UDim2.new(1, -24, 0, 26),
                            Position = UDim2.new(0, 12, 0, 30),
                            BackgroundTransparency = 0.9,
                        }), {
                            u65(u60('Stroke'), {
                                Color = u182.Color,
                            }),
                            u78(u65(u60('Label', 'value', 13), {
                                Size = UDim2.new(1, -12, 0, 14),
                                Position = UDim2.new(0, 12, 0, 6),
                                Font = Enum.Font.GothamBold,
                                Name = 'Value',
                                TextTransparency = 0.8,
                            }), 'Text'),
                            u185,
                        })

                        u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 4), {
                            Size = UDim2.new(1, 0, 0, 65),
                            Parent = p159,
                        }), {
                            u78(u65(u60('Label', u182.Name, 15), {
                                Size = UDim2.new(1, -12, 0, 14),
                                Position = UDim2.new(0, 12, 0, 10),
                                Font = Enum.Font.GothamBold,
                                Name = 'Content',
                            }), 'Text'),
                            u78(u60('Stroke'), 'Stroke'),
                            u186,
                        }), 'Second')
                        u186.InputBegan:Connect(function(p187)
                            if p187.UserInputType == Enum.UserInputType.MouseButton1 then
                                u184 = true
                            end
                        end)
                        u186.InputEnded:Connect(function(p188)
                            if p188.UserInputType == Enum.UserInputType.MouseButton1 then
                                u184 = false
                            end
                        end)
                        _UserInputService.InputChanged:Connect(function(p189)
                            if u184 and p189.UserInputType == Enum.UserInputType.MouseMovement then
                                local v190 = math.clamp((p189.Position.X - u186.AbsolutePosition.X) / u186.AbsoluteSize.X, 0, 1)

                                u183:Set(u182.Min + (u182.Max - u182.Min) * v190)
                                u95(game.GameId)
                            end
                        end)

                        function u183.Set(p191, p192)
                            p191.Value = math.clamp(u73(p192, u182.Increment), u182.Min, u182.Max)

                            _TweenService:Create(u185, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Size = UDim2.fromScale((p191.Value - u182.Min) / (u182.Max - u182.Min), 1),
                            }):Play()

                            u186.Value.Text = tostring(p191.Value) .. ' ' .. u182.ValueName
                            u185.Value.Text = tostring(p191.Value) .. ' ' .. u182.ValueName

                            u182.Callback(p191.Value)
                        end

                        local v193 = u183

                        u183.Set(v193, u183.Value)

                        if u182.Flag then
                            u7.Flags[u182.Flag] = u183
                        end

                        return u183
                    end,
                    AddDropdown = function(_, p194)
                        local u195 = p194 or {}

                        u195.Name = u195.Name or 'Dropdown'
                        u195.Options = u195.Options or {}
                        u195.Default = u195.Default or ''
                        u195.Callback = u195.Callback or function() end
                        u195.Flag = u195.Flag or nil
                        u195.Save = u195.Save or false

                        local u196 = {
                            Value = u195.Default,
                            Options = u195.Options,
                            Buttons = {},
                            Toggled = false,
                            Type = 'Dropdown',
                            Save = u195.Save,
                        }
                        local u197 = 5

                        if not table.find(u196.Options, u196.Value) then
                            u196.Value = '...'
                        end

                        local _List = u60('List')
                        local v199 = {_List}
                        local u200 = u78(u65(u69(u60('ScrollFrame', Color3.fromRGB(40, 40, 40), 4), v199), {
                            Parent = p159,
                            Position = UDim2.new(0, 0, 0, 38),
                            Size = UDim2.new(1, 0, 1, -38),
                            ClipsDescendants = true,
                        }), 'Divider')
                        local v201 = u65(u60('Button'), {
                            Size = UDim2.new(1, 0, 1, 0),
                        })
                        local u202 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 5), {
                            Size = UDim2.new(1, 0, 0, 38),
                            Parent = p159,
                            ClipsDescendants = true,
                        }), {
                            u200,
                            u65(u69(u60('TFrame'), {
                                u78(u65(u60('Label', u195.Name, 15), {
                                    Size = UDim2.new(1, -12, 1, 0),
                                    Position = UDim2.new(0, 12, 0, 0),
                                    Font = Enum.Font.GothamBold,
                                    Name = 'Content',
                                }), 'Text'),
                                u78(u65(u60('Image', 'rbxassetid://7072706796'), {
                                    Size = UDim2.new(0, 20, 0, 20),
                                    AnchorPoint = Vector2.new(0, 0.5),
                                    Position = UDim2.new(1, -30, 0.5, 0),
                                    ImageColor3 = Color3.fromRGB(240, 240, 240),
                                    Name = 'Ico',
                                }), 'TextDark'),
                                u78(u65(u60('Label', 'Selected', 13), {
                                    Size = UDim2.new(1, -40, 1, 0),
                                    Font = Enum.Font.Gotham,
                                    Name = 'Selected',
                                    TextXAlignment = Enum.TextXAlignment.Right,
                                }), 'TextDark'),
                                u78(u65(u60('Frame'), {
                                    Size = UDim2.new(1, 0, 0, 1),
                                    Position = UDim2.new(0, 0, 1, -1),
                                    Name = 'Line',
                                    Visible = false,
                                }), 'Stroke'),
                                v201,
                            }), {
                                Size = UDim2.new(1, 0, 0, 38),
                                ClipsDescendants = true,
                                Name = 'F',
                            }),
                            u78(u60('Stroke'), 'Stroke'),
                            u60('Corner'),
                        }), 'Second')
                        local v203 = _List

                        u25(_List.GetPropertyChangedSignal(v203, 'AbsoluteContentSize'), function()
                            u200.CanvasSize = UDim2.new(0, 0, 0, _List.AbsoluteContentSize.Y)
                        end)

                        local function u210(p204)
                            local v205, v206, v207 = pairs(p204)

                            while true do
                                local u208

                                v207, u208 = v205(v206, v207)

                                if v207 == nil then
                                    break
                                end

                                local v209 = u78(u65(u69(u60('Button', Color3.fromRGB(40, 40, 40)), {
                                    u60('Corner', 0, 6),
                                    u78(u65(u60('Label', u208, 13, 0.4), {
                                        Position = UDim2.new(0, 8, 0, 0),
                                        Size = UDim2.new(1, -8, 1, 0),
                                        Name = 'Title',
                                    }), 'Text'),
                                }), {
                                    Parent = u200,
                                    Size = UDim2.new(1, 0, 0, 28),
                                    BackgroundTransparency = 1,
                                    ClipsDescendants = true,
                                }), 'Divider')

                                u25(v209.MouseButton1Click, function()
                                    u196:Set(u208)
                                    u95(game.GameId)
                                end)

                                u196.Buttons[u208] = v209
                            end
                        end

                        function u196.Refresh(_, p211, p212)
                            if p212 then
                                local v213, v214, v215 = pairs(u196.Buttons)

                                while true do
                                    local v216

                                    v215, v216 = v213(v214, v215)

                                    if v215 == nil then
                                        break
                                    end

                                    v216:Destroy()
                                end

                                table.clear(u196.Options)
                                table.clear(u196.Buttons)
                            end

                            u196.Options = p211

                            u210(u196.Options)
                        end
                        function u196.Set(_, p217)
                            if table.find(u196.Options, p217) then
                                u196.Value = p217
                                u202.F.Selected.Text = u196.Value

                                local v218, v219, v220 = pairs(u196.Buttons)

                                while true do
                                    local v221

                                    v220, v221 = v218(v219, v220)

                                    if v220 == nil then
                                        break
                                    end

                                    _TweenService:Create(v221, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1}):Play()
                                    _TweenService:Create(v221.Title, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0.4}):Play()
                                end

                                _TweenService:Create(u196.Buttons[p217], TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0}):Play()
                                _TweenService:Create(u196.Buttons[p217].Title, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()

                                return u195.Callback(u196.Value)
                            end

                            u196.Value = '...'
                            u202.F.Selected.Text = u196.Value

                            local v222, v223, v224 = pairs(u196.Buttons)

                            while true do
                                local v225

                                v224, v225 = v222(v223, v224)

                                if v224 == nil then
                                    break
                                end

                                _TweenService:Create(v225, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1}):Play()
                                _TweenService:Create(v225.Title, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0.4}):Play()
                            end
                        end

                        u25(v201.MouseButton1Click, function()
                            u196.Toggled = not u196.Toggled
                            u202.F.Line.Visible = u196.Toggled

                            _TweenService:Create(u202.F.Ico, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Rotation = u196.Toggled and 180 or 0,
                            }):Play()

                            if u197 >= #u196.Options then
                                _TweenService:Create(u202, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Size = u196.Toggled and UDim2.new(1, 0, 0, _List.AbsoluteContentSize.Y + 38) or UDim2.new(1, 0, 0, 38),
                                }):Play()
                            else
                                _TweenService:Create(u202, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Size = u196.Toggled and UDim2.new(1, 0, 0, 38 + u197 * 28) or UDim2.new(1, 0, 0, 38),
                                }):Play()
                            end
                        end)
                        u196:Refresh(u196.Options, false)
                        u196:Set(u196.Value)

                        if u195.Flag then
                            u7.Flags[u195.Flag] = u196
                        end

                        return u196
                    end,
                    AddBind = function(_, p226)
                        p226.Name = p226.Name or 'Bind'
                        p226.Default = p226.Default or Enum.KeyCode.Unknown
                        p226.Hold = p226.Hold or false
                        p226.Callback = p226.Callback or function() end
                        p226.Flag = p226.Flag or nil
                        p226.Save = p226.Save or false

                        local u227 = {}
                        local v228 = Value

                        u227.Binding = false
                        u227.Type = 'Bind'
                        u227.Save = p226.Save

                        __set_list(u227, 1, {v228})

                        local u229 = false
                        local v230 = u65(u60('Button'), {
                            Size = UDim2.new(1, 0, 1, 0),
                        })
                        local u231 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 4), {
                            Size = UDim2.new(0, 24, 0, 24),
                            Position = UDim2.new(1, -12, 0.5, 0),
                            AnchorPoint = Vector2.new(1, 0.5),
                        }), {
                            u78(u60('Stroke'), 'Stroke'),
                            u78(u65(u60('Label', p226.Name, 14), {
                                Size = UDim2.new(1, 0, 1, 0),
                                Font = Enum.Font.GothamBold,
                                TextXAlignment = Enum.TextXAlignment.Center,
                                Name = 'Value',
                            }), 'Text'),
                        }), 'Main')
                        local u232 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 5), {
                            Size = UDim2.new(1, 0, 0, 38),
                            Parent = p159,
                        }), {
                            u78(u65(u60('Label', p226.Name, 15), {
                                Size = UDim2.new(1, -12, 1, 0),
                                Position = UDim2.new(0, 12, 0, 0),
                                Font = Enum.Font.GothamBold,
                                Name = 'Content',
                            }), 'Text'),
                            u78(u60('Stroke'), 'Stroke'),
                            u231,
                            v230,
                        }), 'Second')

                        u25(u231.Value:GetPropertyChangedSignal('Text'), function()
                            _TweenService:Create(u231, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                Size = UDim2.new(0, u231.Value.TextBounds.X + 16, 0, 24),
                            }):Play()
                        end)
                        u25(v230.InputEnded, function(p233)
                            if p233.UserInputType == Enum.UserInputType.MouseButton1 then
                                if u227.Binding then
                                    return
                                end

                                u227.Binding = true
                                u231.Value.Text = ''
                            end
                        end)
                        u25(_UserInputService.InputBegan, function(p234)
                            if not _UserInputService:GetFocusedTextBox() then
                                if (p234.KeyCode.Name == u227.Value or p234.UserInputType.Name == u227.Value) and not u227.Binding then
                                    if p226.Hold then
                                        u229 = true

                                        p226.Callback(u229)
                                    else
                                        p226.Callback()
                                    end
                                elseif u227.Binding then
                                    local u235 = nil

                                    pcall(function()
                                        if not u103(u97, p234.KeyCode) then
                                            u235 = p234.KeyCode
                                        end
                                    end)
                                    pcall(function()
                                        if u103(u96, p234.UserInputType) and not u235 then
                                            u235 = p234.UserInputType
                                        end
                                    end)

                                    u235 = u235 or u227.Value

                                    u227:Set(u235)
                                    u95(game.GameId)
                                end
                            end
                        end)
                        u25(_UserInputService.InputEnded, function(p236)
                            if (p236.KeyCode.Name == u227.Value or p236.UserInputType.Name == u227.Value) and (p226.Hold and u229) then
                                u229 = false

                                p226.Callback(u229)
                            end
                        end)
                        u25(v230.MouseEnter, function()
                            _TweenService:Create(u232, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 3, u7.Themes[u7.SelectedTheme].Second.G * 255 + 3, u7.Themes[u7.SelectedTheme].Second.B * 255 + 3),
                            }):Play()
                        end)
                        u25(v230.MouseLeave, function()
                            _TweenService:Create(u232, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = u7.Themes[u7.SelectedTheme].Second,
                            }):Play()
                        end)
                        u25(v230.MouseButton1Up, function()
                            _TweenService:Create(u232, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 3, u7.Themes[u7.SelectedTheme].Second.G * 255 + 3, u7.Themes[u7.SelectedTheme].Second.B * 255 + 3),
                            }):Play()
                        end)
                        u25(v230.MouseButton1Down, function()
                            _TweenService:Create(u232, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 6, u7.Themes[u7.SelectedTheme].Second.G * 255 + 6, u7.Themes[u7.SelectedTheme].Second.B * 255 + 6),
                            }):Play()
                        end)

                        function u227.Set(_, p237)
                            u227.Binding = false
                            u227.Value = p237 or u227.Value
                            u227.Value = u227.Value.Name or u227.Value
                            u231.Value.Text = u227.Value
                        end

                        local v238 = u227

                        u227.Set(v238, p226.Default)

                        if p226.Flag then
                            u7.Flags[p226.Flag] = u227
                        end

                        return u227
                    end,
                    AddTextbox = function(_, p239)
                        local u240 = p239 or {}

                        u240.Name = u240.Name or 'Textbox'
                        u240.Default = u240.Default or ''
                        u240.TextDisappear = u240.TextDisappear or false
                        u240.Callback = u240.Callback or function() end

                        local v241 = u65(u60('Button'), {
                            Size = UDim2.new(1, 0, 1, 0),
                        })
                        local u242 = u78(u55('TextBox', {
                            Size = UDim2.new(1, 0, 1, 0),
                            BackgroundTransparency = 1,
                            TextColor3 = Color3.fromRGB(255, 255, 255),
                            PlaceholderColor3 = Color3.fromRGB(210, 210, 210),
                            PlaceholderText = 'Input',
                            Font = Enum.Font.GothamSemibold,
                            TextXAlignment = Enum.TextXAlignment.Center,
                            TextSize = 14,
                            ClearTextOnFocus = false,
                        }), 'Text')
                        local u243 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 4), {
                            Size = UDim2.new(0, 24, 0, 24),
                            Position = UDim2.new(1, -12, 0.5, 0),
                            AnchorPoint = Vector2.new(1, 0.5),
                        }), {
                            u78(u60('Stroke'), 'Stroke'),
                            u242,
                        }), 'Main')
                        local u244 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 5), {
                            Size = UDim2.new(1, 0, 0, 38),
                            Parent = p159,
                        }), {
                            u78(u65(u60('Label', u240.Name, 15), {
                                Size = UDim2.new(1, -12, 1, 0),
                                Position = UDim2.new(0, 12, 0, 0),
                                Font = Enum.Font.GothamBold,
                                Name = 'Content',
                            }), 'Text'),
                            u78(u60('Stroke'), 'Stroke'),
                            u243,
                            v241,
                        }), 'Second')
                        local v245 = u242

                        u25(u242.GetPropertyChangedSignal(v245, 'Text'), function()
                            _TweenService:Create(u243, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                Size = UDim2.new(0, u242.TextBounds.X + 16, 0, 24),
                            }):Play()
                        end)
                        u25(u242.FocusLost, function()
                            u240.Callback(u242.Text)

                            if u240.TextDisappear then
                                u242.Text = ''
                            end
                        end)

                        u242.Text = u240.Default

                        u25(v241.MouseEnter, function()
                            _TweenService:Create(u244, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 3, u7.Themes[u7.SelectedTheme].Second.G * 255 + 3, u7.Themes[u7.SelectedTheme].Second.B * 255 + 3),
                            }):Play()
                        end)
                        u25(v241.MouseLeave, function()
                            _TweenService:Create(u244, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = u7.Themes[u7.SelectedTheme].Second,
                            }):Play()
                        end)
                        u25(v241.MouseButton1Up, function()
                            _TweenService:Create(u244, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 3, u7.Themes[u7.SelectedTheme].Second.G * 255 + 3, u7.Themes[u7.SelectedTheme].Second.B * 255 + 3),
                            }):Play()
                            u242:CaptureFocus()
                        end)
                        u25(v241.MouseButton1Down, function()
                            _TweenService:Create(u244, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 6, u7.Themes[u7.SelectedTheme].Second.G * 255 + 6, u7.Themes[u7.SelectedTheme].Second.B * 255 + 6),
                            }):Play()
                        end)
                    end,
                    AddColorpicker = function(_, p246)
                        local u247 = p246 or {}

                        u247.Name = u247.Name or 'Colorpicker'
                        u247.Default = u247.Default or Color3.fromRGB(255, 255, 255)
                        u247.Callback = u247.Callback or function() end
                        u247.Flag = u247.Flag or nil
                        u247.Save = u247.Save or false

                        local u248 = 1
                        local u249 = 1
                        local u250 = 1
                        local u251 = {
                            Value = u247.Default,
                            Toggled = false,
                            Type = 'Colorpicker',
                            Save = u247.Save,
                        }
                        local _ImageLabel2 = u55('ImageLabel', {
                            Size = UDim2.new(0, 18, 0, 18),
                            Position = UDim2.new(select(3, Color3.toHSV(u251.Value))),
                            ScaleType = Enum.ScaleType.Fit,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            BackgroundTransparency = 1,
                            Image = 'http://www.roblox.com/asset/?id=4805639000',
                        })
                        local _ImageLabel3 = u55('ImageLabel', {
                            Size = UDim2.new(0, 18, 0, 18),
                            Position = UDim2.new(0.5, 0, 1 - select(1, Color3.toHSV(u251.Value))),
                            ScaleType = Enum.ScaleType.Fit,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            BackgroundTransparency = 1,
                            Image = 'http://www.roblox.com/asset/?id=4805639000',
                        })
                        local _ImageLabel4 = u55('ImageLabel', {
                            Size = UDim2.new(1, -25, 1, 0),
                            Visible = false,
                            Image = 'rbxassetid://4155801252',
                        }, {
                            u55('UICorner', {
                                CornerRadius = UDim.new(0, 5),
                            }),
                            _ImageLabel2,
                        })
                        local _Frame = u55('Frame', {
                            Size = UDim2.new(0, 20, 1, 0),
                            Position = UDim2.new(1, -20, 0, 0),
                            Visible = false,
                        }, {
                            u55('UIGradient', {
                                Rotation = 270,
                                Color = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 4)),
                                    ColorSequenceKeypoint.new(0.2, Color3.fromRGB(234, 255, 0)),
                                    ColorSequenceKeypoint.new(0.4, Color3.fromRGB(21, 255, 0)),
                                    ColorSequenceKeypoint.new(0.6, Color3.fromRGB(0, 255, 255)),
                                    ColorSequenceKeypoint.new(0.8, Color3.fromRGB(0, 17, 255)),
                                    ColorSequenceKeypoint.new(0.9, Color3.fromRGB(255, 0, 251)),
                                    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 4)),
                                }),
                            }),
                            u55('UICorner', {
                                CornerRadius = UDim.new(0, 5),
                            }),
                            _ImageLabel3,
                        })
                        local _Frame2 = u55('Frame', {
                            Position = UDim2.new(0, 0, 0, 32),
                            Size = UDim2.new(1, 0, 1, -32),
                            BackgroundTransparency = 1,
                            ClipsDescendants = true,
                        }, {
                            _Frame,
                            _ImageLabel4,
                            u55('UIPadding', {
                                PaddingLeft = UDim.new(0, 35),
                                PaddingRight = UDim.new(0, 35),
                                PaddingBottom = UDim.new(0, 10),
                                PaddingTop = UDim.new(0, 17),
                            }),
                        })
                        local v257 = u65(u60('Button'), {
                            Size = UDim2.new(1, 0, 1, 0),
                        })
                        local u258 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 4), {
                            Size = UDim2.new(0, 24, 0, 24),
                            Position = UDim2.new(1, -12, 0.5, 0),
                            AnchorPoint = Vector2.new(1, 0.5),
                        }), {
                            u78(u60('Stroke'), 'Stroke'),
                        }), 'Main')
                        local u259 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 5), {
                            Size = UDim2.new(1, 0, 0, 38),
                            Parent = p159,
                        }), {
                            u65(u69(u60('TFrame'), {
                                u78(u65(u60('Label', u247.Name, 15), {
                                    Size = UDim2.new(1, -12, 1, 0),
                                    Position = UDim2.new(0, 12, 0, 0),
                                    Font = Enum.Font.GothamBold,
                                    Name = 'Content',
                                }), 'Text'),
                                u258,
                                v257,
                                u78(u65(u60('Frame'), {
                                    Size = UDim2.new(1, 0, 0, 1),
                                    Position = UDim2.new(0, 0, 1, -1),
                                    Name = 'Line',
                                    Visible = false,
                                }), 'Stroke'),
                            }), {
                                Size = UDim2.new(1, 0, 0, 38),
                                ClipsDescendants = true,
                                Name = 'F',
                            }),
                            _Frame2,
                            u78(u60('Stroke'), 'Stroke'),
                        }), 'Second')

                        u25(v257.MouseButton1Click, function()
                            u251.Toggled = not u251.Toggled

                            _TweenService:Create(u259, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Size = u251.Toggled and UDim2.new(1, 0, 0, 148) or UDim2.new(1, 0, 0, 38),
                            }):Play()

                            _ImageLabel4.Visible = u251.Toggled
                            _Frame.Visible = u251.Toggled
                            u259.F.Line.Visible = u251.Toggled
                        end)

                        local function u260()
                            u258.BackgroundColor3 = Color3.fromHSV(u248, u249, u250)
                            _ImageLabel4.BackgroundColor3 = Color3.fromHSV(u248, 1, 1)

                            u251:Set(u258.BackgroundColor3)
                            u247.Callback(u258.BackgroundColor3)
                            u95(game.GameId)
                        end

                        u248 = 1 - math.clamp(_ImageLabel3.AbsolutePosition.Y - _Frame.AbsolutePosition.Y, 0, _Frame.AbsoluteSize.Y) / _Frame.AbsoluteSize.Y
                        u249 = math.clamp(_ImageLabel2.AbsolutePosition.X - _ImageLabel4.AbsolutePosition.X, 0, _ImageLabel4.AbsoluteSize.X) / _ImageLabel4.AbsoluteSize.X
                        u250 = 1 - math.clamp(_ImageLabel2.AbsolutePosition.Y - _ImageLabel4.AbsolutePosition.Y, 0, _ImageLabel4.AbsoluteSize.Y) / _ImageLabel4.AbsoluteSize.Y

                        u25(_ImageLabel4.InputBegan, function(p261)
                            if p261.UserInputType == Enum.UserInputType.MouseButton1 then
                                if ColorInput then
                                    ColorInput:Disconnect()
                                end

                                ColorInput = u25(_RunService.RenderStepped, function()
                                    local v262 = math.clamp(u5.X - _ImageLabel4.AbsolutePosition.X, 0, _ImageLabel4.AbsoluteSize.X) / _ImageLabel4.AbsoluteSize.X
                                    local v263 = math.clamp(u5.Y - _ImageLabel4.AbsolutePosition.Y, 0, _ImageLabel4.AbsoluteSize.Y) / _ImageLabel4.AbsoluteSize.Y

                                    _ImageLabel2.Position = UDim2.new(v262, 0, v263, 0)
                                    u249 = v262
                                    u250 = 1 - v263

                                    u260()
                                end)
                            end
                        end)
                        u25(_ImageLabel4.InputEnded, function(p264)
                            if p264.UserInputType == Enum.UserInputType.MouseButton1 and ColorInput then
                                ColorInput:Disconnect()
                            end
                        end)
                        u25(_Frame.InputBegan, function(p265)
                            if p265.UserInputType == Enum.UserInputType.MouseButton1 then
                                if HueInput then
                                    HueInput:Disconnect()
                                end

                                HueInput = u25(_RunService.RenderStepped, function()
                                    local v266 = math.clamp(u5.Y - _Frame.AbsolutePosition.Y, 0, _Frame.AbsoluteSize.Y) / _Frame.AbsoluteSize.Y

                                    _ImageLabel3.Position = UDim2.new(0.5, 0, v266, 0)
                                    u248 = 1 - v266

                                    u260()
                                end)
                            end
                        end)
                        u25(_Frame.InputEnded, function(p267)
                            if p267.UserInputType == Enum.UserInputType.MouseButton1 and HueInput then
                                HueInput:Disconnect()
                            end
                        end)

                        function u251.Set(_, p268)
                            u251.Value = p268
                            u258.BackgroundColor3 = u251.Value

                            u247.Callback(u251.Value)
                        end

                        local v269 = u251

                        u251.Set(v269, u251.Value)

                        if u247.Flag then
                            u7.Flags[u247.Flag] = u251
                        end

                        return u251
                    end,
                }
            end

            local v278 = {
                AddSection = function(_, p271)
                    p271.Name = p271.Name or 'Section'

                    local u272 = u69(u65(u60('TFrame'), {
                        Size = UDim2.new(1, 0, 0, 26),
                        Parent = u150,
                    }), {
                        u78(u65(u60('Label', p271.Name, 14), {
                            Size = UDim2.new(1, -12, 0, 16),
                            Position = UDim2.new(0, 0, 0, 3),
                            Font = Enum.Font.GothamSemibold,
                        }), 'TextDark'),
                        u69(u65(u60('TFrame'), {
                            AnchorPoint = Vector2.new(0, 0),
                            Size = UDim2.new(1, 0, 1, -24),
                            Position = UDim2.new(0, 0, 0, 23),
                            Name = 'Holder',
                        }), {
                            u60('List', 0, 6),
                        }),
                    })

                    u25(u272.Holder.UIListLayout:GetPropertyChangedSignal('AbsoluteContentSize'), function()
                        u272.Size = UDim2.new(1, 0, 0, u272.Holder.UIListLayout.AbsoluteContentSize.Y + 31)
                        u272.Holder.Size = UDim2.new(1, 0, 0, u272.Holder.UIListLayout.AbsoluteContentSize.Y)
                    end)

                    local v273 = next
                    local v274, v275 = u270(u272.Holder)
                    local v276 = {}

                    while true do
                        local v277

                        v275, v277 = v273(v274, v275)

                        if v275 == nil then
                            break
                        end

                        v276[v275] = v277
                    end

                    return v276
                end,
            }
            local v279 = next
            local v280, v281 = u270(u150)
            local v282 = u150

            while true do
                local v283

                v281, v283 = v279(v280, v281)

                if v281 == nil then
                    break
                end

                v278[v281] = v283
            end

            local v284

            if v148.PremiumOnly then
                local v285 = next

                v284 = v278

                local v286 = nil

                while true do
                    local v287

                    v286, v287 = v285(v278, v286)

                    if v286 == nil then
                        break
                    end

                    v284[v286] = function() end
                end

                v282:FindFirstChild('UIListLayout'):Destroy()
                v282:FindFirstChild('UIPadding'):Destroy()
                u69(u65(u60('TFrame'), {
                    Size = UDim2.new(1, 0, 1, 0),
                    Parent = ItemParent,
                }), {
                    u78(u65(u60('Image', 'rbxassetid://3610239960'), {
                        Size = UDim2.new(0, 18, 0, 18),
                        Position = UDim2.new(0, 15, 0, 15),
                        ImageTransparency = 0.4,
                    }), 'Text'),
                    u78(u65(u60('Label', 'Unauthorised Access', 14), {
                        Size = UDim2.new(1, -38, 0, 14),
                        Position = UDim2.new(0, 38, 0, 18),
                        TextTransparency = 0.4,
                    }), 'Text'),
                    u78(u65(u60('Image', 'rbxassetid://4483345875'), {
                        Size = UDim2.new(0, 56, 0, 56),
                        Position = UDim2.new(0, 84, 0, 110),
                    }), 'Text'),
                    u78(u65(u60('Label', 'Premium Features', 14), {
                        Size = UDim2.new(1, -150, 0, 14),
                        Position = UDim2.new(0, 150, 0, 112),
                        Font = Enum.Font.GothamBold,
                    }), 'Text'),
                    u78(u65(u60('Label', 'This part of the script is locked to Sirius Premium users. Purchase Premium in the Discord server (discord.gg/sirius)', 12), {
                        Size = UDim2.new(1, -200, 0, 14),
                        Position = UDim2.new(0, 150, 0, 138),
                        TextWrapped = true,
                        TextTransparency = 0.4,
                    }), 'Text'),
                })
            else
                v284 = v278
            end

            return v284
        end,
    }
end
function u7.Destroy(_)
    _ScreenGui:Destroy()
end

return u7
