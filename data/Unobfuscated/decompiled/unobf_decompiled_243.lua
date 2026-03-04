
local _TextButton = Instance.new('TextButton')

_TextButton.Name = 'KillerAnim'
_TextButton.Text = 'Killer Anim'
_TextButton.Size = UDim2.new(0, 200, 0, 50)
_TextButton.Position = UDim2.new(0.5, -100, 0.5, -25)
_TextButton.BackgroundColor3 = Color3.fromRGB(139, 0, 0)
_TextButton.TextColor3 = Color3.new(1, 1, 1)
_TextButton.Font = Enum.Font.Bangers
_TextButton.TextSize = 24
_TextButton.BorderSizePixel = 2
_TextButton.BorderColor3 = Color3.new(0, 0, 0)
_TextButton.Draggable = true

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 10)
_UICorner.Parent = _TextButton

local _UIStroke = Instance.new('UIStroke')

_UIStroke.Thickness = 2
_UIStroke.Color = Color3.new(0, 0, 0)
_UIStroke.Parent = _TextButton

local _LocalPlayer = game.Players.LocalPlayer
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.ResetOnSpawn = false

local v6 = _LocalPlayer

_ScreenGui.Parent = _LocalPlayer.WaitForChild(v6, 'PlayerGui')
_TextButton.Parent = _ScreenGui

local _Animation = Instance.new('Animation')

_Animation.AnimationId = 'rbxassetid://252557606'

local _Animation2 = Instance.new('Animation')

_Animation2.AnimationId = 'rbxassetid://97170520'

local u9 = nil
local u10 = nil
local u11 = nil
local u12 = false
local u13 = nil

local function u14()
    u9.WalkSpeed = 25
end
local function u16()
    u9 = _LocalPlayer.Character:WaitForChild('Humanoid')
    u10 = u9:LoadAnimation(_Animation)
    u11 = u9:LoadAnimation(_Animation2)

    if u12 then
        u14()

        if u13 then
            u13:Disconnect()
        end

        u13 = u9:GetPropertyChangedSignal('MoveDirection'):Connect(function()
            if u12 and u9.MoveDirection.Magnitude > 0 and (u9:GetState() ~= Enum.HumanoidStateType.Jumping and u9:GetState() ~= Enum.HumanoidStateType.Freefall) then
                if not u10.IsPlaying then
                    u10:Play()
                end
            else
                u10:Stop()
            end
        end)

        u9.StateChanged:Connect(function(_, p15)
            if p15 ~= Enum.HumanoidStateType.Freefall then
                if p15 == Enum.HumanoidStateType.Landed then
                    u11:Stop()
                end
            else
                u10:Stop()

                if not u11.IsPlaying then
                    u11:Play()
                end
            end
        end)
    end
end

_TextButton.MouseButton1Click:Connect(function()
    u12 = not u12

    if u12 then
        _TextButton.BackgroundColor3 = Color3.fromRGB(0, 100, 0)

        u14()

        if u13 then
            u13:Disconnect()
        end

        u13 = u9:GetPropertyChangedSignal('MoveDirection'):Connect(function()
            if u12 and u9.MoveDirection.Magnitude > 0 and (u9:GetState() ~= Enum.HumanoidStateType.Jumping and u9:GetState() ~= Enum.HumanoidStateType.Freefall) then
                if not u10.IsPlaying then
                    u10:Play()
                end
            else
                u10:Stop()
            end
        end)

        u9.StateChanged:Connect(function(_, p17)
            if p17 ~= Enum.HumanoidStateType.Freefall then
                if p17 == Enum.HumanoidStateType.Landed then
                    u11:Stop()
                end
            else
                u10:Stop()

                if not u11.IsPlaying then
                    u11:Play()
                end
            end
        end)
    else
        _TextButton.BackgroundColor3 = Color3.fromRGB(139, 0, 0)
        u9.WalkSpeed = 16

        u10:Stop()
        u11:Stop()

        if u13 then
            u13:Disconnect()
        end
    end
end)
game.Players.LocalPlayer.CharacterAdded:Connect(function(_)
    u16()
end)
u16()
