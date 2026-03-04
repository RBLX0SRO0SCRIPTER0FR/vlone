
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _TweenService = game:GetService('TweenService')
local _Workspace = game:GetService('Workspace')

game:GetService('UserInputService')

local _LocalPlayer = _Players.LocalPlayer
local _CurrentCamera = _Workspace.CurrentCamera
local _PlayerGui = _LocalPlayer:WaitForChild('PlayerGui')

if _PlayerGui:FindFirstChild('AcxGui') then
    _PlayerGui.AcxGui:Destroy()
end

walkspeed_25 = true
stretched_screen = true

local u8 = false
local u9 = false
local u10 = false
local u11 = 100
local u12 = {}

local function v18(p13)
    if p13 and (p13 ~= _LocalPlayer and not u12[p13]) then
        local v14, v15 = pcall(function()
            return Drawing.new('Square')
        end)
        local v16, v17 = pcall(function()
            return Drawing.new('Line')
        end)

        u12[p13] = {
            Box = v14 and v15 and v15 or nil,
            Line = v16 and v17 and v17 or nil,
        }

        if u12[p13].Box then
            u12[p13].Box.Visible = false
            u12[p13].Box.Thickness = 1
            u12[p13].Box.Filled = false
        end
        if u12[p13].Line then
            u12[p13].Line.Visible = false
            u12[p13].Line.Thickness = 1
        end
    end
end

local v19, v20, v21 = ipairs(_Players:GetPlayers())
local u22 = u12

while true do
    local v23

    v21, v23 = v19(v20, v21)

    if v21 == nil then
        break
    end

    v18(v23)
end

_Players.PlayerAdded:Connect(v18)
_Players.PlayerRemoving:Connect(function(p24)
    local u25 = u22[p24]

    if u25 then
        if u25.Box then
            pcall(function()
                u25.Box:Remove()
            end)
        end
        if u25.Line then
            pcall(function()
                u25.Line:Remove()
            end)
        end

        u22[p24] = nil
    end
end)

local function u30(p26)
    if not (p26 and _CurrentCamera) then
        return false
    end

    local _Position = _CurrentCamera.CFrame.Position
    local v28 = p26.Position - _Position

    if v28.Magnitude == 0 then
        return true
    end

    local v29 = _Workspace:FindPartOnRay(Ray.new(_Position, v28.Unit * math.clamp(v28.Magnitude, 1, 1000)), _LocalPlayer.Character, false, true)

    if v29 then
        v29 = v29:IsDescendantOf(p26.Parent)
    end

    return v29
end
local function u43()
    local _huge = math.huge
    local v32 = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
    local v33 = _Players
    local v34, v35, v36 = pairs(v33:GetPlayers())
    local v37 = nil

    while true do
        local v38

        v36, v38 = v34(v35, v36)

        if v36 == nil then
            break
        end
        if v38 ~= _LocalPlayer and v38.Character and v38.Character:FindFirstChild('Head') then
            local _Head = v38.Character.Head
            local v40, v41 = _CurrentCamera:WorldToViewportPoint(_Head.Position)

            if v41 then
                local _Magnitude = (Vector2.new(v40.X, v40.Y) - v32).Magnitude

                if _Magnitude < u11 and _Magnitude < _huge then
                    if u30(_Head) then
                        v37 = _Head
                        _huge = _Magnitude
                    end
                end
            end
        end
    end

    return v37
end

local _ScreenGui = Instance.new('ScreenGui', _PlayerGui)

_ScreenGui.Name = 'AcxGui'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.IgnoreGuiInset = true

local _Frame = Instance.new('Frame', _ScreenGui)

_Frame.Size = UDim2.new(0, 380, 0, 280)
_Frame.Position = UDim2.new(0.5, -190, 0.5, -140)
_Frame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
_Frame.BorderSizePixel = 0
_Frame.Draggable = true
_Frame.Active = true
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 12)

local _UIStroke = Instance.new('UIStroke', _Frame)

_UIStroke.Thickness = 2
_UIStroke.Color = Color3.fromRGB(255, 40, 40)
_UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

local _Frame2 = Instance.new('Frame', _Frame)

_Frame2.Size = UDim2.new(0, 65, 0, 50)
_Frame2.Position = UDim2.new(0, 10, 0, 6)
_Frame2.BackgroundTransparency = 1
_Frame2.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_Frame2.BorderSizePixel = 0
Instance.new('UICorner', _Frame2).CornerRadius = UDim.new(0, 10)

local _ImageLabel = Instance.new('ImageLabel', _Frame2)

_ImageLabel.Size = UDim2.new(1, -4, 1, -4)
_ImageLabel.Position = UDim2.new(0, 2, 0, 2)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Image = 'rbxassetid://102695534400228'
_ImageLabel.ScaleType = Enum.ScaleType.Fit

local _TextLabel = Instance.new('TextLabel', _Frame)

_TextLabel.Size = UDim2.new(1, -95, 0, 38)
_TextLabel.Position = UDim2.new(0, 80, 0, 6)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 22
_TextLabel.TextColor3 = Color3.fromRGB(255, 50, 50)
_TextLabel.Text = 'FlickAcx v1.3 - [FPS] Flick'
_TextLabel.TextXAlignment = Enum.TextXAlignment.Left

local _ScrollingFrame = Instance.new('ScrollingFrame', _Frame)

_ScrollingFrame.Size = UDim2.new(1, -20, 0, 160)
_ScrollingFrame.Position = UDim2.new(0, 10, 0, 70)
_ScrollingFrame.BackgroundTransparency = 1
_ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 260)
_ScrollingFrame.ScrollBarThickness = 4
_ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(255, 50, 50)

local _UIListLayout = Instance.new('UIListLayout', _ScrollingFrame)

_UIListLayout.Padding = UDim.new(0, 10)
_UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

local function v56(p52, p53)
    local u54 = false
    local _TextButton = Instance.new('TextButton', _ScrollingFrame)

    _TextButton.Size = UDim2.new(0.9, 0, 0, 42)
    _TextButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    _TextButton.Font = Enum.Font.GothamBold
    _TextButton.TextSize = 18
    _TextButton.TextColor3 = Color3.fromRGB(255, 60, 60)
    _TextButton.Text = p52 .. ': OFF'
    _TextButton.AutoButtonColor = false
    Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 10)

    _TextButton.MouseEnter:Connect(function()
        _TweenService:Create(_TextButton, TweenInfo.new(0.25), {
            BackgroundColor3 = Color3.fromRGB(35, 35, 35),
        }):Play()
    end)
    _TextButton.MouseLeave:Connect(function()
        _TweenService:Create(_TextButton, TweenInfo.new(0.25), {
            BackgroundColor3 = Color3.fromRGB(20, 20, 20),
        }):Play()
    end)
    _TextButton.MouseButton1Click:Connect(function()
        u54 = not u54
        _TextButton.Text = p52 .. ': ' .. (u54 and 'ON' or 'OFF')
        _TextButton.TextColor3 = u54 and Color3.fromRGB(60, 255, 80) or Color3.fromRGB(255, 60, 60)

        p53(u54)
    end)
end

v56('Hitbox', function(p57)
    HITBOX_ENABLED = p57
end)
v56('Aimbot', function(p58)
    u8 = p58
end)
v56('ESP', function(p59)
    u9 = p59
end)
v56('ESP Tracer', function(p60)
    u10 = p60
end)

local _ImageLabel2 = Instance.new('ImageLabel', _Frame)

_ImageLabel2.Size = UDim2.new(0, 20, 0, 20)
_ImageLabel2.Position = UDim2.new(0.05, 0, 1, -28)
_ImageLabel2.BackgroundTransparency = 1
_ImageLabel2.Image = 'rbxthumb://type=Asset&id=108048443435742&w=420&h=420'

local _TextLabel2 = Instance.new('TextLabel', _Frame)

_TextLabel2.Size = UDim2.new(0, 200, 0, 20)
_TextLabel2.Position = UDim2.new(0.05, 25, 1, -28)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Font = Enum.Font.GothamBold
_TextLabel2.TextSize = 16
_TextLabel2.TextColor3 = Color3.fromRGB(255, 60, 60)
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel2.Text = '@AcxTheScripter'

local _ImageLabel3 = Instance.new('ImageLabel', _Frame)

_ImageLabel3.Size = UDim2.new(0, 20, 0, 20)
_ImageLabel3.Position = UDim2.new(0.6, 0, 1, -28)
_ImageLabel3.BackgroundTransparency = 1
_ImageLabel3.Image = 'rbxthumb://type=Asset&id=109951650888321&w=420&h=420'

local _TextLabel3 = Instance.new('TextLabel', _Frame)

_TextLabel3.Size = UDim2.new(0, 200, 0, 20)
_TextLabel3.Position = UDim2.new(0.6, 25, 1, -28)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Font = Enum.Font.GothamBold
_TextLabel3.TextSize = 16
_TextLabel3.TextColor3 = Color3.fromRGB(255, 60, 60)
_TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel3.Text = '@asiixacx'

local _TextButton2 = Instance.new('TextButton', _Frame)

_TextButton2.Size = UDim2.new(0, 28, 0, 28)
_TextButton2.Position = UDim2.new(1, -36, 0, 8)
_TextButton2.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
_TextButton2.Text = 'X'
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.TextSize = 20
_TextButton2.TextColor3 = Color3.fromRGB(255, 50, 50)
Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 8)

local _TextButton3 = Instance.new('TextButton', _ScreenGui)

_TextButton3.Size = UDim2.new(0, 38, 0, 38)
_TextButton3.Position = UDim2.new(0, 10, 0.5, -19)
_TextButton3.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
_TextButton3.Text = 'X'
_TextButton3.Font = Enum.Font.GothamBold
_TextButton3.TextSize = 22
_TextButton3.TextColor3 = Color3.fromRGB(255, 50, 50)
_TextButton3.Visible = false
Instance.new('UICorner', _TextButton3).CornerRadius = UDim.new(0, 10)

local _UIStroke2 = Instance.new('UIStroke', _TextButton3)

_UIStroke2.Color = Color3.fromRGB(255, 40, 40)
_UIStroke2.Thickness = 2

_TextButton2.MouseButton1Click:Connect(function()
    _Frame.Visible = false
    _TextButton3.Visible = true
end)
_TextButton3.MouseButton1Click:Connect(function()
    _Frame.Visible = true
    _TextButton3.Visible = false
end)

local u68 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local v69 = u68
local u70 = u68.WaitForChild(v69, 'Humanoid')
local u71 = false
local u72 = nil
local _Frame3 = Instance.new('Frame', _ScreenGui)

_Frame3.Size = UDim2.new(0, 210, 0, 60)
_Frame3.Position = UDim2.new(1, -230, 0, 20)
_Frame3.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
_Frame3.BorderSizePixel = 0
Instance.new('UICorner', _Frame3).CornerRadius = UDim.new(0, 15)

local _TextButton4 = Instance.new('TextButton', _Frame3)

_TextButton4.Size = UDim2.new(1, -6, 1, -6)
_TextButton4.Position = UDim2.new(0, 3, 0, 3)
_TextButton4.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton4.Text = 'Auto Jump: OFF'
_TextButton4.Font = Enum.Font.GothamBold
_TextButton4.TextSize = 20
_TextButton4.TextColor3 = Color3.fromRGB(255, 0, 0)
_TextButton4.AutoButtonColor = false
Instance.new('UICorner', _TextButton4).CornerRadius = UDim.new(0, 12)

local function v75()
    u71 = not u71

    if u71 then
        _TextButton4.Text = 'Auto Jump: ON'
        _TextButton4.TextColor3 = Color3.fromRGB(0, 255, 0)
        u72 = _RunService.Heartbeat:Connect(function()
            if u70 and u70:GetState() == Enum.HumanoidStateType.Running then
                u70:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end)
    else
        _TextButton4.Text = 'Auto Jump: OFF'
        _TextButton4.TextColor3 = Color3.fromRGB(255, 0, 0)

        if u72 then
            u72:Disconnect()

            u72 = nil
        end
    end
end

_TextButton4.MouseButton1Click:Connect(v75)
_LocalPlayer.CharacterAdded:Connect(function(p76)
    u68 = p76
    u70 = u68:WaitForChild('Humanoid')
end)

local u77 = 25

local function v80(p78)
    local _Humanoid = p78:FindFirstChild('Humanoid')

    if _Humanoid and walkspeed_25 then
        pcall(function()
            _Humanoid.WalkSpeed = u77
        end)
    end
end

if _LocalPlayer.Character then
    v80(_LocalPlayer.Character)
end

_LocalPlayer.CharacterAdded:Connect(v80)

if stretched_screen then
    getgenv().Resolution = {
        ['.gg/scripters'] = 0.65,
    }

    local _CurrentCamera2 = workspace.CurrentCamera

    if getgenv().gg_scripters == nil then
        game:GetService('RunService').RenderStepped:Connect(function()
            _CurrentCamera2.CFrame = _CurrentCamera2.CFrame * CFrame.new(0, 0, 0, 1, 0, 0, 0, getgenv().Resolution['.gg/scripters'], 0, 0, 0, 1)
        end)
    end

    getgenv().gg_scripters = 'Aori0001'
end

local u82 = 20
local u83 = {}
local u84 = {}

local function u90()
    u83 = {}

    local v85 = _Players
    local v86, v87, v88 = ipairs(v85:GetPlayers())

    while true do
        local v89

        v88, v89 = v86(v87, v88)

        if v88 == nil then
            break
        end
        if v89 ~= _LocalPlayer and v89.Character and v89.Character:FindFirstChild('HumanoidRootPart') then
            table.insert(u83, v89)
        end
    end
end
local function u102(p91)
    local v92, v93, v94 = pairs(Enum.NormalId:GetEnumItems())

    while true do
        local v95

        v94, v95 = v92(v93, v94)

        if v94 == nil then
            break
        end
        if not p91:FindFirstChild('HX_Outline_' .. v95.Name) then
            local _SurfaceGui = Instance.new('SurfaceGui')

            _SurfaceGui.Name = 'HX_Outline_' .. v95.Name
            _SurfaceGui.Face = v95
            _SurfaceGui.AlwaysOnTop = true
            _SurfaceGui.LightInfluence = 0
            _SurfaceGui.Adornee = p91
            _SurfaceGui.Parent = p91

            local _Frame4 = Instance.new('Frame')

            _Frame4.Size = UDim2.new(1, 0, 1, 0)
            _Frame4.BackgroundTransparency = 1
            _Frame4.Parent = _SurfaceGui

            local _UIStroke3 = Instance.new('UIStroke')

            _UIStroke3.Color = Color3.fromRGB(255, 40, 40)
            _UIStroke3.Thickness = 6
            _UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            _UIStroke3.Transparency = 0.2
            _UIStroke3.Parent = _Frame4

            local _UIStroke4 = Instance.new('UIStroke')

            _UIStroke4.Color = Color3.fromRGB(255, 80, 80)
            _UIStroke4.Thickness = 3
            _UIStroke4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            _UIStroke4.Transparency = 0.4
            _UIStroke4.Parent = _Frame4

            task.spawn(function()
                while _SurfaceGui and _SurfaceGui.Parent do
                    for v100 = 0.2, 0.6, 0.02 do
                        _UIStroke3.Transparency = v100
                        _UIStroke4.Transparency = v100 + 0.1

                        task.wait(0.05)
                    end
                    for v101 = 0.6, 0.2, -0.02 do
                        _UIStroke3.Transparency = v101
                        _UIStroke4.Transparency = v101 + 0.1

                        task.wait(0.05)
                    end
                end
            end)
        end
    end
end
local function u108()
    if not u84.Render then
        u90()

        u84.Render = _RunService.RenderStepped:Connect(function()
            local v103, v104, v105 = ipairs(u83)

            while true do
                local v106

                v105, v106 = v103(v104, v105)

                if v105 == nil then
                    break
                end
                if v106.Character and v106.Character:FindFirstChild('HumanoidRootPart') then
                    local _HumanoidRootPart = v106.Character.HumanoidRootPart

                    _HumanoidRootPart.Size = Vector3.new(u82, u82, u82)
                    _HumanoidRootPart.Transparency = 0.97
                    _HumanoidRootPart.Material = Enum.Material.SmoothPlastic
                    _HumanoidRootPart.CanCollide = false

                    u102(_HumanoidRootPart)
                end
            end
        end)
        u84.Refresh = task.spawn(function()
            while HITBOX_ENABLED do
                u90()
                task.wait(1)
            end
        end)
    end
end
local function u123()
    local v109, v110, v111 = pairs(u84)

    while true do
        local v112

        v111, v112 = v109(v110, v111)

        if v111 == nil then
            break
        end
        if typeof(v112) ~= 'RBXScriptConnection' then
            if typeof(v112) == 'thread' then
                task.cancel(v112)
            end
        else
            v112:Disconnect()
        end
    end

    u84 = {}

    local v113 = _Players
    local v114, v115, v116 = ipairs(v113:GetPlayers())

    while true do
        local v117

        v116, v117 = v114(v115, v116)

        if v116 == nil then
            break
        end
        if v117.Character and v117.Character:FindFirstChild('HumanoidRootPart') then
            local _HumanoidRootPart2 = v117.Character.HumanoidRootPart
            local v119, v120, v121 = ipairs(_HumanoidRootPart2:GetChildren())

            while true do
                local v122

                v121, v122 = v119(v120, v121)

                if v121 == nil then
                    break
                end
                if v122:IsA('SurfaceGui') and v122.Name:match('^HX_Outline_') then
                    v122:Destroy()
                end
            end

            _HumanoidRootPart2.Size = Vector3.new(2, 2, 1)
            _HumanoidRootPart2.Transparency = 0
            _HumanoidRootPart2.Material = Enum.Material.Plastic
        end
    end
end

task.spawn(function()
    while task.wait(0.5) do
        if HITBOX_ENABLED then
            u108()
        else
            u123()
        end
    end
end)
_RunService.RenderStepped:Connect(function()
    local v124, v125, v126 = pairs(u22)

    while true do
        local v127

        v126, v127 = v124(v125, v126)

        if v126 == nil then
            break
        end

        local _Character = v126.Character

        if _Character then
            _Character = _Character:FindFirstChild('HumanoidRootPart')
        end
        if _Character then
            local v129, v130 = _CurrentCamera:WorldToViewportPoint(_Character.Position)

            if u9 and v130 then
                local v131 = _CurrentCamera:WorldToViewportPoint(_Character.Position + Vector3.new(0, 3.5, 0))
                local v132 = _CurrentCamera:WorldToViewportPoint(_Character.Position - Vector3.new(0, 3.5, 0))
                local v133 = math.abs(v131.Y - v132.Y)

                if v127.Box then
                    v127.Box.Size = Vector2.new(v133 * 0.6, v133)
                    v127.Box.Position = Vector2.new(v129.X - v127.Box.Size.X / 2, v129.Y - v127.Box.Size.Y / 2)
                    v127.Box.Color = Color3.fromRGB(255, 0, 0)
                    v127.Box.Visible = true
                end
            elseif v127.Box then
                v127.Box.Visible = false
            end
            if u10 and v130 then
                if v127.Line then
                    v127.Line.From = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y)
                    v127.Line.To = Vector2.new(v129.X, v129.Y)
                    v127.Line.Color = Color3.fromRGB(255, 0, 0)
                    v127.Line.Visible = true
                end
            elseif v127.Line then
                v127.Line.Visible = false
            end
        else
            if v127.Box then
                v127.Box.Visible = false
            end
            if v127.Line then
                v127.Line.Visible = false
            end
        end
    end

    local v134 = u8 and u43()

    if v134 then
        _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, v134.Position)
    end
end)
print('\u{2705} FlickAcx v1.3 loaded (Scrollable Buttons + Fixed AutoJump + Persistent WalkSpeed + Stretched Screen + Red Theme + Title Icon)')
