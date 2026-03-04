
local _Players = game:GetService('Players')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _TweenService = game:GetService('TweenService')
local _LocalPlayer = _Players.LocalPlayer

if not _LocalPlayer.Character then
    _LocalPlayer.CharacterAdded:Wait()
end

local _ScreenGui = Instance.new('ScreenGui', _LocalPlayer:WaitForChild('PlayerGui'))

_ScreenGui.Name = 'EchoGui'
_ScreenGui.ResetOnSpawn = false

local _Frame = Instance.new('Frame', _ScreenGui)

_Frame.Size = UDim2.new(0, 250, 0, 230)
_Frame.Position = UDim2.new(0.05, 0, 0.3, 0)
_Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_Frame.Active = true
_Frame.Draggable = true
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 10)

local _TextButton = Instance.new('TextButton', _ScreenGui)

_TextButton.Size = UDim2.new(0, 50, 0, 50)
_TextButton.Position = UDim2.new(0.05, 0, 0.3, 0)
_TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.Active = true
_TextButton.Draggable = true
_TextButton.Visible = false
_TextButton.Text = ''
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 25)

local _TextLabel = Instance.new('TextLabel', _TextButton)

_TextLabel.Size = UDim2.new(1, 0, 1, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'S'
_TextLabel.TextColor3 = Color3.new(0, 0, 0)
_TextLabel.Font = Enum.Font.Creepster
_TextLabel.TextSize = 30

local _Frame2 = Instance.new('Frame', _ScreenGui)

_Frame2.Size = UDim2.new(0, 220, 0, 120)
_Frame2.Position = UDim2.new(0.5, -110, 0.5, -60)
_Frame2.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_Frame2.BackgroundTransparency = 0.1
_Frame2.Visible = false
_Frame2.ZIndex = 10
Instance.new('UICorner', _Frame2).CornerRadius = UDim.new(0, 10)

local _UIGradient = Instance.new('UIGradient', _Frame2)

_UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 40, 40)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 20, 20)),
})
_UIGradient.Rotation = 45

local _UIStroke = Instance.new('UIStroke', _Frame2)

_UIStroke.Color = Color3.fromRGB(100, 50, 150)
_UIStroke.Thickness = 1.5
_UIStroke.Transparency = 0.5

local _TextLabel2 = Instance.new('TextLabel', _Frame2)

_TextLabel2.Size = UDim2.new(1, -20, 0, 30)
_TextLabel2.Position = UDim2.new(0, 10, 0, 10)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Text = 'Close Confirmation'
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.Font = Enum.Font.GothamBold
_TextLabel2.TextSize = 16
_TextLabel2.ZIndex = 11

local _TextLabel3 = Instance.new('TextLabel', _Frame2)

_TextLabel3.Size = UDim2.new(1, -20, 0, 40)
_TextLabel3.Position = UDim2.new(0, 10, 0, 40)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Text = 'Are you sure you want to close the GUI and terminate all processes?'
_TextLabel3.TextColor3 = Color3.fromRGB(220, 220, 220)
_TextLabel3.Font = Enum.Font.Gotham
_TextLabel3.TextSize = 14
_TextLabel3.TextWrapped = true
_TextLabel3.ZIndex = 11

local _TextButton2 = Instance.new('TextButton', _Frame2)

_TextButton2.Size = UDim2.new(0.45, -10, 0, 30)
_TextButton2.Position = UDim2.new(0.05, 0, 1, -40)
_TextButton2.BackgroundColor3 = Color3.fromRGB(180, 70, 70)
_TextButton2.Text = 'Close'
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.TextSize = 14
_TextButton2.ZIndex = 11
Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 6)

local _TextButton3 = Instance.new('TextButton', _Frame2)

_TextButton3.Size = UDim2.new(0.45, -10, 0, 30)
_TextButton3.Position = UDim2.new(0.55, 0, 1, -40)
_TextButton3.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
_TextButton3.Text = 'Cancel'
_TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton3.Font = Enum.Font.GothamBold
_TextButton3.TextSize = 14
_TextButton3.ZIndex = 11
Instance.new('UICorner', _TextButton3).CornerRadius = UDim.new(0, 6)

local _Frame3 = Instance.new('Frame', _Frame)

_Frame3.Size = UDim2.new(1, 0, 0, 30)
_Frame3.BackgroundTransparency = 1
_Frame3.Position = UDim2.new(0, 0, 0, 0)

local _UIGradient2 = Instance.new('UIGradient', _Frame3)

_UIGradient2.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 40, 40)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 30, 30)),
})
_UIGradient2.Transparency = NumberSequence.new(0.6)

local _TextLabel4 = Instance.new('TextLabel', _Frame3)

_TextLabel4.Size = UDim2.new(0.65, 0, 1, 0)
_TextLabel4.Position = UDim2.new(0.02, 0, 0, 0)
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.Text = "Echo's GUI"
_TextLabel4.TextColor3 = Color3.new(1, 1, 1)
_TextLabel4.Font = Enum.Font.GothamBold
_TextLabel4.TextSize = 18
_TextLabel4.TextXAlignment = Enum.TextXAlignment.Left

local _Frame4 = Instance.new('Frame', _Frame3)

_Frame4.Size = UDim2.new(0.3, 0, 1, 0)
_Frame4.Position = UDim2.new(0.7, 0, 0, 0)
_Frame4.BackgroundTransparency = 1

local _TextButton4 = Instance.new('TextButton', _Frame4)

_TextButton4.Size = UDim2.new(0, 22, 0, 22)
_TextButton4.Position = UDim2.new(1, -25, 0.5, -11)
_TextButton4.BackgroundColor3 = Color3.fromRGB(220, 70, 70)
_TextButton4.Text = '\u{fffd}'
_TextButton4.TextColor3 = Color3.new(1, 1, 1)
_TextButton4.Font = Enum.Font.GothamBold
_TextButton4.TextSize = 20
Instance.new('UICorner', _TextButton4).CornerRadius = UDim.new(0, 5)

local _TextButton5 = Instance.new('TextButton', _Frame4)

_TextButton5.Size = UDim2.new(0, 22, 0, 22)
_TextButton5.Position = UDim2.new(1, -52, 0.5, -11)
_TextButton5.BackgroundColor3 = Color3.fromRGB(102, 51, 153)
_TextButton5.Text = '\u{fffd}\u{fffd}'
_TextButton5.TextColor3 = Color3.new(1, 1, 1)
_TextButton5.Font = Enum.Font.GothamBold
_TextButton5.TextSize = 18
Instance.new('UICorner', _TextButton5).CornerRadius = UDim.new(0, 5)

local _Frame5 = Instance.new('Frame', _Frame)

_Frame5.Size = UDim2.new(0.9, 0, 0, 30)
_Frame5.Position = UDim2.new(0.05, 0, 0, 35)
_Frame5.BackgroundTransparency = 1

local _Frame6 = Instance.new('Frame', _Frame5)

_Frame6.Size = UDim2.new(1, 0, 1, 0)
_Frame6.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_Frame6.ZIndex = 2
Instance.new('UICorner', _Frame6).CornerRadius = UDim.new(0, 8)

local _TextButton6 = Instance.new('TextButton', _Frame5)

_TextButton6.Size = UDim2.new(0.42, 0, 0.85, 0)
_TextButton6.Position = UDim2.new(0.03, 0, 0.075, 0)
_TextButton6.Text = 'Main'
_TextButton6.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
_TextButton6.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton6.Font = Enum.Font.GothamSemibold
_TextButton6.TextSize = 14
_TextButton6.ZIndex = 3
Instance.new('UICorner', _TextButton6).CornerRadius = UDim.new(0, 8)

local _TextButton7 = Instance.new('TextButton', _Frame5)

_TextButton7.Size = UDim2.new(0.42, 0, 0.85, 0)
_TextButton7.Position = UDim2.new(0.55, 0, 0.075, 0)
_TextButton7.Text = 'Credits'
_TextButton7.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
_TextButton7.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton7.Font = Enum.Font.GothamSemibold
_TextButton7.TextSize = 14
_TextButton7.ZIndex = 3
Instance.new('UICorner', _TextButton7).CornerRadius = UDim.new(0, 8)

local _Frame7 = Instance.new('Frame', _Frame)

_Frame7.Size = UDim2.new(0.9, 0, 1, -80)
_Frame7.Position = UDim2.new(0.05, 0, 0, 75)
_Frame7.BackgroundTransparency = 1
_Frame7.Name = 'ButtonContainer'

local function v30(p27, p28)
    local _TextButton8 = Instance.new('TextButton', _Frame7)

    _TextButton8.Size = UDim2.new(0.8, 0, 0, 40)
    _TextButton8.Position = UDim2.new(0.1, 0, 0, p28)
    _TextButton8.Text = p27
    _TextButton8.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
    _TextButton8.TextColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton8.Font = Enum.Font.Gotham
    _TextButton8.TextSize = 14
    Instance.new('UICorner', _TextButton8).CornerRadius = UDim.new(0, 8)

    return _TextButton8
end

local _AutoFrenzy = v30('Auto Frenzy', 5)
local u32 = false

_AutoFrenzy.MouseButton1Click:Connect(function()
    u32 = not u32
    _AutoFrenzy.BackgroundColor3 = u32 and Color3.fromRGB(102, 51, 153) or Color3.fromRGB(200, 200, 200)

    if u32 then
        task.spawn(function()
            while u32 do
                _ReplicatedStorage:WaitForChild('TrainSystem'):WaitForChild('Remote'):WaitForChild('ApplyAddFrenzyValue'):InvokeServer(unpack({3}))
                task.wait()
            end
        end)
    end
end)

local _AutoTrain = v30('Auto Train', 50)
local u34 = false

_AutoTrain.MouseButton1Click:Connect(function()
    u34 = not u34
    _AutoTrain.BackgroundColor3 = u34 and Color3.fromRGB(102, 51, 153) or Color3.fromRGB(200, 200, 200)

    if u34 then
        task.spawn(function()
            while u34 do
                _ReplicatedStorage:WaitForChild('TrainEquipment'):WaitForChild('Remote'):WaitForChild('ApplyMobileTrain'):InvokeServer()
                task.wait()
            end
        end)
    end
end)

local _Frame8 = Instance.new('Frame', _Frame)

_Frame8.Size = UDim2.new(0.9, 0, 1, -80)
_Frame8.Position = UDim2.new(0.05, 0, 0, 75)
_Frame8.BackgroundTransparency = 1
_Frame8.Name = 'CreditsContainer'
_Frame8.Visible = false

local _TextLabel5 = Instance.new('TextLabel', _Frame8)

_TextLabel5.Size = UDim2.new(0.9, 0, 0.9, 0)
_TextLabel5.Position = UDim2.new(0.05, 0, 0.05, 0)
_TextLabel5.BackgroundTransparency = 1
_TextLabel5.Text = 'Hello! If you need anything, contact me on seip_dsk :D'
_TextLabel5.TextColor3 = Color3.new(1, 1, 1)
_TextLabel5.Font = Enum.Font.Gotham
_TextLabel5.TextSize = 16
_TextLabel5.TextWrapped = true
_TextLabel5.TextXAlignment = Enum.TextXAlignment.Center
_TextLabel5.TextYAlignment = Enum.TextYAlignment.Center

local function v37()
    _Frame7.Visible = true
    _Frame8.Visible = false
    _TextButton6.BackgroundColor3 = Color3.fromRGB(102, 51, 153)
    _TextButton7.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
end
local function v38()
    _Frame7.Visible = false
    _Frame8.Visible = true
    _TextButton7.BackgroundColor3 = Color3.fromRGB(102, 51, 153)
    _TextButton6.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
end

_TextButton6.MouseButton1Click:Connect(v37)
_TextButton7.MouseButton1Click:Connect(v38)

local function v40(p39)
    p39.MouseEnter:Connect(function()
        if (p39 ~= _TextButton6 or _TextButton6.BackgroundColor3 ~= Color3.fromRGB(102, 51, 153)) and (p39 ~= _TextButton7 or _TextButton7.BackgroundColor3 ~= Color3.fromRGB(102, 51, 153)) then
            p39.BackgroundColor3 = Color3.fromRGB(170, 170, 170)
        end
    end)
    p39.MouseLeave:Connect(function()
        if p39 ~= _TextButton6 or _TextButton6.BackgroundColor3 == Color3.fromRGB(102, 51, 153) then
            if p39 == _TextButton7 and _TextButton7.BackgroundColor3 ~= Color3.fromRGB(102, 51, 153) then
                p39.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
            end
        else
            p39.BackgroundColor3 = Color3.fromRGB(150, 150, 150)
        end
    end)
end

v40(_TextButton6)
v40(_TextButton7)

local function v42()
    _Frame2.BackgroundTransparency = 0.9
    _Frame2.Visible = true

    local v41 = _TweenService:Create(_Frame2, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        BackgroundTransparency = 0.1,
        Size = UDim2.new(0, 220, 0, 120),
    })

    _Frame2.Size = UDim2.new(0, 190, 0, 100)

    v41:Play()
end
local function v44()
    local v43 = _TweenService:Create(_Frame2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 190, 0, 100),
    })

    v43.Completed:Connect(function()
        _Frame2.Visible = false
    end)
    v43:Play()
end
local function v48()
    local _Position = _Frame.Position
    local v46 = _TweenService:Create(_Frame, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 0, 0, 0),
        Position = UDim2.new(_Position.X.Scale, _Position.X.Offset + 125, _Position.Y.Scale, _Position.Y.Offset + 115),
    })

    v46.Completed:Connect(function()
        _Frame.Visible = false
        _TextButton.Position = _Position
        _TextButton.Visible = true

        local v47 = _TweenService:Create(_TextButton, TweenInfo.new(0.4, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 50, 0, 50),
        })

        _TextButton.Size = UDim2.new(0, 0, 0, 0)

        v47:Play()
    end)
    v46:Play()
end
local function v51()
    local _Position2 = _TextButton.Position
    local v50 = _TweenService:Create(_TextButton, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 0, 0, 0),
    })

    v50.Completed:Connect(function()
        _TextButton.Visible = false
        _Frame.Position = _Position2
        _Frame.Size = UDim2.new(0, 0, 0, 0)
        _Frame.Visible = true

        _TweenService:Create(_Frame, TweenInfo.new(0.5, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 250, 0, 230),
        }):Play()
    end)
    v50:Play()
end
local function v62()
    u32 = false
    u34 = false

    local v52 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local v53 = {BackgroundTransparency = 1}
    local v54 = _TweenService:Create(_Frame, v52, v53)
    local v55 = _TweenService:Create(_TextButton, v52, v53)
    local v56 = _TweenService:Create(_Frame2, v52, v53)
    local v57 = _ScreenGui
    local v58, v59, v60 = pairs(v57:GetDescendants())

    while true do
        local v61

        v60, v61 = v58(v59, v60)

        if v60 == nil then
            break
        end
        if v61:IsA('TextLabel') or v61:IsA('TextButton') then
            _TweenService:Create(v61, v52, {TextTransparency = 1}):Play()
        end
    end

    v54:Play()
    v55:Play()
    v56:Play()
    task.delay(0.6, function()
        _ScreenGui:Destroy()
    end)
end

_TextButton5.MouseButton1Click:Connect(v48)
_TextButton.MouseButton1Click:Connect(v51)
_TextButton4.MouseButton1Click:Connect(v42)
_TextButton2.MouseButton1Click:Connect(v62)
_TextButton3.MouseButton1Click:Connect(v44)
_TextButton4.MouseEnter:Connect(function()
    _TextButton4.BackgroundColor3 = Color3.fromRGB(255, 90, 90)
end)
_TextButton4.MouseLeave:Connect(function()
    _TextButton4.BackgroundColor3 = Color3.fromRGB(220, 70, 70)
end)
_TextButton5.MouseEnter:Connect(function()
    _TextButton5.BackgroundColor3 = Color3.fromRGB(122, 71, 173)
end)
_TextButton5.MouseLeave:Connect(function()
    _TextButton5.BackgroundColor3 = Color3.fromRGB(102, 51, 153)
end)
_TextButton2.MouseEnter:Connect(function()
    _TextButton2.BackgroundColor3 = Color3.fromRGB(210, 80, 80)
end)
_TextButton2.MouseLeave:Connect(function()
    _TextButton2.BackgroundColor3 = Color3.fromRGB(180, 70, 70)
end)
_TextButton3.MouseEnter:Connect(function()
    _TextButton3.BackgroundColor3 = Color3.fromRGB(90, 90, 90)
end)
_TextButton3.MouseLeave:Connect(function()
    _TextButton3.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
end)
_TextButton.MouseEnter:Connect(function()
    _TextButton.BackgroundColor3 = Color3.fromRGB(220, 220, 220)
end)
_TextButton.MouseLeave:Connect(function()
    _TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
end)
task.spawn(function()
    _TweenService:Create(_TextButton, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        BackgroundColor3 = Color3.fromRGB(220, 220, 220),
    }):Play()
end)
v37()
