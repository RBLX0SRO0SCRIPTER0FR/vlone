
local _TweenService = game:GetService('TweenService')
local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _ImageLabel = Instance.new('ImageLabel')
local _TextLabel = Instance.new('TextLabel')
local _TextLabel2 = Instance.new('TextLabel')
local _TextLabel3 = Instance.new('TextLabel')
local _TextLabel4 = Instance.new('TextLabel')
local _TextButton = Instance.new('TextButton')
local _UICorner = Instance.new('UICorner')
local _TextButton2 = Instance.new('TextButton')
local _UICorner2 = Instance.new('UICorner')
local _UICorner3 = Instance.new('UICorner')
local _UICorner4 = Instance.new('UICorner')
local _TextButton3 = Instance.new('TextButton')

_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame.BorderSizePixel = 0
_Frame.Position = UDim2.new(0.35, 0, 0.3, 0)
_Frame.Size = UDim2.new(0.3, 0, 0.4, 0)
_ImageLabel.Name = 'BackgroundDecal'
_ImageLabel.Size = UDim2.new(1, 0, 1, 0)
_ImageLabel.Position = UDim2.new(0, 0, 0, 0)
_ImageLabel.Image = 'rbxassetid://80997535982961'
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Parent = _Frame

local _UICorner5 = Instance.new('UICorner')

_UICorner5.CornerRadius = UDim.new(0, 10)
_UICorner5.Parent = _ImageLabel
_TextLabel.Parent = _Frame
_TextLabel.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.BorderSizePixel = 0
_TextLabel.Position = UDim2.new(0.0872274116, 0, 0, 0)
_TextLabel.Size = UDim2.new(0.850467265, 0, 0.142045453, 0)
_TextLabel.Font = Enum.Font.RobotoMono
_TextLabel.Text = 'Hello Player'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextScaled = true
_TextLabel.TextSize = 1
_TextLabel.TextWrapped = true
_TextLabel.BackgroundTransparency = 1
_TextLabel2.Parent = _Frame
_TextLabel2.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel2.BorderSizePixel = 0
_TextLabel2.Position = UDim2.new(0, 0, 0.142045453, 0)
_TextLabel2.Size = UDim2.new(1, 0, 0.142045453, 0)
_TextLabel2.Font = Enum.Font.RobotoMono
_TextLabel2.Text = 'Want to join the Skibidi Sigma Community?'
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.TextScaled = true
_TextLabel2.TextSize = 10
_TextLabel2.TextWrapped = true
_TextLabel2.BackgroundTransparency = 0.2
_TextLabel3.Parent = _Frame
_TextLabel3.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_TextLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel3.BorderSizePixel = 0
_TextLabel3.Position = UDim2.new(0, 0, 0.284090906, 0)
_TextLabel3.Size = UDim2.new(1, 0, 0.142045453, 0)
_TextLabel3.Font = Enum.Font.RobotoMono
_TextLabel3.Text = 'If You Do You can Support the script by making this script go more popular'
_TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.TextScaled = true
_TextLabel3.TextSize = 10
_TextLabel3.TextWrapped = true
_TextLabel3.BackgroundTransparency = 0.2
_TextLabel4.Parent = _Frame
_TextLabel4.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel4.BorderSizePixel = 0
_TextLabel4.Position = UDim2.new(0, 0, 0.6, 0)
_TextLabel4.Size = UDim2.new(1, 0, 0.15, 0)
_TextLabel4.Font = Enum.Font.Roboto
_TextLabel4.Text = 'This Invite Menu UI Was By @aliwastaken54565 Owner Of Pocket Hub'
_TextLabel4.TextColor3 = Color3.fromRGB(255, 0, 255)
_TextLabel4.TextScaled = true
_TextLabel4.TextSize = 1
_TextLabel4.TextWrapped = true
_TextLabel4.BackgroundTransparency = 0.1
_TextButton3.Name = 'CloseButton'
_TextButton3.Size = UDim2.new(0.1, 0, 0.12, 0)
_TextButton3.Position = UDim2.new(0.9, 0, 0, 0)
_TextButton3.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
_TextButton3.BorderSizePixel = 0
_TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton3.Text = 'X'
_TextButton3.Font = Enum.Font.Cartoon
_TextButton3.TextSize = 24
_TextButton3.TextWrapped = true
_TextButton3.Parent = _Frame
_UICorner4.CornerRadius = UDim.new(0, 10)
_UICorner4.Parent = _TextButton3

local function u18()
    local v17 = _TweenService:Create(_Frame, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1,
    })

    v17:Play()
    v17.Completed:Connect(function()
        _ScreenGui:Destroy()
    end)
end
local function v19()
    Instance.new('LocalScript', _TextButton3).Parent.MouseButton1Click:Connect(function()
        u18()
    end)
end

coroutine.wrap(v19)()

_TextButton.Name = 'Join'
_TextButton.Parent = _Frame
_TextButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
_TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.BorderSizePixel = 0
_TextButton.Position = UDim2.new(0, 0, 0.86, 0)
_TextButton.Size = UDim2.new(0.48, 0, 0.11, 0)
_TextButton.Font = Enum.Font.RobotoCondensed
_TextButton.Text = 'Copy server Link'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextScaled = true
_TextButton.TextSize = 14
_TextButton.TextWrapped = true
_UICorner.Parent = _TextButton
_TextButton2.Name = 'No'
_TextButton2.Parent = _Frame
_TextButton2.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
_TextButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.BorderSizePixel = 0
_TextButton2.Position = UDim2.new(0.52, 0, 0.86, 0)
_TextButton2.Size = UDim2.new(0.48, 0, 0.11, 0)
_TextButton2.Font = Enum.Font.RobotoCondensed
_TextButton2.Text = 'Continue Using script'
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.TextScaled = true
_TextButton2.TextSize = 14
_TextButton2.TextWrapped = true
_UICorner2.Parent = _TextButton2
_UICorner3.Parent = _Frame

local function v22()
    local _LocalScript = Instance.new('LocalScript', _TextLabel)
    local _LocalPlayer = game.Players.LocalPlayer

    _LocalScript.Parent.Text = 'Hello ' .. _LocalPlayer.DisplayName
end

coroutine.wrap(v22)()

local function v23()
    Instance.new('LocalScript', _TextButton).Parent.MouseButton1Click:Connect(function()
        setclipboard('https://discord.gg/EhDUagAhCE')
    end)
end

coroutine.wrap(v23)()

local function v24()
    Instance.new('LocalScript', _TextButton).Parent.MouseButton1Click:Connect(function()
        loadstring(game:HttpGet('https://pastebin.com/raw/miPv17ni'))()
    end)
end

coroutine.wrap(v24)()

local function v25()
    Instance.new('LocalScript', _TextButton).Parent.MouseButton1Click:Connect(function()
        wait(0.5)
        u18()
    end)
end

coroutine.wrap(v25)()

local function v26()
    Instance.new('LocalScript', _TextButton2).Parent.MouseButton1Click:Connect(function()
        loadstring(game:HttpGet('https://pastebin.com/raw/miPv17ni'))()
    end)
end

coroutine.wrap(v26)()

local function v27()
    Instance.new('LocalScript', _TextButton2).Parent.MouseButton1Click:Connect(function()
        wait(0.5)
        u18()
    end)
end

coroutine.wrap(v27)()

local function v29()
    local _LocalScript2 = Instance.new('LocalScript', _Frame)

    _LocalScript2.Parent.Active = true
    _LocalScript2.Parent.Draggable = true
end

coroutine.wrap(v29)()
