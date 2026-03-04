
local u1 = loadstring(game:HttpGet('https://github.com/Footagesus/WindUI/releases/latest/download/main.lua'))()

task.spawn(function()
    pcall(function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/n9owns/Files/refs/heads/main/antiafk', true))()
    end)
end)

local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _ = game:GetService('Workspace').CurrentCamera
local _LocalPlayer = _Players.LocalPlayer

game:GetService('CoreGui')

local _TweenService = game:GetService('TweenService')
local u7 = {
    Orange = Color3.fromHex('#FF6B1A'),
    DarkOrange = Color3.fromHex('#FF4500'),
    Purple = Color3.fromHex('#9D4EDD'),
    DarkPurple = Color3.fromHex('#5A189A'),
    Blood = Color3.fromHex('#8B0000'),
    Ghost = Color3.fromHex('#E0E0E0'),
    Pumpkin = Color3.fromHex('#FF7518'),
    Witch = Color3.fromHex('#6B2E8A'),
    Midnight = Color3.fromHex('#0D0221'),
    Toxic = Color3.fromHex('#39FF14'),
    Red = Color3.fromHex('#FF0000'),
    Green = Color3.fromHex('#00FF00'),
    Gold = Color3.fromHex('#FFD700'),
    Silver = Color3.fromHex('#C0C0C0'),
    Blue = Color3.fromHex('#1E90FF'),
    Innocent = Color3.fromHex('#39FF14'),
    Sheriff = Color3.fromHex('#001e80'),
    Murder = Color3.fromHex('#e80909'),
}

local function v15(p8, p9, p10)
    local v11 = #p8
    local v12 = ''

    for v13 = 1, v11 do
        local v14 = (v13 - 1) / math.max(v11 - 1, 1)

        v12 = v12 .. '<font color="rgb(' .. math.floor((p9.R + (p10.R - p9.R) * v14) * 255) .. ', ' .. math.floor((p9.G + (p10.G - p9.G) * v14) * 255) .. ', ' .. math.floor((p9.B + (p10.B - p9.B) * v14) * 255) .. ')">' .. p8:sub(v13, v13) .. '</font>'
    end

    return v12
end

local u16 = false
local v17 = u1

u1.Popup(v17, {
    Title = v15('TravHub', u7.Red, u7.Green),
    Icon = 'skull',
    Content = v15('Best MM2 Script - Christmas Edition!', u7.Gold, u7.Blue) .. '<br/>' .. v15('Join our discord server! Daily Giveaways', u7.Blue, u7.Purple),
    Buttons = {
        {
            Title = 'Exit',
            Callback = function() end,
            Variant = 'Tertiary',
        },
        {
            Title = 'Copy Discord',
            Callback = function()
                setclipboard('https://discord.gg/pNfrgHeede')
                u1:Notify({
                    Title = 'Discord Copied!',
                    Content = 'Discord invite copied to clipboard!',
                    Icon = 'check-circle',
                    Duration = 3,
                })

                u16 = true
            end,
            Variant = 'Secondary',
        },
        {
            Title = v15('Continue', u7.Toxic, u7.Orange),
            Callback = function()
                u16 = true
            end,
            Variant = 'Primary',
        },
    },
})

local u18 = u1

repeat
    task.wait()
until u16

local u19 = u18:CreateWindow({
    Title = v15('TravHub', u7.Red, u7.Green),
    Author = 'by Trav Scripts \u{2022} Christmas Update',
    Folder = 'Travhub',
    Icon = 'skull',
    NewElements = true,
    Size = UDim2.new(0, 580, 0, 480),
    Transparent = true,
    BackgroundTransparency = 0.5,
    Theme = 'Dark',
    SideBarWidth = 220,
    HideSearchBar = false,
    ScrollBarEnabled = true,
    OpenButton = {
        Title = 'Open TravHub',
        CornerRadius = UDim.new(0.5, 0),
        StrokeThickness = 2,
        Enabled = true,
        Draggable = true,
        OnlyMobile = false,
        Color = ColorSequence.new(u7.Red, u7.Green),
    },
    User = {
        Enabled = true,
        Anonymous = false,
        Callback = function() end,
    },
})
local u20 = false
local u21 = false
local u22 = false
local u23 = false
local u24 = false
local u25 = {}
local u26 = 25
local u27 = 0
local u28 = 0
local u29 = 40
local u30 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local _HumanoidRootPart = u30:WaitForChild('HumanoidRootPart')
local u32 = false
local u33 = false
local u34 = false
local u35 = nil
local _MarketplaceService = game:GetService('MarketplaceService')
local u37 = 818078531

local function u40()
    local v38, v39 = pcall(function()
        return _MarketplaceService:UserOwnsGamePassAsync(_LocalPlayer.UserId, u37)
    end)

    if v38 then
        if v39 then
            u29 = 50

            print('[Gamepass Check] \u{2705} You own the premium gamepass!')
        else
            u29 = 40

            print('[Gamepass Check] \u{274c} You do NOT own the premium gamepass.')
        end
    else
        u29 = 40

        print('[Gamepass Check] \u{26a0}\u{fe0f} Failed to check ownership.')
    end
end

u40()

local u41 = false
local u42 = false
local u43 = {
    'Esp All',
}
local u44 = true
local u45 = false
local u46 = {}
local u47 = ''
local u48 = 1
local u49 = ''
local u50 = ''
local u51

if _LocalPlayer.PlayerGui.MainGUI.Game:FindFirstChild('Inventory') == nil then
    u51 = _LocalPlayer.PlayerGui.MainGUI.Lobby.Screens.Inventory.Main
else
    u51 = _LocalPlayer.PlayerGui.MainGUI.Game.Inventory.Main
end

local u52 = {
    WalkSpeed = {
        Value = 16,
        Default = 16,
        Locked = false,
    },
    JumpPower = {
        Value = 50,
        Default = 50,
        Locked = false,
    },
}

local function u56(p53)
    local _Character = p53.Character

    if not _Character then
        return nil
    end

    local _Backpack = p53:FindFirstChild('Backpack')

    return (_Character:FindFirstChild('Knife') or _Backpack and _Backpack:FindFirstChild('Knife')) and 'Murderer' or ((_Character:FindFirstChild('Gun') or _Backpack and _Backpack:FindFirstChild('Gun')) and 'Sheriff' or 'Innocent')
end
local function u60(p57, p58)
    local v59 = u56(p57)

    if v59 then
        return table.find(p58, 'Esp All') and true or (table.find(p58, 'Esp Murder') and v59 == 'Murderer' and true or (table.find(p58, 'Esp Sheriff') and v59 == 'Sheriff' and true or (table.find(p58, 'Esp Sheriff / Murder') and (v59 == 'Sheriff' or v59 == 'Murderer') and true or false)))
    else
        return false
    end
end
local function u64(p61, p62)
    local _RoleHighlight = p61:FindFirstChild('RoleHighlight')

    if not _RoleHighlight then
        _RoleHighlight = Instance.new('Highlight')
        _RoleHighlight.Name = 'RoleHighlight'
        _RoleHighlight.FillTransparency = 0.5
        _RoleHighlight.OutlineTransparency = 1
        _RoleHighlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        _RoleHighlight.Adornee = p61
        _RoleHighlight.Parent = p61
    end

    _RoleHighlight.FillColor = p62
end
local function u67(p65)
    local _RoleHighlight2 = p65:FindFirstChild('RoleHighlight')

    if _RoleHighlight2 then
        _RoleHighlight2:Destroy()
    end
end
local function u71(p68, p69)
    local _Line = Drawing.new('Line')

    _Line.Thickness = 2
    _Line.Color = p69 or Color3.new(1, 1, 1)
    _Line.Transparency = 1
    u46[p68] = _Line
end
local function u73(p72)
    if u46[p72] then
        u46[p72]:Remove()

        u46[p72] = nil
    end
end
local function u89()
    u41 = false
    u42 = false

    local v74 = _Players
    local v75, v76, v77 = ipairs(v74:GetPlayers())

    while true do
        local v78

        v77, v78 = v75(v76, v77)

        if v77 == nil then
            break
        end
        if v78 ~= _LocalPlayer and v78.Character then
            local v79 = u56(v78)

            if v79 == 'Murderer' then
                u41 = true
            end
            if v79 == 'Sheriff' then
                u42 = true
            end
        end
    end

    local v80 = _Players
    local v81, v82, v83 = ipairs(v80:GetPlayers())

    while true do
        local v84

        v83, v84 = v81(v82, v83)

        if v83 == nil then
            break
        end
        if v84 ~= _LocalPlayer and v84.Character then
            local v85 = u56(v84)
            local v86 = u60(v84, u43)

            if u44 then
                if v86 then
                    local v87 = v85 == 'Murderer' and u7.Blood or (v85 == 'Sheriff' and u7.Toxic or u7.Orange)

                    u64(v84.Character, v87)
                else
                    u67(v84.Character)
                end
            else
                u67(v84.Character)
            end
            if u45 and v86 then
                local v88 = v85 == 'Murderer' and u7.Blood or (v85 == 'Sheriff' and u7.Toxic or u7.Orange)

                if u46[v84] then
                    u46[v84].Color = v88
                else
                    u71(v84, v88)
                end
            else
                u73(v84)
            end
        end
    end
end
local function u91()
    local _Humanoid = _LocalPlayer.Character:FindFirstChildOfClass('Humanoid')

    if _Humanoid then
        if not u52.WalkSpeed.Locked then
            _Humanoid.WalkSpeed = u52.WalkSpeed.Value
        end
        if not u52.JumpPower.Locked then
            _Humanoid.JumpPower = u52.JumpPower.Value
        end
    end
end
local function u143(p92)
    local _Players2 = game:GetService('Players')
    local u94 = false

    local function v102(p95)
        local v96 = p95:lower()

        if v96 == 'all' or v96 == 'others' then
            u94 = true

            return
        elseif v96 == 'random' then
            local v97 = _Players2:GetPlayers()

            if table.find(v97, _Players2.LocalPlayer) then
                table.remove(v97, table.find(v97, _Players2.LocalPlayer))
            end

            return v97[math.random(#v97)]
        elseif v96 ~= 'random' and (v96 ~= 'all' and v96 ~= 'others') then
            local v98 = next
            local v99, v100 = _Players2:GetPlayers()

            while true do
                local v101

                v100, v101 = v98(v99, v100)

                if v100 == nil then
                    break
                end
                if v101 ~= _Players2.LocalPlayer then
                    if v101.Name:lower():match('^' .. v96) then
                        return v101
                    end
                    if v101.DisplayName:lower():match('^' .. v96) then
                        return v101
                    end
                end
            end
        end
    end
    local function v128(p103)
        local _Character2 = _Players2.LocalPlayer.Character
        local u105

        if _Character2 then
            u105 = _Character2:FindFirstChildOfClass('Humanoid')
        else
            u105 = _Character2
        end

        local u106

        if u105 then
            u106 = u105.RootPart
        else
            u106 = u105
        end

        local _Character3 = p103.Character
        local u108 = nil
        local v109 = nil
        local v110 = nil
        local v111 = nil
        local u112

        if _Character3:FindFirstChildOfClass('Humanoid') then
            u112 = _Character3:FindFirstChildOfClass('Humanoid')
        else
            u112 = nil
        end
        if u112 and u112.RootPart then
            u108 = u112.RootPart
        end
        if _Character3:FindFirstChild('Head') then
            v109 = _Character3.Head
        end
        if _Character3:FindFirstChildOfClass('Accessory') then
            v110 = _Character3:FindFirstChildOfClass('Accessory')
        end
        if v110 and v110:FindFirstChild('Handle') then
            v111 = v110.Handle
        end
        if _Character2 and (u105 and u106) then
            if u106.Velocity.Magnitude < 50 then
                getgenv().OldPos = u106.CFrame
            end
            if u112 and (u112.Sit and not u94) then
                return
            else
                if v109 then
                    game.Workspace.CurrentCamera.CameraSubject = v109
                elseif v109 or not v111 then
                    if u112 and u108 then
                        game.Workspace.CurrentCamera.CameraSubject = u112
                    end
                else
                    game.Workspace.CurrentCamera.CameraSubject = v111
                end
                if _Character3:FindFirstChildWhichIsA('BasePart') then
                    local function u116(p113, p114, p115)
                        u106.CFrame = CFrame.new(p113.Position) * p114 * p115

                        _Character2:SetPrimaryPartCFrame(CFrame.new(p113.Position) * p114 * p115)

                        u106.Velocity = Vector3.new(90000000, 900000000, 90000000)
                        u106.RotVelocity = Vector3.new(900000000, 900000000, 900000000)
                    end
                    local function v121(p117)
                        local v118 = tick()
                        local v119 = 2
                        local v120 = 0

                        while u106 and u112 do
                            if p117.Velocity.Magnitude >= 50 then
                                u116(p117, CFrame.new(0, 1.5, u112.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                                task.wait()
                                u116(p117, CFrame.new(0, -1.5, -u112.WalkSpeed), CFrame.Angles(0, 0, 0))
                                task.wait()
                                u116(p117, CFrame.new(0, 1.5, u112.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                                task.wait()
                                u116(p117, CFrame.new(0, 1.5, u108.Velocity.Magnitude / 1.25), CFrame.Angles(math.rad(90), 0, 0))
                                task.wait()
                                u116(p117, CFrame.new(0, -1.5, -u108.Velocity.Magnitude / 1.25), CFrame.Angles(0, 0, 0))
                                task.wait()
                                u116(p117, CFrame.new(0, 1.5, u108.Velocity.Magnitude / 1.25), CFrame.Angles(math.rad(90), 0, 0))
                                task.wait()
                                u116(p117, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(90), 0, 0))
                                task.wait()
                                u116(p117, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                                task.wait()
                                u116(p117, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(-90), 0, 0))
                                task.wait()
                                u116(p117, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                                task.wait()
                            else
                                v120 = v120 + 100

                                u116(p117, CFrame.new(0, 1.5, 0) + u112.MoveDirection * p117.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(v120), 0, 0))
                                task.wait()
                                u116(p117, CFrame.new(0, -1.5, 0) + u112.MoveDirection * p117.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(v120), 0, 0))
                                task.wait()
                                u116(p117, CFrame.new(2.25, 1.5, -2.25) + u112.MoveDirection * p117.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(v120), 0, 0))
                                task.wait()
                                u116(p117, CFrame.new(-2.25, -1.5, 2.25) + u112.MoveDirection * p117.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(v120), 0, 0))
                                task.wait()
                                u116(p117, CFrame.new(0, 1.5, 0) + u112.MoveDirection, CFrame.Angles(math.rad(v120), 0, 0))
                                task.wait()
                                u116(p117, CFrame.new(0, -1.5, 0) + u112.MoveDirection, CFrame.Angles(math.rad(v120), 0, 0))
                                task.wait()
                            end
                            if p117.Velocity.Magnitude > 500 or (p117.Parent ~= p103.Character or (p103.Parent ~= _Players2 or (not p103.Character == _Character3 or (u112.Sit or (u105.Health <= 0 or tick() > v118 + v119))))) then
                                break
                            end
                        end
                    end

                    game.Workspace.FallenPartsDestroyHeight = 0 / 0

                    local _BodyVelocity = Instance.new('BodyVelocity')

                    _BodyVelocity.Name = 'EpixVel'
                    _BodyVelocity.Parent = u106
                    _BodyVelocity.Velocity = Vector3.new(900000000, 900000000, 900000000)
                    _BodyVelocity.MaxForce = Vector3.new(1 / 0, 1 / 0, 1 / 0)

                    u105:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

                    if u108 and v109 then
                        if (u108.CFrame.p - v109.CFrame.p).Magnitude <= 5 then
                            v121(u108)
                        else
                            v121(v109)
                        end
                    elseif u108 and not v109 then
                        v121(u108)
                    elseif u108 or not v109 then
                        if u108 or (v109 or not (v110 and v111)) then
                            return
                        end

                        v121(v111)
                    else
                        v121(v109)
                    end

                    _BodyVelocity:Destroy()
                    u105:SetStateEnabled(Enum.HumanoidStateType.Seated, true)

                    game.Workspace.CurrentCamera.CameraSubject = u105

                    repeat
                        u106.CFrame = getgenv().OldPos * CFrame.new(0, 0.5, 0)

                        local v123 = _Character2

                        _Character2.SetPrimaryPartCFrame(v123, getgenv().OldPos * CFrame.new(0, 0.5, 0))

                        local v124 = u105

                        u105.ChangeState(v124, 'GettingUp')

                        local v125 = _Character2

                        table.foreach(_Character2.GetChildren(v125), function(_, p126)
                            if p126:IsA('BasePart') then
                                local v127 = Vector3.new()

                                p126.RotVelocity = Vector3.new()
                                p126.Velocity = v127
                            end
                        end)
                        task.wait()
                    until (u106.Position - getgenv().OldPos.p).Magnitude < 25

                    game.Workspace.FallenPartsDestroyHeight = -500
                    game.Workspace.FallenPartsDestroyHeight = -500
                end
            end
        else
            return
        end
    end

    if p92[1] then
        local v129 = next
        local v130 = p92
        local v131 = _Players2
        local v132 = u94
        local v133 = nil

        while true do
            local v134

            v133, v134 = v129(p92, v133)

            if v133 == nil then
                break
            end

            v102(v134)
        end

        if v132 then
            local v135 = next
            local v136, v137 = v131:GetPlayers()

            while true do
                local v138

                v137, v138 = v135(v136, v137)

                if v137 == nil then
                    break
                end

                v128(v138)
            end
        end

        local v139 = next
        local v140 = nil

        while true do
            local v141

            v140, v141 = v139(v130, v140)

            if v140 == nil then
                break
            end
            if v102(v141) and v102(v141) ~= v131.LocalPlayer then
                local v142 = v102(v141)

                if v142 then
                    v128(v142)
                end
            else
                v102(v141)
            end
        end
    end
end
local function u151()
    local v144 = _Players
    local v145, v146, v147 = ipairs(v144:GetPlayers())
    local v148 = nil

    while true do
        local v149

        v147, v149 = v145(v146, v147)

        if v147 == nil then
            v149 = v148

            break
        end
        if v149 ~= _LocalPlayer and v149.Character then
            if v149.Character:FindFirstChild('Knife') then
                break
            end

            local _Backpack2 = v149:FindFirstChild('Backpack')

            if _Backpack2 and _Backpack2:FindFirstChild('Knife') then
                break
            end
        end
    end

    if not (v149 and v149.Character) then
        u18:Notify({
            Title = 'Fling Error',
            Content = 'No murderer found!',
            Icon = 'x-circle',
            Duration = 3,
        })

        return false
    end

    u18:Notify({
        Title = 'Flinging Murderer',
        Content = 'Flinging ' .. v149.Name .. '!',
        Icon = 'zap',
        Duration = 3,
    })
    u143({
        v149.Name,
    })
    u18:Notify({
        Title = 'Fling Complete',
        Content = 'Murderer has been flung!',
        Icon = 'check-circle',
        Duration = 2,
    })

    return true
end
local function u152()
    return _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
end
local function u153()
    return u152():WaitForChild('HumanoidRootPart')
end

local v154 = _ReplicatedStorage:FindFirstChild('Remotes') and _ReplicatedStorage.Remotes:FindFirstChild('Gameplay')

if v154 then
    v154 = _ReplicatedStorage.Remotes.Gameplay:FindFirstChild('CoinCollected')
end

local v155 = _ReplicatedStorage:FindFirstChild('Remotes') and _ReplicatedStorage.Remotes:FindFirstChild('Gameplay')

if v155 then
    v155 = _ReplicatedStorage.Remotes.Gameplay:FindFirstChild('RoundStart')
end

local v156 = _ReplicatedStorage:FindFirstChild('Remotes') and _ReplicatedStorage.Remotes:FindFirstChild('Gameplay')

if v156 then
    v156 = _ReplicatedStorage.Remotes.Gameplay:FindFirstChild('RoundEndFade')
end
if v155 then
    v155.OnClientEvent:Connect(function()
        u32 = true
        u35 = u153().CFrame

        print('[DEBUG] Round started, farming enabled')
    end)
end
if v156 then
    v156.OnClientEvent:Connect(function()
        u32 = false

        print('[DEBUG] Round ended, farming disabled')
    end)
end

local function u169()
    local v157 = u153()
    local _huge = math.huge
    local v159, v160, v161 = pairs(workspace:GetChildren())
    local v162 = nil

    while true do
        local v163

        v161, v163 = v159(v160, v161)

        if v161 == nil then
            break
        end
        if v163:FindFirstChild('CoinContainer') then
            local v164, v165, v166 = pairs(v163.CoinContainer:GetChildren())

            while true do
                local v167

                v166, v167 = v164(v165, v166)

                if v166 == nil then
                    break
                end
                if v167:IsA('BasePart') and v167:FindFirstChild('TouchInterest') then
                    local _Magnitude = (v157.Position - v167.Position).Magnitude

                    if _Magnitude < _huge then
                        v162 = v167
                        _huge = _Magnitude
                    end
                end
            end
        end
    end

    return v162, _huge
end
local function u187()
    local v170 = u153()
    local _huge2 = math.huge
    local v172, v173, v174 = pairs(workspace:GetChildren())
    local v175 = nil

    while true do
        local v176

        v174, v176 = v172(v173, v174)

        if v174 == nil then
            break
        end
        if v176:FindFirstChild('CoinContainer') then
            local v177, v178, v179 = pairs(v176.CoinContainer:GetChildren())

            while true do
                local v180

                v179, v180 = v177(v178, v179)

                if v179 == nil then
                    break
                end
                if v180:IsA('BasePart') and (v180:GetAttribute('CoinID') == 'Candy' and v180:FindFirstChild('TouchInterest')) then
                    local _Magnitude2 = (v170.Position - v180.Position).Magnitude

                    if _Magnitude2 < _huge2 then
                        v175 = v180
                        _huge2 = _Magnitude2
                    end
                end
            end
        end
    end

    if not v175 then
        local v182, v183, v184 = ipairs(workspace:GetDescendants())

        while true do
            local v185

            v184, v185 = v182(v183, v184)

            if v184 == nil then
                break
            end
            if v185:IsA('BasePart') and v185.Name == 'candy' then
                local _Magnitude3 = (v170.Position - v185.Position).Magnitude

                if _Magnitude3 < _huge2 then
                    _huge2 = _Magnitude3
                    v175 = v185
                end
            end
        end
    end

    return v175, _huge2
end

task.spawn(function()
    while true do
        if (u20 or u21) and (u32 and not u33) then
            local v188 = u153()
            local v189 = nil
            local _huge3 = math.huge

            if u21 then
                v189, _huge3 = u187()
            elseif u20 then
                v189, _huge3 = u169()
            end
            if v189 then
                if _huge3 > 150 then
                    v188.CFrame = v189.CFrame

                    print('[DEBUG] Teleported to distant coin at distance:', _huge3)
                else
                    local v191 = _TweenService:Create(v188, TweenInfo.new(_huge3 / u26, Enum.EasingStyle.Linear), {
                        CFrame = v189.CFrame,
                    })

                    v191:Play()
                    print('[DEBUG] Tweening to nearby coin at distance:', _huge3)

                    repeat
                        task.wait()
                    until not (v189:FindFirstChild('TouchInterest') and (u32 and (u20 or u21)))

                    v191:Cancel()
                end

                u27 = u27 + 1

                print('[DEBUG] Collected item, total collected:', u27)
            else
                print('[DEBUG] No valid items found to collect')
            end
        end

        task.wait(0.2)
    end
end)
_RunService.Stepped:Connect(function()
    if (u20 or u21) and (u32 and not u33) then
        local _Character4 = _LocalPlayer.Character

        if _Character4 and _Character4:IsDescendantOf(workspace) then
            local v193, v194, v195 = ipairs(_Character4:GetDescendants())

            while true do
                local v196

                v195, v196 = v193(v194, v195)

                if v195 == nil then
                    break
                end
                if v196:IsA('BasePart') then
                    v196.CanCollide = false
                end
            end
        end
    end
end)
_LocalPlayer.CharacterAdded:Connect(function(p197)
    u30 = p197
    _HumanoidRootPart = p197:WaitForChild('HumanoidRootPart')
    u25 = {}
    u28 = 0
    u33 = false
    u34 = false

    u40()
    print('[DEBUG] Character respawned, farming state reset')
end)

if v154 then
    v154.OnClientEvent:Connect(function(p198, p199, _, _)
        if p198 == 'Candy' then
            u28 = p199

            print('[DEBUG] Collected candy! Current amount:', u28)

            if u29 <= u28 then
                print('[DEBUG] Bag is full! (' .. u29 .. ' candies reached)')
                print('[DEBUG] autoEndRound is:', u22)
                print('[DEBUG] autoFlingMurderer is:', u24)
                print('[DEBUG] autoKillMurderer is:', autoKillMurderer)
                u18:Notify({
                    Title = 'Bag Full!',
                    Content = 'Candy bag is full (' .. u28 .. '/' .. u29 .. ')',
                    Icon = 'package',
                    Duration = 3,
                })

                u21 = false
                u20 = false

                print('[DEBUG] Stopped autofarm')

                if u24 then
                    print('[DEBUG] Auto fling murderer enabled...')
                    u18:Notify({
                        Title = 'Auto Fling Murderer',
                        Content = 'Flinging murderer now!',
                        Icon = 'zap',
                        Duration = 2,
                    })

                    local v200 = _Players
                    local v201, v202, v203 = ipairs(v200:GetPlayers())
                    local v204 = nil

                    while true do
                        local v205

                        v203, v205 = v201(v202, v203)

                        if v203 == nil then
                            v205 = v204

                            break
                        end
                        if v205 ~= _LocalPlayer and v205.Character then
                            if v205.Character:FindFirstChild('Knife') then
                                break
                            end

                            local _Backpack3 = v205:FindFirstChild('Backpack')

                            if _Backpack3 and _Backpack3:FindFirstChild('Knife') then
                                break
                            end
                        end
                    end

                    if v205 and v205.Character then
                        print('[DEBUG] Found murderer, flinging:', v205.Name)
                        u151()
                        print('[DEBUG] Auto murderer fling completed')
                    else
                        print('[DEBUG] No murderer found')
                    end
                end
                if u22 and not u34 then
                    u34 = true
                    u33 = true

                    local v207 = u153()

                    if u35 then
                        print('[DEBUG] Returning to start position...')

                        local v208 = {CFrame = u35}
                        local v209 = _TweenService:Create(v207, TweenInfo.new(2, Enum.EasingStyle.Linear), v208)

                        v209:Play()
                        v209.Completed:Wait()
                    end

                    task.wait(0.5)
                    print('[DEBUG] Resetting character...')
                    u18:Notify({
                        Title = 'Auto Reset',
                        Content = 'Resetting character instantly!',
                        Icon = 'refresh-cw',
                        Duration = 2,
                    })

                    if _LocalPlayer.Character then
                        _LocalPlayer.Character:BreakJoints()
                        _LocalPlayer.CharacterAdded:Wait()
                        task.wait(1.5)
                        print('[DEBUG] Character reset completed')
                    end

                    u34 = false
                    u33 = false

                    print('[DEBUG] Farming state reset')
                end
            end
        end
    end)
end
if v155 then
    v155.OnClientEvent:Connect(function(_, _)
        u28 = 0
        u25 = {}
        u33 = false
        u34 = false
        u32 = true
        u35 = u153().CFrame

        print('[DEBUG] Round started, farming enabled')

        local v210 = u20

        if u21 then
            u21 = true

            u18:Notify({
                Title = 'Round Started!',
                Content = 'Candy autofarm resumed automatically',
                Icon = 'play-circle',
                Duration = 2,
            })
        end
        if v210 then
            u20 = true

            u18:Notify({
                Title = 'Round Started!',
                Content = 'Coin autofarm resumed automatically',
                Icon = 'play-circle',
                Duration = 2,
            })
        end
    end)
end

local function u227()
    wait(math.random(1, 3))

    local v211, v212, v213 = pairs(u51.Weapons.Items.Container:GetChildren())

    while true do
        local v214

        v213, v214 = v211(v212, v213)

        if v213 == nil then
            break
        end

        local v215, v216, v217 = pairs(v214.Container:GetChildren())

        while true do
            local v218

            v217, v218 = v215(v216, v217)

            if v217 == nil then
                break
            end
            if v218.Name == 'Christmas' or v218.Name == 'Halloween' then
                local v219, v220, v221 = pairs(v218.Container:GetChildren())

                while true do
                    local v222

                    v221, v222 = v219(v220, v221)

                    if v221 == nil then
                        break
                    end
                    if v222:IsA('Frame') and v222.ItemName.Label.Text == u47 then
                        local _Text = v222.Container.Amount.Text

                        if _Text == '' or _Text == 'None' then
                            v222.Container.Amount.Text = 'x2'
                        else
                            local v224 = tonumber(_Text:match('x(%d+)'))

                            if v224 then
                                v222.Container.Amount.Text = 'x' .. tostring(v224 + 1)
                            end
                        end
                    end
                end
            elseif v218:IsA('Frame') and v218.ItemName.Label.Text == u47 then
                local _Text2 = v218.Container.Amount.Text

                if _Text2 == '' or _Text2 == 'None' then
                    v218.Container.Amount.Text = 'x2'
                else
                    local v226 = tonumber(_Text2:match('x(%d+)'))

                    if v226 then
                        v218.Container.Amount.Text = 'x' .. tostring(v226 + 1)
                    end
                end
            end
        end
    end
end
local function u250()
    wait(math.random(3, 5))

    local v228, v229, v230 = pairs(u51.Weapons.Items.Container:GetChildren())

    while true do
        local v231

        v230, v231 = v228(v229, v230)

        if v230 == nil then
            break
        end

        local v232, v233, v234 = pairs(v231.Container:GetChildren())

        while true do
            local v235

            v234, v235 = v232(v233, v234)

            if v234 == nil then
                break
            end
            if v235.Name == 'Christmas' or v235.Name == 'Halloween' then
                local v236, v237, v238 = pairs(v235.Container:GetChildren())

                while true do
                    local v239

                    v238, v239 = v236(v237, v238)

                    if v238 == nil then
                        break
                    end
                    if v239:IsA('Frame') and (v239.ItemName.Label.Text ~= 'Default Knife' and v239.ItemName.Label.Text ~= 'Default Gun') then
                        local _Text3 = v239.Container.Amount.Text

                        if _Text3 == '' or _Text3 == 'None' then
                            v239.Container.Amount.Text = 'x2'
                        else
                            local v241 = tonumber(_Text3:match('x(%d+)'))

                            if v241 then
                                v239.Container.Amount.Text = 'x' .. tostring(v241 * 2)
                            end
                        end
                    end
                end
            elseif v235:IsA('Frame') and (v235.ItemName.Label.Text ~= 'Default Knife' and v235.ItemName.Label.Text ~= 'Default Gun') then
                local _Text4 = v235.Container.Amount.Text

                if _Text4 == '' or _Text4 == 'None' then
                    v235.Container.Amount.Text = 'x2'
                else
                    local v243 = tonumber(_Text4:match('x(%d+)'))

                    if v243 then
                        v235.Container.Amount.Text = 'x' .. tostring(v243 * 2)
                    end
                end
            end
        end
    end

    local v244, v245, v246 = pairs(u51.Pets.Items.Container.Current.Container:GetChildren())

    while true do
        local v247

        v246, v247 = v244(v245, v246)

        if v246 == nil then
            break
        end
        if v247:IsA('Frame') then
            local _Text5 = v247.Container.Amount.Text

            if _Text5 == '' or _Text5 == 'None' then
                v247.Container.Amount.Text = 'x2'
            else
                local v249 = tonumber(_Text5:match('x(%d+)'))

                if v249 then
                    v247.Container.Amount.Text = 'x' .. tostring(v249 * 2)
                end
            end
        end
    end
end
local function u253(p251, p252)
    return p251:gsub('_G_%d%d%d%d', ''):gsub('_K_%d%d%d%d', ''):lower():find(p252:lower(), 1, true) ~= nil
end
local function u254()
    if game:GetService('Players').LocalPlayer.PlayerGui.TradeGUI.Enabled == true or game:GetService('Players').LocalPlayer.PlayerGui.TradeGUI_Phone.Enabled == true then
        wait(1)
        u18:Notify({
            Title = 'Trade Scam Active',
            Content = 'Items In Trade Are Now Visual, Remove All Items!',
            Icon = 'alert-triangle',
            Duration = 5,
        })
    else
        u18:Notify({
            Title = 'Trade Scam Error',
            Content = 'You Need To Be In Trade For This To Work!',
            Icon = 'x-circle',
            Duration = 5,
        })
    end
end
local function u262()
    local v255, v256 = pcall(function()
        return require(game:GetService('ReplicatedStorage').Database.Sync.MysteryBox)
    end)

    if not v255 or (not v256 or next(v256) == nil) then
        return 'StandardBox'
    end

    local v257, v258, v259 = pairs(v256)
    local v260 = {}

    while true do
        local v261

        v259, v261 = v257(v258, v259)

        if v259 == nil then
            break
        end

        table.insert(v260, v259)
    end

    return v260[math.random(1, #v260)]
end
local function u265(p263)
    if not pcall(function()
        local v264 = require(game:GetService('ReplicatedStorage').Modules.BoxModule)

        if p263 and require(game:GetService('ReplicatedStorage').Database.Sync.Item)[p263] then
            print('Spawning:', p263)
            v264.OpenBox(u262(), p263)
            pcall(function()
                getsenv(game:GetService('Players').LocalPlayer.PlayerGui.MainGUI.Inventory.NewItem)._G.NewItem(p263, nil, nil, 'Weapons', 1)
            end)
            u18:Notify({
                Title = 'Success',
                Content = 'Successfully spawned: ' .. p263,
                Icon = 'check-circle',
                Duration = 3,
            })
        else
            u18:Notify({
                Title = 'Error',
                Content = 'Invalid item: ' .. p263,
                Icon = 'x-circle',
                Duration = 3,
            })
        end
    end) then
        u18:Notify({
            Title = 'Error',
            Content = 'Error opening crate for: ' .. p263,
            Icon = 'x-circle',
            Duration = 3,
        })
    end
end

local u266 = {
    AutoGrabEnabled = false,
    NotifyGunDrop = true,
    GunDropCheckInterval = 1,
    ActiveGunDrops = {},
}
local u267 = {
    'ResearchFacility',
    'Hospital3',
    'MilBase',
    'House2',
    'Workplace',
    'Mansion2',
    'BioLab',
    'Hotel',
    'Factory',
    'Bank2',
    'PoliceStation',
}

local function u275()
    u266.ActiveGunDrops = {}

    local v268, v269, v270 = ipairs(u267)

    while true do
        local v271

        v270, v271 = v268(v269, v270)

        if v270 == nil then
            break
        end

        local v272 = workspace:FindFirstChild(v271)

        if v272 then
            local _GunDrop = v272:FindFirstChild('GunDrop')

            if _GunDrop then
                table.insert(u266.ActiveGunDrops, _GunDrop)
            end
        end
    end

    local _GunDrop2 = workspace:FindFirstChild('GunDrop')

    if _GunDrop2 then
        table.insert(u266.ActiveGunDrops, _GunDrop2)
    end
end
local function u286(p276)
    if not p276 then
        u275()

        if #u266.ActiveGunDrops == 0 then
            u18:Notify({
                Title = 'Gun System',
                Content = 'No guns available on the map',
                Icon = 'x-circle',
                Duration = 3,
            })

            return false
        end

        p276 = nil

        local _huge4 = math.huge
        local _Character5 = _LocalPlayer.Character

        if _Character5 then
            _Character5 = _Character5:FindFirstChild('HumanoidRootPart')
        end
        if _Character5 then
            local v279, v280, v281 = ipairs(u266.ActiveGunDrops)

            while true do
                local v282

                v281, v282 = v279(v280, v281)

                if v281 == nil then
                    break
                end

                local _Magnitude4 = (_Character5.Position - v282.Position).Magnitude

                if _Magnitude4 < _huge4 then
                    _huge4 = _Magnitude4
                    p276 = v282
                end
            end
        end
    end

    local v284 = p276 and _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

    if v284 then
        v284.CFrame = p276.CFrame

        task.wait(0.3)

        local _ProximityPrompt = p276:FindFirstChildOfClass('ProximityPrompt')

        if _ProximityPrompt then
            fireproximityprompt(_ProximityPrompt)
            u18:Notify({
                Title = 'Gun System',
                Content = 'Successfully grabbed the gun!',
                Icon = 'check-circle',
                Duration = 3,
            })

            return true
        end
    end

    return false
end
local function u296()
    while u266.AutoGrabEnabled do
        u275()

        local v287 = (#u266.ActiveGunDrops > 0 and _LocalPlayer.Character and true or false) and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

        if v287 then
            local _huge5 = math.huge
            local v289, v290, v291 = ipairs(u266.ActiveGunDrops)
            local v292 = nil

            while true do
                local v293

                v291, v293 = v289(v290, v291)

                if v291 == nil then
                    break
                end

                local _Magnitude5 = (v287.Position - v293.Position).Magnitude

                if _Magnitude5 < _huge5 then
                    v292 = v293
                    _huge5 = _Magnitude5
                end
            end

            if v292 then
                v287.CFrame = v292.CFrame

                task.wait(0.3)

                local _ProximityPrompt2 = v292:FindFirstChildOfClass('ProximityPrompt')

                if _ProximityPrompt2 then
                    fireproximityprompt(_ProximityPrompt2)
                    task.wait(1)
                end
            end
        end

        task.wait(u266.GunDropCheckInterval)
    end
end

local u297 = false
local u298 = 0.5
local u299 = {
    'Sheriff',
    'Hero',
    'Innocent',
}

local function u302(p300)
    local v301 = _ReplicatedStorage:FindFirstChild('GetPlayerData', true):InvokeServer()

    if v301 and v301[p300.Name] then
        return v301[p300.Name].Role
    else
        return nil
    end
end
local function u305()
    local _Character6 = _LocalPlayer.Character

    if not _Character6 then
        return false
    end
    if _Character6:FindFirstChild('Knife') then
        return true
    end

    local _Knife = _LocalPlayer.Backpack:FindFirstChild('Knife')

    if not _Knife then
        return false
    end

    _Knife.Parent = _Character6

    return true
end
local function u318()
    local v306 = {}

    _ReplicatedStorage:FindFirstChild('GetPlayerData', true):InvokeServer()

    local _Character7 = _LocalPlayer.Character

    if _Character7 then
        _Character7 = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
    end
    if not _Character7 then
        return nil
    end

    local v308 = _Players
    local v309, v310, v311 = ipairs(v308:GetPlayers())

    while true do
        local v312

        v311, v312 = v309(v310, v311)

        if v311 == nil then
            break
        end
        if v312 ~= _LocalPlayer and v312.Character then
            local v313 = u302(v312)
            local _Humanoid2 = v312.Character:FindFirstChild('Humanoid')
            local _HumanoidRootPart2 = v312.Character:FindFirstChild('HumanoidRootPart')

            if v313 and (_Humanoid2 and (_Humanoid2.Health > 0 and (_HumanoidRootPart2 and table.find(u299, v313)))) then
                table.insert(v306, {
                    Player = v312,
                    Distance = (_Character7.Position - _HumanoidRootPart2.Position).Magnitude,
                })
            end
        end
    end

    table.sort(v306, function(p316, p317)
        return p316.Distance < p317.Distance
    end)

    return v306[1] and v306[1].Player or nil
end
local function u324(p319)
    if not (p319 and p319.Character) then
        return false
    end

    local _Humanoid3 = p319.Character:FindFirstChild('Humanoid')

    if not _Humanoid3 or _Humanoid3.Health <= 0 then
        return false
    end
    if not u305() then
        return false
    end

    local _HumanoidRootPart3 = p319.Character:FindFirstChild('HumanoidRootPart')
    local _HumanoidRootPart4 = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

    if _HumanoidRootPart3 and _HumanoidRootPart4 then
        _HumanoidRootPart4.CFrame = CFrame.new(_HumanoidRootPart3.Position + (_HumanoidRootPart4.Position - _HumanoidRootPart3.Position).Unit * 2, _HumanoidRootPart3.Position)
    end

    local _Knife2 = _LocalPlayer.Character:FindFirstChild('Knife')

    if not (_Knife2 and _Knife2:FindFirstChild('Stab')) then
        return false
    end

    for _ = 1, 3 do
        _Knife2.Stab:FireServer('Down')
    end

    return true
end
local function u327()
    if not u297 then
        u297 = true

        local function v326()
            while u297 do
                local v325 = u318()

                if not v325 then
                    u297 = false

                    break
                end

                u324(v325)
                task.wait(u298)
            end
        end

        task.spawn(v326)
    end
end
local function u328()
    u297 = false
end

local u329 = 'Default'
local v330 = u19:Section({
    Title = v15('Trav Functions', u7.Pumpkin, u7.Purple),
    Icon = 'flame',
    Opened = true,
})
local v331 = v330:Tab({
    Title = 'ESP',
    Icon = 'eye',
})

v331:Section({
    Title = 'Player ESP Settings',
    TextSize = 18,
    FontWeight = Enum.FontWeight.SemiBold,
})
v331:Toggle({
    Flag = 'HighlightESP',
    Title = 'Highlight ESP',
    Desc = 'Enable player highlighting (shows all by default)',
    Default = true,
    Callback = function(p332)
        u44 = p332

        if p332 then
            u43 = {
                'Esp All',
            }
        end

        u89()
    end,
})
v331:Space()
v331:Dropdown({
    Flag = 'ESPOptions',
    Title = 'Filter ESP',
    Desc = 'Filter which players to highlight',
    Values = {
        {
            Title = 'Esp All',
            Icon = 'users',
        },
        {
            Title = 'Esp Sheriff',
            Icon = 'shield',
        },
        {
            Title = 'Esp Murder',
            Icon = 'knife',
        },
        {
            Title = 'Esp Sheriff / Murder',
            Icon = 'target',
        },
    },
    Value = 'Esp All',
    Callback = function(p333)
        u43 = {
            p333.Title,
        }

        u89()
    end,
})
v331:Space()
v331:Toggle({
    Flag = 'LineESP',
    Title = 'Line ESP (Tracers)',
    Desc = 'Draw lines to players',
    Default = false,
    Callback = function(p334)
        u45 = p334

        if not p334 then
            local v335, v336, v337 = pairs(u46)

            while true do
                local v338

                v337, v338 = v335(v336, v337)

                if v337 == nil then
                    break
                end

                v338:Remove()
            end

            u46 = {}
        end

        u89()
    end,
})

local v339 = v330:Tab({
    Title = v15('Auto Farm', u7.Pumpkin, u7.DarkOrange),
    Icon = 'trending-up',
})

v339:Section({
    Title = 'Coin & Candy Collection',
    TextSize = 18,
    FontWeight = Enum.FontWeight.SemiBold,
})
v339:Toggle({
    Flag = 'CoinAutofarm',
    Title = 'Coin Autofarm',
    Desc = 'Automatically collect coins from the map',
    Default = false,
    Callback = function(p340)
        u20 = p340

        if p340 then
            u25 = {}
            u27 = 0

            u18:Notify({
                Title = 'Coin Autofarm',
                Content = 'Coin farming started!',
                Icon = 'dollar-sign',
                Duration = 3,
            })
        else
            u18:Notify({
                Title = 'Coin Autofarm',
                Content = 'Coin farming stopped',
                Icon = 'x-circle',
                Duration = 3,
            })
        end
    end,
})
v339:Space()
v339:Toggle({
    Flag = 'CandyAutofarm',
    Title = 'Candy Autofarm',
    Desc = 'Collect Halloween candy for event rewards',
    Default = false,
    Callback = function(p341)
        u21 = p341

        if p341 then
            u25 = {}
            u27 = 0

            u18:Notify({
                Title = 'Candy Autofarm',
                Content = 'Candy farming started!',
                Icon = 'candy',
                Duration = 3,
            })
        else
            u18:Notify({
                Title = 'Candy Autofarm',
                Content = 'Candy farming stopped',
                Icon = 'x-circle',
                Duration = 3,
            })
        end
    end,
})
v339:Space()
v339:Toggle({
    Flag = 'AutoEndRound',
    Title = 'Auto Reset Character',
    Desc = 'Automatically reset character when bag is full',
    Default = false,
    Callback = function(p342)
        u22 = p342
        u23 = p342

        print('[DEBUG] Auto Reset Character toggle changed to:', p342)
        print('[DEBUG] autoEndRound is now:', u22)
        print('[DEBUG] flingMurdererOnFull is now:', u23)

        if p342 then
            u18:Notify({
                Title = 'Auto Reset Character',
                Content = 'Will reset character at ' .. u29 .. ' candy',
                Icon = 'refresh-cw',
                Duration = 3,
            })
        else
            u18:Notify({
                Title = 'Auto Reset Character',
                Content = 'Auto reset character disabled',
                Icon = 'x-circle',
                Duration = 3,
            })
        end
    end,
})
v339:Space()
v339:Toggle({
    Flag = 'AutoFlingMurderer',
    Title = 'Auto Fling Murderer',
    Desc = 'Automatically fling murderer when bag is full',
    Default = false,
    Callback = function(p343)
        u24 = p343

        print('[DEBUG] Auto Fling Murderer toggle changed to:', p343)

        if p343 then
            u18:Notify({
                Title = 'Auto Fling Murderer',
                Content = 'Will fling murderer at ' .. u29 .. ' candy',
                Icon = 'zap',
                Duration = 3,
            })
        else
            u18:Notify({
                Title = 'Auto Fling Murderer',
                Content = 'Auto fling murderer disabled',
                Icon = 'x-circle',
                Duration = 3,
            })
        end
    end,
})
v339:Space()
v339:Slider({
    Flag = 'FlySpeed',
    Title = 'Autofarm Speed',
    Desc = 'Adjust collection speed',
    Step = 1,
    Value = {
        Min = 5,
        Max = 50,
        Default = 25,
    },
    Callback = function(p344)
        u26 = p344
    end,
})
v339:Space()
v339:Section({
    Title = '\u{26a0}\u{fe0f} Recommended: 25, higher will probably get you kicked',
    TextSize = 14,
    TextTransparency = 0.3,
    FontWeight = Enum.FontWeight.Medium,
})
v339:Space()
v339:Button({
    Title = 'Reset Counter',
    Icon = 'refresh-cw',
    Justify = 'Center',
    Callback = function()
        u27 = 0
        u25 = {}
        u28 = 0

        u18:Notify({
            Title = 'Counter Reset',
            Content = 'Collection counter reset!',
            Icon = 'check-circle',
            Duration = 3,
        })
    end,
})
v339:Space()
v339:Button({
    Title = 'Fling Murderer',
    Icon = 'zap',
    Color = u7.Blood,
    Justify = 'Center',
    Callback = function()
        u151()
    end,
})
v339:Space()
v339:Button({
    Title = 'Enable Anti-AFK',
    Icon = 'moon',
    Color = u7.Midnight,
    Justify = 'Center',
    Callback = function()
        if pcall(function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/hassanxzayn-lua/Anti-afk/main/antiafkbyhassanxzyn'))()
        end) then
            u18:Notify({
                Title = 'Anti-AFK',
                Content = 'Anti-AFK enabled!',
                Icon = 'check-circle',
                Duration = 3,
            })
        else
            u18:Notify({
                Title = 'Anti-AFK Error',
                Content = 'Failed to load Anti-AFK!',
                Icon = 'x-circle',
                Duration = 5,
            })
        end
    end,
})

local v345 = v330:Tab({
    Title = 'Character',
    Icon = 'user',
})

v345:Section({
    Title = 'Movement Settings',
    TextSize = 18,
    FontWeight = Enum.FontWeight.SemiBold,
})
v345:Slider({
    Flag = 'WalkSpeed',
    Title = 'Walk Speed',
    Desc = 'Adjust your walking speed',
    Step = 1,
    Value = {
        Min = 0,
        Max = 200,
        Default = 16,
    },
    Callback = function(p346)
        u52.WalkSpeed.Value = p346

        u91()
    end,
})
v345:Space()
v345:Toggle({
    Flag = 'BlockWalkSpeed',
    Title = 'Lock Walk Speed',
    Desc = 'Prevent walkspeed changes',
    Default = false,
    Callback = function(p347)
        u52.WalkSpeed.Locked = p347
    end,
})
v345:Space()
v345:Slider({
    Flag = 'JumpPower',
    Title = 'Jump Power',
    Desc = 'Adjust your jump height',
    Step = 1,
    Value = {
        Min = 0,
        Max = 200,
        Default = 50,
    },
    Callback = function(p348)
        u52.JumpPower.Value = p348

        u91()
    end,
})
v345:Space()
v345:Toggle({
    Flag = 'BlockJumpPower',
    Title = 'Lock Jump Power',
    Desc = 'Prevent jump power changes',
    Default = false,
    Callback = function(p349)
        u52.JumpPower.Locked = p349
    end,
})
v345:Space()
v345:Button({
    Title = 'Reset to Default',
    Icon = 'rotate-ccw',
    Color = u7.Orange,
    Justify = 'Center',
    Callback = function()
        u52.WalkSpeed.Value = 16
        u52.JumpPower.Value = 50

        u91()
        u18:Notify({
            Title = 'Character Reset',
            Content = 'Settings reset to default!',
            Icon = 'check-circle',
            Duration = 3,
        })
    end,
})

local v350 = v330:Tab({
    Title = 'Teleport',
    Icon = 'move',
})

v350:Section({
    Title = 'Player Teleportation',
    TextSize = 18,
    FontWeight = Enum.FontWeight.SemiBold,
})

local u351 = nil

local function u358()
    local v352 = _Players
    local v353, v354, v355 = pairs(v352:GetPlayers())
    local v356 = {}

    while true do
        local v357

        v355, v357 = v353(v354, v355)

        if v355 == nil then
            break
        end
        if v357 ~= _LocalPlayer then
            table.insert(v356, {
                Title = v357.Name,
                Icon = 'user',
            })
        end
    end

    return v356
end

local u360 = v350:Dropdown({
    Flag = 'TeleportPlayer',
    Title = 'Select Player',
    Desc = 'Choose a player to teleport to',
    Values = u358(),
    Callback = function(p359)
        u351 = _Players:FindFirstChild(p359.Title)
    end,
})

v350:Space()
v350:Button({
    Title = 'Teleport to Player',
    Icon = 'zap',
    Color = u7.Purple,
    Justify = 'Center',
    Callback = function()
        if u351 and u351.Character then
            local _HumanoidRootPart5 = u351.Character:FindFirstChild('HumanoidRootPart')
            local _HumanoidRootPart6 = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart5 and _HumanoidRootPart6 then
                _HumanoidRootPart6.CFrame = _HumanoidRootPart5.CFrame

                u18:Notify({
                    Title = 'Teleport Success',
                    Content = 'Teleported to ' .. u351.Name,
                    Icon = 'check-circle',
                    Duration = 3,
                })
            end
        else
            u18:Notify({
                Title = 'Teleport Error',
                Content = 'Target not found!',
                Icon = 'x-circle',
                Duration = 3,
            })
        end
    end,
})
v350:Space()
v350:Button({
    Title = 'Refresh Player List',
    Icon = 'refresh-cw',
    Justify = 'Center',
    Callback = function()
        u360:Refresh(u358())
        u18:Notify({
            Title = 'Players Updated',
            Content = 'Player list refreshed!',
            Icon = 'check-circle',
            Duration = 2,
        })
    end,
})
v350:Space({Columns = 2})
v350:Section({
    Title = 'Role Teleportation',
    TextSize = 18,
    FontWeight = Enum.FontWeight.SemiBold,
})
v350:Button({
    Title = 'Teleport to Murderer',
    Icon = 'knife',
    Color = u7.Blood,
    Justify = 'Center',
    Callback = function()
        local v363 = _Players
        local v364, v365, v366 = ipairs(v363:GetPlayers())
        local v367 = nil

        while true do
            local v368

            v366, v368 = v364(v365, v366)

            if v366 == nil then
                v368 = v367

                break
            end
            if v368 ~= _LocalPlayer and v368.Character then
                if v368.Character:FindFirstChild('Knife') then
                    break
                end

                local _Backpack4 = v368:FindFirstChild('Backpack')

                if _Backpack4 and _Backpack4:FindFirstChild('Knife') then
                    break
                end
            end
        end

        if v368 and v368.Character then
            local _HumanoidRootPart7 = v368.Character:FindFirstChild('HumanoidRootPart')
            local _HumanoidRootPart8 = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart7 and _HumanoidRootPart8 then
                _HumanoidRootPart8.CFrame = _HumanoidRootPart7.CFrame

                u18:Notify({
                    Title = 'Teleport Success',
                    Content = 'Teleported to murderer: ' .. v368.Name,
                    Icon = 'check-circle',
                    Duration = 3,
                })
            end
        else
            u18:Notify({
                Title = 'Teleport Error',
                Content = 'No murderer found!',
                Icon = 'x-circle',
                Duration = 3,
            })
        end
    end,
})
v350:Space()
v350:Button({
    Title = 'Teleport to Sheriff',
    Icon = 'shield',
    Color = u7.Toxic,
    Justify = 'Center',
    Callback = function()
        local v372 = _Players
        local v373, v374, v375 = ipairs(v372:GetPlayers())
        local v376 = nil

        while true do
            local v377

            v375, v377 = v373(v374, v375)

            if v375 == nil then
                v377 = v376

                break
            end
            if v377 ~= _LocalPlayer and v377.Character then
                if v377.Character:FindFirstChild('Gun') then
                    break
                end

                local _Backpack5 = v377:FindFirstChild('Backpack')

                if _Backpack5 and _Backpack5:FindFirstChild('Gun') then
                    break
                end
            end
        end

        if v377 and v377.Character then
            local _HumanoidRootPart9 = v377.Character:FindFirstChild('HumanoidRootPart')
            local _HumanoidRootPart10 = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart9 and _HumanoidRootPart10 then
                _HumanoidRootPart10.CFrame = _HumanoidRootPart9.CFrame

                u18:Notify({
                    Title = 'Teleport Success',
                    Content = 'Teleported to sheriff: ' .. v377.Name,
                    Icon = 'check-circle',
                    Duration = 3,
                })
            end
        else
            u18:Notify({
                Title = 'Teleport Error',
                Content = 'No sheriff found!',
                Icon = 'x-circle',
                Duration = 3,
            })
        end
    end,
})

local v381 = v330:Tab({
    Title = 'Weapon Spawner',
    Icon = 'sword',
})

v381:Section({
    Title = 'Spawn Weapons',
    TextSize = 18,
    FontWeight = Enum.FontWeight.SemiBold,
})

local u382 = ''

v381:Input({
    Flag = 'WeaponName',
    Title = 'Weapon Name',
    Desc = 'Enter the name of the weapon',
    Placeholder = 'e.g., CandyBlade, Raygun',
    Callback = function(p383)
        u382 = p383
    end,
})
v381:Space()
v381:Button({
    Title = 'Spawn Weapon',
    Icon = 'sparkles',
    Color = u7.Orange,
    Justify = 'Center',
    Callback = function()
        if u382 == '' then
            u18:Notify({
                Title = 'Error',
                Content = 'Please enter a weapon name!',
                Icon = 'x-circle',
                Duration = 3,
            })
        else
            u265(u382)
        end
    end,
})
v381:Space({Columns = 2})
v381:Section({
    Title = 'Quick Spawn Godlies',
    TextSize = 16,
    FontWeight = Enum.FontWeight.SemiBold,
})
v381:Button({
    Title = 'Spawn Raygun (Battlepass)',
    Icon = 'zap',
    Color = u7.Toxic,
    Callback = function()
        u265('Raygun')
    end,
})
v381:Space()
v381:Button({
    Title = 'Spawn XenoKnife',
    Icon = 'knife',
    Color = u7.Blood,
    Callback = function()
        u265('XenoKnife')
    end,
})
v381:Space()
v381:Button({
    Title = 'Spawn XenoGun',
    Icon = 'crosshair',
    Color = u7.DarkPurple,
    Callback = function()
        u265('XenoGun')
    end,
})

local v384 = v330:Tab({
    Title = 'Weapon Dupe',
    Icon = 'copy',
})

v384:Section({
    Title = 'Single Weapon Duplication',
    TextSize = 18,
    FontWeight = Enum.FontWeight.SemiBold,
})
v384:Input({
    Flag = 'DupeWeaponName',
    Title = 'Weapon Name',
    Desc = 'Enter weapon to duplicate',
    Placeholder = 'e.g., Lightbringer',
    Callback = function(p385)
        u47 = p385
    end,
})
v384:Space()
v384:Input({
    Flag = 'DupeAmount',
    Title = 'Dupe Amount',
    Desc = 'How many times to duplicate',
    Placeholder = 'e.g., 5',
    Value = '1',
    Callback = function(p386)
        u48 = tonumber(p386) or 1
    end,
})
v384:Space()
v384:Button({
    Title = 'Start Duplication',
    Icon = 'layers',
    Color = u7.DarkOrange,
    Justify = 'Center',
    Callback = function()
        if u47 ~= '' then
            u18:Notify({
                Title = 'Weapon Dupe',
                Content = 'Duplicating ' .. u47 .. ' ' .. u48 .. ' times...',
                Icon = 'loader',
                Duration = 3,
            })

            for _ = 1, u48 do
                u227()
            end

            u18:Notify({
                Title = 'Dupe Complete',
                Content = 'Successfully duplicated ' .. u47 .. '!',
                Icon = 'check-circle',
                Duration = 5,
            })
        else
            u18:Notify({
                Title = 'Weapon Dupe Error',
                Content = 'Please enter a weapon name!',
                Icon = 'x-circle',
                Duration = 5,
            })
        end
    end,
})
v384:Space({Columns = 3})
v384:Section({
    Title = 'Inventory Duplication',
    TextSize = 18,
    FontWeight = Enum.FontWeight.SemiBold,
})
v384:Button({
    Title = 'Dupe Entire Inventory',
    Icon = 'package',
    Color = u7.Witch,
    Justify = 'Center',
    Callback = function()
        u18:Notify({
            Title = 'Inventory Dupe',
            Content = 'Duplicating entire inventory...',
            Icon = 'loader',
            Duration = 3,
        })
        u250()
        u18:Notify({
            Title = 'Inventory Dupe Complete',
            Content = 'Successfully duplicated inventory!',
            Icon = 'check-circle',
            Duration = 5,
        })
    end,
})

local v387 = v330:Tab({
    Title = 'Weapons Replacer',
    Icon = 'eye-off',
})

v387:Section({
    Title = 'Change Weapon Appearance',
    TextSize = 18,
    FontWeight = Enum.FontWeight.SemiBold,
})
v387:Input({
    Flag = 'FromWeapon',
    Title = 'Weapon to Replace',
    Desc = 'Current weapon you have',
    Placeholder = 'e.g., Blossom',
    Callback = function(p388)
        u49 = p388
    end,
})
v387:Space()
v387:Input({
    Flag = 'ToWeapon',
    Title = 'Weapon to Receive',
    Desc = 'Weapon appearance you want',
    Placeholder = 'e.g., Chroma',
    Callback = function(p389)
        u50 = p389
    end,
})
v387:Space()
v387:Button({
    Title = 'Change Visual',
    Icon = 'wand-2',
    Color = u7.Purple,
    Justify = 'Center',
    Callback = function()
        if u49 == '' or u50 == '' then
            u18:Notify({
                Title = 'Visual Weapons Error',
                Content = 'Please enter both weapon names!',
                Icon = 'x-circle',
                Duration = 5,
            })
        elseif not pcall(function()
            local v390 = require(game:GetService('ReplicatedStorage').Database.Sync.Item)
            local v391, v392, v393 = pairs(v390)
            local v394 = {}
            local v395 = {}

            while true do
                local v396

                v393, v396 = v391(v392, v393)

                if v393 == nil then
                    break
                end
                if u253(v393, u49) then
                    table.insert(v395, v393)
                end
                if u253(v393, u50) then
                    table.insert(v394, v393)
                end
            end

            if #v395 <= 0 or #v394 <= 0 then
                u18:Notify({
                    Title = 'Visual Error',
                    Content = 'Weapon not found!',
                    Icon = 'x-circle',
                    Duration = 5,
                })
            else
                local v397, v398, v399 = ipairs(v395)

                while true do
                    local v400

                    v399, v400 = v397(v398, v399)

                    if v399 == nil then
                        break
                    end

                    local v401, v402, v403 = ipairs(v394)

                    while true do
                        local v404

                        v403, v404 = v401(v402, v403)

                        if v403 == nil then
                            break
                        end

                        v390[v400] = {}

                        local v405, v406, v407 = pairs(v390[v404])

                        while true do
                            local v408

                            v407, v408 = v405(v406, v407)

                            if v407 == nil then
                                break
                            end

                            v390[v400][v407] = v408
                        end

                        game:GetService('ReplicatedStorage').Remotes.Inventory.Equip:FireServer(v404)
                    end
                end

                u18:Notify({
                    Title = 'Visual Success',
                    Content = 'Weapon visual changed!',
                    Icon = 'check-circle',
                    Duration = 5,
                })
            end
        end) then
            u18:Notify({
                Title = 'Visual Error',
                Content = 'Failed to change visual!',
                Icon = 'x-circle',
                Duration = 5,
            })
        end
    end,
})

local v409 = v330:Tab({
    Title = 'Trade Scam',
    Icon = 'shield-alert',
})

v409:Section({
    Title = 'Visual Trade Protection',
    TextSize = 18,
    FontWeight = Enum.FontWeight.SemiBold,
})

local u410 = false

v409:Toggle({
    Flag = 'VisualTrade',
    Title = 'Enable Visual Trade',
    Desc = 'Make items in trade appear visual only',
    Default = false,
    Callback = function(p411)
        u410 = p411

        u18:Notify({
            Title = 'Visual Trade',
            Content = p411 and 'Visual Trade Enabled!' or 'Visual Trade Disabled!',
            Icon = p411 and 'shield-check' or 'shield-off',
            Duration = 3,
        })
    end,
})
v409:Space()
v409:Button({
    Title = 'Activate Visual Trade',
    Icon = 'alert-triangle',
    Color = u7.Blood,
    Justify = 'Center',
    Callback = function()
        if u410 then
            u254()
        else
            u18:Notify({
                Title = 'Error',
                Content = 'Enable Visual Trade first!',
                Icon = 'x-circle',
                Duration = 5,
            })
        end
    end,
})

local v412 = v330:Tab({
    Title = 'Utilities',
    Icon = 'wrench',
})

v412:Section({
    Title = 'Server Utilities',
    TextSize = 18,
    FontWeight = Enum.FontWeight.SemiBold,
})
v412:Button({
    Title = 'Enable Anti-AFK',
    Icon = 'moon',
    Color = u7.Midnight,
    Justify = 'Center',
    Callback = function()
        if pcall(function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/hassanxzayn-lua/Anti-afk/main/antiafkbyhassanxzyn'))()
        end) then
            u18:Notify({
                Title = 'Anti-AFK',
                Content = 'Anti-AFK enabled!',
                Icon = 'check-circle',
                Duration = 3,
            })
        else
            u18:Notify({
                Title = 'Anti-AFK Error',
                Content = 'Failed to load Anti-AFK!',
                Icon = 'x-circle',
                Duration = 5,
            })
        end
    end,
})
v412:Space()
v412:Button({
    Title = 'Server Lagger',
    Icon = 'zap',
    Color = u7.Blood,
    Justify = 'Center',
    Callback = function()
        u18:Notify({
            Title = 'Server Lagger',
            Content = 'Lagging server... Risk of disconnect!',
            Icon = 'alert-triangle',
            Duration = 5,
        })
        pcall(function()
            local _GetSyncData = game:GetService('ReplicatedStorage').GetSyncData
            local _InvokeServer = _GetSyncData.InvokeServer
            local _spawn = task.spawn
            local v416 = 0

            while true do
                for _ = 1, 1 do
                    _spawn(_InvokeServer, _GetSyncData)
                end

                v416 = v416 + 1

                if v416 == 3 then
                    wait(0)

                    v416 = 0
                end
            end
        end)
    end,
})

local v417 = v330:Tab({
    Title = v15('Innocent', u7.Innocent, u7.Innocent),
    Icon = 'user-check',
})

v417:Section({
    Title = 'Gun System',
    TextSize = 18,
    FontWeight = Enum.FontWeight.SemiBold,
})
v417:Toggle({
    Flag = 'AutoGrabGun',
    Title = 'Auto Grab Gun',
    Desc = 'Automatically collect dropped gun',
    Default = false,
    Callback = function(p418)
        u266.AutoGrabEnabled = p418

        if p418 then
            coroutine.wrap(u296)()
            u18:Notify({
                Title = 'Auto Grab Gun',
                Content = 'Auto grab enabled!',
                Icon = 'check-circle',
                Duration = 3,
            })
        else
            u18:Notify({
                Title = 'Auto Grab Gun',
                Content = 'Auto grab disabled',
                Icon = 'x-circle',
                Duration = 3,
            })
        end
    end,
})
v417:Space()
v417:Button({
    Title = 'Grab Gun Manually',
    Icon = 'hand',
    Color = u7.Toxic,
    Justify = 'Center',
    Callback = function()
        u286()
    end,
})
v417:Space()
v417:Toggle({
    Flag = 'NotifyGunDrop',
    Title = 'Notify Gun Drop',
    Desc = 'Get notified when gun drops',
    Default = true,
    Callback = function(p419)
        u266.NotifyGunDrop = p419
    end,
})

local v420 = v330:Tab({
    Title = v15('Murder', u7.Blood, u7.Murder),
    Icon = 'skull',
})

v420:Section({
    Title = 'Kill Functions',
    TextSize = 18,
    FontWeight = Enum.FontWeight.SemiBold,
})
v420:Toggle({
    Flag = 'KillAll',
    Title = 'Kill All Players',
    Desc = 'Automatically attack nearby targets',
    Default = false,
    Callback = function(p421)
        if p421 then
            u327()
            u18:Notify({
                Title = 'Kill All',
                Content = 'Attack sequence started!',
                Icon = 'skull',
                Duration = 2,
            })
        else
            u328()
            u18:Notify({
                Title = 'Kill All',
                Content = 'Attack stopped',
                Icon = 'x-circle',
                Duration = 2,
            })
        end
    end,
})
v420:Space()
v420:Slider({
    Flag = 'AttackDelay',
    Title = 'Attack Delay',
    Desc = 'Time between attacks',
    Step = 0.1,
    Value = {
        Min = 0.1,
        Max = 2,
        Default = 0.5,
    },
    Callback = function(p422)
        u298 = p422
    end,
})
v420:Space()
v420:Button({
    Title = 'Equip Knife',
    Icon = 'knife',
    Color = u7.Blood,
    Justify = 'Center',
    Callback = function()
        if u305() then
            u18:Notify({
                Title = 'Knife Equipped',
                Content = 'Knife is ready!',
                Icon = 'check-circle',
                Duration = 2,
            })
        else
            u18:Notify({
                Title = 'Error',
                Content = 'No knife found!',
                Icon = 'x-circle',
                Duration = 2,
            })
        end
    end,
})

local u423 = nil
local v424 = v330:Tab({
    Title = v15('Sherrif', u7.Sherrif, u7.Sherrif),
    Icon = 'shield',
})

v424:Section({
    Title = 'Shooting Functions',
    TextSize = 18,
    FontWeight = Enum.FontWeight.SemiBold,
})
v424:Dropdown({
    Flag = 'ShotType',
    Title = 'Shot Type',
    Desc = 'Choose shooting method',
    Values = {
        {
            Title = 'Default',
            Icon = 'target',
        },
        {
            Title = 'Teleport',
            Icon = 'zap',
        },
    },
    Value = 'Default',
    Callback = function(p425)
        u329 = p425.Title

        u18:Notify({
            Title = 'Shot Type',
            Content = 'Set to: ' .. p425.Title,
            Icon = 'check-circle',
            Duration = 2,
        })
    end,
})
v424:Space()
v424:Toggle({
    Title = 'Shoot Murderer',
    Icon = 'crosshair',
    Color = u7.Toxic,
    Justify = 'Center',
    Callback = function(p426)
        local _CoreGui = game:GetService('CoreGui')

        if p426 then
            if not _CoreGui:FindFirstChild('GunW') then
                local _ScreenGui = Instance.new('ScreenGui', _CoreGui)

                _ScreenGui.Name = 'GunW'

                local _TextButton = Instance.new('TextButton', _ScreenGui)

                _TextButton.Draggable = true
                _TextButton.Size = UDim2.new(0, 200, 0, 100)
                _TextButton.Position = UDim2.new(0.5, -100, 0.5, 0)
                _TextButton.TextStrokeTransparency = 0
                _TextButton.BackgroundTransparency = 0.2
                _TextButton.BackgroundColor3 = Color3.fromRGB(44, 44, 45)
                _TextButton.BorderColor3 = Color3.new(1, 1, 1)
                _TextButton.Text = 'Shoot Murder'
                _TextButton.TextColor3 = Color3.new(1, 1, 1)
                _TextButton.TextSize = 20
                _TextButton.Visible = true
                _TextButton.AnchorPoint = Vector2.new(0.5, 0.5)
                _TextButton.Active = true
                _TextButton.TextWrapped = true

                Instance.new('UICorner', _TextButton)

                local _UIStroke = Instance.new('UIStroke', _TextButton)

                _UIStroke.Color = Color3.new(0, 0, 0)
                _UIStroke.Thickness = 4
                _UIStroke.Transparency = 0.4

                _TextButton.MouseButton1Click:Connect(function()
                    if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('Gun') then
                        pcall(function()
                            _LocalPlayer.Character.Gun.KnifeLocal.CreateBeam.RemoteFunction:InvokeServer(1, getMurdererTarget(), 'AH2')
                        end)
                    end
                end)

                u423 = _ScreenGui
            end
        elseif _CoreGui:FindFirstChild('GunW') then
            _CoreGui:FindFirstChild('GunW'):Destroy()
        end
    end,
})

local v431 = v330:Tab({
    Title = 'Settings',
    Icon = 'settings',
})

v431:Section({
    Title = 'GUI Settings',
    TextSize = 18,
    FontWeight = Enum.FontWeight.SemiBold,
})
v431:Keybind({
    Flag = 'GUIKeybind',
    Title = 'GUI Toggle Key',
    Desc = 'Press to open/close GUI',
    Value = 'G',
    Callback = function(p432)
        u19:SetToggleKey(Enum.KeyCode[p432])
        u18:Notify({
            Title = 'Keybind Set',
            Content = 'GUI toggle key: ' .. p432,
            Icon = 'keyboard',
            Duration = 3,
        })
    end,
})
v431:Space({Columns = 2})
v431:Section({
    Title = 'Config Management',
    TextSize = 18,
    FontWeight = Enum.FontWeight.SemiBold,
})

local u433 = 'default'
local _ConfigManager = u19.ConfigManager
local u436 = v431:Input({
    Flag = 'ConfigName',
    Title = 'Config Name',
    Desc = 'Name for your configuration',
    Icon = 'file',
    Value = u433,
    Callback = function(p435)
        u433 = p435
    end,
})

v431:Space()

local v437 = _ConfigManager:AllConfigs()

v431:Dropdown({
    Flag = 'ConfigSelect',
    Title = 'Load Config',
    Desc = 'Select existing configuration',
    Values = v437,
    Value = table.find(v437, u433) and u433 and u433 or nil,
    Callback = function(p438)
        u433 = p438

        u436:Set(p438)
    end,
})
v431:Space()
v431:Button({
    Title = 'Save Config',
    Icon = 'save',
    Color = u7.Toxic,
    Justify = 'Center',
    Callback = function()
        u19.CurrentConfig = _ConfigManager:CreateConfig(u433)

        if u19.CurrentConfig:Save() then
            u18:Notify({
                Title = 'Config Saved',
                Content = "Saved as '" .. u433 .. "'",
                Icon = 'check',
                Duration = 3,
            })
        end
    end,
})
v431:Space()
v431:Button({
    Title = 'Load Config',
    Icon = 'upload',
    Color = u7.Purple,
    Justify = 'Center',
    Callback = function()
        u19.CurrentConfig = _ConfigManager:CreateConfig(u433)

        if u19.CurrentConfig:Load() then
            u18:Notify({
                Title = 'Config Loaded',
                Content = "Loaded '" .. u433 .. "'",
                Icon = 'refresh-cw',
                Duration = 3,
            })
        end
    end,
})

local v439 = v330:Tab({
    Title = 'Info & Socials',
    Icon = 'info',
})

v439:Section({
    Title = 'TravHub',
    TextSize = 20,
    FontWeight = Enum.FontWeight.Bold,
})
v439:Space()
v439:Section({
    Title = 'Enhanced MM2 script with comprehensive features including ESP, auto-farming, weapon duplication, role-specific functions, and much more! Perfect for Murder Mystery 2 players looking for an edge.',
    TextSize = 16,
    TextTransparency = 0.3,
    FontWeight = Enum.FontWeight.Medium,
})
v439:Space({Columns = 3})
v439:Section({
    Title = 'Features',
    TextSize = 18,
    FontWeight = Enum.FontWeight.SemiBold,
})
v439:Space()
v439:Section({
    Title = 'Player ESP \u{2022} Auto Farm \u{2022} Character Mods \u{2022} Teleportation \u{2022} Weapon Spawner \u{2022} Weapon Duplication \u{2022} Visual Weapons \u{2022} Trade Scam \u{2022} Role Functions \u{2022} Anti-AFK \u{2022} Server Utilities',
    TextSize = 15,
    TextTransparency = 0.4,
    FontWeight = Enum.FontWeight.Medium,
})
v439:Space({Columns = 3})
v439:Section({
    Title = 'Community & Support',
    TextSize = 18,
    FontWeight = Enum.FontWeight.SemiBold,
})
v439:Button({
    Title = 'Copy Discord Invite',
    Icon = 'message-circle',
    Color = u7.DarkPurple,
    Justify = 'Center',
    Callback = function()
        setclipboard('https://discord.gg/pNfrgHeede')
        u18:Notify({
            Title = 'Discord',
            Content = 'Invite copied to clipboard!',
            Icon = 'check-circle',
            Duration = 3,
        })
    end,
})
v439:Space()
v439:Button({
    Title = 'Other Scripts',
    Icon = 'message-circle',
    Color = u7.Toxic,
    Justify = 'Center',
    Callback = function()
        setclipboard('https://xysfhub.github.io/')
        u18:Notify({
            Title = 'More Scripts',
            Content = 'ADM - SAB - GAG Scripts link copied!',
            Icon = 'check-circle',
            Duration = 3,
        })
    end,
})
v439:Space()
v439:Button({
    Title = 'YouTube Channel',
    Icon = 'youtube',
    Color = u7.Blood,
    Justify = 'Center',
    Callback = function()
        setclipboard('https://www.youtube.com/@xysf')
        u18:Notify({
            Title = 'YouTube',
            Content = 'Channel link copied!',
            Icon = 'check-circle',
            Duration = 3,
        })
    end,
})
v439:Space()
v439:Button({
    Title = 'TikTok Profile',
    Icon = 'music',
    Color = u7.Pumpkin,
    Justify = 'Center',
    Callback = function()
        setclipboard('https://tiktok.com/@xysf_rblx')
        u18:Notify({
            Title = 'TikTok',
            Content = 'Profile link copied!',
            Icon = 'check-circle',
            Duration = 3,
        })
    end,
})
u89()
_RunService.RenderStepped:Connect(function()
    if u45 then
        local v440, v441, v442 = pairs(u46)

        while true do
            local v443

            v442, v443 = v440(v441, v442)

            if v442 == nil then
                break
            end
            if v442.Character and v442.Character:FindFirstChild('HumanoidRootPart') then
                local _HumanoidRootPart11 = v442.Character.HumanoidRootPart
                local v445, v446 = workspace.CurrentCamera:WorldToViewportPoint(_HumanoidRootPart11.Position)
                local _ViewportSize = workspace.CurrentCamera.ViewportSize

                if v446 then
                    v443.From = Vector2.new(_ViewportSize.X / 2, _ViewportSize.Y)
                    v443.To = Vector2.new(v445.X, v445.Y)
                    v443.Visible = true
                else
                    v443.Visible = false
                end
            else
                v443.Visible = false
            end
        end
    end
end)

local v448, v449, v450 = ipairs(_Players:GetPlayers())
local u451 = u296
local u452 = u266
local u453 = u275

local function v457(p454)
    p454.CharacterAdded:Connect(function()
        local _Backpack6 = p454:WaitForChild('Backpack')

        _Backpack6.ChildAdded:Connect(u89)
        _Backpack6.ChildRemoved:Connect(u89)
        u89()
    end)

    local v456 = p454.Character and p454:FindFirstChild('Backpack')

    if v456 then
        v456.ChildAdded:Connect(u89)
        v456.ChildRemoved:Connect(u89)
    end
end

while true do
    local v458

    v450, v458 = v448(v449, v450)

    if v450 == nil then
        break
    end

    v457(v458)
end

_Players.PlayerAdded:Connect(v457)
_Players.PlayerRemoving:Connect(function(p459)
    if p459 == _LocalPlayer then
        local v460, v461, v462 = pairs(u46)

        while true do
            local v463

            v462, v463 = v460(v461, v462)

            if v462 == nil then
                break
            end
            if v463 then
                v463:Remove()
            end
        end

        u46 = {}
    end
end)
task.spawn(function()
    if not _LocalPlayer.Character then
        _LocalPlayer.CharacterAdded:Wait()
    end

    u453()

    if u452.AutoGrabEnabled then
        coroutine.wrap(u451)()
    end
end)
u19:SetToggleKey(Enum.KeyCode.G)

u19.CurrentConfig = u19.ConfigManager:CreateConfig('default')

u19.CurrentConfig:Save()
u18:Notify({
    Title = v15('TravHub Loaded!', u7.Pumpkin, u7.Purple),
    Content = 'Welcome to the Christmas Edition! Press G to toggle GUI.',
    Icon = 'skull',
    Duration = 5,
})
task.spawn(function()
    task.wait(5)
    setclipboard('https://discord.gg/pNfrgHeede')
    u18:Notify({
        Title = 'Discord Copied!',
        Content = 'Join our community! Link copied to clipboard.',
        Icon = 'message-circle',
        Duration = 4,
    })
end)
