
local u1 = {
    MainColor = Color3.fromRGB(35, 35, 35),
    SecondaryColor = Color3.fromRGB(25, 25, 25),
    TextColor = Color3.fromRGB(255, 255, 255),
    AccentColor = Color3.fromRGB(0, 170, 255),
    Keybind = Enum.KeyCode.RightControl,
}
local v2 = {
    title = 'LUAiHub',
    close = 'X',
    execute = 'Execute',
    scripts = {
        {
            name = 'LUAi',
            desc = 'Best farming items',
        },
        {
            name = 'JUMP BOOST',
            desc = 'Make you jump higher',
        },
        {
            name = 'CLICK TP',
            desc = 'Teleport to where you click',
        },
        {
            name = 'ESP',
            desc = 'Player highlighting through walls',
        },
    },
}
local v3 = {
    {
        LoadString = "loadstring(game:HttpGet('https://pastebin.com/raw/FtVfN8BN', true))()",
    },
    {
        LoadString = "loadstring(game:HttpGet('https://pastebin.com/raw/RKyFMpTg', true))()",
    },
    {
        LoadString = "loadstring(game:HttpGet('https://pastebin.com/raw/UKQmVkYS', true))()",
    },
    {
        LoadString = "loadstring(game:HttpGet('https://pastebin.com/raw/YqRKzn0L', true))()",
    },
}
local v4, v5, v6 = ipairs(v3)

while true do
    local v7

    v6, v7 = v4(v5, v6)

    if v6 == nil then
        break
    end

    v7.Name = v2.scripts[v6].name
    v7.Description = v2.scripts[v6].desc
end

local _UserInputService = game:GetService('UserInputService')
local _TweenService = game:GetService('TweenService')

game:GetService('RunService')

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'ScriptHub'
_ScreenGui.Parent = game.CoreGui

local _Frame = Instance.new('Frame')

_Frame.Name = 'MainFrame'
_Frame.Size = UDim2.new(0, 400, 0, 450)
_Frame.Position = UDim2.new(0.5, -200, 0.5, -225)
_Frame.BackgroundColor3 = u1.MainColor
_Frame.BorderSizePixel = 0
_Frame.ClipsDescendants = true
_Frame.Parent = _ScreenGui

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 8)
_UICorner.Parent = _Frame

local _Frame2 = Instance.new('Frame')

_Frame2.Name = 'TopBar'
_Frame2.Size = UDim2.new(1, 0, 0, 40)
_Frame2.BackgroundColor3 = u1.SecondaryColor
_Frame2.BorderSizePixel = 0
_Frame2.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Name = 'Title'
_TextLabel.Size = UDim2.new(1, -20, 1, 0)
_TextLabel.Position = UDim2.new(0, 10, 0, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = v2.title
_TextLabel.TextColor3 = u1.TextColor
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 18
_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel.Parent = _Frame2

local _TextButton = Instance.new('TextButton')

_TextButton.Name = 'CloseButton'
_TextButton.Size = UDim2.new(0, 30, 0, 30)
_TextButton.Position = UDim2.new(1, -35, 0.5, -15)
_TextButton.BackgroundColor3 = u1.SecondaryColor
_TextButton.BorderSizePixel = 0
_TextButton.Text = v2.close
_TextButton.TextColor3 = u1.TextColor
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextSize = 18
_TextButton.Parent = _Frame2

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 4)
_UICorner2.Parent = _TextButton

local _ScrollingFrame = Instance.new('ScrollingFrame')

_ScrollingFrame.Name = 'ScriptsFrame'
_ScrollingFrame.Size = UDim2.new(1, -20, 1, -60)
_ScrollingFrame.Position = UDim2.new(0, 10, 0, 50)
_ScrollingFrame.BackgroundTransparency = 1
_ScrollingFrame.ScrollBarThickness = 5
_ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, #v3 * 100)
_ScrollingFrame.Parent = _Frame
_ScrollingFrame.ScrollingEnabled = true
_ScrollingFrame.VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar

local _UIListLayout = Instance.new('UIListLayout')

_UIListLayout.Padding = UDim.new(0, 10)
_UIListLayout.Parent = _ScrollingFrame

local v19, v20, v21 = ipairs(v3)

while true do
    local u22

    v21, u22 = v19(v20, v21)

    if v21 == nil then
        break
    end

    local _Frame3 = Instance.new('Frame')

    _Frame3.Name = 'ScriptButton_' .. v21
    _Frame3.Size = UDim2.new(1, 0, 0, 90)
    _Frame3.BackgroundColor3 = u1.SecondaryColor
    _Frame3.BorderSizePixel = 0
    _Frame3.Parent = _ScrollingFrame

    local _UICorner3 = Instance.new('UICorner')

    _UICorner3.CornerRadius = UDim.new(0, 6)
    _UICorner3.Parent = _Frame3

    local _TextLabel2 = Instance.new('TextLabel')

    _TextLabel2.Name = 'ScriptName'
    _TextLabel2.Size = UDim2.new(1, -20, 0, 30)
    _TextLabel2.Position = UDim2.new(0, 10, 0, 10)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Text = u22.Name
    _TextLabel2.TextColor3 = u1.TextColor
    _TextLabel2.Font = Enum.Font.GothamBold
    _TextLabel2.TextSize = 16
    _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel2.Parent = _Frame3

    local _TextLabel3 = Instance.new('TextLabel')

    _TextLabel3.Name = 'ScriptDesc'
    _TextLabel3.Size = UDim2.new(1, -20, 0, 20)
    _TextLabel3.Position = UDim2.new(0, 10, 0, 40)
    _TextLabel3.BackgroundTransparency = 1
    _TextLabel3.Text = u22.Description
    _TextLabel3.TextColor3 = u1.TextColor
    _TextLabel3.Font = Enum.Font.Gotham
    _TextLabel3.TextSize = 14
    _TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel3.Parent = _Frame3

    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Name = 'ExecuteButton'
    _TextButton2.Size = UDim2.new(0, 100, 0, 30)
    _TextButton2.Position = UDim2.new(1, -110, 1, -40)
    _TextButton2.BackgroundColor3 = u1.AccentColor
    _TextButton2.BorderSizePixel = 0
    _TextButton2.Text = v2.execute
    _TextButton2.TextColor3 = u1.TextColor
    _TextButton2.Font = Enum.Font.GothamBold
    _TextButton2.TextSize = 14
    _TextButton2.Parent = _Frame3

    local _UICorner4 = Instance.new('UICorner')

    _UICorner4.CornerRadius = UDim.new(0, 4)
    _UICorner4.Parent = _TextButton2

    _TextButton2.MouseButton1Click:Connect(function()
        loadstring(u22.LoadString)()
    end)
end

local u29 = true

local function u30()
    u29 = not u29

    if u29 then
        _Frame.Visible = true

        _TweenService:Create(_Frame, TweenInfo.new(0.3), {
            Size = UDim2.new(0, 400, 0, 450),
        }):Play()
    else
        _TweenService:Create(_Frame, TweenInfo.new(0.3), {
            Size = UDim2.new(0, 400, 0, 0),
        }):Play()
        task.wait(0.3)

        _Frame.Visible = false
    end
end

_TextButton.MouseButton1Click:Connect(u30)
_UserInputService.InputBegan:Connect(function(p31, p32)
    if not p32 and p31.KeyCode == u1.Keybind then
        u30()
    end
end)

local u33 = nil
local u34 = nil
local u35 = nil
local u36 = nil

local function u39(p37)
    local v38 = p37.Position - u35

    _Frame.Position = UDim2.new(u36.X.Scale, u36.X.Offset + v38.X, u36.Y.Scale, u36.Y.Offset + v38.Y)
end

_Frame2.InputBegan:Connect(function(p40)
    if p40.UserInputType == Enum.UserInputType.MouseButton1 or p40.UserInputType == Enum.UserInputType.Touch then
        u33 = true
        u35 = p40.Position
        u36 = _Frame.Position

        p40.Changed:Connect(function()
            if p40.UserInputState == Enum.UserInputState.End then
                u33 = false
            end
        end)
    end
end)
_Frame2.InputChanged:Connect(function(p41)
    if p41.UserInputType == Enum.UserInputType.MouseMovement or p41.UserInputType == Enum.UserInputType.Touch then
        u34 = p41
    end
end)
_UserInputService.InputChanged:Connect(function(p42)
    if p42 == u34 and u33 then
        u39(p42)
    end
end)
