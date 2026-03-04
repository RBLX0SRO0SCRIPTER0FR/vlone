
local v1 = {
    Team = 'Pirates',
    ['Safe Health'] = {40, 50},
    Skip = {
        Fruit = {
            Enabled = true,
            ['Avoid Fruit'] = {
                'Portal-Portal',
                'Kitsune-Kitsune',
            },
        },
        ['Avoid V4'] = true,
    },
    ['Hunt Method'] = {
        ['Use Move Predict'] = true,
        ['Hit and Run'] = true,
    },
    ['Spam All Skill On V4'] = {
        Enabled = true,
        Weapons = {
            'Melee',
            'Gun',
            'Sword',
            'Blox Fruit',
        },
    },
    Chat = {
        Enabled = false,
        Message = {
            'Yiner Hub-Auto bounty',
        },
    },
    ['Custom Y Run'] = {
        Enabled = false,
        ['Y Run'] = 100,
    },
    Misc = {
        ['Auto Store Fruit'] = true,
        ['Auto Random Fruit'] = true,
        ['White Screen'] = false,
        ['Click Delay'] = 0.1,
    },
    Items = {
        Use = {
            'Melee',
            'Gun',
            'Sword',
        },
        Melee = {
            Enable = true,
            Skills = {
                Z = {
                    Enable = true,
                    HoldTime = 1.5,
                },
                X = {
                    Enable = true,
                    HoldTime = 0.1,
                },
                C = {
                    Enable = true,
                    HoldTime = 0.1,
                },
            },
        },
        ['Blox Fruit'] = {
            Enable = false,
            Skills = {
                Z = {
                    Enable = true,
                    HoldTime = 1.2,
                },
                X = {
                    Enable = true,
                    HoldTime = 0,
                },
                C = {
                    Enable = true,
                    HoldTime = 0,
                },
                V = {
                    Enable = false,
                    HoldTime = 0,
                },
                F = {
                    Enable = false,
                    HoldTime = 0,
                },
            },
        },
        Sword = {
            Enable = true,
            Skills = {
                Z = {
                    Enable = true,
                    HoldTime = 0.1,
                },
                X = {
                    Enable = true,
                    HoldTime = 0.1,
                },
            },
        },
        Gun = {
            Enable = true,
            Skills = {
                Z = {
                    Enable = true,
                    HoldTime = 0.1,
                },
                X = {
                    Enable = true,
                    HoldTime = 0.1,
                },
            },
        },
    },
}

getgenv().Config = v1

local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _LocalPlayer = game:GetService('Players').LocalPlayer
local _PlayerGui = _LocalPlayer:WaitForChild('PlayerGui')

if _LocalPlayer.Team then
    local u5 = 'YINER HUB ON TOP'
    local u6 = game.Players.LocalPlayer.Name .. '_Main.json'

    function saveSettings()
        local v7 = game:GetService('HttpService'):JSONEncode(_G.Settings)

        if writefile then
            if not isfolder(u5) then
                makefolder(u5)
            end

            writefile(u5 .. '/' .. u6, v7)
        end
    end
    function loadSettings()
        local _HttpService = game:GetService('HttpService')

        if isfile(u5 .. '/' .. u6) then
            _G.Settings = _HttpService:JSONDecode(readfile(u5 .. '/' .. u6))
        else
            _G.Settings = {
                killCount = 0,
                timeElapsed = 0,
                bountyEarned = 0,
            }
        end
    end

    loadSettings()

    local u9 = 'YINER HUB ON TOP'
    local u10 = game.Players.LocalPlayer.Name .. '_Main.json'

    function saveSettings()
        local v11 = game:GetService('HttpService'):JSONEncode(_G.Settings)

        if writefile then
            if not isfolder(u9) then
                makefolder(u9)
            end

            writefile(u9 .. '/' .. u10, v11)
        end
    end
    function loadSettings()
        local _HttpService2 = game:GetService('HttpService')

        if isfile(u9 .. '/' .. u10) then
            _G.Settings = _HttpService2:JSONDecode(readfile(u9 .. '/' .. u10))
        else
            _G.Settings = {
                killCount = 0,
                timeElapsed = 0,
                bountyEarned = 0,
            }
        end
    end

    _G.FastAttack = true

    if _G.FastAttack then
        local u13 = (getgenv or (getrenv or getfenv))()

        local function u18(p14, p15)
            local v16, v17 = pcall(function()
                return p14:WaitForChild(p15)
            end)

            if not (v16 and v17) then
                warn('Kh\u{f4}ng t\u{ec}m th\u{1ea5}y: ' .. p15)
            end

            return v17
        end

        game:GetService('VirtualInputManager')
        game:GetService('CollectionService')

        local _ReplicatedStorage2 = game:GetService('ReplicatedStorage')

        game:GetService('TeleportService')

        local _RunService = game:GetService('RunService')
        local _LocalPlayer2 = game:GetService('Players').LocalPlayer

        if not _LocalPlayer2 then
            warn('Kh\u{f4}ng t\u{ec}m th\u{1ea5}y ng\u{1b0}\u{1edd}i ch\u{1a1}i c\u{1ee5}c b\u{1ed9}.')

            return
        end

        local v22 = u18(_ReplicatedStorage2, 'Remotes')

        if not v22 then
            return
        end

        u18(v22, 'Validator')
        u18(v22, 'CommF_')
        u18(v22, 'CommE')
        u18(workspace, 'ChestModels')

        local v23 = u18(workspace, '_WorldOrigin')
        local u24 = u18(workspace, 'Characters')
        local u25 = u18(workspace, 'Enemies')

        u18(workspace, 'Map')
        u18(v23, 'EnemySpawns')
        u18(v23, 'Locations')

        local _ = _RunService.RenderStepped
        local _ = _RunService.Heartbeat
        local _ = _RunService.Stepped
        local u26 = u18(u18(_ReplicatedStorage2, 'Modules'), 'Net')
        local _ = sethiddenproperty

        if not setupvalue and debug then
            local _ = debug.setupvalue
        end
        if not getupvalue and debug then
            local _ = debug.getupvalue
        end

        local u27 = {
            AutoClick = true,
            ClickDelay = 0.5,
        }

        ({}).FastAttack = (function()
            if u13.rz_FastAttack then
                return u13.rz_FastAttack
            end

            local u28 = {
                Distance = 100,
                attackMobs = true,
                attackPlayers = true,
                Equipped = nil,
            }
            local u29 = u18(u26, 'RE/RegisterAttack')
            local u30 = u18(u26, 'RE/RegisterHit')

            local function u33(p31)
                local v32 = p31 and p31:FindFirstChild('Humanoid')

                if v32 then
                    v32 = p31.Humanoid.Health > 0
                end

                return v32
            end
            local function u42(p34, p35)
                local v36, v37, v38 = p35:GetChildren()
                local v39 = nil

                while true do
                    local v40

                    v38, v40 = v36(v37, v38)

                    if v38 == nil then
                        break
                    end

                    local _Head = v40:FindFirstChild('Head')

                    if _Head and u33(v40) and (_LocalPlayer2:DistanceFromCharacter(_Head.Position) < u28.Distance and v40 ~= _LocalPlayer2.Character) then
                        table.insert(p34, {v40, _Head})

                        v39 = _Head
                    end
                end

                return v39
            end

            function u28.Attack(_, p43, p44)
                if p43 and #p44 ~= 0 then
                    u29:FireServer(u27.ClickDelay or 0)
                    u30:FireServer(p43, p44)
                end
            end
            function u28.AttackNearest(p45)
                local v46 = {}
                local v47 = u42(v46, u25)
                local v48 = u42(v46, u24)
                local _Character = _LocalPlayer2.Character

                if _Character then
                    local _Tool = _Character:FindFirstChildOfClass('Tool')

                    if _Tool and _Tool:FindFirstChild('LeftClickRemote') then
                        local v51, v52, v53 = ipairs(v46)

                        while true do
                            local v54

                            v53, v54 = v51(v52, v53)

                            if v53 == nil then
                                break
                            end

                            local _Unit = (v54[1].HumanoidRootPart.Position - _Character:GetPivot().Position).Unit

                            pcall(function()
                                _Tool.LeftClickRemote:FireServer(_Unit, 1)
                            end)
                        end
                    elseif #v46 <= 0 then
                        task.wait(0)
                    else
                        p45:Attack(v47 or v48, v46)
                    end
                end
            end
            function u28.BladeHits(p56)
                local v57 = u33(_LocalPlayer2.Character)

                if v57 then
                    v57 = _LocalPlayer2.Character:FindFirstChildOfClass('Tool')
                end
                if v57 and v57.ToolTip ~= 'Gun' then
                    p56:AttackNearest()
                else
                    task.wait(0)
                end
            end

            task.spawn(function()
                while task.wait(u27.ClickDelay) do
                    if u27.AutoClick then
                        u28:BladeHits()
                    end
                end
            end)

            u13.rz_FastAttack = u28

            return u28
        end)()
    end

    local _Players = game:GetService('Players')
    local _LocalPlayer3 = _Players.LocalPlayer
    local _ReplicatedStorage3 = game.ReplicatedStorage

    function Hop()
        function bQ(p61)
            if p61.Name == 'ErrorPrompt' then
                if p61.Visible and p61.TitleFrame.ErrorTitle.Text == 'Teleport Failed' then
                    p61.Visible = false
                end

                p61:GetPropertyChangedSignal('Visible'):Connect(function()
                    if p61.Visible and p61.TitleFrame.ErrorTitle.Text == 'Teleport Failed' then
                        p61.Visible = false
                    end
                end)
            end
        end

        local v62, v63, v64 = game.CoreGui.RobloxPromptGui.promptOverlay:GetChildren()

        while true do
            local v65

            v64, v65 = v62(v63, v64)

            if v64 == nil then
                break
            end

            bQ(v65)
        end

        game.CoreGui.RobloxPromptGui.promptOverlay.ChildAdded:Connect(bQ)

        while wt() do
            randomy = math.random(1000, 5000)

            if Config['Custom Y Run'].Enabled then
                randomy = Config['Custom Y Run']['Y Run']
            end

            to(CFrame.new(-12463.8740234375, randomy, -7523.77392578125))

            if not checkcombat() then
                for v66 = 1, math.huge do
                    to(CFrame.new(-12463.8740234375, 1000, -7523.77392578125))

                    game.Players.LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = ''

                    local v67, v68, v69 = inv(_ReplicatedStorage3.__ServerBrowser, {v66})

                    while true do
                        local v70

                        v69, v70 = v67(v68, v69)

                        if v69 == nil then
                            break
                        end
                        if v69 ~= game.JobId and v70.Count <= 10 then
                            inv(_ReplicatedStorage3.__ServerBrowser, {
                                'teleport',
                                v69,
                            })
                        end
                    end

                    wt()
                end
            end
        end
    end
    function Hop()
        local _PlaceId = game.PlaceId
        local u72 = {}
        local u73 = ''
        local _hour = os.date('!*t').hour

        function TPReturner()
            local v75

            if u73 ~= '' then
                v75 = game.HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100&cursor=' .. u73))
            else
                v75 = game.HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100'))
            end
            if v75.nextPageCursor and (v75.nextPageCursor ~= 'null' and v75.nextPageCursor ~= nil) then
                u73 = v75.nextPageCursor
            end

            local v76, v77, v78 = pairs(v75.data)
            local v79 = 0

            while true do
                local v80

                v78, v80 = v76(v77, v78)

                if v78 == nil then
                    break
                end

                local v81 = true
                local u82 = tostring(v80.id)

                if tonumber(v80.maxPlayers) > tonumber(v80.playing) then
                    local v83, v84, v85 = pairs(u72)

                    while true do
                        local v86

                        v85, v86 = v83(v84, v85)

                        if v85 == nil then
                            break
                        end
                        if v79 == 0 then
                            if tonumber(_hour) ~= tonumber(v86) then
                                u72 = {}

                                table.insert(u72, _hour)
                            end
                        elseif u82 == tostring(v86) then
                            v81 = false
                        end

                        v79 = v79 + 1
                    end

                    if v81 == true then
                        table.insert(u72, u82)
                        wait()
                        pcall(function()
                            wait()
                            game:GetService('TeleportService'):TeleportToPlaceInstance(_PlaceId, u82, game.Players.LocalPlayer)
                        end)
                        wait(4)
                    end
                end
            end
        end
        function Teleport()
            while wait() do
                pcall(function()
                    TPReturner()

                    if u73 ~= '' then
                        TPReturner()
                    end
                end)
            end
        end
        function WaitForNoCombat()
            repeat
                wait(3)
            until game.Players.LocalPlayer.Character and (game.Players.LocalPlayer.Character:GetAttribute('InCombat') or 0) == 0
        end

        WaitForNoCombat()
        Teleport()
    end

    getgenv().Bounty = {
        Targ = nil,
        Checked = {},
        Hop = false,
        CanUseWeapon = false,
        CanUseSkill = false,
        UsingSkill = false,
        WeaponUsing = '',
        ToolTipUsing = 'Melee',
        CFrameTarget = CFrame.new(Vector3.new(0, 0, 0)),
        Digit = CFrame.new(Vector3.new(0, 0, 0)),
    }

    local _PlaceId2 = game.PlaceId

    if _PlaceId2 == 2753915549 then
        distbyp = 1500
    elseif _PlaceId2 == 4442272183 then
        distbyp = 3500
    elseif _PlaceId2 == 7449423635 then
        distbyp = 6000
    end

    function getPortal(p88)
        local _Position = p88.Position
        local _PlaceId3 = game.PlaceId

        if _PlaceId3 == 2753915549 then
            gQ = {
                Vector3.new(-7894.6201171875, 5545.49169921875, -380.246346191406),
                Vector3.new(-4607.82275390625, 872.5422973632813, -1667.556884765625),
                Vector3.new(61163.8515625, 11.759522438049316, 1819.7841796875),
                Vector3.new(3876.280517578125, 35.10614013671875, -1939.3201904296875),
            }
        elseif _PlaceId3 == 4442272183 then
            gQ = {
                Vector3.new(-288.46246337890625, 306.130615234375, 597.9988403320313),
                Vector3.new(2284.912109375, 15.152046203613281, 905.48291015625),
                Vector3.new(923.21252441406, 126.9760055542, 32852.83203125),
                Vector3.new(-6508.5581054688, 89.034996032715, -132.83953857422),
            }
        elseif _PlaceId3 == 7449423635 then
            gQ = {
                Vector3.new(-5058.77490234375, 314.5155029296875, -3155.88330078125),
                Vector3.new(5756.83740234375, 610.4240112304688, -253.9253692626953),
                Vector3.new(-12463.8740234375, 374.9144592285156, -7523.77392578125),
                Vector3.new(28282.5703125, 14896.8505859375, 105.1042709350586),
                Vector3.new(-11993.580078125, 334.7812805175781, -8844.1826171875),
                Vector3.new(5314.58203125, 25.419387817382813, -125.94227600097656),
            }
        end

        local v91 = Vector3.new(0, 0, 0)
        local _huge = math.huge
        local v93, v94, v95 = pairs(gQ)

        while true do
            local v96

            v95, v96 = v93(v94, v95)

            if v95 == nil then
                break
            end
            if (v96 - _Position).Magnitude < _huge and v91 ~= v96 then
                _huge = (v96 - _Position).Magnitude
                v91 = v96
            end
        end

        return v91
    end
    function getSpawn(p97)
        local _huge2 = math.huge
        local v99, v100, v101 = pairs(game.Workspace._WorldOrigin.PlayerSpawns:FindFirstChild(tostring(_LocalPlayer3.Team)):GetChildren())
        local v102 = nil

        while true do
            local v103

            v101, v103 = v99(v100, v101)

            if v101 == nil then
                break
            end
            if tostring(v103) ~= 'Leviathan' and (v103:GetModelCFrame().Position - p97.Position).Magnitude < _huge2 then
                v102 = v103:GetModelCFrame()
                _huge2 = (v103:GetModelCFrame().Position - p97.Position).Magnitude
            end
        end

        return v102
    end
    function request(p104)
        game.ReplicatedStorage.Remotes.CommF_:InvokeServer(unpack({
            'requestEntrance',
            p104,
        }))
    end
    function calcpos(p105, p106)
        local v107 = p106 or game.Players.LocalPlayer.Character.PrimaryPart.CFrame

        return (Vector3.new(p105.X, 0, p105.Z) - Vector3.new(v107.X, 0, v107.Z)).Magnitude
    end
    function checkCombat()
        local _LocalPlayer4 = game:GetService('Players').LocalPlayer
        local v109 = _LocalPlayer4:FindFirstChild('PlayerGui') and _LocalPlayer4.PlayerGui:FindFirstChild('Main')

        if v109 then
            v109 = _LocalPlayer4.PlayerGui.Main:FindFirstChild('InCombat')
        end
        if not (v109 and (v109:IsA('TextLabel') and v109.Visible)) then
            return false
        end

        local v110 = v109.Text and string.lower(v109.Text) or ''

        return string.find(v110, 'risk') ~= nil
    end
    function to(p111)
        if p111 then
            local v112, v113, v114 = pairs(game:GetService('Players').LocalPlayer.Character:GetDescendants())

            while true do
                local v115

                v114, v115 = v112(v113, v114)

                if v114 == nil then
                    break
                end
                if v115:IsA('BasePart') then
                    v115.CanCollide = false
                end
            end

            if not game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChild('Matsune') then
                local _BodyVelocity = Instance.new('BodyVelocity', game.Players.LocalPlayer.Character.HumanoidRootPart)

                _BodyVelocity.Name = 'Yiner Hub'
                _BodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                _BodyVelocity.Velocity = Vector3.new(0, 0, 0)
            end

            Portal = getPortal(p111)
            Spawn = getSpawn(p111)

            for _ = 0, 3 do
                if getSpawn(p111) ~= Spawn then
                    return
                end
            end

            MyCFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
            Distance = calcpos(MyCFrame, p111)

            if Distance > distbyp and (Distance > calcpos(Portal, p111) and Distance > calcpos(Portal, p111)) then
                return request(Portal)
            end
            if Spawn then
                Pos0 = calcpos(Spawn, p111)
            end
            if Distance >= 500 then
                if Distance >= 1000 then
                    if Distance >= 1000 then
                        Speed = 350
                    end
                else
                    Speed = 350
                end
            else
                Speed = 350
            end
            if Speed ~= nil then
                tween = game:GetService('TweenService'):Create(game.Players.LocalPlayer.Character.HumanoidRootPart, TweenInfo.new(Distance / Speed, Enum.EasingStyle.Linear), {CFrame = p111})

                tween:Play()
            end

            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.X, p111.Y, game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.Z)
        end
    end
    function equip(p117)
        local v118, v119, v120 = _LocalPlayer3.Backpack:GetChildren()

        while true do
            local v121

            v120, v121 = v118(v119, v120)

            if v120 == nil then
                break
            end
            if v121:IsA('Tool') and v121.ToolTip == p117 then
                wfh(_LocalPlayer3):EquipTool(v121)

                return v121.Name
            end
        end

        return false
    end
    function down(p122, p123)
        pcall(function()
            game:GetService('VirtualInputManager'):SendKeyEvent(true, p122, false, game.Players.LocalPlayer.Character.HumanoidRootPart)
            task.wait(p123)
            game:GetService('VirtualInputManager'):SendKeyEvent(false, p122, false, game.Players.LocalPlayer.Character.HumanoidRootPart)
        end)
    end
    function Click()
        game:GetService('VirtualUser'):CaptureController()
        game:GetService('VirtualUser'):Button1Down(Vector2.new(0, 1, 0, 1))
    end
    function getAvailableSkills(p124)
        local _Skills = game.Players.LocalPlayer.PlayerGui.Main.Skills
        local v126, v127, v128 = pairs(_LocalPlayer3.Character:GetChildren())
        local v129 = {}

        while true do
            local v130

            v128, v130 = v126(v127, v128)

            if v128 == nil then
                break
            end
            if v130:IsA('Tool') then
                table.insert(v129, v130)
            end
        end

        local v131, v132, v133 = pairs(_LocalPlayer3.Backpack:GetChildren())

        while true do
            local v134

            v133, v134 = v131(v132, v133)

            if v133 == nil then
                break
            end
            if v134:IsA('Tool') then
                table.insert(v129, v134)
            end
        end

        local v135, v136, v137 = pairs(v129)

        while true do
            local v138

            v137, v138 = v135(v136, v137)

            if v137 == nil then
                break
            end
            if v138.ToolTip and (p124.Item[v138.ToolTip] and p124.Item[v138.ToolTip].Enable) then
                local v139, v140, v141 = pairs(p124.Item[v138.ToolTip])

                while true do
                    local v142

                    v141, v142 = v139(v140, v141)

                    if v141 == nil then
                        break
                    end
                    if v141 ~= 'Enable' and v142.Enable then
                        if _Skills:FindFirstChild(v138.Name) and _Skills[v138.Name]:FindFirstChild(v141) then
                            if _Skills[v138.Name][v141].Cooldown.AbsoluteSize.X <= 0 then
                                return {
                                    v141,
                                    v142,
                                    v138.ToolTip,
                                }
                            end
                        else
                            equip(v138.ToolTip)
                        end
                    end
                end
            end
        end

        return false
    end

    aim = true

    spawn(function()
        local v143 = getrawmetatable(game)
        local ___namecall = v143.__namecall

        setreadonly(v143, false)

        v143.__namecall = newcclosure(function(...)
            local v145 = getnamecallmethod()
            local v146 = {...}

            if tostring(v145) ~= 'FireServer' or (tostring(v146[1]) ~= 'RemoteEvent' or (tostring(v146[2]) == 'true' or (tostring(v146[2]) == 'false' or (not aim or CFrameHunt == nil)))) then
                return ___namecall(...)
            end

            v146[2] = CFrameHunt.Position

            return ___namecall(unpack(v146))
        end)
    end)

    function cd(p147, p148)
        local v149 = p148 or _LocalPlayer3.Character.PrimaryPart.CFrame

        return (Vector3.new(p147.X, 0, p147.Z) - Vector3.new(v149.X, 0, v149.Z)).Magnitude
    end
    function int(p150)
        if p150 then
            return tonumber(p150)
        end
    end
    function str(p151)
        if p151 then
            return tostring(p151)
        end
    end
    function wt(p152)
        if p152 then
            return task.wait(int(p152))
        else
            return task.wait()
        end
    end
    function ffc(p153, p154)
        if p153 and p154 then
            return p153:FindFirstChild(str(p154))
        end
    end
    function wfc(p155, p156)
        if p155 and p156 then
            return p155:WaitForChild(str(p156), 9)
        end
    end
    function wfh(p157)
        if p157 then
            return wfc(p157.Character, 'Humanoid')
        end
    end
    function wfhrp(p158)
        if p158 then
            return wfc(p158.Character, 'HumanoidRootPart')
        end
    end
    function checkmon(p159)
        if p159 then
            if p159 and (ffc(p159.Character, 'Humanoid') and (p159.Character.Humanoid.Health > 0 and ffc(p159.Character, 'HumanoidRootPart'))) then
                return true
            end
        end
    end
    function inv(p160, p161)
        if p160 and p161 then
            return p160:InvokeServer(unpack(p161))
        end
    end
    function checkfruit(p162)
        local v163 = p162 and (ffc(p162, 'Data') and ffc(p162.Data, 'DevilFruit'))

        if v163 then
            v163 = p162.Data.DevilFruit.Value
        end

        local _AvoidFruit = Config.Skip.Fruit['Avoid Fruit']
        local v165 = nil
        local v166 = nil

        while true do
            local v167

            v166, v167 = _AvoidFruit(v165, v166)

            if v166 == nil then
                break
            end
            if str(v167) == str(v163) then
                return true
            end
        end

        return false
    end
    function findtarget()
        table.insert(Bounty.Checked, Bounty.Targ)

        Bounty.CanUseWeapon = false
        Bounty.CanUseSkill = false

        if Config.Chat.Enabled then
            ffc(wfc(_ReplicatedStorage3, 'DefaultChatSystemChatEvents'), 'SayMessageRequest'):FireServer(Config.Chat.Message[math.random(1, #Config.Chat.Message)], 'All')
        end

        local _HttpService3 = game:GetService('HttpService')
        local _TeleportService = game:GetService('TeleportService')
        local _LocalPlayer5 = game:GetService('Players').LocalPlayer
        local _PlaceId4 = game.PlaceId

        function ServerHop()
            local v172, v173 = pcall(function()
                return _HttpService3:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. _PlaceId4 .. '/servers/Public?sortOrder=Asc&limit=100'))
            end)

            if v172 and (v173 and v173.data) then
                local v174, v175, v176 = ipairs(v173.data)

                while true do
                    local v177

                    v176, v177 = v174(v175, v176)

                    if v176 == nil then
                        break
                    end
                    if v177.playing < v177.maxPlayers then
                        _TeleportService:TeleportToPlaceInstance(_PlaceId4, v177.id, _LocalPlayer5)

                        return
                    end
                end
            end
        end

        _G.AutoServerHopEnabled = true
        _G.KillsBeforeHop = 20
        _G.TimeBetweenHop = 300

        local function u178()
            ServerHop()

            if _G.Settings then
                _G.Settings.killCount = 0
            end
        end

        spawn(function()
            while task.wait(1) do
                if _G.AutoServerHopEnabled and (_G.Settings and _G.Settings.killCount >= _G.KillsBeforeHop) then
                    u178()
                end
            end
        end)
        spawn(function()
            while task.wait(_G.TimeBetweenHop) do
                if _G.AutoServerHopEnabled then
                    u178()
                end
            end
        end)

        local u179 = findtarget

        function findtarget()
            local v180 = u179()

            if not v180 and _G.AutoServerHopEnabled then
                u178()
            end

            return v180
        end

        if not Bounty.Hop then
            local _huge3 = math.huge
            local v182 = _Players
            local v183, v184, v185 = ipairs(v182:GetChildren())
            local v186 = nil

            while true do
                local v187

                v185, v187 = v183(v184, v185)

                if v185 == nil then
                    break
                end
                if v187 ~= _LocalPlayer3 and (v187 ~= v186 and v187.Team) and (v187.Team.Name:find('es') and (not table.find(Bounty.Checked, v187) and (_LocalPlayer3.Team.Name == 'Pirates' or v187.Team.Name == 'Pirates')) and (math.abs(_LocalPlayer3.Data.Level.Value - v187.Data.Level.Value) < 600 and not (Config.Skip.Fruit.Enabled and checkfruit(v187)) and (not (Config.Skip['Avoid V4'] and (ffc(v187.Backpack, 'Awakening') or ffc(v187.Character, 'Awakening'))) and (cd(getSpawn(wfhrp(v187).CFrame), wfhrp(v187).CFrame) <= 3000 and (not ffc(v187.Character, 'TempSafeZone') and checkmon(v187)))))) then
                    local v188 = cd(wfhrp(v187).CFrame, wfhrp(_LocalPlayer3).CFrame)

                    if v188 < _huge3 then
                        _huge3 = v188
                        v186 = v187
                    end
                end
            end

            if v186 then
                Bounty.Targ = v186

                return false
            end
        end

        Bounty.Hop = true

        Hop()

        return false
    end
    function checknotify(p189, p190)
        local v191, v192, v193 = pairs(_LocalPlayer3.PlayerGui.Notifications:GetChildren())
        local v194 = p190 or ''

        while true do
            local v195

            v193, v195 = v191(v192, v193)

            if v193 == nil then
                break
            end
            if v195 and (v195.Text and (string.find(string.lower(v195.Text), string.lower(p189)) and string.find(string.lower(v195.Text), string.lower(v194)))) then
                v195:Destroy()

                return true
            end
        end

        return false
    end
    function checkraid(p196)
        return ffc(workspace._WorldOrigin.Locations, 'Island 1') and cd(wfhrp(p196).CFrame, workspace._WorldOrigin.Locations['Island 1'].CFrame) < 3000 and true or false
    end
    function checksafezone(p197)
        local v198, v199, v200 = workspace._WorldOrigin.SafeZones:GetChildren()

        while true do
            local v201

            v200, v201 = v198(v199, v200)

            if v200 == nil then
                break
            end
            if cd(v201.CFrame, p197) < v201.Mesh.Scale.Magnitude / 2 then
                return true
            end
        end

        return false
    end

    local _Targ = Bounty.Targ

    tick()

    local u203 = tick()
    local u204 = false

    function checktarg()
        if not (Bounty.Targ and checkmon(Bounty.Targ)) then
            return findtarget()
        end
        if checksafezone(wfhrp(Bounty.Targ).CFrame) then
            return findtarget()
        end
        if checkraid(Bounty.Targ) then
            return findtarget()
        end
        if Bounty.Targ ~= _Targ then
            u204 = false
            _Targ = Bounty.Targ
        else
            if Bounty.UsingSkill and not u204 then
                u203 = tick()
                u204 = true
            end

            local v205 = u204 and (tick() - u203 >= 3 and Bounty.Targ.Character)

            if v205 and ((v205:GetAttribute('InCombat') or 0) ~= 0 and (v205:GetAttribute('InCombat') or 0) ~= 1) then
                return findtarget()
            end
        end

        return true
    end

    local u206 = game.Players.LocalPlayer:GetMouse()

    Cac = hookmetamethod(game, '__index', newcclosure(function(p207, p208)
        if p207 ~= u206 or p208 ~= 'Hit' and p208 ~= 'hit' then
            return Cac(p207, p208)
        else
            return Bounty.CFrameTarget
        end
    end))

    spawn(function()
        local v209 = getrawmetatable(game)
        local ___namecall2 = v209.__namecall

        setreadonly(v209, false)

        v209.__namecall = newcclosure(function(...)
            local v211 = getnamecallmethod()
            local v212 = {...}

            if tostring(v211) ~= 'FireServer' or (tostring(v212[1]) ~= 'RemoteEvent' or (tostring(v212[2]) == 'true' or tostring(v212[2]) == 'false')) then
                return ___namecall2(...)
            end

            v212[2] = Bounty.Digit.Position

            return ___namecall2(unpack(v212))
        end)
    end)
    spawn(function()
        while wait() do
            if checktarg() then
                pcall(function()
                    game:GetService('ReplicatedStorage').Remotes.CommE:FireServer('Ken', true)
                end)
            end
        end
    end)

    local u213 = tick()

    spawn(function()
        while wt() do
            if checktarg() then
                if not game.Players.LocalPlayer.Character:FindFirstChild('HasBuso') then
                    game.ReplicatedStorage.Remotes.CommF_:InvokeServer('Buso')
                end
                if ffc(_LocalPlayer3, 'PlayerGui') and ffc(_LocalPlayer3.PlayerGui, 'ScreenGui') then
                    ffc(_LocalPlayer3.PlayerGui.ScreenGui, 'ImageLabel')
                end
                if ffc(workspace._WorldOrigin.Locations, 'Dimensional Rift') and ((workspace._WorldOrigin.Locations['Dimensional Rift'].Position - wfhrp(_LocalPlayer3).Position).Magnitude <= 1000 and (wfhrp(Bounty.Targ).Position - workspace._WorldOrigin.Locations['Dimensional Rift'].Position).Magnitude <= 1000) then
                    Bounty.CanUseWeapon = false
                    Bounty.CanUseSkill = false

                    to(CFrame.new(workspace._WorldOrigin.Locations['Dimensional Rift'].Position + Vector3.new(0, 190, 0)))
                elseif (tonumber(wfh(_LocalPlayer3).Health) <= 0 or tonumber(wfh(_LocalPlayer3).Health) >= Config['Safe Health'][1] / 100 * tonumber(wfh(_LocalPlayer3).MaxHealth)) and (not hide or tonumber(wfh(_LocalPlayer3).Health) >= Config['Safe Health'][2] / 100 * tonumber(wfh(_LocalPlayer3).MaxHealth)) then
                    hide = false
                    Bounty.CFrameTarget = wfhrp(Bounty.Targ).CFrame

                    if tick() - u213 >= 0.05 then
                        Bounty.Digit = Bounty.CFrameTarget + wfhrp(Bounty.Targ).Velocity / 2
                    end
                    if Bounty.Digit.Y < 5 then
                        Bounty.Digit = CFrame.new(Bounty.Digit.X, 5, Bounty.Digit.Z)
                    end
                    if (wfhrp(_LocalPlayer3).Position - Bounty.CFrameTarget.Position).Magnitude > 80 then
                        to(Bounty.CFrameTarget + Vector3.new(0, 4, 4))

                        Bounty.CanUseSkill = false
                    else
                        if ffc(Bounty.Targ.Character, 'Busy') and Bounty.Targ.Character.Busy.Value then
                            Bounty.CanUseWeapon = true
                            Bounty.CanUseSkill = false
                        else
                            Bounty.CanUseWeapon = true
                            Bounty.CanUseSkill = true
                        end
                        if Config['Hunt Method']['Use Move Predict'] then
                            if Config['Hunt Method']['Hit and Run'] then
                                if Bounty.UsingSkill then
                                    to(Bounty.Digit + Vector3.new(0, 4, 4))
                                else
                                    to(Bounty.Digit + Vector3.new(0, 30, 0))
                                end
                            else
                                to(Bounty.Digit + Vector3.new(0, 4, 4))
                            end
                        elseif Config['Hunt Method']['Hit and Run'] then
                            if Bounty.UsingSkill then
                                to(Bounty.CFrameTarget + Vector3.new(0, 4, 4))
                            else
                                to(Bounty.CFrameTarget + Vector3.new(0, 30, 0))
                            end
                        else
                            to(Bounty.CFrameTarget + Vector3.new(0, 4, 4))
                        end
                    end
                else
                    Bounty.CanUseWeapon = false
                    Bounty.CanUseSkill = false
                    hide = true
                    randomy = math.random(1000, 5000)

                    if Config['Custom Y Run'].Enabled then
                        randomy = Config['Custom Y Run']['Y Run']
                    end

                    to(CFrame.new(wfhrp(Bounty.Targ).Position + Vector3.new(0, randomy, 0)))
                end
            end
        end
    end)

    local u214 = {
        Human = 'Last Resort',
        Mink = 'Agility',
        Fishman = 'Water Body',
        Skypea = 'Heavenly Blood',
        Ghoul = 'Heightened Senses',
        Cyborg = 'Energy Core',
    }
    local u215 = 0
    local u216 = false

    spawn(function()
        while wt() do
            if ffc(_LocalPlayer3.Character, 'RaceTransformed') and (ffc(_LocalPlayer3.Character, 'RaceEnergy') and (_LocalPlayer3.Character.RaceEnergy.Value >= 1 and not _LocalPlayer3.Character.RaceTransformed.Value)) then
                down('Y', 0)
            end
            if _LocalPlayer3.PlayerGui.Main.PvpDisabled.Visible == true then
                game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('EnablePvp')
            end
            if Bounty.CanUseWeapon then
                if not ffc(_LocalPlayer3.Character, u214[_LocalPlayer3.Data.Race.Value]) and inv(game.ReplicatedStorage.Remotes.CommF_, {
                    'Wenlocktoad',
                    '1',
                }) == -2 then
                    down('T', 0)
                end
                if Config['Spam All Skill On V4'].Enabled and (ffc(_LocalPlayer3.Character, 'RaceTransformed') and ffc(_LocalPlayer3.Character, 'RaceTransformed').Value) then
                    local _Weapons = Config['Spam All Skill On V4'].Weapons
                    local v218 = nil
                    local v219 = nil

                    while true do
                        local v220

                        v219, v220 = _Weapons(v218, v219)

                        if v219 == nil then
                            break
                        end
                        if Bounty.CanUseSkill then
                            EqWeapon = equip(v220)
                            Bounty.WeaponUsing = EqWeapon
                            Bounty.ToolTipUsing = v220
                            Bounty.UsingSkill = true

                            if EqWeapon and Config.Items[v220].Enable then
                                wt(Config.Items[v220].Delay)

                                local v221, v222, v223 = pairs(Config.Items[v220].Skills)

                                while true do
                                    local v224

                                    v223, v224 = v221(v222, v223)

                                    if v223 == nil then
                                        break
                                    end
                                    if Bounty.CanUseSkill and (v224.Enable and ffc(_LocalPlayer3.PlayerGui.Main.Skills[EqWeapon], v223)) and (_LocalPlayer3.Data.Race.Value == 'Ghoul' and (ffc(_LocalPlayer3.Character, 'Heightened Senses') and _LocalPlayer3.PlayerGui.Main.Skills[EqWeapon][v223].Cooldown.Size.X.Scale <= 0.4) or _LocalPlayer3.PlayerGui.Main.Skills[EqWeapon][v223].Cooldown.Size.X.Scale <= 0) then
                                        down(v223, v224.HoldTime)

                                        repeat
                                            wt()
                                        until ffc(_LocalPlayer3.Character, 'Busy') and not _LocalPlayer3.Character.Busy.Value

                                        u215 = u215 + 1
                                    end
                                end
                            end

                            u216 = true

                            wt(0.25)

                            Bounty.UsingSkill = false
                            u216 = false
                        end
                    end
                else
                    local _Use = Config.Items.Use
                    local v226 = nil
                    local v227 = nil

                    while true do
                        local v228

                        v227, v228 = _Use(v226, v227)

                        if v227 == nil then
                            break
                        end
                        if Bounty.CanUseSkill then
                            EqWeapon = equip(v228)
                            Bounty.WeaponUsing = EqWeapon
                            Bounty.ToolTipUsing = v228
                            Bounty.UsingSkill = true

                            if EqWeapon and Config.Items[v228].Enable then
                                wt(Config.Items[v228].Delay)

                                local v229, v230, v231 = pairs(Config.Items[v228].Skills)

                                while true do
                                    local v232

                                    v231, v232 = v229(v230, v231)

                                    if v231 == nil then
                                        break
                                    end
                                    if Bounty.CanUseSkill and (v232.Enable and ffc(_LocalPlayer3.PlayerGui.Main.Skills[EqWeapon], v231)) and (_LocalPlayer3.Data.Race.Value == 'Ghoul' and (ffc(_LocalPlayer3.Character, 'Heightened Senses') and _LocalPlayer3.PlayerGui.Main.Skills[EqWeapon][v231].Cooldown.Size.X.Scale <= 0.4) or _LocalPlayer3.PlayerGui.Main.Skills[EqWeapon][v231].Cooldown.Size.X.Scale <= 0) then
                                        down(v231, v232.HoldTime)

                                        repeat
                                            wt()
                                        until ffc(_LocalPlayer3.Character, 'Busy') and not _LocalPlayer3.Character.Busy.Value

                                        u215 = u215 + 1
                                    end
                                end
                            end

                            u216 = true

                            wt(0.25)

                            Bounty.UsingSkill = false
                            u216 = false
                        end
                    end
                end
            end
        end
    end)

    local u233 = require(game.ReplicatedStorage:WaitForChild('Notification'))

    spawn(function()
        while wt() do
            u233.new('<Color=Green>AUTO BOUNTY YINER HUB<Color=/>'):Display()
            wt(34)
        end
    end)

    local _UserInputService = game:GetService('UserInputService')
    local v235 = game.Players.LocalPlayer:GetMouse()
    local u236 = _UserInputService.TouchEnabled and _UserInputService.TouchTapInWorld or v235.Button1Down
    local u237 = tick()
    local u238 = tick()

    function Attack()
        if ffc(_LocalPlayer3.Character, 'Stun') and _LocalPlayer3.Character.Stun.Value ~= 0 then
            return
        elseif Bounty.ToolTipUsing ~= 'Blox Fruit' then
            if Bounty.ToolTipUsing ~= 'Gun' then
                if tick() - u238 >= Config.Misc['Click Delay'] then
                    pcall(function()
                        local _activeController = CombatFrameworkR.activeController

                        _activeController.hitboxMagnitude = 55

                        if _activeController and _activeController.equipped then
                            for _ = 1, 1 do
                                local v240 = require(game.ReplicatedStorage.CombatFramework.RigLib).getBladeHits(game.Players.LocalPlayer.Character, {
                                    game.Players.LocalPlayer.Character.HumanoidRootPart,
                                }, 60)

                                if #v240 > 0 then
                                    local u241 = debug.getupvalue(_activeController.attack, 5)
                                    local u242 = debug.getupvalue(_activeController.attack, 6)
                                    local u243 = debug.getupvalue(_activeController.attack, 4)
                                    local v244 = debug.getupvalue(_activeController.attack, 7)
                                    local u245 = (u241 * 798405 + u243 * 727595) % u242
                                    local u246 = u243 * 798405

                                    (function()
                                        u245 = (u245 * u242 + u246) % 1099511627776
                                        u241 = math.floor(u245 / u242)
                                        u243 = u245 - u241 * u242
                                    end)()

                                    local v247 = v244 + 1

                                    debug.setupvalue(_activeController.attack, 5, u241)
                                    debug.setupvalue(_activeController.attack, 6, u242)
                                    debug.setupvalue(_activeController.attack, 4, u243)
                                    debug.setupvalue(_activeController.attack, 7, v247)

                                    if game.Players.LocalPlayer.Character:FindFirstChildOfClass('Tool') and (_activeController.blades and _activeController.blades[1]) then
                                        Animation.AnimationId = _activeController.anims.basic[2]

                                        _activeController.humanoid:LoadAnimation(Animation):Play(1, 1)
                                        game.ReplicatedStorage.Remotes.Validator:FireServer(math.floor(u245 / 1099511627776 * 16777215), v247)
                                        game:GetService('ReplicatedStorage').RigControllerEvent:FireServer('weaponChange', str(CurrentWeapon()))
                                        game:GetService('ReplicatedStorage').RigControllerEvent:FireServer('hit', v240, 2, '')
                                    end
                                end
                            end
                        end

                        u238 = tick()
                    end)
                end
            elseif ffc(_LocalPlayer3.Character, Bounty.WeaponUsing) and tick() - u237 >= _LocalPlayer3.Character[Bounty.WeaponUsing].Cooldown.Value then
                local v248, v249, v250 = getconnections(u236)

                while true do
                    local v251

                    v250, v251 = v248(v249, v250)

                    if v250 == nil then
                        break
                    end
                    if type(v251.Function) == 'function' and debug.getinfo(v251.Function).name == 'inputAndReload' then
                        v251.Function()
                    end
                end

                u237 = tick()
            end
        end
    end

    spawn(function()
        while wt() do
            if u216 then
                Attack()
            end
        end
    end)
    _LocalPlayer3.Idled:connect(function()
        game:GetService('VirtualUser'):Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        wt(1)
        game:GetService('VirtualUser'):Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    end)

    local _PlayerGui2 = game.Players.LocalPlayer:WaitForChild('PlayerGui')
    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Name = 'ShinichiHubGUI'
    _ScreenGui.Parent = _PlayerGui2
    _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Parent = _ScreenGui
    _TextLabel.Text = ''
    _TextLabel.Size = UDim2.new(1, 0, 0, 100)
    _TextLabel.Position = UDim2.new(0, 0, 0.3, 0)
    _TextLabel.TextColor3 = Color3.fromRGB(230, 230, 255)
    _TextLabel.Font = Enum.Font.GothamBlack
    _TextLabel.TextScaled = true
    _TextLabel.BackgroundTransparency = 1

    local _TextLabel2 = Instance.new('TextLabel')

    _TextLabel2.Parent = _ScreenGui
    _TextLabel2.Text = ''
    _TextLabel2.Size = UDim2.new(1, 0, 0, 40)
    _TextLabel2.Position = UDim2.new(0, 0, 0.38, 0)
    _TextLabel2.TextColor3 = Color3.fromRGB(200, 200, 200)
    _TextLabel2.Font = Enum.Font.Gotham
    _TextLabel2.TextScaled = true
    _TextLabel2.BackgroundTransparency = 1

    local _Players2 = game:GetService('Players')
    local _RunService2 = game:GetService('RunService')
    local _LocalPlayer6 = _Players2.LocalPlayer
    local _CurrentCamera = workspace.CurrentCamera
    local u260 = {}

    local function u265(p261)
        local _Square = Drawing.new('Square')

        _Square.Thickness = 1
        _Square.Filled = false
        _Square.Color = Color3.fromRGB(176, 245, 15)
        _Square.Visible = false

        local _Text = Drawing.new('Text')

        _Text.Size = 13
        _Text.Center = true
        _Text.Outline = true
        _Text.Color = Color3.new(1, 1, 1)
        _Text.Visible = false

        local _Text2 = Drawing.new('Text')

        _Text2.Size = 13
        _Text2.Center = true
        _Text2.Outline = true
        _Text2.Visible = false
        u260[p261] = {
            Box = _Square,
            Name = _Text,
            HP = _Text2,
        }
    end
    local function v267(p266)
        if u260[p266] then
            u260[p266].Box:Remove()
            u260[p266].Name:Remove()
            u260[p266].HP:Remove()

            u260[p266] = nil
        end
    end

    _Players2.PlayerAdded:Connect(function(p268)
        if p268 ~= _LocalPlayer6 then
            u265(p268)
        end
    end)
    _Players2.PlayerRemoving:Connect(v267)

    local v269, v270, v271 = ipairs(_Players2:GetPlayers())
    local u272 = u260
    local v273 = u265
    local v274 = _LocalPlayer6

    while true do
        local v275

        v271, v275 = v269(v270, v271)

        if v271 == nil then
            break
        end
        if v275 ~= v274 then
            v273(v275)
        end
    end

    _RunService2.RenderStepped:Connect(function()
        local v276, v277, v278 = pairs(u272)

        while true do
            local v279

            v278, v279 = v276(v277, v278)

            if v278 == nil then
                break
            end

            local _Character2 = v278.Character
            local v281

            if _Character2 then
                v281 = _Character2:FindFirstChild('HumanoidRootPart')
            else
                v281 = _Character2
            end
            if _Character2 then
                _Character2 = _Character2:FindFirstChild('Humanoid')
            end
            if v281 and (_Character2 and _Character2.Health > 0) then
                local v282, v283 = _CurrentCamera:WorldToViewportPoint(v281.Position)

                if v283 then
                    local _Magnitude = (v281.Position - _CurrentCamera.CFrame.Position).Magnitude
                    local v285 = math.clamp(2000 / _Magnitude, 2, 300)
                    local v286 = v285 * 1.5 / 2

                    v279.Box.Size = Vector2.new(v285, v285 * 1.5)
                    v279.Box.Position = Vector2.new(v282.X - v285 / 2, v282.Y - v286)
                    v279.Box.Visible = true
                    v279.Name.Text = string.format('%s | %dm', v278.Name, math.floor(_Magnitude))
                    v279.Name.Position = Vector2.new(v282.X, v282.Y - v286 - 20)
                    v279.Name.Visible = true

                    local v287 = _Character2.Health / _Character2.MaxHealth

                    v279.HP.Text = string.format('HP: %d/%d', math.floor(_Character2.Health), math.floor(_Character2.MaxHealth))
                    v279.HP.Color = Color3.new(1 - v287, v287, 0)
                    v279.HP.Position = Vector2.new(v282.X, v282.Y - v286 - 5)
                    v279.HP.Visible = true
                else
                    v279.Box.Visible = false
                    v279.Name.Visible = false
                    v279.HP.Visible = false
                end
            else
                v279.Box.Visible = false
                v279.Name.Visible = false
                v279.HP.Visible = false
            end
        end
    end)

    local _ScreenGui2 = Instance.new('ScreenGui')
    local _TextLabel3 = Instance.new('TextLabel')
    local _TextLabel4 = Instance.new('TextLabel')
    local _ImageLabel = Instance.new('ImageLabel')
    local _TextLabel5 = Instance.new('TextLabel')

    Instance.new('TextLabel')

    _ScreenGui2.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
    _ScreenGui2.Name = 'GreenZHub'
    _ScreenGui2.ResetOnSpawn = false
    _TextLabel3.Parent = _ScreenGui2
    _TextLabel3.BackgroundTransparency = 1
    _TextLabel3.Position = UDim2.new(0.5, 0, 1, 0)
    _TextLabel3.Size = UDim2.new(0, 200, 1, 100)
    _TextLabel3.Font = Enum.Font.SourceSansBold
    _TextLabel3.Text = 'Yiner Hub Auto Bounty'
    _TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel3.TextScaled = true
    _TextLabel4.Parent = _ScreenGui2
    _TextLabel4.BackgroundTransparency = 1
    _TextLabel4.Position = UDim2.new(10, -150, 0, 0)
    _TextLabel4.Size = UDim2.new(0, 300, 0, 30)
    _TextLabel4.Font = Enum.Font.SourceSans
    _TextLabel4.Text = 'Status: \u{111}\u{e1}nh ch\u{1ebf}t cha n\u{f3}'
    _TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel4.TextScaled = true
    _ImageLabel.Parent = _ScreenGui2
    _ImageLabel.BackgroundTransparency = 1
    _ImageLabel.Size = UDim2.new(0, 150, 0, 150)
    _ImageLabel.Image = 'rbxassetid://122688731832559'
    _ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    _ImageLabel.Position = UDim2.new(0.5, 0, 0.4, 0)

    local _TextLabel6 = Instance.new('TextLabel')

    _TextLabel6.Parent = _ScreenGui2
    _TextLabel6.BackgroundTransparency = 1
    _TextLabel6.AnchorPoint = Vector2.new(0.5, 0.5)
    _TextLabel6.Font = Enum.Font.GothamBlack
    _TextLabel6.Text = 'YINER HUB AUTO BOUNTY'
    _TextLabel6.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel6.TextStrokeTransparency = 0.2
    _TextLabel6.TextScaled = true
    _TextLabel6.Position = UDim2.new(0.5, 0, 0.1, 0)
    _TextLabel6.Size = UDim2.new(0, 500, 0, 80)

    task.spawn(function()
        while true do
            for v294 = 0, 1, 0.01 do
                _TextLabel6.TextColor3 = Color3.fromHSV(v294, 1, 1)

                task.wait(0.03)
            end
        end
    end)

    local _LocalPlayer7 = game.Players.LocalPlayer

    game:GetService('RunService').Heartbeat:Connect(function()
        if _LocalPlayer7:FindFirstChild('leaderstats') then
            local _leaderstats = _LocalPlayer7.leaderstats
            local v297 = _leaderstats:FindFirstChild('Level') and (_leaderstats.Level.Value or 'N/A') or 'N/A'
            local v298 = _leaderstats:FindFirstChild('Beli') and (_leaderstats.Beli.Value or 'N/A') or 'N/A'
            local v299 = _leaderstats:FindFirstChild('Fragments') and _leaderstats.Fragments.Value or 'N/A'

            _TextLabel5.Text = 'Time: 0 Hours 0 Minutes 22 Seconds | Name: ' .. _LocalPlayer7.Name .. ' | Level: ' .. v297 .. ' | Beli: ' .. v298 .. ' | Fragments: ' .. v299
        else
            _TextLabel5.Text = 'Loading stats...'
        end
    end)

    return
else
    if getgenv().Config.Team ~= 'Marines' then
        if getgenv().Config.Team == 'Pirates' then
            _ReplicatedStorage.Remotes.CommF_:InvokeServer('SetTeam', 'Pirates')
        end
    else
        _ReplicatedStorage.Remotes.CommF_:InvokeServer('SetTeam', 'Marines')
    end

    while true do
        task.wait(1)

        local _ChooseTeam = _PlayerGui:FindFirstChild('ChooseTeam', true)
        local _UIController = _PlayerGui:FindFirstChild('UIController', true)

        if _ChooseTeam and (_ChooseTeam.Visible and _UIController) then
            local v302, v303, v304 = pairs(getgc(true))

            while true do
                local v305, u306 = v302(v303, v304)

                if v305 == nil then
                    break
                end

                v304 = v305

                if type(u306) == 'function' and getfenv(u306).script == _UIController then
                    local u307 = getconstants(u306)

                    pcall(function()
                        if (u307[1] == 'Pirates' or u307[1] == 'Marines') and (#u307 == 1 and u307[1] == getgenv().Config.Team) then
                            u306(getgenv().Config.Team)
                        end
                    end)
                end
            end
        end
        if _LocalPlayer.Team then
        end
    end
end
