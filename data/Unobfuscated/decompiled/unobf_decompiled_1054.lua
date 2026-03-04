
local v1 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
local v2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
local v3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()
local u4 = v1:CreateWindow({
    Title = 'War Tycoon ' .. v1.Version,
    SubTitle = 'by M1NEGERO',
    TabWidth = 160,
    Size = UDim2.fromOffset(400, 300),
    Acrylic = true,
    Theme = 'Dark',
    MinimizeKey = Enum.KeyCode.LeftControl,
})
local v5 = {}
local v6 = u4

v5.Event = u4.AddTab(v6, {
    Title = 'Event',
    Icon = 'calendar',
})

local v7 = u4

v5.Player = u4.AddTab(v7, {
    Title = 'Player',
    Icon = 'user',
})

local v8 = u4

v5.ESP = u4.AddTab(v8, {
    Title = 'ESP',
    Icon = 'eye',
})

local v9 = u4

v5.Aimbot = u4.AddTab(v9, {
    Title = 'Aimbot',
    Icon = 'crosshair',
})

local v10 = u4

v5.Teleport = u4.AddTab(v10, {
    Title = 'Teleport',
    Icon = 'flag',
})

local v11 = u4

v5.Money = u4.AddTab(v11, {
    Title = 'Cash',
    Icon = 'wallet',
})

local v12 = u4

v5.Settings = u4.AddTab(v12, {
    Title = 'Settings',
    Icon = 'settings',
})

local function u16()
    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.ResetOnSpawn = true
    _ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')

    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(0, 100, 0, 50)
    _TextButton.Position = UDim2.new(0, 20, 0, 20)
    _TextButton.Text = 'Toggle Window'
    _TextButton.BackgroundColor3 = Color3.fromRGB(45, 45, 48)
    _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton.Font = Enum.Font.SourceSansBold
    _TextButton.TextSize = 18
    _TextButton.BorderSizePixel = 0
    _TextButton.AutoButtonColor = false
    _TextButton.Parent = _ScreenGui

    local _UICorner = Instance.new('UICorner')

    _UICorner.CornerRadius = UDim.new(0, 12)
    _UICorner.Parent = _TextButton

    _TextButton.MouseButton1Click:Connect(function()
        u4:Minimize()
    end)
end

game.Players.LocalPlayer.CharacterAdded:Connect(function()
    u16()
end)
u16()
v2:SetLibrary(v1)
v3:SetLibrary(v1)
v2:IgnoreThemeSettings()
v2:SetIgnoreIndexes({})
v3:SetFolder('FluentScriptHub')
v2:SetFolder('FluentScriptHub/specific-game')
v3:BuildInterfaceSection(v5.Settings)
v2:BuildConfigSection(v5.Settings)

local v17 = u4

u4.SelectTab(v17, 1)
v1:Notify({
    Title = 'War Tycoon',
    Content = 'The script has been loaded.',
    Duration = 8,
})
v2:LoadAutoloadConfig()

local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')

game:GetService('UserInputService')

local _LocalPlayer = _Players.LocalPlayer
local _CurrentCamera = workspace.CurrentCamera
local u22 = {}
local u23 = {}
local u24 = {}
local u25 = 100
local v26 = Color3.fromRGB(255, 255, 255)
local _Circle = Drawing.new('Circle')

_Circle.Radius = u25
_Circle.Color = v26
_Circle.Filled = false
_Circle.Transparency = 1
_Circle.Visible = false

local function u28()
    _Circle.Position = Vector2.new(_CurrentCamera.ViewportSize.X, _CurrentCamera.ViewportSize.Y) / 2
end
local function u33(p29)
    if not u22[p29] then
        local _Square = Drawing.new('Square')

        _Square.Thickness = 2
        _Square.Transparency = 1
        _Square.Color = Color3.new(1, 1, 1)
        u22[p29] = _Square

        _RunService.RenderStepped:Connect(function()
            if p29.Character and p29.Character:FindFirstChild('HumanoidRootPart') then
                local v31, v32 = _CurrentCamera:WorldToViewportPoint(p29.Character.HumanoidRootPart.Position)

                if v32 then
                    _Square.Size = Vector2.new(2000 / v31.Z, 2500 / v31.Z)
                    _Square.Position = Vector2.new(v31.X - _Square.Size.X / 2, v31.Y - _Square.Size.Y / 2)
                    _Square.Visible = true
                else
                    _Square.Visible = false
                end
            else
                _Square.Visible = false
            end
        end)
    end
end
local function u38()
    local v34, v35, v36 = pairs(u22)

    while true do
        local v37

        v36, v37 = v34(v35, v36)

        if v36 == nil then
            break
        end

        v37:Remove()

        u22[v36] = nil
    end
end
local function u43(p39)
    if not u23[p39] then
        local _Line = Drawing.new('Line')

        _Line.Thickness = 2
        _Line.Transparency = 1
        _Line.Color = Color3.new(1, 1, 1)
        u23[p39] = _Line

        _RunService.RenderStepped:Connect(function()
            if p39.Character and p39.Character:FindFirstChild('HumanoidRootPart') then
                local v41, v42 = _CurrentCamera:WorldToViewportPoint(p39.Character.HumanoidRootPart.Position)

                if v42 then
                    _Line.From = Vector2.new(_CurrentCamera.ViewportSize.X / 2, 0)
                    _Line.To = Vector2.new(v41.X, v41.Y)
                    _Line.Visible = true
                else
                    _Line.Visible = false
                end
            else
                _Line.Visible = false
            end
        end)
    end
end
local function u48()
    local v44, v45, v46 = pairs(u23)

    while true do
        local v47

        v46, v47 = v44(v45, v46)

        if v46 == nil then
            break
        end

        v47:Remove()

        u23[v46] = nil
    end
end
local function u52(p49)
    if p49 ~= _LocalPlayer then
        if not u24[p49] then
            local v50 = p49.Character or p49.CharacterAdded:Wait()
            local _Highlight = Instance.new('Highlight')

            _Highlight.Adornee = v50
            _Highlight.FillColor = Color3.new(1, 1, 1)
            _Highlight.OutlineColor = Color3.new(1, 1, 1)
            _Highlight.Parent = v50
            u24[p49] = _Highlight

            p49.CharacterRemoving:Connect(function()
                if _Highlight then
                    _Highlight:Destroy()

                    u24[p49] = nil
                end
            end)
        end
    end
end
local function u57()
    local v53, v54, v55 = pairs(u24)

    while true do
        local v56

        v55, v56 = v53(v54, v55)

        if v55 == nil then
            break
        end
        if v56 then
            v56:Destroy()

            u24[v55] = nil
        end
    end
end
local function u63(p58)
    local v59, v60, v61 = pairs(workspace:GetDescendants())

    while true do
        local v62

        v61, v62 = v59(v60, v61)

        if v61 == nil then
            break
        end
        if v62:IsA('BasePart') then
            v62.LocalTransparencyModifier = p58 and 0.5 or 0
        end
    end
end

local u64 = nil

local function u77()
    if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChildOfClass('Tool') then
        local v65 = u25
        local v66 = _Players
        local v67, v68, v69 = pairs(v66:GetPlayers())
        local v70 = nil

        while true do
            local v71

            v69, v71 = v67(v68, v69)

            if v69 == nil then
                break
            end
            if v71 ~= _LocalPlayer and v71.Character and v71.Character:FindFirstChild('Head') then
                local v72, v73 = _CurrentCamera:WorldToScreenPoint(v71.Character.Head.Position)

                if v73 then
                    local _Magnitude = (Vector2.new(v72.X, v72.Y) - _CurrentCamera.ViewportSize / 2).Magnitude

                    if _Magnitude < u25 then
                        if _Magnitude < v65 then
                            v70 = v71
                            v65 = _Magnitude
                        end
                    end
                end
            end
        end

        if v70 then
            local _Position = v70.Character.Head.Position
            local _Position2 = _CurrentCamera.CFrame.Position

            _CurrentCamera.CFrame = CFrame.new(_Position2, _Position)
        end
    end
end
local function u78()
    _Circle.Visible = true
    u64 = _RunService.RenderStepped:Connect(function()
        u28()
        u77()
    end)
end
local function u79()
    _Circle.Visible = false

    if u64 then
        u64:Disconnect()

        u64 = nil
    end
end

local u80 = false

local function u92()
    u80 = true

    spawn(function()
        while u80 do
            wait(0.1)
            pcall(function()
                local _LocalPlayer2 = game.Players.LocalPlayer
                local _Character = _LocalPlayer2.Character

                if _Character and _Character:FindFirstChild('HumanoidRootPart') then
                    if _Character:FindFirstChild('Barrel') then
                        local v83, v84, v85 = pairs(workspace.Tycoon.Tycoons:GetChildren())

                        while true do
                            local v86

                            v85, v86 = v83(v84, v85)

                            if v85 == nil then
                                break
                            end
                            if v86.Owner.Value == _LocalPlayer2 then
                                local _OilCollector = v86.Essentials['Oil Collector']

                                if _OilCollector and _OilCollector.Collector then
                                    _Character.HumanoidRootPart.CFrame = _OilCollector.Collector.SellPoint.CFrame

                                    wait(1)
                                    fireproximityprompt(_OilCollector.Collector.SellPrompt)
                                end
                            end
                        end
                    else
                        for v88 = 1, 2 do
                            local v89 = workspace.Beams:FindFirstChild('Oil Rig' .. tostring(v88))

                            if v89 then
                                local _OilCapture = workspace['Game Systems'].Warehouses['Oil Rig' .. tostring(v88)]['Oil Capture']

                                if _OilCapture and not _OilCapture:FindFirstChild('Barrel Template') then
                                    _Character.HumanoidRootPart.CFrame = v89.CFrame
                                else
                                    _Character.HumanoidRootPart.CFrame = v89.CFrame

                                    wait(2)

                                    local _BarrelTemplate = _OilCapture:FindFirstChild('Barrel Template')

                                    if _BarrelTemplate then
                                        if _BarrelTemplate.PromptPart then
                                            fireproximityprompt(_BarrelTemplate.PromptPart.BarrelPickup)
                                            wait(1)
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end)
        end
    end)
end
local function u93()
    u80 = false
end

local u94 = false

local function u106()
    u94 = true

    spawn(function()
        while u94 do
            pcall(function()
                local _LocalPlayer3 = game.Players.LocalPlayer
                local v96 = _LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait()
                local v97, v98, v99 = pairs(workspace.Tycoon.Tycoons:GetChildren())

                while true do
                    local v100

                    v99, v100 = v97(v98, v99)

                    if v99 == nil then
                        break
                    end
                    if v100.Owner.Value == _LocalPlayer3 and (v100.Essentials and (v100.Essentials['Oil Collector'] and v100.Essentials['Oil Collector'].CratePromptPart)) then
                        local _CrateWorkspace = workspace['Game Systems']:WaitForChild('Crate Workspace')
                        local v102, v103, v104 = pairs(_CrateWorkspace:GetChildren())

                        while true do
                            local v105

                            v104, v105 = v102(v103, v104)

                            if v104 == nil then
                                break
                            end
                            if v105:FindFirstChild('StealPrompt') then
                                v96.HumanoidRootPart.CFrame = v105.CFrame + Vector3.new(5, 0, 0)

                                wait(1)
                                fireproximityprompt(v105.StealPrompt)
                                wait(2)

                                v96.HumanoidRootPart.CFrame = v100.Essentials['Oil Collector'].CratePromptPart.CFrame

                                wait(1)

                                if v100.Essentials['Oil Collector'].CratePromptPart:FindFirstChild('SellPrompt') then
                                    fireproximityprompt(v100.Essentials['Oil Collector'].CratePromptPart.SellPrompt)
                                end

                                wait(1)
                            end
                        end
                    end
                end
            end)
            wait(1)
        end
    end)
end
local function u107()
    u94 = false
end

local u108 = false
local u109 = nil

local function u115()
    u108 = true
    u109 = _RunService.Heartbeat:Connect(function()
        pcall(function()
            local _Character2 = game:GetService('Players').LocalPlayer.Character
            local v111, v112, v113 = workspace['Game Systems']:GetChildren()

            while true do
                local v114

                v113, v114 = v111(v112, v113)

                if v113 == nil then
                    break
                end
                if v114.Name:find('Airdrop') and u108 then
                    _Character2.HumanoidRootPart.CFrame = v114.MainPart.CFrame

                    task.wait(0.25)
                    fireproximityprompt(v114.MainPart.AirDropPrompt)
                end
            end
        end)
    end)
end
local function u116()
    u108 = false

    if u109 then
        u109:Disconnect()

        u109 = nil
    end
end
local function u128()
    local _huge = math.huge
    local v118, v119, v120 = pairs(workspace.Tycoon.Tycoons:GetChildren())
    local v121 = nil

    while true do
        local v122

        v120, v122 = v118(v119, v120)

        if v120 == nil then
            break
        end
        if v122.Owner.Value == _LocalPlayer then
            local v123, v124, v125 = pairs(v122.UnpurchasedButtons:GetChildren())

            while true do
                local v126

                v125, v126 = v123(v124, v125)

                if v125 == nil then
                    break
                end
                if tostring(v126.Neon.Color) == '1, 1, 0' and tonumber(v126:GetAttribute('RebirthAmount')) <= _LocalPlayer.leaderstats.Rebirths.Value then
                    local _magnitude = (_LocalPlayer.Character.HumanoidRootPart.Position - v126.Gradient.Position).magnitude

                    if _magnitude < _huge then
                        v121 = v126
                        _huge = _magnitude
                    end
                end
            end
        end
    end

    return v121
end

local u129 = nil

local function u130()
    u129 = _RunService.Heartbeat:Connect(function()
        pcall(function()
            if _LocalPlayer.leaderstats.Cash.Value < 500000 then
                if u128() then
                    _LocalPlayer.Character.HumanoidRootPart.CFrame = u128().Gradient.CFrame

                    task.wait(1)
                    firetouchinterest(u128().Gradient, _LocalPlayer.Character['Right Leg'], 0)
                    task.wait(0.1)
                    firetouchinterest(u128().Gradient, _LocalPlayer.Character['Right Leg'], 1)
                    task.wait(0.1)
                end
            else
                game:GetService('ReplicatedStorage'):WaitForChild('RebirthEVT'):FireServer()
            end
        end)
    end)
end
local function u131()
    if u129 then
        u129:Disconnect()

        u129 = nil
    end
end
local function u136()
    _G = {
        HeadSize = 50,
        Disabled = false,
    }
    HitboxConnection = game:GetService('RunService').RenderStepped:Connect(function()
        local v132 = next
        local v133, v134 = game:GetService('Players'):GetPlayers()

        while true do
            local u135

            v134, u135 = v132(v133, v134)

            if v134 == nil then
                break
            end
            if u135.Name ~= game.Players.LocalPlayer.Name and u135.Character and (u135.Character:FindFirstChild('HumanoidRootPart') and u135.Character:FindFirstChildOfClass('Humanoid')) then
                if u135.Character:FindFirstChildOfClass('Humanoid').Sit then
                    pcall(function()
                        u135.Character.HumanoidRootPart.Size = Vector3.new(2, 2, 1)
                        u135.Character.HumanoidRootPart.Transparency = 1
                        u135.Character.HumanoidRootPart.BrickColor = BrickColor.new('Medium stone grey')
                        u135.Character.HumanoidRootPart.Material = 'Plastic'
                    end)
                else
                    pcall(function()
                        u135.Character.HumanoidRootPart.Size = Vector3.new(_G.HeadSize, _G.HeadSize, _G.HeadSize)
                        u135.Character.HumanoidRootPart.Transparency = 0.7
                        u135.Character.HumanoidRootPart.BrickColor = BrickColor.new('Really blue')
                        u135.Character.HumanoidRootPart.Material = 'Neon'
                    end)
                end
            end
        end
    end)
end
local function u141()
    _G.Disabled = true

    if HitboxConnection then
        HitboxConnection:Disconnect()

        HitboxConnection = nil
    end

    local v137 = next
    local v138, v139 = game:GetService('Players'):GetPlayers()

    while true do
        local u140

        v139, u140 = v137(v138, v139)

        if v139 == nil then
            break
        end
        if u140.Name ~= game.Players.LocalPlayer.Name and u140.Character and u140.Character:FindFirstChild('HumanoidRootPart') then
            pcall(function()
                u140.Character.HumanoidRootPart.Size = Vector3.new(2, 2, 1)
                u140.Character.HumanoidRootPart.Transparency = 1
                u140.Character.HumanoidRootPart.BrickColor = BrickColor.new('Medium stone grey')
                u140.Character.HumanoidRootPart.Material = 'Plastic'
            end)
        end
    end
end

v5.Aimbot:AddToggle('AimbotToggle', {
    Title = 'AIMBOT PLAYER',
    Description = 'Enable/Disable Aimbot',
    Default = false,
    Callback = function(p142)
        if p142 then
            u78()
        else
            u79()
        end
    end,
})
v5.Aimbot:AddToggle('HitboxToggle', {
    Title = 'HITBOX',
    Description = 'Enable/Disable Hitbox',
    Default = false,
    Callback = function(p143)
        if p143 then
            u136()
        else
            u141()
        end
    end,
})
v5.ESP:AddToggle('ESPXrayToggle', {
    Title = 'ESP XRAY',
    Description = 'Enable/Disable ESP X-ray',
    Default = false,
    Callback = function(p144)
        u63(p144)
    end,
})
v5.ESP:AddToggle('ESPChamsToggle', {
    Title = 'ESP CHAMS',
    Description = 'Enable/Disable ESP Chams',
    Default = false,
    Callback = function(p145)
        if p145 then
            local v146 = _Players
            local v147, v148, v149 = pairs(v146:GetPlayers())

            while true do
                local v150

                v149, v150 = v147(v148, v149)

                if v149 == nil then
                    break
                end
                if v150 ~= _LocalPlayer then
                    u52(v150)
                end
            end

            _Players.PlayerAdded:Connect(function(p151)
                if p145 then
                    u52(p151)
                end
            end)
        else
            u57()
        end
    end,
})
v5.ESP:AddToggle('ESPTracerToggle', {
    Title = 'ESP TRACER',
    Description = 'Enable/Disable ESP Tracers',
    Default = false,
    Callback = function(p152)
        if p152 then
            local v153 = _Players
            local v154, v155, v156 = pairs(v153:GetPlayers())

            while true do
                local v157

                v156, v157 = v154(v155, v156)

                if v156 == nil then
                    break
                end
                if v157 ~= _LocalPlayer then
                    u43(v157)
                end
            end

            _Players.PlayerAdded:Connect(function(p158)
                if p152 then
                    u43(p158)
                end
            end)
        else
            u48()
        end
    end,
})
v5.ESP:AddToggle('ESPBoxToggle', {
    Title = 'ESP BOX',
    Description = 'Enable/Disable ESP Boxes',
    Default = false,
    Callback = function(p159)
        if p159 then
            local v160 = _Players
            local v161, v162, v163 = pairs(v160:GetPlayers())

            while true do
                local v164

                v163, v164 = v161(v162, v163)

                if v163 == nil then
                    break
                end
                if v164 ~= _LocalPlayer then
                    u33(v164)
                end
            end

            _Players.PlayerAdded:Connect(function(p165)
                if p159 then
                    u33(p165)
                end
            end)
        else
            u38()
        end
    end,
})
v5.Money:AddToggle('AutoRebirthToggle', {
    Title = 'AUTO REBIRTH',
    Description = 'Enable/Disable Auto Rebirth',
    Default = false,
    Callback = function(p166)
        if p166 then
            u130()
        else
            u131()
        end
    end,
})
v5.Money:AddToggle('FarmOilBarrelsToggle', {
    Title = 'Farm Oil Barrels',
    Description = 'Enable/Disable Farm Oil Barrels',
    Default = false,
    Callback = function(p167)
        if p167 then
            u92()
        else
            u93()
        end
    end,
})
v5.Money:AddToggle('FarmVehiclesPartToggle', {
    Title = 'Farm Vehicles Part',
    Description = 'Enable/Disable Auto Farm Vehicles Part',
    Default = false,
    Callback = function(p168)
        if p168 then
            u106()
        else
            u107()
        end
    end,
})
v5.Money:AddToggle('AirdropToggle', {
    Title = 'AIRDROP',
    Description = 'Enable/Disable Auto Airdrop Collection',
    Default = false,
    Callback = function(p169)
        if p169 then
            u115()
        else
            u116()
        end
    end,
})
v5.Teleport:AddButton({
    Title = 'Capture',
    Callback = function()
        local _Character3 = _LocalPlayer.Character

        if _Character3 and _Character3:FindFirstChild('HumanoidRootPart') then
            _Character3.HumanoidRootPart.CFrame = CFrame.new(-657.76, 121.78, -1253.53)
        end
    end,
})

local u171 = false
local u172 = nil

function EnableFly()
    local _LocalPlayer4 = game:GetService('Players').LocalPlayer

    if _LocalPlayer4.Character then
        _LocalPlayer4.Character:FindFirstChildWhichIsA('Humanoid')

        for _ = 1, 1 do
            spawn(function()
                local _Heartbeat = game:GetService('RunService').Heartbeat
                local v175 = true
                local _Character4 = _LocalPlayer4.Character
                local v177

                if _Character4 then
                    v177 = _Character4:FindFirstChildWhichIsA('Humanoid')
                else
                    v177 = _Character4
                end

                while v175 and (_Heartbeat:Wait() and (_Character4 and (v177 and (v177.Parent and u171)))) do
                    if v177.MoveDirection.Magnitude > 0 then
                        _Character4:TranslateBy(v177.MoveDirection)
                    end
                end
            end)
        end

        _LocalPlayer4.Character.Animate.Disabled = true

        local v178 = _LocalPlayer4.Character:FindFirstChildOfClass('Humanoid') or _LocalPlayer4.Character:FindFirstChildOfClass('AnimationController')
        local v179 = next
        local v180, v181 = v178:GetPlayingAnimationTracks()

        while true do
            local v182

            v181, v182 = v179(v180, v181)

            if v181 == nil then
                break
            end

            v182:AdjustSpeed(0)
        end

        local v183, v184, v185 = ipairs(Enum.HumanoidStateType:GetEnumItems())

        while true do
            local v186

            v185, v186 = v183(v184, v185)

            if v185 == nil then
                break
            end

            _LocalPlayer4.Character.Humanoid:SetStateEnabled(v186, false)
        end

        _LocalPlayer4.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Swimming)

        local v187 = _LocalPlayer4.Character:FindFirstChild('Torso') or _LocalPlayer4.Character:FindFirstChild('UpperTorso')
        local u188 = {
            f = 0,
            b = 0,
            l = 0,
            r = 0,
        }
        local u189 = {
            f = 0,
            b = 0,
            l = 0,
            r = 0,
        }
        local u190 = 100
        local u191 = 0
        local _BodyGyro = Instance.new('BodyGyro', v187)

        _BodyGyro.P = 90000
        _BodyGyro.maxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
        _BodyGyro.cframe = v187.CFrame

        local _BodyVelocity = Instance.new('BodyVelocity', v187)

        _BodyVelocity.velocity = Vector3.new(0, 0.1, 0)
        _BodyVelocity.maxForce = Vector3.new(9000000000, 9000000000, 9000000000)
        _LocalPlayer4.Character.Humanoid.PlatformStand = true
        u171 = true
        u172 = spawn(function()
            while u171 do
                game:GetService('RunService').RenderStepped:Wait()

                if u188.l + u188.r ~= 0 or u188.f + u188.b ~= 0 then
                    u191 = u191 + 1 + u191 / u190

                    if u190 < u191 then
                        u191 = u190
                    end
                elseif u191 ~= 0 then
                    u191 = u191 - 1

                    if u191 < 0 then
                        u191 = 0
                    end
                end
                if u188.l + u188.r ~= 0 or u188.f + u188.b ~= 0 then
                    _BodyVelocity.velocity = (game.Workspace.CurrentCamera.CoordinateFrame.lookVector * (u188.f + u188.b) + (game.Workspace.CurrentCamera.CoordinateFrame * CFrame.new(u188.l + u188.r, (u188.f + u188.b) * 0.2, 0).p - game.Workspace.CurrentCamera.CoordinateFrame.p)) * u191
                    u189 = {
                        f = u188.f,
                        b = u188.b,
                        l = u188.l,
                        r = u188.r,
                    }
                elseif u191 == 0 then
                    _BodyVelocity.velocity = Vector3.new(0, 0, 0)
                else
                    _BodyVelocity.velocity = (game.Workspace.CurrentCamera.CoordinateFrame.lookVector * (u189.f + u189.b) + (game.Workspace.CurrentCamera.CoordinateFrame * CFrame.new(u189.l + u189.r, (u189.f + u189.b) * 0.2, 0).p - game.Workspace.CurrentCamera.CoordinateFrame.p)) * u191
                end

                _BodyGyro.cframe = game.Workspace.CurrentCamera.CoordinateFrame * CFrame.Angles(-math.rad((u188.f + u188.b) * 50 * u191 / u190), 0, 0)
            end

            u191 = 0
            u189 = {
                f = 0,
                b = 0,
                l = 0,
                r = 0,
            }
            u188 = {
                f = 0,
                b = 0,
                l = 0,
                r = 0,
            }

            _BodyGyro:Destroy()
            _BodyVelocity:Destroy()

            _LocalPlayer4.Character.Humanoid.PlatformStand = false
            _LocalPlayer4.Character.Animate.Disabled = false

            local v194, v195, v196 = ipairs(Enum.HumanoidStateType:GetEnumItems())

            while true do
                local v197

                v196, v197 = v194(v195, v196)

                if v196 == nil then
                    break
                end

                _LocalPlayer4.Character.Humanoid:SetStateEnabled(v197, true)
            end

            _LocalPlayer4.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Running)
        end)
    end
end
function DisableFly()
    u171 = false
end

v5.Player:AddToggle('FlyToggle', {
    Title = 'Fly',
    Description = '',
    Default = false,
    Callback = function(p198)
        if p198 then
            EnableFly()
        else
            DisableFly()
        end
    end,
})

local u199 = nil
local u200 = nil

local function u207()
    local _LocalPlayer5 = game.Players.LocalPlayer

    local function u204(p202)
        return p202.StateChanged:Connect(function(_, p203)
            if p203 == Enum.HumanoidStateType.Freefall then
                p202:ChangeState(Enum.HumanoidStateType.Running)
            end
        end)
    end

    u199 = u204(((_LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:Wait()):WaitForChild('Humanoid')))
    u200 = _LocalPlayer5.CharacterAdded:Connect(function(p205)
        local _Humanoid = p205:WaitForChild('Humanoid')

        if u199 then
            u199:Disconnect()
        end

        u199 = u204(_Humanoid)
    end)
end
local function u208()
    if u199 then
        u199:Disconnect()

        u199 = nil
    end
    if u200 then
        u200:Disconnect()

        u200 = nil
    end
end

v5.Player:AddToggle('NoFallDamageToggle', {
    Title = 'No Fall Damage',
    Description = 'Prevents fall damage',
    Default = false,
    Callback = function(p209)
        if p209 then
            u207()
        else
            u208()
        end
    end,
})

local u210 = 16

local function u213(p211)
    local _Humanoid2 = p211:FindFirstChild('Humanoid')

    if _Humanoid2 then
        _Humanoid2.WalkSpeed = u210

        if not _Humanoid2:GetAttribute('CustomWalkSpeedHook') then
            _Humanoid2:GetPropertyChangedSignal('WalkSpeed'):Connect(function()
                if _Humanoid2.WalkSpeed ~= u210 then
                    _Humanoid2.WalkSpeed = u210
                end
            end)
            _Humanoid2:SetAttribute('CustomWalkSpeedHook', true)
        end
    end
end

v5.Player:AddButton({
    Title = 'Walkspeed +',
    Callback = function()
        u210 = u210 + 1

        if _LocalPlayer.Character then
            u213(_LocalPlayer.Character)
        end
    end,
})
v5.Player:AddButton({
    Title = 'Walkspeed -',
    Callback = function()
        u210 = u210 - 1

        if _LocalPlayer.Character then
            u213(_LocalPlayer.Character)
        end
    end,
})

if _LocalPlayer.Character then
    u213(_LocalPlayer.Character)
end

_LocalPlayer.CharacterAdded:Connect(function(p214)
    p214:WaitForChild('Humanoid')
    u213(p214)
end)
