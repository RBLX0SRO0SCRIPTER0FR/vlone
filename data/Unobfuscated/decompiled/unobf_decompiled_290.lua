
repeat
    task.wait()
until game:IsLoaded()

local u1 = loadstring(game:HttpGet('https://github.com/Footagesus/WindUI/releases/latest/download/main.lua'))()
local _Players = game:GetService('Players')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _Workspace = game:GetService('Workspace')
local _LocalPlayer = _Players.LocalPlayer
local u6 = false
local u7 = false
local u8 = 50
local u9 = 0
local u10 = {
    ['Old Axe'] = '3_7367831688',
    ['Good Axe'] = '112_7367831688',
    ['Strong Axe'] = '116_7367831688',
    Chainsaw = '647_8992824875',
    Spear = '196_8999010016',
}
local u11 = false
local u12 = 'Carrot'
local u13 = 75
local u14 = {}
local v15 = {
    'Apple',
    'Berry',
    'Carrot',
    'Cake',
    'Chili',
    'Cooked Morsel',
    'Cooked Steak',
}
local u16 = {
    'Bandage',
    'Bolt',
    'Broken Fan',
    'Broken Microwave',
    'Cake',
    'Carrot',
    'Chair',
    'Coal',
    'Coin Stack',
    'Cooked Morsel',
    'Cooked Steak',
    'Fuel Canister',
    'Iron Body',
    'Leather Armor',
    'Log',
    'MadKit',
    'Metal Chair',
    'MedKit',
    'Old Car Engine',
    'Old Flashlight',
    'Old Radio',
    'Revolver',
    'Revolver Ammo',
    'Rifle',
    'Rifle Ammo',
    'Morsel',
    'Sheet Metal',
    'Steak',
    'Tyre',
    'Washing Machine',
}
local u17 = {
    'Bunny',
    'Wolf',
    'Alpha Wolf',
    'Bear',
    'Cultist',
    'Crossbow Cultist',
    'Alien',
    'Polar Bear',
}
local v18 = {
    'Tyre',
    'Bolt',
    'Broken Fan',
    'Broken Microwave',
    'Sheet Metal',
    'Old Radio',
    'Washing Machine',
    'Old Car Engine',
}
local u19 = {}
local v20 = {
    'Bandage',
    'MedKit',
}
local u21 = {}
local u22 = {
    'Log',
    'Coal',
    'Fuel Canister',
    'Oil Barrel',
    'Biofuel',
}
local u23 = Vector3.new(0, 19, 0)
local u24 = {
    'Morsel',
    'Steak',
}
local u25 = {}
local u26 = false

local function u33(p27)
    local v28, v29, v30 = pairs(u10)

    while true do
        local v31

        v30, v31 = v28(v29, v30)

        if v30 == nil then
            break
        end
        if not p27 or (v30 == 'Old Axe' or (v30 == 'Good Axe' or v30 == 'Strong Axe')) then
            local _Inventory = _LocalPlayer:FindFirstChild('Inventory')

            if _Inventory then
                _Inventory = _LocalPlayer.Inventory:FindFirstChild(v30)
            end
            if _Inventory then
                return _Inventory, v31
            end
        end
    end

    return nil, nil
end
local function u35(p34)
    if p34 then
        _ReplicatedStorage:WaitForChild('RemoteEvents').EquipItemHandle:FireServer('FireAllClients', p34)
    end
end
local function u37(p36)
    if p36 then
        _ReplicatedStorage:WaitForChild('RemoteEvents').UnequipItemHandle:FireServer('FireAllClients', p36)
    end
end
local function u46()
    while u6 do
        local _HumanoidRootPart = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):FindFirstChild('HumanoidRootPart')

        if _HumanoidRootPart then
            local u39, u40 = u33(false)

            if u39 and u40 then
                u35(u39)

                local v41, v42, v43 = ipairs(_Workspace.Characters:GetChildren())

                while true do
                    local u44

                    v43, u44 = v41(v42, v43)

                    if v43 == nil then
                        break
                    end
                    if u44:IsA('Model') then
                        local _BasePart = u44:FindFirstChildWhichIsA('BasePart')

                        if _BasePart and (_BasePart.Position - _HumanoidRootPart.Position).Magnitude <= u8 then
                            pcall(function()
                                _ReplicatedStorage:WaitForChild('RemoteEvents').ToolDamageObject:InvokeServer(u44, u39, u40, CFrame.new(_BasePart.Position))
                            end)
                        end
                    end
                end

                task.wait(0.1)
            else
                task.wait(1)
            end
        else
            task.wait(0.5)
        end
    end
end
local function u66()
    while u7 do
        local _HumanoidRootPart2 = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):FindFirstChild('HumanoidRootPart')

        if _HumanoidRootPart2 then
            local u48, v49 = u33(true)

            if u48 and v49 then
                u35(u48)

                u9 = u9 + 1

                local v50 = {}
                local _Map = _Workspace:FindFirstChild('Map')

                if _Map then
                    if _Map:FindFirstChild('Foliage') then
                        local v52, v53, v54 = ipairs(_Map.Foliage:GetChildren())

                        while true do
                            local v55

                            v54, v55 = v52(v53, v54)

                            if v54 == nil then
                                break
                            end
                            if v55:IsA('Model') and v55.Name == 'Small Tree' then
                                table.insert(v50, v55)
                            end
                        end
                    end
                    if _Map:FindFirstChild('Landmarks') then
                        local v56, v57, v58 = ipairs(_Map.Landmarks:GetChildren())

                        while true do
                            local v59

                            v58, v59 = v56(v57, v58)

                            if v58 == nil then
                                break
                            end
                            if v59:IsA('Model') and v59.Name == 'Small Tree' then
                                table.insert(v50, v59)
                            end
                        end
                    end
                end

                local v60, v61, v62 = ipairs(v50)

                while true do
                    local u63

                    v62, u63 = v60(v61, v62)

                    if v62 == nil then
                        break
                    end

                    local _Trunk = u63:FindFirstChild('Trunk')

                    if _Trunk and (_Trunk:IsA('BasePart') and (_Trunk.Position - _HumanoidRootPart2.Position).Magnitude <= u8) then
                        local u65 = false

                        task.spawn(function()
                            while u7 and (u63 and (u63.Parent and not u65)) do
                                u65 = true
                                u9 = u9 + 1

                                pcall(function()
                                    _ReplicatedStorage:WaitForChild('RemoteEvents').ToolDamageObject:InvokeServer(u63, u48, tostring(u9) .. '_7367831688', CFrame.new(-2.962610244751, 4.5547881126404, -75.950843811035, 0.89621275663376, -1.3894891459643e-8, 0.44362446665764, -7.994568895775e-10, 1, 3.2936359417589998e-8, -0.44362446665764, -2.9872644802253e-8, 0.89621275663376))
                                end)
                                task.wait(0.5)
                            end
                        end)
                    end
                end

                task.wait(0.1)
            else
                task.wait(1)
            end
        else
            task.wait(0.5)
        end
    end
end

function wiki(p67)
    local v68, v69, v70 = ipairs(_Workspace.Items:GetChildren())
    local v71 = 0

    while true do
        local v72

        v70, v72 = v68(v69, v70)

        if v70 == nil then
            break
        end
        if v72.Name == p67 then
            v71 = v71 + 1
        end
    end

    return v71
end
function ghn()
    return math.floor(_LocalPlayer.PlayerGui.Interface.StatBars.HungerBar.Bar.Size.X.Scale * 100)
end
function feed(p73)
    local v74, v75, v76 = ipairs(_Workspace.Items:GetChildren())

    while true do
        local v77

        v76, v77 = v74(v75, v76)

        if v76 == nil then
            break
        end
        if v77.Name == p73 then
            _ReplicatedStorage.RemoteEvents.RequestConsumeItem:InvokeServer(v77)

            break
        end
    end
end
function notifeed(_)
    u1:Notify({
        Title = 'Auto Food Paused',
        Content = 'The food is gone',
        Duration = 3,
    })
end

local function u81(p78, p79)
    if p78 and (p78:IsDescendantOf(workspace) and (p78:IsA('BasePart') or p78:IsA('Model'))) then
        local u80

        if p78:IsA('Model') then
            u80 = p78.PrimaryPart or p78:FindFirstChildWhichIsA('BasePart') or (p78:FindFirstChild('Handle') or p78)
        else
            u80 = p78
        end
        if u80 and u80:IsA('BasePart') then
            if p78:IsA('Model') and not p78.PrimaryPart then
                pcall(function()
                    p78.PrimaryPart = u80
                end)
            end

            pcall(function()
                game:GetService('ReplicatedStorage'):WaitForChild('RemoteEvents').RequestStartDraggingItem:FireServer(p78)

                if p78:IsA('Model') then
                    p78:SetPrimaryPartCFrame(CFrame.new(p79))
                else
                    u80.CFrame = CFrame.new(p79)
                end

                game:GetService('ReplicatedStorage'):WaitForChild('RemoteEvents').StopDraggingItem:FireServer(p78)
            end)
        end
    else
        return
    end
end
local function u89()
    local v82, v83, v84 = ipairs(workspace:WaitForChild('Items'):GetChildren())
    local v85 = {}
    local v86 = {}
    local v87 = 1

    while true do
        local v88

        v84, v88 = v82(v83, v84)

        if v84 == nil then
            break
        end
        if v88.Name:match('^Item Chest') and not v88:GetAttribute('8721081708Opened') then
            table.insert(v85, v88)
            table.insert(v86, 'Chest ' .. v87)

            v87 = v87 + 1
        end
    end

    return v85, v86
end

local u90, u91 = u89()
local u92 = u91[1] or nil

local function u100()
    local v93, v94, v95 = ipairs(workspace:WaitForChild('Characters'):GetChildren())
    local v96 = {}
    local v97 = {}
    local v98 = 1

    while true do
        local v99

        v95, v99 = v93(v94, v95)

        if v95 == nil then
            break
        end
        if v99.Name:match('^Lost Child') and v99:GetAttribute('Lost') == true then
            table.insert(v96, v99)
            table.insert(v97, v99.Name)

            v98 = v98 + 1
        end
    end

    return v96, v97
end

local u101, u102 = u100()
local u103 = u102[1] or nil

function tp1()
    (game.Players.LocalPlayer.Character or game.Players.LocalPlayer.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(0.43132782, 15.77634621, -1.88620758, -0.270917892, 0.102997094, 0.957076371, 0.639657021, 0.762253821, 0.0990355015, -0.719334781, 0.639031112, -0.272391081)
end

local function u107()
    local v104 = workspace:FindFirstChild('Map') and workspace.Map:FindFirstChild('Landmarks') and (workspace.Map.Landmarks:FindFirstChild('Stronghold') and workspace.Map.Landmarks.Stronghold:FindFirstChild('Functional') and (workspace.Map.Landmarks.Stronghold.Functional:FindFirstChild('EntryDoors') and workspace.Map.Landmarks.Stronghold.Functional.EntryDoors:FindFirstChild('DoorRight')))

    if v104 then
        v104 = workspace.Map.Landmarks.Stronghold.Functional.EntryDoors.DoorRight:FindFirstChild('Model')
    end
    if v104 then
        local v105 = v104:GetChildren()[5]

        if v105 and v105:IsA('BasePart') then
            local _Character = game.Players.LocalPlayer.Character

            if _Character then
                _Character = game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
            end
            if _Character then
                _Character.CFrame = v105.CFrame + Vector3.new(0, 5, 0)
            end
        end
    end
end

local u108 = false
local u109 = 1
local u110 = false
local u111 = nil
local u112 = nil
local u113 = nil
local u114 = nil
local _UserInputService = game:GetService('UserInputService')

local function u127()
    repeat
        task.wait()
    until _Players.LocalPlayer and _Players.LocalPlayer.Character and (_Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart') and _Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid'))
    repeat
        task.wait()
    until _UserInputService

    if u111 or u112 then
        u111:Disconnect()
        u112:Disconnect()
    end

    local _HumanoidRootPart3 = _Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart')
    local u117 = {
        F = 0,
        B = 0,
        L = 0,
        R = 0,
        Q = 0,
        E = 0,
    }
    local u118 = {
        F = 0,
        B = 0,
        L = 0,
        R = 0,
        Q = 0,
        E = 0,
    }
    local u119 = u109

    local function v122()
        u110 = true

        local _BodyGyro = Instance.new('BodyGyro')
        local _BodyVelocity = Instance.new('BodyVelocity')

        _BodyGyro.P = 90000
        _BodyGyro.Parent = _HumanoidRootPart3
        _BodyVelocity.Parent = _HumanoidRootPart3
        _BodyGyro.MaxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
        _BodyGyro.CFrame = _HumanoidRootPart3.CFrame
        _BodyVelocity.Velocity = Vector3.new(0, 0, 0)
        _BodyVelocity.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)

        task.spawn(function()
            while u110 do
                task.wait()

                if not u108 and _Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid') then
                    _Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid').PlatformStand = true
                end
                if u117.L + u117.R ~= 0 or (u117.F + u117.B ~= 0 or u117.Q + u117.E ~= 0) then
                    u119 = u109
                elseif u117.L + u117.R == 0 and (u117.F + u117.B == 0 and (u117.Q + u117.E == 0 and u119 ~= 0)) then
                    u119 = 0
                end
                if u117.L + u117.R ~= 0 or (u117.F + u117.B ~= 0 or u117.Q + u117.E ~= 0) then
                    _BodyVelocity.Velocity = (workspace.CurrentCamera.CoordinateFrame.lookVector * (u117.F + u117.B) + (workspace.CurrentCamera.CoordinateFrame * CFrame.new(u117.L + u117.R, (u117.F + u117.B + u117.Q + u117.E) * 0.2, 0).p - workspace.CurrentCamera.CoordinateFrame.p)) * u119
                    u118 = {
                        F = u117.F,
                        B = u117.B,
                        L = u117.L,
                        R = u117.R,
                    }
                elseif u117.L + u117.R ~= 0 or (u117.F + u117.B ~= 0 or (u117.Q + u117.E ~= 0 or u119 == 0)) then
                    _BodyVelocity.Velocity = Vector3.new(0, 0, 0)
                else
                    _BodyVelocity.Velocity = (workspace.CurrentCamera.CoordinateFrame.lookVector * (u118.F + u118.B) + (workspace.CurrentCamera.CoordinateFrame * CFrame.new(u118.L + u118.R, (u118.F + u118.B + u117.Q + u117.E) * 0.2, 0).p - workspace.CurrentCamera.CoordinateFrame.p)) * u119
                end

                _BodyGyro.CFrame = workspace.CurrentCamera.CoordinateFrame
            end

            u117 = {
                F = 0,
                B = 0,
                L = 0,
                R = 0,
                Q = 0,
                E = 0,
            }
            u118 = {
                F = 0,
                B = 0,
                L = 0,
                R = 0,
                Q = 0,
                E = 0,
            }
            u119 = 0

            _BodyGyro:Destroy()
            _BodyVelocity:Destroy()

            if _Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid') then
                _Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid').PlatformStand = false
            end
        end)
    end

    u111 = _UserInputService.InputBegan:Connect(function(p123)
        if p123.UserInputType == Enum.UserInputType.Keyboard then
            local _Name = p123.KeyCode.Name

            if _Name == 'W' then
                u117.F = u109
            elseif _Name == 'S' then
                u117.B = -u109
            elseif _Name == 'A' then
                u117.L = -u109
            elseif _Name == 'D' then
                u117.R = u109
            elseif _Name == 'E' then
                u117.Q = u109 * 2
            elseif _Name == 'Q' then
                u117.E = -u109 * 2
            end

            pcall(function()
                workspace.CurrentCamera.CameraType = Enum.CameraType.Track
            end)
        end
    end)
    u112 = _UserInputService.InputEnded:Connect(function(p125)
        if p125.UserInputType == Enum.UserInputType.Keyboard then
            local _Name2 = p125.KeyCode.Name

            if _Name2 == 'W' then
                u117.F = 0
            elseif _Name2 == 'S' then
                u117.B = 0
            elseif _Name2 == 'A' then
                u117.L = 0
            elseif _Name2 == 'D' then
                u117.R = 0
            elseif _Name2 == 'E' then
                u117.Q = 0
            elseif _Name2 == 'Q' then
                u117.E = 0
            end
        end
    end)

    v122()
end
local function u128()
    u110 = false

    if u111 then
        u111:Disconnect()
    end
    if u112 then
        u112:Disconnect()
    end
    if u113 then
        u113:Disconnect()
    end
    if u114 then
        u114:Disconnect()
    end
    if _Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid') then
        _Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid').PlatformStand = false
    end

    pcall(function()
        workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
    end)
end
local function u130()
    pcall(function()
        u110 = false

        local _HumanoidRootPart4 = _Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart')

        if _HumanoidRootPart4:FindFirstChild('BodyVelocity') then
            _HumanoidRootPart4:FindFirstChild('BodyVelocity'):Destroy()
        end
        if _HumanoidRootPart4:FindFirstChild('BodyGyro') then
            _HumanoidRootPart4:FindFirstChild('BodyGyro'):Destroy()
        end
        if _Players.LocalPlayer.Character:FindFirstChildWhichIsA('Humanoid') then
            _Players.LocalPlayer.Character:FindFirstChildWhichIsA('Humanoid').PlatformStand = false
        end
        if u113 then
            u113:Disconnect()
        end
        if u114 then
            u114:Disconnect()
        end
    end)
end
local function u146()
    u130()

    u110 = true

    local _HumanoidRootPart5 = _Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart')
    local _CurrentCamera = workspace.CurrentCamera
    local u133 = Vector3.new()
    local u134 = Vector3.new(0, 0, 0)
    local u135 = Vector3.new(9000000000, 9000000000, 9000000000)
    local u136 = require(_Players.LocalPlayer.PlayerScripts:WaitForChild('PlayerModule'):WaitForChild('ControlModule'))
    local _BodyVelocity2 = Instance.new('BodyVelocity')

    _BodyVelocity2.Name = 'BodyVelocity'
    _BodyVelocity2.Parent = _HumanoidRootPart5
    _BodyVelocity2.MaxForce = u134
    _BodyVelocity2.Velocity = u134

    local _BodyGyro2 = Instance.new('BodyGyro')

    _BodyGyro2.Name = 'BodyGyro'
    _BodyGyro2.Parent = _HumanoidRootPart5
    _BodyGyro2.MaxTorque = u135
    _BodyGyro2.P = 1000
    _BodyGyro2.D = 50
    u113 = _Players.LocalPlayer.CharacterAdded:Connect(function()
        local _HumanoidRootPart6 = _Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart')
        local _BodyVelocity3 = Instance.new('BodyVelocity')

        _BodyVelocity3.Name = 'BodyVelocity'
        _BodyVelocity3.Parent = _HumanoidRootPart6
        _BodyVelocity3.MaxForce = u134
        _BodyVelocity3.Velocity = u134

        local _BodyGyro3 = Instance.new('BodyGyro')

        _BodyGyro3.Name = 'BodyGyro'
        _BodyGyro3.Parent = _HumanoidRootPart6
        _BodyGyro3.MaxTorque = u135
        _BodyGyro3.P = 1000
        _BodyGyro3.D = 50
    end)
    u114 = game:GetService('RunService').RenderStepped:Connect(function()
        _HumanoidRootPart5 = _Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart')
        _CurrentCamera = workspace.CurrentCamera

        if _Players.LocalPlayer.Character:FindFirstChildWhichIsA('Humanoid') and _HumanoidRootPart5 and (_HumanoidRootPart5:FindFirstChild('BodyVelocity') and _HumanoidRootPart5:FindFirstChild('BodyGyro')) then
            local _Humanoid = _Players.LocalPlayer.Character:FindFirstChildWhichIsA('Humanoid')
            local _BodyVelocity4 = _HumanoidRootPart5:FindFirstChild('BodyVelocity')
            local _BodyGyro4 = _HumanoidRootPart5:FindFirstChild('BodyGyro')

            _BodyVelocity4.MaxForce = u135
            _BodyGyro4.MaxTorque = u135
            _Humanoid.PlatformStand = true
            _BodyGyro4.CFrame = _CurrentCamera.CoordinateFrame
            _BodyVelocity4.Velocity = u133

            local v145 = u136:GetMoveVector()

            if v145.X > 0 then
                _BodyVelocity4.Velocity = _BodyVelocity4.Velocity + _CurrentCamera.CFrame.RightVector * (v145.X * (u109 * 50))
            end
            if v145.X < 0 then
                _BodyVelocity4.Velocity = _BodyVelocity4.Velocity + _CurrentCamera.CFrame.RightVector * (v145.X * (u109 * 50))
            end
            if v145.Z > 0 then
                _BodyVelocity4.Velocity = _BodyVelocity4.Velocity - _CurrentCamera.CFrame.LookVector * (v145.Z * (u109 * 50))
            end
            if v145.Z < 0 then
                _BodyVelocity4.Velocity = _BodyVelocity4.Velocity - _CurrentCamera.CFrame.LookVector * (v145.Z * (u109 * 50))
            end
        end
    end)
end

local u147 = false
local v148 = u1
local v149 = {
    Title = 'Night Slayer Hub Loaded! - 99 Night in the Forest',
    Icon = 'star',
    IconThemed = true,
    Content = "DYHUB'S TEAM | Join our (dsc.gg/kDTFvZJ66)",
    Buttons = {
        {
            Title = 'Cancel',
            Variant = 'Secondary',
            Callback = function() end,
        },
        {
            Title = 'Continue',
            Icon = 'arrow-right',
            Callback = function()
                u147 = true
            end,
            Variant = 'Primary',
        },
    },
}

u1.Popup(v148, v149)

local u150 = u6
local u151 = u130
local u152 = u110
local u153 = u109
local u154 = u8
local u155 = u7
local v156 = u1
local u157 = _LocalPlayer
local u158 = u108
local u159 = _Workspace
local u160 = u33

repeat
    task.wait()
until u147

local v161 = v156:CreateWindow({
    Folder = 'Night Slayer Hub',
    Author = 'STELLAR',
    Title = 'Night Slayer Hub',
    IconThemed = true,
    Icon = 'star',
    Author = 'Night Slayer Hub (discord.gg/TnEvytWux)',
    Size = UDim2.fromOffset(400, 400),
    Transparent = true,
    Theme = 'Dark',
    SideBarWidth = 177,
    ScrollBarEnabled = true,
})

v161:EditOpenButton({
    Title = 'Open Night Slayer',
    Icon = 'star',
    CornerRadius = UDim.new(0, 6),
    StrokeThickness = 2,
    Color = ColorSequence.new(Color3.fromRGB(30, 30, 30), Color3.fromRGB(255, 255, 255)),
    Draggable = true,
})

local u162 = {
    Main = v161:Tab({
        Title = 'Main',
        Icon = 'rocket',
        Desc = 'Stellar',
    }),
    Combat = v161:Tab({
        Title = 'Combat',
        Icon = 'sword',
        Desc = 'Stellar',
    }),
    Auto = v161:Tab({
        Title = 'Auto',
        Icon = 'wrench',
        Desc = 'Stellar',
    }),
    esp = v161:Tab({
        Title = 'Esp',
        Icon = 'eye',
        Desc = 'Stellar',
    }),
    br = v161:Tab({
        Title = 'Bring',
        Icon = 'package',
        Desc = 'Stellar',
    }),
    Tp = v161:Tab({
        Title = 'Teleport',
        Icon = 'map',
        Desc = 'Stellar',
    }),
    Fly = v161:Tab({
        Title = 'Player',
        Icon = 'user',
        Desc = 'Stellar',
    }),
    More = v161:Tab({
        Title = 'Other',
        Icon = 'crown',
        Desc = 'Stellar',
    }),
    Misc = v161:Tab({
        Title = 'Settings',
        Icon = 'settings',
        Desc = 'Stellar',
    }),
}

v161:SelectTab(1)
u162.Combat:Section({
    Title = 'Aura',
    Icon = 'star',
})
u162.Combat:Toggle({
    Title = 'Kill Aura',
    Value = false,
    Callback = function(p163)
        u150 = p163

        if p163 then
            task.spawn(u46)
        else
            local v164, _ = u160(false)

            u37(v164)
        end
    end,
})
u162.Combat:Toggle({
    Title = 'Chop Aura',
    Value = false,
    Callback = function(p165)
        u155 = p165

        if p165 then
            task.spawn(u66)
        else
            local v166, _ = u160(true)

            u37(v166)
        end
    end,
})
u162.Combat:Section({
    Title = 'Settings',
    Icon = 'settings',
})
u162.Combat:Slider({
    Title = 'Aura Radius',
    Value = {
        Min = 50,
        Max = 500,
        Default = 50,
    },
    Callback = function(p167)
        u154 = math.clamp(p167, 10, 500)
    end,
})
u162.Main:Section({
    Title = 'Auto Feed',
    Icon = 'utensils',
})
u162.Main:Dropdown({
    Title = 'Select Food',
    Desc = 'Choose the food',
    Values = v15,
    Value = u12,
    Multi = true,
    Callback = function(p168)
        u12 = p168
    end,
})
u162.Main:Input({
    Title = 'Feed %',
    Desc = 'Eat when hunger reaches this %',
    Value = tostring(u13),
    Placeholder = 'Ex: 75',
    Numeric = true,
    Callback = function(p169)
        local v170 = tonumber(p169)

        if v170 then
            u13 = math.clamp(v170, 0, 100)
        end
    end,
})
u162.Main:Toggle({
    Title = 'Auto Feed',
    Value = false,
    Callback = function(p171)
        u11 = p171

        if p171 then
            task.spawn(function()
                while u11 do
                    task.wait(0.075)

                    if wiki(u12) == 0 then
                        u11 = false

                        u162.Combat:Find('Auto Feed'):SetValue(false)
                        notifeed(u12)

                        break
                    end
                    if ghn() <= u13 then
                        feed(u12)
                    end
                end
            end)
        end
    end,
})
u162.Auto:Section({
    Title = 'Auto Farm Log',
    Icon = 'axe',
})

local function u175(p172, p173, p174)
    game:GetService('StarterGui'):SetCore('SendNotification', {
        Title = p172,
        Text = p173,
        Duration = p174 or 2,
    })
end

local u176 = false
local u177 = false
local u178 = nil
local u179 = nil
local _Players2 = game:GetService('Players')
local _VirtualInputManager = game:GetService('VirtualInputManager')
local _RunService = game:GetService('RunService')
local _LocalPlayer2 = _Players2.LocalPlayer
local u184 = 0
local u185 = 0.3

local function u190()
    if u177 then
        local v186 = tick()

        if v186 - u184 >= u185 then
            local _ViewportSize = workspace.CurrentCamera.ViewportSize
            local v188 = _ViewportSize.X - 10
            local v189 = _ViewportSize.Y * 0.75

            _VirtualInputManager:SendMouseButtonEvent(v188, v189, 0, true, game, 0)
            _VirtualInputManager:SendMouseButtonEvent(v188, v189, 0, false, game, 0)

            u184 = v186
        end
    else
        return
    end
end
local function u193()
    local _Character2 = _LocalPlayer2.Character

    if not (_Character2 and _Character2:FindFirstChild('HumanoidRootPart')) then
        return false
    end

    u178 = _Character2.HumanoidRootPart.CFrame

    local v192 = _Character2.HumanoidRootPart.Position + Vector3.new(0, 350, 0)

    _Character2.HumanoidRootPart.CFrame = CFrame.new(v192)

    task.wait(0.5)

    _Character2.HumanoidRootPart.Anchored = true

    print('AutoFarmLogs', "Please don't do anything or touch", 2)

    return true
end
local function u195()
    local _Character3 = _LocalPlayer2.Character

    if _Character3 and _Character3:FindFirstChild('HumanoidRootPart') then
        _Character3.HumanoidRootPart.Anchored = false

        if u178 then
            _Character3.HumanoidRootPart.CFrame = u178
        end

        print('AutoFarmLogs', 'AutoFarm Done', 2)
    end
end
local function u218()
    local _Character4 = _LocalPlayer2.Character

    if not (_Character4 and _Character4:FindFirstChild('HumanoidRootPart')) then
        print('AutoFarmLogs', 'Player character not found!', 3)

        return false
    end

    local _Position = _Character4.HumanoidRootPart.Position
    local v198 = 0

    if not workspace:FindFirstChild('Map') then
        print('AutoFarmLogs', "You're not in the game!", 3)

        return false
    end

    local function v217(p199, p200)
        if not p199 then
            return 0
        end

        local v201, v202, v203 = pairs(p199:GetChildren())
        local v204 = 0

        while true do
            local u205

            v203, u205 = v201(v202, v203)

            if v203 == nil then
                break
            end

            local v206 = false

            if u205.Name ~= 'Small Tree' or not u205:IsA('Model') then
                if u205:IsA('Model') then
                    local v207 = u205:FindFirstChild('Leaves') ~= nil
                    local v208 = u205:FindFirstChild('Trunk') ~= nil or u205:FindFirstChild('trunk') ~= nil

                    if v207 or u205:FindFirstChild('Wood') ~= nil then
                        v206 = not v208 and true or v206
                    end
                end
            else
                v206 = true
            end
            if v206 then
                v204 = v204 + 1

                local u209 = Vector3.new(_Position.X + math.random(-3, 3), _Position.Y - 5, _Position.Z + math.random(-3, 3))

                pcall(function()
                    if u205.PrimaryPart then
                        u205:SetPrimaryPartCFrame(CFrame.new(u209))
                    else
                        local _BasePart2 = u205:FindFirstChildOfClass('BasePart')

                        if _BasePart2 then
                            local v211 = u209 - _BasePart2.Position
                            local v212 = u205
                            local v213, v214, v215 = pairs(v212:GetDescendants())

                            while true do
                                local v216

                                v215, v216 = v213(v214, v215)

                                if v215 == nil then
                                    break
                                end
                                if v216:IsA('BasePart') then
                                    v216.CFrame = v216.CFrame + v211
                                end
                            end
                        end
                    end
                end)
                task.wait(0.05)
            end
        end

        if v204 > 0 then
            print('AutoFarmLogs', 'Wait! ' .. v204 .. ' ' .. p200, 1)
        end

        return v204
    end

    if workspace.Map:FindFirstChild('Landmarks') then
        v198 = v198 + v217(workspace.Map.Landmarks, 'Landmarks')
    end
    if workspace.Map:FindFirstChild('Foliage') then
        v198 = v198 + v217(workspace.Map.Foliage, 'Foliage')
    end

    print('AutoFarmLogs', 'AutoFarm Start ' .. v198 .. ' Equip your Axe', 3)

    return v198 > 0
end
local function u234()
    u175('AutoFarmLogs', 'Wait.', 2)

    local _Character5 = _LocalPlayer2.Character

    if not (_Character5 and _Character5:FindFirstChild('HumanoidRootPart')) then
        print('AutoFarmLogs', 'Player not found!', 3)

        return false
    end

    local _Position2 = _Character5.HumanoidRootPart.Position
    local v221 = 0

    if not workspace:FindFirstChild('Items') then
        print('AutoFarmLogs', "You're not in the game?", 3)

        return false
    end

    local v222, v223, v224 = pairs(workspace.Items:GetChildren())

    while true do
        local u225

        v224, u225 = v222(v223, v224)

        if v224 == nil then
            break
        end
        if u225:FindFirstChild('Meshes/log_Cylinder') then
            v221 = v221 + 1

            local u226 = Vector3.new(_Position2.X + math.random(-4, 4), _Position2.Y + 1, _Position2.Z + math.random(-4, 4))

            pcall(function()
                if u225.PrimaryPart then
                    u225:SetPrimaryPartCFrame(CFrame.new(u226))
                else
                    local _BasePart3 = u225:FindFirstChildOfClass('BasePart')

                    if _BasePart3 then
                        local v228 = u226 - _BasePart3.Position
                        local v229 = u225
                        local v230, v231, v232 = pairs(v229:GetChildren())

                        while true do
                            local v233

                            v232, v233 = v230(v231, v232)

                            if v232 == nil then
                                break
                            end
                            if v233:IsA('BasePart') then
                                v233.CFrame = v233.CFrame + v228
                            end
                        end
                    end
                end
            end)
            task.wait(0.03)
        end
    end

    return v221 > 0
end

u162.Auto:Toggle({
    Title = 'Auto Farm Log (Fix)',
    Default = false,
    Callback = function(p235)
        u176 = p235
        u177 = p235

        if p235 then
            u175('AutoFarmLogs', 'AutoFarm Started', 2)

            if u193() then
                task.wait(1)

                if u218() then
                    task.wait(2)

                    u179 = _RunService.Heartbeat:Connect(u190)
                end
            end
        else
            u175('AutoFarmLogs', 'AutoFarm Stopped!', 2)

            if u179 then
                u179:Disconnect()

                u179 = nil
            end

            u195()
            task.spawn(function()
                task.wait(0.5)
                u234()
            end)
        end
    end,
})
u162.Auto:Section({
    Title = 'Safe Campfire',
    Icon = 'flame',
})

getgenv().Lowhp = false
getgenv().AutoCampAtNight = false

u162.Auto:Toggle({
    Title = 'Auto to Campfire (Low HP)',
    Default = false,
    Callback = function(p236)
        getgenv().Lowhp = p236

        if p236 then
            task.spawn(function()
                local v237 = Vector3.new(0, 8, 0)

                while getgenv().Lowhp do
                    local v238 = u157.Character or u157.CharacterAdded:Wait()
                    local _Humanoid2 = v238:FindFirstChildOfClass('Humanoid')
                    local _HumanoidRootPart7 = v238:FindFirstChild('HumanoidRootPart')

                    if _Humanoid2 and _HumanoidRootPart7 then
                        local v241 = _Humanoid2.Health / _Humanoid2.MaxHealth
                        local _Magnitude = (_HumanoidRootPart7.Position - v237).Magnitude

                        if v241 <= 0.4 and 33 < _Magnitude then
                            _HumanoidRootPart7.CFrame = CFrame.new(v237)

                            task.wait(3)
                        else
                            task.wait(1)
                        end
                    else
                        task.wait(1)
                    end
                end
            end)
        end
    end,
})
u162.Auto:Toggle({
    Title = 'Auto to Campfire (At Night - Once per Night)',
    Default = false,
    Callback = function(p243)
        getgenv().AutoCampAtNight = p243

        if p243 then
            task.spawn(function()
                local v244 = false

                while getgenv().AutoCampAtNight do
                    local _HumanoidRootPart8 = (u157.Character or u157.CharacterAdded:Wait()):FindFirstChild('HumanoidRootPart')
                    local _Lighting = game:GetService('Lighting')

                    if _HumanoidRootPart8 and _Lighting then
                        local v247 = tonumber(string.split(_Lighting.TimeOfDay, ':')[1])

                        if v247 then
                            if not v244 and (0 <= v247 and v247 < 5) then
                                _HumanoidRootPart8.CFrame = CFrame.new(Vector3.new(0, 8, 0))
                                v244 = true
                            end
                            if v247 >= 5 then
                                v244 = false
                            end
                        end
                    end

                    task.wait(1)
                end
            end)
        end
    end,
})
u162.Auto:Section({
    Title = 'Auto Upgrade Campfire',
    Icon = 'flame',
})

local u248 = false

u162.Auto:Dropdown({
    Title = 'Auto Upgrade Campfire',
    Desc = 'Choose the items',
    Values = u22,
    Multi = true,
    AllowNone = true,
    Callback = function(p249)
        local v250, v251, v252 = ipairs(u22)

        while true do
            local v253

            v252, v253 = v250(v251, v252)

            if v252 == nil then
                break
            end

            u14[v253] = table.find(p249, v253) ~= nil
        end
    end,
})
u162.Auto:Toggle({
    Title = 'Auto Upgrade Campfire',
    Value = false,
    Callback = function(p254)
        u248 = p254

        if p254 then
            task.spawn(function()
                if not u248 then
                    return
                end

                local v255, v256, v257 = pairs(u14)

                if v264 then
                    local v258, v259, v260 = ipairs(workspace:WaitForChild('Items'):GetChildren())

                    v257 = v263

                    local v261 = 0

                    while true do
                        local v262

                        v260, v262 = v258(v259, v260)

                        if v260 == nil then
                            break
                        end
                        if v262.Name == v263 then
                            u81(v262, u23)

                            v261 = v261 + 1

                            if v261 >= 3 then
                                break
                            end
                        end
                    end
                else
                    v257 = v263
                end

                local v263, v264 = v255(v256, v257)

                if v263 ~= nil then
                else
                end

                task.wait(2)
            end)
        end
    end,
})
u162.Auto:Section({
    Title = 'Auto Cook Food',
    Icon = 'flame',
})
u162.Auto:Dropdown({
    Title = 'Auto Cook Food',
    Values = u24,
    Multi = true,
    AllowNone = true,
    Callback = function(p265)
        local v266, v267, v268 = ipairs(u24)

        while true do
            local v269

            v268, v269 = v266(v267, v268)

            if v268 == nil then
                break
            end

            u25[v269] = table.find(p265, v269) ~= nil
        end
    end,
})
u162.Auto:Toggle({
    Title = 'Auto Cook Food',
    Value = false,
    Callback = function(p270)
        u26 = p270
    end,
})
coroutine.wrap(function()
    while true do
        if u26 then
            local v271, v272, v273 = pairs(u25)

            while true do
                local v274

                v273, v274 = v271(v272, v273)

                if v273 == nil then
                    break
                end
                if v274 then
                    local v275, v276, v277 = ipairs(u159:WaitForChild('Items'):GetChildren())
                    local v278 = v273

                    while true do
                        local v279

                        v277, v279 = v275(v276, v277)

                        if v277 == nil then
                            break
                        end
                        if v279.Name == v278 then
                            u81(v279, u23)
                        end
                    end
                end
            end
        end

        task.wait(0.5)
    end
end)()
u162.Tp:Section({
    Title = 'Teleport',
    Icon = 'map',
})
u162.Tp:Toggle({
    Title = 'Scan Map (Essential)',
    Default = false,
    Callback = function(p280)
        getgenv().scan_map = p280

        task.spawn(function()
            local _LocalPlayer3 = game:GetService('Players').LocalPlayer
            local _HumanoidRootPart9 = (_LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart', 3)

            if _HumanoidRootPart9 then
                local _Map2 = workspace:FindFirstChild('Map')

                if _Map2 then
                    local v284 = _Map2:FindFirstChild('Foliage') or _Map2:FindFirstChild('Landmarks')

                    if v284 then
                        while getgenv().scan_map do
                            local v285, v286, v287 = ipairs(v284:GetChildren())
                            local v288 = {}

                            while true do
                                local v289

                                v287, v289 = v285(v286, v287)

                                if v287 == nil then
                                    break
                                end
                                if v289.Name == 'Small Tree' and v289:IsA('Model') then
                                    local v290 = v289:FindFirstChild('Trunk') or v289.PrimaryPart

                                    if v290 then
                                        table.insert(v288, v290)
                                    end
                                end
                            end

                            local v291, v292, v293 = ipairs(v288)

                            while true do
                                local v294

                                v293, v294 = v291(v292, v293)

                                if v293 == nil or not getgenv().scan_map then
                                    break
                                end
                                if v294 and v294.Parent then
                                    local _CFrame = v294.CFrame
                                    local _RightVector = _CFrame.RightVector
                                    local v297 = _CFrame.Position + _RightVector * 69

                                    _HumanoidRootPart9.CFrame = CFrame.new(v297)

                                    task.wait(0.01)
                                end
                            end
                        end
                    end
                else
                    return
                end
            else
                return
            end
        end)
    end,
})
u162.Tp:Button({
    Title = 'Teleport to Campfire',
    Locked = false,
    Callback = function()
        tp1()
    end,
})
u162.Tp:Button({
    Title = 'Teleport to Stronghold',
    Locked = false,
    Callback = function()
        u107()
    end,
})
u162.Tp:Button({
    Title = 'Teleport to Safe Zone',
    Callback = function()
        if not workspace:FindFirstChild('SafeZonePart') then
            local _Part = Instance.new('Part')

            _Part.Name = 'SafeZonePart'
            _Part.Size = Vector3.new(50, 50, 50)
            _Part.Position = Vector3.new(0, 105, 0)
            _Part.Anchored = true
            _Part.CanCollide = false
            _Part.Transparency = 0.8
            _Part.Color = Color3.fromRGB(255, 255, 255)
            _Part.Parent = workspace
        end

        (u157.Character or u157.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(0, 110, 0)
    end,
})
u162.Tp:Button({
    Title = 'Teleport to Trader (Bunny Foot)',
    Callback = function()
        local v299 = Vector3.new(-37.08, 3.98, -16.33);

        (u157.Character or u157.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(v299)
    end,
})
u162.Tp:Section({
    Title = 'Tree',
    Icon = 'tree-deciduous',
})
u162.Tp:Button({
    Title = 'Teleport to Random Tree',
    Callback = function()
        local _LocalPlayer4 = game:GetService('Players').LocalPlayer
        local _HumanoidRootPart10 = (_LocalPlayer4.Character or _LocalPlayer4.CharacterAdded:Wait()):FindFirstChild('HumanoidRootPart', 3)

        if _HumanoidRootPart10 then
            local _Map3 = workspace:FindFirstChild('Map')

            if _Map3 then
                local v303 = _Map3:FindFirstChild('Foliage') or _Map3:FindFirstChild('Landmarks')

                if v303 then
                    local v304, v305, v306 = ipairs(v303:GetChildren())
                    local v307 = {}

                    while true do
                        local v308

                        v306, v308 = v304(v305, v306)

                        if v306 == nil then
                            break
                        end
                        if v308.Name == 'Small Tree' and v308:IsA('Model') then
                            local v309 = v308:FindFirstChild('Trunk') or v308.PrimaryPart

                            if v309 then
                                table.insert(v307, v309)
                            end
                        end
                    end

                    if #v307 > 0 then
                        local _CFrame2 = v307[math.random(1, #v307)].CFrame
                        local _RightVector2 = _CFrame2.RightVector
                        local v312 = _CFrame2.Position + _RightVector2 * 3

                        _HumanoidRootPart10.CFrame = CFrame.new(v312)
                    end
                end
            else
                return
            end
        else
            return
        end
    end,
})
u162.Tp:Section({
    Title = 'Children',
    Icon = 'eye',
})

local u314 = u162.Tp:Dropdown({
    Title = 'Select Child',
    Values = u102,
    Multi = false,
    AllowNone = true,
    Callback = function(p313)
        u103 = p313[#p313] or u102[1] or nil
    end,
})

u162.Tp:Button({
    Title = 'Refresh List',
    Locked = false,
    Callback = function()
        local v315, v316 = u100()

        u102 = v316
        u101 = v315

        if #u102 <= 0 then
            u103 = nil

            u314:Refresh({
                'No child found',
            })
        else
            u103 = u102[1]

            u314:Refresh(u102)
        end
    end,
})
u162.Tp:Button({
    Title = 'Teleport to Child',
    Locked = false,
    Callback = function()
        if u103 and u101 then
            local v317, v318, v319 = ipairs(u102)

            while true do
                local v320

                v319, v320 = v317(v318, v319)

                if v319 == nil then
                    break
                end
                if v320 == u103 then
                    local v321 = u101[v319]

                    if v321 then
                        local v322 = v321.PrimaryPart or v321:FindFirstChildWhichIsA('BasePart')
                        local v323 = v322 and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

                        if v323 then
                            v323.CFrame = v322.CFrame + Vector3.new(0, 5, 0)
                        end
                    end

                    break
                end
            end
        end
    end,
})
u162.Tp:Section({
    Title = 'Chest',
    Icon = 'box',
})

local u325 = u162.Tp:Dropdown({
    Title = 'Select Chest',
    Values = u91,
    Multi = false,
    AllowNone = true,
    Callback = function(p324)
        u92 = p324[#p324] or u91[1] or nil
    end,
})

u162.Tp:Button({
    Title = 'Refresh List',
    Locked = false,
    Callback = function()
        local v326, v327 = u89()

        u91 = v327
        u90 = v326

        if #u91 <= 0 then
            u92 = nil

            u325:Refresh({
                'No chests found',
            })
        else
            u92 = u91[1]

            u325:Refresh(u91)
        end
    end,
})
u162.Tp:Button({
    Title = 'Teleport to Chest',
    Locked = false,
    Callback = function()
        if u92 and u90 then
            local v328, v329, v330 = ipairs(u91)
            local v331 = 1

            while true do
                local v332

                v330, v332 = v328(v329, v330)

                if v330 == nil then
                    v330 = v331

                    break
                end
                if v332 == u92 then
                    break
                end
            end

            local v333 = u90[v330]

            if v333 then
                local v334 = v333.PrimaryPart or v333:FindFirstChildWhichIsA('BasePart')
                local v335 = v334 and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

                if v335 then
                    v335.CFrame = v334.CFrame + Vector3.new(0, 5, 0)
                end
            end
        end
    end,
})
u162.br:Section({
    Title = 'Junk',
    Icon = 'box',
})
u162.br:Dropdown({
    Title = 'Select Junk Items',
    Desc = 'Choose items to bring',
    Values = v18,
    Multi = true,
    AllowNone = true,
    Callback = function(p336)
        u19 = p336
    end,
})
u162.br:Button({
    Title = 'Bring Junk Items',
    Locked = false,
    Callback = function()
        local _LocalPlayer5 = game.Players.LocalPlayer

        if _LocalPlayer5.Character and _LocalPlayer5.Character:FindFirstChild('HumanoidRootPart') then
            local v338 = _LocalPlayer5.Character.HumanoidRootPart.Position + Vector3.new(2, 0, 0)
            local v339, v340, v341 = ipairs(u19)

            while true do
                local v342

                v341, v342 = v339(v340, v341)

                if v341 == nil then
                    break
                end

                local v343, v344, v345 = ipairs(workspace:GetDescendants())

                while true do
                    local v346

                    v345, v346 = v343(v344, v345)

                    if v345 == nil then
                        break
                    end
                    if v346.Name == v342 and (v346:IsA('BasePart') or v346:IsA('Model')) and (v346.PrimaryPart or v346:FindFirstChildWhichIsA('BasePart')) then
                        u81(v346, v338)
                    end
                end
            end
        end
    end,
})
u162.br:Section({
    Title = 'Fuel',
    Icon = 'flame',
})

local u347 = {}

u162.br:Dropdown({
    Title = 'Select Fuel Items',
    Desc = 'Choose items to bring',
    Values = {
        'Log',
        'Chair',
        'Coal',
        'Fuel Canister',
        'Oil Barrel',
    },
    Multi = true,
    AllowNone = true,
    Callback = function(p348)
        u347 = p348
    end,
})
u162.br:Button({
    Title = 'Bring Fuel Items',
    Locked = false,
    Callback = function()
        local _LocalPlayer6 = game.Players.LocalPlayer

        if _LocalPlayer6.Character and _LocalPlayer6.Character:FindFirstChild('HumanoidRootPart') then
            local v350 = _LocalPlayer6.Character.HumanoidRootPart.Position + Vector3.new(2, 0, 0)
            local v351, v352, v353 = ipairs(u347)
            local v354 = 0

            while true do
                local v355

                v353, v355 = v351(v352, v353)

                if v353 == nil then
                    break
                end

                local v356, v357, v358 = ipairs(workspace:GetDescendants())

                while true do
                    local v359

                    v358, v359 = v356(v357, v358)

                    if v358 == nil then
                        break
                    end
                    if v359.Name == v355 and (v359:IsA('BasePart') or v359:IsA('Model')) then
                        u81(v359, v350)

                        v354 = v354 + 1
                    end
                end
            end
        end
    end,
})
u162.br:Section({
    Title = 'Food',
    Icon = 'utensils',
})

local u360 = {}

u162.br:Dropdown({
    Title = 'Select Food Items',
    Desc = 'Choose items to bring',
    Values = {
        'Cake',
        'Cooked Steak',
        'Cooked Morsel',
        'Steak',
        'Morsel',
        'Berry',
        'Carrot',
    },
    Multi = true,
    AllowNone = true,
    Callback = function(p361)
        u360 = p361
    end,
})
u162.br:Button({
    Title = 'Bring Food Items',
    Locked = false,
    Callback = function()
        local _LocalPlayer7 = game.Players.LocalPlayer

        if _LocalPlayer7.Character and _LocalPlayer7.Character:FindFirstChild('HumanoidRootPart') then
            local v363 = _LocalPlayer7.Character.HumanoidRootPart.Position + Vector3.new(2, 0, 0)
            local v364, v365, v366 = ipairs(u360)

            while true do
                local v367

                v366, v367 = v364(v365, v366)

                if v366 == nil then
                    break
                end

                local v368, v369, v370 = ipairs(workspace:GetDescendants())

                while true do
                    local v371

                    v370, v371 = v368(v369, v370)

                    if v370 == nil then
                        break
                    end
                    if v371.Name == v367 and (v371:IsA('BasePart') or v371:IsA('Model')) and (v371.PrimaryPart or v371:FindFirstChildWhichIsA('BasePart')) then
                        u81(v371, v363)
                    end
                end
            end
        end
    end,
})
u162.br:Section({
    Title = 'Medicine',
    Icon = 'bandage',
})
u162.br:Dropdown({
    Title = 'Select Medical Items',
    Desc = 'Choose items to bring',
    Values = v20,
    Multi = true,
    AllowNone = true,
    Callback = function(p372)
        u21 = p372
    end,
})
u162.br:Button({
    Title = 'Bring Medical Items',
    Locked = false,
    Callback = function()
        local _LocalPlayer8 = game.Players.LocalPlayer

        if _LocalPlayer8.Character and _LocalPlayer8.Character:FindFirstChild('HumanoidRootPart') then
            local v374 = _LocalPlayer8.Character.HumanoidRootPart.Position + Vector3.new(2, 0, 0)
            local v375, v376, v377 = ipairs(u21)

            while true do
                local v378

                v377, v378 = v375(v376, v377)

                if v377 == nil then
                    break
                end

                local v379, v380, v381 = ipairs(workspace:GetDescendants())

                while true do
                    local v382

                    v381, v382 = v379(v380, v381)

                    if v381 == nil then
                        break
                    end
                    if v382.Name == v378 and (v382:IsA('BasePart') or v382:IsA('Model')) and (v382.PrimaryPart or v382:FindFirstChildWhichIsA('BasePart')) then
                        u81(v382, v374)
                    end
                end
            end
        end
    end,
})
u162.br:Section({
    Title = 'Equipment',
    Icon = 'sword',
})

local u383 = {}

u162.br:Dropdown({
    Title = 'Select Equipment Items',
    Desc = 'Choose items to bring',
    Values = {
        'Revolver',
        'Rifle',
        'Leather Body',
        'Iron Body',
        'Revolver Ammo',
        'Rifle Ammo',
        'Giant Sack',
        'Good Sack',
        'Strong Axe',
        'Good Axe',
    },
    Multi = true,
    AllowNone = true,
    Callback = function(p384)
        u383 = p384
    end,
})
u162.br:Button({
    Title = 'Bring Equipment Items',
    Locked = false,
    Callback = function()
        local _LocalPlayer9 = game.Players.LocalPlayer

        if _LocalPlayer9.Character and _LocalPlayer9.Character:FindFirstChild('HumanoidRootPart') then
            local v386 = _LocalPlayer9.Character.HumanoidRootPart.Position + Vector3.new(2, 0, 0)
            local v387, v388, v389 = ipairs(u383)

            while true do
                local v390

                v389, v390 = v387(v388, v389)

                if v389 == nil then
                    break
                end

                local v391, v392, v393 = ipairs(workspace:GetDescendants())

                while true do
                    local v394

                    v393, v394 = v391(v392, v393)

                    if v393 == nil then
                        break
                    end
                    if v394.Name == v390 and (v394:IsA('BasePart') or v394:IsA('Model')) and (v394.PrimaryPart or v394:FindFirstChildWhichIsA('BasePart')) then
                        u81(v394, v386)
                    end
                end
            end
        end
    end,
})
u162.Fly:Section({
    Title = 'Main',
    Icon = 'eye',
})
u162.Fly:Slider({
    Title = 'Fly Speed',
    Value = {
        Min = 1,
        Max = 20,
        Default = 1,
    },
    Callback = function(p395)
        u153 = p395

        if u152 then
            task.spawn(function()
                while u152 do
                    task.wait(0.1)

                    if game:GetService('UserInputService').TouchEnabled then
                        local _Character6 = _Players2.LocalPlayer.Character

                        if _Character6 then
                            _Character6 = _Players2.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
                        end
                        if _Character6 and _Character6:FindFirstChild('BodyVelocity') then
                            local _BodyVelocity5 = _Character6:FindFirstChild('BodyVelocity')

                            _BodyVelocity5.Velocity = _BodyVelocity5.Velocity.Unit * (u153 * 50)
                        end
                    end
                end
            end)
        end
    end,
})
u162.Fly:Toggle({
    Title = 'Enable Fly',
    Value = false,
    Callback = function(p398)
        u158 = p398

        if u158 then
            if game:GetService('UserInputService').TouchEnabled then
                u146()
            else
                u127()
            end
        else
            u128()
            u151()
        end
    end,
})

local _Players3 = game:GetService('Players')
local u400 = 16
local u401 = 50

local function u404(p402)
    local _Character7 = _Players3.LocalPlayer.Character

    if _Character7 then
        _Character7 = _Players3.LocalPlayer.Character:FindFirstChildOfClass('Humanoid')
    end
    if _Character7 then
        _Character7.WalkSpeed = p402
    end
end
local function u407(p405)
    local _Character8 = _Players3.LocalPlayer.Character

    if _Character8 then
        _Character8 = _Players3.LocalPlayer.Character:FindFirstChildOfClass('Humanoid')
    end
    if _Character8 then
        _Character8.JumpPower = p405
    end
end

u162.Fly:Slider({
    Title = 'Speed',
    Value = {
        Min = 16,
        Max = 300,
        Default = 16,
    },
    Callback = function(p408)
        u400 = p408
    end,
})
u162.Fly:Toggle({
    Title = 'Enable Speed',
    Value = false,
    Callback = function(p409)
        u404(p409 and u400 or 16)
    end,
})
u162.Fly:Slider({
    Title = 'Jump',
    Value = {
        Min = 10,
        Max = 300,
        Default = 50,
    },
    Callback = function(p410)
        u401 = p410
    end,
})
u162.Fly:Toggle({
    Title = 'Enable Jump',
    Value = false,
    Callback = function(p411)
        u407(p411 and u401 or 16)
    end,
})

local _Players4 = game:GetService('Players')
local _RunService2 = game:GetService('RunService')
local u414 = nil

u162.Fly:Toggle({
    Title = 'No Clip',
    Value = false,
    Callback = function(p415)
        if p415 then
            u414 = _RunService2.Stepped:Connect(function()
                local _Character9 = _Players4.LocalPlayer.Character

                if _Character9 then
                    local v417, v418, v419 = ipairs(_Character9:GetDescendants())

                    while true do
                        local v420

                        v419, v420 = v417(v418, v419)

                        if v419 == nil then
                            break
                        end
                        if v420:IsA('BasePart') then
                            v420.CanCollide = false
                        end
                    end
                end
            end)
        elseif u414 then
            u414:Disconnect()

            u414 = nil
        end
    end,
})

local _UserInputService2 = game:GetService('UserInputService')
local _Players5 = game:GetService('Players')
local u423 = nil

u162.Fly:Toggle({
    Title = 'Infinite Jump',
    Value = false,
    Callback = function(p424)
        if p424 then
            u423 = _UserInputService2.JumpRequest:Connect(function()
                local _Character10 = _Players5.LocalPlayer.Character

                if _Character10 then
                    _Character10 = _Character10:FindFirstChildOfClass('Humanoid')
                end
                if _Character10 then
                    _Character10:ChangeState(Enum.HumanoidStateType.Jumping)
                end
            end)
        elseif u423 then
            u423:Disconnect()

            u423 = nil
        end
    end,
})

function createESPText(p426, p427, p428)
    if not p426:FindFirstChild('ESPTexto') then
        local _BillboardGui = Instance.new('BillboardGui')

        _BillboardGui.Name = 'ESPTexto'
        _BillboardGui.Adornee = p426
        _BillboardGui.Size = UDim2.new(0, 100, 0, 20)
        _BillboardGui.StudsOffset = Vector3.new(0, 2.5, 0)
        _BillboardGui.AlwaysOnTop = true
        _BillboardGui.MaxDistance = 300

        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.Parent = _BillboardGui
        _TextLabel.Size = UDim2.new(1, 0, 1, 0)
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.Text = p427
        _TextLabel.TextColor3 = p428 or Color3.fromRGB(255, 255, 0)
        _TextLabel.TextStrokeTransparency = 0.2
        _TextLabel.TextScaled = true
        _TextLabel.Font = Enum.Font.GothamBold
        _BillboardGui.Parent = p426
    end
end

local function u440(p431, p432)
    local v433, v434

    if p432 == 'item' then
        v433 = workspace:FindFirstChild('Items')
        v434 = Color3.fromRGB(0, 255, 0)
    else
        if p432 ~= 'mob' then
            return
        end

        v433 = workspace:FindFirstChild('Characters')
        v434 = Color3.fromRGB(255, 255, 0)
    end
    if v433 then
        local v435, v436, v437 = ipairs(v433:GetChildren())

        while true do
            local v438

            v437, v438 = v435(v436, v437)

            if v437 == nil then
                break
            end
            if v438.Name == p431 then
                local v439 = v438:IsA('BasePart') and v438 and v438 or v438:FindFirstChildWhichIsA('BasePart')

                if v439 then
                    createESPText(v439, v438.Name, v434)
                end
            end
        end
    end
end
local function u453(p441, p442)
    local v443

    if p442 == 'item' then
        v443 = workspace:FindFirstChild('Items')
    else
        if p442 ~= 'mob' then
            return
        end

        v443 = workspace:FindFirstChild('Characters')
    end
    if v443 then
        local v444, v445, v446 = ipairs(v443:GetChildren())

        while true do
            local v447

            v446, v447 = v444(v445, v446)

            if v446 == nil then
                break
            end
            if v447.Name == p441 then
                local v448 = v447:IsA('BasePart') and v447 and v447 or v447:FindFirstChildWhichIsA('BasePart')

                if v448 then
                    local v449, v450, v451 = ipairs(v448:GetChildren())

                    while true do
                        local v452

                        v451, v452 = v449(v450, v451)

                        if v451 == nil then
                            break
                        end
                        if v452:IsA('BillboardGui') and v452.Name == 'ESPTexto' then
                            v452:Destroy()
                        end
                    end
                end
            end
        end
    end
end

local u454 = {}
local u455 = {}
local u456 = false
local u457 = false
local u458 = {}

u162.esp:Section({
    Title = 'Esp Items',
    Icon = 'package',
})
u162.esp:Dropdown({
    Title = 'Esp Items',
    Values = u16,
    Value = {},
    Multi = true,
    AllowNone = true,
    Callback = function(p459)
        u454 = p459

        if u456 then
            local v460, v461, v462 = ipairs(u16)

            while true do
                local v463

                v462, v463 = v460(v461, v462)

                if v462 == nil then
                    break
                end
                if table.find(u454, v463) then
                    u440(v463, 'item')
                else
                    u453(v463, 'item')
                end
            end
        else
            local v464, v465, v466 = ipairs(u16)

            while true do
                local v467

                v466, v467 = v464(v465, v466)

                if v466 == nil then
                    break
                end

                u453(v467, 'item')
            end
        end
    end,
})
u162.esp:Toggle({
    Title = 'Enable Esp',
    Value = false,
    Callback = function(p468)
        u456 = p468

        local v469, v470, v471 = ipairs(u16)

        while true do
            local v472

            v471, v472 = v469(v470, v471)

            if v471 == nil then
                break
            end
            if p468 and table.find(u454, v472) then
                u440(v472, 'item')
            else
                u453(v472, 'item')
            end
        end

        if p468 then
            local v473 = not u458.Items and workspace:FindFirstChild('Items')

            if v473 then
                u458.Items = v473.ChildAdded:Connect(function(p474)
                    local v475 = table.find(u454, p474.Name) and (p474:IsA('BasePart') and p474 and p474 or p474:FindFirstChildWhichIsA('BasePart'))

                    if v475 then
                        createESP(v475, p474.Name, Color3.fromRGB(0, 255, 0))
                    end
                end)
            end
        elseif u458.Items then
            u458.Items:Disconnect()

            u458.Items = nil
        end
    end,
})
u162.esp:Section({
    Title = 'Esp Entity',
    Icon = 'user',
})
u162.esp:Dropdown({
    Title = 'Esp Entity',
    Values = u17,
    Value = {},
    Multi = true,
    AllowNone = true,
    Callback = function(p476)
        u455 = p476

        if u457 then
            local v477, v478, v479 = ipairs(u17)

            while true do
                local v480

                v479, v480 = v477(v478, v479)

                if v479 == nil then
                    break
                end
                if table.find(u455, v480) then
                    u440(v480, 'mob')
                else
                    u453(v480, 'mob')
                end
            end
        else
            local v481, v482, v483 = ipairs(u17)

            while true do
                local v484

                v483, v484 = v481(v482, v483)

                if v483 == nil then
                    break
                end

                u453(v484, 'mob')
            end
        end
    end,
})
u162.esp:Toggle({
    Title = 'Enable Esp',
    Value = false,
    Callback = function(p485)
        u457 = p485

        local v486, v487, v488 = ipairs(u17)

        while true do
            local v489

            v488, v489 = v486(v487, v488)

            if v488 == nil then
                break
            end
            if p485 and table.find(u455, v489) then
                u440(v489, 'mob')
            else
                u453(v489, 'mob')
            end
        end

        if p485 then
            local v490 = not u458.Mobs and workspace:FindFirstChild('Characters')

            if v490 then
                u458.Mobs = v490.ChildAdded:Connect(function(p491)
                    local v492 = table.find(u455, p491.Name) and (p491:IsA('BasePart') and p491 and p491 or p491:FindFirstChildWhichIsA('BasePart'))

                    if v492 then
                        createESP(v492, p491.Name, Color3.fromRGB(255, 255, 0))
                    end
                end)
            end
        elseif u458.Mobs then
            u458.Mobs:Disconnect()

            u458.Mobs = nil
        end
    end,
})
u162.Main:Section({
    Title = 'Misc',
    Icon = 'settings',
})

local u493 = false
local u494 = nil
local u495 = {}

u162.Main:Toggle({
    Title = 'Instant Interact',
    Value = false,
    Callback = function(p496)
        u493 = p496

        if p496 then
            u495 = {}
            u494 = task.spawn(function()
                while u493 do
                    local v497, v498, v499 = ipairs(workspace:GetDescendants())

                    while true do
                        local v500

                        v499, v500 = v497(v498, v499)

                        if v499 == nil then
                            break
                        end
                        if v500:IsA('ProximityPrompt') then
                            if u495[v500] == nil then
                                u495[v500] = v500.HoldDuration
                            end

                            v500.HoldDuration = 0
                        end
                    end

                    task.wait(0.5)
                end
            end)
        else
            if u494 then
                u493 = false
            end

            local v501, v502, v503 = pairs(u495)

            while true do
                local v504

                v503, v504 = v501(v502, v503)

                if v503 == nil then
                    break
                end
                if v503 and v503:IsA('ProximityPrompt') then
                    v503.HoldDuration = v504
                end
            end

            u495 = {}
        end
    end,
})

local _RunService3 = game:GetService('RunService')
local _ReplicatedStorage2 = game:GetService('ReplicatedStorage')
local u507 = nil

u162.Main:Toggle({
    Title = 'Auto Stun Deer',
    Value = false,
    Callback = function(p508)
        if p508 then
            u507 = _RunService3.RenderStepped:Connect(function()
                pcall(function()
                    local _RemoteEvents = _ReplicatedStorage2:FindFirstChild('RemoteEvents')

                    if _RemoteEvents then
                        _RemoteEvents = _ReplicatedStorage2.RemoteEvents:FindFirstChild('DeerHitByTorch')
                    end

                    local _Characters = workspace:FindFirstChild('Characters')

                    if _Characters then
                        _Characters = workspace.Characters:FindFirstChild('Deer')
                    end
                    if _RemoteEvents and _Characters then
                        _RemoteEvents:InvokeServer(_Characters)
                    end
                end)
                task.wait(0.1)
            end)
        elseif u507 then
            u507:Disconnect()

            u507 = nil
        end
    end,
})
u162.Misc:Section({
    Title = 'Visual',
    Icon = 'lightbulb',
})

local _Lighting2 = game:GetService('Lighting')
local _RunService4 = game:GetService('RunService')
local _Ambient = _Lighting2.Ambient
local _Brightness = _Lighting2.Brightness
local _ClockTime = _Lighting2.ClockTime
local u516 = nil

u162.Misc:Toggle({
    Title = 'Full Bright',
    Default = false,
    Callback = function(p517)
        if p517 then
            _Lighting2.Ambient = Color3.new(1, 1, 1)
            _Lighting2.Brightness = 10
            _Lighting2.ClockTime = 14
            u516 = _RunService4.RenderStepped:Connect(function()
                if _Lighting2.ClockTime ~= 14 then
                    _Lighting2.ClockTime = 14
                end
                if _Lighting2.Brightness ~= 10 then
                    _Lighting2.Brightness = 10
                end
                if _Lighting2.Ambient ~= Color3.new(1, 1, 1) then
                    _Lighting2.Ambient = Color3.new(1, 1, 1)
                end
            end)
        else
            if u516 then
                u516:Disconnect()

                u516 = nil
            end

            _Lighting2.Ambient = _Ambient
            _Lighting2.Brightness = _Brightness
            _Lighting2.ClockTime = _ClockTime
        end
    end,
})

local _Lighting3 = game:GetService('Lighting')
local _RunService5 = game:GetService('RunService')
local _FogStart = _Lighting3.FogStart
local _FogEnd = _Lighting3.FogEnd
local _FogColor = _Lighting3.FogColor
local u523 = nil

u162.Misc:Toggle({
    Title = 'No Fog',
    Default = false,
    Callback = function(p524)
        if p524 then
            _Lighting3.FogStart = 0
            _Lighting3.FogEnd = 10000000000
            _Lighting3.FogColor = Color3.fromRGB(255, 255, 255)
            u523 = _RunService5.RenderStepped:Connect(function()
                if _Lighting3.FogStart ~= 0 then
                    _Lighting3.FogStart = 0
                end
                if _Lighting3.FogEnd ~= 10000000000 then
                    _Lighting3.FogEnd = 10000000000
                end
                if _Lighting3.FogColor ~= Color3.fromRGB(255, 255, 255) then
                    _Lighting3.FogColor = Color3.fromRGB(255, 255, 255)
                end
            end)
        else
            if u523 then
                u523:Disconnect()

                u523 = nil
            end

            _Lighting3.FogStart = _FogStart
            _Lighting3.FogEnd = _FogEnd
            _Lighting3.FogColor = _FogColor
        end
    end,
})

local _Lighting4 = game:GetService('Lighting')
local u526 = _Lighting4:FindFirstChild('VibrantEffect') or Instance.new('ColorCorrectionEffect')

u526.Name = 'VibrantEffect'
u526.Saturation = 0.9
u526.Contrast = 0.4
u526.Brightness = 0.1
u526.Enabled = false
u526.Parent = _Lighting4

u162.Misc:Toggle({
    Title = 'Vibrant Colors',
    Default = false,
    Callback = function(p527)
        if p527 then
            _Lighting4.Ambient = Color3.fromRGB(180, 180, 180)
            _Lighting4.OutdoorAmbient = Color3.fromRGB(170, 170, 170)
            _Lighting4.ColorShift_Top = Color3.fromRGB(255, 230, 200)
            _Lighting4.ColorShift_Bottom = Color3.fromRGB(200, 240, 255)
            u526.Enabled = true
        else
            _Lighting4.Ambient = Color3.new(0, 0, 0)
            _Lighting4.OutdoorAmbient = Color3.new(0, 0, 0)
            _Lighting4.ColorShift_Top = Color3.new(0, 0, 0)
            _Lighting4.ColorShift_Bottom = Color3.new(0, 0, 0)
            u526.Enabled = false
        end
    end,
})

local _RunService6 = game:GetService('RunService')
local _Stats = game:GetService('Stats')
local _CurrentCamera2 = workspace.CurrentCamera
local u531 = true
local u532 = true
local u533 = 0
local u534 = tick()
local u535 = 0

local function v538(p536)
    local _Text = Drawing.new('Text')

    _Text.Size = 16
    _Text.Position = Vector2.new(_CurrentCamera2.ViewportSize.X - 110, p536)
    _Text.Color = Color3.fromRGB(0, 255, 0)
    _Text.Center = false
    _Text.Outline = true
    _Text.Visible = true

    return _Text
end

local u539 = v538(10)
local u540 = v538(30)
local v541 = _CurrentCamera2

_CurrentCamera2.GetPropertyChangedSignal(v541, 'ViewportSize'):Connect(function()
    u539.Position = Vector2.new(_CurrentCamera2.ViewportSize.X - 110, 10)
    u540.Position = Vector2.new(_CurrentCamera2.ViewportSize.X - 110, 30)
end)
_RunService6.RenderStepped:Connect(function()
    u533 = u533 + 1

    if tick() - u534 >= 1 then
        u535 = u533
        u533 = 0
        u534 = tick()

        if u531 then
            u539.Text = string.format('FPS: %d', u535)
            u539.Color = u535 >= 50 and Color3.fromRGB(0, 255, 0) or (u535 >= 30 and Color3.fromRGB(255, 165, 0) or Color3.fromRGB(255, 0, 0))
            u539.Visible = true
        else
            u539.Visible = false
        end
        if u532 then
            local _DataPing = _Stats.Network.ServerStatsItem['Data Ping']
            local v543 = _DataPing and math.floor(_DataPing:GetValue()) or 0
            local v544 = Color3.fromRGB(0, 255, 0)
            local v545 = 'Ping: '

            if v543 > 120 then
                v544 = Color3.fromRGB(255, 0, 0)
                v545 = 'Ew Wifi Ping: '
            elseif v543 > 60 then
                v544 = Color3.fromRGB(255, 165, 0)
            end

            u540.Text = string.format('%s%d ms', v545, v543)
            u540.Color = v544
            u540.Visible = true
        else
            u540.Visible = false
        end
    end
end)
u162.Misc:Section({
    Title = 'Show Status',
    Icon = 'settings-2',
})
u162.Misc:Toggle({
    Title = 'Show FPS',
    Default = true,
    Callback = function(p546)
        u531 = p546
        u539.Visible = p546
    end,
})
u162.Misc:Toggle({
    Title = 'Show Ping (ms)',
    Default = true,
    Callback = function(p547)
        u532 = p547
        u540.Visible = p547
    end,
})
u162.Misc:Section({
    Title = 'Low Graphic',
    Icon = 'user-cog',
})
u162.Misc:Button({
    Title = 'FPS Boost (By Roblox)',
    Callback = function()
        pcall(function()
            settings().Rendering.QualityLevel = Enum.QualityLevel.Level01

            local _Lighting5 = game:GetService('Lighting')

            _Lighting5.Brightness = 0
            _Lighting5.FogEnd = 100
            _Lighting5.GlobalShadows = false
            _Lighting5.EnvironmentDiffuseScale = 0
            _Lighting5.EnvironmentSpecularScale = 0
            _Lighting5.ClockTime = 14
            _Lighting5.OutdoorAmbient = Color3.new(0, 0, 0)

            local _Terrain = workspace:FindFirstChildOfClass('Terrain')

            if _Terrain then
                _Terrain.WaterWaveSize = 0
                _Terrain.WaterWaveSpeed = 0
                _Terrain.WaterReflectance = 0
                _Terrain.WaterTransparency = 1
            end

            local v550, v551, v552 = ipairs(_Lighting5:GetDescendants())

            while true do
                local v553

                v552, v553 = v550(v551, v552)

                if v552 == nil then
                    break
                end
                if v553:IsA('PostEffect') or (v553:IsA('BloomEffect') or (v553:IsA('ColorCorrectionEffect') or (v553:IsA('SunRaysEffect') or v553:IsA('BlurEffect')))) then
                    v553.Enabled = false
                end
            end

            local v554, v555, v556 = ipairs(game:GetDescendants())

            while true do
                local v557

                v556, v557 = v554(v555, v556)

                if v556 == nil then
                    break
                end
                if v557:IsA('ParticleEmitter') or v557:IsA('Trail') then
                    v557.Enabled = false
                elseif v557:IsA('Texture') or v557:IsA('Decal') then
                    v557.Transparency = 1
                end
            end

            local v558, v559, v560 = ipairs(workspace:GetDescendants())

            while true do
                local v561

                v560, v561 = v558(v559, v560)

                if v560 == nil then
                    break
                end
                if v561:IsA('BasePart') then
                    v561.CastShadow = false
                end
            end
        end)
        print('\u{fffd}\u{fffd} FPS Boost Applied')
    end,
})
u162.Misc:Button({
    Title = 'FPS Boost (By DYHUB)',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/dyumra/DYHUB-Universal-Game/refs/heads/main/Nigga.lua'))()
    end,
})
u162.More:Section({
    Title = 'Auto Farm',
    Icon = 'gem',
})
u162.More:Button({
    Title = 'Auto Farm (Gem)',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/dyumra/Detail/refs/heads/main/Somtank'))()
    end,
})
