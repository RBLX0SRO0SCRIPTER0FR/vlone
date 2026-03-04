
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/rndmq/Serverlist/refs/heads/main/source.lua.txt'))()
local _Main = v1:CreateTab('Main')
local _Main2 = _Main:CreateSection('Main')
local u4 = {C = false}

_Main2:CreateToggle('Auto Click', function(p5)
    u4.C = p5

    if p5 then
        task.spawn(function()
            while u4.C do
                game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Click'):FireServer()
                task.wait()
            end
        end)
    end
end)

local u6 = false

_Main2:CreateToggle('Auto Upgrade Space', function(p7)
    u6 = p7

    if u6 then
        for v8 = 1, 25 do
            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('PurchaseGemTier'):FireServer(unpack({
                v8,
                'Galaxy',
            }))
            wait(0.1)
        end
    end
end)

local u9 = false

_Main2:CreateToggle('Auto Super Rebirth', function(p10)
    u9 = p10

    if u9 then
        game:GetService('ReplicatedStorage'):WaitForChild('Functions'):WaitForChild('IncreaseRebirth'):InvokeServer()
        task.wait(0.1)
    end
end)

local u11 = {
    G = false,
    M = false,
}

_Main2:CreateToggle('Auto Claim Gift', function(p12)
    u11.G = p12

    if p12 then
        task.spawn(function()
            while u11.G do
                for v13 = 1, 12 do
                    local v14 = {
                        'Reward' .. v13,
                    }

                    game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('CollectDailyReward'):FireServer(unpack(v14))
                end

                task.wait(1)
            end
        end)
    end
end)
_Main2:CreateToggle('Auto Mastery', function(p15)
    u11.M = p15

    if p15 then
        task.spawn(function()
            while u11.M do
                game:GetService('ReplicatedStorage'):WaitForChild('Functions'):WaitForChild('IncreaseMastery'):InvokeServer()
                task.wait()
            end
        end)
    end
end)
_Main2:CreateLabel('Note', '----- Eggs -----')

local v16, v17, v18 = ipairs(game:GetService('Workspace'):WaitForChild('Scripted'):WaitForChild('EggHolders'):GetChildren())
local v19 = {}
local u20 = nil
local u21 = 'Single'
local u22 = {H = false}

while true do
    local v23, v24 = v16(v17, v18)

    if v23 == nil then
        break
    end

    v18 = v23

    if not string.find(v24.Name, 'Robux') then
        table.insert(v19, v24.Name)
    end
end

_Main2:CreateDropdown('Select Egg', v19, 1, function(p25)
    u20 = p25
end)
_Main2:CreateDropdown('Select Hatch Type', {
    'Single',
    'Triple',
}, 1, function(p26)
    u21 = p26
end)
_Main2:CreateToggle('Auto Hatch', function(p27)
    u22.H = p27

    if p27 then
        task.spawn(function()
            while u22.H do
                if u20 and u21 then
                    local v28 = {u20, u21}

                    game:GetService('ReplicatedStorage'):WaitForChild('Functions'):WaitForChild('Hatch'):InvokeServer(unpack(v28))
                end

                task.wait(0.1)
            end
        end)
    end
end)

local u29 = {
    ClickMulti = false,
    GemMulti = false,
    GemChance = false,
    RebirthButtons = false,
    WalkSpeed = false,
    PetEquip = false,
    LuckMulti = false,
    HatchSpeed = false,
    CriticalChance = false,
}
local _AutoUpgrade = _Main:CreateSection('Auto Upgrade')

local function v34(p31)
    _AutoUpgrade:CreateToggle(p31, function(p32)
        u29[p31] = p32

        if p32 then
            task.spawn(function()
                while u29[p31] do
                    local v33 = {
                        'Spawn',
                        p31,
                    }

                    game:GetService('ReplicatedStorage'):WaitForChild('Functions'):WaitForChild('PurchaseUpgrade'):InvokeServer(unpack(v33))
                    task.wait()
                end
            end)
        end
    end)
end

local v35 = _AutoUpgrade

_AutoUpgrade.CreateLabel(v35, 'Note', '----- Spawn Upgrade -----')

local v36, v37, v38 = ipairs({
    'ClickMulti',
    'GemMulti',
    'GemChance',
    'RebirthButtons',
    'WalkSpeed',
    'PetEquip',
    'LuckMulti',
    'HatchSpeed',
    'CriticalChance',
})
local v39 = _AutoUpgrade

while true do
    local v40

    v38, v40 = v36(v37, v38)

    if v38 == nil then
        break
    end

    v34(v40)
end

v39:CreateLabel('Note', '----- Space -----')

local u41 = false

v39:CreateToggle('Auto Upgrade GalaxyCoinsMulti', function(p42)
    u41 = p42

    if u41 then
        game:GetService('ReplicatedStorage'):WaitForChild('Functions'):WaitForChild('PurchaseUpgrade'):InvokeServer(unpack({
            'Galaxy',
            'GalaxyCoinsMulti',
        }))
    end
end)

local u43 = false

v39:CreateToggle('Auto Upgrade ClickMulti', function(p44)
    u43 = p44

    if u43 then
        game:GetService('ReplicatedStorage'):WaitForChild('Functions'):WaitForChild('PurchaseUpgrade'):InvokeServer(unpack({
            'Galaxy',
            'ClickMulti',
        }))
    end
end)

local u45 = false

v39:CreateToggle('Auto Upgrade GemMulti', function(p46)
    u45 = p46

    if u45 then
        game:GetService('ReplicatedStorage'):WaitForChild('Functions'):WaitForChild('PurchaseUpgrade'):InvokeServer(unpack({
            'Galaxy',
            'GemMulti',
        }))
    end
end)

local u47 = false

v39:CreateToggle('Auto Upgrade MoreStorage', function(p48)
    u47 = p48

    if u47 then
        game:GetService('ReplicatedStorage'):WaitForChild('Functions'):WaitForChild('PurchaseUpgrade'):InvokeServer(unpack({
            'Galaxy',
            'MoreStorage',
        }))
    end
end)

local u49 = false

v39:CreateToggle('Auto Upgrade PetEquip', function(p50)
    u49 = p50

    if u49 then
        game:GetService('ReplicatedStorage'):WaitForChild('Functions'):WaitForChild('PurchaseUpgrade'):InvokeServer(unpack({
            'Galaxy',
            'PetEquip',
        }))
    end
end)

local u51 = false

v39:CreateToggle('Auto Upgrade LuckMulti', function(p52)
    u51 = p52

    if u51 then
        game:GetService('ReplicatedStorage'):WaitForChild('Functions'):WaitForChild('PurchaseUpgrade'):InvokeServer(unpack({
            'Galaxy',
            'LuckMulti',
        }))
    end
end)

local u53 = false

v39:CreateToggle('Auto Upgrade GoldenMulti', function(p54)
    u53 = p54

    if u53 then
        game:GetService('ReplicatedStorage'):WaitForChild('Functions'):WaitForChild('PurchaseUpgrade'):InvokeServer(unpack({
            'Galaxy',
            'GoldenMulti',
        }))
    end
end)

local _FreeGP = v1:CreateTab('Free GP')
local _GiftGamepass = _FreeGP:CreateSection('Gift Gamepass')
local _Players = game:GetService('Players')

local function u64()
    local v58 = _Players
    local v59, v60, v61 = ipairs(v58:GetPlayers())
    local v62 = {}

    while true do
        local v63

        v61, v63 = v59(v60, v61)

        if v61 == nil then
            break
        end

        table.insert(v62, v63.Name)
    end

    return v62
end

local _Name = _Players.LocalPlayer.Name
local _SelectPlayer = _GiftGamepass:CreateDropdown('Select Player', u64(), 1, function(p66)
    _Name = p66
end)

_GiftGamepass:CreateButton('Refresh Player List', function()
    local v68 = u64()

    _SelectPlayer.Refresh(v68, 1, function(p69)
        _Name = p69
    end)
end)

local v70 = {
    'x10Hatch',
    'VIP',
    'MagicEgg',
    '2Equip',
    '5Equip',
    '10Equip',
    'x2Clicks',
    'x2Rebirths',
    'x2Gems',
    'Lucky',
    'SuperLucky',
    '50Storage',
    '125Storage',
    '250Storage',
    'x2XP',
    'AutoRebirth',
    'FastHatch',
    'X5Hatch',
}
local u71 = v70[1]

_GiftGamepass:CreateDropdown('Select Gift', v70, 1, function(p72)
    u71 = p72
end)
_GiftGamepass:CreateButton('Give to Everyone', function()
    local v73 = game:GetService('Players'):GetPlayers()
    local v74, v75, v76 = ipairs(v73)

    while true do
        local v77

        v76, v77 = v74(v75, v76)

        if v76 == nil then
            break
        end

        local v78 = {
            v77,
            u71,
            false,
            'Congratulations',
        }

        game:GetService('ReplicatedStorage'):WaitForChild('Functions'):WaitForChild('GiftGamepass'):InvokeServer(unpack(v78))
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Successfully gifted',
            Text = 'Gifted: ' .. u71 .. ' to: ' .. v77.Name,
        })
        wait(0.1)
    end
end)
_GiftGamepass:CreateButton('Give to Player (Selected)', function()
    local v79 = game:GetService('Players'):FindFirstChild(_Name)

    if v79 then
        local v80 = {
            v79,
            u71,
            false,
            'Congratulations',
        }

        game:GetService('ReplicatedStorage'):WaitForChild('Functions'):WaitForChild('GiftGamepass'):InvokeServer(unpack(v80))
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Successfully gifted',
            Text = 'Gifted: ' .. u71 .. ' to: ' .. v79.Name,
        })
    else
        warn('Not found' .. _Name)
    end
end)

local _FreeGamepass = _FreeGP:CreateSection('Free Gamepass')
local _MarketplaceService = game:GetService('MarketplaceService')
local _LocalPlayer = _Players.LocalPlayer

local function v88(p84, p85)
    local u86 = false

    _FreeGamepass:CreateToggle(p84, function(p87)
        u86 = p87

        if u86 then
            spawn(function()
                while u86 do
                    _MarketplaceService:SignalPromptProductPurchaseFinished(_LocalPlayer.UserId, p85, true)
                    wait(0.1)
                end
            end)
        end
    end)
end

local v89 = _FreeGamepass

_FreeGamepass.CreateButton(v89, 'Buy Season Pass', function()
    game:GetService('MarketplaceService'):SignalPromptProductPurchaseFinished(game:GetService('Players').LocalPlayer.UserId, 1831049378, true)
end)

local v90 = _FreeGamepass

_FreeGamepass.CreateButton(v90, 'Limited pet gp', function()
    game:GetService('MarketplaceService'):SignalPromptProductPurchaseFinished(game:GetService('Players').LocalPlayer.UserId, 1831056625, true)
end)
v88('Free Token', 1904634218)

local v91 = _FreeGamepass

_FreeGamepass.CreateLabel(v91, 'Note', '----- Boost -----')
v88('Free Tap Boost', 1904634811)
v88('Free x2 Rebirth Boost', 1904635031)
v88('Free x2 Gems Boost', 1904635486)
v88('Free x2 Galaxy Boost', 1904635679)
v88('Free x2 Luck Boost', 1904635288)

local v92 = _FreeGamepass

_FreeGamepass.CreateLabel(v92, 'Note', '----- Robux Egg -----')
v88('Free Event Egg', 1831059853)
v88('Free Spawn Egg', 1831058498)
v88('Free Cyber Egg', 1831058752)

local _Misc = v1:CreateTab('Misc'):CreateSection('Misc')
local u94 = false
local u95 = 16

_Misc:CreateSlider('Walkspeed', 16, 250, 16, false, function(p96)
    u95 = p96

    if u94 then
        local _LocalPlayer2 = game.Players.LocalPlayer

        if _LocalPlayer2 and _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('Humanoid') then
            _LocalPlayer2.Character.Humanoid.WalkSpeed = p96
        end
    end
end)
_Misc:CreateToggle('Enable Walkspeed', function(p98)
    u94 = p98

    local _LocalPlayer3 = game.Players.LocalPlayer

    spawn(function()
        while u94 do
            if _LocalPlayer3 and _LocalPlayer3.Character and _LocalPlayer3.Character:FindFirstChild('Humanoid') then
                _LocalPlayer3.Character.Humanoid.WalkSpeed = u95
            end

            wait(0)
        end

        if _LocalPlayer3 and _LocalPlayer3.Character and _LocalPlayer3.Character:FindFirstChild('Humanoid') then
            _LocalPlayer3.Character.Humanoid.WalkSpeed = 16
        end
    end)
end)
_Misc:CreateToggle('Anti-AFK', function(p100)
    if p100 then
        print('Afk: Turned on!')

        local _VirtualUser = game:GetService('VirtualUser')

        game.Players.LocalPlayer.Idled:Connect(function()
            _VirtualUser:CaptureController()
            _VirtualUser:ClickButton2(Vector2.new())
            print('AFK: Active!')
        end)
    else
        print('Afk: off')
    end
end)
_Misc:CreateToggle('White Screen', function(p102)
    if p102 then
        local _ScreenGui = Instance.new('ScreenGui')

        _ScreenGui.Name = 'WhiteScreen'
        _ScreenGui.IgnoreGuiInset = true
        _ScreenGui.Parent = game.CoreGui

        local _Frame = Instance.new('Frame', _ScreenGui)

        _Frame.Size = UDim2.new(1, 0, 1, 0)
        _Frame.Position = UDim2.new(0, 0, 0, 0)
        _Frame.BackgroundColor3 = Color3.new(1, 1, 1)
        _Frame.BorderSizePixel = 0
        _Frame.ZIndex = 0
    elseif game.CoreGui:FindFirstChild('WhiteScreen') then
        game.CoreGui.WhiteScreen:Destroy()
    end
end)
_Misc:CreateButton('FPS Booster', function()
    local _BindableFunction = Instance.new('BindableFunction')

    function _BindableFunction.OnInvoke(p106)
        if p106 == 'Yes' then
            local _Lighting = game:GetService('Lighting')
            local _Players2 = game:GetService('Players')
            local v109, v110, v111 = ipairs(_Lighting:GetChildren())

            while true do
                local v112

                v111, v112 = v109(v110, v111)

                if v111 == nil then
                    break
                end
                if v112:IsA('PostEffect') then
                    v112:Destroy()
                end
            end

            _Lighting.GlobalShadows = false
            _Lighting.FogEnd = 9000000000
            _Lighting.Brightness = 2

            local v113, v114, v115 = ipairs(workspace:GetDescendants())

            local function v119(p116)
                if p116:IsA('BasePart') then
                    local _LocalPlayer4 = _Players2.LocalPlayer

                    if _LocalPlayer4 and (_LocalPlayer4.Character and p116:IsDescendantOf(_LocalPlayer4.Character)) then
                        return
                    end

                    p116.Material = Enum.Material.SmoothPlastic
                    p116.Reflectance = 0
                end
                if p116:IsA('Texture') or p116:IsA('Decal') then
                    local _LocalPlayer5 = _Players2.LocalPlayer

                    if _LocalPlayer5 and (_LocalPlayer5.Character and p116:IsDescendantOf(_LocalPlayer5.Character)) then
                        return
                    end

                    p116.Transparency = 1
                end
            end

            while true do
                local v120

                v115, v120 = v113(v114, v115)

                if v115 == nil then
                    break
                end

                v119(v120)
            end

            local _Terrain = workspace:FindFirstChild('Terrain')

            if _Terrain then
                _Terrain.WaterWaveSize = 0
                _Terrain.WaterWaveSpeed = 0
                _Terrain.WaterReflectance = 0
                _Terrain.WaterTransparency = 1
            end

            settings().Physics.AllowSleep = true
            settings().Rendering.QualityLevel = 1
            settings().Rendering.EagerBulkExecution = false
            settings().Rendering.TextureQuality = Enum.TextureQuality.Low

            game:GetService('StarterGui'):SetCore('SendNotification', {
                Title = 'Success',
                Text = 'FPS Booster applied successfully!',
                Duration = 2,
            })
        end
    end

    game:GetService('StarterGui'):SetCore('SendNotification', {
        Title = 'Confirmation',
        Text = 'Do you want to apply FPS Booster?',
        Duration = 5,
        Callback = _BindableFunction,
        Button1 = 'Yes',
        Button2 = 'No',
    })
end)

local _ScreenGui2 = Instance.new('ScreenGui')

_ScreenGui2.Name = 'CustomNotification'
_ScreenGui2.Parent = game.CoreGui

local _Frame2 = Instance.new('Frame')

_Frame2.Size = UDim2.new(0, 300, 0, 50)
_Frame2.Position = UDim2.new(1, -320, 1, -100)
_Frame2.AnchorPoint = Vector2.new(1, 1)
_Frame2.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
_Frame2.BackgroundTransparency = 0.2
_Frame2.Parent = _ScreenGui2

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, -50, 1, 0)
_TextLabel.Position = UDim2.new(0, 50, 0, 0)
_TextLabel.Font = Enum.Font.SourceSansBold
_TextLabel.Text = "Thank you for using my script!\nif you don't mind give me a like on the website"
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextSize = 16
_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel.TextYAlignment = Enum.TextYAlignment.Center
_TextLabel.BackgroundTransparency = 1
_TextLabel.Parent = _Frame2

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Size = UDim2.new(0, 40, 0, 40)
_ImageLabel.Position = UDim2.new(0, 5, 0.5, -20)
_ImageLabel.Image = 'rbxassetid://316605349'
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Parent = _Frame2
_Frame2.Position = UDim2.new(1, 0, 1, -100)

_Frame2:TweenPosition(UDim2.new(1, -320, 1, -100), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.5, true)
wait(6)
_Frame2:TweenPosition(UDim2.new(1, 0, 1, -100), Enum.EasingDirection.In, Enum.EasingStyle.Quad, 0.5, true)
wait(0.5)
_ScreenGui2:Destroy()
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'Thank You For using my\nscript',
    Text = 'Made By: Rndm',
})
