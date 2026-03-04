
local _UserInputService = game:GetService('UserInputService')
local _SoundService = game:GetService('SoundService')
local _LocalPlayer = game:GetService('Players').LocalPlayer
local _Sound = Instance.new('Sound', _SoundService)

_Sound.SoundId = 'rbxassetid://18755588842'
_Sound.Volume = 1
_Sound.Name = 'RustBuzina'

local v5 = _LocalPlayer
local _ScreenGui = Instance.new('ScreenGui', _LocalPlayer.WaitForChild(v5, 'PlayerGui'))
local _TextButton = Instance.new('TextButton', _ScreenGui)

_TextButton.Size = UDim2.new(0, 90, 0, 50)
_TextButton.Position = UDim2.new(0, 20, 1, -80)
_TextButton.Text = 'H'
_TextButton.TextSize = 30
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
_TextButton.Font = Enum.Font.GothamBold
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 10)

local function u10()
    local _Humanoid = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):FindFirstChildOfClass('Humanoid')

    if _Humanoid and _Humanoid.SeatPart and _Humanoid.SeatPart:IsA('VehicleSeat') then
        local _SeatPart = _Humanoid.SeatPart

        _SeatPart.MaxSpeed = 900
        _SeatPart.Velocity = _SeatPart.CFrame.LookVector * 900

        _Sound:Play()
    end
end

_TextButton.MouseButton1Click:Connect(function()
    u10()
end)
_UserInputService.InputBegan:Connect(function(p11, p12)
    if not p12 then
        if p11.KeyCode == Enum.KeyCode.H then
            u10()
        end
    end
end)
