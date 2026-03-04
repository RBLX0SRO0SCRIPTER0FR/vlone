
local _LocalPlayer = game.Players.LocalPlayer
local _Humanoid = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('Humanoid')
local _Animator = _Humanoid:FindFirstChildOfClass('Animator')

if not _Animator then
    _Animator = Instance.new('Animator')
    _Animator.Parent = _Humanoid
end

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = _LocalPlayer:WaitForChild('PlayerGui')

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 300, 0, 200)
_Frame.Position = UDim2.new(0.5, -150, 0.5, -100)
_Frame.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
_Frame.Active = true
_Frame.Draggable = true
_Frame.Parent = _ScreenGui

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0, 50)
_TextLabel.Position = UDim2.new(0, 0, 0, 0)
_TextLabel.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
_TextLabel.Text = 'Animation Player'
_TextLabel.TextColor3 = Color3.new(1, 1, 1)
_TextLabel.Parent = _Frame

local _TextBox = Instance.new('TextBox')

_TextBox.Size = UDim2.new(1, -20, 0, 50)
_TextBox.Position = UDim2.new(0, 10, 0, 60)
_TextBox.PlaceholderText = 'Enter Animation ID'
_TextBox.Text = ''
_TextBox.Parent = _Frame

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0.5, -15, 0, 50)
_TextButton.Position = UDim2.new(0, 10, 0, 120)
_TextButton.Text = 'Play'
_TextButton.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
_TextButton.TextColor3 = Color3.new(1, 1, 1)
_TextButton.Parent = _Frame

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0.5, -15, 0, 50)
_TextButton2.Position = UDim2.new(0.5, 5, 0, 120)
_TextButton2.Text = 'Loop'
_TextButton2.BackgroundColor3 = Color3.new(1, 0, 0)
_TextButton2.TextColor3 = Color3.new(1, 1, 1)
_TextButton2.Parent = _Frame

local u10 = nil
local u11 = nil
local u12 = false

local function v15()
    if u11 then
        u11:Stop()
    end

    local _Text = _TextBox.Text

    if _Text == '' then
        print('No animation ID provided.')
    else
        local _rbxassetid = _Text:gsub('rbxassetid://', '')

        u10 = Instance.new('Animation')
        u10.AnimationId = 'rbxassetid://' .. _rbxassetid
        u11 = _Animator:LoadAnimation(u10)
        u11.Priority = Enum.AnimationPriority.Action

        u11:Play()

        u11.Looped = u12

        print('Playing animation with ID: ' .. _rbxassetid)
    end
end
local function v16()
    u12 = not u12

    if u12 then
        _TextButton2.BackgroundColor3 = Color3.new(0, 1, 0)
    else
        _TextButton2.BackgroundColor3 = Color3.new(1, 0, 0)
    end
    if u11 then
        u11.Looped = u12
    end

    print('Looping is now ' .. (u12 and 'enabled' or 'disabled'))
end

_TextButton.MouseButton1Click:Connect(v15)
_TextButton2.MouseButton1Click:Connect(v16)
