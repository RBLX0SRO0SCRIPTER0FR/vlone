
repeat
    task.wait()
until game:IsLoaded()

local u1 = '83eb7e86147f96cd2695bffb8883e15f'
local v2 = 'https://sdkAPI-public.luarmor.net/library.lua'
local u3 = 'ajjan_key.txt'
local u4 = 'https://discord.gg/ajjans'
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _TweenService = game:GetService('TweenService')

game:GetService('HttpService')

local _PlayerGui = _Players.LocalPlayer:WaitForChild('PlayerGui')

if not (http_request or (request or syn.request)) then
    local _ = http
end

local u9 = loadstring(game:HttpGet(v2))()

u9.script_id = u1

local function u12(p10, p11)
    pcall(function()
        game.StarterGui:SetCore('SendNotification', {
            Title = p10 and '\u{2705} Ajjan Verified' or '\u{274c} Ajjan Error',
            Text = p11,
            Duration = 4,
        })
    end)
end

local _ScreenGui = Instance.new('ScreenGui', _PlayerGui)

_ScreenGui.Name = 'LockedKeySystem'
_ScreenGui.ResetOnSpawn = false

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 390, 0, 260)
_Frame.Position = UDim2.new(0.5, -195, 0.4, -130)
_Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_Frame.BorderSizePixel = 0
_Frame.Parent = _ScreenGui
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 12)

_TweenService:Create(_Frame, TweenInfo.new(0.5, Enum.EasingStyle.Elastic), {
    Size = UDim2.new(0, 390, 0, 260),
    Position = UDim2.new(0.5, -195, 0.4, -130),
}):Play()
_RunService.RenderStepped:Connect(function()
    _Frame.Position = UDim2.new(0.5, -195, 0.4, -130)
end)

local _TextLabel = Instance.new('TextLabel', _Frame)

_TextLabel.Size = UDim2.new(1, 0, 0, 35)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'Ajjan Key System'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextScaled = true
_TextLabel.Font = Enum.Font.GothamBold

local _TextLabel2 = Instance.new('TextLabel', _Frame)

_TextLabel2.Size = UDim2.new(1, 0, 0, 30)
_TextLabel2.Position = UDim2.new(0, 0, 0.48, 0)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Text = ''
_TextLabel2.TextColor3 = Color3.fromRGB(255, 0, 0)
_TextLabel2.TextScaled = true
_TextLabel2.Font = Enum.Font.GothamBold
_TextLabel2.Visible = false

local _TextBox = Instance.new('TextBox', _Frame)

_TextBox.Size = UDim2.new(0.85, 0, 0, 40)
_TextBox.Position = UDim2.new(0.075, 0, 0.2, 0)
_TextBox.PlaceholderText = 'Paste Key system here'
_TextBox.Text = ''
_TextBox.TextScaled = true
_TextBox.Font = Enum.Font.Gotham
_TextBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_TextBox.TextColor3 = Color3.new(1, 1, 1)
_TextBox.BorderSizePixel = 0
Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 8)

local _TextButton = Instance.new('TextButton', _Frame)

_TextButton.Size = UDim2.new(0.4, 0, 0, 40)
_TextButton.Position = UDim2.new(0.05, 0, 0.66, 0)
_TextButton.Text = 'Check Key'
_TextButton.TextScaled = true
_TextButton.Font = Enum.Font.GothamSemibold
_TextButton.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
_TextButton.TextColor3 = Color3.new(1, 1, 1)
_TextButton.BorderSizePixel = 0
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 8)

local _TextButton2 = Instance.new('TextButton', _Frame)

_TextButton2.Size = UDim2.new(0.4, 0, 0, 40)
_TextButton2.Position = UDim2.new(0.55, 0, 0.66, 0)
_TextButton2.Text = 'Join Discord'
_TextButton2.TextScaled = true
_TextButton2.Font = Enum.Font.GothamSemibold
_TextButton2.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
_TextButton2.TextColor3 = Color3.new(1, 1, 1)
_TextButton2.BorderSizePixel = 0
Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 8)

local _TextButton3 = Instance.new('TextButton', _Frame)

_TextButton3.Size = UDim2.new(0.9, 0, 0, 32)
_TextButton3.Position = UDim2.new(0.05, 0, 0.86, 0)
_TextButton3.Text = 'Join Discord'
_TextButton3.TextScaled = true
_TextButton3.Font = Enum.Font.GothamSemibold
_TextButton3.BackgroundColor3 = Color3.fromRGB(114, 137, 218)
_TextButton3.TextColor3 = Color3.new(1, 1, 1)
_TextButton3.BorderSizePixel = 0
Instance.new('UICorner', _TextButton3).CornerRadius = UDim.new(0, 8)

_TextButton2.MouseButton1Click:Connect(function()
    setclipboard(u4)

    _TextLabel2.Text = 'Join Discord server for key'
    _TextLabel2.TextColor3 = Color3.fromRGB(114, 255, 255)
    _TextLabel2.Visible = true

    wait(2)

    _TextLabel2.Visible = false
end)
_TextButton3.MouseButton1Click:Connect(function()
    setclipboard(u4)

    _TextLabel2.Text = 'Discord link copied!'
    _TextLabel2.TextColor3 = Color3.fromRGB(114, 255, 255)
    _TextLabel2.Visible = true

    wait(2)

    _TextLabel2.Visible = false
end)

local function u24(p21)
    local v22 = u9.check_key(p21)

    if v22 and v22.code == 'KEY_VALID' then
        writefile(u3, p21)

        _TextLabel2.Text = '\u{2705} Key Verified -- Loading...'
        _TextLabel2.TextColor3 = Color3.fromRGB(80, 255, 80)
        _TextLabel2.Visible = true

        u12(true, 'Key verified successfully!')
        wait(2)
        _TweenService:Create(_Frame, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {
            Size = UDim2.new(0, 0, 0, 0),
            Position = UDim2.new(0.5, 0, 0.4, 0),
        }):Play()
        wait(0.4)
        _ScreenGui:Destroy()

        script_key = p21

        loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/' .. u1 .. '.lua'))()
    else
        local v23 = ({
            KEY_HWID_LOCKED = 'Key locked to another device.',
            KEY_INCORRECT = 'Wrong key.',
            KEY_INVALID = 'Invalid key.',
            KEY_NOT_FOUND = 'Key not found.',
        })[v22.code] or 'Unknown error: ' .. tostring(v22.message)

        _TextLabel2.Text = v23
        _TextLabel2.TextColor3 = Color3.fromRGB(255, 80, 80)
        _TextLabel2.Visible = true

        u12(false, v23)
    end
end

_TextButton.MouseButton1Click:Connect(function()
    local _ss = _TextBox.Text:match('^%s*(.-)%s*$')

    if _ss and #_ss > 3 then
        u24(_ss)
    end
end)

if isfile(u3) then
    local _ss2 = readfile(u3):match('^%s*(.-)%s*$')

    if _ss2 and _ss2 ~= '' then
        u24(_ss2)
    end
end
