
local _ = game:GetService('Players').LocalPlayer
local _ScreenGui = Instance.new('ScreenGui', game:GetService('CoreGui'))

_ScreenGui.Name = 'LoadingScreen'

local _Frame = Instance.new('Frame', _ScreenGui)

_Frame.Size = UDim2.new(1, 0, 1, 0)
_Frame.Position = UDim2.new(0, 0, 0, 0)
_Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_Frame.BorderSizePixel = 0

local _TextLabel = Instance.new('TextLabel', _Frame)

_TextLabel.Size = UDim2.new(0, 300, 0, 50)
_TextLabel.Position = UDim2.new(0.5, -150, 0.5, -25)
_TextLabel.Text = 'Made by usbkillerx'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextSize = 30
_TextLabel.BackgroundTransparency = 1
_TextLabel.TextStrokeTransparency = 0.8
_TextLabel.Font = Enum.Font.SourceSansBold

wait(3)
_ScreenGui:Destroy()

local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _LocalPlayer = _Players.LocalPlayer
local _CurrentCamera = workspace.CurrentCamera
local u9 = false
local u10 = {}
local u11 = 120
local u12 = 5
local _MouseButton2 = Enum.UserInputType.MouseButton2
local _ScreenGui2 = Instance.new('ScreenGui', game:GetService('CoreGui'))

_ScreenGui2.Name = 'AimbotESP_GUI'

local _Frame2 = Instance.new('Frame', _ScreenGui2)

_Frame2.Position = UDim2.new(0, 100, 0, 100)
_Frame2.Size = UDim2.new(0, 250, 0, 140)
_Frame2.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_Frame2.BorderSizePixel = 0
_Frame2.Visible = true

local _TextLabel2 = Instance.new('TextLabel', _Frame2)

_TextLabel2.Size = UDim2.new(1, 0, 0, 20)
_TextLabel2.Position = UDim2.new(0, 0, 0, -20)
_TextLabel2.Text = 'Made by usbkillerx'
_TextLabel2.TextColor3 = Color3.new(1, 1, 1)
_TextLabel2.BackgroundTransparency = 1

local _TextLabel3 = Instance.new('TextLabel', _Frame2)

_TextLabel3.Size = UDim2.new(1, 0, 0, 20)
_TextLabel3.Position = UDim2.new(0, 0, 0, 0)
_TextLabel3.Text = 'Smoothing: 5'
_TextLabel3.TextColor3 = Color3.new(1, 1, 1)
_TextLabel3.BackgroundTransparency = 1

local _TextButton = Instance.new('TextButton', _Frame2)

_TextButton.Size = UDim2.new(1, -20, 0, 20)
_TextButton.Position = UDim2.new(0, 10, 0, 20)
_TextButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
_TextButton.Text = ''

local _TextLabel4 = Instance.new('TextLabel', _Frame2)

_TextLabel4.Size = UDim2.new(1, 0, 0, 20)
_TextLabel4.Position = UDim2.new(0, 0, 0, 40)
_TextLabel4.Text = 'Aimbot Key: RightMouse'
_TextLabel4.TextColor3 = Color3.new(1, 1, 1)
_TextLabel4.BackgroundTransparency = 1

local _TextLabel5 = Instance.new('TextLabel', _Frame2)

_TextLabel5.Size = UDim2.new(1, 0, 0, 20)
_TextLabel5.Position = UDim2.new(0, 0, 0, 60)
_TextLabel5.Text = 'FOV Radius: 150'
_TextLabel5.TextColor3 = Color3.new(1, 1, 1)
_TextLabel5.BackgroundTransparency = 1

local _TextButton2 = Instance.new('TextButton', _Frame2)

_TextButton2.Size = UDim2.new(1, -20, 0, 20)
_TextButton2.Position = UDim2.new(0, 10, 0, 80)
_TextButton2.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
_TextButton2.Text = ''

local u22 = false
local u23 = false

_TextButton.MouseButton1Down:Connect(function()
    u22 = true
end)
_TextButton2.MouseButton1Down:Connect(function()
    u23 = true
end)
_UserInputService.InputEnded:Connect(function(p24)
    if p24.UserInputType == Enum.UserInputType.MouseButton1 then
        u22 = false
        u23 = false
    end
end)
_RunService.RenderStepped:Connect(function()
    if u22 then
        local _X = _UserInputService:GetMouseLocation().X
        local v26 = math.clamp(_X - _TextButton.AbsolutePosition.X, 0, _TextButton.AbsoluteSize.X) / _TextButton.AbsoluteSize.X

        u12 = math.floor(v26 * 10)
        _TextLabel3.Text = 'Smoothing: ' .. u12
    end
    if u23 then
        local _X2 = _UserInputService:GetMouseLocation().X
        local v28 = math.clamp(_X2 - _TextButton2.AbsolutePosition.X, 0, _TextButton2.AbsoluteSize.X) / _TextButton2.AbsoluteSize.X

        u11 = math.floor(v28 * 500)
        _TextLabel5.Text = 'FOV Radius: ' .. u11
        fovCircle.Radius = u11
    end
end)
_Frame2.InputBegan:Connect(function(p29)
    if p29.UserInputType == Enum.UserInputType.Keyboard or (p29.UserInputType == Enum.UserInputType.MouseButton1 or p29.UserInputType == Enum.UserInputType.MouseButton2) then
        _MouseButton2 = p29.UserInputType == Enum.UserInputType.Keyboard and p29.KeyCode or p29.UserInputType
        _TextLabel4.Text = 'Aimbot Key: ' .. tostring(_MouseButton2):gsub('Enum.KeyCode.', ''):gsub('Enum.UserInputType.', '')
    end
end)
_UserInputService.InputBegan:Connect(function(p30)
    if p30.KeyCode == Enum.KeyCode.RightShift then
        _Frame2.Visible = not _Frame2.Visible
    end
end)

local _Circle = Drawing.new('Circle')

_Circle.Thickness = 1
_Circle.NumSides = 100
_Circle.Filled = false
_Circle.Transparency = 1
_Circle.Color = Color3.fromRGB(255, 0, 0)
_Circle.Visible = true
_Circle.Radius = u11

local function u37(p32)
    if not u10[p32] then
        local _Square = Drawing.new('Square')

        _Square.Color = Color3.fromRGB(255, 0, 0)
        _Square.Thickness = 2
        _Square.Filled = false
        _Square.Transparency = 1
        _Square.Visible = false

        local _Text = Drawing.new('Text')

        _Text.Size = 14
        _Text.Color = Color3.new(1, 1, 1)
        _Text.Center = true
        _Text.Outline = true
        _Text.Font = 2
        _Text.Visible = false

        local _Text2 = Drawing.new('Text')

        _Text2.Size = 14
        _Text2.Color = Color3.new(1, 0, 0)
        _Text2.Outline = true
        _Text2.Font = 2
        _Text2.Visible = false

        local _Text3 = Drawing.new('Text')

        _Text3.Size = 14
        _Text3.Color = Color3.new(0, 1, 0)
        _Text3.Outline = true
        _Text3.Font = 2
        _Text3.Visible = false
        u10[p32] = {
            Box = _Square,
            Name = _Text,
            Health = _Text2,
            Distance = _Text3,
        }
    end
end
local function u43(p38)
    if u10[p38] then
        local v39, v40, v41 = pairs(u10[p38])

        while true do
            local v42

            v41, v42 = v39(v40, v41)

            if v41 == nil then
                break
            end
            if v42.Remove then
                v42:Remove()
            end
        end

        u10[p38] = nil
    end
end
local function u57()
    local _huge = math.huge
    local v45 = _UserInputService:GetMouseLocation()
    local v46 = _Players
    local v47, v48, v49 = pairs(v46:GetPlayers())
    local v50 = nil

    while true do
        local v51

        v49, v51 = v47(v48, v49)

        if v49 == nil then
            break
        end
        if v51 ~= _LocalPlayer and v51.Character and (v51.Character:FindFirstChild('Head') and v51.Character:FindFirstChildOfClass('Humanoid')) then
            local _Head = v51.Character.Head
            local _Humanoid = v51.Character:FindFirstChildOfClass('Humanoid')

            if _Humanoid and _Humanoid.Health > 0 then
                local v54, v55 = _CurrentCamera:WorldToViewportPoint(_Head.Position)

                if v55 then
                    local _Magnitude = (Vector2.new(v54.X, v54.Y) - v45).Magnitude

                    if _Magnitude < _huge then
                        if _Magnitude <= u11 then
                            v50 = _Head
                            _huge = _Magnitude
                        end
                    end
                end
            end
        end
    end

    return v50
end
local function u63(p58)
    local v59 = _CurrentCamera:WorldToViewportPoint(p58.Position)
    local v60 = _UserInputService:GetMouseLocation()
    local v61 = (v59.X - v60.X) / (u12 == 0 and 0.1 or u12)
    local v62 = (v59.Y - v60.Y) / (u12 == 0 and 0.1 or u12)

    mousemoverel(v61, v62)
end

_UserInputService.InputBegan:Connect(function(p64, p65)
    if not p65 and (p64.KeyCode == _MouseButton2 or p64.UserInputType == _MouseButton2) then
        u9 = true
    end
end)
_UserInputService.InputEnded:Connect(function(p66, p67)
    if not p67 and (p66.KeyCode == _MouseButton2 or p66.UserInputType == _MouseButton2) then
        u9 = false
    end
end)
_RunService.RenderStepped:Connect(function()
    _Circle.Position = _UserInputService:GetMouseLocation()

    local v68 = _Players
    local v69, v70, v71 = ipairs(v68:GetPlayers())

    while true do
        local v72

        v71, v72 = v69(v70, v71)

        if v71 == nil then
            break
        end
        if v72 == _LocalPlayer or not v72.Character or not (v72.Character:FindFirstChild('HumanoidRootPart') and v72.Character:FindFirstChild('Head')) then
            u43(v72)
        else
            local _HumanoidRootPart = v72.Character.HumanoidRootPart
            local _Head2 = v72.Character.Head
            local _Humanoid2 = v72.Character:FindFirstChildOfClass('Humanoid')

            if _Humanoid2 and _Humanoid2.Health > 0 then
                u37(v72)

                local v76 = u10[v72]
                local v77, v78 = _CurrentCamera:WorldToViewportPoint(_HumanoidRootPart.Position)

                if v78 then
                    local v79 = (_CurrentCamera.CFrame.Position - _HumanoidRootPart.Position).Magnitude / 25
                    local v80 = (_Head2.Size.X + _HumanoidRootPart.Size.X) / v79
                    local v81 = (_Head2.Size.Y + _HumanoidRootPart.Size.Y) / v79

                    v76.Box.Size = Vector2.new(v80, v81)
                    v76.Box.Position = Vector2.new(v77.X - v80 / 2, v77.Y - v81 / 2)
                    v76.Box.Visible = true
                    v76.Name.Text = v72.Name
                    v76.Name.Position = Vector2.new(v77.X, v77.Y - v81 / 2 - 15)
                    v76.Name.Visible = true
                    v76.Health.Text = 'HP: ' .. math.floor(_Humanoid2.Health)
                    v76.Health.Position = Vector2.new(v77.X + v80 / 2 + 15, v77.Y)
                    v76.Health.Visible = true

                    local _Magnitude2 = (_CurrentCamera.CFrame.Position - _HumanoidRootPart.Position).Magnitude

                    v76.Distance.Text = 'Dist: ' .. math.floor(_Magnitude2)
                    v76.Distance.Position = Vector2.new(v77.X - v80 / 2 - 70, v77.Y)
                    v76.Distance.Visible = true
                else
                    v76.Box.Visible = false
                    v76.Name.Visible = false
                    v76.Health.Visible = false
                    v76.Distance.Visible = false
                end
            else
                u43(v72)
            end
        end
    end

    local v83 = u9 and u57()

    if v83 then
        u63(v83)
    end
end)
_Players.PlayerRemoving:Connect(u43)
