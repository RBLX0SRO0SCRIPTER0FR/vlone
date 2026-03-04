
local _UserInputService = game:GetService('UserInputService')
local v2

if _UserInputService.TouchEnabled then
    print('mobile')

    v2 = UDim2.new(0, 399.871, 0, 161)
elseif _UserInputService.KeyboardEnabled then
    print('pc')

    v2 = UDim2.new(0.5, 0, 0.5, 0)
else
    print('unknow')

    v2 = UDim2.new(0, 399.871, 0, 161)
end

repeat
    task.wait()
until game:IsLoaded()

if _G.EquinoxHub_Aimbot_Initialized == false or _G.EquinoxHub_Aimbot_Initialized == nil then
    _G.EquinoxHub_Aimbot_Initialized = true
    _G.EquinoxHub_Aimbot_Initialized = true

    game:GetService('UserInputService')

    local _TweenService = game:GetService('TweenService')
    local _LocalPlayer = game:GetService('Players').LocalPlayer
    local _UserId = _LocalPlayer.UserId
    local _Name = _LocalPlayer.Name
    local v7 = 'https://www.roblox.com/headshot-thumbnail/image?userId=' .. _UserId .. '&width=150&height=150&format=png'
    local u8 = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#$%^&*()_+[]{}|;:,.<>?/`~'

    local function v12(p9)
        local v10 = ''

        for _ = 1, p9 do
            local v11 = math.random(1, #u8)

            v10 = v10 .. u8:sub(v11, v11)
        end

        return v10
    end

    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Parent = game.CoreGui

    local _Frame = Instance.new('Frame')

    _Frame.Size = UDim2.new(0, 35, 0, 35)
    _Frame.Position = v2
    _Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    _Frame.BackgroundTransparency = 1
    _Frame.Visible = false
    _Frame.Parent = _ScreenGui

    local _UIStroke = Instance.new('UIStroke')

    _UIStroke.Thickness = 5
    _UIStroke.Color = Color3.fromRGB(0, 0, 0)
    _UIStroke.Parent = _Frame

    local function v23(p16, p17, p18, p19, p20, p21)
        local _Frame2 = Instance.new('Frame')

        _Frame2.Name = p16
        _Frame2.Size = p19
        _Frame2.Position = p18
        _Frame2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        _Frame2.BackgroundTransparency = p21
        _Frame2.Visible = p20
        _Frame2.Parent = p17

        return _Frame2
    end
    local function v33(p24, p25, p26, p27, p28, p29, p30, p31)
        local _ScrollingFrame = Instance.new('ScrollingFrame')

        _ScrollingFrame.Name = p24
        _ScrollingFrame.Size = p27
        _ScrollingFrame.Position = p26
        _ScrollingFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        _ScrollingFrame.BackgroundTransparency = p29
        _ScrollingFrame.Visible = p28
        _ScrollingFrame.Parent = p25
        _ScrollingFrame.CanvasSize = p30 or UDim2.new(0, 0, 2, 0)
        _ScrollingFrame.ScrollBarThickness = p31 or 5
        _ScrollingFrame.ScrollBarImageColor3 = Color3.new(1, 1, 1)

        return _ScrollingFrame
    end
    local function v42(p34, p35, p36, p37, p38, p39, p40)
        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.Name = p34
        _TextLabel.Size = p37
        _TextLabel.Position = p36
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.Text = p38
        _TextLabel.Visible = p39
        _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel.TextScaled = true
        _TextLabel.Font = Enum.Font.PatrickHand
        _TextLabel.Parent = p35
        _TextLabel.Rotation = p40

        return _TextLabel
    end
    local function v51(p43, p44, p45, p46, p47, p48, p49)
        local _TextButton = Instance.new('TextButton')

        _TextButton.Name = p43
        _TextButton.Size = p46
        _TextButton.Position = p45
        _TextButton.Text = p48
        _TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton.BackgroundTransparency = p49
        _TextButton.Parent = p44
        _TextButton.Visible = p47

        return _TextButton
    end
    local function v56(p52, p53, p54)
        local _UICorner = Instance.new('UICorner')

        _UICorner.Name = p52
        _UICorner.Parent = p53
        _UICorner.CornerRadius = p54

        return _UICorner
    end
    local function u60(p57, p58, p59)
        return _TweenService:Create(p57, TweenInfo.new(p58, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {Size = p59})
    end
    local function u64(p61, p62, p63)
        return _TweenService:Create(p61, TweenInfo.new(p62, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {Position = p63})
    end

    local _mainFrame = v23('mainFrame', _ScreenGui, UDim2.new(0, 202, 0, -10), UDim2.new(0, 300, 0, 43), true, 0)
    local _destroyAccFrame = v23('destroyAccFrame', _ScreenGui, UDim2.new(0, 300, 0, 60), UDim2.new(0, 200, 0, 170), false, 0.1)
    local _fullframe = v23('fullframe', _mainFrame, UDim2.new(0, 0, 0, 45), UDim2.new(0, 150, 0, 254), false, 0)

    _fullframe.BackgroundColor3 = Color3.fromRGB(32, 32, 32)

    local _frm = v23('frm', _mainFrame, UDim2.new(0, 0, 0, 45), UDim2.new(0, 150, 0, 20), false, 0)

    _frm.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
    _frm.BorderSizePixel = 0

    local _frm1 = v23('frm1', _mainFrame, UDim2.new(0, 130, 0, 45), UDim2.new(0, 20, 0, 255), false, 0)

    _frm1.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
    _frm1.BorderSizePixel = 0

    local _MainThick = v23('MainThick', _mainFrame, UDim2.new(0, 12, 0, 246.5), UDim2.new(0, 30, 0, 30), false, 1)
    local _MainThick1 = v23('MainThick1', _MainThick, UDim2.new(0, 0, 0, 0), UDim2.new(0, 30, 0, 30), true, 0.3)

    _MainThick1.BackgroundColor3 = Color3.fromRGB(95, 95, 95)

    local _imageLBL = (function(p72, p73, p74, p75, p76, p77, p78, p79)
        local _ImageLabel = Instance.new('ImageLabel')

        _ImageLabel.Name = p72
        _ImageLabel.Size = p75
        _ImageLabel.Position = p74
        _ImageLabel.Image = p76 or ''
        _ImageLabel.Visible = p77
        _ImageLabel.BackgroundTransparency = p78
        _ImageLabel.ImageColor3 = p79 or Color3.new(1, 1, 1)
        _ImageLabel.Parent = p73

        return _ImageLabel
    end)('imageLBL', _MainThick1, UDim2.new(0, 0, 0, 0), UDim2.new(0, 30, 0, 30), '', true, 1, nil)

    _imageLBL.Image = v7

    local _scroolFrame = v33('scroolFrame', _mainFrame, UDim2.new(0, 151, 0, 46), UDim2.new(0, 195, 0, 206), false, 1, UDim2.new(0, 0, 1, 0), 0)
    local _scroolFrame1 = v33('scroolFrame1', _mainFrame, UDim2.new(0, 151, 0, 46), UDim2.new(0, 195, 0, 206), false, 1, UDim2.new(0, 0, 1, 0), 0)
    local _scroolFrame2 = v33('scroolFrame2', _mainFrame, UDim2.new(0, 151, 0, 46), UDim2.new(0, 195, 0, 206), false, 1, UDim2.new(0, 0, 1, 0), 0)
    local _circleFrm = v23('circleFrm', _scroolFrame, UDim2.new(0, 162, 0, 10), UDim2.new(0, 30, 0, 30), true, 0)

    _circleFrm.BackgroundColor3 = Color3.fromRGB(255, 0, 0)

    local _AimTargetFrame = v23('AimTargetFrame', _scroolFrame, UDim2.new(0, 5, 0, 55), UDim2.new(0, 175, 0, 30), true, 0.3)

    _AimTargetFrame.BackgroundColor3 = Color3.fromRGB(32, 32, 32)

    local _slith = v23('slith', _scroolFrame1, UDim2.new(0, 5, 0, 40), UDim2.new(0, 180, 0, 16), true, 0)

    _slith.BackgroundColor3 = Color3.fromRGB(32, 32, 32)

    local _slithre = v23('slithre', _slith, UDim2.new(0, 1, 0, 0), UDim2.new(0, 0, 1, 0), true, 0)

    _slithre.BackgroundColor3 = Color3.fromRGB(0, 255, 0)

    local _slithres = v23('slithres', _slith, UDim2.new(0.3, -10, 0, -10), UDim2.new(0, 35, 0, 37), true, 1)
    local _circleslithres = v23('circleslithres', _slithres, UDim2.new(0, -2, 0, -2), UDim2.new(0, 35, 0, 37), true, 0)

    _circleslithres.BackgroundColor3 = Color3.fromRGB(255, 255, 255)

    local _WallcheckButtonFrame = v23('WallcheckButtonFrame', _scroolFrame, UDim2.new(0, 5, 0, 95), UDim2.new(0, 185, 0, 30), true, 1)
    local _TeamCheckButtonFrame = v23('TeamCheckButtonFrame', _scroolFrame, UDim2.new(0, 5, 0, 135), UDim2.new(0, 185, 0, 30), true, 1)
    local _circleFrm2 = v23('circleFrm2', _WallcheckButtonFrame, UDim2.new(0, 159, 0, 2), UDim2.new(0, 30, 0, 30), true, 0)

    _circleFrm2.BackgroundColor3 = Color3.fromRGB(255, 0, 0)

    local _circleFrm3 = v23('circleFrm3', _TeamCheckButtonFrame, UDim2.new(0, 159, 0, 2), UDim2.new(0, 30, 0, 30), true, 0)

    _circleFrm3.BackgroundColor3 = Color3.fromRGB(255, 0, 0)

    local _line = v23('line', _mainFrame, UDim2.new(0, 0, 0, 44), UDim2.new(1, 0, 0, 1), false, 0.8)

    _line.BorderSizePixel = 0
    _line.BackgroundColor3 = Color3.fromRGB(221, 221, 221)

    local _line1 = v23('line1', _mainFrame, UDim2.new(0, 150, 0, 45), UDim2.new(0, 1, 0, 255), false, 0.8)

    _line1.BorderSizePixel = 0
    _line1.BackgroundColor3 = Color3.fromRGB(221, 221, 221)

    local _line2 = v23('line2', _mainFrame, UDim2.new(0, 0, 0, 235), UDim2.new(0, 150, 0, 1), false, 0.8)

    _line2.BorderSizePixel = 0
    _line2.BackgroundColor3 = Color3.fromRGB(221, 221, 221)

    local _Button = v51('Button', _mainFrame, UDim2.new(0, _mainFrame.Size.X.Offset - 46, 0, 0), UDim2.new(0, 43, 0, 43), true, '', 0)
    local _Button1 = v51('Button1', _mainFrame, UDim2.new(0, _mainFrame.Size.X.Offset - 91, 0, 0), UDim2.new(0, 43, 0, 43), true, '', 0)
    local _Button2 = v51('Button2', _destroyAccFrame, UDim2.new(0, 10, 0, 120), UDim2.new(0, 85, 0, 43), true, 'Yes', 0)

    _Button2.BackgroundColor3 = Color3.fromRGB(51, 255, 255)
    _Button2.TextColor3 = Color3.fromRGB(0, 0, 0)

    local _Button3 = v51('Button3', _destroyAccFrame, UDim2.new(0, 105, 0, 120), UDim2.new(0, 85, 0, 43), true, 'No', 0)

    _Button3.BackgroundColor3 = Color3.fromRGB(54, 57, 62)
    _Button3.TextColor3 = Color3.fromRGB(0, 0, 0)

    local _Button4 = v51('Button4', _mainFrame, UDim2.new(0, 2, 0, 47), UDim2.new(0, 147, 0, 30), false, '', 1)
    local _Button5 = v51('Button5', _mainFrame, UDim2.new(0, 2, 0, 77), UDim2.new(0, 147, 0, 30), false, '', 1)
    local _Button6 = v51('Button6', _mainFrame, UDim2.new(0, 2, 0, 107), UDim2.new(0, 147, 0, 30), false, '', 1)
    local _Button7 = v51('Button7', _scroolFrame, UDim2.new(0, 5, 0, 5), UDim2.new(0, 155, 0, 40), true, 'Aimbot Active', 0.3)

    _Button7.BackgroundColor3 = Color3.fromRGB(32, 32, 32)

    local _Button8 = v51('Button8', _AimTargetFrame, UDim2.new(0, 0, 0, 0), UDim2.new(1, 0, 0, 30), true, 'HEAD', 0.3)

    _Button8.BackgroundColor3 = Color3.fromRGB(32, 32, 32)

    local _UpChest = v51('UpChest', _AimTargetFrame, UDim2.new(0, 0, 0, 34), UDim2.new(1, 0, 0, 30), false, 'CHEST', 0.3)

    _UpChest.BackgroundColor3 = Color3.fromRGB(32, 32, 32)

    local _downChest = v51('downChest', _AimTargetFrame, UDim2.new(0, 0, 0, 68), UDim2.new(1, 0, 0, 30), false, 'CHEST', 0.3)

    _downChest.BackgroundColor3 = Color3.fromRGB(32, 32, 32)

    local _PELVIS = v51('PELVIS', _AimTargetFrame, UDim2.new(0, 0, 0, 68), UDim2.new(1, 0, 0, 30), false, 'PELVIS', 0.3)

    _PELVIS.BackgroundColor3 = Color3.fromRGB(32, 32, 32)

    local _HEAD = v51('HEAD', _AimTargetFrame, UDim2.new(0, 0, 0, 34), UDim2.new(1, 0, 0, 30), false, 'HEAD', 0.3)

    _HEAD.BackgroundColor3 = Color3.fromRGB(32, 32, 32)

    local _Button9 = v51('Button9', _WallcheckButtonFrame, UDim2.new(0, 0, 0, 0), UDim2.new(0, 155, 0, 30), true, 'Wall Check', 0.3)

    _Button9.BackgroundColor3 = Color3.fromRGB(32, 32, 32)

    local _Button10 = v51('Button10', _TeamCheckButtonFrame, UDim2.new(0, 0, 0, 0), UDim2.new(0, 155, 0, 30), true, 'Team Check', 0.3)

    _Button10.BackgroundColor3 = Color3.fromRGB(32, 32, 32)

    local _TextBox2 = (function(p113, p114, p115, p116, p117, p118, p119)
        local _TextBox = Instance.new('TextBox')

        _TextBox.Name = p113
        _TextBox.Size = p116
        _TextBox.Position = p115
        _TextBox.Text = p118
        _TextBox.BackgroundColor3 = Color3.fromRGB(43, 43, 43)
        _TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextBox.BackgroundTransparency = p119
        _TextBox.Parent = p114
        _TextBox.Visible = p117

        return _TextBox
    end)('TextBox', _scroolFrame2, UDim2.new(0, 150, 0, 20), UDim2.new(0, 40, 0, 40), true, '0, 0, 0', 0)

    _TextBox2.Font = Enum.Font.ArialBold
    _TextBox2.TextSize = 10
    _TextBox2.BorderSizePixel = 0

    local _Text = v42('Text', _mainFrame, UDim2.new(0, 5, 0, 10), UDim2.new(0, 120, 0, 20), 'Equinox Hub Aimbot', true, 0)

    _Text.Font = Enum.Font.ArimoBold

    local _Text1 = v42('Text1', _Button, UDim2.new(0, -9.5, 0, 10), UDim2.new(0, 60, 0, 20), 'x', true, 180)

    _Text1.Font = Enum.Font.ArimoBold
    _Text1.TextSize = 23

    local _Text2 = v42('Text2', _Button1, UDim2.new(0, -9.5, 0, 10), UDim2.new(0, 60, 0, 20), '+', true, 0)

    _Text2.Font = Enum.Font.ArimoBold
    _Text2.TextSize = 23

    local _Text3 = v42('Text3', _destroyAccFrame, UDim2.new(0, 46, 0, 5), UDim2.new(0, 100, 0, 20), 'Are You Sure?', true, 0)

    _Text3.Font = Enum.Font.ArimoBold
    _Text3.TextSize = 23

    local _Text4 = v42('Text4', _destroyAccFrame, UDim2.new(0, 20, 0, 50), UDim2.new(0, 160, 0, 60), 'If you click the Yes button, the gui will close.', true, 0)

    _Text4.Font = Enum.Font.ArimoBold
    _Text4.TextSize = 23

    local _Text5 = v42('Text5', _mainFrame, UDim2.new(0, 70, 0, 240), UDim2.new(0, 30, 0, 20), 'Hey,', false, 0)

    _Text5.Font = Enum.Font.ArimoBold
    _Text5.TextSize = 23

    local _Text6 = v42('Text6', _mainFrame, UDim2.new(0, 50, 0, 254), UDim2.new(0, 80, 0, 20), _Name, false, 0)
    local _Text7 = v42('Text7', _Button4, UDim2.new(0, 28, 0, 5), UDim2.new(0, 90, 0, 20), 'Aimbot Settings', true, 0)

    _Text7.Font = Enum.Font.GothamMedium
    _Text7.TextSize = 14
    _Text7.TextColor3 = Color3.fromRGB(240, 240, 240)
    _Text7.BorderColor3 = Color3.fromRGB(27, 42, 53)
    _Text7.BackgroundColor3 = Color3.fromRGB(163, 162, 165)

    local _Text8 = v42('Text8', _Button5, UDim2.new(0, 28, 0, 5), UDim2.new(0, 90, 0, 20), 'Aimbot Fov Settings', true, 0)

    _Text8.Font = Enum.Font.GothamMedium
    _Text8.TextSize = 14
    _Text8.TextColor3 = Color3.fromRGB(240, 240, 240)
    _Text8.BorderColor3 = Color3.fromRGB(27, 42, 53)
    _Text8.BackgroundColor3 = Color3.fromRGB(163, 162, 165)

    local _Text9 = v42('Text9', _Button6, UDim2.new(0, 28, 0, 5), UDim2.new(0, 90, 0, 20), 'Aimbot Fov Color', true, 0)

    _Text9.Font = Enum.Font.GothamMedium
    _Text9.TextSize = 14
    _Text9.TextColor3 = Color3.fromRGB(240, 240, 240)
    _Text9.BorderColor3 = Color3.fromRGB(27, 42, 53)
    _Text9.BackgroundColor3 = Color3.fromRGB(163, 162, 165)

    local _Text10 = v42('Text10', _scroolFrame2, UDim2.new(0, 5, 0, 25), UDim2.new(0, 140, 0, 30), 'Circle color, RGB code example (255,255,255)', 0)

    _Text10.Font = Enum.Font.ArimoBold
    _Text10.TextSize = 23

    local _Text11 = v42('Text11', _scroolFrame1, UDim2.new(0, 10, 0, 10), UDim2.new(0, 80, 0, 20), 'Aimbot Fov: ', 0)

    _Text11.Font = Enum.Font.ArimoBold
    _Text11.TextSize = 23

    local _Text12 = v42('Text12', _scroolFrame1, UDim2.new(0, 77, 0, 10), UDim2.new(0, 60, 0, 20), '150', 0)

    _Text12.Font = Enum.Font.ArimoBold
    _Text12.TextSize = 23

    local _UIStroke3 = (function(p135, p136, p137, p138)
        local _UIStroke2 = Instance.new('UIStroke')

        _UIStroke2.Name = p135
        _UIStroke2.Thickness = p137 or 1
        _UIStroke2.Color = p138 or Color3.fromRGB(0, 0, 0)
        _UIStroke2.Parent = p136

        return _UIStroke2
    end)('UIStroke', _MainThick, 1, nil)

    _UIStroke3.Color = Color3.fromRGB(102, 102, 102)

    local _uic = v56('uic', _mainFrame, UDim.new(0, 13))
    local _uic1 = v56('uic1', _Button, UDim.new(0, 13))
    local _uic2 = v56('uic2', _Button1, UDim.new(0, 13))
    local _uic3 = v56('uic3', _destroyAccFrame, UDim.new(0, 13))
    local _uic4 = v56('uic4', _Button2, UDim.new(0, 14))
    local _uic5 = v56('uic5', _Button3, UDim.new(0, 14))
    local _uic6 = v56('uic6', _line, UDim.new(0, 14))
    local _uic7 = v56('uic7', _line1, UDim.new(0, 14))
    local _uic8 = v56('uic8', _fullframe, UDim.new(0, 13))
    local _uic9 = v56('uic9', _line2, UDim.new(0, 14))
    local _uic10 = v56('uic10', _MainThick, UDim.new(1, 1))
    local _uic11 = v56('uic11', _MainThick1, UDim.new(1, 1))
    local _uic12 = v56('uic12', _Button7, UDim.new(0, 14))
    local _uic13 = v56('uic13', _circleFrm, UDim.new(1, 1))
    local _uic14 = v56('uic14', _AimTargetFrame, UDim.new(0, 14))
    local _uic15 = v56('uic15', _Button8, UDim.new(0, 14))
    local _uic16 = v56('uic16', _UpChest, UDim.new(0, 14))
    local _uic17 = v56('uic17', _downChest, UDim.new(0, 14))
    local _uic18 = v56('uic18', _PELVIS, UDim.new(0, 14))
    local _uic19 = v56('uic19', _HEAD, UDim.new(0, 14))
    local _uic20 = v56('uic20', _TextBox2, UDim.new(0, 14))
    local _uic21 = v56('uic21', _Frame, UDim.new(1, 1))
    local _uic22 = v56('uic22', _slith, UDim.new(0, 14))
    local _uic23 = v56('uic23', _slithre, UDim.new(0, 14))
    local _uic24 = v56('uic24', _circleslithres, UDim.new(1, 1))
    local _uic25 = v56('uic25', _circleFrm2, UDim.new(1, 1))
    local _uic26 = v56('uic26', _Button9, UDim.new(0, 14))
    local _uic27 = v56('uic27', _Button10, UDim.new(0, 14))
    local _uic28 = v56('uic28', _circleFrm3, UDim.new(1, 1))
    local u170 = {
        {
            Head = true,
            Chest = false,
            Pelvis = false,
        },
        {TeamCheck = false},
        {WallCheck = false},
        {
            maxDistance = math.huge,
        },
    }
    local u171 = false
    local _LocalPlayer2 = game:FindFirstChild('Players - Client').LocalPlayer
    local _CurrentCamera = game:FindFirstChild('Workspace - Client').CurrentCamera

    local function u175(p174)
        return not u170[2].TeamCheck and true or p174.Team ~= _LocalPlayer2.Team
    end
    local function u179(p176)
        local v177 = Ray.new(_CurrentCamera.CFrame.Position, (p176.Character.Head.Position - _CurrentCamera.CFrame.Position).unit * 3000)
        local v178 = game:FindFirstChild('Workspace - Client'):FindPartOnRay(v177, _LocalPlayer2.Character, false, true)

        if not u170[3].WallCheck then
            return true
        end
        if v178 then
            v178 = v178:IsDescendantOf(p176.Character)
        end

        return v178
    end
    local function u189()
        local _maxDistance = u170[4].maxDistance
        local v181, v182, v183 = pairs(game:FindFirstChild('Players - Client'):GetPlayers())
        local v184 = nil

        while true do
            local v185

            v183, v185 = v181(v182, v183)

            if v183 == nil then
                break
            end
            if u175(v185) and (v185 ~= _LocalPlayer2 and v185.Character) and v185.Character:FindFirstChild('Head') then
                local v186, v187 = _CurrentCamera:WorldToScreenPoint(v185.Character.Head.Position)
                local _Magnitude = (Vector2.new(v186.X, v186.Y) - Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)).Magnitude

                if v187 and (_Magnitude < _maxDistance and _Magnitude <= _Frame.Size.X.Offset / 2) then
                    if u179(v185) then
                        v184 = v185
                        _maxDistance = _Magnitude
                    end
                end
            end
        end

        return v184
    end
    local function v192()
        if u171 then
            local v190 = u189()

            if v190 and v190.Character then
                local v191 = nil

                if u170[1].Head ~= true or not v190.Character:FindFirstChild('Head') then
                    if u170[1].Chest ~= true or not v190.Character:FindFirstChild('HumanoidRootPart') then
                        if u170[1].Pelvis == true and v190.Character:FindFirstChild('LowerTorso') then
                            v191 = v190.Character.LowerTorso
                        end
                    else
                        v191 = v190.Character.HumanoidRootPart
                    end
                else
                    v191 = v190.Character.Head
                end
                if v191 then
                    _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, v191.Position)
                end
            end
        end
    end

    game:GetService('RunService').RenderStepped:Connect(v192)

    local function u193()
        u60(_mainFrame, 1, UDim2.new(0, 350, 0, 300)):Play()
    end
    local function u194()
        u60(_mainFrame, 1, UDim2.new(0, 300, 0, 43)):Play()
    end
    local function u195()
        u60(_AimTargetFrame, 0.3, UDim2.new(0, 175, 0, 100)):Play()

        if u170[1].Head then
            task.wait(0.4)

            _UpChest.Visible = true
            _PELVIS.Visible = true
        elseif u170[1].Chest then
            task.wait(0.4)

            _HEAD.Visible = true
            _PELVIS.Visible = true
        elseif u170[1].Pelvis then
            task.wait(0.4)

            _HEAD.Visible = true
            _downChest.Visible = true
        end
    end
    local function u196()
        _HEAD.Visible = false
        _PELVIS.Visible = false
        _downChest.Visible = false
        _UpChest.Visible = false

        u60(_AimTargetFrame, 0.3, UDim2.new(0, 175, 0, 30)):Play()
    end
    local function u197()
        u64(_WallcheckButtonFrame, 0.3, UDim2.new(0, 5, 0, 165)):Play()
    end
    local function u198()
        u64(_WallcheckButtonFrame, 0.3, UDim2.new(0, 5, 0, 95)):Play()
    end
    local function u199()
        u64(_TeamCheckButtonFrame, 0.3, UDim2.new(0, 5, 0, 205)):Play()
    end
    local function u200()
        u64(_TeamCheckButtonFrame, 0.3, UDim2.new(0, 5, 0, 135)):Play()
    end

    _Button.MouseButton1Click:Connect(function()
        if _destroyAccFrame.Visible == false then
            _destroyAccFrame.Visible = true
        end
    end)

    local u201 = false
    local u202 = false
    local u203 = false
    local u204 = false
    local u205 = false
    local u206 = false
    local u207 = false
    local u208 = false
    local u209 = false
    local u210 = false

    _Button1.MouseButton1Click:Connect(function()
        if not u202 then
            u202 = true
            u203 = false
            u204 = false
            u205 = false
            u206 = false
            u207 = false
            u208 = false

            if u201 then
                _line.Visible = false
                _line1.Visible = false
                _line2.Visible = false
                _fullframe.Visible = false
                _frm.Visible = false
                _frm1.Visible = false
                _MainThick.Visible = false
                _Text5.Visible = false
                _Text6.Visible = false
                _scroolFrame.Visible = false
                _scroolFrame1.Visible = false
                _scroolFrame2.Visible = false
                _Button4.Visible = false
                _Button5.Visible = false
                _Button6.Visible = false
                _Text7.Font = Enum.Font.GothamMedium
                _Text8.Font = Enum.Font.GothamMedium
                _Text9.Font = Enum.Font.GothamMedium

                u194()

                u201 = false
            else
                u193()

                u201 = true

                task.wait(1)

                _line.Visible = true
                _line1.Visible = true
                _line2.Visible = true
                _fullframe.Visible = true
                _frm.Visible = true
                _frm1.Visible = true
                _MainThick.Visible = true
                _Text5.Visible = true
                _Text6.Visible = true
                _Button4.Visible = true
                _Button5.Visible = true
                _Button6.Visible = true
            end

            task.wait(1)

            u202 = false
        end
    end)
    _Button2.MouseButton1Click:Connect(function()
        _G.EquinoxHub_Aimbot_Initialized = nil
        u171 = false

        _ScreenGui:Destroy()
    end)
    _Button3.MouseButton1Click:Connect(function()
        _destroyAccFrame.Visible = false
    end)
    _Button4.MouseButton1Click:Connect(function()
        if not u206 then
            u206 = true
            u207 = false
            u204 = false
            u208 = false
            u205 = false
            _scroolFrame1.Visible = false
            _scroolFrame2.Visible = false

            if not u203 then
                _Text8.Font = Enum.Font.GothamMedium
                _Text9.Font = Enum.Font.GothamMedium
                _Text7.Font = Enum.Font.GothamBlack
                _scroolFrame.Visible = true
                u203 = true
            end
        end
    end)
    _Button5.MouseButton1Click:Connect(function()
        if not u207 then
            u207 = true
            u206 = false
            u203 = false
            u208 = false
            u205 = false
            _scroolFrame.Visible = false
            _scroolFrame2.Visible = false
            u209 = false

            if not u204 then
                _Text7.Font = Enum.Font.GothamMedium
                _Text9.Font = Enum.Font.GothamMedium
                _Text8.Font = Enum.Font.GothamBlack
                _scroolFrame1.Visible = true
                u204 = true
            end
        end
    end)
    _Button6.MouseButton1Click:Connect(function()
        if not u208 then
            u208 = true
            u203 = false
            u204 = false
            u206 = false
            u207 = false
            _scroolFrame.Visible = false
            _scroolFrame1.Visible = false
            u209 = false

            if not u205 then
                _Text7.Font = Enum.Font.GothamMedium
                _Text8.Font = Enum.Font.GothamMedium
                _Text9.Font = Enum.Font.GothamBlack
                _scroolFrame2.Visible = true
                u205 = true
            end
        end
    end)

    local u211 = false

    _Button7.MouseButton1Click:Connect(function()
        if u211 then
            _circleFrm.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
            _Frame.Visible = false
            u211 = false
            u171 = false
        else
            u211 = true
            _circleFrm.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
            _Frame.Visible = true
            u171 = true
        end
    end)
    _Button8.MouseButton1Click:Connect(function()
        if not u210 then
            u210 = true

            if u209 then
                u196()
                u198()
                u200()

                u209 = false
            else
                u197()
                u199()
                u195()

                u209 = true
            end

            task.wait(1)

            u210 = false
        end
    end)
    _UpChest.MouseButton1Click:Connect(function()
        u170[1].Head = false
        u170[1].Chest = true
        u170[1].Pelvis = false
        _Button8.Text = 'CHEST'

        u196()
        u198()
        u200()

        u209 = false
    end)
    _downChest.MouseButton1Click:Connect(function()
        u170[1].Head = false
        u170[1].Chest = true
        u170[1].Pelvis = false
        _Button8.Text = 'CHEST'

        u196()
        u198()
        u200()

        u209 = false
    end)
    _PELVIS.MouseButton1Click:Connect(function()
        u170[1].Head = false
        u170[1].Chest = false
        u170[1].Pelvis = true
        _Button8.Text = 'PELVIS'

        u196()
        u198()
        u200()

        u209 = false
    end)
    _HEAD.MouseButton1Click:Connect(function()
        u170[1].Head = true
        u170[1].Chest = false
        u170[1].Pelvis = true
        _Button8.Text = 'HEAD'

        u196()
        u198()
        u200()

        u209 = false
    end)
    _Button9.MouseButton1Click:Connect(function()
        if u170[3].WallCheck then
            _circleFrm2.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
            u170[3].WallCheck = false
        else
            _circleFrm2.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
            u170[3].WallCheck = true
        end
    end)
    _Button10.MouseButton1Click:Connect(function()
        if u170[2].TeamCheck then
            _circleFrm3.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
            u170[2].TeamCheck = false
        else
            _circleFrm3.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
            u170[2].TeamCheck = true
        end
    end)

    local function v212()
        _Button.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    end
    local function v213()
        _Button.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    end

    _Button.MouseEnter:Connect(v212)
    _Button.MouseLeave:Connect(v213)

    local function v214()
        _Button1.BackgroundColor3 = Color3.fromRGB(51, 255, 255)
    end
    local function v215()
        _Button1.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    end

    _Button1.MouseEnter:Connect(v214)
    _Button1.MouseLeave:Connect(v215)

    local function v216()
        _Button.Position = UDim2.new(0, _mainFrame.Size.X.Offset - 46, 0, 0)
        _Button1.Position = UDim2.new(0, _mainFrame.Size.X.Offset - 91, 0, 0)
    end

    game:GetService('RunService').RenderStepped:Connect(v216)

    local function u224(p217)
        local _dsdsd, v219, v220 = p217:match('(%d+),%s*(%d+),%s*(%d+)')
        local v221 = tonumber(_dsdsd)
        local v222 = tonumber(v219)
        local v223 = tonumber(v220)

        if v221 and (v222 and (v223 and (0 <= v221 and (v221 <= 255 and (0 <= v222 and (v222 <= 255 and (0 <= v223 and v223 <= 255))))))) then
            return true, Color3.fromRGB(v221, v222, v223)
        else
            return false, Color3.fromRGB(0, 0, 0)
        end
    end

    _TextBox2.FocusLost:Connect(function(p225)
        if p225 then
            local v226, v227 = u224(_TextBox2.Text)

            if v226 then
                _UIStroke.Color = v227
            else
                _UIStroke.Color = Color3.fromRGB(0, 0, 0)
            end
        end
    end)

    local function u231(p228)
        local v229 = math.clamp((p228.Position.X - _slith.AbsolutePosition.X) / _slith.AbsoluteSize.X, 0, 1)
        local v230 = math.floor(v229 * 500)

        _slithres.Position = UDim2.new(v229, -5, 0, -5)
        _slithre.Size = UDim2.new(v229, 0, 1, 0)
        _Text12.Text = tostring(v230)
        _Frame.Size = UDim2.new(0, v230, 0, v230)
    end

    local u232 = false

    _slithres.InputBegan:Connect(function(p233)
        if p233.UserInputType == Enum.UserInputType.MouseButton1 or p233.UserInputType == Enum.UserInputType.Touch then
            u232 = true

            u231(p233)
        end
    end)
    _slithres.InputChanged:Connect(function(p234)
        if u232 and (p234.UserInputType == Enum.UserInputType.MouseMovement or p234.UserInputType == Enum.UserInputType.Touch) then
            u231(p234)
        end
    end)
    _slithres.InputEnded:Connect(function(p235)
        if p235.UserInputType == Enum.UserInputType.MouseButton1 or p235.UserInputType == Enum.UserInputType.Touch then
            u232 = false
        end
    end)
    u231({
        Position = Vector3.new(_slith.AbsolutePosition.X + _slith.AbsoluteSize.X * 0.3, 0, 0),
    })

    local v236 = {
        _ScreenGui,
        _Frame,
        _UIStroke,
        _mainFrame,
        _destroyAccFrame,
        _fullframe,
        _frm,
        _frm1,
        _MainThick,
        _MainThick1,
        _imageLBL,
        _scroolFrame,
        _scroolFrame1,
        _scroolFrame2,
        _circleFrm,
        _AimTargetFrame,
        _slith,
        _slithre,
        _slithres,
        _circleslithres,
        _WallcheckButtonFrame,
        _TeamCheckButtonFrame,
        _circleFrm2,
        _circleFrm3,
        _line,
        _line1,
        _line2,
        _Button,
        _Button1,
        _Button2,
        _Button3,
        _Button4,
        _Button5,
        _Button6,
        _Button7,
        _Button8,
        _UpChest,
        _downChest,
        _PELVIS,
        _HEAD,
        _Button9,
        _Button10,
        _TextBox2,
        _Text,
        _Text1,
        _Text2,
        _Text3,
        _Text4,
        _Text5,
        _Text6,
        _Text7,
        _Text8,
        _Text9,
        _Text10,
        _Text11,
        _Text12,
        _UIStroke3,
        _uic,
        _uic1,
        _uic2,
        _uic3,
        _uic4,
        _uic5,
        _uic6,
        _uic7,
        _uic8,
        _uic9,
        _uic10,
        _uic11,
        _uic12,
        _uic13,
        _uic14,
        _uic15,
        _uic16,
        _uic17,
        _uic18,
        _uic19,
        _uic20,
        _uic21,
        _uic22,
        _uic23,
        _uic24,
        _uic25,
        _uic26,
        _uic27,
        _uic28,
    }
    local v237, v238, v239 = pairs(v236)

    while true do
        local v240

        v239, v240 = v237(v238, v239)

        if v239 == nil then
            break
        end

        v240.Name = v12(14)
    end
end
