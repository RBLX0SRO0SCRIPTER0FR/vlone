
local u1 = loadstring(game:HttpGet('https://github.com/Footagesus/WindUI/releases/latest/download/main.lua'))()
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer
local _Name = _LocalPlayer.Name
local _DisplayName = _LocalPlayer.DisplayName
local _UserId = _LocalPlayer.UserId
local _HeadShot = Enum.ThumbnailType.HeadShot
local _Size420x420 = Enum.ThumbnailSize.Size420x420
local v9 = _Players
local v10 = _Players.GetUserThumbnailAsync(v9, _UserId, _HeadShot, _Size420x420)
local _HttpService = game:GetService('HttpService')
local _Workspace = game:GetService('Workspace')
local _RunService = game:GetService('RunService')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local u15 = false
local u16 = {}
local u17 = {}
local u18 = {}
local u19 = false
local u20 = {}
local u21 = {}
local u22 = {}
local u23 = true
local u24 = 0
local u25 = 10
local u26 = false
local u27 = nil
local u28 = false
local u29 = nil
local u30 = nil
local u31 = false
local u32 = 50
local u33 = nil
local u34 = {
    Forward = Enum.KeyCode.W,
    Backward = Enum.KeyCode.S,
    Left = Enum.KeyCode.A,
    Right = Enum.KeyCode.D,
    Up = Enum.KeyCode.E,
    Down = Enum.KeyCode.Q,
}
local u35 = false
local u36 = nil
local u37 = false
local u38 = nil
local u39 = 2
local u40 = 0
local u41 = 'VIOLENCE_DISTERECT_Save_' .. _UserId
local u42 = {
    autoLoad = true,
    autoSave = true,
    feature1 = false,
    feature2 = false,
    feature3 = false,
    playerESPEnabled = false,
    generatorESPEnabled = false,
    killerAlertEnabled = true,
    hitboxEnabled = false,
    hitboxSize = 10,
    crosshairEnabled = false,
    flyEnabled = false,
    noclipEnabled = false,
    autoTeleportEnabled = false,
}

local function u45()
    local v43, v44 = pcall(function()
        if isfile(u41 .. '.json') then
            return _HttpService:JSONDecode((readfile(u41 .. '.json')))
        else
            return u42
        end
    end)

    return v43 and v44 and v44 or u42
end
local function u50(p46)
    local v48, v49 = pcall(function()
        local v47 = _HttpService

        writefile(u41 .. '.json', v47:JSONEncode(p46))
    end)

    return v48, v49
end

local u51 = u45()
local v52 = u1

u1.AddTheme(v52, {
    Name = 'My Theme',
    Accent = Color3.fromHex('#18181b'),
    Background = Color3.fromHex('#101010'),
    Outline = Color3.fromHex('#FFFFFF'),
    Text = Color3.fromHex('#FFFFFF'),
    Placeholder = Color3.fromHex('#7a7a7a'),
    Button = Color3.fromHex('#52525b'),
    Icon = Color3.fromHex('#a1a1aa'),
})

local v53 = u1

u1.Gradient(v53, {
    ['0'] = {
        Color = Color3.fromHex('#1f1f23'),
        Transparency = 0,
    },
    ['100'] = {
        Color = Color3.fromHex('#18181b'),
        Transparency = 0,
    },
}, {Rotation = 0})

local v54 = u1

u1.SetTheme(v54, 'My Theme')

local v55 = u1
local v56 = u1.CreateWindow(v55, {
    Title = 'VIOLENCE DISTERECT',
    Icon = 'door-open',
    Author = 'Welcome, ' .. _DisplayName .. '!',
    Folder = 'VIOLENCE_DISTERECT',
    Size = UDim2.fromOffset(580, 460),
    MinSize = Vector2.new(560, 350),
    MaxSize = Vector2.new(850, 560),
    Transparent = true,
    Theme = 'Dark',
    Resizable = true,
    SideBarWidth = 200,
    BackgroundImageTransparency = 0.42,
    HideSearchBar = true,
    ScrollBarEnabled = false,
    User = {
        Enabled = true,
        Anonymous = false,
        Name = _DisplayName,
        UserIcon = v10,
        Callback = function()
            u1:Notify({
                Title = 'Player Info',
                Content = 'Name: ' .. _DisplayName .. '\nUsername: @' .. _Name .. '\nUser ID: ' .. _UserId,
                Duration = 5,
                Icon = 'user',
            })
        end,
    },
})

v56:EditOpenButton({
    Title = 'Open Hub',
    Icon = 'monitor',
    CornerRadius = UDim.new(0, 16),
    StrokeThickness = 2,
    Color = ColorSequence.new(Color3.fromHex('FF0F7B'), Color3.fromHex('F89B29')),
    OnlyMobile = false,
    Enabled = true,
    Draggable = true,
})
v56:Tag({
    Title = 'v2.0',
    Icon = 'github',
    Color = Color3.fromHex('#30ff6a'),
    Radius = 8,
})
v56:Tag({
    Title = '@' .. _Name,
    Icon = 'user',
    Color = Color3.fromHex('#3b82f6'),
    Radius = 8,
})

local v57 = v56:Tab({
    Title = 'Main',
    Icon = 'gamepad-2',
    Locked = false,
})
local v58 = v56:Tab({
    Title = 'Teleport',
    Icon = 'navigation',
    Locked = false,
})
local v59 = v56:Tab({
    Title = 'Auto',
    Icon = 'zap',
    Locked = false,
})
local v60 = v56:Tab({
    Title = 'Killer',
    Icon = 'skull',
    Locked = false,
})
local v61 = v56:Tab({
    Title = 'Settings',
    Icon = 'settings',
    Locked = false,
})

local function u76(p62)
    if not (p62 and p62.Name) then
        return false
    end

    local _Name2 = p62.Name
    local v64 = _Workspace:FindFirstChild(_Name2)

    if v64 and v64:FindFirstChild('Weapon') then
        return true
    end

    local v65 = _Workspace:FindFirstChild(_Name2)

    if v65 and v65:FindFirstChild('Killerost') then
        return true
    end

    local _Players2 = _Workspace:FindFirstChild('Players')

    if _Players2 then
        local v67 = _Players2:FindFirstChild(_Name2)

        if v67 then
            local v68, v69, v70 = ipairs({
                'Weapon',
                'Killerost',
                'Knife',
                'Axe',
                'Sword',
                'Gun',
                'KillerTool',
                'MurderTool',
            })

            while true do
                local v71

                v70, v71 = v68(v69, v70)

                if v70 == nil then
                    break
                end
                if v67:FindFirstChild(v71) then
                    return true
                end
            end
        end
    end
    if p62.Character then
        local v72, v73, v74 = ipairs(p62.Character:GetChildren())

        while true do
            local v75

            v74, v75 = v72(v73, v74)

            if v74 == nil then
                break
            end
            if v75:IsA('Tool') or (v75.Name:lower():find('weapon') or (v75.Name:lower():find('knife') or v75.Name:lower():find('gun'))) then
                return true
            end
        end
    end

    return false
end
local function u86()
    if not u23 then
        return
    end

    local _Character = _LocalPlayer.Character

    if not (_Character and _Character:FindFirstChild('HumanoidRootPart')) then
        return
    end

    local _Position = _Character.HumanoidRootPart.Position
    local v79 = tick()

    if v79 - u24 < u25 then
        return
    end

    local v80 = _Players
    local v81, v82, v83 = ipairs(v80:GetPlayers())

    while true do
        local v84

        v83, v84 = v81(v82, v83)

        if v83 == nil then
            break
        end
        if v84 ~= _LocalPlayer and (u76(v84) and v84.Character) and v84.Character:FindFirstChild('HumanoidRootPart') then
            local _Magnitude = (_Position - v84.Character.HumanoidRootPart.Position).Magnitude

            if _Magnitude <= 50 then
                u24 = v79

                u1:Notify({
                    Title = '\u{fffd}\u{fffd}\u{fe0f} KILLER ALERT!',
                    Content = string.format('There is killer nearby!\nName: %s\nDistance: %.0f studs\nRUN!', v84.Name, _Magnitude),
                    Duration = 3,
                    Icon = 'alert-triangle',
                })

                break
            end
        end
    end
end
local function u99(p87)
    u31 = p87
    u51.flyEnabled = p87

    if p87 then
        local _Character2 = _LocalPlayer.Character

        if not _Character2 then
            return
        end

        local _Humanoid = _Character2:FindFirstChildOfClass('Humanoid')

        if not _Humanoid then
            return
        end

        _Humanoid.PlatformStand = true

        local _BodyVelocity = Instance.new('BodyVelocity')

        _BodyVelocity.Name = 'FlyVelocity'
        _BodyVelocity.Velocity = Vector3.new(0, 0, 0)
        _BodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        _BodyVelocity.P = 10000
        _BodyVelocity.Parent = _Character2:FindFirstChild('HumanoidRootPart') or _Character2.PrimaryPart
        u33 = _RunService.RenderStepped:Connect(function()
            if u31 and (_Character2 and _Character2.Parent ~= nil) then
                local v91 = _Character2:FindFirstChild('HumanoidRootPart') or _Character2.PrimaryPart

                if v91 then
                    local v92 = Vector3.new(0, 0, 0)
                    local _UserInputService = game:GetService('UserInputService')

                    if _UserInputService:IsKeyDown(u34.Forward) then
                        v92 = v92 + v91.CFrame.LookVector * u32
                    end
                    if _UserInputService:IsKeyDown(u34.Backward) then
                        v92 = v92 - v91.CFrame.LookVector * u32
                    end
                    if _UserInputService:IsKeyDown(u34.Left) then
                        v92 = v92 - v91.CFrame.RightVector * u32
                    end
                    if _UserInputService:IsKeyDown(u34.Right) then
                        v92 = v92 + v91.CFrame.RightVector * u32
                    end
                    if _UserInputService:IsKeyDown(u34.Up) then
                        v92 = v92 + Vector3.new(0, u32, 0)
                    end
                    if _UserInputService:IsKeyDown(u34.Down) then
                        v92 = v92 - Vector3.new(0, u32, 0)
                    end

                    local _FlyVelocity = v91:FindFirstChild('FlyVelocity')

                    if _FlyVelocity then
                        _FlyVelocity.Velocity = v92
                    end
                end
            else
                if u33 then
                    u33:Disconnect()
                end

                return
            end
        end)

        u1:Notify({
            Title = 'Fly Enabled',
            Content = 'Fly activated! Controls:\nW/S: Forward/Backward\nA/D: Left/Right\nE/Q: Up/Down\nSpeed: ' .. u32 .. ' studs',
            Duration = 4,
            Icon = 'wind',
        })
    else
        if u33 then
            u33:Disconnect()

            u33 = nil
        end

        local _Character3 = _LocalPlayer.Character

        if _Character3 then
            local _Humanoid2 = _Character3:FindFirstChildOfClass('Humanoid')

            if _Humanoid2 then
                _Humanoid2.PlatformStand = false
            end

            local v97 = _Character3:FindFirstChild('HumanoidRootPart') or _Character3.PrimaryPart
            local v98 = v97 and v97:FindFirstChild('FlyVelocity')

            if v98 then
                v98:Destroy()
            end
        end

        u1:Notify({
            Title = 'Fly Disabled',
            Content = 'Fly deactivated',
            Duration = 2,
            Icon = 'wind',
        })
    end
    if u51.autoSave then
        u50(u51)
    end
end
local function u111(p100)
    u35 = p100
    u51.noclipEnabled = p100

    if p100 then
        u1:Notify({
            Title = 'Noclip Enabled',
            Content = 'Noclip activated! You can walk through walls',
            Duration = 3,
            Icon = 'git-merge',
        })

        u36 = _RunService.Stepped:Connect(function()
            if u35 then
                local _Character4 = _LocalPlayer.Character

                if _Character4 then
                    local v102, v103, v104 = pairs(_Character4:GetDescendants())

                    while true do
                        local v105

                        v104, v105 = v102(v103, v104)

                        if v104 == nil then
                            break
                        end
                        if v105:IsA('BasePart') then
                            v105.CanCollide = false
                        end
                    end
                end
            else
                return
            end
        end)
    else
        if u36 then
            u36:Disconnect()

            u36 = nil
        end

        local _Character5 = _LocalPlayer.Character

        if _Character5 then
            local v107, v108, v109 = pairs(_Character5:GetDescendants())

            while true do
                local v110

                v109, v110 = v107(v108, v109)

                if v109 == nil then
                    break
                end
                if v110:IsA('BasePart') then
                    v110.CanCollide = true
                end
            end
        end

        u1:Notify({
            Title = 'Noclip Disabled',
            Content = 'Noclip deactivated',
            Duration = 2,
            Icon = 'git-merge',
        })
    end
    if u51.autoSave then
        u50(u51)
    end
end
local function u120()
    local v112 = _Players
    local v113, v114, v115 = ipairs(v112:GetPlayers())
    local v116 = {}

    while true do
        local v117

        v115, v117 = v113(v114, v115)

        if v115 == nil then
            break
        end
        if v117 ~= _LocalPlayer and (not u76(v117) and v117.Character) and v117.Character:FindFirstChild('HumanoidRootPart') then
            table.insert(v116, v117)
        end
    end

    if #v116 == 0 then
        return false
    end

    local v118 = v116[math.random(1, #v116)]
    local _Character6 = _LocalPlayer.Character

    if not (_Character6 and _Character6:FindFirstChild('HumanoidRootPart')) then
        return false
    end

    _Character6.HumanoidRootPart.CFrame = v118.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)

    return true, v118.Name
end
local function u125(p121)
    u37 = p121
    u51.autoTeleportEnabled = p121

    if p121 then
        u1:Notify({
            Title = 'Auto Teleport Enabled',
            Content = 'Will teleport to random survive player every ' .. u39 .. ' seconds',
            Duration = 3,
            Icon = 'navigation',
        })

        u38 = _RunService.Heartbeat:Connect(function()
            if u37 then
                local v122 = tick()

                if u39 <= v122 - u40 then
                    u40 = v122

                    local v123, v124 = u120()

                    if v123 then
                        print('[AUTO TELEPORT] Teleported to: ' .. v124)
                    end
                end
            end
        end)

        task.wait(1)
        u120()
    else
        if u38 then
            u38:Disconnect()

            u38 = nil
        end

        u1:Notify({
            Title = 'Auto Teleport Disabled',
            Content = 'Auto teleport deactivated',
            Duration = 2,
            Icon = 'navigation',
        })
    end
    if u51.autoSave then
        u50(u51)
    end
end
local function u129()
    if u29 then
        u29:Destroy()

        u29 = nil
    end
    if u30 then
        u30:Disconnect()

        u30 = nil
    end

    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Name = 'CrosshairGui'
    _ScreenGui.DisplayOrder = 9999
    _ScreenGui.ResetOnSpawn = false
    _ScreenGui.IgnoreGuiInset = true

    local _Frame = Instance.new('Frame')

    _Frame.Name = 'CrosshairCircle'
    _Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    _Frame.Size = UDim2.new(0, 10, 0, 10)
    _Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    _Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _Frame.BackgroundTransparency = 0.3
    _Frame.BorderSizePixel = 0

    local _UICorner = Instance.new('UICorner')

    _UICorner.CornerRadius = UDim.new(1, 0)
    _UICorner.Parent = _Frame
    _Frame.Parent = _ScreenGui

    if game:GetService('CoreGui') then
        _ScreenGui.Parent = game:GetService('CoreGui')
    elseif _LocalPlayer:FindFirstChild('PlayerGui') then
        _ScreenGui.Parent = _LocalPlayer.PlayerGui
    end

    u29 = _ScreenGui

    task.spawn(function()
        while u29 and u28 do
            if _Frame then
                _Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
            end

            _RunService.RenderStepped:Wait()
        end
    end)
end
local function u131(p130)
    u28 = p130
    u51.crosshairEnabled = p130

    if p130 then
        u129()

        if u29 then
            u29.Enabled = true
        end

        u1:Notify({
            Title = 'Crosshair Enabled',
            Content = 'Black circle crosshair is now ON',
            Duration = 2,
            Icon = 'target',
        })
    else
        if u29 then
            u29:Destroy()

            u29 = nil
        end

        u1:Notify({
            Title = 'Crosshair Disabled',
            Content = 'Crosshair is now OFF',
            Duration = 2,
            Icon = 'target',
        })
    end
    if u51.autoSave then
        u50(u51)
    end
end

v57:Section({
    Title = 'ESP Players',
    Opened = true,
})

local function u135(p132)
    if u16[p132] then
        u16[p132]:Destroy()
    end
    if u17[p132] then
        u17[p132]:Destroy()
    end

    local _Square = Drawing.new('Square')

    _Square.Visible = false
    _Square.Color = Color3.fromRGB(255, 0, 0)
    _Square.Thickness = 2
    _Square.Filled = false

    local _Text = Drawing.new('Text')

    _Text.Visible = false
    _Text.Color = Color3.fromRGB(255, 255, 255)
    _Text.Size = 16
    _Text.Center = true
    _Text.Outline = true
    _Text.OutlineColor = Color3.fromRGB(0, 0, 0)
    u16[p132] = _Square
    u17[p132] = _Text
end
local function u147()
    local v136, v137, v138 = pairs(u16)

    while true do
        local v139

        v138, v139 = v136(v137, v138)

        if v138 == nil then
            break
        end
        if v138 and v138.Character and v138.Character:FindFirstChild('HumanoidRootPart') then
            local _HumanoidRootPart = v138.Character.HumanoidRootPart
            local v141, v142 = _Workspace.CurrentCamera:WorldToViewportPoint(_HumanoidRootPart.Position)

            if v142 then
                local _Magnitude2 = (_LocalPlayer.Character.HumanoidRootPart.Position - _HumanoidRootPart.Position).Magnitude
                local v144 = 1 / (_Magnitude2 / 10)
                local v145 = u76(v138)
                local v146 = v145 and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(0, 255, 0)

                v139.Color = v146
                v139.Size = Vector2.new(30 * v144, 50 * v144)
                v139.Position = Vector2.new(v141.X - v139.Size.X / 2, v141.Y - v139.Size.Y / 2)
                v139.Visible = u15
                u17[v138].Text = string.format('%s\n%s\n[%.0fm]', v138.Name, v145 and 'KILLER' or 'SURVIVE', _Magnitude2)
                u17[v138].Color = v146
                u17[v138].Position = Vector2.new(v141.X, v141.Y - 50)
                u17[v138].Visible = u15
            else
                v139.Visible = false
                u17[v138].Visible = false
            end
        else
            v139.Visible = false

            if u17[v138] then
                u17[v138].Visible = false
            end
        end
    end

    if u15 then
        u86()
    end
end
local function u168(p148)
    u15 = p148
    u51.playerESPEnabled = p148

    if p148 then
        local v149 = _Players
        local v150, v151, v152 = ipairs(v149:GetPlayers())

        while true do
            local v153

            v152, v153 = v150(v151, v152)

            if v152 == nil then
                break
            end
            if v153 ~= _LocalPlayer then
                u135(v153)
            end
        end

        u18.update = _RunService.RenderStepped:Connect(u147)
        u18.playerAdded = _Players.PlayerAdded:Connect(function(p154)
            task.wait(1)
            u135(p154)
        end)
        u18.playerRemoving = _Players.PlayerRemoving:Connect(function(p155)
            if u16[p155] then
                u16[p155]:Destroy()

                u16[p155] = nil
            end
            if u17[p155] then
                u17[p155]:Destroy()

                u17[p155] = nil
            end
        end)

        u1:Notify({
            Title = 'Player ESP Enabled',
            Content = 'Player ESP is now ON\nKiller: RED | Survive: GREEN\nKiller Alert: ACTIVE (50 studs)',
            Duration = 3,
            Icon = 'eye',
        })
    else
        local v156, v157, v158 = pairs(u18)

        while true do
            local v159

            v158, v159 = v156(v157, v158)

            if v158 == nil then
                break
            end

            v159:Disconnect()

            u18[v158] = nil
        end

        local v160, v161, v162 = pairs(u16)

        while true do
            local v163

            v162, v163 = v160(v161, v162)

            if v162 == nil then
                break
            end

            v163:Destroy()

            u16[v162] = nil
        end

        local v164, v165, v166 = pairs(u17)

        while true do
            local v167

            v166, v167 = v164(v165, v166)

            if v166 == nil then
                break
            end

            v167:Destroy()

            u17[v166] = nil
        end

        u1:Notify({
            Title = 'Player ESP Disabled',
            Content = 'Player ESP is now OFF',
            Duration = 2,
            Icon = 'eye-off',
        })
    end
end

local u170 = v57:Toggle({
    Title = 'Crosshair',
    Desc = 'Toggle black circle crosshair in center',
    Icon = 'target',
    Type = 'Checkbox',
    Value = u51.crosshairEnabled or false,
    Callback = function(p169)
        u131(p169)
    end,
})

v57:Divider()

local u172 = v57:Toggle({
    Title = 'Fly',
    Desc = 'Toggle flying mode (WASD + E/Q)',
    Icon = 'wind',
    Type = 'Checkbox',
    Value = u51.flyEnabled or false,
    Callback = function(p171)
        u99(p171)
    end,
})
local u174 = v57:Toggle({
    Title = 'Noclip',
    Desc = 'Walk through walls and objects',
    Icon = 'git-merge',
    Type = 'Checkbox',
    Value = u51.noclipEnabled or false,
    Callback = function(p173)
        u111(p173)
    end,
})

v57:Divider()

local _killerAlertEnabled = u51.killerAlertEnabled
local u176

if _killerAlertEnabled then
    u23 = _killerAlertEnabled
    u176 = u23
else
    u23 = true
    u176 = u23
end

local u178 = v57:Toggle({
    Title = 'Killer Proximity Alert',
    Desc = 'Show notification when killer is within 50 studs',
    Icon = 'alert-triangle',
    Type = 'Checkbox',
    Value = u51.killerAlertEnabled or true,
    Callback = function(p177)
        u176 = p177
        u51.killerAlertEnabled = p177

        if p177 then
            u1:Notify({
                Title = 'Killer Alert Enabled',
                Content = 'Will alert when killer is within 50 studs',
                Duration = 2,
                Icon = 'alert-triangle',
            })
        else
            u1:Notify({
                Title = 'Killer Alert Disabled',
                Content = 'Killer proximity alerts disabled',
                Duration = 2,
                Icon = 'bell-off',
            })
        end
        if u51.autoSave then
            u50(u51)
        end
    end,
})

v57:Divider()

local _playerESPEnabled = u51.playerESPEnabled
local u180

if _playerESPEnabled then
    u15 = _playerESPEnabled
    u180 = u15
else
    u15 = false
    u180 = u15
end

local u182 = v57:Toggle({
    Title = 'ESP Players',
    Desc = 'Toggle ESP to see player names, roles and distances',
    Icon = 'eye',
    Type = 'Checkbox',
    Value = u51.playerESPEnabled or false,
    Callback = function(p181)
        u168(p181)

        if u51.autoSave then
            u51.playerESPEnabled = p181

            u50(u51)
        end
    end,
})

v57:Button({
    Title = 'Refresh Player Roles',
    Desc = 'Force refresh player killer/survive detection',
    Icon = 'refresh-cw',
    Locked = false,
    Callback = function()
        if u180 then
            u1:Notify({
                Title = 'Roles Refreshed',
                Content = 'Player roles detection refreshed',
                Duration = 2,
                Icon = 'refresh-cw',
            })
        else
            u1:Notify({
                Title = 'ESP Not Active',
                Content = 'Turn on Player ESP first',
                Duration = 2,
                Icon = 'alert-circle',
            })
        end
    end,
})
v57:Divider()
v57:Section({
    Title = 'ESP Generator',
    Opened = true,
})

local function u193(p183)
    local _RepairProgress = p183:GetAttribute('RepairProgress')

    if _RepairProgress then
        return _RepairProgress
    end

    local v185, v186 = pcall(function()
        return p183.RepairProgress
    end)

    if v185 and v186 then
        return v186
    end

    local v187, v188, v189 = ipairs(p183:GetDescendants())

    while true do
        local u190

        v189, u190 = v187(v188, v189)

        if v189 == nil then
            break
        end
        if u190.Name == 'RepairProgress' then
            local v191, v192 = pcall(function()
                return u190.Value
            end)

            if v191 then
                return v192
            end
        end
    end

    return 0
end
local function u197(p194)
    if u20[p194] then
        u20[p194]:Destroy()
    end
    if u21[p194] then
        u21[p194]:Destroy()
    end

    local _Square2 = Drawing.new('Square')

    _Square2.Visible = false
    _Square2.Thickness = 2
    _Square2.Filled = false

    local _Text2 = Drawing.new('Text')

    _Text2.Visible = false
    _Text2.Size = 16
    _Text2.Center = true
    _Text2.Outline = true
    _Text2.OutlineColor = Color3.fromRGB(0, 0, 0)
    u20[p194] = _Square2
    u21[p194] = _Text2
end
local function u199(p198)
    if p198 >= 100 then
        return Color3.fromRGB(0, 255, 0)
    elseif p198 >= 75 then
        return Color3.fromRGB(0, 255, 128)
    elseif p198 >= 50 then
        return Color3.fromRGB(255, 255, 0)
    elseif p198 >= 25 then
        return Color3.fromRGB(255, 128, 0)
    else
        return Color3.fromRGB(255, 0, 0)
    end
end
local function u217()
    local v200, v201, v202 = pairs(u20)

    while true do
        while true do
            local v203

            v202, v203 = v200(v201, v202)

            if v202 == nil then
                return
            end
            if v202 and v202.Parent then
                break
            end

            v203:Destroy()

            u20[v202] = nil

            if u21[v202] then
                u21[v202]:Destroy()

                u21[v202] = nil
            end
        end

        local v204 = u193(v202)
        local _PrimaryPart = v202.PrimaryPart
        local v206, v207

        if _PrimaryPart then
            v206 = v202
            v207 = _PrimaryPart
        else
            local v208, v209, v210 = ipairs(v202:GetChildren())

            v206 = v202

            while true do
                v210, v207 = v208(v209, v210)

                if v210 == nil then
                    v207 = _PrimaryPart
                end
                if v207:IsA('BasePart') then
                    break
                end
            end
        end
        if v207 then
            local v211, v212 = _Workspace.CurrentCamera:WorldToViewportPoint(v207.Position)

            if v212 then
                local _Magnitude3 = (_LocalPlayer.Character.HumanoidRootPart.Position - v207.Position).Magnitude
                local v214 = 1 / (_Magnitude3 / 20)
                local v215 = u199(v204)

                v203.Color = v215
                v203.Size = Vector2.new(40 * v214, 40 * v214)
                v203.Position = Vector2.new(v211.X - v203.Size.X / 2, v211.Y - v203.Size.Y / 2)
                v203.Visible = u19

                local _Name3 = v202.Name

                if #_Name3 > 15 then
                    _Name3 = _Name3:sub(1, 12) .. '...'
                end

                u21[v202].Text = string.format('%s\n%.1f%%\n[%.0fm]', _Name3, v204, _Magnitude3)
                u21[v202].Color = v215
                u21[v202].Position = Vector2.new(v211.X, v211.Y - 50)
                u21[v202].Visible = u19
                v202 = v206
            else
                v203.Visible = false
                u21[v202].Visible = false
                v202 = v206
            end
        else
            v203.Visible = false

            if u21[v202] then
                u21[v202].Visible = false
                v202 = v206
            else
                v202 = v206
            end
        end
    end
end
local function u224()
    local v218 = _Workspace
    local v219, v220, v221 = ipairs(v218:GetDescendants())
    local v222 = {}

    while true do
        local v223

        v221, v223 = v219(v220, v221)

        if v221 == nil then
            break
        end
        if (v223.Name:lower():find('generator') or v223.Name:lower():find('gen')) and v223:IsA('Model') then
            table.insert(v222, v223)
        end
    end

    return v222
end
local function u244(p225)
    u19 = p225
    u51.generatorESPEnabled = p225

    if p225 then
        local v226 = u224()
        local v227, v228, v229 = ipairs(v226)

        while true do
            local v230

            v229, v230 = v227(v228, v229)

            if v229 == nil then
                break
            end

            u197(v230)
        end

        u22.update = _RunService.RenderStepped:Connect(u217)
        u22.descendantAdded = _Workspace.DescendantAdded:Connect(function(p231)
            if (p231.Name:lower():find('generator') or p231.Name:lower():find('gen')) and p231:IsA('Model') then
                task.wait(0.5)
                u197(p231)
            end
        end)

        u1:Notify({
            Title = 'Generator ESP Enabled',
            Content = string.format('ESP is now ON for %d Generator(s)', #v226),
            Duration = 2,
            Icon = 'zap',
        })
    else
        local v232, v233, v234 = pairs(u22)

        while true do
            local v235

            v234, v235 = v232(v233, v234)

            if v234 == nil then
                break
            end

            v235:Disconnect()

            u22[v234] = nil
        end

        local v236, v237, v238 = pairs(u20)

        while true do
            local v239

            v238, v239 = v236(v237, v238)

            if v238 == nil then
                break
            end

            v239:Destroy()

            u20[v238] = nil
        end

        local v240, v241, v242 = pairs(u21)

        while true do
            local v243

            v242, v243 = v240(v241, v242)

            if v242 == nil then
                break
            end

            v243:Destroy()

            u21[v242] = nil
        end

        u1:Notify({
            Title = 'Generator ESP Disabled',
            Content = 'Generator ESP is now OFF',
            Duration = 2,
            Icon = 'zap-off',
        })
    end
end

local _generatorESPEnabled = u51.generatorESPEnabled
local v246, u247

if _generatorESPEnabled then
    v246 = _generatorESPEnabled
    u247 = v246
else
    v246 = false
    u247 = v246
end

local u249 = v57:Toggle({
    Title = 'ESP Generator',
    Desc = 'Toggle ESP to see Generator repair progress',
    Icon = 'zap',
    Type = 'Checkbox',
    Value = u51.generatorESPEnabled or false,
    Callback = function(p248)
        u244(p248)

        if u51.autoSave then
            u51.generatorESPEnabled = p248

            u50(u51)
        end
    end,
})

v57:Button({
    Title = 'Scan Generators',
    Desc = 'Scan for Generator objects',
    Icon = 'search',
    Locked = false,
    Callback = function()
        local v250 = u224()

        u1:Notify({
            Title = 'Generator Scan Complete',
            Content = string.format('Found %d Generator(s)', #v250),
            Duration = 3,
            Icon = 'check-circle',
        })

        if u247 then
            u244(false)
            task.wait(0.1)
            u244(true)
        end
    end,
})
v57:Button({
    Title = 'Refresh All ESP',
    Desc = 'Refresh ESP display for all',
    Icon = 'refresh-cw',
    Locked = false,
    Callback = function()
        if u180 then
            u168(false)
            task.wait(0.1)
            u168(true)
        end
        if u247 then
            u244(false)
            task.wait(0.1)
            u244(true)
        end

        u1:Notify({
            Title = 'ESP Refreshed',
            Content = 'All ESP has been refreshed',
            Duration = 2,
            Icon = 'refresh-cw',
        })
    end,
})
v57:Divider()
v57:Section({
    Title = 'ESP Information',
    Box = true,
    Opened = true,
})
v57:Paragraph({
    Title = 'Player ESP Features',
    Desc = '\u{fffd}\u{fffd} Shows player name\n\u{2022} Shows role: KILLER (RED) or SURVIVE (GREEN)\n\u{2022} Shows distance in meters\n\u{2022} Killer Alert within 50 studs',
    Color = 'Blue',
    Image = 'user',
    ImageSize = 24,
})
v57:Paragraph({
    Title = 'Generator ESP Features',
    Desc = '\u{fffd}\u{fffd} Shows Generator name\n\u{2022} Shows repair progress percentage\n\u{2022} Color based on progress (Red to Green)\n\u{2022} Shows distance in meters',
    Color = 'Green',
    Image = 'zap',
    ImageSize = 24,
})
v58:Section({
    Title = 'Teleport to Players',
    Opened = true,
})

local function u253(p251)
    if p251 and p251.Character and p251.Character:FindFirstChild('HumanoidRootPart') then
        local _Character7 = _LocalPlayer.Character

        if _Character7 and _Character7:FindFirstChild('HumanoidRootPart') then
            _Character7.HumanoidRootPart.CFrame = p251.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)

            u1:Notify({
                Title = 'Teleported',
                Content = 'Teleported to ' .. p251.Name,
                Duration = 2,
                Icon = 'user',
            })

            return true
        end
    end

    return false
end

v58:Button({
    Title = 'TP to Survive Player',
    Desc = 'Teleport to nearest survive player',
    Icon = 'shield',
    Locked = false,
    Callback = function()
        local v254 = _Players
        local v255, v256, v257 = ipairs(v254:GetPlayers())
        local v258 = {}

        while true do
            local v259

            v257, v259 = v255(v256, v257)

            if v257 == nil then
                break
            end
            if v259 ~= _LocalPlayer and not u76(v259) then
                table.insert(v258, v259)
            end
        end

        if #v258 ~= 0 then
            local _Character8 = _LocalPlayer.Character

            if _Character8 and _Character8:FindFirstChild('HumanoidRootPart') then
                local _Position2 = _Character8.HumanoidRootPart.Position
                local _huge = math.huge
                local v263, v264, v265 = ipairs(v258)
                local v266 = nil

                while true do
                    local v267

                    v265, v267 = v263(v264, v265)

                    if v265 == nil then
                        break
                    end
                    if v267.Character and v267.Character:FindFirstChild('HumanoidRootPart') then
                        local _Magnitude4 = (_Position2 - v267.Character.HumanoidRootPart.Position).Magnitude

                        if _Magnitude4 < _huge then
                            v266 = v267
                            _huge = _Magnitude4
                        end
                    end
                end

                if v266 and u253(v266) then
                    u1:Notify({
                        Title = 'Teleport Success',
                        Content = string.format('Teleported to survive: %s', v266.Name),
                        Duration = 3,
                        Icon = 'check-circle',
                    })
                end
            else
                u1:Notify({
                    Title = 'Error',
                    Content = 'Character not found',
                    Duration = 3,
                    Icon = 'alert-circle',
                })
            end
        else
            u1:Notify({
                Title = 'No Survive Players',
                Content = 'No survive players found',
                Duration = 3,
                Icon = 'alert-circle',
            })

            return
        end
    end,
})
v58:Button({
    Title = 'TP to Killer Player',
    Desc = 'Teleport to nearest killer player',
    Icon = 'skull',
    Locked = false,
    Callback = function()
        local v269 = _Players
        local v270, v271, v272 = ipairs(v269:GetPlayers())
        local v273 = {}

        while true do
            local v274

            v272, v274 = v270(v271, v272)

            if v272 == nil then
                break
            end
            if v274 ~= _LocalPlayer and u76(v274) then
                table.insert(v273, v274)
            end
        end

        if #v273 ~= 0 then
            local _Character9 = _LocalPlayer.Character

            if _Character9 and _Character9:FindFirstChild('HumanoidRootPart') then
                local _Position3 = _Character9.HumanoidRootPart.Position
                local _huge2 = math.huge
                local v278, v279, v280 = ipairs(v273)
                local v281 = nil

                while true do
                    local v282

                    v280, v282 = v278(v279, v280)

                    if v280 == nil then
                        break
                    end
                    if v282.Character and v282.Character:FindFirstChild('HumanoidRootPart') then
                        local _Magnitude5 = (_Position3 - v282.Character.HumanoidRootPart.Position).Magnitude

                        if _Magnitude5 < _huge2 then
                            v281 = v282
                            _huge2 = _Magnitude5
                        end
                    end
                end

                if v281 and u253(v281) then
                    u1:Notify({
                        Title = 'Teleport Success',
                        Content = string.format('Teleported to killer: %s', v281.Name),
                        Duration = 3,
                        Icon = 'check-circle',
                    })
                end
            else
                u1:Notify({
                    Title = 'Error',
                    Content = 'Character not found',
                    Duration = 3,
                    Icon = 'alert-circle',
                })
            end
        else
            u1:Notify({
                Title = 'No Killer Players',
                Content = 'No killer players found',
                Duration = 3,
                Icon = 'alert-circle',
            })

            return
        end
    end,
})
v58:Divider()
v58:Section({
    Title = 'Teleport to Generator (30 STUDS)',
    Opened = true,
})

local u284 = 0

local function u293()
    local v285 = u224()

    if #v285 == 0 then
        u1:Notify({
            Title = 'No Generators Found',
            Content = 'Could not find any generators',
            Duration = 3,
            Icon = 'alert-circle',
        })

        return false
    end

    u284 = u284 + 1

    if u284 > #v285 then
        u284 = 1
    end

    local v286 = v285[u284]
    local v287 = nil

    if v286.PrimaryPart then
        v287 = v286.PrimaryPart.Position
    else
        local v288, v289, v290 = ipairs(v286:GetChildren())

        while true do
            local v291

            v290, v291 = v288(v289, v290)

            if v290 == nil then
                break
            end
            if v291:IsA('BasePart') then
                v287 = v291.Position

                break
            end
        end
    end
    if v287 then
        local _Character10 = _LocalPlayer.Character

        if _Character10 and _Character10:FindFirstChild('HumanoidRootPart') then
            _Character10.HumanoidRootPart.CFrame = CFrame.new(v287 + Vector3.new(0, 30, 0))

            u1:Notify({
                Title = 'Teleported',
                Content = string.format('Teleported to %s (%d/%d)\nDistance: 30 studs above', v286.Name, u284, #v285),
                Duration = 2,
                Icon = 'navigation',
            })

            return true
        end
    end

    return false
end

v58:Button({
    Title = 'TP to Generator',
    Desc = 'Teleport to next generator (30 studs above)',
    Icon = 'zap',
    Locked = false,
    Callback = function()
        if not u293() then
            u1:Notify({
                Title = 'Teleport Failed',
                Content = 'Could not find any generators to teleport to',
                Duration = 3,
                Icon = 'alert-circle',
            })
        end
    end,
})
v59:Section({
    Title = 'Delete Point GUI',
    Opened = true,
})

local function u302()
    local v294 = 0
    local _Remotes = _ReplicatedStorage:FindFirstChild('Remotes')

    if not _Remotes then
        return 0, 'Remotes folder not found'
    end

    local _Generator = _Remotes:FindFirstChild('Generator')

    if not _Generator then
        return 0, 'Generator folder not found'
    end

    local v297, v298, v299 = ipairs({
        'SkillCheckResultEvent',
        'SkillCheckFailEvent',
        'SkillCheckEvent',
    })

    while true do
        local v300

        v299, v300 = v297(v298, v299)

        if v299 == nil then
            break
        end

        local v301 = _Generator:FindFirstChild(v300)

        if v301 then
            v301:Destroy()

            v294 = v294 + 1

            print('[DELETE] Deleted: ' .. v300)
        else
            print('[DELETE] Not found: ' .. v300)
        end
    end

    return v294
end

v59:Button({
    Title = 'Delete Point GUI',
    Desc = 'Delete SkillCheck remotes (No confirmation)',
    Icon = 'trash-2',
    Locked = false,
    Callback = function()
        local v303 = u302()

        if v303 > 0 then
            u1:Notify({
                Title = '\u{fffd}\u{fffd} DELETED',
                Content = 'Deleted ' .. v303 .. ' remotes from Generator folder',
                Duration = 3,
                Icon = 'check-circle',
            })
        else
            u1:Notify({
                Title = '\u{fffd}\u{fffd} NOTHING DELETED',
                Content = 'Could not find remotes to delete',
                Duration = 3,
                Icon = 'alert-circle',
            })
        end
    end,
})
v60:Section({
    Title = 'Hitbox Settings',
    Opened = true,
})

local u304 = {}

local function u310(p305)
    if not u304[p305] then
        u304[p305] = {}
    end
    if p305.Character then
        local v306, v307, v308 = ipairs(p305.Character:GetDescendants())

        while true do
            local v309

            v308, v309 = v306(v307, v308)

            if v308 == nil then
                break
            end
            if v309:IsA('BasePart') and not u304[p305][v309] then
                u304[p305][v309] = v309.Size
            end
        end
    end
end
local function u320()
    local v311 = _Players
    local v312, v313, v314 = ipairs(v311:GetPlayers())

    while true do
        local v315

        v314, v315 = v312(v313, v314)

        if v314 == nil then
            break
        end
        if v315 ~= _LocalPlayer and not u76(v315) then
            if not u304[v315] then
                u310(v315)
            end
            if v315.Character then
                local v316, v317, v318 = ipairs(v315.Character:GetDescendants())

                while true do
                    local v319

                    v318, v319 = v316(v317, v318)

                    if v318 == nil then
                        break
                    end
                    if v319:IsA('BasePart') then
                        v319.Size = Vector3.new(10, 10, 10)
                        v319.Transparency = 0.7
                        v319.Material = Enum.Material.Neon
                        v319.Color = Color3.fromRGB(255, 0, 0)
                    end
                end
            end
        end
    end
end
local function u330()
    local v321 = _Players
    local v322, v323, v324 = ipairs(v321:GetPlayers())

    while true do
        local v325

        v324, v325 = v322(v323, v324)

        if v324 == nil then
            break
        end
        if u304[v325] then
            if v325.Character then
                local v326, v327, v328 = ipairs(v325.Character:GetDescendants())

                while true do
                    local v329

                    v328, v329 = v326(v327, v328)

                    if v328 == nil then
                        break
                    end
                    if v329:IsA('BasePart') and u304[v325][v329] then
                        v329.Size = u304[v325][v329]
                        v329.Transparency = 0
                        v329.Material = Enum.Material.Plastic
                        v329.Color = Color3.fromRGB(255, 255, 255)
                    end
                end
            end

            u304[v325] = nil
        end
    end
end
local function u339(p331)
    u26 = p331
    u51.hitboxEnabled = p331

    if p331 then
        u1:Notify({
            Title = 'Hitbox Enabled',
            Content = 'Hitbox size: 10 studs\nApplied to survive players',
            Duration = 3,
            Icon = 'box',
        })
        u320()

        u27 = _Players.PlayerAdded:Connect(function(_)
            task.wait(2)

            if u26 then
                u320()
            end
        end)

        local function v333(p332)
            p332.CharacterAdded:Connect(function(_)
                task.wait(1)

                if u26 then
                    u310(p332)
                    u320()
                end
            end)
        end

        local v334 = _Players
        local v335, v336, v337 = ipairs(v334:GetPlayers())

        while true do
            local v338

            v337, v338 = v335(v336, v337)

            if v337 == nil then
                break
            end

            v333(v338)
        end
    else
        if u27 then
            u27:Disconnect()

            u27 = nil
        end

        u330()
        u1:Notify({
            Title = 'Hitbox Disabled',
            Content = 'Hitbox removed from all players',
            Duration = 2,
            Icon = 'box',
        })
    end
    if u51.autoSave then
        u50(u51)
    end
end

local _hitboxEnabled = u51.hitboxEnabled
local v341, u342

if _hitboxEnabled then
    v341 = _hitboxEnabled
    u342 = v341
else
    v341 = false
    u342 = v341
end

local u344 = v60:Toggle({
    Title = 'Hitbox for Survive Players',
    Desc = 'Increase hitbox size to 10 studs for survive players',
    Icon = 'box',
    Type = 'Checkbox',
    Value = u51.hitboxEnabled or false,
    Callback = function(p343)
        u339(p343)
    end,
})

v60:Button({
    Title = 'Apply Hitbox Now',
    Desc = 'Force apply 10 stud hitbox to survive players',
    Icon = 'zap',
    Locked = false,
    Callback = function()
        if u342 then
            u320()
            u1:Notify({
                Title = 'Hitbox Applied',
                Content = 'Applied 10 stud hitbox to survive players',
                Duration = 2,
                Icon = 'check-circle',
            })
        else
            u1:Notify({
                Title = 'Hitbox Disabled',
                Content = 'Enable hitbox first',
                Duration = 2,
                Icon = 'alert-circle',
            })
        end
    end,
})
v60:Button({
    Title = 'Reset All Hitboxes',
    Desc = 'Reset all player hitboxes to normal',
    Icon = 'refresh-cw',
    Locked = false,
    Callback = function()
        u330()
        u1:Notify({
            Title = 'Hitboxes Reset',
            Content = 'All hitboxes reset to normal size',
            Duration = 2,
            Icon = 'check-circle',
        })
    end,
})
v60:Divider()
v60:Section({
    Title = 'Auto Teleport Survive',
    Opened = true,
})

local u346 = v60:Toggle({
    Title = 'Auto Teleport to Survive',
    Desc = 'Automatically teleport to random survive players every 2 seconds',
    Icon = 'navigation',
    Type = 'Checkbox',
    Value = u51.autoTeleportEnabled or false,
    Callback = function(p345)
        u125(p345)
    end,
})

v60:Button({
    Title = 'Teleport Now',
    Desc = 'Manually teleport to random survive player',
    Icon = 'user',
    Locked = false,
    Callback = function()
        local v347, v348 = u120()

        if v347 then
            u1:Notify({
                Title = 'Teleported',
                Content = 'Teleported to: ' .. v348,
                Duration = 2,
                Icon = 'check-circle',
            })
        else
            u1:Notify({
                Title = 'No Survive Players',
                Content = 'No survive players found to teleport to',
                Duration = 2,
                Icon = 'alert-circle',
            })
        end
    end,
})
v60:Divider()
v60:Section({
    Title = 'Fast Attack',
    Opened = true,
})
v60:Button({
    Title = 'Fast Attack',
    Desc = 'Load fast attack script',
    Icon = 'zap',
    Locked = false,
    Callback = function()
        u1:Notify({
            Title = 'Loading Fast Attack',
            Content = 'Loading fast attack script...',
            Duration = 2,
            Icon = 'zap',
        })

        local v349, v350 = pcall(function()
            loadstring(game:HttpGet('https://pastefy.app/rbOqpzzD/raw'))()
        end)

        if v349 then
            u1:Notify({
                Title = 'Fast Attack Loaded',
                Content = 'Fast attack script loaded successfully!',
                Duration = 3,
                Icon = 'check-circle',
            })
        else
            u1:Notify({
                Title = 'Load Failed',
                Content = 'Failed to load fast attack script:\n' .. tostring(v350),
                Duration = 4,
                Icon = 'alert-circle',
            })
        end
    end,
})
v61:Section({
    Title = 'Save/Load System',
    Opened = true,
})

local u351 = nil
local u352 = nil
local u353 = nil
local u355 = v61:Toggle({
    Title = 'Auto-Load on Rejoin',
    Desc = 'Automatically load saved settings when rejoining',
    Icon = 'refresh-cw',
    Type = 'Checkbox',
    Value = u51.autoLoad,
    Callback = function(p354)
        u51.autoLoad = p354
    end,
})
local u357 = v61:Toggle({
    Title = 'Auto-Save Changes',
    Desc = 'Automatically save when you change settings',
    Icon = 'save',
    Type = 'Checkbox',
    Value = u51.autoSave,
    Callback = function(p356)
        u51.autoSave = p356

        if p356 then
            u50(u51)
            u1:Notify({
                Title = 'Auto-Save Active',
                Content = 'Changes will be saved automatically',
                Duration = 2,
                Icon = 'save',
            })
        end
    end,
})

v61:Divider()
v61:Section({
    Title = 'Save/Load Actions',
    Opened = true,
})
v61:Button({
    Title = 'Save Settings',
    Desc = 'Manually save all current settings',
    Icon = 'save',
    Locked = false,
    Callback = function()
        u51.autoLoad = u355:Get()
        u51.autoSave = u357:Get()
        u51.feature1 = u351:Get()
        u51.feature2 = u352:Get()
        u51.feature3 = u353:Get()
        u51.playerESPEnabled = u180
        u51.generatorESPEnabled = u247
        u51.killerAlertEnabled = u176
        u51.hitboxEnabled = u342
        u51.hitboxSize = 10
        u51.crosshairEnabled = u28
        u51.flyEnabled = u31
        u51.noclipEnabled = u35
        u51.autoTeleportEnabled = u37

        local v358, v359 = u50(u51)

        if v358 then
            u1:Notify({
                Title = 'Settings Saved!',
                Content = 'All settings have been saved successfully',
                Duration = 3,
                Icon = 'check-circle',
            })
        else
            u1:Notify({
                Title = 'Save Failed',
                Content = 'Error: ' .. tostring(v359),
                Duration = 3,
                Icon = 'alert-circle',
            })
        end
    end,
})
v61:Button({
    Title = 'Load Settings',
    Desc = 'Load saved settings from file',
    Icon = 'download',
    Locked = false,
    Callback = function()
        u51 = u45()

        u355:Set(u51.autoLoad)
        u357:Set(u51.autoSave)
        u351:Set(u51.feature1)
        u352:Set(u51.feature2)
        u353:Set(u51.feature3)

        u180 = u51.playerESPEnabled or false

        u182:Set(u180)
        u168(u180)

        u247 = u51.generatorESPEnabled or false

        u249:Set(u247)
        u244(u247)

        u176 = u51.killerAlertEnabled or true

        u178:Set(u176)

        u342 = u51.hitboxEnabled or false

        u344:Set(u342)

        u28 = u51.crosshairEnabled or false

        u170:Set(u28)
        u131(u28)

        u31 = u51.flyEnabled or false

        u172:Set(u31)
        u99(u31)

        u35 = u51.noclipEnabled or false

        u174:Set(u35)
        u111(u35)

        u37 = u51.autoTeleportEnabled or false

        u346:Set(u37)
        u125(u37)
        u1:Notify({
            Title = 'Settings Loaded!',
            Content = 'Settings loaded from save file',
            Duration = 3,
            Icon = 'check-circle',
        })
    end,
})
v56:Divider()
v57:Select()

local function v360()
    if u51.autoLoad then
        u1:Notify({
            Title = 'Auto-Loading Settings',
            Content = 'Loading your saved preferences...',
            Duration = 3,
            Icon = 'refresh-cw',
        })

        u51 = u45()

        u355:Set(u51.autoLoad)
        u357:Set(u51.autoSave)
        u351:Set(u51.feature1)
        u352:Set(u51.feature2)
        u353:Set(u51.feature3)

        u180 = u51.playerESPEnabled or false

        u182:Set(u180)
        u168(u180)

        u247 = u51.generatorESPEnabled or false

        u249:Set(u247)
        u244(u247)

        u176 = u51.killerAlertEnabled or true

        u178:Set(u176)

        u342 = u51.hitboxEnabled or false

        u344:Set(u342)

        u28 = u51.crosshairEnabled or false

        u170:Set(u28)
        u131(u28)

        u31 = u51.flyEnabled or false

        u172:Set(u31)
        u99(u31)

        u35 = u51.noclipEnabled or false

        u174:Set(u35)
        u111(u35)

        u37 = u51.autoTeleportEnabled or false

        u346:Set(u37)
        u125(u37)
        print('[AUTO-LOAD] Settings loaded on rejoin')
    end
end

task.wait(1)
v360()
task.wait(1)
v56:Dialog({
    Icon = 'skull',
    Title = 'VIOLENCE DISTERECT v2.5',
    Content = 'Welcome, ' .. _DisplayName .. '!\n\nNew Features:\n\u{2022} Fly System (WASD + E/Q) \u{2713}\n\u{2022} Noclip System \u{2713}\n\u{2022} Auto Teleport Survive \u{2713}\n\u{2022} Fast Attack Script \u{2713}\n\u{2022} All previous features \u{2713}',
    Buttons = {
        {
            Title = 'Start!',
            Icon = 'zap',
            Callback = function()
                print('Welcome dialog confirmed')
            end,
        },
    },
}):Show()

local v361 = u1

u1.Notify(v361, {
    Title = 'VIOLENCE DISTERECT Ready',
    Content = 'New Features Added:\n\u{2022} Fly: WASD + E/Q\n\u{2022} Noclip: Walk through walls\n\u{2022} Auto Teleport: Every 2 seconds\n\u{2022} Fast Attack: Load external script',
    Duration = 5,
    Icon = 'check-circle',
})
print('\n=== VIOLENCE DISTERECT v2.5 ===')
print('Player: @' .. _Name)
print('Fly System: READY')
print('Noclip System: READY')
print('Auto Teleport: READY')
print('Fast Attack: READY')
print('=========================')
game:BindToClose(function()
    if u51.autoSave then
        u51.playerESPEnabled = u180
        u51.generatorESPEnabled = u247
        u51.killerAlertEnabled = u176
        u51.hitboxEnabled = u342
        u51.hitboxSize = 10
        u51.crosshairEnabled = u28
        u51.flyEnabled = u31
        u51.noclipEnabled = u35
        u51.autoTeleportEnabled = u37

        u50(u51)
    end
end)
