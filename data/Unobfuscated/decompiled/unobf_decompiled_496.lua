
local u1 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
local v2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
local v3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()
local v4 = u1
local v5 = u1.CreateWindow(v4, {
    Title = 'Aether Hub | Murder Mystery 2 - ' .. u1.Version,
    SubTitle = 'by Zyxer',
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 460),
    Acrylic = true,
    Theme = 'Darker',
    MinimizeKey = Enum.KeyCode.RightShift,
})
local v6 = {
    Discord = v5:AddTab({
        Title = 'Discord',
        Icon = 'link',
    }),
    Player = v5:AddTab({
        Title = 'Player',
        Icon = 'user',
    }),
    Visual = v5:AddTab({
        Title = 'Visuals',
        Icon = 'eye',
    }),
    Target = v5:AddTab({
        Title = 'Targets',
        Icon = 'crosshair',
    }),
    Settings = v5:AddTab({
        Title = 'Settings',
        Icon = 'settings',
    }),
}
local _ = u1.Options
local v7 = u1

u1.Notify(v7, {
    Title = 'Welcome to Aether Hub',
    Content = 'Your script has successfully loaded. Join our discord server for more scripts.',
    Duration = 8,
})
v6.Discord:AddParagraph({
    Title = 'Want more scripts?',
    Content = 'All our scripts are listed in our Discord server below! ',
})
v6.Discord:AddButton({
    Title = 'Join Discord',
    Description = 'Join our Discord server for updates and support.',
    Callback = function()
        setclipboard('discord.gg/uyM5Jd8knb')
        u1:Notify({
            Title = 'Copied!',
            Content = 'The Discord invite link has been copied to your clipboard!',
            Duration = 5,
        })
    end,
})
v6.Discord:AddParagraph({
    Title = 'Credits',
    Content = [[Our development team consists of only two people, so please be patient with us! 
 
Contributors: 
Zyxer - Developer 
Kyoka - Developer 

Aether Hub is a free script hub, and we are working hard to make it the best it can be. 

If you have any suggestions or feedback, please let us know!]],
})
v6.Player:AddToggle('NoClip', {
    Title = 'NoClip',
    Description = 'Walk through walls (disables on reset/jump).',
    Default = false,
}):OnChanged(function(p8)
    local _LocalPlayer = game.Players.LocalPlayer

    if _LocalPlayer and _LocalPlayer.Character then
        local v10, v11, v12 = ipairs(_LocalPlayer.Character:GetDescendants())

        while true do
            local v13

            v12, v13 = v10(v11, v12)

            if v12 == nil then
                break
            end
            if v13:IsA('BasePart') then
                v13.CanCollide = not p8
            end
        end
    end
end)

local u14 = false

v6.Player:AddToggle('InfiniteJump', {
    Title = 'Infinite Jump',
    Default = false,
}):OnChanged(function(p15)
    u14 = p15
end)

local u16 = false

v6.Player:AddToggle('ClickToTeleport', {
    Title = 'Click to Teleport',
    Default = false,
}):OnChanged(function(p17)
    u16 = p17
end)
v6.Player:AddSection('Movement')
v6.Player:AddSlider('Slider', {
    Title = 'Walkspeed',
    Description = 'Set this to 35 or below to avoid being kicked.',
    Default = 16,
    Min = 10,
    Max = 50,
    Rounding = 0,
    Increment = 1,
    Callback = function(p18)
        local _LocalPlayer2 = game.Players.LocalPlayer

        if _LocalPlayer2 and _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('Humanoid') then
            _LocalPlayer2.Character.Humanoid.WalkSpeed = p18
        end
    end,
})
v6.Player:AddSlider('JumpPower', {
    Title = 'Jump Power Multiplier',
    Description = 'Adjust your jump power multiplier.',
    Default = 50,
    Min = 50,
    Max = 200,
    Rounding = 0,
    Increment = 5,
    Callback = function(p20)
        local _LocalPlayer3 = game.Players.LocalPlayer

        if _LocalPlayer3 and _LocalPlayer3.Character and _LocalPlayer3.Character:FindFirstChild('Humanoid') then
            _LocalPlayer3.Character.Humanoid.JumpPower = p20
        end
    end,
})
v6.Player:AddParagraph({
    Title = 'Tips',
    Content = '- NoClip disables on reset or jump.\n- Infinite Jump works by holding space.\n- Use Click to Teleport carefully.',
})
game:GetService('UserInputService').JumpRequest:Connect(function()
    if u14 and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
        game.Players.LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)
game:GetService('UserInputService').InputBegan:Connect(function(p22, p23)
    if u16 and (p22.UserInputType == Enum.UserInputType.MouseButton1 and not p23) then
        local v24 = game.Players.LocalPlayer:GetMouse()
        local _LocalPlayer4 = game.Players.LocalPlayer

        if _LocalPlayer4 and _LocalPlayer4.Character and _LocalPlayer4.Character:FindFirstChild('HumanoidRootPart') then
            _LocalPlayer4.Character.HumanoidRootPart.CFrame = CFrame.new(v24.Hit.p)
        end
    end
end)

local _Players = game:GetService('Players')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _RunService = game:GetService('RunService')
local _LocalPlayer5 = _Players.LocalPlayer
local u30 = nil
local u31 = nil
local u32 = nil
local u33 = nil
local u34 = false
local u35 = false
local u36 = false
local u37 = {}

local function u39(p38)
    if p38 == 'Murderer' then
        return Color3.fromRGB(225, 0, 0)
    elseif p38 == 'Sheriff' then
        return Color3.fromRGB(0, 0, 225)
    elseif p38 == 'Hero' then
        return Color3.fromRGB(255, 250, 0)
    else
        return Color3.fromRGB(0, 225, 0)
    end
end
local function u41(p40)
    return p40 == 'Murderer' and 'Murderer' or (p40 == 'Sheriff' and 'Sheriff' or (p40 == 'Hero' and 'Hero' or 'Innocent'))
end
local function u43(p42)
    if p42 ~= _LocalPlayer5 and p42.Character and not p42.Character:FindFirstChild('Highlight') then
        Instance.new('Highlight', p42.Character)
    end
end
local function u48(p44)
    local _Character = p44.Character

    if _Character then
        _Character = p44.Character:FindFirstChild('Highlight')
    end
    if _Character then
        local v46 = u30

        if v46 then
            v46 = u30[p44.Name]
        end

        local v47 = u39

        if v46 then
            v46 = v46.Role
        end

        _Character.FillColor = v47(v46)
    end
end
local function u51(p49)
    local v50 = p49.Character and p49.Character:FindFirstChild('Highlight')

    if v50 then
        v50:Destroy()
    end
end
local function u55(p52)
    if p52 ~= _LocalPlayer5 and p52.Character and p52.Character:FindFirstChild('Head') then
        if u37[p52] then
            u37[p52]:Destroy()
        end

        local _BillboardGui = Instance.new('BillboardGui')

        _BillboardGui.Name = 'RoleTag'
        _BillboardGui.Adornee = p52.Character.Head
        _BillboardGui.Size = UDim2.new(0, 100, 0, 30)
        _BillboardGui.StudsOffset = Vector3.new(0, 2.5, 0)
        _BillboardGui.AlwaysOnTop = true
        _BillboardGui.Parent = p52.Character

        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.Size = UDim2.new(1, 0, 1, 0)
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.TextStrokeTransparency = 0.2
        _TextLabel.TextScaled = true
        _TextLabel.Font = Enum.Font.SourceSansBold
        _TextLabel.Parent = _BillboardGui
        u37[p52] = _BillboardGui
    end
end
local function u60(p56)
    local v57 = (p56 ~= _LocalPlayer5 and p56.Character and true or false) and (p56.Character:FindFirstChild('RoleTag') and p56.Character.RoleTag:FindFirstChildOfClass('TextLabel'))

    if v57 then
        local v58 = u30

        if v58 then
            v58 = u30[p56.Name]
        end

        local v59 = v58 and v58.Role or 'Innocent'

        v57.Text = '[' .. u41(v59) .. ']'
        v57.TextColor3 = u39(v59)
    end
end
local function u62(p61)
    if u37[p61] then
        u37[p61]:Destroy()

        u37[p61] = nil
    end
end
local function u66(p63)
    if p63 ~= _LocalPlayer5 and p63.Character and (p63.Character:FindFirstChild('HumanoidRootPart') and not p63.Character:FindFirstChild('DistanceLabel')) then
        local _BillboardGui2 = Instance.new('BillboardGui')

        _BillboardGui2.Name = 'DistanceLabel'
        _BillboardGui2.Adornee = p63.Character.HumanoidRootPart
        _BillboardGui2.Size = UDim2.new(0, 100, 0, 30)
        _BillboardGui2.StudsOffset = Vector3.new(0, -3, 0)
        _BillboardGui2.AlwaysOnTop = true
        _BillboardGui2.Parent = p63.Character

        local _TextLabel2 = Instance.new('TextLabel')

        _TextLabel2.Name = 'DistanceText'
        _TextLabel2.Size = UDim2.new(1, 0, 1, 0)
        _TextLabel2.BackgroundTransparency = 1
        _TextLabel2.TextColor3 = Color3.new(1, 1, 1)
        _TextLabel2.TextStrokeTransparency = 0.5
        _TextLabel2.TextScaled = true
        _TextLabel2.Font = Enum.Font.SourceSansBold
        _TextLabel2.Parent = _BillboardGui2
    end
end
local function u71(p67)
    local v68 = (p67 ~= _LocalPlayer5 and p67.Character and true or false) and (p67.Character:FindFirstChild('HumanoidRootPart') and p67.Character:FindFirstChild('DistanceLabel'))

    if v68 then
        local _DistanceText = v68:FindFirstChild('DistanceText')

        if _DistanceText and _LocalPlayer5.Character and _LocalPlayer5.Character:FindFirstChild('HumanoidRootPart') then
            local _Magnitude = (_LocalPlayer5.Character.HumanoidRootPart.Position - p67.Character.HumanoidRootPart.Position).Magnitude

            _DistanceText.Text = string.format('Distance: %d', math.floor(_Magnitude))
        end
    end
end
local function u74(p72)
    local v73 = p72.Character and p72.Character:FindFirstChild('DistanceLabel')

    if v73 then
        v73:Destroy()
    end
end

v6.Visual:AddToggle('HighlightToggle', {
    Title = 'Role Highlight',
    Description = 'Highlights players by their role.',
    Default = false,
}):OnChanged(function(p75)
    u34 = p75

    local v76 = _Players
    local v77, v78, v79 = ipairs(v76:GetPlayers())

    while true do
        local v80

        v79, v80 = v77(v78, v79)

        if v79 == nil then
            break
        end
        if not p75 then
            u51(v80)
        end
    end
end)
v6.Visual:AddToggle('RoleTagToggle', {
    Title = 'Role Tags',
    Description = "Shows a tag above each player's head with their role.",
    Default = false,
}):OnChanged(function(p81)
    u36 = p81

    if not p81 then
        local v82, v83, v84 = pairs(u37)

        while true do
            local v85

            v84, v85 = v82(v83, v84)

            if v84 == nil then
                break
            end

            u62(v84)
        end

        u37 = {}
    end
end)
v6.Visual:AddToggle('DistanceToggle', {
    Title = 'Distance Labels',
    Description = 'Displays the distance to each player.',
    Default = false,
}):OnChanged(function(p86)
    u35 = p86

    if not p86 then
        local v87 = _Players
        local v88, v89, v90 = ipairs(v87:GetPlayers())

        while true do
            local v91

            v90, v91 = v88(v89, v90)

            if v90 == nil then
                break
            end

            u74(v91)
        end
    end
end)
v6.Visual:AddParagraph({
    Title = 'Tips',
    Content = '- Only one highlight per player is shown.\n- Role tags and distance labels are visible for all except yourself.',
})
_Players.PlayerAdded:Connect(function(p92)
    p92.CharacterAdded:Connect(function()
        if u36 then
            task.wait(1)
            u55(p92)
        end
        if u35 then
            task.wait(1)
            u66(p92)
        end
    end)
end)

local v93 = _Players
local v94, v95, v96 = ipairs(_Players.GetPlayers(v93))
local u97 = _LocalPlayer5
local u98 = u34
local u99 = u30
local u100 = _Players
local u101 = u1
local u102 = u66
local u103 = u35
local u104 = u55
local u105 = u36

while true do
    local u106

    v96, u106 = v94(v95, v96)

    if v96 == nil then
        break
    end

    u106.CharacterAdded:Connect(function()
        if u105 then
            task.wait(1)
            u104(u106)
        end
        if u103 then
            task.wait(1)
            u102(u106)
        end
    end)
end

_RunService.RenderStepped:Connect(function()
    local _GetPlayerData = _ReplicatedStorage:FindFirstChild('GetPlayerData', true)

    if _GetPlayerData then
        u99 = _GetPlayerData:InvokeServer()
        u33 = nil
        u32 = nil
        u31 = nil

        local v108, v109, v110 = pairs(u99)

        while true do
            local v111

            v110, v111 = v108(v109, v110)

            if v110 == nil then
                break
            end
            if v111.Role ~= 'Murderer' then
                if v111.Role ~= 'Sheriff' then
                    if v111.Role == 'Hero' then
                        u33 = v110
                    end
                else
                    u32 = v110
                end
            else
                u31 = v110
            end
        end
    end
    if u98 then
        local v112 = u100
        local v113, v114, v115 = ipairs(v112:GetPlayers())

        while true do
            local v116

            v115, v116 = v113(v114, v115)

            if v115 == nil then
                break
            end

            u43(v116)
            u48(v116)
        end
    end
    if u105 then
        local v117 = u100
        local v118, v119, v120 = ipairs(v117:GetPlayers())

        while true do
            local v121

            v120, v121 = v118(v119, v120)

            if v120 == nil then
                break
            end

            u104(v121)
            u60(v121)
        end
    end
    if u103 then
        local v122 = u100
        local v123, v124, v125 = ipairs(v122:GetPlayers())

        while true do
            local v126

            v125, v126 = v123(v124, v125)

            if v125 == nil then
                break
            end

            u102(v126)
            u71(v126)
        end
    end
end)
v6.Target:AddSection('Spectate')

local function u133()
    local v127 = u100
    local v128, v129, v130 = ipairs(v127:GetPlayers())
    local v131 = {
        'No one selected',
    }

    while true do
        local v132

        v130, v132 = v128(v129, v130)

        if v130 == nil then
            break
        end
        if v132 ~= u97 then
            table.insert(v131, v132.Name)
        end
    end

    return v131
end

local _SpectateDropdown = v6.Target:AddDropdown('SpectateDropdown', {
    Title = 'Spectate Player',
    Values = u133(),
    Multi = false,
    Default = 1,
})
local u135 = nil
local _CurrentCamera = workspace.CurrentCamera
local v137 = _SpectateDropdown

_SpectateDropdown.OnChanged(v137, function(p138)
    if p138 == 'No one selected' then
        _CurrentCamera.CameraSubject = u97.Character and u97.Character:FindFirstChild('Humanoid') or u97.Character
        u135 = nil
    else
        local v139 = u100:FindFirstChild(p138)

        if v139 and v139.Character and v139.Character:FindFirstChild('Humanoid') then
            u135 = v139
            _CurrentCamera.CameraSubject = v139.Character.Humanoid
        end
    end
end)
u100.PlayerAdded:Connect(function()
    _SpectateDropdown:SetValues(u133())
end)
u100.PlayerRemoving:Connect(function()
    _SpectateDropdown:SetValues(u133())

    if u135 and not u100:FindFirstChild(u135.Name) then
        _CurrentCamera.CameraSubject = u97.Character and u97.Character:FindFirstChild('Humanoid') or u97.Character
        u135 = nil
    end
end)
v6.Target:AddSection('Teleports')

local _TeleportDropdown = v6.Target:AddDropdown('TeleportDropdown', {
    Title = 'Teleport to Player',
    Values = u133(),
    Multi = false,
    Default = 1,
})
local u141 = nil
local v142 = _TeleportDropdown

_TeleportDropdown.OnChanged(v142, function(p143)
    if p143 == 'No one selected' then
        u141 = nil
    else
        u141 = p143
    end
end)
v6.Target:AddButton({
    Title = 'Confirm Teleport',
    Description = 'Teleport to the selected player.',
    Callback = function()
        if u141 and u141 ~= 'No one selected' then
            local v144 = u100:FindFirstChild(u141)

            if v144 and v144.Character and (v144.Character:FindFirstChild('HumanoidRootPart') and u97.Character and u97.Character:FindFirstChild('HumanoidRootPart')) then
                u97.Character.HumanoidRootPart.CFrame = v144.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)

                u101:Notify({
                    Title = 'Teleported!',
                    Content = 'You have been teleported to ' .. u141 .. '.',
                    Duration = 4,
                })
            else
                u101:Notify({
                    Title = 'Teleport Failed',
                    Content = 'Could not teleport to the selected player.',
                    Duration = 4,
                })
            end
        else
            u101:Notify({
                Title = 'Teleport Failed',
                Content = 'Please select a player to teleport to.',
                Duration = 4,
            })
        end
    end,
})
u100.PlayerAdded:Connect(function()
    _TeleportDropdown:SetValues(u133())
end)
u100.PlayerRemoving:Connect(function()
    _TeleportDropdown:SetValues(u133())
end)
v2:SetLibrary(u101)
v3:SetLibrary(u101)
v2:IgnoreThemeSettings()
v2:SetIgnoreIndexes({})
v3:SetFolder('FluentScriptHub')
v2:SetFolder('FluentScriptHub/specific-game')
v3:BuildInterfaceSection(v6.Settings)
v2:BuildConfigSection(v6.Settings)
v5:SelectTab(1)
v2:LoadAutoloadConfig()
