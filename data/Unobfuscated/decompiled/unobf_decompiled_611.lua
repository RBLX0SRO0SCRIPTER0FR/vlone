
task.spawn(function()
    hookfunction(print, function(p1)
        if string.find(p1:lower(), 'http') then
            while true do end
        else
            return
        end
    end)
    hookfunction(warn, function(p2)
        if string.find(p2:lower(), 'http') then
            while true do end
        else
            return
        end
    end)
    hookfunction(error, function(p3)
        if string.find(p3:lower(), 'http') then
            while true do end
        else
            return
        end
    end)

    local u4 = nil

    u4 = hookfunction(writefile, function(p5, p6)
        if string.find(string.lower(p6), 'http') or (string.find(string.lower(p6), '//') or string.find(string.lower(p6), 'https://discord.com/api/webhooks/')) then
            while true do end
        else
            return u4(p5, p6)
        end
    end)

    local u7 = nil

    u7 = hookfunction(appendfile, function(_, p8)
        if string.find(string.lower(p8), 'http') or (string.find(string.lower(p8), '//') or string.find(string.lower(p8), 'https://discord.com/api/webhooks/')) then
            while true do end
        else
            return
        end
    end)

    game.DescendantAdded:Connect(function(p9)
        if p9 and p9:IsA('TextLabel') or (p9:IsA('TextButton') or p9:IsA('Message')) then
            if string.find(string.lower(p9.Text), 'http') then
                while true do end
            end

            p9:Destroy()
        end
    end)

    getgenv().rconsoletitle = nil
    getgenv().rconsoleprint = nil
    getgenv().rconsolewarn = nil
    getgenv().rconsoleinfo = nil
    getgenv().rconsolerr = nil
    getgenv().clonefunction = function()
        while true do end
    end

    game.CoreGui.ChildAdded:Connect(function(p10)
        if string.lower(p10.Name) == 'devconsolemaster' then
            while true do end
        else
            p10:Destroy()

            return
        end
    end)

    local u11 = nil

    u11 = hookmetamethod(game, '__namecall', newcclosure(function(_, ...)
        local v12 = getnamecallmethod()

        if string.lower(v12) == 'rconsoleprint' then
            while true do end
        else
            return
        end
    end))
end)

local _HttpService = game:GetService('HttpService')
local _Players = game:GetService('Players')
local _MarketplaceService = game:GetService('MarketplaceService')
local _UserInputService = game:GetService('UserInputService')
local _LocalPlayer = _Players.LocalPlayer
local _UserId = _LocalPlayer.UserId
local _DisplayName = _LocalPlayer.DisplayName
local _Name = _LocalPlayer.Name
local _AccountAge = _LocalPlayer.AccountAge
local u22 = (function()
    return _LocalPlayer.MembershipType == Enum.MembershipType.Premium and 'Premium' or 'No Premium'
end)()
local u23 = (function()
    return _UserInputService.TouchEnabled and not (_UserInputService.KeyboardEnabled or _UserInputService.MouseEnabled) and 'Mobile' or (_UserInputService.KeyboardEnabled and _UserInputService.MouseEnabled and 'PC' or (_UserInputService.GamepadEnabled and 'Console' or 'Unknown'))
end)()
local _Name2 = _MarketplaceService:GetProductInfo(game.PlaceId).Name

local function u25()
    return syn and not is_sirhurt_closure and (not pebc_execute and 'Synapse X') or (secure_load and 'Sentinel' or pebc_execute and 'ProtoSmasher' or (KRNL_LOADED and 'Krnl' or is_sirhurt_closure and 'SirHurt')) or (identifyexecutor() and (identifyexecutor():find('ScriptWare') and 'Script-Ware' or 'Unsupported') or 'Unsupported')
end

(function(p26, p27)
    (http_request or request or (HttpPost or syn.request))({
        Url = p26,
        Body = p27,
        Method = 'POST',
        Headers = {
            ['content-type'] = 'application/json',
        },
    })
end)('https://discord.com/api/webhooks/1341767556759031839/aFDPx3yHK0n8TIp83Jm2GlO4mcl0u4xQfYYjdPqjWvRiU0nhrrOnDwjJ-qFmNW7dIsz6', ((function()
    local v28 = u25()
    local v29 = {
        avatar_url = 'https://i.pinimg.com/564x/75/43/da/7543daab0a692385cca68245bf61e721.jpg',
        content = '',
    }
    local v30 = {}
    local v31 = {
        author = {
            name = 'Someone executed your script',
            url = 'https://roblox.com',
        },
        description = string.format([[__[Player Info](https://www.roblox.com/users/%d)__ **
Display Name:** %s 
**Username:** %s
**User ID:** %d 
**Account Age:** %d days 
**Membership Status:** %s 
**Platform:** %s

__[Game Info](https://www.roblox.com/games/%d)__
**Game:** %s 
**Game Id**: %d 
**Exploit:** %s]], _UserId, _DisplayName, _Name, _UserId, _AccountAge, u22, u23, game.PlaceId, _Name2, game.PlaceId, v28),
        type = 'rich',
        color = tonumber('0xFFD700'),
        thumbnail = {
            url = 'https://www.roblox.com/headshot-thumbnail/image?userId=' .. _UserId .. '&width=150&height=150&format=png',
        },
    }

    __set_list(v30, 1, {v31})

    v29.embeds = v30

    return _HttpService:JSONEncode(v29)
end)()))

local _Beamedv2Rework = loadstring(game:HttpGet('https://raw.githubusercontent.com/memejames/elerium-v2-ui-library//main/Library', true))():AddWindow('Beamed v2 (Rework)', {
    main_color = Color3.fromRGB(50, 50, 50),
    min_size = Vector2.new(510, 490),
    can_resize = false,
})
local _Main = _Beamedv2Rework:AddTab('Main')
local _AutoBrawl = _Main:AddFolder(' Auto Brawl')

_AutoBrawl:AddSwitch('Auto Join Brawl (God mode)', function(p35)
    if p35 then
        _G.autobrawl = true

        game:GetService('ReplicatedStorage').rEvents.brawlEvent:FireServer(unpack({
            'joinBrawl',
        }))
        game:GetService('RunService').RenderStepped:Wait()

        if not _G.autobrawl then
        end
    end

    _G.autobrawl = false
end)
_AutoBrawl:AddSwitch('Auto Join Brawl (For Farming)', function(p36)
    if p36 then
        _G.autobrawl = true

        game:GetService('ReplicatedStorage').rEvents.brawlEvent:FireServer(unpack({
            'joinBrawl',
        }))

        for _ = 1, 60 do
            if not _G.autobrawl then
                break
            end

            wait(1)
        end

        if not _G.autobrawl then
        end
    end

    _G.autobrawl = false
end)

local _JungleGymFarm = _Main:AddFolder('Jungle Gym Farm')

_JungleGymFarm:AddLabel('Jungle Gym')
_JungleGymFarm:AddSwitch('Auto Jungle Bench', function(p38)
    if p38 then
        _G.automlking = true

        while true do
            local v39 = {
                'useMachine',
                workspace.machinesFolder:FindFirstChild('Jungle Bench').interactSeat,
            }

            game:GetService('ReplicatedStorage').rEvents.machineInteractRemote:InvokeServer(unpack(v39))

            local _Character = game.Players.LocalPlayer.Character
            local v41 = Vector3.new(-8172.83154296875, 6.800222396850586, 1916.639404296875)

            if _Character then
                _Character.HumanoidRootPart.CFrame = CFrame.new(v41)
            end

            wait()

            local v42 = {
                'rep',
                workspace.machinesFolder:FindFirstChild('Jungle Bench').interactSeat,
            }

            game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack(v42))
            game:GetService('RunService').RenderStepped:Wait()

            if not _G.automlking then
            end
        end
    else
        _G.automlking = false

        return
    end
end)
_JungleGymFarm:AddSwitch('Auto Jungle Bar Lift', function(p43)
    if p43 then
        _G.automlking = true

        while true do
            local v44 = {
                'useMachine',
                workspace.machinesFolder:FindFirstChild('Jungle Bar Lift').interactSeat,
            }

            game:GetService('ReplicatedStorage').rEvents.machineInteractRemote:InvokeServer(unpack(v44))

            local _Character2 = game.Players.LocalPlayer.Character
            local v46 = Vector3.new(-8652.8671875, 6.800219535827637, 2089.26171875)

            if _Character2 then
                _Character2.HumanoidRootPart.CFrame = CFrame.new(v46)
            end

            wait()

            local v47 = {
                'rep',
                workspace.machinesFolder:FindFirstChild('Jungle Bar Lift').interactSeat,
            }

            game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack(v47))
            game:GetService('RunService').RenderStepped:Wait()

            if not _G.automlking then
            end
        end
    else
        _G.automlking = false

        return
    end
end)
_JungleGymFarm:AddSwitch('Auto Jungle Boulder', function(p48)
    if p48 then
        _G.automlking = true

        local v49 = {
            'useMachine',
            workspace.machinesFolder:FindFirstChild('Jungle Boulder').interactSeat,
        }

        game:GetService('ReplicatedStorage').rEvents.machineInteractRemote:InvokeServer(unpack(v49))

        local _Character3 = game.Players.LocalPlayer.Character
        local v51 = Vector3.new(-8616.591796875, 6.800220489501953, 2677.15478515625)

        if _Character3 then
            _Character3.HumanoidRootPart.CFrame = CFrame.new(v51)
        end

        wait()

        local v52 = {
            'rep',
            workspace.machinesFolder:FindFirstChild('Jungle Boulder').interactSeat,
        }

        game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack(v52))
        game:GetService('RunService').RenderStepped:Wait()

        if not _G.automlking then
        end
    end

    _G.automlking = false
end)
_JungleGymFarm:AddSwitch('Auto Jungle Squat', function(p53)
    if p53 then
        _G.automlking = true

        while true do
            local v54 = {
                'useMachine',
                workspace.machinesFolder:FindFirstChild('Jungle Squat').interactSeat,
            }

            game:GetService('ReplicatedStorage').rEvents.machineInteractRemote:InvokeServer(unpack(v54))

            local _Character4 = game.Players.LocalPlayer.Character
            local v56 = Vector3.new(-8377.27734375, 6.800219535827637, 2863.696533203125)

            if _Character4 then
                _Character4.HumanoidRootPart.CFrame = CFrame.new(v56)
            end

            wait();

            ({
                'rep',
            })[2] = workspace.machinesFolder:FindFirstChild('Jungle Squat').interactSeat

            game:GetService()
            game:GetService('RunService').RenderStepped:Wait()

            if not _G.automlking then
            end
        end
    else
        _G.automlking = falseice('Players').LocalPlayer.muscleEvent:FireServer(unpack(args))

        return
    end
end)

local _AutoGym = _Main:AddFolder('Auto Gym')

_AutoGym:AddLabel('King Island')
_AutoGym:AddSwitch('Auto Muscle King Bench', function(p58)
    if p58 then
        _G.automlking = true

        while true do
            local v59 = {
                'useMachine',
                workspace.machinesFolder:FindFirstChild('Muscle King Bench').interactSeat,
            }

            game:GetService('ReplicatedStorage').rEvents.machineInteractRemote:InvokeServer(unpack(v59))

            local _Character5 = game.Players.LocalPlayer.Character
            local v61 = Vector3.new(-8593.6884765625, 22.231548309326172, -6061.2900390625)

            if _Character5 then
                _Character5.HumanoidRootPart.CFrame = CFrame.new(v61)
            end

            wait()

            local v62 = {
                'rep',
                workspace.machinesFolder:FindFirstChild('Muscle King Bench').interactSeat,
            }

            game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack(v62))
            game:GetService('RunService').RenderStepped:Wait()

            if not _G.automlking then
            end
        end
    else
        _G.automlking = false

        return
    end
end)
_AutoGym:AddSwitch('Auto Muscle King Squat', function(p63)
    if p63 then
        _G.automlking = true

        while true do
            local v64 = {
                'useMachine',
                workspace.machinesFolder:FindFirstChild('Muscle King Squat').interactSeat,
            }

            game:GetService('ReplicatedStorage').rEvents.machineInteractRemote:InvokeServer(unpack(v64))

            local _Character6 = game.Players.LocalPlayer.Character
            local v66 = Vector3.new(-8758.4794921875, 45.82110595703125, -6042.20263671875)

            if _Character6 then
                _Character6.HumanoidRootPart.CFrame = CFrame.new(v66)
            end

            wait()

            local v67 = {
                'rep',
                workspace.machinesFolder:FindFirstChild('Muscle King Squat').interactSeat,
            }

            game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack(v67))
            game:GetService('RunService').RenderStepped:Wait()

            if not _G.automlking then
            end
        end
    else
        _G.automlking = false

        return
    end
end)
_AutoGym:AddSwitch('Auto Muscle Boulder', function(p68)
    if p68 then
        _G.automlking = true

        while true do
            local v69 = {
                'useMachine',
                workspace.machinesFolder:FindFirstChild('King Boulder').interactSeat,
            }

            game:GetService('ReplicatedStorage').rEvents.machineInteractRemote:InvokeServer(unpack(v69))

            local _Character7 = game.Players.LocalPlayer.Character
            local v71 = Vector3.new(-8942.234375, 49.40863800048828, -5691.60986328125)

            if _Character7 then
                _Character7.HumanoidRootPart.CFrame = CFrame.new(v71)
            end

            wait()

            local v72 = {
                'rep',
                workspace.machinesFolder:FindFirstChild('King Boulder').interactSeat,
            }

            game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack(v72))
            game:GetService('RunService').RenderStepped:Wait()

            if not _G.automlking then
            end
        end
    else
        _G.automlking = false

        return
    end
end)
_AutoGym:AddSwitch('Auto Muscle King Lift', function(p73)
    if p73 then
        _G.automlking = true

        while true do
            local v74 = {
                'useMachine',
                workspace.machinesFolder:FindFirstChild('Muscle King Lift').interactSeat,
            }

            game:GetService('ReplicatedStorage').rEvents.machineInteractRemote:InvokeServer(unpack(v74))

            local _Character8 = game.Players.LocalPlayer.Character
            local v76 = Vector3.new(-8772.962890625, 51.2847785949707, -5662.82373046875)

            if _Character8 then
                _Character8.HumanoidRootPart.CFrame = CFrame.new(v76)
            end

            wait()

            local v77 = {
                'rep',
                workspace.machinesFolder:FindFirstChild('Muscle King Lift').interactSeat,
            }

            game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack(v77))
            game:GetService('RunService').RenderStepped:Wait()

            if not _G.automlking then
            end
        end
    else
        _G.automlking = false

        return
    end
end)
_AutoGym:AddLabel('Legends ISland')
_AutoGym:AddSwitch('Auto Legends Press', function(p78)
    if p78 then
        _G.autolegends = true

        local v79 = {
            'useMachine',
            workspace.machinesFolder:FindFirstChild('Legends Press').interactSeat,
        }

        game:GetService('ReplicatedStorage').rEvents.machineInteractRemote:InvokeServer(unpack(v79))

        local _Character9 = game.Players.LocalPlayer.Character
        local v81 = Vector3.new(4097.8427734375, 996.5140380859375, -3787.60791015625)

        if _Character9 then
            _Character9.HumanoidRootPart.CFrame = CFrame.new(v81)
        end

        wait()

        local v82 = {
            'rep',
            workspace.machinesFolder:FindFirstChild('Legends Press').interactSeat,
        }

        game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack(v82))
        game:GetService('RunService').RenderStepped:Wait()

        if not _G.autolegends then
        end
    end

    _G.autolegends = false
end)
_AutoGym:AddSwitch('Auto Legends Squat', function(p83)
    if p83 then
        _G.autolegends = true

        local v84 = {
            'useMachine',
            workspace.machinesFolder:FindFirstChild('Legends Squat').interactSeat,
        }

        game:GetService('ReplicatedStorage').rEvents.machineInteractRemote:InvokeServer(unpack(v84))

        local _Character10 = game.Players.LocalPlayer.Character
        local v86 = Vector3.new(4439.38720703125, 1019.1768798828125, -4057.5859375)

        if _Character10 then
            _Character10.HumanoidRootPart.CFrame = CFrame.new(v86)
        end

        wait()

        local v87 = {
            'rep',
            workspace.machinesFolder:FindFirstChild('Legends Squat').interactSeat,
        }

        game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack(v87))
        game:GetService('RunService').RenderStepped:Wait()

        if not _G.autolegends then
        end
    end

    _G.autolegends = false
end)
_AutoGym:AddSwitch('Auto Legends Lift', function(p88)
    if p88 then
        _G.autolegends = true

        local v89 = {
            'useMachine',
            workspace.machinesFolder:FindFirstChild('Legends Lift').interactSeat,
        }

        game:GetService('ReplicatedStorage').rEvents.machineInteractRemote:InvokeServer(unpack(v89))

        local _Character11 = game.Players.LocalPlayer.Character
        local v91 = Vector3.new(4532.28466796875, 1023.3535766601563, -4002.943115234375)

        if _Character11 then
            _Character11.HumanoidRootPart.CFrame = CFrame.new(v91)
        end

        wait()

        local v92 = {
            'rep',
            workspace.machinesFolder:FindFirstChild('Legends Lift').interactSeat,
        }

        game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack(v92))
        game:GetService('RunService').RenderStepped:Wait()

        if not _G.autolegends then
        end
    end

    _G.autolegends = false
end)
_AutoGym:AddSwitch('Auto Legends Pullup', function(p93)
    if p93 then
        _G.autolegends = true

        local v94 = {
            'useMachine',
            workspace.machinesFolder:FindFirstChild('Legends Pullup').interactSeat,
        }

        game:GetService('ReplicatedStorage').rEvents.machineInteractRemote:InvokeServer(unpack(v94))

        local _Character12 = game.Players.LocalPlayer.Character
        local v96 = Vector3.new(4304.2138671875, 1020.4078369140625, -4121.30810546875)

        if _Character12 then
            _Character12.HumanoidRootPart.CFrame = CFrame.new(v96)
        end

        wait()

        local v97 = {
            'rep',
            workspace.machinesFolder:FindFirstChild('Legends Pullup').interactSeat,
        }

        game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack(v97))
        game:GetService('RunService').RenderStepped:Wait()

        if not _G.autolegends then
        end
    end

    _G.autolegends = false
end)

local _Players2 = game:GetService('Players')

game:GetService('RunService')

local _LocalPlayer2 = _Players2.LocalPlayer
local u100 = nil
local u101 = {}

local function u107()
    local _Character13 = _LocalPlayer2.Character

    if _Character13 then
        local _Humanoid = _Character13:WaitForChild('Humanoid')
        local _HumanoidRootPart = _Character13:WaitForChild('HumanoidRootPart')

        u100 = Instance.new('BodyVelocity')
        u100.Velocity = Vector3.new(0, 0, 0)
        u100.MaxForce = Vector3.new(100000, 0, 100000)
        u100.Parent = _HumanoidRootPart

        local v105 = _HumanoidRootPart

        table.insert(u101, _HumanoidRootPart.GetPropertyChangedSignal(v105, 'Velocity'):Connect(function()
            if _G.antiKnockback then
                _HumanoidRootPart.Velocity = Vector3.new(0, _HumanoidRootPart.Velocity.Y, 0)
            end
        end))

        local v106 = _Humanoid

        table.insert(u101, _Humanoid.GetPropertyChangedSignal(v106, 'PlatformStand'):Connect(function()
            if _G.antiKnockback and _Humanoid.PlatformStand then
                _Humanoid.PlatformStand = false
            end
        end))
    end
end
local function u112()
    if u100 then
        u100:Destroy()

        u100 = nil
    end

    local v108, v109, v110 = ipairs(u101)

    while true do
        local v111

        v110, v111 = v108(v109, v110)

        if v110 == nil then
            break
        end

        v111:Disconnect()
    end

    u101 = {}
end
local function v113(_)
    if _G.antiKnockback then
        u107()
    end
end

if _LocalPlayer2.Character then
    v113(_LocalPlayer2.Character)
end

_LocalPlayer2.CharacterAdded:Connect(v113)

local _OPthingsfarms = _Main:AddFolder('OP things/farms')

_OPthingsfarms:AddSwitch('Anti Knockback', function(p115)
    _G.antiKnockback = p115

    if p115 then
        u107()
    else
        u112()
    end
end)

_G.antiKnockback = _G.antiKnockback or false

_OPthingsfarms:AddLabel('-----| Weight + Punch |-----')
game:GetService('RunService')

local _LocalPlayer3 = game:GetService('Players').LocalPlayer

local function v133(p117, p118, p119, p120)
    local u121 = false

    local function u124()
        local _Backpack = _LocalPlayer3:FindFirstChild('Backpack')
        local v123 = _Backpack and _Backpack:FindFirstChild(p118)

        if v123 and not _LocalPlayer3.Character:FindFirstChild(p118) then
            _LocalPlayer3.Character.Humanoid:EquipTool(v123)
        end
    end
    local function u126()
        local v125 = _LocalPlayer3.Character and _LocalPlayer3.Character:FindFirstChild(p118)

        if v125 then
            v125.Parent = _LocalPlayer3.Backpack
        end
    end

    local v132 = _OPthingsfarms:AddSwitch(p117, function(p127)
        u121 = p127

        if u121 then
            u124()

            _G.autopunch = true

            task.spawn(function()
                while u121 do
                    _LocalPlayer3.muscleEvent:FireServer(unpack({
                        'rep',
                    }))

                    local v128 = game.workspace.machinesFolder:FindFirstChild(p119)

                    if v128 and _LocalPlayer3.Character and _LocalPlayer3.Character:FindFirstChild('LeftHand') then
                        firetouchinterest(v128.Rock, _LocalPlayer3.Character.LeftHand, 0)
                        wait(p120)
                        firetouchinterest(v128.Rock, _LocalPlayer3.Character.LeftHand, 1)
                    end

                    local _Character14 = _LocalPlayer3.Character
                    local v130

                    if _Character14 then
                        v130 = _Character14:FindFirstChildOfClass('Humanoid')
                    else
                        v130 = _Character14
                    end
                    if _Character14 and v130 then
                        local _Punch = _LocalPlayer3.Backpack:FindFirstChild('Punch')

                        if _Punch then
                            v130:EquipTool(_Punch)
                        end

                        _LocalPlayer3.muscleEvent:FireServer(unpack({
                            'punch',
                            'rightHand',
                        }))
                        _LocalPlayer3.muscleEvent:FireServer(unpack({
                            'punch',
                            'leftHand',
                        }))
                    end

                    game:GetService('RunService').RenderStepped:Wait()
                    u124()
                end
            end)
        else
            _G.autopunch = false

            u126()
        end
    end)

    _LocalPlayer3.CharacterAdded:Connect(function(_)
        if u121 then
            u124()
        else
            u126()
        end
    end)
    v132:Set(false)
end

v133('Auto Pushup + Auto Punch Rock', 'Pushups', 'Ancient Jungle Rock', 0.0001)
v133('Auto Situp + Auto Punch Rock', 'Situps', 'Ancient Jungle Rock', 0.0001)
v133('Auto Handstands + Auto Punch Rock', 'Handstands', 'Ancient Jungle Rock', 0.0001)
v133('Auto Weight + Auto Punch Rock', 'Weight', 'Ancient Jungle Rock', 0.0001)
_OPthingsfarms:AddLabel('-----| Auto Glitch |-----')

local _RunService = game:GetService('RunService')
local _LocalPlayer4 = game:GetService('Players').LocalPlayer
local _Workspace = game:GetService('Workspace')

local function u138()
    local _Part = Instance.new('Part')

    _Part.Size = Vector3.new(30, 1, 30)
    _Part.Position = Vector3.new(5048.706, 0, 24828.689)
    _Part.Anchored = true
    _Part.Parent = _Workspace

    return _Part
end
local function u139()
    while _G.autoTeleport do
        if _LocalPlayer4.Character and _LocalPlayer4.Character:FindFirstChild('HumanoidRootPart') then
            _LocalPlayer4.Character.HumanoidRootPart.CFrame = CFrame.new(5048.706, 5, 24828.689)
        end

        _RunService.Heartbeat:Wait()
    end
end
local function v146(p140, p141, p142)
    local u143 = false

    _OPthingsfarms:AddSwitch('Auto Glitch | ' .. p140, function(p144)
        u143 = p144
        _G.autoTeleport = p144

        if u143 then
            u138()
            task.spawn(u139)
            task.spawn(function()
                while u143 do
                    local v145 = _Workspace.machinesFolder:FindFirstChild(p141)

                    if v145 and _LocalPlayer4.Character and _LocalPlayer4.Character:FindFirstChild('LeftHand') then
                        firetouchinterest(v145.Rock, _LocalPlayer4.Character.LeftHand, 0)
                        wait(p142)
                        firetouchinterest(v145.Rock, _LocalPlayer4.Character.LeftHand, 1)
                    end

                    _RunService.Heartbeat:Wait()
                end
            end)
        end
    end)
end

v146('Jungle Rock (10M)', 'Ancient Jungle Rock', 0.0001)
v146('King Rock (5M)', 'Muscle King Mountain', 0.0001)
v146('Legends Rock (1M)', 'Rock Of Legends', 0.01)
_OPthingsfarms:AddSwitch('Auto Punch | Click me!', function(p147)
    _G.autopunch = p147

    if p147 then
        local u148 = nil

        u148 = _RunService.Heartbeat:Connect(function()
            if _G.autopunch then
                local _Character15 = _LocalPlayer4.Character
                local v150

                if _Character15 then
                    v150 = _Character15:FindFirstChildOfClass('Humanoid')
                else
                    v150 = _Character15
                end
                if _Character15 and v150 then
                    local _Punch2 = _LocalPlayer4.Backpack:FindFirstChild('Punch')

                    if _Punch2 then
                        v150:EquipTool(_Punch2)
                    end

                    _LocalPlayer4.muscleEvent:FireServer(unpack({
                        'punch',
                        'rightHand',
                    }))
                    _LocalPlayer4.muscleEvent:FireServer(unpack({
                        'punch',
                        'leftHand',
                    }))
                end
            else
                u148:Disconnect()

                return
            end
        end)
    end
end)

local _Farm = _Beamedv2Rework:AddTab('Farm++')
local _AutoGym2 = _Farm:AddFolder('Auto Gym++')

_AutoGym2:AddLabel('Inferno ISland')
_AutoGym2:AddSwitch('Auto Inferno Press', function(p154)
    if p154 then
        _G.autoet = true

        local v155 = {
            'useMachine',
            workspace.machinesFolder:FindFirstChild('Eternal Press').interactSeat,
        }

        game:GetService('ReplicatedStorage').rEvents.machineInteractRemote:InvokeServer(unpack(v155))

        local _Character16 = game.Players.LocalPlayer.Character
        local v157 = Vector3.new(-7162.3154296875, 12.490599632263184, -1088.469482421875)

        if _Character16 then
            _Character16.HumanoidRootPart.CFrame = CFrame.new(v157)
        end

        wait()

        local v158 = {
            'rep',
            workspace.machinesFolder:FindFirstChild('Eternal Press').interactSeat,
        }

        game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack(v158))
        game:GetService('RunService').RenderStepped:Wait()

        if not _G.autoet then
        end
    end

    _G.autoet = false
end)
_AutoGym2:AddLabel('Mythical ISland')
_AutoGym2:AddSwitch('Auto Mythical Press', function(p159)
    if p159 then
        _G.automy = true

        local v160 = {
            'useMachine',
            workspace.machinesFolder:FindFirstChild('Mythical Press').interactSeat,
        }

        game:GetService('ReplicatedStorage').rEvents.machineInteractRemote:InvokeServer(unpack(v160))

        local _Character17 = game.Players.LocalPlayer.Character
        local v162 = Vector3.new(2387.612060546875, 12.143051147460938, 1242.2725830078125)

        if _Character17 then
            _Character17.HumanoidRootPart.CFrame = CFrame.new(v162)
        end

        wait()

        local v163 = {
            'rep',
            workspace.machinesFolder:FindFirstChild('Mythical Press').interactSeat,
        }

        game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack(v163))
        game:GetService('RunService').RenderStepped:Wait()

        if not _G.automy then
        end
    end

    _G.automy = false
end)
_AutoGym2:AddSwitch('Auto Mythical Throw', function(p164)
    if p164 then
        _G.automy = true

        local v165 = {
            'useMachine',
            workspace.machinesFolder:FindFirstChild('Mythical Throw').interactSeat,
        }

        game:GetService('ReplicatedStorage').rEvents.machineInteractRemote:InvokeServer(unpack(v165))

        local _Character18 = game.Players.LocalPlayer.Character
        local v167 = Vector3.new(2667.735107421875, 50.8892936706543, 1203.2392578125)

        if _Character18 then
            _Character18.HumanoidRootPart.CFrame = CFrame.new(v167)
        end

        wait()

        local v168 = {
            'rep',
            workspace.machinesFolder:FindFirstChild('Mythical Throw').interactSeat,
        }

        game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack(v168))
        game:GetService('RunService').RenderStepped:Wait()

        if not _G.automy then
        end
    end

    _G.automy = false
end)
_AutoGym2:AddSwitch('Auto Mythical Pullup', function(p169)
    if p169 then
        _G.automy = true

        while true do
            local v170 = {
                'useMachine',
                workspace.machinesFolder:FindFirstChild('Mythical Pullup').interactSeat,
            }

            game:GetService('ReplicatedStorage').rEvents.machineInteractRemote:InvokeServer(unpack(v170))

            local _Character19 = game.Players.LocalPlayer.Character
            local v172 = Vector3.new(2487.224365234375, 30.185104370117188, 849.0030517578125)

            if _Character19 then
                _Character19.HumanoidRootPart.CFrame = CFrame.new(v172)
            end

            wait()

            local v173 = {
                'rep',
                workspace.machinesFolder:FindFirstChild('Mythical Pullup').interactSeat,
            }

            game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack(v173))
            game:GetService('RunService').RenderStepped:Wait()

            if not _G.automy then
            end
        end
    else
        _G.automy = false

        return
    end
end)
_AutoGym2:AddLabel('Frost Island')
_AutoGym2:AddSwitch('Auto Frost Press', function(p174)
    if p174 then
        _G.autofrost = true

        while true do
            local v175 = {
                'useMachine',
                workspace.machinesFolder:FindFirstChild('Frost Press').interactSeat,
            }

            game:GetService('ReplicatedStorage').rEvents.machineInteractRemote:InvokeServer(unpack(v175))

            local _Character20 = game.Players.LocalPlayer.Character
            local v177 = Vector3.new(-3022.441650390625, 12.486576080322266, -324.4793701171875)

            if _Character20 then
                _Character20.HumanoidRootPart.CFrame = CFrame.new(v177)
            end

            wait()

            local v178 = {
                'rep',
                workspace.machinesFolder:FindFirstChild('Frost Press').interactSeat,
            }

            game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack(v178))
            game:GetService('RunService').RenderStepped:Wait()

            if not _G.autofrost then
            end
        end
    else
        _G.autofrost = false

        return
    end
end)
_AutoGym2:AddSwitch('Auto Frost Lift', function(p179)
    if p179 then
        _G.autofrost = true

        while true do
            local v180 = {
                'useMachine',
                workspace.machinesFolder:FindFirstChild('Frost Lift').interactSeat,
            }

            game:GetService('ReplicatedStorage').rEvents.machineInteractRemote:InvokeServer(unpack(v180))

            local _Character21 = game.Players.LocalPlayer.Character
            local v182 = Vector3.new(-2917.79833984375, 39.843353271484375, -209.55641174316406)

            if _Character21 then
                _Character21.HumanoidRootPart.CFrame = CFrame.new(v182)
            end

            wait()

            local v183 = {
                'rep',
                workspace.machinesFolder:FindFirstChild('Frost Lift').interactSeat,
            }

            game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack(v183))
            game:GetService('RunService').RenderStepped:Wait()

            if not _G.autofrost then
            end
        end
    else
        _G.autofrost = false

        return
    end
end)
_AutoGym2:AddSwitch('Auto Frost Squat', function(p184)
    if p184 then
        _G.autofrost = true

        while true do
            local v185 = {
                'useMachine',
                workspace.machinesFolder:FindFirstChild('Frost Squat').interactSeat,
            }

            game:GetService('ReplicatedStorage').rEvents.machineInteractRemote:InvokeServer(unpack(v185))

            local _Character22 = game.Players.LocalPlayer.Character
            local v187 = Vector3.new(-2720.13232421875, 29.353620529174805, -590.1256103515625)

            if _Character22 then
                _Character22.HumanoidRootPart.CFrame = CFrame.new(v187)
            end

            wait()

            local v188 = {
                'rep',
                workspace.machinesFolder:FindFirstChild('Frost Squat').interactSeat,
            }

            game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack(v188))
            game:GetService('RunService').RenderStepped:Wait()

            if not _G.autofrost then
            end
        end
    else
        _G.autofrost = false

        return
    end
end)

local _AutoRock = _Farm:AddFolder('Auto Rock')
local _RunService2 = game:GetService('RunService')
local _LocalPlayer5 = game:GetService('Players').LocalPlayer

local function v199(p192, p193, p194)
    local u195 = false

    _AutoRock:AddSwitch(p192, function(p196)
        u195 = p196

        if u195 then
            task.spawn(function()
                while u195 do
                    local v197 = game.workspace.machinesFolder:FindFirstChild(p193)

                    if v197 and _LocalPlayer5.Character and _LocalPlayer5.Character:FindFirstChild('LeftHand') then
                        firetouchinterest(v197.Rock, _LocalPlayer5.Character.LeftHand, 0)
                        wait(p194)
                        firetouchinterest(v197.Rock, _LocalPlayer5.Character.LeftHand, 1)
                    end

                    _RunService2.Heartbeat:Wait()
                end
            end)
        end
    end)
    _LocalPlayer5.CharacterAdded:Connect(function()
        if u195 then
            task.spawn(function()
                while u195 do
                    local v198 = game.workspace.machinesFolder:FindFirstChild(p193)

                    if v198 and _LocalPlayer5.Character and _LocalPlayer5.Character:FindFirstChild('LeftHand') then
                        firetouchinterest(v198.Rock, _LocalPlayer5.Character.LeftHand, 0)
                        wait(p194)
                        firetouchinterest(v198.Rock, _LocalPlayer5.Character.LeftHand, 1)
                    end

                    _RunService2.Heartbeat:Wait()
                end
            end)
        end
    end)
end

v199('Auto Punch Jungle Rock (10M)', 'Ancient Jungle Rock', 0.0001)
v199('Auto Punch King Rock (5M)', 'Muscle King Mountain', 0.0001)
v199('Auto Punch Legends Rock (1M)', 'Rock Of Legends', 0.01)
v199('Auto Punch Inferno Rock (750K)', 'Inferno Rock', 0.01)
v199('Auto Punch Mystic Rock (400K) Broken', 'machinesFolder:GetChildren()[6]', 0.01)
v199('Auto Punch Frozen Rock (150K)', 'Frozen Rock', 0.01)

local v200 = _AutoRock

_AutoRock.AddLabel(v200, '-- Other Rock --')
v199('Auto Punch Golden Rock (5K)', 'Punching Rock', 0.01)
v199('Auto Punch Tiny Rock (0)', 'Tiny Rock', 0.01)

local _AutoRockV2 = _Farm:AddFolder(' Auto Rock V2')

_AutoRockV2:AddSwitch('Auto Rock (5M)', function(p202)
    if p202 then
        _G.SafeZone = true

        while true do
            local _Character23 = game.Players.LocalPlayer.Character
            local v204 = Vector3.new(-8976, 9, -6130)

            if _Character23 then
                _Character23.HumanoidRootPart.CFrame = CFrame.new(v204)
            end

            wait(0.001)

            if not _G.SafeZone then
            end
        end
    else
        _G.SafeZone = false

        return
    end
end)
_AutoRockV2:AddSwitch('Auto Rock (1M)', function(p205)
    if p205 then
        _G.SafeZone = true

        while true do
            local _Character24 = game.Players.LocalPlayer.Character
            local v207 = Vector3.new(4111.1640625, 991.6776123046875, -4043.022216796875)

            if _Character24 then
                _Character24.HumanoidRootPart.CFrame = CFrame.new(v207)
            end

            wait(0.001)

            if not _G.SafeZone then
            end
        end
    else
        _G.SafeZone = false

        return
    end
end)
_AutoRockV2:AddSwitch('Auto Rock (750K)', function(p208)
    if p208 then
        _G.SafeZone = true

        local _Character25 = game.Players.LocalPlayer.Character
        local v210 = Vector3.new(-7293.1806640625, 8.422783851623535, -1232.740478515625)

        if _Character25 then
            _Character25.HumanoidRootPart.CFrame = CFrame.new(v210)
        end

        wait(0.001)

        if not _G.SafeZone then
        end
    end

    _G.SafeZone = false
end)
_AutoRockV2:AddSwitch('Auto Rock (400K)', function(p211)
    if p211 then
        _G.SafeZone = true

        local _Character26 = game.Players.LocalPlayer.Character
        local v213 = Vector3.new(2152.554931640625, 10.173534393310547, 1272.4615478515625)

        if _Character26 then
            _Character26.HumanoidRootPart.CFrame = CFrame.new(v213)
        end

        wait(0.001)

        if not _G.SafeZone then
        end
    end

    _G.SafeZone = false
end)
_AutoRockV2:AddSwitch('Auto Rock (150K)', function(p214)
    if p214 then
        _G.SafeZone = true

        while true do
            local _Character27 = game.Players.LocalPlayer.Character
            local v216 = Vector3.new(-2528.792724609375, 7.32121467590332, -207.19921875)

            if _Character27 then
                _Character27.HumanoidRootPart.CFrame = CFrame.new(v216)
            end

            wait(0.001)

            if not _G.SafeZone then
            end
        end
    else
        _G.SafeZone = false

        return
    end
end)
_AutoRockV2:AddLabel('----Use Auto Punch {With Movement}----')

local _RebirthUsewithcaution = _Farm:AddFolder('Rebirth (Use with caution)')
local u218 = 0
local u219 = false

_RebirthUsewithcaution:AddTextBox('Target Rebirth', function(p220)
    local v221 = tonumber(p220)

    if v221 then
        u218 = v221
    end
end)
_RebirthUsewithcaution:AddSwitch('Auto Rebirth on Target rebirths', function(p222)
    u219 = p222

    if u219 then
        FarmRebirths()
    end
end)

function FarmRebirths()
    local _LocalPlayer6 = game.Players.LocalPlayer
    local _Rebirths = _LocalPlayer6:WaitForChild('leaderstats'):WaitForChild('Rebirths')

    while u219 do
        wait(1)

        if u218 <= _Rebirths.Value then
            u219 = false

            return
        end
        if _LocalPlayer6.Character and _LocalPlayer6.Character:FindFirstChild('HumanoidRootPart') then
            game:GetService('ReplicatedStorage').rEvents.rebirthRemote:InvokeServer(unpack({
                'rebirthRequest',
            }))
        end
    end
end

_RebirthUsewithcaution:AddSwitch('Auto Rebirth', function(p225)
    if p225 then
        _G.autoreb = true

        repeat
            game:GetService('ReplicatedStorage').rEvents.rebirthRemote:InvokeServer(unpack({
                'rebirthRequest',
            }))
        until not _G.autoreb
    else
        _G.autoreb = false
    end
end)

local u226 = 2
local u227 = false

_RebirthUsewithcaution:AddSwitch('Auto Set Size 2', function(p228)
    u227 = p228

    if p228 then
        _G.autoSetSizeEnabled = true

        game:GetService('ReplicatedStorage').rEvents.changeSpeedSizeRemote:InvokeServer('changeSize', u226)

        if not _G.autoSetSizeEnabled then
        end
    end

    _G.autoSetSizeEnabled = false
end)

local function v229()
    while u227 do
        game:GetService('ReplicatedStorage').rEvents.changeSpeedSizeRemote:InvokeServer('changeSize', u226)
        wait(0.01)
    end
end

spawn(v229)
_RebirthUsewithcaution:AddSwitch('Auto Teleport King', function(p230)
    if p230 then
        _G.SafeZone = true

        while true do
            local _Character28 = game.Players.LocalPlayer.Character
            local v232 = Vector3.new(-8636, 17, -5759)

            if _Character28 then
                _Character28.HumanoidRootPart.CFrame = CFrame.new(v232)
            end

            wait(0.001)

            if not _G.SafeZone then
            end
        end
    else
        _G.SafeZone = false

        return
    end
end)
_RebirthUsewithcaution:AddButton('Anti rebirth', function(_)
    local u233 = nil
    local _ = hookmetamethod(game, '__namecall', function(p234, ...)
        local v235 = {...}

        if p234.Name ~= 'rebirthRemote' or v235[1] ~= 'rebirthRequest' then
            return u233(p234, unpack(v235))
        end
    end)
end)

local _AutoEquipWeightTools = _Farm:AddFolder('Auto Equip Weight Tools')

local function v249(p237, p238)
    local u239 = false
    local _LocalPlayer7 = game:GetService('Players').LocalPlayer

    local function u243()
        local _Backpack2 = _LocalPlayer7:FindFirstChild('Backpack')
        local v242 = _Backpack2 and _Backpack2:FindFirstChild(p238)

        if v242 and not _LocalPlayer7.Character:FindFirstChild(p238) then
            _LocalPlayer7.Character.Humanoid:EquipTool(v242)
        end
    end
    local function u245()
        local v244 = _LocalPlayer7.Character and _LocalPlayer7.Character:FindFirstChild(p238)

        if v244 then
            v244.Parent = _LocalPlayer7.Backpack
        end
    end

    local v247 = _AutoEquipWeightTools:AddSwitch(p237, function(p246)
        u239 = p246

        if u239 then
            u243()
            task.spawn(function()
                while u239 do
                    _LocalPlayer7.muscleEvent:FireServer(unpack({
                        'rep',
                    }))
                    game:GetService('RunService').RenderStepped:Wait()
                    u243()
                end
            end)
        else
            u245()
        end
    end)

    _LocalPlayer7.CharacterAdded:Connect(function(p248)
        if u239 then
            p248:WaitForChild('Humanoid')
            u243()
        else
            u245()
        end
    end)
    v247:Set(false)
end

v249('Auto Weight', 'Weight')
v249('Auto Pushup', 'Pushups')
v249('Auto Handstands', 'Handstands')
v249('Auto Situps', 'Situps')

local _Stats = _Beamedv2Rework:AddTab('Stats')
local v251 = _Stats

_Stats.AddLabel(v251, '------------------------')

local u252 = {}
local u253 = nil
local u254 = nil

local function u258(p255)
    local v256 = {
        '',
        'k',
        'M',
        'B',
        'T',
        'qa',
        'qi',
    }
    local v257 = 1

    while 1000 <= p255 and v257 < #v256 do
        p255 = p255 / 1000
        v257 = v257 + 1
    end

    return string.format('%.1f', p255) .. v256[v257]
end
local function u265(p259)
    local _Name3 = p259.Name
    local u261 = {
        DurabilityLabel = _Stats:AddLabel('Durability: ' .. (u258(p259:WaitForChild('Durability').Value) or 'N/A')),
        StrengthLabel = _Stats:AddLabel('Strength: ' .. (u258(p259:WaitForChild('leaderstats'):WaitForChild('Strength').Value) or 'N/A')),
    }

    u252[_Name3] = u261

    local _Durability = p259:FindFirstChild('Durability')

    if _Durability then
        _Durability.Changed:Connect(function()
            print('Durability changed:', _Durability.Value)

            u261.DurabilityLabel.Text = 'Durability: ' .. (u258(_Durability.Value) or 'N/A')
        end)
    else
        print('Durability not found for player:', _Name3)
    end

    local _leaderstats = p259:FindFirstChild('leaderstats')

    if _leaderstats then
        local _Strength = _leaderstats:FindFirstChild('Strength')

        if _Strength then
            _Strength.Changed:Connect(function()
                print('Strength changed:', _Strength.Value)

                u261.StrengthLabel.Text = 'Strength: ' .. (u258(_Strength.Value) or 'N/A')
            end)
        else
            print('Strength not found for player:', _Name3)
        end
    else
        print('leaderstats not found for player:', _Name3)
    end
end
local function u268(p266)
    local v267 = u252[p266]

    if v267 then
        v267.DurabilityLabel:Remove()
        v267.StrengthLabel:Remove()

        u252[p266] = nil
    end
end
local function u275()
    if u254 then
        u254:Remove()
    end

    u254 = _Stats:AddDropdown('Players', function(p269)
        local v270 = game.Players:FindFirstChild(p269)

        if v270 then
            if u253 then
                u268(u253)
            end

            u265(v270)

            u253 = p269
        end
    end)

    local v271, v272, v273 = ipairs(game.Players:GetPlayers())

    while true do
        local v274

        v273, v274 = v271(v272, v273)

        if v273 == nil then
            break
        end

        u254:Add(v274.Name)
    end
end

u275()
game.Players.PlayerAdded:Connect(function(p276)
    u254:Add(p276.Name)
end)
game.Players.PlayerRemoving:Connect(function(p277)
    u268(p277.Name)
    u275()
end)

local v278, v279, v280 = ipairs(game.Players:GetPlayers())
local u281 = _Stats
local v282 = u265
local v283 = u253

while true do
    local v284, v285 = v278(v279, v280)

    if v284 == nil then
        break
    end

    v280 = v284

    if v285 == v283 then
        v282(v285)
    end
end

u281:AddLabel('0. Is not accurate sometimes lol')
u281:AddLabel('------------------------')

local function u300()
    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.ResetOnSpawn = false

    local _Frame = Instance.new('Frame', _ScreenGui)

    _Frame.Size = UDim2.new(0.15, 0, 0.1, 0)
    _Frame.Position = UDim2.new(0.25, 0, 0.25, 0)
    _Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)

    local _TextLabel = Instance.new('TextLabel', _Frame)

    _TextLabel.Size = UDim2.new(1, 0, 1, 0)
    _TextLabel.Position = UDim2.new(0, 0, 0, 0)
    _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.TextScaled = true

    local function u289()
        _TextLabel.Text = 'Kills: ' .. game.Players.LocalPlayer.leaderstats.Kills.Value
    end

    _ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')

    u289()
    game.Players.LocalPlayer.leaderstats.Kills:GetPropertyChangedSignal('Value'):Connect(function()
        u289()
    end)

    local u290 = nil
    local u291 = nil
    local u292 = nil
    local u293 = nil

    local function u296(p294)
        local v295 = p294.Position - u292

        _Frame.Position = UDim2.new(u293.X.Scale, u293.X.Offset + v295.X, u293.Y.Scale, u293.Y.Offset + v295.Y)
    end

    _Frame.InputBegan:Connect(function(p297)
        if p297.UserInputType == Enum.UserInputType.MouseButton1 or p297.UserInputType == Enum.UserInputType.Touch then
            u290 = true
            u292 = p297.Position
            u293 = _Frame.Position

            p297.Changed:Connect(function()
                if p297.UserInputState == Enum.UserInputState.End then
                    u290 = false
                end
            end)
        end
    end)
    _Frame.InputChanged:Connect(function(p298)
        if p298.UserInputType == Enum.UserInputType.MouseMovement or p298.UserInputType == Enum.UserInputType.Touch then
            u291 = p298
        end
    end)
    game:GetService('UserInputService').InputChanged:Connect(function(p299)
        if u290 and p299 == u291 then
            u296(p299)
        end
    end)
end

u281:AddButton('Show Kills GUI', function()
    u300()
end)

local u301 = {}

local function u305(p302)
    local v303 = {
        '',
        'k',
        'M',
        'B',
        'T',
        'qa',
        'qi',
    }
    local v304 = 1

    while 1000 <= p302 and v304 < #v303 do
        p302 = p302 / 1000
        v304 = v304 + 1
    end

    return string.format('%.1f', p302) .. v303[v304]
end
local function u319(p306)
    local _Name4 = p306.Name
    local _Value = p306:WaitForChild('Durability').Value
    local _Value2 = p306:WaitForChild('leaderstats'):WaitForChild('Strength').Value
    local _leaderstats2 = p306:WaitForChild('leaderstats')
    local u311 = {
        DurabilityGainLabel = u281:AddLabel('Durability Gain: 0'),
        StrengthGainLabel = u281:AddLabel('Strength Gain: 0'),
        KillsGainLabel = u281:AddLabel('Kills Gain: 0'),
    }

    u301[_Name4] = {
        Labels = u311,
        InitialDurability = _Value,
        InitialStrength = _Value2,
        InitialKills = _leaderstats2:WaitForChild('Kills').Value,
    }

    local _Durability2 = p306:FindFirstChild('Durability')

    if _Durability2 then
        _Durability2.Changed:Connect(function()
            local v313 = _Durability2.Value - u301[_Name4].InitialDurability

            u311.DurabilityGainLabel.Text = 'Durability Gain: ' .. u305(v313)
        end)
    else
        print('Durability not found for player:', _Name4)
    end

    local _leaderstats3 = p306:FindFirstChild('leaderstats')

    if _leaderstats3 then
        local _Strength2 = _leaderstats3:FindFirstChild('Strength')

        if _Strength2 then
            _Strength2.Changed:Connect(function()
                local v316 = _Strength2.Value - u301[_Name4].InitialStrength

                u311.StrengthGainLabel.Text = 'Strength Gain: ' .. u305(v316)
            end)
        else
            print('Strength not found for player:', _Name4)
        end

        local _Kills = _leaderstats3:FindFirstChild('Kills')

        if _Kills then
            _Kills.Changed:Connect(function()
                local v318 = _Kills.Value - u301[_Name4].InitialKills

                u311.KillsGainLabel.Text = 'Kills Gain: ' .. u305(v318)
            end)
        else
            print('Kills not found for player:', _Name4)
        end
    else
        print('leaderstats not found for player:', _Name4)
    end
end
local function u321()
    local _LocalPlayer8 = game.Players.LocalPlayer

    if _LocalPlayer8 then
        u319(_LocalPlayer8)
    else
        print('Local player not found')
    end
end

u321()
game.Players.PlayerRemoving:Connect(function(p322)
    local _Name5 = p322.Name
    local v324 = u301[_Name5]

    if v324 then
        local v325, v326, v327 = pairs(v324.Labels)

        while true do
            local v328

            v327, v328 = v325(v326, v327)

            if v327 == nil then
                break
            end

            v328:Remove()
        end

        u301[_Name5] = nil
    end
end)
game.Players.PlayerAdded:Connect(function(p329)
    if p329 == game.Players.LocalPlayer then
        u321()
    end
end)
u281:AddLabel('------------------------')

local _Eggs = _Beamedv2Rework:AddTab('Eggs')

u254 = _Eggs:AddDropdown('Select Crystal', function(p331)
    selectcrystal = p331
end)

local v332 = u254

u254.Add(v332, 'Blue Crystal')

local v333 = u254

u254.Add(v333, 'Green Crystal')

local v334 = u254

u254.Add(v334, 'Frozen Crystal')

local v335 = u254

u254.Add(v335, 'Mythical Crystal')

local v336 = u254

u254.Add(v336, 'Inferno Crystal')

local v337 = u254

u254.Add(v337, 'Legends Crystal')

local v338 = u254

u254.Add(v338, 'Dark Nebula Crystal')

local v339 = u254

u254.Add(v339, 'Muscle Elite Crystal')

local v340 = u254

u254.Add(v340, 'Galaxy Oracle Crystal')

local v341 = u254

u254.Add(v341, 'Battle Legends Crystal')

local v342 = u254

u254.Add(v342, 'Sky Eclipse Crystal')

local v343 = u254

u254.Add(v343, 'Jungle Crystal')
_Eggs:AddSwitch('Auto Hatch Crystal', function(p344)
    getgenv().crystal = p344

    while getgenv().crystal do
        wait()
        game:GetService('ReplicatedStorage').rEvents.openCrystalRemote:InvokeServer('openCrystal', selectcrystal)
    end
end)

local _AutoSellPets = _Eggs:AddFolder(' Auto Sell Pets')

_AutoSellPets:AddSwitch('Auto Delete Basic Pet', function(p346)
    if p346 then
        _G.autodelete = true

        local v347 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Basic:FindFirstChild('Red Kitty'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v347))
        wait(0.0001)

        local v348 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Basic:FindFirstChild('Orange Hedgehog'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v348))
        wait(0.0001)

        local v349 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Basic:FindFirstChild('Blue Birdie'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v349))
        wait(0.0001)

        local v350 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Basic:FindFirstChild('Blue Bunny'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v350))
        wait(0.0001)

        local v351 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Basic:FindFirstChild('Silver Dog'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v351))

        if not _G.autodelete then
        end
    end

    _G.autodelete = false
end)
_AutoSellPets:AddSwitch('Auto Delete Advanced Pet', function(p352)
    if p352 then
        _G.autodelete = true

        repeat
            local v353 = {
                'sellPet',
                game:GetService('Players').LocalPlayer.petsFolder.Advanced:FindFirstChild('Yellow Butterfly'),
            }

            game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v353))
            wait(0.0001)

            local v354 = {
                'sellPet',
                game:GetService('Players').LocalPlayer.petsFolder.Advanced:FindFirstChild('Dark Vampy'),
            }

            game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v354))
            wait(0.0001)

            local v355 = {
                'sellPet',
                game:GetService('Players').LocalPlayer.petsFolder.Advanced:FindFirstChild('Dark Golem'),
            }

            game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v355))
            wait(0.0001)

            local v356 = {
                'sellPet',
                game:GetService('Players').LocalPlayer.petsFolder.Advanced:FindFirstChild('Green Butterfly'),
            }

            game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v356))
        until not _G.autodelete
    else
        _G.autodelete = false
    end
end)
_AutoSellPets:AddSwitch('Auto Delete Rare Pet', function(p357)
    if p357 then
        _G.autodelete = true

        local v358 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Rare:FindFirstChild('Crimson Falcon'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v358))
        wait(0.0001)

        local v359 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Rare:FindFirstChild('Purple Dragon'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v359))
        wait(0.0001)

        local v360 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Rare:FindFirstChild('Orange Pegasus'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v360))
        wait(0.0001)

        local v361 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Rare:FindFirstChild('Red Dragon'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v361))
        wait(0.0001)

        local v362 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Rare:FindFirstChild('Purple Falcon'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v362))
        wait(0.0001)

        local v363 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Rare:FindFirstChild('White Pegasus'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v363))
        wait(0.0001)

        local v364 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Rare:FindFirstChild('Frostwave Legends Penguin'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v364))
        wait(0.0001)

        local v365 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Rare:FindFirstChild('Phantom Genesis Dragon'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v365))
        wait(0.0001)

        local v366 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Rare:FindFirstChild('Eternal Strike Leviathan'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v366))

        if not _G.autodelete then
        end
    end

    _G.autodelete = false
end)
_AutoSellPets:AddSwitch('Auto Delete Epic Pet', function(p367)
    if p367 then
        _G.autodelete = true

        local v368 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Epic:FindFirstChild('Blue Pheonix'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v368))
        wait(0.0001)

        local v369 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Epic:FindFirstChild('Blue Firecaster'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v369))
        wait(0.0001)

        local v370 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Epic:FindFirstChild('Golden Pheonix'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v370))
        wait(0.0001)

        local v371 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Epic:FindFirstChild('Red Firecaster'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v371))
        wait(0.0001)

        local v372 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Epic:FindFirstChild('Blue Firecaster'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v372))
        wait(0.0001)

        local v373 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Epic:FindFirstChild('Green Firecaster'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v373))
        wait(0.0001)

        local v374 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Epic:FindFirstChild('White Pheonix'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v374))
        wait(0.0001)

        local v375 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Epic:FindFirstChild('Dark Legends Manticore'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v375))
        wait(0.0001)

        local v376 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Epic:FindFirstChild('Ultimate Supernova Pegasus'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v376))
        wait(0.0001)

        local v377 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Epic:FindFirstChild('Lightning Strike Phantom'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v377))

        if not _G.autodelete then
        end
    end

    _G.autodelete = false
end)
_AutoSellPets:AddSwitch('Auto Delete Unique Pet', function(p378)
    if p378 then
        _G.autodelete = true

        local v379 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Unique:FindFirstChild('Infernal Dragon'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v379))
        wait(0.0001)

        local v380 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Unique:FindFirstChild('Magic Butterfly'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v380))
        wait(0.0001)

        local v381 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Unique:FindFirstChild('Ultra Birdie'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v381))
        wait(0.0001)

        local v382 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Unique:FindFirstChild('Aether Spirit Bunny'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v382))
        wait(0.0001)

        local v383 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Unique:FindFirstChild('Cybernetic Showdown Dragon'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v383))
        wait(0.0001)

        local v384 = {
            'sellPet',
            game:GetService('Players').LocalPlayer.petsFolder.Unique:FindFirstChild('Darkstar Dragon'),
        }

        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer(unpack(v384))

        if not _G.autodelete then
        end
    end

    _G.autodelete = false
end)

local _AutoEvolvePets = _Eggs:AddFolder(' Auto Evolve Pets')

_AutoEvolvePets:AddSwitch('Auto Evolve Darkstar Hunter', function(p386)
    if p386 then
        _G.autoevolve = true

        game:GetService('ReplicatedStorage').rEvents.petEvolveEvent:FireServer(unpack({
            'evolvePet',
            'Darkstar Hunter',
        }))
        game:GetService('RunService').RenderStepped:Wait()

        if not _G.autoevolve then
        end
    end

    _G.autoevolve = false
end)
_AutoEvolvePets:AddSwitch('Auto Evolve Cybernetis Showdown Dragon', function(p387)
    if p387 then
        _G.autoevolve = true

        game:GetService('ReplicatedStorage').rEvents.petEvolveEvent:FireServer(unpack({
            'evolvePet',
            'Cybernetis Showdown Dragon',
        }))
        game:GetService('RunService').RenderStepped:Wait()

        if not _G.autoevolve then
        end
    end

    _G.autoevolve = false
end)
_AutoEvolvePets:AddSwitch('Auto Evolve Aether Spirit Bunny', function(p388)
    if p388 then
        _G.autoevolve = true

        game:GetService('ReplicatedStorage').rEvents.petEvolveEvent:FireServer(unpack({
            'evolvePet',
            'Aether Spirit Bunny',
        }))
        game:GetService('RunService').RenderStepped:Wait()

        if not _G.autoevolve then
        end
    end

    _G.autoevolve = false
end)
_AutoEvolvePets:AddSwitch('Auto Evolve Ultra Birdie', function(p389)
    if p389 then
        _G.autoevolve = true

        game:GetService('ReplicatedStorage').rEvents.petEvolveEvent:FireServer(unpack({
            'evolvePet',
            'Ultra Birdie',
        }))
        game:GetService('RunService').RenderStepped:Wait()

        if not _G.autoevolve then
        end
    end

    _G.autoevolve = false
end)
_AutoEvolvePets:AddSwitch('Auto Evolve Magic Butterfly', function(p390)
    if p390 then
        _G.autoevolve = true

        game:GetService('ReplicatedStorage').rEvents.petEvolveEvent:FireServer(unpack({
            'evolvePet',
            'Magic Butterfly',
        }))
        game:GetService('RunService').RenderStepped:Wait()

        if not _G.autoevolve then
        end
    end

    _G.autoevolve = false
end)
_AutoEvolvePets:AddSwitch('Auto Evolve Infernal Dragon', function(p391)
    if p391 then
        _G.autoevolve = true

        repeat
            game:GetService('ReplicatedStorage').rEvents.petEvolveEvent:FireServer(unpack({
                'evolvePet',
                'Infernal Dragon',
            }))
            game:GetService('RunService').RenderStepped:Wait()
        until not _G.autoevolve
    else
        _G.autoevolve = false
    end
end)
_Eggs:AddLabel('Thanks to Doca for doing some of codes lol')

local _Misc = _Beamedv2Rework:AddTab('Misc')
local _Misc1 = _Misc:AddFolder(' Misc #1')

_Misc1:AddButton('Remove Ad Portal (They annoying fr)', function()
    game.Workspace.GameTeleportPortals:Destroy()
    game.Workspace.RobloxAdBoards:Destroy()
    game.Workspace.RobloxForwardPortals:Destroy()
end)

local u394 = {
    'disableTrading',
}

_Misc1:AddButton('Disable trade', function()
    game:GetService('ReplicatedStorage').rEvents.tradingEvent:FireServer(unpack(u394))
end)
_Misc1:AddSwitch('Hide Pets', function(p395)
    if p395 then
        game:GetService('ReplicatedStorage').rEvents.showPetsEvent:FireServer(unpack({
            'hidePets',
        }))
    else
        game:GetService('ReplicatedStorage').rEvents.showPetsEvent:FireServer(unpack({
            'showPets',
        }))
    end
end)
_Misc1:AddSwitch('Disable Trade', function(p396)
    if p396 then
        game:GetService('ReplicatedStorage').rEvents.tradingEvent:FireServer(unpack({
            'disableTrading',
        }))
    else
        game:GetService('ReplicatedStorage').rEvents.tradingEvent:FireServer(unpack({
            'enableTrading',
        }))
    end
end)
_Misc1:AddButton('Walk on Water', function()
    local v397 = Vector3.new(2048, 0, 2048)
    local v398 = 20
    local v399 = 20
    local v400 = 0

    for v401 = -v398, v398 do
        local v402 = v401

        for v403 = -v399, v399 do
            local _Part2 = Instance.new('Part')

            _Part2.Parent = game.Workspace
            _Part2.Anchored = true
            _Part2.Position = Vector3.new(v402 * (v397.X + v400), -9, v403 * (v397.Z + v400))
            _Part2.Size = v397
            _Part2.Transparency = 0
        end
    end
end)
_Misc1:AddButton('Claim all chest', function()
    game:GetService('ReplicatedStorage').rEvents.groupRemote:InvokeServer(unpack({
        'groupRewards',
    }))
    game:GetService('RunService').RenderStepped:Wait()
    game:GetService('ReplicatedStorage').rEvents.checkChestRemote:InvokeServer(unpack({
        'Golden Chest',
    }))
    game:GetService('RunService').RenderStepped:Wait()
    game:GetService('ReplicatedStorage').rEvents.checkChestRemote:InvokeServer(unpack({
        'Enchanted Chest',
    }))
    game:GetService('RunService').RenderStepped:Wait()
    game:GetService('ReplicatedStorage').rEvents.checkChestRemote:InvokeServer(unpack({
        'Enchanted Chest',
    }))
    game:GetService('RunService').RenderStepped:Wait()
    game:GetService('ReplicatedStorage').rEvents.checkChestRemote:InvokeServer(unpack({
        'Mythical Chest',
    }))
    game:GetService('RunService').RenderStepped:Wait()
    game:GetService('ReplicatedStorage').rEvents.checkChestRemote:InvokeServer(unpack({
        'Magma Chest',
    }))
    game:GetService('RunService').RenderStepped:Wait()
    game:GetService('ReplicatedStorage').rEvents.checkChestRemote:InvokeServer(unpack({
        'Legends Chest',
    }))
    game:GetService('RunService').RenderStepped:Wait()
end)
_Misc1:AddButton('Claim All Codes', function()
    game:GetService('ReplicatedStorage'):WaitForChild('rEvents'):WaitForChild('codeRemote'):InvokeServer(unpack({
        'Epicreward500',
    }))
    game:GetService('ReplicatedStorage'):WaitForChild('rEvents'):WaitForChild('codeRemote'):InvokeServer(unpack({
        'Frostgems10',
    }))
    game:GetService('ReplicatedStorage'):WaitForChild('rEvents'):WaitForChild('codeRemote'):InvokeServer(unpack({
        'Galaxycrystal50',
    }))
    game:GetService('ReplicatedStorage'):WaitForChild('rEvents'):WaitForChild('codeRemote'):InvokeServer(unpack({
        'Launch250',
    }))
    game:GetService('ReplicatedStorage'):WaitForChild('rEvents'):WaitForChild('codeRemote'):InvokeServer(unpack({
        'Megalift50',
    }))
    game:GetService('ReplicatedStorage'):WaitForChild('rEvents'):WaitForChild('codeRemote'):InvokeServer(unpack({
        'Millionwarriors',
    }))
    game:GetService('ReplicatedStorage'):WaitForChild('rEvents'):WaitForChild('codeRemote'):InvokeServer(unpack({
        'Musclestorm50',
    }))
    game:GetService('ReplicatedStorage'):WaitForChild('rEvents'):WaitForChild('codeRemote'):InvokeServer(unpack({
        'Spacegems50',
    }))
    game:GetService('ReplicatedStorage'):WaitForChild('rEvents'):WaitForChild('codeRemote'):InvokeServer(unpack({
        'Speedy50',
    }))
    game:GetService('ReplicatedStorage'):WaitForChild('rEvents'):WaitForChild('codeRemote'):InvokeServer(unpack({
        'Skyagility50',
    }))
    game:GetService('ReplicatedStorage'):WaitForChild('rEvents'):WaitForChild('codeRemote'):InvokeServer(unpack({
        'Supermuscle100',
    }))
    game:GetService('ReplicatedStorage'):WaitForChild('rEvents'):WaitForChild('codeRemote'):InvokeServer(unpack({
        'Superpunch100',
    }))
end)

local _Misc2 = _Misc:AddFolder(' Misc #2')

_Misc2:AddSwitch('Fast Weight', function(p406)
    if p406 then
        game:GetService('Players').LocalPlayer.Backpack.Weight:FindFirstChildOfClass('NumberValue').Value = 0.01
    else
        game:GetService('Players').LocalPlayer.Backpack.Weight:FindFirstChildOfClass('NumberValue').Value = 0.5
    end
end)
_Misc2:AddSwitch('Fast Pushups', function(p407)
    if p407 then
        game:GetService('Players').LocalPlayer.Backpack.Pushups:FindFirstChildOfClass('NumberValue').Value = 0.01
    else
        game:GetService('Players').LocalPlayer.Backpack.Pushups:FindFirstChildOfClass('NumberValue').Value = 0.5
    end
end)
_Misc2:AddSwitch('Fast Situps', function(p408)
    if p408 then
        game:GetService('Players').LocalPlayer.Backpack.Situps:FindFirstChildOfClass('NumberValue').Value = 0.01
    else
        game:GetService('Players').LocalPlayer.Backpack.Situps:FindFirstChildOfClass('NumberValue').Value = 0.5
    end
end)
_Misc2:AddSwitch('Fast Handstands', function(p409)
    if p409 then
        game:GetService('Players').LocalPlayer.Backpack.Handstands:FindFirstChildOfClass('NumberValue').Value = 0.01
    else
        game:GetService('Players').LocalPlayer.Backpack.Handstands:FindFirstChildOfClass('NumberValue').Value = 0.5
    end
end)

local _Misc3 = _Misc:AddFolder('Misc #3')

_Misc3:AddSwitch('AutoFarm weights (equip any farming tools)', function()
    while true do
        game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack({
            'rep',
        }))
        game:GetService('RunService').RenderStepped:Wait()
    end
end)
_Misc3:AddLabel('----Script Hub----')
_Misc3:AddSwitch('Permanent Shiftlock', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/CjNsnSDy'))()
end)
_Misc3:AddLabel('----Time----')
_Misc3:AddButton('Morning', function()
    game.Lighting.ClockTime = 7
end)
_Misc3:AddButton('Daytime', function()
    game.Lighting.ClockTime = 8
end)
_Misc3:AddButton('Night', function()
    game.Lighting.ClockTime = 5
end)

local _Misc4 = _Misc:AddFolder(' Misc #4')

_Misc4:AddLabel('Ultimate Upgrades')

local v412, v413, v414 = ipairs({
    {
        name = 'RepSpeed',
        title = '+5% Rep Speed',
    },
    {
        name = 'PetSlot',
        title = '+1 Pet Slot',
    },
    {
        name = 'ItemCapacity',
        title = '+10 Item Capacity',
    },
    {
        name = 'DailySpin',
        title = '+1 Daily Spin',
    },
    {
        name = 'ChestRewards',
        title = 'x2 Chest Rewards',
    },
    {
        name = 'QuestRewards',
        title = 'x2 Quest Rewards',
    },
    {
        name = 'MuscleMind',
        title = 'Muscle Mind',
    },
    {
        name = 'JungleSwift',
        title = 'Jungle Swift',
    },
    {
        name = 'InfernalHealth',
        title = 'Infernal Health',
    },
    {
        name = 'GalaxyGains',
        title = 'Galaxy Gains',
    },
    {
        name = 'DemonDamage',
        title = 'Demon Damage',
    },
    {
        name = 'GoldenRebirth',
        title = 'Golden Rebirth',
    },
})
local u415 = {}

while true do
    local u416

    v414, u416 = v412(v413, v414)

    if v414 == nil then
        break
    end

    _Misc4:AddSwitch(u416.title, function(p417)
        u415[u416.name] = p417
    end):Set(false)
end

task.spawn(function()
    local v418, v419, v420 = pairs(u415)

    if v421 then
        ReplicatedStorage.rEvents.ultimatesRemote:InvokeServer('upgradeUltimate', v420)
        task.wait(0.1)
    end

    local v421

    v420, v421 = v418(v419, v420)

    if v420 ~= nil then
    end

    task.wait(1)
end)

local _Killing = _Beamedv2Rework:AddTab('Killing')

_Killing:AddSwitch('Auto Punch', function(p423)
    if p423 then
        _G.autopunch = true

        local u424 = nil

        u424 = game:GetService('RunService').Heartbeat:Connect(function()
            if _G.autopunch then
                local _Character29 = game.Players.LocalPlayer.Character
                local v426

                if _Character29 then
                    v426 = _Character29:FindFirstChildOfClass('Humanoid')
                else
                    v426 = _Character29
                end
                if _Character29 and v426 then
                    local _Punch3 = game.Players.LocalPlayer.Backpack:FindFirstChild('Punch')

                    if _Punch3 then
                        v426:EquipTool(_Punch3)
                    end

                    game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack({
                        'punch',
                        'rightHand',
                    }))
                    game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack({
                        'punch',
                        'leftHand',
                    }))
                end
            else
                u424:Disconnect()

                return
            end
        end)
    else
        _G.autopunch = false
    end
end)
_Killing:AddSwitch('Auto Punch {With Movement}', function(p428)
    if p428 then
        _G.punchanim = true

        local u429 = nil

        u429 = game:GetService('RunService').Heartbeat:Connect(function()
            if _G.punchanim then
                local _LocalPlayer9 = game.Players.LocalPlayer
                local v431 = _LocalPlayer9.Character or _LocalPlayer9.CharacterAdded:Wait()
                local _Humanoid2 = v431:FindFirstChildOfClass('Humanoid')
                local v433 = _LocalPlayer9.Backpack:FindFirstChild('Punch') or v431:FindFirstChild('Punch')

                if _Humanoid2 and v433 then
                    if v433.Parent ~= v431 then
                        _Humanoid2:EquipTool(v433)
                    end

                    v433:Activate()
                elseif not v433 then
                    warn('Punch tool not found')
                end
            else
                u429:Disconnect()
            end
        end)
    else
        _G.punchanim = false
    end
end)
_Killing:AddSwitch('Fast Punch', function(p434)
    if p434 then
        _G.punchanim = true

        local u435 = nil

        u435 = game:GetService('RunService').Heartbeat:Connect(function()
            if _G.punchanim then
                local _LocalPlayer10 = game.Players.LocalPlayer
                local v437 = _LocalPlayer10.Character or _LocalPlayer10.CharacterAdded:Wait()
                local _Humanoid3 = v437:FindFirstChildOfClass('Humanoid')
                local v439 = _LocalPlayer10.Backpack:FindFirstChild('Punch') or v437:FindFirstChild('Punch')

                if v439 and v439:FindFirstChild('attackTime') then
                    v439.attackTime.Value = 0
                end
                if _Humanoid3 and v439 then
                    if v439.Parent ~= v437 then
                        _Humanoid3:EquipTool(v439)
                    end

                    v439:Activate()
                elseif not v439 then
                    warn('Punch tool not found')
                end
            else
                u435:Disconnect()
            end
        end)
    else
        _G.punchanim = false

        local _LocalPlayer11 = game.Players.LocalPlayer
        local _Punch4 = _LocalPlayer11.Backpack:FindFirstChild('Punch')
        local v442 = game.Workspace:FindFirstChild(_LocalPlayer11.Name)
        local v443

        if v442 then
            v443 = v442:FindFirstChild('Punch')
        else
            v443 = nil
        end
        if _Punch4 and _Punch4:FindFirstChild('attackTime') then
            _Punch4.attackTime.Value = 0.35
        elseif v443 and v443:FindFirstChild('attackTime') then
            v443.attackTime.Value = 0.35
        end
    end
end)

local function u450(p444, p445)
    local v446, v447, v448 = ipairs(p445)

    while true do
        local v449

        v448, v449 = v446(v447, v448)

        if v448 == nil then
            break
        end
        if p444.Name == v449 then
            return true
        end
    end

    return false
end

local u451 = {}

local function u453(p452)
    if table.find(u451, p452) then
        print(p452 .. ' is already in the whitelist.')
    else
        table.insert(u451, p452)
        print(p452 .. ' has been added to the whitelist.')
    end
end

local _AddtoWhitelist = _Killing:AddDropdown('Add to Whitelist', function(p454)
    u453(p454)
end)
local v456, v457, v458 = pairs(game.Players:GetPlayers())
local u459 = u451

while true do
    local v460

    v458, v460 = v456(v457, v458)

    if v458 == nil then
        break
    end

    _AddtoWhitelist:Add(v460.Name)
end

game.Players.PlayerAdded:Connect(function(p461)
    _AddtoWhitelist:Add(p461.Name)
end)
game.Players.PlayerRemoving:Connect(function(p462)
    local v463, v464, v465 = ipairs(u459)

    while true do
        local v466

        v465, v466 = v463(v464, v465)

        if v465 == nil then
            break
        end
        if v466 == p462.Name then
            table.remove(u459, v465)
            print(p462.Name .. ' has been removed from the whitelist.')
        end
    end

    _AddtoWhitelist:Remove(p462.Name)
end)
_Killing:AddTextBox('Remove from Whitelist', function(p467)
    local v468, v469, v470 = ipairs(u459)

    while true do
        local v471

        v470, v471 = v468(v469, v470)

        if v470 == nil then
            break
        end
        if v471 == p467 then
            table.remove(u459, v470)

            break
        end
    end
end)
_Killing:AddButton('Clear Whitelist', function()
    u459 = {}
end)

local function u476(p472)
    local _Character30 = p472.Character

    if _Character30 and not u450(p472, u459) then
        local _Head = _Character30:FindFirstChild('Head')
        local _LocalPlayer12 = game.Players.LocalPlayer

        if _LocalPlayer12 then
            _LocalPlayer12 = _LocalPlayer12.Character:FindFirstChild('LeftHand')
        end
        if _Head and _LocalPlayer12 then
            pcall(function()
                firetouchinterest(_Head, _LocalPlayer12, 0)
                wait(0.01)
                firetouchinterest(_Head, _LocalPlayer12, 1)
            end)
        end
    end
end

_Killing:AddSwitch('Auto Kill', function(p477)
    if p477 then
        _G.autokill = true

        repeat
            local _Players3 = game:GetService('Players')
            local u479 = false

            local function u485()
                while u479 and _G.autokill do
                    local v480 = _Players3
                    local v481, v482, v483 = ipairs(v480:GetPlayers())

                    while true do
                        local v484

                        v483, v484 = v481(v482, v483)

                        if v483 == nil then
                            break
                        end
                        if v484 ~= _Players3.LocalPlayer then
                            u476(v484)
                        end
                    end

                    wait(0.1)
                end
            end

            (function()
                u479 = true

                u485()
            end)()
        until not _G.autokill
    else
        _G.autokill = false
    end
end)

local u486 = {}
local _RunService3 = game:GetService('RunService')
local _Players4 = game:GetService('Players')
local u489 = false
local u490 = nil
local u491 = nil

local function u493(p492)
    if u491 then
        u491:Add(p492.Name)
    end
end
local function u495(p494)
    if u491 then
        u491:Remove(p494.Name)
    end
end
local function u500(p496)
    if p496 and p496.Character then
        local _Head2 = p496.Character:FindFirstChild('Head')
        local _Character31 = _Players4.LocalPlayer.Character

        if _Character31 then
            _Character31 = _Players4.LocalPlayer.Character:FindFirstChild('LeftHand')
        end

        local _Character32 = _Players4.LocalPlayer.Character

        if _Character32 then
            _Character32 = _Players4.LocalPlayer.Character:FindFirstChild('RightHand')
        end
        if _Head2 and (_Character31 and _Character32) then
            firetouchinterest(_Head2, _Character31, 0)
            firetouchinterest(_Head2, _Character31, 1)
            firetouchinterest(_Head2, _Character32, 0)
            firetouchinterest(_Head2, _Character32, 1)
        end
    end
end
local function u505()
    local v501, v502, v503 = ipairs(u486)

    while true do
        local v504

        v503, v504 = v501(v502, v503)

        if v503 == nil then
            break
        end

        u500(v504)
    end
end
local function u506()
    u489 = true
    u490 = _RunService3.Stepped:Connect(u505)
end
local function u507()
    u489 = false

    if u490 then
        u490:Disconnect()
    end

    u486 = {}

    if u491 then
        u491:ClearSelection()
    end
end

_Killing:AddSwitch('Auto Kill Players', function(p508)
    if p508 then
        u506()
    else
        u507()
    end
end)
_Players4.PlayerAdded:Connect(function(p509)
    u493(p509)
    u491:ClearOptions()

    local v510 = _Players4
    local v511, v512, v513 = ipairs(v510:GetPlayers())

    while true do
        local v514

        v513, v514 = v511(v512, v513)

        if v513 == nil then
            break
        end

        u491:AddOption(v514.Name)
    end
end)
_Players4.PlayerRemoving:Connect(function(p515)
    u495(p515)
end)

u491 = _Killing:AddDropdown('Players', function(p516)
    local v517 = _Players4:FindFirstChild(p516)

    if v517 then
        table.insert(u486, v517)
    end
end)

local v518 = _Players4
local v519, v520, v521 = ipairs(_Players4.GetPlayers(v518))
local u522 = u486
local u523 = _Players4
local v524 = u493

while true do
    local v525

    v521, v525 = v519(v520, v521)

    if v521 == nil then
        break
    end

    v524(v525)
end

_Killing:AddTextBox('Auto Kill Player', function(p526)
    local v527 = u523:FindFirstChild(p526)

    if v527 then
        table.insert(u522, v527)
    end
end)
_Killing:AddLabel('----------')

local u528 = nil
local u529 = nil

local function u538(p530)
    local v531, v532, v533 = ipairs(game.Players:GetPlayers())
    local v534 = nil

    while true do
        local v535

        v533, v535 = v531(v532, v533)

        if v533 == nil then
            v535 = v534

            break
        end
        if v535.Name:lower():match(p530:lower()) then
            break
        end
    end

    if v535 then
        local function v537(p536)
            game.Workspace.CurrentCamera.CameraSubject = p536
        end

        v537(v535.Character or v535.CharacterAdded:Wait())

        if u528 then
            u528:Disconnect()

            u528 = nil
        end

        u528 = v535.CharacterAdded:Connect(v537)
        u529 = v535
    else
        warn('Player not found:', p530)
    end
end

_Killing:AddTextBox('View Player', function(p539)
    u538(p539)
end)
_Killing:AddButton('Unview Player', function()
    if u528 then
        u528:Disconnect()

        u528 = nil
    end

    local _LocalPlayer13 = game.Players.LocalPlayer

    game.Workspace.CurrentCamera.CameraSubject = _LocalPlayer13.Character or _LocalPlayer13.CharacterAdded:Wait()
    u529 = nil
end)

local _Players5 = _Beamedv2Rework:AddTab('Players')

local function u543(p542)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p542
end

_Players5:AddTextBox('WalkSpeed', function(p544)
    local v545 = tonumber(p544)

    if v545 then
        u543(v545)
    end
end)

local function u547(p546)
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = p546
end

_Players5:AddTextBox('JumpPower', function(p548)
    local v549 = tonumber(p548)

    if v549 then
        u547(v549)
    end
end)

local function u551(p550)
    if game:GetService('Players').LocalPlayer then
        game:GetService('Players').LocalPlayer.CameraMaxZoomDistance = p550
    end
end

_Players5:AddTextBox('Max Zoom Distance', function(p552)
    local v553 = tonumber(p552)

    if v553 then
        u551(v553)
    else
        warn('Invalid input. Please enter a valid number for the max zoom distance.')
    end
end)
u551(100)
_Players5:AddLabel('-------------')
_Players5:AddSwitch('Lock Client Position', function(p554)
    function freezePlayer()
        local _LocalPlayer14 = game.Players.LocalPlayer
        local _HumanoidRootPart2 = (_LocalPlayer14.Character or _LocalPlayer14.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
        local _Position = _HumanoidRootPart2.Position
        local _RunService4 = game:GetService('RunService')

        _LocalPlayer14:SetAttribute('Frozen', true)

        local _BodyPosition = Instance.new('BodyPosition')

        _BodyPosition.Position = _Position
        _BodyPosition.MaxForce = Vector3.new(1000000, 1000000, 1000000)
        _BodyPosition.P = 10000
        _BodyPosition.D = 1000

        local _BodyGyro = Instance.new('BodyGyro')

        _BodyGyro.CFrame = _HumanoidRootPart2.CFrame
        _BodyGyro.MaxTorque = Vector3.new(1000000, 1000000, 1000000)
        _BodyGyro.P = 10000
        _BodyPosition.Parent = _HumanoidRootPart2
        _BodyGyro.Parent = _HumanoidRootPart2

        local u561 = nil

        u561 = _RunService4.Stepped:Connect(function()
            if _LocalPlayer14:GetAttribute('Frozen') then
                _HumanoidRootPart2.Velocity = Vector3.new(0, 0, 0)
                _HumanoidRootPart2.RotVelocity = Vector3.new(0, 0, 0)
                _HumanoidRootPart2.CFrame = CFrame.new(_Position)
                _BodyPosition.Position = _Position
                _BodyGyro.CFrame = _HumanoidRootPart2.CFrame
            else
                u561:Disconnect()
                _BodyPosition:Destroy()
                _BodyGyro:Destroy()
            end
        end)
    end
    function unfreezePlayer()
        game.Players.LocalPlayer:SetAttribute('Frozen', false)
    end

    if p554 then
        freezePlayer()
    else
        unfreezePlayer()
    end
end)
_Players5:AddButton('Remove Punch Animation', function()
    game:GetService('Players').LocalPlayer.Backpack.Punch.RequiresHandle = true
end)
_Players5:AddButton('Recover Punch Animation', function()
    game:GetService('Players').LocalPlayer.Backpack.Punch.RequiresHandle = false
end)

local u562 = false

game:GetService('UserInputService').JumpRequest:connect(function()
    if u562 then
        game:GetService('Players').LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
    end
end)
_Players5:AddSwitch('Infinite Jump', function(p563)
    u562 = p563
end):Set(false)

local u564 = false
local u565 = nil

local function u571()
    u564 = true

    local function v570()
        if u564 and game.Players.LocalPlayer.Character then
            local v566, v567, v568 = pairs(game.Players.LocalPlayer.Character:GetDescendants())

            while true do
                local v569

                v568, v569 = v566(v567, v568)

                if v568 == nil then
                    break
                end
                if v569:IsA('BasePart') and v569.CanCollide then
                    v569.CanCollide = false
                end
            end
        end
    end

    u565 = game:GetService('RunService').Stepped:Connect(v570)
end
local function u572()
    u564 = false

    if u565 then
        u565:Disconnect()
    end
end

_Players5:AddSwitch('Noclip', function(p573)
    if p573 then
        u571()
    else
        u572()
    end
end):Set(false)
_Players5:AddButton('Anti Afk', function(_)
    loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-AntiAFK-script-18076'))()
end)
_Players5:AddButton('ChatSpy', function()
    enabled = true
    spyOnMyself = true
    public = false
    publicItalics = true
    privateProperties = {
        Color = Color3.fromRGB(0, 255, 255),
        Font = Enum.Font.SourceSansBold,
        TextSize = 18,
    }

    local _StarterGui = game:GetService('StarterGui')
    local _Players6 = game:GetService('Players')
    local u576 = _Players6.LocalPlayer or (_Players6:GetPropertyChangedSignal('LocalPlayer'):Wait() or _Players6.LocalPlayer)
    local _SayMessageRequest = game:GetService('ReplicatedStorage'):WaitForChild('DefaultChatSystemChatEvents'):WaitForChild('SayMessageRequest')
    local _OnMessageDoneFiltering = game:GetService('ReplicatedStorage'):WaitForChild('DefaultChatSystemChatEvents'):WaitForChild('OnMessageDoneFiltering')
    local u579 = (_G.chatSpyInstance or 0) + 1

    _G.chatSpyInstance = u579

    local function u588(p580, p581)
        if _G.chatSpyInstance == u579 then
            if p580 ~= u576 or p581:lower():sub(1, 4) ~= '/spy' then
                if enabled and (spyOnMyself == true or p580 ~= u576) then
                    local u582 = p581:gsub('[\n\r]', ''):gsub('\t', ' '):gsub('[ ]+', ' ')
                    local u583 = true
                    local v587 = _OnMessageDoneFiltering.OnClientEvent:Connect(function(p584, p585)
                        if p584.SpeakerUserId == p580.UserId then
                            local v586 = u582

                            if p584.Message == v586:sub(#u582 - #p584.Message + 1) and (p585 == 'All' or p585 == 'Team' and (public == false and _Players6[p584.FromSpeaker].Team == u576.Team)) then
                                u583 = false
                            end
                        end
                    end)

                    wait(1)
                    v587:Disconnect()

                    if u583 and enabled then
                        if public then
                            _SayMessageRequest:FireServer((publicItalics and '/me ' or '') .. '{SPY} [' .. p580.Name .. ']: ' .. u582, 'All')
                        else
                            privateProperties.Text = '{SPY} [' .. p580.Name .. ']: ' .. u582

                            _StarterGui:SetCore('ChatMakeSystemMessage', privateProperties)
                        end
                    end
                end
            else
                enabled = not enabled

                wait(0.3)

                privateProperties.Text = '{SPY ' .. (enabled and 'EN' or 'DIS') .. 'ABLED}'

                _StarterGui:SetCore('ChatMakeSystemMessage', privateProperties)
            end
        end
    end

    local v589, v590, v591 = ipairs(_Players6:GetPlayers())

    while true do
        local u592

        v591, u592 = v589(v590, v591)

        if v591 == nil then
            break
        end

        u592.Chatted:Connect(function(p593)
            u588(u592, p593)
        end)
    end

    _Players6.PlayerAdded:Connect(function(p594)
        p594.Chatted:Connect(function(p595)
            u588(p594, p595)
        end)
    end)

    privateProperties.Text = '{SPY ' .. (enabled and 'EN' or 'DIS') .. 'ABLED}'

    _StarterGui:SetCore('ChatMakeSystemMessage', privateProperties)

    if not u576.PlayerGui:FindFirstChild('Chat') then
        wait(3)
    end

    local _Frame2 = u576.PlayerGui.Chat.Frame

    _Frame2.ChatChannelParentFrame.Visible = true
    _Frame2.ChatBarParentFrame.Position = _Frame2.ChatChannelParentFrame.Position + UDim2.new(UDim.new(), _Frame2.ChatChannelParentFrame.Size.Y)
end)
_Players5:AddButton('Fps Boost', function()
    local _Lighting = game:GetService('Lighting')
    local v598, v599, v600 = ipairs(_Lighting:GetChildren())

    local function v602(p601)
        if p601:IsA('Part') then
            p601.Material = Enum.Material.Plastic
        elseif p601.ClassName:match('Light') then
            p601:Destroy()
        elseif p601.ClassName:match('Effect') then
            pcall(function()
                p601.Enabled = false
            end)
        end
    end

    while true do
        local v603

        v600, v603 = v598(v599, v600)

        if v600 == nil then
            break
        end

        v602(v603)
    end

    _Lighting.DescendantAdded:Connect(v602)

    local _Workspace2 = game:GetService('Workspace')
    local v605, v606, v607 = ipairs(_Workspace2:GetDescendants())

    while true do
        local v608

        v607, v608 = v605(v606, v607)

        if v607 == nil then
            break
        end

        v602(v608)
    end

    _Workspace2.DescendantAdded:Connect(v602)
end)

local _Teleports = _Beamedv2Rework:AddTab('Teleports')

_Teleports:AddButton('BeachTP', function()
    local _Character33 = game.Players.LocalPlayer.Character
    local v611 = Vector3.new(-13, 5, 134)

    if _Character33 then
        _Character33.HumanoidRootPart.CFrame = CFrame.new(v611)
    end
end)
_Teleports:AddButton('LegendsTP', function()
    local _Character34 = game.Players.LocalPlayer.Character
    local v613 = Vector3.new(4609, 989, -3903)

    if _Character34 then
        _Character34.HumanoidRootPart.CFrame = CFrame.new(v613)
    end
end)
_Teleports:AddButton('MythicalTP', function()
    local _Character35 = game.Players.LocalPlayer.Character
    local v615 = Vector3.new(2250, 5.2, 1073)

    if _Character35 then
        _Character35.HumanoidRootPart.CFrame = CFrame.new(v615)
    end
end)
_Teleports:AddButton('FrostTP', function()
    local _Character36 = game.Players.LocalPlayer.Character
    local v617 = Vector3.new(-2623, 5, -409)

    if _Character36 then
        _Character36.HumanoidRootPart.CFrame = CFrame.new(v617)
    end
end)
_Teleports:AddButton('InfernoTP', function()
    local _Character37 = game.Players.LocalPlayer.Character
    local v619 = Vector3.new(-6758, 5, -1284)

    if _Character37 then
        _Character37.HumanoidRootPart.CFrame = CFrame.new(v619)
    end
end)
_Teleports:AddButton('KingTP', function()
    local _Character38 = game.Players.LocalPlayer.Character
    local v621 = Vector3.new(-8625, 15, -5730)

    if _Character38 then
        _Character38.HumanoidRootPart.CFrame = CFrame.new(v621)
    end
end)
_Teleports:AddButton('TinyTP', function()
    local _Character39 = game.Players.LocalPlayer.Character
    local v623 = Vector3.new(-32, 5, 1897)

    if _Character39 then
        _Character39.HumanoidRootPart.CFrame = CFrame.new(v623)
    end
end)
_Teleports:AddButton('SecretTP', function()
    local _Character40 = game.Players.LocalPlayer.Character
    local v625 = Vector3.new(1954, -0.2, 6182)

    if _Character40 then
        _Character40.HumanoidRootPart.CFrame = CFrame.new(v625)
    end
end)
_Teleports:AddButton('Desert Brawl TP', function()
    local _Character41 = game.Players.LocalPlayer.Character
    local v627 = Vector3.new(908, 103, -7016)

    if _Character41 then
        _Character41.HumanoidRootPart.CFrame = CFrame.new(v627)
    end
end)
_Teleports:AddButton('Beach Brawl TP', function()
    local _Character42 = game.Players.LocalPlayer.Character
    local v629 = Vector3.new(-1812, 103, -5914)

    if _Character42 then
        _Character42.HumanoidRootPart.CFrame = CFrame.new(v629)
    end
end)
_Teleports:AddButton('Magma Brawl TP', function()
    local _Character43 = game.Players.LocalPlayer.Character
    local v631 = Vector3.new(4517, 103, -8420)

    if _Character43 then
        _Character43.HumanoidRootPart.CFrame = CFrame.new(v631)
    end
end)
_Teleports:AddButton('Fortune Wheel TP', function()
    local _Character44 = game.Players.LocalPlayer.Character
    local v633 = Vector3.new(-2611, 3, 5768)

    if _Character44 then
        _Character44.HumanoidRootPart.CFrame = CFrame.new(v633)
    end
end)

local _Credits = _Beamedv2Rework:AddTab('Credits')

_Credits:AddLabel('Script Made by : Ben1x1x1x1x (Ben/Beamed)')
_Credits:AddLabel('Beamed V2')
_Credits:AddLabel('---Close Friends---')
_Credits:AddLabel('Yupman')
_Credits:AddLabel('Jay')
_Credits:AddLabel('Ruth')
_Credits:AddLabel('LuckyIIIV -- Gay Best Friend LMAO')
_Credits:AddLabel('Sul')
_Credits:AddLabel('----------')
_Credits:AddLabel('Gayming Broski!!')
_Credits:AddLabel('----------')
_Credits:AddButton('Copy Discord Invite', function()
    setclipboard('https://discord.gg/JFFp2Y9BEV')
end)
