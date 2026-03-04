
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer
local _CurrentCamera = workspace.CurrentCamera
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _TweenService = game:GetService('TweenService')
local u7 = 'https://ky-system-kam-premium.vercel.app/raw'
local u8 = 'https://link-hub.net/1349121/gR80QtCJWhbJ'
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'KamPremiumUI'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.Parent = game.CoreGui

local function v18(p10, p11)
    local u12 = nil
    local u13 = nil
    local u14 = nil

    (p11 or p10).InputBegan:Connect(function(p15)
        if p15.UserInputType == Enum.UserInputType.MouseButton1 then
            u12 = true
            u13 = p15.Position
            u14 = p10.Position

            p15.Changed:Connect(function()
                if p15.UserInputState == Enum.UserInputState.End then
                    u12 = false
                end
            end)
        end
    end)
    _UserInputService.InputChanged:Connect(function(p16)
        if u12 and p16.UserInputType == Enum.UserInputType.MouseMovement then
            local v17 = p16.Position - u13

            p10.Position = UDim2.new(u14.X.Scale, u14.X.Offset + v17.X, u14.Y.Scale, u14.Y.Offset + v17.Y)
        end
    end)
end

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 400, 0, 250)
_Frame.Position = UDim2.new(0.5, -200, 0.5, -125)
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_Frame.Parent = _ScreenGui

v18(_Frame)

Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 12)

local _TextLabel = Instance.new('TextLabel', _Frame)

_TextLabel.Size = UDim2.new(1, 0, 0, 50)
_TextLabel.Text = 'KamScripts Premium Key'
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 22
_TextLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
_TextLabel.BackgroundTransparency = 1

local _TextBox = Instance.new('TextBox', _Frame)

_TextBox.Size = UDim2.new(0.8, 0, 0, 40)
_TextBox.Position = UDim2.new(0.1, 0, 0.4, 0)
_TextBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_TextBox.PlaceholderText = 'Enter your key...'
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.Font = Enum.Font.Gotham
_TextBox.TextSize = 18
Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 8)

local _TextLabel2 = Instance.new('TextLabel', _Frame)

_TextLabel2.Size = UDim2.new(1, 0, 0, 30)
_TextLabel2.Position = UDim2.new(0, 0, 0.75, 0)
_TextLabel2.Text = ''
_TextLabel2.Font = Enum.Font.GothamSemibold
_TextLabel2.TextSize = 18
_TextLabel2.TextColor3 = Color3.fromRGB(200, 50, 50)
_TextLabel2.BackgroundTransparency = 1

local _TextButton = Instance.new('TextButton', _Frame)

_TextButton.Size = UDim2.new(0.35, 0, 0, 35)
_TextButton.Position = UDim2.new(0.1, 0, 0.65, 0)
_TextButton.Text = 'Get Key'
_TextButton.TextColor3 = Color3.fromRGB(0, 255, 234)
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextSize = 18
_TextButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 8)

local _TextButton2 = Instance.new('TextButton', _Frame)

_TextButton2.Size = UDim2.new(0.35, 0, 0, 35)
_TextButton2.Position = UDim2.new(0.55, 0, 0.65, 0)
_TextButton2.Text = 'Submit'
_TextButton2.TextColor3 = Color3.fromRGB(255, 215, 0)
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.TextSize = 18
_TextButton2.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 8)

local function u27()
    local v25, v26 = pcall(function()
        return game:HttpGet(u7)
    end)

    if v25 then
        return v26
    else
        return nil
    end
end

_TextButton.MouseButton1Click:Connect(function()
    setclipboard(u8)

    _TextLabel2.Text = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Link copied! Paste in browser.'
    _TextLabel2.TextColor3 = Color3.fromRGB(0, 255, 200)
end)

local _Frame2 = Instance.new('Frame')

_Frame2.Size = UDim2.new(0, 400, 0, 300)
_Frame2.Position = UDim2.new(0.5, -200, 0.5, -150)
_Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame2.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
_Frame2.Visible = false
_Frame2.Parent = _ScreenGui
Instance.new('UICorner', _Frame2).CornerRadius = UDim.new(0, 12)

v18(_Frame2)

local _Frame3 = Instance.new('Frame', _Frame2)

_Frame3.Size = UDim2.new(1, 0, 0, 40)
_Frame3.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
Instance.new('UICorner', _Frame3).CornerRadius = UDim.new(0, 12)

v18(_Frame2, _Frame3)

local _TextLabel3 = Instance.new('TextLabel', _Frame3)

_TextLabel3.Size = UDim2.new(1, -50, 1, 0)
_TextLabel3.Position = UDim2.new(0, 10, 0, 0)
_TextLabel3.Text = 'KamScripts Premium'
_TextLabel3.Font = Enum.Font.GothamBold
_TextLabel3.TextSize = 20
_TextLabel3.TextColor3 = Color3.fromRGB(255, 215, 0)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.TextXAlignment = Enum.TextXAlignment.Left

local _TextButton3 = Instance.new('TextButton', _Frame3)

_TextButton3.Size = UDim2.new(0, 30, 0, 30)
_TextButton3.Position = UDim2.new(1, -40, 0.5, -15)
_TextButton3.Text = '\u{2013}'
_TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton3.Font = Enum.Font.GothamBold
_TextButton3.TextSize = 22
_TextButton3.BackgroundTransparency = 1

local _Frame4 = Instance.new('Frame')

_Frame4.Size = UDim2.new(0, 60, 0, 60)
_Frame4.Position = UDim2.new(0.05, 0, 0.8, 0)
_Frame4.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_Frame4.Visible = false
_Frame4.Parent = _ScreenGui
Instance.new('UICorner', _Frame4).CornerRadius = UDim.new(1, 0)

v18(_Frame4)

local _TextLabel4 = Instance.new('TextLabel', _Frame4)

_TextLabel4.Size = UDim2.new(1, 0, 1, 0)
_TextLabel4.Text = 'K'
_TextLabel4.Font = Enum.Font.GothamBlack
_TextLabel4.TextSize = 30
_TextLabel4.TextColor3 = Color3.fromRGB(255, 215, 0)
_TextLabel4.BackgroundTransparency = 1

_TextButton3.MouseButton1Click:Connect(function()
    _TweenService:Create(_Frame2, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 0, 0, 0),
    }):Play()
    task.delay(0.4, function()
        _Frame2.Visible = false
        _Frame4.Visible = true
        _Frame4.Size = UDim2.new(0, 0, 0, 0)

        _TweenService:Create(_Frame4, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 60, 0, 60),
        }):Play()
    end)
end)
_Frame4.InputBegan:Connect(function(p34)
    if p34.UserInputType == Enum.UserInputType.MouseButton1 then
        _TweenService:Create(_Frame4, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Size = UDim2.new(0, 0, 0, 0),
        }):Play()
        task.delay(0.3, function()
            _Frame4.Visible = false
            _Frame2.Visible = true
            _Frame2.Size = UDim2.new(0, 0, 0, 0)

            _TweenService:Create(_Frame2, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Size = UDim2.new(0, 400, 0, 300),
            }):Play()
        end)
    end
end)

local u35 = false
local u36 = false
local u37 = false
local u38 = false

local function v42(p39, p40)
    local _TextButton4 = Instance.new('TextButton')

    _TextButton4.Size = UDim2.new(0.8, 0, 0, 40)
    _TextButton4.Position = UDim2.new(0.1, 0, 0, p40)
    _TextButton4.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    _TextButton4.Text = p39 .. ' [OFF]'
    _TextButton4.TextColor3 = Color3.fromRGB(255, 80, 80)
    _TextButton4.Font = Enum.Font.GothamBold
    _TextButton4.TextSize = 18
    Instance.new('UICorner', _TextButton4).CornerRadius = UDim.new(0, 8)
    _TextButton4.Parent = _Frame2

    return _TextButton4
end

local _ESP = v42('ESP', 60)
local _RageAim = v42('Rage Aim', 110)
local _SmoothAim = v42('Smooth Aim', 160)
local _SlideBoost = v42('Slide Boost', 210)

local function u50(p47, p48, p49)
    if p48 then
        p47.Text = p49 .. ' [ON]'
        p47.TextColor3 = Color3.fromRGB(80, 255, 80)
    else
        p47.Text = p49 .. ' [OFF]'
        p47.TextColor3 = Color3.fromRGB(255, 80, 80)
    end
end

_ESP.MouseButton1Click:Connect(function()
    if u35 then
        u35 = false

        u50(_ESP, false, 'ESP')
        disableESP()
    else
        u35 = true

        u50(_ESP, true, 'ESP')
        enableESP()
    end
end)
_RageAim.MouseButton1Click:Connect(function()
    if u36 then
        u36 = false

        u50(_RageAim, false, 'Rage Aim')
        disableRageAim()
    else
        u36 = true
        u37 = false

        u50(_RageAim, true, 'Rage Aim')
        u50(_SmoothAim, false, 'Smooth Aim')
        enableRageAim()
        disableSmoothAim()
    end
end)
_SmoothAim.MouseButton1Click:Connect(function()
    if u37 then
        u37 = false

        u50(_SmoothAim, false, 'Smooth Aim')
        disableSmoothAim()
    else
        u37 = true
        u36 = false

        u50(_SmoothAim, true, 'Smooth Aim')
        u50(_RageAim, false, 'Rage Aim')
        enableSmoothAim()
        disableRageAim()
    end
end)
_SlideBoost.MouseButton1Click:Connect(function()
    if u38 then
        u38 = false

        u50(_SlideBoost, false, 'Slide Boost')
        disableSlide()
    else
        u38 = true

        u50(_SlideBoost, true, 'Slide Boost')
        enableSlide()
    end
end)

local u51 = {}
local u52 = {}

local function u89(p53)
    local u54 = {}

    for _ = 1, 12 do
        local _Line = Drawing.new('Line')

        _Line.Thickness = 2

        table.insert(u54, _Line)
    end

    u52[p53] = u54

    local v88 = _RunService.RenderStepped:Connect(function()
        if u35 then
            if p53.Character and p53.Character:FindFirstChild('HumanoidRootPart') then
                local _HumanoidRootPart = p53.Character.HumanoidRootPart
                local _Humanoid = p53.Character:FindFirstChildOfClass('Humanoid')

                if _Humanoid then
                    local _Position = _HumanoidRootPart.Position
                    local v59 = _Humanoid.HipHeight * 2 + 2
                    local v60 = 2
                    local v61 = _Humanoid.Health / _Humanoid.MaxHealth * 100
                    local v62 = Color3.fromRGB(0, 255, 0)

                    if v61 <= 70 and 30 < v61 then
                        v62 = Color3.fromRGB(255, 255, 0)
                    elseif v61 <= 30 then
                        v62 = Color3.fromRGB(255, 0, 0)
                    end

                    local v63 = {
                        Vector3.new(v60, v59 / 2, v60),
                        Vector3.new(-v60, v59 / 2, v60),
                        Vector3.new(-v60, v59 / 2, -v60),
                        Vector3.new(v60, v59 / 2, -v60),
                        Vector3.new(v60, -v59 / 2, v60),
                        Vector3.new(-v60, -v59 / 2, v60),
                        Vector3.new(-v60, -v59 / 2, -v60),
                        Vector3.new(v60, -v59 / 2, -v60),
                    }
                    local v64, v65, v66 = ipairs(v63)
                    local v67 = {}

                    while true do
                        local v68

                        v66, v68 = v64(v65, v66)

                        if v66 == nil then
                            break
                        end

                        local v69, v70 = _CurrentCamera:WorldToViewportPoint(_Position + v68)

                        if not v70 then
                            local v71, v72, v73 = pairs(u54)

                            while true do
                                local v74

                                v73, v74 = v71(v72, v73)

                                if v73 == nil then
                                    break
                                end

                                v74.Visible = false
                            end

                            return
                        end

                        v67[v66] = Vector2.new(v69.X, v69.Y)
                    end

                    local v75, v76, v77 = ipairs({
                        {1, 2},
                        {2, 3},
                        {3, 4},
                        {4, 1},
                        {5, 6},
                        {6, 7},
                        {7, 8},
                        {1, 5},
                        {2, 6},
                        {3, 7},
                        {4, 8},
                    })

                    while true do
                        local v78

                        v77, v78 = v75(v76, v77)

                        if v77 == nil then
                            break
                        end

                        local v79 = u54[v77]

                        v79.From = v67[v78[1] ]
                        v79.To = v67[v78[2] ]
                        v79.Color = v62
                        v79.Visible = u35
                    end
                end
            else
                local v80, v81, v82 = pairs(u54)

                while true do
                    local v83

                    v82, v83 = v80(v81, v82)

                    if v82 == nil then
                        break
                    end

                    v83.Visible = false
                end

                return
            end
        else
            local v84, v85, v86 = pairs(u54)

            while true do
                local v87

                v86, v87 = v84(v85, v86)

                if v86 == nil then
                    break
                end

                v87.Visible = false
            end

            return
        end
    end)

    table.insert(u51, v88)
end

function enableESP()
    disableESP()

    local v90 = _Players
    local v91, v92, v93 = pairs(v90:GetPlayers())

    while true do
        local v94

        v93, v94 = v91(v92, v93)

        if v93 == nil then
            break
        end
        if v94 ~= _LocalPlayer then
            u89(v94)
        end
    end

    _Players.PlayerAdded:Connect(function(p95)
        if p95 ~= _LocalPlayer then
            u89(p95)
        end
    end)
end
function disableESP()
    local v96, v97, v98 = ipairs(u51)

    while true do
        local v99

        v98, v99 = v96(v97, v98)

        if v98 == nil then
            break
        end

        v99:Disconnect()
    end

    u51 = {}

    local v100, v101, v102 = pairs(u52)

    while true do
        local v103

        v102, v103 = v100(v101, v102)

        if v102 == nil then
            break
        end

        local v104, v105, v106 = pairs(v103)

        while true do
            local u107

            v106, u107 = v104(v105, v106)

            if v106 == nil then
                break
            end

            u107.Visible = false

            pcall(function()
                u107:Remove()
            end)
        end
    end

    u52 = {}
end

local u108 = nil

function enableRageAim()
    disableRageAim()

    u108 = _RunService.RenderStepped:Connect(function()
        if u36 then
            local v109 = _Players
            local v110, v111, v112 = pairs(v109:GetPlayers())
            local v113 = 120
            local v114 = nil

            while true do
                local v115

                v112, v115 = v110(v111, v112)

                if v112 == nil then
                    break
                end
                if v115 ~= _LocalPlayer and v115.Character and v115.Character:FindFirstChild('HumanoidRootPart') then
                    local _Head = v115.Character:FindFirstChild('Head')
                    local _HumanoidRootPart2 = v115.Character:FindFirstChild('HumanoidRootPart')

                    if math.random(1, 100) <= 70 and _Head then
                        _HumanoidRootPart2 = _Head
                    end
                    if _HumanoidRootPart2 then
                        local v118, v119 = _CurrentCamera:WorldToViewportPoint(_HumanoidRootPart2.Position)

                        if v119 then
                            local v120 = _UserInputService
                            local _Magnitude = (Vector2.new(v118.X, v118.Y) - v120:GetMouseLocation()).Magnitude

                            if _Magnitude < v113 then
                                v114 = _HumanoidRootPart2
                                v113 = _Magnitude
                            end
                        end
                    end
                end
            end

            if v114 and _UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
                local v122 = _CurrentCamera:WorldToViewportPoint(v114.Position)
                local v123 = _UserInputService:GetMouseLocation()
                local v124 = (Vector2.new(v122.X, v122.Y) - v123) * 0.18

                mousemoverel(v124.X, v124.Y)
            end
        end
    end)
end
function disableRageAim()
    if u108 then
        u108:Disconnect()

        u108 = nil
    end
end

local u125 = nil

function enableSmoothAim()
    disableSmoothAim()

    u125 = _RunService.RenderStepped:Connect(function()
        if u37 then
            local v126 = _Players
            local v127, v128, v129 = pairs(v126:GetPlayers())
            local v130 = 120
            local v131 = nil

            while true do
                local v132

                v129, v132 = v127(v128, v129)

                if v129 == nil then
                    break
                end
                if v132 ~= _LocalPlayer and v132.Character and v132.Character:FindFirstChild('Head') then
                    local _Head2 = v132.Character.Head
                    local v134, v135 = _CurrentCamera:WorldToViewportPoint(_Head2.Position)

                    if v135 then
                        local v136 = _UserInputService
                        local _Magnitude2 = (Vector2.new(v134.X, v134.Y) - v136:GetMouseLocation()).Magnitude

                        if _Magnitude2 < v130 then
                            v131 = _Head2
                            v130 = _Magnitude2
                        end
                    end
                end
            end

            if v131 then
                local v138 = _CurrentCamera:WorldToViewportPoint(v131.Position)
                local v139 = _UserInputService:GetMouseLocation()
                local v140 = Vector2.new(v138.X, v138.Y)
                local v141 = v139.X + (v140.X - v139.X) * 0.08
                local v142 = v139.Y + (v140.Y - v139.Y) * 0.08
                local v143 = v141 + (math.random() - 0.5) * 0.5
                local v144 = v142 + (math.random() - 0.5) * 0.5
                local v145 = Vector2.new(v143 - v139.X, v144 - v139.Y)

                mousemoverel(v145.X, v145.Y)
            end
        end
    end)
end
function disableSmoothAim()
    if u125 then
        u125:Disconnect()

        u125 = nil
    end
end

local u146 = nil

function enableSlide()
    disableSlide()

    u146 = _RunService.RenderStepped:Connect(function(p147)
        if u38 then
            if _LocalPlayer.Character and (_LocalPlayer.Character:FindFirstChild('HumanoidRootPart') and _UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)) then
                local _HumanoidRootPart3 = _LocalPlayer.Character.HumanoidRootPart
                local v149 = _CurrentCamera.CFrame.LookVector * 4 * p147

                _HumanoidRootPart3.CFrame = _HumanoidRootPart3.CFrame + v149
            end
        end
    end)
end
function disableSlide()
    if u146 then
        u146:Disconnect()

        u146 = nil
    end
end

local function v153(p150)
    if p150 then
        local _BackgroundColor3 = p150.BackgroundColor3

        p150.MouseEnter:Connect(function()
            _TweenService:Create(p150, TweenInfo.new(0.15), {
                BackgroundColor3 = Color3.fromRGB(60, 60, 60),
            }):Play()
        end)
        p150.MouseLeave:Connect(function()
            local v152 = {BackgroundColor3 = _BackgroundColor3}

            _TweenService:Create(p150, TweenInfo.new(0.15), v152):Play()
        end)
    end
end

local v154 = {
    _ESP,
    _RageAim,
    _SmoothAim,
    _SlideBoost,
    _TextButton,
    _TextButton2,
}
local v155, v156, v157 = pairs(v154)
local u158 = u51
local u159 = _TweenService
local u160 = _TextLabel2
local u161 = _Frame2
local u162 = u146
local u163 = u125
local u164 = u108
local u165 = u52

while true do
    local v166

    v157, v166 = v155(v156, v157)

    if v157 == nil then
        break
    end

    v153(v166)
end

local _TextLabel5 = Instance.new('TextLabel', u161)

_TextLabel5.Size = UDim2.new(1, -10, 0, 20)
_TextLabel5.Position = UDim2.new(0, 5, 1, -25)
_TextLabel5.Text = 'KamScripts Premium v1.0'
_TextLabel5.Font = Enum.Font.GothamSemibold
_TextLabel5.TextSize = 14
_TextLabel5.TextColor3 = Color3.fromRGB(255, 215, 0)
_TextLabel5.BackgroundTransparency = 1
_TextLabel5.TextXAlignment = Enum.TextXAlignment.Left

_TextButton2.MouseButton1Click:Connect(function()
    local _Text = _TextBox.Text
    local v169 = u27()

    if v169 and _Text == v169 then
        u160.Text = '\u{2705} Correct Key!'
        u160.TextColor3 = Color3.fromRGB(0, 255, 0)

        task.wait(0.6)

        _Frame.Visible = false
        u161.Visible = true
        u161.Size = UDim2.new(0, 0, 0, 0)

        u159:Create(u161, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 400, 0, 300),
        }):Play()
    else
        u160.Text = '\u{274c} Invalid Key'
        u160.TextColor3 = Color3.fromRGB(255, 0, 0)
    end
end)

function disableESP()
    local v170, v171, v172 = ipairs(u158)

    while true do
        local v173

        v172, v173 = v170(v171, v172)

        if v172 == nil then
            break
        end

        v173:Disconnect()
    end

    u158 = {}

    local v174, v175, v176 = pairs(u165)

    while true do
        local v177

        v176, v177 = v174(v175, v176)

        if v176 == nil then
            break
        end

        local v178, v179, v180 = pairs(v177)

        while true do
            local u181

            v180, u181 = v178(v179, v180)

            if v180 == nil then
                break
            end

            u181.Visible = false

            pcall(function()
                u181:Remove()
            end)
        end
    end

    u165 = {}
end
function disableRageAim()
    if u164 then
        u164:Disconnect()

        u164 = nil
    end
end
function disableSmoothAim()
    if u163 then
        u163:Disconnect()

        u163 = nil
    end
end
function disableSlide()
    if u162 then
        u162:Disconnect()

        u162 = nil
    end
end
