
local u10 = {
    Colors = {
        Green = '0,255,0',
        Cyan = '33, 161, 163',
        Purple = '128,0,128',
    },
    ChangeColor = function()
        game:GetService('RunService').Heartbeat:Connect(function()
            if game:GetService('CoreGui'):FindFirstChild('DevConsoleMaster') then
                local v1, v2, v3 = pairs(game:GetService('CoreGui'):FindFirstChild('DevConsoleMaster'):GetDescendants())

                while true do
                    local v4

                    v3, v4 = v1(v2, v3)

                    if v3 == nil then
                        break
                    end
                    if v4:IsA('TextLabel') then
                        v4.RichText = true
                    end
                end
            end
        end)
    end,
    print = function(p5, p6, p7)
        if u10.Colors[p5] then
            local v8 = '<font color="rgb(' .. u10.Colors[p5] .. ')"'

            if p7 then
                v8 = v8 .. ' size="' .. tostring(p7) .. '"'
            end

            local v9 = v8 .. '>' .. tostring(p6) .. '</font>'

            print(v9)
        else
            warn('Color was not found!')
        end
    end,
}

u10.ChangeColor()

local v11 = '------------------------------------------'

u10.print('Purple', v11)
u10.print('Purple', '\r\n\r\n\u{2588}\u{2588}\u{2588}\u{2557}\u{2591}\u{2591}\u{2591}\u{2588}\u{2588}\u{2588}\u{2557}\u{2591}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2557}\u{2591}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2557}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{2588}\u{2588}\u{2557}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2557}\u{2591}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2557}\u{2591}\u{2591}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2557}\u{2003}\u{2003}\u{2588}\u{2588}\u{2557}\u{2591}\u{2591}\u{2591}\u{2588}\u{2588}\u{2557}\u{2591}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2557}\u{2591}\r\n\u{2588}\u{2588}\u{2588}\u{2588}\u{2557}\u{2591}\u{2588}\u{2588}\u{2588}\u{2588}\u{2551}\u{2588}\u{2588}\u{2554}\u{2550}\u{2550}\u{2588}\u{2588}\u{2557}\u{2588}\u{2588}\u{2554}\u{2550}\u{2550}\u{2588}\u{2588}\u{2557}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{2588}\u{2588}\u{2551}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{2588}\u{2588}\u{2554}\u{2550}\u{2550}\u{2588}\u{2588}\u{2557}\u{2588}\u{2588}\u{2554}\u{2550}\u{2550}\u{2588}\u{2588}\u{2557}\u{2588}\u{2588}\u{2554}\u{2550}\u{2550}\u{2550}\u{2550}\u{255d}\u{2003}\u{2003}\u{2588}\u{2588}\u{2551}\u{2591}\u{2591}\u{2591}\u{2588}\u{2588}\u{2551}\u{2588}\u{2588}\u{2554}\u{2550}\u{2550}\u{2550}\u{255d}\u{2591}\r\n\u{2588}\u{2588}\u{2554}\u{2588}\u{2588}\u{2588}\u{2588}\u{2554}\u{2588}\u{2588}\u{2551}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2551}\u{2588}\u{2588}\u{2551}\u{2591}\u{2591}\u{2588}\u{2588}\u{2551}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2557}\u{2588}\u{2588}\u{2551}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2551}\u{2588}\u{2588}\u{2551}\u{2591}\u{2591}\u{2588}\u{2588}\u{2551}\u{255a}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2557}\u{2591}\u{2003}\u{2003}\u{255a}\u{2588}\u{2588}\u{2557}\u{2591}\u{2588}\u{2588}\u{2554}\u{255d}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2557}\u{2591}\r\n\u{2588}\u{2588}\u{2551}\u{255a}\u{2588}\u{2588}\u{2554}\u{255d}\u{2588}\u{2588}\u{2551}\u{2588}\u{2588}\u{2554}\u{2550}\u{2550}\u{2588}\u{2588}\u{2551}\u{2588}\u{2588}\u{2551}\u{2591}\u{2591}\u{2588}\u{2588}\u{2551}\u{255a}\u{2550}\u{2550}\u{2550}\u{2550}\u{255d}\u{2588}\u{2588}\u{2551}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{2588}\u{2588}\u{2554}\u{2550}\u{2550}\u{2588}\u{2588}\u{2551}\u{2588}\u{2588}\u{2551}\u{2591}\u{2591}\u{2588}\u{2588}\u{2551}\u{2591}\u{255a}\u{2550}\u{2550}\u{2550}\u{2588}\u{2588}\u{2557}\u{2003}\u{2003}\u{2591}\u{255a}\u{2588}\u{2588}\u{2588}\u{2588}\u{2554}\u{255d}\u{2591}\u{2588}\u{2588}\u{2554}\u{2550}\u{2550}\u{2588}\u{2588}\u{2557}\r\n\u{2588}\u{2588}\u{2551}\u{2591}\u{255a}\u{2550}\u{255d}\u{2591}\u{2588}\u{2588}\u{2551}\u{2588}\u{2588}\u{2551}\u{2591}\u{2591}\u{2588}\u{2588}\u{2551}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2554}\u{255d}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2557}\u{2588}\u{2588}\u{2551}\u{2591}\u{2591}\u{2588}\u{2588}\u{2551}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2554}\u{255d}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2554}\u{255d}\u{2003}\u{2003}\u{2591}\u{2591}\u{255a}\u{2588}\u{2588}\u{2554}\u{255d}\u{2591}\u{2591}\u{255a}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2554}\u{255d}\r\n\u{255a}\u{2550}\u{255d}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{255a}\u{2550}\u{255d}\u{255a}\u{2550}\u{255d}\u{2591}\u{2591}\u{255a}\u{2550}\u{255d}\u{255a}\u{2550}\u{2550}\u{2550}\u{2550}\u{2550}\u{255d}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{2591}\u{255a}\u{2550}\u{2550}\u{2550}\u{2550}\u{2550}\u{2550}\u{255d}\u{255a}\u{2550}\u{255d}\u{2591}\u{2591}\u{255a}\u{2550}\u{255d}\u{255a}\u{2550}\u{2550}\u{2550}\u{2550}\u{2550}\u{255d}\u{2591}\u{255a}\u{2550}\u{2550}\u{2550}\u{2550}\u{2550}\u{255d}\u{2591}\u{2003}\u{2003}\u{2591}\u{2591}\u{2591}\u{255a}\u{2550}\u{255d}\u{2591}\u{2591}\u{2591}\u{2591}\u{255a}\u{2550}\u{2550}\u{2550}\u{2550}\u{255d}\u{2591} \r\n')
u10.print('Purple', v11)

local v12 = 'Dialogue'

game:GetService('ReplicatedStorage').Event:FireServer(v12, {
    {
        Delay = 4,
        Text = '<Color=Yellow>Loaded<Color=/>\n\n<Color=White>Mad-Lads v6 revamp created by <Color=Red>Evildragon<Color=White> and <Color=Blue>Wicky<Color=/>.\n\n<Color=White>Thanks for using it (Mad-Lads v6 revamp > ALL)<Color=/>',
    },
})
task.wait(3)
game:GetService('ReplicatedStorage').Event:FireServer(v12, {
    {
        Delay = 2,
        Text = '<Color=Yellow>Information<Color=/>\n\n<Color=White>You can close/open the GUI by pressing Right Shift.<Color=/>',
    },
})
wait()

local u13 = loadstring(game:HttpGet('https://raw.githubusercontent.com/bloodball/-back-ups-for-libs/main/wally2', true))()

loadstring(game:HttpGet('https://raw.githubusercontent.com/BocusLuke/UI/main/STX/Module.Lua'))()

local u14 = loadstring(game:HttpGet('https://raw.githubusercontent.com/BocusLuke/UI/main/STX/Client.Lua'))()
local _Functions = u13:CreateWindow('Functions\u{2699}\u{fe0f}')
local v16 = _Functions

_Functions.Section(v16, '---Player Scripts---')

local u17 = 24
local u18 = false
local v19 = _Functions

_Functions.Slider(v19, 'WalkSpeed', {
    flag = 'walkspeed',
    min = 16,
    max = 500,
    default = 16,
}, function(p20)
    local _LocalPlayer = game.Players.LocalPlayer
    local _Character = _LocalPlayer.Character

    if _Character then
        _Character = _LocalPlayer.Character:FindFirstChild('Humanoid')
    end
    if _Character and not u18 then
        _Character.WalkSpeed = p20
    end

    _LocalPlayer.CharacterAdded:Connect(function(p23)
        local _Humanoid = p23:WaitForChild('Humanoid')
        local v25 = _Humanoid

        _Humanoid.GetPropertyChangedSignal(v25, 'WalkSpeed'):Connect(function()
            if not u18 and _Humanoid.WalkSpeed ~= _Functions.flags.walkspeed then
                _Humanoid.WalkSpeed = _Functions.flags.walkspeed
            end
        end)

        if not u18 then
            _Humanoid.WalkSpeed = _Functions.flags.walkspeed
        end
    end)
end)
game:GetService('UserInputService').InputBegan:Connect(function(p26)
    if p26.KeyCode == Enum.KeyCode.LeftShift then
        u18 = true

        local _LocalPlayer2 = game.Players.LocalPlayer
        local _Character2 = _LocalPlayer2.Character

        if _Character2 then
            _Character2 = _LocalPlayer2.Character:FindFirstChild('Humanoid')
        end
        if _Character2 then
            _Character2.WalkSpeed = u17
        end
    end
end)
game:GetService('UserInputService').InputEnded:Connect(function(p29)
    if p29.KeyCode == Enum.KeyCode.LeftShift then
        u18 = false

        local _LocalPlayer3 = game.Players.LocalPlayer
        local _Character3 = _LocalPlayer3.Character

        if _Character3 then
            _Character3 = _LocalPlayer3.Character:FindFirstChild('Humanoid')
        end
        if _Character3 then
            _Character3.WalkSpeed = _Functions.flags.walkspeed
        end
    end
end)
game:GetService('RunService').RenderStepped:Connect(function()
    local _LocalPlayer4 = game.Players.LocalPlayer
    local _Character4 = _LocalPlayer4.Character

    if _Character4 then
        _Character4 = _LocalPlayer4.Character:FindFirstChild('Humanoid')
    end
    if _Character4 and (not u18 and _Character4.WalkSpeed ~= _Functions.flags.walkspeed) then
        _Character4.WalkSpeed = _Functions.flags.walkspeed
    end
end)

local _UserInputService = game:GetService('UserInputService')
local _RunService = game:GetService('RunService')
local _LocalPlayer5 = game.Players.LocalPlayer
local u37 = _LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:Wait()
local u38 = false
local u39 = false
local u40 = nil
local u41 = 50
local u42 = {
    f = 0,
    b = 0,
    l = 0,
    r = 0,
}
local v43 = _Functions

_Functions.Toggle(v43, 'Fly [F]', {
    flag = 'fly',
}, function(p44)
    u39 = p44

    disableFly()
end)
_UserInputService.InputBegan:Connect(function(p45)
    if p45.KeyCode ~= Enum.KeyCode.F or not u39 then
        if u38 then
            if p45.KeyCode ~= Enum.KeyCode.W then
                if p45.KeyCode ~= Enum.KeyCode.S then
                    if p45.KeyCode ~= Enum.KeyCode.A then
                        if p45.KeyCode == Enum.KeyCode.D then
                            u42.r = 1
                        end
                    else
                        u42.l = -1
                    end
                else
                    u42.b = -1
                end
            else
                u42.f = 1
            end
        end
    else
        u38 = not u38

        if u38 then
            enableFly()
        else
            disableFly()
        end
    end
end)
_UserInputService.InputEnded:Connect(function(p46)
    if u38 then
        if p46.KeyCode ~= Enum.KeyCode.W then
            if p46.KeyCode ~= Enum.KeyCode.S then
                if p46.KeyCode ~= Enum.KeyCode.A then
                    if p46.KeyCode == Enum.KeyCode.D then
                        u42.r = 0
                    end
                else
                    u42.l = 0
                end
            else
                u42.b = 0
            end
        else
            u42.f = 0
        end
    end
end)

local v47 = _Functions
local v48 = {
    flag = 'flyspeed',
    min = 1,
    max = 600,
    default = u41,
}

_Functions.Slider(v47, 'Fly Speed', v48, function(p49)
    u41 = p49
end)

function enableFly()
    local v50 = u37:FindFirstChild('UpperTorso') or u37:WaitForChild('HumanoidRootPart')
    local _BodyGyro = Instance.new('BodyGyro', v50)

    _BodyGyro.P = 90000
    _BodyGyro.maxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
    _BodyGyro.cframe = v50.CFrame

    local _BodyVelocity = Instance.new('BodyVelocity', v50)

    _BodyVelocity.velocity = Vector3.new(0, 0, 0)
    _BodyVelocity.maxForce = Vector3.new(9000000000, 9000000000, 9000000000)
    u40 = _RunService.RenderStepped:Connect(function()
        if u38 then
            u37.Humanoid.PlatformStand = true
            _BodyVelocity.velocity = (workspace.CurrentCamera.CFrame.lookVector * (u42.f + u42.b) + (workspace.CurrentCamera.CFrame * CFrame.new(u42.l + u42.r, (u42.f + u42.b) * 0.2, 0).p - workspace.CurrentCamera.CFrame.p)) * u41
            _BodyGyro.cframe = workspace.CurrentCamera.CFrame
        end
    end)
end
function disableFly()
    if u40 then
        u40:Disconnect()

        u40 = nil
    end

    u37.Humanoid.PlatformStand = false

    local v53 = u37
    local v54, v55, v56 = pairs(v53:GetDescendants())

    while true do
        local v57

        v56, v57 = v54(v55, v56)

        if v56 == nil then
            break
        end
        if v57:IsA('BodyGyro') or v57:IsA('BodyVelocity') then
            v57:Destroy()
        end
    end
end

local _RunService2 = game:GetService('RunService')
local _UserInputService2 = game:GetService('UserInputService')
local _Workspace = game:GetService('Workspace')
local _LocalPlayer6 = game:GetService('Players').LocalPlayer

if not _LocalPlayer6.Character then
    _LocalPlayer6.CharacterAdded:Wait()
end

local u62 = false
local u63 = false
local u64 = nil
local v65 = _Functions

_Functions.Toggle(v65, 'Noclip [N]', {
    flag = 'noclip',
}, function(p66)
    u63 = p66

    if not p66 then
        disableNoclip()
    end
end)
_UserInputService2.InputBegan:Connect(function(p67)
    if p67.KeyCode == Enum.KeyCode.N and u63 then
        u62 = not u62

        if u62 then
            enableNoclip()
        else
            disableNoclip()
        end
    end
end)

function enableNoclip()
    u64 = _RunService2.Stepped:Connect(function()
        local v68 = _Workspace
        local v69, v70, v71 = pairs(v68:GetChildren())

        while true do
            local v72

            v71, v72 = v69(v70, v71)

            if v71 == nil then
                break
            end
            if v72.Name == _LocalPlayer6.Name then
                local v73, v74, v75 = pairs(v72:GetDescendants())

                while true do
                    local v76

                    v75, v76 = v73(v74, v75)

                    if v75 == nil then
                        break
                    end
                    if v76:IsA('BasePart') then
                        v76.CanCollide = false
                    end
                end
            end
        end
    end)
end
function disableNoclip()
    if u64 then
        u64:Disconnect()

        u64 = nil
    end

    local v77 = _Workspace
    local v78, v79, v80 = pairs(v77:GetChildren())

    while true do
        local v81

        v80, v81 = v78(v79, v80)

        if v80 == nil then
            break
        end
        if v81.Name == _LocalPlayer6.Name then
            local v82, v83, v84 = pairs(v81:GetDescendants())

            while true do
                local v85

                v84, v85 = v82(v83, v84)

                if v84 == nil then
                    break
                end
                if v85:IsA('BasePart') then
                    v85.CanCollide = true
                end
            end
        end
    end
end

local u86 = false
local _LocalPlayer7 = game:GetService('Players').LocalPlayer
local v88 = _Functions

_Functions.Toggle(v88, 'Change Player Zoom', {
    flag = 'player_zoom',
}, function(p89)
    u86 = p89

    if u86 then
        _LocalPlayer7.CameraMaxZoomDistance = 20
        _LocalPlayer7.CameraMinZoomDistance = 2
    else
        _LocalPlayer7.CameraMaxZoomDistance = 10
        _LocalPlayer7.CameraMinZoomDistance = 10
    end
end)

local v90 = _LocalPlayer7

_LocalPlayer7.GetMouse(v90).WheelForward:Connect(function()
    if u86 and _LocalPlayer7.CameraMaxZoomDistance > 2 then
        _LocalPlayer7.CameraMaxZoomDistance = _LocalPlayer7.CameraMaxZoomDistance - 1
    end
end)

local v91 = _LocalPlayer7

_LocalPlayer7.GetMouse(v91).WheelBackward:Connect(function()
    if u86 and _LocalPlayer7.CameraMaxZoomDistance < 50 then
        _LocalPlayer7.CameraMaxZoomDistance = _LocalPlayer7.CameraMaxZoomDistance + 1
    end
end)

local _Players = game:GetService('Players')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _LocalPlayer8 = _Players.LocalPlayer
local u95 = false

local function u104()
    local _huge = math.huge
    local v97 = _Players
    local v98, v99, v100 = pairs(v97:GetPlayers())
    local v101 = nil

    while true do
        local v102

        v100, v102 = v98(v99, v100)

        if v100 == nil then
            break
        end
        if v102 ~= _LocalPlayer8 and v102.Character and v102.Character:FindFirstChild('HumanoidRootPart') then
            local _Magnitude = (v102.Character.HumanoidRootPart.Position - _LocalPlayer8.Character.HumanoidRootPart.Position).Magnitude

            if _Magnitude < _huge then
                v101 = v102
                _huge = _Magnitude
            end
        end
    end

    return v101
end
local function v107()
    if u95 then
        local v105 = u104()

        if v105 and v105.Character and v105.Character:FindFirstChild('Humanoid') then
            local v106 = {
                'Punch',
                v105.Character.Humanoid,
            }

            for _ = 1, 30 do
                _ReplicatedStorage:WaitForChild('Event'):FireServer(unpack(v106))
                wait(0)
            end
        end
    end
end

local v108 = _LocalPlayer8

_LocalPlayer8.GetMouse(v108).Button1Down:Connect(v107)

local v109 = _Functions

_Functions.Toggle(v109, 'Super Punch', {
    flag = 'super_punch',
}, function(p110)
    u95 = p110
end)

local v111 = _Functions

_Functions.Toggle(v111, 'Kill Aura (punch)', {
    flag = 'state',
}, function(p112)
    _G.ka = p112

    function isEnemyTeam(p113)
        if game:GetService('Players').LocalPlayer.Team.Name == 'Police' or game:GetService('Players').LocalPlayer.Team.Name == 'Heroes' then
            if p113.Team.Name ~= 'Police' and p113.Team.Name ~= 'Heroes' then
                return true
            end
        elseif p113.Team.Name == 'Police' or p113.Team.Name == 'Heroes' then
            return true
        end

        return false
    end

    while _G.ka do
        task.wait()

        local v114, v115, v116 = pairs(game:GetService('Players'):GetChildren())

        while true do
            local v117

            v116, v117 = v114(v115, v116)

            if v116 == nil then
                break
            end
            if v117.Character and (game:GetService('Players').LocalPlayer.Character and (v117.Character:FindFirstChild('HumanoidRootPart') and (game:GetService('Players').LocalPlayer.Character:FindFirstChild('HumanoidRootPart') and ((v117.Character.HumanoidRootPart.Position - game:GetService('Players').LocalPlayer.Character.HumanoidRootPart.Position).magnitude <= 7 and (isEnemyTeam(v117) and v117.Character.Humanoid.Health > 0))))) then
                game:GetService('ReplicatedStorage').Event:FireServer('Punch', v117.Character:FindFirstChild('Humanoid'))
            end
        end
    end
end)

local v118 = _Functions

_Functions.Toggle(v118, 'Kill Aura (gun)', {
    flag = 'vr_attack',
}, function(p119)
    _G.Va = p119
end)

_G.Va = true

task.spawn(function()
    while task.wait() and _G.Va do
        local v120, v121, v122 = pairs(game.Workspace:GetChildren())

        while true do
            local v123

            v122, v123 = v120(v121, v122)

            if v122 == nil then
                break
            end
            if v123:FindFirstChild('Head') then
                for _ = 1, 5 do
                    local v124 = {
                        'VR',
                        v123.Head,
                    }

                    game:GetService('ReplicatedStorage').Event:FireServer(unpack(v124))
                    task.wait()
                end
            end
        end
    end
end)

local u125 = false
local u126 = nil
local v127 = _Functions

_Functions.Toggle(v127, 'Auto-XP', {
    flag = 'auto_xp',
}, function(p128)
    u125 = p128

    if u125 then
        startAutoXP()
    else
        stopAutoXP()
    end
end)

function startAutoXP()
    game:GetService('ReplicatedStorage').RemoteFunction:InvokeServer('SetTeam', 'Police')
    wait(0.75)

    u126 = game:GetService('RunService').RenderStepped:Connect(function()
        local v129, v130, v131 = pairs(game:GetService('Players').LocalPlayer.Backpack:GetChildren())

        while true do
            local v132

            v131, v132 = v129(v130, v131)

            if v131 == nil then
                break
            end
            if v132.Name == 'Handcuffs' then
                v132.Parent = game:GetService('Players').LocalPlayer.Character
            end
        end

        game:GetService('ReplicatedStorage').Event:FireServer('Eject', game:GetService('Players').LocalPlayer)
    end)
end
function stopAutoXP()
    if u126 then
        u126:Disconnect()

        u126 = nil
    end
end

local v133 = _Functions

_Functions.Toggle(v133, 'Auto-Arrest', {
    flag = 'auto_arrest',
}, function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/NtReadVirtualMemory/Open-Source-Scripts/refs/heads/main/Mad%20City%20Chapter%201/Auto%20Arrest.lua'))()
end)

local v134 = _Functions

_Functions.Toggle(v134, 'Auto-Rob', {
    flag = 'farmer',
}, function(p135)
    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Name = 'CustomNotifications'
    _ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')

    local u137 = {}

    local function u142()
        local v138, v139, v140 = ipairs(u137)

        while true do
            local v141

            v140, v141 = v138(v139, v140)

            if v140 == nil then
                break
            end

            v141:TweenPosition(UDim2.new(1, -250, 1, -170 - (v140 - 1) * 190), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 2, true)
        end
    end
    local function u157(p143, p144, p145)
        local _Frame = Instance.new('Frame')

        _Frame.Size = UDim2.new(0, 220, 0, 100)
        _Frame.Position = UDim2.new(1, -210, 1, -100)
        _Frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        _Frame.BorderSizePixel = 0
        _Frame.Parent = _ScreenGui

        local _UIStroke = Instance.new('UIStroke')

        _UIStroke.Color = Color3.fromRGB(0, 0, 0)
        _UIStroke.Thickness = 2
        _UIStroke.Parent = _Frame

        local _UIGradient = Instance.new('UIGradient')

        _UIGradient.Color = ColorSequence.new(Color3.fromRGB(0, 0, 0), Color3.fromRGB(255, 0, 0))
        _UIGradient.Rotation = 90
        _UIGradient.Parent = _Frame

        local _UICorner = Instance.new('UICorner')

        _UICorner.CornerRadius = UDim.new(0.1, 0)
        _UICorner.Parent = _Frame

        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.Size = UDim2.new(1, 0, 0, 30)
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel.TextSize = 18
        _TextLabel.Font = Enum.Font.SourceSansBold
        _TextLabel.Text = p143
        _TextLabel.Parent = _Frame

        local _TextLabel2 = Instance.new('TextLabel')

        _TextLabel2.Size = UDim2.new(1, -20, 1, -40)
        _TextLabel2.Position = UDim2.new(0, 10, 0, 30)
        _TextLabel2.BackgroundTransparency = 1
        _TextLabel2.TextColor3 = Color3.fromRGB(200, 200, 200)
        _TextLabel2.TextSize = 14
        _TextLabel2.Font = Enum.Font.SourceSans
        _TextLabel2.Text = p144
        _TextLabel2.TextWrapped = true
        _TextLabel2.Parent = _Frame

        table.insert(u137, _Frame)
        u142()

        local v152 = _Frame

        _Frame.TweenPosition(v152, UDim2.new(1, -230, 1, -100 - #u137 * 190), Enum.EasingDirection.Out, Enum.EasingStyle.Quart, 1.5, true)
        delay(p145, function()
            _Frame:TweenPosition(UDim2.new(1, 50, 1, -100), Enum.EasingDirection.In, Enum.EasingStyle.Quart, 1, true)
            task.wait(1)

            local v153, v154, v155 = ipairs(u137)

            while true do
                local v156

                v155, v156 = v153(v154, v155)

                if v155 == nil then
                    break
                end
                if v156 == _Frame then
                    table.remove(u137, v155)

                    break
                end
            end

            _Frame:Destroy()
            u142()
        end)
    end

    u157('Status: starting AutoRob', "Reset To Fix 'E' Button Issue", 5)

    function roball()
        repeat
            task.wait()
        until game:IsLoaded()
        repeat
            task.wait()
        until game.Players.LocalPlayer.Character
        repeat
            task.wait()
        until game.Players.LocalPlayer.Character:FindFirstChild('Humanoid')
        repeat
            task.wait()
        until game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

        local _Position = Game.Players.LocalPlayer.Character.HumanoidRootPart.Position

        function faltest()
            game.Players.LocalPlayer.Character.Head.CanCollide = false
            game.Players.LocalPlayer.Character.LowerTorso.CanCollide = false
            game.Players.LocalPlayer.Character.HumanoidRootPart.CanCollide = false
            game.Players.LocalPlayer.Character.UpperTorso.CanCollide = false

            game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(11)
        end
        function laftest()
            game.Players.LocalPlayer.Character.Head.CanCollide = true
            game.Players.LocalPlayer.Character.LowerTorso.CanCollide = true
            game.Players.LocalPlayer.Character.HumanoidRootPart.CanCollide = true
            game.Players.LocalPlayer.Character.UpperTorso.CanCollide = true

            game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(12)
        end
        function TweenTeleport(p159, p160, p161, p162)
            local v163 = Vector3.new(p159, p160, p161)
            local _TweenService = game:GetService('TweenService')
            local _LocalPlayer9 = game.Players.LocalPlayer

            _TweenService:create((_LocalPlayer9.Character or _LocalPlayer9.CharacterAdded:wait()).Humanoid.RootPart, TweenInfo.new(p162), {
                CFrame = CFrame.new(v163),
            }):Play()
            task.wait(p162)
        end
        function faltest()
            game.Players.LocalPlayer.Character.Head.CanCollide = false
            game.Players.LocalPlayer.Character.LowerTorso.CanCollide = false
            game.Players.LocalPlayer.Character.HumanoidRootPart.CanCollide = false
            game.Players.LocalPlayer.Character.UpperTorso.CanCollide = false

            game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(11)
        end
        function laftest()
            game.Players.LocalPlayer.Character.Head.CanCollide = true
            game.Players.LocalPlayer.Character.LowerTorso.CanCollide = true
            game.Players.LocalPlayer.Character.HumanoidRootPart.CanCollide = true
            game.Players.LocalPlayer.Character.UpperTorso.CanCollide = true

            game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(12)
        end

        if game.Players.LocalPlayer.PlayerGui.MainGUI:FindFirstChild('TeleportEffect') then
            game.Players.LocalPlayer.PlayerGui.MainGUI.TeleportEffect:Destroy()
        end

        function faltest()
            game.Players.LocalPlayer.Character.Head.CanCollide = false
            game.Players.LocalPlayer.Character.LowerTorso.CanCollide = false
            game.Players.LocalPlayer.Character.HumanoidRootPart.CanCollide = false
            game.Players.LocalPlayer.Character.UpperTorso.CanCollide = false

            game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(11)
        end
        function laftest()
            game.Players.LocalPlayer.Character.Head.CanCollide = true
            game.Players.LocalPlayer.Character.LowerTorso.CanCollide = true
            game.Players.LocalPlayer.Character.HumanoidRootPart.CanCollide = true
            game.Players.LocalPlayer.Character.UpperTorso.CanCollide = true

            game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(12)
        end

        if game.Players.LocalPlayer.PlayerGui.MainGUI:FindFirstChild('TeleportEffect') then
            game.Players.LocalPlayer.PlayerGui.MainGUI.TeleportEffect:Destroy()
        end

        function ts(p166, p167, p168)
            warn('Teleporting...')
            game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(11)

            local _Core2 = workspace.Pyramid.Tele.Core2
            local _CFrame = _Core2.CFrame
            local _Magnitude2 = game.Players.LocalPlayer.Character.PrimaryPart.Position.Magnitude
            local v172 = tick()

            faltest()

            _Core2.CanCollide = false
            _Core2.Transparency = 1
            _Core2.CFrame = game.Players.LocalPlayer.Character.PrimaryPart.CFrame

            repeat
                game:GetService('RunService').Heartbeat:Wait()
            until _Magnitude2 ~= game.Players.LocalPlayer.Character.PrimaryPart.Position.Magnitude or tick() - v172 > 2

            local v173 = game:GetService('RunService').Heartbeat:Connect(function()
                game.Players.LocalPlayer.Character.PrimaryPart.CFrame = CFrame.new(p166, p167, p168)
            end)

            _Core2.CanCollide = true
            _Core2.Transparency = 0
            _Core2.CFrame = _CFrame

            task.wait(0.7)
            v173:Disconnect()
            task.wait()

            if game.Players.LocalPlayer.Character:FindFirstChild('AntiTeleport') then
                task.wait(0.2)
                warn('Anti Teleport Found')
                task.wait(0.2)
                warn('Teleporting...')
                task.wait(0.2)
                warn('Tween Method Starting')

                local _TweenService2 = game:GetService('TweenService')
                local _LocalPlayer10 = game.Players.LocalPlayer
                local _HumanoidRootPart = (_LocalPlayer10.Character or _LocalPlayer10.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
                local u177 = Vector3.new(p166, p167, p168)
                local u178 = 800

                local function u181()
                    game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(11)

                    local v179 = (u177 - _HumanoidRootPart.Position).Magnitude / u178

                    print('Calculated Tween Duration: ' .. v179 .. ' seconds')

                    local v180 = _TweenService2:Create(_HumanoidRootPart, TweenInfo.new(v179, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0), {Position = u177})

                    warn('Tween Created: ' .. tostring(v180))
                    v180:Play()
                    warn('Tween Playing...')
                    v180.Completed:Wait()
                    game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(12)

                    if (_HumanoidRootPart.Position - u177).Magnitude <= 0.1 then
                        warn('Character reached the target position.')
                    else
                        warn("Character didn't reach the target position. Replaying the tween.")
                        u181()
                    end
                end

                u181()
            else
                task.wait(0.5)
                laftest()
                game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(12)
            end
        end

        local u182 = {
            'Cash',
            'CashRegister',
            'DiamondBox',
            'Laptop',
            'Phone',
            'Luggage',
            'ATM',
            'TV',
            'Safe',
        }

        if game.Players.LocalPlayer.PlayerGui.MainGUI:FindFirstChild('TeleportEffect') then
            game.Players.LocalPlayer.PlayerGui.MainGUI.TeleportEffect:Destroy()
        end

        local _VirtualInputManager = game:GetService('VirtualInputManager')

        local function u189(p184)
            local v185 = next
            local v186, v187 = p184:GetDescendants()

            while true do
                local v188

                v187, v188 = v185(v186, v187)

                if v187 == nil then
                    break
                end
                if v188:IsA('RemoteEvent') then
                    return v188
                end
            end
        end
        local function v194()
            local v190 = next
            local v191, v192 = workspace.ObjectSelection:GetChildren()

            while true do
                local v193

                v192, v193 = v190(v191, v192)

                if v192 == nil then
                    break
                end
                if table.find(u182, v193.Name) and (not v193:FindFirstChild('Nope') and u189(v193)) then
                    return v193
                end
            end
        end

        local v195 = u189

        while true do
            faltest()

            local v196 = v194()

            if v196 then
                for _ = 1, 2 do
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(v196:GetPivot().Position.x, v196:GetPivot().Position.y + 5, v196:GetPivot().Position.z)

                    for _ = 1, 2 do
                        v195(v196):FireServer()
                        _VirtualInputManager:SendKeyEvent(true, 'E', false, game)
                    end

                    task.wait()
                end
            end
            if v194() == nil then
                laftest()
                print('small')
                task.wait()
                _VirtualInputManager:SendKeyEvent(false, 'E', false, game)
                task.wait(1)

                if not game:GetService('ReplicatedStorage').HeistStatus.Bank.Locked.Value then
                    u157('Status: Robbing', 'Bank \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}', 12.5)
                    task.wait()
                    laftest()
                    ts(673, 87, 562)
                    task.wait(2)
                    TweenTeleport(681, 84, 585, 0.8)

                    repeat
                        game:GetService('Players').LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(681, 82, 585)

                        task.wait(0.05)
                    until game:GetService('Players').LocalPlayer.PlayerGui.MainGUI.StatsHUD.CashBagHUD.Cash.Amount.Text == '$3000' or (game:GetService('ReplicatedStorage').HeistStatus.Bank.Locked.Value or not game:GetService('Players').LocalPlayer.Character:FindFirstChild('HumanoidRootPart'))

                    task.wait(0.2)
                    ts(2112, 30, 424)

                    game:GetService('ReplicatedStorage').HeistStatus.Bank.Locked.Value = true
                end

                print('bank')
                task.wait(0.8)

                if not game:GetService('ReplicatedStorage').HeistStatus.Jewel.Locked.Value then
                    u157('Status: Robing', 'Jewlery \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}', 12.5)
                    task.wait()
                    ts(-82, 86, 807)
                    task.wait(0.5)

                    local v197, v198, v199 = pairs(workspace.JewelryStore.JewelryBoxes:GetChildren())

                    while true do
                        local u200

                        v199, u200 = v197(v198, v199)

                        if v199 == nil then
                            break
                        end

                        task.spawn(function()
                            for _ = 1, 20 do
                                task.wait()
                                workspace.JewelryStore.JewelryBoxes.JewelryManager.Event:FireServer(u200)
                            end
                        end)
                    end

                    task.wait(1)
                    ts(2115, 26, 420)

                    game:GetService('ReplicatedStorage').HeistStatus.Jewel.Locked.Value = true
                end

                print('jewlery')
                task.wait(0.8)

                if not game:GetService('ReplicatedStorage').HeistStatus.Club.Locked.Value then
                    u157('Status: Robbing', 'Club \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}', 12.5)
                    task.wait()
                    ts(game:GetService('Workspace').Club.TouchStart)
                    ts(1367.01428, 46.4838715, -153.158661)
                    task.wait(0.5)
                    ts(1328, 150, -129)

                    repeat
                        task.wait(0.05)
                    until game:GetService('Players').LocalPlayer.PlayerGui.MainGUI.StatsHUD.CashBagHUD.Cash.Amount.Text == '$6000' or (game:GetService('ReplicatedStorage').HeistStatus.Club.Locked.Value or not game:GetService('Players').LocalPlayer.Character:FindFirstChild('HumanoidRootPart'))

                    ts(2115, 26, 420)

                    game:GetService('ReplicatedStorage').HeistStatus.Club.Locked.Value = true
                end

                print('club')
                task.wait(0.8)

                if not game:GetService('ReplicatedStorage').HeistStatus.Pyramid.Locked.Value then
                    u157('AutoRobbing', 'Pyramid', 12.5)
                    task.wait(1)

                    for _ = 1, 100 do
                        game:GetService('Players').LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1047.58899, 18.2789993, -479.790009)

                        task.wait()

                        game:GetService('Players').LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1047.58899, 20, -479.790009)
                    end

                    task.wait(1.5)
                    TweenTeleport(1000, 51073, 539, 2)

                    repeat
                        game:GetService('Players').LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1000, 51073, 539)

                        task.wait(0.05)
                    until game:GetService('Players').LocalPlayer.PlayerGui.MainGUI.StatsHUD.CashBagHUD.Cash.Amount.Text == '$7500' or (game:GetService('ReplicatedStorage').HeistStatus.Pyramid.Locked.Value or not game:GetService('Players').LocalPlayer.Character:FindFirstChild('HumanoidRootPart'))

                    ts(2115, 26, 420)
                    task.wait(0.5)

                    game:GetService('ReplicatedStorage').HeistStatus.Pyramid.Locked.Value = true
                end

                print('pyramid')
                task.wait(0.8)

                if not game:GetService('ReplicatedStorage').HeistStatus.Casino.Locked.Value then
                    u157('Status: Robbing', 'Casino \u{2663}\u{fe0f}', 12.5)

                    if workspace.ObjectSelection.HackComputer:FindFirstChild('HackComputer') then
                        ts(1697, 38, 746)
                        task.wait(0.5)
                        task.wait()
                        workspace.ObjectSelection.HackComputer.HackComputer.HackComputer.Event:FireServer()
                    end

                    task.wait(0.2)

                    game.Players.LocalPlayer.Character.HumanoidRootPart.CanTouch = false
                    game.Players.LocalPlayer.Character.RightLowerLeg.CanTouch = false
                    game.Players.LocalPlayer.Character.RightUpperLeg.CanTouch = false
                    game.Players.LocalPlayer.Character.LeftLowerLeg.CanTouch = false
                    game.Players.LocalPlayer.Character.LeftUpperLeg.CanTouch = false

                    faltest()
                    task.wait()

                    for _ = 1, 10 do
                        local v201, v202, v203 = pairs(game:GetService('Workspace').ObjectSelection:GetChildren())

                        while true do
                            local v204

                            v203, v204 = v201(v202, v203)

                            if v203 == nil then
                                break
                            end
                            if (v204.Name == 'Lever1' or (v204.Name == 'Lever2' or (v204.Name == 'Lever3' or v204.Name == 'Lever4'))) and not v204.Open.Value then
                                ts(v204.Lever.Position.x, v204.Lever.Position.y + 3, v204.Lever.Position.z)
                                task.wait(0.01)

                                for _ = 1, 2 do
                                    v204.Lever.Lever.Event:FireServer()
                                end

                                task.wait(0.01)
                            end
                        end

                        task.wait(0.1)
                    end

                    task.wait(0.1)
                    laftest()
                    ts(1693, 50, 519)

                    repeat
                        task.wait(0.05)

                        game:GetService('Players').LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1693, 42, 519)
                    until game:GetService('Players').LocalPlayer.PlayerGui.MainGUI.StatsHUD.CashBagHUD.Cash.Amount.Text == '$4000' or (game:GetService('ReplicatedStorage').HeistStatus.Casino.Locked.Value or not game:GetService('Players').LocalPlayer.Character:FindFirstChild('HumanoidRootPart'))

                    ts(2115, 26, 420)
                    task.wait(0.5)

                    game:GetService('ReplicatedStorage').HeistStatus.Casino.Locked.Value = true
                end

                print('casino')
                task.wait()
                ts(_Position.X, _Position.Y, _Position.Z)

                return
            end
        end
    end

    _G.rb = p135

    while _G.rb do
        task.wait(2)
        roball()
        warn('CHECKING')
    end
end)

local v205 = _Functions

_Functions.Section(v205, '--- Other Stuff ---')

local u206 = false

local function u207()
    if u206 then
        workspace:WaitForChild('ObjectSelection'):WaitForChild(game.Players.LocalPlayer.Name .. "'s Vehicle"):WaitForChild('CarChassis'):WaitForChild('Event'):FireServer(unpack({
            'Horn',
            true,
        }))
    else
        workspace:WaitForChild('ObjectSelection'):WaitForChild(game.Players.LocalPlayer.Name .. "'s Vehicle"):WaitForChild('CarChassis'):WaitForChild('Event'):FireServer(unpack({
            'Horn',
            false,
        }))
    end
end

local v208 = _Functions

_Functions.Toggle(v208, 'Toggle/spam Car Horn', {
    flag = 'toggle_horn',
}, function(p209)
    u206 = p209

    u207()
end)

local u210 = false
local u211 = {
    59967,
    62346773,
    116481933,
    2032622,
    430348004,
    4610703127,
    16161864,
    17897891,
    721771859,
    83641955,
    898616125,
    373061764,
    1327827528,
    966027914,
    146462043,
    958389997,
    94467335,
    908360954,
    70556831,
}
local v212 = _Functions

_Functions.Toggle(v212, 'Admin Detector', {
    flag = 'admin_detector',
}, function(p213)
    u210 = p213

    if u210 then
        local v214, v215, v216 = pairs(game.Players:GetPlayers())

        while true do
            local v217

            v216, v217 = v214(v215, v216)

            if v216 == nil then
                break
            end
            if table.find(u211, v217.UserId) then
                game.Players.LocalPlayer:Kick('Admin detected!.')

                return
            end
        end

        game.Players.PlayerAdded:Connect(function(p218)
            if u210 and table.find(u211, p218.UserId) then
                game.Players.LocalPlayer:Kick('Admin detected, for your secure we kicked you, please join another server')
            end
        end)
    end
end)

local v219 = _Functions

_Functions.Toggle(v219, 'Unlock Everyone\u{2019}s Cars', {
    flag = 'unlock_cars',
}, function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/AdminEvilDRagon/carmod/refs/heads/main/unlockall', true))()
end)

local function u225()
    local _WorldObjects = game:GetService('Workspace').Ignore.WorldObjects
    local v221, v222, v223 = ipairs(_WorldObjects:GetChildren())

    while true do
        local v224

        v223, v224 = v221(v222, v223)

        if v223 == nil then
            break
        end
        if v224.Name == 'Lasers' then
            v224:Destroy()
        end
    end
end
local function u226()
    return true
end
local function u231()
    task.spawn(function()
        local v227, v228, v229 = pairs(getgc(true))

        while true do
            local v230

            v229, v230 = v227(v228, v229)

            if v229 == nil then
                break
            end
            if type(v230) == 'function' and getinfo(v230).name == 'HoldProgress' then
                hookfunction(v230, u226)
            end
        end
    end)
end

game.Players.LocalPlayer.CharacterAdded:Connect(function()
    wait(20)
    u231()
end)

local v232 = _Functions

_Functions.Button(v232, 'No E Cooldown', function()
    u231()
end)

local v233 = _Functions

_Functions.Button(v233, 'INF jetpack fuel', function()
    function GG(p234)
        while wait() do
            setupvalue(p234, 4, 100)
        end
    end

    local v235, v236, v237 = pairs(getgc(true))

    while true do
        local v238

        v237, v238 = v235(v236, v237)

        if v237 == nil then
            break
        end
        if type(v238) == 'function' and (getfenv(v238).script == game.Players.LocalPlayer.PlayerScripts.Animate:FindFirstChild('ANI_Fly') and type(getupvalues(v238)[4]) == 'number') then
            GG(v238)
        end
    end
end)

local v239 = _Functions

_Functions.Button(v239, 'Destroy All Lasers', function()
    u225()
    wait()

    local v240 = {
        {
            Delay = 1.3,
            Text = '<Color=Yellow>Information<Color=/>\n\n<Color=White>All <Color=White>lasers<Color=White> was <Color=Red>destroyd<Color=/>.<Color=/>',
        },
    }

    game:GetService('ReplicatedStorage').Event:FireServer('Dialogue', v240)
end)

local _UserInputService3 = game:GetService('UserInputService')
local _Players2 = game:GetService('Players')
local _LocalPlayer11 = _Players2.LocalPlayer
local _CurrentCamera = workspace.CurrentCamera
local _RunService3 = game:GetService('RunService')
local v246 = 50
local u247 = false
local u248 = 0
local _Circle = Drawing.new('Circle')

_Circle.Transparency = 0.7
_Circle.Thickness = 2
_Circle.Radius = v246
_Circle.Position = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
_Circle.Filled = false
_Circle.Visible = false

local function u259()
    local _Radius = _Circle.Radius
    local v251 = _Players2
    local v252, v253, v254 = pairs(v251:GetPlayers())
    local v255 = nil

    while true do
        local v256

        v254, v256 = v252(v253, v254)

        if v254 == nil then
            break
        end
        if v256 ~= _LocalPlayer11 and (v256.Team ~= _LocalPlayer11.Team and v256.Character) and v256.Character:FindFirstChild('HumanoidRootPart') then
            local v257 = _CurrentCamera:WorldToViewportPoint(v256.Character.HumanoidRootPart.Position)
            local _Magnitude3 = (Vector2.new(v257.X, v257.Y) - _Circle.Position).Magnitude

            if _Magnitude3 <= _Radius then
                v255 = v256
                _Radius = _Magnitude3
            end
        end
    end

    return v255
end

local v260 = _Functions

_Functions.Section(v260, '--- Aimbot Settings ---')

local v261 = _Functions

_Functions.Toggle(v261, 'Aimbot', {
    flag = 'aimbot_toggle',
}, function(p262)
    u247 = p262
    _Circle.Visible = p262
end)

local v263 = _Functions

_Functions.Slider(v263, 'Aim Radius', {
    flag = 'aim_radius',
    min = 20,
    max = 200,
    default = v246,
}, function(p264)
    _Circle.Radius = p264
end)
_RunService3.RenderStepped:Connect(function()
    if u247 then
        u248 = (u248 + 0.01) % 1
        _Circle.Color = Color3.fromHSV(u248, 1, 1)
        _Circle.Position = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
    end
    if u247 and (_UserInputService3:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) and _LocalPlayer11.Character and _LocalPlayer11.Character:FindFirstChildOfClass('Tool')) then
        local v265 = u259()

        if v265 and v265.Character and v265.Character:FindFirstChild('HumanoidRootPart') then
            local v266 = _CurrentCamera:WorldToViewportPoint(v265.Character.HumanoidRootPart.Position)
            local v267 = v266.X - _CurrentCamera.ViewportSize.X / 2
            local v268 = v266.Y - _CurrentCamera.ViewportSize.Y / 2

            mousemoverel(v267 / 3, v268 / 3)
        end
    end
end)

local _Teleports = u13:CreateWindow('Teleports \u{2728}')

_Teleports:Section('--- TP to Locations ---')

function faltest()
    game.Players.LocalPlayer.Character.Head.CanCollide = false
    game.Players.LocalPlayer.Character.LowerTorso.CanCollide = false
    game.Players.LocalPlayer.Character.HumanoidRootPart.CanCollide = false
    game.Players.LocalPlayer.Character.UpperTorso.CanCollide = false

    game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(11)
end
function laftest()
    game.Players.LocalPlayer.Character.Head.CanCollide = true
    game.Players.LocalPlayer.Character.LowerTorso.CanCollide = true
    game.Players.LocalPlayer.Character.HumanoidRootPart.CanCollide = true
    game.Players.LocalPlayer.Character.UpperTorso.CanCollide = true

    game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(12)
end

if game.Players.LocalPlayer.PlayerGui.MainGUI:FindFirstChild('TeleportEffect') then
    game.Players.LocalPlayer.PlayerGui.MainGUI.TeleportEffect:Destroy()
end

function faltest()
    game.Players.LocalPlayer.Character.Head.CanCollide = false
    game.Players.LocalPlayer.Character.LowerTorso.CanCollide = false
    game.Players.LocalPlayer.Character.HumanoidRootPart.CanCollide = false
    game.Players.LocalPlayer.Character.UpperTorso.CanCollide = false

    game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(11)
end
function laftest()
    game.Players.LocalPlayer.Character.Head.CanCollide = true
    game.Players.LocalPlayer.Character.LowerTorso.CanCollide = true
    game.Players.LocalPlayer.Character.HumanoidRootPart.CanCollide = true
    game.Players.LocalPlayer.Character.UpperTorso.CanCollide = true

    game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(12)
end

if game.Players.LocalPlayer.PlayerGui.MainGUI:FindFirstChild('TeleportEffect') then
    game.Players.LocalPlayer.PlayerGui.MainGUI.TeleportEffect:Destroy()
end

function tp(p270, p271, p272)
    warn('Teleporting...')
    game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(11)

    local _Core22 = workspace.Pyramid.Tele.Core2
    local _CFrame2 = _Core22.CFrame
    local _Magnitude4 = game.Players.LocalPlayer.Character.PrimaryPart.Position.Magnitude
    local v276 = tick()

    faltest()

    _Core22.CanCollide = false
    _Core22.Transparency = 1
    _Core22.CFrame = game.Players.LocalPlayer.Character.PrimaryPart.CFrame

    repeat
        game:GetService('RunService').Heartbeat:Wait()
    until _Magnitude4 ~= game.Players.LocalPlayer.Character.PrimaryPart.Position.Magnitude or tick() - v276 > 2

    local v277 = game:GetService('RunService').Heartbeat:Connect(function()
        game.Players.LocalPlayer.Character.PrimaryPart.CFrame = CFrame.new(p270, p271, p272)
    end)

    _Core22.CanCollide = true
    _Core22.Transparency = 0
    _Core22.CFrame = _CFrame2

    task.wait(0.7)
    v277:Disconnect()
    task.wait()

    if game.Players.LocalPlayer.Character:FindFirstChild('AntiTeleport') then
        task.wait(0.2)
        warn('Anti Teleport Found')
        task.wait(0.2)
        warn('Bypassing...')
        task.wait(0.2)
        warn('Bypass tp Starting...')

        local _TweenService3 = game:GetService('TweenService')
        local _LocalPlayer12 = game.Players.LocalPlayer
        local _HumanoidRootPart2 = (_LocalPlayer12.Character or _LocalPlayer12.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
        local u281 = Vector3.new(p270, p271, p272)
        local u282 = 800

        local function u285()
            game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(11)

            local v283 = (u281 - _HumanoidRootPart2.Position).Magnitude / u282

            print('Calculated Tween Duration: ' .. v283 .. ' seconds')

            local v284 = _TweenService3:Create(_HumanoidRootPart2, TweenInfo.new(v283, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0), {Position = u281})

            warn('Tween Created: ' .. tostring(v284))
            v284:Play()
            warn('Tween Playing...')
            v284.Completed:Wait()
            game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(12)

            if (_HumanoidRootPart2.Position - u281).Magnitude <= 0.1 then
                warn('Character reached the target position.')
            else
                warn("Character didn't reach the target position. Replaying the tween.")
                u285()
            end
        end

        u285()
    else
        task.wait(0.5)
        laftest()
        game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(12)
    end
end

_Teleports:Box('Player Name', {
    flag = 'tp_player',
})
_Teleports:Button('Teleport to Player', function()
    local _tp_player = _Teleports.flags.tp_player
    local v287, v288, v289 = pairs(game.Players:GetPlayers())
    local v290 = nil

    while true do
        local v291

        v289, v291 = v287(v288, v289)

        if v289 == nil then
            v291 = v290

            break
        end
        if v291.Name:lower():sub(1, #_tp_player) == _tp_player:lower() then
            break
        end
    end

    if v291 and v291.Character and v291.Character:FindFirstChild('HumanoidRootPart') then
        local _Position2 = v291.Character.HumanoidRootPart.Position

        tp(_Position2.X, _Position2.Y, _Position2.Z)
    end
end)
_Teleports:Dropdown('Select Location', {
    list = {
        'Prison In',
        'Prison out',
        'Criminal Base In',
        'Criminal Base Out',
        'Gun Store In',
        'Gun Store Out',
        'Bank In',
        'Bank Out',
        'Casion In',
        'Casino Out',
        'Jewelry In',
        'Jewelry Out',
        'Pyramid In',
        'Pyramid out',
        'Club In',
        'Club Out',
        'Ship',
        'Car Workstation',
        'Boat Workstation',
        'Police In',
        'Police Out',
        'Airport In',
        'Airport Out',
        'Area 51',
    },
}, function(p293)
    function faltest()
        game.Players.LocalPlayer.Character.Head.CanCollide = false
        game.Players.LocalPlayer.Character.LowerTorso.CanCollide = false
        game.Players.LocalPlayer.Character.HumanoidRootPart.CanCollide = false
        game.Players.LocalPlayer.Character.UpperTorso.CanCollide = false

        game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(11)
    end
    function laftest()
        game.Players.LocalPlayer.Character.Head.CanCollide = true
        game.Players.LocalPlayer.Character.LowerTorso.CanCollide = true
        game.Players.LocalPlayer.Character.HumanoidRootPart.CanCollide = true
        game.Players.LocalPlayer.Character.UpperTorso.CanCollide = true

        game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(12)
    end
    function faltest()
        game.Players.LocalPlayer.Character.Head.CanCollide = false
        game.Players.LocalPlayer.Character.LowerTorso.CanCollide = false
        game.Players.LocalPlayer.Character.HumanoidRootPart.CanCollide = false
        game.Players.LocalPlayer.Character.UpperTorso.CanCollide = false

        game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(11)
    end
    function laftest()
        game.Players.LocalPlayer.Character.Head.CanCollide = true
        game.Players.LocalPlayer.Character.LowerTorso.CanCollide = true
        game.Players.LocalPlayer.Character.HumanoidRootPart.CanCollide = true
        game.Players.LocalPlayer.Character.UpperTorso.CanCollide = true

        game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(12)
    end

    if game.Players.LocalPlayer.PlayerGui.MainGUI:FindFirstChild('TeleportEffect') then
        game.Players.LocalPlayer.PlayerGui.MainGUI.TeleportEffect:Destroy()
    end

    function tp(p294, p295, p296)
        local _Core23 = workspace.Pyramid.Tele.Core2
        local _CFrame3 = _Core23.CFrame
        local _Magnitude5 = game.Players.LocalPlayer.Character.PrimaryPart.Position.Magnitude
        local v300 = tick()

        faltest()

        _Core23.CanCollide = false
        _Core23.Transparency = 1
        _Core23.CFrame = game.Players.LocalPlayer.Character.PrimaryPart.CFrame

        repeat
            game:GetService('RunService').Heartbeat:Wait()
        until _Magnitude5 ~= game.Players.LocalPlayer.Character.PrimaryPart.Position.Magnitude or tick() - v300 > 2

        local v301 = game:GetService('RunService').Heartbeat:Connect(function()
            game.Players.LocalPlayer.Character.PrimaryPart.CFrame = CFrame.new(p294, p295, p296)
        end)

        _Core23.CanCollide = true
        _Core23.Transparency = 0
        _Core23.CFrame = _CFrame3

        task.wait(0.7)
        v301:Disconnect()

        if game.Players.LocalPlayer.Character:FindFirstChild('AntiTeleport') then
            local _TweenService4 = game:GetService('TweenService')
            local _LocalPlayer13 = game.Players.LocalPlayer
            local _HumanoidRootPart3 = (_LocalPlayer13.Character or _LocalPlayer13.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
            local v305 = Vector3.new(p294, p295, p296)
            local v306 = (v305 - _HumanoidRootPart3.Position).Magnitude / 1000

            print('Calculated Duration: ' .. v306 .. ' seconds')

            local v307 = _TweenService4:Create(_HumanoidRootPart3, TweenInfo.new(v306, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0), {Position = v305})

            print('Tween Created: ' .. tostring(v307))
            v307:Play()
            print('Tween Playing...')
            v307.Completed:Wait()
            print('Final Position: ' .. tostring(_HumanoidRootPart3.Position))
        else
            task.wait(0.5)
            laftest()
        end
    end

    if p293 == 'Prison In' then
        tp(-1054.41, 53.0555, -3083.64)
    elseif p293 == 'Prison out' then
        tp(-889.276, 53.9266, -2669.45)
    elseif p293 == 'Criminal Base In' then
        tp(2119.97, 25.6119, 422.778)
    elseif p293 == 'Criminal Base Out' then
        tp(1985.88, 25.5033, 401.779)
    elseif p293 == 'Gun Store In' then
        tp(-1640.69, 42.7888, 684.003)
    elseif p293 == 'Gun Store Out' then
        tp(-1617.88, 42.4481, 691.661)
    elseif p293 == 'Bank In' then
        tp(679.78, 84.2228, 583.709)
    elseif p293 == 'Bank Out' then
        tp(752.679, 25.078, 483.533)
    elseif p293 == 'Casino In' then
        tp(1695.86, 40.8206, 496.457)
    elseif p293 == 'Casino Out' then
        tp(1696.04, 37.7781, 830.241)
    elseif p293 == 'Jewelry In' then
        tp(-95.4585, 25.6256, 796.846)
    elseif p293 == 'Jewelry out' then
        tp(-129.979, 25.2262, 721.802)
    elseif p293 == 'Pyramid In' then
        tp(1001.85, 51072.7, 537.927)
    elseif p293 == 'Pyramid Out' then
        tp(-1047.37, 18.1213, -515.276)
    elseif p293 == 'Club In' then
        tp(1327.1, 145.417, -124.89)
    elseif p293 == 'Club Out' then
        tp(1285.23, 25.3762, 43.7229)
    elseif p293 == 'Ship' then
        tp(2458.16, 31.2308, 268.287)
    elseif p293 == 'Car Workstation' then
        tp(237.263, 25.198, -480.578)
    elseif p293 == 'Boat Workstation' then
        tp(237.263, 25.198, -480.578)
    elseif p293 == 'Police In' then
        tp(-966.32, 53.0804, -2942.88)
    elseif p293 == 'Police Out' then
        tp(-943.983, 53.4405, -2875.06)
    elseif p293 == 'Airport In' then
        tp(-2187.04, 29.0114, -1413.22)
    elseif p293 == 'Airport Out' then
        tp(-2352.81, 25.2943, -1359.38)
    elseif p293 == 'Area 51' then
        tp(1630.56, 28.998, 2168.39)
    end
end)

local _GiveItems = u13:CreateWindow('Give Items \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')
local v309 = _GiveItems

_GiveItems.Section(v309, '--- Items ---')

local v310 = _GiveItems

_GiveItems.Button(v310, 'Give All Cars (paid executor)', function()
    local u311 = {
        Loaded = true,
        Stats = {
            MilesDriven = 0,
            CriminalsArrested = 0,
            CopsKilled = 0,
            TimePlayed = 0,
            EscapedPrison = 0,
            CriminalsKilled = 0,
            Heists = 0,
        },
    }
    local v312 = {
        Items = {
            'Camaro',
            'Helicopter',
            'Boat',
            'Mini',
            'GTI',
            'Dirt Bike',
            'UFO',
            'Banshee',
            'Nero',
            'Fury',
            'Avenger',
            'Stingray',
            'Roadster',
            'Night Rider',
            'Light Bike',
            'Rhino',
            'Challenger',
            'Hydro',
            'Jetski',
            'Overdrive',
            'Thunderbird',
            'Mustang',
            'Tracer',
            'GTR',
            'Cruiser',
            'Inferno',
            'Dominator',
            'Plane',
            'Buzzard',
            'Scout',
            'Falcon',
            'Nighthawk',
            'Warhawk',
            'Shelby',
            '911',
            'Smart',
            'ATV',
            'Vapid',
            'Patriot',
        },
    }
    local v313 = {
        Camaro = {
            Paint = 'S56',
            Spoiler = 'SP1',
            Rims = 'R1',
            Engine = 'EN1',
            RimPaint = 'RC1',
            WindowPaint = 'WC9',
            Underglow = 'UG1',
            SpoilerPaint = 'SPC1',
            Suspension = 'SU1',
        },
    }

    v312.Cars = v313
    v312.Skins = {
        Shotgun = 'SHO1',
        Deagle = 'DE1',
        Sniper = 'SN1',
        Baton = 'BA1',
        AK47 = 'AK1',
        MP5 = 'MP1',
        Pistol = 'PIS1',
        SCAR = 'SC1',
        TEC9 = 'TE1',
        RPG = 'RPG1',
        Bat = 'BAT1',
        Knife = 'KN1',
        AWP = 'AWP1',
        SPAS = 'SPAS1',
        M4A1 = 'M41',
    }
    v312.Season = 4
    v312.XP = 0
    v312.Cash = 0
    u311.Data = v312
    u311.Codes = {}
    u231 = function()
        task.spawn(function()
            local v314, v315, v316 = pairs(getgc(true))

            while true do
                local v317

                v316, v317 = v314(v315, v316)

                if v316 == nil then
                    break
                end
                if type(v317) == 'function' and (getinfo(v317).name == 'DataFetch' and getfenv(v317).script == game.Players.LocalPlayer.Character.UI.UI_Main) then
                    local v318, v319, v320 = pairs(getupvalues(v317))

                    while true do
                        local v321

                        v320, v321 = v318(v319, v320)

                        if v320 == nil then
                            break
                        end
                        if type(v321) == 'table' then
                            setupvalue(v317, v320, u311)
                        end
                    end
                end
            end
        end)
    end

    u231()
    game.Players.LocalPlayer.CharacterAdded:Connect(function()
        wait(10)
        u231()
    end)

    local v322 = {
        {
            Delay = 1.3,
            Text = '<Color=Yellow>Information<Color=/>\n\n<Color=White>All cars now free for you.<Color=/>',
        },
    }

    game:GetService('ReplicatedStorage').Event:FireServer('Dialogue', v322)
end)

local _Players3 = game:GetService('Players')
local _ReplicatedStorage2 = game:GetService('ReplicatedStorage')
local _Workspace2 = game:GetService('Workspace')
local _LocalPlayer14 = _Players3.LocalPlayer
local u327 = {
    'Camaro',
    'Helicopter',
    'Boat',
    'Mini',
    'GTI',
    'Dirt Bike',
    'UFO',
    'Banshee',
    'Nero',
    'Fury',
    'Avenger',
    'Stingray',
    'Roadster',
    'Night Rider',
    'Light Bike',
    'Rhino',
    'Challenger',
    'Hydro',
    'Jetski',
    'Overdrive',
    'Thunderbird',
    'Mustang',
    'Tracer',
    'GTR',
    'Cruiser',
    'Inferno',
    'Dominator',
    'Plane',
    'Buzzard',
    'Scout',
    'Falcon',
    'Nighthawk',
    'Warhawk',
    'Shelby',
    '911',
    'Smart',
    'ATV',
    'Vapid',
    'Patriot',
}
local v328 = _GiveItems

_GiveItems.Box(v328, 'Enter Vehicle Name', {
    flag = 'vehicle_name',
})

local function u338()
    local _vehicle_name = _GiveItems.flags.vehicle_name

    if not _vehicle_name or _vehicle_name == '' then
        return
    end

    local v330, v331, v332 = pairs(u327)
    local v333 = nil

    while true do
        local u334

        v332, u334 = v330(v331, v332)

        if v332 == nil then
            u334 = v333

            break
        end
        if u334:lower():find(_vehicle_name:lower()) then
            break
        end
    end

    if u334 then
        local u335 = _ReplicatedStorage2:FindFirstChild('RemoteFunction') or _ReplicatedStorage2:FindFirstChild('RemoteEvent')

        if u335 then
            pcall(function()
                u335:InvokeServer('SpawnVehicle', u334)
            end)
        end

        wait(0)

        local v336 = _Workspace2.ObjectSelection:FindFirstChild(_LocalPlayer14.Name .. "'s Vehicle") or _Workspace2.ObjectSelection:FindFirstChild(u334)

        if v336 and (v336.PrimaryPart and v336:FindFirstChild('DriveSeat')) then
            local v337 = _LocalPlayer14.Character.HumanoidRootPart.Position + Vector3.new(0, 3, 0)

            v336:SetPrimaryPartCFrame(CFrame.new(v337))
            wait(0.5)

            v336.DriveSeat.Disabled = false

            wait(0.5)
            v336.DriveSeat:Sit(_LocalPlayer14.Character.Humanoid)
        end
    else
        return
    end
end

local v339 = _GiveItems

_GiveItems.Button(v339, 'Spawn Vehicle', function()
    u338()
end)

local v340 = _GiveItems

_GiveItems.Button(v340, 'Give LazarBlade', function()
    workspace:WaitForChild('ObjectSelection'):WaitForChild('SilverKey'):WaitForChild('Nope'):WaitForChild('SilverKey'):WaitForChild('Event'):FireServer()

    local _Position3 = Game.Players.LocalPlayer.Character.HumanoidRootPart.Position

    tp(1737.68, 28.0761, 2135.13)
    wait(0.7)
    keypress(69)
    keyrelease(69)
    wait(0.7)
    tp(_Position3.X, _Position3.Y, _Position3.Z)
    wait(0.7)

    local v342 = {
        {
            Delay = 1.3,
            Text = '<Color=Yellow>Information<Color=/>\n\n<Color=White>Laserblade given.<Color=/>',
        },
    }

    game:GetService('ReplicatedStorage').Event:FireServer('Dialogue', v342)
end)

local v343 = _GiveItems

_GiveItems.Button(v343, 'Give Jetpack', function()
    game.Workspace.ObjectSelection.BossKey.Nope.BossKey.Event:FireServer()
    wait(0.1)

    local _Position4 = game.Players.LocalPlayer.Character.HumanoidRootPart.Position

    tp(-2182.93, 29.0114, -1550.92)
    wait(0.7)
    keypress(69)
    keyrelease(69)
    tp(_Position4.X, _Position4.Y, _Position4.Z)
    wait()

    local v345 = {
        {
            Delay = 1.3,
            Text = '<Color=Yellow>Information<Color=/>\n\n<Color=White>Jetpack given.<Color=/>',
        },
    }

    game:GetService('ReplicatedStorage').Event:FireServer('Dialogue', v345)
end)

local v346 = _GiveItems

_GiveItems.Button(v346, 'Give Deathray', function()
    tp(1015.17, 51074.3, 629.513)
    wait(1.5)
    game:GetService('ReplicatedStorage'):WaitForChild('Event'):FireServer(unpack({
        'Worthy',
        true,
    }))
    wait(1.5)
    keypress(69)
    keyrelease(69)
    wait(2)
    tp(1336.69, 25.548, 599.184)
    wait(1)
    keypress(69)
    keyrelease(69)

    local v347 = {
        {
            Delay = 3.1,
            Text = '<Color=Yellow>Information<Color=/>\n\n<Color=White>Try to get <Color=Red>deathray..<Color=White> but its buggy so its a low chance the this works for now, sorry<Color=/>',
        },
    }

    game:GetService('ReplicatedStorage').Event:FireServer('Dialogue', v347)
end)

local v348 = _GiveItems

_GiveItems.Button(v348, 'Give Key Card', function()
    local v349 = {
        'Pickpocket',
        game:GetService('Players').LocalPlayer,
    }

    game:GetService('ReplicatedStorage').Event:FireServer(unpack(v349))

    local v350 = {
        {
            Delay = 1.6,
            Text = '<Color=Yellow>Information<Color=/>\n\n<Color=White>Keycard given <Color=Red>(If its faild, try again).<Color=/>',
        },
    }

    game:GetService('ReplicatedStorage').Event:FireServer('Dialogue', v350)
end)

local v351 = _GiveItems

_GiveItems.Button(v351, 'Give Boss Keycard', function()
    game.Workspace.ObjectSelection.BossKey.Nope.BossKey.Event:FireServer()

    local v352 = {
        'Pickpocket',
        game:GetService('Players').LocalPlayer,
    }

    game:GetService('ReplicatedStorage').Event:FireServer(unpack(v352))

    local v353 = {
        {
            Delay = 1,
            Text = '<Color=Yellow>Information<Color=/>\n\n<Color=Red>Boss <Color=White>Keycard given.<Color=/>',
        },
    }

    game:GetService('ReplicatedStorage').Event:FireServer('Dialogue', v353)
end)

local v354 = _GiveItems

_GiveItems.Section(v354, '--- Guns ---')

local v355 = {
    'AK47',
    'Deagle',
    'Pistol',
    'Knife',
    'Bat',
    'Baton',
    'M4A1',
    'MP5',
    'RPG',
    'Shotgun',
    'TEC9',
    'AWP',
    'Spas',
    'Scar',
    'Sniper',
    'Grenade',
    'Machete',
}

function faltest()
    game.Players.LocalPlayer.Character.Head.CanCollide = false
    game.Players.LocalPlayer.Character.LowerTorso.CanCollide = false
    game.Players.LocalPlayer.Character.HumanoidRootPart.CanCollide = false
    game.Players.LocalPlayer.Character.UpperTorso.CanCollide = false

    game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(11)
end
function laftest()
    game.Players.LocalPlayer.Character.Head.CanCollide = true
    game.Players.LocalPlayer.Character.LowerTorso.CanCollide = true
    game.Players.LocalPlayer.Character.HumanoidRootPart.CanCollide = true
    game.Players.LocalPlayer.Character.UpperTorso.CanCollide = true

    game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(12)
end

if game.Players.LocalPlayer.PlayerGui.MainGUI:FindFirstChild('TeleportEffect') then
    game.Players.LocalPlayer.PlayerGui.MainGUI.TeleportEffect:Destroy()
end

function tp(p356, p357, p358)
    warn('teleporting...')
    game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(11)

    local _Core24 = workspace.Pyramid.Tele.Core2
    local _CFrame4 = _Core24.CFrame
    local _Magnitude6 = game.Players.LocalPlayer.Character.PrimaryPart.Position.Magnitude
    local v362 = tick()

    faltest()

    _Core24.CanCollide = false
    _Core24.Transparency = 1
    _Core24.CFrame = game.Players.LocalPlayer.Character.PrimaryPart.CFrame

    repeat
        game:GetService('RunService').Heartbeat:Wait()
    until _Magnitude6 ~= game.Players.LocalPlayer.Character.PrimaryPart.Position.Magnitude or tick() - v362 > 2

    local v363 = game:GetService('RunService').Heartbeat:Connect(function()
        game.Players.LocalPlayer.Character.PrimaryPart.CFrame = CFrame.new(p356, p357, p358)
    end)

    _Core24.CanCollide = true
    _Core24.Transparency = 0
    _Core24.CFrame = _CFrame4

    task.wait(0.7)
    v363:Disconnect()
    task.wait()

    if game.Players.LocalPlayer.Character:FindFirstChild('AntiTeleport') then
        task.wait(0.2)
        warn('Anti Teleport Found')
        task.wait(0.2)
        warn('Using Tween Method To Bypass')
        task.wait(0.2)
        warn('Tween Method Starting')

        local _TweenService5 = game:GetService('TweenService')
        local _LocalPlayer15 = game.Players.LocalPlayer
        local _HumanoidRootPart4 = (_LocalPlayer15.Character or _LocalPlayer15.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
        local u367 = Vector3.new(p356, p357, p358)
        local u368 = 800

        local function u371()
            game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(11)

            local v369 = (u367 - _HumanoidRootPart4.Position).Magnitude / u368

            print('Calculated Tween Duration: ' .. v369 .. ' seconds')

            local v370 = _TweenService5:Create(_HumanoidRootPart4, TweenInfo.new(v369, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0), {Position = u367})

            warn('Tween Created: ' .. tostring(v370))
            v370:Play()
            warn('Tween Playing...')
            v370.Completed:Wait()
            game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(12)

            if (_HumanoidRootPart4.Position - u367).Magnitude <= 0.1 then
                warn('Character reached the target position.')
            else
                warn("Character didn't reach the target position. Replaying the tween.")
                u371()
            end
        end

        u371()
    else
        task.wait(0.5)
        laftest()
        game.Players.LocalPlayer.Character:findFirstChildOfClass('Humanoid'):ChangeState(12)
    end
end

local v372 = _GiveItems

_GiveItems.Dropdown(v372, 'Select Weapon', {list = v355}, function(p373)
    if p373 == 'AK47' then
        local _Position5 = Game.Players.LocalPlayer.Character.HumanoidRootPart.Position

        tp(-1644.72, 43.0357, 708.7)
        wait(0.5)
        keypress(69)
        keyrelease(69)
        wait(0.5)
        tp(_Position5.X, _Position5.Y, _Position5.Z)
    elseif p373 == 'Deagle' then
        local _Position6 = Game.Players.LocalPlayer.Character.HumanoidRootPart.Position

        tp(-1647.06, 44.0235, 724.382)
        wait(0.5)
        keypress(69)
        keyrelease(69)
        wait(0.5)
        tp(_Position6.X, _Position6.Y, _Position6.Z)
    elseif p373 == 'Pistol' then
        local _Position7 = Game.Players.LocalPlayer.Character.HumanoidRootPart.Position

        tp(-1647.26, 44.0235, 724.516)
        wait(0.5)
        keypress(69)
        keyrelease(69)
        wait(0.5)
        tp(_Position7.X, _Position7.Y, _Position7.Z)
    elseif p373 == 'Knife' then
        local _Position8 = Game.Players.LocalPlayer.Character.HumanoidRootPart.Position

        tp(-1650.66, 43.2827, 714.737)
        wait(0.5)
        keypress(69)
        keyrelease(69)
        wait(0.5)
        tp(_Position8.X, _Position8.Y, _Position8.Z)
    elseif p373 == 'Bat' then
        local _Position9 = Game.Players.LocalPlayer.Character.HumanoidRootPart.Position

        tp(-1648.81, 44.4065, 722.494)
        wait(0.5)
        keypress(69)
        keyrelease(69)
        wait(0.5)
        tp(_Position9.X, _Position9.Y, _Position9.Z)
    elseif p373 == 'Baton' then
        local _Position10 = Game.Players.LocalPlayer.Character.HumanoidRootPart.Position

        tp(-1650.17, 43.7765, 717.57)
        wait(0.5)
        keypress(69)
        keyrelease(69)
        wait(0.5)
        tp(_Position10.X, _Position10.Y, _Position10.Z)
    elseif p373 == 'M4A1' then
        local _Position11 = Game.Players.LocalPlayer.Character.HumanoidRootPart.Position

        tp(-1644.69, 42.7877, 713.726)
        wait(0.5)
        keypress(69)
        keyrelease(69)
        wait(0.5)
        tp(_Position11.X, _Position11.Y, _Position11.Z)
    elseif p373 == 'MP5' then
        local _Position12 = Game.Players.LocalPlayer.Character.HumanoidRootPart.Position

        tp(-1646.79, 44.0235, 717.773)
        wait(0.5)
        keypress(69)
        keyrelease(69)
        wait(0.5)
        tp(_Position12.X, _Position12.Y, _Position12.Z)
    elseif p373 == 'RPG' then
        local _Position13 = Game.Players.LocalPlayer.Character.HumanoidRootPart.Position

        tp(-1650.09, 43.2827, 703.605)
        wait(0.5)
        keypress(69)
        keyrelease(69)
        wait(0.5)
        tp(_Position13.X, _Position13.Y, _Position13.Z)
    elseif p373 == 'Shotgun' then
        local _Position14 = Game.Players.LocalPlayer.Character.HumanoidRootPart.Position

        tp(-1650.61, 43.2827, 709.007)
        wait(0.5)
        keypress(69)
        keyrelease(69)
        wait(0.5)
        tp(_Position14.X, _Position14.Y, _Position14.Z)
    elseif p373 == 'TEC9' then
        local _Position15 = Game.Players.LocalPlayer.Character.HumanoidRootPart.Position

        tp(-1646.99, 44.0235, 721.934)
        wait(0.5)
        keypress(69)
        keyrelease(69)
        wait(0.5)
        tp(_Position15.X, _Position15.Y, _Position15.Z)
    elseif p373 == 'AWP' then
        local _Position16 = Game.Players.LocalPlayer.Character.HumanoidRootPart.Position

        tp(-1645.1, 43.2827, 703.399)
        wait(0.5)
        keypress(69)
        keyrelease(69)
        wait(0.5)
        tp(_Position16.X, _Position16.Y, _Position16.Z)
    elseif p373 == 'Spas' then
        local _Position17 = Game.Players.LocalPlayer.Character.HumanoidRootPart.Position

        tp(-1651.32, 43.2827, 726.381)
        wait(0.5)
        keypress(69)
        keyrelease(69)
        wait(0.5)
        tp(_Position17.X, _Position17.Y, _Position17.Z)
    elseif p373 == 'Scar' then
        local _Position18 = Game.Players.LocalPlayer.Character.HumanoidRootPart.Position

        tp(-1645.05, 43.5296, 696.576)
        wait(0.5)
        keypress(69)
        keyrelease(69)
        wait(0.5)
        tp(_Position18.X, _Position18.Y, _Position18.Z)
    elseif p373 == 'Sniper' then
        local _Position19 = Game.Players.LocalPlayer.Character.HumanoidRootPart.Position

        tp(-1650.5, 43.0357, 696.558)
        wait(0.5)
        keypress(69)
        keyrelease(69)
        wait(0.5)
        tp(_Position19.X, _Position19.Y, _Position19.Z)
    elseif p373 == 'Grenade' then
        local _Position20 = Game.Players.LocalPlayer.Character.HumanoidRootPart.Position

        tp(-1651.85, 42.7888, 712.534)
        wait(0.5)
        keypress(69)
        keyrelease(69)
        wait(0.5)
        tp(_Position20.X, _Position20.Y, _Position20.Z)
    end
end)

local v390 = _GiveItems

_GiveItems.Section(v390, '--- Give Villain ability ---')

local function u394(p391)
    local v392 = game:GetService('Workspace'):FindFirstChild(game.Players.LocalPlayer.Name)

    if v392 then
        local _SuperPower = v392:FindFirstChild('SuperPower')

        if not _SuperPower then
            _SuperPower = Instance.new('StringValue')
            _SuperPower.Name = 'SuperPower'
            _SuperPower.Parent = v392
        end

        _SuperPower.Value = p391
    end
end

local v395 = _GiveItems

_GiveItems.Button(v395, 'Shadow', function()
    u394('Shadow')
end)

local v396 = _GiveItems

_GiveItems.Button(v396, 'TheFlash', function()
    u394('TheFlash')
end)

local v397 = _GiveItems

_GiveItems.Button(v397, 'Chill', function()
    u394('Chill')
end)

local v398 = _GiveItems

_GiveItems.Button(v398, 'Tesla', function()
    u394('Tesla')
end)

local v399 = _GiveItems

_GiveItems.Section(v399, '--- Dog fun ---')

local v400 = _GiveItems

_GiveItems.Button(v400, 'Adopt dog', function()
    workspace:WaitForChild('ObjectSelection'):WaitForChild('DogHouse'):WaitForChild('DogHouse'):WaitForChild('DogHouse'):WaitForChild('Event'):FireServer()
    wait()

    local v401 = {
        {
            Delay = 1,
            Text = '<Color=Yellow>Information<Color=/>\n\n<Color=White>Dog <Color=White> given.<Color=/>',
        },
    }

    game:GetService('ReplicatedStorage').Event:FireServer('Dialogue', v401)
end)

local _LocalPlayer16 = game:GetService('Players').LocalPlayer
local _ReplicatedStorage3 = game:GetService('ReplicatedStorage')
local u404 = false
local u405 = nil

local function u407()
    if u404 then
        local v406 = {
            'ThrowTreat',
            _LocalPlayer16.Character.HumanoidRootPart.Position,
        }

        _ReplicatedStorage3:WaitForChild('Event'):FireServer(unpack(v406))
    end
end
local function u409(p408)
    u404 = p408

    if p408 then
        u405 = game:GetService('RunService').RenderStepped:Connect(function()
            u407()
        end)
    elseif u405 then
        u405:Disconnect()

        u405 = nil
    end
end

local v410 = _GiveItems

_GiveItems.Toggle(v410, 'Throw Treat [Toggle]', {
    flag = 'throw_treat',
}, function(p411)
    u409(p411)

    local v412 = {
        {
            Delay = 1,
            Text = '<Color=Yellow>Information<Color=/>\n\n<Color=White>Hold the Treat to spamm it.<Color=/>',
        },
    }

    game:GetService('ReplicatedStorage').Event:FireServer('Dialogue', v412)
end)

local _Modifications = u13:CreateWindow('Modifications \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')

_Modifications:Section('--- Gun Mods ---')
_Modifications:Button('10x Bullets (Multi)', function()
    local _Backpack = game.Players.LocalPlayer.Backpack
    local v415, v416, v417 = pairs(_Backpack:GetChildren())

    while true do
        local v418

        v417, v418 = v415(v416, v417)

        if v417 == nil then
            break
        end
        if v418:FindFirstChild('RifleScript') then
            local _RifleScript = v418.RifleScript

            for _ = 1, 10 do
                _RifleScript:Clone().Parent = v418
            end
        elseif v418:FindFirstChild('PistolScript') then
            local _PistolScript = v418.PistolScript

            for _ = 1, 10 do
                _PistolScript:Clone().Parent = v418
            end
        elseif v418:FindFirstChild('ShotgunScript') then
            local _ShotgunScript = v418.ShotgunScript

            for _ = 1, 10 do
                _ShotgunScript:Clone().Parent = v418
            end
        end
    end
end)
_Modifications:Button('Super Guns (fix soon)', function()
    local function v437(p422, p423)
        local u424 = nil

        local function v425()
            setupvalue(u424, 2, math.huge)
            setupvalue(u424, 3, math.huge)

            return true
        end
        local function u428(p426)
            while wait() do
                local v427 = debug.getupvalues(p426)

                if type(v427[3]) == 'boolean' then
                    setupvalue(p426, 3, false)
                end
            end
        end

        local v432 = (function()
            local _Character5 = game.Players.LocalPlayer.Character
            local _Backpack2 = game.Players.LocalPlayer.Backpack
            local v431 = _Character5:FindFirstChild(p422) or _Backpack2:FindFirstChild(p422)

            return v431 and v431:FindFirstChild(p423) or 'NO_SCRIPT_FOUND'
        end)()

        if v432 == 'NO_SCRIPT_FOUND' then
            warn(p422 .. ' not found!')
        else
            local v433, v434, v435 = pairs(getgc(true))

            while true do
                local u436

                v435, u436 = v433(v434, v435)

                if v435 == nil then
                    break
                end
                if type(u436) == 'function' and getfenv(u436).script == v432 then
                    if getinfo(u436).name == 'Reload' then
                        local _ = u436

                        hookfunction(u436, v425)
                    end
                    if type(debug.getupvalues(u436)[3]) == 'boolean' then
                        task.spawn(function()
                            u428(u436)
                        end)
                    end
                end
            end
        end
    end

    v437('RPG', 'RifleScript')
    v437('Tazer', 'TazerScript')
    v437('Shotgun', 'ShotgunScript')
    v437('Sniper', 'RifleScript')
    v437('SPAS', 'ShotgunScript')
    v437('AWP', 'RifleScript')
end)
_Modifications:Section('--- Melee Mods ---')
_Modifications:Button('10x Melee (Multi)', function()
    local _Backpack3 = game.Players.LocalPlayer.Backpack
    local v439, v440, v441 = pairs(_Backpack3:GetChildren())

    while true do
        local v442

        v441, v442 = v439(v440, v441)

        if v441 == nil then
            break
        end
        if v442:FindFirstChild('MeleeScript') then
            local _MeleeScript = v442.MeleeScript

            for _ = 1, 10 do
                _MeleeScript:Clone().Parent = v442
            end
        end
    end
end)
_Modifications:Button('Grenade Nuke (Multi)', function()
    local _Backpack4 = game.Players.LocalPlayer.Backpack
    local v445, v446, v447 = pairs(_Backpack4:GetChildren())

    while true do
        local v448

        v447, v448 = v445(v446, v447)

        if v447 == nil then
            break
        end
        if v448:FindFirstChild('GrenadeScript') then
            local _GrenadeScript = v448.GrenadeScript

            for _ = 1, 10 do
                _GrenadeScript:Clone().Parent = v448
            end
        end
    end
end)
_Modifications:Button('Tear Gas Nuke (Multi)', function()
    local _Backpack5 = game.Players.LocalPlayer.Backpack
    local v451, v452, v453 = pairs(_Backpack5:GetChildren())

    while true do
        local v454

        v453, v454 = v451(v452, v453)

        if v453 == nil then
            break
        end
        if v454:FindFirstChild('GrenadeScript') then
            local _GrenadeScript2 = v454.GrenadeScript

            for _ = 1, 10 do
                _GrenadeScript2:Clone().Parent = v454
            end
        end
    end
end)
_Modifications:Section('--- Heroes/Villains Mods ---')
_Modifications:Button('10x Hero (Multi)', function()
    local _Backpack6 = game.Players.LocalPlayer.Backpack
    local v457, v458, v459 = pairs(_Backpack6:GetChildren())

    while true do
        local v460

        v459, v460 = v457(v458, v459)

        if v459 == nil then
            break
        end
        if v460:FindFirstChild('PowerScript') then
            local _PowerScript = v460.PowerScript

            for _ = 1, 10 do
                _PowerScript:Clone().Parent = v460
            end
        end
    end
end)
_Modifications:Button('10x Villain (Multi)', function()
    local _Backpack7 = game.Players.LocalPlayer.Backpack
    local v463, v464, v465 = pairs(_Backpack7:GetChildren())

    while true do
        local v466

        v465, v466 = v463(v464, v465)

        if v465 == nil then
            break
        end
        if v466:FindFirstChild('PowerScript') then
            local _PowerScript2 = v466.PowerScript

            for _ = 1, 10 do
                _PowerScript2:Clone().Parent = v466
            end
        end
    end
end)
_Modifications:Section('--- Vehicle Mods ---')
_Modifications:Button('Super Car', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/AdminEvilDRagon/carmod/refs/heads/main/cmd', true))()
    wait()

    local v468 = {
        {
            Delay = 1.1,
            Text = '<Color=Yellow>Information<Color=/>\n\n<Color=White>Jump out and go back into your car.<Color=/>',
        },
    }

    game:GetService('ReplicatedStorage').Event:FireServer('Dialogue', v468)
end)
_Modifications:Button('Super Flyer', function()
    function ModifyCar()
        local v469 = game.Workspace:FindFirstChild('ObjectSelection'):FindFirstChild(game.Players.LocalPlayer.Name .. "'s Vehicle")

        if v469 and v469:FindFirstChild('Settings') then
            local v470 = require(v469:FindFirstChild('Settings'))

            v470.Bounce = 100
            v470.Height = 3.5
            v470.Suspension = 15
            v470.TurnSpeed = 1.7
            v470.Sway = 15
            v470.Torque = 7
            v470.MaxSpeed = 750
            v470.BrakeForce = 0.2
            v470.SpeedDecay = 0.75
            v470.Boost = true
            v470.BoostParticles = 'LeftRight'
            v470.Drift = true
            v470.VelLerp = 0.1
            v470.RotLerp = 0.075
            v470.DriftVelLerp = 0.05
            v470.DriftRotLerp = 0.1
            v470.Missiles = true
            v470.MissileCooldown = 0
            v470.MissileLock = 1
            v470.MissileTargetLock = 600
            v470.HideCharacter = true
            v470.CameraOffset = 26
        end
    end

    game.Workspace.ObjectSelection.ChildAdded:Connect(function(p471)
        if p471.Name == game.Players.LocalPlayer.Name .. "'s Vehicle" then
            ModifyCar()
        end
    end)
    ModifyCar()
    wait()

    local v472 = {
        {
            Delay = 1.1,
            Text = '<Color=Yellow>Information<Color=/>\n\n<Color=White>Jump out and go back into your car.<Color=/>',
        },
    }

    game:GetService('ReplicatedStorage').Event:FireServer('Dialogue', v472)
end)
_Modifications:Button('Super Tank', function()
    game:GetService('UserInputService').InputBegan:Connect(function(p473)
        local v474 = p473.KeyCode == Enum.KeyCode.F and game.Players.LocalPlayer.Character.Humanoid.SeatPart

        if v474 and (v474.Parent:FindFirstChild('Body') and v474.Parent:FindFirstChild('Body'):FindFirstChild('Tip')) then
            local _Parent = v474.Parent

            require(game.ReplicatedStorage:WaitForChild('Modules'):WaitForChild('WeaponCore')).ShootTank(game.Players.LocalPlayer.Character, game.Players.LocalPlayer.Character, _Parent:WaitForChild('Body'), _Parent:WaitForChild('Body').Tip.CFrame)
        end
    end)
    wait()

    local v476 = {
        {
            Delay = 1.1,
            Text = '<Color=Yellow>Information<Color=/>\n\n<Color=White>Your tank is now super OP, enjoy.<Color=/>',
        },
    }

    game:GetService('ReplicatedStorage').Event:FireServer('Dialogue', v476)
end)

local u477 = false

_Modifications:Button('Toggle Hover Mode', function()
    local v478 = workspace:FindFirstChild('ObjectSelection'):FindFirstChild(game.Players.LocalPlayer.Name .. "'s Vehicle")

    if v478 and v478:FindFirstChild('CarChassis') and v478.CarChassis:FindFirstChild('HoverMode') then
        u477 = not u477
        v478.CarChassis.HoverMode.Value = u477
    end
end)
_Modifications:Button('Inf Nitro', function()
    _G.B = true

    local u479 = nil

    while _G.B == true do
        task.wait()
        pcall(function()
            local function v485()
                local v480, v481, v482 = pairs(workspace.City:GetDescendants())
                local v483 = nil

                while true do
                    local v484

                    v482, v484 = v480(v481, v482)

                    if v482 == nil then
                        break
                    end
                    if v484.Name == 'RefillGas' and v484:findFirstChild('Trigger') then
                        v484.ModelStreamingMode = 'Persistent'
                        v483 = v484
                    end
                end

                return v483
            end

            if u479 == nil then
                print(v485())

                u479 = v485().Trigger
            end

            firetouchinterest(game:GetService('Workspace').ObjectSelection[game.Players.LocalPlayer.Character.Name .. "'s Vehicle"].PrimaryPart, u479, 0)
            firetouchinterest(game:GetService('Workspace').ObjectSelection[game.Players.LocalPlayer.Character.Name .. "'s Vehicle"].PrimaryPart, u479, 1)
        end)
    end
end)
_Modifications:Toggle('Stealth Mode', {
    flag = 'stealth_mode',
}, function(p486)
    game:GetService('ReplicatedStorage').Event:FireServer('StealthMode', p486)
end)

local function u487()
    game:GetService('ReplicatedStorage').Event:FireServer('DropBomb')
end

game:GetService('UserInputService').InputBegan:Connect(function(p488, p489)
    if p488.KeyCode == Enum.KeyCode.G and not p489 then
        u487()
    end
end)
_Modifications:Box('Set Suspension', {
    flag = 'set_suspension',
}, function(p490)
    local v491 = tonumber(p490)

    if v491 then
        local v492 = workspace:FindFirstChild('ObjectSelection'):FindFirstChild(game.Players.LocalPlayer.Name .. "'s Vehicle")

        if v492 and v492:FindFirstChild('CarChassis') and v492.CarChassis:FindFirstChild('Suspension') then
            v492.CarChassis.Suspension.Value = v491
        end
    end
end)
_Modifications:Section('--- Parachute player FE ---')
_Modifications:Button('Parachute All Players', function()
    local _Players4 = game:GetService('Players')
    local v494, v495, v496 = pairs(_Players4:GetPlayers())

    while true do
        local v497

        v496, v497 = v494(v495, v496)

        if v496 == nil then
            break
        end
        if v497.Character and v497.Character:FindFirstChild('Parachute') then
            local v498 = {
                'Glider',
                v497.Character.Parachute.Handle,
                0,
            }

            game:GetService('ReplicatedStorage'):WaitForChild('Event'):FireServer(unpack(v498))
        end
    end
end)
_Modifications:Button('Unparachute All Players', function()
    local _Players5 = game:GetService('Players')
    local v500, v501, v502 = pairs(_Players5:GetPlayers())

    while true do
        local v503

        v502, v503 = v500(v501, v502)

        if v502 == nil then
            break
        end
        if v503.Character and v503.Character:FindFirstChild('Parachute') then
            local v504 = {
                'Glider',
                v503.Character.Parachute.Handle,
                1,
            }

            game:GetService('ReplicatedStorage'):WaitForChild('Event'):FireServer(unpack(v504))
        end
    end
end)

local _Fun = u13:CreateWindow('Fun \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')
local v506 = _Fun

_Fun.Section(v506, '--- Kill Players ---')

local v507 = _Fun

_Fun.Box(v507, 'Player Name', {
    flag = 'kill_player',
})

local v508 = _Fun

_Fun.Button(v508, 'Kill Player', function()
    local _kill_player = _Fun.flags.kill_player
    local v510, v511, v512 = pairs(game.Players:GetPlayers())
    local v513 = nil

    while true do
        local u514

        v512, u514 = v510(v511, v512)

        if v512 == nil then
            u514 = v513

            break
        end
        if u514.Name:lower():sub(1, #_kill_player) == _kill_player:lower() then
            break
        end
    end

    if u514 and u514.Character and u514.Character:FindFirstChild('HumanoidRootPart') then
        local _CFrame5 = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame;

        (function(p516)
            local _Core25 = game.Workspace.Pyramid.Tele.Core2

            _Core25.CanCollide = false
            _Core25.Transparency = 1
            _Core25.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame

            task.wait()

            _Core25.CFrame = CFrame.new(1231.14185, 51051.2344, 318.096191)
            _Core25.Transparency = 0
            _Core25.CanCollide = true

            task.wait()

            for _ = 1, 45 do
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = p516

                task.wait()

                for _ = 1, 5 do
                    local v518 = {
                        'Punch',
                        u514.Character.Humanoid,
                    }

                    game:GetService('ReplicatedStorage').Event:FireServer(unpack(v518))
                end
            end
        end)(u514.Character.HumanoidRootPart.CFrame)
        wait(0.35)

        for _ = 1, 100 do
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = _CFrame5
        end
    end
end)

local v519 = _Fun

_Fun.Button(v519, 'Loop Kill Player/s', function()
    loopKillEnabled = true
    loopKillConnection = game:GetService('RunService').Stepped:Connect(function()
        if loopKillEnabled then
            local _kill_player2 = _Fun.flags.kill_player
            local v521, v522, v523 = pairs(game.Players:GetPlayers())
            local v524 = nil

            while true do
                local v525

                v523, v525 = v521(v522, v523)

                if v523 == nil then
                    v525 = v524

                    break
                end
                if v525.Name:lower():sub(1, #_kill_player2) == _kill_player2:lower() then
                    break
                end
            end

            if v525 and v525.Character and v525.Character:FindFirstChild('HumanoidRootPart') then
                local _ = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
                local u526 = 1100

                function wick(...)
                    workspace.Gravity = 20

                    local _LocalPlayer17 = game.Players.LocalPlayer
                    local v528 = {...}

                    if typeof(v528[1]) ~= 'number' or not (v528[2] and v528[3]) then
                        if typeof(v528[1]) ~= 'Vector3' then
                            if typeof(v528[1]) == 'CFrame' then
                                v528 = v528[1].Position
                            end
                        else
                            v528 = v528[1]
                        end
                    else
                        v528 = Vector3.new(v528[1], v528[2], v528[3])
                    end

                    local _Magnitude7 = (_LocalPlayer17.Character.HumanoidRootPart.Position - v528).Magnitude

                    game:GetService('TweenService'):Create(_LocalPlayer17.Character.HumanoidRootPart, TweenInfo.new(_Magnitude7 / u526, Enum.EasingStyle.Linear), {
                        CFrame = CFrame.new(v528),
                    }):Play()
                end

                wick(v525.Character.HumanoidRootPart.CFrame)

                local v530 = {
                    'Punch',
                    v525.Character.Humanoid,
                }

                for _ = 1, 5 do
                    game:GetService('ReplicatedStorage').Event:FireServer(unpack(v530))
                end

                wait(0.2)
            end
        end
    end)
end)

local v531 = _Fun

_Fun.Button(v531, 'Stop Loop Killing', function()
    workspace.Gravity = 192
    loopKillEnabled = false

    if loopKillConnection then
        loopKillConnection:Disconnect()

        loopKillConnection = nil
    end
end)

local v532 = _Fun

_Fun.Section(v532, '--- Car Radio ---')

local v533 = _Fun

_Fun.Box(v533, 'Sound ID', {
    flag = 'sound_id',
})

local v534 = _Fun

_Fun.Box(v534, 'Volume (Max: 10)', {
    flag = 'volume',
})

local v535 = _Fun

_Fun.Box(v535, 'Pitch', {
    flag = 'pitch',
})

local _Sound = Instance.new('Sound', game.Players.LocalPlayer:WaitForChild('PlayerGui'))

_Sound.Name = 'RadioSound'
_Sound.Looped = true

local v537 = _Fun

_Fun.Button(v537, 'Play Music', function()
    local v538 = tonumber(_Fun.flags.sound_id) or 6696469190
    local v539 = tonumber(_Fun.flags.volume) or 5
    local v540 = tonumber(_Fun.flags.pitch) or 1

    _Sound.SoundId = 'rbxassetid://' .. v538
    _Sound.Volume = math.clamp(v539, 0, 10)
    _Sound.PlaybackSpeed = v540

    _Sound:Play()
end)

local v541 = _Fun

_Fun.Button(v541, 'Stop Music', function()
    if _Sound.IsPlaying then
        _Sound:Stop()
    end
end)

function spawnbuzzard()
    u14:Notify({
        Title = 'Mad-Lads V6 Revamp',
        Description = 'If Buzzard Didnt Spawn Then ReToggle in 5 Seconds',
    }, {
        OutlineColor = Color3.fromRGB(80, 80, 80),
        Time = 3.5,
        Type = 'image',
    }, {
        Image = 'rbxassetid://17328930447',
        ImageColor = Color3.fromRGB(255, 84, 84),
    })

    if game:GetService('Workspace').ObjectSelection:FindFirstChild('Buzzard') then
        local _ = game:GetService('Players').LocalPlayer.Character.HumanoidRootPart.CFrame
        local _Buzzard = game:GetService('Workspace').ObjectSelection.Buzzard
        local _ = _Buzzard.PrimaryPart.CFrame * CFrame.new(0, 5, 20)

        _Buzzard:SetPrimaryPartCFrame(game:GetService('Players').LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 5, 5))
        task.wait()
        _Buzzard.DriveSeat:Sit(game:GetService('Players').LocalPlayer.Character.Humanoid)
        task.wait()
    end

    task.wait(0.2)
end

local v543 = _Fun

_Fun.Section(v543, '--- Select team ---')

local v544 = _Fun

_Fun.Button(v544, 'prisoner', function()
    game:GetService('ReplicatedStorage').RemoteFunction:InvokeServer('SetTeam', 'Prisoners')
end)

local v545 = _Fun

_Fun.Button(v545, 'Police', function()
    game:GetService('ReplicatedStorage').RemoteFunction:InvokeServer('SetTeam', 'Police')
end)

local v546 = _Fun

_Fun.Button(v546, 'Heroes', function()
    game:GetService('ReplicatedStorage').RemoteFunction:InvokeServer('SetTeam', 'Heroes')
end)

local _UserInputService4 = game:GetService('UserInputService')
local u548 = true

local function u549()
    u548 = not u548

    u13:SetVisibility(u548)
end

_UserInputService4.InputBegan:Connect(function(p550)
    if p550.KeyCode == Enum.KeyCode.LeftControl then
        u549()
    end
end)

local v551 = _Fun

_Fun.Section(v551, '--- Kill Player (Vehicle) ---')

local u552 = false
local u553 = false
local u554 = false
local u555 = false

local function u563(p556)
    local _Players6 = game:GetService('Players')

    if _G.Vehiclea then
        local v558, v559, v560 = pairs(_Players6:GetPlayers())

        while true do
            local v561

            v560, v561 = v558(v559, v560)

            if v560 == nil then
                break
            end
            if v561.Team and (v561.Team.Name == p556 and v561.Name ~= game.Players.LocalPlayer.Name) then
                local _Position21 = v561.Character.HumanoidRootPart.Position

                game:GetService('ReplicatedStorage').Event:FireServer('BM', _Position21)
            end
        end
    else
        game.StarterGui:SetCore('SendNotification', {
            Title = 'Error',
            Text = 'You need to sit in a vehicle with missiles on it',
            Duration = 5,
        })
    end
end

local v564 = _Fun

_Fun.Toggle(v564, 'Kill Criminals', {
    flag = 'kill_criminals',
}, function(p565)
    spawnbuzzard()
    task.wait(0.5)

    u552 = p565
end)

local v566 = _Fun

_Fun.Toggle(v566, 'Kill Police', {
    flag = 'kill_police',
}, function(p567)
    spawnbuzzard()
    task.wait(0.5)

    u553 = p567
end)

local v568 = _Fun

_Fun.Toggle(v568, 'Kill Heroes', {
    flag = 'kill_heroes',
}, function(p569)
    spawnbuzzard()
    task.wait(0.5)

    u554 = p569
end)

local v570 = _Fun

_Fun.Toggle(v570, 'Kill Villains', {
    flag = 'kill_villains',
}, function(p571)
    spawnbuzzard()
    task.wait(0.5)

    u555 = p571
end)
game:GetService('RunService').Stepped:Connect(function()
    if u552 then
        u563('Criminals')
    end
    if u553 then
        u563('Police')
    end
    if u554 then
        u563('Heroes')
    end
    if u555 then
        u563('Villains')
    end
end)
