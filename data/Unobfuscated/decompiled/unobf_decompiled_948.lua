
local _EnchantedHubByIblameaabis = loadstring(game:HttpGet('https://raw.githubusercontent.com/memejames/elerium-v2-ui-library//main/Library', true))():AddWindow('Enchanted Hub | By Iblameaabis', {
    main_color = Color3.fromRGB(41, 74, 122),
    min_size = Vector2.new(510, 346),
    can_resize = false,
})
local _Yappings = _EnchantedHubByIblameaabis:AddTab('Yappings')

_Yappings:Show()
_Yappings:AddLabel('You Have Executed Enchanted Hub! ')
_Yappings:AddLabel('Thanks for Executing the script!')
_Yappings:AddLabel('Since you Executed the script')
_Yappings:AddLabel("I'll get yall some Cookies and Tea")
_Yappings:AddLabel('Make sure to give us some suggestions for Tabs / Functions!')
_Yappings:AddLabel('Anyways bye and enjoy the script!')

local _Farming = _EnchantedHubByIblameaabis:AddTab('Farming')

_Farming:Show()

local _FastPunch = _Farming:AddSwitch('Fast Punch', function(p4)
    local _LocalPlayer = game.Players.LocalPlayer
    local _Punch = _LocalPlayer.Backpack:FindFirstChild('Punch')
    local v7 = game.Workspace:FindFirstChild(_LocalPlayer.Name)
    local v8

    if v7 then
        v8 = v7:FindFirstChild('Punch')
    else
        v8 = nil
    end
    if p4 then
        if _Punch and _Punch:FindFirstChild('attackTime') then
            _Punch.attackTime.Value = 0
        elseif v8 and v8:FindFirstChild('attackTime') then
            v8.attackTime.Value = 0
        end
    elseif _Punch and _Punch:FindFirstChild('attackTime') then
        _Punch.attackTime.Value = 0.35
    elseif v8 and v8:FindFirstChild('attackTime') then
        v8.attackTime.Value = 0.35
    end
end)
local v10 = _FastPunch

_FastPunch.Set(v10, false)

local _AutoPunch = _Farming:AddSwitch('Auto Punch', function(p11)
    if p11 then
        local _LocalPlayer2 = game.Players.LocalPlayer
        local _Name = _LocalPlayer2.Name
        local v14 = _LocalPlayer2.Backpack:FindFirstChild('Punch') or game.Workspace:FindFirstChild(_Name):FindFirstChild('Punch')

        _G.punchanim = true

        while _G.punchanim do
            if v14 then
                if v14.Parent ~= game.Workspace:FindFirstChild(_Name) then
                    v14.Parent = game.Workspace:FindFirstChild(_Name)
                end

                v14:Activate()
                wait()
            else
                warn('Punch tool not found')

                _G.punchanim = false
            end
        end
    else
        _G.punchanim = false
    end
end)
local v16 = _AutoPunch

_AutoPunch.Set(v16, false)
_Farming:AddSwitch('Auto Punch / Fast Punch', function(p17)
    _FastPunch:Set(p17)
    _AutoPunch:Set(p17)
end):Set(false)
_Farming:AddSwitch('Auto Strength', function(p18)
    isAutoStrength = p18

    local _LocalPlayer3 = game.Players.LocalPlayer
    local _Backpack = _LocalPlayer3:FindFirstChild('Backpack')

    while isAutoStrength do
        wait(0.1)

        local v21 = _Backpack and _Backpack:FindFirstChild('Weight')

        if v21 then
            _LocalPlayer3.Character.Humanoid:EquipTool(v21)
        end

        game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack({
            'rep',
        }))
    end

    if not isAutoStrength then
        local _Tool = _LocalPlayer3.Character:FindFirstChildOfClass('Tool')

        if _Tool and _Tool.Name == 'Weight' then
            _Tool.Parent = _Backpack
        end
    end
end):Set(false)
_Farming:AddSwitch('Auto Pushups', function(p23)
    isAutoPushups = p23

    local _LocalPlayer4 = game.Players.LocalPlayer
    local _Backpack2 = _LocalPlayer4:FindFirstChild('Backpack')

    while isAutoPushups do
        wait(0.1)

        local v26 = _Backpack2 and _Backpack2:FindFirstChild('Pushups')

        if v26 then
            _LocalPlayer4.Character.Humanoid:EquipTool(v26)
        end

        game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack({
            'rep',
        }))
    end

    if not isAutoPushups then
        local _Tool2 = _LocalPlayer4.Character:FindFirstChildOfClass('Tool')

        if _Tool2 and _Tool2.Name == 'Pushups' then
            _Tool2.Parent = _Backpack2
        end
    end
end):Set(false)
_Farming:AddSwitch('Auto Situps', function(p28)
    isAutoSitups = p28

    local _LocalPlayer5 = game.Players.LocalPlayer
    local _Backpack3 = _LocalPlayer5:FindFirstChild('Backpack')

    while isAutoSitups do
        wait(0.001)

        local v31 = _Backpack3 and _Backpack3:FindFirstChild('Situps')

        if v31 then
            _LocalPlayer5.Character.Humanoid:EquipTool(v31)
        end

        game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack({
            'rep',
        }))
    end

    if not isAutoSitups then
        local _Tool3 = _LocalPlayer5.Character:FindFirstChildOfClass('Tool')

        if _Tool3 and _Tool3.Name == 'Situps' then
            _Tool3.Parent = _Backpack3
        end
    end
end):Set(false)
_Farming:AddSwitch('Auto Handstands', function(p33)
    isAutoHandstands = p33

    local _LocalPlayer6 = game.Players.LocalPlayer
    local _Backpack4 = _LocalPlayer6:FindFirstChild('Backpack')

    while isAutoHandstands do
        wait(0.1)

        local v36 = _Backpack4 and _Backpack4:FindFirstChild('Handstands')

        if v36 then
            _LocalPlayer6.Character.Humanoid:EquipTool(v36)
        end

        game:GetService('Players').LocalPlayer.muscleEvent:FireServer(unpack({
            'rep',
        }))
    end

    if not isAutoHandstands then
        local _Tool4 = _LocalPlayer6.Character:FindFirstChildOfClass('Tool')

        if _Tool4 and _Tool4.Name == 'Handstands' then
            _Tool4.Parent = _Backpack4
        end
    end
end):Set(false)

local _Killing = _EnchantedHubByIblameaabis:AddTab('Killing')

_Killing:Show()
_Killing:AddLabel('I know this tab is pretty empty')
_Killing:AddLabel('So if you want anything added to this tab')
_Killing:AddLabel('Go to the discord server to the suggestions channel!')

local u39 = {}
local u40 = false

local function u45(p41)
    local _LocalPlayer7 = game.Players.LocalPlayer
    local _Backpack5 = _LocalPlayer7:FindFirstChild('Backpack')
    local v44 = _Backpack5 and _Backpack5:FindFirstChild(p41)

    if v44 then
        _LocalPlayer7.Character.Humanoid:EquipTool(v44)
    end
end
local function u55()
    local _LocalPlayer8 = game.Players.LocalPlayer
    local u47 = _LocalPlayer8.Character or _LocalPlayer8.CharacterAdded:Wait()
    local _HumanoidRootPart = u47:WaitForChild('HumanoidRootPart')

    u45('Punch')

    while u40 do
        local v49, v50, v51 = ipairs(game.Players:GetPlayers())

        while true do
            local u52

            v51, u52 = v49(v50, v51)

            if v51 == nil then
                break
            end
            if u52 ~= _LocalPlayer8 and not table.find(u39, u52.Name) then
                pcall(function()
                    local _Character = u52.Character

                    if _Character then
                        _Character = u52.Character:FindFirstChild('HumanoidRootPart')
                    end
                    if _Character then
                        _Character.Size = Vector3.new(20, 20, 20)
                        _Character.Transparency = 1
                        _Character.Color = Color3.new(1, 0, 0)
                        _Character.Material = Enum.Material.Neon
                        _Character.CanCollide = false
                        _Character.CFrame = CFrame.new(1955.3785, 1.7816, 6170.521)

                        local _Punch2 = u47:FindFirstChild('Punch')

                        if _Punch2 then
                            _Punch2:Activate()
                        end
                    end
                end)
            end
        end

        _HumanoidRootPart.CFrame = CFrame.new(1953.2662, 1.7816, 6186.1226)

        wait(0.01)
    end
end
local function v58()
    local _LocalPlayer9 = game.Players.LocalPlayer

    _LocalPlayer9.CharacterAdded:Connect(function()
        wait(0.5)

        if u40 then
            local _Character2 = _LocalPlayer9.Character

            if _Character2 then
                _Character2 = _Character2:WaitForChild('HumanoidRootPart')
            end

            _Character2.CFrame = CFrame.new(1953.2662, 1.7816, 6186.1226)

            u45('Punch')
            spawn(u55)
        end
    end)
end

_Killing:AddSwitch('Auto Kill Everyone', function(p59)
    u40 = p59

    if u40 then
        spawn(u55)
        print('Auto Kill On')
    else
        print('Auto Kill Off')
    end
end):Set(false)

local _WhitelistPlayers = _Killing:AddDropdown('Whitelist Players', function(p60)
    if table.find(u39, p60) then
        local v61, v62, v63 = ipairs(u39)

        while true do
            local v64

            v63, v64 = v61(v62, v63)

            if v63 == nil then
                break
            end
            if v64 == p60 then
                table.remove(u39, v63)

                break
            end
        end
    else
        table.insert(u39, p60)
    end

    print('Updated Whitelist:', u39)
end)
local v66, v67, v68 = ipairs(game.Players:GetPlayers())

while true do
    local v69

    v68, v69 = v66(v67, v68)

    if v68 == nil then
        break
    end
    if v69.Name ~= game.Players.LocalPlayer.Name then
        _WhitelistPlayers:Add(v69.Name)
    end
end

game.Players.PlayerAdded:Connect(function(p70)
    if p70.Name ~= game.Players.LocalPlayer.Name then
        _WhitelistPlayers:Add(p70.Name)
    end
end)
game.Players.PlayerRemoving:Connect(function(p71)
    if p71.Name ~= game.Players.LocalPlayer.Name then
        _WhitelistPlayers:Remove(p71.Name)
    end
end)
v58()

local _Rocks = _EnchantedHubByIblameaabis:AddTab('Rocks')

_Rocks:Show()
_Rocks:AddSwitch('Ancient Jungle Rock', function(p73)
    if p73 then
        local _LocalPlayer10 = game.Players.LocalPlayer
        local _LeftHand = (_LocalPlayer10.Character or _LocalPlayer10.CharacterAdded:Wait()):WaitForChild('LeftHand')
        local _Rock = game.Workspace.machinesFolder:FindFirstChild('Ancient Jungle Rock'):FindFirstChild('Rock')

        _G.jungleautorock = true

        while _G.jungleautorock do
            if _Rock then
                _Rock.Size = Vector3.new(2, 1, 1)
                _Rock.Transparency = 1

                local v77, v78, v79 = pairs(_Rock.rockGui:GetChildren())

                while true do
                    local v80

                    v79, v80 = v77(v78, v79)

                    if v79 == nil then
                        break
                    end

                    v80.Visible = false
                end

                _Rock.CanCollide = false

                if _Rock:FindFirstChild('rockEmitter') then
                    _Rock.rockEmitter:Destroy()
                end
                if _Rock:FindFirstChild('hoopParticle') then
                    _Rock.hoopParticle:Destroy()
                end
                if _Rock:FindFirstChild('lavaParticle') then
                    _Rock.lavaParticle:Destroy()
                end

                _Rock.CFrame = _LeftHand.CFrame
            else
                warn('Rock not found.')
            end

            wait()
        end
    else
        local v86, _ = pcall(function()
            local _Rock2 = game.Workspace.machinesFolder:FindFirstChild('Ancient Jungle Rock'):FindFirstChild('Rock')

            _G.jungleautorock = false

            if _Rock2 then
                local v82, v83, v84 = pairs(_Rock2.rockGui:GetChildren())

                while true do
                    local v85

                    v84, v85 = v82(v83, v84)

                    if v84 == nil then
                        break
                    end

                    v85.Visible = true
                end

                _Rock2.CanCollide = true
                _Rock2.Transparency = 0
                _Rock2.CFrame = CFrame.new(_Rock2.originalPosition.Value)
                _Rock2.Size = Vector3.new(23.18409538269043, 20.20000648498535, 24.44658088684082)
            else
                warn('Rock not found in Ancient Jungle.')
            end
        end)

        if not v86 then
            warn('Error turning Ancient Jungle Rock off.')
        end
    end
end):Set(false)
_Rocks:AddSwitch('Muscle King Rock', function(p87)
    if p87 then
        local _LocalPlayer11 = game.Players.LocalPlayer
        local _LeftHand2 = (_LocalPlayer11.Character or _LocalPlayer11.CharacterAdded:Wait()):WaitForChild('LeftHand')
        local _Rock3 = game.Workspace.machinesFolder:FindFirstChild('Muscle King Mountain'):FindFirstChild('Rock')

        _G.musclekingautorock = true

        while _G.musclekingautorock do
            if _Rock3 then
                _Rock3.Size = Vector3.new(2, 1, 1)
                _Rock3.Transparency = 1

                local v91, v92, v93 = pairs(_Rock3.rockGui:GetChildren())

                while true do
                    local v94

                    v93, v94 = v91(v92, v93)

                    if v93 == nil then
                        break
                    end

                    v94.Visible = false
                end

                _Rock3.CanCollide = false

                if _Rock3:FindFirstChild('rockEmitter') then
                    _Rock3.rockEmitter:Destroy()
                end
                if _Rock3:FindFirstChild('hoopParticle') then
                    _Rock3.hoopParticle:Destroy()
                end
                if _Rock3:FindFirstChild('lavaParticle') then
                    _Rock3.lavaParticle:Destroy()
                end

                _Rock3.CFrame = _LeftHand2.CFrame
            else
                warn('Rock not found.')
            end

            wait()
        end
    else
        local _, _ = pcall(function()
            local _Rock4 = game.Workspace.machinesFolder:FindFirstChild('Muscle King Mountain'):FindFirstChild('Rock')

            _G.musclekingautorock = false

            if _Rock4 then
                local v96, v97, v98 = pairs(_Rock4.rockGui:GetChildren())

                while true do
                    local v99

                    v98, v99 = v96(v97, v98)

                    if v98 == nil then
                        break
                    end

                    v99.Visible = true
                end

                _Rock4.CanCollide = true
                _Rock4.Transparency = 0
                _Rock4.CFrame = CFrame.new(_Rock4.originalPosition.Value)
                _Rock4.Size = Vector3.new(141.97381591796875, 123.69998931884766, 149.70497131347656)
            else
                warn('Rock not found in Muscle King Mountain.')
            end
        end)
    end
end):Set(false)
_Rocks:AddSwitch('Rock Of Legends', function(p100)
    if p100 then
        local _LocalPlayer12 = game.Players.LocalPlayer
        local _LeftHand3 = (_LocalPlayer12.Character or _LocalPlayer12.CharacterAdded:Wait()):WaitForChild('LeftHand')
        local _Rock5 = game.Workspace.machinesFolder:FindFirstChild('Rock Of Legends'):FindFirstChild('Rock')

        _G.legendsautorock = true

        while _G.legendsautorock do
            if _Rock5 then
                _Rock5.Size = Vector3.new(2, 1, 1)
                _Rock5.Transparency = 1

                local v104, v105, v106 = pairs(_Rock5.rockGui:GetChildren())

                while true do
                    local v107

                    v106, v107 = v104(v105, v106)

                    if v106 == nil then
                        break
                    end

                    v107.Visible = false
                end

                _Rock5.CanCollide = false

                if _Rock5:FindFirstChild('rockEmitter') then
                    _Rock5.rockEmitter:Destroy()
                end
                if _Rock5:FindFirstChild('hoopParticle') then
                    _Rock5.hoopParticle:Destroy()
                end
                if _Rock5:FindFirstChild('lavaParticle') then
                    _Rock5.lavaParticle:Destroy()
                end

                _Rock5.CFrame = _LeftHand3.CFrame
            else
                warn('Rock not found.')
            end

            wait()
        end
    else
        local _, _ = pcall(function()
            local _Rock6 = game.Workspace.machinesFolder:FindFirstChild('Rock Of Legends'):FindFirstChild('Rock')

            _G.legendsautorock = false

            if _Rock6 then
                local v109, v110, v111 = pairs(_Rock6.rockGui:GetChildren())

                while true do
                    local v112

                    v111, v112 = v109(v110, v111)

                    if v111 == nil then
                        break
                    end

                    v112.Visible = true
                end

                _Rock6.CanCollide = true
                _Rock6.Transparency = 0
                _Rock6.CFrame = CFrame.new(_Rock6.originalPosition.Value)
                _Rock6.Size = Vector3.new(106.04995727539063, 92.39998626708984, 111.82489013671875)
            else
                warn('Rock not found.')
            end
        end)
    end
end):Set(false)
_Rocks:AddSwitch('Inferno Rock', function(p113)
    if p113 then
        local _LocalPlayer13 = game.Players.LocalPlayer
        local _LeftHand4 = (_LocalPlayer13.Character or _LocalPlayer13.CharacterAdded:Wait()):WaitForChild('LeftHand')
        local _Rock7 = game.Workspace.machinesFolder:FindFirstChild('Inferno Rock'):FindFirstChild('Rock')

        _G.infernoautorock = true

        while _G.infernoautorock do
            if _Rock7 then
                _Rock7.Size = Vector3.new(2, 1, 1)
                _Rock7.Transparency = 1

                local v117, v118, v119 = pairs(_Rock7.rockGui:GetChildren())

                while true do
                    local v120

                    v119, v120 = v117(v118, v119)

                    if v119 == nil then
                        break
                    end

                    v120.Visible = false
                end

                _Rock7.CanCollide = false

                if _Rock7:FindFirstChild('rockEmitter') then
                    _Rock7.rockEmitter:Destroy()
                end
                if _Rock7:FindFirstChild('hoopParticle') then
                    _Rock7.hoopParticle:Destroy()
                end
                if _Rock7:FindFirstChild('lavaParticle') then
                    _Rock7.lavaParticle:Destroy()
                end

                _Rock7.CFrame = _LeftHand4.CFrame
            else
                warn('Rock not found.')
            end

            wait()
        end
    else
        local _, _ = pcall(function()
            local _Rock8 = game.Workspace.machinesFolder:FindFirstChild('Inferno Rock'):FindFirstChild('Rock')

            _G.infernoautorock = false

            if _Rock8 then
                local v122, v123, v124 = pairs(_Rock8.rockGui:GetChildren())

                while true do
                    local v125

                    v124, v125 = v122(v123, v124)

                    if v124 == nil then
                        break
                    end

                    v125.Visible = true
                end

                _Rock8.CanCollide = true
                _Rock8.Transparency = 0
                _Rock8.CFrame = CFrame.new(_Rock8.originalPosition.Value)
                _Rock8.Size = Vector3.new(80.6851577758789, 70.2999496459961, 85.07884979248047)
            else
                warn('Rock not found in Muscle King Mountain.')
            end
        end)
    end
end):Set(false)
_Rocks:AddSwitch('Mystic Rock', function(p126)
    if p126 then
        local _LocalPlayer14 = game.Players.LocalPlayer
        local _LeftHand5 = (_LocalPlayer14.Character or _LocalPlayer14.CharacterAdded:Wait()):WaitForChild('LeftHand')
        local _Rock9 = game.Workspace.machinesFolder:FindFirstChild('Mystic Rock'):FindFirstChild('Rock')

        _G.mysticautorock = true

        while _G.mysticautorock do
            if _Rock9 then
                _Rock9.Size = Vector3.new(2, 1, 1)
                _Rock9.Transparency = 1

                local v130, v131, v132 = pairs(_Rock9.rockGui:GetChildren())

                while true do
                    local v133

                    v132, v133 = v130(v131, v132)

                    if v132 == nil then
                        break
                    end

                    v133.Visible = false
                end

                _Rock9.CanCollide = false

                if _Rock9:FindFirstChild('rockEmitter') then
                    _Rock9.rockEmitter:Destroy()
                end
                if _Rock9:FindFirstChild('hoopParticle') then
                    _Rock9.hoopParticle:Destroy()
                end
                if _Rock9:FindFirstChild('lavaParticle') then
                    _Rock9.lavaParticle:Destroy()
                end

                _Rock9.CFrame = _LeftHand5.CFrame
            else
                warn('Rock not found.')
            end

            wait()
        end
    else
        local _, _ = pcall(function()
            local _Rock10 = game.Workspace.machinesFolder:FindFirstChild('Mystic Rock'):FindFirstChild('Rock')

            _G.mysticautorock = false

            if _Rock10 then
                local v135, v136, v137 = pairs(_Rock10.rockGui:GetChildren())

                while true do
                    local v138

                    v137, v138 = v135(v136, v137)

                    if v137 == nil then
                        break
                    end

                    v138.Visible = true
                end

                _Rock10.CanCollide = true
                _Rock10.Transparency = 0
                _Rock10.CFrame = CFrame.new(_Rock10.originalPosition.Value)
                _Rock10.Size = Vector3.new(106.04995727539063, 92.39998626708984, 111.82489013671875)
            else
                warn('Rock not found in Muscle King Mountain.')
            end
        end)
    end
end):Set(false)
_Rocks:AddSwitch('Frozen Rock', function(p139)
    local _LocalPlayer15 = game.Players.LocalPlayer
    local _LeftHand6 = (_LocalPlayer15.Character or _LocalPlayer15.CharacterAdded:Wait()):WaitForChild('LeftHand')
    local _Rock11 = game.Workspace.machinesFolder:FindFirstChild('Frozen Rock'):FindFirstChild('Rock')

    if p139 then
        _G.frozenautorock = true

        while _G.frozenautorock do
            if _Rock11 then
                _Rock11.Size = Vector3.new(2, 1, 1)
                _Rock11.Transparency = 1
                _Rock11.CanCollide = false

                local v143, v144, v145 = pairs(_Rock11.rockGui:GetChildren())

                while true do
                    local v146

                    v145, v146 = v143(v144, v145)

                    if v145 == nil then
                        break
                    end

                    v146.Visible = false
                end

                local v147, v148, v149 = ipairs({
                    'rockEmitter',
                    'hoopParticle',
                    'lavaParticle',
                })

                while true do
                    local v150

                    v149, v150 = v147(v148, v149)

                    if v149 == nil then
                        break
                    end
                    if _Rock11:FindFirstChild(v150) then
                        _Rock11[v150]:Destroy()
                    end
                end

                _Rock11.CFrame = _LeftHand6.CFrame
            else
                warn('Frozen Rock not found.')
            end

            wait()
        end
    else
        _G.frozenautorock = false

        pcall(function()
            if _Rock11 then
                local v151, v152, v153 = pairs(_Rock11.rockGui:GetChildren())

                while true do
                    local v154

                    v153, v154 = v151(v152, v153)

                    if v153 == nil then
                        break
                    end

                    v154.Visible = true
                end

                _Rock11.CanCollide = true
                _Rock11.Transparency = 0
                _Rock11.Size = Vector3.new(80.6851577758789, 70.2999496459961, 85.07884979248047)
                _Rock11.CFrame = CFrame.new(_Rock11.originalPosition.Value)
            else
                warn('Frozen Rock not found in Muscle King Mountain.')
            end
        end)
    end
end):Set(false)
_Rocks:AddSwitch('Tiny Rock', function(p155)
    if p155 then
        local _LocalPlayer16 = game.Players.LocalPlayer
        local _LeftHand7 = (_LocalPlayer16.Character or _LocalPlayer16.CharacterAdded:Wait()):WaitForChild('LeftHand')
        local _Rock12 = game.Workspace.machinesFolder:FindFirstChild('Tiny Rock'):FindFirstChild('Rock')

        _G.tinyautorock = true

        while _G.tinyautorock do
            if _Rock12 then
                _Rock12.Size = Vector3.new(2, 1, 1)
                _Rock12.Transparency = 1
                _Rock12.CanCollide = false

                local v159, v160, v161 = pairs(_Rock12.rockGui:GetChildren())

                while true do
                    local v162

                    v161, v162 = v159(v160, v161)

                    if v161 == nil then
                        break
                    end

                    v162.Visible = false
                end

                local v163, v164, v165 = ipairs({
                    'rockEmitter',
                    'hoopParticle',
                    'lavaParticle',
                })

                while true do
                    local v166

                    v165, v166 = v163(v164, v165)

                    if v165 == nil then
                        break
                    end
                    if _Rock12:FindFirstChild(v166) then
                        _Rock12[v166]:Destroy()
                    end
                end

                _Rock12.CFrame = _LeftHand7.CFrame
            else
                warn('Tiny Rock not found.')
            end

            wait()
        end
    else
        _G.tinyautorock = false

        pcall(function()
            local _Rock13 = game.Workspace.machinesFolder:FindFirstChild('Tiny Rock'):FindFirstChild('Rock')

            if _Rock13 then
                local v168, v169, v170 = pairs(_Rock13.rockGui:GetChildren())

                while true do
                    local v171

                    v170, v171 = v168(v169, v170)

                    if v170 == nil then
                        break
                    end

                    v171.Visible = true
                end

                _Rock13.CanCollide = true
                _Rock13.Transparency = 0
                _Rock13.Size = Vector3.new(23.18409538269043, 20.20000648498535, 24.44658088684082)
                _Rock13.CFrame = CFrame.new(_Rock13.originalPosition.Value)
            else
                warn('Tiny Rock not found in Muscle King Mountain.')
            end
        end)
    end
end):Set(false)

local _Pets = _EnchantedHubByIblameaabis:AddTab('Pets')

_Pets:Show()

local u173 = nil
local u174 = false

_Pets:AddSwitch('Auto Hatch', function(p175)
    u174 = p175

    print('Auto Hatch Enabled:', u174)

    while u174 and u173 do
        local v176 = {
            'openCrystal',
            u173,
        }

        game:GetService('ReplicatedStorage').rEvents.openCrystalRemote:InvokeServer(unpack(v176))
        wait(0.1)
    end
end):Set(false)

local _SelectCrystal = _Pets:AddDropdown('Select Crystal', function(p177)
    u173 = p177

    print('Selected Crystal:', u173)
end)
local v179, v180, v181 = ipairs({
    'Blue Crystal',
    'Green Crystal',
    'Mythical Crystal',
    'Frost Crystal',
    'Inferno Crystal',
    'Legends Crystal',
    'Muscle Elite Crystal',
    'Galaxy Oracle Crystal',
    'Jungle Crystal',
})

while true do
    local v182

    v181, v182 = v179(v180, v181)

    if v181 == nil then
        break
    end

    _SelectCrystal:Add(v182)
end

local _Teleport = _EnchantedHubByIblameaabis:AddTab('Teleport')

_Teleport:Show()
_Teleport:AddButton('Tiny Island', function()
    local _LocalPlayer17 = game.Players.LocalPlayer;

    (_LocalPlayer17.Character or _LocalPlayer17.CharacterAdded:Wait()):SetPrimaryPartCFrame(CFrame.new(-39.091819763183594, 5.9991278648376465, 1886.1307373046875))
end)
_Teleport:AddButton('Frost Island', function()
    local _LocalPlayer18 = game.Players.LocalPlayer;

    (_LocalPlayer18.Character or _LocalPlayer18.CharacterAdded:Wait()):SetPrimaryPartCFrame(CFrame.new(-2623.022216796875, 5.84573221206665, -409.0733337402344))
end)
_Teleport:AddButton('Mythical Island', function()
    local _LocalPlayer19 = game.Players.LocalPlayer;

    (_LocalPlayer19.Character or _LocalPlayer19.CharacterAdded:Wait()):SetPrimaryPartCFrame(CFrame.new(2250.778076171875, 5.844851970672607, 1073.2266845703125))
end)
_Teleport:AddButton('Infernal Island', function()
    local _LocalPlayer20 = game.Players.LocalPlayer;

    (_LocalPlayer20.Character or _LocalPlayer20.CharacterAdded:Wait()):SetPrimaryPartCFrame(CFrame.new(-6758.9638671875, 5.845746040344238, -1284.918701171875))
end)
_Teleport:AddButton('Legend Island', function()
    local _LocalPlayer21 = game.Players.LocalPlayer;

    (_LocalPlayer21.Character or _LocalPlayer21.CharacterAdded:Wait()):SetPrimaryPartCFrame(CFrame.new(4603.28173828125, 989.9984130859375, -3897.86572265625))
end)
_Teleport:AddButton('Muscle King', function()
    local _LocalPlayer22 = game.Players.LocalPlayer;

    (_LocalPlayer22.Character or _LocalPlayer22.CharacterAdded:Wait()):SetPrimaryPartCFrame(CFrame.new(-8625.9287109375, 15.695758819580078, -5730.47216796875))
end)
_Teleport:AddButton('Ancient Jungle Island', function()
    local _LocalPlayer23 = game.Players.LocalPlayer;

    (_LocalPlayer23.Character or _LocalPlayer23.CharacterAdded:Wait()):SetPrimaryPartCFrame(CFrame.new(-8642.2529296875, 6.275508880615234, 2380.506591796875))
end)

local _OpStuff = _EnchantedHubByIblameaabis:AddTab('Op Stuff')

_OpStuff:Show()
_OpStuff:AddLabel('Nothing in this tab is fully developed')
_OpStuff:AddLabel('So some of the functions may be buggy')
_OpStuff:AddLabel('If someting doesnt work dm me (MLR TAKEN)')
_OpStuff:AddSwitch('Fast glitch (equip punch for it to work)', function(p192)
    if p192 then
        local _LocalPlayer24 = game.Players.LocalPlayer
        local v194 = _LocalPlayer24.Character or _LocalPlayer24.CharacterAdded:Wait()
        local _LeftHand8 = v194:WaitForChild('LeftHand')

        v194:WaitForChild('RightHand')

        local _Rock14 = game.Workspace.machinesFolder:FindFirstChild('Muscle King Mountain'):FindFirstChild('Rock')

        _G.musclekingautorock = true

        while _G.musclekingautorock do
            game:GetService('Players').LocalPlayer.muscleEvent:FireServer('punch', 'leftHand')
            game:GetService('Players').LocalPlayer.muscleEvent:FireServer('punch', 'rightHand')

            if _Rock14 then
                game:GetService('Players').LocalPlayer.muscleEvent:FireServer('punch', 'Rock')

                _Rock14.Size = Vector3.new(2, 1, 1)
                _Rock14.Transparency = 1
                _Rock14.CanCollide = false

                local v197, v198, v199 = pairs(_Rock14.rockGui:GetChildren())

                while true do
                    local v200

                    v199, v200 = v197(v198, v199)

                    if v199 == nil then
                        break
                    end

                    v200.Visible = false
                end

                local v201, v202, v203 = ipairs({
                    'rockEmitter',
                    'hoopParticle',
                    'lavaParticle',
                })

                while true do
                    local v204

                    v203, v204 = v201(v202, v203)

                    if v203 == nil then
                        break
                    end
                    if _Rock14:FindFirstChild(v204) then
                        _Rock14[v204]:Destroy()
                    end
                end

                _Rock14.CFrame = _LeftHand8.CFrame
            else
                warn('Rock not found.')
            end

            local _SomeOtherObject = game.Workspace:FindFirstChild('SomeOtherObject')

            if _SomeOtherObject then
                game:GetService('Players').LocalPlayer.muscleEvent:FireServer('touch', _SomeOtherObject)
            end

            wait(0.03)
        end
    else
        _G.musclekingautorock = false

        pcall(function()
            local _Rock15 = game.Workspace.machinesFolder:FindFirstChild('Muscle King Mountain'):FindFirstChild('Rock')

            if _Rock15 then
                local v207, v208, v209 = pairs(_Rock15.rockGui:GetChildren())

                while true do
                    local v210

                    v209, v210 = v207(v208, v209)

                    if v209 == nil then
                        break
                    end

                    v210.Visible = true
                end

                _Rock15.CanCollide = true
                _Rock15.Transparency = 0
                _Rock15.CFrame = CFrame.new(_Rock15.originalPosition.Value)
                _Rock15.Size = Vector3.new(141.97381591796875, 123.69998931884766, 149.70497131347656)
            else
                warn('Rock not found in Muscle King Mountain.')
            end
        end)
    end
end):Set(false)
_OpStuff:AddSwitch('Infinite Godmode', function(p211)
    spamEnabled = p211

    if spamEnabled then
        StartSpamming()
    end
end):Set(false)

function StartSpamming()
    while spamEnabled do
        game:GetService('ReplicatedStorage'):WaitForChild('rEvents'):WaitForChild('brawlEvent'):FireServer(unpack({
            'joinBrawl',
        }))
        wait(spamRate)
    end
end

_OpStuff:AddButton('Load Ktm Hub Stat Changer', function()
    local _ScreenGui = Instance.new('ScreenGui')
    local _Frame = Instance.new('Frame')
    local _TextButton = Instance.new('TextButton')
    local _UICorner = Instance.new('UICorner')
    local _UIGradient = Instance.new('UIGradient')

    _ScreenGui.Parent = game:GetService('CoreGui')
    _ScreenGui.Name = 'DeltaSquareUI'
    _Frame.Parent = _ScreenGui
    _Frame.BackgroundColor3 = Color3.new(0, 0, 0)
    _Frame.BackgroundTransparency = 0.5
    _Frame.Size = UDim2.new(0, 300, 0, 300)
    _Frame.Position = UDim2.new(0.5, -150, 0.5, -150)
    _Frame.Active = true
    _Frame.Visible = true
    _UIGradient.Parent = _Frame
    _UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 20, 20)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(50, 50, 50)),
    })

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Parent = _Frame
    _TextLabel.Size = UDim2.new(0, 300, 0, 30)
    _TextLabel.Position = UDim2.new(0, 0, 0, 0)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Text = 'KTM HUB - STAT CHANGER'
    _TextLabel.TextColor3 = Color3.new(1, 1, 1)
    _TextLabel.TextScaled = true
    _TextLabel.TextStrokeTransparency = 0.5
    _TextLabel.Font = Enum.Font.SourceSansBold

    local v218, v219, v220 = ipairs({
        {
            Name = 'Strength',
            Placeholder = 'Change Strength',
        },
        {
            Name = 'Rebirths',
            Placeholder = 'Change Rebirths',
        },
        {
            Name = 'Kills',
            Placeholder = 'Change Kills',
        },
        {
            Name = 'Brawls',
            Placeholder = 'Change Brawls',
        },
    })

    local function u227(p221)
        local v222 = string.upper(p221)
        local v223 = {
            T = 1000000000000,
            B = 1000000000,
            M = 1000000,
            K = 1000,
            Qa = 1000000000000000,
        }
        local v224, v225 = string.match(v222, '^(%d+%.?%d*)([TBMKQa]?)$')
        local v226 = tonumber(v224)

        if v226 and (v225 and v223[v225]) then
            return v226 * v223[v225]
        else
            return v226
        end
    end
    local function u229(p228)
        if p228 >= 1000000000000000 then
            return string.format('%.1fQa', p228 / 1000000000000000)
        elseif p228 >= 1000000000000 then
            return string.format('%.1fT', p228 / 1000000000000)
        elseif p228 >= 1000000000 then
            return string.format('%.1fB', p228 / 1000000000)
        elseif p228 >= 1000000 then
            return string.format('%.1fM', p228 / 1000000)
        elseif p228 >= 1000 then
            return string.format('%.1fK', p228 / 1000)
        else
            return tostring(p228)
        end
    end

    local v230 = {}

    while true do
        local u231

        v220, u231 = v218(v219, v220)

        if v220 == nil then
            break
        end

        local _TextBox = Instance.new('TextBox')

        _TextBox.Parent = _Frame
        _TextBox.Size = UDim2.new(0, 250, 0, 30)
        _TextBox.Position = UDim2.new(0.1, 0, 0.1 + 0.2 * (v220 - 1), 0)
        _TextBox.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
        _TextBox.TextColor3 = Color3.new(1, 1, 1)
        _TextBox.TextScaled = true
        _TextBox.Font = Enum.Font.SourceSans
        _TextBox.Text = ''
        _TextBox.PlaceholderText = u231.Placeholder
        _TextBox.PlaceholderColor3 = Color3.new(0.7, 0.7, 0.7)
        _TextBox.ClearTextOnFocus = false

        local _UIStroke = Instance.new('UIStroke')

        _UIStroke.Parent = _TextBox
        _UIStroke.Color = Color3.new(1, 1, 1)
        _UIStroke.Thickness = 2

        _TextBox.FocusLost:Connect(function(p234)
            if p234 then
                local v235 = u227(_TextBox.Text)

                if v235 then
                    local _leaderstats = game.Players.LocalPlayer:FindFirstChild('leaderstats')

                    if _leaderstats then
                        local v237 = _leaderstats:FindFirstChild(u231.Name)

                        if v237 and v237:IsA('IntValue') then
                            v237.Value = math.floor(v235)
                            _TextBox.Text = u229(v235)
                        end
                    end
                else
                    local _leaderstats2 = game.Players.LocalPlayer:FindFirstChild('leaderstats')

                    if _leaderstats2 then
                        local v239 = _leaderstats2:FindFirstChild(u231.Name)

                        if v239 and v239:IsA('IntValue') then
                            _TextBox.Text = tostring(v239.Value)
                        end
                    end
                end
            end
        end)
        table.insert(v230, _TextBox)
    end

    _UICorner.CornerRadius = UDim.new(0, 15)
    _UICorner.Parent = _Frame
    _TextButton.Parent = _ScreenGui
    _TextButton.Size = UDim2.new(0, 100, 0, 50)
    _TextButton.Position = UDim2.new(1, -120, 0, 20)
    _TextButton.BackgroundColor3 = Color3.new(0, 0, 0)
    _TextButton.BackgroundTransparency = 0.5
    _TextButton.Text = 'Hide UI'
    _TextButton.TextColor3 = Color3.new(1, 1, 1)
    _TextButton.TextScaled = true

    local _UICorner2 = Instance.new('UICorner')

    _UICorner2.CornerRadius = UDim.new(0, 15)
    _UICorner2.Parent = _TextButton

    _TextButton.MouseButton1Click:Connect(function()
        _Frame.Visible = not _Frame.Visible
        _TextButton.Text = _Frame.Visible and 'Hide UI' or 'Show UI'
    end)
end)

local _Misc = _EnchantedHubByIblameaabis:AddTab('Misc')

_Misc:Show()
_Misc:AddSwitch('Anti AFK', function(p242)
    while p242 do
        game:GetService('VirtualUser'):CaptureController()
        game:GetService('VirtualUser'):ClickButton2(Vector2.new())
        wait(60)
    end
end):Set(false)
_Misc:AddSwitch('Night Time', function(p243)
    if p243 then
        game:GetService('Lighting').ClockTime = 0
    else
        game:GetService('Lighting').ClockTime = 14
    end
end):Set(false)
_Misc:AddSwitch('Anti Lag V2', function(p244)
    if p244 then
        local v245, v246, v247 = pairs(game:GetDescendants())

        while true do
            local v248

            v247, v248 = v245(v246, v247)

            if v247 == nil then
                break
            end
            if v248:IsA('Part') or (v248:IsA('MeshPart') or v248:IsA('UnionOperation')) then
                v248.Material = Enum.Material.SmoothPlastic
            end
        end
    end
end):Set(false)
_Misc:AddSwitch('FPS Boost', function(p249)
    if p249 then
        game:GetService('Lighting').GlobalShadows = false
        game:GetService('Lighting').OutdoorAmbient = Color3.new(1, 1, 1)

        local v250, v251, v252 = pairs(game:GetDescendants())

        while true do
            local v253

            v252, v253 = v250(v251, v252)

            if v252 == nil then
                break
            end
            if v253:IsA('BasePart') then
                v253.Material = Enum.Material.Plastic
            end
        end
    end
end):Set(false)
_Misc:AddButton('Infinite Jump', function()
    local _LocalPlayer25 = game.Players.LocalPlayer

    _LocalPlayer25.Character.Humanoid.JumpPower = 50

    game:GetService('UserInputService').JumpRequest:Connect(function()
        _LocalPlayer25.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
    end)
end)
_Misc:AddButton('Reset Character', function()
    local _LocalPlayer26 = game.Players.LocalPlayer

    if _LocalPlayer26 and _LocalPlayer26.Character then
        _LocalPlayer26.Character:BreakJoints()
    end
end)
_Misc:AddButton('Rejoin Server', function()
    game:GetService('TeleportService'):Teleport(game.PlaceId, game.Players.LocalPlayer)
end)
_Misc:AddButton('Server Hop', function()
    local v256 = game:GetService('HttpService'):JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. game.PlaceId .. '/servers/Public?sortOrder=Asc&limit=100'))
    local v257, v258, v259 = pairs(v256.data)

    while true do
        local v260

        v259, v260 = v257(v258, v259)

        if v259 == nil then
            break
        end
        if v260.playing < v260.maxPlayers then
            game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId, v260.id)

            break
        end
    end
end)

local _Credits = _EnchantedHubByIblameaabis:AddTab('Credits')

_Credits:Show()
_Credits:AddLabel('This script was made by IBLAMEAABIS')
_Credits:AddLabel('The Enchanted Hu  HUB Owner is IBLAMEAABIS')
cretitsTab:AddLabel('There are many OP functions in the script, Such As Fast Glitch (It gives faster when your Ping is low')
