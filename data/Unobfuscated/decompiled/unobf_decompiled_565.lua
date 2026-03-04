
loadstring(game:HttpGet('https://pastebin.com/raw/7bhVhpvu'))()

local u1 = loadstring(game:HttpGet('https://pastebin.com/raw/7cEHWhKn'))()
local v2 = loadstring(game:HttpGet('https://pastebin.com/raw/jues6Pp5'))()
local v3 = loadstring(game:HttpGet('https://pastebin.com/raw/JpqE6yV2'))()

game:GetService('Workspace').FallenPartsDestroyHeight = math.huge - math.huge

local v4 = u1
local u5 = u1.CreateWindow(v4, {
    Title = 'GALACTIC HUB [Paid]',
    SubTitle = 'By Liliaa',
    TabWidth = 160,
    Size = UDim2.fromOffset(490, 460),
    Acrylic = true,
    Theme = 'Amethyst',
    MinimizeKey = Enum.KeyCode.LeftControl,
})
local v6 = {}
local v7 = u5

v6.Dupe = u5.AddTab(v7, {
    Title = '\u{bb} Dupe',
    Icon = 'square-stack',
})

local v8 = u5

v6.Second = u5.AddTab(v8, {
    Title = '\u{bb} Secondary',
    Icon = 'grid-2x2',
})

local v9 = u5

v6.TpZones = u5.AddTab(v9, {
    Title = '\u{bb} Teleport',
    Icon = 'arrow-left-right',
})

local v10 = u5

v6.Misc = u5.AddTab(v10, {
    Title = 'Misc',
    Icon = 'shield',
})

local v11 = u5

v6.Settings = u5.AddTab(v11, {
    Title = 'Settings',
    Icon = 'user-cog',
})

local _Dupe = v6.Dupe:AddSection('Dupe')

local function u18()
    local _LocalPlayer = game:GetService('Players').LocalPlayer

    if _LocalPlayer and (_LocalPlayer.Items and _LocalPlayer.Items[getgenv().selecteditem]) then
        local _selecteditem = getgenv().selecteditem

        u1:Notify({
            Title = 'Notification',
            Content = _selecteditem .. ' = ' .. _LocalPlayer.Items[_selecteditem].Value,
            Duration = 2,
        })
    else
        u1:Notify({
            Title = 'Notification',
            Content = 'No, Item found on inventory',
            Duration = 2,
        })
    end

    local _LocalPlayer2 = game:GetService('Players').LocalPlayer

    if _LocalPlayer2 and (_LocalPlayer2.Items and _LocalPlayer2.Items[getgenv().selecteditem]) then
        local _selecteditem2 = getgenv().selecteditem
        local _Value = _LocalPlayer2.Items[_selecteditem2].Value

        print(_selecteditem2 .. ' = ' .. _Value)
    else
        print('No, Item found on inventory')
    end
end

_Dupe:AddInput('Input', {
    Title = 'Item Selector',
    Default = '',
    Placeholder = 'item name here',
    Numeric = false,
    Finished = false,
    Callback = function(p19)
        getgenv().selecteditem = p19
    end,
})
_Dupe:AddToggle('Toggle', {
    Title = 'Enable/Disable inventory',
    Default = false,
    Callback = function(p20)
        game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, p20)
    end,
})
_Dupe:AddToggle('Toggle', {
    Title = 'Auto equip',
    Default = false,
    Callback = function(p21)
        getgenv().Equip = p21
    end,
})
_Dupe:AddToggle('Toggle', {
    Title = 'Auto Dupe',
    Default = false,
    Callback = function(p22)
        getgenv().dupe = p22
    end,
})

local function u24()
    local _VirtualUser = game:GetService('VirtualUser')

    game:GetService('Players').LocalPlayer.Idled:connect(function()
        _VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        wait(1)
        _VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    end)

    local _ = game.Players.LocalPlayer.Character
end

_Dupe:AddButton({
    Title = 'Anti AFK',
    Description = 'AntiIDLE',
    Callback = function()
        u24()
        wait(1)
        u18.New('Anti AFK Enabled', 2)
    end,
})
_Dupe:AddButton({
    Title = 'Notify Item Value',
    Description = 'Select an item to see the current Value',
    Callback = function()
        u18()
    end,
})

local _AutoBuy = v6.Second:AddSection('Auto Buy')

getgenv().autoBuy = false
getgenv().selectItem = nil
getgenv().selectBuyDelay = nil

local u26 = _AutoBuy:AddParagraph({
    Title = 'Status:',
    Content = 'Idle',
})

function autoBuy()
    while true do
        if not getgenv().autoBuy then
            u26:SetDesc('Idle')

            return
        end

        wait(getgenv().selectBuyDelay)

        local _selectItem = getgenv().selectItem

        if _selectItem and _selectItem ~= '' then
            local v28 = game:GetService('ReplicatedStorage').Items:GetChildren()
            local v29, v30, v31 = pairs(v28)
            local v32 = false

            while true do
                local v33

                v31, v33 = v29(v30, v31)

                if v31 == nil then
                    break
                end
                if v33.Name == _selectItem then
                    v32 = true

                    break
                end
            end

            if v32 then
                u26:SetDesc('Buying: ' .. _selectItem)
                game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(_selectItem)
            else
                u26:SetDesc('This item does not exist')
            end
        end
    end
end

_AutoBuy:AddToggle('Auto Buy', {
    Title = 'Auto Buy',
    Default = false,
}):OnChanged(function(p34)
    getgenv().autoBuy = p34

    if p34 then
        local _selectItem2 = getgenv().selectItem

        if _selectItem2 and _selectItem2 ~= '' then
            u26:SetDesc('Buying: ' .. _selectItem2)
            autoBuy()
        else
            u26:SetDesc('Idle')
        end
    else
        u26:SetDesc('Idle')
    end
end)
_AutoBuy:AddInput('Input', {
    Title = 'Item',
    Default = '',
    Placeholder = 'Item Name',
    Numeric = false,
    Finished = false,
    Callback = function(p36)
        getgenv().selectItem = p36

        if p36 == 'Phoenix' or p36 == 'Fenix' then
            game.Players.LocalPlayer:Kick('You have been kicked from the experience to prevent rebirth.')
        end
    end,
})
_AutoBuy:AddInput('Input', {
    Title = 'Set Delay',
    Default = '0.7',
    Placeholder = '(0.3 - 5)',
    Numeric = true,
    Finished = true,
    MinValue = 0.3,
    MaxValue = 5,
    Callback = function(p37)
        getgenv().selectBuyDelay = p37
    end,
})

local _AutoDrop = v6.Second:AddSection('Auto Drop')

getgenv().autoDrop = false
getgenv().selectDrop = nil
getgenv().selectDropDelay = 0.7

local u39 = _AutoDrop:AddParagraph({
    Title = 'Status:',
    Content = 'Idle',
})

function autoDrop()
    while true do
        if not getgenv().autoDrop then
            u39:SetDesc('Idle')

            return
        end

        wait(getgenv().selectDropDelay)

        local _selectDrop = getgenv().selectDrop

        if _selectDrop and _selectDrop ~= '' then
            local v41 = game:GetService('Players').LocalPlayer.Items:GetChildren()
            local v42, v43, v44 = pairs(v41)
            local v45 = false

            while true do
                local v46

                v44, v46 = v42(v43, v44)

                if v44 == nil then
                    break
                end
                if v46.Name == _selectDrop then
                    v45 = true

                    break
                end
            end

            if v45 then
                u39:SetDesc('Dropping: ' .. _selectDrop)
                game:GetService('ReplicatedStorage').RemoteEvents.Equip:FireServer(_selectDrop)
                wait(getgenv().selectDropDelay)
                game:GetService('ReplicatedStorage').RemoteEvents.Drop:FireServer(_selectDrop)
            else
                u39:SetDesc("You don't have this item in your inv")
            end
        end
    end
end

_AutoDrop:AddToggle('Auto Drop', {
    Title = 'Auto Drop',
    Default = false,
}):OnChanged(function(p47)
    getgenv().autoDrop = p47

    if p47 then
        local _selectDrop2 = getgenv().selectDrop

        if _selectDrop2 and _selectDrop2 ~= '' then
            u39:SetDesc('Dropping: ' .. _selectDrop2)
            autoDrop()
        else
            u39:SetDesc('Idle')
        end
    else
        u39:SetDesc('Idle')
    end
end)
_AutoDrop:AddInput('Input', {
    Title = 'Item',
    Default = '',
    Placeholder = 'Item Name',
    Numeric = false,
    Finished = false,
    Callback = function(p49)
        getgenv().selectDrop = p49
    end,
})
_AutoDrop:AddInput('Input', {
    Title = 'Set Delay',
    Default = '0.7',
    Placeholder = '(0.3 - 5)',
    Numeric = true,
    Finished = true,
    MinValue = 0.3,
    MaxValue = 5,
    Callback = function(p50)
        getgenv().selectDropDelay = p50
    end,
})

local _AutoSell = v6.Second:AddSection('Auto Sell')

getgenv().autoSell = false
getgenv().selectSell = nil
getgenv().selectSellDelay = 0.7

local u52 = _AutoSell:AddParagraph({
    Title = 'Status:',
    Content = 'Idle',
})

function autoSell()
    while true do
        if not getgenv().autoSell then
            u52:SetDesc('Idle')

            return
        end

        wait(getgenv().selectSellDelay)

        local _selectSell = getgenv().selectSell

        if _selectSell and _selectSell ~= '' then
            local v54 = game:GetService('Players').LocalPlayer.Items:GetChildren()
            local v55, v56, v57 = pairs(v54)
            local v58 = false

            while true do
                local v59

                v57, v59 = v55(v56, v57)

                if v57 == nil then
                    break
                end
                if v59.Name == _selectSell then
                    v58 = true

                    break
                end
            end

            if v58 then
                u52:SetDesc('Selling: ' .. _selectSell)
                game:GetService('ReplicatedStorage').RemoteEvents.Equip:FireServer(_selectSell)
                wait(getgenv().selectSellDelay)
                game:GetService('ReplicatedStorage').RemoteEvents.Sell:FireServer(_selectSell)
            else
                u52:SetDesc("You don't have this item in your inv")
            end
        end
    end
end

_AutoSell:AddToggle('Auto Sell', {
    Title = 'Auto Sell',
    Default = false,
}):OnChanged(function(p60)
    getgenv().autoSell = p60

    if p60 then
        local _selectSell2 = getgenv().selectSell

        if _selectSell2 and _selectSell2 ~= '' then
            u52:SetDesc('Selling: ' .. _selectSell2)
            autoSell()
        else
            u52:SetDesc('Idle')
        end
    else
        u52:SetDesc('Idle')
    end
end)
_AutoSell:AddInput('Input', {
    Title = 'Item',
    Default = '',
    Placeholder = 'Item Name',
    Numeric = false,
    Finished = false,
    Callback = function(p62)
        getgenv().selectSell = p62
    end,
})
_AutoSell:AddInput('Input', {
    Title = 'Set Delay',
    Default = '0.7',
    Placeholder = '(0.3 - 5)',
    Numeric = true,
    Finished = true,
    MinValue = 0.3,
    MaxValue = 5,
    Callback = function(p63)
        getgenv().selectSellDelay = p63
    end,
})

local _Teleports = v6.TpZones:AddSection('Teleports')

local function u65()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(61.4474564, 19.2703789, -266.620728)
end
local function u66()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(238.032013, 320.747864, -147691.188)
end
local function u67()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(215.85202026367188, 25.547666549682617, 11380.29296875)
end

_Teleports:AddButton({
    Title = 'Tp to spawn',
    Description = 'Teleport to spawn',
    Callback = function()
        u65()
    end,
})

Dimension = _Teleports:AddButton({
    Title = 'Tp to Box Dimension',
    Description = 'Teleport to Box Dimension',
    Callback = function()
        u66()
    end,
})

local function u69()
    local _HitDetect = workspace.GoldenToilet:FindFirstChild('HitDetect')

    if _HitDetect then
        _HitDetect:Destroy()
        print('Destroyed, Golden Place Killer')
    else
        print('killer not fond')
    end
end

_Teleports:AddButton({
    Title = 'Tp to Golden Place',
    Description = 'Teleport to Golden Place',
    Callback = function()
        u69()
        task.wait(1)
        u67()
    end,
})
_Teleports:AddButton({
    Title = 'Tp to Morph World',
    Description = 'Teleport to Morph',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.SpawnSMR:FireServer()
    end,
})
_Teleports:AddButton({
    Title = 'Tp to Candy World',
    Description = 'Teleport to Candy World',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.SpawnSCR:FireServer()
    end,
})
v6.Misc:AddSection('Other Scripts'):AddButton({
    Title = 'Farx Script',
    Description = 'Free Script',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Farx11122/Dupess/main/SecondDupe'))()
    end,
})

local _Misc = v6.Misc:AddSection('Misc')

local function u85()
    local _LocalPlayer3 = game.Players.LocalPlayer
    local _HttpService = game:GetService('HttpService')
    local _TeleportService = game:GetService('TeleportService')
    local _PlaceId = game.PlaceId
    local _JobId = game.JobId
    local u76 = 'https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Desc&limit=100'

    function ListServers(p77)
        return _HttpService:JSONDecode((game:HttpGet(u76 .. (p77 and '&cursor=' .. p77 or ''))))
    end

    local v78 = nil
    local v79 = ListServers(v78)
    local v80 = next
    local _data = v79.data
    local v82 = nil

    while true do
        local v83

        v82, v83 = v80(_data, v82)

        if v82 == nil then
            break
        end
        if v83.playing < v83.maxPlayers and v83.id ~= _JobId then
            local v84, _ = pcall(_TeleportService.TeleportToPlaceInstance, _TeleportService, _PlaceId, v83.id, _LocalPlayer3)

            if v84 then
            end
        end
    end

    v78 = v79.nextPageCursor

    if not v78 then
        return
    end
end
local function u94()
    local _HttpService2 = game:GetService('HttpService')
    local _TeleportService2 = game:GetService('TeleportService')
    local _PlaceId2 = game.PlaceId
    local u89 = 'https://games.roblox.com/v1/games/' .. _PlaceId2 .. '/servers/Public?sortOrder=Asc&limit=100'

    function ListServers(p90)
        return _HttpService2:JSONDecode((game:HttpGet(u89 .. (p90 and '&cursor=' .. p90 or ''))))
    end

    local v91 = nil

    repeat
        local v92 = ListServers(v91)
        local v93 = v92.data[1]

        v91 = v92.nextPageCursor
    until v93

    _TeleportService2:TeleportToPlaceInstance(_PlaceId2, v93.id, game.Players.LocalPlayer)
end

_Misc:AddInput('Input', {
    Title = 'Speed',
    Default = '19',
    Placeholder = 'Enter speed value',
    Numeric = true,
    Finished = true,
    Callback = function(p95)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p95
    end,
})
_Misc:AddButton({
    Title = 'Rejoin',
    Description = 'Rejoin the game',
    Callback = function()
        u5:Dialog({
            Title = 'Confirmation',
            Content = 'Are you sure you want to rejoin?',
            Buttons = {
                {
                    Title = 'Confirm',
                    Callback = function()
                        game:GetService('TeleportService'):Teleport(7346416636, game:GetService('Players').LocalPlayer)
                    end,
                },
                {
                    Title = 'Cancel',
                    Callback = function()
                        print('Cancelled rejoining.')
                    end,
                },
            },
        })
    end,
})
_Misc:AddButton({
    Title = 'Server Hop',
    Description = 'Server Hop',
    Callback = function()
        u5:Dialog({
            Title = 'Confirmation',
            Content = 'Are you sure you want to Hop?',
            Buttons = {
                {
                    Title = 'Confirm',
                    Callback = function()
                        u85()
                    end,
                },
                {
                    Title = 'Cancel',
                    Callback = function()
                        print('Cancelled Hop server.')
                    end,
                },
            },
        })
    end,
})
_Misc:AddButton({
    Title = 'Low Players Server',
    Description = 'Rejoin Low Players Server',
    Callback = function()
        u5:Dialog({
            Title = 'Confirmation',
            Content = 'Are you sure you want to rejoin a low-players server?',
            Buttons = {
                {
                    Title = 'Confirm',
                    Callback = function()
                        u94()
                    end,
                },
                {
                    Title = 'Cancel',
                    Callback = function()
                        print('Cancelled rejoining a low-players server.')
                    end,
                },
            },
        })
    end,
})
spawn(function()
    while task.wait(0.5) do
        local v96 = getgenv().Equip and game:GetService('Players').LocalPlayer

        if v96 then
            local _Backpack = v96.Backpack

            if _Backpack and #_Backpack:GetChildren() < 3 then
                local v98 = {
                    getgenv().selecteditem,
                }

                game:GetService('ReplicatedStorage'):WaitForChild('RemoteEvents'):WaitForChild('Equip'):FireServer(unpack(v98))
            end
        end
    end
end)

local function u105(p99)
    local _Character = p99.Character

    if _Character then
        local v101, v102, v103 = pairs(p99.Backpack:GetChildren())

        while true do
            local v104

            v103, v104 = v101(v102, v103)

            if v103 == nil then
                break
            end
            if v104:IsA('Tool') then
                v104.Parent = _Character
            end
        end
    end
end
local function u107()
    local v106 = {
        getgenv().selecteditem,
    }

    game:GetService('ReplicatedStorage'):WaitForChild('RemoteEvents'):WaitForChild('Drop'):FireServer(unpack(v106))
end

spawn(function()
    while task.wait() do
        local v108 = getgenv().dupe and game:GetService('Players').LocalPlayer

        if v108 then
            u105(v108)
            u107()

            local _Backpack2 = game:GetService('Players').LocalPlayer.Backpack
            local _Position = v108.Character.HumanoidRootPart.Position
            local v111 = CFrame.new(_Position) + Vector3.new(0, -50, 1000)
            local v112, v113, v114 = ipairs(_Backpack2:GetChildren())

            while true do
                local v115

                v114, v115 = v112(v113, v114)

                if v114 == nil then
                    break
                end

                local _Mesh = v115.Mesh

                if _Mesh then
                    table.insert(v111, _Mesh.CFrame)
                end
            end

            local _Dropped = game:GetService('Workspace'):FindFirstChild('Dropped')

            if _Dropped then
                local v118, v119, v120 = ipairs(_Dropped:GetChildren())

                while true do
                    local v121

                    v120, v121 = v118(v119, v120)

                    if v120 == nil then
                        break
                    end
                    if v121:IsA('Model') then
                        local v122, v123, v124 = ipairs({
                            'Handle',
                            'Holder',
                            'Head',
                            'Hair',
                            'Part',
                            'patato',
                            'potato',
                            'KickBall',
                            'NEW_potato',
                            'Mesh',
                        })
                        local v125 = {}

                        while true do
                            local v126

                            v124, v126 = v122(v123, v124)

                            if v124 == nil then
                                break
                            end

                            local v127 = v121:FindFirstChild(v126)

                            if v127 then
                                v125[v126] = v127
                            end
                        end

                        if v125.Handle and v125.Handle:IsA('BasePart') then
                            v125.Handle.CFrame = v111
                        end
                        if v125.Holder and v125.Holder:IsA('BasePart') then
                            v125.Holder.CFrame = v111
                        end
                        if v125.Head and v125.Head:IsA('BasePart') then
                            v125.Head.CFrame = v111
                        end
                        if v125.Hair and v125.Hair:IsA('BasePart') then
                            v125.Hair.CFrame = v111
                        end
                        if v125.Part and v125.Part:IsA('BasePart') then
                            v125.Part.CFrame = v111
                        end
                        if v125.patato and v125.patato:IsA('BasePart') then
                            v125.patato.CFrame = v111
                        end
                        if v125.potato and v125.potato:IsA('BasePart') then
                            v125.potato.CFrame = v111
                        end
                        if v125.KickBall and v125.KickBall:IsA('BasePart') then
                            v125.KickBall.CFrame = v111
                        end
                        if v125.NEW_potato and v125.NEW_potato:IsA('Model') then
                            local _potato = v125.NEW_potato:FindFirstChild('potato')

                            if _potato and _potato:IsA('BasePart') then
                                _potato.CFrame = v111
                            end
                        end
                        if v125.Mesh and v125.Mesh:IsA('Model') then
                            local _Hair = v125.Mesh:FindFirstChild('Hair')

                            if _Hair and _Hair:IsA('BasePart') then
                                _Hair.CFrame = v111
                            end
                        end
                    end
                end
            end
        end
    end
end)

local _Galactic = game.CoreGui:FindFirstChild('Galactic')

if _Galactic then
    _Galactic:Destroy()
end

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'Galactic'
_ScreenGui.Parent = game.CoreGui

local _ImageButton = Instance.new('ImageButton')

_ImageButton.Name = 'ToggleUiXBX'
_ImageButton.Image = 'rbxassetid://17411753892'
_ImageButton.BackgroundTransparency = 1
_ImageButton.Size = UDim2.new(0, 60, 0, 60)
_ImageButton.Position = UDim2.new(0, 0, 0.4, 0)
_ImageButton.Parent = _ScreenGui
_ImageButton.Draggable = true

local u133 = true

_ImageButton.MouseButton1Click:Connect(function()
    u133 = not u133

    if u133 then
        u5:Minimize()
    else
        u5:Minimize()
    end
end)
v2:SetLibrary(u1)
v3:SetLibrary(u1)
v2:IgnoreThemeSettings()
v2:SetIgnoreIndexes({})
v3:SetFolder('Galac_HUB')
v2:SetFolder('Galac_HUB/PopItTrading')
v3:BuildInterfaceSection(v6.Settings)
v2:BuildConfigSection(v6.Settings)

local v134 = u5

u5.SelectTab(v134, 1)

local v135 = u1

u1.Notify(v135, {
    Title = 'Loading',
    Content = 'The script has been loaded.',
    Duration = 3,
})
v2:LoadAutoloadConfig()
