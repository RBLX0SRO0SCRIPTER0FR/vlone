
local v1 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
local v2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
local v3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()
local _Workspace = game:GetService('Workspace')
local _RunService = game:GetService('RunService')
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer
local _CurrentCamera = _Workspace.CurrentCamera
local v9 = _Workspace
local u10 = _Workspace.WaitForChild(v9, 'Balls')
local u11 = v1:CreateWindow({
    Title = 'Project Dawn',
    SubTitle = 'Blade Ball Loader',
    TabWidth = 160,
    Size = UDim2.fromOffset(500, 400),
    Acrylic = true,
    Theme = 'Dark',
    MinimizeKey = Enum.KeyCode.LeftControl,
})
local v12 = {}
local v13 = u11

v12.Main = u11.AddTab(v13, {
    Title = 'Main',
    Icon = 'home',
})

local v14 = u11

v12.Settings = u11.AddTab(v14, {
    Title = 'Settings',
    Icon = 'settings',
})

local _ = v1.Options

v1:Notify({
    Title = 'Notification',
    Content = 'Thank you for using Dawn',
    SubContent = '',
    Duration = 5,
})
v12.Main:AddParagraph({
    Title = 'Notice',
    Content = 'Currently still in BETA.\nJoin the Discord!',
})
v12.Main:AddButton({
    Title = 'Auto Parry',
    Description = 'Automatically Parries the Ball when near the parry range.',
    Callback = function()
        u11:Dialog({
            Title = 'Auto Parry',
            Content = 'Execute Script?',
            Buttons = {
                {
                    Title = 'Confirm',
                    Callback = function()
                        getgenv().Signal = {}

                        local u15 = 5
                        local u16 = 0

                        function PlayerPoints()
                            local v17 = _Players
                            local v18, v19, v20 = pairs(v17:GetPlayers())
                            local v21 = {}

                            while true do
                                local v22

                                v20, v22 = v18(v19, v20)

                                if v20 == nil then
                                    break
                                end

                                local v23 = tostring(v22.UserId)
                                local _Character = v22.Character

                                if _Character then
                                    _Character = v22.Character:FindFirstChild('HumanoidRootPart')
                                end
                                if _Character and v22 == _LocalPlayer then
                                    v21[v23] = _CurrentCamera:WorldToScreenPoint(_Character.Position)
                                end
                            end

                            return v21
                        end
                        function Parry()
                            if _LocalPlayer.Character then
                                local _ParryAttempt = game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('ParryAttempt')
                                local v26 = _CurrentCamera:WorldToScreenPoint(_LocalPlayer.Character.HumanoidRootPart.Position)
                                local v27 = {
                                    0.5,
                                    _Workspace.CurrentCamera.CFrame,
                                    PlayerPoints(),
                                    {
                                        v26.X,
                                        v26.Y,
                                    },
                                }

                                _ParryAttempt:FireServer(unpack(v27))
                            end
                        end

                        local u28 = false
                        local u29 = nil
                        local u30 = nil

                        function Anticipate(p31, p32)
                            if not u28 then
                                if u29 and (u30 and u30 == p32) then
                                    local v33 = p31 - u29

                                    if -35 <= v33 and (v33 <= 35 and (v33 >= 35 or v33 <= -35)) then
                                        return true
                                    end
                                end

                                u29 = p31
                                u30 = p32
                            end
                        end
                        function calculateProjectileTime(p34, p35, p36)
                            return (p35 - p34).Magnitude / p36.Magnitude
                        end
                        function calculateDistance(p37, p38)
                            return math.abs((p37 - p38).Magnitude)
                        end
                        function canObjectParry(p39, p40, p41, p42)
                            local v43 = calculateProjectileTime(p39, p40, p41)
                            local v44 = calculateDistance(p39 + p41 * v43, p40 + p42 * v43)
                            local v45 = Anticipate(v43, p40)
                            local v46 = {}

                            if v45 then
                                v45 = v44 <= 75
                            end

                            __set_list(v46, 1, {
                                v45,
                                35 <= v44 and (v44 <= 50 and v43 <= 0.3),
                                50 <= v44 and (v44 <= 75 and (0.3 <= v43 and v43 <= 0.75)),
                                v44 <= 35 and v43 <= 0.3,
                                v44 <= 12.5 and (0.3 <= v43 and v43 <= 0.75),
                                v44 <= 0.025 and v43 <= 0.75,
                                75 <= v44 and (v44 <= 100 and v43 <= 0.3),
                            })

                            local v47, v48, v49 = pairs(v46)
                            local v50 = nil

                            while true do
                                local v51

                                v49, v51 = v47(v48, v49)

                                if v49 == nil then
                                    break
                                end
                                if v51 == true then
                                    v50 = true
                                end
                            end

                            return v50
                        end
                        function chooseNewFocusedBall()
                            local v52 = _Workspace.Balls:GetChildren()
                            local v53, v54, v55 = ipairs(v52)

                            while true do
                                local v56

                                v55, v56 = v53(v54, v55)

                                if v55 == nil then
                                    break
                                end
                                if v56:GetAttribute('realBall') ~= nil and v56:GetAttribute('realBall') == true then
                                    focusedBall = v56

                                    break
                                end
                                if v56:GetAttribute('target') ~= nil then
                                    focusedBall = v56

                                    break
                                end
                            end

                            return focusedBall
                        end
                        function foreach(_)
                            local u57 = chooseNewFocusedBall()

                            if u57 and not u28 then
                                local v58, v59, v60 = pairs(Signal)

                                while true do
                                    local v61

                                    v60, v61 = v58(v59, v60)

                                    if v60 == nil then
                                        break
                                    end

                                    table.remove(Signal, v60)
                                    v61:Disconnect()
                                end

                                local function v66(_)
                                    local u62 = os.clock()
                                    local _Character2 = _LocalPlayer.Character

                                    if _Character2 then
                                        _Character2 = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
                                    end

                                    local v64 = _Players:FindFirstChild(u57:GetAttribute('target'))

                                    if u57 and (u57:FindFirstChild('zoomies') and (u57:GetAttribute('target') == _LocalPlayer.Name and (_Character2 and not u28))) then
                                        calculateProjectileTime(u57.Position, _Character2.Position, u57.Velocity)
                                        calculateDistance(u57.Position, _Character2.Position)

                                        if canObjectParry(u57.Position, _Character2.Position, u57.Velocity, _Character2.Velocity) then
                                            Parry()

                                            u29 = nil
                                            u28 = true

                                            local u65 = nil

                                            u65 = _RunService.Stepped:Connect(function()
                                                if u57:GetAttribute('target') ~= _LocalPlayer.Name or (os.clock() - u62 >= 1.25 or not u57) or not _Workspace.Alive:FindFirstChild(_LocalPlayer.Name) then
                                                    u28 = false

                                                    u65:Disconnect()
                                                end
                                            end)
                                            u57.Velocity = u57.Velocity * (1 + u15)
                                            u16 = u16 + 1
                                        end
                                    elseif u57 and (u57:FindFirstChild('zoomies') and (u57:GetAttribute('target') ~= _LocalPlayer.Name and _Character2)) then
                                        LastPlayer = v64
                                    end
                                end

                                Signal[#Signal + 1] = _RunService.Stepped:Connect(v66)
                            end
                        end
                        function Init()
                            u10.ChildAdded:Connect(foreach)

                            local v67 = u10
                            local v68, v69, v70 = pairs(v67:GetChildren())

                            while true do
                                local v71

                                v70, v71 = v68(v69, v70)

                                if v70 == nil then
                                    break
                                end

                                foreach(v71)
                            end
                        end

                        Init()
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
v12.Main:AddButton({
    Title = 'Auto Spam',
    Description = 'Auto Spams when is inside the spam range.',
    Callback = function()
        u11:Dialog({
            Title = 'Auto Spam',
            Content = 'Execute Script?',
            Buttons = {
                {
                    Title = 'Confirm',
                    Callback = function()
                        local function u72()
                            return game.Players.LocalPlayer
                        end
                        local function u74()
                            local _Character3 = u72().Character

                            if _Character3 then
                                return _Character3
                            end
                        end
                        local function u76()
                            local _HumanoidRootPart = u74():FindFirstChild('HumanoidRootPart')

                            if _HumanoidRootPart then
                                return _HumanoidRootPart
                            end
                        end
                        local function u85()
                            local u77 = 0.001

                            task.spawn(function()
                                local _LocalPlayer2 = game.Players.LocalPlayer

                                if _Workspace.Alive:FindFirstChild(_LocalPlayer2.Name) then
                                    local v79, v80, v81 = pairs(_Workspace:WaitForChild('Alive', 10):GetChildren())
                                    local v82 = 0

                                    while true do
                                        local v83

                                        v81, v83 = v79(v80, v81)

                                        if v81 == nil then
                                            break
                                        end

                                        v82 = v82 + 1
                                    end

                                    if v82 > 1 then
                                        local v84 = {
                                            u77,
                                            CFrame.new(-254, 112, -119) * CFrame.Angles(-2, 0, 2),
                                            {
                                                ['2617721424'] = Vector3.new(-273, -724, -20),
                                            },
                                            {910, 154},
                                        }

                                        for _ = 1, 5 do
                                            game:GetService('ReplicatedStorage').Remotes.ParryAttempt:FireServer(unpack(v84))
                                        end
                                    end
                                end
                            end)
                        end
                        local function u92()
                            local v86 = _Workspace:WaitForChild('Alive', 20):GetChildren()
                            local v87, v88, v89 = pairs(v86)
                            local v90 = 0

                            while true do
                                local v91

                                v89, v91 = v87(v88, v89)

                                if v89 == nil then
                                    break
                                end
                                if v91 and (v91:FindFirstChild('Humanoid') and v91.Humanoid.Health > 50) then
                                    v90 = v90 + 1
                                end
                            end

                            return v90
                        end
                        local function u103()
                            local v93 = _Workspace:WaitForChild('Alive'):GetChildren()
                            local _huge = math.huge
                            local _LocalPlayer3 = game.Players.LocalPlayer
                            local _HumanoidRootPart2 = _LocalPlayer3.Character:FindFirstChild('HumanoidRootPart')
                            local v97, v98, v99 = pairs(v93)
                            local v100 = nil

                            while true do
                                local v101

                                v99, v101 = v97(v98, v99)

                                if v99 == nil then
                                    break
                                end
                                if v101.Name ~= _LocalPlayer3.Name and (_HumanoidRootPart2 and (v101:FindFirstChild('HumanoidRootPart') and (v101:FindFirstChild('Humanoid') and v101.Humanoid.Health > 50))) then
                                    local _Magnitude = (v101.HumanoidRootPart.Position - _HumanoidRootPart2.Position).Magnitude

                                    if _Magnitude <= _huge then
                                        v100 = v101
                                        _huge = _Magnitude
                                    end
                                end
                            end

                            return v100
                        end

                        task.spawn(function()
                            while task.wait() do
                                if getgenv().SpamClickA then
                                    u85()
                                end
                            end
                        end)

                        local function v124()
                            local _Balls = _Workspace:WaitForChild('Balls', 20)

                            Vector3.new()
                            tick()

                            local v105 = _Balls
                            local u106 = ''
                            local u107 = 0
                            local u108 = 0
                            local u109 = 0

                            task.spawn(function()
                                local v110 = tick()
                                local v111 = Vector3.new()

                                while getgenv().DetectSpam do
                                    task.wait()

                                    local v112 = u76()
                                    local _Part = _Balls:FindFirstChildOfClass('Part')

                                    if v112 and _Part then
                                        u109 = (v112.Position - _Part.Position).Magnitude
                                        u108 = (v111 - _Part.Position).Magnitude

                                        if tick() - v110 >= 0.016666666666666666 then
                                            v110 = tick()
                                            v111 = _Part.Position
                                        end
                                    end
                                end
                            end)

                            local u114 = _Balls

                            while getgenv().DetectSpam do
                                task.wait()

                                local _Part2 = u114:FindFirstChildOfClass('Part')
                                local u116 = u76()
                                local u117 = u103()

                                if not _Part2 then
                                    getgenv().SpamClickA = false
                                end
                                if _Part2 and (_Part2:GetAttribute('realBall') and v105 ~= _Part2) then
                                    _Part2.Changed:Connect(function()
                                        task.wait()

                                        local _Part3 = u114:FindFirstChildOfClass('Part')

                                        if _Part3 then
                                            u106 = _Part3:GetAttribute('target')

                                            if u117 and u106 == u117.Name or u72() and u106 == u72().Name then
                                                u107 = u107 + 1
                                            else
                                                u107 = 0
                                            end

                                            local v119 = u117

                                            if v119 then
                                                v119 = u117:FindFirstChild('HumanoidRootPart')
                                            end

                                            local v120 = u117

                                            if v120 then
                                                v120 = u117:FindFirstChild('Highlight')
                                            end

                                            local v121 = u74()

                                            if v121 then
                                                v121 = u74():FindFirstChild('Highlight')
                                            end
                                            if u116 and (v120 and v119) or u116 and (v121 and v119) then
                                                local _Magnitude2 = (u117.HumanoidRootPart.Position - u116.Position).Magnitude
                                                local _Magnitude3 = (_Part3.Position - u116.Position).Magnitude

                                                if u92() >= 3 then
                                                    if _Magnitude2 <= 40 and (_Magnitude3 <= 45 and u107 >= 3) then
                                                        getgenv().SpamClickA = true
                                                    else
                                                        getgenv().SpamClickA = false
                                                    end
                                                elseif _Magnitude2 <= 40 and (_Magnitude3 <= 45 and u107 >= 2) then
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
                                    _Part2 = v105
                                end

                                v105 = _Part2
                            end
                        end

                        getgenv().DetectSpam = true

                        v124()

                        while true do
                            v124()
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
v12.Main:AddButton({
    Title = 'Auto Spam 2',
    Description = 'Recommended Auto Spam Script for Emulator Users.',
    Callback = function()
        u11:Dialog({
            Title = 'Auto Spam [Emulators]',
            Content = 'Execute Script?',
            Buttons = {
                {
                    Title = 'Confirm',
                    Callback = function()
                        local function u125()
                            return game.Players.LocalPlayer
                        end
                        local function u127()
                            local _Character4 = u125().Character

                            if _Character4 then
                                return _Character4
                            end
                        end
                        local function u129()
                            local _HumanoidRootPart3 = u127():FindFirstChild('HumanoidRootPart')

                            if _HumanoidRootPart3 then
                                return _HumanoidRootPart3
                            end
                        end
                        local function u136()
                            local v130 = _Workspace:WaitForChild('Alive', 20):GetChildren()
                            local v131, v132, v133 = pairs(v130)
                            local v134 = 0

                            while true do
                                local v135

                                v133, v135 = v131(v132, v133)

                                if v133 == nil then
                                    break
                                end
                                if v135 and (v135:FindFirstChild('Humanoid') and v135.Humanoid.Health > 50) then
                                    v134 = v134 + 1
                                end
                            end

                            return v134
                        end
                        local function u147()
                            local v137 = _Workspace:WaitForChild('Alive'):GetChildren()
                            local _huge2 = math.huge
                            local _LocalPlayer4 = game.Players.LocalPlayer
                            local _HumanoidRootPart4 = _LocalPlayer4.Character:FindFirstChild('HumanoidRootPart')
                            local v141, v142, v143 = pairs(v137)
                            local v144 = nil

                            while true do
                                local v145

                                v143, v145 = v141(v142, v143)

                                if v143 == nil then
                                    break
                                end
                                if v145.Name ~= _LocalPlayer4.Name and (_HumanoidRootPart4 and (v145:FindFirstChild('HumanoidRootPart') and (v145:FindFirstChild('Humanoid') and v145.Humanoid.Health > 50))) then
                                    local _Magnitude4 = (v145.HumanoidRootPart.Position - _HumanoidRootPart4.Position).Magnitude

                                    if _Magnitude4 <= _huge2 then
                                        v144 = v145
                                        _huge2 = _Magnitude4
                                    end
                                end
                            end

                            return v144
                        end
                        local function u155()
                            task.spawn(function()
                                local _LocalPlayer5 = game.Players.LocalPlayer

                                if _Workspace.Alive:FindFirstChild(_LocalPlayer5.Name) then
                                    local v149, v150, v151 = pairs(_Workspace:WaitForChild('Alive', 10):GetChildren())
                                    local v152 = 0

                                    while true do
                                        local v153

                                        v151, v153 = v149(v150, v151)

                                        if v151 == nil then
                                            break
                                        end

                                        v152 = v152 + 1
                                    end

                                    if v152 > 1 then
                                        local v154 = {
                                            1.5,
                                            CFrame.new(-254, 112, -119) * CFrame.Angles(-2, 0, 2),
                                            {
                                                ['2617721424'] = Vector3.new(-273, -724, -20),
                                            },
                                            {910, 154},
                                        }

                                        game:GetService('ReplicatedStorage').Remotes.ParryAttempt:FireServer(unpack(v154))
                                    end
                                end
                            end)
                        end

                        task.spawn(function()
                            while task.wait() do
                                if getgenv().SpamClickA then
                                    u155()
                                end
                            end
                        end)

                        local function v176()
                            local _Balls2 = _Workspace:WaitForChild('Balls', 20)

                            Vector3.new()
                            tick()

                            local v157 = _Balls2
                            local u158 = ''
                            local u159 = 0
                            local u160 = 0
                            local u161 = 0

                            task.spawn(function()
                                local v162 = tick()
                                local v163 = Vector3.new()

                                while getgenv().DetectSpam do
                                    task.wait()

                                    local v164 = u129()
                                    local _Part4 = _Balls2:FindFirstChildOfClass('Part')

                                    if v164 and _Part4 then
                                        u161 = (v164.Position - _Part4.Position).Magnitude
                                        u160 = (v163 - _Part4.Position).Magnitude

                                        if tick() - v162 >= 0.016666666666666666 then
                                            v162 = tick()
                                            v163 = _Part4.Position
                                        end
                                    end
                                end
                            end)

                            local u166 = _Balls2

                            while getgenv().DetectSpam do
                                task.wait()

                                local _Part5 = u166:FindFirstChildOfClass('Part')
                                local u168 = u129()
                                local u169 = u147()

                                if not _Part5 then
                                    getgenv().SpamClickA = false
                                end
                                if _Part5 and (_Part5:GetAttribute('realBall') and v157 ~= _Part5) then
                                    _Part5.Changed:Connect(function()
                                        task.wait()

                                        local _Part6 = u166:FindFirstChildOfClass('Part')

                                        if _Part6 then
                                            u158 = _Part6:GetAttribute('target')

                                            if u169 and u158 == u169.Name or u125() and u158 == u125().Name then
                                                u159 = u159 + 1
                                            else
                                                u159 = 0
                                            end

                                            local v171 = u169

                                            if v171 then
                                                v171 = u169:FindFirstChild('HumanoidRootPart')
                                            end

                                            local v172 = u169

                                            if v172 then
                                                v172 = u169:FindFirstChild('Highlight')
                                            end

                                            local v173 = u127()

                                            if v173 then
                                                v173 = u127():FindFirstChild('Highlight')
                                            end
                                            if u168 and (v172 and v171) or u168 and (v173 and v171) then
                                                local _Magnitude5 = (u169.HumanoidRootPart.Position - u168.Position).Magnitude
                                                local _Magnitude6 = (_Part6.Position - u168.Position).Magnitude

                                                if u136() >= 3 then
                                                    if _Magnitude5 <= 30 and (_Magnitude6 <= 35 and u159 >= 3) then
                                                        getgenv().SpamClickA = true
                                                    else
                                                        getgenv().SpamClickA = false
                                                    end
                                                elseif _Magnitude5 <= 30 and (_Magnitude6 <= 35 and u159 >= 2) then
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
                                    _Part5 = v157
                                end

                                v157 = _Part5
                            end
                        end

                        getgenv().DetectSpam = true

                        v176()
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
v12.Main:AddButton({
    Title = 'Manual Spam',
    Description = 'Creates a button that automatically parries when turned on.',
    Callback = function()
        u11:Dialog({
            Title = 'Manual Spam',
            Content = 'Execute Script?',
            Buttons = {
                {
                    Title = 'Confirm',
                    Callback = function()
                        local u177 = 50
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

                        local v183 = (_TextLabel.Position.Y.Offset + _TextLabel.Size.Y.Offset + _TextLabel2.Position.Y.Offset) / 2

                        _TextButton.Position = UDim2.new(0.5, -_TextButton.Size.X.Offset / 2, 0.5, v183 - _TextButton.Size.Y.Offset / 2)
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

                        local u184 = false
                        local u185 = false

                        local function u187()
                            while u185 do
                                for _ = 1, u177 do
                                    local v186 = {
                                        1.5,
                                        CFrame.new(-254, 112, -119) * CFrame.Angles(-2, 0, 2),
                                        {
                                            ['2617721424'] = Vector3.new(-273, -724, -20),
                                        },
                                        {910, 154},
                                    }

                                    game:GetService('ReplicatedStorage').Remotes.ParryAttempt:FireServer(unpack(v186))
                                    task.wait()
                                end
                            end
                        end
                        local function v188()
                            u184 = not u184
                            _TextButton.Text = u184 and 'Stop' or 'Run'

                            if u184 then
                                u185 = true

                                u187()
                            else
                                u185 = false
                            end
                        end

                        _TextButton.MouseButton1Click:Connect(v188)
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
v12.Main:AddButton({
    Title = 'View Parry Area',
    Description = 'Shows the Parry Range',
    Callback = function()
        u11:Dialog({
            Title = 'View Parry Area',
            Content = 'Execute Script?',
            Buttons = {
                {
                    Title = 'Confirm',
                    Callback = function()
                        local u189 = 20
                        local v190 = 10
                        local _LocalPlayer6 = _Players.LocalPlayer
                        local u192 = _LocalPlayer6.Character or _LocalPlayer6.CharacterAdded:Wait()
                        local v193 = u192
                        local u194 = u192.WaitForChild(v193, 'HumanoidRootPart')
                        local _Balls3 = Workspace:WaitForChild('Balls')
                        local _Part7 = Instance.new('Part')

                        _Part7.Name = 'ParryRange'
                        _Part7.Material = Enum.Material.ForceField
                        _Part7.Anchored = true
                        _Part7.CanCollide = false
                        _Part7.CastShadow = false
                        _Part7.Shape = Enum.PartType.Ball
                        _Part7.Size = Vector3.new(v190, v190, v190)
                        _Part7.Parent = u192

                        local function u197()
                            _Part7.Position = u194.Position
                        end
                        local function u198()
                            if u192:FindFirstChild('Highlight') then
                                _Part7.BrickColor = BrickColor.new('Really red')
                            else
                                _Part7.BrickColor = BrickColor.new('Bright yellow')
                            end
                        end
                        local function u208()
                            local v199 = Vector3.new(0, 0, 0)
                            local v200 = _Balls3
                            local v201, v202, v203 = ipairs(v200:GetDescendants())
                            local v204 = 0

                            while true do
                                local v205

                                v203, v205 = v201(v202, v203)

                                if v203 == nil then
                                    break
                                end
                                if v205:IsA('BasePart') then
                                    v199 = v199 + v205.Position
                                    v204 = v204 + 1
                                end
                            end

                            if v204 > 0 then
                                local _Magnitude7 = (v199 / v204 - u194.Position).Magnitude
                                local v207 = math.min(_Magnitude7 / 2, u189)

                                _Part7.Size = Vector3.new(v207 * 2, v207 * 2, v207 * 2)
                            end
                        end
                        local function v209()
                            u197()
                            u198()
                            u208()
                        end

                        game:GetService('RunService').RenderStepped:Connect(v209)

                        local function u211(p210)
                            u192 = p210
                            u194 = p210:WaitForChild('HumanoidRootPart')
                            _Part7.Parent = p210
                        end
                        local function v212()
                            if _LocalPlayer6.Character then
                                u211(_LocalPlayer6.Character)
                            end
                        end

                        _LocalPlayer6.CharacterAdded:Connect(u211)
                        _Players.PlayerRespawned:Connect(v212)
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
v12.Main:AddButton({
    Title = 'Auto Farm',
    Description = 'Only use this button when you wanted to afk for a long time, requires rejoining to  stop.',
    Callback = function()
        u11:Dialog({
            Title = 'Auto Farm',
            Content = 'Are you sure you wanna execute this script? This could not be turned off once executed.',
            Buttons = {
                {
                    Title = 'Confirm',
                    Callback = function()
                        local _Players2 = game:GetService('Players')
                        local _TweenService = game:GetService('TweenService')
                        local _RunService2 = game:GetService('RunService')
                        local u216 = 15

                        local function u220()
                            local v217 = math.random() * u216 - u216 / 2
                            local v218 = math.random() * u216 - u216 / 2
                            local v219 = math.random() * u216 - u216 / 2

                            return Vector3.new(v217, v218, v219)
                        end
                        local function v230(p221)
                            local _HumanoidRootPart5 = p221:WaitForChild('HumanoidRootPart')
                            local _Balls4 = _Workspace:WaitForChild('Balls')

                            local function v227(p224)
                                if p224:IsA('BasePart') then
                                    local v225 = p224.Position + u220()
                                    local v226 = TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)

                                    _TweenService:Create(_HumanoidRootPart5, v226, {
                                        CFrame = CFrame.new(v225),
                                    }):Play()
                                    wait(v226.Time)
                                    _RunService2.RenderStepped:Connect(function()
                                        if _HumanoidRootPart5:IsDescendantOf(game) and (p224 and p224.Parent == _Balls4) then
                                            _HumanoidRootPart5.CFrame = CFrame.new(p224.Position + u220())
                                        end
                                    end)
                                end
                            end

                            _Balls4.ChildAdded:Connect(v227)

                            local v228 = _Balls4
                            local v229 = _Balls4.FindFirstChildOfClass(v228, 'BasePart')

                            if v229 then
                                v227(v229)
                            end
                        end

                        _Players2.LocalPlayer.CharacterAdded:Connect(v230)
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
v2:SetLibrary(v1)
v3:SetLibrary(v1)
v2:IgnoreThemeSettings()
v2:SetIgnoreIndexes({})
v3:SetFolder('FluentScriptHub')
v2:SetFolder('FluentScriptHub/specific-game')
v3:BuildInterfaceSection(v12.Settings)
v2:BuildConfigSection(v12.Settings)

local v231 = u11

u11.SelectTab(v231, 1)
v1:Notify({
    Title = 'Project Dawn',
    Content = 'The script has been loaded.',
    Duration = 8,
})
v2:LoadAutoloadConfig()
