
local _LocalPlayer = game.Players.LocalPlayer
local v2 = _LocalPlayer
local u3 = _LocalPlayer.FindFirstChild(v2, 'Backpack')
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'PizdecWareToolGiver'
_ScreenGui.Parent = game.CoreGui
_ScreenGui.ResetOnSpawn = false

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 250, 0, 200)
_Frame.Position = UDim2.new(0.5, -125, 0.5, -100)
_Frame.BackgroundColor3 = Color3.fromRGB(30, 20, 40)
_Frame.BackgroundTransparency = 0.15
_Frame.Active = true
_Frame.Draggable = true
_Frame.Parent = _ScreenGui

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 8)
_UICorner.Parent = _Frame

local _UIStroke = Instance.new('UIStroke')

_UIStroke.Color = Color3.fromRGB(120, 50, 180)
_UIStroke.Thickness = 2
_UIStroke.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Text = 'PizdecWare Tool Giver v0.2'
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 16
_TextLabel.TextColor3 = Color3.fromRGB(200, 150, 255)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Size = UDim2.new(1, 0, 0, 30)
_TextLabel.Position = UDim2.new(0, 0, 0, 10)
_TextLabel.Parent = _Frame

local _TextBox = Instance.new('TextBox')

_TextBox.PlaceholderText = '\u{fffd}\u{432}\u{435}\u{434}\u{438}\u{442}\u{435} \u{43d}\u{430}\u{437}\u{432}\u{430}\u{43d}\u{438}\u{435} \u{43e}\u{440}\u{443}\u{436}\u{438}\u{44f}'
_TextBox.Text = 'JDAMTest'
_TextBox.Size = UDim2.new(0.9, 0, 0, 30)
_TextBox.Position = UDim2.new(0.05, 0, 0, 50)
_TextBox.BackgroundColor3 = Color3.fromRGB(50, 30, 70)
_TextBox.TextColor3 = Color3.fromRGB(220, 180, 255)
_TextBox.Font = Enum.Font.Gotham
_TextBox.TextSize = 14
_TextBox.Parent = _Frame

local _TextButton = Instance.new('TextButton')

_TextButton.Text = '\u{fffd}\u{44b}\u{434}\u{430}\u{442}\u{44c} \u{43e}\u{440}\u{443}\u{436}\u{438}\u{435}'
_TextButton.Size = UDim2.new(0.9, 0, 0, 40)
_TextButton.Position = UDim2.new(0.05, 0, 0, 100)
_TextButton.BackgroundColor3 = Color3.fromRGB(90, 40, 150)
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextSize = 14
_TextButton.Parent = _Frame

_TextButton.MouseEnter:Connect(function()
    _TextButton.BackgroundColor3 = Color3.fromRGB(120, 60, 200)
end)
_TextButton.MouseLeave:Connect(function()
    _TextButton.BackgroundColor3 = Color3.fromRGB(90, 40, 150)
end)
_TextButton.MouseButton1Click:Connect(function()
    if not u3 then
        return
    end

    local _Text = _TextBox.Text

    if _Text == '' then
        return
    end

    local v12 = u3
    local v13, v14, v15 = ipairs(v12:GetChildren())

    while true do
        local v16

        v15, v16 = v13(v14, v15)

        if v15 == nil then
            break
        end
        if v16:IsA('Tool') and (v16:FindFirstChild('ACS_Animations') and v16:FindFirstChild('ACS_Settings')) then
            local _Tool = Instance.new('Tool')

            _Tool.Name = _Text
            _Tool.Parent = u3
            v16.ACS_Animations:Clone().Parent = _Tool
            v16.ACS_Settings:Clone().Parent = _Tool

            for _ = 1, 20 do
                if not (_LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('Humanoid')) then
                    break
                end

                _LocalPlayer.Character.Humanoid:EquipTool(v16)
                task.wait(0.01)
                _LocalPlayer.Character.Humanoid:UnequipTools()
                task.wait(0.01)
            end

            break
        end
    end
end)
