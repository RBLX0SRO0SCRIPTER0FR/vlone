
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'QbaoScript'
_ScreenGui.Parent = game.CoreGui

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 320, 0, 160)
_Frame.Position = UDim2.new(0.5, -160, 0.5, -80)
_Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_Frame.BorderSizePixel = 0
_Frame.Active = true
_Frame.Draggable = true
_Frame.Parent = _ScreenGui
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 10)

local _UIStroke = Instance.new('UIStroke', _Frame)

_UIStroke.Thickness = 2.5
_UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

local u4 = {
    Color3.fromRGB(255, 0, 0),
    Color3.fromRGB(255, 127, 0),
    Color3.fromRGB(255, 255, 0),
    Color3.fromRGB(0, 255, 0),
    Color3.fromRGB(0, 0, 255),
    Color3.fromRGB(75, 0, 130),
    Color3.fromRGB(148, 0, 211),
}

task.spawn(function()
    while true do
        local v5, v6, v7 = ipairs(u4)

        while true do
            local v8

            v7, v8 = v5(v6, v7)

            if v7 == nil then
                break
            end

            _UIStroke.Color = v8

            wait(0.2)
        end
    end
end)

local _ImageLabel = Instance.new('ImageLabel', _Frame)

_ImageLabel.Image = 'rbxassetid://7072706620'
_ImageLabel.Size = UDim2.new(0, 40, 0, 40)
_ImageLabel.Position = UDim2.new(0.5, -20, -0.3, 0)
_ImageLabel.BackgroundTransparency = 1

local _TextLabel = Instance.new('TextLabel', _Frame)

_TextLabel.Size = UDim2.new(1, 0, 0, 25)
_TextLabel.Position = UDim2.new(0, 0, 0, -28)
_TextLabel.Text = 'Qbao Script'
_TextLabel.TextColor3 = Color3.fromRGB(150, 255, 100)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 20
_TextLabel.BackgroundTransparency = 1

local _TextButton = Instance.new('TextButton', _Frame)

_TextButton.Size = UDim2.new(0, 200, 0, 40)
_TextButton.Position = UDim2.new(0.5, -100, 0.5, -20)
_TextButton.Text = 'x8 Lucky Random Fruit'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.BackgroundColor3 = Color3.fromRGB(140, 0, 255)
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextSize = 18
_TextButton.AutoButtonColor = true
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 8)

local _TextLabel2 = Instance.new('TextLabel', _Frame)

_TextLabel2.Size = UDim2.new(1, 0, 0, 30)
_TextLabel2.Position = UDim2.new(0, 0, 1, 0)
_TextLabel2.Text = ''
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.TextColor3 = Color3.fromRGB(0, 255, 100)
_TextLabel2.Font = Enum.Font.GothamBold
_TextLabel2.TextSize = 16

_TextButton.MouseButton1Click:Connect(function()
    _TextLabel2.Text = '\u{2705} \u{110}\u{e3} k\u{ed}ch ho\u{1ea1}t x8 Lucky \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}'
    _TextLabel2.Position = UDim2.new(0, 0, 0.88, 0)

    for _ = 1, 2 do
        _TextButton:TweenSize(UDim2.new(0, 210, 0, 45), 'Out', 'Quad', 0.1, true)
        wait(0.1)
        _TextButton:TweenSize(UDim2.new(0, 200, 0, 40), 'Out', 'Quad', 0.1, true)
        wait(0.1)
    end

    task.spawn(function()
        wait(2)

        for v13 = 0, 1, 0.1 do
            _TextLabel2.TextTransparency = v13

            wait(0.05)
        end

        _TextLabel2.Text = ''
        _TextLabel2.TextTransparency = 0
        _TextLabel2.Position = UDim2.new(0, 0, 1, 0)
    end)
end)
