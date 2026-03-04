
local _Players = game:GetService('Players')

game:GetService('UserInputService')

local _StarterGui = game:GetService('StarterGui')
local _LocalPlayer = _Players.LocalPlayer
local _Humanoid = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('Humanoid')
local _PlayerGui = _LocalPlayer:WaitForChild('PlayerGui')
local u6 = {}
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'AnimationTracker'
_ScreenGui.Parent = _PlayerGui
_ScreenGui.ResetOnSpawn = false

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 210, 0, 175)
_Frame.Position = UDim2.new(0.75, -105, 0.35, -87.5)
_Frame.BackgroundColor3 = Color3.new(0.5, 0.5, 0.5)
_Frame.BorderSizePixel = 0
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.Parent = _ScreenGui

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 12)
_UICorner.Parent = _Frame

local _ScrollingFrame = Instance.new('ScrollingFrame')

_ScrollingFrame.Size = UDim2.new(1, -20, 1, -30)
_ScrollingFrame.Position = UDim2.new(0, 10, 0, 20)
_ScrollingFrame.BackgroundTransparency = 1
_ScrollingFrame.BorderSizePixel = 0
_ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
_ScrollingFrame.ScrollBarThickness = 8
_ScrollingFrame.Parent = _Frame

local _UIListLayout = Instance.new('UIListLayout')

_UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
_UIListLayout.Padding = UDim.new(0, 5)
_UIListLayout.Parent = _ScrollingFrame

local _Frame2 = Instance.new('Frame')

_Frame2.Size = UDim2.new(1, 0, 0, 20)
_Frame2.Position = UDim2.new(0, 0, 0, -10)
_Frame2.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
_Frame2.BorderSizePixel = 0
_Frame2.Parent = _Frame

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 12)
_UICorner2.Parent = _Frame2

local u14 = false
local u15 = nil
local u16 = nil

local function u19(p17)
    if u14 then
        local v18 = p17.Position - u15

        _Frame.Position = UDim2.new(u16.X.Scale, u16.X.Offset + v18.X, u16.Y.Scale, u16.Y.Offset + v18.Y)
    end
end

_Frame2.InputBegan:Connect(function(p20)
    if p20.UserInputType == Enum.UserInputType.MouseButton1 or p20.UserInputType == Enum.UserInputType.Touch then
        u14 = true
        u15 = p20.Position
        u16 = _Frame.Position

        p20.Changed:Connect(function()
            if p20.UserInputState == Enum.UserInputState.End then
                u14 = false
            end
        end)
    end
end)
_Frame2.InputChanged:Connect(function(p21)
    if p21.UserInputType == Enum.UserInputType.MouseMovement or p21.UserInputType == Enum.UserInputType.Touch then
        u19(p21)
    end
end)

local function u26(p22)
    if not u6[p22.AnimationId] then
        u6[p22.AnimationId] = true

        local u23 = string.match(p22.AnimationId, '%d+')
        local _TextButton = Instance.new('TextButton')

        _TextButton.Size = UDim2.new(1, -10, 0, 60)
        _TextButton.BackgroundColor3 = Color3.new(0.7, 0.7, 0.7)
        _TextButton.Text = u23 .. '\n' .. p22.Name
        _TextButton.TextScaled = true
        _TextButton.TextColor3 = Color3.new(1, 1, 1)
        _TextButton.TextStrokeTransparency = 0
        _TextButton.TextStrokeColor3 = Color3.new(0, 0, 0)
        _TextButton.Font = Enum.Font.GothamBold
        _TextButton.Parent = _ScrollingFrame

        local _UICorner3 = Instance.new('UICorner')

        _UICorner3.CornerRadius = UDim.new(0, 6)
        _UICorner3.Parent = _TextButton

        _TextButton.MouseButton1Click:Connect(function()
            setclipboard(u23)
        end)

        _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout.AbsoluteContentSize.Y)
    end
end

_Humanoid.AnimationPlayed:Connect(function(p27)
    u26(p27.Animation)
end)

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Text = '\u{fffd}\u{fffd}'
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.TextScaled = true
_TextButton2.TextColor3 = Color3.new(1, 1, 1)
_TextButton2.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
_TextButton2.Size = UDim2.new(0, 20, 0, 20)
_TextButton2.Position = UDim2.new(0, 0, 0, 0)
_TextButton2.Parent = _Frame2

local _UICorner4 = Instance.new('UICorner')

_UICorner4.CornerRadius = UDim.new(0, 6)
_UICorner4.Parent = _TextButton2

local _Frame3 = Instance.new('Frame')

_Frame3.Size = UDim2.new(0, 200, 0, 150)
_Frame3.Position = UDim2.new(-1, 0, 0, 20)
_Frame3.BackgroundColor3 = Color3.new(0.4, 0.4, 0.4)
_Frame3.BorderSizePixel = 0
_Frame3.Parent = _Frame
_Frame3.Visible = false

local _UICorner5 = Instance.new('UICorner')

_UICorner5.CornerRadius = UDim.new(0, 12)
_UICorner5.Parent = _Frame3

local _TextBox = Instance.new('TextBox')

_TextBox.PlaceholderText = 'Put rbxassetid here'
_TextBox.Font = Enum.Font.Gotham
_TextBox.TextScaled = true
_TextBox.TextColor3 = Color3.new(1, 1, 1)
_TextBox.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
_TextBox.Size = UDim2.new(0.9, 0, 0.3, 0)
_TextBox.Position = UDim2.new(0.05, 0, 0.05, 0)
_TextBox.Parent = _Frame3

local _UICorner6 = Instance.new('UICorner')

_UICorner6.CornerRadius = UDim.new(0, 6)
_UICorner6.Parent = _TextBox

local _TextButton3 = Instance.new('TextButton')

_TextButton3.Text = 'Play Animation'
_TextButton3.Font = Enum.Font.GothamBold
_TextButton3.TextScaled = true
_TextButton3.TextColor3 = Color3.new(1, 1, 1)
_TextButton3.BackgroundColor3 = Color3.new(0.2, 0.7, 0.2)
_TextButton3.Size = UDim2.new(0.9, 0, 0.3, 0)
_TextButton3.Position = UDim2.new(0.05, 0, 0.4, 0)
_TextButton3.Parent = _Frame3

local _UICorner7 = Instance.new('UICorner')

_UICorner7.CornerRadius = UDim.new(0, 6)
_UICorner7.Parent = _TextButton3

local _TextButton4 = Instance.new('TextButton')

_TextButton4.Text = 'Clear All'
_TextButton4.Font = Enum.Font.GothamBold
_TextButton4.TextScaled = true
_TextButton4.TextColor3 = Color3.new(1, 1, 1)
_TextButton4.BackgroundColor3 = Color3.new(0.7, 0.2, 0.2)
_TextButton4.Size = UDim2.new(0.9, 0, 0.3, 0)
_TextButton4.Position = UDim2.new(0.05, 0, 0.75, 0)
_TextButton4.Parent = _Frame3

local _UICorner8 = Instance.new('UICorner')

_UICorner8.CornerRadius = UDim.new(0, 6)
_UICorner8.Parent = _TextButton4

_TextButton4.MouseButton1Click:Connect(function()
    local v38 = _ScrollingFrame
    local v39, v40, v41 = ipairs(v38:GetChildren())

    while true do
        local v42

        v41, v42 = v39(v40, v41)

        if v41 == nil then
            break
        end
        if v42:IsA('TextButton') then
            v42:Destroy()
        end
    end

    u6 = {}
    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
end)
_TextButton2.MouseButton1Click:Connect(function()
    _Frame3.Visible = not _Frame3.Visible
end)

local u43 = nil
local u44 = false

_TextButton3.MouseButton1Click:Connect(function()
    local _Text = _TextBox.Text

    if _Text ~= '' then
        if u44 then
            if u43 then
                u43:Stop()
            end

            _TextButton3.Text = 'Play Animation'
            _TextButton3.BackgroundColor3 = Color3.new(0.2, 0.7, 0.2)
            u44 = false
        else
            local _Animation = Instance.new('Animation')

            _Animation.AnimationId = 'rbxassetid://' .. _Text
            u43 = _Humanoid:LoadAnimation(_Animation)
            u43.Looped = true

            u43:Play()

            _TextButton3.Text = 'Stop Animation'
            _TextButton3.BackgroundColor3 = Color3.new(0.7, 0.2, 0.2)
            u44 = true
        end
    end
end)
_StarterGui:SetCore('SendNotification', {
    Title = 'Animation Logger',
    Text = 'GioBolqvi on YT',
    Duration = 2,
})
_LocalPlayer.CharacterAdded:Connect(function()
    if _PlayerGui:FindFirstChild('AnimationTracker') then
        _PlayerGui.AnimationTracker:Destroy()
    end

    _ScreenGui.Parent = _PlayerGui
end)
