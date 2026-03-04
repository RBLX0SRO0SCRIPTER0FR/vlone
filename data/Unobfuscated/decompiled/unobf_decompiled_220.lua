
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _StarterGui = game:GetService('StarterGui')
local _LocalPlayer = _Players.LocalPlayer
local _PlayerGui = _LocalPlayer:WaitForChild('PlayerGui')
local _CurrentCamera = workspace.CurrentCamera
local v8

if gethui then
    v8 = gethui() or _PlayerGui
else
    v8 = _PlayerGui
end

local u9 = false
local u10 = 150
local u11 = Color3.fromRGB(0, 255, 0)
local u12 = nil
local u13 = false
local u14 = false
local u15 = 250
local u16 = {}
local u17 = {}

local function u19()
    local _Square = Drawing.new('Square')

    _Square.Thickness = 1
    _Square.Color = Color3.fromRGB(255, 255, 255)
    _Square.Filled = false
    _Square.Visible = false

    return _Square
end
local function u21()
    local _Line = Drawing.new('Line')

    _Line.Color = Color3.fromRGB(255, 255, 255)
    _Line.Thickness = 2
    _Line.Transparency = 1
    _Line.Visible = false

    return _Line
end
local function u25(p22)
    local v23, v24 = _CurrentCamera:WorldToViewportPoint(p22)

    return Vector2.new(v23.X, v23.Y), v24
end
local function u39(p26)
    local v27, v28, v29 = ipairs(p26:GetChildren())
    local v30 = {}

    while true do
        local v31

        v29, v31 = v27(v28, v29)

        if v29 == nil then
            break
        end
        if v31:IsA('BasePart') then
            local v32 = {
                Vector3.new(1, 1, 1),
                Vector3.new(1, 1, -1),
                Vector3.new(1, -1, 1),
                Vector3.new(1, -1, -1),
                Vector3.new(-1, 1, 1),
                Vector3.new(-1, 1, -1),
                Vector3.new(-1, -1, 1),
                Vector3.new(-1, -1, -1),
            }
            local v33, v34, v35 = ipairs(v32)

            while true do
                local v36

                v35, v36 = v33(v34, v35)

                if v35 == nil then
                    break
                end

                local v37, v38 = u25((v31.CFrame:PointToWorldSpace(v36 * (v31.Size / 2))))

                if v38 then
                    table.insert(v30, v37)
                end
            end
        end
    end

    return v30
end

_RunService.RenderStepped:Connect(function()
    local v40 = _Players
    local v41, v42, v43 = ipairs(v40:GetPlayers())

    while true do
        local v44

        v43, v44 = v41(v42, v43)

        if v43 == nil then
            break
        end
        if v44 ~= _LocalPlayer and v44.Character then
            local _Character = v44.Character
            local _HumanoidRootPart = _Character:FindFirstChild('HumanoidRootPart')
            local _Head = _Character:FindFirstChild('Head')
            local _Humanoid = _Character:FindFirstChildOfClass('Humanoid')

            if _HumanoidRootPart and (_Head and (_Humanoid and _Humanoid.Health > 0)) then
                local _Magnitude = (_CurrentCamera.CFrame.Position - _HumanoidRootPart.Position).Magnitude

                if u13 and _Magnitude <= u15 then
                    local v50 = u39(_Character)

                    if #v50 < 1 then
                        if u16[v44] then
                            u16[v44].Visible = false
                        end
                    else
                        local _huge = math.huge
                        local _huge2 = math.huge
                        local v53 = -math.huge
                        local v54 = -math.huge
                        local v55, v56, v57 = ipairs(v50)

                        while true do
                            local v58

                            v57, v58 = v55(v56, v57)

                            if v57 == nil then
                                break
                            end

                            _huge = math.min(_huge, v58.X)
                            _huge2 = math.min(_huge2, v58.Y)
                            v53 = math.max(v53, v58.X)
                            v54 = math.max(v54, v58.Y)
                        end

                        if not u16[v44] then
                            u16[v44] = u19()
                        end

                        local v59 = u16[v44]

                        v59.Position = Vector2.new(_huge, _huge2)
                        v59.Size = Vector2.new(v53 - _huge, v54 - _huge2)
                        v59.Visible = true
                    end
                elseif u16[v44] then
                    u16[v44].Visible = false
                end
                if u14 and _Magnitude <= u15 then
                    local v60, v61 = _CurrentCamera:WorldToViewportPoint(_Head.Position)

                    if v61 and (v60.Z > 0 and (v60.X >= 0 and (v60.X <= _CurrentCamera.ViewportSize.X and (v60.Y >= 0 and v60.Y <= _CurrentCamera.ViewportSize.Y)))) then
                        if not u17[v44] then
                            u17[v44] = u21()
                        end

                        local v62 = u17[v44]

                        v62.From = Vector2.new(_CurrentCamera.ViewportSize.X / 2, 0)
                        v62.To = Vector2.new(v60.X, v60.Y)
                        v62.Visible = true
                    elseif u17[v44] then
                        u17[v44].Visible = false
                    end
                elseif u17[v44] then
                    u17[v44].Visible = false
                end
            else
                if u16[v44] then
                    u16[v44].Visible = false
                end
                if u17[v44] then
                    u17[v44].Visible = false
                end
            end
        end
    end
end)
_Players.PlayerRemoving:Connect(function(p63)
    if u16[p63] then
        u16[p63]:Remove()

        u16[p63] = nil
    end
    if u17[p63] then
        u17[p63]:Remove()

        u17[p63] = nil
    end
end)

local u65 = (function()
    local _Circle = Drawing.new('Circle')

    _Circle.Radius = u10
    _Circle.Thickness = 2
    _Circle.Position = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
    _Circle.Color = u11
    _Circle.Visible = true
    _Circle.Filled = false

    return _Circle
end)()

local function u77()
    local _huge3 = math.huge
    local v67 = _Players
    local v68, v69, v70 = pairs(v67:GetPlayers())
    local v71 = nil

    while true do
        local v72

        v70, v72 = v68(v69, v70)

        if v70 == nil then
            break
        end
        if v72 ~= _LocalPlayer and v72.Character and v72.Character:FindFirstChild('HumanoidRootPart') then
            local v73 = v72.Character:FindFirstChild('Head') or v72.Character:FindFirstChild('HumanoidRootPart')
            local v74, v75 = _CurrentCamera:WorldToViewportPoint(v73.Position)

            if v75 then
                local _Magnitude2 = (Vector2.new(v74.X, v74.Y) - Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)).Magnitude

                if _Magnitude2 < u10 then
                    if _Magnitude2 < _huge3 then
                        v71 = v73
                        _huge3 = _Magnitude2
                    end
                end
            end
        end
    end

    return v71
end
local function u80()
    coroutine.wrap(function()
        repeat
            task.wait(0.2)
            pcall(function()
                local v78 = _PlayerGui:WaitForChild('UI', 1) and _PlayerGui.UI:WaitForChild('Mobile_HUD', 1)

                if v78 then
                    v78 = _PlayerGui.UI.Mobile_HUD:WaitForChild('Atirar', 1)
                end

                u12 = v78
            end)
        until u12

        u12.MouseButton1Down:Connect(function()
            if u9 then
                local v79 = u77()

                if v79 then
                    _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, v79.Position)
                end
            end
        end)
    end)()
end

local v81 = v8 and v8:FindFirstChild('CustomUI') or _PlayerGui:FindFirstChild('CustomUI')

if v81 then
    v81:Destroy()
end

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'CustomUI'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.IgnoreGuiInset = false
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui.Parent = v8

local _ImageButton = Instance.new('ImageButton')

_ImageButton.Name = 'LogoOpen'
_ImageButton.Size = UDim2.new(0, 70, 0, 70)
_ImageButton.Position = UDim2.new(0, 20, 0, 20)
_ImageButton.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
_ImageButton.BorderSizePixel = 0
_ImageButton.Image = 'rbxassetid://136362426728732'
_ImageButton.Parent = _ScreenGui
_ImageButton.ZIndex = 10
_ImageButton.AutoButtonColor = true
_ImageButton.Active = true
_ImageButton.Visible = true

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 10)
_UICorner.Parent = _ImageButton

local _Frame = Instance.new('Frame')

_Frame.Name = 'Background'
_Frame.Size = UDim2.new(0, 205, 0, 230)
_Frame.Position = UDim2.new(0.5, -102, 0.5, -105)
_Frame.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
_Frame.Parent = _ScreenGui
_Frame.ClipsDescendants = true
_Frame.Visible = false
_Frame.Active = true

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 10)
_UICorner2.Parent = _Frame

local _Frame2 = Instance.new('Frame')

_Frame2.Name = 'Head'
_Frame2.Size = UDim2.new(1, 0, 0, 35)
_Frame2.Position = UDim2.new(0, 0, 0, 0)
_Frame2.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
_Frame2.Parent = _Frame
_Frame2.ClipsDescendants = true
_Frame2.Active = true

local _UICorner3 = Instance.new('UICorner')

_UICorner3.CornerRadius = UDim.new(0, 10)
_UICorner3.Parent = _Frame2

local _Frame3 = Instance.new('Frame')

_Frame3.Size = UDim2.new(1, 0, 0, 25)
_Frame3.Position = UDim2.new(0, 0, 0, 10)
_Frame3.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
_Frame3.BorderSizePixel = 0
_Frame3.Parent = _Frame2

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Parent = _Frame2
_TextLabel.Size = UDim2.new(0.7, -5, 1, 0)
_TextLabel.Position = UDim2.new(0, 30, 0, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'DELUX | KRUSH PVP'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextSize = 15
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel.TextYAlignment = Enum.TextYAlignment.Center

local _ImageButton2 = Instance.new('ImageButton')

_ImageButton2.Parent = _Frame2
_ImageButton2.Size = UDim2.new(0, 23, 0, 23)
_ImageButton2.Position = UDim2.new(1, -28, 0.5, -11)
_ImageButton2.BackgroundTransparency = 1
_ImageButton2.Image = 'rbxassetid://71129528045728'
_ImageButton2.ScaleType = Enum.ScaleType.Fit
_ImageButton2.AutoButtonColor = true

local _ScrollingFrame = Instance.new('ScrollingFrame')

_ScrollingFrame.Parent = _Frame
_ScrollingFrame.Size = UDim2.new(1, -10, 1, -_Frame2.Size.Y.Offset - 55)
_ScrollingFrame.Position = UDim2.new(0, 5, 0, _Frame2.Size.Y.Offset + 5)
_ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
_ScrollingFrame.ScrollBarThickness = 0
_ScrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
_ScrollingFrame.BackgroundTransparency = 1
_ScrollingFrame.Active = true
_ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.None

local _UIListLayout = Instance.new('UIListLayout')

_UIListLayout.Parent = _ScrollingFrame
_UIListLayout.Padding = UDim.new(0, 10)
_UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder

local v94 = _UIListLayout

_UIListLayout.GetPropertyChangedSignal(v94, 'AbsoluteContentSize'):Connect(function()
    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout.AbsoluteContentSize.Y + 10)
end)

local function v104(p95, p96)
    local _Frame4 = Instance.new('Frame')

    _Frame4.Size = UDim2.new(1, -10, 0, 30)
    _Frame4.BackgroundTransparency = 1
    _Frame4.Parent = p95

    local _Frame5 = Instance.new('Frame')

    _Frame5.Size = UDim2.new(0, 30, 0, 30)
    _Frame5.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
    _Frame5.BorderSizePixel = 0
    _Frame5.Parent = _Frame4

    local _UICorner4 = Instance.new('UICorner')

    _UICorner4.CornerRadius = UDim.new(0, 6)
    _UICorner4.Parent = _Frame5

    local _ImageLabel = Instance.new('ImageLabel')

    _ImageLabel.Size = UDim2.new(0, 22, 0, 22)
    _ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
    _ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    _ImageLabel.BackgroundTransparency = 1
    _ImageLabel.Image = 'rbxassetid://92033106542824'
    _ImageLabel.Visible = false
    _ImageLabel.Parent = _Frame5

    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(1, 0, 1, 0)
    _TextButton.BackgroundTransparency = 1
    _TextButton.Text = ''
    _TextButton.Parent = _Frame5

    local _TextLabel2 = Instance.new('TextLabel')

    _TextLabel2.Size = UDim2.new(1, -40, 1, 0)
    _TextLabel2.Position = UDim2.new(0, 40, 0, 0)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Text = p96 or 'Option'
    _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel2.Font = Enum.Font.SourceSans
    _TextLabel2.TextSize = 20
    _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel2.Parent = _Frame4

    local u103 = false

    _TextButton.MouseButton1Click:Connect(function()
        u103 = not u103
        _ImageLabel.Visible = u103

        print(p96 .. ' => ' .. tostring(u103))

        if p96 ~= 'AimBot' then
            if p96 ~= 'Esp Box' then
                if p96 == 'Esp Line' then
                    u14 = u103
                end
            else
                u13 = u103
            end
        else
            u9 = u103
        end
    end)
end

local v105, v106, v107 = pairs({
    'AimBot',
    'Esp Box',
    'Esp Line',
})
local u108 = u9
local v109 = _ScrollingFrame

while true do
    local v110

    v107, v110 = v105(v106, v107)

    if v107 == nil then
        break
    end

    v104(v109, v110)
end

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(1, -20, 0, 35)
_TextButton2.Position = UDim2.new(0, 10, 1, -40)
_TextButton2.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
_TextButton2.BorderSizePixel = 0
_TextButton2.Text = ''
_TextButton2.Parent = _Frame
_TextButton2.Visible = false

local _UICorner5 = Instance.new('UICorner')

_UICorner5.CornerRadius = UDim.new(0, 6)
_UICorner5.Parent = _TextButton2

local _ImageLabel2 = Instance.new('ImageLabel')

_ImageLabel2.Size = UDim2.new(0, 20, 0, 20)
_ImageLabel2.Position = UDim2.new(0, 5, 0.5, -12)
_ImageLabel2.BackgroundTransparency = 1
_ImageLabel2.Image = 'rbxassetid://86378746853664'
_ImageLabel2.Parent = _TextButton2

local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Size = UDim2.new(1, -35, 1, 0)
_TextLabel3.Position = UDim2.new(0, 45, 0, 0)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Text = 'Join Discord'
_TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.Font = Enum.Font.GothamSemibold
_TextLabel3.TextSize = 20
_TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel3.Parent = _TextButton2

_TextButton2.MouseButton1Click:Connect(function()
    local v115 = 'https://discord.gg/kT8Aff6bza'

    if setclipboard then
        setclipboard(v115)
        _StarterGui:SetCore('SendNotification', {
            Title = 'Discord',
            Text = 'Link copiado para a \u{e1}rea de transfer\u{ea}ncia!',
            Duration = 5,
        })
    else
        _StarterGui:SetCore('SendNotification', {
            Title = 'Discord',
            Text = 'N\u{e3}o foi poss\u{ed}vel copiar.\nUse o link: ' .. v115,
            Duration = 8,
        })
        print('Link do Discord: ' .. v115)
    end
end)
_ImageButton.MouseButton1Click:Connect(function()
    _Frame.Visible = true
    _ImageButton.Visible = false
    _TextButton2.Visible = true
end)
_ImageButton2.MouseButton1Click:Connect(function()
    _Frame.Visible = false
    _ImageButton.Visible = true
    _TextButton2.Visible = false
end)

local u116 = nil
local u117 = nil
local u118 = nil
local u119 = nil

local function u122(p120)
    local v121 = p120.Position - u118

    _Frame.Position = UDim2.new(u119.X.Scale, u119.X.Offset + v121.X, u119.Y.Scale, u119.Y.Offset + v121.Y)
end

_Frame2.InputBegan:Connect(function(p123)
    if p123.UserInputType == Enum.UserInputType.MouseButton1 or p123.UserInputType == Enum.UserInputType.Touch then
        u116 = true
        u118 = p123.Position
        u119 = _Frame.Position

        p123.Changed:Connect(function()
            if p123.UserInputState == Enum.UserInputState.End then
                u116 = false
            end
        end)
    end
end)
_Frame2.InputChanged:Connect(function(p124)
    if p124.UserInputType == Enum.UserInputType.MouseMovement or p124.UserInputType == Enum.UserInputType.Touch then
        u117 = p124
    end
end)
_UserInputService.InputChanged:Connect(function(p125)
    if p125 == u117 and u116 then
        u122(p125)
    end
end)
_LocalPlayer.CharacterAdded:Connect(function()
    task.wait(1)
    u80()
end)
u80()
_RunService.RenderStepped:Connect(function()
    u65.Position = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
    u65.Visible = u108
end)
