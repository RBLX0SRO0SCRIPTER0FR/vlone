
local u1 = 'deffendersboxing'
local u2 = 'https://discord.gg/wcMGAYU2Fc'
local u3 = 'https://raw.githubusercontent.com/pid4k/scripts/refs/heads/main/untitledboxinggame.lua'
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _LocalPlayer = _Players.LocalPlayer
local _ScreenGui = Instance.new('ScreenGui', _LocalPlayer:WaitForChild('PlayerGui'))

_ScreenGui.Name = 'BAR1S & DEFFENDERS'
_ScreenGui.ResetOnSpawn = false

local _Frame = Instance.new('Frame', _ScreenGui)

_Frame.Size = UDim2.new(0, 400, 0, 150)
_Frame.Position = UDim2.new(0.5, -200, 0.5, -75)
_Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_Frame.BorderSizePixel = 0
_Frame.Active = true
_Frame.Draggable = true
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 10)

local _UIStroke = Instance.new('UIStroke', _Frame)

_UIStroke.Thickness = 3
_UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_UIStroke.LineJoinMode = Enum.LineJoinMode.Round

local u10 = 0

_RunService.RenderStepped:Connect(function(p11)
    u10 = (u10 + p11 * 0.15) % 1
    _UIStroke.Color = Color3.fromHSV(u10, 1, 1)
end)

local _TextLabel = Instance.new('TextLabel', _Frame)

_TextLabel.Size = UDim2.new(1, 0, 0, 25)
_TextLabel.Position = UDim2.new(0, 10, 0, 5)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 16
_TextLabel.TextXAlignment = Enum.TextXAlignment.Center

local u13 = 'BAR1S - '
local u14 = 'DEFFENDERS'

_TextLabel.Text = u13 .. u14

_RunService.RenderStepped:Connect(function(_)
    local v15 = tick() * 0.25 % 1
    local v16 = Color3.fromHSV(v15, 1, 1)
    local v17 = "<font color='rgb(255,255,255)'>" .. u13 .. "</font><font color='rgb(" .. math.floor(v16.R * 255) .. ',' .. math.floor(v16.G * 255) .. ',' .. math.floor(v16.B * 255) .. ")'>" .. u14 .. '</font>'

    _TextLabel.RichText = true
    _TextLabel.Text = v17
end)

local _TextBox = Instance.new('TextBox', _Frame)

_TextBox.PlaceholderText = 'Enter your key...'
_TextBox.Size = UDim2.new(1, -20, 0, 35)
_TextBox.Position = UDim2.new(0, 10, 0, 35)
_TextBox.BackgroundColor3 = Color3.fromRGB(240, 240, 240)
_TextBox.TextColor3 = Color3.fromRGB(20, 20, 20)
_TextBox.Text = ''
_TextBox.Font = Enum.Font.Gotham
_TextBox.TextSize = 16
_TextBox.BorderSizePixel = 0
Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 6)

local _TextButton = Instance.new('TextButton', _Frame)

_TextButton.Size = UDim2.new(0, 180, 0, 35)
_TextButton.Position = UDim2.new(0, 10, 0, 80)
_TextButton.Text = 'Verify Key'
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextSize = 15
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.BackgroundColor3 = Color3.fromRGB(120, 120, 120)
_TextButton.BorderSizePixel = 0
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 6)
_TextButton.Active = false

local _TextButton2 = Instance.new('TextButton', _Frame)

_TextButton2.Size = UDim2.new(0, 180, 0, 35)
_TextButton2.Position = UDim2.new(1, -190, 0, 80)
_TextButton2.Text = 'Discord (Copy Invite)'
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.TextSize = 15
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
_TextButton2.BorderSizePixel = 0
Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 6)

local _TextLabel2 = Instance.new('TextLabel', _Frame)

_TextLabel2.Text = 'Join our Discord to get the key.'
_TextLabel2.Size = UDim2.new(1, -20, 0, 20)
_TextLabel2.Position = UDim2.new(0, 10, 0, 120)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Font = Enum.Font.Gotham
_TextLabel2.TextSize = 13
_TextLabel2.TextColor3 = Color3.fromRGB(220, 220, 220)
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Left

local _TextLabel3 = Instance.new('TextLabel', _Frame)

_TextLabel3.Text = 'Status: waiting...'
_TextLabel3.Size = UDim2.new(1, -20, 0, 20)
_TextLabel3.Position = UDim2.new(0, 10, 1, -20)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Font = Enum.Font.Gotham
_TextLabel3.TextSize = 13
_TextLabel3.TextColor3 = Color3.fromRGB(190, 190, 190)
_TextLabel3.TextXAlignment = Enum.TextXAlignment.Left

local function u25(p23, p24)
    _TextLabel3.Text = 'Status: ' .. p23

    if p24 then
        _TextLabel3.TextColor3 = p24
    end
end
local function u26()
    if setclipboard then
        pcall(setclipboard, u2)
    elseif syn and syn.set_clipboard then
        pcall(syn.set_clipboard, u2)
    elseif toclipboard then
        pcall(toclipboard, u2)
    end
end

_TextButton2.MouseButton1Click:Connect(function()
    u26()
    u25('Invite copied! Join the Discord.', Color3.fromRGB(100, 255, 100))
end)

local v27 = _TextBox

_TextBox.GetPropertyChangedSignal(v27, 'Text'):Connect(function()
    local v28 = u1

    if _TextBox.Text:lower() ~= v28:lower() then
        _TextButton.Active = false
        _TextButton.BackgroundColor3 = Color3.fromRGB(120, 120, 120)
    else
        _TextButton.Active = true
        _TextButton.BackgroundColor3 = Color3.fromRGB(52, 170, 85)
    end
end)
_TextButton.MouseButton1Click:Connect(function()
    if _TextButton.Active then
        local v29 = u1

        if _TextBox.Text:lower() ~= v29:lower() then
            u25('Invalid key. Please join the Discord.', Color3.fromRGB(255, 120, 120))
        else
            u25('Key valid! Launching script...', Color3.fromRGB(100, 255, 100))
            task.wait(0.3)
            _ScreenGui:Destroy()
            loadstring(game:HttpGet(u3))()
        end
    end
end)
