
local v1 = 'https://raw.githubusercontent.com/deividcomsono/Obsidian/main/'
local u2 = loadstring(game:HttpGet(v1 .. 'Library.lua'))()
local v3 = loadstring(game:HttpGet(v1 .. 'addons/ThemeManager.lua'))()
local v4 = loadstring(game:HttpGet(v1 .. 'addons/SaveManager.lua'))()
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')

game:GetService('TweenService')

local _LocalPlayer = _Players.LocalPlayer
local u9 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local v10 = u9
local u11 = u9.WaitForChild(v10, 'Humanoid')
local v12 = u9
local u13 = u9.WaitForChild(v12, 'HumanoidRootPart')
local _Options = u2.Options
local _Toggles = u2.Toggles

u2.ForceCheckbox = false
u2.ShowToggleFrameInKeybinds = true

local u16 = {
    AutoPerfect = false,
    AutoGood = false,
    AutoGreat = false,
    Randomizer = false,
    SpeedEnabled = false,
    Speed = 1,
    GoodValue = 0.9,
    GreatValue = 0.95,
    QuickTpEnabled = false,
    QuickTpDistance = 2.5,
    QuickTpDelay = 0.3,
    CanTp = true,
    RToTpEnabled = false,
    RToTpDistance = 2.5,
    RToTpDelay = 0.3,
    CanRTp = true,
}
local v17 = u2:CreateWindow({
    Title = 'Eon Hub',
    Footer = 'EonHub',
    Icon = 95816097006870,
    NotifySide = 'Right',
    ShowCustomCursor = true,
})
local v18 = {
    Main = v17:AddTab('Main', 'bolt'),
    Movement = v17:AddTab('Movement', 'move'),
    Teleports = v17:AddTab('Teleports', 'navigation'),
    ['UI Settings'] = v17:AddTab('UI Settings', 'settings'),
}
local _Aimbot = v18.Main:AddLeftGroupbox('Aimbot')

_Aimbot:AddToggle('AutoPerfect', {
    Text = 'Auto perfect',
    Default = u16.AutoPerfect,
    Callback = function(p20)
        u16.AutoPerfect = p20

        if p20 then
            u16.AutoGood = false
            u16.AutoGreat = false
            u16.Randomizer = false

            _Toggles.AutoGood:SetValue(false)
            _Toggles.AutoGreat:SetValue(false)
            _Toggles.Randomizer:SetValue(false)
        end
    end,
})
_Aimbot:AddToggle('AutoGood', {
    Text = 'Auto good',
    Default = u16.AutoGood,
    Callback = function(p21)
        u16.AutoGood = p21

        if p21 then
            u16.AutoPerfect = false
            u16.AutoGreat = false
            u16.Randomizer = false

            _Toggles.AutoPerfect:SetValue(false)
            _Toggles.AutoGreat:SetValue(false)
            _Toggles.Randomizer:SetValue(false)
        end
    end,
})
_Aimbot:AddToggle('AutoGreat', {
    Text = 'Auto great',
    Default = u16.AutoGreat,
    Callback = function(p22)
        u16.AutoGreat = p22

        if p22 then
            u16.AutoPerfect = false
            u16.AutoGood = false
            u16.Randomizer = false

            _Toggles.AutoPerfect:SetValue(false)
            _Toggles.AutoGood:SetValue(false)
            _Toggles.Randomizer:SetValue(false)
        end
    end,
})
_Aimbot:AddToggle('Randomizer', {
    Text = 'Randomizer',
    Default = u16.Randomizer,
    Callback = function(p23)
        u16.Randomizer = p23

        if p23 then
            u16.AutoPerfect = false
            u16.AutoGood = false
            u16.AutoGreat = false

            _Toggles.AutoPerfect:SetValue(false)
            _Toggles.AutoGood:SetValue(false)
            _Toggles.AutoGreat:SetValue(false)
        end
    end,
})

local _Speed = v18.Movement:AddLeftGroupbox('Speed')
local u25 = nil

_Speed:AddToggle('SpeedEnabled', {
    Text = 'Speed',
    Default = u16.SpeedEnabled,
    Callback = function(p26)
        u16.SpeedEnabled = p26

        if p26 then
            runSpeed()
        elseif u25 then
            u25:Disconnect()

            u25 = nil
        end
    end,
})
_Speed:AddSlider('SpeedValue', {
    Text = 'Speed slider',
    Default = u16.Speed,
    Min = 0.1,
    Max = 10,
    Rounding = 1,
    Compact = false,
    Callback = function(p27)
        u16.Speed = p27
    end,
})

local _Mobileteleport = v18.Teleports:AddLeftGroupbox('Mobile teleport')

_Mobileteleport:AddToggle('QuickTpEnabled', {
    Text = 'Quick tp',
    Default = u16.QuickTpEnabled,
    Callback = function(p29)
        u16.QuickTpEnabled = p29

        if p29 then
            local _Players2 = game:GetService('Players')
            local _TweenService = game:GetService('TweenService')
            local _PlayerGui = _Players2.LocalPlayer:WaitForChild('PlayerGui')

            if _PlayerGui:FindFirstChild('TpButton') then
                _PlayerGui.TpButton:Destroy()
            end

            local _ScreenGui = Instance.new('ScreenGui')

            _ScreenGui.Name = 'TpButton'
            _ScreenGui.Parent = _PlayerGui

            local _TextButton = Instance.new('TextButton')

            _TextButton.Name = 'Btn'
            _TextButton.Size = UDim2.new(0, 200, 0, 50)
            _TextButton.Position = UDim2.new(0.5, -100, 0.9, -25)
            _TextButton.AnchorPoint = Vector2.new(0.5, 0.5)
            _TextButton.BackgroundTransparency = 1
            _TextButton.Text = ''
            _TextButton.Parent = _ScreenGui

            local _Frame = Instance.new('Frame')

            _Frame.Name = 'Bg'
            _Frame.Size = UDim2.new(1, 0, 1, 0)
            _Frame.BackgroundColor3 = Color3.new(1, 1, 1)
            _Frame.Parent = _TextButton

            local _UIGradient = Instance.new('UIGradient')

            _UIGradient.Rotation = 90
            _UIGradient.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 100, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 0, 255)),
            })
            _UIGradient.Parent = _Frame

            local _UICorner = Instance.new('UICorner')

            _UICorner.CornerRadius = UDim.new(0, 12)
            _UICorner.Parent = _Frame

            local _UIStroke = Instance.new('UIStroke')

            _UIStroke.Color = Color3.fromRGB(60, 60, 60)
            _UIStroke.Thickness = 2
            _UIStroke.Parent = _Frame

            local _TextLabel = Instance.new('TextLabel')

            _TextLabel.Size = UDim2.new(1, 0, 1, 0)
            _TextLabel.BackgroundTransparency = 1
            _TextLabel.Text = 'Quick Tp'
            _TextLabel.Font = Enum.Font.GothamBold
            _TextLabel.TextColor3 = Color3.new(1, 1, 1)
            _TextLabel.TextSize = 20
            _TextLabel.Parent = _TextButton

            local _UIStroke2 = Instance.new('UIStroke')

            _UIStroke2.Color = Color3.new(0, 0, 0)
            _UIStroke2.Thickness = 1.5
            _UIStroke2.Parent = _TextLabel

            local v41 = _UIGradient
            local u42 = _UIGradient.Clone(v41)

            u42.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(50, 150, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(180, 50, 255)),
            })

            _TextButton.MouseEnter:Connect(function()
                _TweenService:Create(_UIGradient, TweenInfo.new(0.2), {
                    Color = u42.Color,
                }):Play()
                _TweenService:Create(_UIStroke, TweenInfo.new(0.2), {Thickness = 3}):Play()
            end)
            _TextButton.MouseLeave:Connect(function()
                _TweenService:Create(_UIGradient, TweenInfo.new(0.3), {
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 100, 255)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(150, 0, 255)),
                    }),
                }):Play()
                _TweenService:Create(_UIStroke, TweenInfo.new(0.3), {Thickness = 2}):Play()
            end)
            _TextButton.MouseButton1Click:Connect(function()
                if u16.QuickTpEnabled and u16.CanTp then
                    local _Character = game.Players.LocalPlayer.Character

                    if _Character then
                        local _Humanoid = _Character:FindFirstChildOfClass('Humanoid')

                        if _Humanoid then
                            local _HumanoidRootPart = _Character:FindFirstChild('HumanoidRootPart')

                            if _HumanoidRootPart then
                                local v46 = _Humanoid.MoveDirection.Magnitude > 0 and _Humanoid.MoveDirection.Unit or _HumanoidRootPart.CFrame.LookVector

                                _HumanoidRootPart.CFrame = _HumanoidRootPart.CFrame + v46 * u16.QuickTpDistance
                                u16.CanTp = false

                                task.wait(u16.QuickTpDelay)

                                u16.CanTp = true
                            end
                        else
                            return
                        end
                    else
                        return
                    end
                else
                    return
                end
            end)
        elseif _LocalPlayer.PlayerGui:FindFirstChild('TpButton') then
            _LocalPlayer.PlayerGui.TpButton:Destroy()
        end
    end,
})
_Mobileteleport:AddSlider('QuickTpDist', {
    Text = 'Quick tp dist',
    Default = u16.QuickTpDistance,
    Min = 0.1,
    Max = 5,
    Rounding = 1,
    Compact = false,
    Callback = function(p47)
        u16.QuickTpDistance = p47
    end,
})
_Mobileteleport:AddSlider('QuickTpDelay', {
    Text = 'Quick tp Delay',
    Default = u16.QuickTpDelay,
    Min = 0.1,
    Max = 1,
    Rounding = 1,
    Compact = false,
    Callback = function(p48)
        u16.QuickTpDelay = p48
    end,
})

local _PCTeleports = v18.Teleports:AddRightGroupbox('PC Teleports')

_PCTeleports:AddToggle('RToTpEnabled', {
    Text = 'R to tp',
    Default = u16.RToTpEnabled,
    Callback = function(p50)
        u16.RToTpEnabled = p50
    end,
})
_PCTeleports:AddSlider('RToTpDist', {
    Text = 'Tp dist',
    Default = u16.RToTpDistance,
    Min = 0.1,
    Max = 3,
    Rounding = 1,
    Compact = false,
    Callback = function(p51)
        u16.RToTpDistance = p51
    end,
})
_PCTeleports:AddSlider('RToTpDelay', {
    Text = 'Tp delay',
    Default = u16.RToTpDelay,
    Min = 0.1,
    Max = 1,
    Rounding = 1,
    Compact = false,
    Callback = function(p52)
        u16.RToTpDelay = p52
    end,
})

function perfectShot()
    if u16.AutoPerfect or u16.Randomizer then
        local _PlayerGui2 = _LocalPlayer:WaitForChild('PlayerGui')
        local v54, v55, v56 = pairs(_PlayerGui2:GetChildren())

        while true do
            local v57

            v56, v57 = v54(v55, v56)

            if v56 == nil then
                break
            end
            if v57:IsA('ScreenGui') then
                local v58, v59, v60 = pairs(v57:GetChildren())

                while true do
                    local v61

                    v60, v61 = v58(v59, v60)

                    if v60 == nil then
                        break
                    end
                    if v61:IsA('Frame') and v61:FindFirstChild('Bar') then
                        v61.Bar.Size = UDim2.new(1, 0, 1, 0)
                    end
                end
            end
        end
    end
end
function goodShot()
    if u16.AutoGood or u16.Randomizer then
        local _PlayerGui3 = _LocalPlayer:WaitForChild('PlayerGui')
        local v63, v64, v65 = pairs(_PlayerGui3:GetChildren())

        while true do
            local v66

            v65, v66 = v63(v64, v65)

            if v65 == nil then
                break
            end
            if v66:IsA('ScreenGui') then
                local v67, v68, v69 = pairs(v66:GetChildren())

                while true do
                    local v70

                    v69, v70 = v67(v68, v69)

                    if v69 == nil then
                        break
                    end
                    if v70:IsA('Frame') and v70:FindFirstChild('Bar') then
                        v70.Bar.Size = UDim2.new(1, 0, u16.GoodValue, 0)
                    end
                end
            end
        end
    end
end
function greatShot()
    if u16.AutoGreat or u16.Randomizer then
        local _PlayerGui4 = _LocalPlayer:WaitForChild('PlayerGui')
        local v72, v73, v74 = pairs(_PlayerGui4:GetChildren())

        while true do
            local v75

            v74, v75 = v72(v73, v74)

            if v74 == nil then
                break
            end
            if v75:IsA('ScreenGui') then
                local v76, v77, v78 = pairs(v75:GetChildren())

                while true do
                    local v79

                    v78, v79 = v76(v77, v78)

                    if v78 == nil then
                        break
                    end
                    if v79:IsA('Frame') and v79:FindFirstChild('Bar') then
                        v79.Bar.Size = UDim2.new(1, 0, u16.GreatValue, 0)
                    end
                end
            end
        end
    end
end
function randomShot()
    if u16.Randomizer then
        local _PlayerGui5 = _LocalPlayer:WaitForChild('PlayerGui')
        local v81 = math.random(1, 3)
        local v82, v83, v84 = pairs(_PlayerGui5:GetChildren())

        while true do
            local v85

            v84, v85 = v82(v83, v84)

            if v84 == nil then
                break
            end
            if v85:IsA('ScreenGui') then
                local v86, v87, v88 = pairs(v85:GetChildren())

                while true do
                    local v89

                    v88, v89 = v86(v87, v88)

                    if v88 == nil then
                        break
                    end
                    if v89:IsA('Frame') and v89:FindFirstChild('Bar') then
                        if v81 == 1 then
                            v89.Bar.Size = UDim2.new(1, 0, 1, 0)
                        elseif v81 == 2 then
                            v89.Bar.Size = UDim2.new(1, 0, u16.GoodValue, 0)
                        else
                            v89.Bar.Size = UDim2.new(1, 0, u16.GreatValue, 0)
                        end
                    end
                end
            end
        end
    end
end
function runSpeed()
    if u25 then
        u25:Disconnect()
    end

    u25 = _RunService.RenderStepped:Connect(function()
        if u9 and u9:FindFirstChild('HumanoidRootPart') then
            local _MoveDirection = u11.MoveDirection

            if _MoveDirection.Magnitude > 0 then
                u13.CFrame = u13.CFrame + _MoveDirection * u16.Speed / 10
            end
        end
    end)
end

_UserInputService.InputBegan:Connect(function(p91, p92)
    if p91.UserInputType == Enum.UserInputType.MouseButton1 or p91.KeyCode == Enum.KeyCode.Space then
        if u16.AutoPerfect then
            perfectShot()
        elseif u16.AutoGood then
            goodShot()
        elseif u16.AutoGreat then
            greatShot()
        elseif u16.Randomizer then
            randomShot()
        end
    end
    if not p92 and p91.KeyCode == Enum.KeyCode.R then
        if not (u16.RToTpEnabled and u16.CanRTp) then
            return
        end

        local _Character2 = game.Players.LocalPlayer.Character

        if not _Character2 then
            return
        end

        local _Humanoid2 = _Character2:FindFirstChildOfClass('Humanoid')

        if not _Humanoid2 then
            return
        end

        local _HumanoidRootPart2 = _Character2:FindFirstChild('HumanoidRootPart')

        if not _HumanoidRootPart2 then
            return
        end

        local v96 = _Humanoid2.MoveDirection.Magnitude > 0 and _Humanoid2.MoveDirection.Unit or _HumanoidRootPart2.CFrame.LookVector

        _HumanoidRootPart2.CFrame = _HumanoidRootPart2.CFrame + v96 * u16.RToTpDistance
        u16.CanRTp = false

        task.wait(u16.RToTpDelay)

        u16.CanRTp = true
    end
end)
_LocalPlayer.CharacterAdded:Connect(function(p97)
    u9 = p97
    u11 = u9:WaitForChild('Humanoid')
    u13 = u9:WaitForChild('HumanoidRootPart')

    if u16.SpeedEnabled then
        runSpeed()
    end
end)
_RunService.RenderStepped:Connect(function()
    if u16.AutoPerfect then
        local _PlayerGui6 = _LocalPlayer:WaitForChild('PlayerGui')
        local v99, v100, v101 = pairs(_PlayerGui6:GetChildren())

        while true do
            local v102

            v101, v102 = v99(v100, v101)

            if v101 == nil then
                break
            end
            if v102:IsA('ScreenGui') then
                local v103, v104, v105 = pairs(v102:GetChildren())

                while true do
                    local v106

                    v105, v106 = v103(v104, v105)

                    if v105 == nil then
                        break
                    end
                    if v106:IsA('Frame') and (v106:FindFirstChild('Bar') and v106.Visible) then
                        v106.Bar.Size = UDim2.new(1, 0, 1, 0)
                    end
                end
            end
        end
    elseif u16.AutoGood then
        local _PlayerGui7 = _LocalPlayer:WaitForChild('PlayerGui')
        local v108, v109, v110 = pairs(_PlayerGui7:GetChildren())

        while true do
            local v111

            v110, v111 = v108(v109, v110)

            if v110 == nil then
                break
            end
            if v111:IsA('ScreenGui') then
                local v112, v113, v114 = pairs(v111:GetChildren())

                while true do
                    local v115

                    v114, v115 = v112(v113, v114)

                    if v114 == nil then
                        break
                    end
                    if v115:IsA('Frame') and (v115:FindFirstChild('Bar') and v115.Visible) then
                        v115.Bar.Size = UDim2.new(1, 0, u16.GoodValue, 0)
                    end
                end
            end
        end
    elseif u16.AutoGreat then
        local _PlayerGui8 = _LocalPlayer:WaitForChild('PlayerGui')
        local v117, v118, v119 = pairs(_PlayerGui8:GetChildren())

        while true do
            local v120

            v119, v120 = v117(v118, v119)

            if v119 == nil then
                break
            end
            if v120:IsA('ScreenGui') then
                local v121, v122, v123 = pairs(v120:GetChildren())

                while true do
                    local v124

                    v123, v124 = v121(v122, v123)

                    if v123 == nil then
                        break
                    end
                    if v124:IsA('Frame') and (v124:FindFirstChild('Bar') and v124.Visible) then
                        v124.Bar.Size = UDim2.new(1, 0, u16.GreatValue, 0)
                    end
                end
            end
        end
    elseif u16.Randomizer then
        local _PlayerGui9 = _LocalPlayer:WaitForChild('PlayerGui')
        local v126, v127, v128 = pairs(_PlayerGui9:GetChildren())

        while true do
            local v129

            v128, v129 = v126(v127, v128)

            if v128 == nil then
                break
            end
            if v129:IsA('ScreenGui') then
                local v130, v131, v132 = pairs(v129:GetChildren())

                while true do
                    local v133

                    v132, v133 = v130(v131, v132)

                    if v132 == nil then
                        break
                    end
                    if v133:IsA('Frame') and (v133:FindFirstChild('Bar') and (v133.Visible and v133.Bar.Size.Y.Scale ~= 1)) then
                        local v134 = math.random(1, 3)

                        if v134 == 1 then
                            v133.Bar.Size = UDim2.new(1, 0, 1, 0)
                        elseif v134 == 2 then
                            v133.Bar.Size = UDim2.new(1, 0, u16.GoodValue, 0)
                        else
                            v133.Bar.Size = UDim2.new(1, 0, u16.GreatValue, 0)
                        end
                    end
                end
            end
        end
    end
end)

local _Menu = v18['UI Settings']:AddLeftGroupbox('Menu')

_Menu:AddToggle('KeybindMenuOpen', {
    Default = u2.KeybindFrame.Visible,
    Text = 'Open Keybind Menu',
    Callback = function(p136)
        u2.KeybindFrame.Visible = p136
    end,
})
_Menu:AddToggle('ShowCustomCursor', {
    Text = 'Custom Cursor',
    Default = true,
    Callback = function(p137)
        u2.ShowCustomCursor = p137
    end,
})
_Menu:AddDivider()
_Menu:AddLabel('Menu bind'):AddKeyPicker('MenuKeybind', {
    Default = 'RightShift',
    NoUI = true,
    Text = 'Menu keybind',
})
_Menu:AddButton('Unload', function()
    u2:Unload()
end)

u2.ToggleKeybind = _Options.MenuKeybind

v3:SetLibrary(u2)
v4:SetLibrary(u2)
v4:IgnoreThemeSettings()
v4:SetIgnoreIndexes({
    'MenuKeybind',
})
v3:SetFolder('EonHub')
v4:SetFolder('EonHub/specific-game')
v4:BuildConfigSection(v18['UI Settings'])
v3:ApplyToTab(v18['UI Settings'])
v4:LoadAutoloadConfig()
