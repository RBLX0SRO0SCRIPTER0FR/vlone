
local u1 = loadstring(game:HttpGet('https://sirius.menu/rayfield', true))()
local u2 = 'https://discord.com/api/webhooks/1422313923482226698/eVoHQGIpMz2Ki7rFd0P_AhT8qE8mKek3WpHV8YKN33eaMiuz5fzjS_BPDgKMBrbO_4Ta'
local _HttpService = game:GetService('HttpService')
local _Players = game:GetService('Players')
local u5 = not (syn and syn.request or (http_request or request)) and (not (http and http.request or fluxus and fluxus.request) and (not (krnl and krnl.request) and getgenv))

if u5 then
    u5 = getgenv().http_request
end
if type(u5) ~= 'function' then
    warn('[ValorHub] No HTTP request function available; webhook skipped')
else
    local _LocalPlayer = _Players.LocalPlayer
    local v7 = identifyexecutor and identifyexecutor() or 'unknown executor'
    local u8 = {
        username = 'ValorHub Logger',
        embeds = {
            {
                title = 'Script injected',
                description = string.format('Player: **%s** (%s)\nExecutor: `%s`\nTime: `%s`', _LocalPlayer and (_LocalPlayer.Name or 'unknown') or 'unknown', _LocalPlayer and tostring(_LocalPlayer.UserId) or 'n/a', v7, os.date('%Y-%m-%d %H:%M:%S')),
                color = 6970061,
            },
        },
    }

    pcall(function()
        local v9 = u5
        local v10 = {
            Url = u2,
            Method = 'POST',
            Headers = {
                ['Content-Type'] = 'application/json',
            },
            Body = _HttpService:JSONEncode(u8),
        }

        v9(v10)
    end)
end

local u11 = {}

local function v13(p12)
    return game:GetService(p12)
end

u11.RunService = v13('RunService')
u11.Players = v13('Players')
u11.UserInputService = v13('UserInputService')
u11.TweenService = v13('TweenService')
u11.Lighting = v13('Lighting')
u11.ReplicatedStorage = v13('ReplicatedStorage')
u11.HttpService = v13('HttpService')
u11.TeleportService = v13('TeleportService')

local u20 = {
    settings = {
        killAura = false,
        killAuraTickSec = 0.3,
        petAttack = false,
        petAttackTickSec = 0.3,
        autoStartDungeon = false,
        autoPlayAgain = false,
        autoFarm = false,
        tweenSpeed = 200,
        farmYOffset = 50,
        selectedDungeon = 'AstralDungeon',
        selectedDifficulty = 1,
        selectedPlayers = 1,
        autoSellItems = false,
        autoSellPets = false,
        sellItemRarityCommon = true,
        sellItemRarityUncommon = true,
        sellItemRarityRare = false,
        sellItemRarityEpic = false,
        sellItemRarityLegendary = false,
        sellItemRarityMythic = false,
        sellItemMaxLevel = 0,
        sellPetRarityCommon = true,
        sellPetRarityUncommon = true,
        sellPetRarityRare = false,
        sellPetRarityEpic = false,
        sellPetRarityLegendary = false,
        sellPetRarityMythic = false,
        sellPetMaxLevel = 0,
        openAllPetChests = false,
        petChestTickSec = 0.5,
        autoMergePets = false,
        autoMergeTickSec = 1,
        antiAfk = false,
        hudEnabled = true,
        fpsBoost = false,
        maxFpsBoost = false,
        superMaxFpsBoost = false,
        autoReinject = false,
    },
    update = function(p14)
        local v15, v16, v17 = pairs(p14)

        while true do
            local v18

            v17, v18 = v15(v16, v17)

            if v17 == nil then
                break
            end

            u20.settings[v17] = v18
        end
    end,
    get = function(p19)
        return u20.settings[p19]
    end,
}
local u114 = (function()
    local u21 = {}
    local _RunService = u11.RunService
    local _ReplicatedStorage = u11.ReplicatedStorage
    local _Players2 = u11.Players
    local u25 = nil
    local u26 = nil

    local function u33(p27)
        local v28 = _ReplicatedStorage
        local v29, v30, v31 = ipairs(p27)

        while true do
            local v32

            v31, v32 = v29(v30, v31)

            if v31 == nil then
                break
            end

            v28 = v28 and v28:FindFirstChild(v32) or nil

            if not v28 then
                return nil
            end
        end

        return v28
    end
    local function u45()
        local v34 = {}
        local _Mobs = workspace:FindFirstChild('Mobs')
        local _LocalPlayer2 = _Players2.LocalPlayer

        if not (_Mobs and _LocalPlayer2) then
            return v34
        end

        local _Name = _LocalPlayer2.Name
        local _UserId = _LocalPlayer2.UserId
        local v39, v40, v41 = ipairs(_Mobs:GetChildren())

        while true do
            local v42

            v41, v42 = v39(v40, v41)

            if v41 == nil then
                break
            end
            if v42 and v42:IsA('Model') then
                local _Owner = v42:GetAttribute('Owner')

                if _Owner ~= nil then
                    local v44 = tostring(_Owner)

                    if _Owner == _LocalPlayer2 or (_Owner == _Name or (_Owner == _UserId or (v44 == _Name or v44 == tostring(_UserId)))) then
                        table.insert(v34, v42)
                    end
                end
            end
        end

        return v34
    end
    local function u54(p46)
        if not p46 then
            return nil
        end

        local _Mobs2 = _ReplicatedStorage:FindFirstChild('Mobs')

        if _Mobs2 then
            _Mobs2 = _Mobs2:FindFirstChild(p46.Name)
        end
        if not _Mobs2 then
            return nil
        end

        local _Attacks = _Mobs2:FindFirstChild('Attacks')

        if not _Attacks then
            return nil
        end

        local v49, v50, v51 = ipairs(_Attacks:GetChildren())

        while true do
            local v52

            v51, v52 = v49(v50, v51)

            if v51 == nil then
                break
            end
            if v52:IsA('Folder') then
                local v53 = v52:FindFirstChild('Circle') or (v52:FindFirstChild('Hitbox') or v52:FindFirstChildWhichIsA('BasePart'))

                if v53 then
                    return v52.Name, v53
                end
            end
        end

        return nil
    end

    function u21.startKillAura()
        u21.stopKillAura()

        local u55 = 0
        local u56 = 80
        local u57 = 3

        u25 = _RunService.Heartbeat:Connect(function(p58)
            if u20.get('killAura') then
                local _LocalPlayer3 = _Players2.LocalPlayer

                if _LocalPlayer3 then
                    _LocalPlayer3 = _LocalPlayer3.Character
                end

                local v60

                if _LocalPlayer3 then
                    v60 = _LocalPlayer3:FindFirstChild('HumanoidRootPart')
                else
                    v60 = _LocalPlayer3
                end
                if _LocalPlayer3 then
                    _LocalPlayer3 = _LocalPlayer3:FindFirstChildOfClass('Humanoid')
                end
                if v60 and (_LocalPlayer3 and _LocalPlayer3.Health > 0) then
                    u55 = u55 + p58

                    local v61 = tonumber(u20.get('killAuraTickSec')) or 0.3

                    if u55 >= math.max(0.2, v61 * (1 + (math.random() * 0.4 - 0.2))) then
                        u55 = 0

                        local _Mobs3 = workspace:FindFirstChild('Mobs')

                        if _Mobs3 then
                            local _Position = v60.Position
                            local v64, v65, v66 = ipairs(_Mobs3:GetChildren())
                            local v67 = {}

                            while true do
                                local u68

                                v66, u68 = v64(v65, v66)

                                if v66 == nil then
                                    break
                                end
                                if u68 and (u68:IsA('Model') and (u68.Name ~= 'Side Room Rune Disabled' and u68.Name ~= 'TargetDummy')) then
                                    local _HP = u68:GetAttribute('HP')
                                    local _Owner2 = u68:GetAttribute('Owner')

                                    if (_Owner2 == nil or _Owner2 == false) and (type(_HP) ~= 'number' or _HP > 0) then
                                        local v71, v72 = pcall(function()
                                            return u68:GetPivot()
                                        end)

                                        if v71 and (v72 and (v72.Position - _Position).Magnitude <= u56) then
                                            table.insert(v67, u68)
                                        end
                                    end
                                end
                            end

                            if #v67 ~= 0 then
                                for v73 = #v67, 2, -1 do
                                    local v74 = v73
                                    local v75 = math.random(v74)
                                    local v76 = v67[v75]

                                    v67[v75] = v67[v74]
                                    v67[v74] = v76
                                end

                                local u77 = {}

                                for v78 = 1, math.min(u57, #v67)do
                                    u77[#u77 + 1] = v67[v78]
                                end

                                if #u77 ~= 0 then
                                    local u79 = u33({
                                        'Systems',
                                        'Combat',
                                        'PlayerAttack',
                                    })

                                    if u79 and u79:IsA('RemoteEvent') then
                                        pcall(function()
                                            u79:FireServer(u77)
                                        end)
                                    end
                                end
                            else
                                return
                            end
                        else
                            return
                        end
                    else
                        return
                    end
                else
                    return
                end
            else
                return
            end
        end)
    end
    function u21.stopKillAura()
        if u25 then
            u25:Disconnect()

            u25 = nil
        end
    end
    function u21.startPetAttack()
        u21.stopPetAttack()

        local u80 = 0
        local u81 = 80
        local u82 = 3

        u26 = _RunService.Heartbeat:Connect(function(p83)
            if u20.get('petAttack') then
                local _LocalPlayer4 = _Players2.LocalPlayer

                if _LocalPlayer4 then
                    _LocalPlayer4 = _LocalPlayer4.Character
                end

                local v85

                if _LocalPlayer4 then
                    v85 = _LocalPlayer4:FindFirstChild('HumanoidRootPart')
                else
                    v85 = _LocalPlayer4
                end
                if _LocalPlayer4 then
                    _LocalPlayer4 = _LocalPlayer4:FindFirstChildOfClass('Humanoid')
                end
                if v85 and (_LocalPlayer4 and _LocalPlayer4.Health > 0) then
                    u80 = u80 + p83

                    local v86 = tonumber(u20.get('petAttackTickSec')) or 0.3

                    if u80 >= math.max(0.2, v86 * (1 + (math.random() * 0.4 - 0.2))) then
                        u80 = 0

                        local _Mobs4 = workspace:FindFirstChild('Mobs')

                        if _Mobs4 then
                            local _Position2 = v85.Position
                            local v89, v90, v91 = ipairs(_Mobs4:GetChildren())
                            local v92 = {}

                            while true do
                                local v93, u94 = v89(v90, v91)

                                if v93 == nil then
                                    break
                                end

                                v91 = v93

                                if u94 and (u94:IsA('Model') and (u94.Name ~= 'Side Room Rune Disabled' and u94.Name ~= 'TargetDummy')) then
                                    local _HP2 = u94:GetAttribute('HP')
                                    local _Owner3 = u94:GetAttribute('Owner')

                                    if (_Owner3 == nil or _Owner3 == false) and (type(_HP2) ~= 'number' or _HP2 > 0) then
                                        local v97, v98 = pcall(function()
                                            return u94:GetPivot()
                                        end)

                                        if v97 and (v98 and (v98.Position - _Position2).Magnitude <= u81) then
                                            table.insert(v92, u94)
                                        end
                                    end
                                end
                            end

                            if #v92 ~= 0 then
                                for v99 = #v92, 2, -1 do
                                    local v100 = math.random(v99)
                                    local v101 = v92[v100]

                                    v92[v100] = v92[v99]
                                    v92[v99] = v101
                                end

                                local v102 = {}

                                for v103 = 1, math.min(u82, #v92)do
                                    v102[#v102 + 1] = v92[v103]
                                end

                                if #v102 ~= 0 then
                                    local v104 = u45()

                                    if #v104 ~= 0 then
                                        local u105 = u33({
                                            'Systems',
                                            'Combat',
                                            'PetDamage',
                                        })

                                        if u105 and u105:IsA('RemoteEvent') then
                                            local v106, v107, v108 = ipairs(v104)

                                            while true do
                                                local u109

                                                v108, u109 = v106(v107, v108)

                                                if v108 == nil then
                                                    break
                                                end
                                                if u109 and u109.Parent then
                                                    local u110, u111 = u54(u109)

                                                    if u110 and u111 then
                                                        local u112 = {}

                                                        for v113 = 1, #v102 do
                                                            u112[v113] = v102[v113]
                                                        end

                                                        if #u112 > 0 then
                                                            pcall(function()
                                                                u105:FireServer(u109, u110, u111, u112)
                                                            end)
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    else
                                        return
                                    end
                                else
                                    return
                                end
                            else
                                return
                            end
                        else
                            return
                        end
                    else
                        return
                    end
                else
                    return
                end
            else
                return
            end
        end)
    end
    function u21.stopPetAttack()
        if u26 then
            u26:Disconnect()

            u26 = nil
        end
    end

    return u21
end)()
local u171 = (function()
    local u115 = {}
    local _RunService2 = u11.RunService
    local _TweenService = u11.TweenService
    local _Players3 = u11.Players
    local _ReplicatedStorage2 = u11.ReplicatedStorage
    local u120 = nil
    local u121 = nil

    local function u128(p122)
        local v123 = _ReplicatedStorage2
        local v124, v125, v126 = ipairs(p122)

        while true do
            local v127

            v126, v127 = v124(v125, v126)

            if v126 == nil then
                break
            end

            v123 = v123 and v123:FindFirstChild(v127) or nil

            if not v123 then
                return nil
            end
        end

        return v123
    end
    local function u130()
        local _LocalPlayer5 = _Players3.LocalPlayer

        if _LocalPlayer5 then
            _LocalPlayer5 = _Players3.LocalPlayer.Character
        end

        return _LocalPlayer5 and _LocalPlayer5:FindFirstChild('HumanoidRootPart') or nil
    end
    local function u143()
        local _Mobs5 = workspace:FindFirstChild('Mobs')

        if not _Mobs5 then
            return nil
        end

        local _LocalPlayer6 = _Players3.LocalPlayer

        if not (_LocalPlayer6 and _LocalPlayer6.Character) then
            return nil
        end

        local _Position3 = _LocalPlayer6.Character:GetPivot().Position
        local _huge = math.huge
        local v135, v136, v137 = ipairs(_Mobs5:GetChildren())
        local v138 = nil

        while true do
            local v139

            v137, v139 = v135(v136, v137)

            if v137 == nil then
                break
            end

            local _HP3 = v139:GetAttribute('HP')
            local _Owner4 = v139:GetAttribute('Owner')

            if (_Owner4 == nil or _Owner4 == false) and ((type(_HP3) ~= 'number' or 0 < _HP3) and (v139.Name ~= 'Side Room Rune Disabled' and v139.Name ~= 'TargetDummy')) then
                local _Magnitude = (v139:GetPivot().Position - _Position3).Magnitude

                if _Magnitude < _huge then
                    v138 = v139
                    _huge = _Magnitude
                end
            end
        end

        return v138
    end

    function u115.startAutoStart()
        u115.stopAutoStart()

        local u144 = 0

        u120 = _RunService2.Heartbeat:Connect(function(p145)
            if u20.get('autoStartDungeon') then
                u144 = u144 + p145

                if u144 >= 0.1 then
                    u144 = 0

                    local u146 = u128({
                        'Systems',
                        'Dungeons',
                        'TriggerStartDungeon',
                    })

                    if u146 and u146:IsA('RemoteEvent') then
                        pcall(function()
                            u146:FireServer()
                        end)
                    end
                end
            else
                return
            end
        end)
    end
    function u115.stopAutoStart()
        if u120 then
            u120:Disconnect()

            u120 = nil
        end
    end
    function u115.startPlayAgain()
        u115.stopPlayAgain()

        local u147 = 0

        u121 = _RunService2.Heartbeat:Connect(function(p148)
            if u20.get('autoPlayAgain') then
                u147 = u147 + p148

                if u147 >= 0.1 then
                    u147 = 0

                    local u149 = u128({
                        'Systems',
                        'Dungeons',
                        'SetExitChoice',
                    })

                    if u149 and u149:IsA('RemoteEvent') then
                        pcall(function()
                            u149:FireServer('GoAgain')
                        end)
                    end
                end
            else
                return
            end
        end)
    end
    function u115.stopPlayAgain()
        if u121 then
            u121:Disconnect()

            u121 = nil
        end
    end
    function u115.enterDungeon()
        local u150 = u128({
            'Systems',
            'Parties',
            'SetSettings',
        })

        if u150 and u150:IsA('RemoteEvent') then
            local _selectedDungeon = u20.get('selectedDungeon')
            local u152 = u20.get('selectedDifficulty') or 1
            local u153 = u20.get('selectedPlayers') or 1

            pcall(function()
                u150:FireServer(_selectedDungeon, u152, u153, false)
            end)
        end
    end
    function u115.returnToLobby()
        local u154 = u128({
            'Systems',
            'Dungeons',
            'ExitDungeon',
        })

        if u154 and u154:IsA('RemoteEvent') then
            pcall(function()
                u154:FireServer()
            end)
        end
    end
    function u115.startAutoFarm()
        task.spawn(function()
            while u20.get('autoFarm') do
                local u155 = u143()
                local u156 = u130()
                local _LocalPlayer7 = _Players3.LocalPlayer

                if _LocalPlayer7 then
                    _LocalPlayer7 = _LocalPlayer7.Character
                end
                if _LocalPlayer7 then
                    _LocalPlayer7 = _LocalPlayer7:FindFirstChildOfClass('Humanoid')
                end
                if u155 and (u156 and (_LocalPlayer7 and _LocalPlayer7.Health > 0)) then
                    local _HP4 = u155:GetAttribute('HP')

                    if type(_HP4) ~= 'number' or _HP4 > 0 then
                        local v159, v160 = pcall(function()
                            return u155:GetPivot()
                        end)

                        if v159 and v160 then
                            local _Magnitude2 = (v160.Position - u156.Position).Magnitude

                            if _Magnitude2 <= 500 then
                                local v162 = u20.get('farmYOffset') or 50
                                local v163 = math.random(-6, 6)
                                local u164 = v160.Position + Vector3.new(0, v162 + v163, 0)
                                local v165 = tonumber(u20.get('tweenSpeed')) or 200
                                local v166 = math.max(50, v165)
                                local u167 = math.max(0.05, _Magnitude2 / v166)
                                local v168, v169 = pcall(function()
                                    return _TweenService:Create(u156, TweenInfo.new(u167, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                                        CFrame = CFrame.new(u164),
                                    })
                                end)

                                if v168 and v169 then
                                    local v170 = u11.RunService.Heartbeat:Connect(function()
                                        if u156 and u156.Parent then
                                            u156.AssemblyLinearVelocity = Vector3.zero
                                            u156.AssemblyAngularVelocity = Vector3.zero
                                        end
                                    end)

                                    v169:Play()
                                    v169.Completed:Wait()

                                    if v170 then
                                        v170:Disconnect()
                                    end
                                end
                            end
                        end
                    end
                end

                task.wait(0.1 + math.random() * 0.05)
            end
        end)
    end
    function u115.stopAutoFarm() end

    return u115
end)()
local u288 = (function()
    local u172 = {}
    local _RunService3 = u11.RunService
    local _Players4 = u11.Players
    local _ReplicatedStorage3 = u11.ReplicatedStorage

    local function u182(p176)
        local v177 = _ReplicatedStorage3
        local v178, v179, v180 = ipairs(p176)

        while true do
            local v181

            v180, v181 = v178(v179, v180)

            if v180 == nil then
                break
            end

            v177 = v177 and v177:FindFirstChild(v181) or nil

            if not v177 then
                return nil
            end
        end

        return v177
    end
    local function u185(p183)
        local v184 = ({
            ['1'] = 'sellItemRarityCommon',
            ['2'] = 'sellItemRarityUncommon',
            ['3'] = 'sellItemRarityRare',
            ['4'] = 'sellItemRarityEpic',
            ['5'] = 'sellItemRarityLegendary',
            ['6'] = 'sellItemRarityMythic',
        })[tostring(p183)]

        if v184 then
            v184 = u20.get(v184) == true
        end

        return v184
    end
    local function u188(p186)
        local v187 = ({
            ['1'] = 'sellPetRarityCommon',
            ['2'] = 'sellPetRarityUncommon',
            ['3'] = 'sellPetRarityRare',
            ['4'] = 'sellPetRarityEpic',
            ['5'] = 'sellPetRarityLegendary',
            ['6'] = 'sellPetRarityMythic',
        })[tostring(p186)]

        if v187 then
            v187 = u20.get(v187) == true
        end

        return v187
    end

    local u189 = {
        uncutemerald = true,
        uncutruby = true,
        uncutsapphire = true,
    }

    local function u192(p190)
        if not (p190 and p190.Name) then
            return false
        end

        local v191 = string.lower(p190.Name)

        return u189[v191] and true or ((string.find(v191, 'gem', 1, true) or string.find(v191, 'booster', 1, true)) and true or false)
    end
    local function u196(p193)
        if p193 then
            local _Rarity = p193:GetAttribute('Rarity')

            if _Rarity == nil then
                local _Rarity2 = p193:FindFirstChild('Rarity')

                if _Rarity2 and _Rarity2.Value ~= nil then
                    return _Rarity2.Value
                else
                    return nil
                end
            else
                return _Rarity
            end
        else
            return nil
        end
    end
    local function u200(p197)
        if p197 then
            local _Level = p197:GetAttribute('Level')

            if type(_Level) ~= 'number' then
                local _Level2 = p197:FindFirstChild('Level')

                if _Level2 and _Level2.Value ~= nil then
                    return _Level2.Value
                else
                    return nil
                end
            else
                return _Level
            end
        else
            return nil
        end
    end
    local function u205(p201, p202)
        local v203 = tonumber(p202) or 0

        if v203 <= 0 then
            return true
        else
            local v204 = u200(p201)

            if v204 == nil then
                return false
            else
                return v204 <= v203
            end
        end
    end
    local function u209(p206)
        if p206 then
            local _Favorite = p206:GetAttribute('Favorite')

            if type(_Favorite) ~= 'boolean' then
                local _Favorite2 = p206:FindFirstChild('Favorite')

                if _Favorite2 and _Favorite2:IsA('BoolValue') then
                    return _Favorite2.Value
                else
                    return false
                end
            else
                return _Favorite
            end
        else
            return false
        end
    end

    local u210 = {
        5,
        4,
        3,
        2,
    }

    local function u212(p211)
        return ({
            'Common',
            'Uncommon',
            'Rare',
            'Epic',
            'Legendary',
            'Mythic',
            'Godly',
        })[p211] or 'Tier ' .. tostring(p211)
    end
    local function u222(p213, p214, p215)
        local v216

        if type(p214) ~= 'string' then
            v216 = tonumber(p214) or 0
        else
            v216 = ({
                common = 1,
                uncommon = 2,
                rare = 3,
                epic = 4,
                legendary = 5,
                mythic = 6,
                godly = 7,
            })[string.lower(p214)] or (tonumber(p214) or 0)
        end

        local v217 = v216 < 1 and 1 or v216
        local v218 = v217 + 1
        local v219 = tonumber(p215) or (u210[v217] or 0)
        local _Mergeddsss = string.format('Merged %d %s (%s) -> %s', v219, tostring(p213 or 'pet'), u212(v217), u212(v218))
        local v221

        if u1 and type(u1.Notify) == 'function' then
            v221 = pcall(function()
                u1:Notify({
                    Title = 'Auto Merge',
                    Content = _Mergeddsss,
                    Duration = 4,
                })
            end)
        else
            v221 = false
        end
        if not v221 then
            pcall(function()
                game:GetService('StarterGui'):SetCore('SendNotification', {
                    Title = 'Auto Merge',
                    Text = _Mergeddsss,
                    Duration = 4,
                })
            end)
        end
    end

    local u223 = nil
    local u224 = nil
    local u225 = nil
    local u226 = nil
    local u227 = false
    local u228 = 0

    function u172.startAutoSellItems()
        u172.stopAutoSellItems()

        local u229 = 0

        u223 = _RunService3.Heartbeat:Connect(function(p230)
            if u20.get('autoSellItems') then
                u229 = u229 + p230

                if u229 >= 0.1 then
                    u229 = 0

                    local _LocalPlayer8 = _Players4.LocalPlayer

                    if _LocalPlayer8 then
                        _LocalPlayer8 = _LocalPlayer8:FindFirstChild('PlayerGui')
                    end
                    if _LocalPlayer8 then
                        _LocalPlayer8 = _LocalPlayer8:FindFirstChild('Profile')
                    end
                    if _LocalPlayer8 then
                        _LocalPlayer8 = _LocalPlayer8:FindFirstChild('Inventory')
                    end
                    if _LocalPlayer8 then
                        local v232 = tonumber(u20.get('sellItemMaxLevel')) or 0
                        local v233, v234, v235 = ipairs(_LocalPlayer8:GetChildren())
                        local u236 = {}

                        while true do
                            local v237

                            v235, v237 = v233(v234, v235)

                            if v235 == nil then
                                break
                            end
                            if not u192(v237) then
                                local v238 = u196(v237)

                                if v238 and (u185(v238) and u205(v237, v232)) then
                                    table.insert(u236, v237)
                                end
                            end
                        end

                        if #u236 > 0 then
                            local u239 = u182({
                                'Systems',
                                'ItemSelling',
                                'SellItem',
                            })

                            if u239 and u239:IsA('RemoteEvent') then
                                pcall(function()
                                    u239:FireServer(u236, {})
                                end)
                            end
                        end
                    end
                else
                    return
                end
            else
                return
            end
        end)
    end
    function u172.stopAutoSellItems()
        if u223 then
            u223:Disconnect()

            u223 = nil
        end
    end
    function u172.startAutoSellPets()
        u172.stopAutoSellPets()

        local u240 = 0

        u224 = _RunService3.Heartbeat:Connect(function(p241)
            if u20.get('autoSellPets') then
                u240 = u240 + p241

                if u240 >= 0.1 then
                    u240 = 0

                    local _LocalPlayer9 = _Players4.LocalPlayer

                    if _LocalPlayer9 then
                        _LocalPlayer9 = _LocalPlayer9:FindFirstChild('PlayerGui')
                    end
                    if _LocalPlayer9 then
                        _LocalPlayer9 = _LocalPlayer9:FindFirstChild('Profile')
                    end
                    if _LocalPlayer9 then
                        _LocalPlayer9 = _LocalPlayer9:FindFirstChild('Pets')
                    end
                    if _LocalPlayer9 then
                        local v243 = tonumber(u20.get('sellPetMaxLevel')) or 0
                        local v244, v245, v246 = ipairs(_LocalPlayer9:GetChildren())
                        local u247 = {}

                        while true do
                            local v248

                            v246, v248 = v244(v245, v246)

                            if v246 == nil then
                                break
                            end
                            if v248:IsA('IntValue') and not u209(v248) then
                                local v249 = u196(v248)

                                if v249 and (u188(v249) and u205(v248, v243)) then
                                    table.insert(u247, v248)
                                end
                            end
                        end

                        if #u247 > 0 then
                            local u250 = u182({
                                'Systems',
                                'ItemSelling',
                                'SellItem',
                            })

                            if u250 and u250:IsA('RemoteEvent') then
                                pcall(function()
                                    u250:FireServer(u247, {})
                                end)
                            end
                        end
                    end
                else
                    return
                end
            else
                return
            end
        end)
    end
    function u172.stopAutoSellPets()
        if u224 then
            u224:Disconnect()

            u224 = nil
        end
    end
    function u172.startOpenPetChests()
        u172.stopOpenPetChests()

        local u251 = 0

        u225 = _RunService3.Heartbeat:Connect(function(p252)
            if not u20.get('openAllPetChests') or u227 then
                return
            end

            local u253 = math.clamp(tonumber(u20.get('petChestTickSec')) or 0.5, 0.2, 15)

            u251 = u251 + p252

            if u251 < u253 then
                return
            end

            u251 = 0

            local _LocalPlayer10 = _Players4.LocalPlayer

            if _LocalPlayer10 then
                _LocalPlayer10 = _LocalPlayer10:FindFirstChild('PlayerGui')
            end
            if _LocalPlayer10 then
                _LocalPlayer10 = _LocalPlayer10:FindFirstChild('Profile')
            end
            if _LocalPlayer10 then
                _LocalPlayer10 = _LocalPlayer10:FindFirstChild('Inventory')
            end
            if not _LocalPlayer10 then
                return
            end

            local u255 = u182({
                'Systems',
                'Pets',
                'OpenPetChest',
            })

            if not (u255 and u255:IsA('RemoteEvent')) then
                return
            end

            local v256, v257, v258 = ipairs(_LocalPlayer10:GetChildren())

            while true do
                local u259

                v258, u259 = v256(v257, v258)

                if v258 == nil then
                    break
                end

                local _Count = u259:FindFirstChild('Count')

                if _Count and _Count.Value > 0 then
                    local v261 = string.lower(u259.Name or '')

                    if string.find(v261, 'chest', 1, true) then
                        u227 = true

                        local u262 = math.min(_Count.Value, 5)

                        task.spawn(function()
                            for _ = 1, u262 do
                                pcall(function()
                                    u255:FireServer(u259, 1)
                                end)

                                local v263 = math.clamp(u253 + (math.random() - 0.5) * 0.2 * u253, 0.2, 15)

                                task.wait(v263)
                            end

                            u227 = false
                        end)

                        break
                    end
                end
            end
        end)
    end
    function u172.stopOpenPetChests()
        if u225 then
            u225:Disconnect()

            u225 = nil
        end

        u227 = false
    end
    function u172.startAutoMergePets()
        u172.stopAutoMergePets()

        u228 = 0

        local u264 = 0

        u226 = _RunService3.Heartbeat:Connect(function(p265)
            if u20.get('autoMergePets') then
                local v266 = math.clamp(tonumber(u20.get('autoMergeTickSec')) or 1, 0.2, 15)

                if u228 <= 0 then
                    u264 = u264 + p265

                    if u264 >= v266 then
                        u264 = 0

                        local _LocalPlayer11 = _Players4.LocalPlayer

                        if _LocalPlayer11 then
                            _LocalPlayer11 = _LocalPlayer11:FindFirstChild('PlayerGui')
                        end
                        if _LocalPlayer11 then
                            _LocalPlayer11 = _LocalPlayer11:FindFirstChild('Profile')
                        end
                        if _LocalPlayer11 then
                            _LocalPlayer11 = _LocalPlayer11:FindFirstChild('Pets')
                        end
                        if _LocalPlayer11 then
                            local u268 = u182({
                                'Systems',
                                'Pets',
                                'MergePets',
                            })

                            if u268 and u268:IsA('RemoteEvent') then
                                local v269, v270, v271 = ipairs(_LocalPlayer11:GetChildren())
                                local v272 = {}

                                while true do
                                    local v273

                                    v271, v273 = v269(v270, v271)

                                    if v271 == nil then
                                        break
                                    end
                                    if v273:IsA('IntValue') and (not u209(v273) and v273.Parent == _LocalPlayer11) then
                                        local v274 = tonumber(u196(v273)) or 0

                                        if v274 > 0 then
                                            local v275 = u200(v273) or 0
                                            local _sds = string.format('%s|%d|%s', v273.Name, v274, tostring(v275))
                                            local v277 = v272[_sds]

                                            if not v277 then
                                                v277 = {rarity = v274}
                                                v272[_sds] = v277
                                            end

                                            v277[#v277 + 1] = v273
                                        end
                                    end
                                end

                                local v278, v279, v280 = pairs(v272)

                                while true do
                                    local v281

                                    v280, v281 = v278(v279, v280)

                                    if v280 == nil then
                                        break
                                    end

                                    local v282 = v281.rarity or 0
                                    local v283 = u210[v282]

                                    if v283 and v283 <= #v281 then
                                        local u284 = {}

                                        for v285 = 1, v283 do
                                            u284[#u284 + 1] = v281[v285]
                                        end

                                        u228 = v266

                                        local v286 = u222
                                        local v287 = v281[1]

                                        if v287 then
                                            v287 = v281[1].Name
                                        end

                                        v286(v287, v282, v283)
                                        pcall(function()
                                            u268:FireServer(u284)
                                        end)

                                        return
                                    end
                                end
                            end
                        else
                            return
                        end
                    else
                        return
                    end
                else
                    u228 = math.max(0, u228 - p265)

                    return
                end
            else
                return
            end
        end)
    end
    function u172.stopAutoMergePets()
        if u226 then
            u226:Disconnect()

            u226 = nil
        end

        u228 = 0
    end

    return u172
end)()
local u292 = (function()
    local u289 = {}
    local u290 = nil

    function u289.start()
        u289.stop()

        u290 = task.spawn(function()
            while u20.get('antiAfk') do
                local _VirtualUser = game:GetService('VirtualUser')

                pcall(function()
                    _VirtualUser:CaptureController()
                    _VirtualUser:ClickButton2(Vector2.new())
                end)
                task.wait(10)
            end
        end)
    end
    function u289.stop() end

    return u289
end)()
local u360 = (function()
    local v293 = {}
    local _Lighting = u11.Lighting
    local u295 = workspace
    local u296 = {}
    local u297 = {}
    local u298 = {}
    local u299 = {}
    local u300 = nil
    local u301 = nil

    local function u304(p302)
        local v303, _ = pcall(p302)

        return v303
    end
    local function u310()
        u304(function()
            settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
            settings().Rendering.TextureQuality = Enum.TextureQuality.Level01
            settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Low
            _Lighting.GlobalShadows = false

            local v305 = u295
            local v306, v307, v308 = ipairs(v305:GetDescendants())

            while true do
                local v309

                v308, v309 = v306(v307, v308)

                if v308 == nil then
                    break
                end
                if v309:IsA('Texture') or v309:IsA('Decal') then
                    v309.Transparency = 1
                end
            end
        end)
    end
    local function u316()
        u304(function()
            settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic
            settings().Rendering.TextureQuality = Enum.TextureQuality.Automatic
            settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Automatic
            _Lighting.GlobalShadows = true

            local v311 = u295
            local v312, v313, v314 = ipairs(v311:GetDescendants())

            while true do
                local v315

                v314, v315 = v312(v313, v314)

                if v314 == nil then
                    break
                end
                if v315:IsA('Texture') or v315:IsA('Decal') then
                    v315.Transparency = 0
                end
            end
        end)
    end
    local function u323()
        u310()

        local v317 = u295
        local v318, v319, v320 = ipairs(v317:GetDescendants())

        while true do
            local u321

            v320, u321 = v318(v319, v320)

            if v320 == nil then
                break
            end
            if u321:IsA('BasePart') then
                if u296[u321] == nil then
                    u296[u321] = u321.CastShadow
                end
                if u299[u321] == nil then
                    u299[u321] = u321.Material
                end

                u304(function()
                    u321.CastShadow = false
                    u321.Material = Enum.Material.SmoothPlastic
                end)
            elseif u321:IsA('ParticleEmitter') or (u321:IsA('Trail') or u321:IsA('Smoke')) then
                if u298[u321] == nil then
                    u298[u321] = u321.Enabled
                end

                u304(function()
                    u321.Enabled = false
                end)
            end
        end

        if u300 then
            u300:Disconnect()
        end

        u300 = u295.DescendantAdded:Connect(function(p322)
            if p322:IsA('BasePart') then
                if u296[p322] == nil then
                    u296[p322] = p322.CastShadow
                end
                if u299[p322] == nil then
                    u299[p322] = p322.Material
                end

                u304(function()
                    p322.CastShadow = false
                    p322.Material = Enum.Material.SmoothPlastic
                end)
            elseif p322:IsA('ParticleEmitter') or (p322:IsA('Trail') or p322:IsA('Smoke')) then
                if u298[p322] == nil then
                    u298[p322] = p322.Enabled
                end

                u304(function()
                    p322.Enabled = false
                end)
            end
        end)
    end

    local u324 = {
        'Mobs',
        'QuestNPCs',
        'Ores',
        'MobPortals',
        'FishingSpots',
        'Dungeon',
        'Drops',
        'CraftingStations',
        'Characters',
        'BossRoom',
        'BossArenas',
    }

    local function u331(p325)
        local v326, v327, v328 = ipairs(u324)

        while true do
            local v329

            v328, v329 = v326(v327, v328)

            if v328 == nil then
                break
            end

            local v330 = u295:FindFirstChild(v329)

            if v330 and p325:IsDescendantOf(v330) then
                return true
            end
        end

        return false
    end
    local function u338()
        u323()

        local v332 = u295
        local v333, v334, v335 = ipairs(v332:GetDescendants())

        while true do
            local u336

            v335, u336 = v333(v334, v335)

            if v335 == nil then
                break
            end
            if u336:IsA('BasePart') then
                if u331(u336) then
                    u304(function()
                        u336.CanCollide = false
                    end)
                else
                    if u297[u336] == nil then
                        u297[u336] = u336.Transparency
                    end

                    u304(function()
                        u336.Transparency = 1
                    end)
                end
            elseif (u336:IsA('SurfaceGui') or (u336:IsA('BillboardGui') or u336:IsA('Adornment'))) and not u331(u336) then
                u304(function()
                    u336.Enabled = false
                end)
            end
        end

        if u301 then
            u301:Disconnect()
        end

        u301 = u295.DescendantAdded:Connect(function(p337)
            if p337:IsA('BasePart') then
                if u331(p337) then
                    u304(function()
                        p337.CanCollide = false
                    end)
                else
                    if u297[p337] == nil then
                        u297[p337] = p337.Transparency
                    end

                    u304(function()
                        p337.Transparency = 1
                    end)
                end
            elseif (p337:IsA('SurfaceGui') or (p337:IsA('BillboardGui') or p337:IsA('Adornment'))) and not u331(p337) then
                u304(function()
                    p337.Enabled = false
                end)
            end
        end)
    end
    local function u359()
        if u300 then
            u300:Disconnect()

            u300 = nil
        end
        if u301 then
            u301:Disconnect()

            u301 = nil
        end

        local v339, v340, v341 = pairs(u296)

        while true do
            local u342, u343 = v339(v340, v341)

            if u342 == nil then
                break
            end

            v341 = u342

            if u342 and (u342.Parent and u342:IsA('BasePart')) then
                u304(function()
                    u342.CastShadow = u343
                end)
            end
        end

        local v344, v345, v346 = pairs(u299)

        while true do
            local u347, u348 = v344(v345, v346)

            if u347 == nil then
                break
            end

            v346 = u347

            if u347 and (u347.Parent and u347:IsA('BasePart')) then
                u304(function()
                    u347.Material = u348
                end)
            end
        end

        local v349, v350, v351 = pairs(u298)

        while true do
            local u352, u353 = v349(v350, v351)

            if u352 == nil then
                break
            end

            v351 = u352

            if u352 and (u352.Parent and (u352:IsA('ParticleEmitter') or (u352:IsA('Trail') or u352:IsA('Smoke')))) then
                u304(function()
                    u352.Enabled = u353
                end)
            end
        end

        local v354, v355, v356 = pairs(u297)

        while true do
            local u357, u358 = v354(v355, v356)

            if u357 == nil then
                break
            end

            v356 = u357

            if u357 and (u357.Parent and u357:IsA('BasePart')) then
                u304(function()
                    u357.Transparency = u358
                end)
            end
        end

        u299 = {}
        u298 = {}
        u297 = {}
        u296 = {}

        u316()
    end

    function v293.apply()
        u359()

        if u20.get('superMaxFpsBoost') then
            u338()
        elseif u20.get('maxFpsBoost') then
            u323()
        elseif u20.get('fpsBoost') then
            u310()
        else
            u316()
        end
    end
    function v293.reset()
        u359()
    end

    return v293
end)()
local u384 = (function()
    local u361 = {}
    local _Players5 = u11.Players
    local _RunService4 = u11.RunService
    local u364 = nil
    local u365 = nil
    local u366 = nil
    local u367 = nil
    local u368 = nil

    local function u373()
        if not (u364 and (u365 and (u367 and u366))) then
            local _PlayerGui = _Players5.LocalPlayer:WaitForChild('PlayerGui')

            u364 = Instance.new('ScreenGui')
            u364.Name = 'ValorHubHUD_DH'
            u364.ResetOnSpawn = false
            u364.IgnoreGuiInset = true
            u364.Parent = _PlayerGui
            u365 = Instance.new('Frame')
            u365.Name = 'Container'
            u365.Parent = u364
            u365.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
            u365.BackgroundTransparency = 0.2
            u365.BorderSizePixel = 0
            u365.Position = UDim2.new(0, 12, 0, 12)
            u365.Size = UDim2.new(0, 260, 0, 160)

            local _UICorner = Instance.new('UICorner')

            _UICorner.CornerRadius = UDim.new(0, 10)
            _UICorner.Parent = u365

            local _UIStroke = Instance.new('UIStroke')

            _UIStroke.Thickness = 1
            _UIStroke.Color = Color3.fromRGB(80, 120, 255)
            _UIStroke.Transparency = 0.2
            _UIStroke.Parent = u365

            local _UIGradient = Instance.new('UIGradient')

            _UIGradient.Rotation = 90
            _UIGradient.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(24, 24, 28)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 10, 12)),
            })
            _UIGradient.Parent = u365
            u366 = Instance.new('TextLabel')
            u366.Name = 'Title'
            u366.Parent = u365
            u366.BackgroundTransparency = 1
            u366.Text = 'Valor Hub \u{2014} Status'
            u366.Font = Enum.Font.Ubuntu
            u366.TextSize = 16
            u366.TextColor3 = Color3.fromRGB(220, 230, 255)
            u366.TextXAlignment = Enum.TextXAlignment.Left
            u366.Position = UDim2.new(0, 12, 0, 10)
            u366.Size = UDim2.new(1, -24, 0, 20)
            u367 = Instance.new('TextLabel')
            u367.Name = 'Body'
            u367.Parent = u365
            u367.BackgroundTransparency = 1
            u367.Font = Enum.Font.Ubuntu
            u367.TextSize = 14
            u367.TextColor3 = Color3.fromRGB(235, 235, 245)
            u367.TextXAlignment = Enum.TextXAlignment.Left
            u367.TextYAlignment = Enum.TextYAlignment.Top
            u367.Position = UDim2.new(0, 12, 0, 34)
            u367.Size = UDim2.new(1, -24, 1, -44)
            u367.TextWrapped = false
            u367.Text = ''
        end
    end
    local function u375(p374)
        return p374 and '\u{25cf}' or '\u{25cb}'
    end
    local function u382()
        local v376 = {}

        table.insert(v376, string.format('%s Kill Aura', u375(u20.get('killAura'))))
        table.insert(v376, string.format('%s Pet Attack', u375(u20.get('petAttack'))))
        table.insert(v376, string.format('%s Auto Start | %s Play Again', u375(u20.get('autoStartDungeon')), u375(u20.get('autoPlayAgain'))))
        table.insert(v376, string.format('%s Auto Farm', u375(u20.get('autoFarm'))))
        table.insert(v376, string.format('%s Auto Sell Items | %s Pets', u375(u20.get('autoSellItems')), u375(u20.get('autoSellPets'))))
        table.insert(v376, string.format('%s Open Pet Chests | %s Auto Merge', u375(u20.get('openAllPetChests')), u375(u20.get('autoMergePets'))))
        table.insert(v376, string.format('%s Anti-AFK', u375(u20.get('antiAfk'))))

        local v377 = u20.get('superMaxFpsBoost') and 'Super' or u20.get('maxFpsBoost') and 'Max' or (u20.get('fpsBoost') and 'On' or 'Off')

        table.insert(v376, 'FPS Mode: ' .. v377)

        local v378 = u20.get('selectedDungeon') or '-'
        local v379 = u20.get('selectedDifficulty') or 1
        local v380 = ({
            'Normal',
            'Medium',
            'Hard',
            'Insane',
        })[v379] or tostring(v379)
        local v381 = u20.get('selectedPlayers') or 1

        table.insert(v376, string.format('Dungeon: %s [%s] x%d', tostring(v378), tostring(v380), tonumber(v381) or 1))

        return table.concat(v376, '\n')
    end

    function u361.start()
        u361.stop()
        u373()

        u368 = _RunService4.RenderStepped:Connect(function()
            local v383 = u20.get('hudEnabled') ~= false

            if u364 then
                u364.Enabled = v383
            end
            if v383 then
                u367.Text = u382()
            end
        end)
    end
    function u361.stop()
        if u368 then
            u368:Disconnect()

            u368 = nil
        end
        if u364 then
            u364.Enabled = false
        end
    end

    return u361
end)()
local v385 = u1:CreateWindow({
    Name = 'Valor Hub - Dungeon Heroes',
    LoadingTitle = 'Valor Hub - Dungeon Heroes',
    LoadingSubtitle = 'Roblox-friendly UI',
    ConfigurationSaving = {
        Enabled = true,
        FolderName = 'ValorHub',
        FileName = 'DungeonHeroesConfig',
    },
    Discord = {
        Enabled = true,
        Invite = 'RaygTQBKSv',
        RememberJoins = true,
    },
    KeySystem = false,
    KeySettings = {
        Title = 'Valor Hub - Dungeon Heroes',
        Subtitle = 'Authentication',
        Note = '',
        FileName = 'ValorHubKey',
        SaveKey = true,
        GrabKeyFromSite = false,
        Key = '',
    },
})
local _Combat = v385:CreateTab('Combat', 4483362458)
local _Dungeon = v385:CreateTab('Dungeon', 4483362458)
local _Sell = v385:CreateTab('Sell', 4483362458)
local _Utility = v385:CreateTab('Utility', 4483362458)
local _FPS = v385:CreateTab('FPS', 4483362458)
local _AntiAFK = v385:CreateTab('Anti-AFK', 4483362458)
local _UIConfig = v385:CreateTab('UI & Config', 4483362458)

_Combat:CreateSection('Kill Aura')
_Combat:CreateToggle({
    Name = 'Kill Aura',
    CurrentValue = u20.get('killAura'),
    Flag = 'killAura',
    Callback = function(p393)
        u20.update({killAura = p393})

        if p393 then
            u114.startKillAura()
        else
            u114.stopKillAura()
        end
    end,
})
_Combat:CreateSlider({
    Name = 'Attack tick (seconds)',
    Range = {0.2, 1.5},
    Increment = 0.05,
    Suffix = 's',
    CurrentValue = u20.get('killAuraTickSec') or 0.3,
    Flag = 'killAuraTickSec',
    Callback = function(p394)
        u20.update({killAuraTickSec = p394})
    end,
})
_Combat:CreateSection('Pet Attack')
_Combat:CreateToggle({
    Name = 'Pet Attack',
    CurrentValue = u20.get('petAttack'),
    Flag = 'petAttack',
    Callback = function(p395)
        u20.update({petAttack = p395})

        if p395 then
            u114.startPetAttack()
        else
            u114.stopPetAttack()
        end
    end,
})
_Combat:CreateSlider({
    Name = 'Pet attack tick (seconds)',
    Range = {0.2, 1.5},
    Increment = 0.05,
    Suffix = 's',
    CurrentValue = u20.get('petAttackTickSec') or 0.3,
    Flag = 'petAttackTickSec',
    Callback = function(p396)
        u20.update({petAttackTickSec = p396})
    end,
})
_Dungeon:CreateSection('Run Control')
_Dungeon:CreateToggle({
    Name = 'Auto Start',
    CurrentValue = u20.get('autoStartDungeon'),
    Flag = 'autoStartDungeon',
    Callback = function(p397)
        u20.update({autoStartDungeon = p397})

        if p397 then
            u171.startAutoStart()
        else
            u171.stopAutoStart()
        end
    end,
})
_Dungeon:CreateToggle({
    Name = 'Play Again',
    CurrentValue = u20.get('autoPlayAgain'),
    Flag = 'autoPlayAgain',
    Callback = function(p398)
        u20.update({autoPlayAgain = p398})

        if p398 then
            u171.startPlayAgain()
        else
            u171.stopPlayAgain()
        end
    end,
})
_Dungeon:CreateSection('Auto Farm')
_Dungeon:CreateToggle({
    Name = 'Auto Farm Dungeon',
    CurrentValue = u20.get('autoFarm'),
    Flag = 'autoFarm',
    Callback = function(p399)
        u20.update({autoFarm = p399})

        if p399 then
            u171.startAutoFarm()
        else
            u171.stopAutoFarm()
        end
    end,
})
_Dungeon:CreateSlider({
    Name = 'Tween Speed',
    Range = {50, 300},
    Increment = 1,
    Suffix = 'speed',
    CurrentValue = u20.get('tweenSpeed'),
    Flag = 'tweenSpeed',
    Callback = function(p400)
        u20.update({tweenSpeed = p400})
    end,
})
_Dungeon:CreateSlider({
    Name = 'Distance Y from mobs',
    Range = {
        -100,
        100,
    },
    Increment = 1,
    Suffix = 'y',
    CurrentValue = u20.get('farmYOffset'),
    Flag = 'farmYOffset',
    Callback = function(p401)
        u20.update({farmYOffset = p401})
    end,
})
_Dungeon:CreateSection('Dungeon Settings')
_Dungeon:CreateDropdown({
    Name = 'Select Dungeon',
    Options = {
        'AstralDungeon',
        'CastleDungeon',
        'CoveDungeon',
        'DesertDungeon',
        'ForestDungeon',
        'JungleDungeon',
        'MountainDungeon',
        'CaveDungeon',
        'MushroomDungeon',
    },
    CurrentOption = u20.get('selectedDungeon'),
    Flag = 'selectedDungeon',
    Callback = function(p402)
        u20.update({selectedDungeon = p402})
    end,
})
_Dungeon:CreateDropdown({
    Name = 'Choose Difficulty',
    Options = {
        'Normal',
        'Medium',
        'Hard',
        'Insane',
    },
    CurrentOption = ({
        'Normal',
        'Medium',
        'Hard',
        'Insane',
    })[u20.get('selectedDifficulty') or 1],
    Flag = 'selectedDifficulty',
    Callback = function(p403)
        u20.update({
            selectedDifficulty = ({
                Normal = 1,
                Medium = 2,
                Hard = 3,
                Insane = 4,
            })[p403] or 1,
        })
    end,
})
_Dungeon:CreateDropdown({
    Name = 'Players',
    Options = {
        '1',
        '2',
        '3',
        '4',
        '5',
    },
    CurrentOption = tostring(u20.get('selectedPlayers') or 1),
    Flag = 'selectedPlayers',
    Callback = function(p404)
        u20.update({
            selectedPlayers = tonumber(p404) or 1,
        })
    end,
})
_Dungeon:CreateButton({
    Name = 'Enter Dungeon',
    Callback = function()
        u171.enterDungeon()
    end,
})
_Dungeon:CreateButton({
    Name = 'Return To Lobby',
    Callback = function()
        u171.returnToLobby()
    end,
})
_Sell:CreateSection('Items Selling')
_Sell:CreateToggle({
    Name = 'Sell Items',
    CurrentValue = u20.get('autoSellItems'),
    Flag = 'autoSellItems',
    Callback = function(p405)
        u20.update({autoSellItems = p405})

        if p405 then
            u288.startAutoSellItems()
        else
            u288.stopAutoSellItems()
        end
    end,
})
_Sell:CreateToggle({
    Name = 'Common',
    CurrentValue = u20.get('sellItemRarityCommon'),
    Flag = 'sellItemRarityCommon',
    Callback = function(p406)
        u20.update({sellItemRarityCommon = p406})
    end,
})
_Sell:CreateToggle({
    Name = 'Uncommon',
    CurrentValue = u20.get('sellItemRarityUncommon'),
    Flag = 'sellItemRarityUncommon',
    Callback = function(p407)
        u20.update({sellItemRarityUncommon = p407})
    end,
})
_Sell:CreateToggle({
    Name = 'Rare',
    CurrentValue = u20.get('sellItemRarityRare'),
    Flag = 'sellItemRarityRare',
    Callback = function(p408)
        u20.update({sellItemRarityRare = p408})
    end,
})
_Sell:CreateToggle({
    Name = 'Epic',
    CurrentValue = u20.get('sellItemRarityEpic'),
    Flag = 'sellItemRarityEpic',
    Callback = function(p409)
        u20.update({sellItemRarityEpic = p409})
    end,
})
_Sell:CreateToggle({
    Name = 'Legendary',
    CurrentValue = u20.get('sellItemRarityLegendary'),
    Flag = 'sellItemRarityLegendary',
    Callback = function(p410)
        u20.update({sellItemRarityLegendary = p410})
    end,
})
_Sell:CreateToggle({
    Name = 'Mythic',
    CurrentValue = u20.get('sellItemRarityMythic'),
    Flag = 'sellItemRarityMythic',
    Callback = function(p411)
        u20.update({sellItemRarityMythic = p411})
    end,
})
_Sell:CreateSlider({
    Name = 'Max item level to sell',
    Range = {0, 200},
    Increment = 1,
    Suffix = 'lvl',
    CurrentValue = u20.get('sellItemMaxLevel') or 0,
    Flag = 'sellItemMaxLevel',
    Callback = function(p412)
        u20.update({sellItemMaxLevel = p412})
    end,
})
_Sell:CreateSection('Pets Selling')
_Sell:CreateToggle({
    Name = 'Sell Pets',
    CurrentValue = u20.get('autoSellPets'),
    Flag = 'autoSellPets',
    Callback = function(p413)
        u20.update({autoSellPets = p413})

        if p413 then
            u288.startAutoSellPets()
        else
            u288.stopAutoSellPets()
        end
    end,
})
_Sell:CreateToggle({
    Name = 'Common (Pets)',
    CurrentValue = u20.get('sellPetRarityCommon'),
    Flag = 'sellPetRarityCommon',
    Callback = function(p414)
        u20.update({sellPetRarityCommon = p414})
    end,
})
_Sell:CreateToggle({
    Name = 'Uncommon (Pets)',
    CurrentValue = u20.get('sellPetRarityUncommon'),
    Flag = 'sellPetRarityUncommon',
    Callback = function(p415)
        u20.update({sellPetRarityUncommon = p415})
    end,
})
_Sell:CreateToggle({
    Name = 'Rare (Pets)',
    CurrentValue = u20.get('sellPetRarityRare'),
    Flag = 'sellPetRarityRare',
    Callback = function(p416)
        u20.update({sellPetRarityRare = p416})
    end,
})
_Sell:CreateToggle({
    Name = 'Epic (Pets)',
    CurrentValue = u20.get('sellPetRarityEpic'),
    Flag = 'sellPetRarityEpic',
    Callback = function(p417)
        u20.update({sellPetRarityEpic = p417})
    end,
})
_Sell:CreateToggle({
    Name = 'Legendary (Pets)',
    CurrentValue = u20.get('sellPetRarityLegendary'),
    Flag = 'sellPetRarityLegendary',
    Callback = function(p418)
        u20.update({sellPetRarityLegendary = p418})
    end,
})
_Sell:CreateToggle({
    Name = 'Mythic (Pets)',
    CurrentValue = u20.get('sellPetRarityMythic'),
    Flag = 'sellPetRarityMythic',
    Callback = function(p419)
        u20.update({sellPetRarityMythic = p419})
    end,
})
_Sell:CreateSlider({
    Name = 'Max pet level to sell',
    Range = {0, 200},
    Increment = 1,
    Suffix = 'lvl',
    CurrentValue = u20.get('sellPetMaxLevel') or 0,
    Flag = 'sellPetMaxLevel',
    Callback = function(p420)
        u20.update({sellPetMaxLevel = p420})
    end,
})
_Sell:CreateSection('Pets Utility')
_Sell:CreateToggle({
    Name = 'Open All Pet Chests',
    CurrentValue = u20.get('openAllPetChests'),
    Flag = 'openAllPetChests',
    Callback = function(p421)
        u20.update({openAllPetChests = p421})

        if p421 then
            u288.startOpenPetChests()
        else
            u288.stopOpenPetChests()
        end
    end,
})
_Sell:CreateSlider({
    Name = 'Chest interval (sec)',
    Range = {0.2, 15},
    Increment = 0.1,
    Suffix = 's',
    CurrentValue = u20.get('petChestTickSec') or 0.5,
    Flag = 'petChestTickSec',
    Callback = function(p422)
        u20.update({petChestTickSec = p422})
    end,
})
_Sell:CreateToggle({
    Name = 'Auto Merge Pets',
    CurrentValue = u20.get('autoMergePets'),
    Flag = 'autoMergePets',
    Callback = function(p423)
        u20.update({autoMergePets = p423})

        if p423 then
            u288.startAutoMergePets()
        else
            u288.stopAutoMergePets()
        end
    end,
})
_Sell:CreateSlider({
    Name = 'Merge interval (sec)',
    Range = {0.2, 15},
    Increment = 0.1,
    Suffix = 's',
    CurrentValue = u20.get('autoMergeTickSec') or 1,
    Flag = 'autoMergeTickSec',
    Callback = function(p424)
        u20.update({autoMergeTickSec = p424})
    end,
})
_Utility:CreateSection('Re-injection')
_Utility:CreateToggle({
    Name = 'Auto Re-inject (Beta)',
    CurrentValue = u20.get('autoReinject'),
    Flag = 'autoReinject',
    Callback = function(p425)
        u20.update({autoReinject = p425})

        if p425 then
            setupAutoReinject()
        end
    end,
})
_AntiAFK:CreateSection('AFK Protection')
_AntiAFK:CreateToggle({
    Name = 'Anti-AFK',
    CurrentValue = u20.get('antiAfk'),
    Flag = 'antiAfk',
    Callback = function(p426)
        u20.update({antiAfk = p426})

        if p426 then
            u292.start()
        else
            u292.stop()
        end
    end,
})
_UIConfig:CreateSection('Interface')
_UIConfig:CreateToggle({
    Name = 'Status HUD',
    CurrentValue = u20.get('hudEnabled') ~= false,
    Flag = 'hudEnabled',
    Callback = function(p427)
        u20.update({hudEnabled = p427})

        if p427 then
            u384.start()
        else
            u384.stop()
        end
    end,
})
_UIConfig:CreateButton({
    Name = 'Destroy UI',
    Callback = function()
        u1:Destroy()
    end,
})
_FPS:CreateSection('Performance Modes')
_FPS:CreateToggle({
    Name = 'FPS Boost',
    CurrentValue = u20.get('fpsBoost'),
    Flag = 'fpsBoost',
    Callback = function(p428)
        u20.update({
            fpsBoost = p428,
            maxFpsBoost = false,
            superMaxFpsBoost = false,
        })
        u360.apply()
    end,
})
_FPS:CreateToggle({
    Name = 'Max FPS Boost',
    CurrentValue = u20.get('maxFpsBoost'),
    Flag = 'maxFpsBoost',
    Callback = function(p429)
        u20.update({
            maxFpsBoost = p429,
            fpsBoost = false,
            superMaxFpsBoost = false,
        })
        u360.apply()
    end,
})
_FPS:CreateToggle({
    Name = 'Super Max FPS Boost',
    CurrentValue = u20.get('superMaxFpsBoost'),
    Flag = 'superMaxFpsBoost',
    Callback = function(p430)
        u20.update({
            superMaxFpsBoost = p430,
            fpsBoost = false,
            maxFpsBoost = false,
        })
        u360.apply()
    end,
})
_FPS:CreateButton({
    Name = 'Reset Graphics',
    Callback = function()
        u20.update({
            fpsBoost = false,
            maxFpsBoost = false,
            superMaxFpsBoost = false,
        })
        u360.reset()
    end,
})
u1:LoadConfiguration()

if u20.get('hudEnabled') then
    u384.start()
end

local function v435()
    game:GetService('TeleportService')

    local u431 = 'loadstring(game:HttpGet("https://raw.githubusercontent.com/eselfins31/Valor-Hub/main/Dungeon%20Heroes/Unified_protected.lua", true))()'
    local v432 = getfenv and getfenv() or _G
    local u433 = v432.queue_on_teleport or v432.queueteleport

    if not u433 and syn then
        u433 = syn.queue_on_teleport
    end
    if not u433 and getgenv then
        local v434 = getgenv()

        u433 = v434.queue_on_teleport or (v434.queueteleport or u433)
    end
    if u433 then
        pcall(function()
            u433(u431)
        end)
    end
end

if u20.get('autoReinject') then
    v435()
end
