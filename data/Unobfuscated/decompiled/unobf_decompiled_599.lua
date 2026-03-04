
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 300, 0, 50)
_Frame.Position = UDim2.new(0.5, -150, 0, -400)
_Frame.BackgroundTransparency = 0.2
_Frame.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
_Frame.BorderSizePixel = 0
_Frame.Parent = _ScreenGui

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 15)
_UICorner.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, -20, 0, 25)
_TextLabel.Position = UDim2.new(0, 10, 0, 5)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'Created by Bacon Script'
_TextLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.Font = Enum.Font.SourceSansBold
_TextLabel.TextSize = 18
_TextLabel.TextXAlignment = Enum.TextXAlignment.Center
_TextLabel.Parent = _Frame

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(1, -20, 0, 20)
_TextLabel2.Position = UDim2.new(0, 10, 0, 25)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Text = 'join now .gg/baconscript'
_TextLabel2.TextColor3 = Color3.fromRGB(50, 50, 50)
_TextLabel2.Font = Enum.Font.SourceSans
_TextLabel2.TextSize = 14
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Center
_TextLabel2.Parent = _Frame;

(function()
    _Frame.Position = UDim2.new(0.5, -150, 0, -400)

    _Frame:TweenPosition(UDim2.new(0.5, -150, 0, 10), 'Out', 'Quad', 0.5, true)
    wait(3)
    _Frame:TweenPosition(UDim2.new(0.5, -150, 0, -400), 'In', 'Quad', 0.5, true)
    wait(0.5)
    _ScreenGui:Destroy()
end)()

local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _TweenService = game:GetService('TweenService')

game:GetService('SoundService')

local _LocalPlayer = _Players.LocalPlayer
local u11 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local v12 = u11
local u13 = u11.WaitForChild(v12, 'HumanoidRootPart')
local v14 = u11
local u15 = u11.WaitForChild(v14, 'Humanoid')
local u16 = false
local u17 = nil

local function u27()
    local _huge = math.huge

    u17 = nil

    local v19 = _Players
    local v20, v21, v22 = pairs(v19:GetPlayers())

    while true do
        local v23

        v22, v23 = v20(v21, v22)

        if v22 == nil then
            break
        end
        if v23 ~= _LocalPlayer then
            local _Character = v23.Character

            if _Character and _Character:FindFirstChild('HumanoidRootPart') then
                local _Position = _Character.HumanoidRootPart.Position
                local _magnitude = (u13.Position - _Position).magnitude

                if _magnitude < _huge then
                    u17 = v23
                    _huge = _magnitude
                end
            end
        end
    end
end

_UserInputService.InputBegan:Connect(function(p28, p29)
    if p28.KeyCode == Enum.KeyCode.Q and not p29 then
        u16 = not u16

        if u16 then
            u27()
        else
            u17 = nil
        end

        UpdateButtonText()
    end
end)

local function u30()
    return u15.Health <= 0 and true or u15.PlatformStand
end

_RunService.RenderStepped:Connect(function()
    if u30() then
        u16 = false
        u17 = nil
    elseif u16 and (u17 and u17.Character) and u17.Character:FindFirstChild('HumanoidRootPart') then
        local _unit = (u17.Character.HumanoidRootPart.Position - u13.Position).unit
        local v32 = Vector3.new(_unit.x, 0, _unit.z)

        u13.CFrame = CFrame.new(u13.Position, u13.Position + v32)
    end
end)
_LocalPlayer.CharacterAdded:Connect(function(p33)
    u11 = p33
    u13 = u11:WaitForChild('HumanoidRootPart')
    u15 = u11:WaitForChild('Humanoid')

    if u16 then
        u27()
    end
end)

local _ScreenGui2 = Instance.new('ScreenGui')
local _Frame2 = Instance.new('Frame')
local _UICorner2 = Instance.new('UICorner')
local _ImageLabel = Instance.new('ImageLabel')
local _TextButton = Instance.new('TextButton')
local _UIStroke = Instance.new('UIStroke')
local _UIGradient = Instance.new('UIGradient')

_ScreenGui2.Name = 'Hellbound'
_ScreenGui2.Parent = game.CoreGui
_ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_Frame2.Parent = _ScreenGui2
_Frame2.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_Frame2.BackgroundTransparency = 0.5
_Frame2.BorderSizePixel = 0
_Frame2.Position = UDim2.new(0.133798108, 0, 0.20107238, 0)
_Frame2.Size = UDim2.new(0, 202, 0, 70)
_Frame2.Active = true
_Frame2.Draggable = true
_UIStroke.Parent = _Frame2
_UIStroke.Thickness = 5
_UIStroke.Color = Color3.fromRGB(255, 0, 0)
_UIGradient.Parent = _Frame2
_UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(50, 50, 50)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(100, 100, 100)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(50, 50, 50)),
})
_UIGradient.Offset = Vector2.new(0.5, 0.5)
_UIGradient.Rotation = 45
_UICorner2.CornerRadius = UDim.new(0, 10)
_UICorner2.Parent = _Frame2
_ImageLabel.Name = 'Logo'
_ImageLabel.Parent = _Frame2
_ImageLabel.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.BorderSizePixel = 0
_ImageLabel.Position = UDim2.new(0.326732665, 0, 0, 0)
_ImageLabel.Size = UDim2.new(0, 70, 0, 70)
_ImageLabel.Image = 'rbxassetid://830610397'
_ImageLabel.ImageTransparency = 0.3
_TextButton.Parent = _Frame2
_TextButton.BackgroundColor3 = Color3.fromRGB(75, 80, 255)
_TextButton.BackgroundTransparency = 1
_TextButton.BorderSizePixel = 0
_TextButton.Position = UDim2.new(0.0792079195, 0, 0.18571429, 0)
_TextButton.Size = UDim2.new(0, 170, 0, 44)
_TextButton.Font = Enum.Font.SourceSansSemibold
_TextButton.Text = 'Bacon Lock'
_TextButton.TextColor3 = Color3.fromRGB(180, 180, 255)
_TextButton.TextScaled = true
_TextButton.TextSize = 18
_TextButton.TextWrapped = true

local function u41()
    if u16 then
        _TextButton.Text = 'Lock ON'
        _TextButton.TextColor3 = Color3.fromRGB(255, 100, 100)
    else
        _TextButton.Text = 'Lock OFF'
        _TextButton.TextColor3 = Color3.fromRGB(135, 206, 250)
    end
end

_TextButton.MouseButton1Click:Connect(function()
    u16 = not u16

    if u16 then
        u27()
    else
        u17 = nil
    end

    u41()
end)

local function v46()
    local v42 = {
        Color3.fromRGB(255, 0, 0),
        Color3.fromRGB(255, 102, 0),
        Color3.fromRGB(255, 255, 0),
        Color3.fromRGB(0, 255, 0),
        Color3.fromRGB(0, 255, 255),
        Color3.fromRGB(0, 0, 255),
        Color3.fromRGB(255, 0, 255),
    }
    local v43 = TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0)

    while true do
        for v44 = 1, #v42 do
            local v45 = _TweenService:Create(_UIStroke, v43, {
                Color = v42[v44 % #v42 + 1],
            })

            v45:Play()
            v45.Completed:Wait()
        end
    end
end

(function()
    _Frame2.Visible = true
    _Frame2.Size = UDim2.new(0, 0, 0, 0)
    _Frame2.BackgroundTransparency = 1

    local v47 = _TweenService
    local v48 = {
        Size = UDim2.new(0, 202, 0, 70),
    }
    local v49 = v47:Create(_Frame2, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), v48)
    local v50 = _TweenService:Create(_Frame2, TweenInfo.new(0.5), {BackgroundTransparency = 0.5})

    v49:Play()
    v50:Play()
end)()
v46()
