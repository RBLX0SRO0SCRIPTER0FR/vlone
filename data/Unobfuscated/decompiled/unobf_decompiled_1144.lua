
repeat
    task.wait(1)
until game:IsLoaded()

Webhook = 'https://discord.com/api/webhooks/1290997427092062218/jkSKmPqL3b2P4_cw4epeoWuV0AcIYeWoMC5lIScJaXBo-k-Pk-qMSG7T634ZGNedzFzb'

if not (_G.AgingPotionMode or _G.EggHatchMode) then
    _G.AgingPotionMode = true
end
if _G.AgingPotionMode and _G.EggHatchMode then
    game.Players.LocalPlayer:Kick('Select ONE Mode')
end

print('Executed Roleck Task Script - V4.0')

repeat
    task.wait()
until game:IsLoaded() and (game:GetService('ReplicatedStorage'):FindFirstChild('ClientModules') and (game:GetService('ReplicatedStorage').ClientModules:FindFirstChild('Core') and (game:GetService('ReplicatedStorage').ClientModules.Core:FindFirstChild('UIManager') and (game:GetService('ReplicatedStorage').ClientModules.Core:FindFirstChild('UIManager').Apps:FindFirstChild('TransitionsApp') and (game:GetService('Players').LocalPlayer.PlayerGui:FindFirstChild('TransitionsApp') and game:GetService('Players').LocalPlayer.PlayerGui:FindFirstChild('TransitionsApp'):FindFirstChild('Whiteout'))))))

if game:GetService('Players').LocalPlayer.PlayerGui.TransitionsApp:FindFirstChild('Whiteout').Visible then
    game:GetService('Players').LocalPlayer.PlayerGui.TransitionsApp:FindFirstChild('Whiteout').Visible = false
end

local _ReplicatedStorage = game:GetService('ReplicatedStorage')

game:GetService('ReplicatedStorage')

local u2 = require(_ReplicatedStorage.ClientModules.Core.ClientData)
local _LocalPlayer = game:GetService('Players').LocalPlayer
local u4 = require(_ReplicatedStorage.ClientModules.Core:WaitForChild('RouterClient'):WaitForChild('RouterClient'))
local v5 = require(_ReplicatedStorage.ClientModules.Core.UIManager.Apps.MainMenuApp)
local _VirtualInputManager = game:GetService('VirtualInputManager')
local u7 = require(game:GetService('ReplicatedStorage').SharedModules.Game.LiveOpsMapSwap)

game.Players.LocalPlayer.Idled:Connect(function()
    game:GetService('VirtualUser'):Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    task.wait(1)
    game:GetService('VirtualUser'):Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
end)

local v8, v9, v10 = pairs(debug.getupvalue(u4.init, 7))

while true do
    local v11

    v10, v11 = v8(v9, v10)

    if v10 == nil then
        break
    end

    v11.Name = v10
end

hookfunction(warn, function(_) end)
hookfunction(error, function(_) end)

function clickGuiButton(p12, p13, p14)
    local v15 = p13 or 60
    local v16 = p14 or 60

    task.wait()
    _VirtualInputManager:SendMouseButtonEvent(p12.AbsolutePosition.X + v15, p12.AbsolutePosition.Y + v16, 0, true, game, 1)
    task.wait()
    _VirtualInputManager:SendMouseButtonEvent(p12.AbsolutePosition.X + v15, p12.AbsolutePosition.Y + v16, 0, false, game, 1)
    task.wait()
end
function CheckStarterEgg()
    local v17, v18, v19 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.pets)

    while true do
        local v20

        v19, v20 = v17(v18, v19)

        if v19 == nil then
            break
        end
        if v20.id == 'starter_egg' then
            return true
        end
    end

    return false
end
function CheckTradeLicense()
    local v21, v22, v23 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.toys)

    while true do
        local v24

        v23, v24 = v21(v22, v23)

        if v23 == nil then
            break
        end
        if v24.id:match('license') then
            return true
        end
    end

    return false
end

if CheckStarterEgg() and require(game:GetService('ReplicatedStorage').ClientModules.Game.ColorThemeManager).get_theme_color() == 'pink' then
    game:GetService('ReplicatedStorage').API['SettingsAPI/SetSetting']:FireServer('theme_color', 'black')
    task.wait(3)
end

while true do
    if _LocalPlayer.PlayerGui.NewsApp.EnclosingFrame.MainFrame.Contents.PlayButton.Visible then
        clickGuiButton(_LocalPlayer.PlayerGui.NewsApp.EnclosingFrame.MainFrame.Contents.PlayButton)
    end
    if _LocalPlayer.PlayerGui.DialogApp.Dialog.RoleChooserDialog.Baby.Visible then
        clickGuiButton(_LocalPlayer.PlayerGui.DialogApp.Dialog.RoleChooserDialog.Baby)
    end

    task.wait(1.1)
    _LocalPlayer.PlayerGui.DialogApp.Dialog:WaitForChild('RobuxProductDialog')

    if _LocalPlayer.PlayerGui.DialogApp.Dialog.RobuxProductDialog.Visible then
        local v25, v26, v27 = pairs(_LocalPlayer.PlayerGui.DialogApp.Dialog.RobuxProductDialog.Buttons:GetChildren())

        while true do
            local v28, v29 = v25(v26, v27)

            if v28 == nil then
                break
            end

            v27 = v28

            if v29.ClassName == 'ImageButton' then
                clickGuiButton(v29)
            end
        end
    end

    _LocalPlayer.PlayerGui:WaitForChild('DailyLoginApp')

    if _LocalPlayer.PlayerGui.DailyLoginApp.Enabled and _LocalPlayer.PlayerGui.DailyLoginApp.Frame.Visible then
        local v30, v31, v32 = pairs(_LocalPlayer.PlayerGui.DailyLoginApp.Frame.Body.Buttons:GetChildren())

        while true do
            local v33, v34 = v30(v31, v32)

            if v33 == nil then
                break
            end

            v32 = v33

            if v34.Name == 'ClaimButton' then
                clickGuiButton(v34)
            end
        end
    end

    game:GetService('Players').LocalPlayer.PlayerGui.DialogApp.Dialog:WaitForChild('UpdatesDialog')

    if game:GetService('Players').LocalPlayer.PlayerGui.DialogApp.Dialog.UpdatesDialog.Visible then
        local v35, v36, v37 = pairs(game:GetService('Players').LocalPlayer.PlayerGui.DialogApp.Dialog.UpdatesDialog.Buttons:GetChildren())

        while true do
            local v38, v39 = v35(v36, v37)

            if v38 == nil then
                break
            end

            v37 = v38

            if v39.ClassName == 'ImageButton' then
                clickGuiButton(v39)
            end
        end
    end
    if game:GetService('Players').LocalPlayer.Character and workspace.Camera.CameraSubject == game:GetService('Players').LocalPlayer.Character:WaitForChild('Humanoid') then
        if CheckStarterEgg() and require(game:GetService('ReplicatedStorage').ClientModules.Game.ColorThemeManager).get_theme_color() == 'pink' then
            function v5.run_tutorial() end
            function v5.run_housing_tutorial() end
            function v5.name_pet_mini_tutorial() end
            function v5.run_avatar_tutorial() end
            function v5.run_nursery_tutorial() end
            function v5.get_should_skip_tutorial()
                return true
            end

            require(game:GetService('ReplicatedStorage').SharedModules.PolicyHelper).is_external_link_allowed = function()
                return false
            end

            function v5.has_spoken_with_sir_woofington()
                return true
            end
            function v5.is_legacy_housing_tutorial_done()
                return true
            end

            game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('TeamAPI/ChooseTeam'):InvokeServer(unpack({
                'Parents',
                {dont_send_back_home = true},
            }))

            local v40, v41, v42 = pairs({
                'Avatar Tutorial Started',
                'Avatar Editor Opened',
                'Avatar Editor Closed',
                'Housing Tutorial Started',
                'Housing Editor Opened',
                'House Exited',
                'Nursery Tutorial Started',
                'Nursery Entered',
                'Started Egg Received',
                'Quest Tutorial Started',
                'Quest App Opened',
                'Quest App Closed',
                'Tutorial Ailment Spawned',
            })

            while true do
                local v43

                v42, v43 = v40(v41, v42)

                if v42 == nil then
                    break
                end

                task.wait()
                _ReplicatedStorage.API['LegacyTutorialAPI/StashTutorialStatus']:FireServer(v43)
                _ReplicatedStorage.API['LegacyTutorialAPI/MarkTutorialCompleted']:FireServer()
            end

            _ReplicatedStorage.API['LegacyTutorialAPI/EquipTutorialEgg']:FireServer()
            game:Shutdown()
        end

        task.spawn(function()
            while not CheckTradeLicense() do
                pcall(function()
                    game:GetService('ReplicatedStorage'):WaitForChild('API'):FindFirstChild('TradeAPI/BeginQuiz'):FireServer()

                    local v44, v45, v46 = pairs(getgc(true))

                    while true do
                        local v47

                        v46, v47 = v44(v45, v46)

                        if v46 == nil then
                            break
                        end
                        if type(v47) == 'table' and rawget(v47, 'question_index') then
                            local v48, v49, v50 = pairs(v47.quiz)

                            while true do
                                local v51

                                v50, v51 = v48(v49, v50)

                                if v50 == nil then
                                    break
                                end

                                game:GetService('ReplicatedStorage'):WaitForChild('API'):FindFirstChild('TradeAPI/AnswerQuizQuestion'):FireServer(v51.answer)
                            end
                        end
                    end
                end)
                task.wait(1)
            end
        end)
        task.spawn(function()
            repeat
                task.wait()
            until game:IsLoaded() and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

            task.wait(4)
            game:GetService('Players').LocalPlayer.PlayerGui.DialogApp.Dialog:WaitForChild('RobuxProductDialog')

            if game:GetService('Players').LocalPlayer.PlayerGui.DialogApp.Dialog.RobuxProductDialog.Visible then
                local v52, v53, v54 = pairs(game:GetService('Players').LocalPlayer.PlayerGui.DialogApp.Dialog.RobuxProductDialog.Buttons:GetChildren())

                while true do
                    local v55

                    v54, v55 = v52(v53, v54)

                    if v54 == nil then
                        break
                    end
                    if v55.ClassName == 'ImageButton' then
                        clickGuiButton(v55)
                    end
                end
            end

            wait(0.5)
            game:GetService('Players').LocalPlayer.PlayerGui:WaitForChild('DailyLoginApp')

            if game:GetService('Players').LocalPlayer.PlayerGui.DailyLoginApp.Enabled and game:GetService('Players').LocalPlayer.PlayerGui.DailyLoginApp.Frame.Visible then
                local v56, v57, v58 = pairs(game:GetService('Players').LocalPlayer.PlayerGui.DailyLoginApp.Frame.Body.Buttons:GetChildren())

                while true do
                    local v59

                    v58, v59 = v56(v57, v58)

                    if v58 == nil then
                        break
                    end
                    if v59.Name == 'ClaimButton' then
                        clickGuiButton(v59)
                        task.wait(0.5)
                        clickGuiButton(v59)
                    end
                end
            end

            wait(0.5)
            game:GetService('Players').LocalPlayer.PlayerGui.DialogApp.Dialog:WaitForChild('UpdatesDialog')

            if game:GetService('Players').LocalPlayer.PlayerGui.DialogApp.Dialog.UpdatesDialog.Visible then
                local v60, v61, v62 = pairs(game:GetService('Players').LocalPlayer.PlayerGui.DialogApp.Dialog.UpdatesDialog.Buttons:GetChildren())

                while true do
                    local v63

                    v62, v63 = v60(v61, v62)

                    if v62 == nil then
                        break
                    end
                    if v63.ClassName == 'ImageButton' then
                        clickGuiButton(v63)
                    end
                end
            end
        end)

        game:GetService('Players').LocalPlayer.PlayerGui.DialogApp.Enabled = false
        game:GetService('Players').LocalPlayer.PlayerGui.InteractionsApp.Enabled = false
        game:GetService('Players').LocalPlayer.PlayerGui.NavigatorApp.Enabled = false
        require(game.ReplicatedStorage.ClientModules.Core.UIManager.Apps.TransitionsApp).transition = function() end
        require(game.ReplicatedStorage.ClientModules.Core.UIManager.Apps.TransitionsApp).sudden_fill = function() end

        if game:GetService('Players').LocalPlayer.PlayerGui.TransitionsApp:FindFirstChild('Whiteout').Visible then
            game:GetService('Players').LocalPlayer.PlayerGui.TransitionsApp:FindFirstChild('Whiteout').Visible = false
        end

        ScreenGui = Instance.new('ScreenGui')
        Frame = Instance.new('Frame')
        Frame_2 = Instance.new('Frame')
        TextLabel = Instance.new('TextLabel')
        ScreenGui.Parent = game.CoreGui
        ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        ScreenGui.Name = 'RoloxBotOverlay'
        ScreenGui.Enabled = false
        Frame.Parent = ScreenGui
        Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
        Frame.BorderSizePixel = 0
        Frame.Position = UDim2.new(0, 0, 0, -70)
        Frame.Size = UDim2.new(1, 0, 1, 70)
        Frame_2.Parent = Frame
        Frame_2.AnchorPoint = Vector2.new(0.5, 0.5)
        Frame_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        Frame_2.BackgroundTransparency = 1
        Frame_2.BorderColor3 = Color3.fromRGB(0, 0, 0)
        Frame_2.BorderSizePixel = 0
        Frame_2.Position = UDim2.new(0.5, 0, 0.5, 0)
        Frame_2.Size = UDim2.new(0.75, 0, 0, 750)
        TextLabel.Parent = Frame_2
        TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        TextLabel.BackgroundTransparency = 1
        TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
        TextLabel.BorderSizePixel = 0
        TextLabel.Size = UDim2.new(1, 0, 1, 0)
        TextLabel.Font = Enum.Font.GothamBold
        TextLabel.Text = 'Error..'
        TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        TextLabel.TextSize = 30
        TextLabel.RichText = true

        function disp_time(p64)
            local v65 = math.floor(p64 / 86400)
            local v66 = math.floor(math.fmod(p64, 86400) / 3600)
            local v67 = math.floor(math.fmod(p64, 3600) / 60)
            local v68 = math.floor(math.fmod(p64, 60))

            return string.format('%d:%02d:%02d:%02d', v65, v66, v67, v68)
        end

        game:GetService('UserInputService').InputBegan:Connect(function(p69)
            if p69.KeyCode == Enum.KeyCode.Q then
                if ScreenGui.Enabled ~= false then
                    ScreenGui.Enabled = false
                else
                    ScreenGui.Enabled = true
                end
            end
        end)

        _G.Status = 'Loading...'
        StartPotions = tonumber((function()
            local v70, v71, v72 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.food)
            local v73 = {}

            while true do
                local v74

                v72, v74 = v70(v71, v72)

                if v72 == nil then
                    break
                end
                if v74.id == 'pet_age_potion' then
                    table.insert(v73, v72)
                end
            end

            return #v73
        end)())
        StartBucks = u2.get_data()[_LocalPlayer.Name].money
        OldDifPots = 0
        OldDifPotTime = os.time()
        getgenv().StartTimeAC = os.time()

        function SetStatus()
            Potions = tostring((function()
                local v75, v76, v77 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.food)
                local v78 = {}

                while true do
                    local v79

                    v77, v79 = v75(v76, v77)

                    if v77 == nil then
                        break
                    end
                    if v79.id == 'pet_age_potion' then
                        table.insert(v78, v77)
                    end
                end

                return #v78
            end)())
            EventCurrency = u2.get_data()[game.Players.LocalPlayer.Name][require(game:GetService('ReplicatedStorage').SharedModules.SharedDB.AltCurrencyData).name] or 0
            Bucks = u2.get_data()[_LocalPlayer.Name].money
            DifPotion = tonumber(Potions) - StartPotions
            DifBucks = u2.get_data()[_LocalPlayer.Name].money - StartBucks

            if DifPotion > 0 then
                Potions = Potions .. ' (+' .. DifPotion .. ')'
            end
            if DifBucks > 0 then
                Bucks = Bucks .. ' (+' .. DifBucks .. ')'
            end
            if _G.AgingPotionMode then
                if DifPotion <= OldDifPots then
                    if os.time() - OldDifPotTime >= 7200 and (DifPotion > 0 and (DifPotion / math.floor((os.time() - StartTimeAC) / 60 / 60) < 1 and not _G.AccStuck)) then
                        RequestWebhook('Shutting down due to no pots in past 2 hours')
                        game.Players.LocalPlayer:Kick('Account is Stuck')
                        game:Shutdown()

                        _G.AccStuck = true
                    end
                else
                    OldDifPots = DifPotion
                    OldDifPotTime = os.time()
                end
            end

            getgenv().StatsAM = {
                Bucks = DifBucks,
                Potions = DifPotion,
            }
            TextLabel.Text = '<font color="rgb(255,180,180)">' .. game.Players.LocalPlayer.Name .. '</font> - ||||7||||\r\n    Status: <font color="rgb(187, 166, 255)"> ' .. _G.Status .. ' </font>\r\n    Potions: <font color="rgb(252, 207, 71)">' .. Potions .. '</font>\r\n    Bucks: <font color="rgb(0, 191, 41)">' .. Bucks .. '</font>\r\n    Event Currency: <font color="rgb(237, 63, 14)">' .. EventCurrency .. '</font>\r\n    Total Time: <font color="rgb(137, 41, 255)">' .. disp_time(os.time() - StartTimeAC) .. '</font>\r\n\r\n    <font color="rgb(130, 255, 228)">Press Q to toggle</font>\r\n    '
        end

        SetStatus()

        ScreenGui.Enabled = true

        spawn(function()
            while task.wait(1) and not getgenv().Disconnected do
                local v80, v81 = pcall(SetStatus)

                errorC = v81
                successC = v80

                if not successC then
                    print(errorC)
                end
            end
        end)

        repeat
            task.wait()
        until game.Players.LocalPlayer

        task.wait(2)
        game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('TeamAPI/ChooseTeam'):InvokeServer(unpack({
            'Babies',
            {dont_send_back_home = true},
        }))

        repeat
            wait()
        until game.Players.LocalPlayer.Character
        repeat
            wait()
        until game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
        repeat
            wait()
        until game:GetService('Players').LocalPlayer.Character and workspace.Camera.CameraSubject == game:GetService('Players').LocalPlayer.Character:WaitForChild('Humanoid')

        local _HumanoidRootPart = _LocalPlayer.Character.HumanoidRootPart

        game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('AvatarAPI/SetPlayerOnPlayerCollision'):FireServer(unpack({false}))

        local v83, v84, v85 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.pets)

        while true do
            local v86

            v85, v86 = v83(v84, v85)

            if v85 == nil then
                break
            end
            if v86.id ~= 'practice_dog' then
                game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('ToolAPI/Equip'):InvokeServer(v85)

                break
            end
        end

        Bucks = tonumber(u2.get('money'))

        print('Bucks:', Bucks)

        Pets = {}
        inv = {}

        local v87, v88, v89 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.pets)

        while true do
            local v90

            v89, v90 = v87(v88, v89)

            if v89 == nil then
                break
            end

            table.insert(inv, v89)
        end

        function CheckInv(p91)
            local v92, v93, v94 = pairs(inv)

            while true do
                local v95

                v94, v95 = v92(v93, v94)

                if v94 == nil then
                    break
                end
                if v95 == p91 then
                    return true
                end
            end

            return false
        end
        function findPetName(p96)
            local v97, v98, v99 = pairs(require(game:GetService('ReplicatedStorage').ClientDB.Inventory.InventoryDB).pets)

            while true do
                local v100

                v99, v100 = v97(v98, v99)

                if v99 == nil then
                    break
                end
                if type(v100) == 'table' and string.lower(v100.id) == string.lower(p96) then
                    return v100.name
                end
            end

            return nil
        end
        function findPetID(p101)
            local v102, v103, v104 = pairs(require(game:GetService('ReplicatedStorage').ClientDB.Inventory.InventoryDB).pets)

            while true do
                local v105

                v104, v105 = v102(v103, v104)

                if v104 == nil then
                    break
                end
                if type(v105) == 'table' and string.lower(v105.name) == string.lower(p101) then
                    return v105.id
                end
            end

            return nil
        end
        function findItemID(p106, p107)
            local v108, v109, v110 = pairs(require(game:GetService('ReplicatedStorage').ClientDB.Inventory.InventoryDB)[p107])

            while true do
                local v111

                v110, v111 = v108(v109, v110)

                if v110 == nil then
                    break
                end
                if type(v111) == 'table' and string.lower(v111.name) == string.lower(p106) then
                    return v111.id
                end
            end

            return nil
        end
        function findItemName(p112, p113)
            if require(_ReplicatedStorage.ClientDB.Inventory.InventoryDB)[p113] == nil then
                return 'INVALID CATEGORY'
            end

            local v114, v115, v116 = pairs(require(_ReplicatedStorage.ClientDB.Inventory.InventoryDB)[p113])

            while true do
                local v117

                v116, v117 = v114(v115, v116)

                if v116 == nil then
                    break
                end
                if type(v117) == 'table' and string.lower(v117.id) == string.lower(p112) then
                    return v117.name
                end
            end

            return 'ITEM NOT FOUND'
        end
        function IsInInv(p118)
            local v119, v120, v121 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.pets)

            while true do
                local v122

                v121, v122 = v119(v120, v121)

                if v121 == nil then
                    break
                end
                if v122.unique == p118 then
                    return true
                end
            end

            return false
        end
        function RequestWebhook(p123)
            local v124 = Webhook
            local v125 = http_request or request or (HttpPost or syn.request)
            local v126 = {
                content = '',
                embeds = {
                    {
                        title = game.Players.LocalPlayer.Name,
                        description = p123 .. '\nCurrent Task: ' .. _G.Status,
                        color = tonumber(7498202),
                        fields = {
                            {
                                name = 'Stats',
                                value = 'Online: ' .. disp_time(os.time() - StartTimeAC) .. '\nPotions: ' .. tostring(getgenv().StatsAM.Potions) .. '\nBucks: ' .. tostring(getgenv().StatsAM.Bucks),
                                inline = true,
                            },
                        },
                    },
                },
            }

            v125({
                Url = v124,
                Body = game:GetService('HttpService'):JSONEncode(v126),
                Method = 'POST',
                Headers = {
                    ['content-type'] = 'application/json',
                },
            })
        end
        function SendLureNotif(p127)
            local v128 = Webhook
            local v129 = http_request or request or (HttpPost or syn.request)
            local v130 = {
                content = '',
                embeds = {
                    {
                        title = game.Players.LocalPlayer.Name,
                        description = 'Lure Reward: __**' .. p127 .. '**__',
                        color = tonumber(16753920),
                    },
                },
            }

            v129({
                Url = v128,
                Body = game:GetService('HttpService'):JSONEncode(v130),
                Method = 'POST',
                Headers = {
                    ['content-type'] = 'application/json',
                },
            })
        end
        function RoT(p131)
            local v132, v133, v134 = pairs(p131)
            local v135, v136 = v132(v133, v134)

            if v135 ~= nil then
                return v136
            end
        end
        function isInTable(p137, p138)
            local v139, v140, v141 = pairs(p137)

            while true do
                local v142

                v141, v142 = v139(v140, v141)

                if v141 == nil then
                    break
                end
                if v142 == p138 then
                    return true
                end
            end

            return false
        end
        function removeFromTable(p143, p144)
            local v145, v146, v147 = ipairs(p143)

            while true do
                local v148

                v147, v148 = v145(v146, v147)

                if v147 == nil then
                    break
                end
                if v148 == p144 then
                    table.remove(p143, v147)

                    break
                end
            end
        end
        function GetMainMap()
            local v149, v150, v151 = pairs(game.Workspace.Interiors:GetChildren())

            while true do
                local v152

                v151, v152 = v149(v150, v151)

                if v151 == nil then
                    break
                end
                if v152.Name:match('MainMap') then
                    return v152.Name
                end
            end

            return 'MainMap/Default'
        end
        function EquipLastPet()
            if IsInInv(u2.get_data()[game.Players.LocalPlayer.Name].last_equipped_pets[1]) then
                _ReplicatedStorage.API:WaitForChild('ToolAPI/Unequip'):InvokeServer(u2.get_data()[game.Players.LocalPlayer.Name].last_equipped_pets[1])
                task.wait(0.25)
                _ReplicatedStorage.API:WaitForChild('ToolAPI/Equip'):InvokeServer(u2.get_data()[game.Players.LocalPlayer.Name].last_equipped_pets[1])
                task.wait(1)
            end
        end
        function CheckExistwID(p153)
            local v154, v155, v156 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.pets)

            while true do
                local v157

                v156, v157 = v154(v155, v156)

                if v156 == nil then
                    break
                end
                if v157.id ~= 'practice_dog' and v156 == p153 then
                    return true
                end
            end

            return false
        end
        function GetEggAmount()
            EggsInAcc = {}

            local v158, v159, v160 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.pets)

            while true do
                local v161

                v160, v161 = v158(v159, v160)

                if v160 == nil then
                    break
                end
                if v161.id == findPetID(EggName) then
                    table.insert(EggsInAcc, v160)
                end
            end

            return #EggsInAcc
        end
        function GetEgg()
            print('Get Egg Function Called')

            if GetEggAmount() ~= 0 then
                if GetEggAmount() > 0 then
                    local v162, v163, v164 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.pets)

                    while true do
                        local v165

                        v164, v165 = v162(v163, v164)

                        if v164 == nil then
                            break
                        end
                        if v165.id == findPetID(EggName) then
                            return v164
                        end
                    end
                end
            else
                _ReplicatedStorage.API['ShopAPI/BuyItem']:InvokeServer('pets', findPetID(EggName), {})

                local v166, v167, v168 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.pets)

                while true do
                    local v169

                    v168, v169 = v166(v167, v168)

                    if v168 == nil then
                        break
                    end
                    if v169.id == findPetID(EggName) then
                        return v168
                    end
                end
            end
        end
        function EquipEgg()
            game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('ToolAPI/Unequip'):InvokeServer(GetEgg())
            game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('ToolAPI/Equip'):InvokeServer(GetEgg())
        end

        if _G.AgingPotionMode then
            print('== Selected Mode : Aging Potion ==')

            Pets = {}

            local v170, v171, v172 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.pets)

            while true do
                local v173, v174 = v170(v171, v172)

                if v173 == nil then
                    break
                end

                v172 = v173

                if v174.properties.age == 6 then
                    table.insert(Pets, v173)
                end
            end

            if #Pets == 0 then
                print('------  0 Full Grown Pets  -----')

                Pets = {}

                local v175, v176, v177 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.pets)

                while true do
                    local v178, v179 = v175(v176, v177)

                    if v178 == nil then
                        break
                    end

                    v177 = v178

                    if v179.id ~= 'practice_dog' then
                        table.insert(Pets, v178)
                    end
                end

                if #Pets == 0 then
                    Pets = {}

                    _ReplicatedStorage.API['ShopAPI/BuyItem']:InvokeServer('pets', 'cracked_egg', {})
                    task.wait(1)

                    local v180, v181, v182 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.pets)

                    while true do
                        local v183, v184 = v180(v181, v182)

                        if v183 == nil then
                            break
                        end

                        v182 = v183

                        if v184.id ~= 'practice_dog' then
                            table.insert(Pets, v183)
                        end
                    end

                    if #Pets == 0 then
                        Pets = {}

                        local v185, v186, v187 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.pets)

                        while true do
                            local v188

                            v187, v188 = v185(v186, v187)

                            if v187 == nil then
                                break
                            end

                            table.insert(Pets, v187)
                        end

                        spawn(function()
                            while true do
                                Bucks = tonumber(u2.get('money'))

                                if Bucks > 350 then
                                    break
                                end

                                task.wait(5)
                            end

                            _ReplicatedStorage.API['ShopAPI/BuyItem']:InvokeServer('pets', 'cracked_egg', {})
                        end)
                        task.wait(2)
                    end
                end
            end

            MainPet = RoT(Pets)
        elseif _G.EggHatchMode then
            print('== Selected Mode : Egg Hatch ==')
            print('== Selected Egg : ' .. EggName .. ' ==')

            if GetEggAmount() == 0 then
                Pets = {}
                EggsInAcc = {}

                if Bucks <= 750 then
                    local v189, v190, v191 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.pets)

                    while true do
                        local v192, v193 = v189(v190, v191)

                        if v192 == nil then
                            break
                        end

                        v191 = v192

                        if v193.id ~= 'practice_dog' then
                            table.insert(Pets, v192)
                        end
                    end

                    MainPet = RoT(Pets)
                    _G.EggHatchMode = false
                    _G.AgingPotionMode = true
                else
                    _ReplicatedStorage.API['ShopAPI/BuyItem']:InvokeServer('pets', EggName, {})

                    local v194, v195, v196 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.pets)

                    while true do
                        local v197, v198 = v194(v195, v196)

                        if v197 == nil then
                            break
                        end

                        v196 = v197

                        if v198.id == findPetID(EggName) then
                            table.insert(EggsInAcc, v197)
                        end
                    end
                end
            end
        end
        if _G.AgingPotionMode then
            function EquipMainPet(p199)
                if CheckExistwID(p199) then
                    print('Pet Exists : ', p199)
                    game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('ToolAPI/Unequip'):InvokeServer(p199)
                    game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('ToolAPI/Equip'):InvokeServer(p199)
                else
                    _G.cFoundFGPet = false

                    local v200, v201, v202 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.pets)

                    while true do
                        local v203

                        v202, v203 = v200(v201, v202)

                        if v202 == nil then
                            break
                        end
                        if v203.properties.age == 6 then
                            print('Found FG Pet, equipping it : ', v202)
                            game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('ToolAPI/Unequip'):InvokeServer(v202)
                            game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('ToolAPI/Equip'):InvokeServer(v202)
                            print('FG Pet equipped : ', v202)

                            PetName = u2.get('pet_char_wrappers')[1].char

                            print('New Pet Name :', PetName)

                            _G.cFoundFGPet = true
                            MainPet = v202

                            break
                        end
                    end

                    if _G.cFoundFGPet == false then
                        local v204, v205, v206 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.pets)

                        while true do
                            local v207

                            v206, v207 = v204(v205, v206)

                            if v206 == nil then
                                break
                            end
                            if v207.id ~= 'practice_dog' then
                                print('Found pet other than Practice Dog : ', v206)
                                game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('ToolAPI/Unequip'):InvokeServer(v206)
                                game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('ToolAPI/Equip'):InvokeServer(v206)
                                print('Found Pet : ', v206)

                                PetName = u2.get('pet_char_wrappers')[1].char

                                print('New Pet Name :', PetName)

                                MainPet = v206

                                break
                            end
                        end
                    end
                end

                task.wait(0.5)
            end

            EquipMainPet(MainPet)
            wait(2)

            if not u2.get('pet_char_wrappers')[1] then
                local v208, v209, v210 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.pets)
                local v211, _ = v208(v209, v210)

                if v211 ~= nil then
                    game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('ToolAPI/Unequip'):InvokeServer(v211)
                    game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('ToolAPI/Equip'):InvokeServer(v211)
                end
            end

            repeat
                task.wait(1)
            until u2.get('pet_char_wrappers')[1] and u2.get('pet_char_wrappers')[1].char

            PetName = u2.get('pet_char_wrappers')[1].char

            print('== Pet Name:', PetName, '==')

            selectedPetID = u2.get('pet_char_wrappers')[1].pet_unique

            spawn(function()
                while task.wait(30) do
                    pcall(function()
                        if u2.get('pet_char_wrappers') and (u2.get('pet_char_wrappers')[1] and u2.get('pet_char_wrappers')[1].pet_unique ~= selectedPetID) then
                            print('Other Pet Found: ', u2.get('pet_char_wrappers')[1].char, PetName)

                            if PetName:match('Egg') then
                                print('Egg Hatched, changing Main Pet..')

                                MainPet = u2.get('pet_char_wrappers')[1].pet_unique
                                selectedPetID = u2.get('pet_char_wrappers')[1].pet_unique
                            else
                                EquipMainPet(MainPet)
                            end
                        elseif not u2.get('pet_char_wrappers')[1] then
                            EquipMainPet(MainPet)
                        end
                    end)
                end
            end)
        end
        if _G.EggHatchMode then
            EquipEgg()
            wait(2)
            print('== Egg Hatching Started ==')
            spawn(function()
                while task.wait(5) do
                    if u2.get('pet_char_wrappers')[1] and u2.get('pet_char_wrappers')[1].pet_id ~= findPetID(EggName) then
                        EquipEgg()
                    end
                end
            end)
        end

        function GetFurniture(p212)
            local v213 = string.lower(p212)
            local v214, v215, v216 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].house_interior.furniture)

            while true do
                local v217

                v216, v217 = v214(v215, v216)

                if v216 == nil then
                    break
                end
                if v217.id == v213 then
                    return v216
                end
            end
        end
        function buyFurniture(p218)
            local v219 = {}
            local v220 = {}
            local v221 = {
                properties = {
                    cframe = CFrame.new(9000000000, 9000000000, 9000000000),
                },
                kind = p218,
            }

            v220[1] = v221
            v219[1] = v220

            game:GetService('ReplicatedStorage').API:FindFirstChild('HousingAPI/BuyFurnitures'):InvokeServer(unpack(v219))
            wait(1)
        end

        print('== Lure System Activated ==')

        _G.BaitID = 'lures_2023_campfire_cookies'
        _G.LureUniqueID = GetFurniture('lures_2023_normal_lure')

        function BuyLureBox()
            local v222 = {}
            local v223 = {}
            local v224 = {
                kind = 'lures_2023_normal_lure',
                properties = {
                    cframe = CFrame.new(13.5, 0, -22.60009765625, 1, -3.82137093032941e-15, 8.742277657347586e-8, 3.82137093032941e-15, 1, 0, -8.742277657347586e-8, 0, 1),
                },
            }

            v223[1] = v224
            v222[1] = v223

            game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('HousingAPI/BuyFurnitures'):InvokeServer(unpack(v222))
            task.wait(1)

            _G.LureUniqueID = GetFurniture('lures_2023_normal_lure')
        end
        function LureFeedBeta()
            local v225, v226, v227 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.food)

            while true do
                local v228

                v227, v228 = v225(v226, v227)

                if v227 == nil then
                    break
                end
                if v228.id == _G.BaitID then
                    cookieid = v228.unique
                end
            end

            local v229 = {
                _LocalPlayer,
                _G.LureUniqueID,
                'UseBlock',
                {
                    bait_unique = tostring(cookieid),
                },
                _LocalPlayer.Character,
            }

            game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('HousingAPI/ActivateFurniture'):InvokeServer(unpack(v229))
        end
        function ClaimLureBeta()
            local v230 = {
                _LocalPlayer,
                _G.LureUniqueID,
                'UseBlock',
                true,
                _LocalPlayer.Character,
            }

            game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('HousingAPI/ActivateFurniture'):InvokeServer(unpack(v230))
            LureFeedBeta()
        end

        spawn(function()
            if _G.LureUniqueID == nil and u2.get('money') >= 750 then
                print('Buying Lure Box')
                BuyLureBox()
                task.wait(1)
            end

            _ReplicatedStorage.API:WaitForChild('CodeRedemptionAPI/AttemptRedeemCode'):InvokeServer('AMTRUCK2024')
            print('Fired Truck Remote')

            while task.wait(1) do
                pcall(function()
                    Winter2024AdventManager = u2.get_data()[game.Players.LocalPlayer.Name].winter_2024_advent_manager

                    if not Winter2024AdventManager.rewards_claimed[#Winter2024AdventManager.replicated_rewards] then
                        _ReplicatedStorage.API:WaitForChild('WinterfestAPI/AdventCalendarTryTakeReward'):InvokeServer(i)
                        print('Claimed', v.amount, findItemName(v.kind, v.category))
                    end
                end)

                if _G.LureUniqueID then
                    pcall(function()
                        local _pets = u2.get_data()[game.Players.LocalPlayer.Name].inventory.pets
                        local v232, v233, v234 = pairs(_pets)

                        while true do
                            local v235

                            v234, v235 = v232(v233, v234)

                            if v234 == nil then
                                break
                            end
                            if v235.id == findPetID('Blazing Lion') then
                                ScreenGui.Frame.BackgroundColor3 = Color3.fromRGB(255, 165, 0)

                                break
                            end
                        end

                        local _lure = u2.get_data()[_LocalPlayer.Name].house_interior.furniture[_G.LureUniqueID].lure

                        if _lure then
                            if _lure.finished then
                                local v237, v238 = pcall(function()
                                    if _lure.reward.category ~= 'currency' then
                                        SendLureNotif(string.format('%d %s', _lure.reward.amount or 1, findItemName(_lure.reward.kind, _lure.reward.category)))
                                    else
                                        SendLureNotif(string.format('%d %s', _lure.reward.amount or 1, string.upper(_lure.reward.kind)))
                                    end
                                end)

                                if not v237 then
                                    print(v238)
                                end

                                ClaimLureBeta()
                            else
                                LureEndTime = _lure.lure_start_timestamp + 14400

                                print('Waiting', math.floor(LureEndTime - os.time()), 'Seconds for Lure!')
                                task.wait(LureEndTime - os.time())
                            end
                        else
                            print('Lure Box is Empty, inserting Bait into Lure Box!')
                            LureFeedBeta()
                        end
                    end)
                end
            end
        end)

        getgenv().aPetCrib = GetFurniture('basiccrib') or GetFurniture('PetBed')
        getgenv().aPetShower = GetFurniture('stylishshower') or GetFurniture('Bath')
        getgenv().aPiano = GetFurniture('piano')
        getgenv().aToilet = GetFurniture('Toilet')

        if not aPetCrib then
            buyFurniture('basiccrib')
            print('---- Notification ---- Bought Crib')

            getgenv().aPetCrib = GetFurniture('basiccrib') or GetFurniture('PetBed')
        end
        if not aPetShower then
            buyFurniture('stylishshower')
            print('---- Notification ---- Bought Shower')

            getgenv().aPetShower = GetFurniture('stylishshower') or GetFurniture('Bath')
        end
        if not aPiano and tonumber(u2.get('money')) > 100 then
            buyFurniture('piano')
            print('---- Notification ---- Bought Piano')

            getgenv().aPiano = GetFurniture('Piano')
        end

        local _LocalPlayer2 = game.Players.LocalPlayer
        local _ = game.Players.LocalPlayer
        local u240 = get_thread_context or getthreadcontext or (getidentity or syn.get_thread_identity)
        local u241 = set_thread_context

        if not u241 then
            u241 = setthreadcontext

            if not u241 then
                u241 = setidentity

                if not u241 then
                    u241 = syn.set_thread_identity
                end
            end
        end

        repeat
            wait()
        until game.Players.LocalPlayer.Character
        repeat
            wait()
        until game.Players.LocalPlayer.Character.HumanoidRootPart

        function CreateTempPart()
            if workspace:FindFirstChild('TempPartA') then
                workspace.TempPartA:Destroy()
            end
            if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart').Anchored = true

                local _Part = Instance.new('Part', workspace)

                _Part.Size = Vector3.new(500, 0, 500)
                _Part.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame + Vector3.new(0, -2, 0)
                _Part.CanCollide = true
                _Part.Anchored = true
                _Part.Transparency = 1
                _Part.Name = 'TempPartA'
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = _Part.CFrame + Vector3.new(0, 1, 0)
                game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart').Anchored = false
            end
        end
        function IsInMainMap()
            return game.workspace.Interiors:FindFirstChildWhichIsA('Model')
        end

        local v243, v244, v245 = pairs(getgc())

        repeat
            local v246

            v245, v246 = v243(v244, v245)
        until v245 == nil or type(v246) == 'function' and (getfenv(v246).script == game.ReplicatedStorage.ClientModules.Core.InteriorsM.InteriorsM and table.find(getconstants(v246), 'LocationAPI/SetLocation'))

        local function _(p247, p248, p249)
            local v250 = u240()

            u241(2)
            require(game.ReplicatedStorage.ClientModules.Core.InteriorsM.InteriorsM).enter(p247, p248, p249)
            u241(v250)
        end

        function farmGingerbreads()
            local v251, v252, v253 = _ReplicatedStorage.Resources.IceSkating.GingerbreadMarkers:GetChildren()

            while true do
                local v254

                v253, v254 = v251(v252, v253)

                if v253 == nil then
                    break
                end
                if v254:IsA('BasePart') then
                    _ReplicatedStorage.API:FindFirstChild('WinterEventAPI/PickUpGingerbread'):InvokeServer(v254.Name)
                    task.wait()
                end
            end

            task.wait(1)
            _ReplicatedStorage.API:FindFirstChild('WinterEventAPI/RedeemPendingGingerbread'):FireServer()
        end
        function hasStroller()
            local v255, v256, v257 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.strollers)

            while true do
                local v258

                v257, v258 = v255(v256, v257)

                if v257 == nil then
                    break
                end
                if v258.id == 'stroller-default' then
                    return v258.unique
                end
            end
        end
        function hasGoldenApple()
            local v259, v260, v261 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.food)

            while true do
                local v262

                v261, v262 = v259(v260, v261)

                if v261 == nil then
                    break
                end
                if v262.id == 'healing_apple' then
                    return v262.unique
                end
            end
        end
        function HungryTask()
            EquipLastPet()
            _ReplicatedStorage.API['ShopAPI/BuyItem']:InvokeServer('food', 'icecream', {})

            local v263, v264, v265 = pairs(u2.get_data()[_LocalPlayer2.Name].inventory.food)

            while true do
                local v266

                v265, v266 = v263(v264, v265)

                if v265 == nil then
                    break
                end
                if v266.id == 'icecream' then
                    _ReplicatedStorage.API['ToolAPI/Equip']:InvokeServer(v266.unique, {use_sound_delay = true})
                    task.wait(1)
                    _ReplicatedStorage.API:WaitForChild('PetAPI/ConsumeFoodItem'):FireServer(v266.unique, u2.get('pet_char_wrappers')[1].pet_unique)

                    break
                end
            end
        end
        function DirtyTask()
            EquipLastPet()
            task.wait(0.5)

            local v267 = {
                game:GetService('Players').LocalPlayer,
                aPetShower,
                'UseBlock',
                {
                    cframe = _LocalPlayer2.Character.HumanoidRootPart.CFrame,
                },
                u2.get('pet_char_wrappers')[1].char,
            }

            _ReplicatedStorage.API:WaitForChild('HousingAPI/ActivateFurniture'):InvokeServer(unpack(v267))
        end
        function SleepyTask()
            EquipLastPet()
            task.wait(0.5)

            local v268 = {
                game:GetService('Players').LocalPlayer,
                aPetCrib,
                'UseBlock',
                {
                    cframe = _LocalPlayer2.Character.HumanoidRootPart.CFrame,
                },
                u2.get('pet_char_wrappers')[1].char,
            }

            _ReplicatedStorage.API:WaitForChild('HousingAPI/ActivateFurniture'):InvokeServer(unpack(v268))
        end
        function ToiletTask()
            EquipLastPet()
            task.wait(0.5)

            local v269 = {
                game:GetService('Players').LocalPlayer,
                aToilet,
                'Seat1',
                {
                    cframe = _LocalPlayer2.Character.HumanoidRootPart.CFrame,
                },
                u2.get('pet_char_wrappers')[1].char,
            }

            _ReplicatedStorage.API:WaitForChild('HousingAPI/ActivateFurniture'):InvokeServer(unpack(v269))
        end
        function ThirstyTask()
            EquipLastPet()
            task.wait(0.3)
            game.ReplicatedStorage:FindFirstChild('ShopAPI/BuyItem', true):InvokeServer('food', 'tea', {})

            local v270 = u2.get_data()[_LocalPlayer2.Name].inventory.food or {}
            local v271, v272, v273 = pairs(v270)
            local v274 = nil

            while true do
                local v275

                v273, v275 = v271(v272, v273)

                if v273 == nil then
                    break
                end
                if v275.id == 'tea' then
                    v274 = v275.unique

                    break
                end
            end

            if v274 then
                wait(2)
                game.ReplicatedStorage:FindFirstChild('PetAPI/ConsumeFoodItem', true):FireServer(v274, u2.get('pet_char_wrappers')[1].pet_unique)
            end
        end
        function SchoolTask()
            CreateTempPart()
            EquipLastPet()

            for _ = 1, 35 do
                task.wait(0.35)
                game.ReplicatedStorage.API:FindFirstChild('LocationAPI/SetLocation'):FireServer('School')
            end

            local v276 = tick()

            repeat
                task.wait(1)
            until not CheckTaskExist('school') or tick() - v276 >= 90
        end
        function SickTask()
            EquipLastPet()

            goldenAppleID = hasGoldenApple()

            if goldenAppleID then
                _ReplicatedStorage:FindFirstChild('PetAPI/ConsumeFoodItem', true):FireServer(goldenAppleID, u2.get('pet_char_wrappers')[1].pet_unique)
            end
        end
        function PizzaPartyTask()
            CreateTempPart()
            EquipLastPet()

            for _ = 1, 35 do
                task.wait(0.35)
                game.ReplicatedStorage.API:FindFirstChild('LocationAPI/SetLocation'):FireServer('PizzaShop')
            end

            local v277 = tick()

            repeat
                task.wait(1)
            until not CheckTaskExist('pizza_party') or tick() - v277 >= 90
        end
        function BoredTask()
            EquipLastPet()

            if aPiano then
                local _HousingAPIActivateFurniture = game.ReplicatedStorage.API['HousingAPI/ActivateFurniture']
                local _InvokeServer = _HousingAPIActivateFurniture.InvokeServer
                local _LocalPlayer3 = game.Players.LocalPlayer
                local v281 = aPiano
                local v282 = {
                    cframe = CFrame.new(game:GetService('Players').LocalPlayer.Character:FindFirstChild('Head').Position),
                }

                _InvokeServer(_HousingAPIActivateFurniture, _LocalPlayer3, v281, 'Seat1', v282, u2.get('pet_char_wrappers')[1].char)
            end
        end
        function CampingTask()
            print('Tping to Main Map')
            _ReplicatedStorage.API:FindFirstChild('LocationAPI/SetLocation'):FireServer('MainMap', _LocalPlayer2, u7.get_current_map_type())
            task.wait(5)

            if workspace:FindFirstChildWhichIsA('Terrain') then
                workspace.Terrain:Clear()
            end

            print('Tping to Camping')

            _HumanoidRootPart.CFrame = CFrame.new(-27, 20, -1056)

            game.Players.LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Landed)

            if workspace:FindFirstChildWhichIsA('Terrain') then
                workspace.Terrain:Clear()
            end

            CreateTempPart()
            EquipLastPet()

            local v283 = tick()

            repeat
                task.wait(1)
            until not CheckTaskExist('camping') or tick() - v283 >= 90
        end
        function BeachPartyTask()
            print('Tping to Main Map')
            _ReplicatedStorage.API:FindFirstChild('LocationAPI/SetLocation'):FireServer('MainMap', _LocalPlayer2, u7.get_current_map_type())
            task.wait(5)

            if workspace:FindFirstChildWhichIsA('Terrain') then
                workspace.Terrain:Clear()
            end

            print('Tping to Beach')

            _HumanoidRootPart.CFrame = CFrame.new(-667, 20, -1421)

            game.Players.LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Landed)

            if workspace:FindFirstChildWhichIsA('Terrain') then
                workspace.Terrain:Clear()
            end

            CreateTempPart()
            EquipLastPet()

            local v284 = tick()

            repeat
                task.wait(1)
            until not CheckTaskExist('beach_party') or tick() - v284 >= 90
        end
        function SalonTask()
            CreateTempPart()
            EquipLastPet()

            for _ = 1, 35 do
                task.wait(0.35)
                game.ReplicatedStorage.API:FindFirstChild('LocationAPI/SetLocation'):FireServer('Salon')
            end

            local v285 = tick()

            repeat
                task.wait(1)
            until not CheckTaskExist('salon') or tick() - v285 >= 90
        end
        function EquipBike()
            local v286, v287, v288 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.transport)

            while true do
                local v289

                v288, v289 = v286(v287, v288)

                if v288 == nil then
                    break
                end
                if v289.id == 'vehicle_shop_2022_bicycle' then
                    game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('ToolAPI/Unequip'):InvokeServer(v288)
                    task.wait(0.5)
                    game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('ToolAPI/Equip'):InvokeServer(v288)

                    return v288
                end
            end
        end
        function RideTask()
            CreateTempPart()
            task.wait(2)
            EquipLastPet()
            task.wait(2)

            strollerId = hasStroller()

            if strollerId then
                _ReplicatedStorage.API:FindFirstChild('ToolAPI/Equip'):InvokeServer(strollerId, {})

                local v290 = {
                    u2.get('pet_char_wrappers')[1].char,
                    _LocalPlayer2.Character.StrollerTool.ModelHandle.TouchToSits.TouchToSit,
                }

                _ReplicatedStorage.API:FindFirstChild('AdoptAPI/UseStroller'):InvokeServer(unpack(v290))
                task.wait(1)

                local v291 = tick()

                while true do
                    if _LocalPlayer2.Character.Humanoid:GetState() ~= Enum.HumanoidStateType.Freefall then
                        _LocalPlayer2.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                    end

                    task.wait(0.1)

                    if not CheckTaskExist('ride') or tick() - v291 >= 90 then
                        task.wait(1)
                        _ReplicatedStorage.API:FindFirstChild('AdoptAPI/EjectBaby'):FireServer(u2.get('pet_char_wrappers')[1].char)
                        print('[PET] - Completed Ride Task')
                    end
                end
            else
                return
            end
        end
        function WalkTask()
            CreateTempPart()
            task.wait(2)
            EquipLastPet()
            task.wait(2)
            _ReplicatedStorage.API['AdoptAPI/HoldBaby']:FireServer(u2.get('pet_char_wrappers')[1].char)

            local v292 = tick()

            while true do
                if _LocalPlayer2.Character.Humanoid:GetState() ~= Enum.HumanoidStateType.Freefall then
                    _LocalPlayer2.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                end

                task.wait(0.1)

                if not CheckTaskExist('walk') or tick() - v292 >= 90 then
                    _ReplicatedStorage.API:FindFirstChild('AdoptAPI/EjectBaby'):FireServer(u2.get('pet_char_wrappers')[1].char)

                    return
                end
            end
        end
        function PlayTask()
            EquipLastPet()
            task.wait(2)

            boneId = nil

            local v293 = tick()
            local v294, v295, v296 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.toys)

            while true do
                local v297

                v296, v297 = v294(v295, v296)

                if v296 == nil then
                    break
                end
                if v297.id == 'squeaky_bone_default' then
                    boneId = v296

                    game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('ToolAPI/Unequip'):InvokeServer(v296)
                    game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('ToolAPI/Equip'):InvokeServer(v296)

                    break
                end
            end

            local v298, v299, v300 = pairs(u2.get_data()[game.Players.LocalPlayer.Name].inventory.toys)

            if v301.id == 'squeaky_bone_default' then
                _ReplicatedStorage.API:WaitForChild('PetObjectAPI/CreatePetObject'):InvokeServer('__Enum_PetObjectCreatorType_1', {
                    reaction_name = 'ThrowToyReaction',
                    unique_id = v300,
                })
            end

            local v301

            v300, v301 = v298(v299, v300)

            if v300 ~= nil then
            end

            task.wait(5.2)

            if not CheckTaskExist('play') or tick() - v293 >= 60 then
                game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('ToolAPI/Unequip'):InvokeServer(boneId)

                return
            end
        end
        function GetPetTasks()
            local v302, v303 = pcall(function()
                ailmentData = u2.get_data()[_LocalPlayer2.Name].ailments_manager

                return not (ailmentData.ailments and ailmentData.ailments[u2.get('pet_char_wrappers')[1].pet_unique]) and {} or u2.get_data()[_LocalPlayer2.Name].ailments_manager.ailments[u2.get('pet_char_wrappers')[1].pet_unique]
            end)

            return not v302 and {} or v303
        end
        function CheckTaskExist(p304)
            local v305, v306, v307 = pairs(GetPetTasks())

            while true do
                local v308

                v307, v308 = v305(v306, v307)

                if v307 == nil then
                    break
                end
                if v307 == p304 then
                    return true
                end
            end

            return false
        end
        function GetBabyTasks()
            local v309, v310 = pcall(function()
                ailmentData = u2.get_data()[_LocalPlayer2.Name].ailments_manager.baby_ailments

                return ailmentData
            end)

            return not v309 and {} or v310
        end
        function CheckBabyTaskExist(p311)
            local v312, v313, v314 = pairs(GetBabyTasks())

            while true do
                local v315

                v314, v315 = v312(v313, v314)

                if v314 == nil then
                    break
                end
                if v314 == p311 then
                    return true
                end
            end

            return false
        end

        spawn(function()
            _G.Status = 'Script Started...'

            while true do
                if not task.wait(1) then
                    return
                end

                local v316, v317, v318 = pairs(GetBabyTasks())

                while true do
                    local v319, _ = v316(v317, v318)

                    if v319 == nil then
                        break
                    end

                    local v320 = tick()

                    if CheckTaskExist('walk') or CheckTaskExist('ride') then
                        v318 = v319
                    elseif v319 == 'dirty' and not CheckTaskExist('dirty') then
                        spawn(function()
                            task.wait(30)
                            _ReplicatedStorage.API['AdoptAPI/MakeBabyJumpOutOfSeat']:FireServer(u2.get('char_wrapper').char)
                        end)
                        print('[BABY] - Waiting for Dirty Task to end')

                        v318 = v319

                        repeat
                            _ReplicatedStorage.API:WaitForChild('HousingAPI/ActivateFurniture'):InvokeServer(_LocalPlayer2, aPetShower, 'UseBlock', {
                                cframe = _HumanoidRootPart.CFrame,
                            }, _LocalPlayer2.Character)
                            task.wait(0.25)
                        until not CheckBabyTaskExist('dirty') or (tick() - v320 >= 45 or CheckTaskExist('dirty'))

                        print('[BABY] - Dirty Task Ended')
                    elseif v319 == 'sleepy' and not CheckTaskExist('sleepy') then
                        spawn(function()
                            task.wait(30)
                            _ReplicatedStorage.API['AdoptAPI/MakeBabyJumpOutOfSeat']:FireServer(u2.get('char_wrapper').char)
                        end)
                        print('[BABY] - Waiting for Sleepy Task to end')

                        v318 = v319

                        repeat
                            _ReplicatedStorage.API:WaitForChild('HousingAPI/ActivateFurniture'):InvokeServer(_LocalPlayer2, aPetCrib, 'UseBlock', {
                                cframe = _HumanoidRootPart.CFrame,
                            }, _LocalPlayer2.Character)
                            task.wait(0.25)
                        until not CheckBabyTaskExist('sleepy') or (tick() - v320 >= 45 or CheckTaskExist('sleepy'))

                        print('[BABY] - Sleepy Task Ended')
                    elseif v319 == 'bored' and not CheckTaskExist('bored') then
                        spawn(function()
                            task.wait(30)
                            _ReplicatedStorage.API['AdoptAPI/MakeBabyJumpOutOfSeat']:FireServer(u2.get('char_wrapper').char)
                        end)
                        print('[BABY] - Waiting for Bored Task to end')

                        v318 = v319

                        repeat
                            local _HousingAPIActivateFurniture2 = _ReplicatedStorage.API['HousingAPI/ActivateFurniture']
                            local _InvokeServer2 = _HousingAPIActivateFurniture2.InvokeServer
                            local _LocalPlayer4 = game.Players.LocalPlayer
                            local v324 = aPiano
                            local v325 = {
                                cframe = CFrame.new(game:GetService('Players').LocalPlayer.Character:FindFirstChild('Head').Position),
                            }

                            _InvokeServer2(_HousingAPIActivateFurniture2, _LocalPlayer4, v324, 'Seat1', v325, game.Players.LocalPlayer.Character)
                            task.wait(0.25)
                        until not CheckBabyTaskExist('bored') or (tick() - v320 >= 45 or CheckTaskExist('bored'))

                        print('[BABY] - Bored Task Ended')
                    else
                        v318 = v319
                    end
                    if v319 == 'hungry' then
                        print('[BABY] - Hungry Task')
                        _ReplicatedStorage.API['ShopAPI/BuyItem']:InvokeServer('food', 'icecream', {})

                        local v326, v327, v328 = pairs(u2.get_data()[_LocalPlayer2.Name].inventory.food)

                        while true do
                            local v329

                            v328, v329 = v326(v327, v328)

                            if v328 == nil then
                                break
                            end
                            if v329.id == 'icecream' then
                                hasFood = true

                                _ReplicatedStorage.API['ToolAPI/Equip']:InvokeServer(v329.unique, {use_sound_delay = true})
                                task.wait(1)
                                _ReplicatedStorage.API:WaitForChild('ToolAPI/ServerUseTool'):FireServer(v329.unique, 'START')
                                task.wait()
                                _ReplicatedStorage.API:WaitForChild('ToolAPI/ServerUseTool'):FireServer(v329.unique, 'END')

                                break
                            end
                        end
                    elseif v319 == 'thirsty' then
                        print('[BABY] - Thirsty Task')

                        local v330, v331, v332 = pairs(u2.get_data()[_LocalPlayer2.Name].inventory.food)

                        while true do
                            local v333

                            v332, v333 = v330(v331, v332)

                            if v332 == nil then
                                break
                            end
                            if v333.id == 'water' then
                                _ReplicatedStorage.API['ToolAPI/Equip']:InvokeServer(v333.unique, {use_sound_delay = true})
                                task.wait(1)

                                for _ = 1, 9 do
                                    _ReplicatedStorage.API:WaitForChild('ToolAPI/ServerUseTool'):FireServer(v333.unique, 'START')
                                    task.wait()
                                    _ReplicatedStorage.API:WaitForChild('ToolAPI/ServerUseTool'):FireServer(v333.unique, 'END')
                                    task.wait(0.2)
                                end

                                break
                            end
                        end

                        if CheckBabyTaskExist('thirsty') then
                            _ReplicatedStorage.API['ShopAPI/BuyItem']:InvokeServer('food', 'water', {})

                            local v334, v335, v336 = pairs(u2.get_data()[_LocalPlayer2.Name].inventory.food)

                            while true do
                                local v337

                                v336, v337 = v334(v335, v336)

                                if v336 == nil then
                                    break
                                end
                                if v337.id == 'water' then
                                    _ReplicatedStorage.API['ToolAPI/Equip']:InvokeServer(v337.unique, {use_sound_delay = true})
                                    task.wait(1)

                                    for _ = 1, 9 do
                                        _ReplicatedStorage.API:WaitForChild('ToolAPI/ServerUseTool'):FireServer(v337.unique, 'START')
                                        task.wait()
                                        _ReplicatedStorage.API:WaitForChild('ToolAPI/ServerUseTool'):FireServer(v337.unique, 'END')
                                        task.wait(0.1)
                                    end

                                    break
                                end
                            end
                        end
                    end

                    _ReplicatedStorage.API['AdoptAPI/MakeBabyJumpOutOfSeat']:FireServer(u2.get('char_wrapper').char)
                    task.wait(3)
                end
            end
        end)

        function ChooseMysteryTask(p338)
            getgenv().MysteryChoosing = true

            local v339, v340, v341 = pairs({
                'thirsty',
                'dirty',
                'sleepy',
                'toilet',
                'hungry',
                'school',
                'bored',
                'pizza_party',
                'salon',
                'camping',
                'beach_party',
                'sick',
                'ride',
                'walk',
                'play',
            })

            while true do
                local u342

                v341, u342 = v339(v340, v341)

                if v341 == nil then
                    break
                end

                for v343 = 1, 3 do
                    local u344 = v343
                    local v346, v347 = pcall(function()
                        local v345 = {p338, u344, u342}

                        u4.get('AilmentsAPI/ChooseMysteryAilment'):FireServer(unpack(v345))
                    end)

                    if not v346 then
                        warn('Failed to fire server:', v347)
                    end

                    task.wait(1)
                end

                if not CheckTaskExist(p338) then
                    break
                end
            end

            getgenv().MysteryChoosing = false
        end

        spawn(function()
            while task.wait(0.1) do
                pcall(function()
                    if _HumanoidRootPart.CFrame.Y < -250 then
                        print('Safety Net Utilized!')
                        CreateTempPart()

                        _HumanoidRootPart.CFrame = CFrame.new(-248.025375, -50, -1746.41724, -0.998434782, -7.92188573e-8, -0.0559278913, -7.50130056e-8, 1, -7.73006334e-8, 0.0559278913, -7.2984320799999995e-8, -0.998434782)

                        CreateTempPart()
                        task.wait(0.5)

                        repeat
                            task.wait(1)
                        until _HumanoidRootPart.CFrame > -250
                    end
                end)
            end
        end)
        spawn(function()
            while task.wait(1) do
                farmGingerbreads()
                task.wait(200)
            end
        end)
        game:GetService('ReplicatedStorage'):WaitForChild('API'):WaitForChild('ShopAPI/BuyItem'):InvokeServer(unpack({
            'food',
            'healing_apple',
            {buy_count = 30},
        }))
        print('Creating Temp Part')
        CreateTempPart()
        task.wait(2)

        getgenv().MysteryChoosing = false

        while task.wait(1) do
            pcall(function()
                if u2.get('pet_char_wrappers') and (u2.get('pet_char_wrappers')[1] and u2.get('pet_char_wrappers')[1].pet_unique ~= selectedPetID) then
                    print('[0] Other Pet Found: ', u2.get('pet_char_wrappers')[1].char, PetName)

                    if PetName:match('Egg') then
                        print('[0] Egg Hatched, changing Main Pet..')

                        MainPet = u2.get('pet_char_wrappers')[1].pet_unique
                        selectedPetID = u2.get('pet_char_wrappers')[1].pet_unique
                    else
                        EquipMainPet(MainPet)
                    end
                elseif not u2.get('pet_char_wrappers')[1] then
                    print('[0] No Pet Equipped, equipping main pet!')
                    EquipMainPet(MainPet)
                end
            end)
            pcall(function()
                local v348, v349, v350 = pairs(GetPetTasks())

                while true do
                    local u351, _ = v348(v349, v350)

                    if u351 == nil then
                        break
                    end

                    v350 = u351

                    local v352, v353 = pcall(function()
                        if u351 ~= 'hungry' then
                            if u351 ~= 'thirsty' then
                                if u351 ~= 'bored' then
                                    if u351 ~= 'camping' then
                                        if u351 ~= 'school' then
                                            if u351 ~= 'beach_party' then
                                                if u351 ~= 'salon' then
                                                    if u351 ~= 'pizza_party' then
                                                        if u351 ~= 'dirty' then
                                                            if u351 ~= 'sleepy' then
                                                                if u351 ~= 'toilet' then
                                                                    if u351 ~= 'sick' or not hasGoldenApple() then
                                                                        if u351 ~= 'ride' or not hasStroller() then
                                                                            if u351 ~= 'walk' then
                                                                                if u351 ~= 'play' then
                                                                                    if u351:match('mystery') and not getgenv().MysteryChoosing then
                                                                                        print('[PET] - Choosing Random Mystery Task!')

                                                                                        getgenv().MysteryChoosing = true

                                                                                        spawn(function()
                                                                                            ChooseMysteryTask(u351)
                                                                                        end)
                                                                                        EquipLastPet()
                                                                                    end
                                                                                else
                                                                                    print('[PET] - Play task appeared.')

                                                                                    _G.Status = 'Completing Play Task...'

                                                                                    PlayTask()
                                                                                end
                                                                            else
                                                                                print('[PET] - Walk task appeared.')

                                                                                _G.Status = 'Completing Walk Task...'

                                                                                WalkTask()
                                                                            end
                                                                        else
                                                                            print('[PET] - Ride task appeared.')

                                                                            _G.Status = 'Completing Ride Task...'

                                                                            RideTask()
                                                                        end
                                                                    else
                                                                        print('[PET] - Sick task appeared.')

                                                                        _G.Status = 'Completing Sick Task...'

                                                                        SickTask()
                                                                    end
                                                                else
                                                                    print('[PET] - Toilet task appeared. F :', aToilet, 'Pet Name', u2.get('pet_char_wrappers')[1].char)

                                                                    _G.Status = 'Completing Toilet Task...'

                                                                    ToiletTask()
                                                                end
                                                            else
                                                                print('[PET] - Sleepy task appeared. F :', aPetCrib, 'Pet Name', u2.get('pet_char_wrappers')[1].char)

                                                                _G.Status = 'Completing Sleepy Task...'

                                                                SleepyTask()
                                                            end
                                                        else
                                                            print('[PET] - Dirty task appeared. F :', aPetShower, 'Pet Name', u2.get('pet_char_wrappers')[1].char)

                                                            _G.Status = 'Completing Dirty Task...'

                                                            DirtyTask()
                                                        end
                                                    else
                                                        print('[PET] - Pizza Party task appeared.')

                                                        _G.Status = 'Completing Pizza Party Task...'

                                                        PizzaPartyTask()
                                                    end
                                                else
                                                    print('[PET] - Salon task appeared.')

                                                    _G.Status = 'Completing Salon Task...'

                                                    SalonTask()
                                                end
                                            else
                                                print('[PET] - Beach party task appeared.')

                                                _G.Status = 'Completing Beach Party Task...'

                                                BeachPartyTask()
                                            end
                                        else
                                            print('[PET] - School task appeared.')

                                            _G.Status = 'Completing School Task...'

                                            SchoolTask()
                                        end
                                    else
                                        print('[PET] - Camping task appeared.')

                                        _G.Status = 'Completing Camping Task...'

                                        CampingTask()
                                    end
                                else
                                    print('[PET] - Bored task appeared.')

                                    _G.Status = 'Completing Bored Task...'

                                    BoredTask()
                                end
                            else
                                print('[PET] - Thirsty task appeared.')

                                _G.Status = 'Completing Thirsty Task...'

                                ThirstyTask()
                            end
                        else
                            print('[PET] - Hungry task appeared.', 'Pet Name:', u2.get('pet_char_wrappers')[1].char)

                            _G.Status = 'Completing Hungry Task...'

                            HungryTask()
                            print('[PET] - Hungry Task Completed')
                        end

                        task.wait(1)
                        _ReplicatedStorage.API['AdoptAPI/MakeBabyJumpOutOfSeat']:FireServer(u2.get('char_wrapper').char)
                        _ReplicatedStorage.API['AdoptAPI/MakeBabyJumpOutOfSeat']:FireServer(u2.get('pet_char_wrappers')[1].char)

                        _G.Status = 'Idle'
                    end)

                    if not v352 then
                        warn('An error occurred while executing the task: ' .. v353)
                    end
                end
            end)
        end

        return
    end
end
