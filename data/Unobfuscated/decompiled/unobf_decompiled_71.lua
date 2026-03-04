
local _Players = game:GetService('Players')
local _StarterGui = game:GetService('StarterGui')
local _LocalPlayer = _Players.LocalPlayer
local _ScreenGui = Instance.new('ScreenGui', _LocalPlayer:WaitForChild('PlayerGui'))

_ScreenGui.Name = 'FPSSelectorGUI'
_ScreenGui.ResetOnSpawn = false

local _Frame = Instance.new('Frame', _ScreenGui)

_Frame.Size = UDim2.new(0, 280, 0, 50)
_Frame.Position = UDim2.new(0.5, -140, 0, 50)
_Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_Frame.BorderSizePixel = 0
_Frame.Active = true
_Frame.Draggable = true
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 12)

local _TextLabel = Instance.new('TextLabel', _Frame)

_TextLabel.Size = UDim2.new(1, 0, 0, 40)
_TextLabel.Position = UDim2.new(0, 0, 0, 0)
_TextLabel.Text = 'Select FPS'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 18
_TextLabel.BackgroundTransparency = 1

local function v12(p7, p8, p9, p10)
    local _TextButton = Instance.new('TextButton', p7)

    _TextButton.Size = UDim2.new(0.8, 0, 0, 35)
    _TextButton.Position = UDim2.new(0.1, 0, 0, 40 + (p10 - 1) * 40)
    _TextButton.Text = p8
    _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    _TextButton.Font = Enum.Font.GothamBold
    _TextButton.TextSize = 14
    _TextButton.BorderSizePixel = 0
    Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 8)

    _TextButton.MouseEnter:Connect(function()
        _TextButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    end)
    _TextButton.MouseLeave:Connect(function()
        _TextButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    end)
    _TextButton.MouseButton1Click:Connect(function()
        if p9 ~= 'Max' then
            FPSCap = p9
        else
            FPSCap = 999
        end

        _StarterGui:SetCore('SendNotification', {
            Title = 'FPS Selected',
            Text = 'FPS set to ' .. tostring(FPSCap),
            Duration = 2,
        })
    end)
end

local v13 = {
    120,
    165,
    240,
    'Max',
}
local v14 = #v13
local v15, v16, v17 = ipairs(v13)

while true do
    local v18

    v17, v18 = v15(v16, v17)

    if v17 == nil then
        break
    end

    v12(_Frame, tostring(v18) .. ' Fps', v18, v17)
end

local _TextLabel2 = Instance.new('TextLabel', _Frame)

_TextLabel2.Size = UDim2.new(1, 0, 0, 20)
_TextLabel2.Position = UDim2.new(0, 0, 0, 40 + v14 * 40 + 5)
_TextLabel2.Text = 'Credits : Joshzz Dev.'
_TextLabel2.TextColor3 = Color3.fromRGB(200, 200, 200)
_TextLabel2.Font = Enum.Font.Gotham
_TextLabel2.TextSize = 12
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Center
_Frame.Size = UDim2.new(0, 280, 0, 40 + v14 * 40 + 5 + 20 + 10)
