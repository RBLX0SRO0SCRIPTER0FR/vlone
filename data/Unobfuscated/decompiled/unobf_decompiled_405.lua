
local _Players = game:GetService('Players')
local _UserInputService = game:GetService('UserInputService')
local _RunService = game:GetService('RunService')
local _LocalPlayer = _Players.LocalPlayer
local _CurrentCamera = workspace.CurrentCamera
local u6 = false
local u7 = false
local u8 = false
local _Z = Enum.KeyCode.Z
local _V = Enum.KeyCode.V
local _X = Enum.KeyCode.X
local _J = Enum.KeyCode.J
local u13 = {}
local v14 = Color3.fromRGB(18, 22, 32)
local v15 = Color3.fromRGB(92, 151, 255)
local u16 = Color3.fromRGB(240, 61, 86)
local u17 = Color3.fromRGB(50, 215, 75)

Color3.fromRGB(35, 40, 55)

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'Sw1ftSyncX_AimbotUNI_GUI'
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
_ScreenGui.Parent = game:GetService('CoreGui')

local _Frame = Instance.new('Frame')

_Frame.Name = 'MainFrame'
_Frame.Size = UDim2.new(0, 340, 0, 240)
_Frame.Position = UDim2.new(0, 80, 0, 180)
_Frame.BackgroundColor3 = v14
_Frame.BorderSizePixel = 0
_Frame.Visible = true
_Frame.Parent = _ScreenGui

local _Frame2 = Instance.new('Frame')

_Frame2.Size = UDim2.new(1, 0, 0, 6)
_Frame2.BackgroundColor3 = v15
_Frame2.BorderSizePixel = 0
_Frame2.Parent = _Frame

local _TextButton = Instance.new('TextButton')

_TextButton.Name = 'MinimizeBtn'
_TextButton.Size = UDim2.new(0, 28, 0, 28)
_TextButton.Position = UDim2.new(1, -34, 0, 7)
_TextButton.BackgroundColor3 = u16
_TextButton.Text = '-'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.Font = Enum.Font.GothamBlack
_TextButton.TextSize = 22
_TextButton.BorderSizePixel = 0
_TextButton.AutoButtonColor = true
_TextButton.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Text = 'Sw1ftSyncX | Universal Aimbot'
_TextLabel.Size = UDim2.new(1, 0, 0, 38)
_TextLabel.Position = UDim2.new(0, 0, 0, 7)
_TextLabel.BackgroundTransparency = 1
_TextLabel.TextColor3 = v15
_TextLabel.Font = Enum.Font.GothamBlack
_TextLabel.TextSize = 22
_TextLabel.Parent = _Frame

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Name = 'AimLockBtn'
_TextButton2.Text = 'AimLock (' .. _Z.Name .. '): OFF'
_TextButton2.Size = UDim2.new(1, -36, 0, 42)
_TextButton2.Position = UDim2.new(0, 18, 0, 54)
_TextButton2.BackgroundColor3 = u16
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.TextSize = 18
_TextButton2.BorderSizePixel = 0
_TextButton2.AutoButtonColor = true
_TextButton2.Parent = _Frame

local _TextButton3 = Instance.new('TextButton')

_TextButton3.Name = 'AimAssistBtn'
_TextButton3.Text = 'Aim Assist (' .. _V.Name .. '): OFF'
_TextButton3.Size = UDim2.new(1, -36, 0, 42)
_TextButton3.Position = UDim2.new(0, 18, 0, 102)
_TextButton3.BackgroundColor3 = u16
_TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton3.Font = Enum.Font.GothamBold
_TextButton3.TextSize = 18
_TextButton3.BorderSizePixel = 0
_TextButton3.AutoButtonColor = true
_TextButton3.Parent = _Frame

local _TextButton4 = Instance.new('TextButton')

_TextButton4.Name = 'ESPBtn'
_TextButton4.Text = 'ESP (' .. _X.Name .. '): OFF'
_TextButton4.Size = UDim2.new(1, -36, 0, 42)
_TextButton4.Position = UDim2.new(0, 18, 0, 150)
_TextButton4.BackgroundColor3 = u16
_TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton4.Font = Enum.Font.GothamBold
_TextButton4.TextSize = 18
_TextButton4.BorderSizePixel = 0
_TextButton4.AutoButtonColor = true
_TextButton4.Parent = _Frame

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Text = 'Toggle GUI: [J] | Use os bot\u{f5}es para ativar/desativar'
_TextLabel2.Size = UDim2.new(1, -36, 0, 24)
_TextLabel2.Position = UDim2.new(0, 18, 0, 196)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.TextColor3 = Color3.fromRGB(120, 130, 180)
_TextLabel2.Font = Enum.Font.GothamSemibold
_TextLabel2.TextSize = 13
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel2.Parent = _Frame;

(function(p27)
    local u28 = nil
    local u29 = nil
    local u30 = nil
    local u31 = nil

    p27.Active = true
    p27.Selectable = true

    p27.InputBegan:Connect(function(p32)
        if p32.UserInputType == Enum.UserInputType.MouseButton1 then
            u29 = true
            u31 = p32.Position
            u28 = p27.Position

            p32.Changed:Connect(function()
                if p32.UserInputState == Enum.UserInputState.End then
                    u29 = false
                end
            end)
        end
    end)
    p27.InputChanged:Connect(function(p33)
        if p33.UserInputType == Enum.UserInputType.MouseMovement then
            u30 = p33
        end
    end)
    _UserInputService.InputChanged:Connect(function(p34)
        if p34 == u30 and u29 then
            local v35 = p34.Position - u31

            p27.Position = UDim2.new(u28.X.Scale, u28.X.Offset + v35.X, u28.Y.Scale, u28.Y.Offset + v35.Y)
        end
    end)
end)(_Frame)
_UserInputService.InputBegan:Connect(function(p36, p37)
    if not p37 then
        if p36.KeyCode == _J then
            _Frame.Visible = not _Frame.Visible
        end
    end
end)

local function u47()
    local _huge = math.huge
    local v39 = _Players
    local v40, v41, v42 = ipairs(v39:GetPlayers())
    local v43 = nil

    while true do
        local v44

        v42, v44 = v40(v41, v42)

        if v42 == nil then
            break
        end
        if v44 ~= _LocalPlayer and v44.Character and (v44.Character:FindFirstChild('HumanoidRootPart') and (v44.Character:FindFirstChildOfClass('Humanoid') and v44.Character:FindFirstChildOfClass('Humanoid').Health > 0)) then
            local _, v45 = _CurrentCamera:WorldToViewportPoint(v44.Character.HumanoidRootPart.Position)

            if v45 then
                local _Magnitude = (_CurrentCamera.CFrame.Position - v44.Character.HumanoidRootPart.Position).Magnitude

                if _Magnitude < _huge then
                    v43 = v44
                    _huge = _Magnitude
                end
            end
        end
    end

    return v43
end
local function u51(p48, p49, p50)
    return p48 + (p49 - p48) * p50
end

_RunService.RenderStepped:Connect(function()
    if u6 then
        local v52 = u47()

        if v52 and v52.Character and v52.Character:FindFirstChild('HumanoidRootPart') then
            local _Position = _CurrentCamera.CFrame.Position
            local _Unit = (v52.Character.HumanoidRootPart.Position - _Position).Unit

            _CurrentCamera.CFrame = CFrame.new(_Position, _Position + _Unit)
        end
    elseif u7 then
        local v55 = u47()

        if v55 and v55.Character and v55.Character:FindFirstChild('HumanoidRootPart') then
            local _Position2 = _CurrentCamera.CFrame.Position
            local _Unit2 = (v55.Character.HumanoidRootPart.Position - _Position2).Unit
            local v58 = u51(_CurrentCamera.CFrame.LookVector, _Unit2, 0.12)

            _CurrentCamera.CFrame = CFrame.new(_Position2, _Position2 + v58)
        end
    end
end)
task.spawn(function()
    while not u8 do
        local v59, v60, v61 = pairs(u13)

        while true do
            local v62

            v61, v62 = v59(v60, v61)

            if v61 == nil then
                break
            end
            if v62 and v62.Parent then
                v62:Destroy()
            end

            u13[v61] = nil
        end

        wait(0.1)
    end

    local v63 = _Players
    local v64, v65, v66 = ipairs(v63:GetPlayers())

    while true do
        local v67

        v66, v67 = v64(v65, v66)

        if v66 == nil then
            break
        end
        if v67 ~= _LocalPlayer and v67.Character and (v67.Character:FindFirstChild('HumanoidRootPart') and (not u13[v67] or (not u13[v67].Parent or u13[v67].Adornee ~= v67.Character))) then
            if u13[v67] and u13[v67].Parent then
                u13[v67]:Destroy()
            end

            local _Highlight = Instance.new('Highlight')

            _Highlight.Name = 'RedESP'
            _Highlight.FillColor = Color3.fromRGB(255, 0, 0)
            _Highlight.OutlineColor = Color3.fromRGB(200, 0, 0)
            _Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            _Highlight.FillTransparency = 0.5
            _Highlight.Adornee = v67.Character
            _Highlight.Parent = v67.Character
            u13[v67] = _Highlight
        end
    end

    local v69, v70, v71 = pairs(u13)

    while true do
        local v72

        v71, v72 = v69(v70, v71)

        if v71 == nil then
            break
        end
        if not (v71.Parent and v71.Character and v71.Character:FindFirstChild('HumanoidRootPart')) then
            if v72 and v72.Parent then
                v72:Destroy()
            end

            u13[v71] = nil
        end
    end
end)
_TextButton2.MouseButton1Click:Connect(function()
    u6 = not u6

    if u6 then
        u7 = false
    end

    _TextButton2.Text = 'AimLock (' .. _Z.Name .. '): ' .. (u6 and 'ON' or 'OFF')
    _TextButton2.BackgroundColor3 = u6 and u17 or u16
    _TextButton3.Text = 'Aim Assist (' .. _V.Name .. '): OFF'
    _TextButton3.BackgroundColor3 = u16
end)
_TextButton3.MouseButton1Click:Connect(function()
    u7 = not u7

    if u7 then
        u6 = false
    end

    _TextButton3.Text = 'Aim Assist (' .. _V.Name .. '): ' .. (u7 and 'ON' or 'OFF')
    _TextButton3.BackgroundColor3 = u7 and u17 or u16
    _TextButton2.Text = 'AimLock (' .. _Z.Name .. '): OFF'
    _TextButton2.BackgroundColor3 = u16
end)
_TextButton4.MouseButton1Click:Connect(function()
    u8 = not u8
    _TextButton4.Text = 'ESP (' .. _X.Name .. '): ' .. (u8 and 'ON' or 'OFF')
    _TextButton4.BackgroundColor3 = u8 and u17 or u16
end)
_UserInputService.InputBegan:Connect(function(p73, p74)
    if not p74 then
        if p73.KeyCode ~= _Z then
            if p73.KeyCode ~= _V then
                if p73.KeyCode == _X then
                    u8 = not u8
                    _TextButton4.Text = 'ESP (' .. _X.Name .. '): ' .. (u8 and 'ON' or 'OFF')
                    _TextButton4.BackgroundColor3 = u8 and u17 or u16
                end
            else
                u7 = not u7

                if u7 then
                    u6 = false
                end

                _TextButton3.Text = 'Aim Assist (' .. _V.Name .. '): ' .. (u7 and 'ON' or 'OFF')
                _TextButton3.BackgroundColor3 = u7 and u17 or u16
                _TextButton2.Text = 'AimLock (' .. _Z.Name .. '): OFF'
                _TextButton2.BackgroundColor3 = u16
            end
        else
            u6 = not u6

            if u6 then
                u7 = false
            end

            _TextButton2.Text = 'AimLock (' .. _Z.Name .. '): ' .. (u6 and 'ON' or 'OFF')
            _TextButton2.BackgroundColor3 = u6 and u17 or u16
            _TextButton3.Text = 'Aim Assist (' .. _V.Name .. '): OFF'
            _TextButton3.BackgroundColor3 = u16
        end
    end
end)

_TextButton2.BackgroundColor3 = u16
_TextButton4.BackgroundColor3 = u16
_TextButton3.BackgroundColor3 = u16

local u75 = false
local u76 = UDim2.new(0, 340, 0, 240)
local _Position3 = _Frame.Position
local u78 = UDim2.new(0, 110, 0, 40)
local u79 = UDim2.new(0, _Position3.X.Offset, 0, _Position3.Y.Offset)

_TextButton.MouseButton1Click:Connect(function()
    u75 = not u75

    if u75 then
        _Frame.Size = u78
        _Frame.Position = u79
        _TextButton2.Visible = false
        _TextButton3.Visible = false
        _TextButton4.Visible = false
        _TextLabel2.Visible = false
        _TextLabel.Visible = false
        _Frame2.Visible = false
        _TextButton.Text = '+'
    else
        _Frame.Size = u76
        _Frame.Position = _Position3
        _TextButton2.Visible = true
        _TextButton3.Visible = true
        _TextButton4.Visible = true
        _TextLabel2.Visible = true
        _TextLabel.Visible = true
        _Frame2.Visible = true
        _TextButton.Text = '-'
    end
end)
