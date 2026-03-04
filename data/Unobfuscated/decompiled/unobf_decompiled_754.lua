
local u1 = cloneref(game:GetService('Players'))
local u2 = cloneref(game:GetService('RunService'))
local _Weapons = cloneref(game:GetService('ReplicatedStorage')).Weapons
local u4 = cloneref(game:GetService('VirtualInputManager'))
local v5, v6, v7 = pairs(_Weapons:GetChildren())
local u8 = {}

while true do
    local v9

    v7, v9 = v5(v6, v7)

    if v7 == nil then
        break
    end

    u8[v9] = {}

    local v10, v11, v12 = pairs(v9:GetChildren())

    while true do
        local v13, v14 = v10(v11, v12)

        if v13 == nil then
            break
        end

        v12 = v13

        if string.find(v14.ClassName, 'Value') then
            u8[v9][v14.Name] = v14.Value
        end
    end
end

local v15 = 'https://raw.githubusercontent.com/deividcomsono/Obsidian/main/'
local u16 = loadstring(game:HttpGet(v15 .. 'Library.lua'))()

u16.ForceCheckbox = true

local v17 = loadstring(game:HttpGet(v15 .. 'addons/ThemeManager.lua'))()
local v18 = loadstring(game:HttpGet(v15 .. 'addons/SaveManager.lua'))()

u16.ShowToggleFrameInKeybinds = true

local v19 = u16:CreateWindow({
    Title = 'FELIPEHUB\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
    Footer = 'Arsenal',
    NotifySide = 'Right',
    ShowCustomCursor = true,
    Resizable = true,
    Icon = 'biohazard',
    MobileButtonsSide = 'Left',
    ToggleKeybind = Enum.KeyCode.LeftControl,
    Size = UDim2.new(0, 600, 0, 350),
})
local _Options = u16.Options
local _Toggles = u16.Toggles
local v22 = {
    Main = v19:AddTab('Gun Mods', 'bow-arrow'),
    ESP = v19:AddTab('ESP', 'eye'),
    Legit = v19:AddTab('Combat', 'hammer'),
    Player = v19:AddTab('Player', 'navigation'),
    UI = v19:AddTab('UI', 'settings'),
}

local function u23(_)
    return true
end

local _GunMods = v22.Main:AddLeftGroupbox('Gun Mods', 'bow-arrow')

_GunMods:AddToggle('InfiniteAmmo', {
    Text = 'Infinite Ammo',
    Tooltip = 'Gives you infinite ammo',
    Callback = function(p25)
        if p25 then
            local v26 = _Weapons
            local v27, v28, v29 = pairs(v26:GetChildren())

            while true do
                local v30

                v29, v30 = v27(v28, v29)

                if v29 == nil then
                    break
                end
                if u23(v30) then
                    local _Folder = Instance.new('Folder', v30)

                    _Folder.Name = 'Infinite'

                    _Folder:SetAttribute('__nxp_attr', true)
                end
            end
        else
            local v32 = _Weapons
            local v33, v34, v35 = pairs(v32:GetChildren())

            while true do
                local v36

                v35, v36 = v33(v34, v35)

                if v35 == nil then
                    break
                end
                if v36:FindFirstChild('Infinite') and (v36.Infinite:IsA('Folder') and (v36.Infinite:GetAttribute('__nxp_attr') and u23(v36))) then
                    v36.Infinite:Destroy()
                end
            end
        end
    end,
})
_GunMods:AddToggle('FireRate', {
    Text = 'Fast Gun',
    Tooltip = 'Makes your gun shoot fast',
    Callback = function(p37)
        _G.FastGun = p37

        if p37 then
            local v38 = _Weapons
            local v39, v40, v41 = pairs(v38:GetChildren())

            while true do
                local v42

                v41, v42 = v39(v40, v41)

                if v41 == nil then
                    break
                end
                if v42:FindFirstChild('FireRate') and u23(v42) then
                    v42.FireRate.Value = _Options.FireRateValue.Value
                end
            end
        else
            local v43 = _Weapons
            local v44, v45, v46 = pairs(v43:GetChildren())

            while true do
                local v47

                v46, v47 = v44(v45, v46)

                if v46 == nil then
                    break
                end
                if v47:FindFirstChild('FireRate') and u23(v47) then
                    v47.FireRate.Value = u8[v47].FireRate
                end
            end
        end
    end,
})
_GunMods:AddSlider('FireRateValue', {
    Text = 'Fire Rate',
    Default = 0.03,
    Min = 0.02,
    Max = 1,
    Rounding = 2,
})
_Options.FireRateValue:OnChanged(function()
    local _Value = _Options.FireRateValue.Value

    if _G.FastGun then
        local v49 = _Weapons
        local v50, v51, v52 = pairs(v49:GetChildren())

        while true do
            local v53

            v52, v53 = v50(v51, v52)

            if v52 == nil then
                break
            end
            if v53:FindFirstChild('FireRate') and u23(v53) then
                v53.FireRate.Value = _Value
            end
        end
    end
end)
_GunMods:AddToggle('FireRate', {
    Text = 'No Recoil',
    Tooltip = 'Removes your guns recoil',
    Callback = function(p54)
        if p54 then
            local v55 = _Weapons
            local v56, v57, v58 = pairs(v55:GetChildren())

            while true do
                local v59

                v58, v59 = v56(v57, v58)

                if v58 == nil then
                    break
                end
                if v59:FindFirstChild('RecoilControl') and u23(v59) then
                    v59.RecoilControl.Value = 0
                end
            end
        else
            local v60 = _Weapons
            local v61, v62, v63 = pairs(v60:GetChildren())

            while true do
                local v64

                v63, v64 = v61(v62, v63)

                if v63 == nil then
                    break
                end
                if v64:FindFirstChild('RecoilControl') and u23(v64) then
                    v64.RecoilControl.Value = u8[v64].RecoilControl
                end
            end
        end
    end,
})
_GunMods:AddToggle('FireRate', {
    Text = 'Automatic',
    Tooltip = 'Makes your gun automatic',
    Callback = function(p65)
        if p65 then
            local v66 = _Weapons
            local v67, v68, v69 = pairs(v66:GetChildren())

            while true do
                local v70

                v69, v70 = v67(v68, v69)

                if v69 == nil then
                    break
                end
                if v70:FindFirstChild('Auto') then
                    v70.Auto.Value = true
                end
            end
        else
            local v71 = _Weapons
            local v72, v73, v74 = pairs(v71:GetChildren())

            while true do
                local v75

                v74, v75 = v72(v73, v74)

                if v74 == nil then
                    break
                end
                if v75:FindFirstChild('Auto') then
                    v75.Auto.Value = u8[v75].Auto
                end
            end
        end
    end,
})
_GunMods:AddToggle('FireRate', {
    Text = 'No Spread',
    Tooltip = 'Removes spread from your gun',
    Callback = function(p76)
        if p76 then
            local v77 = _Weapons
            local v78, v79, v80 = pairs(v77:GetChildren())

            while true do
                local v81

                v80, v81 = v78(v79, v80)

                if v80 == nil then
                    break
                end
                if v81:FindFirstChild('Spread') then
                    v81.Spread.Value = 0
                end
            end
        else
            local v82 = _Weapons
            local v83, v84, v85 = pairs(v82:GetChildren())

            while true do
                local v86

                v85, v86 = v83(v84, v85)

                if v85 == nil then
                    break
                end
                if v86:FindFirstChild('Spread') then
                    v86.Spread.Value = u8[v86].Spread
                end
            end
        end
    end,
})

local _Tracers = v22.ESP:AddLeftGroupbox('Tracers', 'eye')

_Tracers:AddToggle('Tracers', {
    Text = 'Tracers',
    Tooltip = 'Draws line to the enemy',
})
_Tracers:AddToggle('TracersTeamCheck', {
    Text = 'Team Check',
    Tooltip = 'Only draws line on the enemy',
})
_Tracers:AddDropdown('TracersPosition', {
    Values = {
        'Top',
        'Center',
        'Bottom',
    },
    Default = 1,
    Text = 'Tracer Position',
})

local _Boxes = v22.ESP:AddLeftGroupbox('Boxes', 'eye')

_Boxes:AddToggle('Boxes', {
    Text = 'Boxes',
    Tooltip = 'Draws boxes around the enemy',
})
_Boxes:AddToggle('BoxesTeamCheck', {
    Text = 'Team Check',
    Tooltip = 'Only draws boxes on the enemy',
})

local _Aimbot = v22.Legit:AddLeftGroupbox('Aimbot', 'mouse')
local _Circle = Drawing.new('Circle')

_Circle.Thickness = 2
_Circle.Radius = 100
_Circle.Visible = false
_Circle.NumSides = 99
_Circle.Color = Color3.fromRGB(255, 0, 0)

_Aimbot:AddToggle('Aimbot', {
    Text = 'Aimbot',
    Tooltip = 'Aims at targets for you without you having to move the mouse',
}):AddKeyPicker('AimbotKey', {
    Default = 'MB2',
    SyncToggleState = false,
    Mode = 'Hold',
    Text = 'Aimbot Key',
    NoUI = false,
})
_Aimbot:AddSlider('AimbotFOV', {
    Text = 'FOV',
    Default = 100,
    Min = 60,
    Max = 700,
    Rounding = 0,
    Callback = function(p91)
        _Circle.Radius = p91
    end,
})
_Aimbot:AddSlider('AimbotSmoothing', {
    Text = 'Smoothness',
    Default = 0,
    Min = 0,
    Max = 0.5,
    Rounding = 2,
    Tooltip = 'The speed in seconds in which the aimbot will aim at the target',
})
_Aimbot:AddDropdown('AimPart', {
    Values = {
        'Head',
        'Torso',
    },
    Default = 1,
    Text = 'Aim Part',
})
_Aimbot:AddToggle('FOVCircleAimbot', {
    Text = 'FOV Circle',
}):AddColorPicker('AimbotCircleColor', {
    Default = Color3.fromRGB(255, 0, 0),
    Title = 'Color',
    Callback = function(p92)
        _Circle.Color = p92
    end,
})
v22.Legit:AddRightGroupbox('Triggerbot', 'cat'):AddToggle('Triggerbot', {
    Text = 'Triggerbot',
    Tooltip = 'Automatically shoots when the crosshair hovers over the enemy',
})

local _KillAll = v22.Legit:AddRightGroupbox('Kill All', 'cat')

_KillAll:AddToggle('KillAll', {
    Text = 'Kill All',
    Tooltip = 'Kills everyone (just hold down shoot or backstab)',
    Callback = function()
        task.spawn(function()
            while _Toggles.KillAll.Value and task.wait() do
                local v94 = u1
                local v95, v96, v97 = pairs(v94:GetPlayers())

                while true do
                    local v98

                    v97, v98 = v95(v96, v97)

                    if v97 == nil then
                        break
                    end

                    local u99 = false

                    local function v100()
                        u99 = true
                    end

                    if not _Toggles.KillAll.Value then
                        print('not enabled')
                        v100()
                    end
                    if v98.TeamColor.Color ~= u1.LocalPlayer.TeamColor.Color then
                        if v98.Character and (v98.Character:FindFirstChild('HumanoidRootPart') and v98.NRPBS.Health.Value > 0) then
                            if u1.LocalPlayer.Character and u1.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                                local v101 = tick()

                                while tick() - v101 <= 1 do
                                    if not _Toggles.KillAll.Value then
                                        v100()
                                    end
                                    if not v98.Status.Alive.Value then
                                        v100()
                                    end
                                    if not u1.LocalPlayer.Status.Alive.Value then
                                        v100()
                                    end
                                    if v98.Character and (v98.Character:FindFirstChild('HumanoidRootPart') and (v98.Character:FindFirstChild('Head') and v98.NRPBS.Health.Value > 0)) then
                                        if v98.Character.HumanoidRootPart.Position.Y <= -155 then
                                            print('less tahn 155')
                                            v100()
                                        end
                                        if u1.LocalPlayer.Character and (u1.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') and u1.LocalPlayer.NRPBS.Health.Value > 0) then
                                            u1.LocalPlayer.Character.HumanoidRootPart.CFrame = v98.Character.HumanoidRootPart.CFrame - v98.Character.HumanoidRootPart.CFrame.LookVector * 6
                                            u1.LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3.zero
                                            workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, v98.Character.Head.Position)

                                            if _Toggles.KillAllClick.Value then
                                                u4:SendMouseButtonEvent(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2, 0, true, nil, 0)
                                                task.wait()
                                                u4:SendMouseButtonEvent(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2, 0, false, nil, 0)
                                            end
                                        else
                                            print('b')
                                            v100()
                                        end
                                    else
                                        print('a')
                                        v100()
                                    end

                                    task.wait()
                                end
                            else
                                print('no root (lplr)')
                            end
                        else
                            print('no root [1]')
                        end
                    else
                        print('team check')
                    end
                    if u99 then
                        break
                    end
                end
            end
        end)
    end,
}):AddKeyPicker('KillAllKey', {
    Default = 'V',
    SyncToggleState = false,
    Mode = 'Toggle',
    Text = 'Kill All Toggle',
    NoUI = false,
    Callback = function()
        _Toggles.KillAll:SetValue(not _Toggles.KillAll.Value)
    end,
})
_KillAll:AddToggle('KillAllClick', {
    Text = 'Click',
    Tooltip = 'Virtualizes a click to shoot/stab',
})

local _Speed = v22.Player:AddLeftGroupbox('Speed', 'navigation')

_Speed:AddToggle('Speedhack', {
    Text = 'Speed Hack',
    Tooltip = 'Makes you fast',
})
_Speed:AddSlider('SpeedValue', {
    Text = 'Speed Value',
    Default = 16,
    Min = 16,
    Max = 200,
    Rounding = 0,
})
task.spawn(function()
    local _LocalPlayer = game:GetService('Players').LocalPlayer

    while true do
        repeat
            task.wait()
        until _Toggles.Speedhack.Value

        local _Character = _LocalPlayer.Character

        if _Character then
            _Character = _LocalPlayer.Character:FindFirstChild('Humanoid')
        end
        if _Character and _Character.MoveDirection ~= Vector3.zero then
            _LocalPlayer.Character:TranslateBy(_Character.MoveDirection * _Options.SpeedValue.Value * u2.RenderStepped:Wait())
        end
    end
end)

local u105 = nil

local function u121(p106)
    local _huge = math.huge
    local _CurrentCamera = workspace.CurrentCamera
    local v109 = u1.LocalPlayer:GetMouse()
    local _X = v109.X
    local _Y = v109.Y
    local v112 = u1
    local v113, v114, v115 = pairs(v112:GetPlayers())
    local v116 = nil

    while true do
        local v117

        v115, v117 = v113(v114, v115)

        if v115 == nil then
            break
        end
        if v117 ~= u1.LocalPlayer and v117.Character and (v117.Character:FindFirstChild('HumanoidRootPart') and v117.TeamColor ~= u1.LocalPlayer.TeamColor) then
            local v118, v119 = _CurrentCamera:worldToViewportPoint(v117.Character.HumanoidRootPart.Position)

            if v119 then
                local _magnitude = (Vector2.new(_X, _Y) - Vector2.new(v118.X, v118.Y)).magnitude

                if _magnitude < _huge then
                    if _magnitude <= p106 then
                        v116 = v117
                        _huge = _magnitude
                    end
                end
            end
        end
    end

    return v116
end

u2.RenderStepped:Connect(function()
    local v122 = cloneref(game:GetService('UserInputService'))

    _Circle.Position = Vector2.new(v122:GetMouseLocation().X, v122:GetMouseLocation().Y)

    if _Toggles.Aimbot.Value then
        if _Toggles.FOVCircleAimbot.Value then
            _Circle.Visible = true
        else
            _Circle.Visible = false
        end
        if _Options.AimbotKey:GetState() then
            if not u121(_Options.AimbotFOV.Value) then
                u105 = nil
            end

            local v123 = u105 or u121(_Options.AimbotFOV.Value)

            if v123 then
                local _Value2 = _Options.AimPart.Value
                local _Value3 = _Options.AimbotSmoothing.Value

                if _Value3 == 0 then
                    workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, v123.Character[_Value2 == 'Torso' and 'HumanoidRootPart' or 'Head'].Position)
                else
                    cloneref(game:GetService('TweenService')):Create(workspace.CurrentCamera, TweenInfo.new(_Value3), {
                        CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, v123.Character[_Value2 == 'Torso' and 'HumanoidRootPart' or 'Head'].Position),
                    }):Play()
                end
            end
        end
    else
        _Circle.Visible = false

        return
    end
end)
task.spawn(function()
    while true do
        repeat
            task.wait()
        until _Toggles.Triggerbot.Value and not game:GetService('UserInputService'):GetFocusedTextBox()

        local v126 = u1
        local v127, v128, v129 = pairs(v126:GetPlayers())

        while true do
            local v130

            v129, v130 = v127(v128, v129)

            if v129 == nil or (v130 == u1.LocalPlayer or not v130.Character) or (not v130.Character:FindFirstChild('HumanoidRootPart') or v130.TeamColor == u1.LocalPlayer.TeamColor) then
                break
            end

            local v131 = RaycastParams.new()

            v131.FilterDescendantsInstances = {
                u1.LocalPlayer.Character,
                workspace.CurrentCamera,
            }

            local v132 = workspace:Raycast(workspace.CurrentCamera.CFrame.Position, workspace.CurrentCamera.CFrame.LookVector * 10000, v131)

            if v132 and v132.Instance and v132.Instance:IsDescendantOf(v130.Character) then
                u4:SendMouseButtonEvent(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2, 0, true, nil, 0)
                task.wait()
                u4:SendMouseButtonEvent(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2, 0, false, nil, 0)
            end
        end
    end
end)

local function v140(p133)
    local _Line = Drawing.new('Line')

    _Line.Visible = false
    _Line.Thickness = 2
    _Line.Transparency = 1

    u2.RenderStepped:Connect(function()
        if _Toggles.Tracers.Value then
            local v135 = p133 and p133.Character

            if v135 then
                v135 = p133.Character:FindFirstChild('HumanoidRootPart')
            end
            if _Toggles.TracersTeamCheck.Value and p133.TeamColor.Color == u1.LocalPlayer.TeamColor.Color then
                _Line.Visible = false
            elseif v135 then
                _Line.Color = p133.TeamColor.Color

                local v136, v137 = workspace.CurrentCamera:worldToViewportPoint(v135.Position)

                _Line.Visible = v137
                _Line.To = Vector2.new(v136.X, v136.Y)

                local v138 = nil
                local v139

                if _Options.TracersPosition.Value ~= 'Bottom' then
                    if _Options.TracersPosition.Value ~= 'Center' then
                        v139 = _Options.TracersPosition.Value == 'Top' and 0 or v138
                    else
                        v139 = workspace.CurrentCamera.ViewportSize.Y / 2
                    end
                else
                    v139 = workspace.CurrentCamera.ViewportSize.Y
                end

                _Line.From = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, v139)
            else
                _Line.Visible = false
            end
        else
            _Line.Visible = false
        end
    end)
end
local function v149(p141)
    local _Square = Drawing.new('Square')
    local _Square2 = Drawing.new('Square')

    _Square.Visible = false
    _Square.Thickness = 3
    _Square.Color = Color3.fromRGB(0, 0, 0)
    _Square2.Visible = false
    _Square2.Thickness = 1
    _Square2.Color = Color3.fromRGB(1, 1, 1)

    u2.RenderStepped:Connect(function()
        if _Toggles.Boxes.Value then
            local v144 = p141 and p141.Character

            if v144 then
                v144 = p141.Character:FindFirstChild('HumanoidRootPart')
            end
            if _Toggles.BoxesTeamCheck.Value and p141.TeamColor.Color == u1.LocalPlayer.TeamColor.Color then
                _Square.Visible = false
                _Square2.Visible = false
            elseif v144 then
                _Square2.Color = p141.TeamColor.Color

                local u145, v146 = workspace.CurrentCamera:worldToViewportPoint(v144.Position)

                _Square2.Visible = v146
                _Square.Visible = v146

                pcall(function()
                    local v147 = workspace.CurrentCamera:worldToViewportPoint(p141.Character.Head.Position + Vector3.new(0, 0.5, 0))
                    local v148 = workspace.CurrentCamera:worldToViewportPoint(p141.Character.Head.Position + Vector3.new(0, -3, 0))

                    _Square.Size = Vector2.new(1000 / u145.Z, v147.Y - v148.Y)
                    _Square.Position = Vector2.new(u145.X - _Square.Size.X / 2, u145.Y - _Square.Size.Y / 2)
                    _Square2.Size = Vector2.new(1000 / u145.Z, v147.Y - v148.Y)
                    _Square2.Position = Vector2.new(u145.X - _Square2.Size.X / 2, u145.Y - _Square2.Size.Y / 2)
                end)
            else
                _Square2.Visible = false
                _Square.Visible = false
            end
        else
            _Square.Visible = false
            _Square2.Visible = false
        end
    end)
end

local v150, v151, v152 = pairs(u1:GetPlayers())
local v153 = _Options

while true do
    local v154

    v152, v154 = v150(v151, v152)

    if v152 == nil then
        break
    end
    if v154 ~= u1.LocalPlayer then
        v140(v154)
        v149(v154)
    end
end

u1.PlayerAdded:Connect(v140)
u1.PlayerAdded:Connect(v149)

local _Menu = v22.UI:AddLeftGroupbox('Menu', 'wrench')

_Menu:AddToggle('KeybindMenuOpen', {
    Default = u16.KeybindFrame.Visible,
    Text = 'Open Keybind Menu',
    Callback = function(p156)
        u16.KeybindFrame.Visible = p156
    end,
})
_Menu:AddToggle('ShowCustomCursor', {
    Text = 'Custom Cursor',
    Default = true,
    Callback = function(p157)
        u16.ShowCustomCursor = p157
    end,
})
_Menu:AddDropdown('NotificationSide', {
    Values = {
        'Left',
        'Right',
    },
    Default = 'Right',
    Text = 'Notification Side',
    Callback = function(p158)
        u16:SetNotifySide(p158)
    end,
})
_Menu:AddDropdown('DPIDropdown', {
    Values = {
        '50%',
        '75%',
        '100%',
        '125%',
        '150%',
        '175%',
        '200%',
    },
    Default = '100%',
    Text = 'DPI Scale',
    Callback = function(p159)
        local v160 = p159:gsub('%%', '')

        u16:SetDPIScale((tonumber(v160)))
    end,
})
_Menu:AddDivider()
_Menu:AddLabel('Menu bind'):AddKeyPicker('MenuKeybind', {
    Default = 'RightShift',
    NoUI = true,
    Text = 'Menu keybind',
})
_Menu:AddButton('Unload', function()
    u16:Unload()
end)

u16.ToggleKeybind = v153.MenuKeybind
v17.Library = u16
v17.Folder = 'Aura'

v17:BuildFolderTree()
v17:CreateThemeManager((v22.UI:AddLeftGroupbox('Tracers', 'eye')))
v17:ApplyTheme('Cyberpunk')
v18:SetLibrary(u16)
v18:IgnoreThemeSettings()
v18:SetIgnoreIndexes({
    'MenuKeybind',
})
v18:SetFolder('Aura/arsenal')
v18:SetSubFolder('arsenal')
v18:BuildConfigSection(v22.UI)
v18:LoadAutoloadConfig()
