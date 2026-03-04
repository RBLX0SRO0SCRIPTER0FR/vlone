
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'KTM HUB'
_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 300, 0, 200)
_Frame.Position = UDim2.new(0.5, -150, 0.5, -100)
_Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_Frame.BackgroundTransparency = 0.5
_Frame.BorderSizePixel = 0
_Frame.Parent = _ScreenGui

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 12)
_UICorner.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0, 40)
_TextLabel.Position = UDim2.new(0, 0, 0, 0)
_TextLabel.Text = 'KTM HUB'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextSize = 20
_TextLabel.BackgroundTransparency = 1
_TextLabel.Parent = _Frame

local function u7()
    local _UIStroke = Instance.new('UIStroke')

    _UIStroke.Parent = _Frame
    _UIStroke.Thickness = 5
    _UIStroke.Transparency = 0.5

    while true do
        for v6 = 0, 1, 0.01 do
            _UIStroke.Color = Color3.fromHSV(v6, 1, 1)

            wait(0.05)
        end
    end
end

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 30, 0, 30)
_TextButton.Position = UDim2.new(1, -40, 0, 10)
_TextButton.Text = 'X'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)

_TextButton.MouseButton1Click:Connect(function()
    _ScreenGui:Destroy()
end)

_TextButton.Parent = _Frame

local function u10(p9)
    p9.BackgroundColor3 = Color3.fromRGB(0, 0, 255)

    _ScreenGui:Destroy()
end

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0, 130, 0, 40)
_TextButton2.Position = UDim2.new(0, 10, 0, 50)
_TextButton2.Text = 'DR RAY VERSION'
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.BackgroundColor3 = Color3.fromRGB(255, 0, 0)

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 12)
_UICorner2.Parent = _TextButton2

_TextButton2.MouseButton1Click:Connect(function()
    u10(_TextButton2)
    loadstring(game:HttpGet('https://raw.githubusercontent.com/zapstreams123/.KTMHUB/refs/heads/main/DrRayVersion'))()
end)

_TextButton2.Parent = _Frame

local _TextButton3 = Instance.new('TextButton')

_TextButton3.Size = UDim2.new(0, 130, 0, 40)
_TextButton3.Position = UDim2.new(0, 160, 0, 50)
_TextButton3.Text = 'ELERIUM VERSION'
_TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton3.BackgroundColor3 = Color3.fromRGB(0, 0, 255)

local _UICorner3 = Instance.new('UICorner')

_UICorner3.CornerRadius = UDim.new(0, 12)
_UICorner3.Parent = _TextButton3

_TextButton3.MouseButton1Click:Connect(function()
    u10(_TextButton3)
    loadstring(game:HttpGet('https://raw.githubusercontent.com/zapstreams123/KTMHUBB/refs/heads/main/EleriumVersion'))()
end)

_TextButton3.Parent = _Frame

local _TextButton4 = Instance.new('TextButton')

_TextButton4.Size = UDim2.new(0, 270, 0, 40)
_TextButton4.Position = UDim2.new(0, 15, 0, 100)
_TextButton4.Text = 'FLUENT VERSION'
_TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton4.BackgroundColor3 = Color3.fromRGB(0, 255, 255)

local _UICorner4 = Instance.new('UICorner')

_UICorner4.CornerRadius = UDim.new(0, 12)
_UICorner4.Parent = _TextButton4

_TextButton4.MouseButton1Click:Connect(function()
    u10(_TextButton4)
    loadstring(game:HttpGet('https://raw.githubusercontent.com/zapstreams123/KTMHUB-/refs/heads/main/FluentVersion'))()
end)

_TextButton4.Parent = _Frame

spawn(function()
    u7()
end)
