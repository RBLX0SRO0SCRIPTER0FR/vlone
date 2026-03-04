
local _HalloweenEvent = loadstring(game:HttpGet('https://sirius.menu/rayfield'))():CreateWindow({
    Name = '#BlackAir\u{ae} | Candy Farm',
    Icon = 'gem',
    LoadingTitle = '#BlackAirV4',
    LoadingSubtitle = 'by BlackAir Team',
    Theme = {
        TextColor = Color3.fromRGB(235, 235, 240),
        Background = Color3.fromRGB(15, 15, 18),
        Topbar = Color3.fromRGB(22, 22, 26),
        Shadow = Color3.fromRGB(8, 8, 10),
        NotificationBackground = Color3.fromRGB(26, 25, 28),
        NotificationActionsBackground = Color3.fromRGB(48, 45, 50),
        TabBackground = Color3.fromRGB(28, 27, 30),
        TabStroke = Color3.fromRGB(45, 40, 38),
        TabBackgroundSelected = Color3.fromRGB(55, 48, 40),
        TabTextColor = Color3.fromRGB(185, 180, 175),
        SelectedTabTextColor = Color3.fromRGB(255, 145, 55),
        ElementBackground = Color3.fromRGB(25, 24, 27),
        ElementBackgroundHover = Color3.fromRGB(35, 32, 36),
        SecondaryElementBackground = Color3.fromRGB(20, 19, 22),
        ElementStroke = Color3.fromRGB(45, 38, 35),
        SecondaryElementStroke = Color3.fromRGB(38, 34, 30),
        SliderBackground = Color3.fromRGB(90, 55, 25),
        SliderProgress = Color3.fromRGB(255, 145, 55),
        SliderStroke = Color3.fromRGB(255, 170, 70),
        ToggleBackground = Color3.fromRGB(22, 21, 24),
        ToggleEnabled = Color3.fromRGB(255, 130, 40),
        ToggleDisabled = Color3.fromRGB(75, 70, 68),
        ToggleEnabledStroke = Color3.fromRGB(255, 150, 60),
        ToggleDisabledStroke = Color3.fromRGB(95, 90, 88),
        ToggleEnabledOuterStroke = Color3.fromRGB(18, 16, 14),
        ToggleDisabledOuterStroke = Color3.fromRGB(35, 32, 30),
        DropdownSelected = Color3.fromRGB(40, 36, 30),
        DropdownUnselected = Color3.fromRGB(28, 26, 28),
        InputBackground = Color3.fromRGB(30, 28, 32),
        InputStroke = Color3.fromRGB(55, 50, 45),
        PlaceholderColor = Color3.fromRGB(135, 120, 105),
    },
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
        Enabled = false,
        FolderName = nil,
        FileName = 'Big Hub',
    },
    Discord = {
        Enabled = false,
        Invite = 'W5DujbSMN6',
        RememberJoins = false,
    },
    KeySystem = false,
    KeySettings = {
        Title = '#BlackAir\u{ae} Candy Farm | Key System',
        Subtitle = 'Key System',
        Note = 'To Get Your Key : discord.gg/W5DujbSMN6 | V4 |',
        FileName = 'i Love key',
        SaveKey = true,
        GrabKeyFromSite = false,
        Key = {
            'V4IsHERE',
        },
    },
}):CreateTab('Halloween Event', 'candy')

repeat
    task.wait()
until game:IsLoaded()

local _Players = game:GetService('Players')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _Workspace = game:GetService('Workspace')
local _LocalPlayer = _Players.LocalPlayer
local _dataRemoteEvent = _ReplicatedStorage:WaitForChild('BridgeNet2'):WaitForChild('dataRemoteEvent')
local u7 = Vector3.new(-1845.39, 44.85, -809.18)
local u8 = 0.15
local u9 = 0.15
local u10 = 0.4
local u11 = 5
local u12 = 0.03
local u13 = false

local function u15(p14)
    (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(p14)

    task.wait(u8)
end
local function u25()
    local _Map = _Workspace:FindFirstChild('Map')

    if not _Map then
        return {}
    end

    local _Haeuser = _Map:FindFirstChild('Haeuser')

    if not _Haeuser then
        return {}
    end

    local _Houses = _Haeuser:FindFirstChild('Houses')

    if not _Houses then
        return {}
    end

    local _AtomicObjects = _Houses:FindFirstChild('AtomicObjects')

    if not _AtomicObjects then
        return {}
    end

    local v20, v21, v22 = ipairs(_AtomicObjects:GetChildren())
    local v23 = {}

    while true do
        local v24

        v22, v24 = v20(v21, v22)

        if v22 == nil then
            break
        end
        if v24:IsA('Model') and v24.Name == 'Klingel' then
            table.insert(v23, v24)
        end
    end

    return v23
end
local function u36()
    local _Character = _LocalPlayer.Character

    if not _Character then
        return nil
    end

    local _HumanoidRootPart = _Character:FindFirstChild('HumanoidRootPart')

    if not _HumanoidRootPart then
        return nil
    end

    local _huge = math.huge
    local v29, v30, v31 = ipairs(u25())
    local v32 = nil

    while true do
        local v33

        v31, v33 = v29(v30, v31)

        if v31 == nil then
            break
        end

        local v34 = v33.PrimaryPart and v33.PrimaryPart.Position

        if not v34 then
            if v33:IsA('Model') then
                v34 = v33:GetPivot().Position or nil
            else
                v34 = nil
            end
        end
        if v34 then
            local _Magnitude = (_HumanoidRootPart.Position - v34).Magnitude

            if _Magnitude < _huge then
                v32 = v33
                _huge = _Magnitude
            end
        end
    end

    return v32
end
local function u39(p37)
    local u38 = {
        {
            {
                KevArgs = {
                    p37,
                    (CFrame.new(p37:GetPivot().Position)),
                },
            },
            '\u{fffd}',
        },
    }

    pcall(function()
        _dataRemoteEvent:FireServer(unpack(u38))
    end)
end
local function u42(p40)
    local u41 = (p40:FindFirstChild('Middle') or p40):FindFirstChild('Collect') or p40:FindFirstChild('Collect')

    if u41 and u41:IsA('ProximityPrompt') then
        pcall(function()
            u41.HoldDuration = 0
            u41.RequiresLineOfSight = false
            u41.MaxActivationDistance = 12
        end)

        for _ = 1, u11 do
            if not p40.Parent then
                return true
            end

            pcall(function()
                if fireproximityprompt then
                    fireproximityprompt(u41)
                else
                    u41:InputHoldBegin()
                    task.wait(0.02)
                    u41:InputHoldEnd()
                end
            end)
            task.wait(u12)

            if not p40.Parent then
                return true
            end
        end
    end

    return not p40.Parent
end
local function u49()
    local _Ignore = _Workspace:FindFirstChild('Ignore')

    if _Ignore then
        local v44, v45, v46 = ipairs(_Ignore:GetChildren())

        while true do
            local v47

            v46, v47 = v44(v45, v46)

            if v46 == nil then
                break
            end
            if v47:IsA('MeshPart') and v47.Name == 'BonBon' then
                local _Owner = v47:FindFirstChild('Owner')

                if _Owner and _Owner.Value == _LocalPlayer then
                    u42(v47)
                end
            end
        end
    end
end
local function u56()
    while u13 do
        print('[CandyFarm] Teleporting to start position...')
        u15(u7)

        local v50 = u36()

        if not v50 then
            warn('[CandyFarm] No valid doorbell found. Please report this issue.')

            break
        end

        local v51, v52, v53 = ipairs(u25())

        while true do
            local v54

            v53, v54 = v51(v52, v53)

            if v53 == nil then
                break
            end
            if v54.Name == 'RealKlingel' then
                v54.Name = 'Klingel'
            end
        end

        v50.Name = 'RealKlingel'

        print('[CandyFarm] Nearest doorbell detected:', v50.Name)

        local v55 = v50.PrimaryPart and v50.PrimaryPart.Position or v50:GetPivot().Position

        u15(v55 + (_LocalPlayer.Character.HumanoidRootPart.Position - v55).Unit * 5 + Vector3.new(0, 2, 0))
        print('[CandyFarm] Starting candy spawn loop for:', v50.Name)

        while u13 do
            u39(v50)
            task.wait(u10)
            u49()
            task.wait(u9)
        end
    end
end

_HalloweenEvent:CreateLabel('Make sure your Candy Bag is equipped.', 'info')
_HalloweenEvent:CreateLabel('Auto Candy Farm', 'info')
_HalloweenEvent:CreateToggle({
    Name = 'Auto Candy Farm',
    CurrentValue = false,
    Flag = 'CandyFarmToggle',
    Callback = function(p57)
        u13 = p57

        if u13 then
            print('[CandyFarm] Auto Candy Farm enabled.')
            task.spawn(u56)
        else
            print('[CandyFarm] Auto Candy Farm stopped.')
        end
    end,
})
loadstring(game:HttpGet('https://raw.githubusercontent.com/hassanxzayn-lua/Anti-afk/main/antiafkbyhassanxzyn'))()
