
local _Players = game:GetService('Players')
local _Workspace = game:GetService('Workspace')
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _CurrentCamera = _Workspace.CurrentCamera
local _LocalPlayer = _Players.LocalPlayer
local v7 = _LocalPlayer
local u8 = _LocalPlayer.GetMouse(v7)
local u9 = {
    Enabled = true,
    ShowFOV = true,
    FOV = 130,
    Prediction = 0.13,
    WallCheck = true,
    AimPart = 'Head',
    DynamicFOV = false,
    ToggleKey = Enum.KeyCode.LeftAlt,
}
local _Circle = Drawing.new('Circle')

_Circle.Radius = u9.FOV
_Circle.Filled = false
_Circle.Thickness = 2
_Circle.NumSides = 100
_Circle.Visible = u9.ShowFOV
_Circle.Position = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)

task.spawn(function()
    local v11 = 0

    while task.wait() do
        v11 = (v11 + 0.005) % 1
        _Circle.Color = Color3.fromHSV(v11, 1, 1)
    end
end)

local function u27()
    local _FOV = u9.FOV
    local v13 = _Players
    local v14, v15, v16 = ipairs(v13:GetPlayers())
    local v17 = nil

    while true do
        local v18

        v16, v18 = v14(v15, v16)

        if v16 == nil then
            break
        end
        if v18 ~= _LocalPlayer and v18.Character then
            local v19

            if u9.AimPart ~= 'Torso' then
                v19 = v18.Character:FindFirstChild(u9.AimPart)
            else
                v19 = v18.Character:FindFirstChild('Torso') or v18.Character:FindFirstChild('UpperTorso')
            end
            if v19 then
                local v20, v21 = _CurrentCamera:WorldToViewportPoint(v19.Position)

                if v21 then
                    local _Magnitude = (Vector2.new(u8.X, u8.Y) - Vector2.new(v20.X, v20.Y)).Magnitude

                    if _Magnitude < _FOV then
                        if u9.WallCheck then
                            local _Position = _CurrentCamera.CFrame.Position
                            local v24 = (v19.Position - _Position).Unit * 500
                            local v25 = {
                                _LocalPlayer.Character,
                                _CurrentCamera,
                            }
                            local v26 = _Workspace:FindPartOnRayWithIgnoreList(Ray.new(_Position, v24), v25)

                            if not v26 or v26:IsDescendantOf(v18.Character) then
                                v17 = v18
                                _FOV = _Magnitude
                            end
                        else
                            v17 = v18
                            _FOV = _Magnitude
                        end
                    end
                end
            end
        end
    end

    return v17
end

local v28 = getrawmetatable(game)

setreadonly(v28, false)

local ___index = v28.__index

function v28.__index(p30, p31)
    if p30 == u8 and (p31 == 'Hit' and u9.Enabled) then
        local v32 = u27()

        if v32 and v32.Character then
            local v33

            if u9.AimPart ~= 'Torso' then
                v33 = v32.Character:FindFirstChild(u9.AimPart)
            else
                v33 = v32.Character:FindFirstChild('Torso') or v32.Character:FindFirstChild('UpperTorso')
            end
            if v33 then
                return CFrame.new(v33.Position + v33.Velocity * u9.Prediction)
            end
        end
    end

    return ___index(p30, p31)
end

_RunService.RenderStepped:Connect(function()
    _Circle.Position = u9.DynamicFOV and Vector2.new(u8.X, u8.Y) or Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
    _Circle.Radius = u9.FOV
    _Circle.Visible = u9.ShowFOV
end)

local _ScreenGui = Instance.new('ScreenGui', game.CoreGui)

_ScreenGui.Name = 'SilentAimGUI'

local _Frame = Instance.new('Frame', _ScreenGui)

_Frame.Size = UDim2.new(0, 350, 0, 420)
_Frame.Position = UDim2.new(0, 50, 0, 100)
_Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_Frame.BorderSizePixel = 0
_Frame.Active = true
_Frame.Draggable = true

local _TextLabel = Instance.new('TextLabel', _Frame)

_TextLabel.Size = UDim2.new(1, 0, 0, 35)
_TextLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
_TextLabel.TextColor3 = Color3.new(1, 1, 1)
_TextLabel.Text = 'Silent Aim Menu'
_TextLabel.Font = Enum.Font.SourceSansBold
_TextLabel.TextSize = 20
_TextLabel.TextXAlignment = Enum.TextXAlignment.Center

local _UIListLayout = Instance.new('UIListLayout', _Frame)

_UIListLayout.Padding = UDim.new(0, 6)
_UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
_UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
_UIListLayout.FillDirection = Enum.FillDirection.Vertical
_UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

local _UIPadding = Instance.new('UIPadding', _Frame)

_UIPadding.PaddingTop = UDim.new(0, 5)
_UIPadding.PaddingLeft = UDim.new(0, 8)
_UIPadding.PaddingRight = UDim.new(0, 8)

local function v43(p39, p40, p41)
    local _TextButton = Instance.new('TextButton', _Frame)

    _TextButton.Size = UDim2.new(0.95, 0, 0, 30)
    _TextButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    _TextButton.TextColor3 = Color3.new(1, 1, 1)
    _TextButton.Font = Enum.Font.SourceSans
    _TextButton.TextSize = 16
    _TextButton.Text = p39 .. ': ' .. tostring(p40)

    _TextButton.MouseButton1Click:Connect(function()
        p40 = not p40
        _TextButton.Text = p39 .. ': ' .. tostring(p40)

        p41(p40)
    end)
end
local function v50(p44, p45, p46)
    local _TextLabel2 = Instance.new('TextLabel', _Frame)

    _TextLabel2.Size = UDim2.new(0.95, 0, 0, 20)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.TextColor3 = Color3.new(1, 1, 1)
    _TextLabel2.Font = Enum.Font.SourceSans
    _TextLabel2.TextSize = 14
    _TextLabel2.Text = p44
    _TextLabel2.TextXAlignment = Enum.TextXAlignment.Center

    local _TextBox = Instance.new('TextBox', _Frame)

    _TextBox.Size = UDim2.new(0.95, 0, 0, 30)
    _TextBox.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    _TextBox.TextColor3 = Color3.new(1, 1, 1)
    _TextBox.Text = tostring(p45)
    _TextBox.Font = Enum.Font.SourceSans
    _TextBox.TextSize = 14

    _TextBox.FocusLost:Connect(function()
        local v49 = tonumber(_TextBox.Text)

        if v49 then
            p46(v49)
        end
    end)
end
local function v58(p51, p52, p53, p54)
    local _TextLabel3 = Instance.new('TextLabel', _Frame)

    _TextLabel3.Size = UDim2.new(0.95, 0, 0, 20)
    _TextLabel3.BackgroundTransparency = 1
    _TextLabel3.TextColor3 = Color3.new(1, 1, 1)
    _TextLabel3.Font = Enum.Font.SourceSans
    _TextLabel3.TextSize = 14
    _TextLabel3.Text = p51
    _TextLabel3.TextXAlignment = Enum.TextXAlignment.Center

    local _TextButton2 = Instance.new('TextButton', _Frame)

    _TextButton2.Size = UDim2.new(0.95, 0, 0, 30)
    _TextButton2.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    _TextButton2.TextColor3 = Color3.new(1, 1, 1)
    _TextButton2.Font = Enum.Font.SourceSans
    _TextButton2.TextSize = 14
    _TextButton2.Text = p53

    _TextButton2.MouseButton1Click:Connect(function()
        local v57 = p52[table.find(p52, _TextButton2.Text) % #p52 + 1]

        _TextButton2.Text = v57

        p54(v57)
    end)
end

v43('Silent Aim', u9.Enabled, function(p59)
    u9.Enabled = p59
end)
v43('Show FOV', u9.ShowFOV, function(p60)
    u9.ShowFOV = p60
end)
v43('WallCheck', u9.WallCheck, function(p61)
    u9.WallCheck = p61
end)
v43('Dynamic FOV Follow Mouse', u9.DynamicFOV, function(p62)
    u9.DynamicFOV = p62
end)
v50('FOV Size', u9.FOV, function(p63)
    u9.FOV = p63
end)
v50('Prediction', u9.Prediction, function(p64)
    u9.Prediction = p64
end)
v58('Aim Part', {
    'Head',
    'Torso',
}, u9.AimPart, function(p65)
    u9.AimPart = p65
end)
_UserInputService.InputBegan:Connect(function(p66, p67)
    if not p67 and p66.KeyCode == u9.ToggleKey then
        _Frame.Visible = not _Frame.Visible
    end
end)

local _TextLabel4 = Instance.new('TextLabel', _ScreenGui)

_TextLabel4.Size = UDim2.new(0, 200, 0, 24)
_TextLabel4.Position = UDim2.new(0, 10, 0, 10)
_TextLabel4.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
_TextLabel4.TextColor3 = Color3.fromRGB(0, 120, 255)
_TextLabel4.TextStrokeTransparency = 0.8
_TextLabel4.Text = '#1 best streamable'
_TextLabel4.TextSize = 16
_TextLabel4.Font = Enum.Font.SourceSansBold
_TextLabel4.BackgroundTransparency = 0.4
_TextLabel4.BorderSizePixel = 0
_TextLabel4.Active = true
_TextLabel4.Draggable = true

print('\u{2705} Silent Aim completado con soporte para Head y Torso.')
