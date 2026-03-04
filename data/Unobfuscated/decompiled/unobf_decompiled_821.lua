
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = game.CoreGui

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 400, 0, 100)
_Frame.Position = UDim2.new(0.5, -200, 0.1, 0)
_Frame.BackgroundColor3 = Color3.fromRGB(60, 42, 33)
_Frame.BorderSizePixel = 4
_Frame.BorderColor3 = Color3.fromRGB(40, 30, 20)
_Frame.Parent = _ScreenGui

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Size = UDim2.new(1, 0, 1, 0)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Image = 'rbxassetid://152531026'
_ImageLabel.ScaleType = Enum.ScaleType.Tile
_ImageLabel.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0.4, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.TextColor3 = Color3.fromRGB(85, 255, 85)
_TextLabel.TextScaled = true
_TextLabel.Font = Enum.Font.Arcade
_TextLabel.Text = 'VASCALV3 LOCK'
_TextLabel.Parent = _Frame

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(1, -20, 0.6, 0)
_TextLabel2.Position = UDim2.new(0, 10, 0.4, 0)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.TextScaled = true
_TextLabel2.Font = Enum.Font.Arcade
_TextLabel2.Text = 'THIS SCRIPT WAS MADE BY VASCAL JOIN DC FOR UPDATES!'
_TextLabel2.Parent = _Frame
_Frame.BackgroundTransparency = 1
_TextLabel.TextTransparency = 1
_TextLabel2.TextTransparency = 1

for _ = 1, 5 do
    _Frame.BackgroundTransparency = _Frame.BackgroundTransparency - 0.2
    _TextLabel.TextTransparency = _TextLabel.TextTransparency - 0.2
    _TextLabel2.TextTransparency = _TextLabel2.TextTransparency - 0.2

    task.wait(0.1)
end

local _Sound = Instance.new('Sound')

_Sound.Parent = game.SoundService
_Sound.SoundId = 'rbxassetid://6665004011'
_Sound.Volume = 5
_Sound.Looped = false

_Sound:Play()
task.wait(8)

for _ = 1, 5 do
    _Frame.BackgroundTransparency = _Frame.BackgroundTransparency + 0.2
    _TextLabel.TextTransparency = _TextLabel.TextTransparency + 0.2
    _TextLabel2.TextTransparency = _TextLabel2.TextTransparency + 0.2

    task.wait(0.1)
end

_Sound:Stop()
_Sound:Destroy()
_ScreenGui:Destroy()

local _ScreenGui2 = Instance.new('ScreenGui')

_ScreenGui2.Parent = game:GetService('CoreGui')

local _Frame2 = Instance.new('Frame')

_Frame2.Size = UDim2.new(0, 0, 0, 0)
_Frame2.Position = UDim2.new(0.5, 0, 0.5, 0)
_Frame2.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
_Frame2.BorderSizePixel = 0
_Frame2.Parent = _ScreenGui2

local v9 = _Frame2

_Frame2.TweenSizeAndPosition(v9, UDim2.new(0, 320, 0, 220), UDim2.new(0.5, -160, 0.5, -110), 'Out', 'Quad', 0.6, true)
wait(0.6)

local u10 = nil
local u11 = nil
local u12 = nil
local u13 = nil

_Frame2.Active = true
_Frame2.Draggable = true

_Frame2.InputBegan:Connect(function(p14)
    if p14.UserInputType == Enum.UserInputType.MouseButton1 then
        u10 = true
        u13 = p14.Position
        u12 = _Frame2.Position

        p14.Changed:Connect(function()
            if p14.UserInputState == Enum.UserInputState.End then
                u10 = false
            end
        end)
    end
end)
_Frame2.InputChanged:Connect(function(p15)
    if p15.UserInputType == Enum.UserInputType.MouseMovement then
        u11 = p15
    end
end)
game:GetService('UserInputService').InputChanged:Connect(function(p16)
    if p16 == u11 and u10 then
        local v17 = p16.Position - u13

        _Frame2.Position = UDim2.new(u12.X.Scale, u12.X.Offset + v17.X, u12.Y.Scale, u12.Y.Offset + v17.Y)
    end
end)

local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Size = UDim2.new(1, 0, 0.2, 0)
_TextLabel3.Position = UDim2.new(0, 0, 0, 0)
_TextLabel3.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
_TextLabel3.Text = 'Vascal V3 Select'
_TextLabel3.TextColor3 = Color3.fromRGB(0, 255, 255)
_TextLabel3.Font = Enum.Font.GothamBold
_TextLabel3.TextSize = 22
_TextLabel3.Parent = _Frame2

local function v24(p19, p20, p21, p22)
    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(0.8, 0, 0.25, 0)
    _TextButton.Position = p21
    _TextButton.BackgroundColor3 = p22
    _TextButton.Text = p19
    _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton.Font = Enum.Font.GothamBold
    _TextButton.TextSize = 18
    _TextButton.Parent = _Frame2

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
            loadstring(game:HttpGet(p20))()
        end)
        _Frame2:TweenSizeAndPosition(UDim2.new(0, 0, 0, 0), UDim2.new(0.5, 0, 0.5, 0), 'Out', 'Quad', 0.5, true)
        wait(0.5)
        _ScreenGui2:Destroy()
    end)
end

v24('Vascal V3 (No GUI)', 'https://pastebin.com/raw/tHjAiSpa', UDim2.new(0.1, 0, 0.3, 0), Color3.fromRGB(0, 180, 255))
v24('Vascal V3 (With GUI)', 'https://pastebin.com/raw/Chb4hk2p', UDim2.new(0.1, 0, 0.6, 0), Color3.fromRGB(255, 85, 85))
setclipboard('https://discord.gg/zP2gmUkY')
