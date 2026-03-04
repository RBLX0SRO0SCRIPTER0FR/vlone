
local u1 = {
    Cor_Hub = Color3.fromRGB(0, 0, 0),
    Cor_Options = Color3.fromRGB(15, 15, 15),
    Cor_Stroke = Color3.fromRGB(60, 60, 60),
    Cor_Text = Color3.fromRGB(255, 255, 255),
    Cor_Red = Color3.fromRGB(255, 0, 0),
    Cor_Purple = Color3.fromRGB(255, 255, 255),
    Cor_LightBlue = Color3.fromRGB(255, 255, 255),
    Cor_Blue = Color3.fromRGB(0, 15, 255),
    Cor_DarkText = Color3.fromRGB(140, 140, 140),
    Corner_Radius = UDim.new(0, 4),
    Text_Font = Enum.Font.FredokaOne,
}
local _CoreGui = game:GetService('CoreGui')
local _TweenService = game:GetService('TweenService')
local _UserInputService = game:GetService('UserInputService')

local function u11(p5, p6, p7)
    local u8 = Instance.new(p5, p6)

    if p7 then
        table.foreach(p7, function(p9, p10)
            u8[p9] = p10
        end)
    end

    return u8
end

local _SoundService = game:GetService('SoundService')
local _Sound = Instance.new('Sound')

_Sound.SoundId = 'rbxassetid://876939830'
_Sound.Volume = 1
_Sound.Looped = false
_Sound.Name = 'UIClickSound'
_Sound.Parent = _SoundService

local function u14()
    if _Sound.IsPlaying then
        _Sound:Stop()
    end

    _Sound:Play()
end
local function u19(p15, p16)
    if p15 and p16 then
        table.foreach(p16, function(p17, p18)
            p15[p17] = p18
        end)
    end

    return p15
end
local function u23(p20, p21)
    local _UICorner = u11('UICorner', p20)

    _UICorner.CornerRadius = u1.Corner_Radius

    if p21 then
        u19(_UICorner, p21)
    end

    return _UICorner
end
local function u26()
    local _Sound2 = Instance.new('Sound')

    _Sound2.SoundId = 'rbxassetid://139421450430380'
    _Sound2.Volume = 1
    _Sound2.Parent = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')

    local v25 = _Sound2

    _Sound2.Play(v25)
    _Sound2.Ended:Connect(function()
        _Sound2:Destroy()
    end)
end
local function u30(p27, p28)
    local _UIStroke = u11('UIStroke', p27)

    _UIStroke.Color = u1.Cor_Stroke
    _UIStroke.ApplyStrokeMode = 'Border'

    if p28 then
        u19(_UIStroke, p28)
    end

    return _UIStroke
end
local function u37(p31, p32, p33, p34, p35)
    local v36 = _TweenService:Create(p31, TweenInfo.new(p34, Enum.EasingStyle.Linear), {[p32] = p33})

    v36:Play()

    if p35 then
        v36.Completed:Wait()
    end
end
local function u39(p38)
    p38.MouseEnter:Connect(function()
        u37(p38, 'TextColor3', Color3.fromRGB(255, 0, 0), 0.4, true)
    end)
    p38.MouseLeave:Connect(function()
        u37(p38, 'TextColor3', u1.Cor_Text, 0.4, false)
    end)
end

local _ScreenGui = u11('ScreenGui', _CoreGui, {
    Name = 'Chris HUB library',
})

ScreenFind = _CoreGui:FindFirstChild(_ScreenGui.Name)

if ScreenFind and ScreenFind ~= _ScreenGui then
    ScreenFind:Destroy()
end

function DestroyScript()
    _ScreenGui:Destroy()
end

local _Frame = u11('Frame', _ScreenGui, {
    Size = UDim2.new(0, 300, 1, 0),
    Position = UDim2.new(1, 0, 0, 0),
    AnchorPoint = Vector2.new(1, 0),
    BackgroundTransparency = 1,
})

u11('UIPadding', _Frame, {
    PaddingLeft = UDim.new(0, 25),
    PaddingTop = UDim.new(0, 25),
    PaddingBottom = UDim.new(0, 50),
})
u11('UIListLayout', _Frame, {
    Padding = UDim.new(0, 15),
    VerticalAlignment = 'Bottom',
})

function MakeNotifi(p42)
    local v43 = p42.Title or 'Chris HUB'
    local v44 = p42.Text or 'Notification'
    local u45 = p42.Time or 5
    local _Frame2 = u11('Frame', _Frame, {
        Size = UDim2.new(2, 0, 0, 0),
        BackgroundTransparency = 1,
        AutomaticSize = 'Y',
        Name = 'Title',
    })
    local _Frame3 = u11('Frame', _Frame2, {
        Size = UDim2.new(0, _Frame.Size.X.Offset - 50, 0, 0),
        BackgroundColor3 = u1.Cor_Hub,
        Position = UDim2.new(0, _Frame.Size.X.Offset, 0, 0),
        AutomaticSize = 'Y',
    })

    u23(_Frame3)
    u11('TextLabel', _Frame3, {
        Size = UDim2.new(1, 0, 0, 25),
        Font = u1.Text_Font,
        BackgroundTransparency = 1,
        Text = v43,
        TextSize = 20,
        Position = UDim2.new(0, 20, 0, 5),
        TextXAlignment = 'Left',
        TextColor3 = u1.Cor_Text,
        TextWrapped = true,
    })

    local _TextButton = u11('TextButton', _Frame3, {
        Text = '\u{fffd}',
        Font = u1.Text_Font,
        TextSize = 25,
        BackgroundTransparency = 1,
        TextColor3 = Color3.fromRGB(200, 200, 200),
        Position = UDim2.new(1, -5, 0, 5),
        AnchorPoint = Vector2.new(1, 0),
        Size = UDim2.new(0, 25, 0, 25),
    })

    u11('TextLabel', _Frame3, {
        Size = UDim2.new(1, -30, 0, 0),
        Position = UDim2.new(0, 20, 0, _TextButton.Size.Y.Offset + 10),
        TextSize = 15,
        TextColor3 = u1.Cor_DarkText,
        TextXAlignment = 'Left',
        TextYAlignment = 'Top',
        AutomaticSize = 'Y',
        Text = v44,
        Font = u1.Text_Font,
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
        TextWrapped = true,
    })

    local _Frame4 = u11('Frame', _Frame3, {
        Size = UDim2.new(1, 0, 0, 2),
        BackgroundColor3 = u1.Cor_Stroke,
        Position = UDim2.new(0, 2, 0, 30),
        BorderSizePixel = 0,
    })

    u23(_Frame4)
    u11('Frame', _Frame3, {
        Size = UDim2.new(0, 0, 0, 5),
        Position = UDim2.new(0, 0, 1, 5),
        BackgroundTransparency = 1,
    })
    u26()
    task.spawn(function()
        u37(_Frame4, 'Size', UDim2.new(0, 0, 0, 2), u45, true)
    end)
    _TextButton.MouseButton1Click:Connect(function()
        u14()
        u37(_Frame3, 'Position', UDim2.new(0, -20, 0, 0), 0.1, true)
        u37(_Frame3, 'Position', UDim2.new(0, _Frame.Size.X.Offset, 0, 0), 0.5, true)
        _Frame2:Destroy()
    end)
    task.spawn(function()
        u37(_Frame3, 'Position', UDim2.new(0, -20, 0, 0), 0.5, true)
        u37(_Frame3, 'Position', UDim2.new(), 0.1, true)
        task.wait(u45)

        if _Frame3 then
            u37(_Frame3, 'Position', UDim2.new(0, -20, 0, 0), 0.1, true)
            u37(_Frame3, 'Position', UDim2.new(0, _Frame.Size.X.Offset, 0, 0), 0.5, true)
            _Frame2:Destroy()
        end
    end)
end
function MakeSoundNotification(p50)
    local v51 = p50.Title or 'Chris HUB'
    local v52 = p50.Text or 'Notification'
    local u53 = p50.Time or 5
    local v54 = p50.Icon or 'rbxassetid://4384403532'
    local _Frame5 = u11('Frame', _Frame, {
        Size = UDim2.new(2, 0, 0, 0),
        BackgroundTransparency = 1,
        AutomaticSize = 'Y',
        Name = 'Title',
    })
    local _Frame6 = u11('Frame', _Frame5, {
        Size = UDim2.new(0, _Frame.Size.X.Offset - 50, 0, 0),
        BackgroundColor3 = u1.Cor_Hub,
        Position = UDim2.new(0, _Frame.Size.X.Offset, 0, 0),
        AutomaticSize = 'Y',
    })

    u23(_Frame6)
    u11('ImageLabel', _Frame6, {
        Size = UDim2.new(0, 22, 0, 22),
        Position = UDim2.new(0, 8, 0, 8),
        BackgroundTransparency = 1,
        Image = v54,
        ImageColor3 = u1.Cor_Text,
    })
    u11('TextLabel', _Frame6, {
        Size = UDim2.new(1, -60, 0, 25),
        Font = u1.Text_Font,
        BackgroundTransparency = 1,
        Text = v51,
        TextSize = 20,
        Position = UDim2.new(0, 35, 0, 5),
        TextXAlignment = 'Left',
        TextColor3 = u1.Cor_Text,
        TextWrapped = true,
    })

    local _TextButton2 = u11('TextButton', _Frame6, {
        Text = '\u{fffd}',
        Font = u1.Text_Font,
        TextSize = 25,
        BackgroundTransparency = 1,
        TextColor3 = Color3.fromRGB(200, 200, 200),
        Position = UDim2.new(1, -5, 0, 5),
        AnchorPoint = Vector2.new(1, 0),
        Size = UDim2.new(0, 25, 0, 25),
    })

    u11('TextLabel', _Frame6, {
        Size = UDim2.new(1, -30, 0, 0),
        Position = UDim2.new(0, 20, 0, _TextButton2.Size.Y.Offset + 15),
        TextSize = 15,
        TextColor3 = u1.Cor_DarkText,
        TextXAlignment = 'Left',
        TextYAlignment = 'Top',
        AutomaticSize = Enum.AutomaticSize.Y,
        Text = v52,
        Font = u1.Text_Font,
        BackgroundTransparency = 1,
        TextWrapped = true,
    })

    local _Frame7 = u11('Frame', _Frame6, {
        Size = UDim2.new(1, 0, 0, 2),
        BackgroundColor3 = u1.Cor_Stroke,
        Position = UDim2.new(0, 2, 0, 30),
        BorderSizePixel = 0,
    })

    u23(_Frame7)
    u11('Frame', _Frame6, {
        Size = UDim2.new(0, 0, 0, 5),
        Position = UDim2.new(0, 0, 1, 5),
        BackgroundTransparency = 1,
    })
    u26()
    task.spawn(function()
        u37(_Frame7, 'Size', UDim2.new(0, 0, 0, 2), u53, true)
    end)
    _TextButton2.MouseButton1Click:Connect(function()
        u14()
        u37(_Frame6, 'Position', UDim2.new(0, -20, 0, 0), 0.1, true)
        u37(_Frame6, 'Position', UDim2.new(0, _Frame.Size.X.Offset, 0, 0), 0.5, true)
        _Frame5:Destroy()
    end)
    task.spawn(function()
        u37(_Frame6, 'Position', UDim2.new(0, -20, 0, 0), 0.5, true)
        u37(_Frame6, 'Position', UDim2.new(), 0.1, true)
        task.wait(u53)

        if _Frame6 then
            u37(_Frame6, 'Position', UDim2.new(0, -20, 0, 0), 0.1, true)
            u37(_Frame6, 'Position', UDim2.new(0, _Frame.Size.X.Offset, 0, 0), 0.5, true)
            _Frame5:Destroy()
        end
    end)
end
function MakeNotification(p59)
    local v60 = p59.Title or 'Chris HUB'
    local v61 = p59.Text or 'Notification'
    local u62 = p59.Time or 5
    local v63 = p59.Icon or 'rbxassetid://4384403532'
    local _Frame8 = u11('Frame', _Frame, {
        Size = UDim2.new(2, 0, 0, 0),
        BackgroundTransparency = 1,
        AutomaticSize = 'Y',
        Name = 'Title',
    })
    local _Frame9 = u11('Frame', _Frame8, {
        Size = UDim2.new(0, _Frame.Size.X.Offset - 50, 0, 0),
        BackgroundColor3 = u1.Cor_Hub,
        Position = UDim2.new(0, _Frame.Size.X.Offset, 0, 0),
        AutomaticSize = 'Y',
    })

    u23(_Frame9)
    u11('ImageLabel', _Frame9, {
        Size = UDim2.new(0, 22, 0, 22),
        Position = UDim2.new(0, 8, 0, 8),
        BackgroundTransparency = 1,
        Image = v63,
        ImageColor3 = u1.Cor_Text,
    })
    u11('TextLabel', _Frame9, {
        Size = UDim2.new(1, -60, 0, 25),
        Font = u1.Text_Font,
        BackgroundTransparency = 1,
        Text = v60,
        TextSize = 20,
        Position = UDim2.new(0, 35, 0, 5),
        TextXAlignment = 'Left',
        TextColor3 = u1.Cor_Text,
        TextWrapped = true,
    })

    local _TextButton3 = u11('TextButton', _Frame9, {
        Text = '\u{fffd}',
        Font = u1.Text_Font,
        TextSize = 25,
        BackgroundTransparency = 1,
        TextColor3 = Color3.fromRGB(200, 200, 200),
        Position = UDim2.new(1, -5, 0, 5),
        AnchorPoint = Vector2.new(1, 0),
        Size = UDim2.new(0, 25, 0, 25),
    })

    u11('TextLabel', _Frame9, {
        Size = UDim2.new(1, -30, 0, 0),
        Position = UDim2.new(0, 20, 0, _TextButton3.Size.Y.Offset + 15),
        TextSize = 15,
        TextColor3 = u1.Cor_DarkText,
        TextXAlignment = 'Left',
        TextYAlignment = 'Top',
        AutomaticSize = Enum.AutomaticSize.Y,
        Text = v61,
        Font = u1.Text_Font,
        BackgroundTransparency = 1,
        TextWrapped = true,
    })

    local _Frame10 = u11('Frame', _Frame9, {
        Size = UDim2.new(1, 0, 0, 2),
        BackgroundColor3 = u1.Cor_Stroke,
        Position = UDim2.new(0, 2, 0, 30),
        BorderSizePixel = 0,
    })

    u23(_Frame10)
    u11('Frame', _Frame9, {
        Size = UDim2.new(0, 0, 0, 5),
        Position = UDim2.new(0, 0, 1, 5),
        BackgroundTransparency = 1,
    })
    task.spawn(function()
        u37(_Frame10, 'Size', UDim2.new(0, 0, 0, 2), u62, true)
    end)
    _TextButton3.MouseButton1Click:Connect(function()
        u14()
        u37(_Frame9, 'Position', UDim2.new(0, -20, 0, 0), 0.1, true)
        u37(_Frame9, 'Position', UDim2.new(0, _Frame.Size.X.Offset, 0, 0), 0.5, true)
        _Frame8:Destroy()
    end)
    task.spawn(function()
        u37(_Frame9, 'Position', UDim2.new(0, -20, 0, 0), 0.5, true)
        u37(_Frame9, 'Position', UDim2.new(), 0.1, true)
        task.wait(u62)

        if _Frame9 then
            u37(_Frame9, 'Position', UDim2.new(0, -20, 0, 0), 0.1, true)
            u37(_Frame9, 'Position', UDim2.new(0, _Frame.Size.X.Offset, 0, 0), 0.5, true)
            _Frame8:Destroy()
        end
    end)
end
function MakeWindow(p68)
    local v69 = p68.Hub.Title or 'Chris HUB'
    local v70 = p68.Hub.Animation or 'by : john'
    local v71 = p68.Key.KeySystem or false
    local u72 = p68.Key.Title or 'Key System'
    local v73 = p68.Key.Description or '.-.'
    local u74 = p68.Key.Keys or {
        '123',
        '321',
    }
    local u75 = p68.Key.KeyLink or ''
    local u76 = p68.Key.Notifi.Notifications or true
    local u77 = p68.Key.Notifi.Incorrectkey or 'The key is incorrect'
    local u78 = p68.Key.Notifi.CorrectKey or 'Running the Script...'
    local u79 = p68.Key.Notifi.CopyKeyLink or 'Copied to Clipboard'

    if v71 then
        local _Frame11 = u11('Frame', _ScreenGui, {
            Size = UDim2.new(0, 400, 0, 220),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            BackgroundColor3 = u1.Cor_Hub,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Active = true,
            Draggable = true,
        })

        u23(_Frame11)

        local _TextButton4 = u11('TextButton', _Frame11, {
            Size = UDim2.new(0, 30, 0, 30),
            Position = UDim2.new(1, -10, 0, 5),
            AnchorPoint = Vector2.new(1, 0),
            Text = 'X',
            Font = Enum.Font.FredokaOne,
            TextScaled = true,
            TextColor3 = Color3.fromRGB(200, 200, 200),
            BackgroundTransparency = 1,
        })

        u23(_TextButton4)
        u11('TextLabel', _Frame11, {
            Size = UDim2.new(1, -80, 0, 20),
            Position = UDim2.new(0, 20, 0, 5),
            Text = u72,
            Font = u1.Text_Font,
            TextScaled = true,
            TextColor3 = u1.Cor_Text,
            TextXAlignment = 'Left',
            BackgroundTransparency = 1,
        })
        u11('TextLabel', _Frame11, {
            Size = UDim2.new(1, -80, 0, 0),
            Text = v73,
            TextSize = 17,
            TextColor3 = u1.Cor_DarkText,
            Font = u1.Text_Font,
            Position = UDim2.new(0, 20, 0, 25),
            TextXAlignment = 'Left',
            AutomaticSize = 'Y',
            TextYAlignment = 'Top',
            BackgroundTransparency = 1,
            TextWrapped = true,
        })

        local _TextButton5 = u11('TextButton', _Frame11, {
            Text = 'Confirm',
            Font = u1.Text_Font,
            TextSize = 20,
            TextColor3 = u1.Cor_Text,
            Size = UDim2.new(0, 150, 0, 40),
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.new(1, -35, 0, 140),
            BackgroundColor3 = u1.Cor_Options,
        })

        u23(_TextButton5)
        u30(_TextButton5)

        local _TextButton6 = u11('TextButton', _Frame11, {
            Text = 'Get Key',
            Font = u1.Text_Font,
            TextSize = 20,
            TextColor3 = u1.Cor_Text,
            Size = UDim2.new(0, 150, 0, 40),
            Position = UDim2.new(0, 35, 0, 140),
            BackgroundColor3 = u1.Cor_Options,
        })

        u23(_TextButton6)
        u30(_TextButton6)

        local _TextBox = u11('TextBox', _Frame11, {
            Size = UDim2.new(1, -70, 0, 40),
            Position = UDim2.new(0, 35, 0, 90),
            BackgroundColor3 = u1.Cor_Options,
            PlaceholderText = 'Enter the Key',
            Text = '',
            TextColor3 = u1.Cor_Text,
            Font = u1.Text_Font,
            TextSize = 25,
            TextWrapped = true,
        })

        u23(_TextBox)

        local u85 = false

        _TextButton4.MouseButton1Click:Connect(function()
            u37(u11('UIScale', _ScreenGui), 'Scale', 0, 0.2, true)
            _ScreenGui:Destroy()
        end)
        _TextButton5.MouseButton1Click:Connect(function()
            u14()

            local v86, v87, v88 = pairs(u74)

            while true do
                local v89

                v88, v89 = v86(v87, v88)

                if v88 == nil then
                    break
                end
                if _TextBox.Text == v89 then
                    u85 = true
                end
            end

            if u76 and not u85 then
                local v90 = {
                    Title = u72,
                    Text = u77,
                    Time = 5,
                }

                MakeNotifi(v90)
            elseif u76 then
                local v91 = {
                    Title = u72,
                    Text = u78,
                    Time = 5,
                }

                MakeNotifi(v91)
            end
        end)
        _TextButton6.MouseButton1Click:Connect(function()
            u14()

            if u76 then
                setclipboard(u75)

                local v92 = {
                    Title = u72,
                    Text = u79,
                    Time = 5,
                }

                MakeNotifi(v92)
            end
        end)

        repeat
            task.wait()
        until u85

        u37(u11('UIScale', _Frame11), 'Scale', 0, 0.4, true)
        _Frame11:Destroy()
    end

    local _Frame12 = u11('Frame', _ScreenGui, {
        BackgroundColor3 = u1.Cor_Hub,
        Position = UDim2.new(0.5, -250, 0.5, -140),
        Active = true,
        Draggable = true,
    })

    u23(_Frame12)

    local _Frame13 = u11('Frame', _Frame12, {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 25),
        Visible = false,
    })
    local _Frame14 = u11('Frame', _Frame13, {
        Size = UDim2.new(0, 40, 1, -5),
        Position = UDim2.new(1, -10, 0, 2.5),
        AnchorPoint = Vector2.new(1, 0),
        BackgroundTransparency = 1,
    })

    u11('TextLabel', _Frame13, {
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 20, 0, 0),
        TextColor3 = u1.Cor_Text,
        Font = u1.Text_Font,
        TextXAlignment = 'Left',
        Text = v69,
        TextSize = 20,
        BackgroundTransparency = 1,
        RichText = true,
    })

    local _TextButton7 = u11('TextButton', _Frame14, {
        Text = '-',
        TextColor3 = u1.Cor_Text,
        Size = UDim2.new(0.5, 0, 1, 0),
        BackgroundTransparency = 1,
        Font = u1.Text_Font,
        TextYAlignment = 'Bottom',
        TextSize = 25,
    })

    IsMinimized = false

    _TextButton7.MouseButton1Click:Connect(function()
        _TextButton7.Text = not IsMinimized and '+' or '-'

        if IsMinimized then
            IsMinimized = false

            u37(_Frame12, 'Size', UDim2.new(0, 500, 0, 280), 0.15, false)
        else
            IsMinimized = true

            u37(_Frame12, 'Size', UDim2.new(0, 500, 0, 25), 0.15, true)
        end
    end)

    local _TextButton8 = u11('TextButton', _Frame14, {
        Text = '\u{fffd}',
        TextYAlignment = 'Bottom',
        TextColor3 = u1.Cor_Text,
        Size = UDim2.new(0.5, 0, 1, 0),
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 0, 0, 0),
        BackgroundTransparency = 1,
        Font = u1.Text_Font,
        TextSize = 25,
    })

    local function u103()
        IsMinimized = false

        u37(_Frame12, 'Size', UDim2.new(0, 500, 0, 280), 0.3, false)

        local _TextButton9 = u11('TextButton', _Frame12, {
            BackgroundTransparency = 0.5,
            BackgroundColor3 = u1.Cor_Hub,
            Size = UDim2.new(1, 0, 1, 0),
            AutoButtonColor = false,
            Text = '',
            BackgroundTransparency = 0.5,
            Visible = false,
        })

        u23(_TextButton9)

        local _Frame15 = u11('Frame', _TextButton9, {
            Size = UDim2.new(),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Transparency = 1,
            BackgroundColor3 = u1.Cor_Hub,
        })

        u23(_Frame15)
        u30(_Frame15)
        u11('TextLabel', _Frame15, {
            Size = UDim2.new(0.8, 0, 0.25, 0),
            Text = 'are you sure you want to close this script??',
            Position = UDim2.new(0.1, 0, 0.2),
            TextColor3 = u1.Cor_Text,
            Font = u1.Text_Font,
            TextScaled = true,
            BackgroundTransparency = 1,
        })

        local _TextButton10 = u11('TextButton', _Frame15, {
            Size = UDim2.new(0.35, 0, 0.3, 0),
            Position = UDim2.new(0.1, 0, 0.5, 0),
            BackgroundColor3 = u1.Cor_Hub,
            Text = 'Close Script',
            Font = u1.Text_Font,
            TextColor3 = Color3.fromRGB(240, 0, 0),
            TextSize = 20,
        })

        u23(_TextButton10)
        u30(_TextButton10)

        local _TextButton11 = u11('TextButton', _Frame15, {
            Size = UDim2.new(0.35, 0, 0.3, 0),
            Position = UDim2.new(0.9, 0, 0.5, 0),
            AnchorPoint = Vector2.new(1, 0),
            BackgroundColor3 = u1.Cor_Hub,
            Text = 'Cancel',
            Font = u1.Text_Font,
            TextColor3 = Color3.fromRGB(0, 240, 0),
            TextSize = 20,
        })

        u23(_TextButton11)
        u30(_TextButton11)

        local function v102()
            if _Frame12.Size.Y.Offset <= 100 then
                _TextButton9.Visible = false
            else
                _TextButton9.Visible = true
            end
        end

        v102()
        _Frame12:GetPropertyChangedSignal('Size'):Connect(v102)
        u37(_Frame15, 'Transparency', 0, 0.2, false)
        u37(_Frame15, 'Size', UDim2.new(0.7, 0, 0.7, 0), 0.2, false)
        _TextButton11.MouseButton1Click:Connect(function()
            u14()
            u37(_Frame15, 'Transparency', 1, 0.3, false)
            u37(_Frame15, 'Size', UDim2.new(), 0.2, true)
            _TextButton9:Destroy()
        end)
        _TextButton10.MouseButton1Click:Connect(function()
            u14()
            _TextButton9:Destroy()
            u37(_Frame12, 'Size', UDim2.new(), 0.3, true)
            DestroyScript()
        end)
        _TextButton9.MouseButton1Click:Connect(function()
            u37(_Frame15, 'Transparency', 1, 0.3, false)
            u37(_Frame15, 'Size', UDim2.new(), 0.2, true)
            _TextButton9:Destroy()
        end)
    end

    _TextButton8.MouseButton1Click:Connect(function()
        u14()
        u103()
    end)

    local _Frame16 = u11('Frame', _ScreenGui, {
        Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = u1.Cor_Hub,
    })

    u23(_Frame16, {
        CornerRadius = UDim.new(0, 6),
    })

    local _TextLabel = u11('TextLabel', _Frame16, {
        Text = v70,
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Visible = false,
        Font = u1.Text_Font,
        TextTransparency = 1,
        TextColor3 = u1.Cor_Text,
        Position = UDim2.new(0, 10, 0, 0),
        TextXAlignment = 'Left',
        TextSize = 15,
    })

    u37(_Frame16, 'Size', UDim2.new(0, 0, 0, 35), 0.5, true)
    u37(_Frame16, 'Size', UDim2.new(0, 150, 0, 35), 0.5, true)

    _TextLabel.Visible = true

    task.wait(0.5)

    local u106 = _Frame12

    for v107 = 1, 0, -0.1 do
        task.wait()

        _TextLabel.TextTransparency = v107
    end

    task.wait(1)

    for v108 = 0, 1, 0.1 do
        task.wait()

        _TextLabel.TextTransparency = v108
    end

    _TextLabel:Destroy()
    _Frame16:Destroy()
    u37(u106, 'Size', UDim2.new(0, 500, 0, 35), 0.5, true)

    _Frame13.Visible = true

    u37(u106, 'Size', UDim2.new(0, 500, 0, 280), 0.3, true)

    u106.Draggable = true

    local _Frame17 = u11('Frame', u106, {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
    })

    function MinimizeButton(p110)
        local v111 = p110.Image or ''
        local v112 = p110.Size or {30, 30}
        local v113 = p110.Color or u1.Cor_Hub
        local v114 = p110.Corner or true
        local v115 = p110.Stroke or false
        local v116 = p110.StrokeColor or u1.Cor_Stroke
        local _ImageButton = u11('ImageButton', _ScreenGui, {
            Size = UDim2.new(0, v112[1], 0, v112[2]),
            Position = UDim2.new(0.15, 0, 0.15, 0),
            BackgroundColor3 = v113,
            Image = v111,
            Active = true,
            Draggable = true,
        })

        if v114 then
            u23(_ImageButton)
        end
        if v115 then
            u30(_ImageButton, {Color = v116})
        end

        local u118 = false

        _ImageButton.MouseButton1Click:Connect(function()
            if u118 then
                u118 = false
                u106.Visible = true

                if IsMinimized then
                    u37(u106, 'Size', UDim2.new(0, 500, 0, 25), 0.3, false)
                else
                    u37(u106, 'Size', UDim2.new(0, 500, 0, 280), 0.3, false)
                end
            else
                u118 = true

                u37(u106, 'Size', UDim2.new(0, 500, 0, 0), 0.3, true)

                u106.Visible = false
            end
        end)
    end

    local _ScrollingFrame = u11('ScrollingFrame', u106, {
        Size = UDim2.new(0, 140, 1, -tonumber(_Frame13.Size.Y.Offset + 2)),
        Position = UDim2.new(0, 0, 1, 0),
        AnchorPoint = Vector2.new(0, 1),
        CanvasSize = UDim2.new(),
        ScrollingDirection = 'Y',
        AutomaticCanvasSize = 'Y',
        BackgroundTransparency = 1,
        ScrollBarThickness = 2,
    })

    u11('UIPadding', _ScrollingFrame, {
        PaddingLeft = UDim.new(0, 10),
        PaddingRight = UDim.new(0, 10),
        PaddingTop = UDim.new(0, 10),
        PaddingBottom = UDim.new(0, 10),
    })
    u11('UIListLayout', _ScrollingFrame, {
        Padding = UDim.new(0, 5),
    })

    local _Frame18 = u11('Frame', u106, {
        Size = UDim2.new(1, -tonumber(_ScrollingFrame.Size.X.Offset + 2), 1, -tonumber(_Frame13.Size.Y.Offset + 2)),
        AnchorPoint = Vector2.new(1, 1),
        Position = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
    })

    u23(_Frame18)

    local function v123(p121)
        local _Frame19 = u11('Frame', _Frame17, p121)

        _Frame19.BackgroundColor3 = u1.Cor_Stroke
        _Frame19.BorderSizePixel = 0
    end

    v123({
        Size = UDim2.new(1, 0, 0, 1),
        Position = UDim2.new(0, 0, 0, _Frame13.Size.Y.Offset),
    })
    v123({
        Size = UDim2.new(0, 1, 1, -tonumber(_Frame13.Size.Y.Offset + 1)),
        Position = UDim2.new(0, _ScrollingFrame.Size.X.Offset, 0, _Frame13.Size.Y.Offset),
    })

    local u124 = true
    local u125 = true
    local u126 = 15
    local _Cor_Text = u1.Cor_Text

    u106:GetPropertyChangedSignal('Size'):Connect(function()
        if u106.Size.Y.Offset <= 70 then
            _ScrollingFrame.Visible = false
            _Frame18.Visible = false
            _Frame17.Visible = false
        else
            _ScrollingFrame.Visible = true
            _Frame18.Visible = true
            _Frame17.Visible = true
        end
    end)

    function MakeTab(p128)
        local v129 = p128.Name or 'Tab'
        local v130 = p128.TabTitle or false
        local v131 = p128.Icon or nil
        local _Frame20 = u11('Frame', _ScrollingFrame, {
            Size = UDim2.new(1, 0, 0, 25),
            BackgroundTransparency = 1,
        })

        u23(_Frame20)
        u30(_Frame20)

        local _TextButton12 = u11('TextButton', _Frame20, {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            Text = '',
        })
        local u134

        if v131 then
            u134 = u11('ImageLabel', _Frame20, {
                Size = UDim2.new(0, 18, 0, 18),
                Position = UDim2.new(0, 5, 0.5, 0),
                AnchorPoint = Vector2.new(0, 0.5),
                BackgroundTransparency = 1,
                Image = v131,
                ImageTransparency = 0.2,
            })
        else
            u134 = nil
        end

        local _TextLabel2 = u11('TextLabel', _Frame20, {
            Size = UDim2.new(1, -(v131 and 30 or 0), 1, 0),
            Position = UDim2.new(v131 and 0 or v131, 30 or 0, 0, 0),
            BackgroundTransparency = 1,
            Font = u1.Text_Font,
            TextColor3 = _Cor_Text,
            TextSize = u126,
            Text = v129,
            TextXAlignment = Enum.TextXAlignment.Left,
        })
        local _ScrollingFrame2 = u11('ScrollingFrame', _Frame18, {
            Size = UDim2.new(1, 0, 1, 0),
            ScrollingDirection = 'Y',
            AutomaticCanvasSize = 'Y',
            CanvasSize = UDim2.new(),
            BackgroundTransparency = 1,
            ScrollBarThickness = 2,
            Visible = u124,
        })

        u11('UIPadding', _ScrollingFrame2, {
            PaddingLeft = UDim.new(0, 10),
            PaddingRight = UDim.new(0, 10),
            PaddingTop = UDim.new(0, 10),
            PaddingBottom = UDim.new(0, 10),
        })
        u11('UIListLayout', _ScrollingFrame2, {
            Padding = UDim.new(0, 5),
        })

        if v130 then
            u11('TextLabel', _ScrollingFrame2, {
                BackgroundTransparency = 1,
                Text = '#' .. string.gsub(v129, ' ', '-'),
                TextSize = 25,
                Font = u1.Text_Font,
                TextXAlignment = 'Left',
                TextColor3 = u1.Cor_Text,
                Size = UDim2.new(1, 0, 0, 30),
                Position = UDim2.new(0, 30, 0, 0),
                Name = 'Frame',
            })
        end

        _TextButton12.MouseButton1Click:Connect(function()
            local v137 = _Frame18
            local v138, v139, v140 = pairs(v137:GetChildren())

            while true do
                local v141

                v140, v141 = v138(v139, v140)

                if v140 == nil then
                    break
                end
                if v141:IsA('ScrollingFrame') then
                    v141.Visible = false
                end
            end

            local v142 = _ScrollingFrame
            local v143, v144, v145 = pairs(v142:GetChildren())

            while true do
                local v146

                v145, v146 = v143(v144, v145)

                if v145 == nil then
                    break
                end
                if v146:IsA('Frame') and (v146:FindFirstChild('TextLabel') and v146.TextLabel ~= _TextLabel2) then
                    u37(v146.TextLabel, 'TextColor3', u1.Cor_DarkText, 0.3, false)

                    v146.TextLabel.TextSize = 14

                    if v146:FindFirstChild('ImageLabel') then
                        u37(v146.ImageLabel, 'ImageTransparency', 0.4, 0.3, false)
                    end
                end
            end

            _ScrollingFrame2.Visible = true

            u37(_TextLabel2, 'TextColor3', u1.Cor_Text, 0.3, false)

            _TextLabel2.TextSize = 15

            if u134 then
                u37(u134, 'ImageTransparency', 0, 0.3, false)
            end
        end)

        u124 = false
        u125 = false
        u126 = 14
        _Cor_Text = u1.Cor_DarkText

        return _ScrollingFrame2
    end
    function AddButton(p147, p148)
        local v149 = p148.Name or 'Button!!'
        local u150 = p148.Callback or function() end
        local _TextButton13 = u11('TextButton', p147, {
            Size = UDim2.new(1, 0, 0, 25),
            BackgroundColor3 = u1.Cor_Options,
            Name = 'Frame',
            Text = '',
            AutoButtonColor = false,
        })

        u23(_TextButton13)
        u30(_TextButton13)

        local _TextLabel3 = u11('TextLabel', _TextButton13, {
            TextSize = 12,
            TextColor3 = u1.Cor_Text,
            Text = v149,
            Size = UDim2.new(1, -30, 1, 0),
            Position = UDim2.new(0, 10, 0, 0),
            BackgroundTransparency = 1,
            TextXAlignment = Enum.TextXAlignment.Left,
            Font = u1.Text_Font,
        })
        local _ImageLabel = u11('ImageLabel', _TextButton13, {
            Image = 'rbxassetid://10734898355',
            Size = UDim2.new(0, 20, 0, 20),
            Position = UDim2.new(1, -25, 0, 2),
            BackgroundTransparency = 1,
            ImageColor3 = u1.Cor_Text,
        })

        _TextButton13.MouseButton1Click:Connect(function()
            u150()
            u37(_ImageLabel, 'ImageColor3', Color3.fromRGB(255, 0, 0), 0.2, true)
            u37(_ImageLabel, 'ImageColor3', u1.Cor_Stroke, 0.2, false)
        end)
        u39(_TextLabel3)
    end
    function AddNewButton(p154, p155)
        local v156 = p155.Name or 'Button!!'
        local u157 = p155.Callback or function() end
        local _TextButton14 = u11('TextButton', p154, {
            Size = UDim2.new(1, 0, 0, 25),
            BackgroundColor3 = u1.Cor_Options,
            Name = 'Frame',
            Text = '',
            AutoButtonColor = false,
        })

        u23(_TextButton14)
        u30(_TextButton14)

        local _TextLabel4 = u11('TextLabel', _TextButton14, {
            TextSize = 12,
            TextColor3 = u1.Cor_Text,
            Text = v156,
            Size = UDim2.new(1, -30, 1, 0),
            Position = UDim2.new(0, 10, 0, 0),
            BackgroundTransparency = 1,
            TextXAlignment = Enum.TextXAlignment.Left,
            Font = u1.Text_Font,
        })
        local _ImageLabel2 = u11('ImageLabel', _TextButton14, {
            Image = 'rbxassetid://10709791437',
            Size = UDim2.new(0, 20, 0, 20),
            Position = UDim2.new(1, -25, 0, 2),
            BackgroundTransparency = 1,
            ImageColor3 = u1.Cor_Text,
        })

        _TextButton14.MouseButton1Click:Connect(function()
            u157()
            u37(_ImageLabel2, 'ImageColor3', Color3.fromRGB(255, 0, 0), 0.2, true)
            u37(_ImageLabel2, 'ImageColor3', u1.Cor_Stroke, 0.2, false)
        end)
        u39(_TextLabel4)
    end
    function AddOrionButton(p161, p162)
        local v163 = p162.Name or 'Button!!'
        local u164 = p162.Callback or function() end
        local _TextButton15 = u11('TextButton', p161, {
            Size = UDim2.new(1, 0, 0, 25),
            BackgroundColor3 = u1.Cor_Options,
            Name = 'Frame',
            Text = '',
            AutoButtonColor = false,
        })

        u23(_TextButton15)
        u30(_TextButton15)

        local _TextLabel5 = u11('TextLabel', _TextButton15, {
            TextSize = 12,
            TextColor3 = u1.Cor_Text,
            Text = v163,
            Size = UDim2.new(1, -30, 1, 0),
            Position = UDim2.new(0, 10, 0, 0),
            BackgroundTransparency = 1,
            TextXAlignment = Enum.TextXAlignment.Left,
            Font = u1.Text_Font,
        })
        local _ImageLabel3 = u11('ImageLabel', _TextButton15, {
            Image = 'rbxassetid://3944703587',
            Size = UDim2.new(0, 20, 0, 20),
            Position = UDim2.new(1, -25, 0, 2),
            BackgroundTransparency = 1,
            ImageColor3 = u1.Cor_Text,
        })

        _TextButton15.MouseButton1Click:Connect(function()
            u164()
            u37(_ImageLabel3, 'ImageColor3', Color3.fromRGB(255, 0, 0), 0.2, true)
            u37(_ImageLabel3, 'ImageColor3', u1.Cor_Stroke, 0.2, false)
        end)
        u39(_TextLabel5)
    end
    function AddToggle(p168, p169)
        local v170 = p169.Name or 'Toggle!!'
        local v171 = p169.Default or false
        local u172 = p169.Callback or function() end
        local _TextButton16 = u11('TextButton', p168, {
            Size = UDim2.new(1, 0, 0, 25),
            BackgroundColor3 = u1.Cor_Options,
            Name = 'Frame',
            Text = '',
            AutoButtonColor = false,
        })

        u23(_TextButton16)
        u30(_TextButton16)

        local _TextLabel6 = u11('TextLabel', _TextButton16, {
            TextSize = 12,
            TextColor3 = u1.Cor_Text,
            Text = v170,
            Size = UDim2.new(1, -40, 1, 0),
            Position = UDim2.new(0, 10, 0, 0),
            BackgroundTransparency = 1,
            TextXAlignment = Enum.TextXAlignment.Left,
            Font = u1.Text_Font,
        })
        local _Frame21 = u11('Frame', _TextButton16, {
            Size = UDim2.new(0, 25, 0, 15),
            Position = UDim2.new(1, -30, 0.5, 0),
            AnchorPoint = Vector2.new(0, 0.5),
            BackgroundTransparency = 1,
        })

        u23(_Frame21, {
            CornerRadius = UDim.new(1, 0),
        })

        local u176 = u30(_Frame21, {Thickness = 2})
        local _Frame22 = u11('Frame', _Frame21, {
            Size = UDim2.new(0, 13, 0, 13),
            Position = UDim2.new(0, 2, 0.5, 0),
            AnchorPoint = Vector2.new(0, 0.5),
            BackgroundColor3 = u1.Cor_Stroke,
        })

        u23(_Frame22, {
            CornerRadius = UDim.new(1, 0),
        })

        local u178

        if v171 then
            u37(_Frame22, 'Position', UDim2.new(0, 10, 0.5, 0), 0.2, false)
            u37(_Frame22, 'BackgroundColor3', Color3.fromRGB(255, 0, 0), 0.2, false)
            u37(u176, 'Color', Color3.fromRGB(255, 0, 0), 0.2, false)
            u37(_TextLabel6, 'TextColor3', Color3.fromRGB(255, 0, 0), 0.2, false)

            u178 = true
        else
            u178 = false
        end

        u172(u178)
        _TextButton16.MouseButton1Click:Connect(function()
            if _Frame22.Position.X.Offset >= 5 then
                u178 = false

                u37(_Frame22, 'Position', UDim2.new(0, 2, 0.5, 0), 0.2, false)
                u37(_Frame22, 'BackgroundColor3', u1.Cor_Stroke, 0.2, false)
                u37(u176, 'Color', u1.Cor_Stroke, 0.2, false)
                u37(_TextLabel6, 'TextColor3', u1.Cor_Text, 0.2, false)
                u172(false)
            else
                u178 = true

                u37(_Frame22, 'Position', UDim2.new(0, 10, 0.5, 0), 0.2, false)
                u37(_Frame22, 'BackgroundColor3', Color3.fromRGB(255, 0, 0), 0.2, false)
                u37(u176, 'Color', Color3.fromRGB(255, 0, 0), 0.2, false)
                u37(_TextLabel6, 'TextColor3', Color3.fromRGB(255, 0, 0), 0.2, false)
                u172(true)
            end
        end)

        return {
            _Frame22,
            u176,
            u178,
            u172,
        }
    end
    function AddMobileToggle(p179)
        local v180 = p179.Name or 'Atalho'
        local _ = p179.Default
        local u181 = p179.Callback or function() end
        local v182 = p179.Visible or false
        local _Frame23 = u11('Frame', _ScreenGui, {
            Size = UDim2.new(0, 100, 0, 60),
            Position = UDim2.new(0.8, 0, 0.8, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = u1.Cor_Hub,
            Draggable = true,
            Active = true,
            Visible = v182,
        })

        u23(_Frame23)
        u11('TextLabel', _Frame23, {
            Size = UDim2.new(1, 0, 0, 20),
            TextSize = 20,
            Font = u1.Text_Font,
            TextColor3 = u1.Cor_Text,
            Text = v180,
            BackgroundTransparency = 1,
        })

        local _TextButton17 = u11('TextButton', _Frame23, {
            Size = UDim2.new(1, 0, 0, 40),
            Position = UDim2.new(0, 0, 0, 20),
            BackgroundTransparency = 1,
            Text = '',
        })
        local _Frame24 = u11('Frame', _TextButton17, {
            Position = UDim2.new(0.5, 0, 0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.new(1, -40, 1, -15),
            BackgroundTransparency = 1,
        })

        u23(_Frame24, {
            CornerRadius = UDim.new(2, 0),
        })

        local _Frame25 = u11('Frame', _Frame24, {
            Position = UDim2.new(0, 5, 0.5, 0),
            AnchorPoint = Vector2.new(0, 0.5),
            Size = UDim2.new(0, 17, 0, 17),
            BackgroundTransparency = 1,
        })

        u23(_Frame25, {
            CornerRadius = UDim.new(5, 0),
        })
        u30(_Frame24, {
            Color = Color3.fromRGB(100, 100, 100),
            Thickness = 3,
        })
        u30(_Frame25, {
            Color = Color3.fromRGB(100, 100, 100),
            Thickness = 3,
        })

        local u187 = false

        u181(u187)
        _TextButton17.MouseButton1Click:Connect(function()
            if u187 ~= false then
                u37(_Frame25, 'Position', UDim2.new(0, 5, 0.5, 0), 0.2, false)
            else
                u37(_Frame25, 'Position', UDim2.new(1, -22, 0.5, 0), 0.2, false)
            end

            u187 = not u187

            u181(u187)
        end)

        return _Frame23
    end
    function AddBigMobileToggle(p188)
        local v189 = p188.Name or 'Atalho'
        local _ = p188.Default
        local u190 = p188.Callback or function() end
        local v191 = p188.Visible or false
        local _Frame26 = u11('Frame', _ScreenGui, {
            Size = UDim2.new(0, 120, 0, 70),
            Position = UDim2.new(0.8, 0, 0.8, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = u1.Cor_Hub,
            Draggable = true,
            Active = true,
            Visible = v191,
        })

        u23(_Frame26)
        u11('TextLabel', _Frame26, {
            Size = UDim2.new(1, 0, 0, 20),
            TextSize = 18,
            Font = u1.Text_Font,
            TextColor3 = u1.Cor_Text,
            Text = v189,
            BackgroundTransparency = 1,
            TextWrapped = true,
        })

        local _TextButton18 = u11('TextButton', _Frame26, {
            Size = UDim2.new(1, 0, 0, 40),
            Position = UDim2.new(0, 0, 0, 20),
            BackgroundTransparency = 1,
            Text = '',
        })
        local _Frame27 = u11('Frame', _TextButton18, {
            Position = UDim2.new(0.5, 0, 0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.new(1, -40, 1, -15),
            BackgroundTransparency = 1,
        })

        u23(_Frame27, {
            CornerRadius = UDim.new(2, 0),
        })

        local _Frame28 = u11('Frame', _Frame27, {
            Position = UDim2.new(0, 5, 0.5, 0),
            AnchorPoint = Vector2.new(0, 0.5),
            Size = UDim2.new(0, 17, 0, 17),
            BackgroundTransparency = 1,
        })

        u23(_Frame28, {
            CornerRadius = UDim.new(5, 0),
        })
        u30(_Frame27, {
            Color = Color3.fromRGB(100, 100, 100),
            Thickness = 3,
        })
        u30(_Frame28, {
            Color = Color3.fromRGB(100, 100, 100),
            Thickness = 3,
        })

        local u196 = false

        u190(u196)
        _TextButton18.MouseButton1Click:Connect(function()
            if u196 ~= false then
                u37(_Frame28, 'Position', UDim2.new(0, 5, 0.5, 0), 0.2, false)
            else
                u37(_Frame28, 'Position', UDim2.new(1, -22, 0.5, 0), 0.2, false)
            end

            u196 = not u196

            u190(u196)
        end)

        return _Frame26
    end
    function UpdateToggle(p197, p198)
        local v199 = p197[1]
        local v200 = p197[2]
        local v201 = p197[4]

        if p198 then
            v201(true)
            u37(v199, 'Position', UDim2.new(0, 10, 0.5, 0), 0.2, false)
            u37(v199, 'BackgroundColor3', Color3.fromRGB(255, 0, 0), 0.2, false)
            u37(v200, 'Color', Color3.fromRGB(255, 0, 0), 0.2, false)
            u37(TextLabel, 'TextColor3', Color3.fromRGB(255, 0, 0), 0.2, false)
        else
            v201(false)
            u37(v199, 'Position', UDim2.new(0, 2, 0.5, 0), 0.2, false)
            u37(v199, 'BackgroundColor3', u1.Cor_Stroke, 0.2, false)
            u37(v200, 'Color', u1.Cor_Stroke, 0.2, false)
            u37(TextLabel, 'TextColor3', u1.Cor_Text, 0.2, false)
        end
    end
    function AddSlider(p202, p203)
        local v204 = p203.Name or 'Slider!!'
        local u205 = p203.Increase or 1
        local u206 = p203.MinValue / u205 or 10 / u205
        local u207 = p203.MaxValue / u205 or 100 / u205
        local v208 = p203.Default or 25
        local u209 = p203.Callback or function() end
        local _TextButton19 = u11('TextButton', p202, {
            Size = UDim2.new(1, 0, 0, 25),
            BackgroundColor3 = u1.Cor_Options,
            Name = 'Frame',
            Text = 0,
        })

        u23(_TextButton19)
        u30(_TextButton19)
        u39((u11('TextButton', _TextButton19, {
            TextSize = 12,
            TextColor3 = u1.Cor_Text,
            Text = v204,
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0, 150, 0, 0),
            BackgroundTransparency = 1,
            TextXAlignment = 'Left',
            Font = u1.Text_Font,
        })))

        local _TextLabel7 = u11('TextLabel', _TextButton19, {
            Font = u1.Text_Font,
            Size = UDim2.new(0, 20, 0, 20),
            Text = '...',
            Position = UDim2.new(0, 5, 0, 2.5),
            TextScaled = true,
            TextColor3 = u1.Cor_Text,
            BackgroundTransparency = 1,
        })
        local _TextLabel8 = u11('TextLabel', _TextButton19, {
            Size = UDim2.new(0, 100, 0, 7.5),
            Position = UDim2.new(0, 35, 0.5, 0),
            AnchorPoint = Vector2.new(0, 0.5),
            BackgroundColor3 = u1.Cor_Stroke,
            Text = '',
        })

        u23(_TextLabel8)

        local _Frame29 = u11('Frame', _TextLabel8, {
            Size = UDim2.new(0, 1, 0, 0),
            Visible = false,
        })
        local _Frame30 = u11('Frame', _TextLabel8, {
            BackgroundColor3 = u1.Cor_Text,
            Size = UDim2.new(0, 7.5, 0, 15),
            Position = UDim2.new(0, 0, 0.5, 0),
            AnchorPoint = Vector2.new(0, 0.5),
            Active = true,
            Draggable = true,
        })

        u23(_Frame30)

        local _Frame31 = u11('Frame', _TextLabel8, {
            BackgroundColor3 = Color3.fromRGB(255, 0, 0),
            Size = UDim2.new(0, _Frame30.Position.X.Offset, 1, 0),
        })

        u23(_Frame31)

        local function u218(p216)
            local v217 = tostring(p216 * u205)

            if string.find(v217, '.') then
                v217 = v217:sub(1, 5)
            end

            _TextLabel7.Text = v217

            u209(p216 * u205)
        end

        local u219 = false

        _TextButton19.MouseButton1Down:Connect(function()
            u219 = true

            while u219 do
                task.wait()

                local v220 = _UserInputService:GetMouseLocation().X - _Frame29.AbsolutePosition.X

                _Frame30.Position = UDim2.new(0, v220, 0.5, 0)
            end
        end)
        _TextButton19.MouseLeave:Connect(function()
            u219 = false
        end);
        (function(p221)
            local v222 = u207 * u205
            local v223 = u206 * u205
            local v224 = (p221 - v223) / (v222 - v223) * 100

            u37(_Frame30, 'Position', UDim2.new(0, v224 + 1, 0, 0), 0.5, false)
        end)(v208)
        _Frame30.Changed:Connect(function(p225)
            if p225 == 'Position' then
                _Frame30.Position = UDim2.new(0, math.clamp(_Frame30.Position.X.Offset, 0, 100), 0.5, 0)
                _Frame31.Size = UDim2.new(0, _Frame30.Position.X.Offset, 1, 0)

                local v226 = _Frame30.Position.X.Offset / 100

                u218((math.floor(v226 * u207 / u207 * (u207 - u206) + u206)))
            end
        end)

        return {
            _Frame30,
            u205,
            u207,
            u206,
        }
    end
    function UpdateSlider(p227, p228)
        local v229 = p227[1]
        local v230 = p227[2]
        local v231 = p227[3] * v230
        local v232 = p227[4] * v230
        local v233 = (p228 - v232) / (v231 - v232) * 100

        u37(v229, 'Position', UDim2.new(0, v233 + 1, 0, 0), 0.5, false)
    end
    function AddKeybind(p234, p235)
        local v236 = p235.Name or 'Slider!!'
        local u237 = p235.KeyCode or 'E'
        local v238 = p235.Default or false
        local u239 = p235.Callback or function() end
        local _Frame32 = u11('Frame', p234, {
            Size = UDim2.new(1, 0, 0, 25),
            BackgroundColor3 = u1.Cor_Options,
            Name = 'Frame',
        })

        u23(_Frame32)
        u30(_Frame32)

        local _TextButton20 = u11('TextButton', _Frame32, {
            TextSize = 12,
            TextColor3 = u1.Cor_Text,
            Text = v236,
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0, 35, 0, 0),
            BackgroundTransparency = 1,
            TextXAlignment = 'Left',
            Font = u1.Text_Font,
        })
        local _TextLabel9 = u11('TextLabel', _Frame32, {
            Font = u1.Text_Font,
            Size = UDim2.new(0, 18, 0, 18),
            Text = u237,
            Position = UDim2.new(0, 5, 0, 3.5),
            TextScaled = true,
            TextColor3 = u1.Cor_Text,
            BackgroundTransparency = 1,
        })

        u23(_TextLabel9)
        u30(_TextLabel9)

        local u243 = v238

        _UserInputService.InputBegan:Connect(function(p244)
            if p244.KeyCode == Enum.KeyCode[u237] then
                u243 = not u243

                u239(u243)
            end
        end)
        u39(_TextButton20)
    end
    function AddTextBox(p245, p246)
        local v247 = p246.Name or 'TextBox!!'
        local v248 = p246.Default or 'TextBox'
        local v249 = p246.PlaceholderText or 'TextBox'
        local v250 = p246.ClearText or false
        local u251 = p246.Callback or function() end
        local _Frame33 = u11('Frame', p245, {
            Size = UDim2.new(1, 0, 0, 25),
            BackgroundColor3 = u1.Cor_Options,
            Name = 'Frame',
        })

        u23(_Frame33)
        u30(_Frame33)
        u39((u11('TextButton', _Frame33, {
            TextSize = 12,
            TextColor3 = u1.Cor_Text,
            Text = v247,
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0, 150, 0, 0),
            BackgroundTransparency = 1,
            TextXAlignment = 'Left',
            Font = u1.Text_Font,
        })))

        local _TextBox2 = u11('TextBox', _Frame33, {
            Size = UDim2.new(0, 120, 0, 20),
            Position = UDim2.new(0, 15, 0, 2.5),
            TextColor3 = u1.Cor_Text,
            Text = v248,
            ClearTextOnFocus = v250,
            PlaceholderText = v249,
            TextScaled = true,
            Font = u1.Text_Font,
            BackgroundTransparency = 1,
        })
        local _Frame34 = u11('Frame', _TextBox2, {
            Size = UDim2.new(1, 0, 0, 1),
            Position = UDim2.new(0.5, 0, 1, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = u1.Cor_Stroke,
            BorderSizePixel = 0,
        })

        _TextBox2.MouseEnter:Connect(function()
            u37(_Frame34, 'Size', UDim2.new(0, 0, 0, 1), 0.3, true)
            u37(_Frame34, 'Size', UDim2.new(1, 0, 0, 1), 0.3, true)
        end)
        _TextBox2.FocusLost:Connect(function()
            u251(_TextBox2.Text)
        end)
    end
    function AddColorPicker(p255, p256)
        local v257 = p256.Name or 'Color Picker'
        local v258 = p256.Default or Color3.fromRGB(255, 0, 0)
        local u259 = p256.Callback or function() end
        local u260 = 1
        local u261 = 1
        local u262 = 1

        u259(v258)

        local _Frame35 = u11('Frame', p255, {
            Size = UDim2.new(1, 0, 0, 25),
            BackgroundColor3 = u1.Cor_Options,
        })

        u30(_Frame35)
        u23(_Frame35)

        local _TextButton21 = u11('TextButton', _Frame35, {
            Size = UDim2.new(1, 0, 0, 25),
            BackgroundTransparency = 1,
            AutoButtonColor = false,
            Text = '',
        })

        u11('TextLabel', _Frame35, {
            Size = UDim2.new(1, -10, 0, 25),
            Position = UDim2.new(0, 35, 0, 0),
            TextSize = 12,
            TextColor3 = u1.Cor_Text,
            TextXAlignment = 'Left',
            Text = v257,
            Font = u1.Text_Font,
            BackgroundTransparency = 1,
        })

        local _Frame36 = u11('Frame', _Frame35, {
            Size = UDim2.new(0, 20, 0, 20),
            Position = UDim2.new(0, 5, 0, 2.5),
            BackgroundColor3 = v258,
        })

        u23(_Frame36)
        u30(_Frame36)

        local _ImageButton2 = u11('ImageButton', _Frame35, {
            Size = UDim2.new(1, -100, 1, tonumber(-_Frame35.Size.Y.Offset - 20)),
            Position = UDim2.new(0, 10, 0, tonumber(_Frame35.Size.Y.Offset + 12.5)),
            Visible = false,
            Image = 'rbxassetid://4155801252',
        })

        u23(_ImageButton2)
        u30(_ImageButton2)

        local _Frame37 = u11('Frame', _ImageButton2, {Visible = false})
        local _TextButton22 = u11('TextButton', _Frame35, {
            Size = UDim2.new(0, 30, 1, tonumber(-_Frame35.Size.Y.Offset - 20)),
            Position = UDim2.new(1, -10, 0, tonumber(_Frame35.Size.Y.Offset + 12.5)),
            AnchorPoint = Vector2.new(1, 0),
            Visible = false,
            Text = '',
        })

        u23(_TextButton22)
        u30(_TextButton22)
        u11('UIGradient', _TextButton22, {
            Rotation = 90,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 4)),
                ColorSequenceKeypoint.new(0.2, Color3.fromRGB(234, 255, 0)),
                ColorSequenceKeypoint.new(0.4, Color3.fromRGB(21, 255, 0)),
                ColorSequenceKeypoint.new(0.6, Color3.fromRGB(255, 0, 0)),
                ColorSequenceKeypoint.new(0.8, Color3.fromRGB(255, 0, 0)),
                ColorSequenceKeypoint.new(0.9, Color3.fromRGB(255, 0, 251)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 4)),
            }),
        })

        local _Frame38 = u11('Frame', _TextButton22, {
            Visible = false,
            Size = UDim2.new(1, 0, 0, 0),
        })
        local _Frame39 = u11('Frame', _Frame35, {
            Size = UDim2.new(1, 0, 0, 0),
            Position = UDim2.new(0, 0, 0, 30),
            Visible = false,
        })

        u30(_Frame39)

        local _Frame40 = u11('Frame', _TextButton22, {
            Size = UDim2.new(1, 0, 0, 10),
            Position = UDim2.new(0, 0, 0, select(3, Color3.toHSV(v258))),
            BackgroundTransparency = 1,
            Active = true,
            Draggable = true,
        })

        u23(_Frame40, {
            CornerRadius = UDim.new(2, 0),
        })
        u30(_Frame40, {
            Color = Color3.fromRGB(255, 255, 255),
        })

        local _Frame41 = u11('Frame', _ImageButton2, {
            Size = UDim2.new(0, 15, 0, 15),
            Position = UDim2.new(0, select(2, Color3.toHSV(v258)), 0, select(1, Color3.toHSV(v258))),
            BackgroundTransparency = 1,
            Active = true,
            Draggable = true,
        })

        u23(_Frame41, {
            CornerRadius = UDim.new(2, 0),
        })
        u30(_Frame41, {
            Color = Color3.fromRGB(255, 255, 255),
        })
        _ImageButton2.MouseButton1Click:Connect(function()
            local v273 = _UserInputService:GetMouseLocation()
            local _AbsolutePosition = _Frame37.AbsolutePosition

            u37(_Frame41, 'Position', UDim2.new(0, v273.X - _AbsolutePosition.X, 0, tonumber(v273.Y - _AbsolutePosition.Y) - 35), 0.3, false)
        end)
        _TextButton22.MouseButton1Click:Connect(function()
            local v275 = _UserInputService:GetMouseLocation().Y - 35
            local _Y = _Frame38.AbsolutePosition.Y

            u37(_Frame40, 'Position', UDim2.new(0, 0, 0, v275 - _Y), 0.3, false)
        end)

        local function u277()
            u259(Color3.fromHSV(u260, u261, u262))
        end
        local function u278()
            u260 = tonumber(_Frame40.Position.Y.Offset) / 80
            u261 = tonumber(215 - _Frame41.Position.X.Offset) / 215
            u262 = tonumber(75 - _Frame41.Position.Y.Offset) / 75
            _ImageButton2.ImageColor3 = Color3.fromHSV(u260, 1, 1)
            _Frame36.BackgroundColor3 = Color3.fromHSV(u260, u261, u262)

            u277()
        end

        u278()
        _Frame40.Changed:Connect(function(p279)
            if p279 == 'Position' then
                _Frame40.Position = UDim2.new(0, 0, 0, math.clamp(_Frame40.Position.Y.Offset, 0, 80))

                u278()
            end
        end)
        _Frame41.Changed:Connect(function(p280)
            if p280 == 'Position' then
                _Frame41.Position = UDim2.new(0, math.clamp(_Frame41.Position.X.Offset, 0, 222), 0, math.clamp(_Frame41.Position.Y.Offset, 0, 75))

                u278()
            end
        end)
        _Frame35.Changed:Connect(function(p281)
            if p281 == 'Size' then
                if _Frame35.Size.Y.Offset < 60 then
                    _Frame36.Position = UDim2.new(0, 5, 0, 2.5)
                    _ImageButton2.Visible = false
                    _Frame39.Visible = false
                    _TextButton22.Visible = false
                else
                    _Frame36.Position = UDim2.new(0, 5, 0, 5)
                    _ImageButton2.Visible = true
                    _Frame39.Visible = true
                    _TextButton22.Visible = true
                end
            end
        end)

        local u282 = false

        _TextButton21.MouseButton1Click:Connect(function()
            u282 = not u282

            if u282 ~= true then
                local v283 = _TweenService:Create(_Frame35, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
                    Size = UDim2.new(1, 0, 0, 25),
                })

                v283:play()
                v283.Completed:Wait()
            else
                local v284 = _TweenService:Create(_Frame35, TweenInfo.new(0.2, Enum.EasingStyle.Linear), {
                    Size = UDim2.new(1, 0, 0, 140),
                })

                v284:play()
                v284.Completed:Wait()
            end
        end)
    end
    function AddDropdown(p285, p286)
        local v287 = p286.Name or 'Dropdown!!'
        local _ = p286.Default
        local v288 = p286.Options or {
            '1',
            '2',
            '3',
        }
        local u289 = p286.Default or '2'
        local u290 = p286.Callback or function() end
        local _TextButton23 = u11('TextButton', p285, {
            Size = UDim2.new(1, 0, 0, 25),
            BackgroundColor3 = u1.Cor_Options,
            Name = 'Frame',
            Text = '',
            AutoButtonColor = false,
        })

        u23(Frame)
        u30(Frame)
        u39((u11('TextLabel', _TextButton23, {
            TextSize = 12,
            TextColor3 = u1.Cor_Text,
            Text = v287,
            Size = UDim2.new(1, 0, 0, 25),
            Position = UDim2.new(0, 35, 0, 0),
            BackgroundTransparency = 1,
            TextXAlignment = 'Left',
            Font = u1.Text_Font,
        })))

        local _Frame42 = u11('Frame', _TextButton23, {
            Size = UDim2.new(1, 0, 0, 1),
            Position = UDim2.new(0, 0, 0, 25),
            BorderSizePixel = 0,
            BackgroundColor3 = u1.Cor_Stroke,
            Visible = false,
        })
        local _ImageLabel4 = u11('ImageLabel', _TextButton23, {
            Image = 'rbxassetid://6031090990',
            Size = UDim2.new(0, 25, 0, 25),
            Position = UDim2.new(0, 5, 0, 0),
            BackgroundTransparency = 1,
        })
        local _TextLabel10 = u11('TextLabel', _TextButton23, {
            BackgroundColor3 = u1.Cor_Hub,
            BackgroundTransparency = 0.1,
            Position = UDim2.new(1, -20, 0, 2.5),
            AnchorPoint = Vector2.new(1, 0),
            Size = UDim2.new(0, 100, 0, 20),
            TextColor3 = u1.Cor_DarkText,
            TextScaled = true,
            Font = u1.Text_Font,
            Text = '...',
        })

        u23(_TextLabel10)
        u30(_TextLabel10)

        local _ScrollingFrame3 = u11('ScrollingFrame', _TextButton23, {
            Size = UDim2.new(1, 0, 1, -25),
            Position = UDim2.new(0, 0, 0, 25),
            CanvasSize = UDim2.new(),
            ScrollingDirection = 'Y',
            AutomaticCanvasSize = 'Y',
            BackgroundTransparency = 1,
            ScrollBarThickness = 2,
        })

        u11('UIPadding', _ScrollingFrame3, {
            PaddingLeft = UDim.new(0, 10),
            PaddingRight = UDim.new(0, 10),
            PaddingTop = UDim.new(0, 10),
            PaddingBottom = UDim.new(0, 10),
        })
        u11('UIListLayout', _ScrollingFrame3, {
            Padding = UDim.new(0, 5),
        })

        local function v303(p296)
            local _TextButton24 = u11('TextButton', _ScrollingFrame3, {
                Size = UDim2.new(1, 0, 0, 15),
                Text = p296,
                Font = u1.Text_Font,
                TextSize = 12,
                TextColor3 = Color3.fromRGB(180, 180, 180),
                BackgroundTransparency = 1,
            })

            u23(_TextButton24)

            if p296 == u289 then
                _TextButton24.BackgroundTransparency = 0.8
                _TextButton24.TextColor3 = u1.Cor_Text
                _TextLabel10.Text = p296

                u290(p296)
            end

            _TextButton24.MouseButton1Click:Connect(function()
                local v298 = _ScrollingFrame3
                local v299, v300, v301 = pairs(v298:GetChildren())

                while true do
                    local v302

                    v301, v302 = v299(v300, v301)

                    if v301 == nil then
                        break
                    end
                    if v302:IsA('TextButton') then
                        v302.BackgroundTransparency = 1
                        v302.TextColor3 = Color3.fromRGB(180, 180, 180)
                    end
                end

                _TextLabel10.Text = p296

                u290(p296)

                _TextButton24.BackgroundTransparency = 0.8
                _TextButton24.TextColor3 = u1.Cor_Text
            end)
        end

        local v304, v305, v306 = pairs(v288)
        local v307 = _TextLabel10
        local v308 = u290
        local u309 = _ScrollingFrame3

        while true do
            local v310

            v306, v310 = v304(v305, v306)

            if v306 == nil then
                break
            end

            v303(v310)
        end

        local u311 = false

        _TextButton23.MouseButton1Click:Connect(function()
            local v312 = u309
            local v313, v314, v315 = pairs(v312:GetChildren())
            local v316 = 0
            local v317 = 25

            while true do
                local v318

                v315, v318 = v313(v314, v315)

                if v315 == nil then
                    break
                end
                if v318:IsA('TextButton') and v316 < 5 then
                    v316 = v316 + 1
                    v317 = v317 + tonumber(v318.Size.Y.Offset + 10)
                end
            end

            if u311 then
                u37(_TextButton23, 'Size', UDim2.new(1, 0, 0, 25), 0.3, false)
                u37(_ImageLabel4, 'Rotation', 0, 0.3, true)

                u311 = false
                _Frame42.Visible = false
            else
                u37(_TextButton23, 'Size', UDim2.new(1, 0, 0, v317), 0.3, false)
                u37(_ImageLabel4, 'Rotation', 180, 0.3, false)

                u311 = true
                _Frame42.Visible = true
            end
        end)

        return {
            u309,
            u289,
            v308,
            v307,
        }
    end
    function UpdateDropdown(p319, p320)
        local u321 = p319[1]
        local u322 = p319[2]
        local u323 = p319[3]
        local u324 = p319[4]
        local v325, v326, v327 = pairs(u321:GetChildren())

        while true do
            local v328

            v327, v328 = v325(v326, v327)

            if v327 == nil then
                break
            end
            if v328:IsA('TextButton') then
                v328:Destroy()
            end
        end

        local function v336(p329)
            local _TextButton25 = u11('TextButton', u321, {
                Size = UDim2.new(1, 0, 0, 15),
                Text = p329,
                Font = u1.Text_Font,
                TextSize = 12,
                TextColor3 = Color3.fromRGB(180, 180, 180),
                BackgroundTransparency = 1,
            })

            u23(_TextButton25)

            if p329 ~= u322 then
                u324.Text = '...'
            else
                _TextButton25.BackgroundTransparency = 0.8
                _TextButton25.TextColor3 = u1.Cor_Text
                u324.Text = p329

                u323(p329)
            end

            _TextButton25.MouseButton1Click:Connect(function()
                local v331 = u321
                local v332, v333, v334 = pairs(v331:GetChildren())

                while true do
                    local v335

                    v334, v335 = v332(v333, v334)

                    if v334 == nil then
                        break
                    end
                    if v335:IsA('TextButton') then
                        v335.BackgroundTransparency = 1
                        v335.TextColor3 = Color3.fromRGB(180, 180, 180)
                    end
                end

                u324.Text = p329

                u323(p329)

                _TextButton25.BackgroundTransparency = 0.8
                _TextButton25.TextColor3 = u1.Cor_Text
            end)
        end

        local v337, v338, v339 = pairs(p320)

        while true do
            local v340

            v339, v340 = v337(v338, v339)

            if v339 == nil then
                break
            end

            v336(v340)
        end
    end
    function AddImageLabel(p341, p342)
        local v343 = p342[1] or (p342.Name or '')
        local v344 = p342[2] or (p342.Image or 'Image Label')
        local _Frame43 = u11('Frame', p341, {
            Size = UDim2.new(0, 95, 0, 110),
            BackgroundColor3 = u1.Cor_Options,
            Name = 'Frame',
        })

        u23(_Frame43)
        u30(_Frame43)

        local _TextButton26 = u11('TextButton', _Frame43, {
            TextSize = 12,
            TextColor3 = u1.Cor_Text,
            Text = v343,
            Size = UDim2.new(1, 0, 0, 25),
            BackgroundTransparency = 1,
            Font = u1.Text_Font,
        })
        local _ImageLabel5 = u11('ImageLabel', _Frame43, {
            Image = v344,
            Size = UDim2.new(0, 75, 0, 75),
            Position = UDim2.new(0, 10, 0, 25),
        })

        u39(_TextButton26)

        return _ImageLabel5
    end
    function SetImage(p348)
        p348.Image = nil
    end
    function AddParagraph(p349, p350)
        local v351 = p350[1] or (p350.Title or 'Paragraph!!')
        local v352 = p350[2] or (p350.Text or 'Paragraph!!')
        local _Frame44 = u11('Frame', p349, {
            Size = UDim2.new(1, 0, 0, 25),
            BackgroundColor3 = u1.Cor_Options,
            Name = 'Frame',
            AutomaticSize = Enum.AutomaticSize.Y,
        })

        u23(_Frame44)
        u30(_Frame44)
        u11('UIListLayout', _Frame44, {
            SortOrder = Enum.SortOrder.LayoutOrder,
        })
        u11('UIPadding', _Frame44, {
            PaddingLeft = UDim.new(0, 20),
            PaddingRight = UDim.new(0, 10),
            PaddingTop = UDim.new(0, 5),
            PaddingBottom = UDim.new(0, 5),
        })

        local _TextLabel11 = u11('TextLabel', _Frame44, {
            Name = 'Title',
            TextSize = 12,
            TextColor3 = u1.Cor_Text,
            Text = v351,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            Font = u1.Text_Font,
            TextWrapped = true,
            LayoutOrder = 1,
        })
        local _TextLabel12 = u11('TextLabel', _Frame44, {
            Name = 'Content',
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextYAlignment = Enum.TextYAlignment.Top,
            TextColor3 = u1.Cor_DarkText,
            TextSize = 10,
            Text = v352,
            Font = u1.Text_Font,
            TextWrapped = true,
            LayoutOrder = 2,
        })

        u39(_TextLabel11)

        return {
            Title = _TextLabel11,
            Content = _TextLabel12,
        }
    end
    function AddTextLabel(p356, p357)
        local v358 = p357[1] or (p357.Name or 'Text Label!!')
        local _Frame45 = u11('Frame', p356, {
            Size = UDim2.new(1, 0, 0, 25),
            BackgroundColor3 = u1.Cor_Options,
            Name = 'Frame',
        })

        u23(_Frame45)
        u30(_Frame45)

        local _TextButton27 = u11('TextButton', _Frame45, {
            TextSize = 12,
            TextColor3 = u1.Cor_Text,
            Text = v358,
            Size = UDim2.new(1, 0, 0, 25),
            Position = UDim2.new(0, 20, 0, 0),
            BackgroundTransparency = 1,
            TextXAlignment = 'Left',
            Font = u1.Text_Font,
        })

        u39(_TextButton27)

        return _TextButton27
    end
    function AddOrionTextLabel(p361, p362)
        local v363 = p362[1] or (p362.Name or 'Text Label!!')
        local _Frame46 = u11('Frame', p361, {
            Size = UDim2.new(1, 0, 0, 25),
            BackgroundColor3 = u1.Cor_Options,
            Name = 'Frame',
        })

        u23(_Frame46)
        u30(_Frame46)

        local _TextLabel13 = u11('TextLabel', _Frame46, {
            TextSize = 12,
            TextColor3 = u1.Cor_Text,
            Text = v363,
            Size = UDim2.new(1, -10, 1, 0),
            Position = UDim2.new(0, 10, 0, 0),
            BackgroundTransparency = 1,
            TextXAlignment = 'Left',
            Font = u1.Text_Font,
        })

        u39(_TextLabel13)

        return {
            Set = function(_, p366)
                _TextLabel13.Text = p366
            end,
        }
    end
    function AddSectionLabel(p367, p368)
        local v369 = p368[1] or (p368.Name or 'Section!!')
        local _Frame47 = u11('Frame', p367, {
            Size = UDim2.new(1, 0, 0, 25),
            BackgroundColor3 = u1.Cor_Options,
            Name = 'Frame',
        })

        u23(_Frame47)
        u30(_Frame47)

        local _TextButton28 = u11('TextButton', _Frame47, {
            TextSize = 12,
            TextColor3 = u1.Cor_Text,
            Text = v369,
            Size = UDim2.new(1, 0, 0, 25),
            Position = UDim2.new(0, 20, 0, 0),
            BackgroundTransparency = 1,
            TextXAlignment = 'Left',
            Font = u1.Text_Font,
        })

        u39(_TextButton28)

        return _TextButton28
    end
    function AddSection(p372, p373)
        local v374 = p373[1] or (p373.Name or 'Section!!')
        local _Frame48 = u11('Frame', p372, {
            Size = UDim2.new(1, 0, 0, 25),
            BackgroundColor3 = u1.Cor_Hub,
            Name = 'Frame',
            Transparency = 1,
        })

        u23(_Frame48)

        return u11('TextButton', _Frame48, {
            TextSize = 12,
            TextColor3 = u1.Cor_DarkText,
            Text = v374,
            Size = UDim2.new(1, 0, 0, 25),
            Position = UDim2.new(0, 10, 0, 0),
            BackgroundTransparency = 1,
            TextXAlignment = 'Left',
            Font = u1.Text_Font,
        })
    end
    function SetSection(p376)
        p376.Text = nil
    end
    function AddUniversalDiscord(p377, p378)
        local u379 = p378[1] or (p378.DiscordLink or 'https://discord.gg/')
        local v380 = p378[2] or (p378.DiscordIcon or 'rbxassetid://')
        local v381 = p378[3] or (p378.DiscordTitle or '')
        local _Frame49 = u11('Frame', p377, {
            Size = UDim2.new(1, 0, 0, 110),
            BackgroundColor3 = u1.Cor_Options,
            Name = 'Frame',
            AutomaticSize = 'Y',
        })

        u23(_Frame49)
        u30(_Frame49)
        u11('TextLabel', _Frame49, {
            Size = UDim2.new(1, 0, 0, 25),
            Text = u379,
            TextXAlignment = 'Left',
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 12, 0, 0),
            TextColor3 = Color3.fromRGB(255, 0, 0),
            Font = Enum.Font.GothamBold,
            TextSize = 14,
        })
        u11('TextLabel', _Frame49, {
            Size = UDim2.new(1, 0, 0, 40),
            Text = v381,
            TextXAlignment = 'Left',
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 60, 0, 25),
            TextColor3 = Color3.fromRGB(200, 200, 200),
            Font = Enum.Font.GothamBold,
            TextWrapped = true,
            TextWrapped = true,
            TextSize = 14,
        })
        u23((u11('ImageLabel', _Frame49, {
            Size = UDim2.new(0, 40, 0, 40),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 12, 0.45, 0),
            Image = v380,
        })))

        local _TextButton29 = u11('TextButton', _Frame49, {
            Size = UDim2.new(1, -24, 0, 25),
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.new(0.5, 0, 1, -8),
            Text = 'Copy',
            Font = Enum.Font.GothamBold,
            TextSize = 15,
            TextColor3 = Color3.fromRGB(220, 220, 220),
            BackgroundColor3 = Color3.fromRGB(50, 200, 50),
        })

        u23(_TextButton29)

        local u384 = tick()

        ClickConter = 0

        _TextButton29.MouseButton1Click:Connect(function()
            u14()

            if ClickConter == 0 or tick() - u384 > 5 then
                u384 = tick()

                setclipboard(u379)

                ClickConter = ClickConter + 1
                _TextButton29.Text = 'Copied to Clipboard'
                _TextButton29.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
                _TextButton29.TextColor3 = Color3.fromRGB(150, 150, 150)

                task.wait(5)

                _TextButton29.Text = 'Copy'
                _TextButton29.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
                _TextButton29.TextColor3 = Color3.fromRGB(220, 220, 220)
            end
        end)
    end
    function AddDiscord(p385, p386)
        local u387 = p386[1] or (p386.DiscordLink or 'https://discord.gg/')
        local v388 = p386[2] or (p386.DiscordIcon or 'rbxassetid://')
        local v389 = p386[3] or (p386.DiscordTitle or '')
        local _Frame50 = u11('Frame', p385, {
            Size = UDim2.new(1, 0, 0, 110),
            BackgroundColor3 = u1.Cor_Options,
            Name = 'Frame',
            AutomaticSize = 'Y',
        })

        u23(_Frame50)
        u30(_Frame50)
        u11('TextLabel', _Frame50, {
            Size = UDim2.new(1, 0, 0, 25),
            Text = u387,
            TextXAlignment = 'Left',
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 12, 0, 0),
            TextColor3 = Color3.fromRGB(255, 0, 0),
            Font = Enum.Font.GothamBold,
            TextSize = 14,
        })
        u11('TextLabel', _Frame50, {
            Size = UDim2.new(1, 0, 0, 25),
            Text = v389,
            TextXAlignment = 'Left',
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 60, 0, 25),
            TextColor3 = Color3.fromRGB(200, 200, 200),
            Font = Enum.Font.GothamBold,
            TextSize = 14,
        })
        u23((u11('ImageLabel', _Frame50, {
            Size = UDim2.new(0, 40, 0, 40),
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 12, 0.45, 0),
            Image = v388,
        })))

        local _TextButton30 = u11('TextButton', _Frame50, {
            Size = UDim2.new(1, -24, 0, 25),
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.new(0.5, 0, 1, -8),
            Text = 'Join',
            Font = Enum.Font.GothamBold,
            TextSize = 15,
            TextColor3 = Color3.fromRGB(220, 220, 220),
            BackgroundColor3 = Color3.fromRGB(50, 200, 50),
        })

        u23(_TextButton30)

        local u392 = tick()

        ClickConter = 0

        _TextButton30.MouseButton1Click:Connect(function()
            u14()

            if ClickConter == 0 or tick() - u392 > 5 then
                u392 = tick()

                setclipboard(u387)

                ClickConter = ClickConter + 1
                _TextButton30.Text = 'Copied to Clipboard'
                _TextButton30.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
                _TextButton30.TextColor3 = Color3.fromRGB(150, 150, 150)

                task.wait(5)

                _TextButton30.Text = 'Join'
                _TextButton30.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
                _TextButton30.TextColor3 = Color3.fromRGB(220, 220, 220)
            end
        end)
    end

    return u106
end
