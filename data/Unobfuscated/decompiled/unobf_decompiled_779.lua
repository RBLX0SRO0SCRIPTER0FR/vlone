
loadstring(game:HttpGet('https://raw.githubusercontent.com/Pixeluted/adoniscries/main/Source.lua', true))()

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = game:GetService('CoreGui')

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 0, 0, 0)
_Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
_Frame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
_Frame.BorderSizePixel = 0
_Frame.Parent = _ScreenGui

local v3 = _Frame

_Frame.TweenSizeAndPosition(v3, UDim2.new(0, 320, 0, 220), UDim2.new(0.5, -160, 0.5, -110), 'Out', 'Quad', 0.6, true)
wait(0.6)

local u4 = nil
local u5 = nil
local u6 = nil
local u7 = nil

_Frame.Active = true
_Frame.Draggable = true

_Frame.InputBegan:Connect(function(p8)
    if p8.UserInputType == Enum.UserInputType.MouseButton1 then
        u4 = true
        u7 = p8.Position
        u6 = _Frame.Position

        p8.Changed:Connect(function()
            if p8.UserInputState == Enum.UserInputState.End then
                u4 = false
            end
        end)
    end
end)
_Frame.InputChanged:Connect(function(p9)
    if p9.UserInputType == Enum.UserInputType.MouseMovement then
        u5 = p9
    end
end)
game:GetService('UserInputService').InputChanged:Connect(function(p10)
    if p10 == u5 and u4 then
        local v11 = p10.Position - u7

        _Frame.Position = UDim2.new(u6.X.Scale, u6.X.Offset + v11.X, u6.Y.Scale, u6.Y.Offset + v11.Y)
    end
end)

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0.2, 0)
_TextLabel.Position = UDim2.new(0, 0, 0, 0)
_TextLabel.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
_TextLabel.Text = 'Vascal V1 Select'
_TextLabel.TextColor3 = Color3.fromRGB(0, 255, 255)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 22
_TextLabel.Parent = _Frame

local function v18(p13, p14, p15, p16)
    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(0.8, 0, 0.25, 0)
    _TextButton.Position = p15
    _TextButton.BackgroundColor3 = p16
    _TextButton.Text = p13
    _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton.Font = Enum.Font.GothamBold
    _TextButton.TextSize = 18
    _TextButton.Parent = _Frame

    _TextButton.MouseEnter:Connect(function()
        _TextButton:TweenSize(UDim2.new(0.85, 0, 0.3, 0), 'Out', 'Quad', 0.2, true)
    end)
    _TextButton.MouseLeave:Connect(function()
        _TextButton:TweenSize(UDim2.new(0.8, 0, 0.25, 0), 'Out', 'Quad', 0.2, true)
    end)
    _TextButton.MouseButton1Click:Connect(function()
        _TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)

        wait(0.1)
        task.spawn(function()
            loadstring(game:HttpGet(p14))()
        end)
        _Frame:TweenSizeAndPosition(UDim2.new(0, 0, 0, 0), UDim2.new(0.5, 0, 0.5, 0), 'Out', 'Quad', 0.5, true)
        wait(0.5)
        _ScreenGui:Destroy()
    end)
end

v18('Vascal.gg (Da Strike)', 'https://raw.githubusercontent.com/Gwaporoblox/Vascal-Skibidi/refs/heads/main/Just-vascal-V1', UDim2.new(0.1, 0, 0.3, 0), Color3.fromRGB(50, 205, 50))
v18('Vascal.gg (Other games)', 'https://raw.githubusercontent.com/Gwaporoblox/Vascal-Skibidi/refs/heads/main/Protected_2868378154612406.txt', UDim2.new(0.1, 0, 0.6, 0), Color3.fromRGB(255, 0, 0))
setclipboard('https://discord.gg/zP2gmUkY')
