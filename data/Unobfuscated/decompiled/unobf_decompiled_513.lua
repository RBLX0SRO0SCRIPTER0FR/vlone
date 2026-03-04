
local function v4(p1, p2)
    local _UICorner = Instance.new('UICorner')

    _UICorner.CornerRadius = UDim.new(0, p2)
    _UICorner.Parent = p1
end

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = '19s Ws/Jp'
_ScreenGui.Parent = game.CoreGui

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 250, 0, 140)
_Frame.Position = UDim2.new(0.5, -125, 0.5, -70)
_Frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
_Frame.BackgroundTransparency = 0.2
_Frame.BorderSizePixel = 0
_Frame.Active = true
_Frame.Draggable = true
_Frame.Parent = _ScreenGui

v4(_Frame, 6)

local _Frame2 = Instance.new('Frame')

_Frame2.Size = UDim2.new(1, 0, 0, 25)
_Frame2.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
_Frame2.BorderSizePixel = 0
_Frame2.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(0, 20, 0, 20)
_TextLabel.Position = UDim2.new(0, 5, 0, 2)
_TextLabel.Text = 'O'
_TextLabel.TextColor3 = Color3.fromRGB(255, 140, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Font = Enum.Font.SourceSansBold
_TextLabel.TextSize = 20
_TextLabel.Parent = _Frame2

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(1, -30, 1, 0)
_TextLabel2.Position = UDim2.new(0, 30, 0, 0)
_TextLabel2.Text = '19s Ws/Jp'
_TextLabel2.TextColor3 = Color3.fromRGB(255, 140, 0)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Font = Enum.Font.SourceSansBold
_TextLabel2.TextSize = 14
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel2.Parent = _Frame2

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 20, 0, 20)
_TextButton.Position = UDim2.new(1, -25, 0, 2)
_TextButton.Text = 'X'
_TextButton.TextColor3 = Color3.fromRGB(255, 140, 0)
_TextButton.BackgroundTransparency = 1
_TextButton.Font = Enum.Font.SourceSansBold
_TextButton.TextSize = 16
_TextButton.Parent = _Frame2

local _Frame3 = Instance.new('Frame')

_Frame3.Size = UDim2.new(1, -20, 1, -35)
_Frame3.Position = UDim2.new(0, 10, 0, 30)
_Frame3.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
_Frame3.BackgroundTransparency = 1
_Frame3.BorderSizePixel = 0
_Frame3.Parent = _Frame

v4(_Frame3, 6)

local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Size = UDim2.new(0, 100, 0, 20)
_TextLabel3.Position = UDim2.new(0, 0, 0, 0)
_TextLabel3.Text = 'Walking Speed'
_TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Font = Enum.Font.SourceSansBold
_TextLabel3.TextSize = 14
_TextLabel3.Parent = _Frame3

local _TextBox = Instance.new('TextBox')

_TextBox.Size = UDim2.new(0, 80, 0, 25)
_TextBox.Position = UDim2.new(0, 0, 0, 25)
_TextBox.Text = '587'
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_TextBox.BorderSizePixel = 0
_TextBox.Font = Enum.Font.SourceSans
_TextBox.TextSize = 14
_TextBox.Parent = _Frame3

v4(_TextBox, 4)

local _TextLabel4 = Instance.new('TextLabel')

_TextLabel4.Size = UDim2.new(0, 100, 0, 20)
_TextLabel4.Position = UDim2.new(0, 130, 0, 0)
_TextLabel4.Text = 'Jump Power'
_TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.Font = Enum.Font.SourceSansBold
_TextLabel4.TextSize = 14
_TextLabel4.Parent = _Frame3

local _TextBox2 = Instance.new('TextBox')

_TextBox2.Size = UDim2.new(0, 80, 0, 25)
_TextBox2.Position = UDim2.new(0, 130, 0, 25)
_TextBox2.Text = '50'
_TextBox2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox2.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_TextBox2.BorderSizePixel = 0
_TextBox2.Font = Enum.Font.SourceSans
_TextBox2.TextSize = 14
_TextBox2.Parent = _Frame3

v4(_TextBox2, 4)

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0, 100, 0, 30)
_TextButton2.Position = UDim2.new(0.5, -150, 0.85, 0)
_TextButton2.Text = 'Toggle GUI'
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_TextButton2.BorderSizePixel = 0
_TextButton2.Font = Enum.Font.SourceSansBold
_TextButton2.TextSize = 14
_TextButton2.Parent = _ScreenGui
_TextButton2.Active = true
_TextButton2.Draggable = true

v4(_TextButton2, 4)

local _TextButton3 = Instance.new('TextButton')

_TextButton3.Size = UDim2.new(0, 100, 0, 30)
_TextButton3.Position = UDim2.new(0.5, 50, 0.85, 0)
_TextButton3.Text = 'WS: ON'
_TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton3.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_TextButton3.BorderSizePixel = 0
_TextButton3.Font = Enum.Font.SourceSansBold
_TextButton3.TextSize = 14
_TextButton3.Parent = _ScreenGui
_TextButton3.Active = true
_TextButton3.Draggable = true

v4(_TextButton3, 4)

local _TextButton4 = Instance.new('TextButton')

_TextButton4.Size = UDim2.new(0, 100, 0, 30)
_TextButton4.Position = UDim2.new(0.5, 160, 0.85, 0)
_TextButton4.Text = 'JP: ON'
_TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton4.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_TextButton4.BorderSizePixel = 0
_TextButton4.Font = Enum.Font.SourceSansBold
_TextButton4.TextSize = 14
_TextButton4.Parent = _ScreenGui
_TextButton4.Active = true
_TextButton4.Draggable = true

v4(_TextButton4, 4)

local _LocalPlayer = game:GetService('Players').LocalPlayer
local u20

if _LocalPlayer.Character then
    u20 = _LocalPlayer.Character:FindFirstChildOfClass('Humanoid') or nil
else
    u20 = nil
end

getgenv().WalkSpeedValue = tonumber(_TextBox.Text) or 587
getgenv().JumpPowerValue = tonumber(_TextBox2.Text) or 50

local u21 = true
local u22 = true

local function u23()
    if u20 then
        u20:GetPropertyChangedSignal('WalkSpeed'):Connect(function()
            if u21 then
                u20.WalkSpeed = getgenv().WalkSpeedValue
            end
        end)

        u20.WalkSpeed = u21 and getgenv().WalkSpeedValue or 16
    end
end
local function u24()
    if u20 then
        u20:GetPropertyChangedSignal('JumpPower'):Connect(function()
            if u22 then
                u20.JumpPower = getgenv().JumpPowerValue
            end
        end)

        u20.JumpPower = u22 and getgenv().JumpPowerValue or 50
    end
end

_LocalPlayer.CharacterAdded:Connect(function(p25)
    u20 = nil

    p25:WaitForChild('Humanoid')

    u20 = p25:FindFirstChildOfClass('Humanoid')

    u23()
    u24()
end)
_TextButton2.MouseButton1Click:Connect(function()
    _Frame.Visible = not _Frame.Visible
end)
_TextButton3.MouseButton1Click:Connect(function()
    u21 = not u21
    _TextButton3.Text = u21 and 'WS: ON' or 'WS: OFF'

    u23()
end)
_TextButton4.MouseButton1Click:Connect(function()
    u22 = not u22
    _TextButton4.Text = u22 and 'JP: ON' or 'JP: OFF'

    u24()
end)
_TextBox.FocusLost:Connect(function()
    getgenv().WalkSpeedValue = tonumber(_TextBox.Text) or 250

    u23()
end)
_TextBox2.FocusLost:Connect(function()
    getgenv().JumpPowerValue = tonumber(_TextBox2.Text) or 50

    u24()
end)
u23()
u24()
