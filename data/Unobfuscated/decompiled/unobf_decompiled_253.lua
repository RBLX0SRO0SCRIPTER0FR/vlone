
local v2, u3 = pcall(function()
    print('Attempting to load WindUI...')

    local v1 = loadstring(game:HttpGet('https://github.com/Footagesus/WindUI/releases/latest/download/main.lua'))()

    print('WindUI loaded successfully.')

    return v1
end)

if v2 and u3 then
    print('Script running on client at: ' .. os.date('%H:%M:%S %d/%m/%Y'))

    local _UserInputService = game:GetService('UserInputService')

    if _UserInputService.TouchEnabled then
        local _ = not _UserInputService.KeyboardEnabled
    end

    local v5 = u3:CreateWindow({
        Title = 'Night Slayer Hub',
        Icon = 'door-open',
        Author = 'by babyrosts',
        Folder = 'MySuperHub68',
        Size = UDim2.fromOffset(580, 460),
        MinSize = Vector2.new(560, 350),
        MaxSize = Vector2.new(850, 560),
        Transparent = true,
        Theme = 'Dark',
        Resizable = true,
        SideBarWidth = 200,
        BackgroundImageTransparency = 0.42,
        HideSearchBar = true,
        ScrollBarEnabled = true,
        User = {
            Enabled = true,
            Anonymous = false,
            Callback = function()
                print('clicked')
            end,
        },
        KeySystem = {
            Key = {
                'Night Slayer HUB',
                '5678',
            },
            Note = 'Example Key System.',
            URL = 'https://link-hub.net/1311750/Cf4vtJfzf8HH',
            SaveKey = false,
        },
    })
    local v6 = {
        Main = v5:Tab({
            Title = 'Main',
            Icon = 'zap',
        }),
        Settings = v5:Tab({
            Title = 'Settings',
            Icon = 'settings',
        }),
    }

    v6.Main:Paragraph({
        Title = '<font color="#FFD700">Glass Bridge Script</font> <font color="#00CFFF">| Night Slayer Hub</font>',
        Desc = 'All Features Loaded',
        Image = 'zap',
        RichText = true,
    })

    local u7 = false
    local u8 = false

    function win()
        pcall(function()
            game.Players.LocalPlayer.Character:PivotTo(workspace.Finish.Chest:GetPivot())
        end)
    end
    function showColors()
        local v9 = next
        local v10, v11 = workspace.segmentSystem.Segments:GetDescendants()

        local function u13(p12)
            if p12:IsA('BoolValue') and p12.Name == 'breakable' then
                p12.Parent.Color = Color3.fromRGB(255, 0, 0)
            elseif p12:IsA('Part') and (not p12:FindFirstChild('breakable') and p12.Parent.ClassName == 'Folder') then
                p12.Color = Color3.fromRGB(0, 255, 0)
            end
        end

        while true do
            local v14

            v11, v14 = v9(v10, v11)

            if v11 == nil then
                break
            end

            u13(v14)
        end

        workspace.segmentSystem.Segments.ChildAdded:Connect(function(p15)
            u13(p15)
        end)
    end
    function destroyIncorrect()
        local v16 = next
        local v17, v18 = workspace.segmentSystem.Segments:GetDescendants()

        local function u20(p19)
            if p19:IsA('Part') and p19:FindFirstChild('breakable') then
                p19:Destroy()
            end
        end

        while true do
            local v21

            v18, v21 = v16(v17, v18)

            if v18 == nil then
                break
            end

            u20(v21)
        end

        workspace.segmentSystem.Segments.ChildAdded:Connect(function(p22)
            u20(p22)
        end)
    end
    function robux()
        local _crateRemote = game:GetService('ReplicatedStorage').RemoteEvents.crateRemote

        _crateRemote:FireServer('processCrate', 3)
        _crateRemote:FireServer('processReward', 3)
    end

    v6.Main:Button({
        Title = 'Show Correct / Incorrect Glass',
        Icon = 'eye',
        Callback = function()
            showColors()
            u3:Notify({
                Title = 'Glass Highlight',
                Content = 'Glass is now colored!',
                Icon = 'check',
                Duration = 3,
            })
        end,
    })
    v6.Main:Button({
        Title = 'Destroy Incorrect Glass',
        Icon = 'trash',
        Callback = function()
            destroyIncorrect()
            u3:Notify({
                Title = 'Destroyed',
                Content = 'Incorrect glass has been removed!',
                Icon = 'check',
                Duration = 3,
            })
        end,
    })
    v6.Main:Button({
        Title = 'Instant Win',
        Icon = 'flag',
        Callback = function()
            win()
        end,
    })
    v6.Main:Button({
        Title = 'Get Robux Crate',
        Icon = 'gift',
        Callback = function()
            robux()
        end,
    })
    v6.Main:Toggle({
        Title = 'Auto Win',
        Default = false,
        Callback = function(p24)
            u7 = p24

            task.spawn(function()
                while u7 do
                    win()
                    task.wait(3)
                end
            end)
        end,
    })
    v6.Main:Toggle({
        Title = 'Auto Robux Crate',
        Default = false,
        Callback = function(p25)
            u8 = p25

            task.spawn(function()
                while u8 do
                    robux()
                    task.wait(0.5)
                end
            end)
        end,
    })
    v6.Settings:Button({
        Title = 'Enable Anti-AFK',
        Callback = function()
            local v26 = getconnections or get_signal_cons

            if v26 then
                local v27, v28, v29 = pairs(v26(game.Players.LocalPlayer.Idled))

                while true do
                    local v30

                    v29, v30 = v27(v28, v29)

                    if v29 == nil then
                        break
                    end
                    if v30.Disable then
                        v30:Disable()
                    elseif v30.Disconnect then
                        v30:Disconnect()
                    end
                end
            end

            u3:Notify({
                Title = 'Anti-AFK',
                Content = "You won't be kicked for idling!",
                Icon = 'check',
                Duration = 5,
            })
        end,
    })

    local _Lighting = game:GetService('Lighting')
    local _LocalPlayer = game:GetService('Players').LocalPlayer

    game:GetService('RunService')

    local _HttpService = game:GetService('HttpService')
    local u34 = false
    local u35 = {}
    local u36 = false
    local u37 = false
    local u38 = false
    local u39 = false

    v6.Settings:Paragraph({
        Title = '<font color="#00CFFF">Client Settings</font>',
        Desc = 'Graphics, Player, and Utility toggles',
        RichText = true,
    })
    v6.Settings:Toggle({
        Title = 'FullBright',
        Default = false,
        Callback = function(p40)
            u34 = p40

            if p40 then
                u35.Ambient = _Lighting.Ambient
                u35.Outdoor = _Lighting.OutdoorAmbient
                u35.Brightness = _Lighting.Brightness
                u35.GlobalShadows = _Lighting.GlobalShadows
                _Lighting.Ambient = Color3.new(1, 1, 1)
                _Lighting.OutdoorAmbient = Color3.new(1, 1, 1)
                _Lighting.Brightness = 2
                _Lighting.GlobalShadows = false

                u3:Notify({
                    Title = 'FullBright',
                    Content = 'Enabled',
                    Icon = 'sun',
                    Duration = 3,
                })
            else
                if u35.Ambient then
                    _Lighting.Ambient = u35.Ambient
                end
                if u35.Outdoor then
                    _Lighting.OutdoorAmbient = u35.Outdoor
                end
                if u35.Brightness then
                    _Lighting.Brightness = u35.Brightness
                end
                if u35.GlobalShadows ~= nil then
                    _Lighting.GlobalShadows = u35.GlobalShadows
                end

                u3:Notify({
                    Title = 'FullBright',
                    Content = 'Disabled',
                    Icon = 'moon',
                    Duration = 3,
                })
            end
        end,
    })
    v6.Settings:Toggle({
        Title = 'Remove Effects',
        Default = false,
        Callback = function(p41)
            u36 = p41

            u3:Notify({
                Title = 'Effects',
                Content = p41 and 'Removed' or 'Restored',
                Icon = 'zap',
                Duration = 3,
            })

            if p41 then
                task.spawn(function()
                    while u36 do
                        local v42, v43, v44 = pairs(workspace:GetDescendants())

                        while true do
                            local u45

                            v44, u45 = v42(v43, v44)

                            if v44 == nil then
                                break
                            end
                            if u45:IsA('ParticleEmitter') or (u45:IsA('Trail') or (u45:IsA('Smoke') or (u45:IsA('Fire') or (u45:IsA('Sparkles') or u45:IsA('Beam'))))) then
                                pcall(function()
                                    u45.Enabled = false
                                end)
                            end
                        end

                        task.wait(1)
                    end
                end)
            end
        end,
    })
    v6.Settings:Toggle({
        Title = 'FPS BOOST (Texture Remover)',
        Default = false,
        Callback = function(p46)
            u37 = p46

            u3:Notify({
                Title = 'FPS Boost',
                Content = p46 and 'Activated' or 'Disabled',
                Icon = 'zap',
                Duration = 3,
            })

            if p46 then
                task.spawn(function()
                    while u37 do
                        local v47, v48, v49 = pairs(workspace:GetDescendants())

                        while true do
                            local u50

                            v49, u50 = v47(v48, v49)

                            if v49 == nil then
                                break
                            end
                            if u50:IsA('Decal') or u50:IsA('Texture') then
                                pcall(function()
                                    u50.Transparency = 1
                                end)
                            end
                            if u50:IsA('BasePart') then
                                pcall(function()
                                    u50.Material = Enum.Material.SmoothPlastic
                                    u50.Reflectance = 0
                                end)
                            end
                        end

                        task.wait(2)
                    end
                end)
            end
        end,
    })
    v6.Settings:Toggle({
        Title = 'No Fog + Max Lighting',
        Default = false,
        Callback = function(p51)
            if p51 then
                u35._FogStart = _Lighting.FogStart
                u35._FogEnd = _Lighting.FogEnd
                _Lighting.FogEnd = 10000000000
                _Lighting.FogStart = 10000000000
                _Lighting.Brightness = math.max(_Lighting.Brightness, 2)
                _Lighting.GlobalShadows = false

                u3:Notify({
                    Title = 'Lighting',
                    Content = 'Fog removed',
                    Icon = 'sun',
                    Duration = 3,
                })
            else
                if u35._FogStart then
                    _Lighting.FogStart = u35._FogStart
                end
                if u35._FogEnd then
                    _Lighting.FogEnd = u35._FogEnd
                end

                u3:Notify({
                    Title = 'Lighting',
                    Content = 'Fog restored',
                    Icon = 'moon',
                    Duration = 3,
                })
            end
        end,
    })
    v6.Settings:Toggle({
        Title = 'Disable Camera Shake',
        Default = false,
        Callback = function(p52)
            if p52 then
                pcall(function()
                    if type(getgc) == 'function' then
                        local v53, v54, v55 = pairs(getgc(true))

                        while true do
                            local u56

                            v55, u56 = v53(v54, v55)

                            if v55 == nil then
                                break
                            end
                            if type(u56) == 'table' and rawget(u56, 'ShakeCamera') then
                                pcall(function()
                                    function u56.ShakeCamera() end
                                end)
                            end
                        end
                    end
                end)
                u3:Notify({
                    Title = 'Camera',
                    Content = 'Shake Disabled',
                    Icon = 'eye-off',
                    Duration = 3,
                })
            else
                u3:Notify({
                    Title = 'Camera',
                    Content = 'Shake Restore Attempted',
                    Icon = 'eye',
                    Duration = 3,
                })
            end
        end,
    })
    v6.Settings:Toggle({
        Title = 'Prevent Slowdown',
        Default = false,
        Callback = function(p57)
            u38 = p57

            u3:Notify({
                Title = 'Anti Slow',
                Content = p57 and 'Enabled' or 'Disabled',
                Icon = 'zap',
                Duration = 3,
            })

            if p57 then
                task.spawn(function()
                    while u38 do
                        pcall(function()
                            local _Character = _LocalPlayer.Character

                            if _Character and _Character:FindFirstChild('Humanoid') then
                                _Character.Humanoid.WalkSpeed = 16

                                _Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
                            end
                        end)
                        task.wait(0.12)
                    end
                end)
            end
        end,
    })
    v6.Settings:Toggle({
        Title = 'Hide Game UI',
        Default = false,
        Callback = function(p59)
            u39 = p59

            local v60, v61, v62 = pairs(_LocalPlayer.PlayerGui:GetChildren())

            while true do
                local u63

                v62, u63 = v60(v61, v62)

                if v62 == nil then
                    break
                end
                if u63.Name ~= 'WindUI' then
                    pcall(function()
                        if u63:IsA('ScreenGui') or u63:IsA('BillboardGui') then
                            u63.Enabled = not p59
                        else
                            u63.Parent = _LocalPlayer.PlayerGui
                        end
                    end)
                end
            end

            u3:Notify({
                Title = 'UI Visibility',
                Content = p59 and 'Game UI Hidden' or 'Game UI Restored',
                Icon = 'eye',
                Duration = 3,
            })
        end,
    })
    v6.Settings:Button({
        Title = 'Reset Character',
        Callback = function()
            pcall(function()
                if _LocalPlayer.Character then
                    _LocalPlayer.Character:BreakJoints()
                end
            end)
        end,
    })
    v6.Settings:Button({
        Title = 'Rejoin Server',
        Callback = function()
            pcall(function()
                game:GetService('TeleportService'):Teleport(game.PlaceId, _LocalPlayer)
            end)
        end,
    })
    v6.Settings:Button({
        Title = 'Server Hop',
        Callback = function()
            task.spawn(function()
                local v64, v65 = pcall(function()
                    return _HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. tostring(game.PlaceId) .. '/servers/Public?sortOrder=Asc&limit=100'))
                end)

                if v64 and (v65 and v65.data) then
                    local v66, v67, v68 = pairs(v65.data)

                    while true do
                        local u69

                        v68, u69 = v66(v67, v68)

                        if v68 == nil then
                            break
                        end
                        if u69.playing and (u69.maxPlayers and u69.playing < u69.maxPlayers) then
                            pcall(function()
                                game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId, u69.id)
                            end)

                            return
                        end
                    end

                    u3:Notify({
                        Title = 'Server Hop',
                        Content = 'No suitable server found',
                        Icon = 'x',
                        Duration = 4,
                    })
                else
                    u3:Notify({
                        Title = 'Server Hop',
                        Content = 'Failed to fetch servers',
                        Icon = 'x',
                        Duration = 4,
                    })
                end
            end)
        end,
    })
    print('Night GlassBridge GUI loaded. Press Right Ctrl to toggle it.')
else
    warn('Failed to load WindUI: ' .. tostring(u3))
    game:GetService('Players').LocalPlayer:Kick('Failed to load UI library. Please check your network or the script URL.')
end
