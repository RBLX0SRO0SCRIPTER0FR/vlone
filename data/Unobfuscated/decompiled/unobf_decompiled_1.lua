
print('remake')
wait(0.5)

local _Players = game:GetService('Players')

game:GetService('StarterGui')
game:GetService('RunService')
game:GetService('TweenService')

local _LocalPlayer = _Players.LocalPlayer
local _PlayerGui = _LocalPlayer:WaitForChild('PlayerGui')
local v4, v5, v6 = pairs(_PlayerGui:GetChildren())

while true do
    local v7, v8 = v4(v5, v6)

    if v7 == nil then
        break
    end

    v6 = v7

    if v8.Name == 'BasicallyPanel' then
        v8:Destroy()
    end
end

local u9 = false
local u10 = false
local u11 = 0
local u12 = 0
local u13 = ''

local function u15(p14)
    pcall(function()
        game.StarterGui:SetCore('SendNotification', {
            Title = 'Basically',
            Text = p14,
            Duration = 3,
        })
    end)
end

local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _TextChatService = game:GetService('TextChatService')

game:GetService('Players')

local _StarterGui = game:GetService('StarterGui')

local function u22(p19)
    pcall(function()
        if _ReplicatedStorage:FindFirstChild('DefaultChatSystemChatEvents') then
            local _DefaultChatSystemChatEvents = _ReplicatedStorage.DefaultChatSystemChatEvents

            if _DefaultChatSystemChatEvents:FindFirstChild('SayMessageRequest') then
                _DefaultChatSystemChatEvents.SayMessageRequest:FireServer(p19, 'All')

                return
            end
        end
    end)
    pcall(function()
        local v21 = _TextChatService and (_TextChatService.TextChannels and _TextChatService.TextChannels.RBXGeneral)

        if v21 then
            v21:SendAsync(p19)
        end
    end)
    pcall(function()
        _StarterGui:SetCore('ChatMakeSystemMessage', {
            Text = '[Basically] ' .. p19,
            Color = Color3.fromRGB(255, 255, 0),
            Font = Enum.Font.SourceSansBold,
            FontSize = Enum.FontSize.Size18,
        })
    end)
end
local function u23()
    u9 = false
    u10 = false
    u11 = 0
    u12 = 0
    u13 = ''

    wait(0.1)

    if startBtn then
        startBtn.Text = 'Ba\u{15f}lat'
        startBtn.BackgroundColor3 = Color3.fromRGB(34, 139, 34)
    end
    if pauseBtn then
        pauseBtn.Text = 'Duraklat'
        pauseBtn.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
        pauseBtn.Visible = false
    end
    if stopBtn then
        stopBtn.Text = 'Durdur'
        stopBtn.BackgroundColor3 = Color3.fromRGB(220, 20, 60)
        stopBtn.Visible = false
    end
    if progressLabel then
        progressLabel.Text = 'Hazir'
    end

    u15('Durduruldu!')
end
local function u24()
    if startBtn then
        startBtn.Text = 'Ba\u{15f}lat'
        startBtn.BackgroundColor3 = Color3.fromRGB(34, 139, 34)
    end
    if pauseBtn then
        pauseBtn.Text = 'Duraklat'
        pauseBtn.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
        pauseBtn.Visible = false
    end
    if stopBtn then
        stopBtn.Text = 'Durdur'
        stopBtn.BackgroundColor3 = Color3.fromRGB(220, 20, 60)
        stopBtn.Visible = false
    end
    if progressLabel then
        progressLabel.Text = 'Hazir'
    end

    u10 = false
end
local function u28(p25)
    if not u9 then
        u9 = true
        u10 = false
        u11 = 0
        u12 = p25
        u13 = 'JJ'

        local u26 = {
            'BIR',
            'IKI',
            'UC',
            'DORT',
            'BES',
            'ALTI',
            'YEDI',
            'SEKIZ',
            'DOKUZ',
            'ON',
            'ON BIR',
            'ON IKI',
            'ON UC',
            'ON DORT',
            'ON BES',
            'ON ALTI',
            'ON YEDI',
            'ON SEKIZ',
            'ON DOKUZ',
            'YIRMI',
            'YIRMI BIR',
            'YIRMI IKI',
            'YIRMI UC',
            'YIRMI DORT',
            'YIRMI BES',
            'YIRMI ALTI',
            'YIRMI YEDI',
            'YIRMI SEKIZ',
            'YIRMI DOKUZ',
            'OTUZ',
            'OTUZ BIR',
            'OTUZ IKI',
            'OTUZ UC',
            'OTUZ DORT',
            'OTUZ BES',
            'OTUZ ALTI',
            'OTUZ YEDI',
            'OTUZ SEKIZ',
            'OTUZ DOKUZ',
            'KIRK',
            'KIRK BIR',
            'KIRK IKI',
            'KIRK UC',
            'KIRK DORT',
            'KIRK BES',
            'KIRK ALTI',
            'KIRK YEDI',
            'KIRK SEKIZ',
            'KIRK DOKUZ',
            'ELLI',
        }

        spawn(function()
            for u27 = 1, p25 do
                if not u9 then
                    break
                end

                local _ = u27

                while u10 and u9 do
                    wait(0.1)
                end

                if not u9 then
                    break
                end

                u11 = u27

                if progressLabel then
                    progressLabel.Text = u11 .. ' | ' .. u12 .. ' - JJ'
                end

                pcall(function()
                    if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('Humanoid') then
                        _LocalPlayer.Character.Humanoid.Jump = true
                    end

                    u22(u26[u27] or 'DEVAM')
                end)
                wait(1.2)
            end

            u9 = false
            u10 = false

            if startBtn then
                startBtn.Text = 'Ba\u{15f}lat'
                startBtn.BackgroundColor3 = Color3.fromRGB(34, 139, 34)
            end
            if pauseBtn then
                pauseBtn.Text = 'Duraklat'
                pauseBtn.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
                pauseBtn.Visible = false
            end
            if stopBtn then
                stopBtn.Text = 'Durdur'
                stopBtn.BackgroundColor3 = Color3.fromRGB(220, 20, 60)
                stopBtn.Visible = false
            end
            if progressLabel then
                progressLabel.Text = 'Hazir'
            end

            u15('Durduruldu!')
        end)
    end
end
local function u32(p29)
    if not u9 then
        u9 = true
        u10 = false
        u11 = 0
        u12 = p29
        u13 = 'GJ'

        local u30 = {
            'Bir.',
            'Iki.',
            'Uc.',
            'Dort.',
            'Bes.',
            'Alti.',
            'Yedi.',
            'Sekiz.',
            'Dokuz.',
            'On.',
            'On bir.',
            'On iki.',
            'On uc.',
            'On dort.',
            'On bes.',
            'On alti.',
            'On yedi.',
            'On sekiz.',
            'On dokuz.',
            'Yirmi.',
            'Yirmi bir.',
            'Yirmi iki.',
            'Yirmi uc.',
            'Yirmi dort.',
            'Yirmi bes.',
            'Yirmi alti.',
            'Yirmi yedi.',
            'Yirmi sekiz.',
            'Yirmi dokuz.',
            'Otuz.',
            'Otuz bir.',
            'Otuz iki.',
            'Otuz uc.',
            'Otuz dort.',
            'Otuz bes.',
            'Otuz alti.',
            'Otuz yedi.',
            'Otuz sekiz.',
            'Otuz dokuz.',
            'Kirk.',
            'Kirk bir.',
            'Kirk iki.',
            'Kirk uc.',
            'Kirk dort.',
            'Kirk bes.',
            'Kirk alti.',
            'Kirk yedi.',
            'Kirk sekiz.',
            'Kirk dokuz.',
            'Elli.',
        }

        spawn(function()
            for u31 = 1, p29 do
                if not u9 then
                    break
                end

                local _ = u31

                while u10 and u9 do
                    wait(0.1)
                end

                if not u9 then
                    break
                end

                u11 = u31

                if progressLabel then
                    progressLabel.Text = u11 .. ' | ' .. u12 .. ' - GJ'
                end

                pcall(function()
                    if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('Humanoid') then
                        _LocalPlayer.Character.Humanoid.Jump = true
                    end

                    u22(u30[u31] or 'Devam.')
                end)
                wait(1.2)
            end

            u9 = false
            u10 = false

            if startBtn then
                startBtn.Text = 'Ba\u{15f}lat'
                startBtn.BackgroundColor3 = Color3.fromRGB(34, 139, 34)
            end
            if pauseBtn then
                pauseBtn.Text = 'Duraklat'
                pauseBtn.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
                pauseBtn.Visible = false
            end
            if stopBtn then
                stopBtn.Text = 'Durdur'
                stopBtn.BackgroundColor3 = Color3.fromRGB(220, 20, 60)
                stopBtn.Visible = false
            end
            if progressLabel then
                progressLabel.Text = 'Hazir'
            end

            u15('Durduruldu!')
        end)
    end
end
local function u56(p33)
    if not u9 then
        u9 = true
        u10 = false
        u11 = 0
        u12 = p33
        u13 = 'HJ'

        local u34 = {
            [0] = '',
            [1] = 'B\u{130}R',
            [2] = '\u{fffd}K\u{130}',
            [3] = '\u{fffd}\u{c7}',
            [4] = 'D\u{d6}RT',
            [5] = 'BE\u{15e}',
            [6] = 'ALTI',
            [7] = 'YED\u{130}',
            [8] = 'SEK\u{130}Z',
            [9] = 'DOKUZ',
        }
        local u35 = {
            [0] = '',
            [1] = 'ON',
            [2] = 'Y\u{130}RM\u{130}',
            [3] = 'OTUZ',
            [4] = 'KIRK',
            [5] = 'ELL\u{130}',
            [6] = 'ALTMI\u{15e}',
            [7] = 'YETM\u{130}\u{15e}',
            [8] = 'SEKSEN',
            [9] = 'DOKSAN',
        }

        local function u37(p36)
            if p36 < 10 then
                return u34[p36]
            elseif p36 % 10 ~= 0 then
                return u35[math.floor(p36 / 10)] .. ' ' .. u34[p36 % 10]
            else
                return u35[math.floor(p36 / 10)]
            end
        end
        local function u42(p38)
            if p38 < 100 then
                return u37(p38)
            end

            local v39 = math.floor(p38 / 100)
            local v40 = p38 % 100
            local v41 = v39 == 1 and 'Y\u{dc}Z' or u34[v39] .. ' Y\u{dc}Z'

            if v40 > 0 then
                v41 = v41 .. ' ' .. u37(v40)
            end

            return v41
        end
        local function u47(p43)
            if p43 <= 0 or 5000 < p43 then
                return 'DESTEKLENM\u{130}YOR'
            end
            if p43 < 1000 then
                return u42(p43)
            end
            if p43 == 1000 then
                return 'B\u{130}N'
            end
            if p43 < 2000 then
                return 'B\u{130}N ' .. u42(p43 % 1000)
            end
            if p43 >= 5000 then
                return 'BE\u{15e} B\u{130}N'
            end

            local v44 = math.floor(p43 / 1000)
            local v45 = p43 % 1000
            local v46 = u34[v44] .. ' B\u{130}N'

            if v45 > 0 then
                v46 = v46 .. ' ' .. u42(v45)
            end

            return v46
        end

        spawn(function()
            local v48 = 0

            for v49 = 1, p33 do
                if not u9 then
                    break
                end

                local _ = v49

                while u10 and u9 do
                    wait(0.1)
                end

                if not u9 then
                    break
                end

                u11 = v49

                if progressLabel then
                    progressLabel.Text = u11 .. ' | ' .. u12 .. ' - HJ'
                end

                local u50 = u47(v49)
                local v51, v52, v53 = utf8.codes(u50)

                while true do
                    local v54

                    v53, v54 = v51(v52, v53)

                    if v53 == nil or (not u9 or u10) then
                        break
                    end

                    local u55 = utf8.char(v54)

                    if u55 ~= ' ' then
                        pcall(function()
                            if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('Humanoid') then
                                _LocalPlayer.Character.Humanoid.Jump = true
                            end

                            u22(u55)
                        end)
                        wait(2)
                    end
                end

                if u9 and not u10 then
                    pcall(function()
                        if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('Humanoid') then
                            _LocalPlayer.Character.Humanoid.Jump = true
                        end

                        u22(u50)
                    end)

                    v48 = v48 + 1

                    if v48 % 4 ~= 0 then
                        wait(1.2)
                    else
                        if progressLabel then
                            progressLabel.Text = 'Bot yoruldu, 20 saniye sonra devam edecek...'
                        end

                        wait(20)

                        if progressLabel then
                            progressLabel.Text = u11 .. ' | ' .. u12 .. ' - HJ'
                        end
                    end
                end
            end

            u9 = false
            u10 = false

            if startBtn then
                startBtn.Text = 'Ba\u{15f}lat'
                startBtn.BackgroundColor3 = Color3.fromRGB(34, 139, 34)
            end
            if pauseBtn then
                pauseBtn.Text = 'Duraklat'
                pauseBtn.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
                pauseBtn.Visible = false
            end
            if stopBtn then
                stopBtn.Text = 'Durdur'
                stopBtn.BackgroundColor3 = Color3.fromRGB(220, 20, 60)
                stopBtn.Visible = false
            end
            if progressLabel then
                progressLabel.Text = 'Hazir'
            end

            u15('Durduruldu!')
        end)
    end
end

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'BasicallyPanel'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.Parent = _PlayerGui

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 400, 0, 380)
_Frame.Position = UDim2.new(0.5, -200, 0.5, -150)
_Frame.BackgroundColor3 = Color3.fromHex('#0d1117')
_Frame.BorderSizePixel = 0
_Frame.Active = true
_Frame.Draggable = true
_Frame.Parent = _ScreenGui

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 15)
_UICorner.Parent = _Frame

local _Frame2 = Instance.new('Frame')

_Frame2.Size = UDim2.new(1, 0, 0, 80)
_Frame2.BackgroundColor3 = Color3.fromHex('#161b22')
_Frame2.BorderSizePixel = 0
_Frame2.Parent = _Frame

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 15)
_UICorner2.Parent = _Frame2

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, -100, 1, 0)
_TextLabel.Position = UDim2.new(0, 20, 0, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = ''
_TextLabel.TextColor3 = Color3.fromHex('#f0f6fc')
_TextLabel.TextSize = 18
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel.Parent = _Frame2

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(1, -100, 0, 20)
_TextLabel2.Position = UDim2.new(0, 20, 0, 30)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Text = 'v0.2'
_TextLabel2.TextColor3 = Color3.fromHex('#f0f6fc')
_TextLabel2.TextSize = 12
_TextLabel2.Font = Enum.Font.Gotham
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel2.Parent = _Frame2

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 120, 0, 20)
_TextButton.Position = UDim2.new(0, 20, 0, 50)
_TextButton.BackgroundTransparency = 1
_TextButton.Text = 'Discord: basicallyfamily'
_TextButton.TextColor3 = Color3.fromHex('#58a6ff')
_TextButton.TextSize = 10
_TextButton.Font = Enum.Font.Gotham
_TextButton.TextXAlignment = Enum.TextXAlignment.Left
_TextButton.Parent = _Frame2

_TextButton.MouseEnter:Connect(function()
    _TextButton.TextColor3 = Color3.fromHex('#7bb3ff')
end)
_TextButton.MouseLeave:Connect(function()
    _TextButton.TextColor3 = Color3.fromHex('#58a6ff')
end)

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0, 30, 0, 30)
_TextButton2.Position = UDim2.new(1, -40, 0, 10)
_TextButton2.BackgroundColor3 = Color3.fromHex('#30363d')
_TextButton2.Text = 'X'
_TextButton2.TextColor3 = Color3.fromHex('#f0f6fc')
_TextButton2.TextSize = 16
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.BorderSizePixel = 0
_TextButton2.Parent = _Frame2

local _UICorner3 = Instance.new('UICorner')

_UICorner3.CornerRadius = UDim.new(0, 8)
_UICorner3.Parent = _TextButton2

local _Frame3 = Instance.new('Frame')

_Frame3.Size = UDim2.new(1, -20, 1, -100)
_Frame3.Position = UDim2.new(0, 10, 0, 90)
_Frame3.BackgroundTransparency = 1
_Frame3.Parent = _Frame

local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Size = UDim2.new(1, -20, 0, 20)
_TextLabel3.Position = UDim2.new(0, 10, 0, 10)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Text = ''
_TextLabel3.TextColor3 = Color3.fromHex('#f0f6fc')
_TextLabel3.TextSize = 14
_TextLabel3.Font = Enum.Font.Gotham
_TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel3.Parent = _Frame3

local _TextButton3 = Instance.new('TextButton')

_TextButton3.Size = UDim2.new(1, -20, 0, 35)
_TextButton3.Position = UDim2.new(0, 10, 0, 35)
_TextButton3.BackgroundColor3 = Color3.fromHex('#161b22')
_TextButton3.Text = 'JJ - Jumping Jacks'
_TextButton3.TextColor3 = Color3.fromHex('#f0f6fc')
_TextButton3.TextSize = 14
_TextButton3.Font = Enum.Font.Gotham
_TextButton3.Parent = _Frame3

local _UICorner4 = Instance.new('UICorner')

_UICorner4.CornerRadius = UDim.new(0, 8)
_UICorner4.Parent = _TextButton3

local _TextLabel4 = Instance.new('TextLabel')

_TextLabel4.Size = UDim2.new(1, -20, 0, 20)
_TextLabel4.Position = UDim2.new(0, 10, 0, 85)
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.Text = ''
_TextLabel4.TextColor3 = Color3.fromHex('#f0f6fc')
_TextLabel4.TextSize = 14
_TextLabel4.Font = Enum.Font.Gotham
_TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel4.Parent = _Frame3

local _TextBox = Instance.new('TextBox')

_TextBox.Size = UDim2.new(1, -20, 0, 35)
_TextBox.Position = UDim2.new(0, 10, 0, 110)
_TextBox.BackgroundColor3 = Color3.fromHex('#161b22')
_TextBox.Text = '20'
_TextBox.TextColor3 = Color3.fromHex('#f0f6fc')
_TextBox.TextSize = 14
_TextBox.Font = Enum.Font.Gotham
_TextBox.PlaceholderText = 'Tekrar sayisi (orn: 20)'
_TextBox.Parent = _Frame3

local _UICorner5 = Instance.new('UICorner')

_UICorner5.CornerRadius = UDim.new(0, 8)
_UICorner5.Parent = _TextBox

local _TextButton4 = Instance.new('TextButton')

_TextButton4.Size = UDim2.new(0, 100, 0, 35)
_TextButton4.Position = UDim2.new(0, 10, 0, 160)
_TextButton4.BackgroundColor3 = Color3.fromHex('#28a745')
_TextButton4.Text = 'Baslat'
_TextButton4.TextColor3 = Color3.fromHex('#f0f6fc')
_TextButton4.TextSize = 12
_TextButton4.Font = Enum.Font.GothamBold
_TextButton4.Parent = _Frame3

local _UICorner6 = Instance.new('UICorner')

_UICorner6.CornerRadius = UDim.new(0, 8)
_UICorner6.Parent = _TextButton4

local _TextButton5 = Instance.new('TextButton')

_TextButton5.Size = UDim2.new(0, 100, 0, 35)
_TextButton5.Position = UDim2.new(0, 120, 0, 160)
_TextButton5.BackgroundColor3 = Color3.fromHex('#ffc107')
_TextButton5.Text = 'Duraklat'
_TextButton5.TextColor3 = Color3.fromHex('#000000')
_TextButton5.TextSize = 12
_TextButton5.Font = Enum.Font.GothamBold
_TextButton5.Visible = false
_TextButton5.Parent = _Frame3

local _UICorner7 = Instance.new('UICorner')

_UICorner7.CornerRadius = UDim.new(0, 8)
_UICorner7.Parent = _TextButton5

local _TextButton6 = Instance.new('TextButton')

_TextButton6.Size = UDim2.new(0, 100, 0, 35)
_TextButton6.Position = UDim2.new(0, 230, 0, 160)
_TextButton6.BackgroundColor3 = Color3.fromHex('#dc3545')
_TextButton6.Text = 'Durdur'
_TextButton6.TextColor3 = Color3.fromHex('#f0f6fc')
_TextButton6.TextSize = 12
_TextButton6.Font = Enum.Font.GothamBold
_TextButton6.Visible = false
_TextButton6.Parent = _Frame3

local _UICorner8 = Instance.new('UICorner')

_UICorner8.CornerRadius = UDim.new(0, 8)
_UICorner8.Parent = _TextButton6

local _TextButton7 = Instance.new('TextButton')

_TextButton7.Size = UDim2.new(0, 100, 0, 30)
_TextButton7.Position = UDim2.new(0.5, -50, 0, 205)
_TextButton7.BackgroundColor3 = Color3.fromHex('#6f42c1')
_TextButton7.Text = 'Test Chat'
_TextButton7.TextColor3 = Color3.fromHex('#f0f6fc')
_TextButton7.TextSize = 12
_TextButton7.Font = Enum.Font.GothamBold
_TextButton7.Parent = _Frame3

local _UICorner9 = Instance.new('UICorner')

_UICorner9.CornerRadius = UDim.new(0, 8)
_UICorner9.Parent = _TextButton7

local _TextLabel5 = Instance.new('TextLabel')

_TextLabel5.Size = UDim2.new(0, 20, 0, 20)
_TextLabel5.Position = UDim2.new(0.5, 10, 0, 210)
_TextLabel5.BackgroundTransparency = 1
_TextLabel5.Text = '\u{fffd}\u{fffd}'
_TextLabel5.TextColor3 = Color3.fromHex('#28a745')
_TextLabel5.TextSize = 16
_TextLabel5.Font = Enum.Font.GothamBold
_TextLabel5.Visible = false
_TextLabel5.Parent = _Frame3

local _TextLabel6 = Instance.new('TextLabel')

_TextLabel6.Size = UDim2.new(1, -20, 0, 25)
_TextLabel6.Position = UDim2.new(0, 10, 0, 345)
_TextLabel6.BackgroundTransparency = 1
_TextLabel6.Text = 'Hazir'
_TextLabel6.TextColor3 = Color3.fromHex('#f0f6fc')
_TextLabel6.TextSize = 14
_TextLabel6.Font = Enum.Font.Gotham
_TextLabel6.TextXAlignment = Enum.TextXAlignment.Center
_TextLabel6.Parent = _Frame

local u84 = 'JJ'
local u85 = {
    'JJ - Jumping Jacks',
    'GJ - Grammar Jacks',
    'HJ - Hizli Jacks',
}
local u86 = 1

_TextButton3.MouseButton1Click:Connect(function()
    if not u9 then
        u86 = u86 + 1

        if u86 > #u85 then
            u86 = 1
        end

        _TextButton3.Text = u85[u86]

        if u86 ~= 1 then
            if u86 ~= 2 then
                u84 = 'HJ'
            else
                u84 = 'GJ'
            end
        else
            u84 = 'JJ'
        end

        u24()
    end
end)
_TextButton7.MouseButton1Click:Connect(function()
    _TextLabel5.Visible = false

    local u87 = false

    pcall(function()
        u22('.')

        u87 = true
    end)

    if u87 then
        _TextLabel5.Visible = true

        spawn(function()
            wait(3)

            _TextLabel5.Visible = false
        end)
    end
end)
_TextButton4.MouseButton1Click:Connect(function()
    if u9 then
        return
    else
        local v88 = tonumber(_TextBox.Text) or 20

        if v88 > 0 then
            if u84 ~= 'JJ' then
                if u84 ~= 'GJ' then
                    if u84 == 'HJ' then
                        u56(v88)
                    end
                else
                    u32(v88)
                end
            else
                u28(v88)
            end

            _TextButton4.Text = 'Ba\u{15f}lat'
            _TextButton4.BackgroundColor3 = Color3.fromRGB(34, 139, 34)
            _TextButton5.Text = 'Duraklat'
            _TextButton5.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
            _TextButton5.Visible = true
            _TextButton6.Text = 'Durdur'
            _TextButton6.BackgroundColor3 = Color3.fromRGB(220, 20, 60)
            _TextButton6.Visible = true

            u15('Ba\u{15f}lat\u{131}ld\u{131}!')
        end
    end
end)
_TextButton5.MouseButton1Click:Connect(function()
    if u9 then
        u10 = not u10

        if u10 then
            _TextButton5.Text = 'Devam'
            _TextButton5.BackgroundColor3 = Color3.fromRGB(40, 167, 69)

            if _TextLabel6 then
                _TextLabel6.Text = u11 .. ' | ' .. u12 .. (u13 == 'JJ' and ' - JJ (Duraklatildi)' or (u13 == 'GJ' and ' - GJ (Duraklatildi)' or (u13 == 'HJ' and ' - HJ (Duraklatildi)' or '')))
            end
        else
            _TextButton5.Text = 'Duraklat'
            _TextButton5.BackgroundColor3 = Color3.fromRGB(255, 193, 7)

            if _TextLabel6 then
                _TextLabel6.Text = u11 .. ' | ' .. u12 .. (u13 == 'JJ' and ' - JJ' or (u13 == 'GJ' and ' - GJ' or (u13 == 'HJ' and ' - HJ' or '')))
            end
        end
    end
end)
_TextButton6.MouseButton1Click:Connect(function()
    if u9 then
        u23()
    end
end)
_TextButton2.MouseButton1Click:Connect(function()
    if u9 then
        u23()
    end

    _ScreenGui:Destroy()
end)
_TextButton2.MouseEnter:Connect(function()
    game:GetService('TweenService'):Create(_TextButton2, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromHex('#ff4444'),
    }):Play()
end)
_TextButton2.MouseLeave:Connect(function()
    game:GetService('TweenService'):Create(_TextButton2, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromHex('#30363d'),
    }):Play()
end)
