
local _Players = game:GetService('Players')
local _UserInputService = game:GetService('UserInputService')
local _PlayerGui = _Players.LocalPlayer:WaitForChild('PlayerGui')
local u4 = 'Hendar'
local u5 = 'https://discord.gg/8pFr4nhzV'
local u6 = 'https://pastefy.app/UzUU8gbI/raw'
local _KeyInputGui = _PlayerGui:FindFirstChild('KeyInputGui')

if _KeyInputGui then
    _KeyInputGui:Destroy()
end

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'KeyInputGui'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.Parent = _PlayerGui
_ScreenGui.IgnoreGuiInset = true

local _Frame = Instance.new('Frame')

_Frame.Name = 'Main'
_Frame.Size = UDim2.new(0, 440, 0, 170)
_Frame.Position = UDim2.new(0.5, -220, 0.5, -85)
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.BackgroundColor3 = Color3.fromRGB(28, 28, 30)
_Frame.BorderSizePixel = 0
_Frame.Parent = _ScreenGui
_Frame.ClipsDescendants = true
_Frame.Active = true
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 10)

local _Frame2 = Instance.new('Frame')

_Frame2.Name = 'Header'
_Frame2.Size = UDim2.new(1, 0, 0, 36)
_Frame2.Position = UDim2.new(0, 0, 0, 0)
_Frame2.BackgroundTransparency = 1
_Frame2.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Name = 'Title'
_TextLabel.Size = UDim2.new(1, -16, 1, 0)
_TextLabel.Position = UDim2.new(0, 8, 0, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'Masukkan Key'
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 18
_TextLabel.TextColor3 = Color3.fromRGB(230, 230, 230)
_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel.Parent = _Frame2

local _TextButton = Instance.new('TextButton')

_TextButton.Name = 'Close'
_TextButton.Size = UDim2.new(0, 28, 0, 28)
_TextButton.Position = UDim2.new(1, -36, 0, 4)
_TextButton.BackgroundTransparency = 0
_TextButton.Text = 'X'
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextSize = 14
_TextButton.TextColor3 = Color3.fromRGB(200, 200, 200)
_TextButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
_TextButton.Parent = _Frame2
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 6)

_TextButton.MouseButton1Click:Connect(function()
    _Frame.Visible = false
end)

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Name = 'Subtitle'
_TextLabel2.Size = UDim2.new(1, -20, 0, 20)
_TextLabel2.Position = UDim2.new(0, 10, 0, 44)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Text = 'Tekan ENTER setelah mengetik key atau tekan Confirm.'
_TextLabel2.Font = Enum.Font.Gotham
_TextLabel2.TextSize = 14
_TextLabel2.TextColor3 = Color3.fromRGB(170, 170, 170)
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel2.Parent = _Frame

local _TextBox = Instance.new('TextBox')

_TextBox.Name = 'KeyBox'
_TextBox.Size = UDim2.new(1, -20, 0, 40)
_TextBox.Position = UDim2.new(0, 10, 0, 70)
_TextBox.PlaceholderText = 'Masukkan key di sini...'
_TextBox.Text = ''
_TextBox.Font = Enum.Font.Gotham
_TextBox.TextSize = 18
_TextBox.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextBox.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
_TextBox.ClearTextOnFocus = false
_TextBox.Parent = _Frame
Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 6)

local _Frame3 = Instance.new('Frame')

_Frame3.Name = 'Buttons'
_Frame3.Size = UDim2.new(1, -20, 0, 42)
_Frame3.Position = UDim2.new(0, 10, 0, 118)
_Frame3.BackgroundTransparency = 1
_Frame3.Parent = _Frame

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Name = 'Confirm'
_TextButton2.Size = UDim2.new(0.5, -6, 1, 0)
_TextButton2.Position = UDim2.new(0, 0, 0, 0)
_TextButton2.Text = 'Confirm'
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.TextSize = 16
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.BackgroundColor3 = Color3.fromRGB(0, 120, 215)
_TextButton2.Parent = _Frame3
Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 6)

local _TextButton3 = Instance.new('TextButton')

_TextButton3.Name = 'CopyDiscord'
_TextButton3.Size = UDim2.new(0.5, -6, 1, 0)
_TextButton3.Position = UDim2.new(0.5, 12, 0, 0)
_TextButton3.Text = 'Copy Discord'
_TextButton3.Font = Enum.Font.GothamBold
_TextButton3.TextSize = 14
_TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton3.BackgroundColor3 = Color3.fromRGB(85, 85, 85)
_TextButton3.Parent = _Frame3
Instance.new('UICorner', _TextButton3).CornerRadius = UDim.new(0, 6)

local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Name = 'Feedback'
_TextLabel3.Size = UDim2.new(1, -20, 0, 18)
_TextLabel3.Position = UDim2.new(0, 10, 1, -22)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Text = ''
_TextLabel3.Font = Enum.Font.Gotham
_TextLabel3.TextSize = 14
_TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel3.TextColor3 = Color3.fromRGB(255, 100, 100)
_TextLabel3.Parent = _Frame

local function u21(p19, p20)
    _TextLabel3.Text = p19 or ''

    if p20 then
        _TextLabel3.TextColor3 = Color3.fromRGB(120, 255, 140)
    else
        _TextLabel3.TextColor3 = Color3.fromRGB(255, 130, 130)
    end

    spawn(function()
        wait(3)

        if _TextLabel3 then
            _TextLabel3.Text = ''
        end
    end)
end
local function u26()
    if tostring(_TextBox.Text or '') ~= u4 then
        u21('Key salah \u{2014} coba lagi.', false)
    else
        u21('Key benar. Menjalankan payload...', true)

        local v24, v25 = pcall(function()
            local v22 = game:HttpGet(u6)
            local v23 = loadstring(v22)

            if type(v23) == 'function' then
                v23()
            end
        end)

        if not v24 then
            u21('Gagal menjalankan payload: ' .. tostring(v25), false)
        end
    end
end

_TextButton2.MouseButton1Click:Connect(u26)
_TextBox.FocusLost:Connect(function(p27)
    if p27 then
        u26()
    end
end)
_UserInputService.InputBegan:Connect(function(p28, p29)
    if not p29 then
        if p28.UserInputType == Enum.UserInputType.Keyboard and p28.KeyCode == Enum.KeyCode.Return and _TextBox:IsFocused() then
            u26()
        end
    end
end)
_TextButton3.MouseButton1Click:Connect(function()
    local v30, _ = pcall(function()
        if setclipboard then
            setclipboard(u5)
        elseif syn and syn.set_clipboard then
            syn.set_clipboard(u5)
        else
            error('clipboard not available')
        end
    end)

    if v30 then
        u21('Link Discord disalin ke clipboard.', true)
    else
        u21('Gagal menyalin otomatis \u{2014} salin manual: ' .. u5, false)

        _TextBox.Text = u5
    end
end)

local u31 = false
local u32 = nil
local u33 = nil
local u34 = nil

local function v48(p35)
    if p35.UserInputType == Enum.UserInputType.MouseButton1 or p35.UserInputType == Enum.UserInputType.Touch then
        local v36 = _UserInputService:GetMouseLocation()
        local _AbsolutePosition = _Frame.AbsolutePosition
        local _AbsoluteSize = _Frame.AbsoluteSize

        if v36.Y >= _AbsolutePosition.Y and (v36.Y <= _AbsolutePosition.Y + 36 and (v36.X >= _AbsolutePosition.X and v36.X <= _AbsolutePosition.X + _AbsoluteSize.X)) then
            u31 = true
            u32 = Vector2.new(p35.Position.X, p35.Position.Y)
            u33 = _Frame.Position
            u34 = _UserInputService.InputChanged:Connect(function(p39)
                if u31 then
                    if p39.UserInputType == Enum.UserInputType.MouseMovement or p39.UserInputType == Enum.UserInputType.Touch then
                        local v40 = p39.Position - u32
                        local v41 = u33.X.Offset + v40.X
                        local v42 = u33.Y.Offset + v40.Y
                        local _ViewportSize = workspace.CurrentCamera.ViewportSize
                        local _Offset = _Frame.Size.X.Offset
                        local _Offset2 = _Frame.Size.Y.Offset
                        local v46 = math.clamp(v41, 0 - _Offset * 0.5, _ViewportSize.X - _Offset * 0.5)
                        local v47 = math.clamp(v42, 0, _ViewportSize.Y - _Offset2)

                        _Frame.Position = UDim2.new(0, v46, 0, v47)
                    end
                end
            end)
        end
    end
end
local function v50(p49)
    if (p49.UserInputType == Enum.UserInputType.MouseButton1 or p49.UserInputType == Enum.UserInputType.Touch) and u31 then
        u31 = false

        if u34 then
            u34:Disconnect()

            u34 = nil
        end
    end
end

_Frame.InputBegan:Connect(v48)
_UserInputService.InputEnded:Connect(v50)
_UserInputService.InputBegan:Connect(function(p51, p52)
    if not p52 then
        if p51.KeyCode == Enum.KeyCode.Escape then
            _Frame.Visible = not _Frame.Visible
        end
    end
end)
