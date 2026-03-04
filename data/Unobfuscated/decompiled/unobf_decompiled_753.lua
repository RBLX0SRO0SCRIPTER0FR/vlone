
local u1 = loadstring(game:HttpGet('https://cdn.keyguardian.org/library/v1.0.0.lua'))()
local u2 = 'c54a0abe68a54a168bb38a287893946c'
local v3 = {
    publicToken = 'c9bde1381f654ce4bd79eced5aafd321',
    privateToken = 'f175ef057e784e9d993eb72e5a9164de',
    trueData = u2,
    falseData = 'd805ab11834b4a1a96b69f5669f8db8a',
}

u1.Set(v3)

local v4 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
local u5 = ''
local u6 = 'Nx_Hub_Key.txt'
local u7 = v4:CreateWindow({
    Title = 'Key System',
    SubTitle = 'Nx_Hub',
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 340),
    Acrylic = false,
    Theme = 'Dark',
    MinimizeKey = Enum.KeyCode.LeftControl,
})
local v8 = {}
local v9 = u7

v8.KeySys = u7.AddTab(v9, {
    Title = 'Key System',
    Icon = 'key',
})

local _Input = v8.KeySys:AddInput('Input', {
    Title = 'Enter Key',
    Description = 'Enter Key Here',
    Default = '',
    Placeholder = 'Enter key\u{2026}',
    Numeric = false,
    Finished = false,
    Callback = function(p10)
        u5 = p10
    end,
})

local function u133(p12)
    if u1.validateDefaultKey(p12) ~= u2 then
        print('\u{274c} Key is invalid')
    else
        writefile(u6, p12)
        print('\u{2705} Key is valid')
        u7:Destroy()

        local u13 = loadstring(game:HttpGet('https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/main/Library.lua'))()
        local v14 = loadstring(game:HttpGet('https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/main/addons/ThemeManager.lua'))()
        local v15 = loadstring(game:HttpGet('https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/main/addons/SaveManager.lua'))()
        local v16 = u13:CreateWindow({
            Title = 'Nx_Hub | by NeXo',
            Center = true,
            AutoShow = true,
            TabPadding = 8,
            MenuFadeTime = 0.2,
        })
        local v17 = {
            Main = v16:AddTab('Main'),
            ['UI Settings'] = v16:AddTab('UI Settings'),
        }
        local _AutoFarm = v17.Main:AddLeftGroupbox('Auto Farm')

        getgenv().AutoRecolt = false
        getgenv().HitDelay = 0.075
        getgenv().CollectRange = 50

        local function u43()
            local _Players = game:GetService('Players')
            local _ReplicatedStorage = game:GetService('ReplicatedStorage')
            local _LocalPlayer = _Players.LocalPlayer
            local _HumanoidRootPart = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
            local _HitResource = _ReplicatedStorage:WaitForChild('Communication'):WaitForChild('HitResource')
            local _Plots = workspace:WaitForChild('Plots')

            local function u36(p25)
                local v26 = _Plots
                local v27, v28, v29 = pairs(v26:GetChildren())
                local v30 = {}

                while true do
                    local v31

                    v29, v31 = v27(v28, v29)

                    if v29 == nil then
                        break
                    end
                    if v31:FindFirstChild('Resources') then
                        local v32, v33, v34 = pairs(v31.Resources:GetChildren())

                        while true do
                            local v35

                            v34, v35 = v32(v33, v34)

                            if v34 == nil then
                                break
                            end
                            if (v35:GetPivot().Position - _HumanoidRootPart.Position).Magnitude <= p25 then
                                table.insert(v30, v35)
                            end
                        end
                    end
                end

                return v30
            end

            task.spawn(function()
                while getgenv().AutoRecolt do
                    local v37 = u36(getgenv().CollectRange)
                    local v38, v39, v40 = ipairs(v37)

                    while true do
                        local v41

                        v40, v41 = v38(v39, v40)

                        if v40 == nil then
                            break
                        end

                        local _HP = v41:GetAttribute('HP')

                        if _HP and 0 < _HP then
                            while getgenv().AutoRecolt and (v41:GetAttribute('HP') and v41:GetAttribute('HP') > 0) do
                                _HitResource:FireServer(v41)
                                task.wait(getgenv().HitDelay)
                            end
                        end
                    end

                    task.wait(0.2)
                end
            end)
        end

        _AutoFarm:AddToggle('AutoCollect', {
            Text = 'Auto Collect',
            Default = false,
        }):OnChanged(function(p44)
            getgenv().AutoRecolt = p44

            if p44 then
                u43()
            end
        end)
        _AutoFarm:AddSlider('DelaySlider', {
            Text = 'Delay',
            Default = 0.075,
            Min = 0.01,
            Max = 2,
            Rounding = 3,
            Compact = false,
        }):OnChanged(function(p45)
            getgenv().HitDelay = p45
        end)
        _AutoFarm:AddSlider('RangeSlider', {
            Text = 'Range',
            Default = 50,
            Min = 5,
            Max = 1000,
            Rounding = 0,
            Compact = false,
        }):OnChanged(function(p46)
            getgenv().CollectRange = p46
        end)
        _AutoFarm:AddToggle('AutoTPFarm', {
            Text = 'Auto Farm',
            Default = false,
        }):OnChanged(function(p47)
            getgenv().AutoTPCollect = p47

            if p47 then
                task.spawn(function()
                    local _Players2 = game:GetService('Players')
                    local _ReplicatedStorage2 = game:GetService('ReplicatedStorage')
                    local _LocalPlayer2 = _Players2.LocalPlayer
                    local _HumanoidRootPart2 = (_LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
                    local _HitResource2 = _ReplicatedStorage2:WaitForChild('Communication'):WaitForChild('HitResource')
                    local v53 = workspace:WaitForChild('Plots'):FindFirstChild(_LocalPlayer2.Name)

                    if v53 and v53:FindFirstChild('Resources') then
                        local v54 = v53.Resources:GetChildren()

                        while getgenv().AutoTPCollect do
                            local v55, v56, v57 = ipairs(v54)

                            while true do
                                local v58

                                v57, v58 = v55(v56, v57)

                                if v57 == nil then
                                    break
                                end
                                if not getgenv().AutoTPCollect then
                                    return
                                end

                                local _HP2 = v58:GetAttribute('HP')
                                local _MaxHP = v58:GetAttribute('MaxHP')

                                if _HP2 and (_MaxHP and _HP2 == _MaxHP) then
                                    _HumanoidRootPart2.CFrame = v58:GetPivot() + Vector3.new(0, 5, 0)

                                    while getgenv().AutoTPCollect and (v58:GetAttribute('HP') and v58:GetAttribute('HP') > 0) do
                                        _HitResource2:FireServer(v58)
                                        task.wait(getgenv().HitDelay or 0.075)
                                    end

                                    task.wait(0.1)
                                end
                            end

                            task.wait(0.2)
                        end
                    else
                        warn('error')
                    end
                end)
            end
        end)

        local _ReplicatedStorage3 = game:GetService('ReplicatedStorage')
        local _LocalPlayer3 = game:GetService('Players').LocalPlayer
        local _Items = _ReplicatedStorage3:WaitForChild('Storage'):WaitForChild('Items')
        local v64, v65, v66 = pairs(_Items:GetChildren())
        local v67 = {}

        while true do
            local v68

            v66, v68 = v64(v65, v66)

            if v66 == nil then
                break
            end

            table.insert(v67, v68.Name)
        end

        getgenv().AutoExpandEnabled = false
        getgenv().ExpandDelay = 0.1
        getgenv().Resources = v67

        local _Communication = _ReplicatedStorage3:WaitForChild('Communication')
        local _Expand = workspace:WaitForChild('Plots'):WaitForChild(_LocalPlayer3.Name):WaitForChild('Expand')

        local function u76(p71)
            local v72, v73, v74 = pairs(getgenv().Resources)

            while true do
                local v75

                v74, v75 = v72(v73, v74)

                if v74 == nil then
                    break
                end
                if true then
                    _Communication:WaitForChild('ContributeToExpand'):FireServer(unpack({p71, v75}))
                end
            end
        end
        local function u87()
            while getgenv().AutoExpandEnabled do
                local v77 = _Expand
                local v78, v79, v80 = pairs(v77:GetChildren())
                local v81 = {}

                while true do
                    local u82

                    v80, u82 = v78(v79, v80)

                    if v80 == nil then
                        break
                    end

                    table.insert(v81, function()
                        u76(u82.Name)
                    end)
                end

                local v83, v84, v85 = pairs(v81)

                while true do
                    local v86

                    v85, v86 = v83(v84, v85)

                    if v85 == nil then
                        break
                    end

                    v86()
                end

                task.wait(0.1)
            end
        end

        _AutoFarm:AddToggle('AutoExpandToggle', {
            Text = 'Auto Expand Island',
            Default = false,
        })
        Toggles.AutoExpandToggle:OnChanged(function(p88)
            getgenv().AutoExpandEnabled = p88

            if getgenv().AutoExpandEnabled then
                task.spawn(u87)
            end
        end)

        getgenv().AutoCraftGreenPlank = false
        getgenv().AutoCraftPlank = false
        getgenv().AutoCraftBricks = false
        getgenv().AutoCraftIron = false
        getgenv().DelayGreenPlank = 10
        getgenv().DelayPlank = 10
        getgenv().DelayBricks = 10
        getgenv().DelayIron = 10

        local _AutoCraft = v17.Main:AddRightGroupbox('Auto Craft')

        local function u97(p90, p91, p92, p93)
            task.spawn(function()
                local _ReplicatedStorage4 = game:GetService('ReplicatedStorage')
                local _ = game:GetService('Players').LocalPlayer

                while getgenv()[p90] do
                    local v95 = {
                        p92(),
                    }
                    local v96 = p93 and 'DoubleCraft' or 'Craft'

                    _ReplicatedStorage4:WaitForChild('Communication'):WaitForChild(v96):FireServer(unpack(v95))
                    task.wait(getgenv()[p91])
                end
            end)
        end

        _AutoCraft:AddToggle('AutoCraftGreenPlank', {
            Text = 'Auto Craft Green Plank',
            Default = false,
        }):OnChanged(function(p98)
            getgenv().AutoCraftGreenPlank = p98

            if p98 then
                u97('AutoCraftGreenPlank', 'DelayGreenPlank', function()
                    local _LocalPlayer4 = game:GetService('Players').LocalPlayer

                    return workspace:WaitForChild('Plots')[_LocalPlayer4.Name].Land.S72.Crafter.Attachment
                end)
            end
        end)
        _AutoCraft:AddSlider('DelayGreenPlank', {
            Text = 'Craft Delay',
            Default = 10,
            Min = 1,
            Max = 600,
            Rounding = 0,
        }):OnChanged(function(p100)
            getgenv().DelayGreenPlank = p100
        end)
        _AutoCraft:AddToggle('AutoCraftPlank', {
            Text = 'Auto Craft Plank',
            Default = false,
        }):OnChanged(function(p101)
            getgenv().AutoCraftPlank = p101

            if p101 then
                u97('AutoCraftPlank', 'DelayPlank', function()
                    local _LocalPlayer5 = game:GetService('Players').LocalPlayer

                    return workspace:WaitForChild('Plots')[_LocalPlayer5.Name].Land.S13.Crafter.Attachment
                end)
            end
        end)
        _AutoCraft:AddSlider('DelayPlank', {
            Text = 'Craft Delay',
            Default = 10,
            Min = 1,
            Max = 600,
            Rounding = 0,
        }):OnChanged(function(p103)
            getgenv().DelayPlank = p103
        end)
        _AutoCraft:AddToggle('AutoCraftBricks', {
            Text = 'Auto Craft Bricks',
            Default = false,
        }):OnChanged(function(p104)
            getgenv().AutoCraftBricks = p104

            if p104 then
                u97('AutoCraftBricks', 'DelayBricks', function()
                    local _LocalPlayer6 = game:GetService('Players').LocalPlayer

                    return workspace:WaitForChild('Plots')[_LocalPlayer6.Name].Land.S24.Crafter.Attachment
                end)
            end
        end)
        _AutoCraft:AddSlider('DelayBricks', {
            Text = 'Craft Delay',
            Default = 10,
            Min = 1,
            Max = 600,
            Rounding = 0,
        }):OnChanged(function(p106)
            getgenv().DelayBricks = p106
        end)
        _AutoCraft:AddToggle('AutoCraftIron', {
            Text = 'Auto Craft Iron',
            Default = false,
        }):OnChanged(function(p107)
            getgenv().AutoCraftIron = p107

            if p107 then
                u97('AutoCraftIron', 'DelayIron', function()
                    return workspace:WaitForChild('Plots').fggfhhshsshh.Land.S23.Crafter.Attachment
                end, true)
            end
        end)
        _AutoCraft:AddSlider('DelayIron', {
            Text = 'Craft Delay',
            Default = 10,
            Min = 1,
            Max = 600,
            Rounding = 0,
        }):OnChanged(function(p108)
            getgenv().DelayIron = p108
        end)

        getgenv().AutoCraftCactusFiber = false
        getgenv().CraftDelayCactusFiber = 1

        local function u113()
            local _LocalPlayer7 = game:GetService('Players').LocalPlayer
            local _Craft = game:GetService('ReplicatedStorage'):WaitForChild('Communication'):WaitForChild('Craft')

            while getgenv().AutoCraftCactusFiber do
                local _Name = _LocalPlayer7.Name
                local v112 = {
                    workspace:WaitForChild('Plots'):WaitForChild(_Name):WaitForChild('Land'):WaitForChild('S54'):WaitForChild('Crafter'):WaitForChild('Attachment'),
                }

                _Craft:FireServer(unpack(v112))
                task.wait(getgenv().CraftDelayCactusFiber)
            end
        end

        _AutoCraft:AddToggle('AutoCraftCactusFiberToggle', {
            Text = 'Auto Craft Cactus Fiber',
            Default = false,
        }):OnChanged(function(p114)
            getgenv().AutoCraftCactusFiber = p114

            if p114 then
                task.spawn(u113)
            end
        end)
        _AutoCraft:AddSlider('CraftDelayCactusFiberSlider', {
            Text = 'Craft Delay',
            Default = 10,
            Min = 1,
            Max = 600,
            Rounding = 1,
        }):OnChanged(function(p115)
            getgenv().CraftDelayCactusFiber = p115
        end)
        game:GetService('ReplicatedStorage')

        local _ = game:GetService('Players').LocalPlayer

        getgenv().AutoCraftToolsEnabled = false
        getgenv().CraftToolsDelay = 10

        local _Players3 = game:GetService('Players')
        local _ReplicatedStorage5 = game:GetService('ReplicatedStorage')
        local _LocalPlayer8 = _Players3.LocalPlayer

        local function u120()
            while getgenv().AutoCraftToolsEnabled do
                local v119 = {
                    workspace:WaitForChild('Plots'):WaitForChild(_LocalPlayer8.Name):WaitForChild('Land'):WaitForChild('S38'):WaitForChild('Crafter'):WaitForChild('Attachment'),
                }

                _ReplicatedStorage5:WaitForChild('Communication'):WaitForChild('DoubleCraft'):FireServer(unpack(v119))
                task.wait(getgenv().CraftToolsDelay)
            end
        end

        local _AutoCraftToolsToggle = _AutoCraft:AddToggle('AutoCraftToolsToggle', {
            Text = 'Auto Craft Tools',
            Default = false,
        })
        local _CraftToolsDelaySlider = _AutoCraft:AddSlider('CraftToolsDelaySlider', {
            Text = 'Craft Delay',
            Default = 10,
            Min = 1,
            Max = 600,
            Rounding = 1,
            Compact = false,
        })

        _AutoCraftToolsToggle:OnChanged(function(p123)
            getgenv().AutoCraftToolsEnabled = p123

            if p123 then
                task.spawn(u120)
            end
        end)
        _CraftToolsDelaySlider:OnChanged(function(p124)
            getgenv().CraftToolsDelay = p124
        end)

        getgenv().AutoCraftMagmite = false
        getgenv().CraftDelayMagmite = 1

        local _Players4 = game:GetService('Players')
        local _ReplicatedStorage6 = game:GetService('ReplicatedStorage')
        local _LocalPlayer9 = _Players4.LocalPlayer

        local function u128()
            return workspace:WaitForChild('Plots'):WaitForChild(_LocalPlayer9.Name):WaitForChild('Land'):WaitForChild('S106'):WaitForChild('Crafter'):WaitForChild('Attachment')
        end
        local function u130()
            task.spawn(function()
                while getgenv().AutoCraftMagmite do
                    local v129 = {
                        u128(),
                    }

                    _ReplicatedStorage6:WaitForChild('Communication'):WaitForChild('DoubleCraft'):FireServer(unpack(v129))
                    task.wait(getgenv().CraftDelayMagmite or 1)
                end
            end)
        end

        _AutoCraft:AddToggle('AutoCraftMagmiteToggle', {
            Text = 'Auto Craft Magmite',
            Default = false,
        }):OnChanged(function(p131)
            getgenv().AutoCraftMagmite = p131

            if p131 then
                u130()
            end
        end)
        _AutoCraft:AddSlider('CraftDelayMagmiteSlider', {
            Text = 'Craft Delay',
            Default = 10,
            Min = 1,
            Max = 600,
            Rounding = 1,
        }):OnChanged(function(p132)
            getgenv().CraftDelayMagmite = p132
        end)
        v14:SetLibrary(u13)
        v15:SetLibrary(u13)
        v14:SetFolder('Nx_Hub_build_island')
        v15:SetFolder('Nx_Hub/configs')
        v15:IgnoreThemeSettings()
        v15:SetIgnoreIndexes({
            'MenuKeybind',
        })
        v15:BuildConfigSection(v17['UI Settings'])
        v14:ApplyToTab(v17['UI Settings'])
        v17['UI Settings']:AddLeftGroupbox('Menu'):AddLabel('Menu Bind'):AddKeyPicker('MenuKeybind', {
            Default = 'End',
            NoUI = true,
            Text = 'Toggle Menu',
        })

        u13.ToggleKeybind = Options.MenuKeybind

        v17['UI Settings']:AddRightGroupbox('Menu'):AddButton('Unload', function()
            u13:Unload()
        end)

        u13.ToggleKeybind = Options.MenuKeybind

        v15:LoadAutoloadConfig()
    end
end

v8.KeySys:AddButton({
    Title = 'Check Key',
    Description = 'Enter Key before pressing this button',
    Callback = function()
        u133(u5)
    end,
})
v8.KeySys:AddButton({
    Title = 'Get Key',
    Description = 'Get Key here',
    Callback = function()
        setclipboard(u1.getLink())
    end,
})

if isfile and isfile(u6) then
    local v134 = readfile(u6)

    if v134 and v134 ~= '' then
        u5 = v134

        _Input:SetValue(v134)
        u133(v134)
    end
end

local v135 = u7

u7.SelectTab(v135, 1)
