
local v1 = 'https://raw.githubusercontent.com/deividcomsono/Obsidian/main/'
local u2 = assert(loadstring(game:HttpGet('https://raw.githubusercontent.com/DerekLuaU/example/refs/heads/main/Library.lua'))(), 'Failed to load Library')

assert(loadstring(game:HttpGet(v1 .. 'addons/ThemeManager.lua'))(), 'Failed to load ThemeManager')

local v3 = assert(loadstring(game:HttpGet(v1 .. 'addons/SaveManager.lua'))(), 'Failed to load SaveManager')
local _Options = u2.Options
local _Toggles = u2.Toggles

u2.ForceCheckbox = false
u2.ShowToggleFrameInKeybinds = true

local v6 = u2:CreateWindow({
    Title = 'DupeSide Hub',
    Footer = 'version: 3.0.5',
    Icon = 123532668007594,
    NotifySide = 'Right',
    ShowCustomCursor = true,
})
local v7 = {
    Main = v6:AddTab('Main', 'layout-dashboard'),
    Visual = v6:AddTab('Visual', 'eye'),
    Player = v6:AddTab('Movement', 'zap'),
    ['UI Settings'] = v6:AddTab('UI Settings', 'settings'),
}
local _AutoFarmOptions = v7.Main:AddLeftGroupbox('Auto Farm Options', 'user')
local _QualityOfLife = v7.Main:AddLeftGroupbox('Quality Of Life', 'earth')
local _AutoParryExperimentalBeta = v7.Main:AddRightGroupbox('Auto Parry [Experimental / Beta]', 'shield')
local _Dungeon = v7.Main:AddRightGroupbox('Dungeon', 'earth')
local _ESPPlayer = v7.Visual:AddLeftGroupbox('ESP Player', 'eye')
local _ESPItemsOthers = v7.Visual:AddLeftGroupbox('ESP Items / Others', 'Box')
local _ESPMobs = v7.Visual:AddRightGroupbox('ESP Mobs', 'monitor')
local _ESPRoom = v7.Visual:AddRightGroupbox('ESP Room', 'monitor')
local _Movement = v7.Player:AddLeftGroupbox('Movement', 'navigation')
local _SafePlaceSettings = v7.Main:AddRightGroupbox('Safe Place Settings', 'Setting')
local _AutoPotentialCard = v7.Main:AddLeftGroupbox('Auto Potential Card', 'Setting')

getgenv().ItemESPSettings = getgenv().ItemESPSettings or {
    Enabled = false,
    ShowBox = false,
    ShowName = false,
    ShowDistance = false,
}

if getgenv().AutoSprint == nil then
    getgenv().AutoSprint = false
end

getgenv().AutoStartDungeon = getgenv().AutoStartDungeon or false
getgenv().AutoContinueDungeon = getgenv().AutoContinueDungeon or false
getgenv().TeleportActive = getgenv().TeleportActive or false
getgenv().AutoAttack = getgenv().AutoAttack or false
getgenv().AntiKillBricks = getgenv().AntiKillBricks or false
getgenv().DistanceBehind = getgenv().DistanceBehind or 8
getgenv().TeleportSmoothness = getgenv().TeleportSmoothness or 0.15
getgenv().InstantRange = getgenv().InstantRange or 10

local v19 = getgenv()
local _ = getgenv().AutoParryEnabled ~= nil

v19.AutoParryEnabled = getgenv().AutoParryEnabled
getgenv().ParryRange = getgenv().ParryRange or 30
getgenv().ParryCooldown = getgenv().ParryCooldown or 0.5
getgenv().ParryCritDelay = getgenv().ParryCritDelay or 0.2
getgenv().ESPSettings = getgenv().ESPSettings or {
    Enabled = false,
    ShowBox = false,
    ShowName = false,
    ShowHealth = false,
    ShowTracer = false,
    ShowDistance = false,
}
getgenv().NPCESPSettings = getgenv().NPCESPSettings or {
    Enabled = false,
    ShowBox = false,
    ShowName = false,
    ShowHealthNumber = false,
    ShowTracer = false,
    ShowDistance = false,
}

local v20 = getgenv()
local _ = getgenv().ESPGlow ~= nil

v20.ESPGlow = getgenv().ESPGlow

local v21 = getgenv()
local _ = getgenv().ESPName ~= nil

v21.ESPName = getgenv().ESPName

local v22 = getgenv()
local _ = getgenv().BossRoomESP ~= nil

v22.BossRoomESP = getgenv().BossRoomESP

local v23 = getgenv()
local _ = getgenv().FlyEnabled ~= nil

v23.FlyEnabled = getgenv().FlyEnabled
getgenv().FlySpeed = getgenv().FlySpeed or 20

local v24 = getgenv()
local _ = getgenv().SpeedActive ~= nil

v24.SpeedActive = getgenv().SpeedActive
getgenv().SpeedValue = getgenv().SpeedValue or 50

local v25 = getgenv()
local _ = getgenv().NoclipEnabled ~= nil

v25.NoclipEnabled = getgenv().NoclipEnabled

local u26 = false

_QualityOfLife:AddToggle('AutoSprint', {
    Text = 'Auto Sprint',
    Default = getgenv().AutoSprint,
    Callback = function(p27)
        if u26 then
            getgenv().AutoSprint = p27

            local _LocalPlayer = game:GetService('Players').LocalPlayer

            if _LocalPlayer then
                local _RequestAction = _LocalPlayer:WaitForChild('Remotes'):WaitForChild('RequestAction')

                if p27 then
                    local u30 = {}
                    local _Begin = Enum.UserInputState.Begin

                    u30[4] = 'Start'

                    __set_list(u30, 1, {
                        'Sprint',
                        _Begin,
                    })
                    pcall(function()
                        _RequestAction:InvokeServer(unpack(u30, 1, table.maxn(u30)))
                    end)
                else
                    local u32 = {}
                    local _End = Enum.UserInputState.End

                    u32[4] = 'End'

                    __set_list(u32, 1, {
                        'Sprint',
                        _End,
                    })
                    pcall(function()
                        _RequestAction:InvokeServer(unpack(u32, 1, table.maxn(u32)))
                    end)
                end
            end
        else
            u26 = true

            return
        end
    end,
})

local u34 = false

_AutoPotentialCard:AddToggle('AutoPotentialToggle', {
    Text = 'Auto Potential Orb/Card',
    Default = false,
    Callback = function(p35)
        u34 = p35
    end,
})
_AutoPotentialCard:AddToggle('AutoSelectArcaneToggle', {
    Text = 'Auto Select Arcane/WildCard ',
    Default = false,
    Callback = function(p36)
        AutoSelectArcaneActive = p36

        print('Auto Arcane:', p36)
    end,
})
_AutoPotentialCard:AddDropdown('ArcaneDropdown', {
    Values = {
        'Disease',
        'Earth',
        'Fire',
        'Frost',
        'Holy',
        'Lightning',
        'Nature',
        'Physical',
        'Shadow',
        'Water',
        'Wind',
    },
    Default = 5,
    Multi = false,
    Text = 'Arcane/Wildcard Type',
    Tooltip = 'Select Your Arcane/WildCard',
    Searchable = false,
    Callback = function(p37)
        SelectedArcane = p37

        print('WildCard/Arcane:', SelectedArcane)
    end,
})
_AutoPotentialCard:AddLabel('Auto Select Arcane/WildCard is currently in development (Disabled. In Development)', true)
_SafePlaceSettings:AddToggle('SafePlaceToggle', {
    Text = 'Safe Place Toggle',
    Default = false,
})
_SafePlaceSettings:AddToggle('HealtSkill', {
    Text = 'Use Healing Skill',
    Default = false,
})
_SafePlaceSettings:AddInput('SkillInput', {
    Default = 'Lesser Heal',
    Numeric = false,
    Finished = false,
    ClearTextOnFocus = false,
    Text = 'Skill Name',
    Tooltip = 'Type the name of your healing ability',
    Placeholder = 'Example: Lesser Heal',
    Callback = function(p38)
        print('[DupeSide] Healing skill set to:', p38)
    end,
})
_SafePlaceSettings:AddSlider('HealtThresholdd', {
    Text = 'Health Threshold',
    Default = 30,
    Min = 1,
    Max = 100,
    Rounding = 1,
})
_SafePlaceSettings:AddSlider('healthRegenTargett', {
    Text = 'Health Regen Target',
    Default = 50,
    Min = 1,
    Max = 100,
    Rounding = 1,
})
_AutoFarmOptions:AddToggle('TeleportToggle', {
    Text = 'Auto Farm',
    Default = getgenv().TeleportActive,
    Callback = function(p39)
        getgenv().TeleportActive = p39
    end,
})
_AutoFarmOptions:AddToggle('AutoCampfire', {
    Text = 'Auto Campfire',
    Default = false,
})
_AutoFarmOptions:AddToggle('AutoStartDungeon', {
    Text = 'Auto Start Dungeon',
    Default = false,
    Callback = function(p40)
        getgenv().AutoStartDungeon = p40

        if p40 then
            task.spawn(function()
                local _AffixNumSelection = game:GetService('Players').LocalPlayer.PlayerGui:WaitForChild('AffixNumSelection')
                local _ReadyUp = game:GetService('ReplicatedStorage'):WaitForChild('RemoteEvents'):WaitForChild('ReadyUp')
                local v43 = false

                while getgenv().AutoStartDungeon do
                    if _AffixNumSelection.Enabled ~= true then
                        v43 = false
                    elseif not v43 then
                        v43 = true

                        task.wait(3)
                        _ReadyUp:FireServer({})
                        task.wait(1)

                        if _Toggles.TeleportToggle then
                            _Toggles.TeleportToggle:SetValue(true)
                        end

                        u2:Notify({
                            Title = 'DupeSide',
                            Description = 'Dungeon Started!',
                            Time = 4,
                        })
                    end

                    task.wait(0.2)
                end
            end)
        end
    end,
})
_AutoFarmOptions:AddToggle('AutoContinueDungeon', {
    Text = 'Auto Continue Dungeon',
    Default = false,
    Callback = function(p44)
        getgenv().AutoContinueDungeon = p44

        if p44 then
            task.spawn(function()
                local _LocalPlayer2 = game:GetService('Players').LocalPlayer
                local _PlayerGui = _LocalPlayer2:WaitForChild('PlayerGui')
                local v47 = false

                while getgenv().AutoContinueDungeon do
                    local v48

                    if _Toggles.TeleportToggle and _Toggles.TeleportToggle.Value == true then
                        v48 = _PlayerGui:FindFirstChild('LayerComplete')

                        if v48 then
                            v48 = v48.Enabled
                        end
                        if v48 and not v47 then
                            if _Toggles.TeleportToggle then
                                _Toggles.TeleportToggle:SetValue(false)
                            end

                            task.wait(3)

                            if pcall(function()
                                return _LocalPlayer2:WaitForChild('Remotes'):WaitForChild('DungeonCompleted'):InvokeServer('Continue')
                            end) then
                                u2:Notify({
                                    Title = 'DupeSide',
                                    Description = 'Continuing dungeon.',
                                    Time = 4,
                                })
                            end
                        end
                    else
                        v48 = v47
                    end

                    task.wait(0.2)

                    v47 = v48
                end
            end)
        end
    end,
})
_AutoFarmOptions:AddToggle('AutoEquipSword', {
    Text = 'Auto Equip Sword',
    Default = false,
    Callback = function(p49)
        autoEquipSword = p49
    end,
})
_AutoFarmOptions:AddToggle('AutoAttack', {
    Text = 'Auto Attack [M1]',
    Default = getgenv().AutoAttack,
    Callback = function(p50)
        getgenv().AutoAttack = p50
    end,
})
_AutoFarmOptions:AddToggle('AntiKillBricks', {
    Text = 'Anti Kill Bricks',
    Default = getgenv().AntiKillBricks,
    Callback = function(p51)
        getgenv().AntiKillBricks = p51
    end,
})

local _AutoUseAttackSkill = _AutoFarmOptions:AddToggle('AutoUseAttackSkill', {
    Text = 'Auto Use Skill',
    Default = false,
})
local u53 = ''
local u54 = ''

_AutoFarmOptions:AddInput('SkillAttackinput1', {
    Default = '',
    Numeric = false,
    Finished = false,
    ClearTextOnFocus = false,
    Text = 'Skill #1',
    Tooltip = 'Type the name of your Attack ability',
    Placeholder = 'Example: Updraft',
    Callback = function(p55)
        u53 = p55

        print('[DupeSide] Attack Skill 1 set:', u53)
    end,
})
_AutoFarmOptions:AddInput('SkillAttackinput2', {
    Default = '',
    Numeric = false,
    Finished = false,
    ClearTextOnFocus = false,
    Text = 'Skill #2',
    Tooltip = 'Type the name of your Attack ability',
    Placeholder = 'Example: Magentic Pulse',
    Callback = function(p56)
        u54 = p56

        print('[DupeSide] Attack Skill 2 set:', u54)
    end,
})

local u57 = 'Above'

_AutoFarmOptions:AddDropdown('TeleportMethod', {
    Values = {
        'Behind',
        'Above',
        'Below',
    },
    Default = 1,
    Multi = false,
    Text = 'Teleport Method',
    Callback = function(p58)
        u57 = p58
    end,
})
_AutoFarmOptions:AddSlider('DistanceBehind', {
    Text = 'Teleport Distance',
    Default = getgenv().DistanceBehind,
    Min = 1,
    Max = 50,
    Rounding = 0,
    Callback = function(p59)
        getgenv().DistanceBehind = p59
    end,
})
_AutoFarmOptions:AddSlider('TeleportBossDistance', {
    Text = 'Teleport Boss Distance',
    Default = 14,
    Min = 1,
    Max = 50,
    Rounding = 0,
})
_AutoFarmOptions:AddSlider('TeleportSmoothness', {
    Text = 'Teleport Smoothness',
    Default = getgenv().TeleportSmoothness,
    Min = 0.01,
    Max = 1,
    Rounding = 2,
    Callback = function(p60)
        getgenv().TeleportSmoothness = p60
    end,
})
_AutoFarmOptions:AddSlider('NearbyDistance', {
    Text = 'Nearby Distance',
    Default = getgenv().InstantRange,
    Min = 1,
    Max = 200,
    Rounding = 0,
    Callback = function(p61)
        getgenv().InstantRange = p61
    end,
})
_AutoParryExperimentalBeta:AddToggle('AutoParryEnabled', {
    Text = 'Enable [AP]',
    Default = getgenv().AutoParryEnabled,
    Callback = function(p62)
        getgenv().AutoParryEnabled = p62
    end,
})
_AutoParryExperimentalBeta:AddSlider('ParryRange', {
    Text = 'Parry Range',
    Default = getgenv().ParryRange,
    Min = 5,
    Max = 200,
    Rounding = 1,
    Callback = function(p63)
        getgenv().ParryRange = p63
    end,
})
_AutoParryExperimentalBeta:AddSlider('ParryCooldown', {
    Text = 'Parry Cooldown',
    Default = getgenv().ParryCooldown,
    Min = 0.05,
    Max = 5,
    Rounding = 2,
    Callback = function(p64)
        getgenv().ParryCooldown = p64
    end,
})
_AutoParryExperimentalBeta:AddSlider('ParryCritDelay', {
    Text = 'Parry [Critical] Cooldown',
    Default = getgenv().ParryCritDelay,
    Min = 0.01,
    Max = 5,
    Rounding = 2,
    Callback = function(p65)
        getgenv().ParryCritDelay = p65
    end,
})
_Dungeon:AddButton({
    Text = 'Potential Teleport',
    Func = function()
        local _LocalPlayer3 = game:GetService('Players').LocalPlayer
        local _HumanoidRootPart = (_LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
        local _Potentials = workspace:FindFirstChild('Potentials')

        if _Potentials then
            local _huge = math.huge
            local v70, v71, v72 = pairs(_Potentials:GetChildren())
            local v73 = nil

            while true do
                local v74

                v72, v74 = v70(v71, v72)

                if v72 == nil then
                    break
                end
                if v74:IsA('BasePart') and v74.Name:lower():match('^room') then
                    local _Magnitude = (_HumanoidRootPart.Position - v74.Position).Magnitude

                    if _Magnitude < _huge then
                        v73 = v74
                        _huge = _Magnitude
                    end
                end
            end

            if v73 then
                _HumanoidRootPart.CFrame = v73.CFrame + Vector3.new(0, 5, 0)
            end
        end
    end,
    DoubleClick = false,
    Tooltip = 'Teleport to potential',
    DisabledTooltip = '',
    Disabled = false,
    Visible = true,
    Risky = false,
})
_Dungeon:AddButton({
    Text = 'Boss Room Teleport',
    Func = function()
        local _LocalPlayer4 = game:GetService('Players').LocalPlayer
        local _HumanoidRootPart2 = (_LocalPlayer4.Character or _LocalPlayer4.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
        local v78 = workspace:FindFirstChild('MAP') and workspace.MAP:FindFirstChild('Room999')

        if v78 then
            v78 = workspace.MAP.Room999:FindFirstChild('BossDoor')
        end
        if v78 and v78:IsA('BasePart') then
            _HumanoidRootPart2.CFrame = v78.CFrame + Vector3.new(0, 5, 0)
        end
    end,
    DoubleClick = false,
    Tooltip = 'Teleport To Boss Door',
    DisabledTooltip = '',
    Disabled = false,
    Visible = true,
    Risky = false,
})
_Dungeon:AddButton({
    Text = 'Item Teleport',
    Func = function()
        local _LocalPlayer5 = game:GetService('Players').LocalPlayer
        local _HumanoidRootPart3 = (_LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
        local _OtherChars = workspace:FindFirstChild('OtherChars')

        if _OtherChars then
            local _huge2 = math.huge
            local v83, v84, v85 = pairs(_OtherChars:GetChildren())
            local v86 = nil

            while true do
                local v87

                v85, v87 = v83(v84, v85)

                if v85 == nil then
                    break
                end
                if v87:IsA('Model') then
                    local v88 = nil

                    if v87.PrimaryPart then
                        v88 = v87.PrimaryPart.Position
                    else
                        local v89 = v87:GetDescendants()
                        local v90 = Vector3.new(0, 0, 0)
                        local v91, v92, v93 = pairs(v89)
                        local v94 = 0

                        while true do
                            local v95

                            v93, v95 = v91(v92, v93)

                            if v93 == nil then
                                break
                            end
                            if v95:IsA('BasePart') then
                                v90 = v90 + v95.Position
                                v94 = v94 + 1
                            end
                        end

                        if v94 > 0 then
                            v88 = v90 / v94
                        end
                    end
                    if v88 then
                        local _Magnitude2 = (_HumanoidRootPart3.Position - v88).Magnitude

                        if _Magnitude2 < _huge2 then
                            v86 = v87
                            _huge2 = _Magnitude2
                        end
                    end
                end
            end

            if v86 then
                local v97 = nil

                if v86.PrimaryPart then
                    v97 = v86.PrimaryPart.CFrame
                else
                    local _BasePart = v86:FindFirstChildWhichIsA('BasePart')

                    if _BasePart then
                        v97 = _BasePart.CFrame
                    end
                end
                if v97 then
                    _HumanoidRootPart3.CFrame = v97 + Vector3.new(0, 5, 0)
                end
            end
        else
            warn('[DupeSide] workspace.OtherChars not found.')
        end
    end,
    DoubleClick = false,
    Tooltip = 'Teleport To Closest item/otherchar',
    DisabledTooltip = '',
    Disabled = false,
    Visible = true,
    Risky = false,
})
_ESPPlayer:AddToggle('ESPEnabled', {
    Text = 'ESP Enable',
    Default = getgenv().ESPSettings.Enabled,
    Callback = function(p99)
        getgenv().ESPSettings.Enabled = p99
    end,
})
_ESPPlayer:AddToggle('ESPBox', {
    Text = 'ESP Box',
    Default = getgenv().ESPSettings.ShowBox,
    Callback = function(p100)
        getgenv().ESPSettings.ShowBox = p100
    end,
})
_ESPPlayer:AddToggle('ESPName', {
    Text = 'ESP Name',
    Default = getgenv().ESPSettings.ShowName,
    Callback = function(p101)
        getgenv().ESPSettings.ShowName = p101
    end,
})
_ESPPlayer:AddToggle('ESPHealth', {
    Text = 'ESP Health',
    Default = getgenv().ESPSettings.ShowHealth,
    Callback = function(p102)
        getgenv().ESPSettings.ShowHealth = p102
    end,
})
_ESPPlayer:AddToggle('ESPTracer', {
    Text = 'ESP Tracer',
    Default = getgenv().ESPSettings.ShowTracer,
    Callback = function(p103)
        getgenv().ESPSettings.ShowTracer = p103
    end,
})
_ESPPlayer:AddToggle('ESPDistance', {
    Text = 'ESP Distance',
    Default = getgenv().ESPSettings.ShowDistance,
    Callback = function(p104)
        getgenv().ESPSettings.ShowDistance = p104
    end,
})
_ESPItemsOthers:AddToggle('ItemESPEnabled', {
    Text = 'ESP Enable',
    Default = getgenv().ItemESPSettings.Enabled,
    Callback = function(p105)
        getgenv().ItemESPSettings.Enabled = p105

        if ITEMesp and type(ITEMesp.SetEnabled) == 'function' then
            pcall(function()
                ITEMesp.SetEnabled(p105)
            end)
        end
    end,
})
_ESPItemsOthers:AddToggle('ItemESPBox', {
    Text = 'ESP Box',
    Default = getgenv().ItemESPSettings.ShowBox,
    Callback = function(p106)
        getgenv().ItemESPSettings.ShowBox = p106

        if ITEMesp and type(ITEMesp.SetBoxEnabled) == 'function' then
            pcall(function()
                ITEMesp.SetBoxEnabled(p106)
            end)
        end
    end,
})
_ESPItemsOthers:AddToggle('ItemESPName', {
    Text = 'ESP Name',
    Default = getgenv().ItemESPSettings.ShowName,
    Callback = function(p107)
        getgenv().ItemESPSettings.ShowName = p107

        if ITEMesp and type(ITEMesp.SetNameEnabled) == 'function' then
            pcall(function()
                ITEMesp.SetNameEnabled(p107)
            end)
        end
    end,
})
_ESPItemsOthers:AddToggle('ItemESPDistance', {
    Text = 'ESP Distance',
    Default = getgenv().ItemESPSettings.ShowDistance,
    Callback = function(p108)
        getgenv().ItemESPSettings.ShowDistance = p108

        if ITEMesp and type(ITEMesp.SetDistanceEnabled) == 'function' then
            pcall(function()
                ITEMesp.SetDistanceEnabled(p108)
            end)
        end
    end,
})
_ESPMobs:AddToggle('NPCESPEnabled', {
    Text = 'ESP Enable',
    Default = getgenv().NPCESPSettings.Enabled,
    Callback = function(p109)
        getgenv().NPCESPSettings.Enabled = p109
    end,
})
_ESPMobs:AddToggle('NPCESPBox', {
    Text = 'ESP Box',
    Default = getgenv().NPCESPSettings.ShowBox,
    Callback = function(p110)
        getgenv().NPCESPSettings.ShowBox = p110
    end,
})
_ESPMobs:AddToggle('NPCESPName', {
    Text = 'ESP Name',
    Default = getgenv().NPCESPSettings.ShowName,
    Callback = function(p111)
        getgenv().NPCESPSettings.ShowName = p111
    end,
})
_ESPMobs:AddToggle('NPCESPHealth', {
    Text = 'ESP Health',
    Default = getgenv().NPCESPSettings.ShowHealthNumber,
    Callback = function(p112)
        getgenv().NPCESPSettings.ShowHealthNumber = p112
    end,
})
_ESPMobs:AddToggle('NPCESPTracer', {
    Text = 'ESP Tracer',
    Default = getgenv().NPCESPSettings.ShowTracer,
    Callback = function(p113)
        getgenv().NPCESPSettings.ShowTracer = p113
    end,
})
_ESPMobs:AddToggle('NPCESPDistance', {
    Text = 'ESP Distance',
    Default = getgenv().NPCESPSettings.ShowDistance,
    Callback = function(p114)
        getgenv().NPCESPSettings.ShowDistance = p114
    end,
})
_ESPRoom:AddToggle('BossRoomESP', {
    Text = 'Esp Boss Room',
    Default = getgenv().BossRoomESP,
    Callback = function(p115)
        getgenv().BossRoomESP = p115

        if not p115 then
            local v116, v117, v118 = ipairs(workspace:GetDescendants())

            while true do
                local v119

                v118, v119 = v116(v117, v118)

                if v118 == nil then
                    break
                end
                if v119.Name == 'BossDoor' and v119:IsA('BasePart') then
                    local _SixSeven = v119:FindFirstChild('SixSeven')

                    if _SixSeven then
                        _SixSeven:Destroy()
                    end
                end
            end
        end
    end,
})

local u121 = 'K'
local u122 = 'V'
local u123 = 'N'

_Movement:AddToggle('FlyToggle', {
    Text = 'Fly Toggle',
    Default = getgenv().FlyEnabled,
    Callback = function(p124)
        getgenv().FlyEnabled = p124
    end,
}):AddKeyPicker('FlyKeyPicker', {
    Default = 'K',
    SyncToggleState = true,
    Mode = 'Toggle',
    Text = 'Fly Key',
    NoUI = false,
    Callback = function(p125)
        getgenv().FlyEnabled = p125

        if _Toggles and _Toggles.FlyToggle then
            _Toggles.FlyToggle:SetValue(p125)
        end
    end,
    ChangedCallback = function(p126)
        if p126 then
            u121 = tostring(p126):gsub('Enum.KeyCode.', '')
        end

        print('[cb] Fly Keybind changed! ->', u121)
    end,
})
_Movement:AddToggle('SpeedActive', {
    Text = 'Speed[B] Toggle',
    Default = getgenv().SpeedActive,
    Callback = function(p127)
        getgenv().SpeedActive = p127
    end,
}):AddKeyPicker('SpeedKeyPicker', {
    Default = 'V',
    SyncToggleState = true,
    Mode = 'Toggle',
    Text = 'Speed Key',
    NoUI = false,
    Callback = function(p128)
        getgenv().SpeedActive = p128

        if _Toggles and _Toggles.SpeedActive then
            _Toggles.SpeedActive:SetValue(p128)
        end
    end,
    ChangedCallback = function(p129)
        if p129 then
            u122 = tostring(p129):gsub('Enum.KeyCode.', '')
        end

        print('[cb] Speed Keybind changed! ->', u122)
    end,
})
_Movement:AddToggle('NoclipToggle', {
    Text = 'Noclip Toggle',
    Default = getgenv().NoclipEnabled,
    Callback = function(p130)
        getgenv().NoclipEnabled = p130
    end,
}):AddKeyPicker('NoclipKeyPicker', {
    Default = 'N',
    SyncToggleState = true,
    Mode = 'Toggle',
    Text = 'Noclip Key',
    NoUI = false,
    Callback = function(p131)
        getgenv().NoclipEnabled = p131

        if _Toggles and _Toggles.NoclipToggle then
            _Toggles.NoclipToggle:SetValue(p131)
        end
    end,
    ChangedCallback = function(p132)
        if p132 then
            u123 = tostring(p132):gsub('Enum.KeyCode.', '')
        end

        print('[cb] Noclip Keybind changed! ->', u123)
    end,
})
_Movement:AddSlider('FlySpeed', {
    Text = 'Fly Speed',
    Default = getgenv().FlySpeed,
    Min = 1,
    Max = 200,
    Rounding = 1,
    Callback = function(p133)
        getgenv().FlySpeed = p133
    end,
})
_Movement:AddSlider('SpeedValue', {
    Text = 'Speed[B] Slider',
    Default = getgenv().SpeedValue,
    Min = 1,
    Max = 500,
    Rounding = 1,
    Callback = function(p134)
        getgenv().SpeedValue = p134
    end,
})

local _Menu = v7['UI Settings']:AddLeftGroupbox('Menu', 'wrench')

_Menu:AddToggle('KeybindMenuOpen', {
    Default = u2.KeybindFrame.Visible,
    Text = 'Open Keybind Menu',
    Callback = function(p136)
        u2.KeybindFrame.Visible = p136
    end,
})
_Menu:AddToggle('ShowCustomCursor', {
    Text = 'Custom Cursor',
    Default = true,
    Callback = function(p137)
        u2.ShowCustomCursor = p137
    end,
})
_Menu:AddDropdown('NotificationSide', {
    Values = {
        'Left',
        'Right',
    },
    Default = 'Right',
    Text = 'Notification Side',
    Callback = function(p138)
        u2:SetNotifySide(p138)
    end,
})
_Menu:AddDropdown('DPIDropdown', {
    Values = {
        '50%',
        '75%',
        '100%',
        '125%',
        '150%',
        '175%',
        '200%',
    },
    Default = '100%',
    Text = 'DPI Scale',
    Callback = function(p139)
        local v140 = p139:gsub('%%', '')

        u2:SetDPIScale((tonumber(v140)))
    end,
})
_Menu:AddDivider()
_Menu:AddLabel('Menu bind'):AddKeyPicker('MenuKeybind', {
    Default = 'RightShift',
    NoUI = true,
    Text = 'Menu keybind',
})
_Menu:AddButton('Unload', function()
    u2:Unload()
end)

u2.ToggleKeybind = _Options.MenuKeybind

v3:SetLibrary(u2)
v3:SetIgnoreIndexes({
    'MenuKeybind',
})
v3:SetFolder('DupeSideHub/Absolv')
v3:SetSubFolder('specific-place')
v3:BuildConfigSection(v7['UI Settings'])
v3:LoadAutoloadConfig()
u2:Notify({
    Title = 'DupeSide UI',
    Description = 'DupeSide Succefully Loaded.',
    Time = 4,
})
task.wait(1)

local u141 = false
local u142 = 'Holy'
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _TweenService = game:GetService('TweenService')
local _Workspace = game:GetService('Workspace')

game:GetService('ReplicatedStorage')

local _UserInputService = game:GetService('UserInputService')
local _LocalPlayer6 = _Players.LocalPlayer
local u149 = _LocalPlayer6.Character or _LocalPlayer6.CharacterAdded:Wait()
local v150 = u149
local u151 = u149.WaitForChild(v150, 'HumanoidRootPart')

_LocalPlayer6.CharacterAdded:Connect(function(p152)
    u149 = p152
    u151 = p152:WaitForChild('HumanoidRootPart')
end)

local _NPCs = _Workspace:FindFirstChild('NPCs')

if not _NPCs then
    _NPCs = Instance.new('Folder')
    _NPCs.Name = 'NPCs'
    _NPCs.Parent = _Workspace
end

local u154 = {
    'larimar',
    'rogue',
    'stonewatcher',
    'humanoidboss',
    'boss',
}

local function u161(p155)
    local v156 = p155:lower()
    local v157, v158, v159 = ipairs(u154)

    while true do
        local v160

        v159, v160 = v157(v158, v159)

        if v159 == nil then
            break
        end
        if v156:find(v160) then
            return true
        end
    end

    return false
end

local u162 = nil
local u163 = 0
local u164 = 0.016666666666666666

local function u178(p165)
    local _huge3 = math.huge
    local _huge4 = math.huge
    local v168 = _NPCs
    local v169, v170, v171 = ipairs(v168:GetChildren())
    local v172 = nil
    local v173 = nil

    while true do
        local v174

        v171, v174 = v169(v170, v171)

        if v171 == nil then
            break
        end
        if v174:IsA('Model') then
            local _HumanoidRootPart4 = v174:FindFirstChild('HumanoidRootPart')
            local _Humanoid = v174:FindFirstChildOfClass('Humanoid')

            if _HumanoidRootPart4 and (_Humanoid and _Humanoid.Health > 0) then
                local _Magnitude3 = (_HumanoidRootPart4.Position - p165).Magnitude

                if u161((v174.Name:lower())) then
                    if _Magnitude3 < _huge3 then
                        v172 = v174
                        _huge3 = _Magnitude3
                    end
                elseif _Magnitude3 < _huge4 then
                    v173 = v174
                    _huge4 = _Magnitude3
                end
            end
        end
    end

    return v172 or v173
end
local function u181(p179)
    if u151 and u149 then
        u151.Velocity = Vector3.zero
        u151.RotVelocity = Vector3.zero

        pcall(function()
            u149:SetPrimaryPartCFrame(p179)

            local _Humanoid2 = u149:FindFirstChildOfClass('Humanoid')

            if _Humanoid2 then
                _Humanoid2.AutoRotate = false
            end
        end)
    end
end
local function v191()
    if _Toggles.TeleportToggle.Value then
        if u151 then
            if u162 and u162.Parent then
                local v182 = time()

                if v182 - u163 >= u164 then
                    u163 = v182

                    local _HumanoidRootPart5 = u162:FindFirstChild('HumanoidRootPart')

                    if _HumanoidRootPart5 then
                        local _CFrame = _HumanoidRootPart5.CFrame
                        local v185

                        if u161((u162.Name:lower())) then
                            v185 = _Options.TeleportBossDistance.Value
                        else
                            v185 = _Options.DistanceBehind.Value
                        end

                        local v186

                        if u57 ~= 'Behind' then
                            if u57 ~= 'Above' then
                                if u57 ~= 'Below' then
                                    local v187 = _CFrame.Position - _CFrame.LookVector * v185

                                    v186 = CFrame.lookAt(v187, _CFrame.Position, Vector3.new(0, 1, 0))
                                else
                                    local v188 = _CFrame.Position - Vector3.new(0, v185, 0)

                                    v186 = CFrame.lookAt(v188, _CFrame.Position, Vector3.new(0, 1, 0))
                                end
                            else
                                local v189 = _CFrame.Position + Vector3.new(0, v185, 0)

                                v186 = CFrame.lookAt(v189, _CFrame.Position, Vector3.new(0, 1, 0))
                            end
                        else
                            local v190 = _CFrame.Position - _CFrame.LookVector * v185

                            v186 = CFrame.lookAt(v190, _CFrame.Position, Vector3.new(0, 1, 0))
                        end

                        u181(v186)
                    end
                else
                    return
                end
            else
                u162 = u178(u151.Position)

                return
            end
        else
            return
        end
    else
        return
    end
end

_RunService.RenderStepped:Connect(v191)
task.spawn(function()
    while true do
        repeat
            task.wait(0.3)
        until _Toggles.TeleportToggle.Value

        if u162 and u162.Parent then
            local _Humanoid3 = u162:FindFirstChildOfClass('Humanoid')

            u162 = ((not _Humanoid3 or _Humanoid3.Health <= 0) and true or false) and u178(u162:FindFirstChild('HumanoidRootPart') and u162.HumanoidRootPart.Position or u151.Position)

            if u162 then
                local v193 = _TweenService
                local v194 = {
                    CFrame = u162:FindFirstChild('HumanoidRootPart').CFrame,
                }

                v193:Create(u151, TweenInfo.new(0.25), v194):Play()
            end
        else
            u162 = u178(u151.Position)
        end
    end
end)
task.spawn(function()
    while true do
        repeat
            task.wait(0.1)
        until _Toggles.AutoAttack.Value

        local _Remotes = _LocalPlayer6:FindFirstChild('Remotes')

        if _Remotes and _Remotes:FindFirstChild('RequestAction') then
            pcall(function()
                _Remotes.RequestAction:InvokeServer('Weapon', Enum.UserInputState.Begin)
            end)
        end
    end
end)

local _MAP = _Workspace:FindFirstChild('MAP')

if not _MAP then
    _MAP = Instance.new('Folder', _Workspace)
    _MAP.Name = 'MAP'
end

local u197 = {}
local u198 = nil

local function u205(p199)
    local v200, v201, v202 = ipairs(p199:GetDescendants())

    while true do
        local u203

        v202, u203 = v200(v201, v202)

        if v202 == nil then
            break
        end
        if u203:IsA('TouchTransmitter') or u203.Name == 'TouchInterest' then
            local _Parent = u203.Parent

            if _Parent and _Parent:IsA('BasePart') then
                u197[_Parent] = true
            end

            pcall(function()
                u203:Destroy()
            end)
        end
    end
end
local function u210()
    local v206, v207, v208 = pairs(u197)

    while true do
        local v209

        v208, v209 = v206(v207, v208)

        if v208 == nil then
            break
        end
        if v208 and v208.Parent then
            Instance.new('TouchTransmitter').Parent = v208
        end
    end

    u197 = {}
end
local function u213()
    if not u198 then
        u198 = task.spawn(function()
            while _Toggles.AntiKillBricks.Value do
                u205(_MAP)
                task.wait(3)
            end
        end)

        _MAP.DescendantAdded:Connect(function(p211)
            if _Toggles.AntiKillBricks.Value and (p211:IsA('TouchTransmitter') or p211.Name == 'TouchInterest') then
                local _Parent2 = p211.Parent

                if _Parent2 and _Parent2:IsA('BasePart') then
                    u197[_Parent2] = true
                end

                pcall(function()
                    p211:Destroy()
                end)
            end
        end)
    end
end

task.spawn(function()
    while true do
        while true do
            task.wait(0.5)

            if not _Toggles.AntiKillBricks.Value then
                break
            end

            u213()
            u205(_MAP)
        end

        u198 = nil

        u210()
    end
end)

local u214 = '__SAFEPLACE_PLATFORM__'
local u215 = false
local u216 = nil
local u217 = nil
local u218 = false
local u219 = {
    'larimar',
    'rogue stonewatcher',
    'humanoidboss',
}
local u220 = 'MAP.Room998'
local u221 = 'MAP.Room999'
local u222 = 'MAP.Room1'

local function u225(p223)
    local v224 = _Options[p223]

    if v224 then
        v224 = _Options[p223].Value
    end

    return v224
end
local function u228(p226)
    local v227 = _Toggles[p226]

    if v227 then
        v227 = _Toggles[p226].Value
    end

    return v227
end
local function u231(p229, p230)
    if _Toggles[p229] and not pcall(function()
        _Toggles[p229]:SetValue(p230)
    end) then
        _Toggles[p229].Value = p230
    end
end
local function u242(p232)
    local v233, v234, v235 = string.gmatch(p232, '[^%.]+')
    local v236 = {}

    while true do
        v235 = v233(v234, v235)

        if v235 == nil then
            break
        end

        table.insert(v236, v235)
    end

    local v237 = _Workspace
    local v238, v239, v240 = ipairs(v236)

    while true do
        local v241

        v240, v241 = v238(v239, v240)

        if v240 == nil then
            break
        end

        v237 = v237:FindFirstChild(v241)

        if not v237 then
            return nil
        end
    end

    return v237
end
local function u249(p243)
    if not p243 then
        return nil
    end
    if p243.PrimaryPart then
        return p243.PrimaryPart.CFrame
    end

    local _HumanoidRootPart6 = p243:FindFirstChild('HumanoidRootPart')

    if _HumanoidRootPart6 then
        return _HumanoidRootPart6.CFrame
    end

    local v245, v246, v247 = ipairs(p243:GetDescendants())

    while true do
        local v248

        v247, v248 = v245(v246, v247)

        if v247 == nil then
            break
        end
        if v248:IsA('BasePart') then
            return v248.CFrame
        end
    end

    return nil
end
local function u260()
    local _NPCs2 = _Workspace:FindFirstChild('NPCs')

    if not _NPCs2 then
        return false
    end

    local v251, v252, v253 = ipairs(_NPCs2:GetChildren())

    while true do
        local v254

        v253, v254 = v251(v252, v253)

        if v253 == nil then
            break
        end

        local v255 = v254.Name:lower()
        local v256, v257, v258 = ipairs(u219)

        while true do
            local v259

            v258, v259 = v256(v257, v258)

            if v258 == nil then
                break
            end
            if string.find(v255, v259, 1, true) then
                return true
            end
        end
    end

    return false
end
local function u267()
    if u260() then
        local v261 = u242(u220)
        local v262 = v261 and u249(v261)

        if v262 then
            return v262.Position
        end
    end

    local v263 = u242(u221)
    local v264 = v263 and u249(v263)

    if v264 then
        return v264.Position
    else
        local v265 = u242(u222)
        local v266 = v265 and u249(v265)

        if v266 then
            return v266.Position
        else
            return nil
        end
    end
end
local function u270()
    local v268 = _Workspace:FindFirstChild(u214)

    if v268 then
        return v268
    end

    local _Part = Instance.new('Part')

    _Part.Name = u214
    _Part.Size = Vector3.new(4, 1, 4)
    _Part.Anchored = true
    _Part.CanCollide = true
    _Part.Transparency = 0.5
    _Part.Material = Enum.Material.SmoothPlastic
    _Part.Parent = _Workspace
    _Part.CFrame = CFrame.new(u151.Position - Vector3.new(0, 2.2, 0))

    return _Part
end
local function u272()
    local v271 = _Workspace:FindFirstChild(u214)

    if v271 then
        v271:Destroy()
    end
end
local function u274()
    if not u215 then
        u215 = true
        u217 = u151.CFrame
        u218 = u228('TeleportToggle')

        if u218 then
            u231('TeleportToggle', false)
        end

        u270()

        u216 = task.spawn(function()
            while u215 do
                task.wait(0.1)

                local u273 = not usingCampfire and u267()

                if u273 then
                    pcall(function()
                        u151.CFrame = CFrame.new(u273 + Vector3.new(0, 2, 0))
                    end)
                end
            end
        end)
    end
end

task.spawn(function()
    while true do
        repeat
            task.wait(1)
        until u215

        local v275 = _Toggles and _Toggles.HealtSkill

        if v275 then
            v275 = _Toggles.HealtSkill.Value
        end

        local u276 = _Options and (_Options.SkillInput and _Options.SkillInput.Value) or 'Lesser Heal'

        if v275 then
            local _Remotes2 = _LocalPlayer6:FindFirstChild('Remotes')

            if _Remotes2 and _Remotes2:FindFirstChild('RequestAction') then
                pcall(function()
                    _Remotes2.RequestAction:InvokeServer(u276, Enum.UserInputState.Begin)
                end)
            end
        end
    end
end)

local function u278()
    if u215 then
        u215 = false

        u272()

        if u218 then
            u231('TeleportToggle', true)
        end
        if u217 then
            pcall(function()
                u151.CFrame = u217
            end)
        end

        u217 = nil
    end
end

(function()
    task.spawn(function()
        while true do
            repeat
                task.wait(0.15)
            until u149

            local _Humanoid4 = u149:FindFirstChildOfClass('Humanoid')

            if _Humanoid4 and _Humanoid4.MaxHealth > 0 then
                local v280 = _Humanoid4.Health / _Humanoid4.MaxHealth * 100
                local v281 = u225('HealtThresholdd') or 80
                local v282 = u225('healthRegenTargett') or 100

                if u228('SafePlaceToggle') and (v280 <= v281 and not u215) then
                    u274()
                end
                if u215 and v282 <= v280 then
                    u278()
                end
            end
        end
    end)
end)()

local u283 = false
local u284 = nil
local u285 = nil
local u286 = nil
local u287 = nil

local function u291()
    local v288 = u242(u221)

    if not v288 then
        return nil
    end

    local _BossDoor = v288:FindFirstChild('BossDoor')

    if not _BossDoor then
        return nil
    end

    local _RemoteFunction = _BossDoor:FindFirstChild('RemoteFunction')

    if not _RemoteFunction then
        return nil
    end

    u285 = v288
    u286 = _BossDoor
    u287 = _RemoteFunction

    return true
end

task.spawn(function()
    while true do
        repeat
            task.wait(1)
        until not (u285 and u285.Parent)

        u291()
    end
end)

local function u298()
    local _NPCs3 = _Workspace:FindFirstChild('NPCs')

    if not _NPCs3 then
        return false
    end

    local v293, v294, v295 = ipairs(_NPCs3:GetChildren())

    while true do
        local v296

        v295, v296 = v293(v294, v295)

        if v295 == nil then
            break
        end

        local _Humanoid5 = v296:FindFirstChildOfClass('Humanoid')

        if _Humanoid5 and _Humanoid5.Health > 0 then
            return true
        end
    end

    return false
end
local function u301()
    if not u285 then
        u291()

        if not u285 then
            u2:Notify({
                Title = 'DupeSide',
                Description = 'Room999 no found, rescanning...',
                Time = 3,
            })

            return false
        end
    end

    local u299 = u249(u285)

    if not u299 then
        return false
    end

    u2:Notify({
        Title = 'DupeSide',
        Description = 'Teleporting to Room999...',
        Time = 3,
    })

    local v300 = 0

    while u151 and ((u151.Position - u299.Position).Magnitude > 6 and v300 < 60) do
        pcall(function()
            u151.CFrame = u299 + Vector3.new(0, 3, 0)
        end)

        v300 = v300 + 1

        task.wait(0.1)
    end

    return true
end
local function u302()
    if not u287 then
        u291()

        if not u287 then
            u2:Notify({
                Title = 'DupeSide',
                Description = 'Remote Not found, rescanning...',
                Time = 3,
            })

            return false
        end
    end

    u2:Notify({
        Title = 'DupeSide',
        Description = 'Boss Room Teleporting...',
        Time = 3,
    })

    if pcall(function()
        u287:InvokeServer()
    end) then
        u2:Notify({
            Title = 'DupeSide',
            Description = 'Started Boss fight!',
            Time = 4,
        })

        return true
    else
        u2:Notify({
            Title = 'DupeSide',
            Description = 'error invoking RemoteFunction.',
            Time = 4,
        })

        return false
    end
end
local function u304()
    if not u283 then
        u283 = true
        u284 = task.spawn(function()
            while true do
                if not u283 then
                    return
                end

                task.wait(0.3)

                if not u298() then
                    u2:Notify({
                        Title = 'DupeSide',
                        Description = 'No NPCs detected. Waiting 5 seconds before teleport...',
                        Time = 3,
                    })

                    local v303 = false

                    for _ = 1, 25 do
                        task.wait(0.2)

                        if u298() then
                            u2:Notify({
                                Title = 'DupeSide',
                                Description = 'NPC detected! Cancelling teleport.',
                                Time = 3,
                            })

                            v303 = true

                            break
                        end
                    end

                    if not v303 then
                        u291()

                        if u301() then
                            task.wait(0.3)

                            if u302() then
                                u283 = false
                            end
                        end
                    end
                end
            end
        end)
    end
end
local function u305()
    u283 = false
end

task.spawn(function()
    while true do
        while true do
            task.wait(0.5)

            if not _Toggles.TeleportToggle.Value then
                break
            end

            u304()
        end

        u305()
    end
end)
_LocalPlayer6.CharacterAdded:Connect(function(p306)
    u149 = p306

    task.wait(0.2)

    u151 = p306:WaitForChild('HumanoidRootPart')
end)
task.spawn(function()
    while true do
        repeat
            task.wait(0.2)
        until u149 and not (u151 and u151.Parent)

        u151 = u149:FindFirstChild('HumanoidRootPart')
    end
end)
task.spawn(function()
    while true do
        repeat
            task.wait(0.1)
        until u151

        u151.CanCollide = false
    end
end)
task.spawn(function()
    while true do
        repeat
            task.wait(0.1)
        until u215

        local v307 = _Workspace:FindFirstChild(u214)

        if v307 and u151 then
            v307.CFrame = CFrame.new(u151.Position - Vector3.new(0, 2.2, 0))
        end
    end
end)
task.spawn(function()
    while true do
        repeat
            task.wait(2)
        until u215 and u149

        local _Humanoid6 = u149:FindFirstChildOfClass('Humanoid')

        if not _Humanoid6 or _Humanoid6.Health <= 0 then
            u278()
        end
    end
end)
task.spawn(function()
    while true do
        repeat
            task.wait(1)
        until u215 and not u267()

        u278()
    end
end)
task.spawn(function()
    while true do
        repeat
            task.wait(0.2)
        until _Toggles.TeleportToggle.Value and u162

        local _HumanoidRootPart7 = u162:FindFirstChild('HumanoidRootPart')

        if _HumanoidRootPart7 and (_HumanoidRootPart7.Position - u151.Position).Magnitude > 500 then
            u162 = u178(u151.Position)
        end
    end
end)
task.spawn(function()
    while true do
        repeat
            task.wait(0.25)
        until _Toggles.TeleportToggle.Value and u151

        if u162 and u162.Parent then
            local _Humanoid7 = u162:FindFirstChildOfClass('Humanoid')

            if _Humanoid7 and _Humanoid7.Health > 0 then
                local _HumanoidRootPart8 = u162:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart8 and (_HumanoidRootPart8.Position - u151.Position).Magnitude > 600 then
                    u162 = u178(u151.Position)
                end
            else
                local _HumanoidRootPart9 = u162:FindFirstChild('HumanoidRootPart')
                local v313

                if _HumanoidRootPart9 then
                    v313 = _HumanoidRootPart9.Position
                else
                    v313 = nil
                end

                u162 = u178(v313 or u151.Position)
            end
        else
            u162 = u178(u151.Position)
        end
    end
end)
task.spawn(function()
    while true do
        repeat
            task.wait(0.2)
        until _Toggles.TeleportToggle.Value

        if u162 then
            local _HumanoidRootPart10 = u162:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart10 and (_HumanoidRootPart10.Position - u151.Position).Magnitude > 150 then
                u162 = u178(u151.Position)
            end
        else
            u162 = u178(u151.Position)
        end
    end
end)
_Workspace.ChildRemoved:Connect(function(p315)
    if p315.Name == 'NPCs' then
        u162 = nil
    end
end)
_Workspace.ChildAdded:Connect(function(p316)
    if p316.Name == 'NPCs' then
        task.wait(1)

        u162 = u178(u151.Position)
    end
end)
task.spawn(function()
    while true do
        repeat
            task.wait(0.35)
        until _Toggles.TeleportToggle.Value and u162

        local _HumanoidRootPart11 = u162:FindFirstChild('HumanoidRootPart')

        if _HumanoidRootPart11 and (_HumanoidRootPart11.Position - u151.Position).Magnitude > 120 then
            u181(_HumanoidRootPart11.CFrame)
        end
    end
end)
task.spawn(function()
    while true do
        repeat
            task.wait(0.25)

            local v318 = u149 and u149:FindFirstChildOfClass('Humanoid')
        until v318

        if _Toggles.TeleportToggle.Value then
            v318.AutoRotate = false
        else
            v318.AutoRotate = true
        end
    end
end)
task.spawn(function()
    while true do
        repeat
            task.wait(0.1)
        until _Toggles.TeleportToggle.Value and u162

        local _HumanoidRootPart12 = u162:FindFirstChild('HumanoidRootPart')
        local _Humanoid8 = u149:FindFirstChildOfClass('Humanoid')

        if _HumanoidRootPart12 and _Humanoid8 then
            _Humanoid8.AutoRotate = false
            u151.CFrame = CFrame.lookAt(u151.Position, _HumanoidRootPart12.Position)
        end
    end
end)
task.spawn(function()
    while true do
        task.wait(0.5)
        pcall(function()
            _Workspace.Gravity = 196.2
        end)
    end
end)

local function u323()
    local _PlayerGui2 = _LocalPlayer6:FindFirstChild('PlayerGui')

    if _PlayerGui2 then
        local _TundraFrostOverlay = _PlayerGui2:FindFirstChild('TundraFrostOverlay')

        if _TundraFrostOverlay then
            return _TundraFrostOverlay:FindFirstChild('Tundra')
        else
            return nil
        end
    else
        return nil
    end
end
local function u327(p324)
    local _ImageTransparency = p324.ImageTransparency
    local v326 = _ImageTransparency < 0 and 0 or _ImageTransparency

    return (v326 > 1 and 1 or v326) * 100
end
local function u357()
    local _MAP2 = workspace:FindFirstChild('MAP')

    if not _MAP2 then
        return nil
    end

    local v329, v330, v331 = ipairs({
        'Room1',
    })
    local v332 = {}

    while true do
        local v333

        v331, v333 = v329(v330, v331)

        if v331 == nil then
            break
        end

        local v334 = _MAP2:FindFirstChild(v333)

        if v334 and v334:IsA('Model') then
            local _Campfire = v334:FindFirstChild('Campfire')

            if _Campfire then
                local v336 = _Campfire:FindFirstChild('Icosphere') or _Campfire.PrimaryPart

                if v336 then
                    local v337, v338, v339 = ipairs(_Workspace.NPCs:GetChildren())
                    local v340 = true

                    while true do
                        local v341

                        v339, v341 = v337(v338, v339)

                        if v339 == nil then
                            break
                        end

                        local _HumanoidRootPart13 = v341:FindFirstChild('HumanoidRootPart')
                        local _Humanoid9 = v341:FindFirstChildOfClass('Humanoid')

                        if _HumanoidRootPart13 and (_Humanoid9 and (_Humanoid9.Health > 0 and (_HumanoidRootPart13.Position - v336.Position).Magnitude <= 60)) then
                            v340 = false

                            break
                        end
                    end

                    if v340 then
                        return _Campfire, v333
                    end
                end
            end
        end

        table.insert(v332, v333)
    end

    local v344, v345, v346 = ipairs(_MAP2:GetChildren())

    while true do
        local v347

        v346, v347 = v344(v345, v346)

        if v346 == nil then
            return nil
        end
        if v347:IsA('Model') and (v347.Name:match('^Room') and not table.find(v332, v347.Name)) then
            local _Campfire2 = v347:FindFirstChild('Campfire')

            if _Campfire2 then
                local v349 = _Campfire2:FindFirstChild('Icosphere') or _Campfire2.PrimaryPart

                if v349 then
                    local v350, v351, v352 = ipairs(_Workspace.NPCs:GetChildren())
                    local v353 = true

                    while true do
                        local v354

                        v352, v354 = v350(v351, v352)

                        if v352 == nil then
                            break
                        end

                        local _HumanoidRootPart14 = v354:FindFirstChild('HumanoidRootPart')
                        local _Humanoid10 = v354:FindFirstChildOfClass('Humanoid')

                        if _HumanoidRootPart14 and (_Humanoid10 and (_Humanoid10.Health > 0 and (_HumanoidRootPart14.Position - v349.Position).Magnitude <= 60)) then
                            v353 = false

                            break
                        end
                    end

                    if v353 then
                        return _Campfire2, v347.Name
                    end
                end
            end
        end
    end
end
local function u363(p358)
    local _MAP3 = workspace:WaitForChild('MAP')
    local v360 = _MAP3:FindFirstChild(p358)

    if v360 then
        local _Campfire3 = v360:FindFirstChild('Campfire')

        if _Campfire3 then
            local _Icosphere = _Campfire3:FindFirstChild('Icosphere')

            if _Icosphere then
                pcall(function()
                    _MAP3:WaitForChild('LayerScripts'):WaitForChild('TundraFrost'):WaitForChild('Campfire'):InvokeServer(_Icosphere)
                end)
            end
        else
            return
        end
    else
        return
    end
end

local u364 = false
local u365 = false
local u366 = false
local u367 = false
local u368 = false

task.spawn(function()
    while true do
        repeat
            task.wait(0.15)
        until _Toggles.AutoCampfire.Value

        local v369 = u323()

        if not v369 then
            while _Toggles.AutoCampfire.Value and not u323() do
                task.wait(0.2)
            end

            v369 = u323()
        end
        if v369 then
            local v370 = u327(v369)

            if v370 > 60 then
                if v370 >= 99.9 then
                    if u365 then
                        _Toggles.TeleportToggle:SetValue(true)

                        u365 = false
                    end
                    if u366 then
                        _Toggles.SafePlaceToggle:SetValue(true)

                        u366 = false
                    end
                    if u367 then
                        _Toggles.AutoAttack:SetValue(true)

                        u367 = false
                    end
                    if u368 then
                        _AutoUseAttackSkill:SetValue(true)

                        u368 = false
                    end

                    u364 = false
                end
            else
                if _Toggles.TeleportToggle.Value then
                    u365 = true

                    _Toggles.TeleportToggle:SetValue(false)
                end
                if _Toggles.SafePlaceToggle.Value then
                    u366 = true

                    _Toggles.SafePlaceToggle:SetValue(false)
                end
                if _Toggles.AutoAttack.Value then
                    u367 = true

                    _Toggles.AutoAttack:SetValue(false)
                end
                if _AutoUseAttackSkill.Value then
                    u368 = true

                    _AutoUseAttackSkill:SetValue(false)
                end
                if not u364 then
                    local v371, v372 = u357()
                    local u373 = v371 and v371:FindFirstChild('Icosphere')

                    if u373 then
                        local v374 = 0
                        local v375 = 60

                        while(u151.Position - u373.Position).Magnitude > 7 do
                            pcall(function()
                                u151.CFrame = u373.CFrame + Vector3.new(0, 3, 0)
                            end)

                            v374 = v374 + 1

                            if v375 <= v374 then
                                break
                            end

                            task.wait(0.1)
                        end

                        local v376 = (u151.Position - u373.Position).Magnitude <= 12

                        if v376 then
                            u2:Notify({
                                Title = 'DupeSide',
                                Description = 'Auto Campfire Loading...',
                                Time = 4,
                            })
                        end

                        task.wait(5)
                        u363(v372)

                        u364 = true

                        if v376 then
                            u2:Notify({
                                Title = 'DupeSide',
                                Description = 'Campfire Loaded Successfully! ' .. v372,
                                Time = 4,
                            })
                        end

                        task.spawn(function()
                            while _Toggles.AutoCampfire.Value and u364 do
                                task.wait(0.2)

                                if u149:GetAttribute('CanSprint') ~= false then
                                    local v377, v378 = u357()
                                    local u379 = v377 and (v378 and v377:FindFirstChild('Icosphere'))

                                    if u379 then
                                        pcall(function()
                                            u151.CFrame = u379.CFrame + Vector3.new(0, 3, 0)
                                        end)
                                        task.wait(0.2)
                                        u363(v378)
                                    end
                                end

                                local v380 = u323()

                                if v380 and u327(v380) >= 100 then
                                    break
                                end
                            end
                        end)
                        task.spawn(function()
                            repeat
                                repeat
                                    if not (_Toggles.AutoCampfire.Value and u364) then
                                        return
                                    end

                                    task.wait(0.2)

                                    local v381, v382, v383 = ipairs(_Workspace.NPCs:GetChildren())
                                    local v384 = false

                                    while true do
                                        local v385

                                        v383, v385 = v381(v382, v383)

                                        if v383 == nil then
                                            break
                                        end

                                        local _HumanoidRootPart15 = v385:FindFirstChild('HumanoidRootPart')
                                        local _Humanoid11 = v385:FindFirstChildOfClass('Humanoid')

                                        if _HumanoidRootPart15 and (_Humanoid11 and (_Humanoid11.Health > 0 and (_HumanoidRootPart15.Position - u151.Position).Magnitude <= 50)) then
                                            v384 = true

                                            break
                                        end
                                    end
                                until v384

                                local v388, v389 = u357()
                                local u390 = v388 and (v389 and v388:FindFirstChild('Icosphere'))
                            until u390

                            local v391 = 0
                            local v392 = 60

                            task.wait(0.5)
                            u363(v389)

                            u364 = true

                            pcall(function()
                                u151.CFrame = u390.CFrame + Vector3.new(0, 3, 0)
                            end)

                            v391 = v391 + 1

                            if v392 <= v391 then
                                break
                            end

                            task.wait(0.1)

                            if _Toggles.AutoCampfire.Value and (u151.Position - u390.Position).Magnitude > 7 then
                            else
                            end
                        end)
                    end
                end
            end
        end
    end
end)

local _LocalPlayer7 = game:GetService('Players').LocalPlayer
local v394 = _LocalPlayer7
local _Potential = _LocalPlayer7.WaitForChild(v394, 'Remotes'):WaitForChild('Potential')
local _Potentials2 = workspace:WaitForChild('Potentials')
local u397 = 5
local u398 = 0.25
local u399 = 2
local u400 = {
    Legendary = Color3.fromRGB(189, 138, 19),
    Epic = Color3.fromRGB(132, 13, 79),
    Rare = Color3.fromRGB(35, 57, 134),
    Uncommon = Color3.fromRGB(24, 68, 34),
    Common = Color3.fromRGB(103, 103, 103),
}
local u401 = {
    Legendary = 5,
    Epic = 4,
    Rare = 3,
    Uncommon = 2,
    Common = 1,
}

local function u404(p402, p403)
    return ((p402.R - p403.R) ^ 2 + (p402.G - p403.G) ^ 2 + (p402.B - p403.B) ^ 2) ^ 0.5
end
local function u413(p405)
    local v406, v407, v408 = pairs(u400)
    local v409 = 1000000000
    local v410 = nil

    while true do
        local v411

        v408, v411 = v406(v407, v408)

        if v408 == nil then
            break
        end

        local v412 = u404(p405, v411)

        if v412 < v409 then
            v410 = v408
            v409 = v412
        end
    end

    if v409 <= 0.08 then
        return v410
    else
        return nil
    end
end
local function u419()
    local _Potentials3 = _LocalPlayer7.PlayerGui:FindFirstChild('Potentials')

    if _Potentials3 and _Potentials3:FindFirstChild('Potentials') then
        return _Potentials3.Potentials
    end

    local v415, v416, v417 = ipairs(_LocalPlayer7.PlayerGui:GetDescendants())

    while true do
        local v418

        v417, v418 = v415(v416, v417)

        if v417 == nil then
            break
        end
        if v418:FindFirstChild('1') and v418['1']:FindFirstChild('Base') then
            return v418
        end
    end

    return nil
end
local function u427()
    local v420 = u419()

    if not v420 then
        return nil
    end

    local v421 = -1
    local v422 = nil

    for v423 = 1, 3 do
        local v424 = v420:FindFirstChild(tostring(v423))

        if v424 then
            v424 = v424:FindFirstChild('Base')
        end
        if v424 then
            local v425 = u413(v424.ImageColor3 or v424.BackgroundColor3)

            if v425 then
                local v426 = u401[v425]

                if v421 < v426 then
                    v422 = v423
                    v421 = v426
                end
            end
        end
    end

    return v422
end
local function u434()
    local v428 = _Potentials2
    local v429, v430, v431 = pairs(v428:GetChildren())
    local v432 = {}

    while true do
        local v433

        v431, v433 = v429(v430, v431)

        if v431 == nil then
            break
        end
        if v433.Name:match('^Room%d+_%d+$') then
            table.insert(v432, v433)
        end
    end

    return v432
end

local u435 = {}

local function u439(p436)
    local _Name = p436.Name
    local v438 = u435[_Name]

    if not v438 then
        u435[_Name] = {
            firstFail = tick(),
            attempts = 1,
        }

        return false
    end

    v438.attempts = v438.attempts + 1

    if u397 > tick() - v438.firstFail then
        return false
    end

    warn('[AutoPotential] 5s:', _Name)
    p436:Destroy()

    u435[_Name] = nil

    return true
end

local u440 = {}

local function u443(p441)
    u440[p441] = (u440[p441] or 0) + 1

    if u399 > u440[p441] then
        return false
    end

    warn('[AutoPotential] Spam detectado \u{2192} Room destruida:', p441)

    local v442 = _Potentials2:FindFirstChild(p441)

    if v442 then
        v442:Destroy()
    end

    u440[p441] = 0

    return true
end
local function u445(p444)
    if p444 and p444:IsA('ProximityPrompt') then
        return pcall(function()
            fireproximityprompt(p444)
        end)
    else
        return false
    end
end

task.spawn(function()
    while true do
        repeat
            task.wait(u398)
        until u34

        local v446 = u434()

        if #v446 > 0 then
            local v447, v448, v449 = ipairs(v446)

            while true do
                local u450

                v449, u450 = v447(v448, v449)

                if v449 == nil then
                    break
                end

                pcall(function()
                    local _InteractPrompt = u450:FindFirstChild('InteractPrompt')

                    if _InteractPrompt then
                        if u445(_InteractPrompt) then
                            task.wait(0.25)

                            local v452 = u427()

                            if v452 then
                                if not u443(u450.Name) then
                                    print('[AutoPotential] Invoke:', u450.Name, 'Best:', v452)
                                    _Potential:InvokeServer(u450.Name, v452)

                                    u435[u450.Name] = nil
                                end
                            elseif not u439(u450) then
                            end
                        elseif not u439(u450) then
                        end
                    elseif not u439(u450) then
                    end
                end)
            end
        end
    end
end)
task.spawn(function()
    while task.wait(0.1) do
        if u141 then
            local u453 = {
                'WildCard',
                u142,
            }
            local _Potential2 = LocalPlayer:WaitForChild('Remotes'):WaitForChild('Potential')

            pcall(function()
                _Potential2:InvokeServer(unpack(u453))
            end)
        end
    end
end)

local _Players2 = game:GetService('Players')
local _LocalPlayer8 = _Players2.LocalPlayer
local v457 = _LocalPlayer8
local _RequestAction2 = _LocalPlayer8.WaitForChild(v457, 'Remotes'):WaitForChild('RequestAction')
local u459 = 0.15
local u460 = 0.5
local u461 = 0

local function u467()
    local _Characters = workspace:FindFirstChild('Characters')

    if _Characters then
        local v463 = _Characters:FindFirstChild(_LocalPlayer8.Name)

        if v463 then
            local _Equipped = v463:FindFirstChild('Equipped')

            if _Equipped then
                local _Weapon = _Equipped:FindFirstChild('Weapon')

                if _Weapon then
                    local _Weapon1Main = _Weapon:FindFirstChild('Weapon1Main')

                    if _Weapon1Main then
                        return _Weapon1Main:FindFirstChild('EquippedWeld')
                    else
                        return nil
                    end
                else
                    return nil
                end
            else
                return nil
            end
        else
            return nil
        end
    else
        return nil
    end
end
local function u469()
    local v468 = u467()

    if v468 then
        if v468.Enabled == false and u460 <= tick() - u461 then
            u461 = tick()

            _RequestAction2:InvokeServer('Equip', Enum.UserInputState.Begin)
        end
    elseif u460 <= tick() - u461 then
        u461 = tick()

        _RequestAction2:InvokeServer('Equip', Enum.UserInputState.Begin)
    end
end

task.spawn(function()
    while true do
        repeat
            task.wait(u459)
        until autoEquipSword

        pcall(u469)
    end
end)

local u470 = nil
local u471 = nil
local u472 = false
local u473 = CFrame.new()
local u474 = {
    W = false,
    A = false,
    S = false,
    D = false,
    Up = false,
    Down = false,
}
local _CurrentCamera = workspace.CurrentCamera

local function u478()
    local _BodyVelocity = Instance.new('BodyVelocity')

    _BodyVelocity.MaxForce = Vector3.new(100000, 100000, 100000)
    _BodyVelocity.Velocity = Vector3.new(0, 0, 0)
    _BodyVelocity.P = 1250

    local _BodyGyro = Instance.new('BodyGyro')

    _BodyGyro.MaxTorque = Vector3.new(100000, 100000, 100000)
    _BodyGyro.P = 10000

    return _BodyVelocity, _BodyGyro
end
local function u482(p479)
    if not (u470 and u471) then
        local v480, v481 = u478()

        u471 = v481
        u470 = v480
    end

    u470.Parent = p479
    u471.Parent = p479
end
local function u483()
    if u470 then
        u470.Parent = nil
    end
    if u471 then
        u471.Parent = nil
    end
end
local function u487()
    local _Character = _LocalPlayer8.Character

    if _Character then
        local _HumanoidRootPart16 = _Character:FindFirstChild('HumanoidRootPart')
        local _Humanoid12 = _Character:FindFirstChildOfClass('Humanoid')

        if _HumanoidRootPart16 and _Humanoid12 then
            return _Character, _HumanoidRootPart16, _Humanoid12
        end
    end
end
local function u490()
    local _, v488, u489 = u487()

    if v488 and u489 then
        u472 = true
        u473 = v488.CFrame - v488.CFrame.p

        u482(v488)

        u489.PlatformStand = false

        pcall(function()
            u489:ChangeState(Enum.HumanoidStateType.Freefall)
        end)
    end
end
local function u492()
    u472 = false

    u483()

    local _, _, u491 = u487()

    if u491 then
        pcall(function()
            u491:ChangeState(Enum.HumanoidStateType.Landed)
        end)
    end
end

local u493 = nil

local function u498()
    if not u493 then
        u493 = _RunService.Stepped:Connect(function()
            if game.Players.LocalPlayer.Character then
                local v494, v495, v496 = pairs(game.Players.LocalPlayer.Character:GetDescendants())

                while true do
                    local v497

                    v496, v497 = v494(v495, v496)

                    if v496 == nil then
                        break
                    end
                    if v497:IsA('BasePart') and v497.CanCollide then
                        v497.CanCollide = false
                    end
                end
            end
        end)
    end
end
local function u499()
    if u493 then
        u493:Disconnect()

        u493 = nil
    end
end

_UserInputService.InputBegan:Connect(function(p500, p501)
    if not p501 then
        if p500.UserInputType == Enum.UserInputType.Keyboard then
            local _KeyCode = p500.KeyCode

            if _KeyCode == Enum.KeyCode.W then
                u474.W = true
            end
            if _KeyCode == Enum.KeyCode.A then
                u474.A = true
            end
            if _KeyCode == Enum.KeyCode.S then
                u474.S = true
            end
            if _KeyCode == Enum.KeyCode.D then
                u474.D = true
            end
            if _KeyCode == Enum.KeyCode.Space then
                u474.Up = true
            end
            if _KeyCode == Enum.KeyCode.LeftControl or _KeyCode == Enum.KeyCode.RightControl then
                u474.Down = true
            end
        end
    end
end)
_UserInputService.InputEnded:Connect(function(p503, _)
    if p503.UserInputType == Enum.UserInputType.Keyboard then
        local _KeyCode2 = p503.KeyCode

        if _KeyCode2 == Enum.KeyCode.W then
            u474.W = false
        end
        if _KeyCode2 == Enum.KeyCode.A then
            u474.A = false
        end
        if _KeyCode2 == Enum.KeyCode.S then
            u474.S = false
        end
        if _KeyCode2 == Enum.KeyCode.D then
            u474.D = false
        end
        if _KeyCode2 == Enum.KeyCode.Space then
            u474.Up = false
        end
        if _KeyCode2 == Enum.KeyCode.LeftControl or _KeyCode2 == Enum.KeyCode.RightControl then
            u474.Down = false
        end
    end
end)
_RunService.RenderStepped:Connect(function(p505)
    _CurrentCamera = workspace.CurrentCamera or _CurrentCamera

    if _Toggles.FlyToggle and _Toggles.FlyToggle.Value then
        if not u472 then
            u490()
        end

        local _, v506 = u487()

        if v506 and u470 then
            local v507 = _Options.FlySpeed and _Options.FlySpeed.Value or (getgenv().FlySpeed or 20)
            local v508 = (u474.W and 1 or 0) - (u474.S and 1 or 0)
            local v509 = (u474.D and 1 or 0) - (u474.A and 1 or 0)
            local v510 = (u474.Up and 1 or 0) - (u474.Down and 1 or 0)
            local v511 = _CurrentCamera and _CurrentCamera.CFrame or v506.CFrame
            local _LookVector = v511.LookVector
            local _RightVector = v511.RightVector
            local v514 = _LookVector * v508 + _RightVector * v509 + Vector3.new(0, 1, 0) * v510

            if v514.Magnitude > 0 then
                v514 = v514.Unit
            end

            u470.Velocity = v514 * v507

            if u471 then
                u471.CFrame = CFrame.new(v506.Position) * (u473 or CFrame.new())
            end
        end
    elseif u472 then
        u492()
    end
    if _Toggles.SpeedActive and _Toggles.SpeedActive.Value then
        local v515 = _Options.SpeedValue and _Options.SpeedValue.Value or (getgenv().SpeedValue or 50)
        local _Character2 = _LocalPlayer8.Character

        if _Character2 and _Character2:FindFirstChild('HumanoidRootPart') then
            local _Humanoid13 = _Character2:FindFirstChildOfClass('Humanoid')

            if _Humanoid13 and _Humanoid13.MoveDirection.Magnitude > 0 then
                local _HumanoidRootPart17 = _Character2.HumanoidRootPart

                _HumanoidRootPart17.CFrame = _HumanoidRootPart17.CFrame + _Humanoid13.MoveDirection * (v515 * p505)
            end
        end
    end
    if _Toggles.NoclipToggle and _Toggles.NoclipToggle.Value then
        u498()
    else
        u499()
    end
end)

if _Options.FlyKeyPicker then
    _Options.FlyKeyPicker:OnClick(function()
        if _Toggles.FlyToggle then
            _Toggles.FlyToggle:SetValue(not _Toggles.FlyToggle.Value)
        end
    end)
end
if _Options.SpeedKeyPicker then
    _Options.SpeedKeyPicker:OnClick(function()
        if _Toggles.SpeedActive then
            _Toggles.SpeedActive:SetValue(not _Toggles.SpeedActive.Value)
        end
    end)
    task.spawn(function()
        while true do
            task.wait(0.08)

            local _SpeedKeyPicker = _Options.SpeedKeyPicker

            if _SpeedKeyPicker then
                _SpeedKeyPicker = _Options.SpeedKeyPicker:GetState()
            end
            if _SpeedKeyPicker and (_Toggles.SpeedActive and not _Toggles.SpeedActive.Value) then
                _Toggles.SpeedActive:SetValue(true)
            elseif not _SpeedKeyPicker and (_Toggles.SpeedActive and _Toggles.SpeedActive.Value) and not (_Options.SpeedKeyPicker and _Options.SpeedKeyPicker:GetState()) then
                _Toggles.SpeedActive:SetValue(false)
            end
            if u2.Unloaded then
                return
            end
        end
    end)
end
if _Options.NoclipKeyPicker then
    _Options.NoclipKeyPicker:OnClick(function()
        if _Toggles.NoclipToggle then
            _Toggles.NoclipToggle:SetValue(not _Toggles.NoclipToggle.Value)
        end
    end)
end

_UserInputService.InputBegan:Connect(function(p520, p521)
    if p521 then
        return
    elseif not (_UserInputService and _UserInputService:GetFocusedTextBox()) then
        if p520.UserInputType == Enum.UserInputType.Keyboard then
            local _EnumKeyCode = tostring(p520.KeyCode):gsub('Enum.KeyCode.', '')

            if _EnumKeyCode ~= u121 then
                if _EnumKeyCode ~= u122 then
                    if _EnumKeyCode == u123 then
                        print('[keybind] detected NoclipKey press:', _EnumKeyCode)

                        if _Toggles.NoclipToggle then
                            print('[keybind] toggling NoclipToggle (was)', _Toggles.NoclipToggle.Value)
                            _Toggles.NoclipToggle:SetValue(not _Toggles.NoclipToggle.Value)
                        end
                    end
                else
                    print('[keybind] detected SpeedKey press:', _EnumKeyCode)

                    if _Toggles.SpeedActive then
                        print('[keybind] toggling SpeedActive (was)', _Toggles.SpeedActive.Value)
                        _Toggles.SpeedActive:SetValue(not _Toggles.SpeedActive.Value)
                    end
                end
            else
                print('[keybind] detected FlyKey press:', _EnumKeyCode)

                if _Toggles.FlyToggle then
                    print('[keybind] toggling FlyToggle (was)', _Toggles.FlyToggle.Value)
                    _Toggles.FlyToggle:SetValue(not _Toggles.FlyToggle.Value)
                end
            end
        end
    end
end)

local function u526(p523)
    if p523 and not p523:FindFirstChild('SixSeven') then
        local _BillboardGui = Instance.new('BillboardGui')

        _BillboardGui.Name = 'SixSeven'
        _BillboardGui.Size = UDim2.new(0, 120, 0, 40)
        _BillboardGui.AlwaysOnTop = true
        _BillboardGui.StudsOffset = Vector3.new(0, 4, 0)
        _BillboardGui.Adornee = p523

        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.BackgroundTransparency = 1
        _TextLabel.Size = UDim2.new(1, 0, 1, 0)
        _TextLabel.Text = 'Boss Room\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}'
        _TextLabel.TextColor3 = Color3.fromRGB(255, 140, 0)
        _TextLabel.TextStrokeTransparency = 0.2
        _TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        _TextLabel.TextScaled = true
        _TextLabel.Font = Enum.Font.GothamBold
        _TextLabel.Parent = _BillboardGui
        _BillboardGui.Parent = p523
    end
end

task.spawn(function()
    while true do
        repeat
            task.wait(2)
        until _Toggles.BossRoomESP and _Toggles.BossRoomESP.Value

        local v527, v528, v529 = ipairs(workspace:GetDescendants())

        while true do
            local v530

            v529, v530 = v527(v528, v529)

            if v529 == nil then
                break
            end
            if v530.Name == 'BossDoor' and v530:IsA('BasePart') then
                u526(v530)
            end
        end
    end
end)

if _Toggles.TeleportToggle then
    _Toggles.TeleportToggle:OnChanged(function(p531)
        if not p531 then
            local u532 = u149

            if u532 then
                u532 = u149:FindFirstChildOfClass('Humanoid')
            end
            if u532 then
                u532.PlatformStand = false
                u532.AutoRotate = true

                pcall(function()
                    u532:ChangeState(Enum.HumanoidStateType.GettingUp)
                end)
            end
            if u151 then
                u151.Anchored = false
                u151.Velocity = Vector3.zero
                u151.AssemblyLinearVelocity = Vector3.zero
            end
        end
    end)
end

local v533, v534 = pcall(function()
    return loadstring(game:HttpGet('https://raw.githubusercontent.com/linemaster2/esp-library/main/library.lua'))()
end)
local v535, v536 = pcall(function()
    return loadstring(game:HttpGet('https://raw.githubusercontent.com/iusedoneyed-hub/example/refs/heads/main/npc_esp.lua'))()
end)
local _, _ = pcall(function()
    return loadstring(game:HttpGet('https://raw.githubusercontent.com/DerekLuaU/example/refs/heads/main/esp_items.lua'))()
end)
local _, u537 = pcall(function()
    return loadstring(game:HttpGet('https://raw.githubusercontent.com/DerekLuaU/example/refs/heads/main/esp_items.lua'))()
end)
local u538 = not v533 and {
    Enabled = false,
    ShowBox = false,
    ShowName = false,
    ShowHealth = false,
    ShowTracer = false,
    ShowDistance = false,
} or v534
local u539 = not v535 and {
    Enabled = false,
    ShowBox = false,
    ShowName = false,
    ShowHealthNumber = false,
    ShowTracer = false,
    ShowDistance = false,
} or v536
local u540 = {}
local u541 = {}
local u542 = {
    highlights = {},
    billboards = {},
}

local function u545(p543)
    if p543 and p543:FindFirstChild('HumanoidRootPart') then
        if not u540[p543] then
            local v544 = table.remove(u542.highlights) or Instance.new('Highlight')

            v544.Name = 'ESPHighlight'
            v544.Adornee = p543
            v544.FillTransparency = 0.7
            v544.OutlineTransparency = 0
            v544.FillColor = Color3.fromRGB(255, 255, 255)
            v544.Parent = p543
            u540[p543] = v544
        end
    else
        return
    end
end
local function u548(p546)
    local v547 = u540[p546]

    if v547 then
        if typeof(v547) == 'Instance' and v547.Parent then
            v547.Parent = nil

            table.insert(u542.highlights, v547)
        end

        u540[p546] = nil
    end
end
local function u553(p549)
    if u541[p549] then
        return
    else
        local v550 = p549:FindFirstChild('Head') or p549:FindFirstChildWhichIsA('BasePart')

        if v550 then
            local _BillboardGui2 = Instance.new('BillboardGui')

            _BillboardGui2.Adornee = v550
            _BillboardGui2.Size = UDim2.new(0, 120, 0, 40)
            _BillboardGui2.StudsOffset = Vector3.new(0, 2.5, 0)
            _BillboardGui2.AlwaysOnTop = true

            local _TextLabel2 = Instance.new('TextLabel')

            _TextLabel2.Size = UDim2.new(1, 0, 1, 0)
            _TextLabel2.BackgroundTransparency = 1
            _TextLabel2.Text = p549.Name
            _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextLabel2.TextStrokeTransparency = 0
            _TextLabel2.TextScaled = true
            _TextLabel2.Parent = _BillboardGui2
            _BillboardGui2.Parent = v550
            u541[p549] = _BillboardGui2
        end
    end
end
local function u555(p554)
    if u541[p554] then
        if typeof(u541[p554]) == 'Instance' and u541[p554].Parent then
            u541[p554]:Destroy()
        end

        u541[p554] = nil
    end
end

task.spawn(function()
    while true do
        task.wait(0.6)

        local v556 = _Options.ESPEnabled and _Options.ESPEnabled.Value or getgenv().ESPSettings.Enabled
        local v557 = _Options.ESPBox and _Options.ESPBox.Value or getgenv().ESPSettings.ShowBox
        local v558 = _Options.ESPName and _Options.ESPName.Value or getgenv().ESPSettings.ShowName

        if u538 then
            u538.Enabled = v556
            u538.ShowBox = v557
            u538.ShowName = v558
            u538.ShowHealth = _Options.ESPHealth and _Options.ESPHealth.Value or getgenv().ESPSettings.ShowHealth
            u538.ShowTracer = _Options.ESPTracer and _Options.ESPTracer.Value or getgenv().ESPSettings.ShowTracer
            u538.ShowDistance = _Options.ESPDistance and _Options.ESPDistance.Value or getgenv().ESPSettings.ShowDistance
        else
            local v559 = _Players2
            local v560, v561, v562 = pairs(v559:GetPlayers())

            while true do
                local v563

                v562, v563 = v560(v561, v562)

                if v562 == nil then
                    break
                end
                if v563 ~= _LocalPlayer8 and v563.Character and v563.Character:FindFirstChild('HumanoidRootPart') then
                    local _Character3 = v563.Character

                    if v556 and v557 then
                        u545(_Character3)
                    else
                        u548(_Character3)
                    end
                    if v556 and v558 then
                        u553(_Character3)
                    else
                        u555(_Character3)
                    end
                end
            end
        end
        if u539 then
            u539.Enabled = getgenv().NPCESPSettings.Enabled
            u539.ShowBox = getgenv().NPCESPSettings.ShowBox
            u539.ShowName = getgenv().NPCESPSettings.ShowName
            u539.ShowHealthNumber = getgenv().NPCESPSettings.ShowHealthNumber
            u539.ShowTracer = getgenv().NPCESPSettings.ShowTracer
            u539.ShowDistance = getgenv().NPCESPSettings.ShowDistance
        end
        if u537 then
            if type(u537.SetEnabled) == 'function' then
                pcall(function()
                    u537.SetEnabled(getgenv().ItemESPSettings.Enabled)
                end)
            end
            if type(u537.SetBoxEnabled) == 'function' then
                pcall(function()
                    u537.SetBoxEnabled(getgenv().ItemESPSettings.ShowBox)
                end)
            end
            if type(u537.SetNameEnabled) == 'function' then
                pcall(function()
                    u537.SetNameEnabled(getgenv().ItemESPSettings.ShowName)
                end)
            end
            if type(u537.SetDistanceEnabled) == 'function' then
                pcall(function()
                    u537.SetDistanceEnabled(getgenv().ItemESPSettings.ShowDistance)
                end)
            end
        end
    end
end)

local function u572(p565)
    local _LocalPlayer9 = game.Players.LocalPlayer

    if not (_LocalPlayer9.Character and _LocalPlayer9.Character:FindFirstChild('HumanoidRootPart')) then
        return false
    end

    local _HumanoidRootPart18 = _LocalPlayer9.Character.HumanoidRootPart
    local v568, v569, v570 = pairs(workspace.NPCs:GetChildren())

    while true do
        local v571

        v570, v571 = v568(v569, v570)

        if v570 == nil then
            break
        end
        if v571:IsA('Model') and (v571:FindFirstChild('HumanoidRootPart') and (v571.HumanoidRootPart.Position - _HumanoidRootPart18.Position).Magnitude <= p565) then
            return true
        end
    end

    return false
end
local function u575(p573)
    if p573 ~= '' then
        local v574 = {
            p573,
            Enum.UserInputState.Begin,
        }

        game:GetService('Players').LocalPlayer:WaitForChild('Remotes'):WaitForChild('RequestAction'):InvokeServer(unpack(v574))
        print('[DupeSide] Used skill:', p573)
    end
end

spawn(function()
    while true do
        while _AutoUseAttackSkill.Value do
            if u572(20) then
                u575(u53)
                task.wait(1)
                u575(u54)
                task.wait(1)
            else
                task.wait(0.5)
            end
        end

        task.wait(0.5)
    end
end)

local v576 = _NPCs
local _LocalPlayer10 = _Players2.LocalPlayer
local u578 = 0
local u579 = {
    'attack',
    'swing',
    'crit',
    'skill',
    'slash',
    'pierce',
    'impact',
    'arrow release',
    'hit',
    'kick',
    'stoneslashes',
    'projectile',
    'fireball',
    'iceblast',
    'shockwave',
    'charge',
    'meteor',
    'aoe',
    'fist',
    'FrozenCore',
    'Beam',
    'FrozenCoreBeam',
    'Explosion',
}

local function u586(p580)
    local v581 = p580:lower()
    local v582, v583, v584 = pairs(u579)

    while true do
        local v585

        v584, v585 = v582(v583, v584)

        if v584 == nil then
            break
        end
        if string.find(v581, v585) then
            return v585:upper()
        end
    end

    return nil
end
local function u588()
    local u587 = {
        'Parry',
        Enum.UserInputState.Begin,
    }

    if _LocalPlayer10 and (_LocalPlayer10:FindFirstChild('Remotes') and _LocalPlayer10.Remotes:FindFirstChild('RequestAction')) then
        pcall(function()
            _LocalPlayer10.Remotes.RequestAction:InvokeServer(unpack(u587))
        end)
    end
end
local function u599(p589, p590, p591)
    if _Toggles.AutoParryEnabled and _Toggles.AutoParryEnabled.Value then
        local _HumanoidRootPart19 = (_LocalPlayer10.Character or _LocalPlayer10.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
        local v593

        if p589:IsA('BasePart') then
            v593 = p589.Position
        elseif p589:IsA('Sound') and p589.Parent and p589.Parent:IsA('BasePart') then
            v593 = p589.Parent.Position
        else
            if not (p589:IsA('AnimationTrack') and p591:FindFirstChild('HumanoidRootPart')) then
                return
            end

            v593 = p591.HumanoidRootPart.Position
        end

        local v594 = _Options.ParryRange and _Options.ParryRange.Value or (getgenv().ParryRange or 30)
        local v595 = _Options.ParryCooldown and _Options.ParryCooldown.Value or (getgenv().ParryCooldown or 0.5)
        local v596 = _Options.ParryCritDelay and _Options.ParryCritDelay.Value or (getgenv().ParryCritDelay or 0.2)

        if (v593 - _HumanoidRootPart19.Position).Magnitude <= v594 then
            local v597 = tick()

            if v595 <= v597 - u578 then
                u578 = v597

                local v598 = p590 ~= 'CRIT' and 0 or v596

                task.delay(v598, u588)
            end
        end
    end
end
local function u613(p600)
    local _HumanoidRootPart20 = p600:FindFirstChild('HumanoidRootPart')

    if _HumanoidRootPart20 then
        local v602, v603, v604 = pairs(_HumanoidRootPart20:GetChildren())

        while true do
            local v605

            v604, v605 = v602(v603, v604)

            if v604 == nil then
                break
            end

            local v606 = u586(v605.Name)

            if v606 then
                u599(v605, v606, p600)
            end
        end

        _HumanoidRootPart20.ChildAdded:Connect(function(p607)
            local v608 = u586(p607.Name)

            if v608 then
                u599(p607, v608, p600)
            end
        end)

        local _Humanoid14 = p600:FindFirstChildOfClass('Humanoid')
        local v610 = _Humanoid14 and _Humanoid14:FindFirstChildOfClass('Animator')

        if v610 then
            v610.AnimationPlayed:Connect(function(p611)
                local v612 = u586(p611.Name)

                if v612 then
                    u599(p611, v612, p600)
                end
            end)
        end
    end
end

local v614, v615, v616 = pairs(v576:GetChildren())
local u617 = u499
local u618 = u555
local u619 = u541
local u620 = u548
local u621 = u540
local u622 = u471
local u623 = u470

while true do
    local v624

    v616, v624 = v614(v615, v616)

    if v616 == nil then
        break
    end
    if v624:IsA('Model') then
        u613(v624)
    end
end

v576.ChildAdded:Connect(function(p625)
    if p625:IsA('Model') then
        task.wait(0.2)
        u613(p625)
    end
end)
u2:OnUnload(function()
    local v626, v627, v628 = pairs(u621)

    while true do
        local v629

        v628, v629 = v626(v627, v628)

        if v628 == nil then
            break
        end

        u620(v628)
    end

    local v630, v631, v632 = pairs(u619)

    while true do
        local v633

        v632, v633 = v630(v631, v632)

        if v632 == nil then
            break
        end

        u618(v632)
    end

    restoreTouchInterests()
    u617()

    if u623 then
        u623:Destroy()
    end
    if u622 then
        u622:Destroy()
    end

    print('DupeSide merged UI unloaded.')
end)
u2:Notify({
    Title = 'DupeSide',
    Description = 'Succesfully loaded.',
    Time = 4,
})
task.delay(1, function()
    game:GetService('StarterGui'):SetCore('SendNotification', {
        Title = 'DupeSide Hub',
        Text = 'discord.gg/mcPTS824Fc',
        Duration = 6,
    })
end)
