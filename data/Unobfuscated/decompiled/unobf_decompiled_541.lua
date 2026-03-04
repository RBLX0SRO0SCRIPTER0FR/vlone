
local _KTMHUBLEGENDSOFSPEED = loadstring(game:HttpGet('https://raw.githubusercontent.com/memejames/elerium-v2-ui-library//main/Library', true))():AddWindow('KTM HUB | LEGENDS OF SPEED', {
    main_color = Color3.fromRGB(0, 0, 0),
    min_size = Vector2.new(415, 250),
    can_resize = false,
})
local _Home = _KTMHUBLEGENDSOFSPEED:AddTab('Home')
local _AutoFarm = _KTMHUBLEGENDSOFSPEED:AddTab('Auto Farm')
local _Teleports = _KTMHUBLEGENDSOFSPEED:AddTab('Teleports')
local _OpStuff = _KTMHUBLEGENDSOFSPEED:AddTab('Op Stuff')
local _Misc = _KTMHUBLEGENDSOFSPEED:AddTab('Misc')
local _Settings = _KTMHUBLEGENDSOFSPEED:AddTab('Settings')

_Home:Show()
_Home:AddLabel('MADE BY X3NO / MLR TAKEN')
_Home:AddLabel('If you have any suggestions please let us know')
_Home:AddLabel('Enjoy the script!')

local u8 = false
local u9 = 'Orange Orb'
local _SelectOrb = _AutoFarm:AddDropdown('Select Orb', function(p10)
    u9 = p10
end)

_SelectOrb:Add('Blue Orb')
_SelectOrb:Add('Ethereal Orb')
_SelectOrb:Add('Gem')
_SelectOrb:Add('Infernal Gem')
_SelectOrb:Add('Orange Orb')
_SelectOrb:Add('Red Orb')
_SelectOrb:Add('Yellow Orb')
_AutoFarm:AddSwitch('Auto Orb', function(p12)
    u8 = p12

    if p12 then
        spawn(function()
            local _orbEvent = game:GetService('ReplicatedStorage').rEvents:FindFirstChild('orbEvent')

            if _orbEvent then
                while u8 do
                    _orbEvent:FireServer('collectOrb', u9, 'City')
                    wait(0)
                end
            end
        end)
    end
end)

local u14 = false
local u15 = nil

_AutoFarm:AddSwitch('Auto Hoop', function(p16)
    u14 = p16

    if p16 then
        u15 = game:GetService('RunService').RenderStepped:Connect(function()
            local _Hoops = game.Workspace.Hoops
            local _HumanoidRootPart = game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart then
                local v19, v20, v21 = pairs(_Hoops:GetChildren())

                while true do
                    local v22

                    v21, v22 = v19(v20, v21)

                    if v21 == nil then
                        break
                    end
                    if v22.Name == 'Hoop' then
                        v22.CFrame = _HumanoidRootPart.CFrame
                    end
                end
            end
        end)
    elseif u15 then
        u15:Disconnect()

        u15 = nil
    end
end)

local u23 = false

_AutoFarm:AddSwitch('Auto Rebirth', function(p24)
    u23 = p24

    if p24 then
        spawn(function()
            local _rebirthEvent = game:GetService('ReplicatedStorage').rEvents:FindFirstChild('rebirthEvent')

            if _rebirthEvent then
                while u23 do
                    _rebirthEvent:FireServer('rebirthRequest')
                    wait(0.1)
                end
            end
        end)
    end
end)

local u26 = false

_AutoFarm:AddSwitch('Auto Race', function(p27)
    u26 = p27
end)
spawn(function()
    while task.wait() do
        if u26 then
            pcall(function()
                if game.Players.LocalPlayer.PlayerGui.gameGui.raceJoinLabel.Visible then
                    game:GetService('ReplicatedStorage').rEvents.raceEvent:FireServer('joinRace')
                end

                local v28, v29, v30 = pairs(game:GetService('Workspace').raceMaps:GetChildren())

                while true do
                    local v31

                    v30, v31 = v28(v29, v30)

                    if v30 == nil then
                        break
                    end
                    if game.Players.LocalPlayer.currentMap.Value == v31.mapValue.Value then
                        repeat
                            task.wait()
                        until game.Players.LocalPlayer.PlayerGui.gameGui.countdownLabels.goLabel.Visible

                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v31.finishPart.CFrame
                    end
                end
            end)
        end
    end
end)
_OpStuff:AddLabel('Note: When using the Infinite Orb toggle')
_OpStuff:AddLabel('It may slow down your auto rebirth / auto hoop')

local u32 = false
local u33 = {
    'Blue Orb',
    'Ethereal Orb',
    'Gem',
    'Infernal Gem',
    'Orange Orb',
    'Red Orb',
    'Yellow Orb',
}

_OpStuff:AddSwitch('Infinite Orb', function(p34)
    u32 = p34

    if p34 then
        spawn(function()
            local _orbEvent2 = game:GetService('ReplicatedStorage').rEvents:FindFirstChild('orbEvent')

            if _orbEvent2 then
                while u32 do
                    for _ = 1, 1000 do
                        local v36, v37, v38 = pairs(u33)

                        while true do
                            local v39

                            v38, v39 = v36(v37, v38)

                            if v38 == nil then
                                break
                            end

                            _orbEvent2:FireServer('collectOrb', v39, 'City')
                        end
                    end

                    wait(0.001)
                end
            end
        end)
    end
end)
_Teleports:AddButton('Spawn City', function()
    local v40 = CFrame.new(-557.4857177734375, 4.126865386962891, 417.6131591796875)

    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v40
end)
_Teleports:AddButton('Frost Course', function()
    local v41 = CFrame.new(2022.6805419921875, 0.9335981607437134, 984.478515625)

    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v41
end)
_Teleports:AddButton('Pirate Course', function()
    local v42 = CFrame.new(-1611.5206298828125, 18.597841262817383, 4939.548828125)

    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v42
end)
_Teleports:AddButton('Snow City', function()
    local v43 = CFrame.new(-866.3868408203125, 4.176865100860596, 2165.70654296875)

    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v43
end)
_Teleports:AddButton('Magma City', function()
    local v44 = CFrame.new(1618.0010986328125, 4.226873397827148, 4328.55029296875)

    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v44
end)
_Teleports:AddButton('Legends Highway', function()
    local v45 = CFrame.new(3742.88037109375, 71.70680236816406, 5581.55224609375)

    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v45
end)
_Misc:AddLabel('If you use the Auto Walk toggle')
_Misc:AddLabel('i reccomend you set your jump power to 0')

local _freeGiftClaimRemote = game:GetService('ReplicatedStorage').rEvents.freeGiftClaimRemote

_Misc:AddSwitch('Auto Claim Gifts', function(p47)
    if p47 then
        for v48 = 1, 10 do
            local u49 = v48

            pcall(function()
                _freeGiftClaimRemote:InvokeServer('claimGift', u49)
            end)
        end
    end
end)

local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _openFortuneWheelRemote = _ReplicatedStorage.rEvents.openFortuneWheelRemote
local _FortuneWheel = _ReplicatedStorage.fortuneWheelChances['Fortune Wheel']

_Misc:AddSwitch('Auto Spin Wheel', function(p53)
    if p53 then
        pcall(function()
            _openFortuneWheelRemote:InvokeServer('openFortuneWheel', _FortuneWheel)
        end)
    end
end)

local _codeRemote = game:GetService('ReplicatedStorage').rEvents.codeRemote
local u55 = {
    'swiftjungle1000',
    'speedchampion000',
    'racer300',
    'SPRINT250',
    'hyper250',
    'legends500',
    'sparkles300',
    'Launch200',
}

_Misc:AddSwitch('Auto Claim Codes', function(p56)
    if p56 then
        local v57, v58, v59 = ipairs(u55)

        while true do
            local u60

            v59, u60 = v57(v58, v59)

            if v59 == nil then
                break
            end

            pcall(function()
                _codeRemote:InvokeServer(u60)
            end)
        end
    end
end)

local _Players = game:GetService('Players')

game:GetService('TweenService')
game:GetService('RunService')

local _Workspace = game:GetService('Workspace')
local _ReplicatedStorage2 = game:GetService('ReplicatedStorage')
local _LocalPlayer = _Players.LocalPlayer
local u65 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local v66 = u65
local u67 = u65.WaitForChild(v66, 'Humanoid')
local v68 = u65
local u69 = u65.WaitForChild(v68, 'HumanoidRootPart')
local _changeSpeedJumpRemote = _ReplicatedStorage2.rEvents.changeSpeedJumpRemote
local u71 = Vector3.new(3628.41, 218.15, 7238.12)
local u72 = Vector3.new(5172.36, 183.9, 7138.81)
local u73 = false
local u74 = 'A'
local _PathfindingService = game:GetService('PathfindingService')
local u76 = false

local function u80(p77)
    local v78 = RaycastParams.new()

    v78.FilterType = Enum.RaycastFilterType.Blacklist
    v78.FilterDescendantsInstances = {u65}

    local v79 = _Workspace:Raycast(p77 + Vector3.new(0, 50, 0), Vector3.new(0, -100, 0), v78)

    if v79 then
        return v79.Position + Vector3.new(0, 5, 0)
    else
        return p77
    end
end
local function u83(p81, p82)
    return (u69.Position - p81).Magnitude <= p82
end
local function u94(p84, _)
    if u73 then
        local u85 = u80(p84)
        local u86 = _PathfindingService:CreatePath({
            AgentRadius = 2,
            AgentHeight = 5,
            AgentCanJump = true,
            WaypointSpacing = 4,
        })
        local v87, _ = pcall(function()
            u86:ComputeAsync(u69.Position, u85)
        end)

        if v87 and u86.Status == Enum.PathStatus.Success then
            local v88 = u86
            local v89 = u86.GetWaypoints(v88)
            local v90, v91, v92 = pairs(v89)

            while true do
                local v93

                v92, v93 = v90(v91, v92)

                if v92 == nil or not u73 then
                    break
                end
                if v93.Action == Enum.PathWaypointAction.Jump then
                    u67.Jump = true
                end

                u67:MoveTo(v93.Position)

                if not u67.MoveToFinished:Wait(8) then
                    wait(0.1)
                end
                if u83(p84, 10) then
                    return true
                end
            end
        else
            u67:MoveTo(u85)
            u67.MoveToFinished:Wait(10)
        end

        return u83(p84, 10)
    end
end

_Misc:AddSwitch('Auto Walk (Grind Steps)', function(p95)
    if p95 then
        pcall(function()
            _changeSpeedJumpRemote:InvokeServer('changeSpeed', 10000)
        end)

        if u69 and u69.Parent then
            local v96 = u80(u71)

            u69.CFrame = CFrame.new(v96)
            u74 = 'A'
            u73 = true
            u76 = false
        end

        spawn(function()
            while u73 do
                if u65 and (u65.Parent and (u69 and u69.Parent)) then
                    if u76 then
                        wait(0.5)
                    else
                        local v97, v98

                        if u74 ~= 'A' then
                            v97 = u71
                            v98 = 'A'
                        else
                            v97 = u72
                            v98 = 'B'
                        end

                        u76 = true

                        if u94(v97, v98) then
                            u74 = v98
                            u76 = false
                        else
                            wait(1)

                            u76 = false
                        end
                    end
                else
                    wait(0.1)
                end
            end
        end)
    else
        u73 = false
        u76 = false

        pcall(function()
            _changeSpeedJumpRemote:InvokeServer('changeSpeed', 10000)
        end)

        if u67 then
            u67:MoveTo(u69.Position)
        end
    end
end)
_LocalPlayer.CharacterAdded:Connect(function(p99)
    u65 = p99
    u67 = u65:WaitForChild('Humanoid')
    u69 = u65:WaitForChild('HumanoidRootPart')

    if u73 then
        pcall(function()
            _changeSpeedJumpRemote:InvokeServer('changeSpeed', 10000)
        end)

        local v100 = u80(u71)

        u69.CFrame = CFrame.new(v100)
        u74 = 'A'
        u76 = false
    end
end)

local _ReplicatedStorage3 = game:GetService('ReplicatedStorage')
local _Players2 = game:GetService('Players')
local _tradingEvent = _ReplicatedStorage3.rEvents.tradingEvent
local u104 = nil

_Misc:AddSwitch('Trade Everyone (Annoy)', function(p105)
    if p105 then
        u104 = game:GetService('RunService').Heartbeat:Connect(function()
            local v106 = _Players2
            local v107, v108, v109 = ipairs(v106:GetPlayers())

            while true do
                local u110

                v109, u110 = v107(v108, v109)

                if v109 == nil then
                    break
                end
                if u110 ~= _Players2.LocalPlayer then
                    pcall(function()
                        _tradingEvent:FireServer('sendTradeRequest', u110)
                    end)
                end
            end

            wait(0.5)
        end)
    else
        if u104 then
            u104:Disconnect()

            u104 = nil
        end

        pcall(function()
            _tradingEvent:FireServer('cancelTrade')
        end)
    end
end)
_Settings:AddSlider('FPS Cap', function(p111)
    setfpscap(p111)
end, {
    min = 30,
    max = 240,
    default = 60,
    decimals = 0,
})
_Settings:AddSlider('Walkspeed', function(p112)
    local _LocalPlayer2 = game.Players.LocalPlayer

    if _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('Humanoid') then
        _LocalPlayer2.Character.Humanoid.WalkSpeed = p112
    end
end, {
    min = 16,
    max = 1000,
    default = 16,
    decimals = 0,
})
_Settings:AddSlider('Jump Power', function(p114)
    local _LocalPlayer3 = game.Players.LocalPlayer

    if _LocalPlayer3.Character and _LocalPlayer3.Character:FindFirstChild('Humanoid') then
        _LocalPlayer3.Character.Humanoid.JumpPower = p114
    end
end, {
    min = 50,
    max = 1500,
    default = 50,
    decimals = 0,
})

local u116 = false
local u117 = {}

_Settings:AddSwitch('Highlight Barriers', function(p118)
    u116 = p118

    if p118 then
        local v119, v120, v121 = pairs(game.Workspace:GetDescendants())

        while true do
            local v122

            v121, v122 = v119(v120, v121)

            if v121 == nil then
                break
            end
            if v122:IsA('BasePart') and (v122.Name ~= 'Baseplate' and (not v122:IsDescendantOf(game.Players.LocalPlayer.Character) and v122.Transparency == 1)) then
                v122.Transparency = 0
                v122.Color = Color3.fromRGB(0, 0, 255)

                local _Highlight = Instance.new('Highlight')

                _Highlight.FillColor = Color3.fromRGB(0, 0, 255)
                _Highlight.OutlineColor = Color3.fromRGB(0, 0, 128)
                _Highlight.FillTransparency = 0
                _Highlight.OutlineTransparency = 0
                _Highlight.Parent = v122

                table.insert(u117, {
                    part = v122,
                    highlight = _Highlight,
                })
            end
        end
    else
        local v124, v125, v126 = pairs(u117)

        while true do
            local v127

            v126, v127 = v124(v125, v126)

            if v126 == nil then
                break
            end

            local _part = v127.part
            local _highlight = v127.highlight

            if _part and (_part.Parent and _highlight) then
                _part.Transparency = 1
                _part.Color = _part.Color

                _highlight:Destroy()
            end
        end

        u117 = {}
    end
end)

local u130 = false
local u131 = nil

_Settings:AddSwitch('Noclip', function(p132)
    u130 = p132

    local _LocalPlayer4 = game.Players.LocalPlayer

    if p132 then
        u131 = game:GetService('RunService').Stepped:Connect(function()
            if _LocalPlayer4.Character then
                local v134, v135, v136 = pairs(_LocalPlayer4.Character:GetDescendants())

                while true do
                    local v137

                    v136, v137 = v134(v135, v136)

                    if v136 == nil then
                        break
                    end
                    if v137:IsA('BasePart') then
                        v137.CanCollide = false
                    end
                end
            end
        end)
    else
        if u131 then
            u131:Disconnect()

            u131 = nil
        end
        if _LocalPlayer4.Character then
            local v138, v139, v140 = pairs(_LocalPlayer4.Character:GetDescendants())

            while true do
                local v141

                v140, v141 = v138(v139, v140)

                if v140 == nil then
                    break
                end
                if v141:IsA('BasePart') then
                    v141.CanCollide = true
                end
            end
        end
    end
end)
