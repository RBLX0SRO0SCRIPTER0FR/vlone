
print('Loading Project Intra Hub -- Booga Booga Reborn')
print('-----------------------------------------')

local function u10(p1)
    local v2, v3 = pcall(function()
        return game:HttpGetAsync(p1)
    end)

    if not (v2 and v3) then
        warn('[IntraHub] Failed to HttpGet:', p1, v3)

        return nil, 'httpfailed'
    end

    local u4 = v3
    local u5 = loadstring or load

    if not u5 then
        warn('[IntraHub] No loadstring/load available in this environment.')

        return nil, 'noload'
    end

    local v6, v7 = pcall(function()
        return u5(u4)
    end)

    if not v6 or type(v7) ~= 'function' then
        warn('[IntraHub] loader returned error or non-function', v7)

        return nil, 'loadfail'
    end

    local v8, v9 = pcall(v7)

    if v8 then
        return v9, nil
    end

    warn('[IntraHub] Error executing loaded code:', v9)

    return nil, 'execfail'
end

local _httpsgithubcom1dontgiveafFluentRenewedreleasesdownloadv10Fluentluau, v12 = u10('https://github.com/1dontgiveaf/Fluent-Renewed/releases/download/v1.0/Fluent.luau')

if not _httpsgithubcom1dontgiveafFluentRenewedreleasesdownloadv10Fluentluau then
    warn('[IntraHub] Fluent UI failed to load (' .. tostring(v12) .. '), using minimal UI stub. Some visuals may be missing.')

    local u37 = {
        Options = {},
        CreateWindow = function(_, _)
            local u35 = {
                Tabs = {},
                AddTab = function(_, p13)
                    local v33 = {
                        Title = p13.Title,
                        Elements = {},
                        Icon = p13.Icon,
                        CreateToggle = function(p14, p15, p16)
                            local u19 = {
                                Id = p15,
                                Title = p16.Title or p15,
                                Value = p16.Default == true,
                                OnChanged = function(_, p17)
                                    u19._cb = p17
                                end,
                                SetValue = function(_, p18)
                                    u19.Value = p18

                                    if u19._cb then
                                        pcall(u19._cb, p18)
                                    end
                                end,
                            }

                            u37.Options[p15] = u19
                            p14.Elements[p15] = u19

                            return u19
                        end,
                        CreateSlider = function(p20, p21, p22)
                            local u25 = {
                                Id = p21,
                                Title = p22.Title or p21,
                                Value = p22.Default or (p22.Min or 0),
                                OnChanged = function(_, p23)
                                    u25._cb = p23
                                end,
                                SetValue = function(_, p24)
                                    u25.Value = p24

                                    if u25._cb then
                                        pcall(u25._cb, p24)
                                    end
                                end,
                            }

                            u37.Options[p21] = u25
                            p20.Elements[p21] = u25

                            return u25
                        end,
                        CreateInput = function(_, p26)
                            return {
                                Value = p26.Default or '',
                            }
                        end,
                        CreateButton = function(_) end,
                        CreateDropdown = function(p27, p28, p29)
                            local u32 = {
                                Id = p28,
                                Values = p29.Values or {},
                                Value = p29.Default or '',
                                SetValues = function(_, p30)
                                    u32.Values = p30
                                end,
                                OnChanged = function(_, p31)
                                    u32._cb = p31
                                end,
                            }

                            u37.Options[p28] = u32
                            p27.Elements[p28] = u32

                            return u32
                        end,
                        CreateParagraph = function(_) end,
                    }

                    u35.Tabs[p13.Title] = v33

                    return v33
                end,
                SelectTab = function(_) end,
                Notify = function(_, p34)
                    print('[Notify]', p34.Title, p34.Content)
                end,
            }

            return u35
        end,
        Notify = function(_, p36)
            print('[Notify]', p36.Title, p36.Content)
        end,
    }

    _httpsgithubcom1dontgiveafFluentRenewedreleasesdownloadv10Fluentluau = u37
end

local v38, v39 = pcall(function()
    return u10('https://raw.githubusercontent.com/1dontgiveaf/Fluent-Renewed/refs/heads/main/Addons/SaveManager.luau')
end)
local u40 = v38 and v39 and v39 or {
    SetLibrary = function(_) end,
    IgnoreThemeSettings = function(_) end,
    SetIgnoreIndexes = function(_) end,
    SetFolder = function(_) end,
    BuildConfigSection = function(_) end,
    LoadAutoloadConfig = function(_) end,
}
local v41, v42 = pcall(function()
    return u10('https://raw.githubusercontent.com/1dontgiveaf/Fluent-Renewed/refs/heads/main/Addons/InterfaceManager.luau')
end)
local u43 = v41 and v42 and v42 or {
    SetLibrary = function(_) end,
    SetFolder = function(_) end,
    BuildInterfaceSection = function(_) end,
}
local u44 = _httpsgithubcom1dontgiveafFluentRenewedreleasesdownloadv10Fluentluau:CreateWindow({
    Title = 'Project Infra Hub -- Booga Booga Reborn',
    SubTitle = 'by xylo',
    TabWidth = 160,
    Size = UDim2.fromOffset(830, 525),
    Resize = true,
    MinSize = Vector2.new(470, 380),
    Acrylic = true,
    Theme = 'Dark',
    MinimizeKey = Enum.KeyCode.LeftControl,
})
local u45 = {
    Main = u44:AddTab({
        Title = 'Main',
        Icon = 'menu',
    }),
    Combat = u44:AddTab({
        Title = 'Combat',
        Icon = 'axe',
    }),
    Map = u44:AddTab({
        Title = 'Map',
        Icon = 'trees',
    }),
    Pickup = u44:AddTab({
        Title = 'Pickup',
        Icon = 'backpack',
    }),
    Farming = u44:AddTab({
        Title = 'Farming',
        Icon = 'sprout',
    }),
    Extra = u44:AddTab({
        Title = 'Extra',
        Icon = 'plus',
    }),
    Tweens = u44:AddTab({
        Title = 'Tweens',
        Icon = 'sparkles',
    }),
    Settings = u44:AddTab({
        Title = 'Settings',
        Icon = 'settings',
    }),
}
local v46, u47 = pcall(function()
    return require(game:GetService('ReplicatedStorage').Modules.Packets)
end)

if not (v46 and u47) then
    warn('[IntraHub] packets module missing or failed to require; using empty packets table.')

    u47 = {}
end

local _LocalPlayer = game:GetService('Players').LocalPlayer
local u49 = not _LocalPlayer or _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local u50

if u49 then
    u50 = u49:FindFirstChild('HumanoidRootPart') or u49:WaitForChild('HumanoidRootPart')
else
    u50 = u49
end

local u51

if u49 then
    u51 = u49:FindFirstChild('Humanoid') or u49:WaitForChild('Humanoid')
else
    u51 = u49
end

local _RunService = game:GetService('RunService')

game:GetService('HttpService')
game:GetService('MarketplaceService')

local _RbxAnalyticsService = game:GetService('RbxAnalyticsService')
local _TweenService = game:GetService('TweenService')

game:GetService('HttpService')
game:GetService('MarketplaceService')

local _Players = game:GetService('Players')

game:GetService('RbxAnalyticsService')

local _LocalPlayer2 = _Players.LocalPlayer

local function u58(p57)
    if type(setclipboard) ~= 'function' then
        pcall(function()
            print('[IntraHub] setclipboard not available. Value:\n', p57)
        end)
    else
        pcall(setclipboard, p57)
    end
end

local _ = _httpsgithubcom1dontgiveafFluentRenewedreleasesdownloadv10Fluentluau.Options
local _wstoggle = u45.Main:CreateToggle('wstoggle', {
    Title = 'Walkspeed',
    Default = false,
})
local _wsslider = u45.Main:CreateSlider('wsslider', {
    Title = 'Value',
    Min = 1,
    Max = 35,
    Rounding = 1,
    Default = 16,
})
local _jptoggle = u45.Main:CreateToggle('jptoggle', {
    Title = 'JumpPower',
    Default = false,
})
local _jpslider = u45.Main:CreateSlider('jpslider', {
    Title = 'Value',
    Min = 1,
    Max = 65,
    Rounding = 1,
    Default = 50,
})
local _hheighttoggle = u45.Main:CreateToggle('hheighttoggle', {
    Title = 'HipHeight',
    Default = false,
})
local _hheightslider = u45.Main:CreateSlider('hheightslider', {
    Title = 'Value',
    Min = 0.1,
    Max = 6.5,
    Rounding = 1,
    Default = 2,
})
local _msatoggle = u45.Main:CreateToggle('msatoggle', {
    Title = 'No Mountain Slip',
    Default = false,
})

u45.Main:CreateButton({
    Title = 'Copy Job ID',
    Callback = function()
        u58(game.JobId)
    end,
})
u45.Main:CreateButton({
    Title = 'Copy HWID',
    Callback = function()
        u58(_RbxAnalyticsService:GetClientId())
    end,
})
u45.Main:CreateButton({
    Title = 'Copy SID',
    Callback = function()
        u58(_RbxAnalyticsService:GetSessionId())
    end,
})

local _killauratoggle = u45.Combat:CreateToggle('killauratoggle', {
    Title = 'Kill Aura',
    Default = false,
})
local _killaurarange = u45.Combat:CreateSlider('killaurarange', {
    Title = 'Range',
    Min = 1,
    Max = 9,
    Rounding = 1,
    Default = 5,
})
local _katargetcountdropdown = u45.Combat:CreateDropdown('katargetcountdropdown', {
    Title = 'Max Targets',
    Values = {
        '1',
        '2',
        '3',
        '4',
        '5',
        '6',
    },
    Default = '1',
})
local _kaswingcooldownslider = u45.Combat:CreateSlider('kaswingcooldownslider', {
    Title = 'Attack Cooldown (s)',
    Min = 0.01,
    Max = 1.01,
    Rounding = 2,
    Default = 0.1,
})
local _resourceauratoggle = u45.Map:CreateToggle('resourceauratoggle', {
    Title = 'Resource Aura',
    Default = false,
})
local _resourceaurarange = u45.Map:CreateSlider('resourceaurarange', {
    Title = 'Range',
    Min = 1,
    Max = 20,
    Rounding = 1,
    Default = 20,
})
local _resourcetargetdropdown = u45.Map:CreateDropdown('resourcetargetdropdown', {
    Title = 'Max Targets',
    Values = {
        '1',
        '2',
        '3',
        '4',
        '5',
        '6',
    },
    Default = '1',
})
local _resourcecooldownslider = u45.Map:CreateSlider('resourcecooldownslider', {
    Title = 'Swing Cooldown (s)',
    Min = 0.01,
    Max = 1.01,
    Rounding = 2,
    Default = 0.1,
})
local _critterauratoggle = u45.Map:CreateToggle('critterauratoggle', {
    Title = 'Critter Aura',
    Default = false,
})
local _critterrangeslider = u45.Map:CreateSlider('critterrangeslider', {
    Title = 'Range',
    Min = 1,
    Max = 20,
    Rounding = 1,
    Default = 20,
})
local _crittertargetdropdown = u45.Map:CreateDropdown('crittertargetdropdown', {
    Title = 'Max Targets',
    Values = {
        '1',
        '2',
        '3',
        '4',
        '5',
        '6',
    },
    Default = '1',
})
local _crittercooldownslider = u45.Map:CreateSlider('crittercooldownslider', {
    Title = 'Swing Cooldown (s)',
    Min = 0.01,
    Max = 1.01,
    Rounding = 2,
    Default = 0.1,
})
local _autopickuptoggle = u45.Pickup:CreateToggle('autopickuptoggle', {
    Title = 'Auto Pickup',
    Default = false,
})
local _chestpickuptoggle = u45.Pickup:CreateToggle('chestpickuptoggle', {
    Title = 'Auto Pickup From Chests',
    Default = false,
})
local _pickuprange = u45.Pickup:CreateSlider('pickuprange', {
    Title = 'Pickup Range',
    Min = 1,
    Max = 35,
    Rounding = 1,
    Default = 20,
})
local _itemdropdown = u45.Pickup:CreateDropdown('itemdropdown', {
    Title = 'Items',
    Values = {
        'Berry',
        'Bloodfruit',
        'Bluefruit',
        'Lemon',
        'Strawberry',
        'Gold',
        'Raw Gold',
        'Crystal Chunk',
        'Coin',
    },
    Default = 'Berry',
})
local _droptoggle = u45.Pickup:AddToggle('droptoggle', {
    Title = 'Auto Drop',
    Default = false,
})
local _dropdropdown = u45.Pickup:AddDropdown('dropdropdown', {
    Title = 'Select Item to Drop',
    Values = {
        'Bloodfruit',
        'Jelly',
        'Bluefruit',
        'Log',
        'Leaves',
        'Wood',
    },
    Default = 'Bloodfruit',
})
local _droptogglemanual = u45.Pickup:AddToggle('droptogglemanual', {
    Title = 'Auto Drop Custom',
    Default = false,
})
local _droptextbox = u45.Pickup:AddInput('droptextbox', {
    Title = 'Custom Item',
    Default = 'Bloodfruit',
    Numeric = false,
    Finished = false,
})

u45.Farming:CreateDropdown('fruitdropdown', {
    Title = 'Select Fruit',
    Values = {
        'Bloodfruit',
        'Bluefruit',
        'Lemon',
        'Coconut',
        'Jelly',
        'Banana',
        'Orange',
        'Oddberry',
        'Berry',
    },
    Default = 'Bloodfruit',
})

local _planttoggle = u45.Farming:CreateToggle('planttoggle', {
    Title = 'Auto Plant',
    Default = false,
})
local _plantrange = u45.Farming:CreateSlider('plantrange', {
    Title = 'Plant Range',
    Min = 1,
    Max = 30,
    Rounding = 1,
    Default = 30,
})

u45.Farming:CreateSlider('plantdelay', {
    Title = 'Plant Delay (s)',
    Min = 0.01,
    Max = 1,
    Rounding = 2,
    Default = 0.1,
})

local _harvesttoggle = u45.Farming:CreateToggle('harvesttoggle', {
    Title = 'Auto Harvest',
    Default = false,
})
local _harvestrange = u45.Farming:CreateSlider('harvestrange', {
    Title = 'Harvest Range',
    Min = 1,
    Max = 30,
    Rounding = 1,
    Default = 30,
})

u45.Farming:CreateParagraph('Aligned Paragraph', {
    Title = 'Tween Stuff',
    Content = 'Project Infra runs ( cincuentaz & duke are gay )',
    TitleAlignment = 'Middle',
    ContentAlignment = Enum.TextXAlignment.Center,
})

local _tweentoplantbox = u45.Farming:AddToggle('tweentoplantbox', {
    Title = 'Tween to Plant Box',
    Default = false,
})
local _tweentobush = u45.Farming:AddToggle('tweentobush', {
    Title = 'Tween to Bush + Plant Box',
    Default = false,
})
local _tweenrange = u45.Farming:AddSlider('tweenrange', {
    Title = 'Range',
    Min = 1,
    Max = 250,
    Rounding = 1,
    Default = 250,
})

u45.Farming:CreateParagraph('Aligned Paragraph', {
    Title = 'Plantbox Stuff',
    Content = 'If youre reading this have a good day',
    TitleAlignment = 'Middle',
    ContentAlignment = Enum.TextXAlignment.Center,
})
u45.Farming:CreateButton({
    Title = 'Place 16x16 Plantboxes (256)',
    Callback = function()
        placestructure(16)
    end,
})
u45.Farming:CreateButton({
    Title = 'Place 15x15 Plantboxes (225)',
    Callback = function()
        placestructure(15)
    end,
})
u45.Farming:CreateButton({
    Title = 'Place 10x10 Plantboxes (100)',
    Callback = function()
        placestructure(10)
    end,
})
u45.Farming:CreateButton({
    Title = 'Place 5x5 Plantboxes (25)',
    Callback = function()
        placestructure(5)
    end,
})
u45.Extra:CreateButton({
    Title = 'Infinite Yield',
    Description = 'inf yield chat',
    Callback = function()
        pcall(function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/Tydetoysf/booga/main/code.lua'))()
        end)
    end,
})
u45.Extra:CreateParagraph('Aligned Paragraph', {
    Title = 'orbit breaks sometimes',
    Content = 'i dont give a shit',
    TitleAlignment = 'Middle',
    ContentAlignment = Enum.TextXAlignment.Center,
})

local _orbittoggle = u45.Extra:CreateToggle('orbittoggle', {
    Title = 'Item Orbit',
    Default = false,
})

u45.Extra:CreateSlider('orbitrange', {
    Title = 'Grab Range',
    Min = 1,
    Max = 50,
    Rounding = 1,
    Default = 20,
})
u45.Extra:CreateSlider('orbitradius', {
    Title = 'Orbit Radius',
    Min = 0,
    Max = 30,
    Rounding = 1,
    Default = 10,
})
u45.Extra:CreateSlider('orbitspeed', {
    Title = 'Orbit Speed',
    Min = 0,
    Max = 10,
    Rounding = 1,
    Default = 5,
})
u45.Extra:CreateSlider('itemheight', {
    Title = 'Item Height',
    Min = -3,
    Max = 10,
    Rounding = 1,
    Default = 3,
})
u45.Tweens:CreateParagraph('Tween Tools', {
    Title = 'Tween Controls',
    Content = 'Create, manage, and replay custom tweens.',
    TitleAlignment = 'Middle',
    ContentAlignment = Enum.TextXAlignment.Center,
})
u45.Tweens:CreateToggle('tweentoggle', {
    Title = 'Enable Tweening',
    Default = false,
})
u45.Tweens:CreateToggle('nocliptoggle', {
    Title = 'Tween NoClip',
    Default = false,
})

local _recordTweenToggle = u45.Tweens:CreateToggle('recordTweenToggle', {
    Title = 'Record Movement Path',
    Default = false,
})
local _tweenspeedslider = u45.Tweens:CreateSlider('tweenspeedslider', {
    Title = 'Tween Speed',
    Min = 1,
    Max = 100,
    Rounding = 1,
    Default = 50,
})
local _tweenSpeedPreset = u45.Tweens:CreateDropdown('tweenSpeedPreset', {
    Title = 'Tween Speed Preset',
    Values = {
        'Slow',
        'Normal',
        'Fast',
        'Instant',
    },
    Default = 'Normal',
})
local _tweenpositioninput = u45.Tweens:CreateInput('tweenpositioninput', {
    Title = 'Move To Position (x,y,z)',
    Default = '0,0,0',
    Numeric = false,
    Finished = true,
})

local function u99()
    local _Value = _tweenSpeedPreset.Value

    return _Value == 'Slow' and 2 or (_Value == 'Normal' and 5 or (_Value == 'Fast' and 10 or (_Value == 'Instant' and 0.1 or _tweenspeedslider.Value / 10)))
end

u45.Tweens:CreateButton({
    Title = 'Tween to Position',
    Description = 'Moves player to target position',
    Callback = function()
        local _Value2 = _tweenpositioninput.Value
        local v101, v102, v103 = unpack(_Value2:split(','))
        local v104 = Vector3.new(tonumber(v101), tonumber(v102), tonumber(v103))
        local _Character = _LocalPlayer.Character

        if _Character then
            _Character = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
        end
        if _Character then
            _TweenService:Create(_Character, TweenInfo.new(u99(), Enum.EasingStyle.Linear), {Position = v104}):Play()
        end
    end,
})
u45.Tweens:CreateButton({
    Title = 'Cancel All Tweens',
    Description = 'Stops all active tweens',
    Callback = function()
        local _Character2 = _LocalPlayer.Character

        if _Character2 then
            _Character2 = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
        end
        if _Character2 then
            _TweenService:Create(_Character2, TweenInfo.new(0), {
                Position = _Character2.Position,
            }):Cancel()
        end
    end,
})

local u107 = {}

_RunService.RenderStepped:Connect(function()
    if _recordTweenToggle.Value and _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
        local _Position = _LocalPlayer.Character.HumanoidRootPart.Position

        if #u107 == 0 or (_Position - u107[#u107]).Magnitude > 2 then
            table.insert(u107, _Position)
        end
    end
end)
u45.Tweens:CreateButton({
    Title = 'Replay Tween Path',
    Description = 'Moves player through recorded positions',
    Callback = function()
        local _Character3 = _LocalPlayer.Character

        if _Character3 then
            _Character3 = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
        end
        if _Character3 then
            local v110, v111, v112 = ipairs(u107)

            while true do
                local v113

                v112, v113 = v110(v111, v112)

                if v112 == nil then
                    break
                end

                _TweenService:Create(_Character3, TweenInfo.new(u99(), Enum.EasingStyle.Linear), {Position = v113}):Play()
                task.wait(u99())
            end
        end
    end,
})
u45.Tweens:CreateButton({
    Title = 'Clear Recorded Path',
    Description = 'Wipes saved movement positions',
    Callback = function()
        u107 = {}
    end,
})

u45.Survival = u44:AddTab({
    Title = 'Survival',
    Icon = 'heart',
})

local _autohealtoggle = u45.Survival:CreateToggle('autohealtoggle', {
    Title = 'Auto Heal',
    Default = false,
})
local _autohealthslider = u45.Survival:CreateSlider('autohealthslider', {
    Title = 'Heal Below (%)',
    Min = 1,
    Max = 100,
    Rounding = 0,
    Default = 50,
})
local _autoeattoggle = u45.Survival:CreateToggle('autoeattoggle', {
    Title = 'Auto Eat Periodically',
    Default = false,
})
local _autoeatdelay = u45.Survival:CreateSlider('autoeatdelay', {
    Title = 'Eat Every (s)',
    Min = 1,
    Max = 60,
    Rounding = 0,
    Default = 10,
})
local _fruitdropdown = u45.Survival:CreateDropdown('fruitdropdown', {
    Title = 'Select Fruit',
    Values = {
        'Bloodfruit',
        'Berry',
        'Bluefruit',
        'Jelly',
        'Lemon',
        'Strawberry',
        'Coconut',
        'Banana',
        'Orange',
    },
    Default = 'Bloodfruit',
})
local u119 = nil
local u120 = nil

local function u121()
    if u119 then
        u119:Disconnect()
    end
    if _wstoggle.Value or _jptoggle.Value then
        u119 = _RunService.RenderStepped:Connect(function()
            if u51 then
                u51.WalkSpeed = _wstoggle.Value and _wsslider.Value or 16
                u51.JumpPower = _jptoggle.Value and _jpslider.Value or 50
            end
        end)
    end
end
local function u122()
    if u120 then
        u120:Disconnect()
    end
    if _hheighttoggle.Value then
        u120 = _RunService.RenderStepped:Connect(function()
            if u51 then
                u51.HipHeight = _hheightslider.Value
            end
        end)
    end
end

_LocalPlayer.CharacterAdded:Connect(function(p123)
    u49 = p123
    u50 = u49:WaitForChild('HumanoidRootPart')
    u51 = u49:WaitForChild('Humanoid')

    u121()
    u122()
end)

local u124 = nil

local function u125()
    if u124 then
        u124:Disconnect()
    end
    if _msatoggle.Value then
        u124 = _RunService.RenderStepped:Connect(function()
            if u51 then
                u51.MaxSlopeAngle = 90
            end
        end)
    elseif u51 then
        u51.MaxSlopeAngle = 46
    end
end

local v126 = _msatoggle

_msatoggle.OnChanged(v126, function()
    pcall(u125)
end)

local v127 = _wstoggle

_wstoggle.OnChanged(v127, function()
    pcall(u121)
end)

local v128 = _jptoggle

_jptoggle.OnChanged(v128, function()
    pcall(u121)
end)

local v129 = _hheighttoggle

_hheighttoggle.OnChanged(v129, function()
    pcall(u122)
end)

local function u131(p130)
    if u47 and (u47.SwingTool and type(u47.SwingTool.send) == 'function') then
        pcall(function()
            u47.SwingTool.send(p130)
        end)
    end
end
local function u133(p132)
    if u47 and (u47.Pickup and type(u47.Pickup.send) == 'function') then
        pcall(function()
            u47.Pickup.send(p132)
        end)
    end
end
local function u140(p134)
    local v135 = _Players.LocalPlayer.PlayerGui and _Players.LocalPlayer.PlayerGui.MainGui and (_Players.LocalPlayer.PlayerGui.MainGui.RightPanel and _Players.LocalPlayer.PlayerGui.MainGui.RightPanel.Inventory)

    if v135 then
        v135 = _Players.LocalPlayer.PlayerGui.MainGui.RightPanel.Inventory:FindFirstChild('List')
    end
    if v135 then
        local v136, v137, v138 = ipairs(v135:GetChildren())

        while true do
            local u139

            v138, u139 = v136(v137, v138)

            if v138 == nil then
                break
            end
            if u139:IsA('ImageLabel') and (u139.Name == p134 and (u47 and (u47.DropBagItem and type(u47.DropBagItem.send) == 'function'))) then
                pcall(function()
                    u47.DropBagItem.send(u139.LayoutOrder)
                end)
            end
        end
    end
end

local u141 = {}

if _itemdropdown and _itemdropdown.OnChanged then
    _itemdropdown:OnChanged(function(p142)
        u141 = {}

        local v143, v144, v145 = pairs(p142)

        while true do
            local v146

            v145, v146 = v143(v144, v145)

            if v145 == nil then
                break
            end
            if v146 then
                table.insert(u141, v145)
            end
        end
    end)
end

task.spawn(function()
    while not _killauratoggle.Value do
        task.wait(0.1)
    end

    local v147 = tonumber(_killaurarange.Value) or 20
    local v148 = tonumber(_katargetcountdropdown.Value) or 1
    local v149 = tonumber(_kaswingcooldownslider.Value) or 0.1
    local v150 = _Players
    local v151, v152, v153 = pairs(v150:GetPlayers())
    local v154 = {}

    if #v154 > 0 then
        table.sort(v154, function(p155, p156)
            return p155.dist < p156.dist
        end)

        local v157 = {}

        for v158 = 1, math.min(v148, #v154)do
            table.insert(v157, v154[v158].eid)
        end

        u131(v157)
    end

    task.wait(v149)

    if v163 ~= _LocalPlayer then
        local v159 = workspace.Players:FindFirstChild(v163.Name)

        if v159 then
            local _HumanoidRootPart = v159:FindFirstChild('HumanoidRootPart')
            local _EntityID = v159:GetAttribute('EntityID')

            if _HumanoidRootPart and _EntityID then
                local _Magnitude = (_HumanoidRootPart.Position - (u50 and u50.Position or Vector3.new())).Magnitude

                if _Magnitude <= v147 then
                    table.insert(v154, {
                        eid = _EntityID,
                        dist = _Magnitude,
                    })
                end
            end
        end
    end

    local v163

    v153, v163 = v151(v152, v153)

    if v153 ~= nil then
    end
end)

local _UseBagItem = game:GetService('ReplicatedStorage'):WaitForChild('UseBagItem')

task.spawn(function()
    local v165 = 0

    while true do
        local _Character4 = _LocalPlayer2.Character

        if _Character4 then
            _Character4 = _Character4:FindFirstChildOfClass('Humanoid')
        end
        if _Character4 then
            local _Health = _Character4.Health
            local _MaxHealth = _Character4.MaxHealth
            local _Value3 = _fruitdropdown.Value

            if _autohealtoggle.Value and _Health / _MaxHealth * 100 <= _autohealthslider.Value then
                pcall(function()
                    _UseBagItem:FireServer(_Value3)
                end)
            end
            if _autoeattoggle.Value and tick() - v165 >= _autoeatdelay.Value then
                pcall(function()
                    _UseBagItem:FireServer(_Value3)
                end)

                v165 = tick()
            end
        end

        task.wait(0.025)
    end
end)
task.spawn(function()
    while not _resourceauratoggle.Value do
        task.wait(0.1)
    end

    local v170 = tonumber(_resourceaurarange.Value) or 20
    local v171 = tonumber(_resourcetargetdropdown.Value) or 1
    local v172 = tonumber(_resourcecooldownslider.Value) or 0.1
    local v173, v174, v175 = pairs(workspace:GetChildren())
    local v176 = {}
    local v177 = {}

    if v178:IsA('Model') and (v178:GetAttribute('EntityID') or v178.Name == 'Gold Node') then
        table.insert(v176, v178)
    end

    local v178

    v175, v178 = v173(v174, v175)

    if v175 ~= nil then
    end

    local v179, v180, v181 = ipairs(v176)
    local _EntityID2 = v185:GetAttribute('EntityID')
    local v183 = v185.PrimaryPart or v185:FindFirstChildWhichIsA('BasePart')

    if v183 and _EntityID2 then
        local _Magnitude2 = (v183.Position - (u50 and u50.Position or Vector3.new())).Magnitude

        if _Magnitude2 <= v170 then
            table.insert(v177, {
                eid = _EntityID2,
                dist = _Magnitude2,
            })
        end
    end

    local v185

    v181, v185 = v179(v180, v181)

    if v181 ~= nil then
    end
    if #v177 > 0 then
        table.sort(v177, function(p186, p187)
            return p186.dist < p187.dist
        end)

        local v188 = {}

        for v189 = 1, math.min(v171, #v177)do
            table.insert(v188, v177[v189].eid)
        end

        u131(v188)
    end

    task.wait(v172)
end)
task.spawn(function()
    while not _critterauratoggle.Value do
        task.wait(0.1)
    end

    local v190 = tonumber(_critterrangeslider.Value) or 20
    local v191 = tonumber(_crittertargetdropdown.Value) or 1
    local v192 = tonumber(_crittercooldownslider.Value) or 0.1
    local v193, v194, v195 = ipairs(workspace:GetChildren())
    local v196 = {}

    if #v196 > 0 then
        table.sort(v196, function(p197, p198)
            return p197.dist < p198.dist
        end)

        local v199 = {}

        for v200 = 1, math.min(v191, #v196)do
            table.insert(v199, v196[v200].eid)
        end

        u131(v199)
    end

    task.wait(v192)

    if v203:IsA('Model') and v203:GetAttribute('EntityID') then
        local v201 = v203.PrimaryPart or v203:FindFirstChildWhichIsA('BasePart')

        if v201 then
            local _Magnitude3 = (v201.Position - (u50 and u50.Position or Vector3.new())).Magnitude

            if _Magnitude3 <= v190 then
                table.insert(v196, {
                    eid = v203:GetAttribute('EntityID'),
                    dist = _Magnitude3,
                })
            end
        end
    end

    local v203

    v195, v203 = v193(v194, v195)

    if v195 ~= nil then
    end
end)
task.spawn(function()
    while true do
        local v204 = tonumber(_pickuprange.Value) or 35

        if _autopickuptoggle.Value then
            local v205, v206, v207 = ipairs(workspace:FindFirstChild('Items') and (workspace.Items:GetChildren() or {}) or {})

            while true do
                local v208

                v207, v208 = v205(v206, v207)

                if v207 == nil then
                    break
                end

                local v209 = not (v208:IsA('BasePart') and v208) and v208:IsA('Model')

                if v209 then
                    v209 = v208.PrimaryPart
                end
                if v209 then
                    local _EntityID3 = v208:GetAttribute('EntityID')

                    if _EntityID3 and (v209.Position - (u50 and u50.Position or Vector3.new())).Magnitude <= v204 then
                        u133(_EntityID3)
                    end
                end
            end
        end
        if _chestpickuptoggle.Value then
            local v211, v212, v213 = ipairs(workspace:FindFirstChild('Deployables') and (workspace.Deployables:GetChildren() or {}) or {})

            while true do
                local v214

                v213, v214 = v211(v212, v213)

                if v213 == nil then
                    break
                end
                if v214:IsA('Model') and (v214:FindFirstChild('Contents') and v214.PrimaryPart) then
                    local v215, v216, v217 = ipairs(v214.Contents:GetChildren())

                    while true do
                        local v218

                        v217, v218 = v215(v216, v217)

                        if v217 == nil then
                            break
                        end

                        local v219 = not (v218:IsA('BasePart') and v218) and v218:IsA('Model')

                        if v219 then
                            v219 = v218.PrimaryPart
                        end
                        if v219 then
                            local _EntityID4 = v218:GetAttribute('EntityID')

                            if _EntityID4 and (v214.PrimaryPart.Position - (u50 and u50.Position or Vector3.new())).Magnitude <= v204 then
                                u133(_EntityID4)
                            end
                        end
                    end
                end
            end
        end

        task.wait(0.01)
    end
end)

local u221 = 0
local u222 = 0

_RunService.Heartbeat:Connect(function()
    if _droptoggle.Value and u222 <= tick() - u221 then
        u140(_dropdropdown.Value)

        u221 = tick()
    end
end)
_RunService.Heartbeat:Connect(function()
    if _droptogglemanual.Value and u222 <= tick() - u221 then
        u140(_droptextbox.Value)

        u221 = tick()
    end
end)

local u223 = {}
local u224 = {
    Bloodfruit = 94,
    Bluefruit = 377,
    Lemon = 99,
    Coconut = 1,
    Jelly = 604,
    Banana = 606,
    Orange = 602,
    Oddberry = 32,
    Berry = 35,
    Strangefruit = 302,
    Strawberry = 282,
    Sunfruit = 128,
    Pumpkin = 80,
    ['Prickly Pear'] = 378,
    Apple = 243,
    Barley = 247,
    Cloudberry = 101,
    Carrot = 147,
}

local function u228(p225, p226)
    if u47 and (u47.InteractStructure and type(u47.InteractStructure.send) == 'function') then
        pcall(function()
            local v227 = {
                entityID = p225,
                itemID = p226,
            }

            u47.InteractStructure.send(v227)
        end)

        u223[p225] = true
    end
end
local function u239(p229)
    local v230 = {}
    local _Deployables = workspace:FindFirstChild('Deployables')

    if not _Deployables then
        return v230
    end

    local v232, v233, v234 = ipairs(_Deployables:GetChildren())

    while true do
        local v235

        v234, v235 = v232(v233, v234)

        if v234 == nil then
            break
        end
        if v235:IsA('Model') and v235.Name == 'Plant Box' then
            local _EntityID5 = v235:GetAttribute('EntityID')
            local v237 = v235.PrimaryPart or v235:FindFirstChildWhichIsA('BasePart')

            if _EntityID5 and v237 then
                local _Magnitude4 = (v237.Position - (u50 and u50.Position or Vector3.new())).Magnitude

                if _Magnitude4 <= p229 then
                    table.insert(v230, {
                        entityid = _EntityID5,
                        deployable = v235,
                        dist = _Magnitude4,
                    })
                end
            end
        end
    end

    return v230
end
local function u250(p240, p241)
    local v242, v243, v244 = ipairs(workspace:GetChildren())
    local v245 = {}

    while true do
        local v246

        v244, v246 = v242(v243, v244)

        if v244 == nil then
            break
        end
        if v246:IsA('Model') and v246.Name:find(p241) then
            local v247 = v246.PrimaryPart or v246:FindFirstChildWhichIsA('BasePart')

            if v247 then
                local _Magnitude5 = (v247.Position - (u50 and u50.Position or Vector3.new())).Magnitude

                if _Magnitude5 <= p240 then
                    local _EntityID6 = v246:GetAttribute('EntityID')

                    if _EntityID6 then
                        table.insert(v245, {
                            entityid = _EntityID6,
                            model = v246,
                            dist = _Magnitude5,
                        })
                    end
                end
            end
        end
    end

    return v245
end

local u251 = nil

local function u260(p252)
    if p252 then
        if not (u50 and u50.Parent) then
            _LocalPlayer = _Players.LocalPlayer

            local v253 = _LocalPlayer

            if v253 then
                v253 = _LocalPlayer.Character
            end

            u49 = v253

            local v254 = u49

            if v254 then
                v254 = u49:FindFirstChild('HumanoidRootPart') or u49:WaitForChild('HumanoidRootPart')
            end

            u50 = v254
        end
        if u251 then
            pcall(function()
                u251:Cancel()
            end)
        end

        local v255 = u50 and ((u50.Position - p252.Position).Magnitude or 0) or 0
        local v256 = math.max(0.03, v255 / 21)
        local u257 = TweenInfo.new(v256, Enum.EasingStyle.Linear)
        local v258, u259 = pcall(function()
            return _TweenService:Create(u50, u257, {CFrame = p252})
        end)

        if v258 and u259 then
            pcall(function()
                u259:Play()
            end)

            u251 = u259
        end
    end
end
local function u270(p261)
    if not _tweentoplantbox.Value then
        return
    end

    local v262 = u239(p261)

    table.sort(v262, function(p263, p264)
        return p263.dist < p264.dist
    end)

    local v265, v266, v267 = ipairs(v262)

    if not v269.deployable:FindFirstChild('Seed') then
        local _PrimaryPart = v269.deployable.PrimaryPart

        if _PrimaryPart then
            _PrimaryPart = v269.deployable.PrimaryPart.CFrame + Vector3.new(0, 5, 0)
        end

        u260(_PrimaryPart)

        break
    end

    local v269

    v267, v269 = v265(v266, v267)

    if v267 ~= nil then
    end

    task.wait(0.1)
end
local function u285(p271, p272)
    while true do
        if not _tweentobush.Value then
            return
        end

        local v273 = u250(p271, p272)

        table.sort(v273, function(p274, p275)
            return p274.dist < p275.dist
        end)

        if #v273 <= 0 then
            local v276 = u239(p271)

            table.sort(v276, function(p277, p278)
                return p277.dist < p278.dist
            end)

            local v279, v280, v281 = ipairs(v276)

            while true do
                local v282

                v281, v282 = v279(v280, v281)

                if v281 == nil then
                    break
                end
                if not v282.deployable:FindFirstChild('Seed') then
                    local _PrimaryPart2 = v282.deployable.PrimaryPart

                    if _PrimaryPart2 then
                        _PrimaryPart2 = v282.deployable.PrimaryPart.CFrame + Vector3.new(0, 5, 0)
                    end

                    u260(_PrimaryPart2)

                    break
                end
            end
        else
            local _PrimaryPart3 = v273[1].model.PrimaryPart

            if _PrimaryPart3 then
                _PrimaryPart3 = v273[1].model.PrimaryPart.CFrame + Vector3.new(0, 5, 0)
            end

            u260(_PrimaryPart3)
        end

        task.wait(0.1)
    end
end

task.spawn(function()
    while not _planttoggle.Value do
        task.wait(0.05)
    end

    local v286 = tonumber(_plantrange.Value) or 30
    local v287 = u224[_fruitdropdown.Value] or 94
    local v288 = u239(v286)
    local v289, v290, v291 = ipairs(v288)

    if v292 and v292.deployable and not v292.deployable:FindFirstChild('Seed') then
        u228(v292.entityid, v287)
    end

    local v292

    v291, v292 = v289(v290, v291)

    if v291 ~= nil then
    else
    end

    task.wait(0.01)
end)
task.spawn(function()
    while not _harvesttoggle.Value do
        task.wait(0.1)
    end

    local v293 = u250(tonumber(_harvestrange.Value) or 30, _fruitdropdown.Value)

    table.sort(v293, function(p294, p295)
        return p294.dist < p295.dist
    end)

    local v296, v297, v298 = ipairs(v293)

    u133(v299.entityid)

    local v299

    v298, v299 = v296(v297, v298)

    if v298 ~= nil then
    else
    end

    task.wait(0.1)
end)
task.spawn(function()
    while true do
        while not _tweentoplantbox.Value do
            task.wait(0.05)
        end

        u270(tonumber(_tweenrange.Value) or 250)
    end
end)
task.spawn(function()
    while true do
        while not _tweentobush.Value do
            task.wait(0.1)
        end

        u285(tonumber(_tweenrange.Value) or 20, _fruitdropdown.Value)
    end
end)

local function u305()
    local v300 = _Players
    local v301, v302, v303 = ipairs(v300:GetPlayers())

    while true do
        local v304

        v303, v304 = v301(v302, v303)

        if v303 == nil then
            break
        end
        if v304 ~= _LocalPlayer2 and v304.Character then
            setupESP(v304, v304.Character)
        end
    end
end

ESPSection:CreateToggle('espbox', {
    Title = 'Box ESP',
    Default = false,
}, function(p306)
    settings.box = p306

    u305()
end)
ESPSection:CreateToggle('espname', {
    Title = 'Name ESP',
    Default = false,
}, function(p307)
    settings.name = p307

    u305()
end)
ESPSection:CreateToggle('esphealth', {
    Title = 'Health ESP',
    Default = false,
}, function(p308)
    settings.health = p308

    u305()
end)
ESPSection:CreateToggle('esptracer', {
    Title = 'Tracer ESP',
    Default = false,
}, function(p309)
    settings.tracer = p309

    u305()
end)
ESPSection:CreateDropdown('esptracermode', {
    Title = 'Tracer Mode',
    Values = {
        'bottom',
        'center',
        'side',
    },
    Default = 'bottom',
}, function(p310)
    settings.tracerMode = p310

    u305()
end)
ESPSection:CreateToggle('espskeleton', {
    Title = 'Skeleton ESP',
    Default = false,
}, function(p311)
    settings.skeleton = p311

    u305()
end)
ESPSection:CreateDropdown('espskeletonmode', {
    Title = 'Skeleton Mode',
    Values = {
        'minimal',
        'full',
    },
    Default = 'minimal',
}, function(p312)
    settings.skeletonMode = p312

    u305()
end)
ESPSection:CreateToggle('espmaster', {
    Title = 'ESP Master',
    Default = false,
}, function(p313)
    local v314, v315, v316 = pairs(settings)

    while true do
        local v317

        v316, v317 = v314(v315, v316)

        if v316 == nil then
            break
        end
        if type(v317) == 'boolean' then
            settings[v316] = p313
        end
    end

    u305()
end)

function placestructure(p318)
    if _LocalPlayer and _LocalPlayer.Character then
        local _HumanoidRootPart2 = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

        if _HumanoidRootPart2 then
            local v320 = _HumanoidRootPart2.Position - Vector3.new(0, 3, 0)
            local v321 = 6.04

            for v322 = 0, p318 - 1 do
                local v323 = v322

                for v324 = 0, p318 - 1 do
                    task.wait(0.3)

                    local u325 = v320 + Vector3.new(v323 * v321, 0, v324 * v321)

                    if u47 and (u47.PlaceStructure and type(u47.PlaceStructure.send) == 'function') then
                        pcall(function()
                            local v326 = {
                                buildingName = 'Plant Box',
                                yrot = 45,
                                vec = u325,
                                isMobile = false,
                            }

                            u47.PlaceStructure.send(v326)
                        end)
                    end
                end
            end
        end
    else
        return
    end
end

local u327 = false
local u328 = 20
local u329 = 10
local u330 = 5
local u331 = 3
local u332 = {}
local u333 = {}
local u334 = {}
local u335 = workspace:FindFirstChild('Items') or workspace

_orbittoggle:OnChanged(function(p336)
    u327 = p336

    if u327 then
        task.spawn(function()
            while u327 do
                local v337, v338, v339 = pairs(u332)

                while true do
                    local u340, _ = v337(v338, v339)

                    if u340 == nil then
                        break
                    end

                    v339 = u340

                    if u340 then
                        local _Position2 = u340.Position
                        local v342 = u334[u340]

                        if v342 and ((_Position2 - v342).Magnitude < 0.1 and (u47 and (u47.ForceInteract and type(u47.ForceInteract.send) == 'function'))) then
                            pcall(function()
                                local v343 = u340

                                u47.ForceInteract.send(v343:GetAttribute('EntityID'))
                            end)
                        end

                        u334[u340] = _Position2
                    end
                end

                task.wait(0.1)
            end
        end)
    else
        local v344, v345, v346 = pairs(u332)

        while true do
            local u347

            v346, u347 = v344(v345, v346)

            if v346 == nil then
                break
            end

            pcall(function()
                u347:Destroy()
            end)
        end

        u332 = {}
        u333 = {}
        u334 = {}
    end
end)
_RunService.RenderStepped:Connect(function()
    if u327 then
        local v348 = tick() * u330
        local v349, v350, v351 = pairs(u332)

        while true do
            local u352

            v351, u352 = v349(v350, v351)

            if v351 == nil then
                break
            end
            if v351 and (u352 and u333[v351]) then
                local u353 = u333[v351] + v348

                pcall(function()
                    u352.Position = u50.Position + Vector3.new(math.cos(u353) * u329, u331, math.sin(u353) * u329)
                end)
            end
        end
    end
end)
task.spawn(function()
    while true do
        if u327 then
            local v354 = workspace:FindFirstChild('Items') and workspace.Items:GetChildren() or u335:GetChildren()
            local v355 = math.pi * 2 / math.max(#v354, 1)
            local v356, v357, v358 = pairs(v354)
            local v359 = 0

            while true do
                local v360

                v358, v360 = v356(v357, v358)

                if v358 == nil then
                    break
                end

                local v361 = not (v360:IsA('BasePart') and v360) and v360:IsA('Model')

                if v361 then
                    v361 = v360.PrimaryPart
                end
                if v361 and ((v361.Position - (u50 and u50.Position or Vector3.new())).Magnitude <= u328 and not u332[v361]) then
                    local _BodyPosition = Instance.new('BodyPosition')
                    local v363 = Vector3.new(math.huge, math.huge, math.huge)

                    _BodyPosition.Parent = v361
                    _BodyPosition.P = 25000
                    _BodyPosition.D = 1500
                    _BodyPosition.MaxForce = v363

                    local v364 = u332
                    local v365 = u333
                    local v366 = u334
                    local v367 = v359 * v355

                    v366[v361] = v361.Position
                    v365[v361] = v367
                    v364[v361] = _BodyPosition
                    v359 = v359 + 1
                end
            end
        end

        task.wait()
    end
end)
pcall(function()
    u40:SetLibrary(_httpsgithubcom1dontgiveafFluentRenewedreleasesdownloadv10Fluentluau)
end)
pcall(function()
    u43:SetLibrary(_httpsgithubcom1dontgiveafFluentRenewedreleasesdownloadv10Fluentluau)
end)
pcall(function()
    u40:IgnoreThemeSettings()
end)
pcall(function()
    u40:SetIgnoreIndexes({})
end)
pcall(function()
    u43:SetFolder('FluentScriptHub')
end)
pcall(function()
    u40:SetFolder('FluentScriptHub/specific-game')
end)
pcall(function()
    u43:BuildInterfaceSection(u45.Settings)
end)
pcall(function()
    u40:BuildConfigSection(u45.Settings)
end)
pcall(function()
    u44:SelectTab(1)
end)
pcall(function()
    _httpsgithubcom1dontgiveafFluentRenewedreleasesdownloadv10Fluentluau:Notify({
        Title = 'Project Infra Hub',
        Content = 'Loaded (defensive mode).',
        Duration = 6,
    })
end)
pcall(function()
    u40:LoadAutoloadConfig()
end)
print('Done! Defensive Project Infra Hub loaded.')
