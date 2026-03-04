
local _LocalPlayer = game:GetService('Players').LocalPlayer
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _Humanoid = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('Humanoid')

local function u6(p4)
    game:GetService('StarterGui'):SetCore('ChatMakeSystemMessage', {
        Text = p4,
        Color = Color3.fromRGB(255, 255, 255),
        Font = Enum.Font.GothamBold,
        FontSize = Enum.FontSize.Size24,
    })

    local _DefaultChatSystemChatEvents = _ReplicatedStorage:FindFirstChild('DefaultChatSystemChatEvents')

    if _DefaultChatSystemChatEvents then
        _DefaultChatSystemChatEvents.SayMessageRequest:FireServer(p4, 'All')
    end
end

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = game.CoreGui

local _TextButton = Instance.new('TextButton')

_TextButton.Parent = _ScreenGui
_TextButton.Size = UDim2.new(0, 100, 0, 50)
_TextButton.Position = UDim2.new(0.1, 0, 0.1, 0)
_TextButton.Text = 'Last'
_TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.BorderSizePixel = 2
_TextButton.Draggable = true
_TextButton.Active = true
_TextButton.TextScaled = true
_TextButton.Font = Enum.Font.GothamBold

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 10)
_UICorner.Parent = _TextButton

_TextButton.MouseButton1Click:Connect(function()
    u6('Last')
    task.wait(3)

    if _Humanoid then
        _Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end

    task.wait(0.2)
    _LocalPlayer:Kick('GG! You jus lasted a bitch')
end)
