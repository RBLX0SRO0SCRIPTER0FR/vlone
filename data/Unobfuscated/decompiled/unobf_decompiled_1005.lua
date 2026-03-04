
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'BikeSelectionGui'
_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui.Parent = game.CoreGui

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 150, 0, 200)
_Frame.Position = UDim2.new(0.5, -75, 0.5, -100)
_Frame.BackgroundColor3 = Color3.new(0.5, 0.5, 0.5)
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.Parent = _ScreenGui
_Frame.Active = true
_Frame.Draggable = true

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 15)
_UICorner.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0, 20)
_TextLabel.Position = UDim2.new(0, 0, 0, 0)
_TextLabel.Text = 'Select Bike Type'
_TextLabel.TextScaled = true
_TextLabel.BackgroundColor3 = Color3.new(0.5, 0.5, 0.5)
_TextLabel.TextColor3 = Color3.new(1, 1, 1)
_TextLabel.Font = Enum.Font.Arcade
_TextLabel.Parent = _Frame

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(1, 0, 0, 20)
_TextLabel2.Position = UDim2.new(0, 0, 1, -10)
_TextLabel2.Text = 'Made By Balligusapo'
_TextLabel2.TextScaled = true
_TextLabel2.BackgroundColor3 = Color3.new(0.5, 0.5, 0.5)
_TextLabel2.TextColor3 = Color3.new(1, 1, 1)
_TextLabel2.Font = Enum.Font.Arcade
_TextLabel2.Parent = _Frame

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 80, 0, 25)
_TextButton.Position = UDim2.new(0.5, -40, 1, -35)
_TextButton.Text = 'Submit'
_TextButton.BackgroundColor3 = Color3.new(0.3, 0.7, 0.3)
_TextButton.Parent = _Frame

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 10)
_UICorner2.Parent = _TextButton

local _ScrollingFrame = Instance.new('ScrollingFrame')

_ScrollingFrame.Size = UDim2.new(1, 0, 1, -55)
_ScrollingFrame.Position = UDim2.new(0, 0, 0, 20)
_ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
_ScrollingFrame.ScrollBarThickness = 10
_ScrollingFrame.Parent = _Frame
Instance.new('UIListLayout').Parent = _ScrollingFrame

local u9 = nil

for v10 = 1, 124 do
    local u11 = v10
    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Size = UDim2.new(1, 0, 0, 20)
    _TextButton2.Text = tostring(u11)
    _TextButton2.BackgroundColor3 = Color3.new(0.8, 0.8, 0.8)
    _TextButton2.Parent = _ScrollingFrame
    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _ScrollingFrame.CanvasSize.Y.Offset + _TextButton2.Size.Y.Offset)

    _TextButton2.MouseButton1Click:Connect(function()
        u9 = u11

        local v13 = _ScrollingFrame
        local v14, v15, v16 = pairs(v13:GetChildren())

        while true do
            local v17

            v16, v17 = v14(v15, v16)

            if v16 == nil then
                break
            end
            if v17:IsA('TextButton') then
                v17.BackgroundColor3 = Color3.new(0.8, 0.8, 0.8)
            end
        end

        _TextButton2.BackgroundColor3 = Color3.new(0.5, 0.5, 1)
    end)
end

_TextButton.MouseButton1Click:Connect(function()
    if u9 then
        local v18 = {
            'BikeType',
            u9,
        }

        game:GetService('ReplicatedStorage'):WaitForChild('RemoteEvents'):WaitForChild('PublishBike'):FireServer(unpack(v18))
    else
        warn('No number selected!')
    end

    game:GetService('ReplicatedStorage'):WaitForChild('RemoteEvents'):WaitForChild('ReportDeath'):FireServer()
end)

_Frame.Size = UDim2.new(0, 0, 0, 0)

_Frame:TweenSize(UDim2.new(0, 150, 0, 200), Enum.EasingDirection.Out, Enum.EasingStyle.Bounce, 1, true)
