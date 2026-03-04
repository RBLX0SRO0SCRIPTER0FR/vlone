
local u1 = nil
local u2 = 0

function TryAuth()
    u2 = u2 + 1

    print(u2)

    if u2 <= 100 then
        warn('0 / 10 Authenticating. Please be patient this might take a while')

        local _HttpService = game:GetService('HttpService')
        local v4 = {
            Url = 'https://634b44e5-57c0-40ea-92cb-bda188cd23ea-00-1kha9e2vjc8em.worf.replit.dev/vortex-auth',
            Method = 'POST',
            Headers = {
                ['Content-Type'] = 'application/json',
                ['X-Token-Auth'] = getgenv().AuthKey,
            },
            Body = _HttpService:JSONEncode({
                content = 'message',
            }),
        }
        local v5 = _HttpService:JSONDecode(request(v4).Body)
        local v6, v7, v8 = pairs(v5)

        while true do
            local v9

            v8, v9 = v6(v7, v8)

            if v8 == nil then
                break
            end
            if v8 == 'authenticated' then
                getgenv().testtt = v9

                return v9
            end
            if v8 == 'expiration' then
                u1 = v9
            end
        end
    else
        game.Players:Remove()
        wait(9000000000)
    end
end

local u10 = u1

repeat
    wait()
until TryAuth()

local function u27(p11)
    local _ddd, v13, v14 = p11:match('(%d+)-(%d+)-(%d+)')
    local v15 = tonumber(_ddd)
    local v16 = tonumber(v13)
    local v17 = tonumber(v14)

    if not (v15 and (v16 and v17)) then
        return 'Invalid date format.'
    end

    local v18 = os.time()
    local v19 = os.time({
        year = v15,
        month = v16,
        day = v17,
        hour = 0,
        min = 0,
        sec = 0,
    })

    if v19 <= v18 then
        return 'Target date has already passed.'
    end

    local v20 = v19 - v18
    local v21 = math.floor(v20 / 86400)
    local v22 = v20 - v21 * 24 * 60 * 60
    local v23 = math.floor(v22 / 3600)
    local v24 = v22 - v23 * 60 * 60
    local v25 = math.floor(v24 / 60)
    local v26 = v24 - v25 * 60

    return string.format('Remaining sub time: %d days, %d hours, %d minutes, %d seconds', v21, v23, v25, v26)
end

local u28 = false
local u29 = false

getgenv().ver = 'v1.7a0 - Universal [Stable Build]'

local _Folder = Instance.new('Folder')

_Folder.Name = 'VortexFolder'
_Folder.Parent = workspace

game.Players.LocalPlayer:GetMouse()

local u31 = {}
local u32 = {
    color = Color3.fromRGB(206, 146, 205),
    transparency = 0.1,
    delay = 5,
    destroyFix = 1.5,
    Enabled = false,
    TeamCheck = false,
    Legacy = false,
}
local u33 = {
    Line = {
        From = 'mouse',
        Color = Color3.fromRGB(255, 255, 255),
        Transparency = 1,
        Thickness = 1,
        Visible = true,
        TeamCheck = true,
        Enabled = false,
    },
    Box = {
        Color = Color3.fromRGB(255, 255, 255),
        Transparency = 1,
        Filled = false,
        Visible = true,
        Thickness = 1,
        TeamCheck = true,
        Enabled = false,
    },
    Text = {
        Color = Color3.fromRGB(255, 255, 255),
        Transparency = 1,
        Size = 14,
        Center = true,
        Outline = true,
        OutlineColor = Color3.fromRGB(255, 255, 255),
        Font = 3,
        TeamCheck = true,
        Enabled = false,
    },
    Highlight = {
        Color = Color3.fromRGB(255, 255, 255),
        Enabled = false,
        FillTransparency = 0.5,
        FillColor = Color3.fromRGB(255, 255, 255),
        OutlineColor = Color3.fromRGB(255, 255, 255),
        OutlineTransparency = 0.5,
        TeamCheck = false,
        FriendCheck = false,
        SkinTone = false,
    },
    Bullet = {
        Enabled = false,
        Color = Color3.fromRGB(125, 125, 125),
        Transparency = 0.5,
        Last = 3,
    },
}
local u34 = {
    Enabled = false,
    Friendly = false,
    Distance = math.huge,
    TargetLine = false,
    Key = Enum.UserInputType.MouseButton2,
    Players = false,
    Ffs = false,
    PlayerPart = 'Head',
    FriendlyPlayers = {},
    TeamCheck = false,
    AliveCheck = false,
    VisibilityCheck = false,
    Smoothing = 8,
    Method = 'Camera',
    FOV = 55,
    ShowFOV = false,
    CustomParts = {},
    FOVCircleColor = Color3.fromRGB(255, 255, 255),
}
local u35 = {
    FOVColor = Color3.fromRGB(255, 0, 0),
    FOV = 45,
    ShowFOV = false,
    Friendly = false,
    Standing = false,
    Distance = math.huge,
    Ffs = false,
    TargetLine = false,
    Keybind = Enum.KeyCode.E,
    AutoLockKB = false,
    PlayerPart = 'Head',
    AutoLock = false,
    AutoLockRT = 0.01,
    AutoLockTC = false,
    AutoClick = false,
    AutoClickRT = 0.01,
    AutoClickTC = false,
    SpinBot = false,
    SpinSpeed = 5,
    WallCheck = false,
}
local u36 = {
    Visualize = true,
    Enabled = false,
    MaxDistance = math.huge,
    SpeedHack = false,
}

warn('Loaded important tables 1 / 10')

local _VirtualInputManager = Instance.new('VirtualInputManager')
local _UserInputService = game:GetService('UserInputService')
local _RunService = game:GetService('RunService')
local _Gravity = game.Workspace.Gravity

getgenv().gyzxz = false
getgenv().gyzxz = false

local u41 = 25
local u42 = {}

function moveCharacter(p43)
    if getgenv().gyzxz then
        _RunService.RenderStepped:Connect(function()
            game.Workspace.Gravity = 0
            game.Players.LocalPlayer.Character.HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)

            local _CFrame = workspace.CurrentCamera.CFrame
            local v45 = Vector3.new()

            if u42.forward then
                v45 = v45 + _CFrame.LookVector
            end
            if u42.backward then
                v45 = v45 - _CFrame.LookVector
            end
            if u42.left then
                v45 = v45 - _CFrame.RightVector
            end
            if u42.right then
                v45 = v45 + _CFrame.RightVector
            end
            if u42.up then
                v45 = v45 + Vector3.new(0, 1, 0)
            end
            if u42.down then
                v45 = v45 - Vector3.new(0, 1, 0)
            end
            if v45.Magnitude > 0 then
                p43.CFrame = p43.CFrame + v45.Unit * u41 * _RunService.RenderStepped:Wait()
                p43.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            end
        end)
    end
end
function onInputBegan(p46, p47)
    if p46.KeyCode ~= Enum.KeyCode.W then
        if p46.KeyCode ~= Enum.KeyCode.S then
            if p46.KeyCode ~= Enum.KeyCode.A then
                if p46.KeyCode ~= Enum.KeyCode.D then
                    if p46.KeyCode ~= Enum.KeyCode.Space then
                        if p46.KeyCode == Enum.KeyCode.LeftControl then
                            u42.down = true
                        end
                    else
                        u42.up = true
                    end
                else
                    u42.right = true
                end
            else
                u42.left = true
            end
        else
            u42.backward = true
        end
    else
        u42.forward = true
    end

    moveCharacter(p47)
end
function onInputEnded(p48, _)
    if p48.KeyCode ~= Enum.KeyCode.W then
        if p48.KeyCode ~= Enum.KeyCode.S then
            if p48.KeyCode ~= Enum.KeyCode.A then
                if p48.KeyCode ~= Enum.KeyCode.D then
                    if p48.KeyCode ~= Enum.KeyCode.Space then
                        if p48.KeyCode == Enum.KeyCode.LeftControl then
                            u42.down = false
                        end
                    else
                        u42.up = false
                    end
                else
                    u42.right = false
                end
            else
                u42.left = false
            end
        else
            u42.backward = false
        end
    else
        u42.forward = false
    end
end
function setupCharacter(p49)
    local _RootPart = p49:WaitForChild('Humanoid').RootPart

    _UserInputService.InputBegan:Connect(function(p51)
        onInputBegan(p51, _RootPart)
    end)
    _UserInputService.InputEnded:Connect(function(p52)
        onInputEnded(p52, _RootPart)
    end)
    moveCharacter(_RootPart)
end

game.Players.LocalPlayer.CharacterAdded:Connect(function(p53)
    setupCharacter(p53)
end)

if game.Players.LocalPlayer.Character then
    setupCharacter(game.Players.LocalPlayer.Character)
end

getgenv().gyzxz = false

local _ = game.Workspace.CurrentCamera.ViewportSize.X
local _ = game.Workspace.CurrentCamera.ViewportSize.Y
local u54 = {}
local u55 = 1
local u56 = game:GetService('Players').LocalPlayer:GetMouse()
local _ = game.Players.LocalPlayer

warn('Loaded important variables, services 2 / 10')

getgenv().lv = 500

local u57 = {}

function protectinstance(p58)
    p58.Parent = game.CoreGui
end
function getarray(p59, p60)
    if p59 ~= nil and (p60 ~= nil and type(p59) == 'table') then
        local v61, v62, v63 = pairs(p59)
        local v64, v65 = v61(v62, v63)

        if v64 ~= nil then
            return v65 == p60
        end
    end
end
function findarray(p66, p67)
    if p66 ~= nil and (p67 ~= nil and type(p66) == 'table') then
        local v68, v69, v70 = pairs(p66)
        local v71, v72 = v68(v69, v70)

        if v71 ~= nil then
            if v72 == p67 then
                return v71
            else
                return v71
            end
        end
    end
end

u56.TargetFilter = workspace.Camera

local function u78(p73)
    local v74, v75, v76 = ipairs(game:GetService('Players'):GetPlayers())

    while true do
        local v77

        v76, v77 = v74(v75, v76)

        if v76 == nil then
            break
        end
        if p73:IsDescendantOf(v77.Character) then
            return v77
        end
    end

    return nil
end

function shoot()
    if u35.Standing then
        if game:GetService('Players').LocalPlayer.Character:FindFirstChildOfClass('Humanoid') and game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart').Velocity.magnitude < 1 then
            local _VirtualInputManager2 = game:GetService('VirtualInputManager')
            local v80 = game.Players.LocalPlayer:GetMouse()
            local _X = v80.X
            local _Y = v80.Y

            mouse1click()
            task.wait()
            _VirtualInputManager2:SendMouseButtonEvent(_X, _Y, 0, false, game, false)
            mousemoveabs(_X, _Y)
        end
    else
        local _VirtualInputManager3 = game:GetService('VirtualInputManager')
        local v84 = game.Players.LocalPlayer:GetMouse()
        local _X2 = v84.X
        local _Y2 = v84.Y

        mouse1click()
        task.wait()
        _VirtualInputManager3:SendMouseButtonEvent(_X2, _Y2, 0, false, game, false)
        mousemoveabs(_X2, _Y2)
    end
end
function ms1c(p87, p88)
    _VirtualInputManager:SendMouseButtonEvent(p87 or 0, p88 or 0, 0, true, game, false)
end
function ms1r(p89, p90)
    _VirtualInputManager:SendMouseButtonEvent(p89 or 0, p90 or 0, 0, false, game, false)
end

local function u97(p91)
    local _Parent = p91.Parent

    while _Parent and _Parent ~= game.Workspace do
        local v93, v94, v95 = pairs(game.Players:GetPlayers())

        while true do
            local v96

            v95, v96 = v93(v94, v95)

            if v95 == nil then
                break
            end
            if v96 ~= game.Players.LocalPlayer and _Parent == v96.Character then
                return v96
            end
        end

        _Parent = _Parent.Parent
    end

    return nil
end

function trigger(p98)
    if u97(u56.Target) then
        if p98 then
            if u97(u56.Target).TeamColor ~= game.Players.LocalPlayer.TeamColor then
                ms1c()
                task.wait()
                ms1r()
            end
        else
            ms1c()
            task.wait()
            ms1r()
        end
    end
end
function moveCharacter(p99)
    if getgenv().gyzxz then
        _RunService.RenderStepped:Connect(function()
            if getgenv().gyzxz then
                game.Workspace.Gravity = 0
                game.Players.LocalPlayer.Character.HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)

                local _CFrame2 = workspace.CurrentCamera.CFrame
                local v101 = Vector3.new()

                if u54.forward then
                    v101 = v101 + _CFrame2.LookVector
                end
                if u54.backward then
                    v101 = v101 - _CFrame2.LookVector
                end
                if u54.left then
                    v101 = v101 - _CFrame2.RightVector
                end
                if u54.right then
                    v101 = v101 + _CFrame2.RightVector
                end
                if u54.up then
                    v101 = v101 + Vector3.new(0, 1, 0)
                end
                if u54.down then
                    v101 = v101 - Vector3.new(0, 1, 0)
                end
                if v101.Magnitude > 0 then
                    p99.CFrame = p99.CFrame + v101.Unit * u41 * _RunService.RenderStepped:Wait()
                    p99.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                end
            else
                game.Workspace.Gravity = _Gravity
            end
        end)
    end
end
function onInputBegan(p102, p103)
    if p102.KeyCode ~= Enum.KeyCode.W then
        if p102.KeyCode ~= Enum.KeyCode.S then
            if p102.KeyCode ~= Enum.KeyCode.A then
                if p102.KeyCode ~= Enum.KeyCode.D then
                    if p102.KeyCode ~= Enum.KeyCode.Space then
                        if p102.KeyCode == Enum.KeyCode.LeftControl then
                            u54.down = true
                        end
                    else
                        u54.up = true
                    end
                else
                    u54.right = true
                end
            else
                u54.left = true
            end
        else
            u54.backward = true
        end
    else
        u54.forward = true
    end

    moveCharacter(p103)
end
function onInputEnded(p104, _)
    if p104.KeyCode ~= Enum.KeyCode.W then
        if p104.KeyCode ~= Enum.KeyCode.S then
            if p104.KeyCode ~= Enum.KeyCode.A then
                if p104.KeyCode ~= Enum.KeyCode.D then
                    if p104.KeyCode ~= Enum.KeyCode.Space then
                        if p104.KeyCode == Enum.KeyCode.LeftControl then
                            u54.down = false
                        end
                    else
                        u54.up = false
                    end
                else
                    u54.right = false
                end
            else
                u54.left = false
            end
        else
            u54.backward = false
        end
    else
        u54.forward = false
    end
end
function setupCharacter(p105)
    local _HumanoidRootPart = p105:WaitForChild('HumanoidRootPart')

    _UserInputService.InputBegan:Connect(function(p107)
        onInputBegan(p107, _HumanoidRootPart)
    end)
    _UserInputService.InputEnded:Connect(function(p108)
        onInputEnded(p108, _HumanoidRootPart)
    end)
    moveCharacter(_HumanoidRootPart)
end

game.Players.LocalPlayer.CharacterAdded:Connect(function(p109)
    setupCharacter(p109)
end)

if game.Players.LocalPlayer.Character then
    setupCharacter(game.Players.LocalPlayer.Character)
end

warn('Loaded important functions 3 / 10')

getgenv().gyzxz = false

local u110 = game.Players.LocalPlayer:GetMouse()
local _ = game.Workspace.CurrentCamera

game:GetService('UserInputService')

local _Gravity2 = game.Workspace.Gravity
local v112 = 'https://raw.githubusercontent.com/ScriptSkiddie69/LinoriaLib/main/'
local u113 = loadstring(game:HttpGet(v112 .. 'Library.lua'))()
local v114 = loadstring(game:HttpGet(v112 .. 'addons/ThemeManager.lua'))()
local v115 = loadstring(game:HttpGet(v112 .. 'addons/SaveManager.lua'))()
local u116 = loadstring(game:HttpGet(v112 .. 'SimplePath.lua'))()

warn('Loaded libraries utilities 4 / 10')
makefolder('Vortex')
makefolder('Vortex//Scan')
makefolder('Vortex//Hitboxes')
writefile('Vortex//Scan//UniversalScan.lua', game:HttpGet('https://raw.githubusercontent.com/ScriptSkiddie69/LinoriaLib/main/addons/UniversalScan.lua'))
warn('Loaded wrote folder and files for configuration system 5 / 10')

local v117 = u113
local v118 = u113.CreateWindow(v117, {
    Title = 'Vortex.lol | ' .. getgenv().ver,
    Center = true,
    AutoShow = true,
    TabPadding = 8,
    MenuFadeTime = 0.2,
})
local v119 = {
    Main = v118:AddTab('Main'),
    Movement = v118:AddTab('Movements'),
    Visual = v118:AddTab('Visuals'),
    Rage = v118:AddTab('Rage'),
    Global = v118:AddTab('Global Settings'),
    ['UI Settings'] = v118:AddTab('UI Settings'),
}
local _Lighting = game.Lighting
local v121 = v119.Visual:AddLeftTabbox()
local _Drawesp = v121:AddTab('Draw esp')
local _Chams = v121:AddTab('Chams')
local _World = v119.Visual:AddRightGroupbox('World')
local _RootPart2 = v119.Movement:AddLeftGroupbox('RootPart')
local _Camera = v119.Main:AddLeftGroupbox('Camera')
local _AimEnvironment = v119.Rage:AddLeftGroupbox('Aim Environment')
local _Settings = v119.Global:AddLeftGroupbox('Settings')
local v129 = v119.Rage:AddRightTabbox()
local _Root = v129:AddTab('Root')
local _Camera2 = v129:AddTab('Camera')
local u132 = nil

_Camera2:AddToggle('Override', {
    Text = 'Override fov',
    Default = false,
    Tooltip = 'replaces fov to old',
    Callback = function(p133)
        getgenv().ovr = p133

        local _FieldOfView = workspace.Camera.FieldOfView

        if getgenv().ovr then
            u132 = game:GetService('RunService').RenderStepped:Connect(function()
                workspace.Camera.FieldOfView = _FieldOfView
            end)
        elseif u132 then
            u132:Disconnect()
        end
    end,
})

getgenv().default = 25
getgenv().tp = false

local _LocalPlayer = game:GetService('Players').LocalPlayer
local _CurrentCamera = game.Workspace.CurrentCamera
local _CameraMaxZoomDistance = _LocalPlayer.CameraMaxZoomDistance
local _CameraMinZoomDistance = _LocalPlayer.CameraMinZoomDistance

local function u139()
    if workspace:FindFirstChild('ThirdPerson') then
        workspace.ThirdPerson.Value = true
        _LocalPlayer.CameraMode = Enum.CameraMode.Classic
        _LocalPlayer.CameraMinZoomDistance = 10
        _LocalPlayer.CameraMaxZoomDistance = math.huge
    else
        game.Players.LocalPlayer.DevEnableMouseLock = true
        _LocalPlayer.CameraMode = Enum.CameraMode.Classic
        _UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        _LocalPlayer.CameraMinZoomDistance = 10
        _LocalPlayer.CameraMaxZoomDistance = math.huge
    end
end
local function u140()
    if workspace:FindFirstChild('ThirdPerson') then
        workspace.ThirdPerson.Value = false
    end

    _LocalPlayer.CameraMode = Enum.CameraMode.Classic
    _UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    _LocalPlayer.CameraMinZoomDistance = _CameraMinZoomDistance
    _LocalPlayer.CameraMaxZoomDistance = _CameraMaxZoomDistance
end
local function u142(p141)
    getgenv().tp = p141

    if getgenv().tp then
        u139()
    else
        u140()
    end
end

function fp()
    if workspace:FindFirstChild('ThirdPerson') then
        workspace.ThirdPerson.Value = false
    else
        game.Players.LocalPlayer.CameraMode = 'LockFirstPerson'
    end
end

local u143 = nil

getgenv().kbs = false

_Camera2:AddToggle('ThirdPerson', {
    Text = 'Third Person',
    Default = true,
    Tooltip = 'Tthakridp erson',
    Callback = function(p144)
        getgenv().tp = p144

        if getgenv().tp then
            u143 = game:GetService('RunService').RenderStepped:Connect(function()
                wait()

                if getgenv().kbs then
                    u142(getgenv().tp)
                else
                    u142(getgenv().tp)
                end
            end)
        else
            if u143 then
                u143:Disconnect()
            end

            u142(getgenv().tp)
        end
    end,
})
_Camera2:AddLabel('Third person keybind'):AddKeyPicker('ThirdPKB', {
    Default = 'E',
    SyncToggleState = false,
    Mode = 'Hold',
    Text = 'Third person keybind',
    NoUI = false,
    Callback = function(p145)
        getgenv().kbs = p145

        print(p145)
    end,
    ChangedCallback = function(p146)
        getgenv().kbs = p146
    end,
})

local _LocalPlayer2 = game:GetService('Players').LocalPlayer
local u148 = nil
local u149 = nil
local u150 = nil

local function u151()
    u148 = _LocalPlayer2.Character:FindFirstChildOfClass('Humanoid').RootPart.CFrame
    u150 = game:GetService('RunService').Heartbeat:Connect(function()
        u148 = _LocalPlayer2.Character:FindFirstChildOfClass('Humanoid').RootPart.CFrame
    end)

    _LocalPlayer2.Character:FindFirstChildOfClass('Humanoid').RootPart:GetPropertyChangedSignal('CFrame'):Connect(function()
        u149 = true
        _LocalPlayer2.Character:FindFirstChildOfClass('Humanoid').RootPart.CFrame = u148

        game:GetService('RunService').Heartbeat:Wait()

        u149 = false
    end)
    _LocalPlayer2.Character:FindFirstChildOfClass('Humanoid').Died:Connect(function()
        u150:Disconnect()
    end)
end

_LocalPlayer2.CharacterAdded:Connect(function(p152)
    if getgenv().dam3 then
        repeat
            game:GetService('RunService').Heartbeat:Wait()
        until p152:FindFirstChildOfClass('Humanoid')
        repeat
            game:GetService('RunService').Heartbeat:Wait()
        until p152:FindFirstChildOfClass('Humanoid').RootPart

        u151()
    end
end)
_LocalPlayer2.CharacterRemoving:Connect(function()
    u150:Disconnect()
end)
_Root:AddToggle('AnticheatDis', {
    Text = 'Anticheat disabler',
    Default = false,
    Tooltip = 'Disables all type of anticheat (not accurate)',
    Callback = function(p153)
        getgenv().dam3 = p153

        if getgenv().dam3 then
            u151()
        elseif u150 then
            u150:Disconnect()
        end
    end,
})

local u154 = nil
local u155 = nil
local u156 = nil

_Root:AddToggle('Fling', {
    Text = 'Fling',
    Default = false,
    Tooltip = 'flings people',
    Callback = function(p157)
        if p157 then
            u154 = game:GetService('RunService').Heartbeat:Connect(function()
                u155 = game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart').AssemblyLinearVelocity
                game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart').AssemblyLinearVelocity = Vector3.new(1, 1, 1) * 9000000000

                game:GetService('RunService').RenderStepped:Wait()

                game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart').AssemblyLinearVelocity = u155
            end)
            u156 = game.Players.LocalPlayer.CharacterAdded:Connect(function(p158)
                u154 = game:GetService('RunService').Heartbeat:Connect(function()
                    u155 = p158:FindFirstChild('HumanoidRootPart').AssemblyLinearVelocity
                    p158:FindFirstChild('HumanoidRootPart').AssemblyLinearVelocity = Vector3.new(1, 1, 1) * 1952255

                    game:GetService('RunService').RenderStepped:Wait()

                    p158:FindFirstChild('HumanoidRootPart').AssemblyLinearVelocity = u155
                end)
            end)
        elseif u156 and u154 then
            u154:Disconnect()
            u156:Disconnect()
        elseif u154 then
            u154:Disconnect()
        elseif u156 then
            u156:Disconnect()
        end
    end,
})
_Root:AddToggle('AIPath', {
    Text = 'AI Mode',
    Default = false,
    Tooltip = 'ai yes',
    Callback = function(p159)
        u36.Enabled = p159
    end,
})
_Root:AddToggle('AIVisualize', {
    Text = 'AI Path Visualize',
    Default = true,
    Tooltip = 'ai yes',
    Callback = function(p160)
        u36.Visualize = p160
    end,
})
_Root:AddToggle('AISpeedhack', {
    Text = 'AI speedhack',
    Default = true,
    Tooltip = 'ai yes',
    Callback = function(p161)
        u36.SpeedHack = p161
    end,
})
_Root:AddSlider('AiDistance', {
    Text = 'AI max distance',
    Default = 10000,
    Min = 1,
    Max = 10000,
    Rounding = 1,
    Compact = false,
    Callback = function(p162)
        if p162 > 9000 then
            u36.MaxDistance = math.huge
        else
            u36.MaxDistance = p162
        end
    end,
})
_Root:AddToggle('AntiAIM', {
    Text = 'AntiAim/SpinBot',
    Default = false,
    Tooltip = 'Spins u',
    Callback = function(p163)
        getgenv().sjak = p163

        while getgenv().sjak do
            wait()

            if not getgenv().sjak then
                break
            end

            local _HumanoidRootPart2 = game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
            local v165 = math.random(-getgenv().lv, getgenv().lv)
            local v166 = math.random(-getgenv().lv, getgenv().lv)

            if v165 ~= 0 and v166 ~= 0 then
                local v167 = Vector3.new(v165, 0, v166)
                local _unit = (_HumanoidRootPart2.Position + v167 - _HumanoidRootPart2.Position).unit

                _HumanoidRootPart2.CFrame = CFrame.new(_HumanoidRootPart2.Position, _HumanoidRootPart2.Position + _unit)
            end
        end
    end,
})
_Root:AddSlider('AntiAimSpeed', {
    Text = 'Antiaim intensity speed',
    Default = 500,
    Min = 0,
    Max = 1000,
    Rounding = 1,
    Compact = false,
    Callback = function(p169)
        getgenv().lv = p169
    end,
})

local u170 = 0
local u171 = 0

_Root:AddToggle('CsgoSpin', {
    Text = 'Csgo spin',
    Default = false,
    Tooltip = 'Spins u',
    Callback = function(p172)
        getgenv().sjaks = p172

        while getgenv().sjaks do
            wait(getgenv().fuack)

            if not getgenv().sjaks then
                break
            end

            local _HumanoidRootPart3 = game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

            if u170 ~= 0 or u171 ~= 0 then
                if u170 ~= 1 or u171 ~= 1 then
                    if u170 ~= 2 or u171 ~= 2 then
                        if u170 == 3 and u171 == 3 then
                            u170 = 0
                            u171 = 0

                            local v174 = Vector3.new(-90, 0, -90)
                            local _unit2 = (_HumanoidRootPart3.Position + v174 - _HumanoidRootPart3.Position).unit

                            _HumanoidRootPart3.CFrame = CFrame.new(_HumanoidRootPart3.Position, _HumanoidRootPart3.Position + _unit2)
                        end
                    else
                        print('ssaaaaaa')

                        u170 = u170 + 1
                        u171 = u171 + 1

                        local v176 = Vector3.new(-90, 0, 90)
                        local _unit3 = (_HumanoidRootPart3.Position + v176 - _HumanoidRootPart3.Position).unit

                        _HumanoidRootPart3.CFrame = CFrame.new(_HumanoidRootPart3.Position, _HumanoidRootPart3.Position + _unit3)
                    end
                else
                    print('ttttttttaaaaaaaa')

                    u170 = u170 + 1
                    u171 = u171 + 1

                    local v178 = Vector3.new(90, 0, 90)
                    local _unit4 = (_HumanoidRootPart3.Position + v178 - _HumanoidRootPart3.Position).unit

                    _HumanoidRootPart3.CFrame = CFrame.new(_HumanoidRootPart3.Position, _HumanoidRootPart3.Position + _unit4)
                end
            else
                print('aaaaaaawwwwwwwwwww')

                u170 = u170 + 1
                u171 = u171 + 1

                local v180 = Vector3.new(90, 0, -90)
                local _unit5 = (_HumanoidRootPart3.Position + v180 - _HumanoidRootPart3.Position).unit

                _HumanoidRootPart3.CFrame = CFrame.new(_HumanoidRootPart3.Position, _HumanoidRootPart3.Position + _unit5)
            end
        end
    end,
})
_Root:AddSlider('AntiAimSpeed', {
    Text = 'Cs spin speed',
    Default = 5,
    Min = 0,
    Max = 100,
    Rounding = 1,
    Compact = false,
    Callback = function(p182)
        getgenv().fuack = p182 / 100
    end,
})
_Root:AddToggle('DSpoof', {
    Text = 'Directional Spoofer',
    Default = false,
    Tooltip = 'Spoofs ur lookvector',
    Callback = function(p183)
        getgenv().gag = p183

        while getgenv().gag do
            wait(0.05)

            if not getgenv().gag then
                break
            end

            local _HumanoidRootPart4 = game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
            local v185 = 5.953333333333333e28
            local v186 = math.random(-v185, v185)
            local v187 = math.random(-v185, v185)

            Vector3.new(v186, 0, v187)

            local v188 = -game.Workspace.CurrentCamera.CFrame.LookVector
            local _unit6 = (_HumanoidRootPart4.Position + v188 - _HumanoidRootPart4.Position).unit

            _HumanoidRootPart4.CFrame = CFrame.new(_HumanoidRootPart4.Position, _HumanoidRootPart4.Position + _unit6)
        end
    end,
})
_Root:AddToggle('NNSpoof', {
    Text = 'NaN Spoofer',
    Default = false,
    Tooltip = 'Spoofs ur position',
    Callback = function(p190)
        getgenv().gags = p190

        while getgenv().gags do
            wait()

            if not getgenv().gag then
                break
            end

            local _HumanoidRootPart5 = game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
            local v192 = 1
            local v193 = math.random(-v192, v192)
            local v194 = math.random(-v192, v192)

            if v193 ~= 0 and v194 ~= 0 then
                local v195 = Vector3.new(v193, 0, v194)
                local _unit7 = (_HumanoidRootPart5.Position + v195 - _HumanoidRootPart5.Position).unit

                _HumanoidRootPart5.CFrame = CFrame.new(_HumanoidRootPart5.Position, _HumanoidRootPart5.Position + _unit7)
            end
        end
    end,
})
_Root:AddToggle('BackTrack', {
    Text = 'Backtrack Legacy',
    Default = false,
    Tooltip = 'uses legacy of backtrack less laggy',
    Callback = function(p197)
        u32.Legacy = p197
    end,
})
_Root:AddToggle('BackTrack', {
    Text = 'Backtrack',
    Default = false,
    Tooltip = 'backtracks yep',
    Callback = function(p198)
        u32.Enabled = p198
    end,
})
_Root:AddToggle('BackTrackTC', {
    Text = 'Backtrack teamcheck',
    Default = false,
    Tooltip = 'backtracks yep',
    Callback = function(p199)
        u32.TeamCheck = p199
    end,
})
_Root:AddSlider('BacktrackDelay', {
    Text = 'Backtrack latency',
    Default = 5,
    Min = 0,
    Max = 100,
    Rounding = 1,
    Compact = false,
    Callback = function(p200)
        u32.delay = p200
    end,
})
_Root:AddSlider('BacktrackDelay', {
    Text = 'Backtrack destroy delay',
    Default = 15,
    Min = 0,
    Max = 100,
    Rounding = 1,
    Compact = false,
    Callback = function(p201)
        u32.destroyFix = p201 / 10
    end,
})
_Root:AddSlider('BacktrackTransparency', {
    Text = 'Backtrack transparency',
    Default = 5,
    Min = 0,
    Max = 10,
    Rounding = 1,
    Compact = false,
    Callback = function(p202)
        u32.transparency = (10 - p202) / 10
    end,
})
_Root:AddLabel('BacktrackCOlor'):AddColorPicker('BacktrackCOlor', {
    Default = Color3.new(0.886275, 0.466667, 0.811765),
    Title = 'Backtrack Color',
    Transparency = 0,
    Callback = function(p203)
        u32.color = p203
    end,
})

local u204 = 'HRP'

_Root:AddDropdown('MethodLagswtch', {
    Values = {
        'HRP',
        'Network',
    },
    Default = 1,
    Multi = false,
    Text = 'Lagswitch method',
    Tooltip = 'yep method',
    Callback = function(p205)
        u204 = p205
    end,
})
_Root:AddLabel('Lagswitch'):AddKeyPicker('Lagswitch', {
    Default = 'E',
    SyncToggleState = false,
    Mode = 'Toggle',
    Text = 'Lagswitch',
    NoUI = false,
})

getgenv().sped = 20
getgenv().spiin = false

_Settings:AddSlider('RandomHead', {
    Text = 'Head random chance',
    Default = 50,
    Min = 0,
    Max = 100,
    Rounding = 1,
    Compact = false,
    Callback = function(p206)
        getgenv().hr = p206
    end,
})
_Settings:AddSlider('RandomTorso', {
    Text = 'Torso random chance',
    Default = 50,
    Min = 0,
    Max = 100,
    Rounding = 1,
    Compact = false,
    Callback = function(p207)
        getgenv().tr = p207
    end,
})

getgenv().ffs = false

_Settings:AddToggle('ForceFields', {
    Text = 'ForceField Check',
    Default = false,
    Tooltip = 'This works for aimbot, rage tabs',
    Callback = function(p208)
        u34.Ffs = p208
        u35.Ffs = p208
    end,
})

local u209 = nil

_Settings:AddInput('Whitelist', {
    Default = 'name here',
    Numeric = false,
    Finished = false,
    Text = 'Whitelist player name',
    Tooltip = 'yes',
    Placeholder = 'name here',
    Callback = function(p210)
        u209 = p210
    end,
})
_Settings:AddButton({
    Text = 'Submit whitelist player',
    Func = function()
        if u209 ~= nil then
            local v211 = u209

            table.insert(u57, v211:lower())
        end
    end,
    DoubleClick = false,
    Tooltip = 'Yep',
})

local u212 = nil

_Settings:AddInput('Unwhitelist', {
    Default = 'name here',
    Numeric = false,
    Finished = false,
    Text = 'Unwhitelist player name',
    Tooltip = 'yes',
    Placeholder = 'name here',
    Callback = function(p213)
        u212 = p213
    end,
})
_Settings:AddButton({
    Text = 'Submit Unwhitelist player',
    Func = function()
        if u212 ~= nil then
            local v214 = u212

            table.remove(u57, findarray(u57, v214:lower()))
        end
    end,
    DoubleClick = false,
    Tooltip = 'Yep',
})

getgenv().bools = false
getgenv().tr = 50
getgenv().hr = 50

_AimEnvironment:AddSlider('MySlider', {
    Text = 'Autolock distance',
    Default = 10000,
    Min = 1,
    Max = 10000,
    Rounding = 1,
    Compact = false,
    Callback = function(p215)
        if p215 > 9000 then
            u35.Distance = math.huge
        else
            u35.Distance = p215
        end
    end,
})
_AimEnvironment:AddToggle('AutoLock', {
    Text = 'Auto Lock',
    Default = false,
    Tooltip = 'Auto locks',
    Callback = function(p216)
        u35.AutoLock = p216
    end,
})
_AimEnvironment:AddToggle('AutoLockToggle', {
    Text = 'Auto lock keybind toggle',
    Default = true,
    Tooltip = 'Auto lock keybind tyes',
    Callback = function(p217)
        u35.AutoLockKB = p217
    end,
})
_AimEnvironment:AddLabel('Autolock keybind'):AddKeyPicker('AutoLockKB', {
    Default = 'MB2',
    SyncToggleState = false,
    Mode = 'Hold',
    Text = 'AutoLock keybind',
    NoUI = false,
    Callback = function(p218)
        u29 = p218
    end,
    ChangedCallback = function(p219)
        u35.Key = p219
    end,
})
_AimEnvironment:AddToggle('AutoLockFriendly', {
    Text = 'Friend check',
    Default = false,
    Tooltip = 'Auto lock teamcheck',
    Callback = function(p220)
        u35.Friendly = p220
    end,
})
_AimEnvironment:AddToggle('AutoLockTeamcheck', {
    Text = 'Auto Lock Teamcheck',
    Default = false,
    Tooltip = 'Auto lock teamcheck',
    Callback = function(p221)
        u35.AutoLockTC = p221
    end,
})
_AimEnvironment:AddToggle('AutoLockWC', {
    Text = 'Auto Lock wallcheck',
    Default = false,
    Tooltip = 'Toggles wallcheck',
    Callback = function(p222)
        u35.WallCheck = p222
    end,
})
_AimEnvironment:AddToggle('AutoLockLT', {
    Text = 'Auto Lock Line target',
    Default = false,
    Tooltip = 'Adds a line on targets',
    Callback = function(p223)
        u35.TargetLine = p223
    end,
})
_AimEnvironment:AddToggle('ShowFov', {
    Text = 'Show fov',
    Default = false,
    Tooltip = 'Show fov',
    Callback = function(p224)
        u35.ShowFOV = p224
    end,
})
_AimEnvironment:AddLabel('Fov color'):AddColorPicker('ColorFov', {
    Default = Color3.new(255, 0, 0),
    Title = 'Some color',
    Transparency = 0,
    Callback = function(p225)
        u35.FOVColor = p225
    end,
})
_AimEnvironment:AddSlider('FovSIze', {
    Text = 'Fov size ',
    Default = 45,
    Min = 1,
    Max = 500,
    Rounding = 1,
    Compact = false,
    Callback = function(p226)
        u35.FOV = p226
    end,
})
_AimEnvironment:AddSlider('AutoLockReactionTime', {
    Text = 'Auto Lock reaction time (MS)',
    Default = 1,
    Min = 0,
    Max = 100,
    Rounding = 1,
    Compact = false,
    Callback = function(p227)
        u35.AutoLockRT = p227 / 100
    end,
})
_AimEnvironment:AddToggle('AutoTap', {
    Text = 'Auto Tap',
    Default = false,
    Tooltip = 'Auto Taps',
    Callback = function(p228)
        u35.AutoClick = p228
    end,
})
_AimEnvironment:AddToggle('AutoTapState', {
    Text = 'Auto Tap only if standing',
    Default = false,
    Tooltip = 'Auto Taps',
    Callback = function(p229)
        u35.Standing = p229
    end,
})
_AimEnvironment:AddToggle('AutoTapTc', {
    Text = 'Auto Tap TeamCheck',
    Default = false,
    Tooltip = 'Auto Tap teamcheck',
    Callback = function(p230)
        u35.AutoClickTC = p230
    end,
})
_AimEnvironment:AddSlider('AutoTapReactionTIme', {
    Text = 'Auto Tap reaction time (MS)',
    Default = 1,
    Min = 0,
    Max = 100,
    Rounding = 1,
    Compact = false,
    Callback = function(p231)
        u35.AutoClickRT = p231 / 100
    end,
})

u34.AliveCheck = true

_Camera:AddDropdown('OffsetCalc', {
    Values = {
        '+',
        '-',
    },
    Default = 1,
    Multi = false,
    Text = 'Offset calculation type method',
    Tooltip = 'Select a method',
    Callback = function(p232)
        getgenv().offsettype = p232
    end,
})
_Camera:AddSlider('OffsetSex', {
    Text = 'Offset (X)',
    Default = 0,
    Min = 1,
    Max = 100,
    Rounding = 1,
    Compact = false,
    Callback = function(p233)
        getgenv().offset = {
            p233,
            getgenv().offset[2],
        }
    end,
})
_Camera:AddSlider('OffsetWhy', {
    Text = 'Offset (Y)',
    Default = 51.8,
    Min = 1,
    Max = 100,
    Rounding = 1,
    Compact = false,
    Callback = function(p234)
        getgenv().offset = {
            getgenv().offset[1],
            p234,
        }
    end,
})
_Camera:AddLabel('Aimbot keybind'):AddKeyPicker('AimbotKBSa', {
    Default = 'Q',
    SyncToggleState = false,
    Mode = 'Hold',
    Text = 'Enable aimbot',
    NoUI = false,
    Callback = function(p235)
        u28 = p235
    end,
    ChangedCallback = function(p236)
        u34.Key = p236
    end,
})
_Camera:AddDropdown('Meth', {
    Values = {
        'Camera',
        'Silent',
        'Event',
    },
    Default = 1,
    Multi = false,
    Text = 'Aimbot method',
    Tooltip = 'Select a method',
    Callback = function(p237)
        getgenv().method = p237
    end,
})
_Camera:AddSlider('MySlider', {
    Text = 'Aimbot distance',
    Default = 10000,
    Min = 0,
    Max = 10000,
    Rounding = 1,
    Compact = false,
    Callback = function(p238)
        if p238 > 9000 then
            u34.Distance = math.huge
        else
            u34.Distance = p238
        end
    end,
})
_Camera:AddToggle('AimLcks', {
    Text = 'Aimbot',
    Default = false,
    Tooltip = 'Locks',
    Callback = function(p239)
        u34.Enabled = p239
    end,
})

u34.PlayerPart = 'Head'

_Camera:AddDropdown('AimbotTargetPart', {
    Values = {
        'Head',
        'HumanoidRootPart',
        'Random',
    },
    Default = 1,
    Multi = false,
    Text = 'Aimbot targetpart',
    Tooltip = 'Select a targetpart',
    Callback = function(p240)
        getgenv().watf = p240

        if getgenv().watf ~= 'Random' then
            getgenv().drugsFR = false
            u34.PlayerPart = p240
        else
            getgenv().drugsFR = true
        end
    end,
})
_Camera:AddToggle('ShowFfov', {
    Text = 'Show fov',
    Default = false,
    Tooltip = 'Shows fov',
    Callback = function(p241)
        u34.ShowFOV = p241
    end,
})
_Camera:AddSlider('FovSizee', {
    Text = 'Fov Size',
    Default = 55,
    Min = 1,
    Max = 1000,
    Rounding = 1,
    Compact = false,
    Callback = function(p242)
        u34.FOV = p242
    end,
})
_Camera:AddToggle('TargetLineAimbOT', {
    Text = 'Target Line',
    Default = false,
    Tooltip = 'Puts a line on target',
    Callback = function(p243)
        u34.TargetLine = p243
    end,
})
_Camera:AddToggle('AutoLocskFriendly', {
    Text = 'Friend check',
    Default = false,
    Tooltip = 'Auto lock teamcheck',
    Callback = function(p244)
        u34.Friendly = p244
    end,
})
_Camera:AddToggle('TeamCheckAimbot', {
    Text = 'Teamcheck',
    Default = false,
    Tooltip = 'Checks teammate',
    Callback = function(p245)
        u34.TeamCheck = p245
    end,
})
_Camera:AddToggle('WallCheckAimbot', {
    Text = 'Wallcheck',
    Default = false,
    Tooltip = 'Checks if character is visible',
    Callback = function(p246)
        u34.VisibilityCheck = p246
    end,
})
_Camera:AddSlider('Smoothing', {
    Text = 'Smoothness',
    Default = 8,
    Min = 0,
    Max = 10,
    Rounding = 1,
    Compact = false,
    Callback = function(p247)
        u34.Smoothing = p247
    end,
})
_RootPart2:AddSlider('HipHeight', {
    Text = 'HipHeight value',
    Default = 3,
    Min = 0,
    Max = 200,
    Rounding = 1,
    Compact = false,
    Callback = function(p248)
        game.Players.LocalPlayer.Character.Humanoid.HipHeight = p248
    end,
})
_RootPart2:AddSlider('WalkSped', {
    Text = 'WalkSpeed value',
    Default = 16,
    Min = 0,
    Max = 200,
    Rounding = 1,
    Compact = false,
    Callback = function(p249)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p249
    end,
})
_RootPart2:AddSlider('JumpPower', {
    Text = 'JumpPower value',
    Default = 3,
    Min = 0,
    Max = 200,
    Rounding = 1,
    Compact = false,
    Callback = function(p250)
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = p250
        game.Players.LocalPlayer.Character.Humanoid.JumpHeight = p250
    end,
})
_RootPart2:AddSlider('Gravity', {
    Text = 'Gravity (default: ' .. tostring(_Gravity2) .. ' )',
    Default = _Gravity2,
    Min = 0,
    Max = 200,
    Rounding = 1,
    Compact = false,
    Callback = function(p251)
        game.Workspace.Gravity = p251
    end,
})
_RootPart2:AddSlider('FlySpeed', {
    Text = 'Fly Speed',
    Default = 15,
    Min = 1,
    Max = 1000,
    Rounding = 1,
    Compact = false,
    Callback = function(p252)
        u41 = p252
    end,
})
_RootPart2:AddToggle('Anchor', {
    Text = 'Freeze',
    Default = false,
    Tooltip = 'Freezes ur self',
    Callback = function(p253)
        getgenv().gyzxzz = p253

        if getgenv().gyzxzz then
            game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = true
        else
            game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = false
        end
    end,
})
_RootPart2:AddToggle('Fly', {
    Text = 'Fly',
    Default = false,
    Tooltip = 'Makes u able to fly',
    Callback = function(p254)
        getgenv().gyzxz = p254
    end,
})

local u255 = 50

_RootPart2:AddSlider('BhopSpeed', {
    Text = 'BHop speed',
    Default = 50,
    Min = 1,
    Max = 1000,
    Rounding = 1,
    Compact = false,
    Callback = function(p256)
        u255 = p256
    end,
})
_RootPart2:AddToggle('Bhop', {
    Text = 'BHop',
    Default = false,
    Tooltip = 'Makes u run like a bunny',
    Callback = function(p257)
        local _UserInputService2 = game:GetService('UserInputService')

        getgenv().bhoploopval = p257

        while bhoploopval do
            game:GetService('RunService').RenderStepped:Wait()

            if not getgenv().bhoploopval then
                break
            end
            if _UserInputService2:IsKeyDown('Space') and game.Players.LocalPlayer.Character then
                autojump()

                local _HumanoidRootPart6 = game.Players.LocalPlayer.Character.HumanoidRootPart
                local v260 = _UserInputService2:IsKeyDown('A') and 90 or 0
                local v261 = _UserInputService2:IsKeyDown('S') and 180 or v260
                local v262 = _UserInputService2:IsKeyDown('D') and 270 or v261
                local v263 = _UserInputService2:IsKeyDown('A') and _UserInputService2:IsKeyDown('W') and 45 or v262
                local v264 = _UserInputService2:IsKeyDown('D') and _UserInputService2:IsKeyDown('W') and 315 or v263
                local v265 = _UserInputService2:IsKeyDown('D') and _UserInputService2:IsKeyDown('S') and 225 or v264
                local v266 = _UserInputService2:IsKeyDown('A') and _UserInputService2:IsKeyDown('S') and 145 or v265

                if game.Players.LocalPlayer.Character.Humanoid:GetState() == Enum.HumanoidStateType.Freefall then
                    local _, v267, _ = workspace.CurrentCamera.CFrame:ToOrientation()
                    local v268 = CFrame.new(workspace.CurrentCamera.CFrame.Position) * CFrame.Angles(0, v267, 0) * CFrame.Angles(0, math.rad(v266), 0)

                    game.Players.LocalPlayer.Character.Humanoid.Jump = true
                    _HumanoidRootPart6.CFrame = _HumanoidRootPart6.CFrame + Vector3.new(v268.LookVector.X, 0, v268.LookVector.Z) * u255 / 50
                end
            end
        end
    end,
})

local u269 = 50

_RootPart2:AddSlider('SpedHecker', {
    Text = 'SpedHecker speed',
    Default = 50,
    Min = 1,
    Max = 1000,
    Rounding = 1,
    Compact = false,
    Callback = function(p270)
        u269 = p270
    end,
})
_RootPart2:AddToggle('FurySpedHeck', {
    Text = 'Fury spedheck',
    Default = false,
    Tooltip = 'Makes u run like a furry',
    Callback = function(p271)
        local _UserInputService3 = game:GetService('UserInputService')

        getgenv().bhoploopvals = p271

        while bhoploopvals do
            game:GetService('RunService').RenderStepped:Wait()

            local v273 = game.Players.LocalPlayer.Character or game.Players.LocalPlayer.CharacterAdded:Wait()

            if not getgenv().bhoploopvals then
                break
            end
            if _UserInputService3:IsKeyDown('W') or (_UserInputService3:IsKeyDown('A') or (_UserInputService3:IsKeyDown('S') or _UserInputService3:IsKeyDown('D') and v273)) then
                local _HumanoidRootPart7 = v273:WaitForChild('HumanoidRootPart')
                local v275 = _UserInputService3:IsKeyDown('A') and 90 or 0
                local v276 = _UserInputService3:IsKeyDown('S') and 180 or v275
                local v277 = _UserInputService3:IsKeyDown('D') and 270 or v276
                local v278 = _UserInputService3:IsKeyDown('A') and _UserInputService3:IsKeyDown('W') and 45 or v277
                local v279 = _UserInputService3:IsKeyDown('D') and _UserInputService3:IsKeyDown('W') and 315 or v278
                local v280 = _UserInputService3:IsKeyDown('D') and _UserInputService3:IsKeyDown('S') and 225 or v279
                local v281 = _UserInputService3:IsKeyDown('A') and _UserInputService3:IsKeyDown('S') and 145 or v280
                local _, v282, _ = workspace.CurrentCamera.CFrame:ToOrientation()
                local v283 = CFrame.new(workspace.CurrentCamera.CFrame.Position) * CFrame.Angles(0, v282, 0) * CFrame.Angles(0, math.rad(v281), 0)

                v273:WaitForChild('Humanoid').Jump = true
                _HumanoidRootPart7.CFrame = _HumanoidRootPart7.CFrame + Vector3.new(v283.LookVector.X, 0, v283.LookVector.Z) * u269 / 50
            end
        end
    end,
})
_RootPart2:AddToggle('AutoCrocuh', {
    Text = 'Auto crouch',
    Default = false,
    Tooltip = 'Crouch for u retard',
    Callback = function(p284)
        getgenv().hh = p284

        while getgenv().hh do
            wait()

            if not getgenv().hh then
                keyrelease(17)
            end
            if not getgenv().hh then
                break
            end

            keypress(17)
        end
    end,
})
_Drawesp:AddToggle('BoxEsp', {
    Text = 'Box esp',
    Default = false,
    Tooltip = 'makes a box to players yes',
    Callback = function(p285)
        getgenv().d = p285
        u33.Box.Enabled = getgenv().d
    end,
})
_Drawesp:AddToggle('BoxEspColor', {
    Text = 'Box team color',
    Default = false,
    Tooltip = 'makes a box color to certain players yes',
    Callback = function(p286)
        getgenv().ddd = p286
        u33.Box.TeamCheck = getgenv().ddd
    end,
})
_Drawesp:AddLabel('Box Color'):AddColorPicker('ColohffhrPicker', {
    Default = Color3.new(255, 255, 255),
    Title = 'color',
    Transparency = 0,
    Callback = function(p287)
        getgenv().univcolor = p287
    end,
})
_Drawesp:AddSlider('BoxEspThickness', {
    Text = 'Box thickness',
    Default = 1,
    Min = 1,
    Max = 10,
    Rounding = 1,
    Compact = false,
    Callback = function(p288)
        u33.Box.Thickness = p288
    end,
})
_Drawesp:AddSlider('BoxTransparency', {
    Text = 'Box transparency',
    Default = 1,
    Min = 0,
    Max = 10,
    Rounding = 1,
    Compact = false,
    Callback = function(p289)
        u33.Box.Transparency = p289
    end,
})
_Drawesp:AddToggle('BoxFilled', {
    Text = 'Box filled',
    Default = false,
    Tooltip = 'Fill box',
    Callback = function(p290)
        u33.Box.Filled = p290
    end,
})
_Drawesp:AddToggle('LineEsp', {
    Text = 'Line esp',
    Default = false,
    Tooltip = 'makes a line to players yes',
    Callback = function(p291)
        getgenv().nespzz = p291
        u33.Line.Enabled = getgenv().nespzz
    end,
})
_Drawesp:AddDropdown('LineMethd', {
    Values = {
        'Mouse',
        'Top',
        'Bottom',
    },
    Default = 1,
    Multi = false,
    Text = 'Line position',
    Tooltip = 'changes psotiino',
    Callback = function(p292)
        u33.Line.From = p292
    end,
})
_Drawesp:AddLabel('Line Color'):AddColorPicker('LineColor', {
    Default = Color3.new(255, 255, 255),
    Title = 'color',
    Transparency = 0,
    Callback = function(p293)
        u33.Line.Color = p293
    end,
})
_Drawesp:AddSlider('LineThickness', {
    Text = 'Line thickness',
    Default = 1,
    Min = 1,
    Max = 10,
    Rounding = 1,
    Compact = false,
    Callback = function(p294)
        u33.Line.Thickness = p294
    end,
})
_Drawesp:AddSlider('LineTrans', {
    Text = 'Line transparency',
    Default = 1,
    Min = 0,
    Max = 10,
    Rounding = 1,
    Compact = false,
    Callback = function(p295)
        u33.Line.Transparency = p295
    end,
})
_Drawesp:AddToggle('NameEsp', {
    Text = 'Name esp',
    Default = false,
    Tooltip = 'makes a text to players yes',
    Callback = function(p296)
        getgenv().nespz = p296
        u33.Text.Enabled = getgenv().nespz
    end,
})
_Drawesp:AddLabel('Text Color'):AddColorPicker('TexTcOLOR', {
    Default = Color3.new(255, 255, 255),
    Title = 'color',
    Transparency = 0,
    Callback = function(p297)
        u33.Text.Color = p297
    end,
})
_Drawesp:AddSlider('TexTsIZE', {
    Text = 'Text size',
    Default = 14,
    Min = 1,
    Max = 100,
    Rounding = 1,
    Compact = false,
    Callback = function(p298)
        u33.Text.Size = p298
    end,
})
_Drawesp:AddSlider('FontText', {
    Text = 'Font',
    Default = 3,
    Min = 1,
    Max = 3,
    Rounding = 1,
    Compact = false,
    Callback = function(p299)
        u33.Text.Font = p299
    end,
})
warn('Loaded secured check, Secured Uis, Visuals, Instances 9 / 10')
warn('\r\nWhilst Secured checks are effective it disables certain function to prevent bans\r\n')
_Drawesp:AddLabel('Outline Color'):AddColorPicker('OutlineColor', {
    Default = Color3.new(255, 255, 255),
    Title = 'Outline colors',
    Transparency = 0,
    Callback = function(p300)
        u33.Text.OutlineColor = p300
    end,
})
_Drawesp:AddToggle('TextOutLIHNE', {
    Text = 'Text outline',
    Default = false,
    Tooltip = 'this makes it outline yes done fuck u',
    Callback = function(p301)
        u33.Text.Outline = p301
    end,
})
_Drawesp:AddToggle('texTcoENTER', {
    Text = 'Text Center',
    Default = false,
    Tooltip = 'this makes it center yes done fuck u',
    Callback = function(p302)
        u33.Text.Center = p302
    end,
})
_Chams:AddToggle('HighlightEsp', {
    Text = 'Highlight esp',
    Default = false,
    Tooltip = 'makes a highlight to players yes',
    Callback = function(p303)
        getgenv().nespsz = p303
        u33.Highlight.Enabled = getgenv().nespsz
    end,
})
_Chams:AddToggle('HighlightEspTeamCheck', {
    Text = 'Highlight teamcheck',
    Default = false,
    Tooltip = 'makes a highlight teamcheck to players yes',
    Callback = function(p304)
        u33.Highlight.TeamCheck = p304
    end,
})
_Chams:AddToggle('friendcheckfriendcheckfriendcheck', {
    Text = 'Highlight friendcheck',
    Default = false,
    Tooltip = 'makes a highlight friendcheck to players yes',
    Callback = function(p305)
        u33.Highlight.FriendCheck = p305
    end,
})
_Chams:AddToggle('fsajifanf', {
    Text = 'Highlight skin esp',
    Default = false,
    Tooltip = 'makes a highlight skintone to players yes',
    Callback = function(p306)
        u33.Highlight.SkinTone = p306
    end,
})
_Chams:AddSlider('FillTransparency', {
    Text = 'Fill Transparency',
    Default = 1,
    Min = 0,
    Max = 1,
    Rounding = 0,
    Compact = false,
    Callback = function(p307)
        u33.Highlight.FillTransparency = p307
    end,
})
_Chams:AddLabel('Fill Color'):AddColorPicker('FillColor', {
    Default = Color3.new(255, 255, 255),
    Title = 'Fill color',
    Transparency = 0,
    Callback = function(p308)
        u33.Highlight.FillColor = p308
    end,
})
_Chams:AddSlider('OutlineTransparency', {
    Text = 'Outline Transparency',
    Default = 1,
    Min = 0,
    Max = 1,
    Rounding = 0,
    Compact = false,
    Callback = function(p309)
        u33.Highlight.OutlineTransparency = p309
    end,
})
_Chams:AddLabel('Outline Color'):AddColorPicker('OutlineColor', {
    Default = Color3.new(255, 255, 255),
    Title = 'Outline color',
    Transparency = 0,
    Callback = function(p310)
        u33.Highlight.OutlineColor = p310
    end,
})

local u311 = nil

tick()

function cb(p312, p313)
    local _Part = Instance.new('Part', workspace)

    _Part.Anchored = true
    _Part.CanCollide = false
    _Part.Material = Enum.Material.ForceField
    _Part.Color = u33.Bullet.Color
    _Part.Size = Vector3.new(0.1, 0.1, (p312 - p313).magnitude)
    _Part.CFrame = CFrame.new(p312, p313) * CFrame.new(0, 0, -_Part.Size.Z / 2)

    return _Part
end

_Chams:AddToggle('BulletTracer', {
    Text = 'Bullet Tracer',
    Default = false,
    Tooltip = 'makes a tracer yep',
    Callback = function(p315)
        u33.Bullet.Enabled = p315

        if p315 then
            local v316, v317, v318 = pairs(game.Players.LocalPlayer.Backpack:GetChildren())

            while true do
                local v319

                v318, v319 = v316(v317, v318)

                if v318 == nil then
                    break
                end
                if v319:IsA('Tool') then
                    v319.Activated:Connect(function()
                        local v320 = cb(game.Players.LocalPlayer.Character.Head.CFrame.p, game.Players.LocalPlayer:GetMouse().Hit.p)

                        for v321 = 1, 60 * u33.Bullet.Last do
                            wait()

                            v320.Transparency = v321 / (60 * u33.Bullet.Last)
                        end

                        wait(u33.Bullet.Last)
                        v320:Destroy()
                    end)
                end
            end

            u311 = game.Players.LocalPlayer.Backpack.ChildAdded:Connect(function(p322)
                if p322:IsA('Tool') then
                    p322.Activated:Connect(function()
                        if u33.Bullet.Enabled then
                            local v323 = cb(game.Players.LocalPlayer.Character.Head.CFrame.p, game.Players.LocalPlayer:GetMouse().Hit.p)

                            for v324 = 1, 60 * u33.Bullet.Last do
                                wait()

                                v323.Transparency = v324 / (60 * u33.Bullet.Last)
                            end

                            wait(u33.Bullet.Last)
                            v323:Destroy()
                        end
                    end)
                end
            end)
        elseif u311 ~= nil then
            u311:Disconnect()
        end
    end,
})
_Chams:AddSlider('BulletTransparency', {
    Text = 'Bullet Transparency',
    Default = 5,
    Min = 0,
    Max = 10,
    Rounding = 0,
    Compact = false,
    Callback = function(p325)
        u33.Bullet.Transparency = p325 / 10
    end,
})
_Chams:AddSlider('BulletLast', {
    Text = 'Bullet Lasts',
    Default = 3,
    Min = 0,
    Max = 10,
    Rounding = 0,
    Compact = false,
    Callback = function(p326)
        u33.Bullet.Last = p326
    end,
})
_Chams:AddLabel('Bullet Color'):AddColorPicker('Bullet Color', {
    Default = Color3.new(255, 255, 255),
    Title = 'Tracer color',
    Transparency = 0,
    Callback = function(p327)
        u33.Bullet.Color = p327
    end,
})

local u328 = 16
local u329 = 9
local u330 = nil

_World:AddToggle('ScreenRes', {
    Text = 'Screen aspect ratio',
    Default = false,
    Tooltip = 'aspectRatio',
    Callback = function(p331)
        getgenv().screes = p331

        if getgenv().screes then
            local _RunService2 = game:GetService('RunService')
            local _Camera3 = game.Workspace.Camera

            u330 = _RunService2.RenderStepped:Connect(function()
                local v334 = u328 / u329 / 3
                local v335 = CFrame.new(0, 0, 0, 1, 0, 0, 0, v334, 0, 0, 0, 1)

                _Camera3.CFrame = _Camera3.CFrame * v335
            end)
        elseif u330 ~= nil then
            u330:Disconnect()
        end
    end,
})
_World:AddSlider('Ratio X', {
    Text = 'Ratio X',
    Default = 16,
    Min = 0,
    Max = 30,
    Rounding = 0,
    Compact = false,
    Callback = function(p336)
        u328 = p336
    end,
})
_World:AddSlider('Ratio Y', {
    Text = 'Ratio Y',
    Default = 9,
    Min = 1,
    Max = 30,
    Rounding = 0,
    Compact = false,
    Callback = function(p337)
        u329 = p337
    end,
})
_World:AddButton({
    Text = 'FullBright',
    Func = function()
        _Lighting.Brightness = 2
        _Lighting.ClockTime = 14
        _Lighting.FogEnd = 100000
        _Lighting.GlobalShadows = false
        _Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
    end,
    DoubleClick = false,
    Tooltip = 'Makes the world brighter than ur future',
})
_World:AddLabel('World Color'):AddColorPicker('WorldColorPicker', {
    Default = Color3.new(1, 1, 1),
    Title = 'World Color',
    Transparency = 0,
    Callback = function(p338)
        _Lighting.OutdoorAmbient = p338
        _Lighting.Ambient = p338
    end,
})

local u339 = 90

_World:AddSlider('FOVValues', {
    Text = 'Field Of View Value',
    Default = 90,
    Min = 1,
    Max = 120,
    Rounding = 1,
    Compact = false,
    Callback = function(p340)
        u339 = p340
    end,
})

local u341 = nil

_World:AddToggle('FoVOov', {
    Text = 'Field Of View',
    Default = false,
    Tooltip = 'change ur fov and tryhard haha!',
    Callback = function(p342)
        if p342 then
            u341 = game:GetService('RunService').RenderStepped:Connect(function()
                game.Workspace.Camera.FieldOfView = u339
            end)
        else
            u341:Disconnect()

            game.Workspace.Camera.FieldOfView = 70
        end
    end,
})
warn('Loaded ui libraries, menu 7 / 10')

local v343 = u113

u113.SetWatermarkVisibility(v343, true)

local u344 = tick()
local u345 = 0
local u346 = 60
local u347 = game:GetService('RunService').RenderStepped:Connect(function()
    u345 = u345 + 1

    if tick() - u344 >= 1 then
        u346 = u345
        u344 = tick()
        u345 = 0
    end

    u113:SetWatermark(('Vortex.lol | ' .. getgenv().ver .. ' | ' .. u27(u10) .. ' | %s fps'):format(math.floor(u346), 'Remaining time: ' .. u27(u10)))
end)

u113.KeybindFrame.Visible = true

local v348 = u113

u113.OnUnload(v348, function()
    u347:Disconnect()
    print('Unloaded!')

    u113.Unloaded = true
end)

local _Menu = v119['UI Settings']:AddLeftGroupbox('Menu')

_Menu:AddButton('Unload', function()
    u113:Unload()
end)
_Menu:AddLabel('Menu bind'):AddKeyPicker('MenuKeybind', {
    Default = 'End',
    NoUI = true,
    Text = 'Menu keybind',
})

u113.ToggleKeybind = Options.MenuKeybind

v114:SetLibrary(u113)
v115:SetLibrary(u113)
v115:IgnoreThemeSettings()
v115:SetIgnoreIndexes({
    'MenuKeybind',
})
v114:SetFolder('Vortex')
v115:SetFolder('Vortex/save')
v115:BuildConfigSection(v119['UI Settings'])
v114:ApplyToTab(v119['UI Settings'])
v115:LoadAutoloadConfig()
warn('Loaded configuration system, theme manager 8 / 10')

local function u352(p350)
    local _, v351 = _CurrentCamera:WorldToViewportPoint(p350.Position)

    return v351
end

function WorldToScreenPosition(p353)
    local v354, v355 = _CurrentCamera:WorldToViewportPoint(p353)

    if v355 then
        return Vector2.new(math.floor(v354.X + 0.5), math.floor(v354.Y + 0.5))
    else
        return nil
    end
end
function autojump()
    local _Character = _LocalPlayer.Character

    if _Character then
        _Character = _LocalPlayer.Character:FindFirstChildOfClass('Humanoid')
    end
    if _Character and _Character:GetState() ~= Enum.HumanoidStateType.Freefall then
        _Character:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end
function idkuseless(p357)
    local v358 = p357:lower()

    if v358 == 'mouse' then
        return Vector2.new(u110.X, u110.Y + 58)
    end
    if v358 == 'top' then
        return Vector2.new(_CurrentCamera.ViewportSize.X / 2, 0)
    end
    if v358 == 'bottom' then
        local _ = Vector2.new
        local _ = _CurrentCamera.ViewportSize.X / 2
        local _ = _CurrentCamera.ViewportSize.Y
    end
end

getgenv().offset = {0, 51.8}
getgenv().offsettype = '-'
getgenv().univcolor = Color3.new(1, 1, 1)

local u359 = {}
local u360 = {}
local u361 = {}
local u362 = {}

function rageLine(p363)
    local _Line = Drawing.new('Line')

    _Line.Visible = true
    _Line.From = idkuseless('mouse')
    _Line.To = p363
    _Line.Color = u33.Line.Color
    _Line.Thickness = u33.Line.Thickness
    _Line.Transparency = u33.Line.Transparency
    _Line.Visible = true

    table.insert(u361, _Line)

    return _Line
end
function drawLine(p365)
    local _Line2 = Drawing.new('Line')

    _Line2.Visible = u33.Line.Visible
    _Line2.From = idkuseless('mouse')
    _Line2.To = p365
    _Line2.Color = u33.Line.Color
    _Line2.Thickness = u33.Line.Thickness
    _Line2.Transparency = u33.Line.Transparency
    _Line2.Visible = true

    table.insert(u360, _Line2)

    return _Line2
end
function draw(...)
    local v367 = {...}
    local v368 = v367[1]:lower()

    if v368 == 'line' then
        local _Line3 = Drawing.new('Line')

        _Line3.Visible = u33.Line.Visible
        _Line3.From = idkuseless(u33.Line.From)
        _Line3.To = v367[2]
        _Line3.Color = u33.Line.Color
        _Line3.Thickness = u33.Line.Thickness
        _Line3.Transparency = u33.Line.Transparency
        _Line3.Visible = true

        table.insert(u359, _Line3)

        return _Line3
    end
    if v368 == 'box' then
        local _Square = Drawing.new('Square')

        _Square.Color = getgenv().univcolor
        _Square.Filled = u33.Box.Filled
        _Square.Thickness = u33.Box.Thickness
        _Square.Transparency = u33.Box.Transparency
        _Square.Position = v367[2]
        _Square.Size = v367[3]

        table.insert(u359, _Square)

        return _Square
    end
    if v368 == 'text' then
        local _Text = Drawing.new('Text')

        _Text.Position = v367[2]
        _Text.Size = u33.Text.Size
        _Text.Font = u33.Text.Font
        _Text.Center = u33.Text.Center
        _Text.Color = u33.Text.Color
        _Text.Transparency = u33.Text.Transparency
        _Text.Text = v367[3]

        table.insert(u359, _Text)

        return _Text
    end
    if v368 == 'highlight' then
        print(v367[4].Name)

        local _Highlight = Instance.new('Highlight')

        _Highlight.Adornee = v367[4]
        _Highlight.Name = v367[4].Name
        _Highlight.Parent = game.CoreGui
        _Highlight.FillColor = u33.Highlight.FillColor
        _Highlight.Enabled = true
        _Highlight.FillTransparency = u33.Highlight.FillTransparency
        _Highlight.OutlineColor = u33.Highlight.OutlineColor
        _Highlight.OutlineTransparency = u33.Highlight.OutlineTransparency

        table.insert(u362, _Highlight)

        return _Highlight
    end
end

game:GetService('RunService').RenderStepped:Connect(function()
    if u33.Highlight.Enabled then
        local v373, v374, v375 = pairs(game.Players:GetPlayers())

        while true do
            local v376

            v375, v376 = v373(v374, v375)

            if v375 == nil then
                break
            end
            if v376 ~= game.Players.LocalPlayer and v376.Character then
                if game.CoreGui:FindFirstChild(v376.Name) then
                    game.CoreGui:FindFirstChild(v376.Name).Adornee = v376.Character
                else
                    draw('Highlight', nil, nil, v376.Character)
                end
                if u33.Highlight.TeamCheck then
                    if v376.TeamColor ~= game.Players.LocalPlayer.TeamColor then
                        game.CoreGui:FindFirstChild(v376.Name).FillColor = Color3.fromRGB(255, 50, 0)
                    else
                        game.CoreGui:FindFirstChild(v376.Name).FillColor = Color3.fromRGB(0, 255, 0)
                    end
                elseif u33.Highlight.FriendCheck and game.Players.LocalPlayer:IsFriendsWith(v376.UserId) then
                    game.CoreGui:FindFirstChild(v376.Name).FillColor = Color3.fromRGB(0, 255, 0)
                elseif u33.Highlight.SkinTone and v376.Character:FindFirstChild('HumanoidRootPart') then
                    game.CoreGui:FindFirstChild(v376.Name).FillColor = v376.Character:FindFirstChild('HumanoidRootPart').BrickColor.Color
                else
                    game.CoreGui:FindFirstChild(v376.Name).FillColor = u33.Highlight.FillColor
                    game.CoreGui:FindFirstChild(v376.Name).FillTransparency = u33.Highlight.FillTransparency
                    game.CoreGui:FindFirstChild(v376.Name).OutlineColor = u33.Highlight.OutlineColor
                    game.CoreGui:FindFirstChild(v376.Name).OutlineTransparency = u33.Highlight.OutlineTransparency
                end
            end
        end
    elseif #u362 ~= 0 then
        local v377, v378, v379 = pairs(u362)

        while true do
            local v380

            v379, v380 = v377(v378, v379)

            if v379 == nil then
                break
            end

            v380:Remove()
        end

        u362 = {}
    end
end)
game:GetService('RunService').RenderStepped:Connect(function()
    pcall(function()
        local v381, v382, v383 = ipairs(u359)

        while true do
            local v384

            v383, v384 = v381(v382, v383)

            if v383 == nil then
                break
            end

            v384:Remove()
        end

        u359 = {}

        local v385, v386, v387 = pairs(game.Players:GetPlayers())

        while true do
            local v388

            v387, v388 = v385(v386, v387)

            if v387 == nil then
                break
            end
            if v388 ~= _LocalPlayer then
                local _Character2 = v388.Character
                local v390

                if _Character2 then
                    v390 = _Character2:FindFirstChild('Head')
                else
                    v390 = _Character2
                end
                if _Character2 then
                    _Character2:FindFirstChild('HumanoidRootPart')
                end
                if v390 and u352(v390) and (_CurrentCamera:WorldToViewportPoint(v390.Position) and _Character2) then
                    local v391 = _Character2:GetModelCFrame():PointToWorldSpace(_Character2:GetExtentsSize() * -0.5)
                    local v392 = _Character2:GetModelCFrame():PointToWorldSpace(_Character2:GetExtentsSize() * 0.5)
                    local v393, _ = _CurrentCamera:WorldToViewportPoint(v391)
                    local v394, _ = _CurrentCamera:WorldToViewportPoint(v392)
                    local v395 = _CurrentCamera:WorldToViewportPoint(v390.Position)
                    local v396 = v394.X - v393.X
                    local v397 = v394.Y - v393.Y

                    if u33.Line.Enabled then
                        draw('line', Vector2.new(v395.X, v395.Y))
                    else
                        u55 = u55 + 1
                    end
                    if u33.Box.Enabled then
                        if u33.Box.TeamCheck then
                            if v388.TeamColor ~= game.Players.LocalPlayer.TeamColor then
                                u33.Box.Color = Color3.new(255, 0, 0)

                                draw('box', Vector2.new(v393.X, v393.Y), Vector2.new(v396, v397))
                            else
                                u33.Box.Color = Color3.new(255, 255, 255)

                                draw('box', Vector2.new(v393.X, v393.Y), Vector2.new(v396, v397))
                            end
                        else
                            draw('box', Vector2.new(v393.X, v393.Y), Vector2.new(v396, v397))
                        end
                    else
                        u55 = u55 + 1
                    end
                    if u33.Text.Enabled then
                        draw('text', Vector2.new(v393.X + v396 / 2, v393.Y - u33.Text.Size), v388.Name)
                    else
                        u55 = u55 + 1
                    end
                end
            end
        end
    end)
end)
game:service('UserInputService')
game:service('Players')

local _RunService3 = game:service('RunService')
local _LocalPlayer3 = game:service('Players').LocalPlayer
local v400 = _LocalPlayer3
local u401 = _LocalPlayer3.GetMouse(v400)
local _Circle = Drawing.new('Circle')

_Circle.Filled = false
_Circle.Thickness = 1
_Circle.Color = u34.FOVCircleColor

local _Circle2 = Drawing.new('Circle')

_Circle2.Filled = false
_Circle2.Thickness = 1
_Circle2.Color = u35.FOVColor
u35.WallCheck = false

local function u408(p404)
    local _Character3 = p404.Character
    local _Character4 = game.Players.LocalPlayer.Character

    if _Character3 and _Character4 then
        local v407 = _Character3:FindFirstChild(u34.PlayerPart) or _Character3:FindFirstChild('HumanoidRootPart')

        if v407 then
            return #_CurrentCamera:GetPartsObscuringTarget({
                v407.Position,
            }, {_Character4, _Character3, _CurrentCamera}) == 0
        end
    end
end
local function u424()
    local _LocalPlayer4 = game.Players.LocalPlayer
    local _ = workspace.CurrentCamera

    game.Players.LocalPlayer:GetMouse()

    local v410, v411, v412 = pairs(game.Players:GetPlayers())
    local v413 = {}
    local v414 = nil
    local v415 = nil

    while true do
        local v416

        v412, v416 = v410(v411, v412)

        if v412 == nil then
            break
        end
        if v416 ~= _LocalPlayer4 and v416.Character and (v416.Character:FindFirstChildWhichIsA('Humanoid') and (v416.Character.Humanoid.Health > 0 and u36.MaxDistance) and (v416.Character:FindFirstChild('HumanoidRootPart') and (_LocalPlayer4.Character.HumanoidRootPart.Position - v416.Character.HumanoidRootPart.Position).Magnitude <= u36.MaxDistance and (not v416.Character:FindFirstChild('ForceField') and v416.Character:FindFirstChild(u34.PlayerPart)))) then
            local v417 = v416.Character[u34.PlayerPart]

            table.insert(v413, v417)
        end
    end

    local _huge = math.huge
    local v419, v420, v421 = pairs(v413)

    while true do
        local v422

        v421, v422 = v419(v420, v421)

        if v421 == nil then
            break
        end
        if v422.Parent and not v422.Parent:FindFirstChild('ForceField') then
            local _Magnitude = (_LocalPlayer4.Character.HumanoidRootPart.Position - v422.Position).Magnitude

            if _Magnitude < _huge then
                v414 = {
                    Part = v422,
                    Position = v422.Position,
                    Distance = _Magnitude,
                }
                v415 = v422.Parent
                _huge = _Magnitude
            end
        end
    end

    return v414, v415
end
local function u442()
    local _LocalPlayer5 = game.Players.LocalPlayer
    local _CurrentCamera2 = workspace.CurrentCamera
    local v427 = game.Players.LocalPlayer:GetMouse()
    local v428, v429, v430 = pairs(game.Players:GetPlayers())
    local v431 = {}
    local v432 = 1
    local v433 = nil
    local v434 = nil

    while true do
        local v435

        v430, v435 = v428(v429, v430)

        if v430 == nil then
            local v436, v437, v438 = pairs(v431)

            while true do
                local v439

                v438, v439 = v436(v437, v438)

                if v438 == nil then
                    break
                end

                local v440 = _CurrentCamera2:WorldToScreenPoint(v439.Position)
                local _Magnitude2 = (Vector2.new(v440.X, v440.Y) - Vector2.new(v427.X, v427.Y)).Magnitude

                if _Magnitude2 <= u35.FOV and (v440.Z >= 0 and (not v433 or _Magnitude2 < v433.Distance)) then
                    v434 = v439.Parent
                    v433 = {
                        Part = v439,
                        Position = v440,
                        Distance = _Magnitude2,
                    }
                end
            end

            return v433, v434
        end
        if v435 ~= _LocalPlayer5 and (not v435.Character or (not v435.Character:FindFirstChildWhichIsA('Humanoid') or v435.Character.Humanoid.Health >= 1)) then
            if u35.AutoLockTC and v435.TeamColor == _LocalPlayer5.TeamColor then
                v432 = v432 + 1
            elseif not (u35.Ffs and v435.Character and v435.Character:FindFirstChild('ForceField')) then
                u55 = u55 + 1

                if not getarray(u57, v435.Name:lower()) then
                    u55 = u55 + 1

                    if not (u35.Friendly and game.Players.LocalPlayer:IsFriendsWith(v435.UserId)) then
                        u55 = u55 + 1

                        if u35.Distance and v435.Character and (v435.Character:FindFirstChild('HumanoidRootPart') and (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v435.Character.HumanoidRootPart.Position).Magnitude < u35.Distance) then
                            u55 = u55 + 1

                            if v435.Character and v435.Character:FindFirstChild(u34.PlayerPart) then
                                local _ = v435.Character[u34.PlayerPart]

                                if u35.WallCheck then
                                    if u408(v435) then
                                        v432 = v432 + 1
                                    end
                                else
                                    table.insert(v431, v435.Character[u34.PlayerPart])
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end

function getclosest()
    local v443, v444, v445 = pairs(game.Players:GetPlayers())
    local v446 = {}
    local v447 = 1
    local v448 = nil
    local v449 = nil

    while true do
        local v450

        v445, v450 = v443(v444, v445)

        if v445 == nil then
            local v451, v452, v453 = pairs(v446)

            while true do
                local v454

                v453, v454 = v451(v452, v453)

                if v453 == nil then
                    break
                end

                local v455 = workspace.CurrentCamera:WorldToScreenPoint(v454.CFrame.p)
                local _Magnitude3 = (Vector2.new(v455.X, v455.Y) - Vector2.new(u401.X, u401.Y)).Magnitude

                if _Magnitude3 <= u34.FOV and v455.Z >= 0 then
                    if v448 then
                        if _Magnitude3 < v448.Distance then
                            v449 = v454.Parent
                            v448 = {
                                Part = v454,
                                Position = v455,
                                Distance = _Magnitude3,
                            }
                        end
                    else
                        v449 = v454.Parent
                        v448 = {
                            Part = v454,
                            Position = v455,
                            Distance = _Magnitude3,
                        }
                    end
                end
            end

            return v448, v449
        end
        if v450 ~= game.Players.LocalPlayer then
            if u34.AliveCheck and v450.Character and v450.Character:FindFirstChildWhichIsA('Humanoid') then
                if v450.Character.Humanoid.Health >= 1 then
                end
            else
                u55 = u55 + 1

                if u34.TeamCheck and v450.TeamColor == _LocalPlayer3.TeamColor then
                    u55 = u55 + 1
                else
                    u55 = u55 + 1

                    if not (u34.Ffs and v450.Character and v450.Character:FindFirstChild('ForceField')) then
                        u55 = u55 + 1

                        if not getarray(u57, v450.Name:lower()) then
                            u55 = u55 + 1

                            if u34.Friendly then
                                if not game.Players.LocalPlayer:IsFriendsWith(v450.UserId) then
                                end
                            else
                                u55 = u55 + 1

                                if u34.Distance and v450.Character and (v450.Character:FindFirstChild('HumanoidRootPart') and (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v450.Character.HumanoidRootPart.Position).Magnitude < u34.Distance) then
                                    u55 = u55 + 1

                                    if v450.Character and v450.Character:FindFirstChild(u34.PlayerPart) then
                                        local _ = v450.Character[u34.PlayerPart]

                                        if u34.VisibilityCheck then
                                            if u408(v450) then
                                                v447 = v447 + 1
                                            end
                                        else
                                            table.insert(v446, v450.Character[u34.PlayerPart])
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end

_RunService3.RenderStepped:Connect(function()
    _Circle.Visible = u34.ShowFOV
    _Circle.Color = u34.FOVCircleColor
    _Circle.Radius = u34.FOV
    _Circle.Position = Vector2.new(u401.X, u401.Y + 35)
    _Circle2.Visible = u35.ShowFOV
    _Circle2.Color = u35.FOVColor
    _Circle2.Radius = u35.FOV
    _Circle2.Position = Vector2.new(u401.X, u401.Y + 35)
end)

getgenv().method = 'Camera'

local _Players = game:GetService('Players')
local _UserInputService4 = game:GetService('UserInputService')
local _RunService4 = game:GetService('RunService')
local _ = game:GetService('TweenService')
local _ = _Players.LocalPlayer
local _CurrentCamera3 = workspace.CurrentCamera
local _ = 4
local _ = Vector2.new(_CurrentCamera3.ViewportSize.X / 2, _CurrentCamera3.ViewportSize.Y / 2)
local _ = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0)

_RunService4.RenderStepped:Connect(function()
    local v461, v462, v463 = ipairs(u360)

    while true do
        local v464

        v463, v464 = v461(v462, v463)

        if v463 == nil then
            break
        end

        v464:Remove()
    end

    u360 = {}

    local v465, v466 = getclosest()

    if u34.Enabled and (v465 and (v466:IsA('Model') and v466:FindFirstChild(u34.PlayerPart))) then
        local v467, _ = _CurrentCamera3:WorldToViewportPoint(v466[u34.PlayerPart].Position)

        if u34.TargetLine then
            drawLine(Vector2.new(v467.X, v467.Y))
        end
        if Options.AimbotKBSa:GetState() then
            if getgenv().method ~= 'Camera' then
                if getgenv().method ~= 'Event' then
                    if getgenv().method == 'Silent' then
                        if getgenv().offsettype ~= '+' then
                            if getgenv().offsettype == '-' then
                                _UserInputService4.MouseBehavior = Enum.MouseBehavior.Default

                                mousemoveabs(v467.X - getgenv().offset[1], v467.Y - getgenv().offset[2])
                            end
                        else
                            _UserInputService4.MouseBehavior = Enum.MouseBehavior.Default

                            mousemoveabs(v467.X + getgenv().offset[1], v467.Y + getgenv().offset[2])
                        end
                    end
                elseif getgenv().offsettype ~= '+' then
                    if getgenv().offsettype == '-' then
                        v466[u34.PlayerPart].CFrame = CFrame.new(_CurrentCamera3.CFrame.Position + _CurrentCamera3.CFrame.LookVector * 10)
                    end
                else
                    v466[u34.PlayerPart].CFrame = CFrame.new(_CurrentCamera3.CFrame.Position + _CurrentCamera3.CFrame.LookVector * 10)
                end
            else
                _CurrentCamera3.CFrame = _CurrentCamera3.CFrame:Lerp(CFrame.new(_CurrentCamera3.CFrame.Position, v466[u34.PlayerPart].Position), u34.Smoothing / 10)
            end
        end
    end
end)
print('Initialized! Initializing loops')
_RunService4.RenderStepped:Connect(function()
    local v468, v469, v470 = ipairs(u361)

    while true do
        local v471

        v470, v471 = v468(v469, v470)

        if v470 == nil then
            break
        end

        v471:Remove()
    end

    u361 = {}

    game:GetService('VirtualUser')

    local u472, u473 = u442()
    local u474 = 1

    task.spawn(function()
        if u35.AutoClick and u78(u401.Target) then
            if u35.AutoClickTC and u97(u401.Target).TeamColor ~= game.Players.LocalPlayer.TeamColor then
                shoot()
            elseif not u35.AutoClickTC and u97(u401.Target) then
                shoot()
            end
        end
    end)
    task.spawn(function()
        if u35.TargetLine and u473 and u473:FindFirstChild(u34.PlayerPart) then
            local v475, _ = _CurrentCamera3:WorldToViewportPoint(u473[u34.PlayerPart].Position)

            rageLine(Vector2.new(v475.X, v475.Y))
        else
            u474 = u474 + 1
        end
    end)
    task.spawn(function()
        if u35.AutoLock and u472 and (u473:IsA('Model') and u473:FindFirstChild(u34.PlayerPart)) then
            if u35.AutoLockKB then
                if Options.AutoLockKB:GetState() then
                    _CurrentCamera3.CFrame = _CurrentCamera3.CFrame:Lerp(CFrame.new(_CurrentCamera3.CFrame.Position, u473[u34.PlayerPart].Position), 1.1111111111111112)
                end
            else
                _CurrentCamera3.CFrame = _CurrentCamera3.CFrame:Lerp(CFrame.new(_CurrentCamera3.CFrame.Position, u473[u34.PlayerPart].Position), 1.1111111111111112)
            end
        end
    end)
end)

getgenv().ai = u116.new(game.Players.LocalPlayer.Character)

game.Players.LocalPlayer.CharacterAdded:Connect(function(_)
    warn('ok added')

    g = true
end)
game:GetService('RunService').RenderStepped:Connect(function()
    pcall(function()
        local _, u476 = u424()

        if g and u476 then
            getgenv().ai = u116.new(game.Players.LocalPlayer.Character)

            getgenv().ai.Blocked:Connect(function()
                getgenv().ai:Run(u476)
            end)
            getgenv().ai.WaypointReached:Connect(function()
                getgenv().ai:Run(u476)
            end)
            getgenv().ai.Error:Connect(function(_)
                getgenv().ai:Run(u476)
            end)

            g = false
        end

        task.spawn(function()
            if u36.Enabled and u476 then
                if u36.SpeedHack then
                    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 50
                end
                if u36.Visualize then
                    if game.Players.LocalPlayer.Character then
                        _CurrentCamera3.CFrame = _CurrentCamera3.CFrame:Lerp(CFrame.new(_CurrentCamera3.CFrame.Position, u476[u34.PlayerPart].Position), 1.1111111111111112)
                        getgenv().ai.Visualize = true

                        getgenv().ai:Run(u476.HumanoidRootPart.Position)
                    end
                elseif game.Players.LocalPlayer.Character then
                    _CurrentCamera3.CFrame = _CurrentCamera3.CFrame:Lerp(CFrame.new(_CurrentCamera3.CFrame.Position, u476[u34.PlayerPart].Position), 1.1111111111111112)
                    getgenv().ai.Visualize = false

                    getgenv().ai:Run(u476.HumanoidRootPart.Position)
                end
            else
                getgenv().ai.Visualize = false
            end
        end)
    end)
end)

function r()
    local v477 = getgenv().hr + getgenv().tr

    if math.random(1, v477) > getgenv().hr then
        u34.PlayerPart = 'HumanoidRootPart'
    else
        u34.PlayerPart = 'Head'
    end
end

local _Folder2 = Instance.new('Folder')

_Folder2.Parent = game.CoreGui
_Folder2.Name = 'VortexFolder'

game:GetService('RunService').RenderStepped:Connect(function()
    if u32.Enabled then
        local v479, v480, v481 = pairs(game:GetService('Players'):GetPlayers())

        while true do
            local v482

            v481, v482 = v479(v480, v481)

            if v481 == nil then
                break
            end

            local _Character5 = v482.Character

            if _Character5 and (v482 ~= game.Players.LocalPlayer and (not u32.TeamCheck or v482.TeamColor ~= game.Players.LocalPlayer.TeamColor)) then
                local v484 = tick()

                if u352(_Character5.HumanoidRootPart) then
                    local _delay = u32.delay
                    local v486

                    if u32.Legacy then
                        v486 = _delay / 100
                    else
                        v486 = _delay / 10
                    end
                    if not u31[v482] or v486 <= v484 - u31[v482] then
                        u31[v482] = v484

                        local _RigType = _Character5.Humanoid.RigType

                        if _RigType ~= Enum.HumanoidRigType.R15 then
                            if _RigType == Enum.HumanoidRigType.R6 then
                                local v488 = {
                                    _Character5.Head,
                                    _Character5['Left Leg'],
                                    _Character5['Right Leg'],
                                    _Character5['Left Arm'],
                                    _Character5['Right Arm'],
                                    _Character5.Torso,
                                    _Character5.HumanoidRootPart,
                                }
                                local v489, v490, v491 = ipairs(v488)

                                while true do
                                    local v492

                                    v491, v492 = v489(v490, v491)

                                    if v491 == nil then
                                        break
                                    end

                                    backtrack(v482, v492)
                                end
                            end
                        else
                            local v493 = {
                                _Character5.Head,
                                _Character5.LeftLowerLeg,
                                _Character5.RightLowerLeg,
                                _Character5.LeftLowerArm,
                                _Character5.RightLowerArm,
                                _Character5.LeftUpperLeg,
                                _Character5.RightUpperLeg,
                                _Character5.LeftUpperArm,
                                _Character5.RightUpperArm,
                                _Character5.UpperTorso,
                                _Character5.LowerTorso,
                                _Character5.LeftHand,
                                _Character5.RightHand,
                                _Character5.LeftFoot,
                                _Character5.RightFoot,
                                _Character5.HumanoidRootPart,
                            }
                            local v494, v495, v496 = ipairs(v493)

                            while true do
                                local v497

                                v496, v497 = v494(v495, v496)

                                if v496 == nil then
                                    break
                                end

                                backtrack(v482, v497)
                            end
                        end
                    end
                end
            end
        end
    else
        local v498 = _Folder
        local v499, v500, v501 = pairs(v498:GetChildren())

        while true do
            local v502

            v501, v502 = v499(v500, v501)

            if v501 == nil then
                break
            end

            v502:Destroy()
        end
    end
end)

local u503 = {}

function backtrack(p504, p505)
    if u32.Legacy and (u503[p504] and u503[p504][p505]) then
        u503[p504][p505].CFrame = p505.CFrame
    else
        local _Folder3 = Instance.new('Folder')

        _Folder3.Name = p504.Name

        local _Part2 = Instance.new('Part')

        _Folder3.Parent = _Part2
        _Part2.Name = p504.Name .. p505.Name
        _Part2.Anchored = true
        _Part2.CanCollide = false
        _Part2.Transparency = 1
        _Part2.Color = u32.color
        _Part2.Size = p505.Size
        _Part2.CFrame = p505.CFrame
        _Part2.Parent = _Folder

        local _BoxHandleAdornment = Instance.new('BoxHandleAdornment')

        _BoxHandleAdornment.AlwaysOnTop = true
        _BoxHandleAdornment.ZIndex = 10
        _BoxHandleAdornment.Adornee = _Part2
        _BoxHandleAdornment.Parent = _Part2
        _BoxHandleAdornment.Size = _Part2.Size
        _BoxHandleAdornment.Transparency = u32.transparency
        _BoxHandleAdornment.Color = _Part2.BrickColor

        local _ObjectValue = Instance.new('ObjectValue')

        _ObjectValue.Parent = _Part2
        _ObjectValue.Name = 'PlayerName'
        _ObjectValue.Value = p504

        if u32.Legacy then
            if not u503[p504] then
                u503[p504] = {}
            end

            u503[p504][p505] = _Part2
        else
            spawn(function()
                if not u32.Legacy then
                    wait(u32.destroyFix)
                    _Part2:Destroy()
                end
            end)
        end
    end
end

local u510 = nil

task.spawn(function()
    while true do
        wait()
        pcall(function()
            local _Target = u401.Target

            if _Target and (_Target.Parent and _Target.Parent.Name == 'VortexFolder') then
                local _Name = _Target:FindFirstChildOfClass('Folder').Name

                u510 = game.Players[_Name].Character.HumanoidRootPart.CFrame
                game.Players[_Name].Character.HumanoidRootPart.CFrame = CFrame.new(_Target.Position)
            end
        end)
    end
end)

local _LocalPlayer6 = game:GetService('Players').LocalPlayer
local u514 = _LocalPlayer6.Character or _LocalPlayer6.CharacterAdded:Wait()

u514.Archivable = true

local u515 = u514:Clone()

u515.Parent = workspace
u515.HumanoidRootPart.CFrame = CFrame.new(1, 9000000000, 1)

local v516, v517, v518 = pairs(u514:GetChildren())
local u519 = _Lighting
local u520 = u204
local u521 = false

while true do
    local v522, v523 = v516(v517, v518)

    if v522 == nil then
        break
    end

    v518 = v522

    if v523:IsA('LocalScript') then
        local v524 = v523:Clone()

        v524.Disabled = true
        v524.Parent = u515
    end
end

local u525 = true

function RealCharacterDied()
    wait()

    u525 = false
    u514 = _LocalPlayer6.Character
    u525 = true
    isinvisible = false

    u515:Destroy()

    local v526 = u514

    workspace.CurrentCamera.CameraSubject = v526:WaitForChild('Humanoid')
    u514.Archivable = true
    u515 = u514:Clone()
    u515.Name = 'NonHumanoid'
    u515.Parent = workspace
    u515.HumanoidRootPart.CFrame = CFrame.new(1, 9000000000, 1)

    local v527 = u514
    local v528, v529, v530 = pairs(v527:GetChildren())

    while true do
        local v531

        v530, v531 = v528(v529, v530)

        if v530 == nil then
            break
        end
        if v531:IsA('LocalScript') then
            local v532 = v531:Clone()

            v532.Disabled = true
            v532.Parent = u515
        end
    end
end

u514.Humanoid.Died:Connect(function()
    u514:Destroy()
    u515:Destroy()
end)
game.Workspace.DescendantAdded:Connect(function(p533)
    if p533.Name == game.Players.LocalPlayer.Name then
        task.spawn(function()
            game.Players.LocalPlayer.Character.Humanoid.Died:Connect(function()
                u514:Destroy()
                u515:Destroy()
            end)
        end)
        print('added ok')
        RealCharacterDied()
    end
end)

local u534 = nil

_Root:AddButton({
    Text = 'Restart character',
    Func = function()
        RealCharacterDied()
    end,
    DoubleClick = false,
    Tooltip = 'This is the main button',
})

local u535 = nil

Options.Lagswitch:OnClick(function()
    local v536 = Options.Lagswitch:GetState()

    if u520 ~= 'HRP' then
        if u520 == 'Network' then
            if v536 then
                settings():GetService('NetworkSettings').IncomingReplicationLag = 9000000000
            else
                settings():GetService('NetworkSettings').IncomingReplicationLag = 0
            end
        end
    elseif v536 == true then
        u535 = u519.OutdoorAmbient or u519.Ambient
        u519.Ambient = Color3.fromRGB(123, 128, 180)
        u519.OutdoorAmbient = Color3.fromRGB(123, 128, 180)

        local _CFrame3 = u514.HumanoidRootPart.CFrame

        u515.HumanoidRootPart.CFrame = _CFrame3

        u514.Humanoid:UnequipTools()

        u514.HumanoidRootPart.Anchored = true
        _LocalPlayer6.Character = u515
        workspace.CurrentCamera.CameraSubject = u515.Humanoid
        u534 = u514.HumanoidRootPart

        local v538 = u515
        local v539, v540, v541 = pairs(v538:GetChildren())

        while true do
            local v542

            v541, v542 = v539(v540, v541)

            if v541 == nil then
                break
            end
            if v542:IsA('LocalScript') then
                v542.Disabled = false
            end
        end

        u521 = true
    else
        u519.Ambient = u535
        u519.OutdoorAmbient = u535

        local _CFrame4 = u515.HumanoidRootPart.CFrame

        u514.HumanoidRootPart.CFrame = _CFrame4

        u515.Humanoid:UnequipTools()

        _LocalPlayer6.Character = u514
        u514.HumanoidRootPart.Anchored = false
        workspace.CurrentCamera.CameraSubject = u514.Humanoid

        local v544 = u515
        local v545, v546, v547 = pairs(v544:GetChildren())

        while true do
            local v548

            v547, v548 = v545(v546, v547)

            if v547 == nil then
                break
            end
            if v548:IsA('LocalScript') then
                v548.Disabled = true
            end
        end

        u515.HumanoidRootPart.CFrame = CFrame.new(1, 9000000000, 1)
        u521 = false
    end
end)
warn('Loaded important utilities and functions, loops 10 / 10')

while true do
    repeat
        wait()
    until (Options.AimbotKBSa:GetState() or Options.AutoLockKB:GetState()) and getgenv().drugsFR

    r()
end
