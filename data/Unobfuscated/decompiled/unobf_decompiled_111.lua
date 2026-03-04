
warn('Anti afk running')
game:GetService('Players').LocalPlayer.Idled:connect(function()
    warn('Anti afk ran')
    game:GetService('VirtualUser'):CaptureController()
    game:GetService('VirtualUser'):ClickButton2(Vector2.new())
end)

local u1 = {}
local v2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Marco8642/science/main/ui%20libs2', true))()
local v3 = v2:CreateWindow({
    text = 'Fishing Simulator',
})

v3:AddLabel('      Select Fishing Method', function(_) end)
v3:AddDropdown({
    'Method 1',
    'Method 2',
}, function(p4)
    getfenv().fmethod = p4
end)
v3:AddToggle('Auto Fish', function(p5)
    getfenv().fish = p5 and true or false

    if getfenv().fmethod == 'Method 1' then
        local v6, v7, v8 = pairs(getgc(true))

        while true do
            local v9

            v8, v9 = v6(v7, v8)

            if v8 == nil then
                break
            end
            if type(v9) == 'table' and rawget(v9, 'fishIsHooked') ~= nil then
                setreadonly(v9, getfenv().fish)
            end
        end

        wait()

        local function v10() end

        if npccast == nil then
            npccast = require(game:GetService('ReplicatedStorage').Shared.DecoyUtility).castNPC
        end

        local v11, v12, v13 = pairs(require(game:GetService('ReplicatedStorage').Shared.DecoyUtility))

        while true do
            local v14

            v13, v14 = v11(v12, v13)

            if v13 == nil then
                break
            end

            print(v13, v14)
        end

        if getfenv().fish then
            warn(rawset(require(game:GetService('ReplicatedStorage').Shared.DecoyUtility), 'castNPC', v10))
        elseif getfenv().fish == false then
            print(rawset(require(game:GetService('ReplicatedStorage').Shared.DecoyUtility), 'castNPC', npccast))
        end

        loadstring(game:HttpGet('https://pastebin.com/raw/wdVwz2Cd', true))()
    end

    wait()

    while true do
        if not getfenv().fish then
            return
        end

        task.wait()

        local _Character = game.Players.LocalPlayer.Character

        if not _Character:FindFirstChildOfClass('Tool') or _Character:FindFirstChildOfClass('Tool') and _Character:FindFirstChildOfClass('Tool'):GetAttribute('type') ~= 'Rods' then
            local _UserId = game.Players.LocalPlayer.UserId
            local v17, v18, v19 = pairs(game:GetService('ReplicatedStorage').ToolsCache[_UserId]:GetChildren())

            while true do
                local v20

                v19, v20 = v17(v18, v19)

                if v19 == nil then
                    break
                end
                if v20:GetAttribute('type') == 'Rods' then
                    rod = v20
                end
            end

            game:GetService('ReplicatedStorage').CloudFrameShared.DataStreams.EquipTool:InvokeServer(rod)
        end
        if getfenv().fmethod ~= 'Method 1' then
            break
        end
        if not _Character:FindFirstChildOfClass('Tool') or _Character:FindFirstChildOfClass('Tool') and _Character:FindFirstChildOfClass('Tool'):GetAttribute('type') ~= 'Rods' then
            local _UserId2 = game.Players.LocalPlayer.UserId
            local v22, v23, v24 = pairs(game:GetService('ReplicatedStorage').ToolsCache[_UserId2]:GetChildren())

            while true do
                local v25

                v24, v25 = v22(v23, v24)

                if v24 == nil then
                    break
                end
                if v25:GetAttribute('type') == 'Rods' then
                    rod = v25
                end
            end

            game:GetService('ReplicatedStorage').CloudFrameShared.DataStreams.EquipTool:InvokeServer(rod)
            wait(1)
            loadstring(game:HttpGet('https://pastebin.com/raw/wdVwz2Cd', true))()
            wait(0.5)
        end

        u1 = {}

        game:GetService('ReplicatedStorage'):WaitForChild('CloudFrameShared'):WaitForChild('DataStreams'):WaitForChild('CastFishingLine'):FireServer()
        task.wait()
        task.spawn(function()
            game:GetService('ReplicatedStorage'):WaitForChild('CloudFrameShared'):WaitForChild('DataStreams'):WaitForChild('FishBiting'):InvokeServer()
        end)
        task.wait(1.9)
        game:GetService('ReplicatedStorage'):WaitForChild('CloudFrameShared'):WaitForChild('DataStreams'):WaitForChild('FishCaught'):FireServer()
    end

    if getfenv().fmethod ~= 'Method 2' then
    else
    end

    task.wait()

    if game.Players.LocalPlayer.Character:FindFirstChildOfClass('Tool').Bobber.RopeConstraint.Length < 1 then
        local _ = game.Players.LocalPlayer.Character
        local _Camera = workspace.Camera

        game:GetService('VirtualInputManager'):SendMouseButtonEvent(_Camera.ViewportSize.X / 2, _Camera.ViewportSize.Y / 2, 0, true, game, 1)
        game:GetService('VirtualInputManager'):SendMouseButtonEvent(_Camera.ViewportSize.X / 2, _Camera.ViewportSize.Y / 2, 0, false, game, 1)
        warn('test')
        wait(0.5)
    end
    if game.Players.LocalPlayer.Character:FindFirstChildOfClass('Tool').Bobber.RopeConstraint.Length <= 1 then
    else
    end

    task.wait(1)

    repeat
        task.wait()
    until #game:GetService('Players').LocalPlayer.PlayerGui.FishBubbles:GetChildren() > 1 or game.Players.LocalPlayer.Character:FindFirstChildOfClass('Tool').Bobber.RopeConstraint.Length < 1

    warn('done')

    local _Camera2 = workspace.Camera

    game:GetService('VirtualInputManager'):SendMouseButtonEvent(_Camera2.ViewportSize.X / 2, _Camera2.ViewportSize.Y / 2, 0, true, game, 1)
    game:GetService('VirtualInputManager'):SendMouseButtonEvent(_Camera2.ViewportSize.X / 2, _Camera2.ViewportSize.Y / 2, 0, false, game, 1)
    print(test)

    repeat
        task.wait()

        local _Camera3 = workspace.Camera

        game:GetService('VirtualInputManager'):SendMouseButtonEvent(_Camera3.ViewportSize.X / 2, _Camera3.ViewportSize.Y / 2, 0, true, game, 1)
        game:GetService('VirtualInputManager'):SendMouseButtonEvent(_Camera3.ViewportSize.X / 2, _Camera3.ViewportSize.Y / 2, 0, false, game, 1)
        wait(0.1)
    until game:GetService('Players').LocalPlayer.PlayerGui.Interface.Fishing.FishingMeter.Visible or game.Players.LocalPlayer.Character:FindFirstChildOfClass('Tool').Bobber.RopeConstraint.Length < 1

    task.wait()

    if game:GetService('Players').LocalPlayer.PlayerGui.Interface.Fishing.FishingMeter.Mover.Rotation < -18 and game:GetService('Players').LocalPlayer.PlayerGui.Interface.Fishing.FishingMeter.Visible then
        local _Camera4 = workspace.Camera

        game:GetService('VirtualInputManager'):SendMouseButtonEvent(_Camera4.ViewportSize.X / 2, _Camera4.ViewportSize.Y / 2, 0, true, game, 1)
        game:GetService('VirtualInputManager'):SendMouseButtonEvent(_Camera4.ViewportSize.X / 2, _Camera4.ViewportSize.Y / 2, 0, false, game, 1)
    end
    if game:GetService('Players').LocalPlayer.PlayerGui.Interface.Fishing.FishingMeter.Visible == false or game.Players.LocalPlayer.Character:FindFirstChildOfClass('Tool').Bobber.RopeConstraint.Length < 1 then
    else
    end
end)
v3:AddToggle('Auto Collect Chests', function(p30)
    getfenv().chests = p30 and true or false

    while getfenv().chests do
        task.wait()
        pcall(function()
            local v31, v32, v33 = pairs(workspace:GetDescendants())

            while true do
                local v34

                v33, v34 = v31(v32, v33)

                if v33 == nil then
                    break
                end
                if v34.ClassName == 'ProximityPrompt' and v34.Parent.Name == 'HumanoidRootPart' and (not v34.Parent.Parent:GetAttribute('OpenParticlesType') and (v34.Enabled and (v34.ActionText == 'Open' and getfenv().chests))) then
                    tick()

                    repeat
                        task.wait()

                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v34.Parent.CFrame

                        fireproximityprompt(v34)
                    until v34.Enabled == false or (getfenv().chests == false or tick() - time > 5)
                end
            end
        end)
    end
end)
v3:AddButton('Collect Chests[Server Hop]', function()
    local v35, v36, v37 = pairs(workspace:GetDescendants())
    local u38

    v37, u38 = v35(v36, v37)

    if v37 ~= nil then
        if u38.ClassName == 'ProximityPrompt' and (u38.Parent ~= nil and u38.Parent.Name == 'HumanoidRootPart') and (not u38.Parent.Parent:GetAttribute('OpenParticlesType') and (u38.Enabled and u38.ActionText == 'Open')) then
            local v39 = tick()

            repeat
                task.wait()

                local _, _ = pcall(function()
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = u38.Parent.CFrame

                    fireproximityprompt(u38)
                end)
            until u38.Enabled == false or tick() - v39 > 1.5
        end
    end

    queueonteleport(game:HttpGet('https://raw.githubusercontent.com/Marco8642/science/refs/heads/main/fishing%20server%20hop', true))

    _G.playercount = 10
    placeId = game.PlaceId

    local v40 = nil
    local v41 = nil

    while true do
        local v42 = game:GetService('HttpService'):JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. placeId .. '/servers/Public?sortOrder=Asc&limit=100' .. (v40 and '&cursor=' .. v40 or '')))
        local v43, v44, v45 = pairs(v42.data)
        local v46

        v45, v46 = v43(v44, v45)

        if v45 ~= nil then
            if v46.playing < _G.playercount then
                v41 = v46.id

                print(v46.playing)
            end
        end

        v40 = v42.nextPageCursor

        if not v40 or v41 ~= nil then
            game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId, v41, game.Players.LocalPlayer)

            return
        end
    end
end)
v3:AddToggle('Auto Farm Mobs', function(p47)
    _G.test = p47 and true or false

    while _G.test do
        task.wait()
        pcall(function()
            local _UserId3 = game.Players.LocalPlayer.UserId
            local v49, v50, v51 = pairs(game:GetService('ReplicatedStorage').ToolsCache[_UserId3]:GetChildren())

            while true do
                local v52

                v51, v52 = v49(v50, v51)

                if v51 == nil then
                    break
                end
                if v52:GetAttribute('type') == 'Spears' then
                    spear = v52.Name
                end
            end

            local v53, v54, v55 = pairs(workspace:GetChildren())

            while true do
                local v56

                v55, v56 = v53(v54, v55)

                if v55 == nil then
                    break
                end
                if v56.ClassName == 'Model' and (v56:FindFirstChild('Hitbox') and _G.test) then
                    repeat
                        wait()

                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v56.PrimaryPart.CFrame * CFrame.new(0, 0, 20)

                        game:GetService('ReplicatedStorage').CloudFrameShared.DataStreams.SpearThrown:FireServer(spear, v56.PrimaryPart.CFrame, v56.PrimaryPart.Position, tonumber('1696341607.0' .. math.random(100000, 1000000)))
                        game:GetService('ReplicatedStorage').CloudFrameShared.DataStreams.MonsterHit:FireServer(v56, spear, true)
                        task.wait(2)
                    until v56.Health.Value == 0 or (_G.test == false or v56.Parent == nil)
                end
            end
        end)
    end
end)
v3:AddToggle('Auto Sell Creature Drops', function(p57)
    getfenv().selldrop = p57 and true or false

    local function u64(p58)
        local v59, v60, v61 = pairs(game:GetService('ReplicatedStorage').Assets.SeaCreatureDrops:GetChildren())
        local v62 = nil

        while true do
            local v63

            v61, v63 = v59(v60, v61)

            if v61 == nil then
                break
            end
            if v63.Name == p58 then
                v62 = v63
            end
        end

        return v62
    end

    while getfenv().selldrop do
        task.wait()
        pcall(function()
            local _Container = game:GetService('Players').LocalPlayer.PlayerGui.Interface.Inventory.Inventory.Frame.Backpack.List.Container
            local v66, v67, v68 = pairs(_Container:GetDescendants())

            while true do
                local v69

                v68, v69 = v66(v67, v68)

                if v68 == nil then
                    break
                end
                if v69:IsA('Tool') and u64(v69.Name) then
                    game:GetService('ReplicatedStorage').CloudFrameShared.DataStreams.processGameItemSold:InvokeServer('SellAll', 'Fish', v69.Parent.Parent.Parent.Parent.Parent.Name)
                end
            end
        end)
    end
end)
v3:AddToggle('Auto Sell [None Mutated]', function(p70)
    getfenv().sellthem = p70 and true or false

    while getfenv().sellthem do
        task.wait()

        local _Container2 = game:GetService('Players').LocalPlayer.PlayerGui.Interface.Inventory.Inventory.Frame.Backpack.List.Container
        local v72, v73, v74 = pairs(_Container2:GetDescendants())

        while true do
            local v75

            v74, v75 = v72(v73, v74)

            if v74 == nil then
                break
            end
            if v75:GetAttribute('size') ~= nil and v75:GetAttribute('mutation') == nil then
                game:GetService('ReplicatedStorage').CloudFrameShared.DataStreams.processGameItemSold:InvokeServer('SellAll', 'Fish', v75.Parent.Parent.Parent.Parent.Parent.Name)
            end
        end

        local _UserId4 = game.Players.LocalPlayer.UserId
        local v77, v78, v79 = pairs(game:GetService('ReplicatedStorage').ToolsCache[_UserId4]:GetChildren())

        while true do
            local v80

            v79, v80 = v77(v78, v79)

            if v79 == nil then
                break
            end
            if v80:GetAttribute('size') ~= nil and v80:GetAttribute('mutation') == nil then
                game:GetService('ReplicatedStorage').CloudFrameShared.DataStreams.processGameItemSold:InvokeServer('SellAll', 'Fish', v80:GetAttribute('inventoryKey'))
            end
        end
    end
end)
v3:AddToggle('Auto Sell EveryThing', function(p81)
    _G.sell = p81 and true or false

    while _G.sell do
        game:GetService('ReplicatedStorage').CloudFrameShared.DataStreams.processGameItemSold:InvokeServer('SellEverything')
        wait(1)
    end
end)
v3:AddToggle('Auto Collect Loot', function(p82)
    _G.loot = p82 and true or false

    while _G.loot do
        task.wait()
        pcall(function()
            local v83, v84, v85 = pairs(game:GetService('Workspace').DroppedItems:GetChildren())

            while true do
                local v86

                v85, v86 = v83(v84, v85)

                if v85 == nil then
                    break
                end
                if v86.ClassName == 'Model' and (v86.PrimaryPart ~= nil and v86.PrimaryPart.Transparency ~= 1) then
                    repeat
                        task.wait()

                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v86.PrimaryPart.CFrame
                    until v86.Parent == nil or (v86.PrimaryPart == nil or _G.loot == false)
                end
            end
        end)
    end
end)
v3:AddToggle('Anti-Mob Damage', function(p87)
    _G.damage = p87 and true or false

    while _G.damage do
        wait()
        pcall(function()
            local v88, v89, v90 = pairs(workspace:GetChildren())

            while true do
                local v91

                v90, v91 = v88(v89, v90)

                if v90 == nil then
                    break
                end
                if v91.ClassName == 'Model' and v91:FindFirstChild('Hitbox') and v91.Hitbox:FindFirstChild('TouchInterest') then
                    v91.Hitbox:FindFirstChild('TouchInterest'):Destroy()
                    task.wait()
                end
            end
        end)
    end
end)

local v92 = v2:CreateWindow({
    text = 'Auto Sell[wip]',
})

local function u99(p93)
    local v94, v95, v96 = pairs(require(game:GetService('ReplicatedStorage').CloudFrameShared.Rodux.Reducer.gameValues.fishMutations))
    local v97 = 'None'

    while true do
        local v98

        v96, v98 = v94(v95, v96)

        if v96 == nil then
            break
        end
        if type(v98) == 'table' and v98.displayName == p93 or type(v98) == 'table' and v96 == p93 then
            warn('Warn By Function', v96, v98.displayName, p93)

            v97 = v96
        end
    end

    return v97
end
local function u106(p100)
    local v101, v102, v103 = pairs(require(game:GetService('ReplicatedStorage').CloudFrameShared.Rodux.Reducer.gameValues.fishMutations))
    local v104 = nil

    while true do
        local v105

        v103, v105 = v101(v102, v103)

        if v103 == nil then
            break
        end
        if type(v105) == 'table' and string.find(v105.displayName, tostring(p100)) or type(v105) == 'table' and string.find(v103, p100) then
            v104 = v105.displayName

            print(v103, v105, v105.displayName)
        end
    end

    return v104
end

local u107 = {}

v92:AddLabel('      BlackList Mutations', function(_) end)

check = v92:AddBox('Mutation BlackLister', function(p108, p109)
    if p109 then
        u107 = {}
        getfenv().test = tostring(p108.Text)

        local v110, v111, v112 = pairs(getfenv().test:split(','))

        while true do
            local v113

            v112, v113 = v110(v111, v112)

            if v112 == nil then
                break
            end

            table.insert(u107, v113)
        end

        warn(u107)

        local v114, v115, v116 = pairs(u107)

        while true do
            local v117

            v116, v117 = v114(v115, v116)

            if v116 == nil then
                break
            end

            print(v116, v117)
        end
    end

    local v118, v119, v120 = pairs(u107)
    local v121 = 'None,'

    while true do
        local v122

        v120, v122 = v118(v119, v120)

        if v120 == nil then
            break
        end

        local v123 = string.gsub(v122, v122, u106(string.lower(v122)))

        print(v120, v122, v123)

        v121 = v121 .. v123 .. ','
    end

    text1 = string.gsub(v121, 'None,', '')
    check.Text = text1

    print('Blacklisted Mutations:', text1)
    wait()

    local _Container3 = game:GetService('Players').LocalPlayer.PlayerGui.Interface.Inventory.Inventory.Frame.Backpack.List.Container

    text2 = string.lower(text1)
    text1 = string.gsub(text2, ' ', '')
    getfenv().ye = text1

    local v125, v126, v127 = pairs(_Container3:GetChildren())

    while true do
        local v128

        v127, v128 = v125(v126, v127)

        if v127 == nil then
            break
        end
        if v128:IsA('Frame') and not string.find(text1, u99(v128.DraggableComponent.Contents.ItemViewport.Model:FindFirstChildOfClass('Tool'):GetAttribute('mutation'))) then
            warn(u99(v128.DraggableComponent.Contents.ItemViewport.Model:FindFirstChildOfClass('Tool'):GetAttribute('mutation')))
        end
    end
end)
tab1 = {}

local function u136(p129)
    local v130, v131, v132 = pairs(require(game:GetService('ReplicatedStorage').CloudFrameShared.Rodux.Reducer.gameValues.rarity))
    local v133 = nil
    local v134 = nil

    while true do
        local v135

        v132, v135 = v130(v131, v132)

        if v132 == nil then
            break
        end
        if type(v135) == 'table' and string.find(v135.displayName, tostring(p129)) or type(v135) == 'table' and v135.id == p129 then
            v133 = v135.displayName
            v134 = v135.id
        end
    end

    return {v133, v134}
end

v92:AddLabel('      BlackList Rarities', function(_) end)

check1 = v92:AddBox('Rarity BlackLister', function(p137, p138)
    if p138 then
        tab1 = {}
        getfenv().test = tostring(p137.Text)

        local v139, v140, v141 = pairs(getfenv().test:split(','))

        while true do
            local v142

            v141, v142 = v139(v140, v141)

            if v141 == nil then
                break
            end

            table.insert(tab1, v142)
        end

        local v143, v144, v145 = pairs(tab1)

        while true do
            local v146

            v145, v146 = v143(v144, v145)

            if v145 == nil then
                break
            end

            print(v145, v146)
        end
    end

    local v147, v148, v149 = pairs(tab1)
    local v150 = 'None,'

    while true do
        local v151

        v149, v151 = v147(v148, v149)

        if v149 == nil then
            break
        end

        local v152 = string.gsub(v151, v151, tostring(u136(v151)[1]))

        warn(v149, v151, v152)

        v150 = v150 .. v152 .. ','
    end

    text1 = string.gsub(v150, 'None,', '')
    check1.Text = text1

    print('Blacklisted Rarity:', text1)
    wait()

    local _Container4 = game:GetService('Players').LocalPlayer.PlayerGui.Interface.Inventory.Inventory.Frame.Backpack.List.Container

    text2 = text1
    text1 = string.gsub(text2, ' ', '')
    getfenv().ye1 = text1

    warn('stfu', text1)

    local v154, v155, v156 = pairs(_Container4:GetChildren())

    while true do
        local v157

        v156, v157 = v154(v155, v156)

        if v156 == nil then
            break
        end
        if v157:IsA('Frame') and string.find(text1, tostring(u136(require(v157.DraggableComponent.Contents.ItemViewport.Model:FindFirstChildOfClass('Tool').Config).rarity)[1])) then
            warn(u136(require(v157.DraggableComponent.Contents.ItemViewport.Model:FindFirstChildOfClass('Tool').Config).rarity)[1])
            warn(u136(require(v157.DraggableComponent.Contents.ItemViewport.Model:FindFirstChildOfClass('Tool').Config).rarity)[2])
        end
    end
end)

local function u165(p158)
    local v159, v160, v161 = pairs(require(game:GetService('ReplicatedStorage').CloudFrameShared.Rodux.Reducer.gameValues.fishSizes))
    local v162 = nil
    local v163 = nil

    while true do
        local v164

        v161, v164 = v159(v160, v161)

        if v161 == nil then
            break
        end
        if type(v164) == 'table' and string.find(v164.displayName, tostring(p158)) or type(v164) == 'table' and v164.id == p158 then
            v163 = v164.id
            v162 = v164.displayName
        end
    end

    return {v162, v163}
end

local u166 = {}

v92:AddLabel('      BlackList Sizes', function(_) end)

check2 = v92:AddBox('Size BlackLister', function(p167, p168)
    if p168 then
        tab2 = {}
        getfenv().test = tostring(p167.Text)

        local v169, v170, v171 = pairs(getfenv().test:split(','))

        while true do
            local v172

            v171, v172 = v169(v170, v171)

            if v171 == nil then
                break
            end

            table.insert(tab2, v172)
        end

        local v173, v174, v175 = pairs(tab2)

        while true do
            local v176

            v175, v176 = v173(v174, v175)

            if v175 == nil then
                break
            end

            print(v175, v176)
        end
    end

    local v177, v178, v179 = pairs(tab2)
    local v180 = 'None,'

    while true do
        local v181

        v179, v181 = v177(v178, v179)

        if v179 == nil then
            break
        end

        local v182 = string.gsub(v181, v181, tostring(u165(v181)[1]))

        warn(v179, v181, v182)

        v180 = v180 .. v182 .. ','
    end

    text1 = string.gsub(v180, 'None,', '')
    check2.Text = text1

    print('Blacklisted Size:', text1)
    wait()

    local _Container5 = game:GetService('Players').LocalPlayer.PlayerGui.Interface.Inventory.Inventory.Frame.Backpack.List.Container

    text2 = text1
    text1 = string.gsub(text2, ' ', '')
    getfenv().ye2 = text1

    warn(text1)

    local v184, v185, v186 = pairs(_Container5:GetChildren())

    while true do
        local v187

        v186, v187 = v184(v185, v186)

        if v186 == nil then
            break
        end
        if v187:IsA('Frame') and not string.find(text1, tostring(u165(v187.DraggableComponent.Contents.ItemViewport.Model:FindFirstChildOfClass('Tool'):GetAttribute('size'))[1])) then
            warn(u165(v187.DraggableComponent.Contents.ItemViewport.Model:FindFirstChildOfClass('Tool'):GetAttribute('size'))[1])
        end
    end
end)

v92:AddButton('Reset Blacklisters', function()
    u166 = {}
    tab1 = {}
    tab2 = {}
end)
v92:AddToggle('Auto Sell', function(p188)
    getfenv().theUltSeller = p188 and true or false

    while getfenv().theUltSeller do
        task.wait()

        local v194, v195 = pcall(function()
            local _Container6 = game:GetService('Players').LocalPlayer.PlayerGui.Interface.Inventory.Inventory.Frame.Backpack.List.Container
            local v190, v191, v192 = pairs(_Container6:GetChildren())

            while true do
                local v193

                v192, v193 = v190(v191, v192)

                if v192 == nil then
                    break
                end
                if v193:IsA('Frame') and not (string.find(tostring(getfenv().ye2), tostring(u165(v193.DraggableComponent.Contents.ItemViewport.Model:FindFirstChildOfClass('Tool'):GetAttribute('size'))[1])) or (string.find(tostring(getfenv().ye1), tostring(u136(require(v193.DraggableComponent.Contents.ItemViewport.Model:FindFirstChildOfClass('Tool').Config).rarity)[1])) or string.find(tostring(getfenv().ye), tostring(u99(v193.DraggableComponent.Contents.ItemViewport.Model:FindFirstChildOfClass('Tool'):GetAttribute('mutation')))))) then
                    game:GetService('ReplicatedStorage').CloudFrameShared.DataStreams.processGameItemSold:InvokeServer('SellAll', 'Fish', v193.Name)
                    task.wait()
                end
            end
        end)

        if v194 == false then
            print(v194, v195)
        end
    end
end)
v2:CreateWindow({
    text = 'Teleports',
}):AddDropdown((function()
    local v196, v197, v198 = pairs(workspace.Islands:GetChildren())
    local v199 = {
        'None',
    }

    while true do
        local v200

        v198, v200 = v196(v197, v198)

        if v198 == nil then
            break
        end
        if v200:IsA('Model') then
            table.insert(v199, v200.Name)
        end
    end

    return v199
end)(), function(p201)
    if p201 ~= 'None' then
        game.Players.LocalPlayer.Character:PivotTo(workspace.Islands[p201]:FindFirstChild('Model').WorldPivot + Vector3.new(0, 50, 0))
    end
end)
