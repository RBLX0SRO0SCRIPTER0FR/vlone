
local u1 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
local v2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
local v3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()
local v4 = u1
local u5 = u1.CreateWindow(v4, {
    Title = 'JUJUTSU SHINANEGANS \u{2551} NS HUB \u{2551}',
    SubTitle = 'Made By Nameless Scripts!',
    TabWidth = 120,
    Size = UDim2.fromOffset(550, 350),
    Acrylic = true,
    Theme = 'Dark',
    MinimizeKey = Enum.KeyCode.LeftControl,
})
local v6 = {}
local v7 = u5

v6.Main = u5.AddTab(v7, {
    Title = '\u{fffd}\u{fffd} CREDITS',
    Icon = 'scroll',
})

local v8 = u5

v6.Settings = u5.AddTab(v8, {
    Title = ' \u{2551} MACRO',
    Icon = 'monitor-speaker',
})

local _ = u1.Options
local v9 = u1

u1.Notify(v9, {
    Title = 'Notification',
    Content = 'This is a notification',
    SubContent = 'SubContent',
    Duration = 5,
})
v6.Main:AddSection('  \u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501} [OWNER INFO/CREDITS] \u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}  ', {})
v6.Main:AddParagraph({
    Title = 'Script is Working!',
    Content = '',
})
v6.Main:AddParagraph({
    Title = 'Supported Devices : Mobile- PC- Emulator',
    Content = '',
})
v6.Main:AddParagraph({
    Title = 'Credits to Developer: Nameless Scripts',
    Content = '',
})
v6.Main:AddParagraph({
    Title = 'YOUTUBE : Nameless Scripts',
    Content = '',
})
v6.Main:AddParagraph({
    Title = 'DISCORD : https://discord.gg/ZkptAdmFDg',
    Content = '',
})

local v10 = {}
local v11 = u5

v10.Main = u5.AddTab(v11, {
    Title = '\u{fffd}\u{fffd} SETTINGS',
    Icon = 'user-cog',
})

v10.Main:AddSection('  \u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501} [IMPORTANT MUST USE!] \u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}  ', {})

local _ToogleAutoAttack = v10.Main:AddToggle('ToogleAutoAttack', {
    Title = 'Auto Attack',
    Default = false,
})

local function v14()
    while _ToogleAutoAttack.Value do
        local v13 = {false}

        game:GetService('ReplicatedStorage'):WaitForChild('Knit'):WaitForChild('Knit'):WaitForChild('Services'):WaitForChild('ItadoriService'):WaitForChild('RE'):WaitForChild('Activated'):FireServer(unpack(v13))
        game:GetService('ReplicatedStorage'):WaitForChild('Knit'):WaitForChild('Knit'):WaitForChild('Services'):WaitForChild('GojoService'):WaitForChild('RE'):WaitForChild('Activated'):FireServer(unpack(v13))
        game:GetService('ReplicatedStorage').Knit.Knit.Services.HakariService.RE.Activated:FireServer(unpack(v13))
        wait()
    end
end

local v15 = _ToogleAutoAttack

_ToogleAutoAttack.OnChanged(v15, v14)
v14()

local _ToogleAutoDashAttack = v10.Main:AddToggle('ToogleAutoDashAttack', {
    Title = 'Auto Dash Attack',
    Default = false,
})

local function v17()
    while _ToogleAutoDashAttack.Value do
        game:GetService('ReplicatedStorage'):WaitForChild('Knit'):WaitForChild('Knit'):WaitForChild('Services'):WaitForChild('ItadoriService'):WaitForChild('RE'):WaitForChild('Chase'):FireServer()
        game:GetService('ReplicatedStorage'):WaitForChild('Knit'):WaitForChild('Knit'):WaitForChild('Services'):WaitForChild('GojoService'):WaitForChild('RE'):WaitForChild('Chase'):FireServer()
        game:GetService('ReplicatedStorage').Knit.Knit.Services.HakariService.RE.Chase:FireServer()
        wait()
    end
end

local v18 = _ToogleAutoDashAttack

_ToogleAutoDashAttack.OnChanged(v18, v17)
v17()

local _ToogleAutoAwaken = v10.Main:AddToggle('ToogleAutoAwaken', {
    Title = 'Auto Awaken',
    Default = false,
})

local function v20()
    while _ToogleAutoAwaken.Value do
        game:GetService('ReplicatedStorage'):WaitForChild('Knit'):WaitForChild('Knit'):WaitForChild('Services'):WaitForChild('GojoService'):WaitForChild('RE'):WaitForChild('Ultimate'):FireServer()
        game:GetService('ReplicatedStorage'):WaitForChild('Knit'):WaitForChild('Knit'):WaitForChild('Services'):WaitForChild('SukunaService'):WaitForChild('RE'):WaitForChild('Ultimate'):FireServer()
        game:GetService('ReplicatedStorage').Knit.Knit.Services.HakariService.RE.Ultimate:FireServer()
    end
end

local v21 = _ToogleAutoAwaken

_ToogleAutoAwaken.OnChanged(v21, v20)
v20()

local _ToogleAutoESP = v10.Main:AddToggle('ToogleAutoESP', {
    Title = 'ESP PLAYERS',
    Default = false,
})
local u23 = Color3.fromRGB(175, 25, 255)
local u24 = 'AlwaysOnTop'
local u25 = 0.5
local u26 = Color3.fromRGB(255, 255, 255)
local _CoreGui = game:GetService('CoreGui')
local _Players = game:GetService('Players')
local _ = _Players.LocalPlayer
local u29 = {}
local _Folder = Instance.new('Folder')

_Folder.Parent = _CoreGui
_Folder.Name = 'Highlight_Storage'

local function u35(p31)
    local _Highlight = Instance.new('Highlight')

    _Highlight.Name = p31.UserId
    _Highlight.FillColor = u23
    _Highlight.DepthMode = u24
    _Highlight.FillTransparency = u25
    _Highlight.OutlineColor = u26
    _Highlight.OutlineTransparency = 0
    _Highlight.Parent = _Folder

    local _Character = p31.Character

    if _Character then
        _Highlight.Adornee = _Character
    end

    u29[p31.UserId] = p31.CharacterAdded:Connect(function(p34)
        _Highlight.Adornee = p34
    end)
end
local function u38(p36)
    local v37 = _Folder:FindFirstChild(p36)

    if v37 then
        v37:Destroy()
        u29[p36]:Disconnect()

        u29[p36] = nil
    end
end
local function u43()
    _Folder:ClearAllChildren()

    local v39, v40, v41 = pairs(u29)

    while true do
        local v42

        v41, v42 = v39(v40, v41)

        if v41 == nil then
            break
        end

        v42:Disconnect()

        u29[v41] = nil
    end
end
local function v49()
    if _ToogleAutoESP.Value then
        u43()

        local v44 = _Players
        local v45, v46, v47 = ipairs(v44:GetPlayers())

        while true do
            local v48

            v47, v48 = v45(v46, v47)

            if v47 == nil then
                break
            end

            u35(v48)
        end
    else
        u43()
    end
end

_Players.PlayerAdded:Connect(function(p50)
    if _ToogleAutoESP.Value then
        u35(p50)
    end
end)
_Players.PlayerRemoving:Connect(function(p51)
    u38(p51.UserId)
end)

local v52 = _ToogleAutoESP

_ToogleAutoESP.OnChanged(v52, v49)
v49()

local _VirtualInputManager = game:GetService('VirtualInputManager')

game:GetService('RunService')

local _ToggleAutoKeyPress = v10.Main:AddToggle('ToggleAutoKeyPress', {
    Title = 'Auto Use Skills',
    Default = false,
})
local u55 = {
    Enum.KeyCode.One,
    Enum.KeyCode.Two,
    Enum.KeyCode.Three,
    Enum.KeyCode.Four,
}
local u56 = 0

local function u58(p57)
    _VirtualInputManager:SendKeyEvent(true, p57, false, game)
    wait()
    _VirtualInputManager:SendKeyEvent(false, p57, false, game)
end
local function u63()
    while _ToggleAutoKeyPress.Value do
        local v59, v60, v61 = ipairs(u55)

        while true do
            local v62

            v61, v62 = v59(v60, v61)

            if v61 == nil or not _ToggleAutoKeyPress.Value then
                break
            end

            u58(v62)
            wait(u56)
        end
    end
end
local function v64()
    if _ToggleAutoKeyPress.Value then
        spawn(u63)
    end
end

local v65 = _ToggleAutoKeyPress

_ToggleAutoKeyPress.OnChanged(v65, v64)
v64()

local v66 = {}
local v67 = u5

v66.Main = u5.AddTab(v67, {
    Title = '\u{fffd}\u{fffd} FARMING',
    Icon = 'scale',
})

v66.Main:AddSection('  \u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501} [FARMING METHODS] \u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}  ', {})

local _TweenService = game:GetService('TweenService')
local _RunService = game:GetService('RunService')
local u70 = false
local u71 = false
local u72 = nil
local u73 = 'Above'
local u74 = 'Nearest Player'
local u75 = Vector3.new(0, 8, 0)
local _ToogleMethodDefense = v66.Main:AddDropdown('ToogleMethodDefense', {
    Title = 'Select Auto Farm Method',
    Description = 'Select A Method To Auto Farm. Default method is Above.',
    Values = {
        'Above [LOW]',
        'Above [HIGH]',
        'Behind',
        'Simple Farm [SAFE]',
        'Auto Play',
    },
    Multi = false,
    Default = 1,
})

_ToogleMethodDefense:SetValue('Warrior Class [Low Range]')
_ToogleMethodDefense:OnChanged(function(p77)
    u73 = p77
end)

local _TooglePlayerTargetMethod = v66.Main:AddDropdown('TooglePlayerTargetMethod', {
    Title = 'Select Player Target Method',
    Description = 'Select the method to target players.',
    Values = {
        'Nearest Player',
        'Lowest Health Player',
    },
    Multi = false,
    Default = 1,
})

_TooglePlayerTargetMethod:SetValue('Nearest Player')
_TooglePlayerTargetMethod:OnChanged(function(p79)
    u74 = p79
end)

local function u88()
    local _huge = math.huge
    local _Position = game.Players.LocalPlayer.Character.HumanoidRootPart.Position
    local v82, v83, v84 = pairs(game.Players:GetPlayers())
    local v85 = nil

    while true do
        local v86

        v84, v86 = v82(v83, v84)

        if v84 == nil then
            break
        end
        if v86 ~= game.Players.LocalPlayer and v86.Character and v86.Character:FindFirstChild('HumanoidRootPart') then
            local _Magnitude = (v86.Character.HumanoidRootPart.Position - _Position).Magnitude

            if _Magnitude < _huge then
                v85 = v86
                _huge = _Magnitude
            end
        end
    end

    return v85
end
local function u96()
    local _huge2 = math.huge
    local v90, v91, v92 = pairs(game.Players:GetPlayers())
    local v93 = nil

    while true do
        local v94

        v92, v94 = v90(v91, v92)

        if v92 == nil then
            break
        end
        if v94 ~= game.Players.LocalPlayer and v94.Character and v94.Character:FindFirstChildOfClass('Humanoid') then
            local _Health = v94.Character:FindFirstChildOfClass('Humanoid').Health

            if _Health < _huge2 then
                v93 = v94
                _huge2 = _Health
            end
        end
    end

    return v93
end
local function u97()
    if u74 == 'Nearest Player' then
        return u88()
    end

    local _ = u74 ~= 'Lowest Health Player'
end
local function u107(p98)
    if p98 then
        local _HumanoidRootPart = game.Players.LocalPlayer.Character.HumanoidRootPart
        local _Humanoid = game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid')

        if u73 ~= 'Above [HIGH]' then
            if u73 ~= 'Behind' then
                if u73 == 'Simple Farm' then
                    if u72 then
                        u72:Cancel()
                    end

                    _HumanoidRootPart.CanCollide = false

                    local v101 = _TweenService
                    local v102 = {
                        CFrame = CFrame.new(p98.Character.HumanoidRootPart.Position + u75),
                    }

                    u72 = v101:Create(_HumanoidRootPart, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v102)

                    u72:Play()
                    u72.Completed:Connect(function()
                        _HumanoidRootPart.CanCollide = true
                        u72 = nil
                    end)

                    return
                end
                if u73 == 'Auto Play' then
                    if _Humanoid then
                        _HumanoidRootPart.CanCollide = false
                        _Humanoid.WalkSpeed = 30

                        _Humanoid:MoveTo(p98.Character.HumanoidRootPart.Position)
                        _Humanoid.MoveToFinished:Connect(function(_)
                            _HumanoidRootPart.CanCollide = true
                        end)
                    end

                    return
                end

                _HumanoidRootPart.CFrame = CFrame.new(p98.Character.HumanoidRootPart.Position + u75) * CFrame.Angles(math.rad(-81), 0, 0)
            else
                local v103 = Vector3.new(0, 0, -6)
                local v104 = CFrame.Angles(0, math.rad(180), 0)

                _HumanoidRootPart.CFrame = CFrame.new(p98.Character.HumanoidRootPart.Position + v103) * v104
            end
        else
            local v105 = Vector3.new(0, 25, 0)
            local v106 = CFrame.Angles(math.rad(-78), 0, 0)

            _HumanoidRootPart.CFrame = CFrame.new(p98.Character.HumanoidRootPart.Position + v105) * v106
        end
    end
end
local function u109()
    while u70 and u71 do
        local v108 = u97()

        if v108 then
            u107(v108)

            while u72 and u72.PlaybackState ~= Enum.PlaybackState.Completed do
                wait()
            end

            wait()
        else
            wait()
        end
    end
end
local function u110()
    if u70 and u71 then
        u109()
    end
end

local _ToogleAutoFarmPlayers = v66.Main:AddToggle('ToogleAutoFarmPlayers', {
    Title = 'Auto Farm Players',
    Description = 'This will Start Auto Farming All Players.',
    Default = false,
})

local function v112()
    u70 = _ToogleAutoFarmPlayers.Value

    if u70 then
        u71 = true

        _RunService.Heartbeat:Connect(u110)
    else
        u71 = false

        _RunService:UnbindFromRenderStep('TeleportationStep')

        if u72 then
            u72:Cancel()

            u72 = nil
        end
    end
end

local v113 = _ToogleAutoFarmPlayers

_ToogleAutoFarmPlayers.OnChanged(v113, v112)
v112()

local v114 = {}
local v115 = u5

v114.Main = u5.AddTab(v115, {
    Title = '\u{fffd}\u{fffd} MISC',
    Icon = 'star',
})

local _ToogleAntiAFK = v114.Main:AddToggle('ToogleAntiAFK', {
    Title = 'Anti AFK',
    Default = false,
})

local function u120()
    local _Players2 = game:GetService('Players')
    local _VirtualUser = game:GetService('VirtualUser')

    local function u119() end

    _Players2.LocalPlayer.Idled:Connect(function()
        _VirtualUser:CaptureController()
        _VirtualUser:ClickButton2(Vector2.new())
        print('Best Scripter Nameless Scripts')
        wait(2)
        u119()
    end)
end
local function v121()
    if _ToogleAntiAFK.Value then
        u120()
    end
end

local v122 = _ToogleAntiAFK

_ToogleAntiAFK.OnChanged(v122, v121)
v121()

local _Keybind = v114.Main:AddKeybind('Keybind', {
    Title = 'KeyBind',
    Mode = 'Toggle',
    Default = 'LeftControl',
    Callback = function(p123)
        print('Keybind clicked!', p123)
    end,
    ChangedCallback = function(p124)
        print('Keybind changed!', p124)
    end,
})
local v126 = _Keybind

_Keybind.OnClick(v126, function() end)

local v127 = _Keybind

_Keybind.OnChanged(v127, function() end)
task.spawn(function()
    repeat
        wait(1)
        _Keybind:GetState()
    until u1.Unloaded
end)

local v128 = _Keybind

_Keybind.SetValue(v128, 'MB2', 'Toggle')
v114.Main:AddInput('Input', {
    Title = 'Input',
    Default = 'Default',
    Placeholder = 'Placeholder',
    Numeric = false,
    Finished = false,
    Callback = function(_) end,
}):OnChanged(function() end)
v2:SetLibrary(u1)
v3:SetLibrary(u1)
v2:IgnoreThemeSettings()
v2:SetIgnoreIndexes({})
v3:SetFolder('RobloxConfiguration')
v2:SetFolder('FluentScriptHub/specific-game')
v3:BuildInterfaceSection(v6.Settings)
v2:BuildConfigSection(v6.Settings)

local v129 = u5

u5.SelectTab(v129, 1)

local _PlayerGui = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')
local _UserInputService = game:GetService('UserInputService')
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'ToggleButtonGui'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.Parent = _PlayerGui

local _ImageButton = Instance.new('ImageButton')

_ImageButton.Name = 'ToggleButton'
_ImageButton.Size = UDim2.new(0, 57, 0, 48)
_ImageButton.Position = UDim2.new(0.1514671, 0, 0.15256618, 0)
_ImageButton.Image = 'http://www.roblox.com/asset/?id=18470383829'
_ImageButton.Parent = _ScreenGui
Instance.new('UICorner').Parent = _ImageButton

local function v134()
    u5:Minimize()
end

_ImageButton.MouseButton1Click:Connect(v134)

local u135 = nil
local u136 = nil
local u137 = nil
local u138 = nil

local function u141(p139)
    local v140 = p139.Position - u137

    _ImageButton.Position = UDim2.new(u138.X.Scale, u138.X.Offset + v140.X, u138.Y.Scale, u138.Y.Offset + v140.Y)
end

_ImageButton.InputBegan:Connect(function(p142)
    if p142.UserInputType == Enum.UserInputType.MouseButton1 or p142.UserInputType == Enum.UserInputType.Touch then
        u135 = true
        u137 = p142.Position
        u138 = _ImageButton.Position

        p142.Changed:Connect(function()
            if p142.UserInputState == Enum.UserInputState.End then
                u135 = false
            end
        end)
    end
end)
_ImageButton.InputChanged:Connect(function(p143)
    if p143.UserInputType == Enum.UserInputType.MouseMovement or p143.UserInputType == Enum.UserInputType.Touch then
        u136 = p143
    end
end)
_UserInputService.InputChanged:Connect(function(p144)
    if p144 == u136 and u135 then
        u141(p144)
    end
end)

local v145 = u1

u1.Notify(v145, {
    Title = 'Made By : Nameless Scripts',
    Content = 'Dungeon Quest Script Loaded',
    Duration = 5,
})
v2:LoadAutoloadConfig()
