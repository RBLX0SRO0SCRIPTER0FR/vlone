
local _VirtualUser = game:service('VirtualUser')

game:service('Players').LocalPlayer.Idled:connect(function()
    _VirtualUser:CaptureController()
    _VirtualUser:ClickButton2(Vector2.new())
end)

local v2 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/Main.lua'))()
local v3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
local v4 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()
local _Name = game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId).Name
local _LocalPlayer = game.Players.LocalPlayer

_LocalPlayer.Character:WaitForChild('Humanoid')

local u7 = v2:CreateWindow({
    Title = _Name .. ' - Beta',
    SubTitle = 'by discord = dkzinh27',
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 460),
    Acrylic = true,
    Theme = 'false',
    MinimizeKey = Enum.KeyCode.LeftControl,
})
local v8 = {}
local v9 = u7

v8.Main = u7.AddTab(v9, {
    Title = 'Infor',
    Icon = 'rbxassetid://10709751939',
})

local v10 = u7

v8.Farm = u7.AddTab(v10, {
    Title = 'Auto Farm',
    Icon = 'rbxassetid://10709752035',
})

local v11 = u7

v8.Player = u7.AddTab(v11, {
    Title = 'Player',
    Icon = 'rbxassetid://10709752405',
})

local v12 = u7

v8.Stats = u7.AddTab(v12, {
    Title = 'Stats',
    Icon = 'rbxassetid://10709752405',
})

local v13 = u7

v8.Egg = u7.AddTab(v13, {
    Title = 'Egg',
    Icon = 'rbxassetid://10709752254',
})

local v14 = u7

v8.Settings = u7.AddTab(v14, {
    Title = 'Settings',
    Icon = 'settings',
})

local v15 = u7

u7.SelectTab(v15, 1)
v8.Main:AddSection('Discord')
v8.Main:AddParagraph({
    Title = 'discord.gg/dkhub',
    Content = 'Good Game',
})

local _Dropdown = v8.Egg:AddDropdown('Dropdown', {
    Title = 'Select World',
    Values = {
        'Forest',
        'Desert',
        'Beach',
        'Snow',
        'Volcano',
        'Castle',
        'Candy',
    },
    Multi = false,
    Default = 1,
})
local _Egg1 = v8.Egg:AddToggle('Egg1', {
    Title = 'Egg1',
    Default = false,
})
local _Egg2 = v8.Egg:AddToggle('Egg2', {
    Title = 'Egg2',
    Default = false,
})
local _Egg3 = v8.Egg:AddToggle('Egg3', {
    Title = 'Egg3',
    Default = false,
})

local function u23(p20)
    while _Egg1.Value or (_Egg2.Value or _Egg3.Value) do
        wait(0.1)

        local _Value = _Dropdown.Value
        local v22 = {
            p20,
            '1',
            {},
        }

        if _Value == 'Forest' or (_Value == 'Desert' or (_Value == 'Beach' or (_Value == 'Snow' or (_Value == 'Volcano' or _Value == 'Candy')))) then
            game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Common'):WaitForChild('Hatch'):WaitForChild('EggHatch'):InvokeServer(unpack(v22))
        end
    end
end

local v24 = _Egg1

_Egg1.OnChanged(v24, function()
    if _Egg1.Value then
        u23(1)
    end
end)

local v25 = _Egg2

_Egg2.OnChanged(v25, function()
    if _Egg2.Value then
        u23(2)
    end
end)

local v26 = _Egg3

_Egg3.OnChanged(v26, function()
    if _Egg3.Value then
        u23(3)
    end
end)

local _MagnetToggle = v8.Player:AddToggle('MagnetToggle', {
    Title = 'Magnet Drops',
    Default = false,
})
local v28 = _MagnetToggle

_MagnetToggle.OnChanged(v28, function()
    while _MagnetToggle.Value do
        wait()

        local _LocalPlayer2 = game.Players.LocalPlayer

        if _LocalPlayer2 and _LocalPlayer2.Character and (_LocalPlayer2.Character:FindFirstChild('Humanoid') and _LocalPlayer2.Character.Humanoid.Health > 0) then
            local v30 = workspace.Debris:GetChildren()
            local v31, v32, v33 = ipairs(v30)

            while true do
                local v34

                v33, v34 = v31(v32, v33)

                if v33 == nil then
                    break
                end
                if v34:FindFirstChild('TouchInterest') then
                    v34.CFrame = _LocalPlayer2.Character.HumanoidRootPart.CFrame
                elseif v34:IsA('Part') then
                    v34.CFrame = _LocalPlayer2.Character.HumanoidRootPart.CFrame
                end
            end
        end
    end
end)

local _AutoClick = v8.Player:AddToggle('AutoClick', {
    Title = 'AutoClick',
    Default = false,
})
local v36 = _AutoClick

_AutoClick.OnChanged(v36, function()
    while _AutoClick.Value do
        wait(0.1)
        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Weapon'):WaitForChild('TakeDamage'):FireServer()
    end
end)

local _EquipBestPet = v8.Player:AddToggle('EquipBestPet', {
    Title = 'EquipBestPet',
    Default = false,
})
local v38 = _EquipBestPet

_EquipBestPet.OnChanged(v38, function()
    while _EquipBestPet.Value do
        wait(1)
        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Common'):WaitForChild('Pet'):WaitForChild('EquipBest'):FireServer()
    end
end)

local _EquipBestWeapon = v8.Player:AddToggle('EquipBestWeapon', {
    Title = 'EquipBestWeapon',
    Default = false,
})
local v40 = _EquipBestWeapon

_EquipBestWeapon.OnChanged(v40, function()
    while _EquipBestWeapon.Value do
        wait(1)
        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Weapon'):WaitForChild('EquipBest'):FireServer()
    end
end)
v8.Player:AddButton({
    Title = 'Resgatar Todos os C\u{f3}digos',
    Description = 'Isso ir\u{e1} resgatar todos os c\u{f3}digos funcionais',
    Callback = function()
        local _CodeReward = game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Common'):WaitForChild('Reward'):WaitForChild('CodeReward')
        local v42, v43, v44 = ipairs({
            'like200k',
            'like15k',
            '3000like',
            '1000like',
            'welcome',
        })

        while true do
            local v45

            v44, v45 = v42(v43, v44)

            if v44 == nil then
                break
            end

            _CodeReward:FireServer(v45)
        end
    end,
})

local _Dropdown2 = v8.Farm:AddDropdown('Dropdown', {
    Title = 'Select World AutoJoin',
    Values = {
        'Forest',
        'Desert',
        'Beach',
        'Snow',
        'Volcano',
        'Castle',
        'Candy',
    },
    Multi = false,
    Default = 1,
})
local _AutoJoin = v8.Farm:AddToggle('AutoJoin', {
    Title = 'AutoJoin',
    Default = false,
})
local v48 = _AutoJoin

_AutoJoin.OnChanged(v48, function()
    while _AutoJoin.Value do
        wait(2)

        if _Dropdown2.Value ~= 'Forest' then
            if _Dropdown2.Value ~= 'Desert' then
                if _Dropdown2.Value ~= 'Beach' then
                    if _Dropdown2.Value ~= 'Snow' then
                        if _Dropdown2.Value ~= 'Volcano' then
                            if _Dropdown2.Value ~= 'Castle' then
                                if _Dropdown2.Value == 'Candy' then
                                    game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Match'):WaitForChild('Join'):InvokeServer(unpack({7}))
                                end
                            else
                                game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Match'):WaitForChild('Join'):InvokeServer(unpack({6}))
                            end
                        else
                            game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Match'):WaitForChild('Join'):InvokeServer(unpack({5}))
                        end
                    else
                        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Match'):WaitForChild('Join'):InvokeServer(unpack({4}))
                    end
                else
                    game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Match'):WaitForChild('Join'):InvokeServer(unpack({3}))
                end
            else
                game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Match'):WaitForChild('Join'):InvokeServer(unpack({2}))
            end
        else
            game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Match'):WaitForChild('Join'):InvokeServer(unpack({1}))
        end
    end
end)

local _Dropdown3 = v8.Stats:AddDropdown('Dropdown', {
    Title = 'Select World AutoJoin',
    Values = {
        'Damage',
        'Defense',
        'Speed',
        'Luck',
    },
    Multi = false,
    Default = 1,
})
local _Stats = v8.Stats:AddToggle('Stats', {
    Title = 'AutoStats',
    Default = false,
})
local v51 = _Stats

_Stats.OnChanged(v51, function()
    while _Stats.Value do
        wait(1)

        if _Dropdown3.Value ~= 'Damage' then
            if _Dropdown3.Value ~= 'Defense' then
                if _Dropdown3.Value ~= 'Speed' then
                    if _Dropdown3.Value == 'Luck' then
                        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Profile'):WaitForChild('AddPoint'):FireServer(unpack({
                            'Luck',
                            1,
                        }))
                    end
                else
                    game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Profile'):WaitForChild('AddPoint'):FireServer(unpack({
                        'Speed',
                        1,
                    }))
                end
            else
                game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Profile'):WaitForChild('AddPoint'):FireServer(unpack({
                    'Defense',
                    1,
                }))
            end
        else
            game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Profile'):WaitForChild('AddPoint'):FireServer(unpack({
                'Damage',
                1,
            }))
        end
    end
end)

local _AutoMobs = v8.Farm:AddToggle('AutoMobs', {
    Title = 'AutoMobs',
    Default = false,
})

local function u62()
    local v53 = nil
    local _huge = math.huge
    local v55, v56 = pcall(function()
        return workspace.Battle['1']:FindFirstChild('Enemy')
    end)

    if v55 and v56 then
        local v57, v58, v59 = ipairs(v56:GetChildren())

        while true do
            local v60

            v59, v60 = v57(v58, v59)

            if v59 == nil then
                break
            end
            if v60:FindFirstChild('HumanoidRootPart') then
                local _magnitude = (v60.HumanoidRootPart.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).magnitude

                if _magnitude < _huge then
                    v53 = v60
                    _huge = _magnitude
                end
            end
        end
    else
        print('Erro ao encontrar Enemy: ', v56)
    end

    return v53
end
local function u69()
    local v63 = u62()

    if v63 then
        local _HumanoidRootPart = v63.HumanoidRootPart

        if _HumanoidRootPart then
            local _unit = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - _HumanoidRootPart.Position).unit
            local v66 = _HumanoidRootPart.Position + _unit * 9
            local v67 = Vector3.new(v66.X, game.Players.LocalPlayer.Character.HumanoidRootPart.Position.Y, v66.Z)

            game.Players.LocalPlayer.Character:SetPrimaryPartCFrame(CFrame.new(v67))

            local _Position = _HumanoidRootPart.Position

            game.Players.LocalPlayer.Character:SetPrimaryPartCFrame(CFrame.new(v67, _Position))
        else
            print('HumanoidRootPart not found in nearest enemy:', v63.Name)
        end
    else
        print('No enemies found')
    end
end
local function u70()
    while _AutoMobs.Value do
        u69()
        wait(0.1)
    end
end

local v71 = _AutoMobs

_AutoMobs.OnChanged(v71, function()
    if _AutoMobs.Value then
        spawn(u70)
    end
end)

local _PlayerGui = _LocalPlayer:WaitForChild('PlayerGui')
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = _PlayerGui

local _TextButton = Instance.new('TextButton')

_TextButton.Name = 'MinimizeLyzer'
_TextButton.Size = UDim2.new(0, 50, 0, 50)
_TextButton.Position = UDim2.new(0.2, -50, 0.1, -25)
_TextButton.Text = ''
_TextButton.Style = Enum.ButtonStyle.RobloxButton
_TextButton.TextScaled = true
_TextButton.BackgroundColor3 = Color3.new(0, 0, 0)
_TextButton.Parent = _ScreenGui

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Size = UDim2.new(1, 0, 1, 0)
_ImageLabel.Position = UDim2.new(0, 0, 0, 0)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Image = 'rbxassetid://17555431314'
_ImageLabel.ScaleType = Enum.ScaleType.Stretch
_ImageLabel.Parent = _TextButton

_TextButton.MouseButton1Click:Connect(function()
    u7:Minimize()
end)
v3:SetLibrary(v2)
v4:SetLibrary(v2)
v3:IgnoreThemeSettings()
v3:SetIgnoreIndexes({})
v4:SetFolder('FluentScriptHub')
v3:SetFolder('FluentScriptHub/specific-game')
v4:BuildInterfaceSection(v8.Settings)
v3:BuildConfigSection(v8.Settings)
v2:Notify({
    Title = 'Fluent',
    Content = 'The script has been loaded.',
    Duration = 8,
})
v3:LoadAutoloadConfig()
loadstring(game:HttpGet('https://raw.githubusercontent.com/Christian2703/Uidk/main/ui.lua', true))()
