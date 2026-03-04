
if game:GetService('CoreGui'):FindFirstChild('ToraScript') then
    game:GetService('CoreGui').ToraScript:Destroy()
end

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/liebertsx/Tora-Library/main/src/librarynew', true))()
local _DeadRails = v1:CreateWindow('Dead Rails')

_DeadRails:AddButton({
    text = 'TP to End',
    flag = 'END',
    callback = function()
        local v3 = CFrame.new(-428.745911, 28.0728378, -49040.9062)
        local _Character = game.Players.LocalPlayer.Character
        local _Humanoid = _Character:WaitForChild('Humanoid')
        local _HumanoidRootPart = _Character:WaitForChild('HumanoidRootPart')

        while not _Humanoid.Sit do
            _HumanoidRootPart.CFrame = v3

            task.wait()
        end
    end,
})
_DeadRails:AddToggle({
    text = 'Gun Aura (Kill Mobs)',
    flag = 'toggle',
    state = false,
    callback = function(p7)
        _G.Gun = p7

        print('Gun: ', p7)

        if p7 then
            Gun()
        end
    end,
})

function Gun()
    spawn(function()
        _G.Gun = true

        while _G.Gun do
            wait()
            pcall(function()
                local _LocalPlayer = game:GetService('Players').LocalPlayer;

                (function()
                    local _huge = math.huge
                    local v10, v11, v12 = ipairs(workspace:GetDescendants())
                    local v13 = nil

                    while true do
                        local v14

                        v12, v14 = v10(v11, v12)

                        if v12 == nil then
                            break
                        end
                        if v14.Name == 'HumanoidRootPart' and v14.Parent:GetAttribute('EntityName') or v14.Name == 'HumanoidRootPart' and v14.Parent:GetAttribute('Bounty') then
                            local _Humanoid2 = v14.Parent:FindFirstChild('Humanoid')

                            if _Humanoid2 and _Humanoid2.Health > 0 then
                                local v16 = _LocalPlayer:DistanceFromCharacter(v14.Position)

                                if v16 < _huge then
                                    v13 = v14
                                    _huge = v16
                                end
                            end
                        end
                    end

                    if v13 then
                        local v17 = {
                            workspace:GetServerTimeNow(),
                            _LocalPlayer.Character:FindFirstChildOfClass('Tool'),
                            v13.CFrame * CFrame.Angles(-1.794655442237854, 0.22748638689517975, 2.360928773880005),
                            {
                                ['4'] = v13.Parent:FindFirstChild('Humanoid'),
                                ['2'] = v13.Parent:FindFirstChild('Humanoid'),
                            },
                        }

                        game:GetService('ReplicatedStorage').Remotes.Weapon.Shoot:FireServer(unpack(v17))

                        local v18 = {
                            workspace:GetServerTimeNow(),
                            _LocalPlayer.Character:FindFirstChildOfClass('Tool'),
                        }

                        game:GetService('ReplicatedStorage').Remotes.Weapon.Reload:FireServer(unpack(v18))
                    end

                    return v13
                end)()
                wait(0.2)
            end)
        end
    end)
end

_DeadRails:AddToggle({
    text = 'Collect Bond & Ammo',
    flag = 'toggle',
    state = false,
    callback = function(p19)
        _G.Collect = p19

        print('Collect: ', p19)

        if p19 then
            Collect()
        end
    end,
})

function Collect()
    spawn(function()
        _G.Collect = true

        while _G.Collect do
            wait()
            pcall(function()
                local v20, v21, v22 = pairs(workspace.RuntimeItems:GetChildren())

                while true do
                    local v23

                    v22, v23 = v20(v21, v22)

                    if v22 == nil then
                        break
                    end
                    if v23:GetAttribute('ActivateText') == 'Collect Bond' or v23:GetAttribute('ActivateText') == 'Collect' then
                        game:GetService('ReplicatedStorage').Shared.Network.RemotePromise.Remotes.C_ActivateObject:FireServer(unpack({v23}))
                    end
                end

                wait(1)
            end)
        end
    end)
end

_DeadRails:AddButton({
    text = 'TP to Castle',
    flag = 'button',
    callback = function()
        local v24 = tick()
        local v25 = CFrame.new(248, 24, -9059)

        while tick() - v24 < 1 do
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v25

            task.wait()
        end

        local v26 = tick()
        local v27 = CFrame.new(workspace.RuntimeItems.MaximGun.VehicleSeat.Position)

        while tick() - v26 < 3 do
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v27
            workspace.RuntimeItems.MaximGun.VehicleSeat.Disabled = false

            task.wait()
        end
    end,
})
_DeadRails:AddButton({
    text = 'TP to TeslaLab',
    flag = 'button',
    callback = function()
        local v40, _ = pcall(function()
            local v28 = tick()
            local v29 = CFrame.new(workspace.TeslaLab.Generator.Generator.Position)

            while tick() - v28 < 1 do
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v29

                task.wait()
            end

            local _Position = workspace.TeslaLab.Generator.Generator.Position
            local _huge2 = math.huge
            local v32, v33, v34 = pairs(workspace:GetDescendants())
            local v35 = nil

            while true do
                local v36

                v34, v36 = v32(v33, v34)

                if v34 == nil then
                    break
                end
                if v36:IsA('Seat') then
                    local _Magnitude = (v36.Position - _Position).Magnitude

                    if _Magnitude < _huge2 then
                        v35 = v36
                        _huge2 = _Magnitude
                    end
                end
            end

            local v38 = v35 and v35.CFrame or CFrame.new()
            local v39 = tick()

            while tick() - v39 < 3 do
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v38
                workspace.RuntimeItems.Chair.Seat.Disabled = false

                task.wait()
            end
        end)

        if not v40 then
            local _Players = game:GetService('Players')
            local _TweenService = game:GetService('TweenService')
            local _LocalPlayer2 = _Players.LocalPlayer
            local v44 = _LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()
            local _HumanoidRootPart2 = v44:WaitForChild('HumanoidRootPart')
            local _Humanoid3 = v44:WaitForChild('Humanoid')
            local v47 = CFrame.new(-424, 30, -49041)
            local u48 = _TweenService:Create(_HumanoidRootPart2, TweenInfo.new(50, Enum.EasingStyle.Linear), {CFrame = v47})
            local u49 = true

            _HumanoidRootPart2.CFrame = CFrame.new(56, 3, 29760)

            local v50 = u48

            u48.Play(v50)
            task.spawn(function()
                while u49 do
                    local _RuntimeItems = workspace:FindFirstChild('RuntimeItems')

                    if _RuntimeItems then
                        _RuntimeItems = workspace.RuntimeItems:FindFirstChild('BrainJar', true)
                    end

                    local v52, v53, v54 = pairs(workspace.RuntimeItems:GetDescendants())
                    local v55 = false

                    while true do
                        local v56

                        v54, v56 = v52(v53, v54)

                        if v54 == nil then
                            break
                        end
                        if v56.Name == 'Jar' then
                            v55 = true

                            break
                        end
                    end

                    if v55 and (_RuntimeItems and _RuntimeItems:FindFirstChild('Brain')) and _RuntimeItems.Brain:FindFirstChild('Jar') then
                        u48:Cancel()

                        u49 = false

                        local _Position2 = _RuntimeItems.Brain.Jar.Position
                        local _huge3 = math.huge
                        local v59, v60, v61 = pairs(workspace.RuntimeItems:GetDescendants())
                        local v62 = nil

                        while true do
                            local v63

                            v61, v63 = v59(v60, v61)

                            if v61 == nil then
                                break
                            end
                            if v63:IsA('Seat') then
                                local _Magnitude2 = (v63.Position - _Position2).Magnitude

                                if _Magnitude2 < _huge3 then
                                    v62 = v63
                                    _huge3 = _Magnitude2
                                end
                            end
                        end

                        if not v62 then
                            break
                        end

                        local v65 = CFrame.new(v62.Position)
                        local v66 = tick()

                        while tick() - v66 < 3 do
                            _HumanoidRootPart2.CFrame = v65
                            v62.Disabled = false

                            task.wait()
                        end

                        task.wait()

                        if _Humanoid3.Sit == true then
                            break
                        end
                    end

                    task.wait(0.2)
                end
            end)
        end
    end,
})
_DeadRails:AddButton({
    text = 'TP to Sterling',
    flag = 'button',
    callback = function()
        local _Players2 = game:GetService('Players')
        local _TweenService2 = game:GetService('TweenService')
        local _LocalPlayer3 = _Players2.LocalPlayer
        local v70 = _LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait()
        local _HumanoidRootPart3 = v70:WaitForChild('HumanoidRootPart')
        local _Humanoid4 = v70:WaitForChild('Humanoid')
        local v73 = CFrame.new(-424, 30, -49041)
        local u74 = _TweenService2:Create(_HumanoidRootPart3, TweenInfo.new(40, Enum.EasingStyle.Linear), {CFrame = v73})
        local u75 = true

        _HumanoidRootPart3.CFrame = CFrame.new(56, 3, 29760)

        local v76 = u74

        u74.Play(v76)
        task.spawn(function()
            while u75 do
                local _Sterling = workspace:FindFirstChild('Sterling')

                if _Sterling then
                    local _Town = _Sterling:FindFirstChild('Town')
                    local v79 = _Town and _Town:FindFirstChild('Road')

                    if v79 then
                        u74:Cancel()

                        u75 = false

                        local v80 = tick()
                        local v81 = v79.CFrame * CFrame.new(0, 5, 0)

                        while tick() - v80 < 2 do
                            _HumanoidRootPart3.CFrame = v81

                            task.wait()
                        end

                        wait(0.2)

                        workspace.RuntimeItems.Chair.Seat.CFrame = _HumanoidRootPart3.CFrame * CFrame.new(0, 5, 0)

                        while tick() - v80 < 5 do
                            _HumanoidRootPart3.CFrame = v81
                            workspace.RuntimeItems.Chair.Seat.Disabled = false
                            workspace.RuntimeItems.Chair.Seat.CFrame = _HumanoidRootPart3.CFrame * CFrame.new(0, -1, 0)

                            task.wait()
                        end

                        task.wait()

                        if _Humanoid4.Sit == true then
                            break
                        end
                    end
                end

                task.wait(0.2)
            end
        end)
    end,
})
_DeadRails:AddButton({
    text = 'TP to Fort',
    flag = 'button',
    callback = function()
        local _Players3 = game:GetService('Players')
        local _TweenService3 = game:GetService('TweenService')
        local _LocalPlayer4 = _Players3.LocalPlayer
        local v85 = _LocalPlayer4.Character or _LocalPlayer4.CharacterAdded:Wait()
        local _HumanoidRootPart4 = v85:WaitForChild('HumanoidRootPart')
        local _Humanoid5 = v85:WaitForChild('Humanoid')
        local v88 = CFrame.new(-424, 30, -49041)
        local u89 = _TweenService3:Create(_HumanoidRootPart4, TweenInfo.new(50, Enum.EasingStyle.Linear), {CFrame = v88})
        local u90 = true

        _HumanoidRootPart4.CFrame = CFrame.new(56, 3, 29760)

        local v91 = u89

        u89.Play(v91)
        task.spawn(function()
            while u90 do
                local _RuntimeItems2 = workspace:FindFirstChild('RuntimeItems')

                if _RuntimeItems2 then
                    _RuntimeItems2 = workspace.RuntimeItems:FindFirstChild('Cannon')
                end
                if _RuntimeItems2 and _RuntimeItems2:FindFirstChild('VehicleSeat') then
                    u89:Cancel()

                    u90 = false

                    local _VehicleSeat = _RuntimeItems2.VehicleSeat
                    local v94 = tick()
                    local v95 = CFrame.new(_VehicleSeat.Position)

                    while tick() - v94 < 3 do
                        _HumanoidRootPart4.CFrame = v95
                        _VehicleSeat.Disabled = false

                        task.wait()
                    end

                    repeat
                        task.wait()
                    until _Humanoid5.Sit == true

                    break
                end

                task.wait(0.2)
            end
        end)
    end,
})
_DeadRails:AddBox({
    text = 'Countdown',
    flag = 'box',
    value = 'Set Speed',
    callback = function(_) end,
})
_DeadRails:AddLabel({
    text = 'YouTube: Tora IsMe',
})

local _Main = v1:CreateWindow('Main')

_Main:AddButton({
    text = 'TP to Train',
    flag = 'Train',
    callback = function()
        local _Character2 = game.Players.LocalPlayer.Character
        local _Humanoid6 = _Character2:WaitForChild('Humanoid')
        local _HumanoidRootPart5 = _Character2:WaitForChild('HumanoidRootPart')
        local v100, v101, v102 = pairs(workspace:GetChildren())

        while true do
            local v103

            v102, v103 = v100(v101, v102)

            if v102 == nil then
                break
            end
            if v103:IsA('Model') and v103:GetAttribute('serverEntityId') then
                local v104, v105, v106 = pairs(v103:GetDescendants())

                while true do
                    local v107

                    v106, v107 = v104(v105, v106)

                    if v106 == nil then
                        break
                    end
                    if v107.Name == 'VehicleSeat' then
                        local v108 = CFrame.new(v107.Position)

                        while not _Humanoid6.Sit do
                            _HumanoidRootPart5.CFrame = v108

                            task.wait()
                        end
                    end
                end
            end
        end
    end,
})

local u109 = {}

game:GetService('RunService')

local function u114(p110, p111)
    if _G.Items and not u109[p110] then
        local _BillboardGui = Instance.new('BillboardGui')

        _BillboardGui.Name = 'ESP'
        _BillboardGui.Adornee = p110
        _BillboardGui.Size = UDim2.new(0, 100, 0, 30)
        _BillboardGui.StudsOffset = Vector3.new(0, 2, 0)
        _BillboardGui.AlwaysOnTop = true

        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.Parent = _BillboardGui
        _TextLabel.Size = UDim2.new(1, 0, 1, 0)
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.Text = p111
        _TextLabel.TextColor3 = Color3.fromRGB(204, 255, 204)
        _TextLabel.TextStrokeTransparency = 0
        _TextLabel.Font = Enum.Font.SourceSansBold
        _TextLabel.TextSize = 16
        _BillboardGui.Parent = game:GetService('CoreGui')
        u109[p110] = _BillboardGui
    end
end
local function u119()
    while task.wait(1) do
        if _G.Items then
            local v115, v116, v117 = pairs(workspace.RuntimeItems:GetChildren())

            while true do
                local v118

                v117, v118 = v115(v116, v117)

                if v117 == nil then
                    break
                end
                if v118:IsA('Model') and v118.PrimaryPart then
                    u114(v118.PrimaryPart, v118.Name)
                elseif v118:IsA('BasePart') then
                    u114(v118, v118.Name)
                end
            end
        end
    end
end
local function u129(p120)
    _G.Items = p120

    if p120 then
        local v121, v122, v123 = pairs(workspace.RuntimeItems:GetChildren())

        while true do
            local v124

            v123, v124 = v121(v122, v123)

            if v123 == nil then
                break
            end
            if v124:IsA('Model') and v124.PrimaryPart then
                u114(v124.PrimaryPart, v124.Name)
            elseif v124:IsA('BasePart') then
                u114(v124, v124.Name)
            end
        end
    else
        local v125, v126, v127 = pairs(u109)

        while true do
            local v128

            v127, v128 = v125(v126, v127)

            if v127 == nil then
                break
            end
            if v128 then
                v128:Destroy()
            end
        end

        u109 = {}
    end
end

_Main:AddToggle({
    text = 'Items ESP',
    flag = 'toggle',
    state = false,
    callback = function(p130)
        u129(p130)

        if p130 then
            task.spawn(u119)
        end
    end,
})

local u131 = {}

game:GetService('RunService')

local function u138()
    local v132, v133, v134 = ipairs(workspace:GetDescendants())

    while true do
        local v135

        v134, v135 = v132(v133, v134)

        if v134 == nil then
            break
        end
        if v135:IsA('BasePart') and v135.Name == 'HumanoidRootPart' then
            local _Parent = v135.Parent

            if (_Parent:GetAttribute('EntityName') or _Parent:GetAttribute('Bounty')) and not u131[_Parent] then
                local _Highlight = Instance.new('Highlight')

                _Highlight.Parent = _Parent
                _Highlight.FillTransparency = 0.3
                _Highlight.FillColor = Color3.fromRGB(255, 0, 0)
                u131[_Parent] = _Highlight
            end
        end
    end
end
local function u144(p139)
    _G.Mobs = p139

    if p139 then
        u138()
    else
        local v140, v141, v142 = pairs(u131)

        while true do
            local v143

            v142, v143 = v140(v141, v142)

            if v142 == nil then
                break
            end
            if v143 then
                v143:Destroy()
            end
        end

        u131 = {}
    end
end
local function u145()
    while task.wait(1) do
        if _G.Mobs then
            u138()
        end
    end
end

_Main:AddToggle({
    text = 'Mobs ESP',
    flag = 'toggle',
    state = false,
    callback = function(p146)
        u144(p146)

        if p146 then
            task.spawn(u145)
        end
    end,
})

local _RunService = game:GetService('RunService')
local _CurrentCamera = workspace.CurrentCamera
local u149 = {}
local u150 = nil

function updateUnicorns()
    local v151, v152, v153 = pairs(u149)

    while true do
        local v154

        v153, v154 = v151(v152, v153)

        if v153 == nil then
            break
        end
        if v154.circle then
            v154.circle:Remove()
        end
        if v154.text then
            v154.text:Remove()
        end
    end

    table.clear(u149)

    local v155, v156, v157 = pairs(workspace:GetDescendants())

    while true do
        local v158

        v157, v158 = v155(v156, v157)

        if v157 == nil then
            break
        end
        if v158.Name == 'Unicorn' and (v158:IsA('Model') and v158:FindFirstChild('HumanoidRootPart')) then
            local _Circle = Drawing.new('Circle')

            _Circle.Color = Color3.fromRGB(255, 0, 0)
            _Circle.Radius = 10
            _Circle.Thickness = 2
            _Circle.Filled = false
            _Circle.Visible = true

            local _Text = Drawing.new('Text')

            _Text.Text = 'Unicorn'
            _Text.Size = 16
            _Text.Color = Color3.fromRGB(255, 255, 255)
            _Text.Center = true
            _Text.Outline = true
            _Text.OutlineColor = Color3.fromRGB(0, 0, 0)
            _Text.Font = 2
            _Text.Visible = true
            u149[#u149 + 1] = {
                model = v158,
                circle = _Circle,
                text = _Text,
            }
        end
    end
end
function startESP()
    updateUnicorns()

    u150 = _RunService.RenderStepped:Connect(function()
        local v161, v162, v163 = ipairs(u149)

        while true do
            local v164

            v163, v164 = v161(v162, v163)

            if v163 == nil then
                break
            end

            local _HumanoidRootPart6 = v164.model:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart6 and (v164.circle and v164.text) then
                local v166, v167 = _CurrentCamera:WorldToViewportPoint(_HumanoidRootPart6.Position)

                if v167 then
                    local v168 = Vector2.new(v166.X, v166.Y)

                    v164.circle.Position = v168
                    v164.circle.Visible = true
                    v164.text.Position = v168 + Vector2.new(0, 15)
                    v164.text.Visible = true
                else
                    v164.circle.Visible = false
                    v164.text.Visible = false
                end
            else
                if v164.circle then
                    v164.circle.Visible = false
                end
                if v164.text then
                    v164.text.Visible = false
                end
            end
        end
    end)

    task.spawn(function()
        while _G.UnicornESP do
            updateUnicorns()
            task.wait(2)
        end
    end)
end
function stopESP()
    if u150 then
        u150:Disconnect()
    end

    local v169, v170, v171 = pairs(u149)

    while true do
        local v172

        v171, v172 = v169(v170, v171)

        if v171 == nil then
            break
        end
        if v172.circle then
            v172.circle:Remove()
        end
        if v172.text then
            v172.text:Remove()
        end
    end

    table.clear(u149)
end

_Main:AddToggle({
    text = 'Unicorn ESP',
    flag = 'UnicornESP',
    state = false,
    callback = function(p173)
        _G.UnicornESP = p173

        print('Unicorn ESP:', p173)

        if p173 then
            startESP()
        else
            stopESP()
        end
    end,
})
_Main:AddButton({
    text = 'UnlockCam',
    flag = 'button',
    callback = function()
        local _LocalPlayer5 = game.Players.LocalPlayer
        local _CurrentCamera2 = workspace.CurrentCamera;

        (function()
            _LocalPlayer5.CameraMode = Enum.CameraMode.Classic
            _LocalPlayer5.CameraMinZoomDistance = 0
            _LocalPlayer5.CameraMaxZoomDistance = 150
            _CurrentCamera2.CameraSubject = _LocalPlayer5.Character.Humanoid
        end)()
    end,
})
_Main:AddButton({
    text = 'FullBright',
    flag = 'button',
    callback = function()
        if not _G.FullBrightExecuted then
            _G.FullBrightEnabled = false

            local v176 = _G
            local v177 = {
                Brightness = game:GetService('Lighting').Brightness,
                ClockTime = game:GetService('Lighting').ClockTime,
                FogEnd = game:GetService('Lighting').FogEnd,
                GlobalShadows = game:GetService('Lighting').GlobalShadows,
                Ambient = game:GetService('Lighting').Ambient,
            }

            v176.NormalLightingSettings = v177

            game:GetService('Lighting'):GetPropertyChangedSignal('Brightness'):Connect(function()
                if game:GetService('Lighting').Brightness ~= 1 and game:GetService('Lighting').Brightness ~= _G.NormalLightingSettings.Brightness then
                    _G.NormalLightingSettings.Brightness = game:GetService('Lighting').Brightness

                    if not _G.FullBrightEnabled then
                        repeat
                            wait()
                        until _G.FullBrightEnabled
                    end

                    game:GetService('Lighting').Brightness = 1
                end
            end)
            game:GetService('Lighting'):GetPropertyChangedSignal('ClockTime'):Connect(function()
                if game:GetService('Lighting').ClockTime ~= 12 and game:GetService('Lighting').ClockTime ~= _G.NormalLightingSettings.ClockTime then
                    _G.NormalLightingSettings.ClockTime = game:GetService('Lighting').ClockTime

                    if not _G.FullBrightEnabled then
                        repeat
                            wait()
                        until _G.FullBrightEnabled
                    end

                    game:GetService('Lighting').ClockTime = 12
                end
            end)
            game:GetService('Lighting'):GetPropertyChangedSignal('FogEnd'):Connect(function()
                if game:GetService('Lighting').FogEnd ~= 786543 and game:GetService('Lighting').FogEnd ~= _G.NormalLightingSettings.FogEnd then
                    _G.NormalLightingSettings.FogEnd = game:GetService('Lighting').FogEnd

                    if not _G.FullBrightEnabled then
                        repeat
                            wait()
                        until _G.FullBrightEnabled
                    end

                    game:GetService('Lighting').FogEnd = 786543
                end
            end)
            game:GetService('Lighting'):GetPropertyChangedSignal('GlobalShadows'):Connect(function()
                if game:GetService('Lighting').GlobalShadows ~= false and game:GetService('Lighting').GlobalShadows ~= _G.NormalLightingSettings.GlobalShadows then
                    _G.NormalLightingSettings.GlobalShadows = game:GetService('Lighting').GlobalShadows

                    if not _G.FullBrightEnabled then
                        repeat
                            wait()
                        until _G.FullBrightEnabled
                    end

                    game:GetService('Lighting').GlobalShadows = false
                end
            end)
            game:GetService('Lighting'):GetPropertyChangedSignal('Ambient'):Connect(function()
                if game:GetService('Lighting').Ambient ~= Color3.fromRGB(178, 178, 178) and game:GetService('Lighting').Ambient ~= _G.NormalLightingSettings.Ambient then
                    _G.NormalLightingSettings.Ambient = game:GetService('Lighting').Ambient

                    if not _G.FullBrightEnabled then
                        repeat
                            wait()
                        until _G.FullBrightEnabled
                    end

                    game:GetService('Lighting').Ambient = Color3.fromRGB(178, 178, 178)
                end
            end)

            game:GetService('Lighting').Brightness = 1
            game:GetService('Lighting').ClockTime = 12
            game:GetService('Lighting').FogEnd = 786543
            game:GetService('Lighting').GlobalShadows = false
            game:GetService('Lighting').Ambient = Color3.fromRGB(178, 178, 178)

            local u178 = true

            spawn(function()
                repeat
                    wait()
                until _G.FullBrightEnabled

                while wait() do
                    if _G.FullBrightEnabled ~= u178 then
                        if _G.FullBrightEnabled then
                            game:GetService('Lighting').Brightness = 1
                            game:GetService('Lighting').ClockTime = 12
                            game:GetService('Lighting').FogEnd = 786543
                            game:GetService('Lighting').GlobalShadows = false
                            game:GetService('Lighting').Ambient = Color3.fromRGB(178, 178, 178)
                        else
                            game:GetService('Lighting').Brightness = _G.NormalLightingSettings.Brightness
                            game:GetService('Lighting').ClockTime = _G.NormalLightingSettings.ClockTime
                            game:GetService('Lighting').FogEnd = _G.NormalLightingSettings.FogEnd
                            game:GetService('Lighting').GlobalShadows = _G.NormalLightingSettings.GlobalShadows
                            game:GetService('Lighting').Ambient = _G.NormalLightingSettings.Ambient
                        end

                        u178 = not u178
                    end
                end
            end)
        end

        _G.FullBrightExecuted = false
        _G.FullBrightEnabled = not _G.FullBrightEnabled
    end,
})
_Main:AddButton({
    text = 'Inf Jump',
    flag = 'button',
    callback = function()
        game:GetService('UserInputService').JumpRequest:Connect(function()
            game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
        end)
    end,
})
_Main:AddToggle({
    text = 'Walk Speed',
    flag = 'toggle',
    state = false,
    callback = function(p179)
        _G.Speed = p179

        print('Speed: ', p179)

        local _LocalPlayer6 = game.Players.LocalPlayer
        local _Character3 = _LocalPlayer6.Character

        if _Character3 then
            _Character3 = _LocalPlayer6.Character:FindFirstChild('Humanoid')
        end
        if p179 then
            _G.Speed = true

            task.spawn(function()
                while _G.Speed do
                    pcall(function()
                        if _Character3 then
                            _Character3.WalkSpeed = 18.5
                            workspace.CurrentCamera.FieldOfView = 100
                        end
                    end)
                    task.wait(3)
                    pcall(function()
                        if _Character3 then
                            _Character3.WalkSpeed = 16
                        end
                    end)
                    task.wait(1)
                end
            end)
        else
            _G.Speed = false

            pcall(function()
                if _Character3 then
                    _Character3.WalkSpeed = 16
                    workspace.CurrentCamera.FieldOfView = 70
                end
            end)
        end
    end,
})

local u182 = nil
local u183 = nil

function noclip()
    u183 = false

    local function v188()
        if not u183 and game.Players.LocalPlayer.Character then
            local v184, v185, v186 = pairs(game.Players.LocalPlayer.Character:GetDescendants())

            while true do
                local v187

                v186, v187 = v184(v185, v186)

                if v186 == nil then
                    break
                end
                if v187:IsA('BasePart') and v187.CanCollide then
                    v187.CanCollide = false
                end
            end
        end

        wait(0.21)
    end

    u182 = game:GetService('RunService').Stepped:Connect(v188)
end
function clip()
    if u182 then
        u182:Disconnect()
    end

    u183 = true
end

_Main:AddToggle({
    text = 'Noclip',
    flag = 'toggle_noclip',
    state = false,
    callback = function(p189)
        if p189 then
            noclip()
        else
            clip()
        end
    end,
})
v1:Init()

local u190 = 600
local _TextBox = game:GetService('CoreGui').ToraScript.ImageButton.Frame.Frame.TextBox;

(function()
    while u190 > 0 do
        local v192 = math.floor(u190 / 60)
        local v193 = u190 % 60

        _TextBox.Text = string.format('%02d:%02d', v192, v193)

        wait(1)

        u190 = u190 - 1
    end

    _TextBox.Text = '00:00'
end)()

local u194 = nil

u194 = hookmetamethod(game, '__index', function(p195, p196)
    if not checkcaller() then
        local v197 = tostring(p195)

        if v197 == 'FireDelay' and p196 == 'Value' then
            return 0
        end
        if v197 == 'MagazineSize' and p196 == 'Value' then
            return math.huge
        end
        if v197 == 'ReloadDuration' and p196 == 'Value' then
            return 0
        end
        if v197 == 'SpreadAngle' and p196 == 'Value' then
            return 0
        end
    end

    return u194(p195, p196)
end)
