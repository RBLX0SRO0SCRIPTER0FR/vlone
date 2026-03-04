
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _CoreGui = game:GetService('CoreGui')
local _LocalPlayer = _Players.LocalPlayer
local _CurrentCamera = workspace.CurrentCamera
local u8 = false
local u9 = nil

local function u12(p10)
    if not (p10 and p10.Character and p10.Character:FindFirstChild('HumanoidRootPart')) then
        return false
    end

    local _HumanoidRootPart = p10.Character.HumanoidRootPart

    return (_HumanoidRootPart.Velocity.Y < -70 or _HumanoidRootPart.Velocity.Y > 70) and true or ((_HumanoidRootPart.Velocity.X > 50 or _HumanoidRootPart.Velocity.X < -50) and true or ((_HumanoidRootPart.Velocity.Z > 50 or _HumanoidRootPart.Velocity.Z < -50) and true or (_HumanoidRootPart.Velocity.Magnitude > 200 and true or (_HumanoidRootPart.Velocity.Magnitude > 450 or _HumanoidRootPart.Velocity.Magnitude < -450))))
end
local function u24()
    local _huge = math.huge
    local v14 = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
    local v15 = _Players
    local v16, v17, v18 = pairs(v15:GetPlayers())
    local v19 = nil

    while true do
        local v20

        v18, v20 = v16(v17, v18)

        if v18 == nil then
            break
        end
        if v20 ~= _LocalPlayer and v20.Character and v20.Character:FindFirstChild(getgenv().Elon.Camlock.Hit) then
            local v21, v22 = _CurrentCamera:WorldToScreenPoint(v20.Character[getgenv().Elon.Camlock.Hit].Position)

            if v22 then
                local _Magnitude = (Vector2.new(v21.X, v21.Y) - v14).Magnitude

                if _Magnitude < _huge then
                    if _Magnitude <= getgenv().Elon.Camlock.Fov.Radius * 3.067 then
                        v19 = v20
                        _huge = _Magnitude
                    end
                end
            end
        end
    end

    return v19
end
local function u33(p25)
    if not (p25 and p25.Character and p25.Character:FindFirstChild(getgenv().Elon.Camlock.Hit)) then
        return nil
    end

    local v26 = p25.Character[getgenv().Elon.Camlock.Hit]
    local v27, v28

    if u12(p25) then
        local _Character = p25.Character
        local _Humanoid = _Character:FindFirstChildOfClass('Humanoid')

        if _Humanoid then
            v27 = _Humanoid.MoveDirection * _Humanoid.WalkSpeed
            v28 = _Character.HumanoidRootPart.Position
        else
            v28 = v26.Position
            v27 = v26.Velocity
        end
    else
        v28 = v26.Position
        v27 = v26.Velocity
    end

    local _Humanoid2 = p25.Character:FindFirstChildOfClass('Humanoid')
    local v32

    if _Humanoid2 and (_Humanoid2:GetState() == Enum.HumanoidStateType.Jumping or _Humanoid2:GetState() == Enum.HumanoidStateType.Freefall) then
        v32 = getgenv().Elon.Camlock.Prediction.Vertical
    else
        v32 = getgenv().Elon.Camlock.Prediction.Horizontal
    end

    return v28 + v27 * v32
end
local function u39()
    local v34 = _ReplicatedStorage
    local v35, v36, v37 = pairs(v34:GetChildren())

    while true do
        local v38

        v37, v38 = v35(v36, v37)

        if v37 == nil then
            break
        end
        if v38.Name == 'MainEvent' or (v38.Name == 'Bullets' or (v38.Name == '.gg/untitledhood' or (v38.Name == 'Remote' or (v38.Name == 'MAINEVENT' or v38.Name == '.gg/flamehood')))) then
            return v38
        end
    end
end
local function u41()
    local _PlaceId = game.PlaceId

    return (_PlaceId == 2788229376 or (_PlaceId == 4106313503 or (_PlaceId == 11143225577 or (_PlaceId == 17319408836 or _PlaceId == 18110728826)))) and 'UpdateMousePos' or ((_PlaceId == 5602055394 or _PlaceId == 7951883376) and 'MousePos' or ((_PlaceId == 10100958808 or (_PlaceId == 12645617354 or (_PlaceId == 14171242539 or (_PlaceId == 14412436145 or (_PlaceId == 14412355918 or (_PlaceId == 14413720089 or (_PlaceId == 17403265390 or (_PlaceId == 17403166075 or (_PlaceId == 17403262882 or (_PlaceId == 15186202290 or _PlaceId == 15763494605)))))))))) and 'MOUSE' or (_PlaceId == 9825515356 and 'MousePosUpdate' or (_PlaceId == 15166543806 and 'MoonUpdateMousePos' or ((_PlaceId == 16033173781 or _PlaceId == 7213786345) and 'UpdateMousePosI' or 'UpdateMousePos')))))
end

_RunService.RenderStepped:Connect(function()
    local v42 = u8 and (u9 and u9.Character) and (u9.Character:FindFirstChild(getgenv().Elon.Camlock.Hit) and u33(u9))

    if v42 then
        local v43 = v42 + Vector3.new(0, getgenv().Elon.Camlock.Offset.Vertical, 0)

        if getgenv().Elon.Camlock.Smoothness.Enabled then
            _CurrentCamera.CFrame = _CurrentCamera.CFrame:Lerp(CFrame.new(_CurrentCamera.CFrame.Position, v43), getgenv().Elon.Camlock.Smoothness.Amount)
        else
            _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, v43)
        end

        local v44 = u39()

        if v44 then
            v44:FireServer(u41(), v42)
        end
    end
end)

local function v49(p45)
    p45.ChildAdded:Connect(function(p46)
        if p46:IsA('Tool') then
            p46.Activated:Connect(function()
                if u8 and (u9 and u9.Character) and u9.Character:FindFirstChild(getgenv().Elon.Camlock.Hit) then
                    local v47 = u33(u9)
                    local v48 = v47 and u39()

                    if v48 then
                        v48:FireServer(u41(), v47)
                    end
                end
            end)
        end
    end)
end

_LocalPlayer.CharacterAdded:Connect(v49)

if _LocalPlayer.Character then
    v49(_LocalPlayer.Character)
end

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = _CoreGui
_ScreenGui.ResetOnSpawn = false
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;

(function(p51, p52, p53)
    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(0, 150, 0, 50)
    _TextButton.Position = p52
    _TextButton.Text = p51
    _TextButton.Parent = _ScreenGui
    _TextButton.BorderSizePixel = 0
    _TextButton.Font = Enum.Font.Arcade
    _TextButton.TextColor3 = Color3.new(1, 1, 1)
    _TextButton.TextSize = 16
    _TextButton.AutoButtonColor = false

    local _UIGradient = Instance.new('UIGradient')

    _UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 139)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
    })
    _UIGradient.Parent = _TextButton

    local _UICorner = Instance.new('UICorner')

    _UICorner.CornerRadius = UDim.new(0, 8)
    _UICorner.Parent = _TextButton

    local _Frame = Instance.new('Frame')

    _Frame.Size = UDim2.new(1, 6, 1, 6)
    _Frame.Position = UDim2.new(0, -3, 0, -3)
    _Frame.BackgroundColor3 = Color3.new(0, 0, 0)
    _Frame.BackgroundTransparency = 0.7
    _Frame.ZIndex = -1
    _Frame.Parent = _TextButton

    local _UICorner2 = Instance.new('UICorner')

    _UICorner2.CornerRadius = UDim.new(0, 8)
    _UICorner2.Parent = _Frame

    _TextButton.MouseButton1Click:Connect(p53)

    local u59 = nil
    local u60 = nil

    _TextButton.InputBegan:Connect(function(p61)
        if p61.UserInputType == Enum.UserInputType.Touch or p61.UserInputType == Enum.UserInputType.MouseButton1 then
            u59 = p61.Position
            u60 = _TextButton.Position

            p61.Changed:Connect(function()
                if p61.UserInputState == Enum.UserInputState.End then
                    u59 = nil
                end
            end)
        end
    end)
    _TextButton.InputChanged:Connect(function(p62)
        if (p62.UserInputType == Enum.UserInputType.Touch or p62.UserInputType == Enum.UserInputType.MouseMovement) and u59 then
            local v63 = p62.Position - u59

            _TextButton.Position = UDim2.new(u60.X.Scale, u60.X.Offset + v63.X, u60.Y.Scale, u60.Y.Offset + v63.Y)
        end
    end)

    return _TextButton
end)('eloncc', UDim2.new(0.5, -50, 0, 10), function()
    u8 = not u8

    if u8 then
        u9 = u24()
    else
        u9 = nil
    end
end)

local _Circle = Drawing.new('Circle')

_Circle.Thickness = 1
_Circle.NumSides = 50
_Circle.Filled = false

local _Line = Drawing.new('Line')

_Line.Thickness = 1

_RunService.RenderStepped:Connect(function()
    _Circle.Visible = getgenv().Elon.Camlock.Fov.Visible
    _Circle.Radius = getgenv().Elon.Camlock.Fov.Radius * 3.067
    _Circle.Color = getgenv().Elon.Camlock.Fov.Color

    if u8 and (getgenv().Elon.Camlock.Fov.Stick and (u9 and u9.Character)) and u9.Character:FindFirstChild(getgenv().Elon.Camlock.Hit) then
        local v66, v67 = _CurrentCamera:WorldToViewportPoint(u9.Character[getgenv().Elon.Camlock.Hit].Position)

        if v67 then
            _Circle.Position = Vector2.new(v66.X, v66.Y)
        else
            _Circle.Position = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
        end
    else
        _Circle.Position = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
    end
    if u8 and (u9 and u9.Character) and (u9.Character:FindFirstChild(getgenv().Elon.Camlock.Hit) and getgenv().Elon.Camlock.Tracer.Visible) then
        local v68, v69 = _CurrentCamera:WorldToViewportPoint(u9.Character[getgenv().Elon.Camlock.Hit].Position)

        if v69 then
            _Line.From = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
            _Line.To = Vector2.new(v68.X, v68.Y)
            _Line.Color = getgenv().Elon.Camlock.Tracer.Color
            _Line.Visible = true
        else
            _Line.Visible = false
        end
    else
        _Line.Visible = false
    end
end)
_UserInputService.InputBegan:Connect(function(p70, p71)
    if not p71 then
        if p70.KeyCode == getgenv().Elon.Camlock.Keybind then
            u8 = not u8

            if u8 then
                u9 = u24()
            else
                u9 = nil
            end
        end
    end
end)
