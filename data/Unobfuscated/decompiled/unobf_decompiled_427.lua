
local _LocalPlayer = game.Players.LocalPlayer
local u2 = false
local _UserInputService = game:GetService('UserInputService')
local _Players = game.Players
local _LocalPlayer2 = _Players.LocalPlayer

game:GetService('TweenService')

local u6 = true
local _VirtualInputManager = game:GetService('VirtualInputManager')
local u8 = 30
local u9 = nil
local u10 = nil
local u11 = nil
local u12 = nil
local u13 = nil
local u14 = nil
local u15 = nil
local u16 = nil
local u17 = nil
local u18 = nil
local u19 = nil
local u20 = nil
local u21 = 2
local u22 = {
    Enum.KeyCode.One,
    Enum.KeyCode.Two,
    Enum.KeyCode.Three,
    Enum.KeyCode.Four,
}
local u23 = nil
local u24 = nil
local u25 = nil
local u26 = nil
local u27 = nil
local u28 = nil
local u29 = nil
local u30 = nil
local u31 = nil
local u32 = 5
local u33 = 'rbxassetid://4306994267'
local u34 = 'rbxassetid://4306994664'
local u35 = 'rbxassetid://4306994923'
local u36 = 'rbxassetid://4306995205'
local u37 = nil
local u38 = nil
local u39 = 1
local u40 = nil
local u41 = true
local u42 = 6.8
local u43 = 0.4
local u44 = 0.3
local u45 = nil
local u46 = 0
local _ScreenGui = Instance.new('ScreenGui')
local _TextButton = Instance.new('TextButton')
local _ImageButton = Instance.new('ImageButton')

Instance.new('UICorner')

local u50 = 95
local u51 = 0.25
local u52 = true
local u53 = true
local u54 = nil
local u55 = nil
local u56 = _LocalPlayer2:GetMouse()
local u57 = true
local _huge = math.huge
local _WeakestDummy = game.Workspace.Live:FindFirstChild('Weakest Dummy')
local u60 = false

game:GetService('UserInputService')

local _ = workspace.CurrentCamera
local _Players2 = game:GetService('Players')
local _UserInputService2 = game:GetService('UserInputService')
local _CurrentCamera = workspace.CurrentCamera
local _UserInputService3 = game:GetService('UserInputService')
local _StarterGui = game:GetService('StarterGui')
local _ScreenGui2 = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _UICorner = Instance.new('UICorner')
local _TextLabel = Instance.new('TextLabel')
local _TextLabel2 = Instance.new('TextLabel')
local _TextLabel3 = Instance.new('TextLabel')
local _TextLabel4 = Instance.new('TextLabel')
local _TextLabel5 = Instance.new('TextLabel')
local _TextLabel6 = Instance.new('TextLabel')
local _TextLabel7 = Instance.new('TextLabel')
local _TextBox = Instance.new('TextBox')
local _UICorner2 = Instance.new('UICorner')
local _TextBox2 = Instance.new('TextBox')
local _UICorner3 = Instance.new('UICorner')
local _TextBox3 = Instance.new('TextBox')
local _UICorner4 = Instance.new('UICorner')
local _TextBox4 = Instance.new('TextBox')
local _UICorner5 = Instance.new('UICorner')
local _TextBox5 = Instance.new('TextBox')
local _UICorner6 = Instance.new('UICorner')
local _TextBox6 = Instance.new('TextBox')
local _UICorner7 = Instance.new('UICorner')
local _TextBox7 = Instance.new('TextBox')
local _UICorner8 = Instance.new('UICorner')
local _Frame2 = Instance.new('Frame')
local _UICorner9 = Instance.new('UICorner')
local _TextLabel8 = Instance.new('TextLabel')
local _TextBox8 = Instance.new('TextBox')
local _UICorner10 = Instance.new('UICorner')
local _UIAspectRatioConstraint = Instance.new('UIAspectRatioConstraint')
local _UIAspectRatioConstraint2 = Instance.new('UIAspectRatioConstraint')

_ScreenGui2.Parent = game:GetService('CoreGui')
_ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_Frame.Parent = _ScreenGui2
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_Frame.BackgroundTransparency = 0.3
_Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame.BorderSizePixel = 0
_Frame.Position = UDim2.new(0.653061211, 0, 0.327235758, 0)
_Frame.Size = UDim2.new(0.259183675, 0, 0.373983741, 0)
_Frame.Draggable = true
_UICorner.Parent = _Frame
_TextLabel.Parent = _Frame
_TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.BackgroundTransparency = 1
_TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.BorderSizePixel = 0
_TextLabel.Position = UDim2.new(0.0433070883, 0, 0.714151323, 0)
_TextLabel.Size = UDim2.new(0.409448832, 0, 0.0923913047, 0)
_TextLabel.Font = Enum.Font.SourceSansBold
_TextLabel.Text = 'Duration'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextSize = 20
_TextLabel.TextWrapped = true
_TextLabel2.Parent = _Frame
_TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel2.BorderSizePixel = 0
_TextLabel2.Position = UDim2.new(0.0433070883, 0, 0.590211809, 0)
_TextLabel2.Size = UDim2.new(0.409448832, 0, 0.0923913047, 0)
_TextLabel2.Font = Enum.Font.SourceSansBold
_TextLabel2.Text = 'SpeedN'
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.TextSize = 20
_TextLabel2.TextWrapped = true
_TextLabel3.Parent = _Frame
_TextLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel3.BorderSizePixel = 0
_TextLabel3.Position = UDim2.new(0.0433070883, 0, 0.449305147, 0)
_TextLabel3.Size = UDim2.new(0.409448832, 0, 0.0923913047, 0)
_TextLabel3.Font = Enum.Font.SourceSansBold
_TextLabel3.Text = 'm1Dis'
_TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.TextSize = 20
_TextLabel3.TextWrapped = true
_TextLabel4.Parent = _Frame
_TextLabel4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel4.BorderSizePixel = 0
_TextLabel4.Position = UDim2.new(0.0393700786, 0, 0.314496011, 0)
_TextLabel4.Size = UDim2.new(0.409448832, 0, 0.0923913047, 0)
_TextLabel4.Font = Enum.Font.SourceSansBold
_TextLabel4.Text = 'Reach'
_TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel4.TextSize = 20
_TextLabel4.TextWrapped = true
_TextLabel5.Parent = _Frame
_TextLabel5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel5.BackgroundTransparency = 1
_TextLabel5.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel5.BorderSizePixel = 0
_TextLabel5.Position = UDim2.new(0.0433070883, 0, 0.178361312, 0)
_TextLabel5.Size = UDim2.new(0.409448832, 0, 0.0923913047, 0)
_TextLabel5.Font = Enum.Font.SourceSansBold
_TextLabel5.Text = 'Distance'
_TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel5.TextSize = 20
_TextLabel5.TextWrapped = true
_TextLabel6.Parent = _Frame
_TextLabel6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel6.BackgroundTransparency = 1
_TextLabel6.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel6.BorderSizePixel = 0
_TextLabel6.Position = UDim2.new(0.0433070883, 0, 0.0259223189, 0)
_TextLabel6.Size = UDim2.new(0.409448832, 0, 0.0923913047, 0)
_TextLabel6.Font = Enum.Font.SourceSansBold
_TextLabel6.Text = 'Range'
_TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel6.TextSize = 20
_TextLabel6.TextWrapped = true
_TextLabel7.Parent = _Frame
_TextLabel7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel7.BackgroundTransparency = 1
_TextLabel7.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel7.BorderSizePixel = 0
_TextLabel7.Position = UDim2.new(0.0429999903, 0, 0.851304352, 0)
_TextLabel7.Size = UDim2.new(0.409448832, 0, 0.0923913047, 0)
_TextLabel7.Font = Enum.Font.SourceSansBold
_TextLabel7.Text = 'Prediction'
_TextLabel7.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel7.TextSize = 20
_TextLabel7.TextWrapped = true
_TextBox.Parent = _Frame
_TextBox.BackgroundColor3 = Color3.fromRGB(125, 125, 125)
_TextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextBox.BorderSizePixel = 0
_TextBox.Position = UDim2.new(0.842519701, 0, 0.0108695654, 0)
_TextBox.Size = UDim2.new(0.0944881886, 0, 0.114130437, 0)
_TextBox.Font = Enum.Font.SourceSans
_TextBox.Text = '5'
_TextBox.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextBox.TextSize = 14
_UICorner2.Parent = _TextBox
_TextBox2.Parent = _Frame
_TextBox2.BackgroundColor3 = Color3.fromRGB(125, 125, 125)
_TextBox2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextBox2.BorderSizePixel = 0
_TextBox2.Position = UDim2.new(0.842519701, 0, 0.163043484, 0)
_TextBox2.Size = UDim2.new(0.0944881886, 0, 0.114130437, 0)
_TextBox2.Font = Enum.Font.SourceSans
_TextBox2.Text = '30'
_TextBox2.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextBox2.TextSize = 14
_UICorner3.Parent = _TextBox2
_TextBox3.Parent = _Frame
_TextBox3.BackgroundColor3 = Color3.fromRGB(125, 125, 125)
_TextBox3.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextBox3.BorderSizePixel = 0
_TextBox3.Position = UDim2.new(0.842519701, 0, 0.298913032, 0)
_TextBox3.Size = UDim2.new(0.0944881886, 0, 0.114130437, 0)
_TextBox3.Font = Enum.Font.SourceSans
_TextBox3.Text = '0'
_TextBox3.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextBox3.TextSize = 14
_UICorner4.Parent = _TextBox3
_TextBox4.Parent = _Frame
_TextBox4.BackgroundColor3 = Color3.fromRGB(125, 125, 125)
_TextBox4.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextBox4.BorderSizePixel = 0
_TextBox4.Position = UDim2.new(0.842519701, 0, 0.440217406, 0)
_TextBox4.Size = UDim2.new(0.0944881886, 0, 0.114130437, 0)
_TextBox4.Font = Enum.Font.SourceSans
_TextBox4.Text = '6.8'
_TextBox4.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextBox4.TextSize = 14
_UICorner5.Parent = _TextBox4
_TextBox5.Parent = _Frame
_TextBox5.BackgroundColor3 = Color3.fromRGB(125, 125, 125)
_TextBox5.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextBox5.BorderSizePixel = 0
_TextBox5.Position = UDim2.new(0.842519701, 0, 0.576086938, 0)
_TextBox5.Size = UDim2.new(0.0944881886, 0, 0.114130437, 0)
_TextBox5.Font = Enum.Font.SourceSans
_TextBox5.Text = '95'
_TextBox5.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextBox5.TextSize = 14
_UICorner6.Parent = _TextBox5
_TextBox6.Parent = _Frame
_TextBox6.BackgroundColor3 = Color3.fromRGB(125, 125, 125)
_TextBox6.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextBox6.BorderSizePixel = 0
_TextBox6.Position = UDim2.new(0.842519701, 0, 0.717391312, 0)
_TextBox6.Size = UDim2.new(0.0944881886, 0, 0.114130437, 0)
_TextBox6.Font = Enum.Font.SourceSans
_TextBox6.Text = '0.25'
_TextBox6.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextBox6.TextSize = 14
_UICorner7.Parent = _TextBox6
_TextBox7.Parent = _Frame
_TextBox7.BackgroundColor3 = Color3.fromRGB(125, 125, 125)
_TextBox7.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextBox7.BorderSizePixel = 0
_TextBox7.Position = UDim2.new(0.842519701, 0, 0.851000011, 0)
_TextBox7.Size = UDim2.new(0.0944881886, 0, 0.114130437, 0)
_TextBox7.Font = Enum.Font.SourceSans
_TextBox7.Text = '0.3'
_TextBox7.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextBox7.TextSize = 14
_UICorner8.Parent = _TextBox7
_UIAspectRatioConstraint.Parent = _Frame
_UIAspectRatioConstraint.AspectRatio = 1.38
_Frame2.Parent = _ScreenGui2
_Frame2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_Frame2.BackgroundTransparency = 0.3
_Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame2.BorderSizePixel = 0
_Frame2.Position = UDim2.new(0.523469388, 0, 0.514227629, 0)
_Frame2.Size = UDim2.new(0.259183675, 0, 0.100000001, 0)
_UICorner9.CornerRadius = UDim.new(0, 5)
_UICorner9.Parent = _Frame2
_TextLabel8.Parent = _Frame2
_TextLabel8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel8.BackgroundTransparency = 1
_TextLabel8.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel8.BorderSizePixel = 0
_TextLabel8.Position = UDim2.new(0.050874006, 0, 0.201913476, 0)
_TextLabel8.Size = UDim2.new(0.409448832, 0, 0.400333911, 0)
_TextLabel8.Font = Enum.Font.SourceSansBold
_TextLabel8.Text = 'Backdash Cancel move'
_TextLabel8.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel8.TextSize = 20
_TextLabel8.TextWrapped = true
_TextBox8.Parent = _Frame2
_TextBox8.BackgroundColor3 = Color3.fromRGB(125, 125, 125)
_TextBox8.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextBox8.BorderSizePixel = 0
_TextBox8.Position = UDim2.new(0.850393713, 0, 0.200594768, 0)
_TextBox8.Size = UDim2.new(0.0944881886, 0, 0.494530052, 0)
_TextBox8.Font = Enum.Font.SourceSans
_TextBox8.Text = '2'
_TextBox8.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextBox8.TextSize = 14
_UICorner10.Parent = _TextBox8
_UIAspectRatioConstraint2.Parent = _Frame2
_UIAspectRatioConstraint2.AspectRatio = 5.163

if _UserInputService3.TouchEnabled and not (_UserInputService3.KeyboardEnabled and (_UserInputService3.GamepadEnabled and _StarterGui:IsTenFootInterface())) then
    _ScreenGui.Parent = game.CoreGui
    _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _TextButton.Parent = _ScreenGui
    _TextButton.Position = UDim2.new(0.818, 0, 0.146, 0)
    _TextButton.Size = UDim2.new(0, 46, 0, 28)
    _TextButton.Text = 'On/Off'
    _TextButton.TextSize = 14
    _ImageButton.Parent = _ScreenGui2
    _ImageButton.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
    _ImageButton.BackgroundTransparency = 0.3
    _ImageButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _ImageButton.BorderSizePixel = 0
    _ImageButton.Position = UDim2.new(0.15976575, 0, 0.0619156398, 0)
    _ImageButton.Size = UDim2.new(0.0889796019, 0, 0.16869919, 0)
    _ImageButton.Image = 'rbxassetid://18274894738'
    _UICorner.CornerRadius = UDim.new(0, 50)
    _UICorner.Parent = _ImageButton
end

_TextBox.FocusLost:Connect(function(p97)
    if p97 then
        u32 = tonumber(_TextBox.Text)
    end
end)
_TextBox2.FocusLost:Connect(function(p98)
    if p98 then
        u8 = tonumber(_TextBox2.Text)
    end
end)
_TextBox3.FocusLost:Connect(function(p99)
    if p99 then
        u46 = tonumber(_TextBox3.Text)
    end
end)
_TextBox4.FocusLost:Connect(function(p100)
    if p100 then
        u42 = tonumber(_TextBox4.Text)
    end
end)
_TextBox5.FocusLost:Connect(function(p101)
    if p101 then
        u50 = tonumber(_TextBox5.Text)
    end
end)
_TextBox6.FocusLost:Connect(function(p102)
    if p102 then
        u51 = tonumber(_TextBox6.Text)
    end
end)
_TextBox7.FocusLost:Connect(function(p103)
    if p103 then
        u44 = tonumber(_TextBox7.Text)
    end
end)
_TextBox8.FocusLost:Connect(function(p104)
    if p104 then
        u21 = tonumber(_TextBox8.Text)
    end
end)

local function u106(p105)
    p105:WaitForChild('Humanoid'):GetPropertyChangedSignal('AutoRotate'):Connect(function()
        print(true)

        if u45 == true and game.Players.LocalPlayer.Character.Humanoid.AutoRotate == true then
            game.Players.LocalPlayer.Character.Humanoid.AutoRotate = false
        end
    end)
end
local function u107()
    game:GetService('Players').LocalPlayer.Character.Communicate:FireServer({
        Dash = Enum.KeyCode.A,
        Key = Enum.KeyCode.Q,
        Goal = 'KeyPress',
    })
end
local function u110(p108)
    if p108 then
        local _Highlight = Instance.new('Highlight')

        _Highlight.Parent = p108
        _Highlight.OutlineColor = Color3.fromRGB(0, 100, 0)
        _Highlight.FillTransparency = 0.5
        _Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    end
end
local function u116(p111)
    local v112, v113, v114 = ipairs(p111:GetDescendants())

    while true do
        local v115

        v114, v115 = v112(v113, v114)

        if v114 == nil then
            break
        end
        if v115:IsA('Highlight') then
            v115:Destroy()
        end
    end
end
local function u132(p117, p118)
    local _HumanoidRootPart = game.Players.LocalPlayer.Character.HumanoidRootPart

    if p117 == nil or p117 ~= _WeakestDummy then
        if p117 ~= nil and p117 ~= _WeakestDummy then
            local _HumanoidRootPart2 = p117.Character.HumanoidRootPart
            local v121 = _HumanoidRootPart2.CFrame.Position - _HumanoidRootPart.CFrame.Position
            local v122 = CFrame.fromAxisAngle(Vector3.new(0, p118, 0), math.rad(160)) * v121
            local v123 = _HumanoidRootPart2.CFrame.Position + v122
            local v124 = Vector3.new(v123.X, _HumanoidRootPart.CFrame.Position.Y, v123.Z)
            local v125 = CFrame.new(_HumanoidRootPart.CFrame.Position, v124)

            _HumanoidRootPart.CFrame = _HumanoidRootPart.CFrame:Lerp(v125, u43)
        end
    else
        local _HumanoidRootPart3 = p117.HumanoidRootPart
        local v127 = _HumanoidRootPart3.CFrame.Position - _HumanoidRootPart.CFrame.Position
        local v128 = CFrame.fromAxisAngle(Vector3.new(0, p118, 0), math.rad(160)) * v127
        local v129 = _HumanoidRootPart3.CFrame.Position + v128
        local v130 = Vector3.new(v129.X, _HumanoidRootPart.CFrame.Position.Y, v129.Z)
        local v131 = CFrame.new(_HumanoidRootPart.CFrame.Position, v130)

        _HumanoidRootPart.CFrame = _HumanoidRootPart.CFrame:Lerp(v131, u43)
    end
end
local function u141(p133)
    local _HumanoidRootPart4 = game.Players.LocalPlayer.Character.HumanoidRootPart

    if p133 == nil or p133 ~= _WeakestDummy then
        if p133 ~= nil and p133 ~= _WeakestDummy then
            local _Unit = (p133.Character.HumanoidRootPart.CFrame.Position - _HumanoidRootPart4.CFrame.Position).Unit
            local v136 = _HumanoidRootPart4.CFrame.Position - _Unit
            local v137 = Vector3.new(v136.X, _HumanoidRootPart4.CFrame.Position.Y, v136.Z)

            _HumanoidRootPart4.CFrame = CFrame.new(_HumanoidRootPart4.CFrame.Position, v137)
        end
    else
        local _Unit2 = (p133.HumanoidRootPart.CFrame.Position - _HumanoidRootPart4.CFrame.Position).Unit
        local v139 = _HumanoidRootPart4.CFrame.Position - _Unit2
        local v140 = Vector3.new(v139.X, _HumanoidRootPart4.CFrame.Position.Y, v139.Z)

        _HumanoidRootPart4.CFrame = CFrame.new(_HumanoidRootPart4.CFrame.Position, v140)
    end
end
local function u146(p142)
    _WeakestDummy = game.Workspace.Live:FindFirstChild('Weakest Dummy')

    local _CurrentCamera2 = workspace.CurrentCamera

    if p142 == nil or p142 ~= _WeakestDummy then
        if p142 ~= nil and p142 ~= _WeakestDummy then
            local v144 = Vector3.new(p142.Character.HumanoidRootPart.CFrame.Position.X, 438, p142.Character.HumanoidRootPart.CFrame.Position.Z)

            _CurrentCamera2.CFrame = CFrame.new(_CurrentCamera2.CFrame.Position, v144)
        end
    else
        local v145 = Vector3.new(p142.HumanoidRootPart.CFrame.Position.X, 438, p142.HumanoidRootPart.CFrame.Position.Z)

        _CurrentCamera2.CFrame = CFrame.new(_CurrentCamera2.CFrame.Position, v145)
    end
end
local function u153(p147)
    _WeakestDummy = game.Workspace.Live:FindFirstChild('Weakest Dummy')

    local v148 = _CurrentCamera:ScreenPointToRay(p147.X, p147.Y)
    local v149 = RaycastParams.new()

    v149.FilterDescendantsInstances = {
        _Players2.LocalPlayer.Character,
    }
    v149.FilterType = Enum.RaycastFilterType.Blacklist

    local v150 = workspace:Raycast(v148.Origin, v148.Direction * 1000, v149)

    if v150 then
        local _Model = v150.Instance:FindFirstAncestorOfClass('Model')
        local v152 = _Players2:GetPlayerFromCharacter(_Model)

        if v152 then
            u60 = not u60

            if u60 then
                u55 = v152

                u110(u55.Character)
            end
        else
            u60 = _Model and _Model:FindFirstChild('HumanoidRootPart') and not (_Players2:GetPlayerFromCharacter(_Model) or u60)

            if u60 then
                u55 = _WeakestDummy

                u110(u55)
            end
        end
    end
end

_UserInputService2.InputBegan:Connect(function(p154, p155)
    if not p155 then
        if p154.UserInputType == Enum.UserInputType.Touch then
            local v156, v157, v158 = pairs(game.Players:GetChildren())

            while true do
                local v159

                v158, v159 = v156(v157, v158)

                if v158 == nil then
                    break
                end
                if v159 ~= game.Players.LocalPlayer then
                    u54 = v159
                end
            end

            if u54 or game.Workspace.Live:FindFirstChild('Weakest Dummy') then
                u153(p154.Position)

                if u60 == false then
                    _WeakestDummy = game.Workspace.Live:FindFirstChild('Weakest Dummy')

                    if u55 ~= _WeakestDummy then
                        if u55 ~= nil then
                            u116(u55.Character)

                            u55 = nil
                        else
                            u55 = nil
                        end
                    else
                        u116(u55)

                        u55 = nil
                    end
                end
            end
        end
    end
end)

function GetTarget()
    _UserInputService3 = game:GetService('UserInputService')
    _StarterGui = game:GetService('StarterGui')

    if _UserInputService3.KeyboardEnabled then
        _WeakestDummy = game.Workspace.Live:FindFirstChild('Weakest Dummy')

        if _WeakestDummy then
            u37 = _WeakestDummy.HumanoidRootPart.CFrame.Position
        end

        local _p = u56.Hit.p
        local v161, v162, v163 = pairs(game.Players:GetPlayers())

        while true do
            local v164

            v163, v164 = v161(v162, v163)

            if v163 == nil then
                break
            end
            if v164 ~= _LocalPlayer2 and v164.Character then
                local _Position = v164.Character.HumanoidRootPart.CFrame.Position

                if (_Position - _p).Magnitude < _huge then
                    _huge = (_Position - _p).Magnitude
                    u55 = v164
                end
            end
        end

        if _WeakestDummy then
            if (u37 - _p).Magnitude >= _huge then
                u110(u55.Character)
            else
                u55 = _WeakestDummy

                u110(u55)
            end
        else
            u110(u55.Character)
        end
    end
end

local function u168()
    if click then
        local _Communicate = _Players.LocalPlayer.Character.Communicate
        local v167 = {
            {
                Goal = 'KeyRelease',
                Key = Enum.KeyCode.F,
            },
        }

        game:GetService('Players').LocalPlayer.Character:WaitForChild('Communicate'):FireServer(unpack(v167))
        _Communicate:FireServer({
            Mobile = true,
            Goal = 'LeftClick',
        })
        _Communicate:FireServer({
            Mobile = true,
            Goal = 'LeftClickRelease',
        })
    end
end
local function u172()
    if u6 == true then
        u6 = false

        local _Humanoid = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('Humanoid')
        local v170 = _Humanoid:FindFirstChildOfClass('Animator') or Instance.new('Animator', _Humanoid)
        local _Animation = Instance.new('Animation')

        _Animation.AnimationId = 'rbxassetid://10480796021'

        v170:LoadAnimation(_Animation):Play()
    end
end
local function u176()
    local _Humanoid2 = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('Humanoid')
    local v174 = _Humanoid2:FindFirstChildOfClass('Animator') or Instance.new('Animator', _Humanoid2)
    local _Animation2 = Instance.new('Animation')

    _Animation2.AnimationId = 'rbxassetid://10491993682'

    v174:LoadAnimation(_Animation2):Play()
end
local function u180()
    if u6 == true then
        u6 = false

        local _Humanoid3 = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('Humanoid')
        local v178 = _Humanoid3:FindFirstChildOfClass('Animator') or Instance.new('Animator', _Humanoid3)
        local _Animation3 = Instance.new('Animation')

        _Animation3.AnimationId = 'rbxassetid://10480793962'

        v178:LoadAnimation(_Animation3):Play()
    end
end

game.Players.PlayerRemoving:Connect(function(p181)
    if u55 == p181 then
        u55 = nil
        u60 = false
    end
end)
task.spawn(function()
    while true do
        repeat
            task.wait()
        until u60

        _WeakestDummy = game.Workspace.Live:FindFirstChild('Weakest Dummy')

        if u55 == nil or u55 ~= _WeakestDummy then
            if u55 ~= nil and u55 ~= _WeakestDummy then
                local _Humanoid4 = u55.Character:FindFirstChild('Humanoid')

                if _Humanoid4 and _Humanoid4.Health == 0 then
                    u60 = false

                    u116(u55.Character)

                    u55 = nil
                end
            end
        elseif u55.Humanoid.Health == 0 then
            u60 = false

            u116(u55)

            u55 = nil
        end
    end
end)

local function u184(p183)
    _VirtualInputManager:SendKeyEvent(true, p183, false, game)
    task.wait()
    _VirtualInputManager:SendKeyEvent(false, p183, false, game)
end

game.DescendantAdded:Connect(function(p185)
    if p185:IsA('Sound') and (p185 and (p185.SoundId == u33 or (p185.SoundId == u34 or (p185.SoundId == u35 or p185.SoundId == u36)))) then
        if u55 == nil or u55 ~= _WeakestDummy then
            if u55 ~= nil and (u55 ~= _WeakestDummy and p185.Parent.Parent.Name == u55.Character.Name) then
                u13 = p185
            end
        elseif p185.Parent.Parent.Name == u55.Name then
            u13 = p185
        end

        u13.Played:Connect(function()
            if u12 and not game.Players.LocalPlayer.PlayerGui.Hotbar.Backpack.Hotbar:FindFirstChild(u21).Base:FindFirstChild('Cooldown') then
                if u55 == nil or u55 == _WeakestDummy then
                    if u55 ~= nil and u55 == _WeakestDummy then
                        u141(u55)

                        local _HumanoidRootPart5 = game.Players.LocalPlayer.Character.HumanoidRootPart
                        local u187 = nil

                        u45 = true
                        game.Players.LocalPlayer.Character.Humanoid.AutoRotate = false

                        if (u19 - _HumanoidRootPart5.CFrame.Position).Magnitude >= (u20 - _HumanoidRootPart5.CFrame.Position).Magnitude then
                            u9 = false
                        else
                            u9 = true
                        end

                        local _LinearVelocity = Instance.new('LinearVelocity')

                        _LinearVelocity.Attachment0 = Instance.new('Attachment', _HumanoidRootPart5)
                        _LinearVelocity.MaxForce = math.huge
                        _LinearVelocity.Parent = _HumanoidRootPart5

                        u184()
                        u176()

                        local _ = game:GetService('RunService').Stepped:Connect(function()
                            u11 = game.Players.LocalPlayer.Character:FindFirstChild('Freeze')

                            if u11 then
                                u11:Destroy()
                            end

                            _HumanoidRootPart5 = game.Players.LocalPlayer.Character.HumanoidRootPart
                            u15 = (u55.HumanoidRootPart.Position - _HumanoidRootPart5.Position).Unit
                            u18 = u55.HumanoidRootPart.CFrame.LookVector
                            u23 = Vector3.new(u15.X, 0, u15.Z).Unit
                            u24 = Vector3.new(u23.Z, 0, -u23.X)
                            u25 = Vector3.new(-u23.Z, 0, u23.X)
                            u14 = u55.HumanoidRootPart.AssemblyLinearVelocity
                            _HumanoidRootPart5 = game.Players.LocalPlayer.Character.HumanoidRootPart
                            u26 = u55.HumanoidRootPart.Position + u24 * u32
                            u27 = u55.HumanoidRootPart.Position + u25 * u32
                            u16 = u26 + u28 * u46 + u14 * u44
                            u17 = u27 + u29 * u46 + u14 * u44

                            if u9 then
                                u10 = u16 - _HumanoidRootPart5.Position
                                u40 = Vector3.new(u10.X, 0, u10.Z).Unit
                                _LinearVelocity.VectorVelocity = u40 * 100
                            else
                                u10 = u17 - _HumanoidRootPart5.Position
                                u40 = Vector3.new(u10.X, 0, u10.Z).Unit
                                _LinearVelocity.VectorVelocity = u40 * 100
                            end

                            task.delay(0.14, function()
                                _LinearVelocity:Destroy()

                                u45 = false
                                game.Players.LocalPlayer.Character.Humanoid.AutoRotate = true

                                local u189 = nil

                                u189 = game:GetService('RunService').Stepped:Connect(function()
                                    u11 = game.Players.LocalPlayer.Character:FindFirstChild('Freeze')

                                    if u11 then
                                        u11:Destroy()
                                    end

                                    u146(u55)
                                    task.delay(0.2, function()
                                        u189:Disconnect()
                                    end)
                                end)

                                u187:Disconnect()
                            end)
                        end)
                    end
                else
                    local _HumanoidRootPart6 = game.Players.LocalPlayer.Character.HumanoidRootPart
                    local u191 = nil

                    u45 = true
                    game.Players.LocalPlayer.Character.Humanoid.AutoRotate = false

                    if (u19 - _HumanoidRootPart6.CFrame.Position).Magnitude >= (u20 - _HumanoidRootPart6.CFrame.Position).Magnitude then
                        u9 = false
                    else
                        u9 = true
                    end

                    local _LinearVelocity2 = Instance.new('LinearVelocity')

                    _LinearVelocity2.Attachment0 = Instance.new('Attachment', _HumanoidRootPart6)
                    _LinearVelocity2.MaxForce = math.huge
                    _LinearVelocity2.Parent = _HumanoidRootPart6

                    u184(u22[u21])
                    u176()

                    local _ = game:GetService('RunService').Stepped:Connect(function()
                        u11 = game.Players.LocalPlayer.Character:FindFirstChild('Freeze')

                        if u11 then
                            u11:Destroy()
                        end

                        u141(u55)

                        _HumanoidRootPart6 = game.Players.LocalPlayer.Character.HumanoidRootPart
                        u15 = (u55.Character.HumanoidRootPart.Position - _HumanoidRootPart6.Position).Unit
                        u18 = u55.Character.HumanoidRootPart.CFrame.LookVector
                        u23 = Vector3.new(u15.X, 0, u15.Z).Unit
                        u24 = Vector3.new(u23.Z, 0, -u23.X)
                        u25 = Vector3.new(-u23.Z, 0, u23.X)
                        u14 = u55.Character.HumanoidRootPart.AssemblyLinearVelocity
                        _HumanoidRootPart6 = game.Players.LocalPlayer.Character.HumanoidRootPart
                        u26 = u55.Character.HumanoidRootPart.Position + u24 * u32
                        u27 = u55.Character.HumanoidRootPart.Position + u25 * u32
                        u16 = u26 + u28 * u46 + u14 * u44
                        u17 = u27 + u29 * u46 + u14 * u44

                        if u9 then
                            u10 = u16 - _HumanoidRootPart6.Position
                            u40 = Vector3.new(u10.X, 0, u10.Z).Unit
                            _LinearVelocity2.VectorVelocity = u40 * 100
                        else
                            u10 = u17 - _HumanoidRootPart6.Position
                            u40 = Vector3.new(u10.X, 0, u10.Z).Unit
                            _LinearVelocity2.VectorVelocity = u40 * 100
                        end

                        task.delay(0.14, function()
                            _LinearVelocity2:Destroy()

                            u45 = false
                            game.Players.LocalPlayer.Character.Humanoid.AutoRotate = true

                            local u193 = nil

                            u193 = game:GetService('RunService').Stepped:Connect(function()
                                u11 = game.Players.LocalPlayer.Character:FindFirstChild('Freeze')

                                if u11 then
                                    u11:Destroy()
                                end

                                u146(u55)
                                task.delay(0.2, function()
                                    u193:Disconnect()
                                end)
                            end)

                            u191:Disconnect()
                        end)
                    end)
                end
            end
        end)
    end
end)
_UserInputService.InputBegan:Connect(function(p194, p195)
    if not p195 then
        if p194.KeyCode == Enum.KeyCode.V then
            local v196, v197, v198 = pairs(game.Players:GetChildren())

            while true do
                local v199, v200 = v196(v197, v198)

                if v199 == nil then
                    break
                end

                v198 = v199

                if v200 ~= game.Players.LocalPlayer and v200.Name ~= 'Weakest Dummy' then
                    u54 = v200
                end
            end

            if u54 or game.Workspace.Live:FindFirstChild('Weakest Dummy') then
                u60 = not u60

                if u60 then
                    _huge = math.huge

                    GetTarget()
                elseif u55 ~= _WeakestDummy then
                    u116(u55.Character)

                    u55 = nil
                else
                    u116(u55)

                    u55 = nil
                end
            end
        end
        if u60 and (u55 and (p194.KeyCode == Enum.KeyCode.C or p194.KeyCode == Enum.KeyCode.DPadUp)) then
            local _HumanoidRootPart7 = game.Players.LocalPlayer.Character.HumanoidRootPart

            if game.Players.LocalPlayer.Character:FindFirstChild('Freeze') then
                return
            end
            if game.Players.LocalPlayer.Character:FindFirstChild('NoDash') then
                return
            end
            if game.Players.LocalPlayer.Character:FindFirstChild('Slowed') then
                return
            end
            if game.Players.LocalPlayer.Character:FindFirstChild('ComboStun') then
                return
            end
            if _HumanoidRootPart7.Position.Y <= 442 then
                if u55 == nil or u55 ~= _WeakestDummy then
                    if u55 ~= nil and (u55 ~= _WeakestDummy and u55.Character.HumanoidRootPart.Position.Y <= 448) then
                        local _HumanoidRootPart8 = game.Players.LocalPlayer.Character.HumanoidRootPart

                        if (u55.Character.HumanoidRootPart.CFrame.Position - _HumanoidRootPart8.CFrame.Position).Magnitude <= u8 and u57 == true then
                            u12 = true

                            local _LinearVelocity3 = Instance.new('LinearVelocity')

                            _LinearVelocity3.Attachment0 = Instance.new('Attachment', _HumanoidRootPart8)
                            _LinearVelocity3.MaxForce = math.huge
                            _LinearVelocity3.Parent = _HumanoidRootPart8
                            click = true
                            u57 = false
                            u2 = false
                            u53 = true
                            u52 = true

                            u107()

                            if u2 == false then
                                task.delay(u51, function()
                                    _LinearVelocity3:Destroy()

                                    u45 = false
                                    u53 = false
                                    u2 = true
                                    u6 = true

                                    local u204 = nil

                                    u204 = game:GetService('RunService').Stepped:Connect(function()
                                        u146(u55)
                                        task.delay(0.2, function()
                                            u204:Disconnect()
                                        end)
                                    end)

                                    task.delay(u39, function()
                                        u57 = true
                                    end)
                                    task.delay(0.45, function()
                                        u12 = false
                                    end)
                                end)

                                local u205 = nil

                                u205 = game:GetService('RunService').Stepped:Connect(function()
                                    if u53 then
                                        if (u55.Character.HumanoidRootPart.Position - _HumanoidRootPart8.Position).Magnitude <= u42 then
                                            u168()

                                            click = false
                                        end
                                    else
                                        u205:Disconnect()
                                    end
                                end)

                                local _Unit3 = (u55.Character.HumanoidRootPart.Position - _HumanoidRootPart8.Position).Unit

                                u18 = u55.Character.HumanoidRootPart.CFrame.LookVector
                                u19 = u55.Character.HumanoidRootPart.CFrame.Position + u55.Character.HumanoidRootPart.CFrame.RightVector * 2
                                u20 = u55.Character.HumanoidRootPart.CFrame.Position - u55.Character.HumanoidRootPart.CFrame.RightVector * 2
                                u23 = Vector3.new(_Unit3.X, 0, _Unit3.Z).Unit
                                u24 = Vector3.new(u23.Z, 0, -u23.X)
                                u25 = Vector3.new(-u23.Z, 0, u23.X)
                                u26 = u55.Character.HumanoidRootPart.Position + u24 * u32
                                u27 = u55.Character.HumanoidRootPart.Position + u25 * u32
                                u28 = (u26 - _HumanoidRootPart8.Position).Unit
                                u29 = (u27 - _HumanoidRootPart8.Position).Unit
                                u30 = (u26 - _HumanoidRootPart8.Position).Unit
                                u31 = (u27 - _HumanoidRootPart8.Position).Unit

                                if (u19 - _HumanoidRootPart8.CFrame.Position).Magnitude >= (u20 - _HumanoidRootPart8.CFrame.Position).Magnitude then
                                    u9 = false

                                    if u18:Dot(_Unit3) >= 0 then
                                        if u18:Dot(_Unit3) > 0 then
                                            u38 = true
                                            u45 = true

                                            u172()

                                            game.Players.LocalPlayer.Character.Humanoid.AutoRotate = false

                                            local u207 = nil

                                            u207 = game:GetService('RunService').Stepped:Connect(function()
                                                u132(u55, -1)

                                                if u53 == false then
                                                    u207:Disconnect()
                                                end
                                            end)
                                        end
                                    else
                                        u38 = false
                                        u45 = true

                                        u180()

                                        game.Players.LocalPlayer.Character.Humanoid.AutoRotate = false

                                        local u208 = nil

                                        u208 = game:GetService('RunService').Stepped:Connect(function()
                                            u132(u55, 1)

                                            if u53 == false then
                                                u208:Disconnect()
                                            end
                                        end)
                                    end
                                else
                                    u9 = true

                                    if u18:Dot(_Unit3) >= 0 then
                                        if u18:Dot(_Unit3) > 0 then
                                            u38 = true
                                            u45 = true

                                            u180()

                                            game.Players.LocalPlayer.Character.Humanoid.AutoRotate = false

                                            local u209 = nil

                                            u209 = game:GetService('RunService').Stepped:Connect(function()
                                                u132(u55, 1)

                                                if u53 == false then
                                                    u209:Disconnect()
                                                end
                                            end)
                                        end
                                    else
                                        u38 = false
                                        u45 = true

                                        u172()

                                        game.Players.LocalPlayer.Character.Humanoid.AutoRotate = false

                                        local u210 = nil

                                        u210 = game:GetService('RunService').Stepped:Connect(function()
                                            u132(u55, -1)

                                            if u53 == false then
                                                u210:Disconnect()
                                            end
                                        end)
                                    end
                                end

                                local u211 = nil

                                u211 = game:GetService('RunService').Stepped:Connect(function()
                                    if u53 then
                                        if u55 ~= nil and u55 ~= _WeakestDummy then
                                            _HumanoidRootPart8 = game.Players.LocalPlayer.Character.HumanoidRootPart
                                            _Unit3 = (u55.Character.HumanoidRootPart.Position - _HumanoidRootPart8.Position).Unit
                                            u18 = u55.Character.HumanoidRootPart.CFrame.LookVector
                                            u23 = Vector3.new(_Unit3.X, 0, _Unit3.Z).Unit
                                            u24 = Vector3.new(u23.Z, 0, -u23.X)
                                            u25 = Vector3.new(-u23.Z, 0, u23.X)
                                            u14 = u55.Character.HumanoidRootPart.AssemblyLinearVelocity
                                            _HumanoidRootPart8 = game.Players.LocalPlayer.Character.HumanoidRootPart
                                            u26 = u55.Character.HumanoidRootPart.Position + u24 * u32
                                            u27 = u55.Character.HumanoidRootPart.Position + u25 * u32
                                            u16 = u26 + u28 * u46 + u14 * u44
                                            u17 = u27 + u29 * u46 + u14 * u44

                                            if u9 then
                                                u10 = u16 - _HumanoidRootPart8.Position
                                                u40 = Vector3.new(u10.X, 0, u10.Z).Unit
                                                _LinearVelocity3.VectorVelocity = u40 * u50
                                            else
                                                u10 = u17 - _HumanoidRootPart8.Position
                                                u40 = Vector3.new(u10.X, 0, u10.Z).Unit
                                                _LinearVelocity3.VectorVelocity = u40 * u50
                                            end

                                            task.delay(u51, function()
                                                u53 = false
                                            end)
                                        end
                                    else
                                        u211:Disconnect()
                                    end
                                end)
                            end
                        end
                    end
                elseif u55.HumanoidRootPart.Position.Y <= 448 then
                    local _HumanoidRootPart9 = game.Players.LocalPlayer.Character.HumanoidRootPart

                    if (u55.HumanoidRootPart.CFrame.Position - _HumanoidRootPart9.CFrame.Position).Magnitude <= u8 and u57 == true then
                        local _LinearVelocity4 = Instance.new('LinearVelocity')

                        _LinearVelocity4.Attachment0 = Instance.new('Attachment', _HumanoidRootPart9)
                        _LinearVelocity4.MaxForce = math.huge
                        u12 = true
                        _LinearVelocity4.Parent = _HumanoidRootPart9
                        click = true
                        u57 = false
                        u2 = false
                        u53 = true
                        u52 = true

                        u107()

                        if u2 == false then
                            task.delay(u51, function()
                                _LinearVelocity4:Destroy()

                                u6 = true
                                u45 = false
                                u53 = false
                                u2 = true

                                local u214 = nil

                                u214 = game:GetService('RunService').Stepped:Connect(function()
                                    u146(u55)
                                    task.delay(0.2, function()
                                        u214:Disconnect()
                                    end)
                                end)

                                task.delay(u39, function()
                                    u57 = true
                                end)
                                task.delay(0.45, function()
                                    u12 = false
                                end)
                            end)

                            local u215 = nil

                            u215 = game:GetService('RunService').Stepped:Connect(function()
                                if u53 then
                                    if (u55.HumanoidRootPart.Position - _HumanoidRootPart9.Position).Magnitude <= u42 then
                                        u168()

                                        click = false
                                    end
                                else
                                    u215:Disconnect()
                                end
                            end)
                            u15 = (u55.HumanoidRootPart.Position - _HumanoidRootPart9.Position).Unit
                            u18 = u55.HumanoidRootPart.CFrame.LookVector
                            u23 = Vector3.new(u15.X, 0, u15.Z).Unit
                            u24 = Vector3.new(u23.Z, 0, -u23.X)
                            u25 = Vector3.new(-u23.Z, 0, u23.X)
                            u19 = u55.HumanoidRootPart.CFrame.Position + u55.HumanoidRootPart.CFrame.RightVector * 2
                            u20 = u55.HumanoidRootPart.CFrame.Position - u55.HumanoidRootPart.CFrame.RightVector * 2
                            u26 = u55.HumanoidRootPart.Position + u24 * u32
                            u27 = u55.HumanoidRootPart.Position + u25 * u32
                            u28 = (u26 - _HumanoidRootPart9.Position).Unit
                            u29 = (u27 - _HumanoidRootPart9.Position).Unit
                            u30 = (u26 - _HumanoidRootPart9.Position).Unit
                            u31 = (u27 - _HumanoidRootPart9.Position).Unit

                            if (u19 - _HumanoidRootPart9.CFrame.Position).Magnitude >= (u20 - _HumanoidRootPart9.CFrame.Position).Magnitude then
                                u9 = false

                                if u18:Dot(u15) >= 0 then
                                    if u18:Dot(u15) > 0 then
                                        u38 = true
                                        u45 = true

                                        u172()

                                        game.Players.LocalPlayer.Character.Humanoid.AutoRotate = false

                                        local u216 = nil

                                        u216 = game:GetService('RunService').Stepped:Connect(function()
                                            u132(u55, -1)

                                            if u53 == false then
                                                u216:Disconnect()
                                            end
                                        end)
                                    end
                                else
                                    u38 = false
                                    u45 = true

                                    u180()

                                    game.Players.LocalPlayer.Character.Humanoid.AutoRotate = false

                                    local u217 = nil

                                    u217 = game:GetService('RunService').Stepped:Connect(function()
                                        u132(u55, 1)

                                        if u53 == false then
                                            u217:Disconnect()
                                        end
                                    end)
                                end
                            else
                                u9 = true

                                if u18:Dot(u15) >= 0 then
                                    if u18:Dot(u15) > 0 then
                                        u38 = true
                                        u45 = true

                                        u180()

                                        game.Players.LocalPlayer.Character.Humanoid.AutoRotate = false

                                        local u218 = nil

                                        u218 = game:GetService('RunService').Stepped:Connect(function()
                                            u132(u55, 1)

                                            if u53 == false then
                                                u218:Disconnect()
                                            end
                                        end)
                                    end
                                else
                                    u38 = false
                                    u45 = true

                                    u172()

                                    game.Players.LocalPlayer.Character.Humanoid.AutoRotate = false

                                    local u219 = nil

                                    u219 = game:GetService('RunService').Stepped:Connect(function()
                                        u132(u55, -1)

                                        if u53 == false then
                                            u219:Disconnect()
                                        end
                                    end)
                                end
                            end

                            local u220 = nil

                            u220 = game:GetService('RunService').Stepped:Connect(function()
                                if u53 then
                                    if u55 ~= nil and u55 == _WeakestDummy then
                                        u15 = (u55.HumanoidRootPart.Position - _HumanoidRootPart9.Position).Unit
                                        u23 = Vector3.new(u15.X, 0, u15.Z).Unit
                                        u24 = Vector3.new(u23.Z, 0, -u23.X)
                                        u25 = Vector3.new(-u23.Z, 0, u23.X)
                                        u14 = u55.HumanoidRootPart.AssemblyLinearVelocity
                                        _HumanoidRootPart9 = game.Players.LocalPlayer.Character.HumanoidRootPart
                                        u26 = u55.HumanoidRootPart.Position + u24 * u32
                                        u27 = u55.HumanoidRootPart.Position + u25 * u32
                                        u16 = u26 + u28 * u46 + u14 * u44
                                        u17 = u27 + u29 * u46 + u14 * u44

                                        if u9 then
                                            u10 = u16 - _HumanoidRootPart9.Position
                                            u40 = Vector3.new(u10.X, 0, u10.Z).Unit
                                            _LinearVelocity4.VectorVelocity = u40 * u50
                                        else
                                            u10 = u17 - _HumanoidRootPart9.Position
                                            u40 = Vector3.new(u10.X, 0, u10.Z).Unit
                                            _LinearVelocity4.VectorVelocity = u40 * u50
                                        end

                                        task.delay(u51, function()
                                            u53 = false
                                        end)
                                    end
                                else
                                    u220:Disconnect()
                                end
                            end)
                        end
                    end
                end
            end
        end
    end
end)
_ImageButton.MouseButton1Click:Connect(function()
    local _HumanoidRootPart10 = game.Players.LocalPlayer.Character.HumanoidRootPart

    if game.Players.LocalPlayer.Character:FindFirstChild('Freeze') then
        return
    elseif game.Players.LocalPlayer.Character:FindFirstChild('NoDash') then
        return
    elseif game.Players.LocalPlayer.Character:FindFirstChild('Slowed') then
        return
    elseif not game.Players.LocalPlayer.Character:FindFirstChild('ComboStun') then
        if _HumanoidRootPart10.Position.Y <= 442 and (u60 and u55) then
            if u55 == nil or u55 ~= _WeakestDummy then
                if u55 ~= nil and (u55 ~= _WeakestDummy and u55.Character.HumanoidRootPart.Position.Y <= 448) then
                    local _HumanoidRootPart11 = game.Players.LocalPlayer.Character.HumanoidRootPart

                    if (u55.Character.HumanoidRootPart.CFrame.Position - _HumanoidRootPart11.CFrame.Position).Magnitude <= u8 and u57 == true then
                        local _LinearVelocity5 = Instance.new('LinearVelocity')

                        _LinearVelocity5.Attachment0 = Instance.new('Attachment', _HumanoidRootPart11)
                        _LinearVelocity5.MaxForce = math.huge
                        _LinearVelocity5.Parent = _HumanoidRootPart11
                        click = true
                        u12 = true
                        u57 = false
                        u2 = false
                        u53 = true
                        u52 = true

                        u107()

                        if u2 == false then
                            task.delay(u51, function()
                                u45 = false

                                _LinearVelocity5:Destroy()

                                u53 = false
                                u2 = true
                                u6 = true

                                local u224 = nil

                                u224 = game:GetService('RunService').Stepped:Connect(function()
                                    u146(u55)
                                    task.delay(0.2, function()
                                        u224:Disconnect()
                                    end)
                                end)

                                task.delay(u39, function()
                                    u57 = true
                                end)
                                task.delay(0.45, function()
                                    u12 = false
                                end)
                            end)

                            local u225 = nil

                            u225 = game:GetService('RunService').Stepped:Connect(function()
                                if u53 then
                                    if (u55.Character.HumanoidRootPart.Position - _HumanoidRootPart11.Position).Magnitude <= u42 then
                                        u168()

                                        click = false
                                    end
                                else
                                    u225:Disconnect()
                                end
                            end)
                            u15 = (u55.Character.HumanoidRootPart.Position - _HumanoidRootPart11.Position).Unit
                            u18 = u55.Character.HumanoidRootPart.CFrame.LookVector
                            u23 = Vector3.new(u15.X, 0, u15.Z).Unit
                            u24 = Vector3.new(u23.Z, 0, -u23.X)
                            u25 = Vector3.new(-u23.Z, 0, u23.X)
                            u19 = u55.Character.HumanoidRootPart.CFrame.Position + u55.Character.HumanoidRootPart.CFrame.RightVector * 2
                            u20 = u55.Character.HumanoidRootPart.CFrame.Position - u55.Character.HumanoidRootPart.CFrame.RightVector * 2
                            u26 = u55.Character.HumanoidRootPart.Position + u24 * u32
                            u27 = u55.Character.HumanoidRootPart.Position + u25 * u32
                            u28 = (u26 - _HumanoidRootPart11.Position).Unit
                            u29 = (u27 - _HumanoidRootPart11.Position).Unit
                            u30 = (u26 - _HumanoidRootPart11.Position).Unit
                            u31 = (u27 - _HumanoidRootPart11.Position).Unit

                            if (u19 - _HumanoidRootPart11.CFrame.Position).Magnitude >= (u20 - _HumanoidRootPart11.CFrame.Position).Magnitude then
                                u9 = false

                                if u18:Dot(u15) >= 0 then
                                    if u18:Dot(u15) > 0 then
                                        u38 = true
                                        u45 = true

                                        u172()

                                        game.Players.LocalPlayer.Character.Humanoid.AutoRotate = false

                                        local u226 = nil

                                        u226 = game:GetService('RunService').Stepped:Connect(function()
                                            u132(u55, -1)

                                            if u53 == false then
                                                u226:Disconnect()
                                            end
                                        end)
                                    end
                                else
                                    u38 = false
                                    u45 = true

                                    u180()

                                    game.Players.LocalPlayer.Character.Humanoid.AutoRotate = false

                                    local u227 = nil

                                    u227 = game:GetService('RunService').Stepped:Connect(function()
                                        u132(u55, 1)

                                        if u53 == false then
                                            u227:Disconnect()
                                        end
                                    end)
                                end
                            else
                                u9 = true

                                if u18:Dot(u15) >= 0 then
                                    if u18:Dot(u15) > 0 then
                                        u38 = true
                                        u45 = true

                                        u180()

                                        game.Players.LocalPlayer.Character.Humanoid.AutoRotate = false

                                        local u228 = nil

                                        u228 = game:GetService('RunService').Stepped:Connect(function()
                                            u132(u55, 1)

                                            if u53 == false then
                                                u228:Disconnect()
                                            end
                                        end)
                                    end
                                else
                                    u38 = false
                                    u45 = true

                                    u172()

                                    game.Players.LocalPlayer.Character.Humanoid.AutoRotate = false

                                    local u229 = nil

                                    u229 = game:GetService('RunService').Stepped:Connect(function()
                                        u132(u55, -1)

                                        if u53 == false then
                                            u229:Disconnect()
                                        end
                                    end)
                                end
                            end

                            local u230 = nil

                            u230 = game:GetService('RunService').Stepped:Connect(function()
                                if u53 then
                                    if u55 ~= nil and u55 ~= _WeakestDummy then
                                        _HumanoidRootPart11 = game.Players.LocalPlayer.Character.HumanoidRootPart
                                        u15 = (u55.Character.HumanoidRootPart.Position - _HumanoidRootPart11.Position).Unit
                                        u18 = u55.Character.HumanoidRootPart.CFrame.LookVector
                                        u23 = Vector3.new(u15.X, 0, u15.Z).Unit
                                        u24 = Vector3.new(u23.Z, 0, -u23.X)
                                        u25 = Vector3.new(-u23.Z, 0, u23.X)
                                        u14 = u55.Character.HumanoidRootPart.AssemblyLinearVelocity
                                        _HumanoidRootPart11 = game.Players.LocalPlayer.Character.HumanoidRootPart
                                        u26 = u55.Character.HumanoidRootPart.Position + u24 * u32
                                        u27 = u55.Character.HumanoidRootPart.Position + u25 * u32
                                        u16 = u26 + u28 * u46 + u14 * u44
                                        u17 = u27 + u29 * u46 + u14 * u44

                                        if u9 then
                                            u10 = u16 - _HumanoidRootPart11.Position
                                            u40 = Vector3.new(u10.X, 0, u10.Z).Unit
                                            _LinearVelocity5.VectorVelocity = u40 * u50
                                        else
                                            u10 = u17 - _HumanoidRootPart11.Position
                                            u40 = Vector3.new(u10.X, 0, u10.Z).Unit
                                            _LinearVelocity5.VectorVelocity = u40 * u50
                                        end

                                        task.delay(u51, function()
                                            u53 = false
                                        end)
                                    end
                                else
                                    u230:Disconnect()
                                end
                            end)
                        end
                    end
                end
            elseif u55.HumanoidRootPart.Position.Y <= 448 then
                local _HumanoidRootPart12 = game.Players.LocalPlayer.Character.HumanoidRootPart

                if (u55.HumanoidRootPart.CFrame.Position - _HumanoidRootPart12.CFrame.Position).Magnitude <= u8 and u57 == true then
                    local _LinearVelocity6 = Instance.new('LinearVelocity')

                    _LinearVelocity6.Attachment0 = Instance.new('Attachment', _HumanoidRootPart12)
                    _LinearVelocity6.MaxForce = math.huge
                    _LinearVelocity6.Parent = _HumanoidRootPart12
                    click = true
                    u57 = false
                    u2 = false
                    u53 = true
                    u12 = true
                    u52 = true

                    u107()

                    if u2 == false then
                        task.delay(u51, function()
                            u45 = false
                            u53 = false

                            _LinearVelocity6:Destroy()

                            u2 = true
                            u6 = true

                            local u233 = nil

                            u233 = game:GetService('RunService').Stepped:Connect(function()
                                u146(u55)
                                task.delay(0.2, function()
                                    u233:Disconnect()
                                end)
                            end)

                            task.delay(u39, function()
                                u57 = true
                            end)
                            task.delay(0.45, function()
                                u12 = false
                            end)
                        end)

                        local u234 = nil

                        u234 = game:GetService('RunService').Stepped:Connect(function()
                            if u53 then
                                if (u55.HumanoidRootPart.Position - _HumanoidRootPart12.Position).Magnitude <= u42 then
                                    u168()

                                    click = false
                                end
                            else
                                u234:Disconnect()
                            end
                        end)
                        u15 = (u55.HumanoidRootPart.Position - _HumanoidRootPart12.Position).Unit
                        u18 = u55.HumanoidRootPart.CFrame.LookVector
                        u19 = u55.HumanoidRootPart.CFrame.Position + u55.HumanoidRootPart.CFrame.RightVector * 2
                        u20 = u55.HumanoidRootPart.CFrame.Position - u55.HumanoidRootPart.CFrame.RightVector * 2
                        u23 = Vector3.new(u15.X, 0, u15.Z).Unit
                        u24 = Vector3.new(u23.Z, 0, -u23.X)
                        u25 = Vector3.new(-u23.Z, 0, u23.X)
                        u26 = u55.HumanoidRootPart.Position + u24 * u32
                        u27 = u55.HumanoidRootPart.Position + u25 * u32
                        u28 = (u26 - _HumanoidRootPart12.Position).Unit
                        u29 = (u27 - _HumanoidRootPart12.Position).Unit
                        u30 = (u26 - _HumanoidRootPart12.Position).Unit
                        u31 = (u27 - _HumanoidRootPart12.Position).Unit

                        if (u19 - _HumanoidRootPart12.CFrame.Position).Magnitude >= (u20 - _HumanoidRootPart12.CFrame.Position).Magnitude then
                            u9 = false

                            if u18:Dot(u15) >= 0 then
                                if u18:Dot(u15) > 0 then
                                    u38 = true
                                    u45 = true

                                    u172()

                                    game.Players.LocalPlayer.Character.Humanoid.AutoRotate = false

                                    local u235 = nil

                                    u235 = game:GetService('RunService').Stepped:Connect(function()
                                        u132(u55, -1)

                                        if u53 == false then
                                            u235:Disconnect()
                                        end
                                    end)
                                end
                            else
                                u38 = false
                                u45 = true

                                u180()

                                game.Players.LocalPlayer.Character.Humanoid.AutoRotate = false

                                local u236 = nil

                                u236 = game:GetService('RunService').Stepped:Connect(function()
                                    u132(u55, 1)

                                    if u53 == false then
                                        u236:Disconnect()
                                    end
                                end)
                            end
                        else
                            u9 = true

                            if u18:Dot(u15) >= 0 then
                                if u18:Dot(u15) > 0 then
                                    u38 = true
                                    u45 = true

                                    u180()

                                    game.Players.LocalPlayer.Character.Humanoid.AutoRotate = false

                                    local u237 = nil

                                    u237 = game:GetService('RunService').Stepped:Connect(function()
                                        u132(u55, 1)

                                        if u53 == false then
                                            u237:Disconnect()
                                        end
                                    end)
                                end
                            else
                                u38 = false
                                u45 = true

                                u172()

                                game.Players.LocalPlayer.Character.Humanoid.AutoRotate = false

                                local u238 = nil

                                u238 = game:GetService('RunService').Stepped:Connect(function()
                                    u132(u55, -1)

                                    if u53 == false then
                                        u238:Disconnect()
                                    end
                                end)
                            end
                        end

                        local u239 = nil

                        u239 = game:GetService('RunService').Stepped:Connect(function()
                            if u53 then
                                if u55 ~= nil and u55 == _WeakestDummy then
                                    _HumanoidRootPart12 = game.Players.LocalPlayer.Character.HumanoidRootPart
                                    u15 = (u55.HumanoidRootPart.Position - _HumanoidRootPart12.Position).Unit
                                    u18 = u55.HumanoidRootPart.CFrame.LookVector
                                    u23 = Vector3.new(u15.X, 0, u15.Z).Unit
                                    u24 = Vector3.new(u23.Z, 0, -u23.X)
                                    u25 = Vector3.new(-u23.Z, 0, u23.X)
                                    u14 = u55.HumanoidRootPart.AssemblyLinearVelocity
                                    _HumanoidRootPart12 = game.Players.LocalPlayer.Character.HumanoidRootPart
                                    u26 = u55.HumanoidRootPart.Position + u24 * u32
                                    u27 = u55.HumanoidRootPart.Position + u25 * u32
                                    u16 = u26 + u28 * u46 + u14 * u44
                                    u17 = u27 + u29 * u46 + u14 * u44

                                    if u9 then
                                        u10 = u16 - _HumanoidRootPart12.Position
                                        u40 = Vector3.new(u10.X, 0, u10.Z).Unit
                                        _LinearVelocity6.VectorVelocity = u40 * u50
                                    else
                                        u10 = u17 - _HumanoidRootPart12.Position
                                        u40 = Vector3.new(u10.X, 0, u10.Z).Unit
                                        _LinearVelocity6.VectorVelocity = u40 * u50
                                    end

                                    task.delay(u51, function()
                                        u53 = false
                                    end)
                                end
                            else
                                u239:Disconnect()
                            end
                        end)
                    end
                end
            end
        end
    end
end)
_UserInputService.InputBegan:Connect(function(p240, p241)
    if not p241 then
        if p240.UserInputType == Enum.UserInputType.Keyboard and p240.KeyCode == Enum.KeyCode.RightAlt then
            u41 = not u41

            if u41 then
                _TextBox.Visible = true
                _TextBox2.Visible = true
                _TextBox3.Visible = true
                _TextBox4.Visible = true
                _TextBox5.Visible = true
                _TextBox6.Visible = true
                _TextBox7.Visible = true
                _TextLabel.Visible = true
                _TextLabel2.Visible = true
                _TextLabel3.Visible = true
                _TextLabel4.Visible = true
                _TextLabel5.Visible = true
                _TextLabel6.Visible = true
                _TextLabel7.Visible = true
                _Frame.Visible = true
                _Frame2.Visible = true
                _TextBox8.Visible = true
                _TextLabel8.Visible = true
            else
                _TextBox.Visible = false
                _TextBox2.Visible = false
                _TextBox3.Visible = false
                _TextBox4.Visible = false
                _TextBox5.Visible = false
                _TextBox6.Visible = false
                _TextBox7.Visible = false
                _TextLabel.Visible = false
                _TextLabel2.Visible = false
                _TextLabel3.Visible = false
                _TextLabel4.Visible = false
                _TextLabel5.Visible = false
                _TextLabel6.Visible = false
                _TextLabel7.Visible = false
                _Frame.Visible = false
                _Frame2.Visible = false
                _TextBox8.Visible = false
                _TextLabel8.Visible = false
            end
        end
    end
end)
_TextButton.MouseButton1Click:Connect(function()
    u41 = not u41

    if u41 then
        _TextBox.Visible = true
        _TextBox2.Visible = true
        _TextBox3.Visible = true
        _TextBox4.Visible = true
        _TextBox5.Visible = true
        _TextBox6.Visible = true
        _TextBox7.Visible = true
        _TextLabel.Visible = true
        _TextLabel2.Visible = true
        _TextLabel3.Visible = true
        _TextLabel4.Visible = true
        _TextLabel5.Visible = true
        _TextLabel6.Visible = true
        _TextLabel7.Visible = true
        _Frame.Visible = true
        _Frame2.Visible = true
        _TextBox8.Visible = true
        _TextLabel8.Visible = true
    else
        _TextBox.Visible = false
        _TextBox2.Visible = false
        _TextBox3.Visible = false
        _TextBox4.Visible = false
        _TextBox5.Visible = false
        _TextBox6.Visible = false
        _TextBox7.Visible = false
        _TextLabel.Visible = false
        _TextLabel2.Visible = false
        _TextLabel3.Visible = false
        _TextLabel4.Visible = false
        _TextLabel5.Visible = false
        _TextLabel6.Visible = false
        _TextLabel7.Visible = false
        _Frame.Visible = false
        _Frame2.Visible = false
        _TextBox8.Visible = false
        _TextLabel8.Visible = false
    end
end)

if game.Players.LocalPlayer.Character then
    u106(game.Players.LocalPlayer.Character)
end

game.Players.LocalPlayer.CharacterAdded:Connect(function(p242)
    u106(p242)
end)
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'For PC users',
    Text = 'Press V to highlight target and C to active side dash, press RightAlt to show/hide gui',
    Duration = 5,
})
