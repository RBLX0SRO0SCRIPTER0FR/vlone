
local _Players = game:GetService('Players')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _Teams = game:GetService('Teams')
local _UserInputService = game:GetService('UserInputService')
local v5 = _ReplicatedStorage
local u6 = _ReplicatedStorage.WaitForChild(v5, 'Events')
local v7 = _ReplicatedStorage
local u8 = _ReplicatedStorage.FindFirstChild(v7, 'Regions', true)
local _LocalPlayer = _Players.LocalPlayer
local u10 = nil
local u11 = nil
local _Status = _LocalPlayer:FindFirstChild('Status')
local u13 = loadstring(game:HttpGet('https://raw.githubusercontent.com/depthso/Dear-ReGui/refs/heads/main/ReGui.lua'))()
local _rbxassetids = string.format('rbxassetid://%s', u13.PrefabsId)
local v15 = u13
local _Init = u13.Init
local v17 = {
    Prefabs = game:GetService('InsertService'):LoadLocalAsset(_rbxassetids),
}

_Init(v15, v17)

local function u22(p18)
    local v19 = ''
    local v20 = {
        '\u{200f}',
        '\u{200e}',
        '\u{200a}',
    }

    for v21 = 1, #p18 do
        v19 = v19 .. p18:sub(v21, v21) .. v20[math.random(1, 3)]
    end

    return v19
end
local function v28(p23)
    local u24 = u13:PopupModal({
        Title = u22('Error'),
    })
    local v25 = u24

    u24.Label(v25, {
        Text = u22(p23),
        TextWrapped = true,
    })

    local v26 = u24
    local v27 = {
        Text = 'Ok',
        Callback = function()
            u24:ClosePopup()
        end,
    }

    u24.Button(v26, v27)
end

local v30, v31 = pcall(function()
    local _Bank = _ReplicatedStorage.Regions.Bank

    if _Bank then
        _Bank = _ReplicatedStorage.Regions.GasStationStore
    end

    return _Bank
end)

if v30 and v31 then
    v28('You may not exploit at this place!')

    return
elseif _Status then
    local v32 = u13:TabsWindow({
        Title = u22('ASYNC-HAX'),
        Size = UDim2.fromOffset(300, 200),
    })
    local _Doors = workspace:WaitForChild('Doors')
    local _Gravity = workspace.Gravity
    local v35 = v32:CreateTab({
        Name = u22('Workspace'),
    })
    local u37 = v35:SliderFloat({
        Label = u22('Gravity'),
        Minimum = 0,
        Maximum = 500,
        Value = _Gravity,
        Callback = function(_, p36)
            workspace.Gravity = p36
        end,
        Format = '%.1f',
    })

    v35:Button({
        Text = 'Default',
        Callback = function(_, _)
            u37:SetValue(_Gravity)
        end,
    })
    v35:Checkbox({
        Label = u22('Remove doors'),
        Value = false,
        Callback = function(_, p38)
            if p38 then
                _Doors.Parent = nil
            else
                _Doors.Parent = workspace
            end
        end,
    })
    v35:Separator({
        Text = 'Log',
    })

    local u39 = v35:Console({ReadOnly = true})

    v35:Button({
        Text = 'Clear',
        Callback = function()
            if ConsoleSet then
                ConsoleSet('Log cleared')
            end
        end,
    })

    function Print(p40)
        local _hmmssA = DateTime.now():FormatLocalTime('h:mm:ss A', 'en-us')

        u39:AppendText(string.format('[%s] %s', _hmmssA, p40))
    end
    function ConsoleSet(p42)
        local _hmmssA2 = DateTime.now():FormatLocalTime('h:mm:ss A', 'en-us')

        u39:SetValue(string.format('[%s] %s', _hmmssA2, p42))
    end

    local u44 = 24
    local u45 = 50
    local u46 = nil
    local v47 = v32:CreateTab({
        Name = u22('Character'),
    })

    v47:SliderFloat({
        Label = u22('Walkspeed'),
        Minimum = 24,
        Maximum = 500,
        Value = u44,
        Callback = function(_, p48)
            u44 = p48
        end,
        Format = '%.1f',
    })
    v47:SliderFloat({
        Label = u22('Jumppower'),
        Minimum = 50,
        Maximum = 500,
        Value = u45,
        Callback = function(_, p49)
            u45 = p49
        end,
        Format = '%.1f',
    })

    local u50 = getconnections(u6:WaitForChild('TaseEvent').OnClientEvent)[1]

    v47:Checkbox({
        Label = u22('ANTI-Tase'),
        Value = false,
        Callback = function(_, p51)
            if p51 then
                u50:Disable()
            else
                u50:Enable()
            end
        end,
    })

    local u52 = v47:Checkbox({
        Label = u22('Invisibility (Interaction not possible)'),
        Value = false,
        Callback = function()
            if u46 then
                u46()
            end
        end,
    })
    local u53 = v47:Checkbox({
        Label = u22('Remove stamina'),
        Value = false,
    })
    local u54 = v47:Checkbox({
        Label = u22('Infinite jump'),
        Value = false,
    })

    v47:Separator()

    local _Prison_ITEMS = workspace:FindFirstChild('Prison_ITEMS')

    if _Prison_ITEMS then
        _Prison_ITEMS = workspace.Prison_ITEMS:FindFirstChild('giver')
    end

    local u56 = false

    pcall(function()
        if _LocalPlayer:IsInGroup(11537518) then
            u56 = true
        end
    end)
    v47:Combo({
        Label = u22('TP to item'),
        GetItems = function()
            local v57 = next
            local v58, v59 = _Prison_ITEMS:GetChildren()
            local v60 = {}

            while true do
                local v61

                v59, v61 = v57(v58, v59)

                if v59 == nil then
                    break
                end

                local v62 = (not v61:FindFirstChild('levelrestriction') or _Status.Level.Value >= v61.levelrestriction.Value) and true or false

                if v61:FindFirstChild('Gamepass') and not _Status.Gamepasses[v61.Gamepass.Value].Value then
                    v62 = false
                end
                if v61:FindFirstChild('RestrictedTeam') and _LocalPlayer.Team ~= game.Teams[v61.RestrictedTeam.Value] then
                    v62 = false
                end
                if v61:FindFirstChild('GroupRestriction') and not u56 then
                    v62 = false
                end
                if v62 and not table.find(v60, v61.Name) then
                    table.insert(v60, v61.Name)
                end
            end

            return v60
        end,
        Callback = function(_, p63)
            if p63 then
                local v64 = _Prison_ITEMS:FindFirstChild(p63)
                local _Character = _LocalPlayer.Character

                if v64 and _Character then
                    local v66 = _Character:GetPivot()

                    wait()

                    local _BasePart = v64:FindFirstChildWhichIsA('BasePart')

                    _Character:PivotTo(CFrame.new(_BasePart.Position))

                    repeat
                        u6.Interact:InvokeServer(_BasePart, 'GetTool')
                        wait()
                    until _LocalPlayer.Backpack:FindFirstChild(p63)

                    _Character:PivotTo(v66)
                end
            end
        end,
    })
    v47:Combo({
        Label = u22('TP to player'),
        GetItems = function()
            return _Players:GetPlayers()
        end,
        Callback = function(_, p68)
            if p68 and p68.Character then
                u10:PivotTo(p68.Character:GetPivot())
            end
        end,
    })
    v47:Separator({
        Text = 'Arresting',
    })

    local _Arrest = u6:WaitForChild('Arrest')

    function arrest(p70)
        if u10 then
            if u8 then
                local v71 = next
                local v72, v73 = u8:GetChildren()
                local v74 = {}

                while true do
                    local v75

                    v73, v75 = v71(v72, v73)

                    if v73 == nil then
                        break
                    end
                    if v75.Name == 'CriminalArea' then
                        table.insert(v74, v75)
                    end
                end

                local v76 = next
                local v77 = nil

                while true do
                    local v78

                    v77, v78 = v76(v74, v77)

                    if v77 == nil then
                        break
                    end

                    local v79 = next
                    local v80, v81 = workspace:GetPartBoundsInBox(v78.CFrame, v78.Size)

                    while true do
                        local v82

                        v81, v82 = v79(v80, v81)

                        if v81 == nil then
                            break
                        end

                        local v83

                        if v82.Parent:IsA('Model') then
                            v83 = v82.Parent:FindFirstChildWhichIsA('Humanoid') and v82.Parent or nil
                        else
                            v83 = nil
                        end
                        if v83 and _Players:GetPlayerFromCharacter(v83) == p70 then
                            return "Cannot arrest player as they're in a safe region"
                        end
                    end
                end
            end

            local _Character2 = p70.Character

            if not _Character2 then
                return false
            end

            local _Head = _Character2:WaitForChild('Head')

            if _Head:FindFirstChild('HandcuffedGui') then
                return true
            end

            local v86 = u10:GetPivot()
            local v87 = false
            local v88 = 3
            local v89 = nil

            while v87 == false and 0 < v88 do
                u10:PivotTo(_Character2:GetPivot())
                wait(0.2)

                v88 = v88 - 1
                v89 = _Arrest:InvokeServer(p70)

                if _Head:FindFirstChild('HandcuffedGui') then
                    u10:PivotTo(v86)

                    v87 = true
                elseif v89 == 'Chill!' then
                    u10:PivotTo(v86)
                    wait(5)
                    u10:PivotTo(_Character2:GetPivot())
                end

                wait(0.1)
            end

            u10:PivotTo(v86)

            return v89
        end
    end

    local u90 = nil

    v47:Combo({
        Label = u22('Arrest player'),
        GetItems = function()
            return _Teams:WaitForChild('Criminals'):GetPlayers()
        end,
        Callback = function(_, p91)
            if _LocalPlayer.TeamColor == BrickColor.new('Navy blue') or _LocalPlayer.TeamColor == BrickColor.new('Bright blue') then
                if p91 then
                    local v92 = arrest(p91)
                    local v93 = v92 == true and 'Successfully arrested' or v92

                    u90:AppendText(p91.Name .. ' - ' .. v93)
                end
            else
                u90:AppendText('You arent a cop!')

                return
            end
        end,
    })
    v47:Button({
        Text = u22('Arrest all'),
        Callback = function()
            if _LocalPlayer.TeamColor == BrickColor.new('Navy blue') or _LocalPlayer.TeamColor == BrickColor.new('Bright blue') then
                local v94 = next
                local v95, v96 = _Teams:WaitForChild('Criminals'):GetPlayers()

                while true do
                    local v97

                    v96, v97 = v94(v95, v96)

                    if v96 == nil then
                        break
                    end

                    local v98 = arrest(v97)
                    local v99 = v98 == true and 'Successfully arrested' or v98

                    u90:AppendText(v97.Name .. ' - ' .. v99)
                end
            else
                u90:AppendText('You arent a cop!')
            end
        end,
    })

    u90 = v47:Console({ReadOnly = true})

    local v100 = _ReplicatedStorage
    local u101 = _ReplicatedStorage.FindFirstChild(v100, 'TeamControl', true)

    if u101 then
        u101 = require(u101)
    end

    local u102 = 5
    local u103 = nil
    local u104 = nil
    local u105 = nil

    u105 = hookmetamethod(game, '__index', function(p106, p107)
        if p107 == 'Size' and p106.Name == 'HumanoidRootPart' then
            return Vector3.new(2, 1, 1)
        elseif p107 == 'Gravity' and p106 == workspace then
            return 196.2
        elseif p107 == 'WalkSpeed' and (p106.ClassName == 'Humanoid' and u44 > 35) then
            return 16
        elseif p107 == 'JumpPower' and (p106.ClassName == 'Humanoid' and u45 > 35) then
            return 50
        elseif p107 == 'Parent' and p106 == _Doors then
            return workspace
        else
            return u105(p106, p107)
        end
    end)

    local u108 = nil

    u108 = hookmetamethod(game, '__newindex', function(p109, p110, p111)
        if p109.ClassName == 'Humanoid' then
            if p110 == 'WalkSpeed' and u44 > 35 then
                return u108(p109, p110, u44)
            end
            if p110 == 'JumpPower' and u45 > 35 then
                return u108(p109, p110, u45)
            end
        end

        return u108(p109, p110, p111)
    end)

    local v112 = v32:CreateTab({
        Name = u22('HBE'),
    })

    v112:Label({
        Text = u22('Hitbox expansion. Bypasses their ANTI-HBE'),
    })

    local u113 = v112:Checkbox({
        Label = 'Enabled',
        Value = false,
        Callback = function(_, _)
            if u103 then
                u103()
            end
        end,
    })
    local u114

    if u101 then
        u114 = nil
    else
        u114 = v112:Checkbox({
            Label = u22('Ignore teammates'),
            Value = true,
            Callback = function(_, _)
                if u103 then
                    u103()
                end
            end,
        })
    end

    v112:SliderInt({
        Label = 'Size',
        Value = 5,
        Minimum = 5,
        Maximum = 30,
        Callback = function(_, p115)
            u102 = p115

            if u103 then
                u103()
            end
        end,
    })
    v112:Button({
        Text = 'Refresh',
        Callback = function()
            if u103 then
                u103()
            end
        end,
    })

    local function u120(p116, p117)
        wait()

        if not _LocalPlayer.Character or p116 ~= _LocalPlayer.Character then
            coroutine.wrap(function()
                local _HumanoidRootPart = p116:WaitForChild('HumanoidRootPart')

                if _HumanoidRootPart then
                    if not u104 then
                        u104 = _HumanoidRootPart.Size
                    end

                    local v119 = Vector3.one * u102

                    if u113.Value and (not u101 or u101.CanAttack(_LocalPlayer, p117)) and (p117.Team ~= _LocalPlayer.Team or not u114.Value) then
                        _HumanoidRootPart.Transparency = 0.5
                    else
                        v119 = u104
                        _HumanoidRootPart.Transparency = 1
                    end

                    _HumanoidRootPart.Size = v119
                end
            end)()
        end
    end

    u103 = function()
        local v121 = next
        local v122, v123 = _Players:GetPlayers()

        while true do
            local v124

            v123, v124 = v121(v122, v123)

            if v123 == nil then
                break
            end
            if v124.Character then
                u120(v124.Character, v124)
            end
        end
    end

    local function v127(p125)
        p125.CharacterAdded:Connect(function(p126)
            u120(p126, p125)
        end)
    end

    _Players.PlayerAdded:Connect(v127)

    local v128 = next
    local v129, v130 = _Players:GetPlayers()
    local u131 = u46
    local v132 = u22
    local u133 = _ReplicatedStorage
    local v134 = u103

    while true do
        local v135

        v130, v135 = v128(v129, v130)

        if v130 == nil then
            break
        end

        v127(v135)
    end

    v134()

    local u136 = {}
    local u137 = {}
    local u138 = nil

    local function u158(p139)
        if u137[p139.Name] then
            if game.GameId ~= 2931643122 then
                coroutine.wrap(function()
                    local _GunStates = p139:WaitForChild('GunStates')
                    local v141 = require(_GunStates)
                    local v142 = u137[p139.Name]

                    if v142 then
                        local v143 = next
                        local v144 = nil

                        while true do
                            local v145

                            v144, v145 = v143(v142, v144)

                            if v144 == nil then
                                break
                            end

                            v141[v144] = v145
                        end
                    end
                end)()
            else
                local _SharedModules = u133:WaitForChild('SharedModules')
                local u147 = require(_SharedModules:WaitForChild('Weapon'))

                local function u150(p148)
                    while wait() do
                        local v149 = u147.States[p148]

                        if v149 then
                            return v149
                        end
                    end
                end

                (function(p151)
                    local v152 = u150(p151)
                    local _GunStates2 = v152.GunStates
                    local v154 = next
                    local v155 = u137[p139.Name]
                    local v156 = nil

                    while true do
                        local v157

                        v156, v157 = v154(v155, v156)

                        if v156 == nil then
                            break
                        end

                        _GunStates2[v156] = v157
                    end

                    v152:UpdateGooey()
                end)(p139)
            end
        end
    end
    local function u163(p159, p160, p161)
        u137[p159][p160] = p161

        local v162 = _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild(p159) or _LocalPlayer.Backpack:FindFirstChild(p159)

        if v162 then
            u158(v162)
        end
    end
    local function u165(p164)
        coroutine.wrap(function()
            wait()
            p164()
        end)()
    end

    local v166 = v32:CreateTab({
        Name = v132('Gun mods'),
    })

    if game.GameId ~= 2931643122 then
        v166:Label({
            Text = v132('Must respawn in order to apply modification to guns'),
            TextWrapped = true,
        })
    end

    local u168 = v166:SliderInt({
        Label = v132('FireRate'),
        Minimum = 1,
        Maximum = 1000,
        Value = 1,
        Callback = function(_, p167)
            if u138 then
                u163(u138, 'FireRate', 60 / math.round(p167))
            end
        end,
        Format = '%.d RPM',
    })
    local v169 = u168

    u168.SetDisabled(v169, true)

    local u171 = v166:SliderFloat({
        Label = v132('Spread'),
        Minimum = 0,
        Maximum = 1.5,
        Value = 0,
        Callback = function(_, p170)
            if u138 then
                u163(u138, 'Spread', 1 / p170)
            end
        end,
        Format = '%.2f STS',
    })
    local v172 = u171

    u171.SetDisabled(v172, true)

    local v173 = u171

    u171.SetValue(v173, 0.1)

    local u175 = v166:Checkbox({
        Label = 'Automatic',
        Value = false,
        Callback = function(_, p174)
            if u138 then
                u163(u138, 'AutoFire', p174)
            end
        end,
    })
    local v176 = u175

    u175.SetDisabled(v176, true)
    v166:Separator()
    v166:Combo({
        Label = v132('Guns'),
        Callback = function(_, p177)
            u138 = p177

            u175:SetDisabled(false)
            u168:SetDisabled(false)
            u171:SetDisabled(false)

            if not u137[p177] then
                u137[p177] = table.clone(u136[p177])
            end

            u175:SetTicked(u137[p177].AutoFire)
            u165(function()
                u171:SetValue(1 / u137[p177].Spread)
            end)
            u165(function()
                u168:SetValue(math.round(60 / u137[p177].FireRate))
            end)
        end,
        GetItems = function()
            return u136
        end,
    })
    v166:Button({
        Text = 'Default',
        Callback = function()
            if u138 then
                local v178 = u136[u138]
                local v179 = next
                local u180 = v178
                local v181 = nil

                while true do
                    local v182

                    v181, v182 = v179(v178, v181)

                    if v181 == nil then
                        break
                    end

                    u163(u138, v181, v182)
                end

                u165(function()
                    u175:SetTicked(u180.AutoFire)
                end)
                u165(function()
                    u168:SetValue(math.round(60 / u180.FireRate))
                end)
                u165(function()
                    u171:SetValue(1 / u180.Spread)
                end)
            end
        end,
    })

    local function u185(p183)
        if not u136[p183.Name] then
            local v184 = require(p183.GunStates)

            u136[p183.Name] = {
                Spread = v184.Spread or (v184.SavedSpread or 9000000000),
                FireRate = v184.FireRate or 1,
                AutoFire = v184.AutoFire or false,
            }
        end
    end

    u6:WaitForChild('LoadTool').OnClientEvent:Connect(function(p186)
        u185(p186)
        u158(p186)
    end)

    local function v188(p187)
        wait()

        u11 = p187:WaitForChild('Humanoid')
        u10 = p187

        if u131 then
            u131()
        end

        u11:GetPropertyChangedSignal('SeatPart'):Connect(function()
            if u11.SeatPart then
                if u52.Value then
                    u10:TranslateBy(Vector3.new(0, 5, 0))
                    wait(0.2)
                    u131()
                end
            end
        end)
    end

    _LocalPlayer.CharacterAdded:Connect(v188)

    if _LocalPlayer.Character then
        v188(_LocalPlayer.Character)
    end

    local u189 = false

    _UserInputService.JumpRequest:Connect(function()
        if not u189 then
            if u11 then
                u189 = true

                if u54.Value then
                    u11:ChangeState(Enum.HumanoidStateType.Jumping)
                elseif u11.FloorMaterial ~= Enum.Material.Air and u53.Value then
                    u11:ChangeState(Enum.HumanoidStateType.Jumping)
                end

                wait()

                u189 = false
            end
        end
    end)

    local u190 = nil

    u46 = function(p191)
        if p191 == nil then
            p191 = u52.Value
        end
        if u10 then
            if p191 then
                local v192 = next
                local v193, v194 = u10:GetChildren()

                while true do
                    local v195

                    v194, v195 = v192(v193, v194)

                    if v194 == nil then
                        break
                    end
                    if v195:IsA('BasePart') and v195.Name ~= 'HumanoidRootPart' then
                        v195.Transparency = 0.5
                    end
                end

                local _HumanoidRootPart2 = u10:WaitForChild('HumanoidRootPart')
                local v197 = u10:GetPivot()

                u10:PivotTo(CFrame.new(v197.Position + Vector3.new(10000, 0, 10000)) * CFrame.Angles(0, math.rad(math.random(-180, 180)), 0))
                wait(0.2)

                u190 = _HumanoidRootPart2:Clone()
                u190.CanCollide = false
                u190.Parent = workspace

                local _Weld = Instance.new('Weld')

                _Weld.Parent = u190
                _Weld.Part0 = _HumanoidRootPart2
                _Weld.Part1 = u190

                u10:PivotTo(v197)
            elseif u190 then
                local v199 = next
                local v200, v201 = u10:GetChildren()

                while true do
                    local v202

                    v201, v202 = v199(v200, v201)

                    if v201 == nil then
                        break
                    end
                    if v202:IsA('BasePart') and v202.Name ~= 'HumanoidRootPart' then
                        v202.Transparency = 0
                    end
                end

                u190:Destroy()
            end
        end
    end

    _LocalPlayer:GetPropertyChangedSignal('Team'):Connect(v134)
    ConsoleSet(v132('ASYNC-HAX Initialized'))

    local v203 = next
    local v204, v205 = _Players:GetPlayers()
    local v206 = {}

    while true do
        local v207

        v205, v207 = v203(v204, v205)

        if v205 == nil then
            break
        end

        table.insert(v206, string.format('%s (@%s)', v207.DisplayName, v207.Name))
    end

    Print('Current players are:\n' .. table.concat(v206, '\n'))
    _Players.PlayerAdded:Connect(function(p208)
        Print(string.format('%s (@%s) joined', p208.DisplayName, p208.Name))
    end)
    _Players.PlayerRemoving:Connect(function(p209)
        Print(string.format('%s (@%s) left', p209.DisplayName, p209.Name))
    end)
else
    v28('This game is not a PLv3 reupload!\nThis script cannot run here!')
end
