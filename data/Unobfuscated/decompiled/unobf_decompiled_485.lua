
loadstring(game:HttpGet('https://raw.githubusercontent.com/ExploitFin/AquaMatrix/refs/heads/UIs/Notification%20UI'))():Notify('Supermarket Simulator script has been executed!', {
    {
        Text = 'Okay',
        Callback = function()
            print([[


_______      ___    ___ ________  ___       ________  ___  _________  ________ ___  ________      
|\  ___ \    |\  \  /  /|\   __  \|\  \     |\   __  \|\  \|\___   ___\\  _____\\  \|\   ___  \    
\ \   __/|   \ \  \/  / | \  \|\  \ \  \    \ \  \|\  \ \  \|___ \  \_\ \  \__/\ \  \ \  \\ \  \   
 \ \  \_|/__  \ \    / / \ \   ____\ \  \    \ \  \\\  \ \  \   \ \  \ \ \   __\\ \  \ \  \\ \  \  
  \ \  \_|\ \  /     \/   \ \  \___|\ \  \____\ \  \\\  \ \  \   \ \  \ \ \  \_| \ \  \ \  \\ \  \ 
   \ \_______\/  /\   \    \ \__\    \ \_______\ \_______\ \__\   \ \__\ \ \__\   \ \__\ \__\\ \__\
    \|_______/__/ /\ __\    \|__|     \|_______|\|_______|\|__|    \|__|  \|__|    \|__|\|__| \|__|
             |__|/ \|__| 
]])
        end,
    },
}, 0.5, true)

function script()
    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
    _ScreenGui.ResetOnSpawn = false

    local u2 = 36
    local v3 = 8
    local u4 = 36
    local v5 = 16
    local v6 = {
        'Infinite Money',
        'Infinite XP',
        'Free Gamepass',
    }
    local u7 = u4 + v5 + #v6 * u2 + (#v6 - 1) * v3 + v5 + 15
    local _Frame = Instance.new('Frame')

    _Frame.Parent = _ScreenGui
    _Frame.Size = UDim2.new(0, 160, 0, u7)
    _Frame.Position = UDim2.new(0.5, -80, 0.5, -u7 / 2)
    _Frame.BackgroundColor3 = Color3.fromRGB(25, 135, 190)
    _Frame.BorderSizePixel = 0
    _Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    _Frame.Active = true
    _Frame.Visible = true
    _Frame.Draggable = true

    local _UICorner = Instance.new('UICorner')

    _UICorner.Parent = _Frame
    _UICorner.CornerRadius = UDim.new(0, 12)

    local _UIGradient = Instance.new('UIGradient')

    _UIGradient.Parent = _Frame
    _UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 185, 235)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 90, 140)),
    })
    _UIGradient.Rotation = 90

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Parent = _Frame
    _TextLabel.Size = UDim2.new(1, 0, 0, u4)
    _TextLabel.Position = UDim2.new(0, 0, 0, 0)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Text = 'Aqua Hub'
    _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.Font = Enum.Font.GothamBold
    _TextLabel.TextSize = 18
    _TextLabel.TextXAlignment = Enum.TextXAlignment.Center

    local _TextButton = Instance.new('TextButton')

    _TextButton.Parent = _TextLabel
    _TextButton.Size = UDim2.new(0, 24, 0, 24)
    _TextButton.Position = UDim2.new(1, -30, 0.5, -12)
    _TextButton.BackgroundColor3 = Color3.fromRGB(0, 160, 200)
    _TextButton.Text = '-'
    _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton.Font = Enum.Font.GothamBold
    _TextButton.TextSize = 18
    _TextButton.BorderSizePixel = 0

    local _UICorner2 = Instance.new('UICorner')

    _UICorner2.Parent = _TextButton
    _UICorner2.CornerRadius = UDim.new(0, 12)

    local _Frame2 = Instance.new('Frame')

    _Frame2.Parent = _Frame
    _Frame2.Size = UDim2.new(0.9, 0, 0, 1)
    _Frame2.Position = UDim2.new(0.05, 0, 0, u4 + 3)
    _Frame2.BackgroundColor3 = Color3.fromRGB(0, 160, 200)

    local u15 = false
    local u16 = {}
    local u17 = {
        ['Infinite Money'] = function()
            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Gold'):WaitForChild('ChangeGoldRF'):InvokeServer('ChangeGold', math.huge, false)
        end,
        ['Infinite XP'] = function()
            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Exp'):WaitForChild('ChangeExpRE'):FireServer(1000000000)
        end,
        ['Free Gamepass'] = function()
            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Goods'):WaitForChild('GamePassRE'):FireServer(unpack({
                'Cashier',
                28,
            }))
            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Goods'):WaitForChild('GamePassRE'):FireServer(unpack({
                'Quick Check-out',
                1,
            }))
            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Goods'):WaitForChild('GamePassRE'):FireServer(unpack({
                'Porter',
                5,
            }))
            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Goods'):WaitForChild('GamePassRE'):FireServer(unpack({
                'Quick Pricing',
            }))
        end,
    }
    local _Sound = Instance.new('Sound')

    _Sound.SoundId = 'rbxassetid://9083627113'
    _Sound.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')

    local _Sound2 = Instance.new('Sound')

    _Sound2.SoundId = 'rbxassetid://9119713951'
    _Sound2.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')

    local function v32(p20, p21, p22, p23)
        local u24

        if p22 then
            local _TextBox = Instance.new('TextBox')

            _TextBox.Parent = _Frame
            _TextBox.Size = UDim2.new(0.9, 0, 0, u2)
            _TextBox.Position = UDim2.new(0.05, 0, 0, p21)
            _TextBox.BackgroundColor3 = Color3.fromRGB(0, 135, 180)
            _TextBox.Text = 'Click to get boost'
            _TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextBox.Font = Enum.Font.Gotham
            _TextBox.TextSize = 16
            _TextBox.ClearTextOnFocus = true

            local _UICorner3 = Instance.new('UICorner')

            _UICorner3.Parent = _TextBox
            _UICorner3.CornerRadius = UDim.new(0, 10)

            _TextBox.MouseEnter:Connect(function()
                _TextBox.BackgroundColor3 = Color3.fromRGB(0, 135, 180)
            end)
            _TextBox.MouseLeave:Connect(function()
                _TextBox.BackgroundColor3 = Color3.fromRGB(0, 135, 180)
            end)

            u24 = _TextBox
        else
            u24 = Instance.new('TextButton')
            u24.Parent = _Frame
            u24.Size = UDim2.new(0.9, 0, 0, u2)
            u24.Position = UDim2.new(0.05, 0, 0, p21)
            u24.BackgroundColor3 = Color3.fromRGB(0, 135, 180)
            u24.Text = p20
            u24.TextColor3 = Color3.fromRGB(255, 255, 255)
            u24.Font = Enum.Font.Gotham
            u24.TextSize = 16

            local _UICorner4 = Instance.new('UICorner')

            _UICorner4.Parent = u24
            _UICorner4.CornerRadius = UDim.new(0, 10)

            u24.MouseEnter:Connect(function()
                u24:TweenSize(UDim2.new(0.9, 0, 0, u2 * 1.1), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.2, true)
            end)
            u24.MouseLeave:Connect(function()
                u24:TweenSize(UDim2.new(0.9, 0, 0, u2), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.2, true)
            end)

            if p23 then
                local u28 = false
                local _Frame3 = Instance.new('Frame')

                _Frame3.Parent = u24
                _Frame3.Size = UDim2.new(0, 16, 0, 16)
                _Frame3.Position = UDim2.new(1, -22, 0.5, -8)
                _Frame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _Frame3.BorderSizePixel = 0

                local _UICorner5 = Instance.new('UICorner')

                _UICorner5.Parent = _Frame3
                _UICorner5.CornerRadius = UDim.new(0, 4)

                u24.MouseButton1Click:Connect(function()
                    u28 = not u28
                    _Frame3.BackgroundColor3 = u28 and Color3.fromRGB(0, 160, 200) or Color3.fromRGB(255, 255, 255)
                    u24.BackgroundColor3 = u28 and Color3.fromRGB(80, 185, 125) or Color3.fromRGB(0, 135, 180)
                end)
            else
                u24.MouseButton1Click:Connect(function()
                    local v31 = u17[p20]

                    if v31 then
                        v31()
                    end
                end)
            end
        end

        table.insert(u16, u24)

        return u24
    end

    local _Sound3 = Instance.new('Sound')

    _Sound3.SoundId = 'rbxassetid://9083627113'
    _Sound3.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')

    local _Sound4 = Instance.new('Sound')

    _Sound4.SoundId = 'rbxassetid://9119713951'
    _Sound4.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')

    local v35, v36, v37 = ipairs(v6)
    local u38 = u16
    local u39 = _Frame
    local v40 = u2

    while true do
        local v41

        v37, v41 = v35(v36, v37)

        if v37 == nil then
            break
        end

        v32(v41, u4 + v5 + (v37 - 1) * (v40 + v3))
    end

    local _TweenService = game:GetService('TweenService')
    local _TextLabel2 = Instance.new('TextLabel')

    _TextLabel2.Parent = u39
    _TextLabel2.Size = UDim2.new(1, -10, 0, 18)
    _TextLabel2.Position = UDim2.new(0.5, 0, 1, -8)
    _TextLabel2.AnchorPoint = Vector2.new(0.5, 1)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Text = '@ExploitFin made this!'
    _TextLabel2.TextColor3 = Color3.fromRGB(180, 180, 180)
    _TextLabel2.Font = Enum.Font.Gotham
    _TextLabel2.TextSize = 12
    _TextLabel2.TextXAlignment = Enum.TextXAlignment.Center
    _TextLabel2.TextYAlignment = Enum.TextYAlignment.Bottom
    _TextLabel2.TextTransparency = 0.35

    table.insert(u38, _TextLabel2)

    local u44 = {
        '@ExploitFin made this!',
        'You should join my discord...',
        'Make sure to follow me!',
        'Ocfi is a skid, remember that',
    }
    local u45 = 1

    local function u47()
        local v46 = _TweenService:Create(_TextLabel2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 1})

        v46:Play()
        v46.Completed:Wait()

        _TextLabel2.Text = u44[u45]

        if _TextLabel2.TextBounds.X <= u39.AbsoluteSize.X - 20 then
            _TextLabel2.TextSize = 12
        else
            _TextLabel2.TextSize = 10
        end

        u45 = u45 % #u44 + 1

        _TweenService:Create(_TextLabel2, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {TextTransparency = 0.35}):Play()
    end

    spawn(function()
        while true do
            u47()
            wait(3)
        end
    end)
    _TextButton.MouseButton1Click:Connect(function()
        u15 = not u15

        if u15 then
            _TextButton.Text = '+'

            local v48, v49, v50 = ipairs(u38)

            while true do
                local v51

                v50, v51 = v48(v49, v50)

                if v50 == nil then
                    break
                end

                v51.Visible = false
            end

            _Frame2.Visible = false

            u39:TweenSize(UDim2.new(0, 160, 0, u4 + 10), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.3, true)
        else
            _TextButton.Text = '-'

            local v52, v53, v54 = ipairs(u38)

            while true do
                local v55

                v54, v55 = v52(v53, v54)

                if v54 == nil then
                    break
                end

                v55.Visible = true
            end

            _Frame2.Visible = true

            u39:TweenSize(UDim2.new(0, 160, 0, u7), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.3, true)
        end
    end)

    u39.Visible = true
    u39.Size = UDim2.new(0, 0, 0, 0)

    u39:TweenSize(UDim2.new(0, 160, 0, u7), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.5, true)
end

local _TweenService2 = game:GetService('TweenService')
local u57 = 'markettt.txt'
local _HttpService = game:GetService('HttpService')

function fetchCurrentKeyFromFirebase()
    return _HttpService:JSONDecode((game:HttpGet('https://key-fetcher-default-rtdb.asia-southeast1.firebasedatabase.app/keys.json'))).currentKey or nil
end

local u59 = fetchCurrentKeyFromFirebase()

if u59 then
    local _ScreenGui2 = Instance.new('ScreenGui')
    local _Frame4 = Instance.new('Frame')
    local _TextLabel3 = Instance.new('TextLabel')
    local _TextBox2 = Instance.new('TextBox')
    local _TextButton2 = Instance.new('TextButton')
    local _TextButton3 = Instance.new('TextButton')
    local _UICorner6 = Instance.new('UICorner')
    local _UICorner7 = Instance.new('UICorner')
    local _UICorner8 = Instance.new('UICorner')
    local _UICorner9 = Instance.new('UICorner')
    local _UIStroke = Instance.new('UIStroke')
    local _ImageLabel = Instance.new('ImageLabel')

    _ScreenGui2.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
    _ImageLabel.Name = 'Shadow'
    _ImageLabel.Parent = _Frame4
    _ImageLabel.BackgroundTransparency = 1
    _ImageLabel.Image = 'rbxassetid://1316045217'
    _ImageLabel.Size = UDim2.new(1, 20, 1, 20)
    _ImageLabel.Position = UDim2.new(0, -10, 0, -10)
    _ImageLabel.ImageColor3 = Color3.new(0, 0, 0)
    _ImageLabel.ImageTransparency = 0.6
    _ImageLabel.ScaleType = Enum.ScaleType.Slice
    _ImageLabel.SliceCenter = Rect.new(10, 10, 118, 118)
    _Frame4.Parent = _ScreenGui2
    _Frame4.Size = UDim2.new(0, 320, 0, 180)
    _Frame4.Position = UDim2.new(0.5, -160, 0.5, -90)
    _Frame4.BackgroundColor3 = Color3.fromRGB(45, 45, 48)
    _Frame4.BackgroundTransparency = 1
    _Frame4.Draggable = true
    _Frame4.Active = true
    _UICorner6.Parent = _Frame4
    _UICorner6.CornerRadius = UDim.new(0, 10)
    _UIStroke.Parent = _Frame4
    _UIStroke.Color = Color3.fromRGB(80, 80, 80)
    _UIStroke.Thickness = 1.5

    _TweenService2:Create(_Frame4, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {BackgroundTransparency = 0}):Play()

    _TextLabel3.Parent = _Frame4
    _TextLabel3.Size = UDim2.new(1, 0, 0, 30)
    _TextLabel3.Position = UDim2.new(0, 0, 0, 15)
    _TextLabel3.BackgroundTransparency = 1
    _TextLabel3.Text = 'Enter Key'
    _TextLabel3.TextColor3 = Color3.fromRGB(235, 235, 235)
    _TextLabel3.Font = Enum.Font.GothamBold
    _TextLabel3.TextSize = 20
    _TextBox2.Parent = _Frame4
    _TextBox2.Size = UDim2.new(0.85, 0, 0, 35)
    _TextBox2.Position = UDim2.new(0.075, 0, 0.35, 0)
    _TextBox2.PlaceholderText = 'Type the key...'
    _TextBox2.Text = ''
    _TextBox2.Font = Enum.Font.Gotham
    _TextBox2.TextSize = 18
    _TextBox2.BackgroundColor3 = Color3.fromRGB(60, 60, 65)
    _TextBox2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _UICorner7.Parent = _TextBox2
    _UICorner7.CornerRadius = UDim.new(0, 8)
    _TextButton2.Parent = _Frame4
    _TextButton2.Size = UDim2.new(0.4, -5, 0, 35)
    _TextButton2.Position = UDim2.new(0.075, 0, 0.7, 0)
    _TextButton2.Text = 'Submit'
    _TextButton2.Font = Enum.Font.GothamBold
    _TextButton2.TextSize = 18
    _TextButton2.BackgroundColor3 = Color3.fromRGB(34, 150, 243)
    _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _UICorner8.Parent = _TextButton2
    _UICorner8.CornerRadius = UDim.new(0, 8)
    _TextButton3.Parent = _Frame4
    _TextButton3.Size = UDim2.new(0.4, -5, 0, 35)
    _TextButton3.Position = UDim2.new(0.525, 5, 0.7, 0)
    _TextButton3.Text = 'Get Key'
    _TextButton3.Font = Enum.Font.GothamBold
    _TextButton3.TextSize = 18
    _TextButton3.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
    _TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
    _UICorner9.Parent = _TextButton3
    _UICorner9.CornerRadius = UDim.new(0, 8)

    local function v73(p72)
        p72.MouseEnter:Connect(function()
            _TweenService2:Create(p72, TweenInfo.new(0.1), {
                Size = p72.Size + UDim2.new(0, 8, 0, 3),
            }):Play()
        end)
        p72.MouseLeave:Connect(function()
            _TweenService2:Create(p72, TweenInfo.new(0.1), {
                Size = p72.Size - UDim2.new(0, 8, 0, 3),
            }):Play()
        end)
    end

    v73(_TextButton2)
    v73(_TextButton3)

    if isfile(u57) then
        if readfile(u57) ~= u59 then
            print('Invalid key.. :(')
        else
            _ScreenGui2:Destroy()
            script()
        end
    else
        print('You did not enter a key! WHAT THE SIGMA')
    end

    _TextButton2.MouseButton1Click:Connect(function()
        local _Text = _TextBox2.Text

        if _Text ~= u59 then
            _TextBox2.Text = ''
            _TextBox2.PlaceholderText = 'Invalid Key. Try Again!'

            local _Sound5 = Instance.new('Sound')

            _Sound5.SoundId = 'rbxassetid://6716131917'
            _Sound5.Volume = 1
            _Sound5.Parent = _ScreenGui2

            local v76 = _Sound5

            _Sound5.Play(v76)
            _Sound5.Ended:Connect(function()
                _Sound5:Destroy()
            end)

            if true then
                local u77 = true

                _TweenService2:Create(_Frame4, TweenInfo.new(0.3), {
                    BackgroundColor3 = Color3.fromRGB(139, 0, 0),
                }):Play()

                local v78 = _TweenService2:Create(_Frame4, TweenInfo.new(0.1), {
                    Position = _Frame4.Position + UDim2.new(0, 5, 0, 0),
                })
                local u79 = _TweenService2:Create(_Frame4, TweenInfo.new(0.1), {
                    Position = _Frame4.Position - UDim2.new(0, 5, 0, 0),
                })

                v78:Play()
                v78.Completed:Connect(function()
                    u79:Play()
                    u79.Completed:Connect(function()
                        u77 = false

                        _TweenService2:Create(_Frame4, TweenInfo.new(0.3), {
                            BackgroundColor3 = Color3.fromRGB(45, 45, 48),
                        }):Play()
                    end)
                end)
            end
        else
            writefile(u57, _Text)
            _TweenService2:Create(_Frame4, TweenInfo.new(0.3), {
                BackgroundColor3 = Color3.fromRGB(34, 139, 34),
            }):Play()

            local v80 = _TweenService2:Create(_Frame4, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {BackgroundTransparency = 1})

            v80:Play()
            v80.Completed:Connect(function()
                _ScreenGui2:Destroy()
                script()
            end)
        end
    end)
    _TextButton3.MouseButton1Click:Connect(function()
        setclipboard('https://discord.gg/GzQGE9rr26')
    end)
else
    warn('Could not fetch the key from Firebase. Pls Dm @ExploitFin')
end
