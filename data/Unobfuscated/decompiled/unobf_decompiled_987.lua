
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
        Default = {
            Main = Color3.fromRGB(0, 0, 0),
            Second = Color3.fromRGB(10, 10, 10),
            Stroke = Color3.fromRGB(60, 60, 60),
            Divider = Color3.fromRGB(60, 60, 60),
            Text = Color3.fromRGB(240, 240, 240),
            TextDark = Color3.fromRGB(150, 150, 150),
        },
    },
    SelectedTheme = 'Default',
    Folder = nil,
    SaveCfg = false,
}
local u8 = {}
local v9, v10 = pcall(function()
    u8 = _HttpService:JSONDecode(game:HttpGetAsync('https://raw.githubusercontent.com/evoincorp/lucideblox/master/src/modules/util/icons.json')).icons
end)

if not v9 then
    warn('\nOrion Library - Failed to load Feather Icons. Error code: ' .. v10 .. '\n')
end

local function u12(p11)
    if u8[p11] == nil then
        return nil
    else
        return u8[p11]
    end
end

local _ScreenGui = Instance.new('ScreenGui')

guiRH = Instance.new('ScreenGui', _ScreenGui)
nextb = Instance.new('ImageButton', guiRH)
gui = Instance.new('UICorner', nextb)
_ScreenGui.Name = 'JK+Lw5VNPVE=+eV5'
guiRH.Name = 'Minimize'
nextb.Position = UDim2.new(0, 100, 0, 60)
nextb.Size = UDim2.new(0, 40, 0, 40)
nextb.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
nextb.Image = 'rbxassetid://7072720870'
nextb.Visible = false
nextb.Active = true
nextb.Draggable = true

nextb.MouseButton1Down:connect(function()
    nextb.Image = _ScreenGui.Frame1.Visible and 'rbxassetid://7072720870' or 'rbxassetid://7072719338'
    _ScreenGui.Frame1.Visible = not _ScreenGui.Frame1.Visible
end)

if syn then
    syn.protect_gui(_ScreenGui)

    _ScreenGui.Parent = game.CoreGui
else
    _ScreenGui.Parent = gethui() or game.CoreGui
end
if gethui then
    local v14, v15, v16 = ipairs(gethui():GetChildren())

    while true do
        local v17, v18 = v14(v15, v16)

        if v17 == nil then
            break
        end

        v16 = v17

        if v18.Name == _ScreenGui.Name and v18 ~= _ScreenGui then
            v18:Destroy()
        end
    end
else
    local v19, v20, v21 = ipairs(game.CoreGui:GetChildren())

    while true do
        local v22, v23 = v19(v20, v21)

        if v22 == nil then
            break
        end

        v21 = v22

        if v23.Name == _ScreenGui.Name and v23 ~= _ScreenGui then
            v23:Destroy()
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

local function u27(p24, p25)
    if u7:IsRunning() then
        local v26 = p24:Connect(p25)

        table.insert(u7.Connections, v26)

        return v26
    end
end

task.spawn(function()
    while u7:IsRunning() do
        wait()
    end

    local v28 = next
    local _Connections = u7.Connections
    local v30 = nil

    while true do
        local v31

        v30, v31 = v28(_Connections, v30)

        if v30 == nil then
            break
        end

        v31:Disconnect()
    end
end)

local function u42(p32, p33)
    pcall(function()
        local u34 = false
        local u35 = nil
        local u36 = nil
        local u37 = nil

        u27(p32.InputBegan, function(p38)
            if p38.UserInputType == Enum.UserInputType.MouseButton1 then
                u34 = true
                u36 = p38.Position
                u37 = p33.Position

                p38.Changed:Connect(function()
                    if p38.UserInputState == Enum.UserInputState.End then
                        u34 = false
                    end
                end)
            end
        end)
        u27(p32.InputChanged, function(p39)
            if p39.UserInputType == Enum.UserInputType.MouseMovement then
                u35 = p39
            end
        end)
        u27(_UserInputService.InputChanged, function(p40)
            if p40 == u35 and u34 then
                local v41 = p40.Position - u36

                p33.Position = UDim2.new(u37.X.Scale, u37.X.Offset + v41.X, u37.Y.Scale, u37.Y.Offset + v41.Y)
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
local function _(p81)
    return Color3.fromRGB(p81.R, p81.G, p81.B)
end
local function u89(p82)
    local v83, v84, v85 = pairs(u7.Flags)
    local v86 = {}

    while true do
        local v87

        v85, v87 = v83(v84, v85)

        if v85 == nil then
            break
        end
        if v87.Save then
            if v87.Type ~= 'Colorpicker' then
                v86[v85] = v87.Value
            else
                v86[v85] = u80(v87.Value)
            end
        end
    end

    local v88 = _HttpService

    writefile(u7.Folder .. '/' .. p82 .. '.txt', tostring(v88:JSONEncode(v86)))
end

local u90 = {
    Enum.UserInputType.MouseButton1,
    Enum.UserInputType.MouseButton2,
    Enum.UserInputType.MouseButton3,
}
local u91 = {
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

local function u97(p92, p93)
    local v94 = next
    local v95 = nil

    while true do
        local v96

        v95, v96 = v94(p92, v95)

        if v95 == nil then
            break
        end
        if v96 == p93 then
            return true
        end
    end
end

v58('Corner', function(p98, p99)
    return u55('UICorner', {
        CornerRadius = UDim.new(p98 or 0, p99 or 10),
    })
end)
v58('Stroke', function(p100, p101)
    return u55('UIStroke', {
        Color = p100 or Color3.fromRGB(255, 255, 255),
        Thickness = p101 or 1,
    })
end)
v58('List', function(p102, p103)
    return u55('UIListLayout', {
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(p102 or 0, p103 or 0),
    })
end)
v58('Padding', function(p104, p105, p106, p107)
    return u55('UIPadding', {
        PaddingBottom = UDim.new(0, p104 or 4),
        PaddingLeft = UDim.new(0, p105 or 4),
        PaddingRight = UDim.new(0, p106 or 4),
        PaddingTop = UDim.new(0, p107 or 4),
    })
end)
v58('TFrame', function()
    return u55('Frame', {BackgroundTransparency = 1})
end)
v58('Frame', function(p108)
    return u55('Frame', {
        BackgroundColor3 = p108 or Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
    })
end)
v58('RoundFrame', function(p109, p110, p111)
    return u55('Frame', {
        BackgroundColor3 = p109 or Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
    }, {
        u55('UICorner', {
            CornerRadius = UDim.new(p110, p111),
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
v58('ScrollFrame', function(p112, p113)
    return u55('ScrollingFrame', {
        BackgroundTransparency = 1,
        MidImage = 'rbxassetid://7445543667',
        BottomImage = 'rbxassetid://7445543667',
        TopImage = 'rbxassetid://7445543667',
        ScrollBarImageColor3 = p112,
        BorderSizePixel = 0,
        ScrollBarThickness = p113,
        CanvasSize = UDim2.new(0, 0, 0, 0),
    })
end)
v58('Image', function(p114)
    local _ImageLabel = u55('ImageLabel', {
        Image = p114,
        BackgroundTransparency = 1,
    })

    if u12(p114) ~= nil then
        _ImageLabel.Image = u12(p114)
    end

    return _ImageLabel
end)
v58('ImageButton', function(p116)
    return u55('ImageButton', {
        Image = p116,
        BackgroundTransparency = 1,
    })
end)
v58('Label', function(p117, p118, p119)
    return u55('TextLabel', {
        Text = p117 or '',
        TextColor3 = Color3.fromRGB(240, 240, 240),
        TextTransparency = p119 or 0,
        TextSize = p118 or 15,
        Font = Enum.Font.Gotham,
        RichText = true,
        BackgroundTransparency = 1,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
end)

local u120 = u65(u69(u60('TFrame'), {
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

function u7.MakeNotification(_, p121)
    spawn(function()
        p121.Name = p121.Name or 'Notification'
        p121.Content = p121.Content or 'Test'
        p121.Image = p121.Image or 'rbxassetid://4384403532'
        p121.Time = p121.Time or 15

        local v122 = u65(u60('TFrame'), {
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Parent = u120,
        })
        local v123 = u69(u65(u60('RoundFrame', Color3.fromRGB(25, 25, 25), 0, 10), {
            Parent = v122,
            Size = UDim2.new(1, 0, 0, 0),
            Position = UDim2.new(1, -55, 0, 0),
            BackgroundTransparency = 0,
            AutomaticSize = Enum.AutomaticSize.Y,
        }), {
            u60('Stroke', Color3.fromRGB(93, 93, 93), 1.2),
            u60('Padding', 12, 12, 12, 12),
            u65(u60('Image', p121.Image), {
                Size = UDim2.new(0, 20, 0, 20),
                ImageColor3 = Color3.fromRGB(240, 240, 240),
                Name = 'Icon',
            }),
            u65(u60('Label', p121.Name, 15), {
                Size = UDim2.new(1, -30, 0, 20),
                Position = UDim2.new(0, 30, 0, 0),
                Font = Enum.Font.GothamBold,
                Name = 'Title',
            }),
            u65(u60('Label', p121.Content, 14), {
                Size = UDim2.new(1, 0, 0, 0),
                Position = UDim2.new(0, 0, 0, 25),
                Font = Enum.Font.GothamSemibold,
                Name = 'Content',
                AutomaticSize = Enum.AutomaticSize.Y,
                TextColor3 = Color3.fromRGB(200, 200, 200),
                TextWrapped = true,
            }),
        })

        _TweenService:Create(v123, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {
            Position = UDim2.new(0, 0, 0, 0),
        }):Play()
        wait(p121.Time - 0.88)
        _TweenService:Create(v123.Icon, TweenInfo.new(0.4, Enum.EasingStyle.Quint), {ImageTransparency = 1}):Play()
        _TweenService:Create(v123, TweenInfo.new(0.8, Enum.EasingStyle.Quint), {BackgroundTransparency = 0.6}):Play()
        wait(0.3)
        _TweenService:Create(v123.UIStroke, TweenInfo.new(0.6, Enum.EasingStyle.Quint), {Transparency = 0.9}):Play()
        _TweenService:Create(v123.Title, TweenInfo.new(0.6, Enum.EasingStyle.Quint), {TextTransparency = 0.4}):Play()
        _TweenService:Create(v123.Content, TweenInfo.new(0.6, Enum.EasingStyle.Quint), {TextTransparency = 0.5}):Play()
        wait(0.05)
        v123:TweenPosition(UDim2.new(1, 20, 0, 0), 'In', 'Quint', 0.8, true)
        wait(1.35)
        v123:Destroy()
    end)
end
function u7.MakeWindow(_, p124)
    local u125 = true
    local u126 = false
    local u127 = false
    local u128 = p124 or {}

    u128.Name = u128.Name or 'REDz HUB'
    u128.ConfigFolder = u128.ConfigFolder or u128.Name
    u128.SaveConfig = u128.SaveConfig or false
    u128.HidePremium = u128.HidePremium or false

    if u128.IntroEnabled == nil then
        u128.IntroEnabled = true
    end

    u128.IntroText = u128.IntroText or 'REDz HUB'
    u128.CloseCallback = u128.CloseCallback or function() end
    u128.ShowIcon = u128.ShowIcon or false
    u128.Icon = u128.Icon or 'rbxassetid://119610517060391'
    u128.IntroIcon = u128.IntroIcon or 'rbxassetid://119610517060391'
    u7.Folder = u128.ConfigFolder
    u7.SaveCfg = u128.SaveConfig

    if u128.SaveConfig and not isfolder(u128.ConfigFolder) then
        makefolder(u128.ConfigFolder)
    end

    local u129 = u78(u69(u65(u60('ScrollFrame', Color3.fromRGB(255, 255, 255), 4), {
        Size = UDim2.new(1, 0, 1, -50),
    }), {
        u60('List'),
        u60('Padding', 8, 0, 0, 8),
    }), 'Divider')

    u27(u129.UIListLayout:GetPropertyChangedSignal('AbsoluteContentSize'), function()
        u129.CanvasSize = UDim2.new(0, 0, 0, u129.UIListLayout.AbsoluteContentSize.Y + 16)
    end)

    local v130 = u69(u65(u60('Button'), {
        Size = UDim2.new(0.5, 0, 1, 0),
        Position = UDim2.new(0.5, 0, 0, 0),
        BackgroundTransparency = 1,
    }), {
        u78(u65(u60('Image', 'rbxassetid://7072725342'), {
            Position = UDim2.new(0, 9, 0, 6),
            Size = UDim2.new(0, 18, 0, 18),
        }), 'Text'),
    })
    local u131 = u69(u65(u60('Button'), {
        Size = UDim2.new(0.5, 0, 1, 0),
        BackgroundTransparency = 1,
    }), {
        u78(u65(u60('Image', 'rbxassetid://7072719338'), {
            Position = UDim2.new(0, 9, 0, 6),
            Size = UDim2.new(0, 18, 0, 18),
            Name = 'Ico',
        }), 'Text'),
    })
    local v132 = u65(u60('TFrame'), {
        Size = UDim2.new(1, 0, 0, 50),
    })
    local u133 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 10), {
        Size = UDim2.new(0, 150, 1, -50),
        Name = 'ScrollBar',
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
        u129,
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
            u78(u65(u60('Label', _LocalPlayer.DisplayName, u128.HidePremium and 14 or 13), {
                Size = UDim2.new(1, -60, 0, 13),
                Position = u128.HidePremium and UDim2.new(0, 50, 0, 19) or UDim2.new(0, 50, 0, 12),
                Font = Enum.Font.GothamBold,
                ClipsDescendants = true,
            }), 'Text'),
            u78(u65(u60('Label', '', 12), {
                Size = UDim2.new(1, -60, 0, 12),
                Position = UDim2.new(0, 50, 1, -25),
                Visible = not u128.HidePremium,
            }), 'TextDark'),
        }),
    }), 'Second')
    local u134 = u78(u65(u60('Label', u128.Name, 14), {
        Size = UDim2.new(1, -30, 2, 0),
        Position = UDim2.new(0, 25, 0, -24),
        Font = Enum.Font.GothamBlack,
        TextSize = 20,
    }), 'Text')
    local u135 = u78(u65(u60('Frame'), {
        Size = UDim2.new(1, 0, 0, 1),
        Position = UDim2.new(0, 0, 1, -1),
    }), 'Stroke')
    local u136 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 10), {
        Name = 'Frame1',
        Parent = _ScreenGui,
        Position = UDim2.new(0.5, -307, 0.5, -172),
        Size = UDim2.new(0, 615, 0, 344),
        Transparency = 0.2,
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        ClipsDescendants = true,
        Active = true,
        Draggable = true,
    }), {
        u65(u60('Image', 'rbxassetid://95177980908651'), {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(1, 0, 1, 0),
            ImageColor3 = Color3.fromRGB(255, 0, 0),
            ImageTransparency = 0.3,
        }),
        u69(u65(u60('TFrame'), {
            Size = UDim2.new(1, 0, 0, 50),
            Name = 'TopBar',
        }), {
            u134,
            u135,
            u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 7), {
                Size = UDim2.new(0, 70, 0, 30),
                Position = UDim2.new(1, -90, 0, 10),
            }), {
                u78(u60('Stroke'), 'Stroke'),
                u78(u65(u60('Frame'), {
                    Size = UDim2.new(0, 1, 1, 0),
                    Position = UDim2.new(0.5, 0, 0, 0),
                }), 'Stroke'),
                v130,
                u131,
            }), 'Second'),
        }),
        v132,
        u133,
    }), 'Main')

    u42(v132, u136)
    u27(_UserInputService.InputBegan, function(p137)
        if p137.KeyCode == Enum.KeyCode.RightShift and u127 then
            u136.Visible = true
        end
    end)
    u27(u131.MouseButton1Up, function()
        if u126 then
            _TweenService:Create(u136, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Size = UDim2.new(0, 615, 0, 344),
            }):Play()

            u131.Ico.Image = 'rbxassetid://7072719338'

            wait(0.02)

            u136.ClipsDescendants = false
            u133.Visible = true
            u135.Visible = true
        else
            u136.ClipsDescendants = true
            u135.Visible = false
            u131.Ico.Image = 'rbxassetid://7072720870'

            _TweenService:Create(u136, TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                Size = UDim2.new(0, u134.TextBounds.X + 140, 0, 50),
            }):Play()
            wait(0.1)

            u133.Visible = false
        end

        u126 = not u126
    end)
    u27(v130.MouseButton1Up, function()
        u7:MakeNotification({
            Name = '\u{fffd}\u{fffd}\u{5ba2}V5',
            Content = '\u{fffd}\u{fffd}\u{8fce}\u{4e0b}\u{6b21}\u{4f7f}\u{7528}QWQ',
            Image = 'rbxassetid://119610517060391',
            Time = 5,
        })
        task.wait(1)
        _ScreenGui:Destroy()
    end)
    u7:MakeNotification({
        Name = '\u{fffd}\u{fffd}\u{5ba2}V5',
        Content = '\u{fffd}\u{fffd}\u{5728}\u{6267}\u{884c}...',
        Image = 'rbxassetid://119610517060391',
        Time = 5,
    })

    local function v140()
        u136.Visible = false

        local v138 = u65(u60('Image', u128.IntroIcon), {
            Parent = _ScreenGui,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.4, 0),
            Size = UDim2.new(0, 28, 0, 28),
            ImageColor3 = Color3.fromRGB(255, 255, 255),
            ImageTransparency = 1,
        })
        local v139 = u65(u60('Label', u128.IntroText, 14), {
            Parent = _ScreenGui,
            Size = UDim2.new(1, 0, 1, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 19, 0.5, 0),
            TextXAlignment = Enum.TextXAlignment.Center,
            Font = Enum.Font.GothamBold,
            TextTransparency = 1,
        })

        _TweenService:Create(v138, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ImageTransparency = 0,
            Position = UDim2.new(0.5, 0, 0.5, 0),
        }):Play()
        wait(0.8)
        _TweenService:Create(v138, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = UDim2.new(0.5, -(v139.TextBounds.X / 2), 0.5, 0),
        }):Play()
        wait(0.3)
        _TweenService:Create(v139, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()
        wait(2)
        _TweenService:Create(v139, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 1}):Play()

        u136.Visible = true

        v138:Destroy()
        v139:Destroy()
    end

    if u128.IntroEnabled then
        v140()
    end

    return {
        MakeTab = function(_, p141)
            local v142 = p141 or {}

            v142.Name = v142.Name or 'Tab'
            v142.Icon = v142.Icon or ''
            v142.PremiumOnly = v142.PremiumOnly or false

            local u143 = u69(u65(u60('Button'), {
                Size = UDim2.new(1, 0, 0, 30),
                Parent = u129,
            }), {
                u78(u65(u60('Image', v142.Icon), {
                    AnchorPoint = Vector2.new(0, 0.5),
                    Size = UDim2.new(0, 18, 0, 18),
                    Position = UDim2.new(0, 10, 0.5, 0),
                    ImageTransparency = 0.4,
                    Name = 'Ico',
                }), 'Text'),
                u78(u65(u60('Label', v142.Name, 14), {
                    Size = UDim2.new(1, -35, 1, 0),
                    Position = UDim2.new(0, 35, 0, 0),
                    Font = Enum.Font.GothamSemibold,
                    TextTransparency = 0.4,
                    Name = 'Title',
                }), 'Text'),
            })

            if u12(v142.Icon) ~= nil then
                u143.Ico.Image = u12(v142.Icon)
            end

            local u144 = u78(u69(u65(u60('ScrollFrame', Color3.fromRGB(255, 255, 255), 5), {
                Size = UDim2.new(1, -150, 1, -50),
                Position = UDim2.new(0, 150, 0, 50),
                Parent = u136,
                Visible = false,
                Name = 'ItemContainer',
            }), {
                u60('List', 0, 6),
                u60('Padding', 15, 10, 10, 15),
            }), 'Divider')

            u27(u144.UIListLayout:GetPropertyChangedSignal('AbsoluteContentSize'), function()
                u144.CanvasSize = UDim2.new(0, 0, 0, u144.UIListLayout.AbsoluteContentSize.Y + 30)
            end)

            if u125 then
                u125 = false
                u143.Ico.ImageTransparency = 0
                u143.Title.TextTransparency = 0
                u143.Title.Font = Enum.Font.GothamBlack
                u144.Visible = true
            end

            u27(u143.MouseButton1Click, function()
                local v145 = next
                local v146, v147 = u129:GetChildren()

                while true do
                    local v148

                    v147, v148 = v145(v146, v147)

                    if v147 == nil then
                        break
                    end
                    if v148:IsA('TextButton') then
                        v148.Title.Font = Enum.Font.GothamSemibold

                        _TweenService:Create(v148.Ico, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {ImageTransparency = 0.4}):Play()
                        _TweenService:Create(v148.Title, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {TextTransparency = 0.4}):Play()
                    end
                end

                local v149 = next
                local v150, v151 = u136:GetChildren()

                while true do
                    local v152

                    v151, v152 = v149(v150, v151)

                    if v151 == nil then
                        break
                    end
                    if v152.Name == 'ItemContainer' then
                        v152.Visible = false
                    end
                end

                _TweenService:Create(u143.Ico, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {ImageTransparency = 0}):Play()
                _TweenService:Create(u143.Title, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()

                u143.Title.Font = Enum.Font.GothamBlack
                u144.Visible = true
            end)

            local function u264(p153)
                return {
                    AddLabel = function(_, p154)
                        local u155 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 5), {
                            Size = UDim2.new(1, 0, 0, 30),
                            BackgroundTransparency = 0.7,
                            Parent = p153,
                        }), {
                            u78(u65(u60('Label', p154, 15), {
                                Size = UDim2.new(1, -12, 1, 0),
                                Position = UDim2.new(0, 12, 0, 0),
                                Font = Enum.Font.GothamBold,
                                Name = 'Content',
                            }), 'Text'),
                            u78(u60('Stroke'), 'Stroke'),
                        }), 'Second')

                        return {
                            Set = function(_, p156)
                                u155.Content.Text = p156
                            end,
                        }
                    end,
                    AddParagraph = function(_, p157, p158)
                        local u159 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 5), {
                            Size = UDim2.new(1, 0, 0, 30),
                            BackgroundTransparency = 0.7,
                            Parent = p153,
                        }), {
                            u78(u65(u60('Label', p157 or 'Text', 15), {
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

                        u27(u159.Content:GetPropertyChangedSignal('Text'), function()
                            u159.Content.Size = UDim2.new(1, -24, 0, u159.Content.TextBounds.Y)
                            u159.Size = UDim2.new(1, 0, 0, u159.Content.TextBounds.Y + 35)
                        end)

                        u159.Content.Text = p158 or 'Content'

                        return {
                            Set = function(_, p160)
                                u159.Content.Text = p160
                            end,
                        }
                    end,
                    AddButton = function(_, p161)
                        local u162 = p161 or {}

                        u162.Name = u162.Name or 'Button'
                        u162.Callback = u162.Callback or function() end
                        u162.Icon = u162.Icon or 'rbxassetid://3944703587'

                        local v163 = {}
                        local v164 = u65(u60('Button'), {
                            Size = UDim2.new(1, 0, 1, 0),
                        })
                        local u165 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 5), {
                            Size = UDim2.new(1, 0, 0, 33),
                            Parent = p153,
                        }), {
                            u78(u65(u60('Label', u162.Name, 15), {
                                Size = UDim2.new(1, -12, 1, 0),
                                Position = UDim2.new(0, 12, 0, 0),
                                Font = Enum.Font.GothamBold,
                                Name = 'Content',
                            }), 'Text'),
                            u78(u65(u60('Image', u162.Icon), {
                                Size = UDim2.new(0, 20, 0, 20),
                                Position = UDim2.new(1, -30, 0, 7),
                            }), 'TextDark'),
                            u78(u60('Stroke'), 'Stroke'),
                            v164,
                        }), 'Second')

                        u27(v164.MouseEnter, function()
                            _TweenService:Create(u165, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 3, u7.Themes[u7.SelectedTheme].Second.G * 255 + 3, u7.Themes[u7.SelectedTheme].Second.B * 255 + 3),
                            }):Play()
                        end)
                        u27(v164.MouseLeave, function()
                            _TweenService:Create(u165, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = u7.Themes[u7.SelectedTheme].Second,
                            }):Play()
                        end)
                        u27(v164.MouseButton1Up, function()
                            _TweenService:Create(u165, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 3, u7.Themes[u7.SelectedTheme].Second.G * 255 + 3, u7.Themes[u7.SelectedTheme].Second.B * 255 + 3),
                            }):Play()
                            spawn(function()
                                u162.Callback()
                            end)
                        end)
                        u27(v164.MouseButton1Down, function()
                            _TweenService:Create(u165, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 6, u7.Themes[u7.SelectedTheme].Second.G * 255 + 6, u7.Themes[u7.SelectedTheme].Second.B * 255 + 6),
                            }):Play()
                        end)

                        function v163.Set(_, p166)
                            u165.Content.Text = p166
                        end

                        return v163
                    end,
                    AddToggle = function(_, p167)
                        local u168 = p167 or {}

                        u168.Name = u168.Name or 'Toggle'
                        u168.Default = u168.Default or false
                        u168.Callback = u168.Callback or function() end
                        u168.Color = u168.Color or Color3.fromRGB(9, 99, 195)
                        u168.Flag = u168.Flag or nil
                        u168.Save = u168.Save or false

                        local u169 = {
                            Value = u168.Default,
                            Save = u168.Save,
                        }
                        local v170 = u65(u60('Button'), {
                            Size = UDim2.new(1, 0, 1, 0),
                        })
                        local u171 = u69(u65(u60('RoundFrame', u168.Color, 0, 4), {
                            Size = UDim2.new(0, 24, 0, 24),
                            Position = UDim2.new(1, -24, 0.5, 0),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                        }), {
                            u65(u60('Stroke'), {
                                Color = u168.Color,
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
                        local u172 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 5), {
                            Size = UDim2.new(1, 0, 0, 38),
                            Parent = p153,
                        }), {
                            u78(u65(u60('Label', u168.Name, 15), {
                                Size = UDim2.new(1, -12, 1, 0),
                                Position = UDim2.new(0, 12, 0, 0),
                                Font = Enum.Font.GothamBold,
                                Name = 'Content',
                            }), 'Text'),
                            u78(u60('Stroke'), 'Stroke'),
                            u171,
                            v170,
                        }), 'Second')

                        function u169.Set(_, p173)
                            u169.Value = p173

                            _TweenService:Create(u171, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = u169.Value and u168.Color or u7.Themes.Default.Divider,
                            }):Play()
                            _TweenService:Create(u171.Stroke, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                Color = u169.Value and u168.Color or u7.Themes.Default.Stroke,
                            }):Play()
                            _TweenService:Create(u171.Ico, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                ImageTransparency = u169.Value and 0 or 1,
                                Size = u169.Value and UDim2.new(0, 20, 0, 20) or UDim2.new(0, 8, 0, 8),
                            }):Play()
                            u168.Callback(u169.Value)
                        end

                        local v174 = u169

                        u169.Set(v174, u169.Value)
                        u27(v170.MouseEnter, function()
                            _TweenService:Create(u172, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 3, u7.Themes[u7.SelectedTheme].Second.G * 255 + 3, u7.Themes[u7.SelectedTheme].Second.B * 255 + 3),
                            }):Play()
                        end)
                        u27(v170.MouseLeave, function()
                            _TweenService:Create(u172, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = u7.Themes[u7.SelectedTheme].Second,
                            }):Play()
                        end)
                        u27(v170.MouseButton1Up, function()
                            _TweenService:Create(u172, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 3, u7.Themes[u7.SelectedTheme].Second.G * 255 + 3, u7.Themes[u7.SelectedTheme].Second.B * 255 + 3),
                            }):Play()
                            u89(game.GameId)
                            u169:Set(not u169.Value)
                        end)
                        u27(v170.MouseButton1Down, function()
                            _TweenService:Create(u172, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 6, u7.Themes[u7.SelectedTheme].Second.G * 255 + 6, u7.Themes[u7.SelectedTheme].Second.B * 255 + 6),
                            }):Play()
                        end)

                        if u168.Flag then
                            u7.Flags[u168.Flag] = u169
                        end

                        return u169
                    end,
                    AddSlider = function(_, p175)
                        local u176 = p175 or {}

                        u176.Name = u176.Name or 'Slider'
                        u176.Min = u176.Min or 0
                        u176.Max = u176.Max or 100
                        u176.Increment = u176.Increment or 1
                        u176.Default = u176.Default or 50
                        u176.Callback = u176.Callback or function() end
                        u176.ValueName = u176.ValueName or ''
                        u176.Color = u176.Color or Color3.fromRGB(9, 149, 98)
                        u176.Flag = u176.Flag or nil
                        u176.Save = u176.Save or false

                        local u177 = {
                            Value = u176.Default,
                            Save = u176.Save,
                        }
                        local u178 = false
                        local u179 = u69(u65(u60('RoundFrame', u176.Color, 0, 5), {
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
                        local u180 = u69(u65(u60('RoundFrame', u176.Color, 0, 5), {
                            Size = UDim2.new(1, -24, 0, 26),
                            Position = UDim2.new(0, 12, 0, 30),
                            BackgroundTransparency = 0.9,
                        }), {
                            u65(u60('Stroke'), {
                                Color = u176.Color,
                            }),
                            u78(u65(u60('Label', 'value', 13), {
                                Size = UDim2.new(1, -12, 0, 14),
                                Position = UDim2.new(0, 12, 0, 6),
                                Font = Enum.Font.GothamBold,
                                Name = 'Value',
                                TextTransparency = 0.8,
                            }), 'Text'),
                            u179,
                        })

                        u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 4), {
                            Size = UDim2.new(1, 0, 0, 65),
                            Parent = p153,
                        }), {
                            u78(u65(u60('Label', u176.Name, 15), {
                                Size = UDim2.new(1, -12, 0, 14),
                                Position = UDim2.new(0, 12, 0, 10),
                                Font = Enum.Font.GothamBold,
                                Name = 'Content',
                            }), 'Text'),
                            u78(u60('Stroke'), 'Stroke'),
                            u180,
                        }), 'Second')
                        u180.InputBegan:Connect(function(p181)
                            if p181.UserInputType == Enum.UserInputType.MouseButton1 then
                                u178 = true
                            end
                        end)
                        u180.InputEnded:Connect(function(p182)
                            if p182.UserInputType == Enum.UserInputType.MouseButton1 then
                                u178 = false
                            end
                        end)
                        _UserInputService.InputChanged:Connect(function(p183)
                            if u178 and p183.UserInputType == Enum.UserInputType.MouseMovement then
                                local v184 = math.clamp((p183.Position.X - u180.AbsolutePosition.X) / u180.AbsoluteSize.X, 0, 1)

                                u177:Set(u176.Min + (u176.Max - u176.Min) * v184)
                                u89(game.GameId)
                            end
                        end)

                        function u177.Set(p185, p186)
                            p185.Value = math.clamp(u73(p186, u176.Increment), u176.Min, u176.Max)

                            _TweenService:Create(u179, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Size = UDim2.fromScale((p185.Value - u176.Min) / (u176.Max - u176.Min), 1),
                            }):Play()

                            u180.Value.Text = tostring(p185.Value) .. ' ' .. u176.ValueName
                            u179.Value.Text = tostring(p185.Value) .. ' ' .. u176.ValueName

                            u176.Callback(p185.Value)
                        end

                        local v187 = u177

                        u177.Set(v187, u177.Value)

                        if u176.Flag then
                            u7.Flags[u176.Flag] = u177
                        end

                        return u177
                    end,
                    AddDropdown = function(_, p188)
                        local u189 = p188 or {}

                        u189.Name = u189.Name or 'Dropdown'
                        u189.Options = u189.Options or {}
                        u189.Default = u189.Default or ''
                        u189.Callback = u189.Callback or function() end
                        u189.Flag = u189.Flag or nil
                        u189.Save = u189.Save or false

                        local u190 = {
                            Value = u189.Default,
                            Options = u189.Options,
                            Buttons = {},
                            Toggled = false,
                            Type = 'Dropdown',
                            Save = u189.Save,
                        }
                        local u191 = 5

                        if not table.find(u190.Options, u190.Value) then
                            u190.Value = '...'
                        end

                        local _List = u60('List')
                        local v193 = {_List}
                        local u194 = u78(u65(u69(u60('ScrollFrame', Color3.fromRGB(40, 40, 40), 4), v193), {
                            Parent = p153,
                            Position = UDim2.new(0, 0, 0, 38),
                            Size = UDim2.new(1, 0, 1, -38),
                            ClipsDescendants = true,
                        }), 'Divider')
                        local v195 = u65(u60('Button'), {
                            Size = UDim2.new(1, 0, 1, 0),
                        })
                        local u196 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 5), {
                            Size = UDim2.new(1, 0, 0, 38),
                            Parent = p153,
                            ClipsDescendants = true,
                        }), {
                            u194,
                            u65(u69(u60('TFrame'), {
                                u78(u65(u60('Label', u189.Name, 15), {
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
                                v195,
                            }), {
                                Size = UDim2.new(1, 0, 0, 38),
                                ClipsDescendants = true,
                                Name = 'F',
                            }),
                            u78(u60('Stroke'), 'Stroke'),
                            u60('Corner'),
                        }), 'Second')
                        local v197 = _List

                        u27(_List.GetPropertyChangedSignal(v197, 'AbsoluteContentSize'), function()
                            u194.CanvasSize = UDim2.new(0, 0, 0, _List.AbsoluteContentSize.Y)
                        end)

                        local function u204(p198)
                            local v199, v200, v201 = pairs(p198)

                            while true do
                                local u202

                                v201, u202 = v199(v200, v201)

                                if v201 == nil then
                                    break
                                end

                                local v203 = u78(u65(u69(u60('Button', Color3.fromRGB(40, 40, 40)), {
                                    u60('Corner', 0, 6),
                                    u78(u65(u60('Label', u202, 13, 0.4), {
                                        Position = UDim2.new(0, 8, 0, 0),
                                        Size = UDim2.new(1, -8, 1, 0),
                                        Name = 'Title',
                                    }), 'Text'),
                                }), {
                                    Parent = u194,
                                    Size = UDim2.new(1, 0, 0, 28),
                                    BackgroundTransparency = 1,
                                    ClipsDescendants = true,
                                }), 'Divider')

                                u27(v203.MouseButton1Click, function()
                                    u190:Set(u202)
                                    u89(game.GameId)
                                end)

                                u190.Buttons[u202] = v203
                            end
                        end

                        function u190.Refresh(_, p205, p206)
                            if p206 then
                                local v207, v208, v209 = pairs(u190.Buttons)

                                while true do
                                    local v210

                                    v209, v210 = v207(v208, v209)

                                    if v209 == nil then
                                        break
                                    end

                                    v210:Destroy()
                                end

                                table.clear(u190.Options)
                                table.clear(u190.Buttons)
                            end

                            u190.Options = p205

                            u204(u190.Options)
                        end
                        function u190.Set(_, p211)
                            if table.find(u190.Options, p211) then
                                u190.Value = p211
                                u196.F.Selected.Text = u190.Value

                                local v212, v213, v214 = pairs(u190.Buttons)

                                while true do
                                    local v215

                                    v214, v215 = v212(v213, v214)

                                    if v214 == nil then
                                        break
                                    end

                                    _TweenService:Create(v215, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1}):Play()
                                    _TweenService:Create(v215.Title, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0.4}):Play()
                                end

                                _TweenService:Create(u190.Buttons[p211], TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0}):Play()
                                _TweenService:Create(u190.Buttons[p211].Title, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()

                                return u189.Callback(u190.Value)
                            end

                            u190.Value = '...'
                            u196.F.Selected.Text = u190.Value

                            local v216, v217, v218 = pairs(u190.Buttons)

                            while true do
                                local v219

                                v218, v219 = v216(v217, v218)

                                if v218 == nil then
                                    break
                                end

                                _TweenService:Create(v219, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1}):Play()
                                _TweenService:Create(v219.Title, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0.4}):Play()
                            end
                        end

                        u27(v195.MouseButton1Click, function()
                            u190.Toggled = not u190.Toggled
                            u196.F.Line.Visible = u190.Toggled

                            _TweenService:Create(u196.F.Ico, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Rotation = u190.Toggled and 180 or 0,
                            }):Play()

                            if u191 >= #u190.Options then
                                _TweenService:Create(u196, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Size = u190.Toggled and UDim2.new(1, 0, 0, _List.AbsoluteContentSize.Y + 38) or UDim2.new(1, 0, 0, 38),
                                }):Play()
                            else
                                _TweenService:Create(u196, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                    Size = u190.Toggled and UDim2.new(1, 0, 0, 38 + u191 * 28) or UDim2.new(1, 0, 0, 38),
                                }):Play()
                            end
                        end)
                        u190:Refresh(u190.Options, false)
                        u190:Set(u190.Value)

                        if u189.Flag then
                            u7.Flags[u189.Flag] = u190
                        end

                        return u190
                    end,
                    AddBind = function(_, p220)
                        p220.Name = p220.Name or 'Bind'
                        p220.Default = p220.Default or Enum.KeyCode.Unknown
                        p220.Hold = p220.Hold or false
                        p220.Callback = p220.Callback or function() end
                        p220.Flag = p220.Flag or nil
                        p220.Save = p220.Save or false

                        local u221 = {}
                        local v222 = Value

                        u221.Binding = false
                        u221.Type = 'Bind'
                        u221.Save = p220.Save

                        __set_list(u221, 1, {v222})

                        local u223 = false
                        local v224 = u65(u60('Button'), {
                            Size = UDim2.new(1, 0, 1, 0),
                        })
                        local u225 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 4), {
                            Size = UDim2.new(0, 24, 0, 24),
                            Position = UDim2.new(1, -12, 0.5, 0),
                            AnchorPoint = Vector2.new(1, 0.5),
                        }), {
                            u78(u60('Stroke'), 'Stroke'),
                            u78(u65(u60('Label', p220.Name, 14), {
                                Size = UDim2.new(1, 0, 1, 0),
                                Font = Enum.Font.GothamBold,
                                TextXAlignment = Enum.TextXAlignment.Center,
                                Name = 'Value',
                            }), 'Text'),
                        }), 'Main')
                        local u226 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 5), {
                            Size = UDim2.new(1, 0, 0, 38),
                            Parent = p153,
                        }), {
                            u78(u65(u60('Label', p220.Name, 15), {
                                Size = UDim2.new(1, -12, 1, 0),
                                Position = UDim2.new(0, 12, 0, 0),
                                Font = Enum.Font.GothamBold,
                                Name = 'Content',
                            }), 'Text'),
                            u78(u60('Stroke'), 'Stroke'),
                            u225,
                            v224,
                        }), 'Second')

                        u27(u225.Value:GetPropertyChangedSignal('Text'), function()
                            _TweenService:Create(u225, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                Size = UDim2.new(0, u225.Value.TextBounds.X + 16, 0, 24),
                            }):Play()
                        end)
                        u27(v224.InputEnded, function(p227)
                            if p227.UserInputType == Enum.UserInputType.MouseButton1 then
                                if u221.Binding then
                                    return
                                end

                                u221.Binding = true
                                u225.Value.Text = ''
                            end
                        end)
                        u27(_UserInputService.InputBegan, function(p228)
                            if not _UserInputService:GetFocusedTextBox() then
                                if (p228.KeyCode.Name == u221.Value or p228.UserInputType.Name == u221.Value) and not u221.Binding then
                                    if p220.Hold then
                                        u223 = true

                                        p220.Callback(u223)
                                    else
                                        p220.Callback()
                                    end
                                elseif u221.Binding then
                                    local u229 = nil

                                    pcall(function()
                                        if not u97(u91, p228.KeyCode) then
                                            u229 = p228.KeyCode
                                        end
                                    end)
                                    pcall(function()
                                        if u97(u90, p228.UserInputType) and not u229 then
                                            u229 = p228.UserInputType
                                        end
                                    end)

                                    u229 = u229 or u221.Value

                                    u221:Set(u229)
                                    u89(game.GameId)
                                end
                            end
                        end)
                        u27(_UserInputService.InputEnded, function(p230)
                            if (p230.KeyCode.Name == u221.Value or p230.UserInputType.Name == u221.Value) and (p220.Hold and u223) then
                                u223 = false

                                p220.Callback(u223)
                            end
                        end)
                        u27(v224.MouseEnter, function()
                            _TweenService:Create(u226, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 3, u7.Themes[u7.SelectedTheme].Second.G * 255 + 3, u7.Themes[u7.SelectedTheme].Second.B * 255 + 3),
                            }):Play()
                        end)
                        u27(v224.MouseLeave, function()
                            _TweenService:Create(u226, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = u7.Themes[u7.SelectedTheme].Second,
                            }):Play()
                        end)
                        u27(v224.MouseButton1Up, function()
                            _TweenService:Create(u226, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 3, u7.Themes[u7.SelectedTheme].Second.G * 255 + 3, u7.Themes[u7.SelectedTheme].Second.B * 255 + 3),
                            }):Play()
                        end)
                        u27(v224.MouseButton1Down, function()
                            _TweenService:Create(u226, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 6, u7.Themes[u7.SelectedTheme].Second.G * 255 + 6, u7.Themes[u7.SelectedTheme].Second.B * 255 + 6),
                            }):Play()
                        end)

                        function u221.Set(_, p231)
                            u221.Binding = false
                            u221.Value = p231 or u221.Value
                            u221.Value = u221.Value.Name or u221.Value
                            u225.Value.Text = u221.Value
                        end

                        local v232 = u221

                        u221.Set(v232, p220.Default)

                        if p220.Flag then
                            u7.Flags[p220.Flag] = u221
                        end

                        return u221
                    end,
                    AddTextbox = function(_, p233)
                        local u234 = p233 or {}

                        u234.Name = u234.Name or 'Textbox'
                        u234.Default = u234.Default or ''
                        u234.TextDisappear = u234.TextDisappear or false
                        u234.Callback = u234.Callback or function() end

                        local v235 = u65(u60('Button'), {
                            Size = UDim2.new(1, 0, 1, 0),
                        })
                        local u236 = u78(u55('TextBox', {
                            Size = UDim2.new(1, 0, 1, 0),
                            BackgroundTransparency = 1,
                            TextColor3 = Color3.fromRGB(255, 255, 255),
                            PlaceholderColor3 = Color3.fromRGB(210, 210, 210),
                            PlaceholderText = '[Input]',
                            Font = Enum.Font.GothamSemibold,
                            TextXAlignment = Enum.TextXAlignment.Center,
                            TextSize = 14,
                            ClearTextOnFocus = false,
                        }), 'Text')
                        local u237 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 4), {
                            Size = UDim2.new(0, 24, 0, 24),
                            Position = UDim2.new(1, -12, 0.5, 0),
                            AnchorPoint = Vector2.new(1, 0.5),
                        }), {
                            u78(u60('Stroke'), 'Stroke'),
                            u236,
                        }), 'Main')
                        local u238 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 5), {
                            Size = UDim2.new(1, 0, 0, 38),
                            Parent = p153,
                        }), {
                            u78(u65(u60('Label', u234.Name, 15), {
                                Size = UDim2.new(1, -12, 1, 0),
                                Position = UDim2.new(0, 12, 0, 0),
                                Font = Enum.Font.GothamBold,
                                Name = 'Content',
                            }), 'Text'),
                            u78(u60('Stroke'), 'Stroke'),
                            u237,
                            v235,
                        }), 'Second')
                        local v239 = u236

                        u27(u236.GetPropertyChangedSignal(v239, 'Text'), function()
                            _TweenService:Create(u237, TweenInfo.new(0.45, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                Size = UDim2.new(0, u236.TextBounds.X + 16, 0, 24),
                            }):Play()
                        end)
                        u27(u236.FocusLost, function()
                            u234.Callback(u236.Text)

                            if u234.TextDisappear then
                                u236.Text = ''
                            end
                        end)

                        u236.Text = u234.Default

                        u27(v235.MouseEnter, function()
                            _TweenService:Create(u238, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 3, u7.Themes[u7.SelectedTheme].Second.G * 255 + 3, u7.Themes[u7.SelectedTheme].Second.B * 255 + 3),
                            }):Play()
                        end)
                        u27(v235.MouseLeave, function()
                            _TweenService:Create(u238, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = u7.Themes[u7.SelectedTheme].Second,
                            }):Play()
                        end)
                        u27(v235.MouseButton1Up, function()
                            _TweenService:Create(u238, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 3, u7.Themes[u7.SelectedTheme].Second.G * 255 + 3, u7.Themes[u7.SelectedTheme].Second.B * 255 + 3),
                            }):Play()
                            u236:CaptureFocus()
                        end)
                        u27(v235.MouseButton1Down, function()
                            _TweenService:Create(u238, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                                BackgroundColor3 = Color3.fromRGB(u7.Themes[u7.SelectedTheme].Second.R * 255 + 6, u7.Themes[u7.SelectedTheme].Second.G * 255 + 6, u7.Themes[u7.SelectedTheme].Second.B * 255 + 6),
                            }):Play()
                        end)
                    end,
                    AddColorpicker = function(_, p240)
                        local u241 = p240 or {}

                        u241.Name = u241.Name or 'Colorpicker'
                        u241.Default = u241.Default or Color3.fromRGB(255, 255, 255)
                        u241.Callback = u241.Callback or function() end
                        u241.Flag = u241.Flag or nil
                        u241.Save = u241.Save or false

                        local u242 = 1
                        local u243 = 1
                        local u244 = 1
                        local u245 = {
                            Value = u241.Default,
                            Toggled = false,
                            Type = 'Colorpicker',
                            Save = u241.Save,
                        }
                        local _ImageLabel2 = u55('ImageLabel', {
                            Size = UDim2.new(0, 18, 0, 18),
                            Position = UDim2.new(select(3, Color3.toHSV(u245.Value))),
                            ScaleType = Enum.ScaleType.Fit,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            BackgroundTransparency = 1,
                            Image = 'http://www.roblox.com/asset/?id=4805639000',
                        })
                        local _ImageLabel3 = u55('ImageLabel', {
                            Size = UDim2.new(0, 18, 0, 18),
                            Position = UDim2.new(0.5, 0, 1 - select(1, Color3.toHSV(u245.Value))),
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
                        local v251 = u65(u60('Button'), {
                            Size = UDim2.new(1, 0, 1, 0),
                        })
                        local u252 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 4), {
                            Size = UDim2.new(0, 24, 0, 24),
                            Position = UDim2.new(1, -12, 0.5, 0),
                            AnchorPoint = Vector2.new(1, 0.5),
                        }), {
                            u78(u60('Stroke'), 'Stroke'),
                        }), 'Main')
                        local u253 = u78(u69(u65(u60('RoundFrame', Color3.fromRGB(255, 255, 255), 0, 5), {
                            Size = UDim2.new(1, 0, 0, 38),
                            Parent = p153,
                        }), {
                            u65(u69(u60('TFrame'), {
                                u78(u65(u60('Label', u241.Name, 15), {
                                    Size = UDim2.new(1, -12, 1, 0),
                                    Position = UDim2.new(0, 12, 0, 0),
                                    Font = Enum.Font.GothamBold,
                                    Name = 'Content',
                                }), 'Text'),
                                u252,
                                v251,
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

                        u27(v251.MouseButton1Click, function()
                            u245.Toggled = not u245.Toggled

                            _TweenService:Create(u253, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                Size = u245.Toggled and UDim2.new(1, 0, 0, 148) or UDim2.new(1, 0, 0, 38),
                            }):Play()

                            _ImageLabel4.Visible = u245.Toggled
                            _Frame.Visible = u245.Toggled
                            u253.F.Line.Visible = u245.Toggled
                        end)

                        local function u254()
                            u252.BackgroundColor3 = Color3.fromHSV(u242, u243, u244)
                            _ImageLabel4.BackgroundColor3 = Color3.fromHSV(u242, 1, 1)

                            u245:Set(u252.BackgroundColor3)
                            u241.Callback(u252.BackgroundColor3)
                            u89(game.GameId)
                        end

                        u242 = 1 - math.clamp(_ImageLabel3.AbsolutePosition.Y - _Frame.AbsolutePosition.Y, 0, _Frame.AbsoluteSize.Y) / _Frame.AbsoluteSize.Y
                        u243 = math.clamp(_ImageLabel2.AbsolutePosition.X - _ImageLabel4.AbsolutePosition.X, 0, _ImageLabel4.AbsoluteSize.X) / _ImageLabel4.AbsoluteSize.X
                        u244 = 1 - math.clamp(_ImageLabel2.AbsolutePosition.Y - _ImageLabel4.AbsolutePosition.Y, 0, _ImageLabel4.AbsoluteSize.Y) / _ImageLabel4.AbsoluteSize.Y

                        u27(_ImageLabel4.InputBegan, function(p255)
                            if p255.UserInputType == Enum.UserInputType.MouseButton1 then
                                if ColorInput then
                                    ColorInput:Disconnect()
                                end

                                ColorInput = u27(_RunService.RenderStepped, function()
                                    local v256 = math.clamp(u5.X - _ImageLabel4.AbsolutePosition.X, 0, _ImageLabel4.AbsoluteSize.X) / _ImageLabel4.AbsoluteSize.X
                                    local v257 = math.clamp(u5.Y - _ImageLabel4.AbsolutePosition.Y, 0, _ImageLabel4.AbsoluteSize.Y) / _ImageLabel4.AbsoluteSize.Y

                                    _ImageLabel2.Position = UDim2.new(v256, 0, v257, 0)
                                    u243 = v256
                                    u244 = 1 - v257

                                    u254()
                                end)
                            end
                        end)
                        u27(_ImageLabel4.InputEnded, function(p258)
                            if p258.UserInputType == Enum.UserInputType.MouseButton1 and ColorInput then
                                ColorInput:Disconnect()
                            end
                        end)
                        u27(_Frame.InputBegan, function(p259)
                            if p259.UserInputType == Enum.UserInputType.MouseButton1 then
                                if HueInput then
                                    HueInput:Disconnect()
                                end

                                HueInput = u27(_RunService.RenderStepped, function()
                                    local v260 = math.clamp(u5.Y - _Frame.AbsolutePosition.Y, 0, _Frame.AbsoluteSize.Y) / _Frame.AbsoluteSize.Y

                                    _ImageLabel3.Position = UDim2.new(0.5, 0, v260, 0)
                                    u242 = 1 - v260

                                    u254()
                                end)
                            end
                        end)
                        u27(_Frame.InputEnded, function(p261)
                            if p261.UserInputType == Enum.UserInputType.MouseButton1 and HueInput then
                                HueInput:Disconnect()
                            end
                        end)

                        function u245.Set(_, p262)
                            u245.Value = p262
                            u252.BackgroundColor3 = u245.Value

                            u241.Callback(u245.Value)
                        end

                        local v263 = u245

                        u245.Set(v263, u245.Value)

                        if u241.Flag then
                            u7.Flags[u241.Flag] = u245
                        end

                        return u245
                    end,
                }
            end

            local v272 = {
                AddSection = function(_, p265)
                    p265.Name = p265.Name or 'Section'

                    local u266 = u69(u65(u60('TFrame'), {
                        Size = UDim2.new(1, 0, 0, 26),
                        Parent = u144,
                    }), {
                        u78(u65(u60('Label', p265.Name, 14), {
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

                    u27(u266.Holder.UIListLayout:GetPropertyChangedSignal('AbsoluteContentSize'), function()
                        u266.Size = UDim2.new(1, 0, 0, u266.Holder.UIListLayout.AbsoluteContentSize.Y + 31)
                        u266.Holder.Size = UDim2.new(1, 0, 0, u266.Holder.UIListLayout.AbsoluteContentSize.Y)
                    end)

                    local v267 = next
                    local v268, v269 = u264(u266.Holder)
                    local v270 = {}

                    while true do
                        local v271

                        v269, v271 = v267(v268, v269)

                        if v269 == nil then
                            break
                        end

                        v270[v269] = v271
                    end

                    return v270
                end,
            }
            local v273 = next
            local v274, v275 = u264(u144)
            local v276 = u144

            while true do
                local v277

                v275, v277 = v273(v274, v275)

                if v275 == nil then
                    break
                end

                v272[v275] = v277
            end

            local v278

            if v142.PremiumOnly then
                local v279 = next

                v278 = v272

                local v280 = nil

                while true do
                    local v281

                    v280, v281 = v279(v272, v280)

                    if v280 == nil then
                        break
                    end

                    v278[v280] = function() end
                end

                v276:FindFirstChild('UIListLayout'):Destroy()
                v276:FindFirstChild('UIPadding'):Destroy()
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
                v278 = v272
            end

            return v278
        end,
    }
end
function u7.Destroy(_)
    _ScreenGui:Destroy()
end

return u7
