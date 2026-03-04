
game:GetService('Players').LocalPlayer.Character.Humanoid.HipHeight = 2

function Teleport(p1, p2, p3, p4)
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(p1, p2, p3)

    task.wait(p4)
end
function TweenTeleport(p5, p6, p7, p8)
    local v9 = Vector3.new(p5, p6, p7)
    local _TweenService = game:GetService('TweenService')
    local _LocalPlayer = game.Players.LocalPlayer

    _TweenService:create((_LocalPlayer.Character or _LocalPlayer.CharacterAdded:wait()).Humanoid.RootPart, TweenInfo.new(p8), {
        CFrame = CFrame.new(v9),
    }):Play()
    task.wait(p8)
end

wait()

local _MADCITY20 = loadstring(game:HttpGet('https://gist.githubusercontent.com/ECLIPSEXHUB/3aed246239df6a9f40456cb292db75cf/raw/'))():CreateLib('MAD CITY 2.0', true)

if false then
    local _ = KRNL_LOADED
end

local _Places = _MADCITY20:NewTab('Autorob'):NewSection('Places')

_Places:NewLabel('Credits to: Wicky-Picky for making this!')
_Places:NewButton('Club', function()
    localplayer = game.Players.LocalPlayer
    Char = localplayer.Character or workspace:FindFirstChild(localplayer.Name)

    local v14 = Char

    if v14 then
        v14 = Char:FindFirstChild('HumanoidRootPart')
    end

    HRP = v14

    if Char then
        local _ = HRP
    end

    p = HRP.Position
    hrd = game.Players.LocalPlayer.Character.HumanoidRootPart
    x = 1691.64
    y = 73.82
    z = -1229.9
    hrd.CFrame = CFrame.new(p.x, 1100, p.z)

    wait(0.5)

    currentPos = Vector3.new(p.x, 1100, p.z)
    targetPos = Vector3.new(x, 1100, z)
    direction = (targetPos - currentPos).Unit
    distance = (targetPos - currentPos).Magnitude
    steps = math.floor(distance / 9)

    for _ = 1, steps do
        currentPos = currentPos + direction * 9
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(currentPos)

        task.wait()
    end

    currentPos = targetPos
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(currentPos)

    task.wait(0.1)

    p = hrd.Position
    currentPos = Vector3.new(x, 1100, z)
    targetPos = Vector3.new(x, y, z)
    direction = (targetPos - currentPos).Unit
    distance = (targetPos - currentPos).Magnitude
    steps = math.floor(distance / 9)

    for _ = 1, steps do
        currentPos = currentPos + direction * 9
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(currentPos)

        task.wait()
    end

    local v15 = Vector3.new(1691.64, 270, -1229.9)
    local _TweenService2 = game:GetService('TweenService')
    local _LocalPlayer2 = game.Players.LocalPlayer

    _TweenService2:create((_LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:wait()).Humanoid.RootPart, TweenInfo.new(2), {
        CFrame = CFrame.new(v15),
    }):Play()
    wait(2.1)

    game.Players.LocalPlayer.Character.Humanoid.Jump = true

    if workspace.Heists.Club:FindFirstChild('Level1') or (workspace.Heists.Club:FindFirstChild('Level2') or workspace.Heists.Club:FindFirstChild('Level3')) then
        for _ = 1, 8 do
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1691.64, 270, -1229.9)
        end

        wait(0.2)

        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1691.64, 270, -1229.9)
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1691.64, 270, -1229.9)
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1691.64, 270, -1229.9)
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1691.64, 270, -1229.9)

        task.wait(0.4)
        TweenTeleport(1764.43, 237.17, -1224.63, 1)
        TweenTeleport(1764.43, 229.17, -1224.63, 0.5)

        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1764.43, 229.17, -1224.63)
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1764.43, 229.17, -1224.63)
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1764.43, 229.17, -1224.63)

        task.wait()

        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1807.7, 225.41, -1183.49)
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1807.7, 225.41, -1183.49)
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1807.7, 225.41, -1183.49)

        task.wait(0.5)
        TweenTeleport(1807.7, 225.41, -1183.49, 1)
        wait(0.8)

        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1807.7, 192.71, -1183.49)
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1807.7, 192.71, -1183.49)
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1807.7, 192.71, -1183.49)

        task.wait(0.7)

        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1819.84, 192.71, -1164.03)
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1819.84, 192.71, -1164.03)
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1819.84, 192.71, -1164.03)

        task.wait(0.7)

        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1819.84, 225.51, -1164.03)
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1819.84, 225.51, -1164.03)
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1819.84, 225.51, -1164.03)
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1819.84, 225.51, -1164.03)
        game.Workspace.Gravity = 0

        for _ = 1, 600 do
            wait()

            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1825.436279296875, 226.7, -1160.750732421875)
        end

        game.Workspace.Gravity = 192

        task.wait(1)

        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1819.84, 192.71, -1164.03)

        task.wait(0.5)

        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1807.7, 192.71, -1183.49)

        task.wait(0.5)

        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1807.7, 225.41, -1183.49)
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1807.7, 225.41, -1183.49)
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1807.7, 225.41, -1183.49)

        wait(0.2)
        TweenTeleport(1759.8128662109375, 229.599609375, -1223.341552734375, 1)
        wait(0.2)
        TweenTeleport(1759.8128662109375, 229.599609375, -1223.341552734375, 1)

        game.Workspace.Gravity = 0

        local v18 = Vector3.new(158.86721801757813, 230.2161159515381, -191.97525024414063)
        local _TweenService3 = game:GetService('TweenService')
        local _LocalPlayer3 = game.Players.LocalPlayer

        _TweenService3:create((_LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:wait()).Humanoid.RootPart, TweenInfo.new(7), {
            CFrame = CFrame.new(v18),
        }):Play()
        wait(7.2)

        local v21 = Vector3.new(158.86721801757813, 25.216115951538086, -191.97525024414063)
        local _TweenService4 = game:GetService('TweenService')
        local _LocalPlayer4 = game.Players.LocalPlayer

        _TweenService4:create((_LocalPlayer4.Character or _LocalPlayer4.CharacterAdded:wait()).Humanoid.RootPart, TweenInfo.new(1), {
            CFrame = CFrame.new(v21),
        }):Play()
        wait(1.1)

        game.Workspace.Gravity = 192

        local v24 = Vector3.new(62.262001037597656, 26.744783401489258, -151.45091247558594)
        local _TweenService5 = game:GetService('TweenService')
        local _LocalPlayer5 = game.Players.LocalPlayer

        _TweenService5:create((_LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:wait()).Humanoid.RootPart, TweenInfo.new(6), {
            CFrame = CFrame.new(v24),
        }):Play()
        wait(6.1)
    end
end)

local _Player = _MADCITY20:NewTab('Player')
local _Character = _Player:NewSection('Character')
local _Config = _Player:NewSection('Config')
local _Miscellaneous = _Player:NewSection('Miscellaneous')
local _SilentAim = _MADCITY20:NewTab('Silent Aim')
local _SilentAim2 = _SilentAim:NewSection('Silent Aim')
local _config = _SilentAim:NewSection('config')
local _ESP = _MADCITY20:NewTab('ESP')
local _Toggles = _ESP:NewSection('Toggles')
local _Config2 = _ESP:NewSection('Config', 'false')
local _GroundVehicleMods = _MADCITY20:NewTab('Vehicle Mods'):NewSection('Ground Vehicle Mods')
local _Players = game:GetService('Players')
local u39 = _Players.LocalPlayer:GetMouse()

function getRoot(p40)
    return p40:FindFirstChild('HumanoidRootPart') or (p40:FindFirstChild('Torso') or p40:FindFirstChild('UpperTorso'))
end

FLYING = false
QEfly = true
iyflyspeed = 1
vehicleflyspeed = 1

function sFLY(p41)
    repeat
        wait()
    until _Players.LocalPlayer and (_Players.LocalPlayer.Character and getRoot(_Players.LocalPlayer.Character)) and _Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid')
    repeat
        wait()
    until u39

    if flyKeyDown or flyKeyUp then
        flyKeyDown:Disconnect()
        flyKeyUp:Disconnect()
    end

    local u42 = getRoot(_Players.LocalPlayer.Character)
    local u43 = {
        F = 0,
        B = 0,
        L = 0,
        R = 0,
        Q = 0,
        E = 0,
    }
    local u44 = {
        F = 0,
        B = 0,
        L = 0,
        R = 0,
        Q = 0,
        E = 0,
    }
    local u45 = 0

    local function v48()
        FLYING = true

        local _BodyGyro = Instance.new('BodyGyro')
        local _BodyVelocity = Instance.new('BodyVelocity')

        _BodyGyro.P = 90000
        _BodyGyro.Parent = u42
        _BodyVelocity.Parent = u42
        _BodyGyro.maxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
        _BodyGyro.cframe = u42.CFrame
        _BodyVelocity.velocity = Vector3.new(0, 0, 0)
        _BodyVelocity.maxForce = Vector3.new(9000000000, 9000000000, 9000000000)

        task.spawn(function()
            while true do
                wait()

                if not p41 and _Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid') then
                    _Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid').PlatformStand = true
                end
                if u43.L + u43.R ~= 0 or (u43.F + u43.B ~= 0 or u43.Q + u43.E ~= 0) then
                    u45 = 50
                elseif u43.L + u43.R == 0 and (u43.F + u43.B == 0 and (u43.Q + u43.E == 0 and u45 ~= 0)) then
                    u45 = 0
                end
                if u43.L + u43.R ~= 0 or (u43.F + u43.B ~= 0 or u43.Q + u43.E ~= 0) then
                    _BodyVelocity.velocity = (workspace.CurrentCamera.CoordinateFrame.lookVector * (u43.F + u43.B) + (workspace.CurrentCamera.CoordinateFrame * CFrame.new(u43.L + u43.R, (u43.F + u43.B + u43.Q + u43.E) * 0.2, 0).p - workspace.CurrentCamera.CoordinateFrame.p)) * u45
                    u44 = {
                        F = u43.F,
                        B = u43.B,
                        L = u43.L,
                        R = u43.R,
                    }
                elseif u43.L + u43.R ~= 0 or (u43.F + u43.B ~= 0 or (u43.Q + u43.E ~= 0 or u45 == 0)) then
                    _BodyVelocity.velocity = Vector3.new(0, 0, 0)
                else
                    _BodyVelocity.velocity = (workspace.CurrentCamera.CoordinateFrame.lookVector * (u44.F + u44.B) + (workspace.CurrentCamera.CoordinateFrame * CFrame.new(u44.L + u44.R, (u44.F + u44.B + u43.Q + u43.E) * 0.2, 0).p - workspace.CurrentCamera.CoordinateFrame.p)) * u45
                end

                _BodyGyro.cframe = workspace.CurrentCamera.CoordinateFrame

                if not FLYING then
                    u43 = {
                        F = 0,
                        B = 0,
                        L = 0,
                        R = 0,
                        Q = 0,
                        E = 0,
                    }
                    u44 = {
                        F = 0,
                        B = 0,
                        L = 0,
                        R = 0,
                        Q = 0,
                        E = 0,
                    }
                    u45 = 0

                    _BodyGyro:Destroy()
                    _BodyVelocity:Destroy()

                    if _Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid') then
                        _Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid').PlatformStand = false
                    end

                    return
                end
            end
        end)
    end

    flyKeyDown = u39.KeyDown:Connect(function(p49)
        if p49:lower() ~= 'w' then
            if p49:lower() ~= 's' then
                if p49:lower() ~= 'a' then
                    if p49:lower() ~= 'd' then
                        if QEfly and p49:lower() == 'e' then
                            u43.Q = (p41 and vehicleflyspeed or iyflyspeed) * 2
                        elseif QEfly and p49:lower() == 'q' then
                            u43.E = -(p41 and vehicleflyspeed or iyflyspeed) * 2
                        end
                    else
                        u43.R = p41 and vehicleflyspeed or iyflyspeed
                    end
                else
                    u43.L = -(p41 and vehicleflyspeed or iyflyspeed)
                end
            else
                u43.B = -(p41 and vehicleflyspeed or iyflyspeed)
            end
        else
            u43.F = p41 and vehicleflyspeed or iyflyspeed
        end

        pcall(function()
            workspace.CurrentCamera.CameraType = Enum.CameraType.Track
        end)
    end)
    flyKeyUp = u39.KeyUp:Connect(function(p50)
        if p50:lower() ~= 'w' then
            if p50:lower() ~= 's' then
                if p50:lower() ~= 'a' then
                    if p50:lower() ~= 'd' then
                        if p50:lower() ~= 'e' then
                            if p50:lower() == 'q' then
                                u43.E = 0
                            end
                        else
                            u43.Q = 0
                        end
                    else
                        u43.R = 0
                    end
                else
                    u43.L = 0
                end
            else
                u43.B = 0
            end
        else
            u43.F = 0
        end
    end)

    v48()
end
function NOFLY()
    FLYING = false

    if flyKeyDown or flyKeyUp then
        flyKeyDown:Disconnect()
        flyKeyUp:Disconnect()
    end
    if _Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid') then
        _Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid').PlatformStand = false
    end

    pcall(function()
        workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
    end)
end

_Character:NewToggle('Fly', function(p51)
    if p51 == false then
        NOFLY()
    else
        sFLY()
    end
end)
_GroundVehicleMods:NewToggle('Vehicle Fly', function(p52)
    if p52 == false then
        NOFLY()
    else
        sFLY(true)
    end
end)
_GroundVehicleMods:NewSlider('FlySpeed For vehicle ', 20, 1, function(p53)
    vehicleflyspeed = p53
end)
_GroundVehicleMods:NewButton('Infinite boost', function()
    local v54 = next
    local v55, v56 = getgc(true)

    while true do
        local v57

        v56, v57 = v54(v55, v56)

        if v56 == nil then
            break
        end
        if type(v57) == 'table' and rawget(v57, 'BoostRegenPerSecond') then
            rawset(v57, 'BoostRegenPerSecond', 50000)
        end
    end
end)
_GroundVehicleMods:NewSlider('MaxSpeed', 10000, 10, function(p58)
    local v59 = next
    local v60, v61 = getgc(true)

    while true do
        local v62

        v61, v62 = v59(v60, v61)

        if v61 == nil then
            break
        end
        if type(v62) == 'table' and rawget(v62, 'MaxSpeed') then
            rawset(v62, 'MaxSpeed', p58)
        end
    end
end)
_GroundVehicleMods:NewButton('Fast TurretFireRate', function()
    local v63 = next
    local v64, v65 = getgc(true)

    while true do
        local v66

        v65, v66 = v63(v64, v65)

        if v65 == nil then
            break
        end
        if type(v66) == 'table' and rawget(v66, 'MaxSpeed') then
            rawset(v66, 'TurretFireRate', 0.01)
        end
    end
end)
_Config:NewSlider('FlySpeed For normal', 20, 1, function(p67)
    iyflyspeed = p67
end)

local u68 = {
    b_b = false,
    b_f = false,
    b_f_t = 1,
    b_sd = false,
    b_sn = false,
    b_sh = false,
    b_ht = 'Text',
    b_rt = false,
    b_tc = true,
}

_Miscellaneous:NewButton('No E Wait', function()
    local v69 = require(game:GetService('ReplicatedStorage').Aero.Shared.Util)
    local v70 = next
    local v71, v72 = getgc()
    local u73 = nil

    while true do
        local v74

        v72, v74 = v70(v71, v72)

        if v72 == nil then
            break
        end
        if typeof(v74) == 'function' then
            if getinfo(v74).source:find('InteractionClient') and getinfo(v74).name == 'UpdateInteractionCustomProperty' then
                u73 = v74
            end
        end
    end

    if u73 == nil then
        notify.error('Error while enabling instant interactions, please contact a developer!', 9000000000)
    else
        local v75, v76, v77 = pairs((v69.Network:Invoke('GetInteractions')))

        while true do
            local u78

            v77, u78 = v75(v76, v77)

            if v77 == nil then
                break
            end
            if u78.Seconds ~= nil then
                coroutine.wrap(function()
                    while task.wait(0.1) do
                        u73(nil, u78.ID, 'Seconds', 0.01)
                    end
                end)()
            end
        end
    end
end)
_Toggles:NewToggle('ESP', function(p79)
    if p79 then
        u68.b_rt = true
    else
        u68.b_rt = false
    end
end)
_Toggles:NewLabel('if esp is enabled you can change the configs')
_Config2:NewToggle('ESP box', function(p80)
    if p80 then
        u68.b_b = true
    else
        u68.b_b = false
    end
end)
_Config2:NewToggle('Show Distance', function(p81)
    if p81 then
        u68.b_sd = true
    else
        u68.b_sd = false
    end
end)
_Config2:NewToggle('Show Name', function(p82)
    if p82 then
        u68.b_sn = true
    else
        u68.b_sn = false
    end
end)
_Config2:NewToggle('Show Health', function(p83)
    if p83 then
        u68.b_sh = true
    else
        u68.b_sh = false
    end
end)
coroutine.wrap(function()
    local function v91(p84, p85)
        local v86 = Instance.new(p84)
        local v87, v88, v89 = pairs(p85)

        while true do
            local v90

            v89, v90 = v87(v88, v89)

            if v89 == nil then
                break
            end

            v86[v89] = v90
        end

        return v86
    end

    local _ScreenGui = v91('ScreenGui', {
        DisplayOrder = 0,
        Enabled = true,
        ResetOnSpawn = true,
        Name = 'age1',
        Parent = game.CoreGui,
    })
    local _Frame = v91('Frame', {
        Style = Enum.FrameStyle.Custom,
        Active = true,
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = Color3.new(0.121569, 0.12549, 0.172549),
        BackgroundTransparency = 0,
        BorderColor3 = Color3.new(1, 0, 0.498039),
        BorderSizePixel = 2,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(0, 50, 0, 60),
        Rotation = 0,
        Selectable = false,
        Size = UDim2.new(0, 200, 0, 254),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'p_visuals',
        Parent = _ScreenGui,
    })

    v91('UIListLayout', {
        Padding = UDim.new(0, 1),
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Top,
        Name = 'UIListLayout',
        Parent = _Frame,
    })

    local _TextLabel = v91('TextLabel', {
        Font = Enum.Font.GothamBlack,
        FontSize = Enum.FontSize.Size18,
        Text = 'Player visuals',
        TextColor3 = Color3.new(1, 1, 1),
        TextScaled = false,
        TextSize = 18,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Active = true,
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = Color3.new(1, 0, 0.498039),
        BackgroundTransparency = 0,
        BorderColor3 = Color3.new(1, 0, 0.498039),
        BorderSizePixel = 0,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(0, 0, 0, 0),
        Rotation = 0,
        Selectable = true,
        Size = UDim2.new(1, 0, 0, 24),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'title1',
        Parent = _Frame,
    })
    local _TextButton = v91('TextButton', {
        Font = Enum.Font.SourceSans,
        FontSize = Enum.FontSize.Size18,
        Text = 'Bounding box',
        TextColor3 = Color3.new(1, 0, 0.498039),
        TextScaled = false,
        TextSize = 16,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        AutoButtonColor = true,
        Modal = false,
        Selected = false,
        Style = Enum.ButtonStyle.Custom,
        Active = false,
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = Color3.new(1, 0, 0.498039),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.new(1, 0, 0.498039),
        BorderSizePixel = 0,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(0, 0, 0, 0),
        Rotation = 0,
        Selectable = true,
        Size = UDim2.new(1, -2, 0, 18),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'b_b',
        Parent = _Frame,
    })

    v91('TextLabel', {
        Font = Enum.Font.Gotham,
        FontSize = Enum.FontSize.Size14,
        Text = 'OFF',
        TextColor3 = Color3.new(1, 0, 0),
        TextScaled = false,
        TextSize = 14,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextYAlignment = Enum.TextYAlignment.Center,
        Active = false,
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.new(0.105882, 0.164706, 0.207843),
        BorderSizePixel = 1,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(1, 0, 0, 0),
        Rotation = 0,
        Selectable = false,
        Size = UDim2.new(0, 18, 0, 18),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'v',
        Parent = _TextButton,
    })

    local _TextButton2 = v91('TextButton', {
        Font = Enum.Font.SourceSans,
        FontSize = Enum.FontSize.Size18,
        Text = 'Fill alpha',
        TextColor3 = Color3.new(1, 0, 0.498039),
        TextScaled = false,
        TextSize = 16,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        AutoButtonColor = true,
        Modal = false,
        Selected = false,
        Style = Enum.ButtonStyle.Custom,
        Active = false,
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = Color3.new(1, 0, 0.498039),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.new(1, 0, 0.498039),
        BorderSizePixel = 0,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(0, 0, 0, 0),
        Rotation = 0,
        Selectable = true,
        Size = UDim2.new(1, -2, 0, 18),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'b_f',
        Parent = _Frame,
    })

    v91('TextLabel', {
        Font = Enum.Font.Gotham,
        FontSize = Enum.FontSize.Size14,
        Text = 'OFF',
        TextColor3 = Color3.new(1, 0, 0),
        TextScaled = false,
        TextSize = 14,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextYAlignment = Enum.TextYAlignment.Center,
        Active = false,
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.new(0.105882, 0.164706, 0.207843),
        BorderSizePixel = 1,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(1, 0, 0, 0),
        Rotation = 0,
        Selectable = false,
        Size = UDim2.new(0, 18, 0, 18),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'v',
        Parent = _TextButton2,
    })

    local _TextButton3 = v91('TextButton', {
        Font = Enum.Font.SourceSans,
        FontSize = Enum.FontSize.Size18,
        Text = 'Render team',
        TextColor3 = Color3.new(1, 0, 0.498039),
        TextScaled = false,
        TextSize = 16,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        AutoButtonColor = true,
        Modal = false,
        Selected = false,
        Style = Enum.ButtonStyle.Custom,
        Active = false,
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = Color3.new(1, 0, 0.498039),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.new(1, 0, 0.498039),
        BorderSizePixel = 0,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(0, 0, 0, 0),
        Rotation = 0,
        Selectable = true,
        Size = UDim2.new(1, -2, 0, 18),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'b_rt',
        Parent = _Frame,
    })

    v91('TextLabel', {
        Font = Enum.Font.Gotham,
        FontSize = Enum.FontSize.Size14,
        Text = 'OFF',
        TextColor3 = Color3.new(1, 0, 0),
        TextScaled = false,
        TextSize = 14,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextYAlignment = Enum.TextYAlignment.Center,
        Active = false,
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.new(0.105882, 0.164706, 0.207843),
        BorderSizePixel = 1,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(1, 0, 0, 0),
        Rotation = 0,
        Selectable = false,
        Size = UDim2.new(0, 18, 0, 18),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'v',
        Parent = _TextButton3,
    })

    local _TextButton4 = v91('TextButton', {
        Font = Enum.Font.SourceSans,
        FontSize = Enum.FontSize.Size18,
        Text = 'Use TeamColor',
        TextColor3 = Color3.new(1, 0, 0.498039),
        TextScaled = false,
        TextSize = 16,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        AutoButtonColor = true,
        Modal = false,
        Selected = false,
        Style = Enum.ButtonStyle.Custom,
        Active = false,
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = Color3.new(1, 0, 0.498039),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.new(1, 0, 0.498039),
        BorderSizePixel = 0,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(0, 0, 0, 0),
        Rotation = 0,
        Selectable = true,
        Size = UDim2.new(1, -2, 0, 18),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'b_tc',
        Parent = _Frame,
    })

    v91('TextLabel', {
        Font = Enum.Font.Gotham,
        FontSize = Enum.FontSize.Size14,
        Text = 'OFF',
        TextColor3 = Color3.new(1, 0, 0),
        TextScaled = false,
        TextSize = 14,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextYAlignment = Enum.TextYAlignment.Center,
        Active = false,
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.new(0.105882, 0.164706, 0.207843),
        BorderSizePixel = 1,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(1, 0, 0, 0),
        Rotation = 0,
        Selectable = false,
        Size = UDim2.new(0, 18, 0, 18),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'v',
        Parent = _TextButton4,
    })

    local _TextButton5 = v91('TextButton', {
        Font = Enum.Font.SourceSans,
        FontSize = Enum.FontSize.Size18,
        Text = 'Show name',
        TextColor3 = Color3.new(1, 0, 0.498039),
        TextScaled = false,
        TextSize = 16,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        AutoButtonColor = true,
        Modal = false,
        Selected = false,
        Style = Enum.ButtonStyle.Custom,
        Active = false,
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = Color3.new(1, 0, 0.498039),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.new(1, 0, 0.498039),
        BorderSizePixel = 0,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(0, 0, 0, 0),
        Rotation = 0,
        Selectable = true,
        Size = UDim2.new(1, -2, 0, 18),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'b_sn',
        Parent = _Frame,
    })

    v91('TextLabel', {
        Font = Enum.Font.Gotham,
        FontSize = Enum.FontSize.Size14,
        Text = 'OFF',
        TextColor3 = Color3.new(1, 0, 0),
        TextScaled = false,
        TextSize = 14,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextYAlignment = Enum.TextYAlignment.Center,
        Active = false,
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.new(0.105882, 0.164706, 0.207843),
        BorderSizePixel = 1,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(1, 0, 0, 0),
        Rotation = 0,
        Selectable = false,
        Size = UDim2.new(0, 18, 0, 18),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'v',
        Parent = _TextButton5,
    })

    local _TextButton6 = v91('TextButton', {
        Font = Enum.Font.SourceSans,
        FontSize = Enum.FontSize.Size18,
        Text = 'Show distance',
        TextColor3 = Color3.new(1, 0, 0.498039),
        TextScaled = false,
        TextSize = 16,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        AutoButtonColor = true,
        Modal = false,
        Selected = false,
        Style = Enum.ButtonStyle.Custom,
        Active = false,
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = Color3.new(1, 0, 0.498039),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.new(1, 0, 0.498039),
        BorderSizePixel = 0,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(0, 0, 0, 0),
        Rotation = 0,
        Selectable = true,
        Size = UDim2.new(1, -2, 0, 18),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'b_sd',
        Parent = _Frame,
    })

    v91('TextLabel', {
        Font = Enum.Font.Gotham,
        FontSize = Enum.FontSize.Size14,
        Text = 'OFF',
        TextColor3 = Color3.new(1, 0, 0),
        TextScaled = false,
        TextSize = 14,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextYAlignment = Enum.TextYAlignment.Center,
        Active = false,
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.new(0.105882, 0.164706, 0.207843),
        BorderSizePixel = 1,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(1, 0, 0, 0),
        Rotation = 0,
        Selectable = false,
        Size = UDim2.new(0, 18, 0, 18),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'v',
        Parent = _TextButton6,
    })

    local _TextButton7 = v91('TextButton', {
        Font = Enum.Font.SourceSans,
        FontSize = Enum.FontSize.Size18,
        Text = 'Show health',
        TextColor3 = Color3.new(1, 0, 0.498039),
        TextScaled = false,
        TextSize = 16,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        AutoButtonColor = true,
        Modal = false,
        Selected = false,
        Style = Enum.ButtonStyle.Custom,
        Active = false,
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = Color3.new(1, 0, 0.498039),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.new(1, 0, 0.498039),
        BorderSizePixel = 0,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(0, 0, 0, 0),
        Rotation = 0,
        Selectable = true,
        Size = UDim2.new(1, -2, 0, 18),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'b_sh',
        Parent = _Frame,
    })

    v91('TextLabel', {
        Font = Enum.Font.Gotham,
        FontSize = Enum.FontSize.Size14,
        Text = 'OFF',
        TextColor3 = Color3.new(1, 0, 0),
        TextScaled = false,
        TextSize = 14,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextYAlignment = Enum.TextYAlignment.Center,
        Active = false,
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.new(0.105882, 0.164706, 0.207843),
        BorderSizePixel = 1,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(1, 0, 0, 0),
        Rotation = 0,
        Selectable = false,
        Size = UDim2.new(0, 18, 0, 18),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'v',
        Parent = _TextButton7,
    })

    local _TextButton8 = v91('TextButton', {
        Font = Enum.Font.SourceSans,
        FontSize = Enum.FontSize.Size18,
        Text = 'Health type',
        TextColor3 = Color3.new(1, 0, 0.498039),
        TextScaled = false,
        TextSize = 16,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        AutoButtonColor = true,
        Modal = false,
        Selected = false,
        Style = Enum.ButtonStyle.Custom,
        Active = false,
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = Color3.new(1, 0, 0.498039),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.new(1, 0, 0.498039),
        BorderSizePixel = 0,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(0, 0, 0, 0),
        Rotation = 0,
        Selectable = true,
        Size = UDim2.new(1, -2, 0, 18),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'b_ht',
        Parent = _Frame,
    })

    v91('TextLabel', {
        Font = Enum.Font.SourceSans,
        FontSize = Enum.FontSize.Size18,
        Text = 'Text',
        TextColor3 = Color3.new(0, 1, 1),
        TextScaled = false,
        TextSize = 16,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextYAlignment = Enum.TextYAlignment.Center,
        Active = false,
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.new(0.105882, 0.164706, 0.207843),
        BorderSizePixel = 1,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(1, 0, 0, 0),
        Rotation = 0,
        Selectable = false,
        Size = UDim2.new(0, 18, 0, 18),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'v',
        Parent = _TextButton8,
    })

    local _TextButton9 = v91('TextButton', {
        Font = Enum.Font.SourceSans,
        FontSize = Enum.FontSize.Size18,
        Text = 'Fill transparency',
        TextColor3 = Color3.new(1, 0, 0.498039),
        TextScaled = false,
        TextSize = 16,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        AutoButtonColor = true,
        Modal = false,
        Selected = false,
        Style = Enum.ButtonStyle.Custom,
        Active = false,
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = Color3.new(1, 0, 0.498039),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.new(1, 0, 0.498039),
        BorderSizePixel = 0,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(0, 0, 0, 0),
        Rotation = 0,
        Selectable = true,
        Size = UDim2.new(1, -2, 0, 18),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'b_f_t',
        Parent = _Frame,
    })

    v91('TextLabel', {
        Font = Enum.Font.Gotham,
        FontSize = Enum.FontSize.Size14,
        Text = '1',
        TextColor3 = Color3.new(0, 1, 1),
        TextScaled = false,
        TextSize = 14,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Right,
        TextYAlignment = Enum.TextYAlignment.Center,
        Active = false,
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.new(0.105882, 0.164706, 0.207843),
        BorderSizePixel = 1,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(1, 0, 0, 0),
        Rotation = 0,
        Selectable = false,
        Size = UDim2.new(0, 18, 0, 18),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'v',
        Parent = _TextButton9,
    })

    local _TextLabel2 = v91('TextLabel', {
        Font = Enum.Font.SourceSansBold,
        FontSize = Enum.FontSize.Size18,
        Text = 'ESP',
        TextColor3 = Color3.new(1, 0, 0.498039),
        TextScaled = false,
        TextSize = 18,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Active = false,
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = Color3.new(0.121569, 0.12549, 0.172549),
        BackgroundTransparency = 0,
        BorderColor3 = Color3.new(1, 0, 0.498039),
        BorderSizePixel = 1,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(0, 0, 0, 0),
        Rotation = 0,
        Selectable = true,
        Size = UDim2.new(1, 0, 0, 18),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'title1_2',
        Parent = _Frame,
    })
    local _TextLabel3 = v91('TextLabel', {
        Font = Enum.Font.SourceSans,
        FontSize = Enum.FontSize.Size18,
        Text = 'Team color',
        TextColor3 = Color3.new(1, 0, 0.498039),
        TextScaled = false,
        TextSize = 16,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Active = false,
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = Color3.new(1, 0, 0.498039),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.new(1, 0, 0.498039),
        BorderSizePixel = 0,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(0, 0, 0, 0),
        Rotation = 0,
        Selectable = true,
        Size = UDim2.new(1, -2, 0, 18),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'b_ct',
        Parent = _Frame,
    })
    local _TextBox = v91('TextBox', {
        ClearTextOnFocus = true,
        Font = Enum.Font.Gotham,
        FontSize = Enum.FontSize.Size14,
        MultiLine = false,
        Text = '',
        TextColor3 = Color3.new(0, 0, 1),
        PlaceholderText = '',
        PlaceholderColor3 = Color3.new(0, 0, 1),
        TextScaled = false,
        TextSize = 14,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        Active = true,
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = Color3.new(0.121569, 0.12549, 0.172549),
        BackgroundTransparency = 0,
        BorderColor3 = Color3.new(1, 0, 0.498039),
        BorderSizePixel = 1,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(1, -2, 0, 2),
        Rotation = 0,
        Selectable = true,
        Size = UDim2.new(0, 27, 0, 14),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'ct_b',
        Parent = _TextLabel3,
    })
    local _TextBox2 = v91('TextBox', {
        ClearTextOnFocus = true,
        Font = Enum.Font.Gotham,
        FontSize = Enum.FontSize.Size14,
        MultiLine = false,
        Text = '',
        TextColor3 = Color3.new(0, 1, 0),
        PlaceholderText = '',
        PlaceholderColor3 = Color3.new(0, 1, 0),
        TextScaled = false,
        TextSize = 14,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        Active = true,
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = Color3.new(0.121569, 0.12549, 0.172549),
        BackgroundTransparency = 0,
        BorderColor3 = Color3.new(1, 0, 0.498039),
        BorderSizePixel = 1,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(1, -29, 0, 2),
        Rotation = 0,
        Selectable = true,
        Size = UDim2.new(0, 27, 0, 14),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'ct_g',
        Parent = _TextLabel3,
    })
    local _TextBox3 = v91('TextBox', {
        ClearTextOnFocus = true,
        Font = Enum.Font.Gotham,
        FontSize = Enum.FontSize.Size14,
        MultiLine = false,
        Text = '',
        TextColor3 = Color3.new(1, 0, 0),
        PlaceholderText = '',
        PlaceholderColor3 = Color3.new(1, 0, 0),
        TextScaled = false,
        TextSize = 14,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        Active = true,
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = Color3.new(0.121569, 0.12549, 0.172549),
        BackgroundTransparency = 0,
        BorderColor3 = Color3.new(1, 0, 0.498039),
        BorderSizePixel = 1,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(1, -56, 0, 2),
        Rotation = 0,
        Selectable = true,
        Size = UDim2.new(0, 27, 0, 14),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'ct_r',
        Parent = _TextLabel3,
    })
    local _TextLabel4 = v91('TextLabel', {
        Font = Enum.Font.SourceSans,
        FontSize = Enum.FontSize.Size18,
        Text = 'Enemy color',
        TextColor3 = Color3.new(1, 0, 0.498039),
        TextScaled = false,
        TextSize = 16,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        Active = false,
        AnchorPoint = Vector2.new(0, 0),
        BackgroundColor3 = Color3.new(1, 0, 0.498039),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.new(1, 0, 0.498039),
        BorderSizePixel = 0,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(0, 0, 0, 0),
        Rotation = 0,
        Selectable = true,
        Size = UDim2.new(1, -2, 0, 18),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'b_ce',
        Parent = _Frame,
    })
    local _TextBox4 = v91('TextBox', {
        ClearTextOnFocus = true,
        Font = Enum.Font.Gotham,
        FontSize = Enum.FontSize.Size14,
        MultiLine = false,
        Text = '',
        TextColor3 = Color3.new(0, 0, 1),
        PlaceholderText = '',
        PlaceholderColor3 = Color3.new(0, 0, 1),
        TextScaled = false,
        TextSize = 14,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        Active = true,
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = Color3.new(0.121569, 0.12549, 0.172549),
        BackgroundTransparency = 0,
        BorderColor3 = Color3.new(1, 0, 0.498039),
        BorderSizePixel = 1,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(1, -2, 0, 2),
        Rotation = 0,
        Selectable = true,
        Size = UDim2.new(0, 27, 0, 14),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'ce_b',
        Parent = _TextLabel4,
    })
    local _TextBox5 = v91('TextBox', {
        ClearTextOnFocus = true,
        Font = Enum.Font.Gotham,
        FontSize = Enum.FontSize.Size14,
        MultiLine = false,
        Text = '',
        TextColor3 = Color3.new(0, 1, 0),
        PlaceholderText = '',
        PlaceholderColor3 = Color3.new(0, 1, 0),
        TextScaled = false,
        TextSize = 14,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        Active = true,
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = Color3.new(0.121569, 0.12549, 0.172549),
        BackgroundTransparency = 0,
        BorderColor3 = Color3.new(1, 0, 0.498039),
        BorderSizePixel = 1,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(1, -29, 0, 2),
        Rotation = 0,
        Selectable = true,
        Size = UDim2.new(0, 27, 0, 14),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'ce_g',
        Parent = _TextLabel4,
    })
    local _TextBox6 = v91('TextBox', {
        ClearTextOnFocus = true,
        Font = Enum.Font.Gotham,
        FontSize = Enum.FontSize.Size14,
        MultiLine = false,
        Text = '',
        TextColor3 = Color3.new(1, 0, 0),
        PlaceholderText = '',
        PlaceholderColor3 = Color3.new(1, 0, 0),
        TextScaled = false,
        TextSize = 14,
        TextStrokeColor3 = Color3.new(0, 0, 0),
        TextStrokeTransparency = 1,
        TextTransparency = 0,
        TextWrapped = false,
        TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Center,
        Active = true,
        AnchorPoint = Vector2.new(1, 0),
        BackgroundColor3 = Color3.new(0.121569, 0.12549, 0.172549),
        BackgroundTransparency = 0,
        BorderColor3 = Color3.new(1, 0, 0.498039),
        BorderSizePixel = 1,
        ClipsDescendants = false,
        Draggable = false,
        Position = UDim2.new(1, -56, 0, 2),
        Rotation = 0,
        Selectable = true,
        Size = UDim2.new(0, 27, 0, 14),
        SizeConstraint = Enum.SizeConstraint.RelativeXY,
        Visible = true,
        ZIndex = 1,
        Name = 'ce_r',
        Parent = _TextLabel4,
    })

    _Frame.Visible = false
    _TextLabel.LayoutOrder = 0
    _TextLabel2.LayoutOrder = 1
    _TextButton.LayoutOrder = 1
    _TextButton2.LayoutOrder = 2
    _TextButton9.LayoutOrder = 3
    _TextButton6.LayoutOrder = 4
    _TextButton5.LayoutOrder = 5
    _TextButton7.LayoutOrder = 6
    _TextButton8.LayoutOrder = 7
    _TextButton3.LayoutOrder = 8
    _TextButton4.LayoutOrder = 9
    _TextLabel3.LayoutOrder = 10
    _TextLabel4.LayoutOrder = 11

    local _LocalPlayer6 = game:GetService('Players').LocalPlayer

    game:GetService('UserInputService')

    local _Folder = Instance.new('Folder', game.CoreGui)

    _Folder.Name = 'cheats'

    local _Folder2 = Instance.new('Folder', _Folder)

    _Folder2.Name = 'esp'

    function addEsp(p116)
        local _BillboardGui = Instance.new('BillboardGui', _Folder2)

        _BillboardGui.Name = p116.Name
        _BillboardGui.AlwaysOnTop = true
        _BillboardGui.Size = UDim2.new(4, 0, 5.4, 0)
        _BillboardGui.ClipsDescendants = false

        local _Frame2 = Instance.new('Frame', _BillboardGui)

        _Frame2.Size = UDim2.new(1, 0, 1, 0)
        _Frame2.BorderSizePixel = 0
        _Frame2.BackgroundTransparency = 1

        local _Frame3 = Instance.new('Frame', _Frame2)

        _Frame3.BorderSizePixel = 0
        _Frame3.Size = UDim2.new(0, 1, 1, 0)

        local v120 = _Frame3
        local u121 = _Frame3.Clone(v120)

        u121.Parent = _Frame2
        u121.Size = UDim2.new(0, -1, 1, 0)
        u121.Position = UDim2.new(1, 0, 0, 0)

        local v122 = _Frame3
        local u123 = _Frame3.Clone(v122)

        u123.Parent = _Frame2
        u123.Size = UDim2.new(1, 0, 0, 1)

        local v124 = _Frame3
        local u125 = _Frame3.Clone(v124)

        u125.Parent = _Frame2
        u125.Size = UDim2.new(1, 0, 0, -1)
        u125.Position = UDim2.new(0, 0, 1, 0)

        local _BillboardGui2 = Instance.new('BillboardGui', _BillboardGui)

        _BillboardGui2.Name = 'info'
        _BillboardGui2.Size = UDim2.new(3, 0, 0, 54)
        _BillboardGui2.StudsOffset = Vector3.new(3.6, -3, 0)
        _BillboardGui2.AlwaysOnTop = true
        _BillboardGui2.ClipsDescendants = false

        local _TextLabel5 = Instance.new('TextLabel', _BillboardGui2)

        _TextLabel5.Name = 'namelabel'
        _TextLabel5.BackgroundTransparency = 1
        _TextLabel5.TextStrokeTransparency = 0
        _TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
        _TextLabel5.Size = UDim2.new(0, 100, 0, 18)
        _TextLabel5.Position = UDim2.new(0, 0, 0, 0)
        _TextLabel5.Text = p116.Name

        local _TextLabel6 = Instance.new('TextLabel', _BillboardGui2)

        _TextLabel6.Name = 'distancelabel'
        _TextLabel6.BackgroundTransparency = 1
        _TextLabel6.TextStrokeTransparency = 0
        _TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
        _TextLabel6.Size = UDim2.new(0, 100, 0, 18)
        _TextLabel6.Position = UDim2.new(0, 0, 0, 18)

        local _TextLabel7 = Instance.new('TextLabel', _BillboardGui2)

        _TextLabel7.Name = 'healthlabel'
        _TextLabel7.BackgroundTransparency = 1
        _TextLabel7.TextStrokeTransparency = 0
        _TextLabel7.TextXAlignment = Enum.TextXAlignment.Left
        _TextLabel7.Size = UDim2.new(0, 100, 0, 18)
        _TextLabel7.Position = UDim2.new(0, 0, 0, 36)

        Instance.new('UIListLayout', _BillboardGui2)

        local _BillboardGui3 = Instance.new('BillboardGui', _BillboardGui)

        _BillboardGui3.Name = 'forhealth'
        _BillboardGui3.Size = UDim2.new(5, 0, 6, 0)
        _BillboardGui3.AlwaysOnTop = true
        _BillboardGui3.ClipsDescendants = false

        local _Frame4 = Instance.new('Frame', _BillboardGui3)

        _Frame4.Name = 'healthbar'
        _Frame4.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        _Frame4.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame4.Size = UDim2.new(0.04, 0, 0.9, 0)
        _Frame4.Position = UDim2.new(0, 0, 0.05, 0)

        local _Frame5 = Instance.new('Frame', _Frame4)

        _Frame5.Name = 'bar'
        _Frame5.BorderSizePixel = 0
        _Frame5.BackgroundColor3 = Color3.fromRGB(94, 255, 69)
        _Frame5.AnchorPoint = Vector2.new(0, 1)
        _Frame5.Position = UDim2.new(0, 0, 1, 0)
        _Frame5.Size = UDim2.new(1, 0, 1, 0)

        local v133 = coroutine.create(function()
            while wait(0.1) do
                if p116.Character and p116.Character:FindFirstChild('HumanoidRootPart') then
                    _BillboardGui.Adornee = p116.Character.HumanoidRootPart
                    _BillboardGui2.Adornee = p116.Character.HumanoidRootPart
                    _BillboardGui3.Adornee = p116.Character.HumanoidRootPart

                    if p116.Team ~= _LocalPlayer6.Team then
                        _BillboardGui.Enabled = true
                        _BillboardGui2.Enabled = true
                        _BillboardGui3.Enabled = true
                    end
                    if p116.Character:FindFirstChild('ForceField') then
                        _Frame2.BackgroundTransparency = 0.4
                        _Frame3.BackgroundTransparency = 0.4
                        u121.BackgroundTransparency = 0.4
                        u123.BackgroundTransparency = 0.4
                        u125.BackgroundTransparency = 0.4
                        _TextLabel7.TextTransparency = 0.4
                        _TextLabel7.TextStrokeTransparency = 0.8
                        _TextLabel6.TextTransparency = 0.4
                        _TextLabel6.TextStrokeTransparency = 0.8
                        _TextLabel5.TextTransparency = 0.4
                        _TextLabel5.TextStrokeTransparency = 0.8
                        _Frame5.BackgroundTransparency = 0.4
                        _Frame4.BackgroundTransparency = 0.8
                    else
                        _Frame2.BackgroundTransparency = 0
                        _Frame3.BackgroundTransparency = 0
                        u121.BackgroundTransparency = 0
                        u123.BackgroundTransparency = 0
                        u125.BackgroundTransparency = 0
                        _TextLabel7.TextTransparency = 0
                        _TextLabel7.TextStrokeTransparency = 0
                        _TextLabel6.TextTransparency = 0
                        _TextLabel6.TextStrokeTransparency = 0
                        _TextLabel5.TextTransparency = 0
                        _TextLabel5.TextStrokeTransparency = 0
                        _Frame5.BackgroundTransparency = 0
                        _Frame4.BackgroundTransparency = 0
                    end
                    if u68.b_b ~= true then
                        _Frame2.Visible = false
                    else
                        _Frame2.Visible = true
                    end
                    if u68.b_f ~= true then
                        _Frame2.BackgroundTransparency = 1
                    elseif p116.Character:FindFirstChild('ForceField') then
                        _Frame2.BackgroundTransparency = 0.9
                    else
                        _Frame2.BackgroundTransparency = u68.b_f_t
                    end
                    if u68.b_sh ~= true then
                        _TextLabel7.Visible = false
                        _Frame4.Visible = false
                    else
                        if p116.Character:FindFirstChild('Humanoid') then
                            _TextLabel7.Text = 'Health: ' .. math.floor(p116.Character:FindFirstChild('Humanoid').Health)
                            _Frame4.bar.Size = UDim2.new(1, 0, p116.Character:FindFirstChild('Humanoid').Health / p116.Character:FindFirstChild('Humanoid').MaxHealth, 0)
                        end
                        if u68.b_ht == 'Text' then
                            _Frame4.Visible = false
                            _TextLabel7.Visible = true
                        end
                        if u68.b_ht == 'Bar' then
                            _TextLabel7.Visible = false
                            _Frame4.Visible = true
                        end
                        if u68.b_ht == 'Both' then
                            _TextLabel7.Visible = true
                            _Frame4.Visible = true
                        end
                    end
                    if u68.b_sn then
                        _TextLabel5.Visible = true
                    else
                        _TextLabel5.Visible = false
                    end
                    if u68.b_sd ~= true then
                        _TextLabel6.Visible = false
                    else
                        _TextLabel6.Visible = true

                        if _LocalPlayer6.Character and _LocalPlayer6.Character:FindFirstChild('HumanoidRootPart') then
                            _TextLabel6.Text = 'Distance: ' .. math.floor(0.5 + (_LocalPlayer6.Character:FindFirstChild('HumanoidRootPart').Position - p116.Character:FindFirstChild('HumanoidRootPart').Position).magnitude)
                        end
                    end
                    if u68.b_rt ~= true then
                        if p116.Team == _LocalPlayer6.Team then
                            _BillboardGui.Enabled = false
                            _BillboardGui2.Enabled = false
                            _BillboardGui3.Enabled = false
                        end
                    elseif p116.Team == _LocalPlayer6.Team then
                        _BillboardGui.Enabled = true
                        _BillboardGui2.Enabled = true
                        _BillboardGui3.Enabled = true
                    end
                    if u68.b_tc ~= true then
                        if p116.Team ~= _LocalPlayer6.Team then
                            _Frame2.BackgroundColor3 = Color3.fromRGB(_TextBox6.Text, _TextBox5.Text, _TextBox4.Text)
                            _Frame3.BackgroundColor3 = Color3.fromRGB(_TextBox6.Text, _TextBox5.Text, _TextBox4.Text)
                            u121.BackgroundColor3 = Color3.fromRGB(_TextBox6.Text, _TextBox5.Text, _TextBox4.Text)
                            u123.BackgroundColor3 = Color3.fromRGB(_TextBox6.Text, _TextBox5.Text, _TextBox4.Text)
                            u125.BackgroundColor3 = Color3.fromRGB(_TextBox6.Text, _TextBox5.Text, _TextBox4.Text)
                            _TextLabel7.TextColor3 = Color3.fromRGB(_TextBox6.Text, _TextBox5.Text, _TextBox4.Text)
                            _TextLabel6.TextColor3 = Color3.fromRGB(_TextBox6.Text, _TextBox5.Text, _TextBox4.Text)
                            _TextLabel5.TextColor3 = Color3.fromRGB(_TextBox6.Text, _TextBox5.Text, _TextBox4.Text)
                        else
                            _Frame2.BackgroundColor3 = Color3.fromRGB(_TextBox3.Text, _TextBox2.Text, _TextBox.Text)
                            _Frame3.BackgroundColor3 = Color3.fromRGB(_TextBox3.Text, _TextBox2.Text, _TextBox.Text)
                            u121.BackgroundColor3 = Color3.fromRGB(_TextBox3.Text, _TextBox2.Text, _TextBox.Text)
                            u123.BackgroundColor3 = Color3.fromRGB(_TextBox3.Text, _TextBox2.Text, _TextBox.Text)
                            u125.BackgroundColor3 = Color3.fromRGB(_TextBox3.Text, _TextBox2.Text, _TextBox.Text)
                            _TextLabel7.TextColor3 = Color3.fromRGB(_TextBox3.Text, _TextBox2.Text, _TextBox.Text)
                            _TextLabel6.TextColor3 = Color3.fromRGB(_TextBox3.Text, _TextBox2.Text, _TextBox.Text)
                            _TextLabel5.TextColor3 = Color3.fromRGB(_TextBox3.Text, _TextBox2.Text, _TextBox.Text)
                        end
                    else
                        _Frame2.BackgroundColor3 = p116.TeamColor.Color
                        _Frame3.BackgroundColor3 = p116.TeamColor.Color
                        u121.BackgroundColor3 = p116.TeamColor.Color
                        u123.BackgroundColor3 = p116.TeamColor.Color
                        u125.BackgroundColor3 = p116.TeamColor.Color
                        _TextLabel7.TextColor3 = p116.TeamColor.Color
                        _TextLabel6.TextColor3 = p116.TeamColor.Color
                        _TextLabel5.TextColor3 = p116.TeamColor.Color
                    end
                end
                if not game:GetService('Players'):FindFirstChild(p116.Name) then
                    print(p116.Name .. ' has left. Clearing esp.')
                    _Folder2:FindFirstChild(p116.Name):Destroy()
                    coroutine.yield()
                end
            end
        end)

        coroutine.resume(v133)
    end

    wait(2)

    local v134, v135, v136 = pairs(_ScreenGui:GetDescendants())
    local v137 = _Folder2
    local v138 = _LocalPlayer6

    while true do
        local u139

        v136, u139 = v134(v135, v136)

        if v136 == nil then
            break
        end
        if u139:IsA('TextButton') then
            u139.MouseButton1Click:connect(function()
                if u139.Name ~= 'b_f_t' then
                    if u139.Name ~= 'b_ht' then
                        if u68[u139.Name] ~= true then
                            u68[u139.Name] = true
                            u139.v.Text = 'ON'
                            u139.v.TextColor3 = Color3.fromRGB(0, 255, 0)
                        else
                            u68[u139.Name] = false
                            u139.v.Text = 'OFF'
                            u139.v.TextColor3 = Color3.fromRGB(255, 0, 0)
                        end
                    else
                        if u68.b_ht ~= 'Text' then
                            if u68.b_ht ~= 'Bar' then
                                u68.b_ht = 'Text'
                            else
                                u68.b_ht = 'Both'
                            end
                        else
                            u68.b_ht = 'Bar'
                        end

                        u139.v.Text = u68.b_ht
                    end
                else
                    if u68.b_f_t >= 0 then
                        u68.b_f_t = u68.b_f_t + 0.1

                        if u68.b_f_t > 1 then
                            u68.b_f_t = 0
                        end
                    end

                    u139.v.Text = u68.b_f_t
                end
            end)
        end
    end

    local v140, v141, v142 = pairs(game:GetService('Players'):GetChildren())

    while true do
        local v143

        v142, v143 = v140(v141, v142)

        if v142 == nil then
            break
        end
        if v143.Name ~= v138.Name and not v137:FindFirstChild(v143.Name) then
            addEsp(v143)
        end
    end

    game:GetService('UserInputService').InputBegan:connect(function(p144, p145)
        if p144.KeyCode == Enum.KeyCode.KeypadOne and not p145 then
            _ScreenGui.Enabled = not _ScreenGui.Enabled
        end
    end)

    while wait(10) do
        local v146, v147, v148 = pairs(game:GetService('Players'):GetChildren())

        while true do
            local v149

            v148, v149 = v146(v147, v148)

            if v148 == nil then
                break
            end
            if v149.Name ~= v138.Name and not v137:FindFirstChild(v149.Name) then
                addEsp(v149)
            end
        end
    end
end)()

local u150 = 260
local v151 = 'Head'
local u152 = false
local _Players2 = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _LocalPlayer7 = _Players2.LocalPlayer
local u156 = _LocalPlayer7:GetMouse()
local _CurrentCamera = workspace.CurrentCamera
local u158 = v151 == 'Torso' and 'HumanoidRootPart' or v151

local function u170(p159)
    local v160 = p159 or math.huge
    local v161 = _Players2
    local v162, v163, v164 = pairs(v161:GetPlayers())
    local v165 = nil

    while true do
        local v166

        v164, v166 = v162(v163, v164)

        if v164 == nil then
            break
        end
        if v166.Character and v166 ~= _LocalPlayer7 and v166.Character:FindFirstChild(u158) then
            local v167, v168 = _CurrentCamera:WorldToScreenPoint(v166.Character[u158].Position)
            local _Magnitude = (Vector2.new(v167.X, v167.Y) - Vector2.new(u156.X, u156.Y)).Magnitude

            if _Magnitude < v160 then
                if v168 then
                    v165 = v166
                    v160 = _Magnitude
                end
            end
        end
    end

    return v165
end

local u171 = nil

Drawing.new('Circle')

local _Circle = Drawing.new('Circle')

_RunService.Stepped:Connect(function()
    if u152 ~= true then
        _Circle.Visible = false
    else
        _Circle.Radius = u150
        _Circle.Thickness = 2
        _Circle.Position = Vector2.new(u156.X, u156.Y + 36)
        _Circle.Transparency = 0.6
        _Circle.Color = Color3.fromRGB(0, 255, 155)
        _Circle.Visible = true
        u171 = u170(u150)
    end
end)

local v173 = getrawmetatable(game)
local ___namecall = v173.__namecall

setreadonly(v173, false)

v173.__namecall = newcclosure(function(p175, ...)
    local v176 = {...}

    if not checkcaller() and (getnamecallmethod() == 'FireServer' and (p175.Name == 'RemoteEvent' and (v176[1] == 'BulletHit' and u171 ~= nil))) then
        v176[2] = u171.Character[u158].Position
        v176[5] = u171.Character[u158]
    end

    return ___namecall(p175, unpack(v176))
end)

_SilentAim2:NewToggle('Enabled', function(p177)
    u152 = p177
end)
_config:NewDropdown('Target Part', {
    'Head',
    'Torso',
}, function(p178)
    u158 = p178
end)
_config:NewSlider('Fov', 1000, 0, function(p179)
    u150 = p179
end)
