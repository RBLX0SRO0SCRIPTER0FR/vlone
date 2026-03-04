
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'CustomLoader'
_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 300, 0, 180)
_Frame.Position = UDim2.new(0.5, -150, 1, 0)
_Frame.BackgroundColor3 = Color3.new(0, 0, 0)
_Frame.Parent = _ScreenGui

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 10)
_UICorner.Parent = _Frame

local _UIStroke = Instance.new('UIStroke')

_UIStroke.Thickness = 2
_UIStroke.Color = Color3.fromRGB(86, 76, 251)
_UIStroke.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(0.99, 0, 0, 60)
_TextLabel.Position = UDim2.new(0.02, 0, 0.01, 0)
_TextLabel.BackgroundColor3 = Color3.new(0, 0, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.TextColor3 = Color3.new(1, 1, 1)
_TextLabel.TextSize = 25
_TextLabel.Font = Enum.Font.SourceSansBold
_TextLabel.Text = 'Haxker_666666 Hub'
_TextLabel.Parent = _Frame

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Size = UDim2.new(0, 100, 0, 100)
_ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
_ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageLabel.Image = 'rbxassetid://15007723567'
_ImageLabel.Parent = _Frame

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 819)
_UICorner2.Parent = _ImageLabel

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(0.95, 0, 0, 30)
_TextLabel2.Position = UDim2.new(0.03, 0, 0.7, 0)
_TextLabel2.BackgroundColor3 = Color3.new(0, 0, 0)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.TextColor3 = Color3.new(1, 1, 1)
_TextLabel2.TextSize = 18
_TextLabel2.Font = Enum.Font.SourceSansBold
_TextLabel2.Text = 'Loading: 0%'
_TextLabel2.Parent = _Frame

function updateProgress(p9)
    _TextLabel2.Text = 'Loading: ' .. p9 .. '%'
end

local u10 = identifyexecutor() or 'Unknown Executor'

function printMessage()
    if u10 ~= 'Arceus X' then
        loadstring(game:HttpGet('https://raw.githubusercontent.com/FreeRobloxScripts1/haxker_6666666-hub-scripts/main/Protected_5993736812126783.txt'))()
    else
        loadstring(game:HttpGet('https://raw.githubusercontent.com/FreeRobloxScripts1/haxker_6666666-hub-scripts/main/Protected_5993736812126783.txt'))()
    end
end
function animateLoadingBar()
    local v11 = 0.7

    _Frame:TweenPosition(UDim2.new(0.5, -150, 0.2, -90), 'Out', 'Quad', 0.8, true)
    wait(v11)
    _Frame:TweenPosition(UDim2.new(0.5, -150, 0.7, -90 - 50), 'Out', 'Quad', v11 / 2, true)
    wait(v11 / 2)
    _Frame:TweenPosition(UDim2.new(0.5, -150, 0.5, -90), 'Out', 'Quad', v11 / 2, true)
    wait(v11 / 2)

    local v12 = 0

    updateProgress(v12)

    while v12 < 100 do
        v12 = v12 + 1

        updateProgress(v12)
        wait(0.05)
    end

    _TextLabel2.Text = 'Script Hub Successfully Loaded'

    wait(0.1)
    _Frame:TweenPosition(UDim2.new(0.5, -150, 1, 0), 'In', 'Quad', 0.8, true)
    wait(0.8)
    _Frame:Destroy()
    printMessage()
end

spawn(animateLoadingBar)
