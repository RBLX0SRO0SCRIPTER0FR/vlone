
local _WoWTeamHubv60 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Siygcv/Dbu-script-/refs/heads/main/Hub'))():CreateWindow('WoW Team Hub v6.0')
local _ = {}
local _Main = _WoWTeamHubv60:CreateTab('Main')
local _Player = _WoWTeamHubv60:CreateTab('Player')
local _Settings = _WoWTeamHubv60:CreateTab('Settings')

_Main:AddLabel('Farm')
_Main:AddToggle('Auto Farm', false, function(_) end)
_Main:AddToggle('Auto Skills', false, function(_) end)
_Main:AddToggle('Auto Block', false, function(_) end)
_Main:AddToggle('Auto Form', false, function(_) end)
_Main:AddToggle('Auto Paid Form', false, function(_) end)
_Main:AddToggle('NO TRANFORMATION EARTH', false, function(_) end)
_Main:AddToggle('Auto Rebirth', false, function(_) end)
_Main:AddToggle('Auto Multi Rebirth', false, function(_) end)
_Main:AddToggle('Auto Tp TOP', false, function(_) end)
_Main:AddToggle('Auto Broly Raid', false, function(_) end)
_Main:AddToggle('Auto Fps Booster', false, function(_) end)
_Main:AddToggle('Auto Close UI', false, function(_) end)
_Main:AddSlider('Walk Speed', 16, 200, 16, function(p5)
    local _Character = game.Players.LocalPlayer.Character

    if _Character then
        _Character = game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid')
    end
    if _Character then
        _Character.WalkSpeed = p5
    end
end)
_Main:AddDropdown('Team', {
    'Red',
    'Blue',
    'Green',
}, function(p7)
    print('Team:', p7)
end)
_Player:AddInput('Username', 'Entrez un nom...', function(p8)
    print('Username:', p8)
end)
_Player:AddKeybind('Toggle UI', Enum.KeyCode.RightShift, function()
    print('UI Toggle!')
end)
_Settings:AddParagraph('\u{c0} propos', 'WoW Team Hub v6.0 - Interface ultra-moderne!')

getgenv().Stats = {
    {
        '',
        9999,
        math.huge,
        false,
    },
}

while not game:IsLoaded() do
    wait()
end
while not game.Players.LocalPlayer do
    wait()
end

local _LocalPlayer = game.Players.LocalPlayer
local u10 = game.ReplicatedStorage:WaitForChild('Datas'):WaitForChild(_LocalPlayer.UserId)
local v11, v12, v13 = pairs({
    'Rebirth',
    'Strength',
    'Speed',
    'Defense',
    'Energy',
    'Zeni',
    'Allignment',
})

while true do
    local v14

    v13, v14 = v11(v12, v13)

    if v13 == nil then
        break
    end

    while not u10:FindFirstChild(v14) do
        wait()
    end
end

pcall(function()
    game.CoreGui.infogui:Destroy()
end)
Instance.new('ScreenGui', game.CoreGui)

game.workspace.Gravity = 0

local _Stats = getgenv().Stats
local _ = getgenv().WebHooks

function checkplr()
    found = false

    local v16, v17, v18 = pairs(_Stats)

    while true do
        local v19

        v18, v19 = v16(v17, v18)

        if v18 == nil then
            break
        end
        if v19[1] == _LocalPlayer.Name then
            found = false

            return v19
        end
    end

    local v20 = {
        _LocalPlayer.Name,
        math.huge,
        math.huge,
        false,
    }

    if not found then
        return v20
    end
end
function getrebprice()
    return u10.Rebirth.Value * 3000000 + 2000000
end

local u21 = {
    'Strength',
    'Speed',
    'Defense',
    'Energy',
}

function getloweststat()
    local _huge = math.huge
    local v23, v24, v25 = pairs(u21)

    while true do
        local v26

        v25, v26 = v23(v24, v25)

        if v25 == nil then
            break
        end
        if not u10:FindFirstChild(v26) then
            return
        end

        local v27 = u10[v26]

        if v27.Value < _huge then
            _huge = v27.Value
        end
    end

    return _huge
end

local u28 = {
    '',
    'K',
    'M',
    'B',
    'T',
    'qd',
    'Qn',
}

function format(p29)
    for v30 = 1, #u28 do
        if tonumber(p29) < 10 ^ (v30 * 3) then
            if p29 >= 1000000000000000 then
                return math.floor(p29 / (10 ^ ((v30 - 1) * 3) / 1000)) / 1000 .. u28[v30]
            else
                return math.floor(p29 / (10 ^ ((v30 - 1) * 3) / 100)) / 100 .. u28[v30]
            end
        end
    end
end
function format2(p31)
    return tostring(p31):reverse():gsub('%d%d%d', '%1,'):reverse():gsub('^,', '')
end
function Time()
    local v32 = math.floor(tick() % 86400 / 3600)
    local v33 = math.floor(tick() % 3600 / 60)
    local v34 = math.floor(tick() % 60)
    local v35 = 11 < v32 and 'PM' or 'AM'
    local v36 = v32 % 12 == 0 and 12 or v32 % 12

    if v36 < 10 then
        v36 = '0' .. v36 or v36
    end
    if v33 < 10 then
        v33 = '0' .. v33 or v33
    end
    if v34 < 10 then
        v34 = '0' .. v34 or v34
    end

    return v36 .. ':' .. v33 .. ':' .. v34 .. ' ' .. v35
end

if _LocalPlayer.PlayerGui:FindFirstChild('Start') then
    game:GetService('ReplicatedStorage').Package.Events.Start:InvokeServer()

    if workspace.Others:FindFirstChild('Title') then
        workspace.Others.Title:Destroy()
    end

    local _CurrentCamera = game.Workspace.CurrentCamera

    _CurrentCamera.CameraType = Enum.CameraType.Custom
    _CurrentCamera.CameraSubject = _LocalPlayer.Character.Humanoid
    _G.Ready = true

    game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, true)

    _LocalPlayer.PlayerGui:WaitForChild('Main').Enabled = true

    if _LocalPlayer.PlayerGui:FindFirstChild('Start') then
        _LocalPlayer.PlayerGui.Start:Destroy()
    end

    _LocalPlayer.PlayerGui.Main.bruh.Enabled = false
    _LocalPlayer.PlayerGui.Main.bruh.Enabled = true
end

function FindChar()
    while not _LocalPlayer.Character and (not _LocalPlayer.Character:FindFirstChild('Humanoid') and not _LocalPlayer.Character.Humanoid.Health > 0) do
        task.wait()
    end

    return _LocalPlayer.Character
end

local v38 = math.random(1, 1000000000)

_G.Key = v38

pcall(function()
    game.ReplicatedStorage.BossMaps.Parent = game.Workspace.Others
end)

game.Workspace.Others:WaitForChild('BossMaps').Parent = game.ReplicatedStorage

if checkplr()[4] == true then
    spawn(function()
        while ScGui do
            if #game.Players:GetChildren() > 1 then
                game:Shutdown()
            end

            task.wait()
        end
    end)
end

local u39 = {
    {
        100000,
        '100k+',
    },
    {
        50000,
        '50k+',
    },
    {
        40000,
        '40k+',
    },
    {
        33333,
        '33k+',
    },
    {
        20000,
        '20k+',
    },
    {
        10000,
        '10k+',
    },
    {
        5000,
        '5k+',
    },
    {
        2500,
        '2500+',
    },
    {
        1000,
        '1k+',
    },
    {
        100,
        '100+',
    },
    {
        3,
        '3+',
    },
    {
        0,
        '0+',
    },
}
local u40 = {
    {
        3e16,
        '@everyone {30qd+}/',
    },
    {
        1e16,
        '{10qd+}',
    },
    {
        1000000000000000,
        '1qd+',
    },
    {
        100000000000000,
        '[100T+]',
    },
    {
        10000000000000,
        '[10T+]',
    },
    {
        1000000000000,
        '[1T+]',
    },
    {
        100000000000,
        '(100B+)',
    },
    {
        1000000000,
        '(1B+)',
    },
    {
        1000000,
        '(1M+)',
    },
    {
        0,
        '(<1M)',
    },
}

local function u49(p41)
    local v42 = game.ReplicatedStorage.Datas:WaitForChild(p41.UserId)
    local _huge2 = math.huge
    local v44, v45, v46 = pairs(u21)

    while true do
        local v47

        v46, v47 = v44(v45, v46)

        if v46 == nil then
            break
        end
        if not v42:FindFirstChild(v47) then
            return
        end

        local v48 = v42[v47]

        if v48.Value < _huge2 then
            _huge2 = v48.Value
        end
    end

    return _huge2
end
local function v68(p50)
    local v51 = game.ReplicatedStorage.Datas:WaitForChild(p50.UserId)
    local v52 = '(' .. p50.Name .. ', ' .. p50.DisplayName .. ' ' .. p50.UserId .. ')'

    if p50.Name == p50.DisplayName then
        v52 = '(' .. p50.Name .. ' ' .. p50.UserId .. ')'
    end

    local v53 = (v51.Strength.Value + v51.Speed.Value + v51.Defense.Value + v51.Energy.Value) / 4
    local v54 = format(v53)
    local v55 = format(v51.Zeni.Value)
    local _Value = v51.Rebirth.Value
    local v57 = '(' .. format2(_Value) .. ')'
    local v58, v59, v60 = pairs(u40)
    local v61 = ''

    while true do
        local v62

        v60, v62 = v58(v59, v60)

        if v60 == nil then
            break
        end
        if u49(p50) >= v62[1] then
            v61 = v61 .. '' .. v62[2]

            break
        end
    end

    local v63, v64, v65 = pairs(u39)

    while true do
        local v66

        v65, v66 = v63(v64, v65)

        if v65 == nil then
            break
        end
        if v66[1] <= _Value then
            v61 = v61 .. ' [' .. v66[2] .. '] '

            break
        end
    end

    local v67 = v61 .. v57 .. ' ' .. v52 .. ', ' .. v54 .. ', ' .. v55

    if _Value < 10000 then
        local _ = not (100000000000000 <= v53)
    end

    return v67
end

statlogged = {}
logged = {}

local v69, v70, v71 = pairs(game.Players:GetChildren())
local v72 = u49
local v73 = {}
local v74 = {}

while true do
    local v75

    v71, v75 = v69(v70, v71)

    if v71 == nil then
        break
    end

    table.insert(v73, v72(v75))
end

table.sort(v73, function(p76, p77)
    return p77 < p76
end)

local v78, v79, v80 = pairs(v73)

while true do
    local v81

    v80, v81 = v78(v79, v80)

    if v80 == nil then
        customurl = nil
        kick = false

        local _ = {
            1,
            true,
            CFrame.new(Vector3.new(0, 0, 0), Vector3.new(-0.7386234402656555, -0.15270498394966125, -0.6565948128700256)),
        }
        local _NPCs = game.Workspace.Others.NPCs
        local u83 = game.PlaceId == 3311165597 and 'Planet' or (game.PlaceId == 5151400895 and 'Bills' or (game.PlaceId == 114014249462644 and 'T.O.P' or (game.PlaceId == 138941735852322 and 'Namek' or '')))
        local u84 = nil
        local u85 = u83 == 'Bills' and {
            {
                'Nohag (Beast)',
                13500000000,
            },
            {
                'Vegetable (Ultra Ego)',
                9500000000,
            },
            {
                'Wukong (MUI)',
                7900000000,
            },
            {
                'Vekuta (SSJBUI)',
                6700000000,
            },
            {
                'Wukong Rose',
                5500000000,
            },
            {
                'Vekuta (LBSSJ4)',
                4200000000,
            },
            {
                'Wukong (LBSSJ4)',
                3400000000,
            },
            {
                'Vegetable (LBSSJ4)',
                2700000000,
            },
            {
                'Vis (20%)',
                2400000000,
            },
            {
                'Vills (50%)',
                1925000000,
            },
            {
                'Wukong (Omen)',
                1450000000,
            },
            {
                'Vegetable (GoD in-training)',
                850000000,
            },
        } or (u83 == 'Planet' and {
            {
                'SSJG Kakata',
                250000000,
            },
            {
                'Chilly',
                47000000,
            },
            {
                'Perfect Atom',
                53500000,
            },
            {
                'SSJ2 Wukong',
                62000000,
            },
            {
                'Kai-fist Master',
                68000000,
            },
            {
                'SSJB Wukong',
                80000000,
            },
            {
                'Broccoli',
                120000000,
            },
            {
                'Top X Fighter',
                550000,
            },
            {
                'Super Vegetable',
                750000,
            },
            {
                'Mapa',
                250000,
            },
            {
                'Radish',
                120000,
            },
            {
                'Kid Nohag',
                50000,
            },
            {
                'Klirin',
                0,
            },
        } or (u83 == 'T.O.P' and {
            {
                'SSJBK Wukong',
                780000000,
            },
            {
                'Kall (LSSJ)',
                650000000,
            },
            {
                'Nohag (Potential Awoken)',
                530000000,
            },
            {
                'Caulla (Base)',
                410000000,
            },
            {
                'Piclow (Base)',
                320000000,
            },
        } or (u83 == 'Namek' and {
            {
                'Frieza',
                23250000,
            },
            {
                'Captin Ginyu',
                13250000,
            },
            {
                'Nail',
                8250000,
            },
            {
                'Piclow (Fused with Kami)',
                5750000,
            },
            {
                'Zerbon',
                5750000,
            },
            {
                'Cui',
                3000000,
            },
            {
                'Recoome',
                1500000,
            },
            {
                'Burter',
                675000,
            },
            {
                'Jiece',
                350000,
            },
            {
                'Godlo',
                212500,
            },
        } or {})))

        task.spawn(function()
            while _G.savedStates['Auto Tp TOP'] do
                if u83 ~= 'T.O.P' then
                    game.ReplicatedStorage.Package.Events.TP:InvokeServer('T.O.P')
                end

                task.wait(3)
            end
        end)

        local _LocalPlayer2 = game.Players.LocalPlayer
        local u87 = game.ReplicatedStorage.Datas:WaitForChild(_LocalPlayer2.UserId)
        local _Events = game.ReplicatedStorage.Package.Events

        task.spawn(function()
            while task.wait() do
                if _G.savedStates['Auto Farm'] then
                    if getloweststat() >= 850000 and (u87.Zeni.Value >= 15000 and u83 == 'Planet') then
                        _Events.TP:InvokeServer('Namek')
                        task.wait(5)
                    end
                    if getloweststat() < 750000 and u83 == 'Namek' then
                        _Events.TP:InvokeServer('Earth')
                        task.wait(5)
                    end
                end
            end
        end)

        game.Workspace.FallenPartsDestroyHeight = 0 / 0

        local _Part = Instance.new('Part')

        _Part.Parent = Workspace
        _Part.Position = Vector3.new(0, 20000, 0)
        _Part.Anchored = true
        _Part.Transparency = 0.9

        local _ = game:GetService('ReplicatedStorage').Package.Events

        task.spawn(function()
            while true do
                repeat
                    task.wait(3)
                until _G.savedStates['Auto Rebirth']

                local v90, _ = pcall(function()
                    game:GetService('ReplicatedStorage').Package.Events.reb:InvokeServer()
                end)

                if v90 then
                    return
                end
            end
        end)

        local _ = game:GetService('ReplicatedStorage').Package.Events

        task.spawn(function()
            while true do
                repeat
                    task.wait(25)
                until _G.savedStates['Auto Multi Rebirth']

                local v91, _ = pcall(function()
                    game:GetService('ReplicatedStorage').Package.Events.Multireb:InvokeServer()
                end)

                if v91 then
                    return
                end
            end
        end)

        local _LocalPlayer3 = game:GetService('Players').LocalPlayer
        local u93 = true
        local _Events2 = game:GetService('ReplicatedStorage').Package.Events

        local function u95()
            if game.PlaceId ~= 133153710156455 then
                return nil
            else
                return workspace:WaitForChild('Living'):WaitForChild('Broccoli')
            end
        end
        local function u96()
            if _G.savedStates['Auto Broly Raid'] and u10.Zeni.Value >= 55000 then
                _Events2.TP:InvokeServer('BrolyRaid')
            end
        end

        task.spawn(function()
            while task.wait(1) do
                u96()
            end
        end)
        task.spawn(function()
            while task.wait() do
                if _G.savedStates['Auto Broly Raid'] then
                    task.spawn(function()
                        pcall(function()
                            local _Character2 = _LocalPlayer3.Character

                            if _Character2 and _Character2:FindFirstChild('Humanoid') then
                                local v98 = u95()

                                if v98 then
                                    _Character2.Humanoid:ChangeState(11)

                                    _Character2.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)

                                    local v99 = v98 and _Character2:FindFirstChild('HumanoidRootPart') and v98:FindFirstChild('HumanoidRootPart')

                                    if v99 then
                                        local v100 = -v99.CFrame.LookVector * 4
                                        local v101 = v99.Position + v100

                                        _Character2.HumanoidRootPart.CFrame = CFrame.new(v101, v99.Position)
                                    end
                                    if v98 and _Character2:FindFirstChild('Effects') then
                                        local v102, v103, v104 = pairs(_Character2.Effects:GetChildren())

                                        while true do
                                            local v105

                                            v104, v105 = v102(v103, v104)

                                            if v104 == nil then
                                                break
                                            end
                                            if v105.Name == 'Blast' then
                                                v105.CFrame = v98.HumanoidRootPart.CFrame
                                            end
                                        end
                                    end
                                    if _G.savedStates['Auto Broly Raid'] and (v98 and v98:FindFirstChild('Humanoid')) then
                                        local v106 = workspace.Living:FindFirstChild(_LocalPlayer.Name)

                                        if not v106 then
                                            return
                                        end

                                        local _Ki = v106.Stats:FindFirstChild('Ki')

                                        if not _Ki then
                                            return
                                        end
                                        if _Ki.Value < _Ki.MaxValue * 0.15 then
                                            return
                                        end

                                        local _Transformation = _LocalPlayer.Status:FindFirstChild('Transformation')

                                        if _Transformation then
                                            local _ = _Transformation.Value ~= 'None'
                                        end

                                        local v109, v110, v111 = pairs(equipadas)

                                        while true do
                                            v111 = v109(v110, v111)

                                            if v111 == nil then
                                                break
                                            end

                                            local v112, v113, v114 = ipairs(_LocalPlayer.Backpack:GetChildren())
                                            local v115 = v111

                                            while true do
                                                local u116

                                                v114, u116 = v112(v113, v114)

                                                if v114 == nil then
                                                    break
                                                end
                                                if u116:IsA('Tool') and u116.Name == v115 then
                                                    task.spawn(function()
                                                        activar(u116)
                                                    end)
                                                end
                                            end
                                        end
                                    end
                                end
                            else
                                return
                            end
                        end)
                    end)
                end
            end
        end)
        wait(0.5)

        local _ScreenGui = Instance.new('ScreenGui')
        local _TextLabel = Instance.new('TextLabel')
        local _Frame = Instance.new('Frame')
        local _TextLabel2 = Instance.new('TextLabel')
        local _TextLabel3 = Instance.new('TextLabel')

        _ScreenGui.Parent = game.CoreGui
        _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        _TextLabel.Parent = _ScreenGui
        _TextLabel.Active = true
        _TextLabel.BackgroundColor3 = Color3.new(0, 0, 0.4)
        _TextLabel.Draggable = true
        _TextLabel.Position = UDim2.new(0.7, 0, 0.1, 0)
        _TextLabel.Size = UDim2.new(0, 400, 0, 50)
        _TextLabel.Transparency = 1
        _TextLabel.Font = Enum.Font.Fantasy
        _TextLabel.Text = 'ANTIAFK'
        _TextLabel.TextColor3 = Color3.new(1, 1, 1)
        _TextLabel.TextSize = 24
        _Frame.Parent = _TextLabel
        _Frame.Transparency = 1
        _Frame.BackgroundColor3 = Color3.new(0, 0, 0.3)
        _Frame.Position = UDim2.new(0, 0, 1, 0)
        _Frame.Size = UDim2.new(0, 400, 0, 100)
        _TextLabel2.Parent = _Frame
        _TextLabel2.BackgroundColor3 = Color3.new(0, 0, 0.4)
        _TextLabel2.Position = UDim2.new(0, 0, 0.8, 0)
        _TextLabel2.Size = UDim2.new(0, 400, 0, 20)
        _TextLabel2.Font = Enum.Font.GothamBold
        _TextLabel2.Transparency = 1
        _TextLabel2.Text = 'Made by Genesis_ui'
        _TextLabel2.TextColor3 = Color3.new(0.8, 0.8, 1)
        _TextLabel2.TextSize = 18
        _TextLabel3.Parent = _Frame
        _TextLabel3.BackgroundColor3 = Color3.new(0, 0, 0.5)
        _TextLabel3.Position = UDim2.new(0, 0, 0.2, 0)
        _TextLabel3.Size = UDim2.new(0, 400, 0, 40)
        _TextLabel3.Transparency = 1
        _TextLabel3.Font = Enum.Font.Gotham
        _TextLabel3.Text = 'Status: Active'
        _TextLabel3.TextColor3 = Color3.new(0.8, 1, 0.8)
        _TextLabel3.TextSize = 22

        local _VirtualUser = game:service('VirtualUser')

        game:service('Players').LocalPlayer.Idled:connect(function()
            _VirtualUser:CaptureController()
            _VirtualUser:ClickButton2(Vector2.new())

            _TextLabel3.Text = 'Kicked AFK detection! Still active.'

            wait(2)

            _TextLabel3.Text = 'Status: Active'
        end)

        local _Players = game:GetService('Players')
        local _ReplicatedStorage = game:GetService('ReplicatedStorage')
        local _VirtualInputManager = game:GetService('VirtualInputManager')

        game:GetService('UserInputService')
        game:GetService('GuiService')

        local _LocalPlayer4 = _Players.LocalPlayer
        local _equipskill = _ReplicatedStorage:WaitForChild('Package'):WaitForChild('Events'):WaitForChild('equipskill')
        local u128 = {
            'Error Core: NULLSTATE',
            'Ikari SSJ3',
            'Ikari SSJ',
            'Ikari',
            'Time Breaker',
            'True SSJG',
            'Blanco',
            'CSSJB3',
            'SSJ6',
            'SSJB4',
            'SSJR4',
            'LSSJ5',
            'True God of Creation',
            'True God of Destruction',
            'CSSJB2',
            'CSSJB',
            'Super Broly',
            'LSSJB',
            'False God of Destruction',
            'False God of Creation',
            'SSJG4',
            'LSSJ4',
            'LSSJ3',
            'Mystic Kaioken',
            'LSSJ2',
            'LSSJ Kaioken',
            'SSJ2 Kaioken',
        }
        local u129 = {
            'Primal Ruin',
            'Primal Radiance',
            'True Jui',
            'True Mui',
            'Corrupt Astral',
            'Pure Astral',
            'Beast',
            'SSJBUI',
            'Ultra Ego',
            'SSJR3',
            'SSJB3',
            'God of Destruction',
            'God of Creation',
            'Jiren Ultra Instinct',
            'Mastered Ultra Instinct',
            'SSJR2',
            'SSJB2',
            'Ultra Instinct Omen',
            'Evil SSJ',
            'Blue Evolution',
            'Dark Rose',
            'Kefla SSJ2',
            'SSJ Berserker',
            'True Rose',
            'SSJB Kaioken',
            'SSJ Rose',
            'SSJ Blue',
            'Corrupt SSJ',
            'SSJ Rage',
            'SSJG',
            'SSJ4',
            'Mystic',
            'LSSJ',
            'SSJ3',
            'Spirit SSJ',
            'SSJ2 Majin',
            'SSJ2',
            'SSJ Kaioken',
            'SSJ',
            'FSSJ',
            'Kaioken',
        }
        local u130 = 0

        local function u131()
            if tick() - u130 >= 0.25 then
                u130 = tick()

                _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.G, false, game)
                task.wait(0.05)
                _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.G, false, game)
            end
        end
        local function u133(p132)
            return p132.Strength.Value > 5000 and (p132.Defense.Value > 5000 and (p132.Energy.Value > 5000 and p132.Speed.Value > 5000))
        end
        local function u135()
            local v134 = _LocalPlayer4.Character or _LocalPlayer4.CharacterAdded:Wait()

            while not (v134 and v134:FindFirstChild('Stats')) do
                v134 = _LocalPlayer4.CharacterAdded:Wait()
            end

            v134:WaitForChild('Stats')

            return v134
        end
        local function u139(p136)
            local v137, v138 = pcall(function()
                return _equipskill:InvokeServer(p136)
            end)

            if not (v137 and v138) then
                return false
            end

            u131()

            return true
        end
        local function u147(p140)
            local v141, v142, v143 = ipairs(p140)

            while true do
                local u144

                v143, u144 = v141(v142, v143)

                if v143 == nil then
                    break
                end

                local v145, v146 = pcall(function()
                    return _equipskill:InvokeServer(u144)
                end)

                if v145 and v146 then
                    return u144
                end
            end

            return nil
        end

        task.spawn(function()
            while true do
                task.wait(5)

                if game.PlaceId == 3311165597 and _G.savedStates['NO TRANFORMATION EARTH'] then
                    break
                end
                if _G.savedStates['Auto Paid Form'] then
                    pcall(function()
                        local _Stats2 = u135():FindFirstChild('Stats')
                        local v149 = _LocalPlayer4:FindFirstChild('Status') or _LocalPlayer4:WaitForChild('Status')

                        if _Stats2 and (v149 and u133(_Stats2)) then
                            local v150 = v149:FindFirstChild('Transformation') and (v149.Transformation.Value or '') or ''
                            local v151 = v149:FindFirstChild('Transforming') and v149.Transforming.Value or false
                            local v152 = u147(u128)

                            if v152 and (v152 ~= v150 or v151) then
                                u139(v152)
                            end
                        end
                    end)
                end
            end
        end)
        task.spawn(function()
            while true do
                task.wait(5)

                if game.PlaceId == 3311165597 and _G.savedStates['NO TRANFORMATION EARTH'] then
                    break
                end
                if _G.savedStates['Auto Form'] then
                    pcall(function()
                        local _Stats3 = u135():FindFirstChild('Stats')
                        local v154 = _LocalPlayer4:FindFirstChild('Status') or _LocalPlayer4:WaitForChild('Status')

                        if _Stats3 and (v154 and u133(_Stats3)) then
                            local v155 = v154:FindFirstChild('Transformation') and (v154.Transformation.Value or '') or ''
                            local v156 = v154:FindFirstChild('Transforming') and v154.Transforming.Value or false
                            local v157 = u147(u129)

                            if v157 and (v157 ~= v155 or v156) then
                                u139(v157)
                            end
                        end
                    end)
                end
            end
        end)
        task.spawn(function()
            while true do
                if getloweststat() >= checkplr()[3] then
                    return
                end
                if _G.savedStates['Auto Farm'] then
                    if u10.Quest.Value == '' or not u84 then
                        local v158, v159, v160 = pairs(u85)

                        while true do
                            local u161

                            v160, u161 = v158(v159, v160)

                            if v160 == nil then
                                break
                            end
                            if getloweststat() / 2 >= u161[2] and (game.Workspace.Living:FindFirstChild(u161[1]) and (game.Workspace.Living[u161[1] ]:FindFirstChild('Humanoid') and game.Workspace.Living[u161[1] ].Humanoid.Health > 0)) then
                                if u10.Quest.Value ~= u161[1] then
                                    pcall(function()
                                        game:GetService('ReplicatedStorage').Package.Events.Qaction:InvokeServer(_NPCs[u161[1] ])
                                    end)
                                end
                                if u10.Quest.Value ~= u161[1] then
                                    task.wait(0.05)

                                    u84 = nil
                                else
                                    u84 = game.Workspace.Living[u161[1] ]

                                    if u93 ~= false then
                                        u93 = true
                                    end
                                end

                                task.wait(0.1)

                                break
                            end
                        end
                    elseif game.Workspace.Living:FindFirstChild(u10.Quest.Value) then
                        u84 = game.Workspace.Living[u10.Quest.Value]
                    else
                        u10.Quest.Value = ''

                        wait(0.1)
                    end
                end

                task.wait()
            end
        end)
        task.spawn(function()
            while true do
                if _G.savedStates['Auto Farm'] then
                    local v162 = game:GetService('ReplicatedStorage'):WaitForChild('Datas'):FindFirstChild(_LocalPlayer4.UserId)
                    local _Events3 = game:GetService('ReplicatedStorage'):WaitForChild('Package'):WaitForChild('Events')

                    if v162 and v162:FindFirstChild('Quest') then
                        while _G.savedStates['Auto Farm'] do
                            pcall(function()
                                _Events3.cha:InvokeServer('Blacknwhite27')
                            end)
                            task.wait()
                        end
                    end
                end

                task.wait()
            end
        end)

        local _Players2 = game:GetService('Players')
        local _VirtualUser2 = game:GetService('VirtualUser')
        local _LocalPlayer5 = _Players2.LocalPlayer

        if _LocalPlayer5 then
            _LocalPlayer5.Idled:Connect(function()
                _VirtualUser2:CaptureController()
                _VirtualUser2:ClickButton1(Vector2.new(0, 0))
            end)

            local _LocalPlayer6 = game.Players.LocalPlayer
            local _Datas = game:GetService('ReplicatedStorage'):WaitForChild('Datas')
            local _Events4 = game:GetService('ReplicatedStorage'):WaitForChild('Package'):WaitForChild('Events')

            local function u171()
                task.defer(function()
                    pcall(function()
                        if _G.savedStates['Auto Farm'] then
                            local v170 = _Datas:FindFirstChild(_LocalPlayer6.UserId)

                            if v170 and (v170:FindFirstChild('Quest') and v170.Quest.Value ~= '') then
                                _Events4.p:FireServer('Blacknwhite27', 1)
                            end
                        end
                    end)
                    task.wait()
                    u171()
                end)
            end

            u171()

            local _LocalPlayer7 = game.Players.LocalPlayer

            task.spawn(function()
                if _G.savedStates['Auto Block'] and (_LocalPlayer7:FindFirstChild('Status') and _LocalPlayer7.Status:WaitForChild('Blocking')) then
                    _LocalPlayer7.Status.Blocking.Value = true
                end
            end)

            local _ = game.Players.LocalPlayer

            game:GetService('ReplicatedStorage'):WaitForChild('Datas')
            game:GetService('ReplicatedStorage'):WaitForChild('Package'):WaitForChild('Events')
            task.spawn(function()
                while task.wait() do
                    local _Character3 = _LocalPlayer.Character
                    local u174

                    if _Character3 then
                        u174 = _Character3:FindFirstChild('Humanoid')
                    else
                        u174 = _Character3
                    end
                    if _Character3 and u174 then
                        pcall(function()
                            if _G.savedStates['Auto Farm'] and u84 and u84:FindFirstChild('HumanoidRootPart') then
                                local _HumanoidRootPart = _Character3:FindFirstChild('HumanoidRootPart')
                                local _HumanoidRootPart2 = u84:FindFirstChild('HumanoidRootPart')

                                if _HumanoidRootPart and _HumanoidRootPart2 then
                                    u174:ChangeState(Enum.HumanoidStateType.Physics)

                                    _HumanoidRootPart.Velocity = Vector3.zero

                                    local v177 = -_HumanoidRootPart2.CFrame.LookVector * 4

                                    _HumanoidRootPart.CFrame = CFrame.new(_HumanoidRootPart2.Position + v177, _HumanoidRootPart2.Position)

                                    local _Effects = _Character3:FindFirstChild('Effects')

                                    if _Effects then
                                        local v179, v180, v181 = ipairs(_Effects:GetChildren())

                                        while true do
                                            local v182

                                            v181, v182 = v179(v180, v181)

                                            if v181 == nil then
                                                break
                                            end
                                            if v182.Name == 'Blast' then
                                                v182.CFrame = _HumanoidRootPart2.CFrame
                                            end
                                        end
                                    end
                                end
                            end
                        end)
                    end
                end
            end)

            local u183 = {
                {
                    'Wolf Fang Fist',
                    1000,
                },
                {
                    'Meteor Crash',
                    100000,
                },
                {
                    'High Power Rush',
                    150000,
                },
                {
                    'Mach Kick',
                    200000,
                },
                {
                    'Super Dragon Fist',
                    565000,
                },
                {
                    'Spirit Barrage',
                    60000000,
                },
                {
                    'God Slicer',
                    60000000,
                },
            }
            local _ReplicatedStorage2 = game:GetService('ReplicatedStorage')
            local v185 = _ReplicatedStorage2
            local _Events5 = _ReplicatedStorage2.WaitForChild(v185, 'Package'):WaitForChild('Events')
            local _LocalPlayer8 = game.Players.LocalPlayer
            local u188 = {}

            _LocalPlayer8.CharacterAdded:Connect(function()
                u188 = {}

                task.wait(0.5)
            end)

            local function u194(p189)
                local v190 = p189 and (p189.Parent and p189:FindFirstChildWhichIsA('ModuleScript'))

                if v190 then
                    local v191, v192 = pcall(require, v190)

                    if v191 and type(v192.Activate) == 'function' then
                        local _Character4 = _LocalPlayer8.Character

                        if _Character4 and _Character4:FindFirstChild('Humanoid') then
                            pcall(v192.Activate, _LocalPlayer8, nil, p189.Name)
                        end
                    end
                end
            end
            local function u203()
                local _Datas2 = _ReplicatedStorage2:FindFirstChild('Datas')

                if not _Datas2 then
                    return 0
                end

                local v196 = _Datas2:FindFirstChild(tostring(_LocalPlayer8.UserId))

                if not v196 then
                    return 0
                end

                local v197, v198, v199 = ipairs({
                    'Strength',
                    'Speed',
                    'Defense',
                    'Energy',
                })
                local v200 = 0

                while true do
                    local v201

                    v199, v201 = v197(v198, v199)

                    if v199 == nil then
                        break
                    end

                    local v202 = v196:FindFirstChild(v201)

                    if v202 then
                        v200 = v200 + v202.Value
                    end
                end

                return v200
            end

            task.spawn(function()
                while task.wait(0.5) do
                    pcall(function()
                        local v204 = u203()

                        if v204 > 0 then
                            local v205, v206, v207 = ipairs(u183)

                            while true do
                                local v208

                                v207, v208 = v205(v206, v207)

                                if v207 == nil then
                                    break
                                end

                                local v209 = v208[1]

                                if v208[2] <= v204 and not u188[v209] and _Events5.equipskill:InvokeServer(v209) then
                                    u188[v209] = true
                                end
                            end
                        end
                    end)
                end
            end)
            task.spawn(function()
                while task.wait(0.5) do
                    pcall(function()
                        local _StarterGui = game:GetService('StarterGui')

                        if _StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.Backpack) then
                            _StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)
                        end
                    end)
                end
            end)
            task.spawn(function()
                while task.wait() do
                    pcall(function()
                        local _Character5 = _LocalPlayer8.Character

                        if _Character5 then
                            _Character5 = _Character5:FindFirstChild('Humanoid')
                        end
                        if _G.savedStates['Auto Skills'] and u84 and (u84:FindFirstChild('Humanoid') and (_Character5 and (_Character5.Health > 0 and u84.Humanoid.Health > 0))) then
                            local v212 = workspace.Living:FindFirstChild(_LocalPlayer8.Name)

                            if not v212 then
                                return
                            end

                            local _Ki2 = v212.Stats:FindFirstChild('Ki')

                            if not _Ki2 then
                                return
                            end
                            if _Ki2.Value < _Ki2.MaxValue * 0.15 then
                                return
                            end

                            local v214, v215, v216 = pairs(u188)

                            while true do
                                v216 = v214(v215, v216)

                                if v216 == nil then
                                    break
                                end

                                local v217, v218, v219 = ipairs(_LocalPlayer8.Backpack:GetChildren())
                                local v220 = v216

                                while true do
                                    local u221

                                    v219, u221 = v217(v218, v219)

                                    if v219 == nil then
                                        break
                                    end
                                    if u221:IsA('Tool') and u221.Name == v220 then
                                        task.spawn(function()
                                            u194(u221)
                                        end)
                                    end
                                end
                            end
                        end
                    end)
                end
            end)
        end
    end

    local v222, v223, v224 = pairs(game.Players:GetChildren())

    while true do
        local v225

        v224, v225 = v222(v223, v224)

        if v224 == nil then
            break
        end
        if v72(v225) == v81 then
            table.insert(logged, v225.Name)
            table.insert(v74, v68(v225))

            break
        end
    end
end
