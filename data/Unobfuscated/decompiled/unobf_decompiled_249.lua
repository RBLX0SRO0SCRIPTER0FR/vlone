
local _PlayerGui = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')
local _BlurEffect = Instance.new('BlurEffect')

_BlurEffect.Size = 24
_BlurEffect.Parent = game:GetService('Lighting')

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'SwiftLoadingUI'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.IgnoreGuiInset = true
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
_ScreenGui.Parent = _PlayerGui

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0.35, 0, 0.22, 0)
_Frame.Position = UDim2.new(0.5, -_Frame.Size.X.Offset / 2, 0.5, -_Frame.Size.Y.Offset / 2)
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_Frame.BackgroundTransparency = 0
_Frame.BorderSizePixel = 0
_Frame.Parent = _ScreenGui
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 8)

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0.35, 0)
_TextLabel.Position = UDim2.new(0, 0, 0, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = '\u{fffd}\u{fffd} Swift Hub'
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 26
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextStrokeTransparency = 0.8
_TextLabel.Parent = _Frame

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(1, 0, 0.2, 0)
_TextLabel2.Position = UDim2.new(0, 0, 0.3, 0)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Text = 'Flashpoint V1.0.1'
_TextLabel2.Font = Enum.Font.Gotham
_TextLabel2.TextSize = 16
_TextLabel2.TextColor3 = Color3.fromRGB(170, 170, 170)
_TextLabel2.Parent = _Frame

local _Frame2 = Instance.new('Frame')

_Frame2.Size = UDim2.new(0.85, 0, 0.15, 0)
_Frame2.Position = UDim2.new(0.5, 0, 0.63, 0)
_Frame2.AnchorPoint = Vector2.new(0.5, 0)
_Frame2.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_Frame2.BorderSizePixel = 0
_Frame2.Parent = _Frame
Instance.new('UICorner', _Frame2).CornerRadius = UDim.new(0, 4)

local _Frame3 = Instance.new('Frame')

_Frame3.Size = UDim2.new(0, 0, 1, 0)
_Frame3.BackgroundColor3 = Color3.fromRGB(255, 85, 0)
_Frame3.BorderSizePixel = 0
_Frame3.Parent = _Frame2
Instance.new('UICorner', _Frame3).CornerRadius = UDim.new(0, 4)

local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Size = UDim2.new(1, 0, 0.2, 0)
_TextLabel3.Position = UDim2.new(0, 0, 0.82, 0)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Text = 'Loading'
_TextLabel3.Font = Enum.Font.Gotham
_TextLabel3.TextSize = 16
_TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.Parent = _Frame

task.spawn(function()
    local v10 = {
        '.',
        '..',
        '...',
    }
    local v11 = 1

    while _ScreenGui.Parent do
        _TextLabel3.Text = 'Loading' .. v10[v11]
        v11 = v11 % #v10 + 1

        task.wait(0.5)
    end
end)

local u12 = _ScreenGui

for v13 = 1, 100 do
    _Frame3:TweenSize(UDim2.new(v13 / 100, 0, 1, 0), 'Out', 'Quad', 0.02, true)
    task.wait(0.015 + math.random(1, 4) / 100)
end

task.delay(0.6, function()
    _BlurEffect:Destroy()
    u12:Destroy()
end)
task.wait(0.5)

local u14 = loadstring(game:HttpGet('https://raw.githubusercontent.com/deividcomsono/Obsidian/refs/heads/main/Library.lua'))()
local v15 = u14:CreateWindow({
    Title = 'Swift Hub',
    Footer = 'Flashpoint Script | Developed by: Swift| V1.0.1',
    ToggleKeybind = Enum.KeyCode.RightShift,
    Center = true,
    AutoShow = true,
})
local _Main = v15:AddTab('Main', 'house')
local _Credits = v15:AddTab('Credits', 'key')
local _Settings = v15:AddTab('Settings', 'settings')
local _AUTORACE = _Main:AddLeftGroupbox('AUTO RACE')
local _JOINRACE = _Main:AddRightGroupbox('JOIN RACE')
local _MAINUPGRADES = _Main:AddLeftGroupbox('MAIN UPGRADES')
local _REBIRTHUPGRADES = _Main:AddLeftGroupbox('REBIRTH UPGRADES')
local _AUTOFARM = _Main:AddLeftGroupbox('AUTO FARM')
local _TELEPORTS = _Main:AddLeftGroupbox('TELEPORTS')
local _SCRIPTCREDITS = _Credits:AddLeftGroupbox('SCRIPT CREDITS')
local _SCRIPTUPDATES = _Credits:AddRightGroupbox('SCRIPT UPDATES')
local _MISC = _Credits:AddRightGroupbox('MISC')
local _MENUUI = _Settings:AddLeftGroupbox('MENU UI')
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer
local u31 = false
local u32 = 50
local u33 = false
local u34 = 1
local u35 = {}
local u36 = {}

local function u43()
    local _LocalPlayer2 = _Players.LocalPlayer
    local v38, v39, v40 = ipairs({
        'Health',
        'Damage',
        'Speed',
        'Boost Duration',
        'Flashtime Speed',
        'Boost Speed',
    })

    while true do
        local v41

        v40, v41 = v38(v39, v40)

        if v40 == nil then
            break
        end

        local u42 = _LocalPlayer2:FindFirstChild('PlayerData') and _LocalPlayer2.PlayerData:FindFirstChild('RebirthUpgrades')

        if u42 then
            u42 = _LocalPlayer2.PlayerData.RebirthUpgrades:FindFirstChild(v41)
        end
        if u42 and u42:IsA('IntValue') then
            if not u35[v41] then
                u35[v41] = u42.Value
            end

            u42.Value = u34

            u42:GetPropertyChangedSignal('Value'):Connect(function()
                if u33 then
                    u42.Value = u34
                end
            end)
        end
    end
end
local function u51()
    local _LocalPlayer3 = _Players.LocalPlayer
    local _PlayerData = _LocalPlayer3:FindFirstChild('PlayerData')

    if _PlayerData then
        _PlayerData = _LocalPlayer3.PlayerData:FindFirstChild('RebirthUpgrades')
    end
    if _PlayerData then
        local v46, v47, v48 = pairs(u35)

        while true do
            local v49

            v48, v49 = v46(v47, v48)

            if v48 == nil then
                break
            end

            local v50 = _PlayerData:FindFirstChild(v48)

            if v50 and v50:IsA('IntValue') then
                v50.Value = v49
            end
        end

        u35 = {}
    end
end
local function u58()
    local _LocalPlayer4 = _Players.LocalPlayer
    local v53, v54, v55 = ipairs({
        'Speed',
        'Flashtime Speed',
        'Boost Duration',
        'Boost Speed',
        'Health',
        'Damage',
    })

    while true do
        local v56

        v55, v56 = v53(v54, v55)

        if v55 == nil then
            break
        end

        local u57 = _LocalPlayer4:FindFirstChild('PlayerData') and _LocalPlayer4.PlayerData:FindFirstChild('Upgrades')

        if u57 then
            u57 = _LocalPlayer4.PlayerData.Upgrades:FindFirstChild(v56)
        end
        if u57 and u57:IsA('IntValue') then
            if not u36[v56] then
                u36[v56] = u57.Value
            end

            u57.Value = u32

            u57:GetPropertyChangedSignal('Value'):Connect(function()
                if u31 then
                    u57.Value = u32
                end
            end)
        end
    end
end
local function u66()
    local _LocalPlayer5 = _Players.LocalPlayer
    local _PlayerData2 = _LocalPlayer5:FindFirstChild('PlayerData')

    if _PlayerData2 then
        _PlayerData2 = _LocalPlayer5.PlayerData:FindFirstChild('Upgrades')
    end
    if _PlayerData2 then
        local v61, v62, v63 = pairs(u36)

        while true do
            local v64

            v63, v64 = v61(v62, v63)

            if v63 == nil then
                break
            end

            local v65 = _PlayerData2:FindFirstChild(v63)

            if v65 and v65:IsA('IntValue') then
                v65.Value = v64
            end
        end

        u36 = {}
    end
end

_MAINUPGRADES:AddToggle('StatSpoof', {
    Text = 'Enable Upgrades',
    Default = false,
    Callback = function(p67)
        u31 = p67

        if p67 then
            u58()
        else
            u66()
        end
    end,
})
_REBIRTHUPGRADES:AddToggle('RebirthSpoof', {
    Text = 'Enable Rebirth Upgrades',
    Default = false,
    Callback = function(p68)
        u33 = p68

        if p68 then
            u43()
        else
            u51()
        end
    end,
})
_REBIRTHUPGRADES:AddInput('RebirthSpoofValue', {
    Text = 'Rebirth Value',
    Placeholder = 'Default: 1',
    Numeric = true,
    Callback = function(p69)
        local v70 = tonumber(p69)

        if v70 then
            u34 = v70

            if u33 then
                u43()
            end
        end
    end,
})

local _UserInputService = game:GetService('UserInputService')
local _RunService = game:GetService('RunService')
local v73 = _LocalPlayer

_LocalPlayer.GetMouse(v73)
_MISC:AddToggle('AntiAFK', {
    Text = 'Anti-AFK',
    Default = true,
    Callback = function(p74)
        if p74 then
            local v75, v76, v77 = pairs(getconnections(_LocalPlayer.Idled))

            while true do
                local v78

                v77, v78 = v75(v76, v77)

                if v77 == nil then
                    break
                end

                v78:Disable()
            end
        end
    end,
})

local u79 = nil
local u80 = false
local u81 = false
local u82 = nil
local u83 = tick()
local u84 = 0

_RunService.RenderStepped:Connect(function()
    u84 = u84 + 1

    local v85 = tick()

    if v85 - u83 >= 1 then
        if u82 then
            u82:SetText('FPS: ' .. u84)
        end

        u84 = 0
        u83 = v85
    end
end)

u82 = _MISC:AddLabel('FPS: 0')

local u86 = false

_MISC:AddToggle('GodMode', {
    Text = 'God Mode (Auto Heal)',
    Default = false,
    Callback = function(p87)
        u86 = p87

        while u86 do
            local _Character = _Players.LocalPlayer.Character

            if _Character then
                local _Humanoid = _Character:FindFirstChildOfClass('Humanoid')

                if _Humanoid and _Humanoid.Health < _Humanoid.MaxHealth then
                    _Humanoid.Health = _Humanoid.MaxHealth
                end
            end

            task.wait(0.1)
        end
    end,
})
_MISC:AddToggle('Noclip', {
    Text = 'Noclip',
    Default = false,
    Callback = function(p90)
        u80 = p90

        if p90 then
            u79 = _RunService.Stepped:Connect(function()
                if u80 and _LocalPlayer.Character then
                    local v91, v92, v93 = pairs(_LocalPlayer.Character:GetDescendants())

                    while true do
                        local v94

                        v93, v94 = v91(v92, v93)

                        if v93 == nil then
                            break
                        end
                        if v94:IsA('BasePart') and v94.CanCollide == true then
                            v94.CanCollide = false
                        end
                    end
                end
            end)
        elseif u79 then
            u79:Disconnect()
        end
    end,
})
_MISC:AddToggle('InfiniteJump', {
    Text = 'Infinite Jump',
    Default = false,
    Callback = function(p95)
        u81 = p95
    end,
})
_UserInputService.JumpRequest:Connect(function()
    if u81 and _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChildOfClass('Humanoid') then
        _LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

local u96 = false

_MISC:AddToggle('ClickTP', {
    Text = 'Click Teleport (LMB)',
    Default = false,
    Callback = function(p97)
        u96 = p97
    end,
})
_UserInputService.InputBegan:Connect(function(p98, p99)
    if not p99 and u96 then
        if p98.UserInputType == Enum.UserInputType.MouseButton1 then
            local v100 = _Players.LocalPlayer:GetMouse()
            local _Hit = v100.Hit

            if _Hit then
                _Hit = v100.Hit.Position
            end

            local _Character2 = _Players.LocalPlayer.Character

            if _Character2 then
                _Character2 = _Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
            end
            if _Hit and _Character2 then
                _Character2.CFrame = CFrame.new(_Hit + Vector3.new(0, 5, 0))
            end
        end
    end
end)

local u103 = false
local u104 = {}

_AUTOFARM:AddToggle('Auto Farm', {
    Name = 'Auto Farm (Improved) - Kill NPCs',
    CurrentValue = false,
    Callback = function(p105)
        u103 = p105
    end,
})

local function u108(p106)
    local v107 = p106:IsA('Model') and (p106:FindFirstChild('Humanoid') and p106:FindFirstChild('HumanoidRootPart'))

    if v107 then
        if p106:FindFirstChildOfClass('Humanoid').Health <= 0 then
            v107 = false
        else
            v107 = not game.Players:GetPlayerFromCharacter(p106) and (p106.Name ~= 'Hospital' and p106.Name ~= 'Nurse') and true or false
        end
    end

    return v107
end

task.spawn(function()
    while true do
        repeat
            task.wait(0.5)
        until u103

        u104 = {}

        local v109, v110, v111 = ipairs(workspace:GetDescendants())

        while true do
            local v112

            v111, v112 = v109(v110, v111)

            if v111 == nil then
                break
            end
            if u108(v112) then
                table.insert(u104, v112)
            end
        end
    end
end)
task.spawn(function()
    while true do
        local u113 = false

        local function v114()
            u113 = true
        end

        task.wait(0.25)

        if u103 then
            local _Character3 = game.Players.LocalPlayer.Character

            if _Character3 then
                _Character3 = _Character3:FindFirstChild('HumanoidRootPart')
            end
            if _Character3 then
                local v116, v117, v118 = ipairs(u104)

                while true do
                    local v119

                    v118, v119 = v116(v117, v118)

                    if v118 == nil then
                        break
                    end
                    if u108(v119) then
                        local _HumanoidRootPart = v119:FindFirstChild('HumanoidRootPart')
                        local _Humanoid2 = v119:FindFirstChildOfClass('Humanoid')

                        _Character3.CFrame = _HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)

                        task.wait(0.05)
                        pcall(function()
                            _Humanoid2:TakeDamage(_Humanoid2.MaxHealth)
                        end)
                        v114()
                    end
                end
            end
        end
        if u113 then
            return
        end
    end
end)

local _RacePromptInteract = game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('RacePromptInteract')
local v123, v124, v125 = ipairs({
    'Oceanfront Dash',
    'Around The City',
    'Downtown Drag',
    'Pacer Test',
    'Eternal Drag',
    'Around The World',
    'Vertical Rush',
    'Pier Runner',
    'Runway Rush',
    'Fastlane Faceoff',
    'The Goliath',
    'Park Dash',
    'The Gauntlet',
})

while true do
    local u126

    v125, u126 = v123(v124, v125)

    if v125 == nil then
        break
    end

    _JOINRACE:AddButton({
        Text = 'Join ' .. u126,
        Func = function()
            _RacePromptInteract:FireServer('Join', u126)
        end,
        DoubleClick = false,
    })
end

local _LocalPlayer6 = game:GetService('Players').LocalPlayer
local _Workspace = game:GetService('Workspace')

local function u131(p129)
    local _HumanoidRootPart2 = (_LocalPlayer6.Character or _LocalPlayer6.CharacterAdded:Wait()):FindFirstChild('HumanoidRootPart')

    if _HumanoidRootPart2 then
        _HumanoidRootPart2.CFrame = CFrame.new(p129 + Vector3.new(0, 4, 0))
    end
end

local u132 = nil
local v133 = {}
local _Races = _Workspace:FindFirstChild('Races')

if _Races then
    local v135, v136, v137 = ipairs(_Races:GetChildren())

    while true do
        local v138

        v137, v138 = v135(v136, v137)

        if v137 == nil then
            break
        end
        if v138:IsA('Folder') then
            table.insert(v133, v138.Name)
        end
    end
end

_AUTORACE:AddDropdown('RaceSelector', {
    Values = v133,
    Multi = false,
    Default = nil,
    Text = 'Select Race',
    Callback = function(p139)
        u132 = p139
    end,
})

local u140 = false

_AUTORACE:AddToggle('AutoRaceToggle', {
    Text = 'Auto Race',
    Default = false,
    Callback = function(p141)
        u140 = p141

        if u140 then
            task.spawn(function()
                while u140 do
                    local _Races2 = _Workspace:FindFirstChild('Races')

                    if _Races2 and u132 then
                        local v143 = _Races2:FindFirstChild(u132)
                        local v144 = v143 and v143:FindFirstChild('Checkpoints')

                        if v144 then
                            local v145 = v144:GetChildren()

                            table.sort(v145, function(p146, p147)
                                return tonumber(p146.Name) < tonumber(p147.Name)
                            end)

                            local v148, v149, v150 = ipairs(v145)

                            while true do
                                local v151

                                v150, v151 = v148(v149, v150)

                                if v150 == nil or not u140 then
                                    break
                                end

                                local _Hit2 = v151:FindFirstChild('Hit')

                                if _Hit2 and _Hit2:IsA('BasePart') then
                                    u131(_Hit2.Position)
                                    task.wait(0.001)
                                end
                            end

                            task.wait(0.25)
                        end
                    end

                    task.wait(0.25)
                end
            end)
        end
    end,
})

local u153 = {
    ['OCEANFRONT DASH'] = Vector3.new(-75988.4, 3.9, 2277.5),
    ['PIER RUNNER'] = Vector3.new(-17659.8, 4, -6886.3),
    ['SEASIDE SPRINT'] = Vector3.new(10389.7, 3.9, -12632.5),
    ['PACER TEST'] = Vector3.new(10388.7, 3.9, -11845.8),
    ['VERTICAL RUSH'] = Vector3.new(16441.9, 4, 1536.2),
    ['FASTLANE FACEOFF'] = Vector3.new(2572.9, 4, 6920.9),
    ['RUNWAY RUSH'] = Vector3.new(-6201.4, 4.1, 13030),
    ['AROUND THE CITY'] = Vector3.new(-541.5, 4, -2436.5),
    ['AROUND THE WORLD'] = Vector3.new(3479.8, 4, -4111.2),
    JITTERS = Vector3.new(1923, 4, 1151.6),
    ['DOWNTOWN DRAG'] = Vector3.new(-1200.3, 4, 6264.8),
    ["BARRY'S APARTMENT"] = Vector3.new(-1703.9, 4, 500),
    ['PARK DASH'] = Vector3.new(646.3, 4.5, -368.2),
    CCPD = Vector3.new(288.1, 4, -968.3),
    ['VARIS TOWER'] = Vector3.new(-470.7, 4, 3772.1),
    ['ETERNAL DRAG'] = Vector3.new(-83062.8, 4, 4390.1),
    ['THE GOLIATH'] = Vector3.new(41447.1, 4, 1156.1),
    ['THE GAUNTLET'] = Vector3.new(39267.8, 4, 12719.1),
}
local v154, v155, v156 = pairs(u153)
local v157 = {}

while true do
    v156 = v154(v155, v156)

    if v156 == nil then
        break
    end

    table.insert(v157, v156)
end

table.sort(v157)
_TELEPORTS:AddDropdown('LocationDropdown', {
    Values = v157,
    Default = 1,
    Multi = false,
    Text = 'Choose Location',
    Callback = function(p158)
        local v159 = u153[p158]

        if v159 then
            local _LocalPlayer7 = game.Players.LocalPlayer

            if _LocalPlayer7 and _LocalPlayer7.Character and _LocalPlayer7.Character:FindFirstChild('HumanoidRootPart') then
                _LocalPlayer7.Character.HumanoidRootPart.CFrame = CFrame.new(v159)
            end
        end
    end,
})
_SCRIPTCREDITS:AddLabel('Swift Hub | Flashpoint')
_SCRIPTCREDITS:AddLabel('Made by: Swift')
_SCRIPTCREDITS:AddLabel('Updated: August 5, 2025')
_SCRIPTCREDITS:AddLabel('Script Version: v1.0.1')
_SCRIPTCREDITS:AddDivider()
_SCRIPTCREDITS:AddLabel('No Key System')
_SCRIPTCREDITS:AddDivider()
_SCRIPTCREDITS:AddLabel('Discord: https://discord.gg/9xJajtGA')
_SCRIPTCREDITS:AddButton({
    Text = 'Copy Discord Invite',
    Func = function()
        setclipboard('https://discord.gg/9xJajtGA')
    end,
})
_SCRIPTUPDATES:AddLabel('Improved Main Upgrades')
_SCRIPTUPDATES:AddLabel('Removed Main Upgrades Value')
_SCRIPTUPDATES:AddLabel('Added new MISC Groupbox')
_SCRIPTUPDATES:AddLabel('Noclip, GodMode and many more!')
_SCRIPTUPDATES:AddLabel('Added a New Cool Loading Screen!')
_MENUUI:AddButton({
    Text = 'Unload UI',
    Func = function()
        u14:Unload()
    end,
    DoubleClick = true,
})
_MENUUI:AddButton({
    Text = 'Rejoin Server',
    Func = function()
        local _TeleportService = game:GetService('TeleportService')
        local _LocalPlayer8 = game:GetService('Players').LocalPlayer

        _TeleportService:Teleport(game.PlaceId, _LocalPlayer8)
    end,
})
_MENUUI:AddButton({
    Text = 'Hop Servers',
    Func = function()
        local _HttpService = game:GetService('HttpService')
        local _TeleportService2 = game:GetService('TeleportService')
        local _Players2 = game:GetService('Players');

        (function()
            local u166 = 'https://games.roblox.com/v1/games/' .. game.PlaceId .. '/servers/Public?sortOrder=Asc&limit=100'
            local v167, v168 = pcall(function()
                return _HttpService:JSONDecode(game:HttpGet(u166))
            end)

            if v167 and (v168 and v168.data) then
                local v169, v170, v171 = ipairs(v168.data)

                while true do
                    local v172

                    v171, v172 = v169(v170, v171)

                    if v171 == nil then
                        break
                    end
                    if v172.playing < v172.maxPlayers and v172.id ~= game.JobId then
                        _TeleportService2:TeleportToPlaceInstance(game.PlaceId, v172.id, _Players2.LocalPlayer)

                        break
                    end
                end
            end
        end)()
    end,
})
_MENUUI:AddButton({
    Text = 'Redeem All Codes',
    Func = function()
        local v173, v174, v175 = ipairs({
            'Release',
            'FreeCoins',
            'FlashPoint',
            'Update1',
            'Rebirth',
            'Speedster',
        })

        while true do
            local u176

            v175, u176 = v173(v174, v175)

            if v175 == nil then
                break
            end

            pcall(function()
                game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('RedeemCode'):FireServer(u176)
            end)
            task.wait(0.2)
        end
    end,
})
