
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _LocalPlayer = _Players.LocalPlayer

game.Players.LocalPlayer:GetMouse()

local u4 = false
local u5 = 0.1768521
local u6 = false

function FindNearestEnemy()
    local _huge = math.huge
    local v8 = Vector2.new(game:GetService('GuiService'):GetScreenResolution().X / 2, game:GetService('GuiService'):GetScreenResolution().Y / 2)
    local v9, v10, v11 = ipairs(game:GetService('Players'):GetPlayers())
    local v12 = nil

    while true do
        local v13

        v11, v13 = v9(v10, v11)

        if v11 == nil then
            break
        end
        if v13 ~= _LocalPlayer then
            local _Character = v13.Character

            if _Character and (_Character:FindFirstChild('HumanoidRootPart') and _Character.Humanoid.Health > 0) then
                local v15, v16 = game:GetService('Workspace').CurrentCamera:WorldToViewportPoint(_Character.HumanoidRootPart.Position)

                if v16 then
                    local _Magnitude = (v8 - Vector2.new(v15.X, v15.Y)).Magnitude

                    if _Magnitude < _huge then
                        v12 = _Character.HumanoidRootPart
                        _huge = _Magnitude
                    end
                end
            end
        end
    end

    return v12
end

local u18 = nil

_RunService.Heartbeat:Connect(function()
    if u4 == true and u18 then
        local _CurrentCamera = workspace.CurrentCamera

        _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.p, u18.Position + u18.Velocity * u5)
    end
end)

local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _UICorner = Instance.new('UICorner')
local _ImageLabel = Instance.new('ImageLabel')
local _TextButton = Instance.new('TextButton')
local _UICorner2 = Instance.new('UICorner')

_ImageLabel.Name = 'Logo'
_ImageLabel.Parent = _Frame
_ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageLabel.BackgroundTransparency = 5
_ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageLabel.BorderSizePixel = 0
_ImageLabel.Position = UDim2.new(0.326732665, 0, 0, 0)
_ImageLabel.Size = UDim2.new(0, 70, 0, 70)
_ImageLabel.Image = 'rbxassetid://7229442422'
_ImageLabel.ImageTransparency = 0.2
_ScreenGui.Name = 'Vascal'
_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame.BorderSizePixel = 0
_Frame.Position = UDim2.new(0.133798108, 0, 0.20107238, 0)
_Frame.Size = UDim2.new(0, 202, 0, 70)
_Frame.Active = true
_Frame.Draggable = true

local function v26()
    _Frame.Position = UDim2.new(0.5, -_Frame.AbsoluteSize.X / 2, 0, -_Frame.AbsoluteSize.Y / 2)
end

v26()

local v27 = _Frame

_Frame.GetPropertyChangedSignal(v27, 'AbsoluteSize'):Connect(v26)

_UICorner.Parent = _Frame

local function v31()
    local v28 = {
        Color3.fromRGB(255, 0, 0),
        Color3.fromRGB(255, 127, 0),
        Color3.fromRGB(255, 255, 0),
        Color3.fromRGB(0, 255, 0),
        Color3.fromRGB(0, 0, 255),
        Color3.fromRGB(75, 0, 130),
        Color3.fromRGB(148, 0, 211),
    }
    local v29 = 1
    local v30 = 0.2

    while true do
        _TextButton.TextColor3 = v28[v29]
        v29 = v29 % #v28 + 1

        wait(v30)
    end
end

coroutine.wrap(v31)()

_TextButton.Parent = _Frame
_TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.BackgroundTransparency = 5
_TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.BorderSizePixel = 0
_TextButton.Position = UDim2.new(0.0792079195, 0, 0.18571429, 0)
_TextButton.Size = UDim2.new(0, 170, 0, 44)
_TextButton.Font = Enum.Font.SourceSansSemibold
_TextButton.Text = 'Toggle Camlock'
_TextButton.TextScaled = true
_TextButton.TextSize = 11
_TextButton.TextWrapped = true

local u32 = true

_TextButton.MouseButton1Click:Connect(function()
    u32 = not u32

    if u32 then
        _TextButton.Text = 'Vascal OFF'
        u4 = false
        u18 = nil
    else
        _TextButton.Text = 'Vascal ON'
        u4 = true
        u18 = FindNearestEnemy()
    end
end)

_UICorner2.Parent = _TextButton

_RunService.Heartbeat:Connect(function()
    if u6 and u18 then
        local _Humanoid = u18.Parent:FindFirstChild('Humanoid')
        local _Character2 = _LocalPlayer.Character

        if _Character2 then
            _Character2 = _LocalPlayer.Character:FindFirstChildOfClass('Tool')
        end
        if _Humanoid and (_Character2 and _Character2.Name ~= 'Lock Tool') then
            local v35 = _Humanoid:GetState()

            if v35 == Enum.HumanoidStateType.Jumping or v35 == Enum.HumanoidStateType.Freefall then
                task.wait(0.3)
                _Character2:Activate()
            end
        end
    end
end)

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Parent = _Frame
_TextButton2.BackgroundTransparency = 0
_TextButton2.BackgroundColor3 = Color3.fromRGB(0, 0, 255)
_TextButton2.Size = UDim2.new(0, 120, 0, 30)
_TextButton2.Position = UDim2.new(0.1, 0, 0.7, 0)
_TextButton2.Font = Enum.Font.SourceSansSemibold
_TextButton2.TextScaled = true
_TextButton2.TextWrapped = true
_TextButton2.Text = 'Auto Air: OFF'

_TextButton2.MouseButton1Click:Connect(function()
    u6 = not u6
    _TextButton2.Text = u6 and 'Auto Air: ON' or 'Auto Air: OFF'
end)
task.spawn(function()
    local v37 = {
        Color3.fromRGB(255, 0, 0),
        Color3.fromRGB(255, 127, 0),
        Color3.fromRGB(255, 255, 0),
        Color3.fromRGB(0, 255, 0),
        Color3.fromRGB(0, 0, 255),
        Color3.fromRGB(75, 0, 130),
        Color3.fromRGB(148, 0, 211),
    }

    while true do
        local v38, v39, v40 = ipairs(v37)

        while true do
            local v41

            v40, v41 = v38(v39, v40)

            if v40 == nil then
                break
            end

            _TextButton2.TextColor3 = v41

            task.wait(0.1)
        end
    end
end)
game:GetService('UserInputService').InputBegan:Connect(function(p42, p43)
    if not p43 then
        if p42.KeyCode == Enum.KeyCode.Q then
            u32 = not u32

            if u32 then
                _TextButton.Text = 'Vascal OFF'
                u4 = false
                u18 = nil
            else
                _TextButton.Text = 'Vascal ON'
                u4 = true
                u18 = FindNearestEnemy()
            end
        end
        if p42.KeyCode == Enum.KeyCode.V then
            u6 = not u6
            _TextButton2.Text = u6 and 'Auto Air: ON' or 'Auto Air: OFF'
        end
    end
end)
loadstring(game:HttpGet('https://raw.githubusercontent.com/Kinlei/Dynissimo/main/Scripts/AkaliNotif.lua'))().Notify({
    Description = 'For pc the keybind is Auto air = V Camlock = Q',
    Title = 'Vascal v2 and V3 is on my discord',
    Duration = 10,
})

mouse = game.Players.LocalPlayer:GetMouse()

setclipboard('https://discord.gg/grNAPVwa')
