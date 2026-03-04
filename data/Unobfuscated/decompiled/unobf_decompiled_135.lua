
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _Workspace = game:GetService('Workspace')
local _UserInputService = game:GetService('UserInputService')
local _LocalPlayer = _Players.LocalPlayer
local _PlayerGui = _LocalPlayer:WaitForChild('PlayerGui')
local _CustomUI = _PlayerGui:FindFirstChild('CustomUI')

if _CustomUI then
    _CustomUI:Destroy()
end

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'CustomUI'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.Parent = _PlayerGui

local _ImageButton = Instance.new('ImageButton')

_ImageButton.Name = 'LogoOpen'
_ImageButton.Size = UDim2.new(0, 70, 0, 70)
_ImageButton.Position = UDim2.new(0, 20, 0, 20)
_ImageButton.BackgroundColor3 = Color3.fromHex('#1f1f1f')
_ImageButton.BorderSizePixel = 0
_ImageButton.Image = 'rbxassetid://136362426728732'
_ImageButton.Parent = _ScreenGui
_ImageButton.ZIndex = 10
Instance.new('UICorner', _ImageButton).CornerRadius = UDim.new(0, 10)

local _Frame = Instance.new('Frame')

_Frame.Name = 'Background'
_Frame.Size = UDim2.new(0, 205, 0, 245)
_Frame.Position = UDim2.new(0.5, -102, 0.5, -105)
_Frame.BackgroundColor3 = Color3.fromHex('#101010')
_Frame.Parent = _ScreenGui
_Frame.ClipsDescendants = true
_Frame.Visible = false
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 10)

local _Frame2 = Instance.new('Frame')

_Frame2.Name = 'Head'
_Frame2.Size = UDim2.new(1, 0, 0, 35)
_Frame2.BackgroundColor3 = Color3.fromHex('#1f1f1f')
_Frame2.Parent = _Frame
Instance.new('UICorner', _Frame2).CornerRadius = UDim.new(0, 10)

local _Frame3 = Instance.new('Frame')

_Frame3.Size = UDim2.new(1, 0, 0, 25)
_Frame3.Position = UDim2.new(0, 0, 0, 10)
_Frame3.BackgroundColor3 = Color3.fromHex('#1f1f1f')
_Frame3.BorderSizePixel = 0
_Frame3.Parent = _Frame2

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Parent = _Frame2
_TextLabel.Size = UDim2.new(0.7, -5, 1, 0)
_TextLabel.Position = UDim2.new(0, 30, 0, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'DELUX | PVP'
_TextLabel.TextColor3 = Color3.fromHex('#FFFFFF')
_TextLabel.TextSize = 15
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextXAlignment = Enum.TextXAlignment.Left

local _ImageButton2 = Instance.new('ImageButton')

_ImageButton2.Parent = _Frame2
_ImageButton2.Size = UDim2.new(0, 23, 0, 23)
_ImageButton2.Position = UDim2.new(1, -28, 0.5, -11)
_ImageButton2.BackgroundTransparency = 1
_ImageButton2.Image = 'rbxassetid://71129528045728'

local _ScrollingFrame = Instance.new('ScrollingFrame')

_ScrollingFrame.Parent = _Frame
_ScrollingFrame.Size = UDim2.new(1, -10, 1, -_Frame2.Size.Y.Offset - 10)
_ScrollingFrame.Position = UDim2.new(0, 5, 0, _Frame2.Size.Y.Offset + 5)
_ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
_ScrollingFrame.ScrollBarThickness = 0
_ScrollingFrame.BackgroundTransparency = 1

local _UIListLayout = Instance.new('UIListLayout')

_UIListLayout.Parent = _ScrollingFrame
_UIListLayout.Padding = UDim.new(0, 10)
_UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder

local v17 = _UIListLayout

_UIListLayout.GetPropertyChangedSignal(v17, 'AbsoluteContentSize'):Connect(function()
    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout.AbsoluteContentSize.Y + 10)
end)

local function v27(p18, p19, p20)
    local _Frame4 = Instance.new('Frame')

    _Frame4.Size = UDim2.new(1, -10, 0, 30)
    _Frame4.BackgroundTransparency = 1
    _Frame4.Parent = p18

    local _Frame5 = Instance.new('Frame')

    _Frame5.Size = UDim2.new(0, 30, 0, 30)
    _Frame5.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
    _Frame5.BorderSizePixel = 0
    _Frame5.Parent = _Frame4
    Instance.new('UICorner', _Frame5).CornerRadius = UDim.new(0, 6)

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
    _TextLabel2.Text = p19 or 'Option'
    _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel2.Font = Enum.Font.SourceSans
    _TextLabel2.TextSize = 20
    _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel2.Parent = _Frame4

    local u26 = false

    _TextButton.MouseButton1Click:Connect(function()
        u26 = not u26
        _ImageLabel.Visible = u26

        if p20 then
            p20(u26)
        end
    end)
end

local _CurrentCamera = _Workspace.CurrentCamera
local u29 = _LocalPlayer
local u30 = 110
local u31 = Color3.fromRGB(255, 255, 255)
local u32 = 2
local u33 = false
local u34 = false
local u35 = nil
local u36 = {}
local u37 = nil
local u38 = nil
local u39 = nil
local u40 = nil

local function u42()
    if not u37 then
        u37 = Drawing.new('Circle')
        u37.Thickness = u32
        u37.NumSides = 110
        u37.Radius = u30
        u37.Color = u31
        u37.Filled = u33
        u37.Visible = true
        u40 = _RunService.RenderStepped:Connect(function()
            if u37 then
                local _ViewportSize = _CurrentCamera.ViewportSize

                u37.Position = Vector2.new(_ViewportSize.X / 2, _ViewportSize.Y / 2)
            end
        end)
    end
end
local function u43()
    if u37 then
        u37.Visible = false

        u37:Remove()

        u37 = nil
    end
    if u40 then
        u40:Disconnect()

        RenderStepedConn = nil
        u40 = nil
    end
end
local function u53(p44)
    local function u52()
        local _Character = p44.Character

        if _Character then
            local v46 = _Character:FindFirstChild('Head') or (_Character:FindFirstChild('Cabeca') or _Character:FindFirstChild('Cabe\u{e7}a'))

            if not v46 then
                local v47 = -math.huge
                local v48, v49, v50 = ipairs(_Character:GetChildren())

                while true do
                    local v51

                    v50, v51 = v48(v49, v50)

                    if v50 == nil then
                        break
                    end
                    if v51:IsA('BasePart') and v47 < v51.Position.Y then
                        v47 = v51.Position.Y
                        v46 = v51
                    end
                end
            end

            u36[p44] = v46
        end
    end

    p44.CharacterAdded:Connect(function()
        repeat
            task.wait()
        until p44.Character

        task.wait(0.1)
        u52()
    end)

    if p44.Character then
        u52()
    end
end

local v54, v55, v56 = ipairs(_Players:GetPlayers())
local u57 = _CurrentCamera
local u58 = u36
local v59 = _ScrollingFrame
local u60 = u30
local u61 = nil
local u62 = nil

while true do
    local v63, v64 = v54(v55, v56)

    if v63 == nil then
        break
    end

    v56 = v63

    if v64 ~= u29 then
        u53(v64)
    end
end

_Players.PlayerAdded:Connect(function(p65)
    if p65 ~= u29 then
        u53(p65)
    end
end)
_Players.PlayerRemoving:Connect(function(p66)
    u58[p66] = nil
end)

local function u72(p67)
    if not p67 then
        return false
    end

    local _Position = u57.CFrame.Position
    local v69 = p67.Position - _Position
    local v70 = RaycastParams.new()

    v70.FilterType = Enum.RaycastFilterType.Blacklist
    v70.FilterDescendantsInstances = {
        u29.Character,
    }

    local v71 = _Workspace:Raycast(_Position, v69, v70)

    return not v71 and true or v71.Instance:IsDescendantOf(p67.Parent)
end
local function u75(p73)
    local _Position2 = u57.CFrame.Position

    return u57.CFrame.LookVector:Dot((p73 - _Position2).Unit) > 0.3
end
local function u80(p76)
    local v77, v78 = u57:WorldToViewportPoint(p76)

    if not v78 then
        return false
    end

    local v79 = Vector2.new(u57.ViewportSize.X / 2, u57.ViewportSize.Y / 2)

    return (Vector2.new(v77.X, v77.Y) - v79).Magnitude <= u60
end
local function u92()
    local _huge = math.huge
    local _Position3 = u57.CFrame.Position
    local v83 = _Players
    local v84, v85, v86 = ipairs(v83:GetPlayers())
    local v87 = nil

    while true do
        local v88

        v86, v88 = v84(v85, v86)

        if v86 == nil then
            break
        end
        if v88 ~= u29 then
            local v89 = u58[v88]

            if v88.Character and (v89 and v89:IsDescendantOf(v88.Character)) then
                local _Humanoid = v88.Character:FindFirstChildOfClass('Humanoid')

                if _Humanoid and (_Humanoid.Health > 0 and (u72(v89) and (u75(v89.Position) and u80(v89.Position)))) then
                    local _Magnitude = (v89.Position - _Position3).Magnitude

                    if _Magnitude < _huge then
                        v87 = v88
                        _huge = _Magnitude
                    end
                end
            end
        end
    end

    return v87
end

local _CameraType = u57.CameraType
local _CameraSubject = u57.CameraSubject

local function u95()
    _CameraType = u57.CameraType
    _CameraSubject = u57.CameraSubject
    u57.CameraType = Enum.CameraType.Scriptable
    u34 = true
    u35 = u92()
end
local function u96()
    u57.CameraType = _CameraType or Enum.CameraType.Custom

    if u29.Character and u29.Character:FindFirstChild('Humanoid') then
        u57.CameraSubject = u29.Character:FindFirstChild('Humanoid')
    end

    u34 = false
    u35 = nil
end
local function u102()
    if u38 then
        u38:Disconnect()
    end
    if u39 then
        u39:Disconnect()
    end

    u38 = _UserInputService.InputBegan:Connect(function(p97, p98)
        if not p98 then
            if p97.UserInputType == Enum.UserInputType.MouseButton2 then
                u95()
            end
        end
    end)
    u39 = _UserInputService.InputEnded:Connect(function(p99)
        if p99.UserInputType == Enum.UserInputType.MouseButton2 then
            u96()
        end
    end)

    task.spawn(function()
        local v100, v101 = pcall(function()
            return u29:WaitForChild('PlayerGui'):WaitForChild('ButtonsHUD'):WaitForChild('BotoesArma'):WaitForChild('FireButton')
        end)

        if v100 and v101 then
            if u62 then
                u62:Disconnect()
            end
            if u61 then
                u61:Disconnect()
            end

            u62 = v101.MouseButton1Down:Connect(u95)
            u61 = v101.MouseButton1Up:Connect(u96)
        end
    end)
end
local function u103()
    if u38 then
        u38:Disconnect()

        u38 = nil
    end
    if u39 then
        u39:Disconnect()

        u39 = nil
    end
    if u62 then
        u62:Disconnect()

        u62 = nil
    end
    if u61 then
        u61:Disconnect()

        u61 = nil
    end
end

u40 = _RunService.RenderStepped:Connect(function()
    if u34 then
        if not (u35 and (u35.Character and u58[u35])) or (not u58[u35]:IsDescendantOf(u35.Character) or u35.Character:FindFirstChildOfClass('Humanoid') and u35.Character:FindFirstChildOfClass('Humanoid').Health <= 0) or not u80(u58[u35].Position) then
            u35 = u92()
        end
        if u35 and u58[u35] then
            local v104 = u58[u35]

            u57.CFrame = CFrame.new(u57.CFrame.Position, v104.Position)
        end
    end
end)

local function u105()
    u42()
    u102()
    print('Aimbot ativado')
end
local function u106()
    u96()
    u43()
    u103()
    print('Aimbot desativado')
end

v27(v59, 'AimBot', function(p107)
    if p107 then
        u105()
    else
        u106()
    end
end)

local u108 = 250
local u109 = {}
local u110 = nil
local u111 = nil

local function u115()
    local v112 = {}

    for v113 = 1, 8 do
        local _Line = Drawing.new('Line')

        _Line.Color = Color3.fromRGB(255, 255, 255)
        _Line.Thickness = 1.5
        _Line.Visible = false
        v112[v113] = _Line
    end

    return v112
end
local function u119(p116)
    local v117, v118 = u57:WorldToViewportPoint(p116)

    return Vector2.new(v117.X, v117.Y), v118
end
local function u134(p120)
    local v121, v122, v123 = ipairs(p120:GetChildren())
    local v124 = {}

    while true do
        local v125

        v123, v125 = v121(v122, v123)

        if v123 == nil then
            break
        end
        if v125:IsA('BasePart') then
            local v126 = v125.Size / 2
            local v127 = {
                Vector3.new(v126.X, v126.Y, v126.Z),
                Vector3.new(v126.X, v126.Y, -v126.Z),
                Vector3.new(v126.X, -v126.Y, v126.Z),
                Vector3.new(v126.X, -v126.Y, -v126.Z),
                Vector3.new(-v126.X, v126.Y, v126.Z),
                Vector3.new(-v126.X, v126.Y, -v126.Z),
                Vector3.new(-v126.X, -v126.Y, v126.Z),
                Vector3.new(-v126.X, -v126.Y, -v126.Z),
            }
            local v128, v129, v130 = ipairs(v127)

            while true do
                local v131

                v130, v131 = v128(v129, v130)

                if v130 == nil then
                    break
                end

                local v132, v133 = u119((v125.CFrame:PointToWorldSpace(v131)))

                if v133 then
                    table.insert(v124, v132)
                end
            end
        end
    end

    return v124
end
local function u144(p135, p136, p137, p138, p139)
    local v140 = 7

    if p136 and (p137 and (p138 and p139)) then
        local v141 = {
            {
                p136,
                p137,
                p136 + v140,
                p137,
            },
            {
                p136,
                p137,
                p136,
                p137 + v140,
            },
            {
                p138,
                p137,
                p138 - v140,
                p137,
            },
            {
                p138,
                p137,
                p138,
                p137 + v140,
            },
            {
                p136,
                p139,
                p136 + v140,
                p139,
            },
            {
                p136,
                p139,
                p136,
                p139 - v140,
            },
            {
                p138,
                p139,
                p138 - v140,
                p139,
            },
            {
                p138,
                p139,
                p138,
                p139 - v140,
            },
        }

        for v142 = 1, 8 do
            local v143 = p135[v142]

            if v143 then
                v143.From = Vector2.new(v141[v142][1], v141[v142][2])
                v143.To = Vector2.new(v141[v142][3], v141[v142][4])
                v143.Visible = true
            end
        end
    end
end
local function u151(p145)
    local v146 = u109[p145]

    if v146 then
        local v147, v148, v149 = pairs(v146)

        while true do
            local u150

            v149, u150 = v147(v148, v149)

            if v149 == nil then
                break
            end
            if u150 and u150.Visible then
                u150.Visible = false
            end
            if u150 and u150.Remove then
                pcall(function()
                    u150:Remove()
                end)
            end
        end

        u109[p145] = nil
    end
end
local function u174()
    if not u110 then
        u110 = _RunService.RenderStepped:Connect(function()
            local _Position4 = u57.CFrame.Position
            local v153 = _Players
            local v154, v155, v156 = ipairs(v153:GetPlayers())

            while true do
                while true do
                    local v157

                    v156, v157 = v154(v155, v156)

                    if v156 == nil then
                        return
                    end
                    if v157 == u29 or not v157.Character then
                        break
                    end

                    local _Character2 = v157.Character
                    local _HumanoidRootPart = _Character2:FindFirstChild('HumanoidRootPart')

                    if not _HumanoidRootPart or (_Position4 - _HumanoidRootPart.Position).Magnitude > u108 then
                    end

                    local v160 = u134(_Character2)

                    if #v160 < 1 then
                    end

                    local _huge2 = math.huge
                    local _huge3 = math.huge
                    local v163 = -math.huge
                    local v164 = -math.huge
                    local v165, v166, v167 = ipairs(v160)

                    while true do
                        local v168

                        v167, v168 = v165(v166, v167)

                        if v167 == nil then
                            break
                        end

                        _huge2 = math.min(_huge2, v168.X)
                        _huge3 = math.min(_huge3, v168.Y)
                        v163 = math.max(v163, v168.X)
                        v164 = math.max(v164, v168.Y)
                    end

                    if not u109[v157] then
                        u109[v157] = u115()
                    end

                    u144(u109[v157], _huge2, _huge3, v163, v164)
                end

                if u109[v157] then
                    local v169, v170, v171 = pairs(u109[v157])

                    while true do
                        local v172

                        v171, v172 = v169(v170, v171)

                        if v171 == nil then
                            break
                        end
                        if v172 then
                            v172.Visible = false
                        end
                    end
                end
            end
        end)

        if not u111 then
            u111 = _Players.PlayerRemoving:Connect(function(p173)
                u151(p173)
            end)
        end
    end
end
local function u184()
    if u110 then
        u110:Disconnect()

        u110 = nil
    end
    if u111 then
        u111:Disconnect()

        u111 = nil
    end

    local v175, v176, v177 = pairs(u109)

    while true do
        local v178, v179 = v175(v176, v177)

        if v178 == nil then
            break
        end
        if v179 then
            local v180, v181, v182 = pairs(v179)

            v177 = v178

            while true do
                local u183

                v182, u183 = v180(v181, v182)

                if v182 == nil then
                    break
                end
                if u183 then
                    pcall(function()
                        u183.Visible = false
                    end)
                    pcall(function()
                        u183:Remove()
                    end)
                end
            end
        else
            v177 = v178
        end

        u109[v178] = nil
    end
end

v27(v59, 'Esp Contour', function(p185)
    if p185 then
        u174()
        print('ESP Contour ativado')
    else
        u184()
        print('ESP Contour desativado')
    end
end)

local u186 = 250
local u187 = Color3.fromRGB(255, 255, 255)
local u188 = 2
local u189 = {}
local u190 = nil

local function u192()
    local _Line2 = Drawing.new('Line')

    _Line2.Color = u187
    _Line2.Thickness = u188
    _Line2.Transparency = 1
    _Line2.Visible = false

    return _Line2
end
local function u195(p193)
    local u194 = u189[p193]

    if u194 then
        pcall(function()
            u194.Visible = false
        end)
        pcall(function()
            u194:Remove()
        end)

        u189[p193] = nil
    end
end
local function u215()
    if not u190 then
        u190 = _RunService.RenderStepped:Connect(function()
            local _Character3 = u29.Character

            if _Character3 then
                _Character3 = _Character3:FindFirstChild('HumanoidRootPart')
            end
            if _Character3 then
                local v197, v198 = u57:WorldToViewportPoint(_Character3.Position)
                local v199 = Vector2.new(v197.X, v197.Y)
                local v200 = _Players
                local v201, v202, v203 = ipairs(v200:GetPlayers())

                while true do
                    local v204

                    v203, v204 = v201(v202, v203)

                    if v203 == nil then
                        break
                    end
                    if v204 ~= u29 and v204.Character then
                        local _HumanoidRootPart2 = v204.Character:FindFirstChild('HumanoidRootPart')
                        local _Humanoid2 = v204.Character:FindFirstChildOfClass('Humanoid')

                        if _HumanoidRootPart2 and (_Humanoid2 and _Humanoid2.Health > 0) then
                            local _Magnitude2 = (_Character3.Position - _HumanoidRootPart2.Position).Magnitude
                            local v208, v209 = u57:WorldToViewportPoint(_HumanoidRootPart2.Position)

                            if _Magnitude2 > u186 or (not v198 or (not v209 or v208.Z <= 0)) then
                                if u189[v204] then
                                    u189[v204].Visible = false
                                end
                            else
                                if not u189[v204] then
                                    u189[v204] = u192()
                                end

                                local v210 = u189[v204]

                                v210.From = v199
                                v210.To = Vector2.new(v208.X, v208.Y)
                                v210.Visible = true
                            end
                        elseif u189[v204] then
                            u189[v204].Visible = false
                        end
                    end
                end
            else
                local v211, v212, v213 = pairs(u189)

                while true do
                    local v214

                    v213, v214 = v211(v212, v213)

                    if v213 == nil then
                        break
                    end
                    if v214 then
                        v214.Visible = false
                    end
                end
            end
        end)
    end
end
local function u220()
    if u190 then
        u190:Disconnect()

        u190 = nil
    end

    local v216, v217, v218 = pairs(u189)

    while true do
        local u219

        v218, u219 = v216(v217, v218)

        if v218 == nil then
            break
        end
        if u219 then
            pcall(function()
                u219.Visible = false
            end)
            pcall(function()
                u219:Remove()
            end)
        end

        u189[v218] = nil
    end
end

_Players.PlayerRemoving:Connect(function(p221)
    u195(p221)
end)
v27(v59, 'ESP Line', function(p222)
    if p222 then
        u215()
        print('ESP Line ativado')
    else
        u220()
        print('ESP Line desativado')
    end
end)

local u223 = 250
local u224 = {}
local u225 = nil

local function u228()
    local _Square = Drawing.new('Square')

    _Square.Thickness = 0
    _Square.Filled = true
    _Square.Color = Color3.fromRGB(70, 70, 70)
    _Square.Visible = false

    local _Square2 = Drawing.new('Square')

    _Square2.Thickness = 0
    _Square2.Filled = true
    _Square2.Color = Color3.fromRGB(0, 255, 0)
    _Square2.Visible = false

    return {
        BG = _Square,
        Bar = _Square2,
    }
end
local function u231(p229)
    local u230 = u224[p229]

    if u230 then
        if u230.BG and u230.BG.Remove then
            pcall(function()
                u230.BG:Remove()
            end)
        end
        if u230.Bar and u230.Bar.Remove then
            pcall(function()
                u230.Bar:Remove()
            end)
        end

        u224[p229] = nil
    end
end
local function u255()
    if not u225 then
        u225 = _RunService.RenderStepped:Connect(function()
            local _Position5 = u57.CFrame.Position
            local v233 = _Players
            local v234, v235, v236 = ipairs(v233:GetPlayers())

            while true do
                while true do
                    local v237

                    v236, v237 = v234(v235, v236)

                    if v236 == nil then
                        return
                    end
                    if v237 == u29 or not v237.Character then
                        break
                    end

                    local _Character4 = v237.Character
                    local _Humanoid3 = _Character4:FindFirstChildOfClass('Humanoid')
                    local _HumanoidRootPart3 = _Character4:FindFirstChild('HumanoidRootPart')

                    if not _Humanoid3 or (not _HumanoidRootPart3 or (_Position5 - _HumanoidRootPart3.Position).Magnitude > u223) then
                    end
                    if not u224[v237] then
                        u224[v237] = u228()
                    end

                    local v241 = u224[v237]
                    local v242 = u134(_Character4)

                    if #v242 <= 0 then
                        v241.BG.Visible = false
                        v241.Bar.Visible = false
                    end

                    local _huge4 = math.huge
                    local _huge5 = math.huge
                    local v245 = -math.huge
                    local v246 = -math.huge
                    local v247, v248, v249 = ipairs(v242)

                    while true do
                        local v250

                        v249, v250 = v247(v248, v249)

                        if v249 == nil then
                            break
                        end

                        _huge4 = math.min(_huge4, v250.X)
                        _huge5 = math.min(_huge5, v250.Y)
                        v245 = math.max(v245, v250.X)
                        v246 = math.max(v246, v250.Y)
                    end

                    local v251 = (v245 - _huge4) * 0.08
                    local v252 = v246 - _huge5
                    local v253 = math.clamp(_Humanoid3.Health / (_Humanoid3.MaxHealth > 0 and _Humanoid3.MaxHealth or 100), 0, 1)
                    local v254 = v252 * v253

                    v241.BG.Size = Vector2.new(v251, v252)
                    v241.BG.Position = Vector2.new(_huge4 - v251 - 5, _huge5)
                    v241.BG.Visible = true
                    v241.Bar.Size = Vector2.new(v251, v254)
                    v241.Bar.Position = Vector2.new(_huge4 - v251 - 5, v246 - v254)
                    v241.Bar.Visible = true

                    if v253 > 0.65 then
                        v241.Bar.Color = Color3.fromRGB(0, 255, 0)
                    elseif v253 > 0.35 then
                        v241.Bar.Color = Color3.fromRGB(255, 190, 0)
                    else
                        v241.Bar.Color = Color3.fromRGB(255, 0, 0)
                    end
                end

                if u224[v237] then
                    u224[v237].BG.Visible = false
                    u224[v237].Bar.Visible = false
                end
            end
        end)
    end
end
local function u260()
    if u225 then
        u225:Disconnect()

        u225 = nil
    end

    local v256, v257, v258 = pairs(u224)

    while true do
        local u259

        v258, u259 = v256(v257, v258)

        if v258 == nil then
            break
        end
        if u259 then
            pcall(function()
                u259.BG.Visible = false
            end)
            pcall(function()
                u259.Bar.Visible = false
            end)
            pcall(function()
                if u259.BG.Remove then
                    u259.BG:Remove()
                end
            end)
            pcall(function()
                if u259.Bar.Remove then
                    u259.Bar:Remove()
                end
            end)
        end

        u224[v258] = nil
    end
end

_Players.PlayerRemoving:Connect(function(p261)
    u231(p261)
end)
v27(v59, 'Esp Health', function(p262)
    if p262 then
        u255()
        print('ESP Health ativado')
    else
        u260()
        print('ESP Health desativado')
    end
end)

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0, 180, 0, 35)
_TextButton2.Position = UDim2.new(1, -190, 1, -45)
_TextButton2.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
_TextButton2.BorderSizePixel = 0
_TextButton2.Text = ''
_TextButton2.Parent = _Frame
Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 6)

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
_TextButton2.Visible = false

_TextButton2.MouseButton1Click:Connect(function()
    local v266 = 'https://discord.gg/kT8Aff6bza'

    if setclipboard then
        setclipboard(v266)
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Discord',
            Text = 'Link copiado entre no nossoservidor!',
            Duration = 4,
        })
    else
        print('Link: ' .. v266)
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

local u267 = nil
local u268 = nil
local u269 = nil
local u270 = nil

local function u273(p271)
    local v272 = p271.Position - u269

    _Frame.Position = UDim2.new(u270.X.Scale, u270.X.Offset + v272.X, u270.Y.Scale, u270.Y.Offset + v272.Y)
end

_Frame2.InputBegan:Connect(function(p274)
    if p274.UserInputType == Enum.UserInputType.MouseButton1 or p274.UserInputType == Enum.UserInputType.Touch then
        u267 = true
        u269 = p274.Position
        u270 = _Frame.Position

        p274.Changed:Connect(function()
            if p274.UserInputState == Enum.UserInputState.End then
                u267 = false
            end
        end)
    end
end)
_Frame2.InputChanged:Connect(function(p275)
    if p275.UserInputType == Enum.UserInputType.MouseMovement or p275.UserInputType == Enum.UserInputType.Touch then
        u268 = p275
    end
end)
_UserInputService.InputChanged:Connect(function(p276)
    if p276 == u268 and u267 then
        u273(p276)
    end
end)
