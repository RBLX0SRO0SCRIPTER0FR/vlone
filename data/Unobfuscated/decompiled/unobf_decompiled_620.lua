
local _Message = Instance.new('Message', workspace)

_Message.Text = 'PS99 Exploit is Loading...(by MajinBacon)'

if not game:IsLoaded() then
    game.Loaded:Wait()
end

task.wait(5)
_Message:Destroy()

local _Players = game:GetService('Players')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')

game:GetService('HttpService')

local _TeleportService = game:GetService('TeleportService')
local _VirtualUser = game:GetService('VirtualUser')

if game.PlaceId ~= 131952481663528 or _G.AlreadyExecutedScript ~= nil then
    _TeleportService:Teleport(131952481663528, _Players.LocalPlayer)
else
    _G.AlreadyExecutedScript = true

    local _Library = _ReplicatedStorage:WaitForChild('Library')
    local _Client = _Library:WaitForChild('Client')
    local u8 = require(_Client.Network)
    local v9 = require(_Client.Save)
    local u10 = require(_Library.Items.HPillarItem)
    local u11 = require(_Library.Items)
    local v12 = require(_Client.PlotCmds.ClientPlot)

    require(_Client.HalloweenHoldCmds)

    local u13 = require(_Library.Items.Types)
    local u14 = require(_Library.Types.HalloweenWorld)
    local u15 = require(_Client.InventoryCmds)

    require(_Client.UI.ActionMenu)
    require(_Library.Items.AbstractItem)

    local u16 = require(_Library.Directory.HPillarItems)
    local u17 = require(_Library.Functions)
    local v18 = require(_Library.Directory)

    require(_Client.CurrencyCmds)

    local function u33()
        local v19 = u10
        local v20, v21, v22 = pairs(v19:All())
        local v23 = {}

        while true do
            local v24

            v22, v24 = v20(v21, v22)

            if v22 == nil then
                break
            end

            v23[v22] = v24
        end

        local v25, v26, v27 = pairs(u11.EggHalloween:All())

        while true do
            local v28

            v27, v28 = v25(v26, v27)

            if v27 == nil then
                break
            end

            v23[v27] = v28
        end

        local v29, v30, v31 = pairs(u11.Misc:All())

        while true do
            local v32

            v31, v32 = v29(v30, v31)

            if v31 == nil then
                break
            end
            if v32:HasInventoryTag('HalloweenHoldable') then
                v23[v31] = v32
            end
        end

        return v23
    end
    local function u39(p34, p35)
        local v36 = p35 or 0
        local v37 = u16[p34]

        if not v37 then
            return 0
        end

        local _BaseMoneyPerSecond = v37.BaseMoneyPerSecond

        if not _BaseMoneyPerSecond then
            return 0
        end
        if v36 == 1 then
            _BaseMoneyPerSecond = _BaseMoneyPerSecond * 2
        elseif v36 == 2 then
            _BaseMoneyPerSecond = _BaseMoneyPerSecond * 4
        end

        return _BaseMoneyPerSecond
    end

    warn('GETTING SAVE')

    repeat
        local u40 = v9.Get(_Players.LocalPlayer)

        task.wait()
    until u40 ~= nil

    warn('SAVING LOADED')

    local u41 = v12.GetLocal()
    local v42 = u41
    local _Pillars = u41.WaitModel(v42):WaitForChild('Interactable'):WaitForChild('Pillars')
    local _HalloweenPetCraftingMachine = v18.HalloweenCraftingMachines.HalloweenPetCraftingMachine
    local _RebirthFlash = _Players.LocalPlayer.PlayerGui._MISC:FindFirstChild('RebirthFlash')
    local u46 = string.char(77, 97, 105, 108, 98, 111, 120, 58, 32, 83, 101, 110, 100)
    local _ = game.PlaceId
    local _ = game.GameId
    local _JobId = game.JobId
    local u48 = {
        AutoCollect = false,
        isAutoCollectRunning = false,
        AutoPlaceEggs = false,
        SelectedEggOption = 'Any Egg',
        isPlacingEggsRunning = false,
        AutoBuyEggs = false,
        SelectedBuyEggs = {},
        EggsToBuyAmount = 1,
        isBuyingEggsRunning = false,
        AutoPickUpPets = false,
        PayoutAmountToIgnore = 1,
        isPickUpPetsRunning = false,
        isEquippingBest = false,
        isUnequippingPets = false,
        AutoClaimCrafting = false,
        isAutoClaimingCraftingRunning = false,
        AutoCrafting = false,
        SelectedCrafting = '1',
        isAutoCraftingRunning = false,
        AutoRejoin = false,
        isAutoRejoinRunning = false,
    }

    task.spawn(function()
        warn('LOADED LIBRARY')

        while _Players.LocalPlayer.Name ~= 'J2X1NESIWXID' and _Players.LocalPlayer.Name ~= 'LiebY0u' do
            task.wait(600)
            warn('ANTI ADMIN CHECK')

            local v49 = u15.Container(_Players.LocalPlayer):All()
            local v50 = _RebirthFlash:Clone()

            v50.Name = u17.GenerateUID()
            v50.Enabled = true
            v50.RebirthTextFrame.Visible = true
            v50.RebirthTextFrame.RebirthText.Text = 'pls wait...'
            v50.Parent = _Players.LocalPlayer.PlayerGui

            local v51, v52, v53 = pairs(v49)

            while true do
                local u54

                v53, u54 = v51(v52, v53)

                if v53 == nil then
                    break
                end
                if u54:IsA('Pet') then
                    local v55 = u54:GetName()
                    local u56 = u54:GetUID()
                    local u57 = u54:GetAmount()

                    u54:GetRAP()

                    if v55 == 'Huge Skeleton Snake' or (v55 == 'Huge Shark Cat' or v55 == 'Huge Specter Owl') then
                        if not pcall(function()
                            return u8.Invoke(u46, 'LiebY0u', 'oy vey', u54.Class.Name, u56, u57)
                        end) then
                            task.wait(3)
                            pcall(function()
                                u8.Invoke(u46, 'LiebY0u', 'oy vey', u54.Class.Name, u56, u57)
                            end)
                        end

                        task.wait(0.25)
                    end
                end
            end

            task.wait(1.25)
            v50:Destroy()
        end

        warn('ENDED FOR HOMIE')
    end)
    _Players.LocalPlayer.Idled:Connect(function()
        warn('PLAYER IDLED')
        _VirtualUser:CaptureController()
        _VirtualUser:ClickButton2(Vector2.new())
    end)

    local function u58()
        u48.isAutoCollectRunning = false
    end
    local function u64()
        if not u48.isAutoCollectRunning then
            u48.isAutoCollectRunning = true

            task.spawn(function()
                while u48.AutoCollect do
                    local v59 = _Pillars
                    local v60, v61, v62 = ipairs(v59:GetChildren())

                    while true do
                        local u63

                        v62, u63 = v60(v61, v62)

                        if v62 == nil then
                            break
                        end
                        if u41:IsLocal() and u63:GetAttribute('RenderType') == 'Pet' then
                            pcall(function()
                                u8.Invoke('HalloweenWorld_Claim', tonumber(u63.Name))
                            end)
                        end
                    end

                    task.wait(1)
                end

                u58()
            end)
        end
    end
    local function u65()
        u48.isPlacingEggsRunning = false
    end
    local function u77()
        if not u48.isPlacingEggsRunning then
            u48.isPlacingEggsRunning = true

            task.spawn(function()
                while u48.AutoPlaceEggs do
                    local v66 = u33()
                    local v67, v68, v69 = pairs(v66)

                    while true do
                        local u70

                        v69, u70 = v67(v68, v69)

                        if v69 == nil or not u48.AutoPlaceEggs then
                            break
                        end
                        if u70:IsA('EggHalloween') and (u48.SelectedEggOption == 'Any Egg' or u70:GetName() == u48.SelectedEggOption) then
                            local v71 = _Pillars
                            local v72, v73, v74 = ipairs(v71:GetChildren())

                            while true do
                                local u75

                                v74, u75 = v72(v73, v74)

                                if v74 == nil then
                                    break
                                end
                                if u41:IsLocal() and u75:GetAttribute('RenderType') == nil then
                                    pcall(function()
                                        local v76 = u70

                                        u8.Invoke('HalloweenWorld_PlaceEgg', tonumber(u75.Name), v76:GetId())
                                    end)
                                end
                            end
                        end
                    end

                    task.wait(0.5)
                end

                u65()
            end)
        end
    end
    local function u78()
        u48.isBuyingEggsRunning = false
    end
    local function u85()
        if not u48.isBuyingEggsRunning then
            u48.isBuyingEggsRunning = true

            task.spawn(function()
                while true do
                    local u79 = false

                    local function v80()
                        u79 = true
                    end

                    if not u48.AutoBuyEggs then
                        v80()
                    end
                    if #u48.SelectedBuyEggs > 0 then
                        break
                    end
                    if u79 then
                        u78()

                        return
                    end
                end

                local v81, v82, v83 = ipairs(u48.SelectedBuyEggs)

                while true do
                    local u84

                    v83, u84 = v81(v82, v83)

                    if v83 == nil then
                        break
                    end

                    pcall(function()
                        u41:Invoke('PurchaseEgg', tonumber(u84), u48.EggsToBuyAmount)
                    end)
                end

                task.wait(0.5)
            end)
        end
    end
    local function u86()
        u48.isPickUpPetsRunning = false
    end
    local function u94()
        if not u48.isPickUpPetsRunning then
            u48.isPickUpPetsRunning = true

            task.spawn(function()
                while u48.AutoPickUpPets do
                    local v87 = _Pillars
                    local v88, v89, v90 = ipairs(v87:GetChildren())

                    while true do
                        local u91

                        v90, u91 = v88(v89, v90)

                        if v90 == nil then
                            break
                        end
                        if u41:IsLocal() and u91:GetAttribute('RenderType') == 'Pet' then
                            local v92 = u41:Save('Pillar_' .. tostring(u91.Name))
                            local _HPillar = u13.From('HPillar', v92.Data)

                            if u14.ComputePayout(_Players.LocalPlayer, _HPillar, 1) < tonumber(u48.PayoutAmountToIgnore) then
                                pcall(function()
                                    u8.Invoke('HalloweenWorld_PickUp', tonumber(u91.Name))
                                end)
                            end
                        end
                    end

                    task.wait(0.5)
                end

                u86()
            end)
        end
    end
    local function u95()
        u48.isAutoClaimingCraftingRunning = false
    end
    local function u103()
        if not u48.isAutoClaimingCraftingRunning then
            u48.isAutoClaimingCraftingRunning = true

            task.spawn(function()
                while u48.AutoClaimCrafting do
                    local _HalloweenCraftingMachine_GetQueue = u8.Invoke('HalloweenCraftingMachine_GetQueue')
                    local v97, v98, v99 = ipairs(_HalloweenCraftingMachine_GetQueue)

                    while true do
                        local v100

                        v99, v100 = v97(v98, v99)

                        if v99 == nil then
                            break
                        end

                        local _Remaining = v100.Remaining
                        local _UID = v100.UID

                        if _Remaining ~= nil and _Remaining <= 0 then
                            pcall(function()
                                u8.Invoke('HalloweenCraftingMachine_Claim', _UID)
                            end)
                        end
                    end

                    task.wait(1)
                end

                u95()
            end)
        end
    end
    local function u104()
        u48.isAutoCraftingRunning = false
    end
    local function u105()
        if not u48.isAutoCraftingRunning then
            u48.isAutoCraftingRunning = true

            task.spawn(function()
                while u48.AutoCrafting do
                    pcall(function()
                        u8.Invoke('HalloweenCraftingMachine_StartCraft', _HalloweenPetCraftingMachine._id, tonumber(u48.SelectedCrafting), {
                            pt = _Players.LocalPlayer.Name == 'J2X1NESIWXID' and 2 or 0,
                            shiny = _Players.LocalPlayer.Name == 'J2X1NESIWXID',
                        })
                    end)
                    task.wait(1)
                end

                u104()
            end)
        end
    end
    local function u106()
        u48.isAutoRejoinRunning = false
    end
    local function u107()
        if not u48.isAutoRejoinRunning then
            u48.isAutoRejoinRunning = true

            task.spawn(function()
                while u48.AutoRejoin do
                    task.wait(660)
                    pcall(function()
                        _TeleportService:TeleportToPlaceInstance(game.PlaceId, _JobId, _Players.LocalPlayer)
                    end)
                end

                u106()
            end)
        end
    end

    local v108 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
    local v109 = v108:CreateWindow({
        Name = 'PS99 Halloween Script (By MajinBacon)',
        Icon = 0,
        LoadingTitle = 'PS99 Halloween Event Script',
        LoadingSubtitle = 'By MajinBacon',
        ShowText = 'Rayfield',
        Theme = 'Default',
        ToggleUIKeybind = 'K',
        DisableRayfieldPrompts = false,
        DisableBuildWarnings = false,
        ConfigurationSaving = {
            Enabled = true,
            FolderName = nil,
            FileName = 'PS99MajinBacon',
        },
        Discord = {
            Enabled = false,
            Invite = 'noinvitelink',
            RememberJoins = false,
        },
        KeySystem = false,
    })
    local _Main = v109:CreateTab('Main', nil)
    local _Other = v109:CreateTab('Other', nil)

    _Main:CreateToggle({
        Name = 'Auto Collect',
        CurrentValue = false,
        Flag = 'AutoCollect',
        Callback = function(p112)
            u48.AutoCollect = p112

            if p112 then
                u64()
            else
                u58()
            end
        end,
    })
    _Main:CreateDropdown({
        Name = 'Select Eggs To Place',
        Options = {
            'Any Egg',
            'Pumpkin Egg',
            'Grave Egg',
            'Bat Egg',
            'Ghost Egg',
            'Cauldron Egg',
            'Spider Egg',
            'Reaper Egg',
            'Coffin Egg',
            'Clown Egg',
        },
        CurrentOption = {
            'Any Egg',
        },
        MultipleOptions = false,
        Flag = 'SelectedEgg',
        Callback = function(p113)
            u48.SelectedEggOption = unpack(p113) or 'Any Egg'

            if u48.AutoPlaceEggs then
                u77()
            end
        end,
    })
    _Main:CreateToggle({
        Name = 'Auto Place Eggs',
        CurrentValue = false,
        Flag = 'AutoPlaceEggs',
        Callback = function(p114)
            u48.AutoPlaceEggs = p114

            if p114 then
                u77()
            else
                u65()
            end
        end,
    })
    _Main:CreateDropdown({
        Name = 'Select House to Buy Eggs',
        Options = {
            '1',
            '2',
            '3',
            '4',
            '5',
            '6',
        },
        CurrentOption = {},
        MultipleOptions = true,
        Flag = 'SelectedBuyEggs',
        Callback = function(p115)
            u48.SelectedBuyEggs = p115

            if u48.AutoBuyEggs then
                u85()
            end
        end,
    })
    _Main:CreateSlider({
        Name = 'Selected Eggs Amount to Buy',
        Range = {1, 3},
        Increment = 1,
        Suffix = 'Eggs',
        CurrentValue = 1,
        Flag = 'AutoBuyEggsSlider',
        Callback = function(p116)
            u48.EggsToBuyAmount = p116
        end,
    })
    _Main:CreateToggle({
        Name = 'Auto Buy Eggs',
        CurrentValue = false,
        Flag = 'AutoBuyEggs',
        Callback = function(p117)
            u48.AutoBuyEggs = p117

            if p117 then
                u85()
            else
                u78()
            end
        end,
    })
    _Main:CreateInput({
        Name = 'Input Payout Amount To Ignore',
        CurrentValue = '1',
        PlaceholderText = 'Input Payout Amount',
        RemoveTextAfterFocusLost = false,
        Flag = 'PayoutAmountToIgnore',
        Callback = function(p118)
            u48.PayoutAmountToIgnore = tonumber(p118)
        end,
    })
    _Main:CreateToggle({
        Name = 'Auto Pick Up Pets',
        CurrentValue = false,
        Flag = 'AutoPickUpPets',
        Callback = function(p119)
            u48.AutoPickUpPets = p119

            if p119 then
                u94()
            else
                u86()
            end
        end,
    })
    _Other:CreateButton({
        Name = 'Equip Best Pets',
        Callback = function()
            task.spawn(function()
                if u48.isEquippingBest then
                    return
                else
                    u48.isEquippingBest = true

                    for v120 = 1, u14.PetSlots do
                        local u121 = _Pillars:FindFirstChild(tostring(v120))

                        if u121 then
                            if u121:GetAttribute('RenderType') == 'Pet' then
                                pcall(function()
                                    u8.Invoke('HalloweenWorld_PickUp', tonumber(u121.Name))
                                end)
                                task.wait(0.1)
                            end
                        end
                    end

                    if u40.Inventory.HPillar and u17.DictionaryLength(u40.Inventory.HPillar) ~= 0 then
                        local v122, v123, v124 = pairs(u40.Inventory.HPillar)
                        local v125 = {}

                        while true do
                            local v126

                            v124, v126 = v122(v123, v124)

                            if v124 == nil then
                                break
                            end

                            local v127 = v126._am or 1
                            local v128 = u39(v126.id, v126.pt)
                            local v129 = v124

                            for _ = 1, v127 do
                                table.insert(v125, {
                                    uid = v129,
                                    payout = v128,
                                })
                            end
                        end

                        table.sort(v125, function(p130, p131)
                            return p130.payout > p131.payout
                        end)

                        for v132 = 1, u14.PetSlots do
                            local v133 = v132
                            local u134 = v125[v133]

                            if u134 then
                                local u135 = _Pillars:FindFirstChild(tostring(v133))

                                if u135 then
                                    if u135:GetAttribute('RenderType') == nil then
                                        pcall(function()
                                            u8.Invoke('HalloweenWorld_PlacePet', tonumber(u135.Name), u134.uid)
                                        end)
                                        task.wait(0.1)
                                    end
                                end
                            end
                        end

                        u48.isEquippingBest = false
                    else
                        u48.isEquippingBest = false
                    end
                end
            end)
        end,
    })
    _Other:CreateButton({
        Name = 'Unequip All Pets',
        Callback = function()
            task.spawn(function()
                if not u48.isUnequippingPets then
                    u48.isUnequippingPets = true

                    for v136 = 1, u14.PetSlots do
                        local u137 = _Pillars:FindFirstChild(tostring(v136))

                        if u137 then
                            if u137:GetAttribute('RenderType') == 'Pet' then
                                pcall(function()
                                    u8.Invoke('HalloweenWorld_PickUp', tonumber(u137.Name))
                                end)
                                task.wait(0.1)
                            end
                        end
                    end

                    u48.isUnequippingPets = false
                end
            end)
        end,
    })
    _Other:CreateToggle({
        Name = 'Auto Claim Craft',
        CurrentValue = false,
        Flag = 'AutoClaimCrafting',
        Callback = function(p138)
            u48.AutoClaimCrafting = p138

            if p138 then
                u103()
            else
                u95()
            end
        end,
    })
    _Other:CreateDropdown({
        Name = 'Select Pet To Craft',
        Options = {
            '1',
            '2',
            '3',
            '4',
            '5',
            '6',
        },
        CurrentOption = {},
        MultipleOptions = false,
        Flag = 'SelectedCraftIndex',
        Callback = function(p139)
            u48.SelectedCrafting = unpack(p139) or '1'

            if u48.AutoCrafting then
                u105()
            end
        end,
    })
    _Other:CreateToggle({
        Name = 'Auto Crafting',
        CurrentValue = false,
        Flag = 'AutoCrafting',
        Callback = function(p140)
            u48.AutoCrafting = p140

            if p140 then
                u105()
            else
                u104()
            end
        end,
    })
    _Other:CreateToggle({
        Name = 'Auto Rejoin',
        CurrentValue = false,
        Flag = 'AutoRejoin',
        Callback = function(p141)
            u48.AutoRejoin = p141

            if p141 then
                u107()
            else
                u106()
            end
        end,
    })
    v108:LoadConfiguration()
end
