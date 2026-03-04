
local _LocalPlayer = game.Players.LocalPlayer
local v2 = _LocalPlayer
local v3 = _LocalPlayer.WaitForChild(v2, 'PlayerGui')
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = v3

local function v8(p5)
    local _UIStroke = Instance.new('UIStroke')

    _UIStroke.Thickness = 0.5
    _UIStroke.Color = Color3.fromRGB(255, 255, 255)
    _UIStroke.Parent = p5

    local _UICorner = Instance.new('UICorner')

    _UICorner.CornerRadius = UDim.new(0, 6)
    _UICorner.Parent = p5
end

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 500, 0, 350)
_Frame.Position = UDim2.new(0.5, -250, 0.3, 0)
_Frame.BackgroundColor3 = Color3.fromRGB(30, 40, 45)
_Frame.BorderSizePixel = 0
_Frame.Active = true
_Frame.Draggable = true
_Frame.Parent = _ScreenGui

v8(_Frame)

local _ImageButton = Instance.new('ImageButton')

_ImageButton.Size = UDim2.new(0, 30, 0, 30)
_ImageButton.Position = UDim2.new(1, -35, 0, 5)
_ImageButton.Image = 'rbxassetid://10002373496'
_ImageButton.BackgroundTransparency = 1
_ImageButton.Parent = _Frame

v8(_ImageButton)
_ImageButton.MouseButton1Click:Connect(function()
    _ScreenGui:Destroy()
end)

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0, 30)
_TextLabel.Text = 'Brookhaven Audio Player'
_TextLabel.TextSize = 18
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Parent = _Frame

v8(_TextLabel)

local _Frame2 = Instance.new('Frame')

_Frame2.Size = UDim2.new(0, 170, 1, -50)
_Frame2.Position = UDim2.new(1, -180, 0, 40)
_Frame2.BackgroundColor3 = Color3.fromRGB(40, 50, 55)
_Frame2.Parent = _Frame

v8(_Frame2)

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(1, -40, 0, 24)
_TextLabel2.Position = UDim2.new(0, 40, 0, 5)
_TextLabel2.Text = 'Audios'
_TextLabel2.TextSize = 18
_TextLabel2.Font = Enum.Font.GothamBold
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel2.Parent = _Frame2

v8(_TextLabel2)

local _ScrollingFrame = Instance.new('ScrollingFrame')

_ScrollingFrame.Size = UDim2.new(1, 0, 1, -40)
_ScrollingFrame.Position = UDim2.new(0, 0, 0, 30)
_ScrollingFrame.BackgroundColor3 = Color3.fromRGB(35, 45, 50)
_ScrollingFrame.ScrollBarThickness = 5
_ScrollingFrame.Parent = _Frame2

v8(_ScrollingFrame)

local _UIListLayout = Instance.new('UIListLayout')

_UIListLayout.Parent = _ScrollingFrame
_UIListLayout.Padding = UDim.new(0, 5)

local _TextBox = Instance.new('TextBox')

_TextBox.Size = UDim2.new(0, 200, 0, 40)
_TextBox.Position = UDim2.new(0.5, -180, 0.4, 0)
_TextBox.PlaceholderText = 'PUT ID HERE'
_TextBox.Text = ''
_TextBox.TextSize = 18
_TextBox.Font = Enum.Font.Gotham
_TextBox.BackgroundColor3 = Color3.fromRGB(50, 60, 70)
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.Parent = _Frame

v8(_TextBox)

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 100, 0, 40)
_TextButton.Position = UDim2.new(0.5, -130, 0.55, 0)
_TextButton.Text = 'PLAY'
_TextButton.TextSize = 18
_TextButton.Font = Enum.Font.GothamBold
_TextButton.BackgroundColor3 = Color3.fromRGB(80, 90, 100)
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.Parent = _Frame

v8(_TextButton)

local function u21(p18)
    if tonumber(p18) then
        wait(0.4)

        local _Sound = Instance.new('Sound')

        _Sound.SoundId = 'rbxassetid://' .. p18
        _Sound.Volume = 1
        _Sound.Looped = false
        _Sound.Parent = _LocalPlayer:WaitForChild('PlayerGui')

        _Sound:Play()
        wait(3)
        _Sound:Stop()
        _Sound:Destroy()

        local v20 = {workspace, p18, 1}

        game:GetService('ReplicatedStorage').RE:FindFirstChild('1Gu1nSound1s'):FireServer(unpack(v20))
    end
end

_TextButton.MouseButton1Click:Connect(function()
    local _Text = _TextBox.Text

    if _Text and _Text ~= '' then
        u21(_Text)
    end
end)

local v23, v24, v25 = ipairs({
    {
        6073491164,
        'Android Notification Sound',
    },
    {
        7236490488,
        'Loud Jumpscare',
    },
    {
        4809574295,
        'Fart Meme',
    },
    {
        91818552033653,
        'Allah',
    },
    {
        121765595888412,
        "Don't Blacklist Pls",
    },
    {
        4203251375,
        'iPhone Alarm (Loud)',
    },
    {
        18865849300,
        'Extremely Loud Buzzer',
    },
    {
        3158269057,
        'Scary Scream',
    },
    {
        7649721525,
        'Scary Devilish Laugh',
    },
    {
        224677815,
        'Loopable Alarm (Portal 2)',
    },
    {
        1575240108,
        'Meltdown Alarm',
    },
    {
        418308086,
        'Alarm Beep (Portal 2)',
    },
    {
        675587093,
        'DEFCON Nuclear Alarm',
    },
    {
        243552660,
        'ICBM Alarm',
    },
    {
        549313210,
        'Portal Alarm',
    },
    {
        5710016194,
        'Scary Tic Tac Toe Jumpscare',
    },
    {
        7854285068,
        'Scary Laugh',
    },
})
local u26 = u21

while true do
    local u27

    v25, u27 = v23(v24, v25)

    if v25 == nil then
        break
    end

    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Size = UDim2.new(1, -10, 0, 30)
    _TextButton2.Text = u27[2]
    _TextButton2.TextSize = 14
    _TextButton2.Font = Enum.Font.Gotham
    _TextButton2.BackgroundColor3 = Color3.fromRGB(50, 60, 70)
    _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton2.Parent = _ScrollingFrame

    v8(_TextButton2)
    _TextButton2.MouseButton1Click:Connect(function()
        u26(u27[1])
    end)
end

local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Text = 'made by xploitware'
_TextLabel3.Size = UDim2.new(1, 0, 0, 20)
_TextLabel3.Position = UDim2.new(0, 0, 0.94, 0)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.TextColor3 = Color3.fromRGB(200, 200, 200)
_TextLabel3.Font = Enum.Font.Gotham
_TextLabel3.TextSize = 14
_TextLabel3.Parent = _Frame

v8(_TextLabel3)
