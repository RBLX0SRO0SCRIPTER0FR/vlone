
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'Zynex',
    Text = 'Working For Mobile and PC Executor',
    Duration = 8,
})
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'Modify By:',
    Text = 'Zynex',
    Icon = '',
    Duration = 8,
})

local u1 = {
    fly = false,
    flyspeed = 50,
}
local u2 = nil
local u3 = nil
local u4 = nil
local u5 = nil
local u6 = nil
local u7 = nil
local _LocalPlayer = game.Players.LocalPlayer
local u9 = {
    W = false,
    S = false,
    A = false,
    D = false,
    Moving = false,
}

local function u20()
    if _LocalPlayer.Character and (_LocalPlayer.Character.Head and not u7) then
        u2 = _LocalPlayer.Character
        u3 = u2.Humanoid
        u3.PlatformStand = true
        u6 = workspace:WaitForChild('Camera')
        u4 = Instance.new('BodyVelocity')
        u5 = Instance.new('BodyAngularVelocity')

        local v10 = u4
        local v11 = u4
        local v12 = u4
        local v13 = Vector3.new(0, 0, 0)
        local v14 = Vector3.new(10000, 10000, 10000)

        v12.P = 1000
        v11.MaxForce = v14
        v10.Velocity = v13

        local v15 = u5
        local v16 = u5
        local v17 = u5
        local v18 = Vector3.new(0, 0, 0)
        local v19 = Vector3.new(10000, 10000, 10000)

        v17.P = 1000
        v16.MaxTorque = v19
        v15.AngularVelocity = v18
        u4.Parent = u2.Head
        u5.Parent = u2.Head
        u7 = true

        u3.Died:connect(function()
            u7 = false
        end)
    end
end
local function u21()
    if _LocalPlayer.Character and u7 then
        u3.PlatformStand = false

        u4:Destroy()
        u5:Destroy()

        u7 = false
    end
end

game:GetService('UserInputService').InputBegan:connect(function(p22, p23)
    if not p23 then
        local v24, v25, v26 = pairs(u9)

        while true do
            local v27

            v26, v27 = v24(v25, v26)

            if v26 == nil then
                break
            end
            if v26 ~= 'Moving' and p22.KeyCode == Enum.KeyCode[v26] then
                u9[v26] = true
                u9.Moving = true
            end
        end
    end
end)
game:GetService('UserInputService').InputEnded:connect(function(p28, p29)
    if not p29 then
        local v30, v31, v32 = pairs(u9)
        local v33 = false

        while true do
            local v34

            v32, v34 = v30(v31, v32)

            if v32 == nil then
                break
            end
            if v32 ~= 'Moving' then
                if p28.KeyCode == Enum.KeyCode[v32] then
                    u9[v32] = false
                end
                if u9[v32] then
                    v33 = true
                end
            end
        end

        u9.Moving = v33
    end
end)

local function u36(p35)
    return p35 * (u1.flyspeed / p35.Magnitude)
end

game:GetService('RunService').Heartbeat:connect(function(p37)
    if u7 and (u2 and u2.PrimaryPart) then
        local _Position = u2.PrimaryPart.Position
        local _CFrame = u6.CFrame
        local v40, v41, v42 = _CFrame:toEulerAnglesXYZ()

        u2:SetPrimaryPartCFrame(CFrame.new(_Position.x, _Position.y, _Position.z) * CFrame.Angles(v40, v41, v42))

        if u9.Moving then
            local v43 = Vector3.new()

            if u9.W then
                v43 = v43 + u36(_CFrame.lookVector)
            end
            if u9.S then
                v43 = v43 - u36(_CFrame.lookVector)
            end
            if u9.A then
                v43 = v43 - u36(_CFrame.rightVector)
            end
            if u9.D then
                v43 = v43 + u36(_CFrame.rightVector)
            end

            u2:TranslateBy(v43 * p37)
        end
    end
end)

local u44 = loadstring(game:HttpGet('https://raw.githubusercontent.com/bitef4/Recode/main/UI/Kavo_1.lua'))()
local _ZynexArsenalv16 = u44.CreateLib('Zynex | Arsenal | v1.6 ', 'BlueTheme')
local _Main = _ZynexArsenalv16:NewTab('Main')
local v47 = _Main:NewSection('Welcome To Zynex | ' .. game.Players.LocalPlayer.Name)
local _HitboxSettings = _Main:NewSection('> Hitbox Settings <')
local u49 = false
local u50 = false
local u51 = {}
local u52 = 21
local u53 = 6
local u54 = 'FFA'
local u55 = {
    'UpperTorso',
    'Head',
    'HumanoidRootPart',
}
local _Players = game:GetService('Players')
local _LocalPlayer2 = _Players.LocalPlayer
local _ScreenGui = Instance.new('ScreenGui', _LocalPlayer2.PlayerGui)
local _TextLabel = Instance.new('TextLabel', _ScreenGui)

_TextLabel.Size = UDim2.new(0, 200, 0, 50)
_TextLabel.TextSize = 16
_TextLabel.Position = UDim2.new(0.5, -150, 0, 0)
_TextLabel.Text = 'Warning: There may be a bug that causes collisions.'
_TextLabel.TextColor3 = Color3.new(1, 0, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Visible = false

local function u62(p60, p61)
    if not u51[p60] then
        u51[p60] = {}
    end
    if not u51[p60][p61.Name] then
        u51[p60][p61.Name] = {
            CanCollide = p61.CanCollide,
            Transparency = p61.Transparency,
            Size = p61.Size,
        }
    end
end
local function u69(p63)
    if u51[p63] then
        local v64, v65, v66 = pairs(u51[p63])

        while true do
            local v67

            v66, v67 = v64(v65, v66)

            if v66 == nil then
                break
            end

            local _Character = p63.Character

            if _Character then
                _Character = p63.Character:FindFirstChild(v66)
            end
            if _Character and _Character:IsA('BasePart') then
                _Character.CanCollide = v67.CanCollide
                _Character.Transparency = v67.Transparency
                _Character.Size = v67.Size
            end
        end
    end
end
local function u77(p70, p71)
    if not p70.Character then
        return nil
    end

    local v72 = p70.Character:GetChildren()
    local v73, v74, v75 = ipairs(v72)

    while true do
        local v76

        v75, v76 = v73(v74, v75)

        if v75 == nil then
            break
        end
        if v76:IsA('BasePart') and v76.Name:lower():match(p71:lower()) then
            return v76
        end
    end

    return nil
end
local function u84(p78)
    local v79, v80, v81 = ipairs(u55)

    while true do
        local v82

        v81, v82 = v79(v80, v81)

        if v81 == nil then
            break
        end

        local _Character2 = p78.Character

        if _Character2 then
            _Character2 = p78.Character:FindFirstChild(v82) or u77(p78, v82)
        end
        if _Character2 and _Character2:IsA('BasePart') then
            u62(p78, _Character2)

            _Character2.CanCollide = not u50
            _Character2.Transparency = u53 / 10
            _Character2.Size = Vector3.new(u52, u52, u52)
        end
    end
end
local function u86(p85)
    return (u54 == 'FFA' or u54 == 'Everyone') and true or _LocalPlayer2.Team ~= p85.Team
end
local function u88(p87)
    return u86(p87)
end
local function u94()
    local v89 = _Players
    local v90, v91, v92 = ipairs(v89:GetPlayers())

    while true do
        local v93

        v92, v93 = v90(v91, v92)

        if v92 == nil then
            break
        end
        if v93 ~= _LocalPlayer2 and v93.Character and v93.Character:FindFirstChild('HumanoidRootPart') then
            if u88(v93) then
                u84(v93)
            else
                u69(v93)
            end
        end
    end
end
local function u95(_)
    task.wait(0.1)

    if u49 then
        u94()
    end
end
local function v97(p96)
    p96.CharacterAdded:Connect(u95)
    p96.CharacterRemoving:Connect(function()
        u69(p96)

        u51[p96] = nil
    end)
end
local function u102()
    local v98, v99, v100 = pairs(u51)

    while true do
        local v101

        v100, v101 = v98(v99, v100)

        if v100 == nil then
            break
        end
        if not (v100.Parent and v100.Character and v100.Character:IsDescendantOf(game)) then
            u69(v100)

            u51[v100] = nil
        end
    end
end

_Players.PlayerAdded:Connect(v97)

local v103 = _Players
local v104, v105, v106 = ipairs(_Players.GetPlayers(v103))
local u107 = u51
local u108 = _Players
local u109 = u94
local u110 = u50
local u111 = u54
local u112 = u53
local u113 = u1
local u114 = u52
local u115 = u69
local u116 = u49

while true do
    local v117

    v106, v117 = v104(v105, v106)

    if v106 == nil then
        break
    end

    v97(v117)
end

_HitboxSettings:NewButton('[CLICK THIS FIRST] Enable Hitbox', '?', function()
    coroutine.wrap(function()
        while true do
            if u116 then
                u109()
                u102()
            end

            task.wait(0.1)
        end
    end)()
end)
_HitboxSettings:NewToggle('Enable Hitbox', '?', function(p118)
    u116 = p118

    if p118 then
        u109()
    else
        local v119 = u108
        local v120, v121, v122 = ipairs(v119:GetPlayers())

        while true do
            local v123

            v122, v123 = v120(v121, v122)

            if v122 == nil then
                break
            end

            u115(v123)
        end

        u107 = {}
    end
end)
_HitboxSettings:NewSlider('Hitbox Size', '?', 25, 1, function(p124)
    u114 = p124

    if u116 then
        u109()
    end
end)
_HitboxSettings:NewSlider('Hitbox Transparency', '?', 10, 1, function(p125)
    u112 = p125

    if u116 then
        u109()
    end
end)
_HitboxSettings:NewDropdown('Team Check', '?', {
    'FFA',
    'Team-Based',
    'Everyone',
}, function(p126)
    u111 = p126

    if u116 then
        u109()
    end
end)
_HitboxSettings:NewToggle('No Collision', '?', function(p127)
    u110 = p127
    _TextLabel.Visible = p127

    coroutine.wrap(function()
        while u110 do
            if u116 then
                u109()
            end

            task.wait(0.01)
        end

        if u116 then
            u109()
        end
    end)()
end)
v47:NewToggle('AutoFarm', '?', function(p128)
    getgenv().AutoFarm = p128

    local u129 = nil
    local u130 = false
    local _LocalPlayer3 = game.Players.LocalPlayer
    local _CurrentCamera = game.Workspace.CurrentCamera

    game:GetService('ReplicatedStorage').wkspc.CurrentCurse.Value = p128 and 'Infinite Ammo' or ''

    function getClosestEnemyPlayer()
        local _huge = math.huge
        local v134, v135, v136 = pairs(game.Players:GetPlayers())
        local v137 = nil

        while true do
            local v138

            v136, v138 = v134(v135, v136)

            if v136 == nil then
                break
            end
            if v138 ~= _LocalPlayer3 and (v138.TeamColor ~= _LocalPlayer3.TeamColor and v138.Character) then
                local _Character3 = v138.Character
                local _HumanoidRootPart = _Character3:FindFirstChild('HumanoidRootPart')
                local _Humanoid = _Character3:FindFirstChild('Humanoid')

                if _HumanoidRootPart and (_Humanoid and _Humanoid.Health > 0) then
                    local _Magnitude = (_LocalPlayer3.Character.HumanoidRootPart.Position - _HumanoidRootPart.Position).Magnitude

                    if _Magnitude < _huge then
                        if _HumanoidRootPart.Position.Y >= 0 then
                            v137 = v138
                            _huge = _Magnitude
                        end
                    end
                end
            end
        end

        return v137
    end

    local function u145()
        game:GetService('ReplicatedStorage').wkspc.TimeScale.Value = 12
        u129 = game:GetService('RunService').Stepped:Connect(function()
            if getgenv().AutoFarm then
                local v143 = getClosestEnemyPlayer()

                if v143 then
                    local v144 = v143.Character.HumanoidRootPart.Position + Vector3.new(0, 0, -4)

                    if _LocalPlayer3.Character and _LocalPlayer3.Character:FindFirstChild('HumanoidRootPart') then
                        _LocalPlayer3.Character.HumanoidRootPart.CFrame = CFrame.new(v144)
                        _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, v143.Character.Head.Position)

                        if not u130 then
                            mouse1press()

                            u130 = true
                        end
                    end
                elseif u130 then
                    mouse1release()

                    u130 = false
                end
            else
                if u129 then
                    u129:Disconnect()

                    u129 = nil
                end
                if u130 then
                    mouse1release()

                    u130 = false
                end
            end
        end)
    end
    local function v146(_)
        wait(0.5)
        u145()
    end

    _LocalPlayer3.CharacterAdded:Connect(v146)

    if p128 then
        wait(0.5)
        u145()
    else
        game:GetService('ReplicatedStorage').wkspc.CurrentCurse.Value = ''
        getgenv().AutoFarm = false
        game:GetService('ReplicatedStorage').wkspc.TimeScale.Value = 1

        if u129 then
            u129:Disconnect()

            local _ = nil
        end
        if u130 then
            mouse1release()

            local _ = false
        end
    end
end)

local _OverpowerGun = _ZynexArsenalv16:NewTab('Gun Modded'):NewSection('> Overpower Gun <')

_OverpowerGun:NewToggle('Infinite Ammo v1', '?', function(p148)
    game:GetService('ReplicatedStorage').wkspc.CurrentCurse.Value = p148 and 'Infinite Ammo' or ''
end)

local u149 = false

_OverpowerGun:NewToggle('Infinite Ammo v2', '?', function(p150)
    u149 = p150

    if u149 then
        game:GetService('RunService').Stepped:connect(function()
            pcall(function()
                if u149 then
                    local _PlayerGui = game:GetService('Players').LocalPlayer.PlayerGui

                    _PlayerGui.GUI.Client.Variables.ammocount.Value = 99
                    _PlayerGui.GUI.Client.Variables.ammocount2.Value = 99
                end
            end)
        end)
    end
end)

local u152 = {
    FireRate = {},
    ReloadTime = {},
    EReloadTime = {},
    Auto = {},
    Spread = {},
    Recoil = {},
}

_OverpowerGun:NewToggle('Fast Reload', '?', function(p153)
    local v154, v155, v156 = pairs(game.ReplicatedStorage.Weapons:GetChildren())

    while true do
        local v157

        v156, v157 = v154(v155, v156)

        if v156 == nil then
            break
        end
        if v157:FindFirstChild('ReloadTime') then
            if p153 then
                if not u152.ReloadTime[v157] then
                    u152.ReloadTime[v157] = v157.ReloadTime.Value
                end

                v157.ReloadTime.Value = 0.01
            elseif u152.ReloadTime[v157] then
                v157.ReloadTime.Value = u152.ReloadTime[v157]
            else
                v157.ReloadTime.Value = 0.8
            end
        end
        if v157:FindFirstChild('EReloadTime') then
            if p153 then
                if not u152.EReloadTime[v157] then
                    u152.EReloadTime[v157] = v157.EReloadTime.Value
                end

                v157.EReloadTime.Value = 0.01
            elseif u152.EReloadTime[v157] then
                v157.EReloadTime.Value = u152.EReloadTime[v157]
            else
                v157.EReloadTime.Value = 0.8
            end
        end
    end
end)
_OverpowerGun:NewToggle('Fast Fire Rate', '?', function(p158)
    local v159, v160, v161 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())

    while true do
        local v162

        v161, v162 = v159(v160, v161)

        if v161 == nil then
            break
        end
        if v162.Name == 'FireRate' or v162.Name == 'BFireRate' then
            if p158 then
                if not u152.FireRate[v162] then
                    u152.FireRate[v162] = v162.Value
                end

                v162.Value = 0.02
            elseif u152.FireRate[v162] then
                v162.Value = u152.FireRate[v162]
            else
                v162.Value = 0.8
            end
        end
    end
end)
_OverpowerGun:NewToggle('Always Auto', '?', function(p163)
    local v164, v165, v166 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())

    while true do
        local v167

        v166, v167 = v164(v165, v166)

        if v166 == nil then
            break
        end
        if v167.Name == 'Auto' or (v167.Name == 'AutoFire' or (v167.Name == 'Automatic' or (v167.Name == 'AutoShoot' or v167.Name == 'AutoGun'))) then
            if p163 then
                if not u152.Auto[v167] then
                    u152.Auto[v167] = v167.Value
                end

                v167.Value = true
            elseif u152.Auto[v167] then
                v167.Value = u152.Auto[v167]
            else
                v167.Value = false
            end
        end
    end
end)
_OverpowerGun:NewToggle('No Spread', '?', function(p168)
    local v169, v170, v171 = pairs(game:GetService('ReplicatedStorage').Weapons:GetDescendants())

    while true do
        local v172

        v171, v172 = v169(v170, v171)

        if v171 == nil then
            break
        end
        if v172.Name == 'MaxSpread' or (v172.Name == 'Spread' or v172.Name == 'SpreadControl') then
            if p168 then
                if not u152.Spread[v172] then
                    u152.Spread[v172] = v172.Value
                end

                v172.Value = 0
            elseif u152.Spread[v172] then
                v172.Value = u152.Spread[v172]
            else
                v172.Value = 1
            end
        end
    end
end)
_OverpowerGun:NewToggle('No Recoil', '?', function(p173)
    local v174, v175, v176 = pairs(game:GetService('ReplicatedStorage').Weapons:GetDescendants())

    while true do
        local v177

        v176, v177 = v174(v175, v176)

        if v176 == nil then
            break
        end
        if v177.Name == 'RecoilControl' or v177.Name == 'Recoil' then
            if p173 then
                if not u152.Recoil[v177] then
                    u152.Recoil[v177] = v177.Value
                end

                v177.Value = 0
            elseif u152.Recoil[v177] then
                v177.Value = u152.Recoil[v177]
            else
                v177.Value = 1
            end
        end
    end
end)

local _Player = _ZynexArsenalv16:NewTab('Player')
local v179 = _Player
local v180 = _Player.NewSection(v179, '> Fly Hacks <')

v180:NewToggle('Fly', 'Allows the player to fly', function(p181)
    if p181 then
        u20()
    else
        u21()
    end
end)
v180:NewSlider('Fly Speed', 'Allows for faster/slower flight', 500, 1, function(p182)
    u113.flyspeed = p182
end)
v180:NewLabel('> Speed Power <')

local u183 = {WalkSpeed = 16}
local u184 = false

v180:NewToggle('Custom WalkSpeed', 'Toggle custom walkspeed', function(p185)
    u184 = p185
end)

local v186 = {
    'Velocity',
    'Vector',
    'CFrame',
}
local u187 = v186[1]

v180:NewDropdown('Walk Method', 'Choose walk method', v186, function(p188)
    u187 = p188
end)
v180:NewSlider('Walkspeed Power', 'Adjust walkspeed power', 500, 16, function(p189)
    u183.WalkSpeed = p189
end)

local function u195(p190, p191)
    local _Character4 = p190.Character
    local v193

    if _Character4 then
        v193 = _Character4:FindFirstChildOfClass('Humanoid')
    else
        v193 = _Character4
    end
    if _Character4 then
        _Character4 = _Character4:FindFirstChild('HumanoidRootPart')
    end
    if v193 and _Character4 then
        local v194 = v193.MoveDirection * u183.WalkSpeed

        if u187 ~= 'Velocity' then
            if u187 ~= 'Vector' then
                if u187 ~= 'CFrame' then
                    v193.WalkSpeed = u183.WalkSpeed
                else
                    _Character4.CFrame = _Character4.CFrame + v193.MoveDirection * u183.WalkSpeed * p191 * 0.0001
                end
            else
                _Character4.CFrame = _Character4.CFrame + v194 * p191 * 0.0001
            end
        else
            _Character4.Velocity = Vector3.new(v194.X, _Character4.Velocity.Y, v194.Z)
        end
    end
end

game:GetService('RunService').Stepped:Connect(function(p196)
    if u184 then
        local _LocalPlayer4 = game:GetService('Players').LocalPlayer

        if _LocalPlayer4 and _LocalPlayer4.Character and _LocalPlayer4.Character:FindFirstChild('HumanoidRootPart') then
            u195(_LocalPlayer4, p196)
        end
    end
end)
v180:NewLabel('> JumpPower <')

local u198 = false

v180:NewToggle('Infinite Jump', 'Toggle infinite jump', function(p199)
    u198 = p199

    game:GetService('UserInputService').JumpRequest:Connect(function()
        if u198 then
            game:GetService('Players').LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
        end
    end)
end)

local u200 = false

v180:NewToggle('Custom JumpPower', 'Toggle custom jumppower', function(p201)
    u200 = p201
end)

local v202 = {
    'Velocity',
    'Vector',
    'CFrame',
}
local u203 = v202[1]

v180:NewDropdown('Jump Method', 'Choose jump method', v202, function(p204)
    u203 = p204
end)
v180:NewSlider('Change JumpPower', 'Adjust jumppower', 500, 30, function(p205)
    local _LocalPlayer5 = game:GetService('Players').LocalPlayer
    local _Humanoid2 = _LocalPlayer5.Character:WaitForChild('Humanoid')

    _Humanoid2.UseJumpPower = true

    _Humanoid2.Jumping:Connect(function(p208)
        local v209 = u200 and p208 and _LocalPlayer5.Character:FindFirstChild('HumanoidRootPart')

        if v209 then
            if u203 ~= 'Velocity' then
                if u203 ~= 'Vector' then
                    if u203 == 'CFrame' then
                        _LocalPlayer5.Character:SetPrimaryPartCFrame(_LocalPlayer5.Character:GetPrimaryPartCFrame() + Vector3.new(0, p205, 0))
                    end
                else
                    v209.Velocity = Vector3.new(0, p205, 0)
                end
            else
                v209.Velocity = v209.Velocity * Vector3.new(1, 0, 1) + Vector3.new(0, p205, 0)
            end
        end
    end)
end)
v180:NewLabel('> Anti Aim <')

local u210 = 10
local u211 = nil

v180:NewToggle('Anti-Aim v1', 'Toggle anti-aim feature', function(p212)
    local _Character5 = game.Players.LocalPlayer.Character

    if _Character5 then
        _Character5 = _Character5:FindFirstChild('HumanoidRootPart')
    end
    if p212 then
        game:GetService('Players').LocalPlayer.PlayerGui.GUI.Client.Variables.thirdperson.Value = true

        if _Character5 then
            local _BodyAngularVelocity = Instance.new('BodyAngularVelocity')

            _BodyAngularVelocity.Name = 'AntiAimSpin'
            _BodyAngularVelocity.AngularVelocity = Vector3.new(0, u210, 0)
            _BodyAngularVelocity.MaxTorque = Vector3.new(0, math.huge, 0)
            _BodyAngularVelocity.P = 500000
            _BodyAngularVelocity.Parent = _Character5
            u211 = Instance.new('BodyGyro')
            u211.Name = 'AntiAimGyro'
            u211.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
            u211.CFrame = _Character5.CFrame
            u211.P = 3000
            u211.Parent = _Character5
        end
    else
        game:GetService('Players').LocalPlayer.PlayerGui.GUI.Client.Variables.thirdperson.Value = false

        if _Character5 then
            local _AntiAimSpin = _Character5:FindFirstChild('AntiAimSpin')

            if _AntiAimSpin then
                _AntiAimSpin:Destroy()
            end
            if u211 then
                u211:Destroy()

                u211 = nil
            end
        end
    end
end)
v180:NewSlider('Spin Speed', 'Adjust the speed of the anti-aim spin', 100, 10, function(p216)
    u210 = p216

    local _Character6 = game.Players.LocalPlayer.Character

    if _Character6 then
        _Character6 = _Character6:FindFirstChild('HumanoidRootPart')
    end

    local v218 = _Character6 and _Character6:FindFirstChild('AntiAimSpin')

    if v218 then
        v218.AngularVelocity = Vector3.new(0, u210, 0)
    end
end)
v180:NewLabel('> Object Teleport <')

local u219 = false
local u220 = false

v180:NewToggle('DeadHP (AutoHeal)', 'MMSVon made this', function(p221)
    u219 = p221

    managePickups()
end)
v180:NewToggle('DeadAmmo (Inf-Ammo)', 'MMSVon made this', function(p222)
    u220 = p222

    managePickups()
end)

function managePickups()
    if u219 or u220 then
        spawn(function()
            while u219 or u220 do
                wait()
                pcall(function()
                    local _Character7 = game.Players.LocalPlayer.Character
                    local v224 = _Character7 and _Character7:FindFirstChild('HumanoidRootPart')

                    if v224 then
                        local v225, v226, v227 = pairs(game.Workspace.Debris:GetChildren())

                        while true do
                            local v228

                            v227, v228 = v225(v226, v227)

                            if v227 == nil then
                                break
                            end
                            if u219 and v228.Name == 'DeadHP' or u220 and v228.Name == 'DeadAmmo' then
                                v228.CFrame = v224.CFrame
                            end
                        end
                    end
                end)
            end
        end)
    end
end

v180:NewLabel('> Useful Cheat <')
v180:NewTextBox('TimeScale', '?', function(p229)
    game:GetService('ReplicatedStorage').wkspc.TimeScale.Value = p229
end)
v180:NewLabel('> Misc <')
v180:NewSlider('FOV Arsenal', '?', 120, 0, function(p230)
    game:GetService('Players').LocalPlayer.Settings.FOV.Value = p230
end)

local u231 = false

v180:NewToggle('Toggle NoClip', '?', function(p232)
    u231 = p232

    local _LocalPlayer6 = game.Players.LocalPlayer

    local function v244()
        while u231 do
            local _Character8 = _LocalPlayer6.Character

            if _Character8 then
                local v235, v236, v237 = pairs(_Character8:GetDescendants())

                while true do
                    local v238

                    v237, v238 = v235(v236, v237)

                    if v237 == nil then
                        break
                    end
                    if v238:IsA('BasePart') then
                        v238.CanCollide = false
                    end
                end
            end

            game:GetService('RunService').Stepped:Wait()
        end

        local _Character9 = _LocalPlayer6.Character

        if _Character9 then
            local v240, v241, v242 = pairs(_Character9:GetDescendants())

            while true do
                local v243

                v242, v243 = v240(v241, v242)

                if v242 == nil then
                    break
                end
                if v243:IsA('BasePart') then
                    v243.CanCollide = true
                end
            end
        end
    end

    if u231 then
        spawn(v244)
    end
end)
game.Players.LocalPlayer.CharacterAdded:Connect(function(p245)
    if u231 then
        spawn(function()
            while u231 do
                if p245 then
                    local v246 = p245
                    local v247, v248, v249 = pairs(v246:GetDescendants())

                    while true do
                        local v250

                        v249, v250 = v247(v248, v249)

                        if v249 == nil then
                            break
                        end
                        if v250:IsA('BasePart') then
                            v250.CanCollide = false
                        end
                    end
                end

                game:GetService('RunService').Stepped:Wait()
            end

            local v251 = p245
            local v252, v253, v254 = pairs(v251:GetDescendants())

            while true do
                local v255

                v254, v255 = v252(v253, v254)

                if v254 == nil then
                    break
                end
                if v255:IsA('BasePart') then
                    v255.CanCollide = true
                end
            end
        end)
    end
end)

local u256 = false

v180:NewToggle('Toggle Xray', 'WallXray lol', function(p257)
    u256 = p257

    if u256 then
        local v258, v259, v260 = pairs(workspace:GetDescendants())

        while true do
            local v261

            v260, v261 = v258(v259, v260)

            if v260 == nil then
                break
            end
            if v261:IsA('BasePart') then
                if not v261:FindFirstChild('OriginalTransparency') then
                    local _NumberValue = Instance.new('NumberValue')

                    _NumberValue.Name = 'OriginalTransparency'
                    _NumberValue.Value = v261.Transparency
                    _NumberValue.Parent = v261
                end

                v261.Transparency = 0.5
            end
        end
    else
        local v263, v264, v265 = pairs(workspace:GetDescendants())

        while true do
            local v266

            v265, v266 = v263(v264, v265)

            if v265 == nil then
                break
            end
            if v266:IsA('BasePart') and v266:FindFirstChild('OriginalTransparency') then
                v266.Transparency = v266.OriginalTransparency.Value

                v266.OriginalTransparency:Destroy()
            end
        end
    end
end)

local _ArmSkins = _ZynexArsenalv16:NewTab('Color Skins'):NewSection('> Arm Skins <')

local function u269(p268)
    return Vector3.new(p268.R, p268.G, p268.B)
end

local u270 = 'Plastic'

_ArmSkins:NewDropdown('Arm Material', '?', {
    'Plastic',
    'ForceField',
    'Wood',
    'Grass',
}, function(p271)
    u270 = p271
end)

local u272 = Color3.new(50, 50, 50)

_ArmSkins:NewColorPicker('Arm Color', '?', Color3.fromRGB(50, 50, 50), function(p273)
    u272 = p273
end)

local u274 = false

_ArmSkins:NewToggle('Arm Charms', '?', function(p275)
    u274 = p275

    if u274 then
        spawn(function()
            repeat
                wait(0.01)
            until not u274
        end)
    end
end)
_ArmSkins:NewLabel('> Gun Skin <')

local u276 = 'Plastic'

_ArmSkins:NewDropdown('Gun Material', '?', {
    'Plastic',
    'ForceField',
    'Wood',
    'Grass',
}, function(p277)
    u276 = p277
end)

local u278 = Color3.new(50, 50, 50)

_ArmSkins:NewColorPicker('Gun Color', '?', Color3.fromRGB(50, 50, 50), function(p279)
    u278 = p279
end)

local u280 = false

_ArmSkins:NewToggle('Gun Charms', '?', function(p281)
    u280 = p281

    if u280 then
        spawn(function()
            repeat
                wait(0.01)
            until not u280
        end)
    end
end)
_ArmSkins:NewLabel('> Rainbow Gun <')

local u282 = false
local u283 = 1

function zigzag(p284)
    return math.acos(math.cos(p284 * math.pi)) / math.pi
end

_ArmSkins:NewToggle('Rainbow Gun v1', '?', function(p285)
    u282 = p285
end)
game:GetService('RunService').RenderStepped:Connect(function()
    if game.Workspace.Camera:FindFirstChild('Arms') and u282 then
        local v286, v287, v288 = pairs(game.Workspace.Camera.Arms:GetDescendants())

        while true do
            local v289

            v288, v289 = v286(v287, v288)

            if v288 == nil then
                break
            end
            if v289.ClassName == 'MeshPart' then
                v289.Color = Color3.fromHSV(zigzag(u283), 1, 1)
                u283 = u283 + 0.0001
            end
        end
    end
end)

local u290 = false
local u291 = 0
local u292 = 0.1

function updateColors()
    local v293, v294, v295 = pairs(game.Workspace.Camera.Arms:GetDescendants())

    while true do
        local v296

        v295, v296 = v293(v294, v295)

        if v295 == nil then
            break
        end
        if v296.ClassName == 'MeshPart' then
            v296.Color = Color3.fromHSV(u291, 1, 1)
        end
    end
end

_ArmSkins:NewToggle('Rainbow Gun v2 [Crazy Fast Animation]', '?', function(p297)
    u290 = p297
end)
game:GetService('RunService').RenderStepped:Connect(function()
    if game.Workspace.Camera:FindFirstChild('Arms') and u290 then
        u291 = u291 + u292

        if u291 >= 1 then
            u291 = u291 % 1
        end

        updateColors()
    end
end)

local _Random = _ZynexArsenalv16:NewTab('Extra'):NewSection('Random')

local function u303()
    local v299, v300, v301 = pairs(game:GetDescendants())

    while true do
        local v302

        v301, v302 = v299(v300, v301)

        if v301 == nil then
            break
        end
        if v302:IsA('ParticleEmitter') then
            v302.Parent = game.Players.LocalPlayer.Character['Particle Area']
        end
    end
end
local function u308()
    local v304, v305, v306 = pairs(game:GetDescendants())

    while true do
        local v307

        v306, v307 = v304(v305, v306)

        if v306 == nil then
            break
        end
        if v307:IsA('ParticleEmitter') then
            v307.Parent = workspace
        end
    end
end

_Random:NewToggle('Mees up your screen lol', '?', function(p309)
    if p309 then
        u303()
    else
        u308()
    end
end)
_Random:NewLabel('Chat')
_Random:NewToggle('IsChad', '?', function(p310)
    if game.Players.LocalPlayer:FindFirstChild('IsChad') then
        game.Players.LocalPlayer.IsChad:Destroy()
    elseif p310 then
        Instance.new('IntValue', game.Players.LocalPlayer).Name = 'IsChad'
    end
end)
_Random:NewToggle('VIP', '?', function(p311)
    if game.Players.LocalPlayer:FindFirstChild('VIP') then
        game.Players.LocalPlayer.VIP:Destroy()
    elseif p311 then
        Instance.new('IntValue', game.Players.LocalPlayer).Name = 'VIP'
    end
end)
_Random:NewToggle('OldVIP', '?', function(p312)
    if game.Players.LocalPlayer:FindFirstChild('OldVIP') then
        game.Players.LocalPlayer.OldVIP:Destroy()
    elseif p312 then
        Instance.new('IntValue', game.Players.LocalPlayer).Name = 'OldVIP'
    end
end)
_Random:NewToggle('Romin', '?', function(p313)
    if game.Players.LocalPlayer:FindFirstChild('Romin') then
        game.Players.LocalPlayer.Romin:Destroy()
    elseif p313 then
        Instance.new('IntValue', game.Players.LocalPlayer).Name = 'Romin'
    end
end)
_Random:NewToggle('IsAdmin', '?', function(p314)
    if game.Players.LocalPlayer:FindFirstChild('IsAdmin') then
        game.Players.LocalPlayer.IsAdmin:Destroy()
    elseif p314 then
        Instance.new('IntValue', game.Players.LocalPlayer).Name = 'IsAdmin'
    end
end)

local _Visuals = _ZynexArsenalv16:NewTab('Visuals')
local _ESPV1 = _Visuals:NewSection('> ESP V1 <')
local u317 = loadstring(game:HttpGet('https://rawscript.vercel.app/api/raw/esp_1'))()

_ESPV1:NewToggle('Enable Esp', '?', function(p318)
    u317:Toggle(p318)

    u317.Players = p318
end)
_ESPV1:NewToggle('Tracers Esp', '?', function(p319)
    u317.Tracers = p319
end)
_ESPV1:NewToggle('Name Esp', '?', function(p320)
    u317.Names = p320
end)
_ESPV1:NewToggle('Boxes Esp', '?', function(p321)
    u317.Boxes = p321
end)
_ESPV1:NewToggle('Team Coordinate', '?', function(p322)
    u317.TeamColor = p322
end)
_ESPV1:NewToggle('Teammates', '?', function(p323)
    u317.TeamMates = p323
end)
_ESPV1:NewColorPicker('ESP Color', '?', Color3.fromRGB(255, 255, 255), function(p324)
    u317.Color = p324
end)

local _RandomESP = _Visuals:NewSection('> Random ESP <')
local u326 = {}
local u327 = 'dontfuckingask'

local function u332(p328, p329)
    local _BillboardGui = Instance.new('BillboardGui')
    local _TextLabel2 = Instance.new('TextLabel')

    _BillboardGui.Name = u327
    _BillboardGui.Parent = p328
    _BillboardGui.AlwaysOnTop = true
    _BillboardGui.Size = UDim2.new(0, 50, 0, 50)
    _BillboardGui.StudsOffset = Vector3.new(0, 2, 0)
    _TextLabel2.Parent = _BillboardGui
    _TextLabel2.BackgroundColor3 = Color3.new(1, 1, 1)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Size = UDim2.new(1, 0, 1, 0)
    _TextLabel2.Text = p329
    _TextLabel2.TextColor3 = Color3.new(1, 0, 0)
    _TextLabel2.TextScaled = false

    return _BillboardGui
end
local function u336(p333, p334)
    if p333:IsA('TouchTransmitter') then
        local _Parent = p333.Parent

        if not _Parent:FindFirstChild(u327) then
            u326[_Parent] = u332(_Parent, p334)
        end
    end
end
local function u349(p337, p338, p339)
    if p337 then
        local v340, v341, v342 = ipairs(game.Workspace:GetDescendants())

        while true do
            local v343

            v342, v343 = v340(v341, v342)

            if v342 == nil then
                break
            end
            if v343:IsA('TouchTransmitter') and v343.Parent.Name == p338 then
                u336(v343, p339)
            end
        end

        game.Workspace.DescendantAdded:Connect(function(p344)
            if p344:IsA('TouchTransmitter') and p344.Parent.Name == p338 then
                u336(p344, p339)
            end
        end)
    else
        local v345, v346, v347 = pairs(u326)

        while true do
            local v348

            v347, v348 = v345(v346, v347)

            if v347 == nil then
                break
            end
            if v347 and v348 then
                v348:Destroy()

                u326[v347] = nil
            end
        end
    end
end

_RandomESP:NewToggle('Ammo Box ESP', '?', function(p350)
    u349(p350, 'DeadAmmo', 'Ammo Box')
end)
_RandomESP:NewToggle('HP Jug ESP', '?', function(p351)
    u349(p351, 'DeadHP', 'HP Jar')
end)

local _Setting = _ZynexArsenalv16:NewTab('Setting')
local _Performance = _Setting:NewSection('> Performance <')
local u354 = {}
local u355 = {}
local u356 = {
    GlobalShadows = game.Lighting.GlobalShadows,
    FogEnd = game.Lighting.FogEnd,
    Brightness = game.Lighting.Brightness,
}
local u357 = {
    WaterWaveSize = game.Workspace.Terrain.WaterWaveSize,
    WaterWaveSpeed = game.Workspace.Terrain.WaterWaveSpeed,
    WaterReflectance = game.Workspace.Terrain.WaterReflectance,
    WaterTransparency = game.Workspace.Terrain.WaterTransparency,
}
local u358 = {}

_Performance:NewToggle('Anti Lag', '?', function(p359)
    if p359 then
        local v360, v361, v362 = pairs(game:GetService('Workspace'):GetDescendants())

        while true do
            local v363

            v362, v363 = v360(v361, v362)

            if v362 == nil then
                break
            end
            if v363:IsA('BasePart') and not v363.Parent:FindFirstChild('Humanoid') then
                u354[v363] = v363.Material
                v363.Material = Enum.Material.SmoothPlastic

                if v363:IsA('Texture') then
                    table.insert(u355, v363)
                    v363:Destroy()
                end
            end
        end
    else
        local v364, v365, v366 = pairs(u354)

        while true do
            local v367

            v366, v367 = v364(v365, v366)

            if v366 == nil then
                break
            end
            if v366 and v366:IsA('BasePart') then
                v366.Material = v367
            end
        end

        u354 = {}
    end
end)
_Performance:NewToggle('FPS Boost', '?', function(p368)
    if p368 then
        local v369 = game
        local _Workspace = v369.Workspace
        local _Lighting = v369.Lighting
        local _Terrain = _Workspace.Terrain

        u357.WaterWaveSize = _Terrain.WaterWaveSize
        u357.WaterWaveSpeed = _Terrain.WaterWaveSpeed
        u357.WaterReflectance = _Terrain.WaterReflectance
        u357.WaterTransparency = _Terrain.WaterTransparency
        _Terrain.WaterWaveSize = 0
        _Terrain.WaterWaveSpeed = 0
        _Terrain.WaterReflectance = 0
        _Terrain.WaterTransparency = 0
        _Lighting.GlobalShadows = false
        _Lighting.FogEnd = 9000000000
        _Lighting.Brightness = 0
        u183().Rendering.QualityLevel = 'Level01'

        local v373, v374, v375 = pairs(v369:GetDescendants())

        while true do
            local v376

            v375, v376 = v373(v374, v375)

            if v375 == nil then
                break
            end
            if v376:IsA('Part') or (v376:IsA('Union') or (v376:IsA('CornerWedgePart') or v376:IsA('TrussPart'))) then
                u354[v376] = v376.Material
                v376.Material = 'Plastic'
                v376.Reflectance = 0
            elseif v376:IsA('Decal') or v376:IsA('Texture') then
                table.insert(u355, v376)

                v376.Transparency = 1
            elseif v376:IsA('ParticleEmitter') or v376:IsA('Trail') then
                v376.Lifetime = NumberRange.new(0)
            elseif v376:IsA('Explosion') then
                v376.BlastPressure = 1
                v376.BlastRadius = 1
            elseif v376:IsA('Fire') or (v376:IsA('SpotLight') or v376:IsA('Smoke')) then
                v376.Enabled = false
            elseif v376:IsA('MeshPart') then
                u354[v376] = v376.Material
                v376.Material = 'Plastic'
                v376.Reflectance = 0
                v376.TextureID = 1.0385902758728955e16
            end
        end

        local v377, v378, v379 = pairs(_Lighting:GetChildren())

        while true do
            local v380

            v379, v380 = v377(v378, v379)

            if v379 == nil then
                break
            end
            if v380:IsA('BlurEffect') or (v380:IsA('SunRaysEffect') or (v380:IsA('ColorCorrectionEffect') or (v380:IsA('BloomEffect') or v380:IsA('DepthOfFieldEffect')))) then
                u358[v380] = v380.Enabled
                v380.Enabled = false
            end
        end
    else
        local _Terrain2 = game.Workspace.Terrain

        _Terrain2.WaterWaveSize = u357.WaterWaveSize
        _Terrain2.WaterWaveSpeed = u357.WaterWaveSpeed
        _Terrain2.WaterReflectance = u357.WaterReflectance
        _Terrain2.WaterTransparency = u357.WaterTransparency
        game.Lighting.GlobalShadows = u356.GlobalShadows
        game.Lighting.FogEnd = u356.FogEnd
        game.Lighting.Brightness = u356.Brightness
        u183().Rendering.QualityLevel = 'Automatic'

        local v382, v383, v384 = pairs(u354)

        while true do
            local v385

            v384, v385 = v382(v383, v384)

            if v384 == nil then
                break
            end
            if v384 and v384:IsA('BasePart') then
                v384.Material = v385
                v384.Reflectance = 0
            end
        end

        u354 = {}

        local v386, v387, v388 = pairs(u358)

        while true do
            local v389

            v388, v389 = v386(v387, v388)

            if v388 == nil then
                break
            end
            if v388 then
                v388.Enabled = v389
            end
        end

        u358 = {}

        local v390, v391, v392 = pairs(u355)

        while true do
            local v393

            v392, v393 = v390(v391, v392)

            if v392 == nil then
                break
            end
            if v393 and v393.Parent then
                v393.Transparency = 0
            end
        end

        u355 = {}
    end
end)

local u394 = false

_Performance:NewToggle('Full Bright', '?', function(p395)
    u394 = p395

    local _Lighting2 = game:GetService('Lighting')

    local function v397()
        if u394 then
            _Lighting2.Ambient = Color3.new(1, 1, 1)
            _Lighting2.ColorShift_Bottom = Color3.new(1, 1, 1)
            _Lighting2.ColorShift_Top = Color3.new(1, 1, 1)
        else
            _Lighting2.Ambient = Color3.new(0.5, 0.5, 0.5)
            _Lighting2.ColorShift_Bottom = Color3.new(0, 0, 0)
            _Lighting2.ColorShift_Top = Color3.new(0, 0, 0)
        end
    end

    v397()
    _Lighting2.LightingChanged:Connect(v397)
end)

local _Server = _Setting:NewSection('> Server <')

_Server:NewButton('Server Hop', '?', function()
    local _PlaceId = game.PlaceId
    local u400 = {}
    local u401 = ''
    local _hour = os.date('!*t').hour

    if not pcall(function()
        u400 = game:GetService('HttpService'):JSONDecode(readfile('NotSameServers.json'))
    end) then
        table.insert(u400, _hour)
        writefile('NotSameServers.json', game:GetService('HttpService'):JSONEncode(u400))
    end

    function teleportReturner()
        local v403

        if u401 ~= '' then
            v403 = game.HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100&cursor=' .. u401))
        else
            v403 = game.HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100'))
        end
        if v403.nextPageCursor and (v403.nextPageCursor ~= 'null' and v403.nextPageCursor ~= nil) then
            u401 = v403.nextPageCursor
        end

        local v404, v405, v406 = pairs(v403.data)
        local v407 = 0

        while true do
            local v408

            v406, v408 = v404(v405, v406)

            if v406 == nil then
                break
            end

            local v409 = true
            local u410 = tostring(v408.id)

            if tonumber(v408.maxPlayers) > tonumber(v408.playing) then
                local v411, v412, v413 = pairs(u400)

                while true do
                    local v414

                    v413, v414 = v411(v412, v413)

                    if v413 == nil then
                        break
                    end
                    if v407 == 0 then
                        if tonumber(_hour) ~= tonumber(v414) then
                            pcall(function()
                                delfile('NotSameServers.json')

                                u400 = {}

                                table.insert(u400, _hour)
                            end)
                        end
                    elseif u410 == tostring(v414) then
                        v409 = false
                    end

                    v407 = v407 + 1
                end

                if v409 == true then
                    table.insert(u400, u410)
                    wait()
                    pcall(function()
                        writefile('NotSameServers.json', game:GetService('HttpService'):JSONEncode(u400))
                        wait()
                        game:GetService('TeleportService'):TeleportToPlaceInstance(_PlaceId, u410, game.Players.LocalPlayer)
                    end)
                    wait(4)
                end
            end
        end
    end
    function teleport()
        while wait() do
            pcall(function()
                teleportReturner()

                if u401 ~= '' then
                    teleportReturner()
                end
            end)
        end
    end

    teleport()
end)
_Server:NewButton('Rejoin Server', '?', function()
    game:GetService('TeleportService'):Teleport(game.PlaceId, _Player)
end)
_Setting:NewSection('> Keybind <'):NewKeybind('Close UI', 'Toggle UI', Enum.KeyCode.LeftControl, function()
    u44:ToggleUI()
end)

local _ScreenGui2 = Instance.new('ScreenGui')
local _ImageLabel = Instance.new('ImageLabel')
local _TextButton = Instance.new('TextButton')

_ScreenGui2.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ImageLabel.Name = 'Frame'
_ImageLabel.Parent = _ScreenGui2
_ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Position = UDim2.new(0, 0, 0.65, -100)
_ImageLabel.Size = UDim2.new(0, 100, 0, 50)
_ImageLabel.Image = 'rbxassetid://3570695787'
_ImageLabel.ImageColor3 = Color3.fromRGB(11, 18, 7)
_ImageLabel.ImageTransparency = 0.2
_ImageLabel.ScaleType = Enum.ScaleType.Slice
_ImageLabel.SliceCenter = Rect.new(100, 100, 100, 100)
_ImageLabel.SliceScale = 0.12
_ImageLabel.Active = true
_ImageLabel.ZIndex = 10
_TextButton.Parent = _ImageLabel
_TextButton.AnchorPoint = Vector2.new(0, 0.5)
_TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.BackgroundTransparency = 1
_TextButton.Position = UDim2.new(0.022162716, 0, 0.85, -20)
_TextButton.Size = UDim2.new(1, -10, 1, 0)
_TextButton.Font = Enum.Font.SourceSans
_TextButton.Text = 'Toggle'
_TextButton.TextColor3 = Color3.fromRGB(0, 34, 255)
_TextButton.TextSize = 20
_TextButton.TextWrapped = true
_TextButton.ZIndex = 11

_TextButton.MouseButton1Down:Connect(function()
    u44:ToggleUI()
end)

local u418 = false
local u419 = nil
local u420 = nil

local function u423(p421)
    local v422 = p421.Position - u419

    _ImageLabel.Position = UDim2.new(u420.X.Scale, u420.X.Offset + v422.X, u420.Y.Scale, u420.Y.Offset + v422.Y)
end

_TextButton.InputBegan:Connect(function(p424)
    if p424.UserInputType == Enum.UserInputType.MouseButton1 or p424.UserInputType == Enum.UserInputType.Touch then
        u418 = true
        u419 = p424.Position
        u420 = _ImageLabel.Position
    end
end)
_TextButton.InputEnded:Connect(function(p425)
    if p425.UserInputType == Enum.UserInputType.MouseButton1 or p425.UserInputType == Enum.UserInputType.Touch then
        u418 = false
    end
end)
_TextButton.InputChanged:Connect(function(p426)
    if u418 and (p426.UserInputType == Enum.UserInputType.MouseMovement or p426.UserInputType == Enum.UserInputType.Touch) then
        u423(p426)
    end
end)
_ImageLabel.InputChanged:Connect(function(p427)
    if u418 and (p427.UserInputType == Enum.UserInputType.MouseMovement or p427.UserInputType == Enum.UserInputType.Touch) then
        u423(p427)
    end
end)
