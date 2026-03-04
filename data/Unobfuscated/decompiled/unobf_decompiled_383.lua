
local function u24(p1, p2, p3, p4)
    local v5 = {}
    local u6 = {}

    if p4 == 'silent' then
        u6 = {
            {
                min = 20,
                max = 40,
                digits = {8, 10},
            },
            {
                min = 40,
                max = 80,
                digits = {5, 7},
            },
            {
                min = 80,
                max = 100,
                digits = {3, 5},
            },
            {
                min = 100,
                max = 120,
                digits = {2, 5},
            },
            {
                min = 120,
                max = 140,
                digits = {2, 4},
            },
            {
                min = 140,
                max = 160,
                digits = {2, 3},
            },
            {
                min = 160,
                max = 180,
                digits = {2, 2},
            },
            {
                min = 180,
                max = 200,
                digits = {1, 3},
            },
            {
                min = 200,
                max = 220,
                digits = {1, 3},
            },
            {
                min = 220,
                max = 240,
                digits = {1, 3},
            },
            {
                min = 240,
                max = 260,
                digits = {1, 3},
            },
            {
                min = 260,
                max = 280,
                digits = {1, 3},
            },
            {
                min = 280,
                max = 300,
                digits = {1, 3},
            },
        }
        v5 = {
            {
                min = 20,
                max = 40,
                decimal = '0.12',
            },
            {
                min = 40,
                max = 80,
                decimal = '0.13',
            },
            {
                min = 80,
                max = 100,
                decimal = '0.14',
            },
            {
                min = 100,
                max = 120,
                decimal = '0.15',
            },
            {
                min = 120,
                max = 140,
                decimal = '0.16',
            },
            {
                min = 140,
                max = 160,
                decimal = '0.17',
            },
            {
                min = 160,
                max = 180,
                decimal = '0.18',
            },
            {
                min = 180,
                max = 200,
                decimal = '0.19',
            },
            {
                min = 200,
                max = 220,
                decimal = '0.20',
            },
            {
                min = 220,
                max = 240,
                decimal = '0.21',
            },
            {
                min = 240,
                max = 260,
                decimal = '0.22',
            },
            {
                min = 260,
                max = 280,
                decimal = '0.23',
            },
            {
                min = 280,
                max = 300,
                decimal = '0.24',
            },
        }
    elseif p4 == 'camlock' then
        u6 = {
            {
                min = 20,
                max = 40,
                digits = {8, 10},
            },
            {
                min = 40,
                max = 80,
                digits = {5, 7},
            },
            {
                min = 80,
                max = 100,
                digits = {3, 5},
            },
            {
                min = 100,
                max = 120,
                digits = {2, 5},
            },
            {
                min = 120,
                max = 140,
                digits = {2, 4},
            },
            {
                min = 140,
                max = 160,
                digits = {2, 3},
            },
            {
                min = 160,
                max = 180,
                digits = {2, 2},
            },
            {
                min = 180,
                max = 200,
                digits = {1, 3},
            },
            {
                min = 200,
                max = 220,
                digits = {1, 3},
            },
            {
                min = 220,
                max = 240,
                digits = {1, 3},
            },
            {
                min = 240,
                max = 260,
                digits = {1, 3},
            },
            {
                min = 260,
                max = 280,
                digits = {1, 3},
            },
            {
                min = 280,
                max = 300,
                digits = {1, 3},
            },
        }
        v5 = {
            {
                min = 20,
                max = 40,
                decimal = '0.13',
            },
            {
                min = 40,
                max = 80,
                decimal = '0.14',
            },
            {
                min = 80,
                max = 100,
                decimal = '0.15',
            },
            {
                min = 100,
                max = 120,
                decimal = '0.16',
            },
            {
                min = 120,
                max = 140,
                decimal = '0.17',
            },
            {
                min = 140,
                max = 160,
                decimal = '0.18',
            },
            {
                min = 160,
                max = 180,
                decimal = '0.19',
            },
            {
                min = 180,
                max = 200,
                decimal = '0.20',
            },
            {
                min = 200,
                max = 220,
                decimal = '0.21',
            },
            {
                min = 220,
                max = 240,
                decimal = '0.22',
            },
            {
                min = 240,
                max = 260,
                decimal = '0.23',
            },
            {
                min = 260,
                max = 280,
                decimal = '0.24',
            },
            {
                min = 280,
                max = 300,
                decimal = '0.25',
            },
        }
    end

    math.randomseed(os.time())

    local v7 = {}

    local function v15(p8)
        local _decimal = p8.decimal
        local v10, v11, v12 = ipairs(u6)
        local v13 = nil

        while true do
            local v14

            v12, v14 = v10(v11, v12)

            if v12 == nil then
                break
            end
            if p8.min >= v14.min and p8.max <= v14.max then
                v13 = math.random(v14.digits[1], v14.digits[2])

                break
            end
        end

        for _ = 1, v13 or math.random(2, 5)do
            _decimal = _decimal .. tostring(math.random(0, 9))
        end

        return p8.min .. ' \u{2022} ' .. p8.max .. ' = ' .. _decimal .. ''
    end

    if p3 then
        local v16, v17, v18 = ipairs(v5)

        while true do
            local v19

            v18, v19 = v16(v17, v18)

            if v18 == nil then
                break
            end

            table.insert(v7, v15(v19))
        end

        return v7
    end
    if not (p1 and p2) then
        return nil, 'Please provide lowestPing and highestPing or set generateAllPing to true'
    end

    local v20, v21, v22 = ipairs(v5)

    while true do
        local v23

        v22, v23 = v20(v21, v22)

        if v22 == nil then
            break
        end
        if v23.min <= p1 and p2 <= v23.max then
            table.insert(v7, v15(v23))

            break
        end
        if v23.min <= p1 and p1 < v23.max then
            table.insert(v7, v15(v23))

            p1 = v23.max + 1
        end
    end

    if #v7 ~= 0 then
        return table.concat(v7, '\n')
    else
        return nil, 'Ping range not supported'
    end
end

local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _Frame2 = Instance.new('Frame')
local _TextLabel = Instance.new('TextLabel')
local _TextBox = Instance.new('TextBox')
local _TextBox2 = Instance.new('TextBox')
local _TextBox3 = Instance.new('TextBox')
local _TextButton = Instance.new('TextButton')
local _TextButton2 = Instance.new('TextButton')
local _TextButton3 = Instance.new('TextButton')
local _TextButton4 = Instance.new('TextButton')
local _TextButton5 = Instance.new('TextButton')

_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ScreenGui.Name = 'PingGeneratorGui'
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.new(0.15, 0.15, 0.15)
_Frame.BorderSizePixel = 0
_Frame.Position = UDim2.new(0.5, -150, 0.5, -200)
_Frame.Size = UDim2.new(0, 300, 0, 350)
_Frame.Active = true
_Frame.Draggable = true
_Frame2.Parent = _Frame
_Frame2.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
_Frame2.BorderSizePixel = 0
_Frame2.Size = UDim2.new(1, 0, 0.1, 0)
_TextLabel.Parent = _Frame2
_TextLabel.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
_TextLabel.BorderSizePixel = 0
_TextLabel.Size = UDim2.new(1, 0, 1, 0)
_TextLabel.Font = Enum.Font.SourceSans
_TextLabel.Text = 'Set Gen by: Pluh ft. / Meowguy'
_TextLabel.TextColor3 = Color3.new(1, 1, 1)
_TextLabel.TextSize = 20
_TextButton4.Parent = _Frame
_TextButton4.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
_TextButton4.BorderSizePixel = 1
_TextButton4.Position = UDim2.new(0.05, 0, 0.15, 0)
_TextButton4.Size = UDim2.new(0.4, 0, 0.05, 0)
_TextButton4.Font = Enum.Font.SourceSans
_TextButton4.Text = 'Silent Sets'
_TextButton4.TextColor3 = Color3.new(1, 1, 1)
_TextButton4.TextSize = 14
_TextButton5.Parent = _Frame
_TextButton5.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
_TextButton5.BorderSizePixel = 1
_TextButton5.Position = UDim2.new(0.55, 0, 0.15, 0)
_TextButton5.Size = UDim2.new(0.4, 0, 0.05, 0)
_TextButton5.Font = Enum.Font.SourceSans
_TextButton5.Text = 'Cam Sets'
_TextButton5.TextColor3 = Color3.new(1, 1, 1)
_TextButton5.TextSize = 14
_TextBox.Parent = _Frame
_TextBox.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
_TextBox.BorderSizePixel = 0
_TextBox.Size = UDim2.new(0.4, 0, 0.1, 0)
_TextBox.Font = Enum.Font.SourceSans
_TextBox.PlaceholderText = 'Lowest Ping'
_TextBox.PlaceholderColor3 = Color3.new(0.7, 0.7, 0.7)
_TextBox.Text = ''
_TextBox.TextColor3 = Color3.new(1, 1, 1)
_TextBox.TextSize = 18
_TextBox.Position = UDim2.new(0.05, 0, 0.25, 0)
_TextBox2.Parent = _Frame
_TextBox2.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
_TextBox2.BorderSizePixel = 0
_TextBox2.Size = UDim2.new(0.4, 0, 0.1, 0)
_TextBox2.Font = Enum.Font.SourceSans
_TextBox2.PlaceholderText = 'Highest Ping'
_TextBox2.PlaceholderColor3 = Color3.new(0.7, 0.7, 0.7)
_TextBox2.Text = ''
_TextBox2.TextColor3 = Color3.new(1, 1, 1)
_TextBox2.TextSize = 18
_TextBox2.Position = UDim2.new(0.55, 0, 0.25, 0)
_TextBox3.Parent = _Frame
_TextBox3.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
_TextBox3.BorderSizePixel = 0
_TextBox3.Position = UDim2.new(0.1, 0, 0.4, 0)
_TextBox3.Size = UDim2.new(0.8, 0, 0.2, 0)
_TextBox3.Font = Enum.Font.SourceSans
_TextBox3.Text = 'Min. and max ping is 20-300, to generate multiple sets go up by 20. Ex: 20-120'
_TextBox3.TextColor3 = Color3.new(1, 1, 1)
_TextBox3.TextSize = 20
_TextBox3.TextWrapped = true
_TextBox3.TextYAlignment = Enum.TextYAlignment.Top
_TextButton.Parent = _Frame
_TextButton.BackgroundColor3 = Color3.new(0.2, 0.8, 0.2)
_TextButton.BorderSizePixel = 0
_TextButton.Position = UDim2.new(0.1, 0, 0.65, 0)
_TextButton.Size = UDim2.new(0.8, 0, 0.1, 0)
_TextButton.Font = Enum.Font.SourceSans
_TextButton.Text = 'Generate Ping Value'
_TextButton.TextColor3 = Color3.new(1, 1, 1)
_TextButton.TextSize = 18
_TextButton3.Parent = _Frame
_TextButton3.BackgroundColor3 = Color3.new(0.8, 0.2, 0.2)
_TextButton3.BorderSizePixel = 0
_TextButton3.Position = UDim2.new(0.1, 0, 0.77, 0)
_TextButton3.Size = UDim2.new(0.8, 0, 0.1, 0)
_TextButton3.Font = Enum.Font.SourceSans
_TextButton3.Text = 'Generate All Pings'
_TextButton3.TextColor3 = Color3.new(1, 1, 1)
_TextButton3.TextSize = 18
_TextButton2.Parent = _Frame
_TextButton2.BackgroundColor3 = Color3.new(0.2, 0.2, 0.8)
_TextButton2.BorderSizePixel = 0
_TextButton2.Position = UDim2.new(0.1, 0, 0.89, 0)
_TextButton2.Size = UDim2.new(0.8, 0, 0.1, 0)
_TextButton2.Font = Enum.Font.SourceSans
_TextButton2.Text = 'Copy to Clipboard'
_TextButton2.TextColor3 = Color3.new(1, 1, 1)
_TextButton2.TextSize = 18

_TextButton.MouseButton1Click:Connect(function()
    local v37 = tonumber(_TextBox.Text)
    local v38 = tonumber(_TextBox2.Text)

    if _TextButton4.BackgroundColor3 ~= Color3.new(0.2, 0.2, 0.2) or _TextButton5.BackgroundColor3 ~= Color3.new(0.2, 0.2, 0.2) then
        local v39 = _TextButton4.BackgroundColor3 == Color3.new(0.2, 0.8, 0.2) and 'silent' or 'camlock'

        if v37 and v38 then
            local v40, v41 = u24(v37, v38, false, v39)

            if v40 then
                _TextBox3.TextSize = 20
                _TextBox3.Text = v40
            else
                _TextBox3.Text = 'Error: ' .. v41
            end
        else
            _TextBox3.Text = 'Please enter valid ping values'
        end
    else
        _TextBox3.Text = 'choose between the two smart ahh XD'
    end
end)
_TextButton2.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(_TextBox3.Text)
    else
        print('Clipboard copying not supported')
    end
end)
_TextButton3.MouseButton1Click:Connect(function()
    if _TextButton4.BackgroundColor3 ~= Color3.new(0.2, 0.2, 0.2) or _TextButton5.BackgroundColor3 ~= Color3.new(0.2, 0.2, 0.2) then
        local v42 = u24(nil, nil, true, _TextButton4.BackgroundColor3 == Color3.new(0.2, 0.8, 0.2) and 'silent' or 'camlock')

        if v42 then
            _TextBox3.TextSize = 5
            _TextBox3.Text = table.concat(v42, '\n')
        else
            _TextBox3.Text = 'Error generating ping values'
        end
    else
        _TextBox3.Text = 'choose between the two smart ahh XD'
    end
end)
_TextButton4.MouseButton1Click:Connect(function()
    _TextButton4.BackgroundColor3 = Color3.new(0.2, 0.8, 0.2)
    _TextButton5.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
end)
_TextButton5.MouseButton1Click:Connect(function()
    _TextButton5.BackgroundColor3 = Color3.new(0.2, 0.8, 0.2)
    _TextButton4.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
end)

local function v46(p43, p44)
    local _UICorner = Instance.new('UICorner')

    _UICorner.CornerRadius = UDim.new(p44, 0)
    _UICorner.Parent = p43
end

v46(_Frame, 0.05)
v46(_TextBox, 0.1)
v46(_TextBox2, 0.1)
v46(_TextBox3, 0.1)
v46(_TextButton, 0.1)
v46(_TextButton2, 0.1)
v46(_TextButton3, 0.1)
v46(_TextButton4, 0.1)
v46(_TextButton5, 0.1)

local function v51(p47, p48, p49)
    local _UIStroke = Instance.new('UIStroke')

    _UIStroke.Color = p48
    _UIStroke.Thickness = p49
    _UIStroke.Parent = p47
end

v51(_Frame, Color3.new(0.8, 0.8, 0.8), 2)
v51(_Frame2, Color3.new(0.8, 0.8, 0.8), 2)

local function v53()
    while true do
        local v52 = tick() % 5 / 5

        _TextLabel.TextColor3 = Color3.fromHSV(v52, 1, 1)

        wait(0.1)
    end
end

spawn(v53)

local _Frame3 = Instance.new('Frame')
local _ImageLabel = Instance.new('ImageLabel')
local _TextLabel2 = Instance.new('TextLabel')

_Frame3.Parent = _Frame
_Frame3.BackgroundColor3 = _Frame.BackgroundColor3
_Frame3.Size = _Frame.Size
_Frame3.Position = UDim2.new(0, 0, 0, 0)
_Frame3.ZIndex = 10
_ImageLabel.Parent = _Frame3
_ImageLabel.BackgroundColor3 = Color3.new(163, 163, 165)
_ImageLabel.Size = UDim2.new(0, 100, 0, 100)
_ImageLabel.Position = UDim2.new(0.5, -50, 0.3, -50)
_ImageLabel.Image = 'rbxthumb://type=AvatarHeadShot&id=' .. game.Players.LocalPlayer.UserId .. '&w=420&h=420'
_ImageLabel.ZIndex = 11
_TextLabel2.Parent = _Frame3
_TextLabel2.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Size = UDim2.new(1, 0, 0.2, 0)
_TextLabel2.Position = UDim2.new(0, 0, 0.6, 0)
_TextLabel2.Font = Enum.Font.SourceSans
_TextLabel2.Text = 'Welcome, ' .. game.Players.LocalPlayer.DisplayName
_TextLabel2.TextColor3 = Color3.new(1, 1, 1)
_TextLabel2.TextSize = 24
_TextLabel2.TextWrapped = true
_TextLabel2.ZIndex = 11

v46(_Frame3, 0.05)
v46(_ImageLabel, 1)

local function u58()
    for v57 = 1, 0, -0.02 do
        _Frame3.BackgroundTransparency = 1 - v57
        _ImageLabel.BackgroundTransparency = 1 - v57
        _ImageLabel.ImageTransparency = 1 - v57
        _TextLabel2.TextTransparency = 1 - v57

        wait(0.05)
    end

    _Frame3.Visible = false
end

spawn(function()
    wait(5)
    u58()
end)
