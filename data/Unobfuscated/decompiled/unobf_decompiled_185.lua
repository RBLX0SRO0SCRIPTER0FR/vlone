
game.Players.LocalPlayer:WaitForChild('PlayerGui')

local _TextButton = Instance.new('TextButton')

_TextButton.BackgroundColor3 = Color3.fromRGB(36, 36, 36)
_TextButton.BackgroundTransparency = 0.8
_TextButton.BorderSizePixel = 0
_TextButton.Position = UDim2.new(0.0335917324, 0, 0.00347764587, 0)
_TextButton.Size = UDim2.new(0, 380, 0, 50)
_TextButton.ZIndex = 300
_TextButton.Font = Enum.Font.Gotham
_TextButton.Text = 'server name & id here'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextScaled = true
_TextButton.TextSize = 14
_TextButton.TextTransparency = 0.29
_TextButton.TextWrapped = true

local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _Frame2 = Instance.new('Frame')
local _TextLabel = Instance.new('TextLabel')
local _TextLabel2 = Instance.new('TextLabel')
local _UICorner = Instance.new('UICorner')
local _Frame3 = Instance.new('Frame')
local _ImageButton = Instance.new('ImageButton')
local _UICorner2 = Instance.new('UICorner')
local _ImageLabel = Instance.new('ImageLabel')
local _UICorner3 = Instance.new('UICorner')
local _Frame4 = Instance.new('Frame')
local _UICorner4 = Instance.new('UICorner')
local _ScrollingFrame = Instance.new('ScrollingFrame')
local _UIListLayout = Instance.new('UIListLayout')
local _Frame5 = Instance.new('Frame')
local _ImageLabel2 = Instance.new('ImageLabel')
local _ImageLabel3 = Instance.new('ImageLabel')
local _ImageLabel4 = Instance.new('ImageLabel')

_ScreenGui.Name = 'UniverseViewer'
_ScreenGui.Parent = game.Players.LocalPlayer.PlayerGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
_Frame.BackgroundTransparency = 1
_Frame.Position = UDim2.new(0.133898306, 0, 0.287396938, 0)
_Frame.Size = UDim2.new(0, 392, 0, 360)
_Frame.ZIndex = 9999999
_Frame2.Parent = _Frame
_Frame2.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
_Frame2.BorderSizePixel = 0
_Frame2.Size = UDim2.new(0, 392, 0, 41)
_Frame2.ZIndex = 3
_TextLabel.Parent = _Frame2
_TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Size = UDim2.new(0, 86, 0, 41)
_TextLabel.Font = Enum.Font.Gotham
_TextLabel.Text = 'Acrylix'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextSize = 19
_TextLabel.TextTransparency = 0.29
_TextLabel2.Parent = _TextLabel
_TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Size = UDim2.new(0, 295, 0, 41)
_TextLabel2.Font = Enum.Font.Gotham
_TextLabel2.Text = '| Universe Viewer'
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.TextSize = 17
_TextLabel2.TextTransparency = 0.67
_UICorner.Name = 'UICorner2'
_UICorner.Parent = _Frame2
_Frame3.Parent = _Frame2
_Frame3.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
_Frame3.BorderSizePixel = 0
_Frame3.Position = UDim2.new(0, 0, 0.829268277, 0)
_Frame3.Size = UDim2.new(0, 392, 0, 7)
_ImageButton.Parent = _Frame2
_ImageButton.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
_ImageButton.BackgroundTransparency = 0
_ImageButton.BorderSizePixel = 0
_ImageButton.Position = UDim2.new(0.910714269, 0, 0.317073166, 0)
_ImageButton.Size = UDim2.new(0, 20, 0, 20)
_ImageButton.ZIndex = 999999999
_ImageButton.Image = 'rbxassetid://3926305904'
_ImageButton.ImageRectOffset = Vector2.new(284, 4)
_ImageButton.ImageRectSize = Vector2.new(24, 24)

local _UICorner5 = Instance.new('UICorner')

_UICorner5.Name = 'UICorner1'
_UICorner5.Parent = _ImageButton
_UICorner5.CornerRadius = UDim.new(0, 4)

local _UIStroke = Instance.new('UIStroke')

_UIStroke.ApplyStrokeMode = 'Border'
_UIStroke.Color = Color3.fromRGB(62, 62, 62)
_UIStroke.LineJoinMode = 'Round'
_UIStroke.Thickness = 1
_UIStroke.Transparency = 0
_UIStroke.Enabled = true
_UIStroke.Parent = _ImageButton
_UICorner2.Name = 'UICorner1'
_UICorner2.Parent = _Frame
_ImageLabel.Parent = _Frame
_ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageLabel.BorderSizePixel = 0
_ImageLabel.Position = UDim2.new(0, 0, 0.0944444463, 0)
_ImageLabel.Size = UDim2.new(0, 392, 0, 318)
_ImageLabel.ZIndex = 2
_ImageLabel.Image = 'http://www.roblox.com/asset/?id=10019778368'
_ImageLabel.BackgroundTransparency = 1
_UICorner3.Name = 'UICorner3'
_UICorner3.Parent = _ImageLabel
_UICorner3.CornerRadius = UDim.new(0, 8)
_Frame4.Parent = _ImageLabel
_Frame4.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_Frame4.BackgroundTransparency = 0.7
_Frame4.BorderSizePixel = 0
_Frame4.Position = UDim2.new(0, 0, -0.00209853798, 0)
_Frame4.Size = UDim2.new(0, 392, 0, 319)
_UICorner4.Name = 'UICorner4'
_UICorner4.Parent = _Frame4
_ScrollingFrame.Parent = _Frame4
_ScrollingFrame.Active = true
_ScrollingFrame.BackgroundColor3 = Color3.fromRGB(72, 72, 72)
_ScrollingFrame.BackgroundTransparency = 1
_ScrollingFrame.BorderSizePixel = 0
_ScrollingFrame.Position = UDim2.new(0, 0, 0.0459790826, 0)
_ScrollingFrame.Size = UDim2.new(0, 387, 0, 294)
_ScrollingFrame.CanvasSize = UDim2.new(0, 0, 8, 0)
_ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(72, 72, 72)
_ScrollingFrame.ScrollBarThickness = 6
_UIListLayout.Parent = _ScrollingFrame
_UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
_Frame5.Name = 'shadowHolder'
_Frame5.Parent = _Frame
_Frame5.BackgroundTransparency = 1
_Frame5.Position = UDim2.new(-0.0159589797, 0, -0.0174697451, 0)
_Frame5.Size = UDim2.new(1.03399467, 0, 1.01483142, 0)
_ImageLabel2.Name = 'umbraShadow'
_ImageLabel2.Parent = _Frame5
_ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageLabel2.BackgroundTransparency = 1
_ImageLabel2.Position = UDim2.new(0.500000179, 0, 0.493406445, 3)
_ImageLabel2.Size = UDim2.new(0.994996488, 3, 1.00401711, 3)
_ImageLabel2.Image = 'rbxassetid://1316045217'
_ImageLabel2.ImageColor3 = Color3.fromRGB(0, 0, 0)
_ImageLabel2.ImageTransparency = 0.86
_ImageLabel2.ScaleType = Enum.ScaleType.Slice
_ImageLabel2.SliceCenter = Rect.new(10, 10, 118, 118)
_ImageLabel3.Name = 'penumbraShadow'
_ImageLabel3.Parent = _Frame5
_ImageLabel3.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageLabel3.BackgroundTransparency = 1
_ImageLabel3.Position = UDim2.new(0.500000179, 0, 0.493406445, 3)
_ImageLabel3.Size = UDim2.new(0.994996488, 3, 1.00401711, 3)
_ImageLabel3.Image = 'rbxassetid://1316045217'
_ImageLabel3.ImageColor3 = Color3.fromRGB(0, 0, 0)
_ImageLabel3.ImageTransparency = 0.88
_ImageLabel3.ScaleType = Enum.ScaleType.Slice
_ImageLabel3.SliceCenter = Rect.new(10, 10, 118, 118)
_ImageLabel4.Name = 'ambientShadow'
_ImageLabel4.Parent = _Frame5
_ImageLabel4.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageLabel4.BackgroundTransparency = 1
_ImageLabel4.Position = UDim2.new(0.50000006, 0, 0.498170525, 3)
_ImageLabel4.Size = UDim2.new(0.995063782, 3, 0.994876623, 3)
_ImageLabel4.Image = 'rbxassetid://1316045217'
_ImageLabel4.ImageColor3 = Color3.fromRGB(0, 0, 0)
_ImageLabel4.ImageTransparency = 0.88
_ImageLabel4.ScaleType = Enum.ScaleType.Slice
_ImageLabel4.SliceCenter = Rect.new(10, 10, 118, 118)

local function v24()
    Instance.new('LocalScript', _TextLabel)

    function zigzag(p23)
        return math.acos(math.cos(p23 * math.pi)) / math.pi
    end

    counter = 0
end

coroutine.wrap(v24)()

local function v26()
    local _LocalScript = Instance.new('LocalScript', _ImageButton)

    _LocalScript.Parent.MouseButton1Down:Connect(function()
        _LocalScript.Parent.Parent.Parent.Parent:Destroy()
    end)
end

coroutine.wrap(v26)()

local function v47()
    local _LocalScript2 = Instance.new('LocalScript', _Frame)
    local _UserInputService = game:GetService('UserInputService')
    local _RunService = game:GetService('RunService')
    local _Parent = _LocalScript2.Parent
    local u31 = nil
    local u32 = nil
    local u33 = nil
    local u34 = nil

    function Lerp(p35, p36, p37)
        return p35 + (p36 - p35) * p37
    end

    local u38 = nil
    local u39 = nil
    local u40 = 8

    function Update(p41)
        if u34 then
            if u31 or not u39 then
                local v42 = u38 - _UserInputService:GetMouseLocation()
                local v43 = u34.X.Offset - v42.X
                local v44 = u34.Y.Offset - v42.Y

                u39 = UDim2.new(u34.X.Scale, v43, u34.Y.Scale, v44)
                _Parent.Position = UDim2.new(u34.X.Scale, Lerp(_Parent.Position.X.Offset, v43, p41 * u40), u34.Y.Scale, Lerp(_Parent.Position.Y.Offset, v44, p41 * u40))
            else
                _Parent.Position = UDim2.new(u34.X.Scale, Lerp(_Parent.Position.X.Offset, u39.X.Offset, p41 * u40), u34.Y.Scale, Lerp(_Parent.Position.Y.Offset, u39.Y.Offset, p41 * u40))
            end
        else
            return
        end
    end

    _Parent.InputBegan:Connect(function(p45)
        if p45.UserInputType == Enum.UserInputType.MouseButton1 or p45.UserInputType == Enum.UserInputType.Touch then
            u31 = true
            u33 = p45.Position
            u34 = _Parent.Position
            u38 = _UserInputService:GetMouseLocation()

            p45.Changed:Connect(function()
                if p45.UserInputState == Enum.UserInputState.End then
                    u31 = false
                end
            end)
        end
    end)
    _Parent.InputChanged:Connect(function(p46)
        if p46.UserInputType == Enum.UserInputType.MouseMovement or p46.UserInputType == Enum.UserInputType.Touch then
            u32 = p46
        end
    end)
    _RunService.Heartbeat:Connect(Update)
end

coroutine.wrap(v47)()

local function v50()
    local _Parent2 = Instance.new('LocalScript', _Frame).Parent

    game.Players.LocalPlayer:GetMouse().KeyDown:Connect(function(p49)
        if p49 == 'k' then
            if _Parent2.Visible ~= true then
                _Parent2.Visible = true
            else
                _Parent2.Visible = false
            end
        end
    end)
end

coroutine.wrap(v50)()

local v51 = game:GetService('AssetService'):GetGamePlacesAsync()

function teleport(p52)
    print('teleporting')
    game:GetService('TeleportService'):Teleport(p52, game.Players.LocalPlayer)
end

game:GetService('Players').LocalPlayer:GetMouse()

local v53, v54, v55 = pairs(v51:GetCurrentPage())

button = _TextButton:Clone()
button.Text = v56.Name .. ' ' .. v56.PlaceId
button.Name = v56.PlaceId
button.Parent = _ScrollingFrame

local v56

v55, v56 = v53(v54, v55)

if v55 ~= nil then
else
end
if v51.IsFinished then
    local v57, v58, v59 = pairs(_ScrollingFrame:GetChildren())

    while true do
        local u60

        v59, u60 = v57(v58, v59)

        if v59 == nil then
            break
        end
        if u60:IsA('TextButton') then
            u60.MouseButton1Click:Connect(function()
                teleport(u60.Name)
            end)
        end
    end

    return
end

v51:AdavanceToNextPageAsync()
