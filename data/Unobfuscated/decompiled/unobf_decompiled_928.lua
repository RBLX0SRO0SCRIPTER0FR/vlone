
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _LocalPlayer = _Players.LocalPlayer
local v5 = _LocalPlayer
local v6 = _LocalPlayer.WaitForChild(v5, 'PlayerGui')
local _Wear = _ReplicatedStorage.Remotes.Wear

_Wear:InvokeServer(14291825732)
_Wear:InvokeServer(14618755006)

local function v15()
    local v8 = _LocalPlayer.Character or workspace:FindFirstChild(_LocalPlayer.Name)

    if v8 then
        local v9 = {
            v8:FindFirstChild('Meshes/SmileAccessory'),
            (v8:FindFirstChild('DiadelosMuertos_AccAccessory')),
        }
        local v10, v11, v12 = ipairs(v9)

        while true do
            local v13

            v12, v13 = v10(v11, v12)

            if v12 == nil then
                break
            end
            if v13 and v13:FindFirstChild('Handle') then
                local _Handle = v13.Handle

                _Handle.Transparency = 1
                _Handle.CanCollide = false
            end
        end
    end
end

_RunService.Heartbeat:Connect(v15)
hookfunction(_Wear.InvokeServer, function(_)
    return nil
end)

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'OverlayGUI'
_ScreenGui.Parent = v6

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Size = UDim2.new(0, 500, 0, 400)
_ImageLabel.Position = UDim2.new(0, 10, 1, -380)
_ImageLabel.Image = 'rbxassetid://80652476350795'
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Parent = _ScreenGui

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(0, 400, 0, 50)
_TextLabel.Position = UDim2.new(1, -700, 0, 10)
_TextLabel.Text = 'MADE BY SnOoBy12345678'
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 36
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Parent = _ScreenGui
