
local _MuscleLegendAdopt = loadstring(game:HttpGet('https://raw.githubusercontent.com/memejames/elerium-v2-ui-library//main/Library', true))():AddWindow('Muscle Legend Adopt', {
    main_color = Color3.fromRGB(64, 64, 64),
    min_size = Vector2.new(360, 360),
    can_resize = false,
})
local _Main = _MuscleLegendAdopt:AddTab('Main')

_Main:AddButton('Anti Crash', function()
    wait(0.5)

    local _ScreenGui = Instance.new('ScreenGui')
    local _TextLabel = Instance.new('TextLabel')
    local _Frame = Instance.new('Frame')
    local _TextLabel2 = Instance.new('TextLabel')
    local _TextLabel3 = Instance.new('TextLabel')

    _ScreenGui.Parent = game.CoreGui
    _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _TextLabel.Parent = _ScreenGui
    _TextLabel.Active = true
    _TextLabel.BackgroundColor3 = Color3.new(0.176471, 0.176471, 0.176471)
    _TextLabel.Draggable = true
    _TextLabel.Position = UDim2.new(0.698610067, 0, 0.098096624, 0)
    _TextLabel.Size = UDim2.new(0, 370, 0, 52)
    _TextLabel.Font = Enum.Font.SourceSansSemibold
    _TextLabel.Text = 'Anti Afk'
    _TextLabel.TextColor3 = Color3.new(0, 1, 1)
    _TextLabel.TextSize = 22
    _Frame.Parent = _TextLabel
    _Frame.BackgroundColor3 = Color3.new(0.196078, 0.196078, 0.196078)
    _Frame.Position = UDim2.new(0, 0, 1.0192306, 0)
    _Frame.Size = UDim2.new(0, 370, 0, 107)
    _TextLabel2.Parent = _Frame
    _TextLabel2.BackgroundColor3 = Color3.new(0.176471, 0.176471, 0.176471)
    _TextLabel2.Position = UDim2.new(0, 0, 0.800455689, 0)
    _TextLabel2.Size = UDim2.new(0, 370, 0, 21)
    _TextLabel2.Font = Enum.Font.Arial
    _TextLabel2.Text = 'Made by luca#5432'
    _TextLabel2.TextColor3 = Color3.new(0, 1, 1)
    _TextLabel2.TextSize = 20
    _TextLabel3.Parent = _Frame
    _TextLabel3.BackgroundColor3 = Color3.new(0.176471, 0.176471, 0.176471)
    _TextLabel3.Position = UDim2.new(0, 0, 0.158377, 0)
    _TextLabel3.Size = UDim2.new(0, 370, 0, 44)
    _TextLabel3.Font = Enum.Font.ArialBold
    _TextLabel3.Text = 'Status: Active'
    _TextLabel3.TextColor3 = Color3.new(0, 1, 1)
    _TextLabel3.TextSize = 20

    local _VirtualUser = game:GetService('VirtualUser')

    game:GetService('Players').LocalPlayer.Idled:Connect(function()
        _VirtualUser:CaptureController()
        _VirtualUser:ClickButton2(Vector2.new())

        _TextLabel3.Text = 'Roblox tried kicking you, but I didn\u{2019}t let them!'

        wait(2)

        _TextLabel3.Text = 'Status : Active'
    end)
end)
_Main:AddButton('Destroy Ad teleport', function()
    local _RobloxForwardPortals = workspace:FindFirstChild('RobloxForwardPortals')

    if _RobloxForwardPortals then
        _RobloxForwardPortals:Destroy()
        print("Part 'RobloxForwardPortals' has been destroyed.")
    else
        print("Part 'RobloxForwardPortals' not found.")
    end
end)

local _RockTeleports = _Main:AddFolder('Rock Teleports')

_RockTeleports:AddButton('Tiny Rock', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(17.6410236, -1.30998898, 2106.48926)
end)
_RockTeleports:AddButton('Frozen Rock', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2551.75854, -0.359962642, -243.308777)
end)
_RockTeleports:AddButton('Mystic Rock', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(2186.14111, -0.359961987, 1250.59802)
end)
_RockTeleports:AddButton('Inferno Rock', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-7262.18701, -0.359961987, -1259.24426)
end)
_RockTeleports:AddButton('Legend Rock', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(4140.41797, 987.453186, -4089.34937)
end)
_RockTeleports:AddButton('Muscle King Rock', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-8971.56641, 27.4031715, -6061.27734)
end)

local _IslandsTeleports = _Main:AddFolder('Islands Teleports')

_IslandsTeleports:AddButton('Beach', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-11, 5, -178)
end)
_IslandsTeleports:AddButton('Legends', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(4603, 989, -3898)
end)
_IslandsTeleports:AddButton('Muscle', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-8626, 15, -5730)
end)
_IslandsTeleports:AddButton('Tiny', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-38, 5, 1884)
end)
_IslandsTeleports:AddButton('Secret', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2596, -1, 5738)
end)
_IslandsTeleports:AddButton('Inferno', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-6759, 5, -1285)
end)
_IslandsTeleports:AddButton('Frost', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2623, 5, -409)
end)
_IslandsTeleports:AddButton('Mythical', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(2251, 5, 1073)
end)

local _Kill = _MuscleLegendAdopt:AddTab('Kill')
local u13 = {}

_Kill:AddButton('Speed Punch', function()
    local _LocalPlayer = game.Players.LocalPlayer
    local v15 = _LocalPlayer.Backpack:FindFirstChild('Punch') or _LocalPlayer.Character:FindFirstChild('Punch')

    if v15 and v15:FindFirstChild('attackTime') then
        v15.attackTime.Value = 0
    end
end)

local u16 = false

_Kill:AddSwitch('Auto Punch', function(p17)
    u16 = p17

    if u16 then
        spawn(function()
            while u16 do
                local _LocalPlayer2 = game.Players.LocalPlayer
                local v19 = _LocalPlayer2.Backpack:FindFirstChild('Punch') or _LocalPlayer2.Character:FindFirstChild('Punch')

                if v19 and v19.Parent ~= _LocalPlayer2.Character then
                    v19.Parent = _LocalPlayer2.Character
                end
                if v19 then
                    v19:Activate()
                end

                wait(0.01)
            end
        end)
    end
end)
_Kill:AddSwitch('Auto Kill', function(p20)
    while p20 do
        local v21, v22, v23 = pairs(game:GetService('Players'):GetPlayers())

        while true do
            local v24

            v23, v24 = v21(v22, v23)

            if v23 == nil then
                break
            end
            if v24.Character and (v24.Character:FindFirstChild('Head') and not u13[v24.Name]) then
                v24.Character.Head.CFrame = game.Players.LocalPlayer.Character.RightHand.CFrame * CFrame.new(0, 0, 0)
            end
        end

        wait(0.1)
    end
end)
_Kill:AddTextBox('Whitelist', function(p25)
    u13[p25] = true
end)
_Kill:AddButton('Clear Whitelist', function()
    u13 = {}
end)

local u26 = ''
local u27 = false

_Kill:AddTextBox('Write Player Name to kill', function(p28)
    u26 = p28
end)
_Kill:AddSwitch('Kill Player', function(p29)
    u27 = p29

    while u27 do
        if u26 ~= '' then
            local v30 = game:GetService('Players'):FindFirstChild(u26)

            if v30 and v30.Character and v30.Character:FindFirstChild('Head') then
                v30.Character.Head.CFrame = game.Players.LocalPlayer.Character.RightHand.CFrame * CFrame.new(0, 0, 0)
            end
        end

        wait(0.1)
    end
end)
_Kill:AddButton('Clear Player', function()
    u26 = ''
end)
_Kill:AddLabel('--------------')

local u31 = nil

_Kill:AddTextBox('Enter Player Username', function(p32)
    u31 = game.Players:FindFirstChild(p32)

    if u31 then
        print('Player found: ' .. u31.Name)
    else
        print('Player not found.')
    end
end)
_Kill:AddSwitch('Spy Player', function(p33)
    if p33 and u31 then
        local _CurrentCamera = game.Workspace.CurrentCamera

        _CurrentCamera.CameraSubject = u31.Character.HumanoidRootPart
        _CurrentCamera.CameraType = Enum.CameraType.Attach
    else
        local _CurrentCamera2 = game.Workspace.CurrentCamera

        _CurrentCamera2.CameraSubject = game.Players.LocalPlayer.Character.HumanoidRootPart
        _CurrentCamera2.CameraType = Enum.CameraType.Custom
    end
end)

local u36 = 0
local u37 = 0
local u38 = false

local function u40()
    spawn(function()
        while u38 do
            local _rebirthRemote = game.ReplicatedStorage.rEvents:FindFirstChild('rebirthRemote')

            if _rebirthRemote then
                if u36 == 0 or u37 < u36 then
                    _rebirthRemote:FireServer()

                    u37 = u37 + 1
                else
                    u38 = false

                    print('Reached the desired rebirth amount.')
                end
            end

            wait(0.1)
        end
    end)
end

local _Rebirth = _MuscleLegendAdopt:AddTab('Rebirth')

_Rebirth:AddSwitch('Auto Rebirth', {
    Default = false,
    Callback = function(p42)
        u38 = p42

        if p42 then
            u40()
        end
    end,
})
_Rebirth:AddTextBox('Select Rebirth Amount', function(p43)
    local v44 = tonumber(p43)

    if v44 and 0 <= v44 then
        u36 = v44
        u37 = 0

        print('Rebirth amount set to:', u36)
    else
        print('Invalid input. Please enter a positive number.')
    end
end)

local _AutoFarm = _MuscleLegendAdopt:AddTab('Auto Farm')
local u46 = false
local u47 = false
local u48 = false
local u49 = false

local function u52()
    while u46 do
        local _LocalPlayer3 = game.Players.LocalPlayer
        local v51 = _LocalPlayer3.Backpack:FindFirstChild('Weight') or _LocalPlayer3.Character:FindFirstChild('Weight')

        if v51 then
            _LocalPlayer3.Character.Humanoid:EquipTool(v51)
            v51:Activate()
        end

        wait(0.1)
    end
end
local function u53()
    while u47 do
        wait(0.1)
    end
end
local function u54()
    while u48 do
        wait(0.1)
    end
end
local function u55()
    while u49 do
        wait(0.1)
    end
end

_AutoFarm:AddSwitch('Auto Weight', function(p56)
    u46 = p56

    if u46 then
        u52()
    end
end)
_AutoFarm:AddSwitch('Auto Pushups', function(p57)
    u47 = p57

    if u47 then
        u53()
    end
end)
_AutoFarm:AddSwitch('Situps', function(p58)
    u48 = p58

    if u48 then
        u54()
    end
end)
_AutoFarm:AddSwitch('Muscle King Farm', function(p59)
    u49 = p59

    if u49 then
        u55()
    end
end)

local _ViewStats = _MuscleLegendAdopt:AddTab('ViewStats')
local u61 = {}
local u62 = nil
local u63 = nil
local u64 = nil

local function u66(p65)
    if p65 >= 1000000000000000 then
        return string.format('%.1fQa', p65 / 1000000000000000)
    elseif p65 >= 1000000000000 then
        return string.format('%.1fT', p65 / 1000000000000)
    elseif p65 >= 1000000000 then
        return string.format('%.1fB', p65 / 1000000000)
    elseif p65 >= 1000000 then
        return string.format('%.1fM', p65 / 1000000)
    elseif p65 >= 1000 then
        return string.format('%.1fK', p65 / 1000)
    else
        return tostring(p65)
    end
end
local function u81(p67)
    local _Name = p67.Name
    local _leaderstats = p67:FindFirstChild('leaderstats')
    local _equippedPets = p67:FindFirstChild('equippedPets')
    local _ownedGamepasses = p67:FindFirstChild('ownedGamepasses')
    local u72 = {
        StrengthLabel = _ViewStats:AddLabel('Strength: ' .. u66(_leaderstats.Strength.Value or 0)),
        DurabilityLabel = _ViewStats:AddLabel('Durability: ' .. u66(p67.Durability.Value or 0)),
        KillsLabel = _ViewStats:AddLabel('Kills: ' .. u66(_leaderstats.Kills.Value or 0)),
        BrawlsLabel = _ViewStats:AddLabel('Brawls: ' .. u66(_leaderstats.Brawls.Value or 0)),
        AgilityLabel = _ViewStats:AddLabel('Agility: ' .. u66(p67.Agility.Value or 0)),
        EvilKarmaLabel = _ViewStats:AddLabel('evilKarma: ' .. u66(p67.evilKarma.Value or 0)),
        GoodKarmaLabel = _ViewStats:AddLabel('goodKarma: ' .. u66(p67.goodKarma.Value or 0)),
        MapLabel = _ViewStats:AddLabel('Map: ' .. (p67.currentMap.Value or 'N/A')),
        KingTimeLabel = _ViewStats:AddLabel('KingTime: ' .. u66(p67.muscleKingTime.Value or 0)),
        PremiumLabel = _ViewStats:AddLabel('Premium: ' .. (p67.MembershipType == Enum.MembershipType.Premium and 'true' or 'false')),
    }

    for v73 = 1, 5 do
        local v74 = _equippedPets:FindFirstChild('pet' .. v73) and (_equippedPets['pet' .. v73].Value or 'N/A') or 'N/A'
        local v75 = _ViewStats

        u72['Pet' .. v73 .. 'Label'] = v75:AddLabel('Pet' .. v73 .. ': ' .. tostring(v74))
    end

    local v76 = {}

    if _ownedGamepasses then
        local v77, v78, v79 = ipairs(_ownedGamepasses:GetChildren())

        while true do
            local v80

            v79, v80 = v77(v78, v79)

            if v79 == nil then
                break
            end

            table.insert(v76, v80.Name)
        end
    end

    u72.GamepassesLabel = _ViewStats:AddLabel('ownedGamepasses: ' .. (#v76 > 0 and table.concat(v76, ', ') or 'N/A'))
    u61[_Name] = u72

    _leaderstats.Kills.Changed:Connect(function()
        u72.KillsLabel.Text = 'Kills: ' .. u66(_leaderstats.Kills.Value or 0)
    end)
    _leaderstats.Strength.Changed:Connect(function()
        u72.StrengthLabel.Text = 'Strength: ' .. u66(_leaderstats.Strength.Value or 0)
    end)
    _leaderstats.Brawls.Changed:Connect(function()
        u72.BrawlsLabel.Text = 'Brawls: ' .. u66(_leaderstats.Brawls.Value or 0)
    end)
    p67.Durability.Changed:Connect(function()
        u72.DurabilityLabel.Text = 'Durability: ' .. u66(p67.Durability.Value or 0)
    end)
    p67.Agility.Changed:Connect(function()
        u72.AgilityLabel.Text = 'Agility: ' .. u66(p67.Agility.Value or 0)
    end)
    p67.evilKarma.Changed:Connect(function()
        u72.EvilKarmaLabel.Text = 'evilKarma: ' .. u66(p67.evilKarma.Value or 0)
    end)
    p67.goodKarma.Changed:Connect(function()
        u72.GoodKarmaLabel.Text = 'goodKarma: ' .. u66(p67.goodKarma.Value or 0)
    end)
end
local function u87(p82)
    if u61[p82] then
        local v83, v84, v85 = pairs(u61[p82])

        while true do
            local v86

            v85, v86 = v83(v84, v85)

            if v85 == nil then
                break
            end

            v86:Remove()
        end

        u61[p82] = nil
    end
end

local v88 = _ViewStats

_ViewStats.AddTextBox(v88, 'Player Name', function(p89)
    u64 = p89

    if u63 then
        u63:Remove()

        u63 = nil
    end

    local v90 = game.Players:FindFirstChild(p89)

    if v90 then
        if u62 then
            u87(u62)
        end

        u81(v90)

        u62 = p89
    else
        u63 = _ViewStats:AddLabel('Player not found!')
    end
end)
_MuscleLegendAdopt:Show()
