
local u1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

if ({
    ['116495829188952'] = true,
    ['70876832253163'] = true,
})[tostring(game.PlaceId)] then
    local u2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/sigmarizzler11aa/nofog/refs/heads/main/horse'))()
    local u3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/sigmarizzler11aa/nofog/refs/heads/main/outlaw'))()
    local u4 = loadstring(game:HttpGet('https://raw.githubusercontent.com/sigmarizzler11aa/nofog/refs/heads/main/item'))()
    local u5 = loadstring(game:HttpGet('https://raw.githubusercontent.com/sigmarizzler11aa/nofog/refs/heads/main/aimbot'))()
    local u6 = loadstring(game:HttpGet('https://raw.githubusercontent.com/sigmarizzler11aa/nofog/refs/heads/main/noclip'))()
    local u7 = loadstring(game:HttpGet('https://raw.githubusercontent.com/sigmarizzler11aa/nofog/refs/heads/main/camera'))()
    local u8 = loadstring(game:HttpGet('https://raw.githubusercontent.com/sigmarizzler11aa/nofog/refs/heads/main/time'))()
    local u9 = loadstring(game:HttpGet('https://raw.githubusercontent.com/sigmarizzler11aa/nofog/refs/heads/main/fullbright'))()
    local u10 = loadstring(game:HttpGet('https://raw.githubusercontent.com/sigmarizzler11aa/nofog/refs/heads/main/gunmods'))()
    local u11 = loadstring(game:HttpGet('https://raw.githubusercontent.com/sigmarizzler11aa/nofog/refs/heads/main/webhook'))()

    loadstring(game:HttpGet('https://raw.githubusercontent.com/sigmarizzler11aa/nofog/refs/heads/main/serverhop'))()

    local u12 = loadstring(game:HttpGet('https://raw.githubusercontent.com/sigmarizzler11aa/nofog/refs/heads/main/moneybag'))()
    local u13 = loadstring(game:HttpGet('https://raw.githubusercontent.com/sigmarizzler11aa/nofog/refs/heads/main/serverbrowser'))()

    loadstring(game:HttpGet('https://raw.githubusercontent.com/sigmarizzler11aa/nofog/refs/heads/main/autostore'))()

    local u14 = {}
    local u15 = {
        checkInterval = 0.5,
        maxDistance = 30,
        cooldown = 0.2,
        debugMode = false,
    }
    local u16 = {
        enabled = {
            junk = false,
            valuables = false,
            anything = false,
            tools = false,
        },
        connection = nil,
        lastStoreTime = 0,
        lastPickupTime = 0,
    }

    local function u22(p17)
        if p17:IsA('Model') then
            if p17.PrimaryPart then
                return p17.PrimaryPart.Position
            end

            local v18, v19, v20 = pairs(p17:GetDescendants())

            while true do
                local v21

                v20, v21 = v18(v19, v20)

                if v20 == nil then
                    break
                end
                if v21:IsA('BasePart') then
                    return v21.Position
                end
            end
        elseif p17:IsA('BasePart') then
            return p17.Position
        end

        return nil
    end
    local function u27(p23)
        local _Character = game.Players.LocalPlayer.Character

        if _Character and _Character:FindFirstChild('HumanoidRootPart') then
            local _HumanoidRootPart = _Character.HumanoidRootPart
            local v26 = u22(p23)

            if v26 then
                return (_HumanoidRootPart.Position - v26).Magnitude
            else
                return math.huge
            end
        else
            return math.huge
        end
    end
    local function u30(p28, p29)
        return (p29 or u27(p28)) <= u15.maxDistance
    end
    local function u40(p31)
        local v32, v33, v34 = pairs(p31)
        local v35 = {}

        while true do
            local v36

            v34, v36 = v32(v33, v34)

            if v34 == nil then
                break
            end
            if v36:IsA('Model') then
                local v37 = {
                    item = v36,
                    distance = u27(v36),
                }

                table.insert(v35, v37)
            end
        end

        table.sort(v35, function(p38, p39)
            return p38.distance < p39.distance
        end)

        return v35
    end
    local function u52(p41)
        if not p41 then
            return 'Unknown'
        end

        local v42, v43, v44 = pairs(p41:GetChildren())

        while true do
            local v45

            v44, v45 = v42(v43, v44)

            if v44 == nil then
                break
            end
            if v45:IsA('TextLabel') and v45.Text then
                local v46 = v45.Text:lower()

                if v46:find('junk') then
                    return 'Junk'
                end
                if v46:find('valuable') then
                    return 'Valuable'
                end
            end
        end

        local v47, v48, v49 = pairs(p41:GetDescendants())

        while true do
            local v50

            v49, v50 = v47(v48, v49)

            if v49 == nil then
                break
            end
            if v50:IsA('TextLabel') and v50.Text then
                local v51 = v50.Text:lower()

                if v51:find('junk') then
                    return 'Junk'
                end
                if v51:find('valuable') then
                    return 'Valuable'
                end
                if v51 ~= '' then
                    return v50.Text
                end
            end
        end

        return 'Unknown'
    end
    local function u58(p53)
        local v54 = tick()

        if v54 - u16.lastStoreTime < u15.cooldown then
            return false
        end

        u16.lastStoreTime = v54

        local u55 = {p53}
        local v56, v57 = pcall(function()
            game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('StoreItem'):FireServer(unpack(u55))
        end)

        if u15.debugMode then
            if v56 then
                print('Stored item: ' .. p53.Name)
            else
                warn('Failed to store item: ' .. v57)
            end
        end

        return v56
    end
    local function u64(p59)
        local v60 = tick()

        if v60 - u16.lastPickupTime < u15.cooldown then
            return false
        end

        u16.lastPickupTime = v60

        local u61 = {p59}
        local v62, v63 = pcall(function()
            game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Tool'):WaitForChild('PickUpTool'):FireServer(unpack(u61))
        end)

        if u15.debugMode then
            if v62 then
                print('Picked up tool: ' .. p59.Name)
            else
                warn('Failed to pick up tool: ' .. v63)
            end
        end

        return v62
    end
    local function u75()
        local _LocalPlayer = game.Players.LocalPlayer

        if _LocalPlayer and _LocalPlayer.Character then
            if workspace:FindFirstChild('RuntimeItems') then
                local v66 = u40(workspace.RuntimeItems:GetChildren())
                local v67, v68, v69 = ipairs(v66)

                while true do
                    local v70

                    v69, v70 = v67(v68, v69)

                    if v69 == nil then
                        break
                    end

                    local u71 = false

                    local function v72()
                        u71 = true
                    end

                    local _item = v70.item

                    if u30(_item, v70.distance) then
                        if _item:FindFirstChild('ObjectInfo') then
                            local v74 = u52(_item.ObjectInfo)

                            if u16.enabled.anything and true or (v74 == 'Junk' and u16.enabled.junk and true or (v74 == 'Valuable' and u16.enabled.valuables and true or false)) then
                                u58(_item)
                                wait(u15.cooldown)
                                v72()
                            end
                        end
                        if u16.enabled.tools then
                            u64(_item)
                            wait(u15.cooldown)
                        end
                    end
                    if u71 then
                        break
                    end
                end
            end
        end
    end

    function u14.UpdateAutoStoreLoop()
        if u16.enabled.junk or (u16.enabled.valuables or (u16.enabled.anything or u16.enabled.tools)) then
            if u16.connection then
                u16.connection:Disconnect()

                u16.connection = nil
            end

            u16.connection = game:GetService('RunService').Heartbeat:Connect(function()
                if tick() % u15.checkInterval <= game:GetService('RunService').Heartbeat:Wait() then
                    u75()
                end
            end)
        elseif u16.connection then
            u16.connection:Disconnect()

            u16.connection = nil
        end
    end
    function u14.ToggleJunk(p76)
        u16.enabled.junk = p76

        u14.UpdateAutoStoreLoop()

        return u16.enabled.junk
    end
    function u14.ToggleValuables(p77)
        u16.enabled.valuables = p77

        u14.UpdateAutoStoreLoop()

        return u16.enabled.valuables
    end
    function u14.ToggleAnything(p78)
        u16.enabled.anything = p78

        u14.UpdateAutoStoreLoop()

        return u16.enabled.anything
    end
    function u14.ToggleTools(p79)
        u16.enabled.tools = p79

        u14.UpdateAutoStoreLoop()

        return u16.enabled.tools
    end
    function u14.IsJunkEnabled()
        return u16.enabled.junk
    end
    function u14.IsValuablesEnabled()
        return u16.enabled.valuables
    end
    function u14.IsAnythingEnabled()
        return u16.enabled.anything
    end
    function u14.IsToolsEnabled()
        return u16.enabled.tools
    end
    function u14.SetMaxDistance(p80)
        if type(p80) == 'number' and 0 < p80 then
            u15.maxDistance = p80
        end

        return u15.maxDistance
    end
    function u14.GetMaxDistance()
        return u15.maxDistance
    end
    function u14.SetCheckInterval(p81)
        if type(p81) == 'number' and 0 < p81 then
            u15.checkInterval = p81
        end

        return u15.checkInterval
    end
    function u14.SetDebugMode(p82)
        u15.debugMode = p82

        return u15.debugMode
    end
    function u14.Cleanup()
        if u16.connection then
            u16.connection:Disconnect()

            u16.connection = nil
        end

        u16.enabled.junk = false
        u16.enabled.valuables = false
        u16.enabled.anything = false
        u16.enabled.tools = false
    end
    function u14.Init()
        u14.Cleanup()
    end

    u14.Init()
    pcall(function()
        u11.SendWebhook()
    end)
    u1:Notify({
        Title = 'Discord',
        Content = 'Next 10 people who join the discord will get one option added of their choice (if possible) (check misc for discord)',
        Duration = 16,
    })

    local v83 = u1:CreateWindow({
        Name = 'Goon Rails',
        LoadingTitle = 'Goon Rails',
        LoadingSubtitle = 'by angelfram_',
        ConfigurationSaving = {Enabled = false},
    })
    local _Player = v83:CreateTab('Player', 4483362458)
    local _Visuals = v83:CreateTab('Visuals', 4483362458)
    local _Combat = v83:CreateTab('Combat', 4483362458)
    local _GunMods = v83:CreateTab('Gun Mods', 4483362458)
    local _Misc = v83:CreateTab('Misc', 4483362458)

    local function u99()
        if workspace:FindFirstChild('Horse') and workspace.Horse:FindFirstChild('VehicleSeat') then
            return workspace.Horse.VehicleSeat
        end

        local v89, v90, v91 = pairs(workspace:GetChildren())

        while true do
            local v92

            v91, v92 = v89(v90, v91)

            if v91 == nil then
                break
            end
            if v92:IsA('Model') and v92.Name:find('Horse') then
                local _VehicleSeat = v92:FindFirstChild('VehicleSeat')

                if _VehicleSeat then
                    return _VehicleSeat
                end
            end
        end

        local v94, v95, v96 = pairs(workspace:GetDescendants())

        while true do
            local v97

            v96, v97 = v94(v95, v96)

            if v96 == nil then
                break
            end
            if v97:IsA('Model') and v97.Name:find('Horse') then
                local _VehicleSeat2 = v97:FindFirstChild('VehicleSeat')

                if _VehicleSeat2 then
                    return _VehicleSeat2
                end
            end
        end

        return nil
    end

    _Player:CreateSection('Movement & Camera')
    _Player:CreateButton({
        Name = 'Bring Horse',
        Callback = function()
            local _LocalPlayer2 = game.Players.LocalPlayer
            local _HumanoidRootPart2 = (_LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
            local v102 = u99()

            if v102 then
                _HumanoidRootPart2.CFrame = v102.CFrame
            else
                u1:Notify({
                    Title = 'Horse Not Found',
                    Content = 'No horse with a VehicleSeat was found!',
                    Duration = 3,
                })
            end
        end,
    })
    _Player:CreateToggle({
        Name = 'Shift Lock',
        CurrentValue = u7.IsShiftLockEnabled(),
        Flag = 'ShiftLock',
        Callback = function(p103)
            u7.ToggleShiftLock(p103)
            u1:Notify({
                Title = p103 and 'Shift Lock Enabled' or 'Shift Lock Disabled',
                Content = p103 and 'You can now use Shift Lock' or 'Shift Lock has been disabled',
                Duration = 3,
            })
        end,
    })
    _Player:CreateToggle({
        Name = 'Third Person',
        CurrentValue = u7.IsThirdPersonEnabled(),
        Flag = 'ThirdPerson',
        Callback = function(p104)
            u7.ToggleThirdPerson(p104)
            u1:Notify({
                Title = p104 and 'Third Person Enabled' or 'First Person Enabled',
                Content = p104 and 'Camera switched to third person' or 'Camera switched to first person',
                Duration = 3,
            })
        end,
    })
    _Player:CreateSlider({
        Name = 'Field of View',
        Range = {30, 120},
        Increment = 1,
        Suffix = '\u{b0}',
        CurrentValue = u7.GetFOV(),
        Flag = 'FOV',
        Callback = function(p105)
            u7.SetFOV(p105)
        end,
    })
    _Player:CreateSlider({
        Name = 'Max Zoom',
        Range = {10, 1000},
        Increment = 10,
        Suffix = 'studs',
        CurrentValue = u7.GetMaxZoom(),
        Flag = 'MaxZoom',
        Callback = function(p106)
            u7.SetMaxZoom(p106)
        end,
    })
    _Player:CreateSection('Utility & Gameplay')
    _Player:CreateToggle({
        Name = 'NoClip',
        CurrentValue = u6.IsEnabled(),
        Flag = 'NoClip',
        Callback = function(p107)
            if p107 then
                u6.Enable()
                u1:Notify({
                    Title = 'NoClip Enabled',
                    Content = 'You can now walk through walls',
                    Duration = 3,
                })
            else
                u6.Disable()
                u1:Notify({
                    Title = 'NoClip Disabled',
                    Content = 'Collision restored',
                    Duration = 3,
                })
            end
        end,
    })
    _Player:CreateToggle({
        Name = 'Auto Money Bag',
        CurrentValue = u12.IsEnabled(),
        Flag = 'AutoMoneyBag',
        Callback = function(p108)
            if p108 then
                u12.Enable()
                u1:Notify({
                    Title = 'Auto Money Bag Enabled',
                    Content = 'Automatically collecting nearby money bags',
                    Duration = 3,
                })
            else
                u12.Disable()
                u1:Notify({
                    Title = 'Auto Money Bag Disabled',
                    Content = 'No longer automatically collecting money bags',
                    Duration = 3,
                })
            end
        end,
    })

    local u109 = false
    local u110 = nil

    _Player:CreateToggle({
        Name = 'Instant Purchase/Revive',
        CurrentValue = false,
        Flag = 'InstantPurchase',
        Callback = function(p111)
            u109 = p111

            if u109 then
                if u110 then
                    u110:Disconnect()
                end

                u110 = game:GetService('ProximityPromptService').PromptButtonHoldBegan:Connect(function(p112)
                    if u109 then
                        fireproximityprompt(p112)
                    end
                end)

                u1:Notify({
                    Title = 'Instant purchase/revive Enabled',
                    Content = 'Removes duration for revive/Purchase',
                    Duration = 10,
                })
            else
                if u110 then
                    u110:Disconnect()

                    u110 = nil
                end

                u1:Notify({
                    Title = 'Instant Purchase/Revive Disabled',
                    Content = 'No longer insta doing things',
                    Duration = 3,
                })
            end
        end,
    })
    _Player:CreateSection('Auto-Store Items')
    _Player:CreateToggle({
        Name = 'Auto-Store Junk',
        CurrentValue = u14.IsJunkEnabled(),
        Flag = 'AutoStoreJunk',
        Callback = function(p113)
            u14.ToggleJunk(p113)
        end,
    })
    _Player:CreateToggle({
        Name = 'Auto-Store Valuables',
        CurrentValue = u14.IsValuablesEnabled(),
        Flag = 'AutoStoreValuables',
        Callback = function(p114)
            u14.ToggleValuables(p114)
        end,
    })
    _Player:CreateToggle({
        Name = 'Auto-Store Anything',
        CurrentValue = u14.IsAnythingEnabled(),
        Flag = 'AutoStoreAnything',
        Callback = function(p115)
            u14.ToggleAnything(p115)
        end,
    })
    _Player:CreateToggle({
        Name = 'Auto-Pickup Tools',
        CurrentValue = u14.IsToolsEnabled(),
        Flag = 'AutoPickupTools',
        Callback = function(p116)
            u14.ToggleTools(p116)
        end,
    })
    _Player:CreateSlider({
        Name = 'Auto-Store/Pickup Range',
        Range = {5, 100},
        Increment = 5,
        Suffix = ' studs',
        CurrentValue = u14.GetMaxDistance(),
        Flag = 'AutoStoreDistance',
        Callback = function(p117)
            u14.SetMaxDistance(p117)
        end,
    })
    _Player:CreateParagraph({
        Title = 'Auto-Store/Pickup Information',
        Content = '\n\nNote: You can use multiple options at once. The range slider affects all these features.',
    })
    _Visuals:CreateToggle({
        Name = 'Horse ESP',
        CurrentValue = false,
        Flag = 'HorseESP',
        Callback = function(p118)
            u2.Toggle(p118)
        end,
    })
    _Visuals:CreateToggle({
        Name = 'Outlaw ESP',
        CurrentValue = false,
        Flag = 'OutlawESP',
        Callback = function(p119)
            u3.Toggle(p119)
        end,
    })
    _Visuals:CreateToggle({
        Name = 'Item ESP',
        CurrentValue = false,
        Flag = 'ItemESP',
        Callback = function(p120)
            u4.Toggle(p120)
        end,
    })
    _Visuals:CreateToggle({
        Name = 'Time Display',
        CurrentValue = false,
        Flag = 'TimeDisplay',
        Callback = function(p121)
            if p121 then
                u8.Enable()
                u1:Notify({
                    Title = 'Time Display Enabled',
                    Content = 'Clock UI is now visible',
                    Duration = 3,
                })
            else
                u8.Disable()
                u1:Notify({
                    Title = 'Time Display Disabled',
                    Content = 'Clock UI has been hidden',
                    Duration = 3,
                })
            end
        end,
    })
    _Visuals:CreateSlider({
        Name = 'ESP Max Distance',
        Range = {50, 5000},
        Increment = 50,
        Suffix = 'm',
        CurrentValue = 1000,
        Flag = 'ESPDistance',
        Callback = function(p122)
            u2.SetMaxDistance(p122)
            u3.SetMaxDistance(p122)
            u4.SetMaxDistance(p122)
        end,
    })
    _Combat:CreateToggle({
        Name = 'Aimbot',
        CurrentValue = false,
        Flag = 'Aimbot',
        Callback = function(p123)
            if p123 then
                u5.Enable()
                u1:Notify({
                    Title = 'Aimbot Enabled',
                    Content = 'Hold E to lock onto targets near your cursor',
                    Duration = 3,
                })
            else
                u5.Disable()
                u1:Notify({
                    Title = 'Aimbot Disabled',
                    Content = 'Aimbot has been turned off',
                    Duration = 3,
                })
            end
        end,
    })

    local u124 = false
    local u125 = nil

    _Combat:CreateToggle({
        Name = 'Melee Aura',
        CurrentValue = false,
        Flag = 'MeleeAura',
        Callback = function(p126)
            u124 = p126

            if u124 then
                if u125 then
                    u125:Disconnect()
                end

                u125 = game:GetService('RunService').Heartbeat:Connect(function()
                    if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('Shovel') then
                        local v127 = {
                            Vector3.new(0.6412681937217712, -0.7281087636947632, -0.24214227497577667),
                        }

                        game:GetService('Players').LocalPlayer.Character.Shovel.SwingEvent:FireServer(unpack(v127))
                    end

                    wait(0.1)
                end)

                u1:Notify({
                    Title = 'Melee Aura Enabled',
                    Content = 'Automatically swinging melee weapons',
                    Duration = 3,
                })
            else
                if u125 then
                    u125:Disconnect()

                    u125 = nil
                end

                u1:Notify({
                    Title = 'Melee Aura Disabled',
                    Content = 'No longer automatically swinging',
                    Duration = 3,
                })
            end
        end,
    })
    _GunMods:CreateToggle({
        Name = 'Rapid Fire',
        CurrentValue = u10.IsRapidFireEnabled(),
        Flag = 'RapidFire',
        Callback = function(p128)
            u10.ToggleRapidFire(p128)
            u1:Notify({
                Title = p128 and 'Rapid Fire Enabled' or 'Rapid Fire Disabled',
                Content = p128 and 'Weapon fire delay reduced' or 'Weapon fire delay restored',
                Duration = 3,
            })
        end,
    })
    _GunMods:CreateToggle({
        Name = 'No Spread',
        CurrentValue = u10.IsNoSpreadEnabled(),
        Flag = 'NoSpread',
        Callback = function(p129)
            u10.ToggleNoSpread(p129)
            u1:Notify({
                Title = p129 and 'No Spread Enabled' or 'No Spread Disabled',
                Content = p129 and 'Weapon spread removed' or 'Weapon spread restored',
                Duration = 3,
            })
        end,
    })
    _GunMods:CreateToggle({
        Name = 'Instant Reload',
        CurrentValue = u10.IsInstantReloadEnabled(),
        Flag = 'InstantReload',
        Callback = function(p130)
            u10.ToggleInstantReload(p130)
            u1:Notify({
                Title = p130 and 'Instant Reload Enabled' or 'Instant Reload Disabled',
                Content = p130 and 'Weapon reload time removed' or 'Weapon reload time restored',
                Duration = 3,
            })
        end,
    })
    _Misc:CreateSection('Utilities')
    _Misc:CreateButton({
        Name = 'Inf Yield',
        Callback = function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
        end,
    })
    _Misc:CreateButton({
        Name = 'No Fog',
        Callback = function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/sigmarizzler11aa/nofog/refs/heads/main/nofog.txt'))()
        end,
    })
    _Misc:CreateSection('Visual Enhancements')
    _Misc:CreateToggle({
        Name = 'Full Bright',
        CurrentValue = false,
        Flag = 'FullBright',
        Callback = function(p131)
            if p131 then
                u9.Enable()
                u1:Notify({
                    Title = 'Full Bright Enabled',
                    Content = 'Lighting has been brightened',
                    Duration = 3,
                })
            else
                u9.Disable()
                u1:Notify({
                    Title = 'Full Bright Disabled',
                    Content = 'Lighting has been restored',
                    Duration = 3,
                })
            end
        end,
    })
    _Misc:CreateSection('Server Navigation')
    _Misc:CreateButton({
        Name = 'Server Browser',
        Callback = function()
            if not u13.isInitialized then
                u13.Init()
                u13.SetTheme({
                    background = Color3.fromRGB(30, 30, 35),
                    header = Color3.fromRGB(22, 22, 26),
                    accent = Color3.fromRGB(100, 100, 255),
                    button = Color3.fromRGB(45, 45, 50),
                    buttonHover = Color3.fromRGB(55, 55, 60),
                    text = Color3.fromRGB(255, 255, 255),
                    subText = Color3.fromRGB(180, 180, 180),
                    loading = Color3.fromRGB(100, 100, 255),
                    serverCard = Color3.fromRGB(40, 40, 45),
                    serverCardHover = Color3.fromRGB(50, 50, 55),
                    joinButton = Color3.fromRGB(80, 170, 100),
                    joinButtonHover = Color3.fromRGB(100, 200, 120),
                })

                u13.isInitialized = true
            end

            u13.ToggleUI(true)
            u1:Notify({
                Title = 'Server Browser',
                Content = 'Opened server browser interface',
                Duration = 3,
            })
        end,
    })
    _Misc:CreateButton({
        Name = 'Join Random Server',
        Callback = function()
            if not u13.isInitialized then
                u13.Init()

                u13.isInitialized = true
            end

            u1:Notify({
                Title = 'Server Hop',
                Content = 'Finding a random server...',
                Duration = 3,
            })
            u13.FetchServers(game.PlaceId, 30, function(p132)
                if p132 and #p132 > 0 then
                    local v133 = p132[math.random(1, #p132)]

                    u1:Notify({
                        Title = 'Server Hop',
                        Content = 'Joining server with ' .. v133.playing .. '/' .. v133.maxPlayers .. ' players',
                        Duration = 3,
                    })
                    u13.JoinServer(v133.id, game.PlaceId)
                else
                    u1:Notify({
                        Title = 'Server Hop Failed',
                        Content = 'No available servers found. Try again later.',
                        Duration = 3,
                    })
                end
            end)
        end,
    })
    _Misc:CreateButton({
        Name = 'Join Low Population Server',
        Callback = function()
            if not u13.isInitialized then
                u13.Init()

                u13.isInitialized = true
            end

            u1:Notify({
                Title = 'Server Hop',
                Content = 'Finding a low population server...',
                Duration = 3,
            })
            u13.FetchServers(game.PlaceId, 100, function(p134)
                if p134 and #p134 > 0 then
                    table.sort(p134, function(p135, p136)
                        return p135.playing < p136.playing
                    end)

                    local v137 = p134[1]

                    u1:Notify({
                        Title = 'Server Hop',
                        Content = 'Joining server with ' .. v137.playing .. '/' .. v137.maxPlayers .. ' players',
                        Duration = 3,
                    })
                    u13.JoinServer(v137.id, game.PlaceId)
                else
                    u1:Notify({
                        Title = 'Server Hop Failed',
                        Content = 'No available servers found. Try again later.',
                        Duration = 3,
                    })
                end
            end)
        end,
    })
    _Misc:CreateSection('Community')
    _Misc:CreateButton({
        Name = 'Copy Discord Link',
        Callback = function()
            setclipboard('https://discord.gg/JDbXSGxCMv')
            u1:Notify({
                Title = 'Discord Link Copied',
                Content = 'Discord invite link copied to clipboard',
                Duration = 3,
            })
        end,
    })
    _Misc:CreateParagraph({
        Title = 'Discord',
        Content = 'discord.gg/JDbXSGxCMv',
    })
else
    game.Players.LocalPlayer:Kick('This script is only available for specific games.')
end
