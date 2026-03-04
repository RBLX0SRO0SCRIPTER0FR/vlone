
local u1 = 'nigga did you really think that would work?'
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'Wave key generator'

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 200, 0, 100)
_Frame.Position = UDim2.new(0.5, -100, 0.5, -50)
_Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_Frame.BorderSizePixel = 0
_Frame.Parent = _ScreenGui

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0.5, 0)
_TextLabel.Position = UDim2.new(0, 0, 0, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Font = Enum.Font.SourceSans
_TextLabel.Text = 'Wave key generator'
_TextLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.TextSize = 20
_TextLabel.Parent = _Frame

local _TextBox = Instance.new('TextBox')

_TextBox.Size = UDim2.new(1, -20, 0.3, 0)
_TextBox.Position = UDim2.new(0, 10, 0.5, -20)
_TextBox.PlaceholderText = 'Enter Player Name'
_TextBox.Font = Enum.Font.SourceSans
_TextBox.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextBox.TextSize = 14
_TextBox.Parent = _Frame

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(1, -20, 0.2, 0)
_TextButton.Position = UDim2.new(0, 10, 0.8, -10)
_TextButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
_TextButton.BorderSizePixel = 0
_TextButton.Font = Enum.Font.SourceSans
_TextButton.Text = 'Generate'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextSize = 16
_TextButton.Parent = _Frame

local function u9(p7)
    local v8 = game.Players:FindFirstChild(p7)

    if v8 then
        v8:Kick(u1)
    end
end

_TextButton.MouseButton1Click:Connect(function()
    u9(_TextBox.Text)
end)

_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
