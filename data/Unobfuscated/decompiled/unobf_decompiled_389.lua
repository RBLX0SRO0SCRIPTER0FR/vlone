
local u1 = Vector3.new(240.31468200683594, -491.9150390625, -183.96755981445313)
local u2 = Vector3.new(10, 1, 10)
local u3 = 5
local u4 = 0.05
local _LocalPlayer = game.Players.LocalPlayer
local u6 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local _CurrentCamera = workspace.CurrentCamera
local u8 = nil
local u9 = false

local function u12(p10)
    local _Part = Instance.new('Part')

    _Part.Name = 'TemporaryPlatform'
    _Part.Size = u2
    _Part.Position = p10
    _Part.Anchored = true
    _Part.Color = Color3.new(1, 0, 0)
    _Part.Parent = workspace

    return _Part
end
local function u13()
    _CurrentCamera.CameraSubject = _LocalPlayer.Character:WaitForChild('Humanoid')
    _CurrentCamera.CameraType = Enum.CameraType.Custom
end
local function u17()
    if u6:FindFirstChild('HumanoidRootPart') then
        local _HumanoidRootPart = u6.HumanoidRootPart

        u9 = true

        local v15 = u12(u1 + Vector3.new(0, -3, 0))
        local v16 = tick()

        while tick() - v16 < u3 and u9 do
            _HumanoidRootPart.CFrame = CFrame.new(u1)

            wait(u4)
        end

        v15:Destroy()

        if u8 then
            _HumanoidRootPart.CFrame = u8
        end

        u9 = false

        u13()
    end
end

local _ScreenGui = Instance.new('ScreenGui', _LocalPlayer:WaitForChild('PlayerGui'))
local _TextButton = Instance.new('TextButton', _ScreenGui)

_TextButton.Size = UDim2.new(0, 200, 0, 50)
_TextButton.Position = UDim2.new(0.5, -100, 0)
_TextButton.BackgroundColor3 = Color3.new(0, 0, 0)
_TextButton.TextColor3 = Color3.new(0, 1, 0)
_TextButton.Font = Enum.Font.SourceSansBold
_TextButton.TextSize = 20
_TextButton.Text = 'ANTI COUNTER'
_TextButton.AutoButtonColor = false
_TextButton.BorderSizePixel = 2

game.StarterGui:SetCore('SendNotification', {
    Title = 'Script Loaded',
    Text = 'Made by MinhNhat HUB',
    Duration = 5,
})
_TextButton.MouseButton1Click:Connect(function()
    if not u9 then
        if u6:FindFirstChild('HumanoidRootPart') then
            u8 = u6.HumanoidRootPart.CFrame

            u17()
        end
    end
end)
