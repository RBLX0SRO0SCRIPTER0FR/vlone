
local _Players = game:GetService('Players')
local _Stats = game:GetService('Stats')
local _LocalPlayer = _Players.LocalPlayer
local u4 = 0
local u5 = 0
local _ScreenGui = Instance.new('ScreenGui', _LocalPlayer:WaitForChild('PlayerGui'))

_ScreenGui.Name = 'PredictionProUI'
_ScreenGui.ResetOnSpawn = false

local _Frame = Instance.new('Frame', _ScreenGui)

_Frame.Position = UDim2.new(0.4, 0, 0.4, 0)
_Frame.Size = UDim2.new(0, 260, 0, 160)
_Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_Frame.BorderSizePixel = 0
_Frame.Active = true
_Frame.Draggable = true
_Frame.Name = 'MainFrame'
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 10)

local _UIStroke = Instance.new('UIStroke', _Frame)

_UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_UIStroke.Thickness = 2
_UIStroke.Color = Color3.fromRGB(80, 80, 255)

local _TextLabel = Instance.new('TextLabel', _Frame)

_TextLabel.Size = UDim2.new(1, 0, 0, 30)
_TextLabel.Position = UDim2.new(0, 0, 0, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'Pred Finder +'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 16

local _TextButton = Instance.new('TextButton', _Frame)

_TextButton.Size = UDim2.new(0, 110, 0, 30)
_TextButton.Position = UDim2.new(0, 10, 0, 40)
_TextButton.BackgroundColor3 = Color3.fromRGB(0, 170, 127)
_TextButton.Text = 'Generate'
_TextButton.TextColor3 = Color3.new(1, 1, 1)
_TextButton.Font = Enum.Font.GothamSemibold
_TextButton.TextSize = 14

local _TextButton2 = Instance.new('TextButton', _Frame)

_TextButton2.Size = UDim2.new(0, 110, 0, 30)
_TextButton2.Position = UDim2.new(0, 140, 0, 40)
_TextButton2.BackgroundColor3 = Color3.fromRGB(170, 0, 0)
_TextButton2.Text = 'Reset'
_TextButton2.TextColor3 = Color3.new(1, 1, 1)
_TextButton2.Font = Enum.Font.GothamSemibold
_TextButton2.TextSize = 14

local _TextButton3 = Instance.new('TextButton', _Frame)

_TextButton3.Size = UDim2.new(0, 240, 0, 30)
_TextButton3.Position = UDim2.new(0, 10, 0, 80)
_TextButton3.BackgroundColor3 = Color3.fromRGB(0, 0, 170)
_TextButton3.Text = 'Copy Prediction'
_TextButton3.TextColor3 = Color3.new(1, 1, 1)
_TextButton3.Font = Enum.Font.GothamSemibold
_TextButton3.TextSize = 14

local _TextLabel2 = Instance.new('TextLabel', _Frame)

_TextLabel2.Size = UDim2.new(1, -20, 0, 20)
_TextLabel2.Position = UDim2.new(0, 10, 0, 120)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Text = 'Ping: 0 ms'
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.Font = Enum.Font.Gotham
_TextLabel2.TextSize = 14
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Left

local _TextLabel3 = Instance.new('TextLabel', _Frame)

_TextLabel3.Size = UDim2.new(1, -20, 0, 20)
_TextLabel3.Position = UDim2.new(0, 10, 0, 140)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Text = 'Prediction: 0.000000'
_TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.Font = Enum.Font.Gotham
_TextLabel3.TextSize = 14
_TextLabel3.TextXAlignment = Enum.TextXAlignment.Left

local _TextLabel4 = Instance.new('TextLabel', _Frame)

_TextLabel4.Size = UDim2.new(0, 200, 0, 20)
_TextLabel4.Position = UDim2.new(1, -205, 1, -20)
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.Text = '#1 Hood Finder'
_TextLabel4.TextColor3 = Color3.fromRGB(80, 80, 255)
_TextLabel4.TextSize = 11
_TextLabel4.TextXAlignment = Enum.TextXAlignment.Right

local function u19()
    local _PerformanceStats = _Stats:FindFirstChild('PerformanceStats')
    local v17 = _PerformanceStats and _PerformanceStats:FindFirstChild('Ping')

    if not v17 then
        return 0
    end

    local v18 = v17:GetValue()

    return tonumber(string.format('%.0f', v18))
end
local function u22()
    local v20 = u19()
    local v21 = v20 / 1000 + 0.045

    return v20, tonumber(string.format('%.15f', v21))
end

_TextButton.MouseButton1Click:Connect(function()
    local v23, v24 = u22()

    u4 = v24
    u5 = v23
    _TextLabel2.Text = 'Ping: ' .. tostring(u5) .. ' ms'
    _TextLabel3.Text = 'Prediction: ' .. tostring(u4)
end)
_TextButton2.MouseButton1Click:Connect(function()
    u5 = 0
    u4 = 0
    _TextLabel2.Text = 'Ping: 0 ms'
    _TextLabel3.Text = 'Prediction: 0.000000'
end)
_TextButton3.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(tostring(u4))
    end
end)
