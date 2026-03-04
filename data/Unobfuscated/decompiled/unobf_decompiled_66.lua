
local _LocalPlayer = game:GetService('Players').LocalPlayer
local u2 = false
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = _LocalPlayer.PlayerGui

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 100, 0, 50)
_TextButton.Position = UDim2.new(0, 10, 0, 10)
_TextButton.Text = 'Toggle'
_TextButton.Parent = _ScreenGui

local function v10()
    u2 = not u2

    local v5 = workspace:GetDescendants()
    local v6, v7, v8 = ipairs(v5)

    while true do
        local v9

        v8, v9 = v6(v7, v8)

        if v8 == nil then
            break
        end
        if v9:IsA('BasePart') or v9:IsA('Part') then
            v9.CanTouch = u2
        end
    end
end

_TextButton.MouseButton1Click:Connect(v10)
v10()
