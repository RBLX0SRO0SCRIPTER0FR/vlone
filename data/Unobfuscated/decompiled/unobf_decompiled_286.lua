
local v1 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
local v2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
local v3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()
local _Workspace = game:GetService('Workspace')

game:GetService('RunService')

local _Players = game:GetService('Players')
local _ = _Players.LocalPlayer
local _ = _Workspace.CurrentCamera
local v6 = _Workspace

_Workspace.WaitForChild(v6, 'Balls')

local u7 = v1:CreateWindow({
    Title = 'EMINx HUB',
    SubTitle = 'Blade Ball Loader - Next Generation',
    TabWidth = 160,
    Size = UDim2.fromOffset(500, 400),
    Acrylic = true,
    Theme = 'Dark',
    MinimizeKey = Enum.KeyCode.LeftControl,
})
local v8 = {}
local v9 = u7

v8.Main = u7.AddTab(v9, {
    Title = 'Main',
    Icon = 'home',
})

local v10 = u7

v8.Misc = u7.AddTab(v10, {
    Title = 'Misc',
    Icon = 'brush',
})

local v11 = u7

v8.Shop = u7.AddTab(v11, {
    Title = 'Shop',
    Icon = 'shopping-cart',
})

local v12 = u7

v8.Settings = u7.AddTab(v12, {
    Title = 'Interface',
    Icon = 'usb',
})

local _Options = v1.Options

v1:Notify({
    Title = 'Notification',
    Content = 'Thank you for using Dawn',
    SubContent = '',
    Duration = 5,
})
v8.Main:AddParagraph({
    Title = 'Notice',
    Content = 'Currently still in BETA.\nJoin the Discord!',
})
v8.Main:AddButton({
    Title = 'Auto Parry',
    Description = 'Automatically Parries the ball when is im range of Parry Range. Script made by Hosvile',
    Callback = function()
        u7:Dialog({
            Title = 'Auto Parry',
            Content = 'Are you sure you wanna execute this script?',
            Buttons = {
                {
                    Title = 'Confirm',
                    Callback = function()
                        getgenv().config = getgenv().config or {
                            hit_time = 0.5,
                            mode = 'Always',
                            deflect_type = 'Remote',
                            notifications = false,
                            keybind = Enum.KeyCode.V,
                        }

                        loadstring(game:HttpGet('https://raw.githubusercontent.com/Hosvile/Refinement/main/MC%3ABlade%20Ball%20Parry%20V4.0.0', true))()
                    end,
                },
                {
                    Title = 'Cancel',
                    Callback = function()
                        print('Cancelled')
                    end,
                },
            },
        })
    end,
})
v8.Main:AddButton({
    Title = 'Auto Spam',
    Description = 'Auto Spams when is inside the spam range.',
    Callback = function()
        u7:Dialog({
            Title = 'Auto Spam',
            Content = 'Execute Script?',
            Buttons = {
                {
                    Title = 'Confirm',
                    Callback = function()
                        getgenv().batchSize = 5
                        getgenv().SpamDistance = 35
                        getgenv().DetectTime = 1
                        getgenv().modes = 'Default'

                        local function u14()
                            return game.Players.LocalPlayer
                        end
                        local function u16()
                            local _Character = u14().Character

                            if _Character then
                                return _Character
                            end
                        end
                        local function u18()
                            local _HumanoidRootPart = u16():FindFirstChild('HumanoidRootPart')

                            if _HumanoidRootPart then
                                return _HumanoidRootPart
                            end
                        end
                        local function u27()
                            local _DetectTime = getgenv().DetectTime

                            task.spawn(function()
                                local _LocalPlayer = game.Players.LocalPlayer

                                if _Workspace.Alive:FindFirstChild(_LocalPlayer.Name) then
                                    local v21, v22, v23 = pairs(_Workspace:WaitForChild('Alive', 10):GetChildren())
                                    local v24 = 0

                                    while true do
                                        local v25

                                        v23, v25 = v21(v22, v23)

                                        if v23 == nil then
                                            break
                                        end

                                        v24 = v24 + 1
                                    end

                                    if v24 > 1 then
                                        local v26 = {
                                            _DetectTime,
                                            CFrame.new(-254, 112, -119) * CFrame.Angles(-2, 0, 2),
                                            {
                                                ['2617721424'] = Vector3.new(-273, -724, -20),
                                            },
                                            {910, 154},
                                        }

                                        for _ = 1, getgenv().batchSize do
                                            if getgenv().modes ~= 'Berserker' then
                                                if getgenv().modes ~= 'Warrior' then
                                                    if getgenv().modes == 'Default' then
                                                        game:GetService('ReplicatedStorage').Remotes.ParryAttempt:FireServer(unpack(v26))
                                                    end
                                                else
                                                    game:GetService('ReplicatedStorage').Remotes.ParryAttempt:FireServer(unpack(v26))
                                                    game:GetService('ReplicatedStorage').Remotes.ParryButtonPress:Fire(unpack(v26), game.Players.LocalPlayer)
                                                end
                                            else
                                                game:GetService('ReplicatedStorage').Remotes.ParryAttemptAll:FireServer(unpack(v26))
                                                game:GetService('ReplicatedStorage').Remotes.ParryButtonPress:Fire(unpack(v26), game.Players.LocalPlayer)
                                                game:GetService('ReplicatedStorage').Remotes.ParryAttempt:FireServer(unpack(v26))
                                            end
                                        end
                                    end
                                end
                            end)
                        end
                        local function u34()
                            local v28 = _Workspace:WaitForChild('Alive', 20):GetChildren()
                            local v29, v30, v31 = pairs(v28)
                            local v32 = 0

                            while true do
                                local v33

                                v31, v33 = v29(v30, v31)

                                if v31 == nil then
                                    break
                                end
                                if v33 and (v33:FindFirstChild('Humanoid') and v33.Humanoid.Health > 50) then
                                    v32 = v32 + 1
                                end
                            end

                            return v32
                        end
                        local function u45()
                            local v35 = _Workspace:WaitForChild('Alive'):GetChildren()
                            local _huge = math.huge
                            local _LocalPlayer2 = game.Players.LocalPlayer
                            local _HumanoidRootPart2 = _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart')
                            local v39, v40, v41 = pairs(v35)
                            local v42 = nil

                            while true do
                                local v43

                                v41, v43 = v39(v40, v41)

                                if v41 == nil then
                                    break
                                end
                                if v43.Name ~= _LocalPlayer2.Name and (_HumanoidRootPart2 and (v43:FindFirstChild('HumanoidRootPart') and (v43:FindFirstChild('Humanoid') and v43.Humanoid.Health > 50))) then
                                    local _Magnitude = (v43.HumanoidRootPart.Position - _HumanoidRootPart2.Position).Magnitude

                                    if _Magnitude <= _huge then
                                        v42 = v43
                                        _huge = _Magnitude
                                    end
                                end
                            end

                            return v42
                        end

                        task.spawn(function()
                            while task.wait() do
                                if getgenv().SpamClickA then
                                    u27()
                                end
                            end
                        end)

                        local function v66()
                            local _Balls = _Workspace:WaitForChild('Balls', 20)

                            Vector3.new()
                            tick()

                            local v47 = _Balls
                            local u48 = ''
                            local u49 = 0
                            local u50 = 0
                            local u51 = 0

                            task.spawn(function()
                                local v52 = tick()
                                local v53 = Vector3.new()

                                while getgenv().DetectSpam do
                                    task.wait()

                                    local v54 = u18()
                                    local _Part = _Balls:FindFirstChildOfClass('Part')

                                    if v54 and _Part then
                                        u51 = (v54.Position - _Part.Position).Magnitude
                                        u50 = (v53 - _Part.Position).Magnitude

                                        if tick() - v52 >= 0.016666666666666666 then
                                            v52 = tick()
                                            v53 = _Part.Position
                                        end
                                    end
                                end
                            end)

                            local u56 = _Balls

                            while getgenv().DetectSpam do
                                task.wait()

                                local _Part2 = u56:FindFirstChildOfClass('Part')
                                local u58 = u18()
                                local u59 = u45()

                                if not _Part2 then
                                    getgenv().SpamClickA = false
                                end
                                if _Part2 and (_Part2:GetAttribute('realBall') and v47 ~= _Part2) then
                                    _Part2.Changed:Connect(function()
                                        task.wait()

                                        local _Part3 = u56:FindFirstChildOfClass('Part')

                                        if _Part3 then
                                            u48 = _Part3:GetAttribute('target')

                                            if u59 and u48 == u59.Name or u14() and u48 == u14().Name then
                                                u49 = u49 + 1
                                            else
                                                u49 = 0
                                            end

                                            local v61 = u59

                                            if v61 then
                                                v61 = u59:FindFirstChild('HumanoidRootPart')
                                            end

                                            local v62 = u59

                                            if v62 then
                                                v62 = u59:FindFirstChild('Highlight')
                                            end

                                            local v63 = u16()

                                            if v63 then
                                                v63 = u16():FindFirstChild('Highlight')
                                            end
                                            if u58 and (v62 and v61) or u58 and (v63 and v61) then
                                                local _Magnitude2 = (u59.HumanoidRootPart.Position - u58.Position).Magnitude
                                                local _Magnitude3 = (_Part3.Position - u58.Position).Magnitude

                                                if u34() >= 3 then
                                                    if _Magnitude2 > getgenv().SpamDistance or (_Magnitude3 > getgenv().SpamDistance + 5 or u49 < 3) then
                                                        getgenv().SpamClickA = false
                                                    else
                                                        getgenv().SpamClickA = true
                                                    end
                                                elseif _Magnitude2 > getgenv().SpamDistance or (_Magnitude3 > getgenv().SpamDistance + 5 or u49 < 2) then
                                                    getgenv().SpamClickA = false
                                                else
                                                    getgenv().SpamClickA = true
                                                end
                                            else
                                                getgenv().SpamClickA = false
                                            end
                                        end
                                    end)
                                else
                                    _Part2 = v47
                                end

                                v47 = _Part2
                            end
                        end

                        getgenv().DetectSpam = true

                        v66()

                        while true do
                            v66()
                            task.wait()
                        end
                    end,
                },
                {
                    Title = 'Cancel',
                    Callback = function()
                        print('Cancelled')
                    end,
                },
            },
        })
    end,
})

local _Dropdown2 = v8.Main:AddDropdown('Dropdown2', {
    Title = 'Spam Mode',
    Values = {
        'Auto/Default',
        'Warrior',
        'Berserker',
    },
    Multi = false,
    Default = 1,
})

_Dropdown2:SetValue('Auto/Default')
_Dropdown2:OnChanged(function(p68)
    if p68 == 'Auto/Default' then
        getgenv().modes = 'Default'
    elseif p68 == 'Warrior' then
        getgenv().modes = 'Warrior'
    elseif p68 == 'Berserker' then
        getgenv().modes = 'Berserker'
    end
end)

local _Dropdown = v8.Main:AddDropdown('Dropdown', {
    Title = 'Spam Types',
    Values = {
        'Default',
        'Hard',
        'Extreme',
    },
    Multi = false,
    Default = 1,
})

_Dropdown:SetValue('Default')
_Dropdown:OnChanged(function(p70)
    if p70 == 'Default' then
        getgenv().batchSize = 5
    elseif p70 == 'Hard' then
        getgenv().batchSize = 10
    elseif p70 == 'Extreme' then
        getgenv().batchSize = 20
    end
end)

local _Slider = v8.Main:AddSlider('Slider', {
    Title = 'Detect Spam Distance',
    Description = 'Configuration on what distance when the auto spam is going to run.',
    Default = 35,
    Min = 1,
    Max = 50,
    Rounding = 1,
    Callback = function(p71)
        getgenv().SpamDistance = p71
    end,
})

_Slider:OnChanged(function(p73)
    getgenv().SpamDistance = p73
end)
_Slider:SetValue(35)
v8.Main:AddInput('Input', {
    Title = 'Spam Time Execution',
    Default = '0.01',
    Placeholder = 'Placeholder',
    Numeric = true,
    Finished = false,
    Callback = function(p74)
        getgenv().DetectTime = p74
    end,
}):OnChanged(function(p75)
    getgenv().DetectTime = p75
end)
v8.Main:AddButton({
    Title = 'Auto Spam 2',
    Description = 'Recommended Auto Spam Script for Emulator Users.',
    Callback = function()
        u7:Dialog({
            Title = 'Auto Spam [Emulators]',
            Content = 'Execute Script?',
            Buttons = {
                {
                    Title = 'Confirm',
                    Callback = function()
                        local function u76()
                            return game.Players.LocalPlayer
                        end
                        local function u78()
                            local _Character2 = u76().Character

                            if _Character2 then
                                return _Character2
                            end
                        end
                        local function u80()
                            local _HumanoidRootPart3 = u78():FindFirstChild('HumanoidRootPart')

                            if _HumanoidRootPart3 then
                                return _HumanoidRootPart3
                            end
                        end
                        local function u87()
                            local v81 = _Workspace:WaitForChild('Alive', 20):GetChildren()
                            local v82, v83, v84 = pairs(v81)
                            local v85 = 0

                            while true do
                                local v86

                                v84, v86 = v82(v83, v84)

                                if v84 == nil then
                                    break
                                end
                                if v86 and (v86:FindFirstChild('Humanoid') and v86.Humanoid.Health > 50) then
                                    v85 = v85 + 1
                                end
                            end

                            return v85
                        end
                        local function u98()
                            local v88 = _Workspace:WaitForChild('Alive'):GetChildren()
                            local _huge2 = math.huge
                            local _LocalPlayer3 = game.Players.LocalPlayer
                            local _HumanoidRootPart4 = _LocalPlayer3.Character:FindFirstChild('HumanoidRootPart')
                            local v92, v93, v94 = pairs(v88)
                            local v95 = nil

                            while true do
                                local v96

                                v94, v96 = v92(v93, v94)

                                if v94 == nil then
                                    break
                                end
                                if v96.Name ~= _LocalPlayer3.Name and (_HumanoidRootPart4 and (v96:FindFirstChild('HumanoidRootPart') and (v96:FindFirstChild('Humanoid') and v96.Humanoid.Health > 50))) then
                                    local _Magnitude4 = (v96.HumanoidRootPart.Position - _HumanoidRootPart4.Position).Magnitude

                                    if _Magnitude4 <= _huge2 then
                                        v95 = v96
                                        _huge2 = _Magnitude4
                                    end
                                end
                            end

                            return v95
                        end
                        local function u106()
                            task.spawn(function()
                                local _LocalPlayer4 = game.Players.LocalPlayer

                                if _Workspace.Alive:FindFirstChild(_LocalPlayer4.Name) then
                                    local v100, v101, v102 = pairs(_Workspace:WaitForChild('Alive', 10):GetChildren())
                                    local v103 = 0

                                    while true do
                                        local v104

                                        v102, v104 = v100(v101, v102)

                                        if v102 == nil then
                                            break
                                        end

                                        v103 = v103 + 1
                                    end

                                    if v103 > 1 then
                                        local v105 = {
                                            1.5,
                                            CFrame.new(-254, 112, -119) * CFrame.Angles(-2, 0, 2),
                                            {
                                                ['2617721424'] = Vector3.new(-273, -724, -20),
                                            },
                                            {910, 154},
                                        }

                                        game:GetService('ReplicatedStorage').Remotes.ParryAttemptAll:FireServer(unpack(v105))
                                        game:GetService('ReplicatedStorage').Remotes.ParryAttempt:FireServer()(unpack(v105))
                                    end
                                end
                            end)
                        end

                        task.spawn(function()
                            while task.wait() do
                                if getgenv().SpamClickA then
                                    u106()
                                end
                            end
                        end)

                        local function v127()
                            local _Balls2 = _Workspace:WaitForChild('Balls', 20)

                            Vector3.new()
                            tick()

                            local v108 = _Balls2
                            local u109 = ''
                            local u110 = 0
                            local u111 = 0
                            local u112 = 0

                            task.spawn(function()
                                local v113 = tick()
                                local v114 = Vector3.new()

                                while getgenv().DetectSpam do
                                    task.wait()

                                    local v115 = u80()
                                    local _Part4 = _Balls2:FindFirstChildOfClass('Part')

                                    if v115 and _Part4 then
                                        u112 = (v115.Position - _Part4.Position).Magnitude
                                        u111 = (v114 - _Part4.Position).Magnitude

                                        if tick() - v113 >= 0.016666666666666666 then
                                            v113 = tick()
                                            v114 = _Part4.Position
                                        end
                                    end
                                end
                            end)

                            local u117 = _Balls2

                            while getgenv().DetectSpam do
                                task.wait()

                                local _Part5 = u117:FindFirstChildOfClass('Part')
                                local u119 = u80()
                                local u120 = u98()

                                if not _Part5 then
                                    getgenv().SpamClickA = false
                                end
                                if _Part5 and (_Part5:GetAttribute('realBall') and v108 ~= _Part5) then
                                    _Part5.Changed:Connect(function()
                                        task.wait()

                                        local _Part6 = u117:FindFirstChildOfClass('Part')

                                        if _Part6 then
                                            u109 = _Part6:GetAttribute('target')

                                            if u120 and u109 == u120.Name or u76() and u109 == u76().Name then
                                                u110 = u110 + 1
                                            else
                                                u110 = 0
                                            end

                                            local v122 = u120

                                            if v122 then
                                                v122 = u120:FindFirstChild('HumanoidRootPart')
                                            end

                                            local v123 = u120

                                            if v123 then
                                                v123 = u120:FindFirstChild('Highlight')
                                            end

                                            local v124 = u78()

                                            if v124 then
                                                v124 = u78():FindFirstChild('Highlight')
                                            end
                                            if u119 and (v123 and v122) or u119 and (v124 and v122) then
                                                local _Magnitude5 = (u120.HumanoidRootPart.Position - u119.Position).Magnitude
                                                local _Magnitude6 = (_Part6.Position - u119.Position).Magnitude

                                                if u87() >= 3 then
                                                    if _Magnitude5 <= 30 and (_Magnitude6 <= 35 and u110 >= 3) then
                                                        getgenv().SpamClickA = true
                                                    else
                                                        getgenv().SpamClickA = false
                                                    end
                                                elseif _Magnitude5 <= 30 and (_Magnitude6 <= 35 and u110 >= 2) then
                                                    getgenv().SpamClickA = true
                                                else
                                                    getgenv().SpamClickA = false
                                                end
                                            else
                                                getgenv().SpamClickA = false
                                            end
                                        end
                                    end)
                                else
                                    _Part5 = v108
                                end

                                v108 = _Part5
                            end
                        end

                        getgenv().DetectSpam = true

                        v127()
                    end,
                },
                {
                    Title = 'Cancel',
                    Callback = function()
                        print('Cancelled')
                    end,
                },
            },
        })
    end,
})
v8.Main:AddButton({
    Title = 'Manual Spam',
    Description = 'Creates a button that automatically parries when turned on.',
    Callback = function()
        u7:Dialog({
            Title = 'Manual Spam',
            Content = 'Execute Script?',
            Buttons = {
                {
                    Title = 'Confirm',
                    Callback = function()
                        local u128 = 50
                        local _ScreenGui = Instance.new('ScreenGui', game.CoreGui)
                        local _Frame = Instance.new('Frame', _ScreenGui)
                        local _TextLabel = Instance.new('TextLabel', _Frame)
                        local _TextButton = Instance.new('TextButton', _Frame)
                        local _TextLabel2 = Instance.new('TextLabel', _Frame)

                        _ScreenGui.ResetOnSpawn = false
                        _Frame.Size = UDim2.new(0, 200, 0, 120)
                        _Frame.Position = UDim2.new(0.5, -100, 0.5, -60)
                        _Frame.AnchorPoint = Vector2.new(0.5, 0.5)
                        _Frame.BackgroundTransparency = 0.3
                        _Frame.BackgroundColor3 = Color3.new(0, 0, 0)
                        _Frame.BorderColor3 = Color3.new(0.8, 0.8, 0.8)
                        _Frame.BorderSizePixel = 2
                        _Frame.Active = true
                        _Frame.Draggable = true
                        _Frame.ZIndex = 2
                        _TextLabel.Text = 'Manual Spam UI'
                        _TextLabel.Size = UDim2.new(1, 0, 0, 30)
                        _TextLabel.Position = UDim2.new(0, 0, 0, 5)
                        _TextLabel.BackgroundTransparency = 1
                        _TextLabel.TextColor3 = Color3.new(1, 1, 1)
                        _TextLabel.Font = Enum.Font.SourceSansSemibold
                        _TextLabel.TextSize = 22
                        _TextLabel.ZIndex = 3
                        _TextButton.Text = 'Toggle Spam'
                        _TextButton.Size = UDim2.new(0.8, 0, 0, 30)

                        local v134 = (_TextLabel.Position.Y.Offset + _TextLabel.Size.Y.Offset + _TextLabel2.Position.Y.Offset) / 2

                        _TextButton.Position = UDim2.new(0.5, -_TextButton.Size.X.Offset / 2, 0.5, v134 - _TextButton.Size.Y.Offset / 2)
                        _TextButton.AnchorPoint = Vector2.new(0.5, 0.5)
                        _TextButton.BackgroundColor3 = Color3.new(0, 0, 0)
                        _TextButton.BorderColor3 = Color3.new(1, 1, 1)
                        _TextButton.BorderSizePixel = 2
                        _TextButton.Font = Enum.Font.SourceSansSemibold
                        _TextButton.TextColor3 = Color3.new(1, 1, 1)
                        _TextButton.TextSize = 19
                        _TextButton.ZIndex = 3
                        _TextLabel2.Text = 'Dawn'
                        _TextLabel2.Size = UDim2.new(1, 0, 0, 20)
                        _TextLabel2.Position = UDim2.new(0, 0, 0.9, -10)
                        _TextLabel2.BackgroundTransparency = 1
                        _TextLabel2.TextColor3 = Color3.new(1, 1, 1)
                        _TextLabel2.Font = Enum.Font.Ubuntu
                        _TextLabel2.TextSize = 14
                        _TextLabel2.ZIndex = 3

                        local u135 = false
                        local u136 = false

                        local function u138()
                            while u136 do
                                for _ = 1, u128 do
                                    local v137 = {
                                        1.5,
                                        CFrame.new(-254, 112, -119) * CFrame.Angles(-2, 0, 2),
                                        {
                                            ['2617721424'] = Vector3.new(-273, -724, -20),
                                        },
                                        {910, 154},
                                    }

                                    game:GetService('ReplicatedStorage').Remotes.ParryAttempt:FireServer(unpack(v137))
                                    task.wait()
                                end
                            end
                        end
                        local function v139()
                            u135 = not u135
                            _TextButton.Text = u135 and 'Stop' or 'Run'

                            if u135 then
                                u136 = true

                                u138()
                            else
                                u136 = false
                            end
                        end

                        _TextButton.MouseButton1Click:Connect(v139)
                    end,
                },
                {
                    Title = 'Cancel',
                    Callback = function()
                        print('Cancelled')
                    end,
                },
            },
        })
    end,
})
v8.Main:AddButton({
    Title = 'Auto Farm',
    Description = 'Only use this button when you wanted to afk for a long time, requires rejoining to  stop.',
    Callback = function()
        u7:Dialog({
            Title = 'Auto Farm',
            Content = 'Are you sure you wanna execute this script? This could not be turned off once executed.',
            Buttons = {
                {
                    Title = 'Confirm',
                    Callback = function()
                        local _Players2 = game:GetService('Players')
                        local _TweenService = game:GetService('TweenService')
                        local _RunService = game:GetService('RunService')
                        local u143 = 15

                        getgenv().enableTeleportScript = true

                        local function u147()
                            local v144 = math.random() * u143 - u143 / 2
                            local v145 = math.random() * u143 - u143 / 2
                            local v146 = math.random() * u143 - u143 / 2

                            return Vector3.new(v144, v145, v146)
                        end
                        local function v157(p148)
                            local _HumanoidRootPart5 = p148:WaitForChild('HumanoidRootPart')
                            local _Balls3 = _Workspace:WaitForChild('Balls')

                            local function v154(p151)
                                if p151:IsA('BasePart') then
                                    local v152 = p151.Position + u147()
                                    local v153 = TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)

                                    _TweenService:Create(_HumanoidRootPart5, v153, {
                                        CFrame = CFrame.new(v152),
                                    }):Play()
                                    wait(v153.Time)
                                    _RunService.RenderStepped:Connect(function()
                                        if _HumanoidRootPart5:IsDescendantOf(game) and (p151 and p151.Parent == _Balls3) then
                                            _HumanoidRootPart5.CFrame = CFrame.new(p151.Position + u147())
                                        end
                                    end)
                                end
                            end

                            if getgenv().enableTeleportScript then
                                _Balls3.ChildAdded:Connect(v154)

                                local v155 = _Balls3
                                local v156 = _Balls3.FindFirstChildOfClass(v155, 'BasePart')

                                if v156 then
                                    v154(v156)
                                end
                            end
                        end

                        _Players2.LocalPlayer.CharacterAdded:Connect(v157)
                    end,
                },
                {
                    Title = 'Cancel',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})

local _Afarm = v8.Main:AddDropdown('Afarm', {
    Title = 'Auto Farm',
    Values = {
        'Enabled',
        'Disabled',
    },
    Multi = false,
    Default = 1,
})

_Afarm:SetValue('Disabled')
_Afarm:OnChanged(function(p159)
    if p159 == 'Enabled' then
        getgenv().enableTeleportScript = true
    elseif p159 == 'Disabled' then
        getgenv().enableTeleportScript = false
    end
end)
v8.Misc:AddButton({
    Title = 'View Parry Area',
    Description = 'Shows the Parry Range',
    Callback = function()
        u7:Dialog({
            Title = 'View Parry Area',
            Content = 'Execute Script?',
            Buttons = {
                {
                    Title = 'Confirm',
                    Callback = function()
                        getgenv().rgbvp = false

                        local u160 = 20
                        local v161 = 10
                        local _LocalPlayer5 = _Players.LocalPlayer
                        local u163 = _LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:Wait()
                        local v164 = u163
                        local u165 = u163.WaitForChild(v164, 'HumanoidRootPart')
                        local _Balls4 = Workspace:WaitForChild('Balls')
                        local _Part7 = Instance.new('Part')

                        _Part7.Name = 'ParryRange'
                        _Part7.Material = Enum.Material.ForceField
                        _Part7.Anchored = true
                        _Part7.CanCollide = false
                        _Part7.CastShadow = false
                        _Part7.Shape = Enum.PartType.Ball
                        _Part7.Size = Vector3.new(v161, v161, v161)
                        _Part7.Parent = u163

                        local function u168()
                            _Part7.Position = u165.Position
                        end
                        local function u171()
                            if u163:FindFirstChild('Highlight') then
                                _Part7.BrickColor = BrickColor.new('Really red')
                            elseif getgenv().rgbvp then
                                local v169 = tick() % 1
                                local v170 = Color3.fromHSV(v169, 1, 1)

                                _Part7.BrickColor = BrickColor.new(v170)
                            else
                                _Part7.BrickColor = BrickColor.new('Bright yellow')
                            end
                        end
                        local function u181()
                            local v172 = Vector3.new(0, 0, 0)
                            local v173 = _Balls4
                            local v174, v175, v176 = ipairs(v173:GetDescendants())
                            local v177 = 0

                            while true do
                                local v178

                                v176, v178 = v174(v175, v176)

                                if v176 == nil then
                                    break
                                end
                                if v178:IsA('BasePart') then
                                    v172 = v172 + v178.Position
                                    v177 = v177 + 1
                                end
                            end

                            if v177 > 0 then
                                local _Magnitude7 = (v172 / v177 - u165.Position).Magnitude
                                local v180 = math.min(_Magnitude7 / 2, u160)

                                _Part7.Size = Vector3.new(v180 * 2, v180 * 2, v180 * 2)
                            end
                        end
                        local function v182()
                            u168()
                            u171()
                            u181()
                        end

                        game:GetService('RunService').RenderStepped:Connect(v182)

                        local function u184(p183)
                            u163 = p183
                            u165 = p183:WaitForChild('HumanoidRootPart')
                            _Part7.Parent = p183
                        end
                        local function v185()
                            if _LocalPlayer5.Character then
                                u184(_LocalPlayer5.Character)
                            end
                        end

                        _LocalPlayer5.CharacterAdded:Connect(u184)
                        _Players.PlayerRespawned:Connect(v185)
                    end,
                },
                {
                    Title = 'Cancel',
                    Callback = function()
                        print('Cancelled')
                    end,
                },
            },
        })
    end,
})

local _Dropdown3 = v8.Misc:AddDropdown('Dropdown3', {
    Title = 'View Part Mode',
    Values = {
        'Default',
        'Rainbow',
    },
    Multi = false,
    Default = 1,
})

_Dropdown3:SetValue('Default')
_Dropdown3:OnChanged(function(p187)
    if p187 == 'Default' then
        getgenv().rgbvp = false
    elseif p187 == 'Rainbow' then
        getgenv().rgbvp = true
    end
end)

getgenv().FaceTargetPartEnabled = true

function faceTargetPart(p188)
    local _Balls5 = _Workspace:WaitForChild('Balls')

    local function v193()
        local _Character3 = p188.Character
        local v191 = _Character3 and (getgenv().FaceTargetPartEnabled and _Character3:FindFirstChild('HumanoidRootPart'))
        local v192 = v191 and _Balls5:GetChildren()[1]

        if v192 then
            v191.CFrame = CFrame.new(v191.Position, v192.Position)
        end
    end

    game:GetService('RunService').Stepped:Connect(v193)
end

local _LocalPlayer6 = game.Players.LocalPlayer

faceTargetPart(_LocalPlayer6)

local _Dropdown4 = v8.Misc:AddDropdown('Dropdown4', {
    Title = 'Face Ball',
    Values = {
        'Enabled',
        'Disabled',
    },
    Multi = false,
    Default = 1,
})

_Dropdown4:SetValue('Disabled')
_Dropdown4:OnChanged(function(p196)
    if p196 == 'Enabled' then
        getgenv().FaceTargetPartEnabled = true
    else
        getgenv().FaceTargetPartEnabled = false
    end
end)

getgenv().ShowPlayerInfo = true

local _ScreenGui2 = Instance.new('ScreenGui')

_ScreenGui2.Parent = game.Players.LocalPlayer.PlayerGui
_ScreenGui2.ResetOnSpawn = false

local _Frame2 = Instance.new('Frame')

_Frame2.Size = UDim2.new(0, 300, 0, 20)
_Frame2.Position = UDim2.new(0.5, -150, 0, 10)
_Frame2.BackgroundTransparency = 1
_Frame2.Parent = _ScreenGui2

local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Size = UDim2.new(0, 300, 0, 20)
_TextLabel3.Position = UDim2.new(0, 0, 0, 0)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.TextScaled = true
_TextLabel3.TextColor3 = Color3.fromRGB(0, 128, 255)
_TextLabel3.TextSize = 14
_TextLabel3.Font = Enum.Font.FredokaOne
_TextLabel3.TextStrokeTransparency = 0
_TextLabel3.TextStrokeColor3 = Color3.new(1, 1, 1)

local _UIGradient = Instance.new('UIGradient')

_UIGradient.Rotation = 90
_UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 128, 255)),
    ColorSequenceKeypoint.new(1, Color3.new(1, 1, 1)),
})
_UIGradient.Parent = _TextLabel3
_TextLabel3.Parent = _Frame2

local function u206()
    local _Balls6 = _Workspace:FindFirstChild('Balls')

    if _Balls6 then
        local v202, v203, v204 = pairs(_Balls6:GetChildren())

        while true do
            local v205

            v204, v205 = v202(v203, v204)

            if v204 == nil then
                break
            end
            if v205:IsA('BasePart') then
                return v205
            end
        end
    end

    return nil
end
local function u209(p207, p208)
    return (p207 - p208).Magnitude
end
local function u216()
    if getgenv().ShowPlayerInfo then
        local _Playing = game.Teams:FindFirstChild('Playing')

        if _Playing and #_Playing:GetPlayers() ~= 0 then
            local v211 = #_Playing:GetPlayers()
            local _ = game.Players.LocalPlayer
            local _CurrentCamera = _Workspace.CurrentCamera
            local v213 = u206()
            local v214 = v213 and (u209(_CurrentCamera.CFrame.Position, v213.Position) or 'N/A') or 'N/A'
            local v215 = v213 and v213.Velocity.Magnitude or 'N/A'

            _TextLabel3.Text = 'P: ' .. v211 .. ' | D: ' .. math.floor(v214) .. ' | V: ' .. math.floor(v215) .. 'x'
        else
            _TextLabel3.Text = 'P: N/A | D: N/A | V: N/Ax'
        end
    else
        _TextLabel3.Text = ''

        return
    end
end

game.Players.PlayerAdded:Connect(function(p217)
    p217.CharacterAdded:Connect(function()
        if p217.Team and p217.Team.Name == 'Playing' then
            u216()
        end
    end)
end)
game.Players.PlayerRemoving:Connect(u216)
game:GetService('RunService').RenderStepped:Connect(function()
    u216()
end)

local _Dropdown5 = v8.Misc:AddDropdown('Dropdown5', {
    Title = 'Display Information',
    Values = {
        'Enabled',
        'Disabled',
    },
    Multi = false,
    Default = 1,
})

_Dropdown5:SetValue('Disabled')
_Dropdown5:OnChanged(function(p219)
    if p219 == 'Enabled' then
        getgenv().ShowPlayerInfo = true
    else
        getgenv().ShowPlayerInfo = false
    end
end)

getgenv().ShowFPSAndPingUI = false

local _ScreenGui3 = Instance.new('ScreenGui')

_ScreenGui3.Parent = game.CoreGui
_ScreenGui3.ResetOnSpawn = false

local _TextLabel4 = Instance.new('TextLabel')

_TextLabel4.Size = UDim2.new(0, 300, 0, 20)
_TextLabel4.Position = UDim2.new(1, -300, 0, -10)
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.TextScaled = true
_TextLabel4.TextColor3 = Color3.fromRGB(0, 128, 255)
_TextLabel4.TextSize = 14
_TextLabel4.Font = Enum.Font.FredokaOne
_TextLabel4.TextStrokeTransparency = 0
_TextLabel4.TextStrokeColor3 = Color3.new(1, 1, 1)
_TextLabel4.Parent = _ScreenGui3
_TextLabel4.Text = 'FPS: 0 | Ping: 0'

game:GetService('RunService').RenderStepped:Connect(function(p222)
    local _LocalPlayer7 = game.Players.LocalPlayer

    if getgenv().ShowFPSAndPingUI and (_LocalPlayer7 and _LocalPlayer7.Character) then
        _TextLabel4.Text = 'FPS: ' .. math.round(1 / p222) .. ' | Ping: ' .. game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValueString(math.round(2 / p222))
        _ScreenGui3.Enabled = true
    else
        _ScreenGui3.Enabled = false
    end
end)

local _Dropdown6 = v8.Misc:AddDropdown('Dropdown6', {
    Title = 'Display FPS/Ping',
    Values = {
        'Enabled',
        'Disabled',
    },
    Multi = false,
    Default = 1,
})

_Dropdown6:SetValue('Disabled')
_Dropdown6:OnChanged(function(p225)
    if p225 == 'Enabled' then
        getgenv().ShowFPSAndPingUI = true
    else
        getgenv().ShowFPSAndPingUI = false
    end
end)
v8.Misc:AddButton({
    Title = 'Clash Delete',
    Description = 'Deletes visual effects, very helpful option for both clashing and performance improvements.',
    Callback = function()
        u7:Dialog({
            Title = 'Clash Delete',
            Content = 'Are you sure you wanna execute this script?',
            Buttons = {
                {
                    Title = 'Confirm',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/Hosvile/Refinement/main/Destroy%20Particle%20Emitters', true))()
                    end,
                },
                {
                    Title = 'Cancel',
                    Callback = function()
                        print('Cancelled')
                    end,
                },
            },
        })
    end,
})
v8.Misc:AddButton({
    Title = 'Aim Mechanism',
    Description = 'Target any player on your desire.',
    Callback = function()
        u7:Dialog({
            Title = 'Aim Mechanism',
            Content = 'Are you sure you wanna execute this script?',
            Buttons = {
                {
                    Title = 'Confirm',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/Hosvile/Refinement/main/M%3ABlade%20Ball%20Mechanism', true))()
                    end,
                },
                {
                    Title = 'Cancel',
                    Callback = function()
                        print('Cancelled')
                    end,
                },
            },
        })
    end,
})
v8.Misc:AddButton({
    Title = 'Hold Block to Spam',
    Description = 'Holding the Block button will start spamming the parry.',
    Callback = function()
        u7:Dialog({
            Title = 'Hold Block to Spam',
            Content = 'Are you sure you wanna execute this script?',
            Buttons = {
                {
                    Title = 'Confirm',
                    Callback = function()
                        getgenv().SpamSpeed = 1

                        loadstring(game:HttpGet('https://raw.githubusercontent.com/Hosvile/Refinement/main/MC%3ABlade%20Ball%20Spam', true))()
                    end,
                },
                {
                    Title = 'Cancel',
                    Callback = function()
                        print('Cancelled.')
                    end,
                },
            },
        })
    end,
})
v8.Shop:AddButton({
    Title = 'Buy Sword Crate',
    Description = 'Buy and Open a Sword Crate.',
    Callback = function()
        u7:Dialog({
            Title = 'Pending Transaction',
            Content = 'Confirm or Cancel this transaction.',
            Buttons = {
                {
                    Title = 'Confirm',
                    Callback = function()
                        wait()
                        game:GetService('ReplicatedStorage').Remotes.Store.RequestOpenSwordBox:InvokeServer()
                    end,
                },
                {
                    Title = 'Cancel',
                    Callback = function()
                        print('Cancelled.')
                    end,
                },
            },
        })
    end,
})
v8.Shop:AddButton({
    Title = 'Buy Explosion Crate',
    Description = 'Buy and Open a Explosion Crate.',
    Callback = function()
        u7:Dialog({
            Title = 'Pending Transaction',
            Content = 'Confirm or Cancel this transaction.',
            Buttons = {
                {
                    Title = 'Confirm',
                    Callback = function()
                        wait()
                        game:GetService('ReplicatedStorage').Remotes.Store.RequestOpenExplosionBox:InvokeServer()
                    end,
                },
                {
                    Title = 'Cancel',
                    Callback = function()
                        print('Cancelled.')
                    end,
                },
            },
        })
    end,
})

local _MyToggle1 = v8.Shop:AddToggle('MyToggle1', {
    Title = 'Auto Buy Sword Crate',
    Default = false,
})

_MyToggle1:OnChanged(function(p227)
    getgenv().toggleLoop = p227

    while getgenv().toggleLoop do
        wait()
        game:GetService('ReplicatedStorage').Remotes.Store.RequestOpenSwordBox:InvokeServer()
    end
end)
_Options.MyToggle1:SetValue(false)
v8.Shop:AddToggle('MyToggle2', {
    Title = 'Auto Buy Explosion Crate',
    Default = false,
})
_MyToggle1:OnChanged(function(p228)
    getgenv().toggleLoop = p228

    while getgenv().toggleLoop do
        wait()
        game:GetService('ReplicatedStorage').Remotes.Store.RequestOpenExplosionBox:InvokeServer()
    end
end)
_Options.MyToggle2:SetValue(false)
v2:SetLibrary(v1)
v3:SetLibrary(v1)
v2:IgnoreThemeSettings()
v2:SetIgnoreIndexes({})
v3:SetFolder('FluentScriptHub')
v2:SetFolder('FluentScriptHub/specific-game')
v3:BuildInterfaceSection(v8.Settings)
v2:BuildConfigSection(v8.Settings)

local v229 = u7

u7.SelectTab(v229, 1)
v1:Notify({
    Title = 'EMINx HUB',
    Content = 'The script has been loaded.',
    Duration = 8,
})
v2:LoadAutoloadConfig()
