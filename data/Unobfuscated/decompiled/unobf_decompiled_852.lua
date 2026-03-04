
repeat
    task.wait()
until game:IsLoaded()

local u1 = loadstring(game:HttpGet('https://sdkapi-public.luarmor.net/library.lua'))()

u1.script_id = 'c6d16fc267bd945f638b6167cb1653f7'

local u2 = 'FW_scriptkey.lua'
local _Players = game:GetService('Players')
local _StarterGui = game:GetService('StarterGui')
local _TweenService = game:GetService('TweenService')
local _PlayerGui = _Players.LocalPlayer:WaitForChild('PlayerGui')

local function u9(p7, p8)
    _StarterGui:SetCore('SendNotification', {
        Title = p8 or 'FrostWare',
        Text = p7 or '',
        Duration = 5,
    })
end

if isfile(u2) then
    local v10 = readfile(u2)

    if u1.check_key(v10).code == 'KEY_VALID' then
        getgenv().script_key = tostring(v10)

        loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/c6d16fc267bd945f638b6167cb1653f7.lua'))()

        return
    end
end

local _ScreenGui = Instance.new('ScreenGui', _PlayerGui)

_ScreenGui.Name = 'FWSDkey'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.IgnoreGuiInset = true

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 360, 0, 240)
_Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
_Frame.BorderSizePixel = 0
_Frame.Parent = _ScreenGui
_Frame.Active = true
_Frame.Draggable = true
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 12)

local _TextLabel = Instance.new('TextLabel', _Frame)

_TextLabel.Size = UDim2.new(1, 0, 0, 30)
_TextLabel.Position = UDim2.new(0, 0, 0, 10)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'FrostWare'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 20

local _TextButton = Instance.new('TextButton', _Frame)

_TextButton.Size = UDim2.new(0, 30, 0, 30)
_TextButton.Position = UDim2.new(1, -40, 0, 5)
_TextButton.BackgroundTransparency = 1
_TextButton.Text = 'X'
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextSize = 16

local _UIGradient = Instance.new('UIGradient', _TextButton)

_UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 20, 30)),
})
_UIGradient.Rotation = 45
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)

_TextButton.MouseButton1Click:Connect(function()
    _ScreenGui:Destroy()
end)

local _TextLabel2 = Instance.new('TextLabel', _Frame)

_TextLabel2.Size = UDim2.new(1, 0, 0, 20)
_TextLabel2.Position = UDim2.new(0, 0, 0, 40)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Text = 'Enter your key to begin. For free.'
_TextLabel2.TextColor3 = Color3.fromRGB(170, 170, 170)
_TextLabel2.Font = Enum.Font.Gotham
_TextLabel2.TextSize = 14

local _Frame2 = Instance.new('Frame', _Frame)

_Frame2.Size = UDim2.new(0.9, 0, 0, 40)
_Frame2.Position = UDim2.new(0.05, 0, 0, 70)
_Frame2.BackgroundTransparency = 1

local function v20(p18)
    Instance.new('UICorner', p18).CornerRadius = UDim.new(0, 8)

    local _UIStroke = Instance.new('UIStroke', p18)

    _UIStroke.Name = 'GlowStroke'
    _UIStroke.Color = Color3.fromRGB(100, 70, 255)
    _UIStroke.Thickness = 2
    _UIStroke.Transparency = 1
    _UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    return _UIStroke
end

local _TextButton2 = Instance.new('TextButton', _Frame2)

_TextButton2.Size = UDim2.new(0.5, -5, 1, 0)
_TextButton2.Position = UDim2.new(0, 0, 0, 0)
_TextButton2.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
_TextButton2.Text = 'Linkvertise'
_TextButton2.TextColor3 = Color3.fromRGB(200, 200, 200)
_TextButton2.Font = Enum.Font.Gotham
_TextButton2.TextSize = 14
_TextButton2.AutoButtonColor = false

local u22 = v20(_TextButton2)
local _ImageLabel = Instance.new('ImageLabel', _TextButton2)

_ImageLabel.Size = UDim2.new(0, 20, 0, 20)
_ImageLabel.Position = UDim2.new(0.089, 5, 0.5, -10)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Image = 'rbxassetid://86481729660500'

local _TextButton3 = Instance.new('TextButton', _Frame2)

_TextButton3.Size = UDim2.new(0.5, -5, 1, 0)
_TextButton3.Position = UDim2.new(0.5, 5, 0, 0)
_TextButton3.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
_TextButton3.Text = 'Lootlab'
_TextButton3.TextColor3 = Color3.fromRGB(200, 200, 200)
_TextButton3.Font = Enum.Font.Gotham
_TextButton3.TextSize = 14
_TextButton3.AutoButtonColor = false

local u25 = v20(_TextButton3)
local _ImageLabel2 = Instance.new('ImageLabel', _TextButton3)

_ImageLabel2.Size = UDim2.new(0, 20, 0, 20)
_ImageLabel2.Position = UDim2.new(0.089, 5, 0.5, -10)
_ImageLabel2.BackgroundTransparency = 1
_ImageLabel2.Image = 'rbxassetid://128402195473780'

local u27 = nil
local u28 = TweenInfo.new(2, Enum.EasingStyle.Linear)
local u29 = {
    linkGlow = nil,
    lootGlow = nil,
}

local function u35(p30, p31, p32)
    if u29[p30] then
        u29[p30]:Cancel()

        u29[p30] = nil
    end

    local u33 = _TweenService:Create(p31, u28, {Transparency = p32})

    u29[p30] = u33

    local v34 = u33

    u33.Play(v34)
    u33.Completed:Connect(function()
        if u29[p30] == u33 then
            u29[p30] = nil
        end
    end)
end
local function u37(p36)
    if p36 == 'linkvertise' then
        u27 = 'linkvertise'

        u35('linkGlow', u22, 0)
        u35('lootGlow', u25, 1)
    elseif p36 == 'lootlab' then
        u27 = 'lootlab'

        u35('linkGlow', u22, 1)
        u35('lootGlow', u25, 0)
    end
end

_TextButton2.MouseButton1Click:Connect(function()
    if u27 ~= 'linkvertise' then
        u37('linkvertise')
    end
end)
_TextButton3.MouseButton1Click:Connect(function()
    if u27 ~= 'lootlab' then
        u37('lootlab')
    end
end)

local _TextBox = Instance.new('TextBox', _Frame)

_TextBox.Size = UDim2.new(0.779, 0, 0, 35)
_TextBox.Position = UDim2.new(0.05, 0, 0, 125)
_TextBox.PlaceholderText = '0000-0000-0000'
_TextBox.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.Text = ''
_TextBox.Font = Enum.Font.Gotham
_TextBox.TextSize = 14
Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 8)

local _ImageLabel3 = Instance.new('ImageLabel', _TextBox)

_ImageLabel3.Size = UDim2.new(0, 20, 0, 20)
_ImageLabel3.Position = UDim2.new(0, -25, 0.5, -10)
_ImageLabel3.BackgroundTransparency = 1
_ImageLabel3.Image = 'rbxassetid://131556088905771'

local _TextButton4 = Instance.new('TextButton', _Frame)

_TextButton4.Size = UDim2.new(0.101111181, 0, 0, 35)
_TextButton4.Position = UDim2.new(0.849, 0, 0, 125)
_TextButton4.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
_TextButton4.Text = ' '
_TextButton4.TextColor3 = Color3.fromRGB(200, 200, 200)
_TextButton4.Font = Enum.Font.Gotham
_TextButton4.TextSize = 14
Instance.new('UICorner', _TextButton4).CornerRadius = UDim.new(0, 8)

local _ImageLabel4 = Instance.new('ImageLabel', _TextButton4)

_ImageLabel4.Size = UDim2.new(0, 20, 0, 20)
_ImageLabel4.Position = UDim2.new(0.082802549, 5, 0.5, -10)
_ImageLabel4.BackgroundTransparency = 1
_ImageLabel4.Image = 'rbxassetid://98074949340874'
_ImageLabel4.ImageColor3 = Color3.fromRGB(178, 178, 178)

local _TextButton5 = Instance.new('TextButton', _Frame)

_TextButton5.Size = UDim2.new(0.45, -5, 0, 40)
_TextButton5.Position = UDim2.new(0.05, 0, 0, 180)
_TextButton5.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
_TextButton5.Text = 'Get key'
_TextButton5.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton5.Font = Enum.Font.GothamBold
_TextButton5.TextSize = 14
Instance.new('UICorner', _TextButton5).CornerRadius = UDim.new(0, 8)

local _ImageLabel5 = Instance.new('ImageLabel', _TextButton5)

_ImageLabel5.Size = UDim2.new(0, 20, 0, 20)
_ImageLabel5.Position = UDim2.new(0, 30, 0.5, -10)
_ImageLabel5.BackgroundTransparency = 1
_ImageLabel5.Image = 'rbxassetid://85434572689388'

local _TextButton6 = Instance.new('TextButton', _Frame)

_TextButton6.Size = UDim2.new(0.45, -5, 0, 40)
_TextButton6.Position = UDim2.new(0.5, 5, 0, 180)
_TextButton6.BackgroundColor3 = Color3.fromRGB(100, 70, 255)
_TextButton6.Text = 'Verify key'
_TextButton6.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton6.Font = Enum.Font.GothamBold
_TextButton6.TextSize = 14
Instance.new('UICorner', _TextButton6).CornerRadius = UDim.new(0, 8)

_TextButton4.MouseButton1Click:Connect(function()
    pcall(function()
        _TextBox.Text = getclipboard()
    end)
end)
_TextButton5.MouseButton1Click:Connect(function()
    if u27 then
        if u27 ~= 'linkvertise' then
            if u27 == 'lootlab' then
                setclipboard('https://ads.luarmor.net/v/cb/BgrkfMGmdUqt/RxtuEXFuLtHLBlfp')
                u9('Lootlab link copied to clipboard!')
            end
        else
            setclipboard('https://ads.luarmor.net/v/cb/UwZWrFMlaEpl/epvCeRJyhyLZTVCs')
            u9('Linkvertise link copied to clipboard!')
        end
    else
        u9('Please select one of the providers.', 'Error')
    end
end)
_TextButton6.MouseButton1Click:Connect(function()
    local _Text = _TextBox.Text

    if _Text == '' then
        u9('Please enter a key.', 'Error')
    else
        local v46 = u1.check_key(_Text)

        if v46.code ~= 'KEY_VALID' then
            if v46.code == 'KEY_HWID_LOCKED' or v46.code == 'KEY_INCORRECT' then
                u9('Your key is invalid or locked.', 'Error')
            else
                u9('Your key is invalid or expired.', 'Error')
            end
        else
            u9('Key is valid! Loading Frostware...', 'Success')

            getgenv().script_key = tostring(_Text)

            writefile(u2, _Text)
            loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/c6d16fc267bd945f638b6167cb1653f7.lua'))()
            _ScreenGui:Destroy()
        end
    end
end)
