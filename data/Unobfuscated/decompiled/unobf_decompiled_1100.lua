
loadstring(game:HttpGet('https://raw.githubusercontent.com/sudaisontopxd/FeedBack/refs/heads/main/PF'))()

local u1 = loadstring(game:HttpGet('https://github.com/Footagesus/WindUI/releases/latest/download/main.lua'))()

function gradient(p2, p3, p4)
    local v5 = #p2
    local v6 = ''

    for v7 = 1, v5 do
        local v8 = (v7 - 1) / math.max(v5 - 1, 1)

        v6 = v6 .. '<font color="rgb(' .. math.floor((p3.R + (p4.R - p3.R) * v8) * 255) .. ', ' .. math.floor((p3.G + (p4.G - p3.G) * v8) * 255) .. ', ' .. math.floor((p3.B + (p4.B - p3.B) * v8) * 255) .. ')">' .. p2:sub(v7, v7) .. '</font>'
    end

    return v6
end

local v9 = u1
local u10 = u1.CreateWindow(v9, {
    Title = 'PhantomFlux | Sudais X ',
    Icon = 'rbxassetid://79794145409508',
    IconThemed = true,
    Author = 'Flag Wars Rewrite',
    Folder = 'PhantomFluxRewrite',
    Size = UDim2.fromOffset(580, 460),
    Transparent = true,
    Theme = 'Dark',
    User = {
        Enabled = true,
        Callback = function()
            print('User button clicked!')
        end,
        Anonymous = false,
    },
    SideBarWidth = 200,
    ScrollBarEnabled = true,
    KeySystem = false,
})

u10:CreateTopbarButton('MyCustomButton1', 'bird', function()
    print('clicked 1!')
end, 990)
u10:CreateTopbarButton('MyCustomButton2', 'droplet-off', function()
    print('clicked 2!')
end, 989)
u10:CreateTopbarButton('MyCustomButton3', 'battery-plus', function()
    print('clicked 3!!')
end, 988)
u10:EditOpenButton({
    Title = 'PhantomFlux Rewrite By Sudais',
    Icon = 'monitor',
    CornerRadius = UDim.new(0, 16),
    StrokeThickness = 2,
    Color = ColorSequence.new(Color3.fromHex('FF0F7B'), Color3.fromHex('F89B29')),
    Draggable = true,
})

local v11 = {
    AboutTab = u10:Tab({
        Title = 'About Us',
        Icon = 'info',
    }),
    KillTab = u10:Tab({
        Title = 'Main',
        Icon = 'app-window',
    }),
    ModsTab = u10:Tab({
        Title = 'Gun Mods',
        Icon = 'infinity',
    }),
    PlayerTab = u10:Tab({
        Title = 'Player',
        Icon = 'user-plus',
    }),
    TrollTab = u10:Tab({
        Title = 'Troll',
        Icon = 'skull',
    }),
    divider1 = u10:Divider(),
    WindowTab = u10:Tab({
        Title = 'Window and File Configuration',
        Icon = 'settings',
        Desc = 'Manage window settings and file configurations.',
        ShowTabTitle = true,
    }),
    CreateThemeTab = u10:Tab({
        Title = 'Create Theme',
        Icon = 'palette',
        Desc = 'Design and apply custom themes.',
    }),
}

u10:SelectTab(1)
v11.AboutTab:Paragraph({
    Title = 'Who Are We?',
    Icon = 'user-circle',
    Desc = 'Sudais is a Luau & C# dev. He makes scripts.',
})
v11.AboutTab:Paragraph({
    Title = 'Discord Invites',
    Icon = 'discord',
    Desc = 'Join our communities for updates and support!',
})
v11.AboutTab:Button({
    Title = 'Sudais X Cheats Discord Link (Click to Copy)',
    Icon = 'link',
    Callback = function()
        setclipboard('https://discord.gg/yzuWzSpCg7')
        u1:Notify({
            Title = 'Copied!',
            Content = 'Sudais X Cheats Discord link copied!',
            Duration = 3,
        })
    end,
})

local _CoreGui = game:GetService('CoreGui')
local _UserInputService = game:GetService('UserInputService')

local function u19()
    local v14 = _CoreGui
    local v15, v16, v17 = ipairs(v14:GetDescendants())

    while true do
        local v18

        v17, v18 = v15(v16, v17)

        if v17 == nil then
            break
        end
        if v18:IsA('ScreenGui') and v18:FindFirstChild('WindUI') then
            return v18.WindUI
        end
    end
end

local u20 = u19()
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'WindUIToggleButton'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui.Parent = _CoreGui

local _ImageButton = Instance.new('ImageButton')

_ImageButton.Name = 'LogoButton'
_ImageButton.Size = UDim2.new(0, 60, 0, 60)
_ImageButton.Position = UDim2.new(0, 672, 0, 383.5)
_ImageButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageButton.BackgroundTransparency = 0.05
_ImageButton.Image = 'rbxassetid://79794145409508'
_ImageButton.ScaleType = Enum.ScaleType.Fit
_ImageButton.Parent = _ScreenGui

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(1, 0)
_UICorner.Parent = _ImageButton

_ImageButton.MouseEnter:Connect(function()
    _ImageButton.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
end)
_ImageButton.MouseLeave:Connect(function()
    _ImageButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
end)
_ImageButton.MouseButton1Click:Connect(function()
    u20 = u20 or u19()

    if u20 then
        u20.Enabled = not u20.Enabled
    else
        warn('[WindUI] Could not find WindUI to toggle.')
    end
end)

local u24 = false
local u25 = nil
local u26 = nil
local u27 = nil

_ImageButton.InputBegan:Connect(function(p28)
    if p28.UserInputType == Enum.UserInputType.MouseButton1 or p28.UserInputType == Enum.UserInputType.Touch then
        u24 = true
        u26 = p28.Position
        u27 = _ImageButton.Position

        p28.Changed:Connect(function()
            if p28.UserInputState == Enum.UserInputState.End then
                u24 = false
            end
        end)
    end
end)
_ImageButton.InputChanged:Connect(function(p29)
    if p29.UserInputType == Enum.UserInputType.MouseMovement or p29.UserInputType == Enum.UserInputType.Touch then
        u25 = p29
    end
end)
_UserInputService.InputChanged:Connect(function(p30)
    if p30 == u25 and u24 then
        local v31 = p30.Position - u26

        _ImageButton.Position = UDim2.new(u27.X.Scale, u27.X.Offset + v31.X, u27.Y.Scale, u27.Y.Offset + v31.Y)
    end
end)
v11.KillTab:Section({
    Title = 'Main Features',
    Icon = 'skull',
})
v11.KillTab:Toggle({
    Title = 'Auto Kill All',
    Default = false,
    Callback = function(p32)
        getgenv().AutoKillAll = p32

        u1:Notify({
            Title = 'Auto Kill All',
            Content = p32 and 'Enabled' or 'Disabled',
            Duration = 3,
        })
    end,
})

local _Players = game:GetService('Players')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _RunService = game:GetService('RunService')
local _WeaponHit = _ReplicatedStorage:WaitForChild('WeaponsSystem'):WaitForChild('Network'):WaitForChild('WeaponHit')
local _LocalPlayer = _Players.LocalPlayer
local _Institutionalwhite = BrickColor.new('Institutional white')

local function u42()
    local _D = (game.JobId or '5678'):gsub('%D', '')
    local v40 = {}

    for v41 = 1, #_D do
        table.insert(v40, tostring(string.byte(_D:sub(v41, v41))))
    end

    return table.concat(v40, '<')
end
local function u44()
    local _Character = _LocalPlayer.Character

    if _Character then
        _Character = _LocalPlayer.Character:FindFirstChildOfClass('Tool')
    end

    return _Character
end
local function u53(p45)
    if getgenv().AutoKillAll then
        if p45.Character then
            if p45 ~= _LocalPlayer then
                if p45.Team ~= _LocalPlayer.Team then
                    if p45.TeamColor ~= _Institutionalwhite then
                        local _Character2 = p45.Character
                        local _Humanoid = _Character2:FindFirstChildOfClass('Humanoid')
                        local v48 = _Character2:FindFirstChild('Head') or _Character2:FindFirstChild('HumanoidRootPart')
                        local _Character3 = _LocalPlayer.Character

                        if _Character3 then
                            _Character3 = _Character3:FindFirstChild('HumanoidRootPart')
                        end

                        local v50 = u44()

                        if _Humanoid and (_Humanoid.Health > 0 and (v48 and (_Character3 and v50))) then
                            local _Magnitude = (v48.Position - _Character3.Position).Magnitude
                            local v52 = {
                                v50,
                                {
                                    HitPart = v48,
                                    pid = 1,
                                    Distance = _Magnitude,
                                    HitNormal = (v48.Position - _Character3.Position).Unit,
                                    MaxDistance = _Magnitude,
                                    Time = tick() % 1,
                                    Material = Enum.Material.SmoothPlastic,
                                    ExplodeOnImpact = false,
                                    HitPoint = v48.Position,
                                    sid = math.random(1, 9999),
                                },
                                u42(),
                            }

                            _WeaponHit:FireServer(unpack(v52))
                        end
                    end
                else
                    return
                end
            else
                return
            end
        else
            return
        end
    else
        return
    end
end

_RunService.Heartbeat:Connect(function()
    if getgenv().AutoKillAll then
        local v54 = _Players
        local v55, v56, v57 = pairs(v54:GetPlayers())

        while true do
            local v58

            v57, v58 = v55(v56, v57)

            if v57 == nil then
                break
            end

            u53(v58)
        end
    end
end)
_Players.PlayerAdded:Connect(function(p59)
    p59.CharacterAdded:Connect(function()
        task.wait(0.1)
        u53(p59)
    end)
end)
_LocalPlayer.Character.ChildAdded:Connect(function(p60)
    if getgenv().AutoKillAll and p60:IsA('Tool') then
        local v61 = _Players
        local v62, v63, v64 = pairs(v61:GetPlayers())

        while true do
            local v65

            v64, v65 = v62(v63, v64)

            if v64 == nil then
                break
            end

            u53(v65)
        end
    end
end)
v11.KillTab:Paragraph({
    Title = 'Tip',
    Icon = 'lightbulb',
    Desc = 'Enable Auto Kill And Hold Any Weapon',
})
v11.KillTab:Toggle({
    Title = 'Auto Dig',
    Default = false,
    Callback = function(p66)
        getgenv().AutoDig = p66

        u1:Notify({
            Title = 'Auto Dig',
            Content = p66 and 'Enabled' or 'Disabled',
            Duration = 3,
        })
    end,
})

local _Players2 = game:GetService('Players')
local _ReplicatedStorage2 = game:GetService('ReplicatedStorage')
local _Workspace = game:GetService('Workspace')
local _Dig = _ReplicatedStorage2:WaitForChild('Events'):WaitForChild('Dig')
local v71 = _Workspace
local _CurrentDirt = _Workspace.WaitForChild(v71, 'Core'):WaitForChild('CurrentDirt')
local u73 = 'Shovel'
local _LocalPlayer2 = _Players2.LocalPlayer

local function u92(p75)
    local _Character4 = _LocalPlayer2.Character

    if not (_Character4 and _Character4:FindFirstChild('HumanoidRootPart')) then
        return {}
    end

    local _HumanoidRootPart = _Character4.HumanoidRootPart
    local v78 = _CurrentDirt
    local v79, v80, v81 = ipairs(v78:GetChildren())
    local v82 = {}

    while true do
        local v83

        v81, v83 = v79(v80, v81)

        if v81 == nil then
            break
        end

        local v84, v85, v86 = ipairs(v83:GetChildren())

        while true do
            local v87

            v86, v87 = v84(v85, v86)

            if v86 == nil then
                break
            end
            if v87.Name:lower():find('dirt') and v87:IsA('BasePart') then
                table.insert(v82, {
                    part = v87,
                    dist = (v87.Position - _HumanoidRootPart.Position).Magnitude,
                })
            end
        end
    end

    table.sort(v82, function(p88, p89)
        return p88.dist < p89.dist
    end)

    local v90 = {}

    for v91 = 1, math.min(p75, #v82)do
        table.insert(v90, v82[v91].part)
    end

    return v90
end

task.spawn(function()
    while task.wait(0.2) do
        if getgenv().AutoDig then
            local v93 = u92(150)
            local v94, v95, v96 = ipairs(v93)

            while true do
                local v97

                v96, v97 = v94(v95, v96)

                if v96 == nil then
                    break
                end

                _Dig:FireServer(u73, v97)
            end
        end
    end
end)
v11.KillTab:Toggle({
    Title = 'TriggerBot [Mobile Compatible]',
    Default = false,
    Callback = function(p98)
        getgenv().TriggerBot = p98

        u1:Notify({
            Title = 'TriggerBot',
            Content = p98 and 'Enabled' or 'Disabled',
            Duration = 3,
        })

        local _Players3 = game:GetService('Players')
        local _LocalPlayer3 = _Players3.LocalPlayer
        local _RunService2 = game:GetService('RunService')
        local _CurrentCamera = _Workspace.CurrentCamera
        local _UserInputService2 = game:GetService('UserInputService')

        _RunService2.Stepped:Connect(function()
            if getgenv().TriggerBot then
                local v104 = nil

                if _UserInputService2.TouchEnabled ~= false then
                    local v105 = _CurrentCamera:ScreenPointToRay(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
                    local v106, v107 = _Workspace:FindPartOnRayWithIgnoreList(Ray.new(v105.Origin, v105.Direction * 9999), {
                        _LocalPlayer3.Character,
                        _CurrentCamera,
                    })

                    if v106 and v107 then
                        v104 = _Players3:GetPlayerFromCharacter(v106.Parent) or _Players3:GetPlayerFromCharacter(v106.Parent.Parent)
                    end
                else
                    local v108 = _LocalPlayer3:GetMouse()
                    local v109 = _CurrentCamera:ScreenPointToRay(v108.X, v108.Y)
                    local v110, v111 = _Workspace:FindPartOnRayWithIgnoreList(Ray.new(v109.Origin, v109.Direction * 9999), {
                        _LocalPlayer3.Character,
                        _CurrentCamera,
                    })

                    if v110 and v111 then
                        v104 = _Players3:GetPlayerFromCharacter(v110.Parent) or _Players3:GetPlayerFromCharacter(v110.Parent.Parent)
                    end
                end
                if v104 and (v104.Team ~= _LocalPlayer3.Team and v104 ~= _LocalPlayer3) then
                    if _UserInputService2.TouchEnabled ~= false then
                        local _Character5 = _LocalPlayer3.Character

                        if _Character5 then
                            _Character5 = _LocalPlayer3.Character:FindFirstChildOfClass('Tool')
                        end
                        if _Character5 and _Character5:FindFirstChild('Handle') then
                            _Character5:Activate()
                        end
                    else
                        mouse1click()
                    end
                end
            end
        end)
    end,
})
v11.ModsTab:Toggle({
    Title = 'Infinite Ammo',
    Default = false,
    Callback = function(p113)
        getgenv().InfiniteAmmo = p113

        u1:Notify({
            Title = 'Infinite Ammo',
            Content = p113 and 'Enabled' or 'Disabled',
            Duration = 3,
        })

        local v114 = getrawmetatable(game)

        setreadonly(v114, false)

        local ___index = v114.__index
        local u116 = {
            AmmoCapacity = 7777,
            CurrentAmmo = 7777,
        }

        function v114.__index(p117, p118)
            if getgenv().InfiniteAmmo and (u116[tostring(p117)] and tostring(p118) == 'Value') then
                return u116[tostring(p117)]
            else
                return ___index(p117, p118)
            end
        end
    end,
})
v11.ModsTab:Toggle({
    Title = 'Instant Fire (Reset after enabling)',
    Default = false,
    Callback = function(p119)
        getgenv().InfiniteBullet = p119

        u1:Notify({
            Title = 'Inf BulletSpeed',
            Content = p119 and 'Enabled' or 'Disabled',
            Duration = 3,
        })

        local u120 = {
            AmmoCapacity = 9999,
            BulletSpeed = 9999,
            CrosshairScale = 0,
            FlashBrightness = 0,
            FlashRange = 0,
            GravityFactor = 0,
            HeadshotCooldown = 0,
            HeadshotDamage = 9999,
            HitDamage = 9999,
            MaxSpread = 0,
            MinSpread = 0,
            MuzzleFlashSize0 = 0,
            MuzzleFlashSize1 = 0,
            RecoilDecay = 0,
            RecoilMax = 0,
            RecoilMin = 0,
            ShotCooldown = 0,
            ZoomFactor = 10,
            NumProjectiles = 1,
            FireMode = 'Automatic',
        }

        local function u128(p121)
            if getgenv().InfiniteBullet then
                if p121 and p121:IsA('ModuleScript') then
                    local v122, v123 = pcall(require, p121)

                    if v122 and type(v123) == 'table' then
                        local v124, v125, v126 = pairs(u120)

                        while true do
                            local v127

                            v126, v127 = v124(v125, v126)

                            if v126 == nil then
                                break
                            end
                            if v123[v126] ~= nil then
                                v123[v126] = v127
                            end
                        end
                    end
                end
            else
                return
            end
        end

        local _LocalPlayer4 = game:GetService('Players').LocalPlayer

        if _LocalPlayer4.Character then
            local v130, v131, v132 = ipairs(_LocalPlayer4.Character:GetChildren())

            while true do
                local v133

                v132, v133 = v130(v131, v132)

                if v132 == nil then
                    break
                end
                if v133:IsA('Tool') and getgenv().InfiniteBullet then
                    local _Config = v133:FindFirstChild('Config')

                    if _Config then
                        u128(_Config)
                    end
                end
            end
        end

        _LocalPlayer4.Character.ChildAdded:Connect(function(p135)
            local v136 = getgenv().InfiniteBullet and (p135:IsA('Tool') and p135:FindFirstChild('Config'))

            if v136 then
                u128(v136)
            end
        end)
        _LocalPlayer4.Backpack.ChildAdded:Connect(function(p137)
            if p137:IsA('Tool') then
                p137.AncestryChanged:Connect(function(_, p138)
                    local v139 = getgenv().InfiniteBullet and p138 == _LocalPlayer4.Character and p137:FindFirstChild('Config')

                    if v139 then
                        u128(v139)
                    end
                end)
            end
        end)
    end,
})
v11.ModsTab:Toggle({
    Title = 'Fast Swing (Shovel, Sword, etc)',
    Default = false,
    Callback = function(p140)
        getgenv().FastSwing = p140

        u1:Notify({
            Title = 'Fast Swing',
            Content = p140 and 'Enabled' or 'Disabled',
            Duration = 3,
        })

        local v141 = getrawmetatable(game)

        setreadonly(v141, false)

        local ___index2 = v141.__index
        local u143 = {
            Cooldown = 0,
            Value = 0,
            DirtDamage = 7777,
            SwingCooldown = 0,
            HitRate = 0,
        }

        function v141.__index(p144, p145)
            if getgenv().FastSwing and (u143[tostring(p144)] and tostring(p145) == 'Value') then
                return u143[tostring(p144)]
            else
                return ___index2(p144, p145)
            end
        end
    end,
})
v11.PlayerTab:Section({
    Title = 'Sliders',
    Icon = 'adjustments',
})
v11.PlayerTab:Slider({
    Title = 'WalkSpeed',
    Value = {
        Min = 1,
        Max = 1000,
        Default = 16,
    },
    Step = 1,
    Callback = function(p146)
        local _LocalPlayer5 = game:GetService('Players').LocalPlayer
        local _Humanoid2 = (_LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:Wait()):FindFirstChildWhichIsA('Humanoid')

        if _Humanoid2 then
            _Humanoid2.WalkSpeed = p146

            if HumanModCons and HumanModCons.wsLoop then
                HumanModCons.wsLoop:Disconnect()
            end

            HumanModCons = HumanModCons or {}
            HumanModCons.wsLoop = _Humanoid2:GetPropertyChangedSignal('WalkSpeed'):Connect(function()
                if _Humanoid2.WalkSpeed ~= p146 then
                    _Humanoid2.WalkSpeed = p146
                end
            end)

            if HumanModCons.wsCA then
                HumanModCons.wsCA:Disconnect()
            end

            HumanModCons.wsCA = _LocalPlayer5.CharacterAdded:Connect(function(p149)
                _Humanoid2 = p149:WaitForChild('Humanoid')
                _Humanoid2.WalkSpeed = p146
                HumanModCons.wsLoop = _Humanoid2:GetPropertyChangedSignal('WalkSpeed'):Connect(function()
                    if _Humanoid2.WalkSpeed ~= p146 then
                        _Humanoid2.WalkSpeed = p146
                    end
                end)
            end)
        end
    end,
})
v11.PlayerTab:Slider({
    Title = 'Jump Height',
    Value = {
        Min = 1,
        Max = 1000,
        Default = 16,
    },
    Step = 1,
    Callback = function(p150)
        local _LocalPlayer6 = game.Players.LocalPlayer

        local function u153(p152)
            if p152.UseJumpPower then
                p152.JumpPower = p150
            else
                p152.JumpHeight = p150
            end
        end

        local _Character6 = _LocalPlayer6.Character
        local v155 = _Character6 and _Character6:FindFirstChildOfClass('Humanoid')

        if v155 then
            u153(v155)
        end

        _LocalPlayer6.CharacterAdded:Connect(function(p156)
            u153((p156:WaitForChild('Humanoid')))
        end)
    end,
})
v11.PlayerTab:Toggle({
    Title = 'Noclip',
    Value = false,
    Callback = function(p157)
        local _RunService3 = game:GetService('RunService')
        local _LocalPlayer7 = game:GetService('Players').LocalPlayer
        local u160 = 'HumanoidRootPart'

        if p157 then
            Noclipping = _RunService3.Stepped:Connect(function()
                local _Character7 = _LocalPlayer7.Character

                if _Character7 then
                    local v162, v163, v164 = ipairs(_Character7:GetDescendants())

                    while true do
                        local v165

                        v164, v165 = v162(v163, v164)

                        if v164 == nil then
                            break
                        end
                        if v165:IsA('BasePart') and (v165.CanCollide and v165.Name ~= u160) then
                            v165.CanCollide = false
                        end
                    end
                end
            end)
        elseif Noclipping then
            Noclipping:Disconnect()

            Noclipping = nil
        end
    end,
})
v11.PlayerTab:Button({
    Title = 'Teleport To Mobile Server',
    Callback = function()
        game:GetService('ReplicatedStorage').Events.TeleportToMobileServer:FireServer()
    end,
})

local _Players4 = game:GetService('Players')
local _LocalPlayer8 = _Players4.LocalPlayer
local _Institutionalwhite2 = BrickColor.new('Institutional white')

getgenv().selectedPlayerName = nil

local function u175()
    local v169 = _Players4
    local v170, v171, v172 = ipairs(v169:GetPlayers())
    local v173 = {}

    while true do
        local v174

        v172, v174 = v170(v171, v172)

        if v172 == nil then
            break
        end
        if v174 ~= _LocalPlayer8 and (v174.Team ~= _LocalPlayer8.Team and v174.TeamColor ~= _Institutionalwhite2) then
            table.insert(v173, v174.Name)
        end
    end

    return v173
end

local u177 = v11.TrollTab:Dropdown({
    Title = 'Select Target Player',
    Values = u175(),
    Value = nil,
    Multi = false,
    AllowNone = false,
    Callback = function(p176)
        getgenv().selectedPlayerName = p176
    end,
})

local function u178()
    if u177 and u177.SetValues then
        u177:SetValues(u175())
    end
end

_Players4.PlayerAdded:Connect(u178)
_Players4.PlayerRemoving:Connect(u178)
v11.TrollTab:Button({
    Title = 'Refresh Player List',
    Callback = function()
        u178()
    end,
})
v11.TrollTab:Button({
    Title = 'Teleport To Player',
    Callback = function()
        local _selectedPlayerName = getgenv().selectedPlayerName

        if _selectedPlayerName then
            local v180 = _Players4:FindFirstChild(_selectedPlayerName)

            if v180 and v180.Character and v180.Character:FindFirstChild('HumanoidRootPart') then
                if _LocalPlayer8.Character and _LocalPlayer8.Character:FindFirstChild('Head') then
                    _LocalPlayer8.Character.HumanoidRootPart.CFrame = v180.Character.HumanoidRootPart.CFrame

                    u1:Notify({
                        Title = 'Teleport',
                        Content = 'Teleported to ' .. v180.Name,
                        Duration = 3,
                        Icon = 'check-circle',
                    })
                end
            else
                u1:Notify({
                    Title = 'Teleport Error',
                    Content = 'Could not find target player\u{2019}s character.',
                    Duration = 3,
                    Icon = 'x-circle',
                })
            end
        else
            u1:Notify({
                Title = 'Teleport Error',
                Content = 'Please select a player first.',
                Duration = 3,
                Icon = 'x-circle',
            })
        end
    end,
})
v11.TrollTab:Button({
    Title = 'Fling Player',
    Callback = function()
        local _selectedPlayerName2 = getgenv().selectedPlayerName

        if _selectedPlayerName2 then
            local v182 = _Players4:FindFirstChild(_selectedPlayerName2)

            if v182 and (v182 ~= _LocalPlayer8 and v182.Character) and v182.Character:FindFirstChild('HumanoidRootPart') then
                local _Character8 = _LocalPlayer8.Character

                if _Character8 then
                    _Character8 = _LocalPlayer8.Character:FindFirstChild('Head')
                end
                if not _Character8 then
                    u1:Notify({
                        Title = 'Fling Error',
                        Content = 'Your HumanoidRootPart not found.',
                        Duration = 3,
                        Icon = 'x-circle',
                    })

                    return
                end

                local _BodyThrust = Instance.new('BodyThrust')

                _BodyThrust.Parent = _Character8
                _BodyThrust.Force = Vector3.new(9999, 9999, 9999)
                _BodyThrust.Name = 'YeetForce'

                while _LocalPlayer8.Character and (_LocalPlayer8.Character:FindFirstChild('HumanoidRootPart') and v182.Character and v182.Character:FindFirstChild('HumanoidRootPart')) do
                    _LocalPlayer8.Character.HumanoidRootPart.CFrame = v182.Character.HumanoidRootPart.CFrame
                    _BodyThrust.Location = v182.Character.HumanoidRootPart.Position

                    game:GetService('RunService').Heartbeat:Wait()

                    if not v182.Character:FindFirstChild('Head') then
                        break
                    end
                end

                _BodyThrust:Destroy()
                u1:Notify({
                    Title = 'Fling',
                    Content = 'Attempted to fling ' .. v182.Name,
                    Duration = 3,
                    Icon = 'alert-triangle',
                })
            else
                u1:Notify({
                    Title = 'Fling Error',
                    Content = 'Target player not valid or missing HRP.',
                    Duration = 3,
                    Icon = 'x-circle',
                })
            end
        else
            u1:Notify({
                Title = 'Fling Error',
                Content = 'Please select a player first.',
                Duration = 3,
                Icon = 'x-circle',
            })
        end
    end,
})

local _Players5 = game:GetService('Players')
local _ReplicatedStorage3 = game:GetService('ReplicatedStorage')
local _LocalPlayer9 = _Players5.LocalPlayer
local _Institutionalwhite3 = BrickColor.new('Institutional white')
local _WeaponHit2 = _ReplicatedStorage3:WaitForChild('WeaponsSystem'):WaitForChild('Network'):WaitForChild('WeaponHit')

local function u193()
    local _D2 = (game.JobId or '5678'):gsub('%D', '')
    local v191 = {}

    for v192 = 1, #_D2 do
        table.insert(v191, tostring(string.byte(_D2:sub(v192, v192))))
    end

    return table.concat(v191, '<')
end
local function u195()
    local _Character9 = _LocalPlayer9.Character

    if _Character9 then
        _Character9 = _LocalPlayer9.Character:FindFirstChildOfClass('Tool')
    end

    return _Character9
end
local function u205(p196)
    if p196.Character then
        if p196 ~= _LocalPlayer9 then
            if p196.Team ~= _LocalPlayer9.Team then
                if p196.TeamColor ~= _Institutionalwhite3 then
                    local _Character10 = p196.Character
                    local _Humanoid3 = _Character10:FindFirstChildOfClass('Humanoid')
                    local _HumanoidRootPart2 = _Character10:FindFirstChild('HumanoidRootPart')
                    local _Character11 = _LocalPlayer9.Character

                    if _Character11 then
                        _Character11 = _Character11:FindFirstChild('HumanoidRootPart')
                    end

                    local v201 = u195()

                    if _Humanoid3 and (_Humanoid3.Health > 0 and (_HumanoidRootPart2 and (_Character11 and v201))) then
                        local _Magnitude2 = (_HumanoidRootPart2.Position - _Character11.Position).Magnitude
                        local _Unit = (_HumanoidRootPart2.Position - _Character11.Position).Unit

                        for _ = 1, 10 do
                            local v204 = {
                                v201,
                                {
                                    p = _HumanoidRootPart2.Position,
                                    pid = 1,
                                    part = _HumanoidRootPart2,
                                    d = _Magnitude2,
                                    maxDist = _Magnitude2,
                                    h = _Humanoid3,
                                    m = Enum.Material.Neon,
                                    sid = math.random(1, 9999),
                                    t = tick() % 1,
                                    n = _Unit,
                                },
                                u193(),
                            }

                            _WeaponHit2:FireServer(unpack(v204))
                            task.wait(0.05)
                        end
                    end
                end
            else
                return
            end
        else
            return
        end
    else
        return
    end
end

getgenv().selectedPlayerName = nil

local _ = nil

local function _()
    local v206 = _Players5
    local v207, v208, v209 = ipairs(v206:GetPlayers())
    local v210 = {}

    while true do
        local v211

        v209, v211 = v207(v208, v209)

        if v209 == nil then
            break
        end
        if v211 ~= _LocalPlayer9 and (v211.Team ~= _LocalPlayer9.Team and v211.TeamColor ~= _Institutionalwhite3) then
            table.insert(v210, v211.Name)
        end
    end

    return v210
end

v11.TrollTab:Button({
    Title = 'Kill Player',
    Callback = function()
        local _selectedPlayerName3 = getgenv().selectedPlayerName

        if _selectedPlayerName3 then
            local v213 = _Players5:FindFirstChild(_selectedPlayerName3)

            if v213 and v213 ~= _LocalPlayer9 then
                u205(v213)
                u1:Notify({
                    Title = 'Kill',
                    Content = 'Attacked ' .. v213.Name,
                    Duration = 3,
                    Icon = 'alert-triangle',
                })
            else
                u1:Notify({
                    Title = 'Kill Error',
                    Content = 'Target player not valid.',
                    Duration = 3,
                    Icon = 'x-circle',
                })
            end
        else
            u1:Notify({
                Title = 'Kill Error',
                Content = 'Please select a player first.',
                Duration = 3,
                Icon = 'x-circle',
            })
        end
    end,
})
v11.KillTab:Toggle({
    Title = 'Auto Capture Flag [Improved Tween]',
    Default = false,
    Callback = function(p214)
        getgenv().AutoFlag = p214

        u1:Notify({
            Title = 'Auto Capture Flag',
            Content = p214 and 'Enabled' or 'Disabled',
            Duration = 3,
        })

        local _LocalPlayer10 = game:GetService('Players').LocalPlayer
        local _Workspace2 = game:GetService('Workspace')
        local _TweenService = game:GetService('TweenService')

        local function u221()
            local _Team = _LocalPlayer10.Team

            if not _Team or _Team.Name == 'Neutral' then
                return nil, nil, 'Neutral'
            end

            local _TeamBlue = _Workspace2.Core.Flags:FindFirstChild('Team Blue')
            local _TeamRed = _Workspace2.Core.Flags:FindFirstChild('Team Red')

            if not (_TeamBlue and _TeamRed) then
                return nil, nil, 'Loading'
            end
            if _Team.Name == 'Team Blue' then
                return _TeamRed.Flag.HumanoidRootPart, _TeamBlue.Flag.HumanoidRootPart, 'Blue'
            end
            if _Team.Name == 'Team Red' then
                return _TeamBlue.Flag.HumanoidRootPart, _TeamRed.Flag.HumanoidRootPart, 'Red'
            end
        end
        local function u232(p222)
            local _Character12 = _LocalPlayer10.Character

            if _Character12 then
                local _HumanoidRootPart3 = _Character12:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart3 then
                    local v225 = p222 + Vector3.new(math.random(-2, 2), math.random(1, 3), math.random(-2, 2))
                    local _Magnitude3 = (_HumanoidRootPart3.Position - v225).Magnitude
                    local v227 = math.clamp(_Magnitude3 / 15, 6, 20)
                    local v228 = Vector3.new(math.random(-3, 3), math.random(0, 2), math.random(-3, 3))
                    local v229 = _HumanoidRootPart3.Position:Lerp(v225, 0.5) + v228
                    local v230 = _TweenService:Create(_HumanoidRootPart3, TweenInfo.new(_Magnitude3 / 2 / v227, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        CFrame = CFrame.new(v229),
                    })
                    local v231 = _TweenService:Create(_HumanoidRootPart3, TweenInfo.new(_Magnitude3 / 2 / v227, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
                        CFrame = CFrame.new(v225),
                    })

                    v230:Play()
                    v230.Completed:Wait()
                    v231:Play()
                    v231.Completed:Wait()
                end
            else
                return
            end
        end

        task.spawn(function()
            while getgenv().AutoFlag do
                local u233, u234, v235 = u221()

                if v235 == 'Neutral' then
                    u1:Notify({
                        Title = 'Auto Capture Flag',
                        Content = 'Join a team to enable Auto Flag!',
                        Duration = 5,
                    })
                    task.wait(5)
                elseif v235 == 'Loading' then
                    task.wait(1)
                else
                    local v236, v237 = pcall(function()
                        u232(u233.Position)
                        task.wait(0.2)
                        u232(u234.Position)
                        task.wait(0.2)
                    end)

                    if not v236 then
                        warn('AutoFlag Error: ', v237)
                    end
                end

                task.wait(0.2)
            end
        end)
    end,
})

local _HttpService = game:GetService('HttpService')
local u239 = 'WindUI'

makefolder(u239)

local function u244(p240, p241)
    local v242 = u239 .. '/' .. p240 .. '.json'
    local v243 = _HttpService:JSONEncode(p241)

    writefile(v242, v243)
end
local function u247(p245)
    local v246 = u239 .. '/' .. p245 .. '.json'

    if isfile(v246) then
        readfile(v246)

        local _ = _HttpService.JSONDecode
    end
end
local function u254()
    local v248, v249, v250 = ipairs(listfiles(u239))
    local v251 = {}

    while true do
        local v252

        v250, v252 = v248(v249, v250)

        if v250 == nil then
            break
        end

        local _json = v252:match('([^/]+)%.json$')

        if _json then
            table.insert(v251, _json)
        end
    end

    return v251
end

v11.WindowTab:Section({
    Title = 'Window',
    Icon = 'app-window-mac',
})

local v255 = u1
local v256, v257, v258 = pairs(u1.GetThemes(v255))
local u259 = _HttpService
local u260 = u1
local v261 = v11
local v262 = {}

while true do
    local v263

    v258, v263 = v256(v257, v258)

    if v258 == nil then
        break
    end

    table.insert(v262, v258)
end

v261.WindowTab:Dropdown({
    Title = 'Select Theme',
    Multi = false,
    AllowNone = false,
    Value = nil,
    Values = v262,
    Callback = function(p264)
        u260:SetTheme(p264)
    end,
}):Select(u260:GetCurrentTheme())

local u266 = v261.WindowTab:Toggle({
    Title = 'Toggle Window Transparency',
    Callback = function(p265)
        u10:ToggleTransparency(p265)
    end,
    Value = u260:GetTransparency(),
})

v261.WindowTab:Section({
    Title = 'Save',
})

local u267 = ''

v261.WindowTab:Input({
    Title = 'Write File Name',
    Placeholder = 'Enter file name',
    Callback = function(p268)
        u267 = p268
    end,
})
v261.WindowTab:Button({
    Title = 'Save File',
    Callback = function()
        if u267 ~= '' then
            local v269 = u244
            local v270 = u267
            local v271 = {
                Transparent = u260:GetTransparency(),
                Theme = u260:GetCurrentTheme(),
            }

            v269(v270, v271)
        end
    end,
})
v261.WindowTab:Section({
    Title = 'Load',
})

local v272 = u254()
local u274 = v261.WindowTab:Dropdown({
    Title = 'Select File',
    Multi = false,
    AllowNone = true,
    Values = v272,
    Callback = function(p273)
        u267 = p273
    end,
})

v261.WindowTab:Button({
    Title = 'Load File',
    Callback = function()
        local v275 = u267 ~= '' and u247(u267)

        if v275 then
            local v276 = u260
            local _Notify = v276.Notify
            local v278 = {
                Title = 'File Loaded',
                Content = 'Loaded data: ' .. u259:JSONEncode(v275),
                Duration = 5,
            }

            _Notify(v276, v278)

            if v275.Transparent then
                u10:ToggleTransparency(v275.Transparent)
                u266:SetValue(v275.Transparent)
            end
            if v275.Theme then
                u260:SetTheme(v275.Theme)
            end
        end
    end,
})
v261.WindowTab:Button({
    Title = 'Overwrite File',
    Callback = function()
        if u267 ~= '' then
            local v279 = u244
            local v280 = u267
            local v281 = {
                Transparent = u260:GetTransparency(),
                Theme = u260:GetCurrentTheme(),
            }

            v279(v280, v281)
        end
    end,
})
v261.WindowTab:Button({
    Title = 'Refresh List',
    Callback = function()
        u274:Refresh(u254())
    end,
})

local u282 = u260:GetCurrentTheme()
local v283 = u260:GetThemes()
local _Accent = v283[u282].Accent
local _Outline = v283[u282].Outline
local _Text = v283[u282].Text
local _Placeholder = v283[u282].Placeholder

function updateTheme()
    u260:AddTheme({
        Name = u282,
        Accent = _Accent,
        Outline = _Outline,
        Text = _Text,
        Placeholder = _Placeholder,
    })
    u260:SetTheme(u282)
end

v261.CreateThemeTab:Input({
    Title = 'Theme Name',
    Value = u282,
    Callback = function(p288)
        u282 = p288
    end,
})
v261.CreateThemeTab:Colorpicker({
    Title = 'Background Color',
    Default = Color3.fromHex(_Accent),
    Callback = function(p289)
        _Accent = p289:ToHex()
    end,
})
v261.CreateThemeTab:Colorpicker({
    Title = 'Outline Color',
    Default = Color3.fromHex(_Outline),
    Callback = function(p290)
        _Outline = p290:ToHex()
    end,
})
v261.CreateThemeTab:Colorpicker({
    Title = 'Text Color',
    Default = Color3.fromHex(_Text),
    Callback = function(p291)
        _Text = p291:ToHex()
    end,
})
v261.CreateThemeTab:Colorpicker({
    Title = 'Placeholder Text Color',
    Default = Color3.fromHex(_Placeholder),
    Callback = function(p292)
        _Placeholder = p292:ToHex()
    end,
})
v261.CreateThemeTab:Button({
    Title = 'Update Theme',
    Callback = function()
        updateTheme()
    end,
})
