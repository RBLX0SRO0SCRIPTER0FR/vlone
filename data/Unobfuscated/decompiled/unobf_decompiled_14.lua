
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _CoreGui = game:GetService('CoreGui')
local _TweenService = game:GetService('TweenService')
local _LocalPlayer = _Players.LocalPlayer
local _CurrentCamera = workspace.CurrentCamera
local u8 = TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)

local function u12(p9, p10)
    if not p9 then
        return false
    end

    local v11 = p9:FindFirstChild('Backpack') and p9.Backpack:FindFirstChild(p10)

    if not v11 then
        if p9.Character then
            v11 = p9.Character:FindFirstChild(p10) or false
        else
            v11 = false
        end
    end

    return v11
end

local u13 = {
    Walk = '122150855457006',
    Run = '82598234841035',
    Idle = '133806214992291',
    Idle2 = '94970088341563',
    Jump = '782847020',
    Fall = '782846423',
    Climb = '782843869',
    Swim = '782844582',
    SwimIdle = '782845186',
}

local function u16(p14)
    if p14 then
        local _Animate = p14:WaitForChild('Animate', 2)

        if _Animate then
            _Animate.walk.WalkAnim.AnimationId = 'rbxassetid://' .. u13.Walk
            _Animate.run.RunAnim.AnimationId = 'rbxassetid://' .. u13.Run

            if _Animate.idle:FindFirstChild('Animation1') then
                _Animate.idle.Animation1.AnimationId = 'rbxassetid://' .. u13.Idle
            end
            if _Animate.idle:FindFirstChild('Animation2') then
                _Animate.idle.Animation2.AnimationId = 'rbxassetid://' .. u13.Idle2
            end

            _Animate.jump.JumpAnim.AnimationId = 'rbxassetid://' .. u13.Jump
            _Animate.fall.FallAnim.AnimationId = 'rbxassetid://' .. u13.Fall

            if _Animate:FindFirstChild('climb') then
                _Animate.climb.ClimbAnim.AnimationId = 'rbxassetid://' .. u13.Climb
            end
            if _Animate:FindFirstChild('swim') then
                _Animate.swim.Swim.AnimationId = 'rbxassetid://' .. u13.Swim
            end
            if _Animate:FindFirstChild('swimidle') then
                _Animate.swimidle.SwimIdle.AnimationId = 'rbxassetid://' .. u13.SwimIdle
            end
        end
    else
        return
    end
end
local function u29(p17)
    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Name = 'EchelonNotification'
    _ScreenGui.Parent = _CoreGui
    _ScreenGui.ResetOnSpawn = false

    local _Frame = Instance.new('Frame')

    _Frame.Size = UDim2.new(0, 200, 0, 50)
    _Frame.Position = UDim2.new(0.5, -100, 0.2, 0)
    _Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    _Frame.BorderSizePixel = 0
    _Frame.Parent = _ScreenGui

    local _UICorner = Instance.new('UICorner')

    _UICorner.CornerRadius = UDim.new(0, 8)
    _UICorner.Parent = _Frame

    local _UIStroke = Instance.new('UIStroke')

    _UIStroke.Color = Color3.fromRGB(100, 0, 150)
    _UIStroke.Thickness = 1.5
    _UIStroke.Parent = _Frame

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Size = UDim2.new(1, 0, 1, 0)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Text = p17
    _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.Font = Enum.Font.GothamBold
    _TextLabel.TextSize = 14
    _TextLabel.TextWrapped = true
    _TextLabel.Parent = _Frame

    local v23 = _TweenService:Create(_Frame, u8, {
        BackgroundColor3 = Color3.fromRGB(50, 0, 100),
    })
    local v24 = _TweenService:Create(_UIStroke, u8, {
        Color = Color3.fromRGB(150, 100, 200),
    })

    v23:Play()
    v24:Play()
    task.wait(3)

    local v25 = TweenInfo.new(0.5, Enum.EasingStyle.Sine)
    local v26 = _TweenService:Create(_Frame, v25, {BackgroundTransparency = 1})
    local v27 = _TweenService:Create(_UIStroke, v25, {Transparency = 1})
    local v28 = _TweenService:Create(_TextLabel, v25, {TextTransparency = 1})

    v26:Play()
    v27:Play()
    v28:Play()
    v26.Completed:Connect(function()
        _ScreenGui:Destroy()
    end)
end

local _ScreenGui2 = Instance.new('ScreenGui')

_ScreenGui2.Name = 'EchelonGUI'
_ScreenGui2.Parent = _CoreGui
_ScreenGui2.ResetOnSpawn = false

local _Frame2 = Instance.new('Frame')

_Frame2.Size = UDim2.new(0, 200, 0, 180)
_Frame2.Position = UDim2.new(0.5, -100, 0.5, -90)
_Frame2.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
_Frame2.BorderSizePixel = 0
_Frame2.Active = true
_Frame2.Draggable = true
_Frame2.Parent = _ScreenGui2

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 10)
_UICorner2.Parent = _Frame2

local _UIStroke2 = Instance.new('UIStroke')

_UIStroke2.Color = Color3.fromRGB(100, 0, 150)
_UIStroke2.Thickness = 1.5
_UIStroke2.Parent = _Frame2

local _Frame3 = Instance.new('Frame')

_Frame3.Size = UDim2.new(1, 0, 0, 25)
_Frame3.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
_Frame3.BorderSizePixel = 0
_Frame3.Parent = _Frame2

local _UICorner3 = Instance.new('UICorner')

_UICorner3.CornerRadius = UDim.new(0, 10)
_UICorner3.Parent = _Frame3

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(0.7, 0, 1, 0)
_TextLabel2.Position = UDim2.new(0.15, 0, 0, 0)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Text = 'Echelon'
_TextLabel2.TextColor3 = Color3.fromRGB(200, 150, 255)
_TextLabel2.Font = Enum.Font.GothamBold
_TextLabel2.TextSize = 16
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel2.Parent = _Frame3

local _Frame4 = Instance.new('Frame')

_Frame4.Size = UDim2.new(0, 10, 0, 10)
_Frame4.Position = UDim2.new(1, -10, 1, -10)
_Frame4.BackgroundColor3 = Color3.fromRGB(100, 0, 150)
_Frame4.BorderSizePixel = 0
_Frame4.Parent = _Frame2

local _UICorner4 = Instance.new('UICorner')

_UICorner4.CornerRadius = UDim.new(0, 4)
_UICorner4.Parent = _Frame4;

(function()
    local v39 = _TweenService:Create(_Frame2, u8, {
        BackgroundColor3 = Color3.fromRGB(50, 0, 100),
    })
    local v40 = _TweenService:Create(_UIStroke2, u8, {
        Color = Color3.fromRGB(150, 100, 200),
    })
    local v41 = _TweenService:Create(_TextLabel2, u8, {
        TextColor3 = Color3.fromRGB(255, 200, 255),
    })

    v39:Play()
    v40:Play()
    v41:Play()
end)()

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 25, 0, 25)
_TextButton.Position = UDim2.new(1, -30, 0, 0)
_TextButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
_TextButton.Text = 'X'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextSize = 14
_TextButton.Parent = _Frame3

local _UICorner5 = Instance.new('UICorner')

_UICorner5.CornerRadius = UDim.new(0, 6)
_UICorner5.Parent = _TextButton

_TextButton.MouseButton1Click:Connect(function()
    _ScreenGui2:Destroy()
end)

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0, 25, 0, 25)
_TextButton2.Position = UDim2.new(1, -60, 0, 0)
_TextButton2.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
_TextButton2.Text = '-'
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.TextSize = 14
_TextButton2.Parent = _Frame3

local _UICorner6 = Instance.new('UICorner')

_UICorner6.CornerRadius = UDim.new(0, 6)
_UICorner6.Parent = _TextButton2

local _ScrollingFrame = Instance.new('ScrollingFrame')

_ScrollingFrame.Size = UDim2.new(1, 0, 1, -25)
_ScrollingFrame.Position = UDim2.new(0, 0, 0, 25)
_ScrollingFrame.BackgroundTransparency = 1
_ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 150)
_ScrollingFrame.ScrollBarThickness = 6
_ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(100, 0, 150)
_ScrollingFrame.Parent = _Frame2

local u47 = false

_TextButton2.MouseButton1Click:Connect(function()
    u47 = not u47
    _Frame2.Size = u47 and UDim2.new(0, 200, 0, 25) or UDim2.new(0, 200, 0, 180)
    _TextButton2.Text = u47 and '+' or '-'
    _ScrollingFrame.Visible = not u47
end)

local u48 = false
local u49 = Vector2.new(150, 100)
local u50 = Vector2.new(400, 400)

_Frame4.InputBegan:Connect(function(p51)
    if p51.UserInputType == Enum.UserInputType.MouseButton1 then
        u48 = true
    end
end)
_Frame4.InputEnded:Connect(function(p52)
    if p52.UserInputType == Enum.UserInputType.MouseButton1 then
        u48 = false
    end
end)
_UserInputService.InputChanged:Connect(function(p53)
    if u48 and p53.UserInputType == Enum.UserInputType.MouseMovement then
        local v54 = _UserInputService:GetMouseLocation()
        local _AbsolutePosition = _Frame2.AbsolutePosition
        local v56 = math.clamp(v54.X - _AbsolutePosition.X, u49.X, u50.X)
        local v57 = math.clamp(v54.Y - _AbsolutePosition.Y, u49.Y, u50.Y)

        _Frame2.Size = UDim2.new(0, v56, 0, v57)

        local v58 = 0.18

        CreateShootButton.Position = UDim2.new(0.05, 0, 0.05, 0)
        ESPButton.Position = UDim2.new(0.05, 0, 0.05 + v58, 0)
        AnimButton.Position = UDim2.new(0.05, 0, 0.05 + 2 * v58, 0)
        CreateEmoteButton.Position = UDim2.new(0.05, 0, 0.05 + 3 * v58, 0)
        GunESPButton.Position = UDim2.new(0.05, 0, 0.05 + 4 * v58, 0)
        _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 160)
    end
end)

local u59 = false
local u60 = nil
local u61 = false
local _TextButton3 = Instance.new('TextButton')

_TextButton3.Size = UDim2.new(0.9, 0, 0, 25)
_TextButton3.Position = UDim2.new(0.05, 0, 0.05, 0)
_TextButton3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton3.Text = 'Create Shoot GUI'
_TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton3.Font = Enum.Font.GothamBold
_TextButton3.TextSize = 14
_TextButton3.Parent = _ScrollingFrame

local _UICorner7 = Instance.new('UICorner')

_UICorner7.CornerRadius = UDim.new(0, 6)
_UICorner7.Parent = _TextButton3

local function u83()
    local _ScreenGui3 = Instance.new('ScreenGui')

    _ScreenGui3.Name = 'EchelonShootGUI'
    _ScreenGui3.Parent = _CoreGui
    _ScreenGui3.ResetOnSpawn = false

    local _Frame5 = Instance.new('Frame')

    _Frame5.Size = UDim2.new(0, 150, 0, 50)
    _Frame5.Position = UDim2.new(0.5, -75, 0.3, 0)
    _Frame5.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    _Frame5.BorderSizePixel = 0
    _Frame5.Active = true
    _Frame5.Draggable = true
    _Frame5.Parent = _ScreenGui3

    local _UICorner8 = Instance.new('UICorner')

    _UICorner8.CornerRadius = UDim.new(0, 10)
    _UICorner8.Parent = _Frame5

    local _UIStroke3 = Instance.new('UIStroke')

    _UIStroke3.Color = Color3.fromRGB(100, 0, 150)
    _UIStroke3.Thickness = 1.5
    _UIStroke3.Parent = _Frame5

    local v68 = _TweenService:Create(_Frame5, u8, {
        BackgroundColor3 = Color3.fromRGB(50, 0, 100),
    })
    local v69 = _TweenService:Create(_UIStroke3, u8, {
        Color = Color3.fromRGB(150, 100, 200),
    })

    v68:Play()
    v69:Play()

    local _TextButton4 = Instance.new('TextButton')

    _TextButton4.Size = UDim2.new(0.9, 0, 0.8, 0)
    _TextButton4.Position = UDim2.new(0.05, 0, 0.1, 0)
    _TextButton4.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton4.Text = 'Shoot Murder'
    _TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton4.Font = Enum.Font.GothamBold
    _TextButton4.TextSize = 14
    _TextButton4.Parent = _Frame5

    local _UICorner9 = Instance.new('UICorner')

    _UICorner9.CornerRadius = UDim.new(0, 6)
    _UICorner9.Parent = _TextButton4

    local function v82()
        if u61 then
            return
        end

        u61 = true

        local _Character = _LocalPlayer.Character

        if u12(_LocalPlayer, 'Gun') and _Character then
            local v73 = _LocalPlayer.Backpack:FindFirstChild('Gun') or _Character:FindFirstChild('Gun')
            local _Humanoid = _Character:FindFirstChildOfClass('Humanoid')

            if v73 and _Humanoid then
                _Humanoid:EquipTool(v73)
            end
        else
            u29("You don't have a Gun")
        end

        local v75 = _Players
        local v76, v77, v78 = pairs(v75:GetPlayers())
        local v79 = nil

        while true do
            local v80

            v78, v80 = v76(v77, v78)

            if v78 == nil then
                v80 = v79

                break
            end
            if v80 ~= _LocalPlayer and u12(v80, 'Knife') then
                break
            end
        end

        if v80 and v80.Character and v80.Character:FindFirstChild('HumanoidRootPart') then
            local u81 = {
                1,
                v80.Character.HumanoidRootPart.Position,
                'AH2',
            }

            pcall(function()
                if _Character and _Character:FindFirstChild('Gun') then
                    _Character.Gun.KnifeLocal.CreateBeam.RemoteFunction:InvokeServer(unpack(u81))
                end
            end)
        end

        task.wait(0.5)

        u61 = false
    end

    _TextButton4.MouseButton1Click:Connect(v82)

    return _ScreenGui3, v82
end

_TextButton3.MouseButton1Click:Connect(function()
    u59 = not u59
    _TextButton3.Text = u59 and 'Remove Shoot GUI' or 'Create Shoot GUI'
    _TextButton3.BackgroundColor3 = u59 and Color3.fromRGB(50, 0, 100) or Color3.fromRGB(0, 0, 0)

    if u59 then
        local v84, v85 = u83()

        triggerShoot = v85
        u60 = v84

        _UserInputService.InputBegan:Connect(function(p86, p87)
            if not p87 then
                if p86.KeyCode == Enum.KeyCode.E and u59 then
                    triggerShoot()
                end
            end
        end)
    elseif u60 then
        u60:Destroy()

        u60 = nil
    end
end)

local _TextButton5 = Instance.new('TextButton')

_TextButton5.Size = UDim2.new(0.9, 0, 0, 25)
_TextButton5.Position = UDim2.new(0.05, 0, 0.22999999999999998, 0)
_TextButton5.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton5.Text = 'ESP: OFF'
_TextButton5.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton5.Font = Enum.Font.GothamBold
_TextButton5.TextSize = 14
_TextButton5.Parent = _ScrollingFrame

local _UICorner10 = Instance.new('UICorner')

_UICorner10.CornerRadius = UDim.new(0, 6)
_UICorner10.Parent = _TextButton5

local u90 = false
local u91 = nil
local u92 = {}
local u93 = workspace:FindFirstChild('MM2_ESP') or Instance.new('Folder')

u93.Name = 'MM2_ESP'
u93.Parent = workspace

local function u99(p94, p95)
    if p94 and p94.Character then
        local _UserId = p94.UserId
        local u97 = u92[_UserId]

        if u97 and u97.Parent then
            u97.FillColor = p95

            return u97
        end
        if u97 then
            pcall(function()
                u97:Destroy()
            end)

            u92[_UserId] = nil
        end

        local _Highlight = Instance.new('Highlight')

        _Highlight.Name = p94.Name .. '_ESP'
        _Highlight.Adornee = p94.Character
        _Highlight.FillColor = p95
        _Highlight.OutlineColor = Color3.fromRGB(0, 0, 0)
        _Highlight.FillTransparency = 0.35
        _Highlight.OutlineTransparency = 0
        _Highlight.Parent = u93
        u92[_UserId] = _Highlight

        return _Highlight
    end
end
local function u102(p100)
    if p100 then
        local _UserId2 = p100.UserId

        if u92[_UserId2] then
            pcall(function()
                u92[_UserId2]:Destroy()
            end)

            u92[_UserId2] = nil
        end
    end
end
local function u107()
    local v103, v104, v105 = pairs(u92)

    while true do
        local u106

        v105, u106 = v103(v104, v105)

        if v105 == nil then
            break
        end

        pcall(function()
            u106:Destroy()
        end)

        u92[v105] = nil
    end
end

_TextButton5.MouseButton1Click:Connect(function()
    u90 = not u90
    _TextButton5.Text = u90 and 'ESP: ON' or 'ESP: OFF'
    _TextButton5.BackgroundColor3 = u90 and Color3.fromRGB(50, 0, 100) or Color3.fromRGB(0, 0, 0)

    if u90 then
        if u91 then
            u91:Disconnect()
        end

        u91 = _RunService.Heartbeat:Connect(function()
            if _LocalPlayer.Character then
                local v108 = _Players
                local v109, v110, v111 = pairs(v108:GetPlayers())
                local v112 = nil
                local v113 = nil

                while true do
                    local v114

                    v111, v114 = v109(v110, v111)

                    if v111 == nil then
                        break
                    end
                    if v114 ~= _LocalPlayer then
                        if u12(v114, 'Knife') then
                            v112 = v114
                        elseif u12(v114, 'Gun') then
                            v113 = v114
                        end
                    end
                end

                local v115 = _Players
                local v116, v117, v118 = pairs(v115:GetPlayers())

                while true do
                    local v119

                    v118, v119 = v116(v117, v118)

                    if v118 == nil then
                        break
                    end
                    if v119 ~= _LocalPlayer then
                        if v119.Character and v119.Character.Parent then
                            if v112 and v119 == v112 then
                                u99(v119, Color3.fromRGB(255, 0, 0))
                            elseif v113 and v119 == v113 then
                                u99(v119, Color3.fromRGB(0, 0, 255))
                            else
                                u99(v119, Color3.fromRGB(0, 255, 0))
                            end
                        else
                            u102(v119)
                        end
                    else
                        u102(v119)
                    end
                end

                local v120, v121, v122 = pairs(u92)

                while true do
                    local u123

                    v122, u123 = v120(v121, v122)

                    if v122 == nil then
                        break
                    end
                    if u123 and u123.Parent and not _Players:FindFirstChild((tostring(u123.Name):gsub('_ESP', ''))) then
                        pcall(function()
                            u123:Destroy()
                        end)

                        u92[v122] = nil
                    end
                end
            end
        end)
    else
        if u91 then
            u91:Disconnect()

            u91 = nil
        end

        u107()
    end
end)

local _TextButton6 = Instance.new('TextButton')

_TextButton6.Size = UDim2.new(0.9, 0, 0, 25)
_TextButton6.Position = UDim2.new(0.05, 0, 0.41, 0)
_TextButton6.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton6.Text = 'Apply Animations: OFF'
_TextButton6.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton6.Font = Enum.Font.GothamBold
_TextButton6.TextSize = 14
_TextButton6.Parent = _ScrollingFrame

local _UICorner11 = Instance.new('UICorner')

_UICorner11.CornerRadius = UDim.new(0, 6)
_UICorner11.Parent = _TextButton6

local u126 = false
local u127 = nil

_TextButton6.MouseButton1Click:Connect(function()
    u126 = not u126
    _TextButton6.Text = u126 and 'Apply Animations: ON' or 'Apply Animations: OFF'
    _TextButton6.BackgroundColor3 = u126 and Color3.fromRGB(50, 0, 100) or Color3.fromRGB(0, 0, 0)

    if u126 then
        pcall(function()
            u16(_LocalPlayer.Character)
        end)

        if u127 then
            u127:Disconnect()
        end

        u127 = _LocalPlayer.CharacterAdded:Connect(function(p128)
            pcall(function()
                u16(p128)
            end)
        end)
    elseif u127 then
        u127:Disconnect()

        u127 = nil
    end
end)

local u129 = false
local u130 = nil
local u131 = nil
local u132 = {}
local _TextButton7 = Instance.new('TextButton')

_TextButton7.Size = UDim2.new(0.9, 0, 0, 25)
_TextButton7.Position = UDim2.new(0.05, 0, 0.5900000000000001, 0)
_TextButton7.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton7.Text = 'Create Emote GUI'
_TextButton7.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton7.Font = Enum.Font.GothamBold
_TextButton7.TextSize = 14
_TextButton7.Parent = _ScrollingFrame

local _UICorner12 = Instance.new('UICorner')

_UICorner12.CornerRadius = UDim.new(0, 6)
_UICorner12.Parent = _TextButton7

local function u139()
    if u131 then
        u131:Stop()

        u131 = nil
    end

    local v135, v136, v137 = pairs(u132)

    while true do
        local v138

        v137, v138 = v135(v136, v137)

        if v137 == nil then
            break
        end

        v138:Disconnect()
    end

    u132 = {}
end
local function u161()
    local _ScreenGui4 = Instance.new('ScreenGui')

    _ScreenGui4.Name = 'EchelonEmoteGUI'
    _ScreenGui4.Parent = _CoreGui
    _ScreenGui4.ResetOnSpawn = false

    local _Frame6 = Instance.new('Frame')

    _Frame6.Size = UDim2.new(0, 50, 0, 50)
    _Frame6.Position = UDim2.new(0.5, -25, 0.5, -25)
    _Frame6.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    _Frame6.BorderSizePixel = 0
    _Frame6.Active = true
    _Frame6.Draggable = true
    _Frame6.Parent = _ScreenGui4

    local _UICorner13 = Instance.new('UICorner')

    _UICorner13.CornerRadius = UDim.new(0, 10)
    _UICorner13.Parent = _Frame6

    local _UIStroke4 = Instance.new('UIStroke')

    _UIStroke4.Color = Color3.fromRGB(100, 0, 150)
    _UIStroke4.Thickness = 1.5
    _UIStroke4.Parent = _Frame6

    local v144 = _TweenService:Create(_Frame6, u8, {
        BackgroundColor3 = Color3.fromRGB(50, 0, 100),
    })
    local v145 = _TweenService:Create(_UIStroke4, u8, {
        Color = Color3.fromRGB(150, 100, 200),
    })

    v144:Play()
    v145:Play()

    local _ImageButton = Instance.new('ImageButton')

    _ImageButton.Size = UDim2.new(0.9, 0, 0.9, 0)
    _ImageButton.Position = UDim2.new(0.05, 0, 0.05, 0)
    _ImageButton.BackgroundTransparency = 1
    _ImageButton.Image = 'rbxassetid://73944772549465'
    _ImageButton.Active = false
    _ImageButton.Parent = _Frame6

    _ImageButton.MouseButton1Click:Connect(function()
        local _Character2 = _LocalPlayer.Character

        if _Character2 then
            local _Humanoid2 = _Character2:FindFirstChildOfClass('Humanoid')
            local _HumanoidRootPart = _Character2:FindFirstChild('HumanoidRootPart')

            if _Humanoid2 and _HumanoidRootPart then
                if u131 and u131.IsPlaying then
                    u139()
                else
                    u139()

                    local _Animation = Instance.new('Animation')

                    _Animation.AnimationId = 'rbxassetid://14352343065'
                    u131 = _Humanoid2:LoadAnimation(_Animation)

                    u131:Play()
                    table.insert(u132, _RunService.Heartbeat:Connect(function()
                        if u131 and (u131.IsPlaying and _Humanoid2.MoveDirection.Magnitude > 0) then
                            u139()
                        end
                    end))

                    local v151, v152, v153 = pairs(_Character2:GetChildren())

                    while true do
                        local v154

                        v153, v154 = v151(v152, v153)

                        if v153 == nil then
                            break
                        end
                        if v154:IsA('BasePart') then
                            table.insert(u132, v154.Touched:Connect(function(p155)
                                local v156 = _Players:GetPlayerFromCharacter(p155.Parent)

                                if v156 and v156 ~= _LocalPlayer then
                                    u139()
                                end
                            end))
                        end
                    end

                    table.insert(u132, _UserInputService.InputBegan:Connect(function(p157, p158)
                        if not p158 then
                            if (p157.KeyCode == Enum.KeyCode.LeftShift or p157.KeyCode == Enum.KeyCode.RightShift) and (u131 and u131.IsPlaying) then
                                local _LookVector = _CurrentCamera.CFrame.LookVector
                                local _Unit = Vector3.new(_LookVector.X, 0, _LookVector.Z).Unit

                                _HumanoidRootPart.CFrame = CFrame.new(_HumanoidRootPart.Position, _HumanoidRootPart.Position + _Unit)
                            end
                        end
                    end))
                end
            else
                return
            end
        else
            return
        end
    end)

    return _ScreenGui4
end

_TextButton7.MouseButton1Click:Connect(function()
    u129 = not u129
    _TextButton7.Text = u129 and 'Remove Emote GUI' or 'Create Emote GUI'
    _TextButton7.BackgroundColor3 = u129 and Color3.fromRGB(50, 0, 100) or Color3.fromRGB(0, 0, 0)

    if u129 then
        u130 = u161()
    elseif u130 then
        u130:Destroy()

        u130 = nil

        u139()
    end
end)

local u162 = false
local u163 = nil
local u168 = {
    Add = function(_, p164, p165)
        local _BillboardGui = Instance.new('BillboardGui')

        _BillboardGui.Name = 'GunDropESP'
        _BillboardGui.AlwaysOnTop = true
        _BillboardGui.Size = UDim2.new(0, 200, 0, 50)
        _BillboardGui.StudsOffset = Vector3.new(0, 2, 0)
        _BillboardGui.Parent = p164

        local _TextLabel3 = Instance.new('TextLabel')

        _TextLabel3.Size = UDim2.new(1, 0, 1, 0)
        _TextLabel3.BackgroundTransparency = 1
        _TextLabel3.Text = p165.LabelText or 'Dropped Gun!'
        _TextLabel3.TextColor3 = p165.AccentColor or Color3.fromRGB(150, 100, 200)
        _TextLabel3.TextScaled = true
        _TextLabel3.Parent = _BillboardGui
        u168[p164] = _BillboardGui
    end,
}

local function u173()
    local v169, v170, v171 = pairs(u168)

    while true do
        local u172

        v171, u172 = v169(v170, v171)

        if v171 == nil then
            break
        end

        pcall(function()
            u172:Destroy()
        end)

        u168[v171] = nil
    end
end

local _TextButton8 = Instance.new('TextButton')

_TextButton8.Size = UDim2.new(0.9, 0, 0, 25)
_TextButton8.Position = UDim2.new(0.05, 0, 0.77, 0)
_TextButton8.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton8.Text = 'Gun ESP: OFF'
_TextButton8.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton8.Font = Enum.Font.GothamBold
_TextButton8.TextSize = 14
_TextButton8.Parent = _ScrollingFrame

local _UICorner14 = Instance.new('UICorner')

_UICorner14.CornerRadius = UDim.new(0, 6)
_UICorner14.Parent = _TextButton8

_TextButton8.MouseButton1Click:Connect(function()
    u162 = not u162
    _TextButton8.Text = u162 and 'Gun ESP: ON' or 'Gun ESP: OFF'
    _TextButton8.BackgroundColor3 = u162 and Color3.fromRGB(50, 0, 100) or Color3.fromRGB(0, 0, 0)

    if u162 then
        if u163 then
            u163:Disconnect()
        end

        u163 = workspace.DescendantAdded:Connect(function(p176)
            if u162 and p176.Name == 'GunDrop' then
                u168:Add(p176, {
                    AccentColor = Color3.fromRGB(150, 100, 200),
                    LabelText = 'Dropped Gun!',
                })
                u29('A gun has been dropped!')
            end
        end)

        local v177, v178, v179 = pairs(workspace:GetDescendants())

        while true do
            local v180

            v179, v180 = v177(v178, v179)

            if v179 == nil then
                break
            end
            if v180.Name == 'GunDrop' then
                u168:Add(v180, {
                    AccentColor = Color3.fromRGB(150, 100, 200),
                    LabelText = 'Dropped Gun!',
                })
            end
        end
    else
        if u163 then
            u163:Disconnect()

            u163 = nil
        end

        u173()
    end
end)
