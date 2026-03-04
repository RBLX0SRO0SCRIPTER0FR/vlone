
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'CircularGUI'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.Parent = game.CoreGui

local _Frame = Instance.new('Frame')

_Frame.Name = 'CircularFrame'
_Frame.Size = UDim2.new(0, 60, 0, 60)
_Frame.Position = UDim2.new(0, 20, 0, 20)
_Frame.BackgroundColor3 = Color3.fromRGB(64, 64, 64)
_Frame.Active = true
_Frame.Draggable = true
_Frame.Parent = _ScreenGui

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0.5, 0)
_UICorner.Parent = _Frame

local _TextButton = Instance.new('TextButton')

_TextButton.Name = 'CircularButton'
_TextButton.Size = UDim2.new(0, 40, 0, 40)
_TextButton.Position = UDim2.new(0.5, -20, 0.5, -20)
_TextButton.BackgroundColor3 = Color3.new(0, 0, 0)
_TextButton.TextColor3 = Color3.new(1, 1, 1)
_TextButton.Text = 'Hide'
_TextButton.FontSize = Enum.FontSize.Size10
_TextButton.Font = Enum.Font.SourceSansBold
_TextButton.Parent = _Frame

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0.5, 0)
_UICorner2.Parent = _TextButton

_TextButton.MouseButton1Down:Connect(function()
    if _TextButton.Text ~= 'Hide' then
        _TextButton.Text = 'Hide'
    else
        _TextButton.Text = 'Show'
    end

    game:GetService('VirtualInputManager'):SendKeyEvent(true, 'P', false, game)
end)
loadstring(game:HttpGet('https://raw.githubusercontent.com/BocusLuke/UI/main/STX/Module.Lua'))()
loadstring(game:HttpGet('https://raw.githubusercontent.com/BocusLuke/UI/main/STX/Client.Lua'))():Notify({
    Title = 'VIRTUAL BETA',
    Description = 'welcome.',
}, {
    OutlineColor = Color3.fromRGB(80, 80, 80),
    Time = 5,
    Type = 'option',
}, {
    Image = 'http://www.roblox.com/asset/?id=15543175727',
    ImageColor = Color3.fromRGB(255, 84, 84),
    Callback = function(p6)
        print(tostring(p6))
    end,
})
loadstring(game:HttpGet('https://pastefy.app/eB39UzNf/raw'))()

local u7 = 65
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _Players = game:GetService('Players')
local _CurrentCamera = game.Workspace.CurrentCamera
local _Circle = Drawing.new('Circle')

_Circle.Visible = false
_Circle.Thickness = 2
_Circle.Color = Color3.fromRGB(255, 0, 2)
_Circle.Filled = false
_Circle.Radius = u7
_Circle.Position = _CurrentCamera.ViewportSize / 2
_Circle.Transparency = 0

local function u13()
    _Circle.Position = _CurrentCamera.ViewportSize / 2
end
local function v15(p14)
    if p14.KeyCode == Enum.KeyCode.Delete then
        _RunService:UnbindFromRenderStep('FOVUpdate')
        _Circle:Remove()
    end
end

_UserInputService.InputBegan:Connect(v15)

local function u18(p16)
    local _unit = (p16 - _CurrentCamera.CFrame.Position).unit

    _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, _CurrentCamera.CFrame.Position + _unit)
end

local u19 = 'head'

local function u33()
    local _huge = math.huge
    local v21 = _CurrentCamera.ViewportSize / 2
    local _Team = _Players.LocalPlayer.Team
    local v23 = _Players
    local v24, v25, v26 = pairs(v23:GetPlayers())
    local v27 = nil

    while true do
        local v28

        v26, v28 = v24(v25, v26)

        if v26 == nil then
            break
        end
        if v28 ~= _Players.LocalPlayer and (v28.Team ~= _Team and (_Players.LocalPlayer.Character and v28.Character)) and v28.Character:FindFirstChild(u19) then
            local v29 = v28.Character:FindFirstChild(u19)

            if v29 then
                local v30, v31 = _CurrentCamera:WorldToViewportPoint(v29.Position)
                local _Magnitude = (Vector2.new(v30.x, v30.y) - v21).Magnitude

                if _Magnitude < _huge and v31 then
                    if _Magnitude < u7 then
                        v27 = v28
                        _huge = _Magnitude
                    end
                end
            end
        end
    end

    return v27
end

local u34 = false

local function v36()
    u13()

    local v35 = u34 and u33()

    if v35 and v35.Character:FindFirstChild(u19) then
        u18(v35.Character[u19].Position)
    end
end

_RunService.RenderStepped:Connect(v36)

local _Virtual = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/UI-Libs/main/Vape.txt'))():Window('Virtual', Color3.fromRGB(255, 0, 2), Enum.KeyCode.P)
local _MAINFUNCTION = _Virtual:Tab('MAIN FUNCTION')
local u39 = false

_MAINFUNCTION:Toggle('Aimbot', u39, function(p40)
    u39 = p40
    u34 = p40
    _Circle.Visible = p40
end)
_MAINFUNCTION:Dropdown('aimpart', {
    'Head',
    'HumanoidRootPart',
}, function(p41)
    u19 = p41
end)

local _VISUALS = _Virtual:Tab('VISUALS')
local u43 = {
    defaultcolor = Color3.fromRGB(255, 0, 0),
    teamcheck = true,
    teamcolor = true,
}
local _RunService2 = game:GetService('RunService')
local _Players2 = game:GetService('Players')
local _LocalPlayer = _Players2.LocalPlayer
local _CurrentCamera2 = workspace.CurrentCamera
local _new = Vector2.new
local _new2 = Color3.new
local _new3 = Drawing.new
local _tan = math.tan
local _rad = math.rad

local function u58(...)
    local v53 = next
    local v54, v55 = table.pack(...)
    local v56 = {}

    while true do
        local v57

        v55, v57 = v53(v54, v55)

        if v55 == nil then
            break
        end

        v56[v55] = math.round(v57)
    end

    return unpack(v56)
end
local function u61(...)
    local v59, v60 = _CurrentCamera2:WorldToViewportPoint(...)

    return _new(v59.X, v59.Y), v60, v59.Z
end

local u62 = {}

local function u65(p63)
    local v64 = {
        box = _new3('Square'),
    }

    v64.box.Thickness = 1
    v64.box.Filled = false
    v64.box.Color = u43.defaultcolor
    v64.box.Visible = false
    v64.box.ZIndex = 2
    v64.boxoutline = _new3('Square')
    v64.boxoutline.Thickness = 3
    v64.boxoutline.Filled = false
    v64.boxoutline.Color = _new2()
    v64.boxoutline.Visible = false
    v64.boxoutline.ZIndex = 1
    u62[p63] = v64
end
local function u71(p66)
    if rawget(u62, p66) then
        local v67 = next
        local v68 = u62[p66]
        local v69 = nil

        while true do
            local v70

            v69, v70 = v67(v68, v69)

            if v69 == nil then
                break
            end

            v70:Remove()
        end

        u62[p66] = nil
    end
end
local function u84(p72, p73)
    local v74

    if p72 then
        v74 = p72.Character
    else
        v74 = p72
    end
    if v74 then
        local v75 = v74:GetModelCFrame()
        local v76, v77, v78 = u61(v75.Position)

        p73.box.Visible = v77
        p73.boxoutline.Visible = v77

        if v75 and v77 then
            local v79 = 1 / (v78 * _tan(_rad(_CurrentCamera2.FieldOfView / 2)) * 2) * 1000
            local v80, v81 = u58(4 * v79, 5 * v79)
            local v82, v83 = u58(v76.X, v76.Y)

            p73.box.Size = _new(v80, v81)
            p73.box.Position = _new(u58(v82 - v80 / 2, v83 - v81 / 2))
            p73.box.Color = u43.teamcolor and p72.TeamColor.Color or u43.defaultcolor
            p73.boxoutline.Size = p73.box.Size
            p73.boxoutline.Position = p73.box.Position
        end
    else
        p73.box.Visible = false
        p73.boxoutline.Visible = false
    end
end

local v85 = next
local v86, v87 = _Players2:GetPlayers()
local u88 = u43
local u89 = u62
local u90 = false

while true do
    local v91, v92 = v85(v86, v87)

    if v91 == nil then
        break
    end

    v87 = v91

    if v92 ~= _LocalPlayer then
        u65(v92)
    end
end

_Players2.PlayerAdded:Connect(function(p93)
    u65(p93)
end)
_Players2.PlayerRemoving:Connect(function(p94)
    u71(p94)
end)
_VISUALS:Toggle('2d box esp', u90, function(p95)
    u90 = p95
end)
_RunService2:BindToRenderStep('esp', Enum.RenderPriority.Camera.Value, function()
    local v96 = next
    local v97 = u89
    local v98 = nil

    while true do
        local v99

        v98, v99 = v96(v97, v98)

        if v98 == nil then
            break
        end
        if (not u88.teamcheck or v98.Team ~= _LocalPlayer.Team) and (v99 and v98 ~= _LocalPlayer) then
            if u90 then
                u84(v98, v99)
            else
                v99.box.Visible = false
                v99.boxoutline.Visible = false
            end
        end
    end
end)
_VISUALS:Toggle('3d box esp ', false, function(p100)
    on = p100

    if on == true then
        local _Workspace = game:GetService('Workspace')
        local _LocalPlayer2 = game:GetService('Players').LocalPlayer
        local _CurrentCamera3 = _Workspace.CurrentCamera
        local u104 = Color3.fromRGB(255, 0, 0)
        local u105 = 2
        local u106 = 1
        local u107 = Color3.fromRGB(255, 0, 0)
        local u108 = Color3.fromRGB(227, 52, 52)
        local u109 = Color3.fromRGB(88, 217, 24)

        local function u111()
            local _Line = Drawing.new('Line')

            _Line.Visible = false
            _Line.From = Vector2.new(0, 0)
            _Line.To = Vector2.new(1, 1)
            _Line.Color = u104
            _Line.Thickness = u105
            _Line.Transparency = u106

            return _Line
        end

        local v112, v113, v114 = pairs(game.Players:GetChildren())
        local u115 = u105
        local u116 = true
        local u117 = false
        local u118 = 2
        local u119 = 0
        local u120 = false

        while true do
            local u121

            v114, u121 = v112(v113, v114)

            if v114 == nil then
                break
            end

            local u122 = {
                line1 = u111(),
                line2 = u111(),
                line3 = u111(),
                line4 = u111(),
                line5 = u111(),
                line6 = u111(),
                line7 = u111(),
                line8 = u111(),
                line9 = u111(),
                line10 = u111(),
                line11 = u111(),
                line12 = u111(),
                Tracer = u111(),
            }

            u122.Tracer.Color = u107
            u122.Tracer.Thickness = u118
            u122.Tracer.Transparency = u119

            local function v166()
                local u123 = nil
                local _ = game:GetService('RunService').RenderStepped:Connect(function()
                    if on and u121.Character ~= nil and (u121.Character:FindFirstChild('Humanoid') ~= nil and (u121.Character:FindFirstChild('HumanoidRootPart') ~= nil and (u121.Name ~= _LocalPlayer2.Name and u121.Character.Humanoid.Health > 0) and u121.Character:FindFirstChild('Head') ~= nil)) then
                        local _, v124 = _CurrentCamera3:WorldToViewportPoint(u121.Character.HumanoidRootPart.Position)

                        if v124 then
                            local v125 = u121.Character.Head.Size.Y / 2
                            local v126 = Vector3.new(2, 3, 1.5) * (v125 * 2)
                            local v127 = _CurrentCamera3:WorldToViewportPoint((u121.Character.HumanoidRootPart.CFrame * CFrame.new(-v126.X, v126.Y, -v126.Z)).p)
                            local v128 = _CurrentCamera3:WorldToViewportPoint((u121.Character.HumanoidRootPart.CFrame * CFrame.new(-v126.X, v126.Y, v126.Z)).p)
                            local v129 = _CurrentCamera3:WorldToViewportPoint((u121.Character.HumanoidRootPart.CFrame * CFrame.new(v126.X, v126.Y, v126.Z)).p)
                            local v130 = _CurrentCamera3:WorldToViewportPoint((u121.Character.HumanoidRootPart.CFrame * CFrame.new(v126.X, v126.Y, -v126.Z)).p)
                            local v131 = _CurrentCamera3:WorldToViewportPoint((u121.Character.HumanoidRootPart.CFrame * CFrame.new(-v126.X, -v126.Y, -v126.Z)).p)
                            local v132 = _CurrentCamera3:WorldToViewportPoint((u121.Character.HumanoidRootPart.CFrame * CFrame.new(-v126.X, -v126.Y, v126.Z)).p)
                            local v133 = _CurrentCamera3:WorldToViewportPoint((u121.Character.HumanoidRootPart.CFrame * CFrame.new(v126.X, -v126.Y, v126.Z)).p)
                            local v134 = _CurrentCamera3:WorldToViewportPoint((u121.Character.HumanoidRootPart.CFrame * CFrame.new(v126.X, -v126.Y, -v126.Z)).p)

                            u122.line1.From = Vector2.new(v127.X, v127.Y)
                            u122.line1.To = Vector2.new(v128.X, v128.Y)
                            u122.line2.From = Vector2.new(v128.X, v128.Y)
                            u122.line2.To = Vector2.new(v129.X, v129.Y)
                            u122.line3.From = Vector2.new(v129.X, v129.Y)
                            u122.line3.To = Vector2.new(v130.X, v130.Y)
                            u122.line4.From = Vector2.new(v130.X, v130.Y)
                            u122.line4.To = Vector2.new(v127.X, v127.Y)
                            u122.line5.From = Vector2.new(v131.X, v131.Y)
                            u122.line5.To = Vector2.new(v132.X, v132.Y)
                            u122.line6.From = Vector2.new(v132.X, v132.Y)
                            u122.line6.To = Vector2.new(v133.X, v133.Y)
                            u122.line7.From = Vector2.new(v133.X, v133.Y)
                            u122.line7.To = Vector2.new(v134.X, v134.Y)
                            u122.line8.From = Vector2.new(v134.X, v134.Y)
                            u122.line8.To = Vector2.new(v131.X, v131.Y)
                            u122.line9.From = Vector2.new(v131.X, v131.Y)
                            u122.line9.To = Vector2.new(v127.X, v127.Y)
                            u122.line10.From = Vector2.new(v132.X, v132.Y)
                            u122.line10.To = Vector2.new(v128.X, v128.Y)
                            u122.line11.From = Vector2.new(v133.X, v133.Y)
                            u122.line11.To = Vector2.new(v129.X, v129.Y)
                            u122.line12.From = Vector2.new(v134.X, v134.Y)
                            u122.line12.To = Vector2.new(v130.X, v130.Y)

                            if u120 then
                                local v135 = _CurrentCamera3:WorldToViewportPoint((u121.Character.HumanoidRootPart.CFrame * CFrame.new(0, -v126.Y, 0)).p)

                                u122.Tracer.From = Vector2.new(_CurrentCamera3.ViewportSize.X / 2, _CurrentCamera3.ViewportSize.Y)
                                u122.Tracer.To = Vector2.new(v135.X, v135.Y)
                            end
                            if u116 then
                                if u121.TeamColor ~= _LocalPlayer2.TeamColor then
                                    local v136, v137, v138 = pairs(u122)

                                    while true do
                                        local v139

                                        v138, v139 = v136(v137, v138)

                                        if v138 == nil then
                                            break
                                        end

                                        v139.Color = u108
                                    end
                                else
                                    local v140, v141, v142 = pairs(u122)

                                    while true do
                                        local v143

                                        v142, v143 = v140(v141, v142)

                                        if v142 == nil then
                                            break
                                        end

                                        v143.Color = u109
                                    end
                                end
                            end
                            if u117 then
                                local _magnitude = (_LocalPlayer2.Character.HumanoidRootPart.Position - u121.Character.HumanoidRootPart.Position).magnitude
                                local v145 = math.clamp(1 / _magnitude * 100, 0.1, 4)
                                local v146, v147, v148 = pairs(u122)

                                while true do
                                    local v149

                                    v148, v149 = v146(v147, v148)

                                    if v148 == nil then
                                        break
                                    end

                                    v149.Thickness = v145
                                end
                            else
                                local v150, v151, v152 = pairs(u122)

                                while true do
                                    local v153

                                    v152, v153 = v150(v151, v152)

                                    if v152 == nil then
                                        break
                                    end

                                    v153.Thickness = u115
                                end
                            end

                            local v154, v155, v156 = pairs(u122)

                            while true do
                                local v157

                                v156, v157 = v154(v155, v156)

                                if v156 == nil then
                                    break
                                end
                                if v157 ~= u122.Tracer then
                                    v157.Visible = true
                                end
                            end

                            if u120 then
                                u122.Tracer.Visible = true
                            end
                        else
                            local v158, v159, v160 = pairs(u122)

                            while true do
                                local v161

                                v160, v161 = v158(v159, v160)

                                if v160 == nil then
                                    break
                                end

                                v161.Visible = false
                            end
                        end
                    else
                        local v162, v163, v164 = pairs(u122)

                        while true do
                            local v165

                            v164, v165 = v162(v163, v164)

                            if v164 == nil then
                                break
                            end

                            v165.Visible = false
                        end

                        if game.Players:FindFirstChild(u121.Name) == nil then
                            u123:Disconnect()
                        end
                    end
                end)
            end

            coroutine.wrap(v166)()
        end

        game.Players.PlayerAdded:Connect(function(p167)
            local u168 = {
                line1 = u111(),
                line2 = u111(),
                line3 = u111(),
                line4 = u111(),
                line5 = u111(),
                line6 = u111(),
                line7 = u111(),
                line8 = u111(),
                line9 = u111(),
                line10 = u111(),
                line11 = u111(),
                line12 = u111(),
                Tracer = u111(),
            }

            u168.Tracer.Color = u107
            u168.Tracer.Thickness = u118
            u168.Tracer.Transparency = u119

            local function v212()
                local u169 = nil
                local _ = game:GetService('RunService').RenderStepped:Connect(function()
                    if on and p167.Character ~= nil and (p167.Character:FindFirstChild('Humanoid') ~= nil and (p167.Character:FindFirstChild('HumanoidRootPart') ~= nil and (p167.Name ~= _LocalPlayer2.Name and p167.Character.Humanoid.Health > 0) and p167.Character:FindFirstChild('Head') ~= nil)) then
                        local _, v170 = _CurrentCamera3:WorldToViewportPoint(p167.Character.HumanoidRootPart.Position)

                        if v170 then
                            local v171 = p167.Character.Head.Size.Y / 2
                            local v172 = Vector3.new(2, 3, 1.5) * (v171 * 2)
                            local v173 = _CurrentCamera3:WorldToViewportPoint((p167.Character.HumanoidRootPart.CFrame * CFrame.new(-v172.X, v172.Y, -v172.Z)).p)
                            local v174 = _CurrentCamera3:WorldToViewportPoint((p167.Character.HumanoidRootPart.CFrame * CFrame.new(-v172.X, v172.Y, v172.Z)).p)
                            local v175 = _CurrentCamera3:WorldToViewportPoint((p167.Character.HumanoidRootPart.CFrame * CFrame.new(v172.X, v172.Y, v172.Z)).p)
                            local v176 = _CurrentCamera3:WorldToViewportPoint((p167.Character.HumanoidRootPart.CFrame * CFrame.new(v172.X, v172.Y, -v172.Z)).p)
                            local v177 = _CurrentCamera3:WorldToViewportPoint((p167.Character.HumanoidRootPart.CFrame * CFrame.new(-v172.X, -v172.Y, -v172.Z)).p)
                            local v178 = _CurrentCamera3:WorldToViewportPoint((p167.Character.HumanoidRootPart.CFrame * CFrame.new(-v172.X, -v172.Y, v172.Z)).p)
                            local v179 = _CurrentCamera3:WorldToViewportPoint((p167.Character.HumanoidRootPart.CFrame * CFrame.new(v172.X, -v172.Y, v172.Z)).p)
                            local v180 = _CurrentCamera3:WorldToViewportPoint((p167.Character.HumanoidRootPart.CFrame * CFrame.new(v172.X, -v172.Y, -v172.Z)).p)

                            u168.line1.From = Vector2.new(v173.X, v173.Y)
                            u168.line1.To = Vector2.new(v174.X, v174.Y)
                            u168.line2.From = Vector2.new(v174.X, v174.Y)
                            u168.line2.To = Vector2.new(v175.X, v175.Y)
                            u168.line3.From = Vector2.new(v175.X, v175.Y)
                            u168.line3.To = Vector2.new(v176.X, v176.Y)
                            u168.line4.From = Vector2.new(v176.X, v176.Y)
                            u168.line4.To = Vector2.new(v173.X, v173.Y)
                            u168.line5.From = Vector2.new(v177.X, v177.Y)
                            u168.line5.To = Vector2.new(v178.X, v178.Y)
                            u168.line6.From = Vector2.new(v178.X, v178.Y)
                            u168.line6.To = Vector2.new(v179.X, v179.Y)
                            u168.line7.From = Vector2.new(v179.X, v179.Y)
                            u168.line7.To = Vector2.new(v180.X, v180.Y)
                            u168.line8.From = Vector2.new(v180.X, v180.Y)
                            u168.line8.To = Vector2.new(v177.X, v177.Y)
                            u168.line9.From = Vector2.new(v177.X, v177.Y)
                            u168.line9.To = Vector2.new(v173.X, v173.Y)
                            u168.line10.From = Vector2.new(v178.X, v178.Y)
                            u168.line10.To = Vector2.new(v174.X, v174.Y)
                            u168.line11.From = Vector2.new(v179.X, v179.Y)
                            u168.line11.To = Vector2.new(v175.X, v175.Y)
                            u168.line12.From = Vector2.new(v180.X, v180.Y)
                            u168.line12.To = Vector2.new(v176.X, v176.Y)

                            if u120 then
                                local v181 = _CurrentCamera3:WorldToViewportPoint((p167.Character.HumanoidRootPart.CFrame * CFrame.new(0, -v172.Y, 0)).p)

                                u168.Tracer.From = Vector2.new(_CurrentCamera3.ViewportSize.X / 2, _CurrentCamera3.ViewportSize.Y)
                                u168.Tracer.To = Vector2.new(v181.X, v181.Y)
                            end
                            if u116 then
                                if p167.TeamColor ~= _LocalPlayer2.TeamColor then
                                    local v182, v183, v184 = pairs(u168)

                                    while true do
                                        local v185

                                        v184, v185 = v182(v183, v184)

                                        if v184 == nil then
                                            break
                                        end

                                        v185.Color = u108
                                    end
                                else
                                    local v186, v187, v188 = pairs(u168)

                                    while true do
                                        local v189

                                        v188, v189 = v186(v187, v188)

                                        if v188 == nil then
                                            break
                                        end

                                        v189.Color = u109
                                    end
                                end
                            end
                            if u117 then
                                local _magnitude2 = (_LocalPlayer2.Character.HumanoidRootPart.Position - p167.Character.HumanoidRootPart.Position).magnitude
                                local v191 = math.clamp(1 / _magnitude2 * 100, 0.1, 4)
                                local v192, v193, v194 = pairs(u168)

                                while true do
                                    local v195

                                    v194, v195 = v192(v193, v194)

                                    if v194 == nil then
                                        break
                                    end

                                    v195.Thickness = v191
                                end
                            else
                                local v196, v197, v198 = pairs(u168)

                                while true do
                                    local v199

                                    v198, v199 = v196(v197, v198)

                                    if v198 == nil then
                                        break
                                    end

                                    v199.Thickness = u115
                                end
                            end

                            local v200, v201, v202 = pairs(u168)

                            while true do
                                local v203

                                v202, v203 = v200(v201, v202)

                                if v202 == nil then
                                    break
                                end
                                if v203 ~= u168.Tracer then
                                    v203.Visible = true
                                end
                            end

                            if u120 then
                                u168.Tracer.Visible = true
                            end
                        else
                            local v204, v205, v206 = pairs(u168)

                            while true do
                                local v207

                                v206, v207 = v204(v205, v206)

                                if v206 == nil then
                                    break
                                end

                                v207.Visible = false
                            end
                        end
                    else
                        local v208, v209, v210 = pairs(u168)

                        while true do
                            local v211

                            v210, v211 = v208(v209, v210)

                            if v210 == nil then
                                break
                            end

                            v211.Visible = false
                        end

                        if game.Players:FindFirstChild(p167.Name) == nil then
                            u169:Disconnect()
                        end
                    end
                end)
            end

            coroutine.wrap(v212)()
        end)
    end
end)

local _GUNMODS = _Virtual:Tab('GUN MODS')
local u214 = 1
local u215 = false

function zigzag(p216)
    return math.acos(math.cos(p216 * math.pi)) / math.pi
end

game:GetService('RunService').RenderStepped:Connect(function()
    if u215 and game.Workspace.Camera:FindFirstChild('Arms') then
        local v217, v218, v219 = pairs(game.Workspace.Camera.Arms:GetDescendants())

        while true do
            local v220

            v219, v220 = v217(v218, v219)

            if v219 == nil then
                break
            end
            if v220.ClassName == 'MeshPart' then
                v220.Color = Color3.fromHSV(zigzag(u214), 1, 1)
                u214 = u214 + 0.0001
            end
        end
    end
end)
_GUNMODS:Toggle('gay gun color', false, function(p221)
    u215 = p221
end)

Config = {
    Infammo = false,
    NoRecoil = false,
    NoSpread = false,
}

_GUNMODS:Toggle('no recoil', false, function(p222)
    Config.NoRecoil = p222

    local v223, v224, v225 = pairs(game:GetService('ReplicatedStorage').Weapons:GetDescendants())

    while true do
        local v226

        v225, v226 = v223(v224, v225)

        if v225 == nil then
            break
        end
        if v226.Name == 'RecoilControl' or v226.Name == 'Recoil' then
            if Config.NoRecoil then
                v226.Value = 0
            else
                v226.Value = 1
            end
        end
    end
end)
_GUNMODS:Toggle('no bullet spread', false, function(p227)
    Config.NoSpread = p227

    local v228, v229, v230 = pairs(game:GetService('ReplicatedStorage').Weapons:GetDescendants())

    while true do
        local v231

        v230, v231 = v228(v229, v230)

        if v230 == nil then
            break
        end
        if v231.Name == 'MaxSpread' or (v231.Name == 'Spread' or v231.Name == 'SpreadControl') then
            if Config.NoSpread then
                v231.Value = 0
            else
                v231.Value = 1
            end
        end
    end
end)
_GUNMODS:Toggle('infinite ammo', false, function(p232)
    Config.Infammo = p232

    game:GetService('RunService').Stepped:connect(function()
        task.spawn(function()
            if Config.Infammo then
                getsenv(game:GetService('Players').LocalPlayer.PlayerGui.GUI.Client.Functions.Weapons).ammocount.Value = 25
                getsenv(game:GetService('Players').LocalPlayer.PlayerGui.GUI.Client.Functions.Weapons).ammocount.Value = 26
            end
        end)
    end)
end)

local _CREDITS = _Virtual:Tab('CREDITS')

_CREDITS:Textbox('made by nyulaaa', true, function(_)
    print('kyle kys')
end)
_CREDITS:Button('join our dc', function()
    local v234 = not (setclipboard or toclipboard) and (not set_clipboard and Clipboard)

    if v234 then
        v234 = Clipboard.set
    end
    if v234 then
        v234('https://discord.com/invite/GdfcJ9kw')
    end
end)
_Virtual:Init()
