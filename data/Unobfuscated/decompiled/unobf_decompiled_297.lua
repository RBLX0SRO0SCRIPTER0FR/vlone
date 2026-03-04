
local _LocalPlayer = game:GetService('Players').LocalPlayer
local u2 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()

u2.Archivable = true

local u3 = u2:Clone()
local _Part = Instance.new('Part', workspace)

_Part.Anchored = true
_Part.Size = Vector3.new(200, 1, 200)
_Part.CFrame = CFrame.new(0, -700, 0)
_Part.CanCollide = true
u3.Parent = workspace
u3:WaitForChild('HumanoidRootPart').CFrame = _Part.CFrame * CFrame.new(0, 5, 0)

local v5, v6, v7 = pairs(u2:GetChildren())
local u8 = true
local u9 = 'E'
local u10 = false
local u11 = true
local u12 = false

while true do
    local v13, v14 = v5(v6, v7)

    if v13 == nil then
        break
    end

    v7 = v13

    if v14:IsA('LocalScript') then
        local v15 = v14:Clone()

        v15.Disabled = true
        v15.Parent = u3
    end
end

if u8 then
    local v16, v17, v18 = pairs(u3:GetDescendants())

    while true do
        local v19, v20 = v16(v17, v18)

        if v19 == nil then
            break
        end

        v18 = v19

        if v20:IsA('BasePart') then
            v20.Transparency = 0
        end
    end
end

local function u32()
    if u3 then
        u3:Destroy()
    end

    u2 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
    u2.Archivable = true
    u3 = u2:Clone()
    u3.Parent = workspace
    u3:WaitForChild('HumanoidRootPart').CFrame = _Part.CFrame * CFrame.new(0, 5, 0)

    local v21 = u2
    local v22, v23, v24 = pairs(v21:GetChildren())

    while true do
        local v25

        v24, v25 = v22(v23, v24)

        if v24 == nil then
            break
        end
        if v25:IsA('LocalScript') then
            local v26 = v25:Clone()

            v26.Disabled = true
            v26.Parent = u3
        end
    end

    if u8 then
        local v27 = u3
        local v28, v29, v30 = pairs(v27:GetDescendants())

        while true do
            local v31

            v30, v31 = v28(v29, v30)

            if v30 == nil then
                break
            end
            if v31:IsA('BasePart') then
                v31.Transparency = 1
            end
        end
    end
end

_LocalPlayer.CharacterAppearanceLoaded:Connect(u32)

local v33 = u2

u2.WaitForChild(v33, 'Humanoid').Died:Connect(function()
    u10 = false
    u11 = false

    task.wait(2)
    u32()

    u11 = true
end)

local v34 = u3
local u35 = u3.WaitForChild(v34, 'HumanoidRootPart')

game:GetService('RunService').RenderStepped:Connect(function()
    if u35 then
        u35.CFrame = _Part.CFrame * CFrame.new(0, 5, 0)
    end
    if u12 and u3:FindFirstChild('Humanoid') then
        u3.Humanoid:ChangeState(11)
    end
end)

local function u51()
    local _HumanoidRootPart = u2:FindFirstChild('HumanoidRootPart')
    local _HumanoidRootPart2 = u3:FindFirstChild('HumanoidRootPart')

    if _HumanoidRootPart and _HumanoidRootPart2 then
        local _CFrame = _HumanoidRootPart.CFrame

        _HumanoidRootPart.CFrame = _HumanoidRootPart2.CFrame
        _HumanoidRootPart2.CFrame = _CFrame

        if u10 then
            u3.Humanoid:UnequipTools()

            _LocalPlayer.Character = u2

            local v39 = u2

            workspace.CurrentCamera.CameraSubject = v39:FindFirstChildOfClass('Humanoid')
            u35 = _HumanoidRootPart2

            local v40 = u3
            local v41, v42, v43 = pairs(v40:GetChildren())

            while true do
                local v44

                v43, v44 = v41(v42, v43)

                if v43 == nil then
                    break
                end
                if v44:IsA('LocalScript') then
                    v44.Disabled = true
                end
            end

            u10 = false
        else
            u2.Humanoid:UnequipTools()

            _LocalPlayer.Character = u3

            local v45 = u3

            workspace.CurrentCamera.CameraSubject = v45:FindFirstChildOfClass('Humanoid')
            u35 = _HumanoidRootPart

            local v46 = u3
            local v47, v48, v49 = pairs(v46:GetChildren())

            while true do
                local v50

                v49, v50 = v47(v48, v49)

                if v49 == nil then
                    break
                end
                if v50:IsA('LocalScript') then
                    v50.Disabled = false
                end
            end

            u10 = true
        end
    end
end

game:GetService('UserInputService').InputBegan:Connect(function(p52, p53)
    if not p53 then
        local v54 = u9

        if p52.KeyCode.Name:lower() == v54:lower() and (u11 and (u2 and u3)) and (u2:FindFirstChild('HumanoidRootPart') and u3:FindFirstChild('HumanoidRootPart')) then
            u51()
        end
    end
end)

local v55, v56, v57 = pairs(workspace.Plots:GetChildren())
local u58 = u51
local v59 = nil

while true do
    local v60, u61 = v55(v56, v57)

    if v60 == nil then
        u61 = v59

        break
    end

    v57 = v60

    local _PlotSign = u61:FindFirstChild('PlotSign')

    if _PlotSign and _PlotSign:FindFirstChild('SurfaceGui') then
        local _Frame = _PlotSign.SurfaceGui:FindFirstChild('Frame')

        if _Frame and _Frame:FindFirstChild('TextLabel') and _Frame.TextLabel.Text:find(_LocalPlayer.Name) then
            break
        end
    end
end

local _ScreenGui = Instance.new('ScreenGui', _LocalPlayer:WaitForChild('PlayerGui'))

_ScreenGui.Name = 'StealGui'
_ScreenGui.ResetOnSpawn = false

local function v67(p65)
    local _UICorner = Instance.new('UICorner')

    _UICorner.CornerRadius = UDim.new(0, p65)

    return _UICorner
end

local _Frame2 = Instance.new('Frame', _ScreenGui)

_Frame2.Size = UDim2.new(0, 200, 0, 140)
_Frame2.Position = UDim2.new(0.5, -100, 0.5, -70)
_Frame2.BackgroundColor3 = Color3.new()
_Frame2.BorderSizePixel = 2
v67(12).Parent = _Frame2

local _TextLabel = Instance.new('TextLabel', _Frame2)

_TextLabel.Size = UDim2.new(1, 0, 0.25, 0)
_TextLabel.Text = 'Steal | Arbix Hub'
_TextLabel.BackgroundTransparency = 1
_TextLabel.TextColor3 = Color3.new(1, 1, 1)
_TextLabel.Font = Enum.Font.SourceSansBold
_TextLabel.TextScaled = true

local _TextButton = Instance.new('TextButton', _Frame2)

_TextButton.Size = UDim2.new(0.8, 0, 0.3, 0)
_TextButton.Position = UDim2.new(0.1, 0, 0.35, 0)
_TextButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
_TextButton.BorderSizePixel = 2
_TextButton.Text = 'Steal'
_TextButton.TextColor3 = Color3.new(1, 1, 1)
_TextButton.Font = Enum.Font.SourceSansBold
_TextButton.TextScaled = true
v67(12).Parent = _TextButton

local _TextButton2 = Instance.new('TextButton', _Frame2)

_TextButton2.Size = UDim2.new(0.8, 0, 0.3, 0)
_TextButton2.Position = UDim2.new(0.1, 0, 0.7, 0)
_TextButton2.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
_TextButton2.BorderSizePixel = 2
_TextButton2.Text = 'Float'
_TextButton2.TextColor3 = Color3.new(1, 1, 1)
_TextButton2.Font = Enum.Font.SourceSansBold
_TextButton2.TextScaled = true
v67(12).Parent = _TextButton2

local _UserInputService = game:GetService('UserInputService')
local u73 = nil
local u74 = nil
local u75 = nil

_Frame2.InputBegan:Connect(function(p76)
    if p76.UserInputType == Enum.UserInputType.MouseButton1 or p76.UserInputType == Enum.UserInputType.Touch then
        u73 = true
        u75 = p76.Position
        u74 = _Frame2.Position

        p76.Changed:Connect(function()
            if p76.UserInputState == Enum.UserInputState.End then
                u73 = false
            end
        end)
    end
end)
_Frame2.InputChanged:Connect(function(p77)
    if p77.UserInputType == Enum.UserInputType.MouseMovement or p77.UserInputType == Enum.UserInputType.Touch then
        _UserInputService.InputChanged:Connect(function(p78)
            if p78 == p77 and u73 then
                local v79 = p78.Position - u75

                _Frame2.Position = UDim2.new(u74.X.Scale, u74.X.Offset + v79.X, u74.Y.Scale, u74.Y.Offset + v79.Y)
            end
        end)
    end
end)
_TextButton.MouseButton1Click:Connect(function()
    if u11 and (u2 and u3) and (u2:FindFirstChild('HumanoidRootPart') and (u3:FindFirstChild('HumanoidRootPart') and not u10)) then
        u58()
        u58()
        u58()

        for v80 = 3, 0, -1 do
            _TextButton.Text = tostring(v80)

            task.wait(1)
        end

        u58()

        _TextButton.Text = 'Steal'
    end
end)
_TextButton2.MouseButton1Click:Connect(function()
    if u61 then
        if u2 and u2:FindFirstChild('HumanoidRootPart') then
            local _DeliveryHitbox = u61:FindFirstChild('DeliveryHitbox')

            if _DeliveryHitbox then
                local _HumanoidRootPart3 = u2:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart3 then
                    local _BodyVelocity = Instance.new('BodyVelocity')

                    _BodyVelocity.MaxForce = Vector3.new(1, 1, 1) * 100000
                    _BodyVelocity.Velocity = Vector3.zero
                    _BodyVelocity.Parent = _HumanoidRootPart3

                    local u84 = nil

                    u84 = game:GetService('RunService').Heartbeat:Connect(function()
                        if _HumanoidRootPart3 and _HumanoidRootPart3.Parent then
                            local v85 = Vector3.new(_DeliveryHitbox.Position.X, _HumanoidRootPart3.Position.Y, _DeliveryHitbox.Position.Z) - _HumanoidRootPart3.Position

                            if v85.Magnitude > 5 then
                                _BodyVelocity.Velocity = v85.Unit * 45
                            else
                                _BodyVelocity:Destroy()
                                u84:Disconnect()
                            end
                        else
                            u84:Disconnect()
                        end
                    end)
                end
            else
                return
            end
        else
            return
        end
    else
        return
    end
end)
