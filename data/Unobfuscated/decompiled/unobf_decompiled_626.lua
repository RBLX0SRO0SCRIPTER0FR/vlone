
local v1 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
local u2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
local v3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()
local v4 = v1:CreateWindow({
    Title = 'FoggyHub -> Blade Ball',
    SubTitle = 'by f0g0ty',
    TabWidth = 160,
    Size = UDim2.fromOffset(600, 500),
    Acrylic = false,
    Theme = 'Darker',
    MinimizeKey = Enum.KeyCode.Insert,
})
local v5 = {
    Main = v4:AddTab({
        Title = 'Main',
        Icon = 'home',
    }),
    Settings = v4:AddTab({
        Title = 'Settings',
        Icon = 'settings',
    }),
}
local v6 = u2

u2.SetLibrary(v6, v1)
v3:SetLibrary(v1)
v3:BuildInterfaceSection(v5.Settings)

local v7 = u2

u2.BuildConfigSection(v7, v5.Settings)
v4:SelectTab(1)

local _Players = game:GetService('Players')
local _VirtualInputManager = game:GetService('VirtualInputManager')
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _SoundService = game:GetService('SoundService')

game:GetService('TweenService')

local _VirtualUser = game:GetService('VirtualUser')
local _LocalPlayer = _Players.LocalPlayer
local _AutoParryToggle = v5.Main:AddSection('Auto Parry Controls'):AddToggle('AutoParryToggle', {
    Title = 'Auto Parry',
    Description = 'Automatically parries incoming balls',
    Default = false,
})
local _HitSoundToggle = v5.Main:AddSection('Hit Sound Controls'):AddToggle('HitSoundToggle', {
    Title = 'Hit Sound',
    Description = 'Plays a sound when parrying',
    Default = false,
})
local _SpamToggle = v5.Main:AddSection('Spam Controls'):AddToggle('SpamToggle', {
    Title = 'Spam',
    Description = 'Spams the parry key',
    Default = false,
})
local _ParryConfiguration = v5.Settings:AddSection('Parry Configuration')
local _HitSoundID = _ParryConfiguration:AddInput('HitSoundID', {
    Title = 'HitSound ID',
    Description = 'Sound ID for parry sound',
    Default = '97643101798871',
    Numeric = true,
    Callback = function(p19)
        u2:Save('HitSoundID', p19)
    end,
})
local _MinParryDist = _ParryConfiguration:AddInput('MinParryDist', {
    Title = 'Min Parry Distance',
    Description = 'Minimum distance for parry detection',
    Default = '2.5',
    Numeric = true,
    Callback = function(p21)
        u2:Save('MinParryDist', p21)
    end,
})
local _MaxParryDist = _ParryConfiguration:AddInput('MaxParryDist', {
    Title = 'Max Parry Distance',
    Description = 'Maximum distance for parry detection',
    Default = '110',
    Numeric = true,
    Callback = function(p23)
        u2:Save('MaxParryDist', p23)
    end,
})
local _CalculationMult = _ParryConfiguration:AddInput('CalculationMult', {
    Title = 'Calculation Multiplier',
    Description = 'Multiplier for speed-based distance calculation',
    Default = '0.2',
    Numeric = true,
    Callback = function(p25)
        u2:Save('CalculationMult', p25)
    end,
})
local _ConsiderSpeed = _ParryConfiguration:AddInput('ConsiderSpeed', {
    Title = 'Consider Speed',
    Description = 'Minimum speed threshold for balls',
    Default = '1',
    Numeric = true,
    Callback = function(p27)
        u2:Save('ConsiderSpeed', p27)
    end,
})
local _ParryCooldown = _ParryConfiguration:AddInput('ParryCooldown', {
    Title = 'Parry Cooldown',
    Description = 'Cooldown between parries',
    Default = '0',
    Numeric = true,
    Callback = function(p29)
        u2:Save('ParryCooldown', p29)
    end,
})
local _PredictionFactor = _ParryConfiguration:AddInput('PredictionFactor', {
    Title = 'Prediction Factor',
    Description = 'Factor for predicting ball position',
    Default = '0.02',
    Numeric = true,
    Callback = function(p31)
        u2:Save('PredictionFactor', p31)
    end,
})
local u33 = {
    MIN_PARRY_DISTANCE = tonumber(_MinParryDist.Value) or 2.5,
    MAX_PARRY_DISTANCE = tonumber(_MaxParryDist.Value) or 110,
    SPEED_MULTIPLIER = tonumber(_CalculationMult.Value) or 0.2,
    BASE_SPEED_THRESHOLD = tonumber(_ConsiderSpeed.Value) or 1,
    PARRY_COOLDOWN = tonumber(_ParryCooldown.Value) or 0,
    PARRY_KEY = 'F',
    RANDOM_MOUSE_CLICK_CHANCE = 0,
    PREDICTION_FACTOR = tonumber(_PredictionFactor.Value) or 0.02,
    BASE_PLAYBACK_SPEED = 1,
    MAX_PLAYBACK_SPEED = 2,
    SPEED_TO_PLAYBACK_SCALE = 0.001,
}

local function v34()
    u33.MIN_PARRY_DISTANCE = tonumber(_MinParryDist.Value) or u33.MIN_PARRY_DISTANCE
    u33.MAX_PARRY_DISTANCE = tonumber(_MaxParryDist.Value) or u33.MAX_PARRY_DISTANCE
    u33.SPEED_MULTIPLIER = tonumber(_CalculationMult.Value) or u33.SPEED_MULTIPLIER
    u33.BASE_SPEED_THRESHOLD = tonumber(_ConsiderSpeed.Value) or u33.BASE_SPEED_THRESHOLD
    u33.PARRY_COOLDOWN = tonumber(_ParryCooldown.Value) or u33.PARRY_COOLDOWN
    u33.PREDICTION_FACTOR = tonumber(_PredictionFactor.Value) or u33.PREDICTION_FACTOR

    print('Config updated:', u33)
end

_MinParryDist:OnChanged(v34)
_MaxParryDist:OnChanged(v34)
_CalculationMult:OnChanged(v34)
_ConsiderSpeed:OnChanged(v34)
_ParryCooldown:OnChanged(v34)
_PredictionFactor:OnChanged(v34)

local u35 = false
local u36 = 0
local u37 = {}
local u38 = false

local function u41(p39)
    if p39:IsA('BasePart') and p39:IsDescendantOf(workspace) then
        local _Magnitude = p39.Velocity.Magnitude

        if _Magnitude >= u33.BASE_SPEED_THRESHOLD then
            return p39, _Magnitude, p39.Position
        else
            return nil, nil, nil
        end
    else
        return nil, nil, nil
    end
end
local function u44(p42)
    local v43 = u33.MIN_PARRY_DISTANCE * (p42 * u33.SPEED_MULTIPLIER) + 2

    if v43 <= 20 then
        return 23
    elseif v43 <= 88 then
        return 2.5 * (p42 * u33.SPEED_MULTIPLIER) + 5
    else
        return math.min(90, v43)
    end
end
local function u46(p45, _)
    if p45 and p45:IsA('BasePart') then
        return p45.Position + p45.Velocity * u33.PREDICTION_FACTOR
    else
        return nil
    end
end
local function u49()
    if tick() - u36 >= u33.PARRY_COOLDOWN then
        u36 = tick()

        local v47 = _LocalPlayer.PlayerGui:FindFirstChild('Hotbar') and (_LocalPlayer.PlayerGui.Hotbar:FindFirstChild('Block') and _LocalPlayer.PlayerGui.Hotbar.Block:FindFirstChild('HotkeyFrame'))

        if v47 then
            v47 = _LocalPlayer.PlayerGui.Hotbar.Block.HotkeyFrame:FindFirstChildWhichIsA('TextLabel')
        end

        local v48 = v47 and v47.Text or u33.PARRY_KEY

        if math.random() >= u33.RANDOM_MOUSE_CLICK_CHANCE then
            _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode[v48], false, game)
            task.wait(0.01)
            _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode[v48], false, game)
        else
            _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 1)
            task.wait(0.01)
            _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 1)
        end
    end
end

_AutoParryToggle:OnChanged(function(p50)
    print('Auto Parry is now:', p50 and 'Enabled' or 'Disabled')
end)
_RunService.Heartbeat:Connect(function()
    if _AutoParryToggle.Value and (not u38 and _LocalPlayer.Character) and (_LocalPlayer.Character:FindFirstChild('HumanoidRootPart') and _LocalPlayer.Character:FindFirstChild('Highlight')) then
        u38 = true

        pcall(function()
            u37 = {}

            local v51, v52, v53 = pairs(workspace.Balls:GetChildren())

            while true do
                local v54

                v53, v54 = v51(v52, v53)

                if v53 == nil then
                    break
                end

                local v55, v56, v57 = u41(v54)

                if v55 and (v56 and v57) then
                    u37[v54] = {
                        speed = v56,
                        position = v57,
                    }
                end
            end

            local _huge = math.huge
            local v59, v60, v61 = pairs(u37)
            local v62 = nil
            local v63 = 0

            while true do
                local v64

                v61, v64 = v59(v60, v61)

                if v61 == nil then
                    break
                end

                local v65 = u46(v61, v64.speed)

                if v65 then
                    local _Magnitude2 = (_LocalPlayer.Character.HumanoidRootPart.Position - v65).Magnitude

                    if _Magnitude2 < _huge then
                        v63 = u44(v64.speed)
                        v62 = v61
                        _huge = _Magnitude2
                    end
                end
            end

            if v62 and _huge <= v63 then
                u35 = true

                u49()
            else
                u35 = false
            end
        end)

        u38 = false
    end
end)
_UserInputService.InputBegan:Connect(function(p67, p68)
    if not p68 then
        if p67.UserInputType == Enum.UserInputType.Keyboard then
            local v69 = _LocalPlayer.PlayerGui:FindFirstChild('Hotbar') and (_LocalPlayer.PlayerGui.Hotbar:FindFirstChild('Block') and _LocalPlayer.PlayerGui.Hotbar.Block:FindFirstChild('HotkeyFrame'))

            if v69 then
                v69 = _LocalPlayer.PlayerGui.Hotbar.Block.HotkeyFrame:FindFirstChildWhichIsA('TextLabel')
            end
            if v69 and v69.Text ~= u33.PARRY_KEY then
                u33.PARRY_KEY = v69.Text

                print('Updated parry key to:', u33.PARRY_KEY)
            end
        end
    end
end)

local _Sound = Instance.new('Sound')

_Sound.SoundId = 'rbxassetid://' .. (_HitSoundID.Value or '0')
_Sound.Volume = 1
_Sound.Parent = _SoundService

_HitSoundID:OnChanged(function(p71)
    if p71 and p71 ~= '' then
        if tonumber(p71) then
            _Sound.SoundId = 'rbxassetid://' .. p71

            print('Updated parry sound to: rbxassetid://' .. p71)
            u2:Save('HitSoundID', p71)
        else
            warn('Invalid sound ID entered: ' .. p71)
        end
    else
        warn('Sound ID is empty, keeping previous sound')
    end
end)

local function u74(p72)
    local v73 = u33.BASE_PLAYBACK_SPEED + p72 * u33.SPEED_TO_PLAYBACK_SCALE

    return math.clamp(v73, u33.BASE_PLAYBACK_SPEED, u33.MAX_PLAYBACK_SPEED)
end

_HitSoundToggle:OnChanged(function(p75)
    print('Parry Sound is now:', p75 and 'Enabled' or 'Disabled')
end)
_RunService.Heartbeat:Connect(function()
    if _HitSoundToggle.Value and _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
        u37 = {}

        local v76, v77, v78 = pairs(workspace.Balls:GetChildren())

        while true do
            local v79

            v78, v79 = v76(v77, v78)

            if v78 == nil then
                break
            end

            local v80, v81 = u41(v79)

            if v80 and v81 then
                u37[v79] = {
                    speed = v81,
                    position = v79.Position,
                }
            end
        end

        local _huge2 = math.huge
        local v83, v84, v85 = pairs(u37)
        local v86 = nil
        local v87 = 0
        local v88 = 0

        while true do
            local v89

            v85, v89 = v83(v84, v85)

            if v85 == nil then
                break
            end

            local _Magnitude3 = (_LocalPlayer.Character.HumanoidRootPart.Position - v89.position).Magnitude

            if _Magnitude3 < _huge2 then
                v87 = u44(v89.speed)
                v88 = v89.speed
                v86 = v85
                _huge2 = _Magnitude3
            end
        end

        if v86 and (_huge2 <= v87 and not _Sound.IsPlaying) then
            _Sound.PlaybackSpeed = u74(v88)

            _Sound:Play()
        end
    end
end)
_SpamToggle:OnChanged(function(p91)
    print('Spam is now:', p91 and 'Enabled' or 'Disabled')

    if p91 then
        local v92 = _LocalPlayer.PlayerGui:FindFirstChild('Hotbar') and (_LocalPlayer.PlayerGui.Hotbar:FindFirstChild('Block') and _LocalPlayer.PlayerGui.Hotbar.Block:FindFirstChild('HotkeyFrame'))

        if v92 then
            v92 = _LocalPlayer.PlayerGui.Hotbar.Block.HotkeyFrame:FindFirstChildWhichIsA('TextLabel')
        end

        local v93 = v92 and v92.Text or u33.PARRY_KEY

        while _SpamToggle.Value do
            _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode[v93], false, game)
            task.wait(1e-10)
        end
    end
end)
setclipboard(tostring('https://discord.gg/aSSsMuBbu7'))
_LocalPlayer.Idled:Connect(function()
    _VirtualUser:CaptureController()
    _VirtualUser:ClickButton2(Vector2.new())
    print('Anti AFK avoided kick')
end)
print('Anti AFK Loaded!')
loadstring(game:HttpGet('https://raw.githubusercontent.com/FOGOTY/FoggyHub-Premium/refs/heads/main/script'))()

local v94 = u2

u2.LoadAutoloadConfig(v94)
