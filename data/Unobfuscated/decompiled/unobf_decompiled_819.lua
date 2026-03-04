
local u1 = loadstring(game:HttpGet('https://github.com/Footagesus/WindUI/releases/latest/download/main.lua'))()
local _TweenService = game:GetService('TweenService')
local _Players = game:GetService('Players')
local _Workspace = game:GetService('Workspace')

game:GetService('ReplicatedStorage')
game:GetService('RunService')
game:GetService('UserInputService')
game:GetService('Lighting')
game:GetService('ProximityPromptService')

local _SoundService = game:GetService('SoundService')
local _LocalPlayer = _Players.LocalPlayer
local v7 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local u8 = v7:FindFirstChildOfClass('Humanoid') or v7:WaitForChild('Humanoid')

_LocalPlayer.CharacterAdded:Connect(function(p9)
    u8 = p9:WaitForChild('Humanoid')
end)

local u10 = {
    delayBetweenTeleports = 0,
    hoverOffsetY = 2,
}
local u11 = false
local u12 = false
local u13 = nil
local _PlaceId = game.PlaceId
local u15 = _PlaceId == 97241995358432 and {
    'Barnyard Supercross',
    'Hillside Motocross',
    'Oasis Supercross',
} or (_PlaceId == 135155039067698 and {
    'Hybrid Trail',
    'Ramp Track',
    'Wilderness Track',
} or {
    'Unknown Map',
})

local function u17(p16)
    if p16 and p16 ~= '' then
        pcall(function()
            u1:Notify({
                Title = p16,
                Desc = '',
            })
        end)
    end
end
local function _()
    return _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
end

local v18 = u1:CreateWindow({
    Title = 'Devware',
    Author = 'by Devyzn',
    Folder = 'Devware',
    Size = UDim2.fromOffset(750, 540),
    MinSize = Vector2.new(750, 540),
    MaxSize = Vector2.new(1000, 700),
    Transparent = true,
    Theme = 'Dark',
    Resizable = true,
    SideBarWidth = 190,
    BackgroundImageTransparency = 0.35,
    HideSearchBar = false,
    ScrollBarEnabled = true,
    Config = {
        Draggable = true,
        Minimize = true,
        Resize = true,
        Shadow = true,
    },
    KeySystem = nil,
})

v18:SetToggleKey(Enum.KeyCode.Z)
pcall(function()
    local _Sound = Instance.new('Sound')

    _Sound.SoundId = 'rbxassetid://119843908965386'
    _Sound.Volume = 2
    _Sound.PlayOnRemove = true
    _Sound.Parent = _SoundService

    _Sound:Destroy()
end)
pcall(function()
    setclipboard('https://discord.gg/cuYwaQeHT5')
    u17('Discord invite copied')
end)

local function u22(p20)
    local _Part = Instance.new('Part')

    _Part.Anchored = true
    _Part.CanCollide = false
    _Part.Shape = Enum.PartType.Ball
    _Part.Material = Enum.Material.Neon
    _Part.Color = Color3.fromRGB(0, 255, 0)
    _Part.Size = Vector3.new(19, 16, 17)
    _Part.CFrame = p20
    _Part.Transparency = 1
    _Part.Parent = _Workspace

    _TweenService:Create(_Part, TweenInfo.new(0.4), {Transparency = 0.1}):Play()
    _TweenService:Create(_Part, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        Size = Vector3.new(21, 18, 19),
    }):Play()

    return _Part
end
local function u24(p23)
    if u13 then
        _TweenService:Create(u13, TweenInfo.new(0.3), {Transparency = 1}):Play()
        task.wait(0.3)

        if u13 and u13.Parent then
            u13:Destroy()
        end
    end

    u13 = u22(p23)
end
local function u25()
    if u13 and u13.Parent then
        u13:Destroy()
    end

    u13 = nil
end
local function u28()
    local v26 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()

    if v26 then
        v26 = v26:FindFirstChildOfClass('Humanoid')
    end
    if v26 then
        local _SeatPart = v26.SeatPart

        if _SeatPart and _SeatPart:IsDescendantOf(_Workspace:FindFirstChild('Vehicles') and _Workspace.Vehicles or _Workspace) then
            return _SeatPart:FindFirstAncestorOfClass('Model')
        else
            return nil
        end
    else
        return nil
    end
end
local function u36(p29)
    local u30 = u28()

    if not u30 then
        return false
    end
    if u30.PrimaryPart then
        u30:PivotTo(p29 + Vector3.new(0, u10.hoverOffsetY, 0))
    else
        local v31, v32, v33 = ipairs(u30:GetDescendants())
        local v34 = nil

        while true do
            local u35

            v33, u35 = v31(v32, v33)

            if v33 == nil then
                u35 = v34

                break
            end
            if u35:IsA('BasePart') then
                break
            end
        end

        if u35 then
            pcall(function()
                u30.PrimaryPart = u35
            end)

            if u30.PrimaryPart then
                u30:PivotTo(p29 + Vector3.new(0, u10.hoverOffsetY, 0))
            end
        end
    end

    return true
end
local function u38(p37)
    if _Workspace:FindFirstChild('GameplayAreas') then
        return _Workspace.GameplayAreas:FindFirstChild(p37)
    else
        return nil
    end
end
local function u54(p39)
    local v40 = u38(p39)

    if not v40 then
        return {}
    end

    local _Checkpoints = v40:FindFirstChild('Checkpoints')

    if not _Checkpoints then
        return {}
    end

    local v42, v43, v44 = ipairs(_Checkpoints:GetChildren())
    local v45 = {}

    while true do
        local v46

        v44, v46 = v42(v43, v44)

        if v44 == nil then
            break
        end
        if v46:IsA('BasePart') and v46.Name:match('^Checkpoint%d+') then
            table.insert(v45, {
                num = tonumber(v46.Name:match('%d+')) or 0,
                cf = v46.CFrame,
            })
        end
    end

    table.sort(v45, function(p47, p48)
        return p47.num < p48.num
    end)

    local v49, v50, v51 = ipairs(v45)
    local v52 = {}

    while true do
        local v53

        v51, v53 = v49(v50, v51)

        if v51 == nil then
            break
        end

        table.insert(v52, v53.cf)
    end

    return v52
end
local function u59(p55)
    local v56 = u38(p55)

    if not v56 then
        return nil, nil
    end

    local _QueueArea = v56:FindFirstChild('QueueArea')

    if not _QueueArea then
        return nil, nil
    end

    local v58 = _QueueArea.GetPivot and _QueueArea:GetPivot() or _QueueArea.CFrame

    if typeof(v58) ~= 'CFrame' or not v58 then
        v58 = CFrame.new(_QueueArea.Position)
    end

    return v58, v58 * CFrame.new(0, 0, -80)
end
local function u67(p60)
    local v61 = u38(p60)

    if not v61 then
        return 1
    end

    local _playersInQueue = v61:GetAttribute('playersInQueue')

    if typeof(_playersInQueue) == 'number' then
        return _playersInQueue
    end

    local _QueueArea2 = v61:FindFirstChild('QueueArea')

    if _QueueArea2 and _QueueArea2:FindFirstChild('EventGui') then
        local v65, v66 = pcall(function()
            local _Text = _QueueArea2.EventGui.ContentFrame.PlayersFrame.PlayersLabel.Text

            return tonumber(_Text:match('%d+'))
        end)

        if v65 and v66 then
            return v66
        end
    end

    return 1
end

local v68 = v18:Tab({
    Title = 'Runner',
    Icon = 'flag',
})
local v69 = v18:Tab({
    Title = 'Misc',
    Icon = 'settings',
})
local u70 = v68:Paragraph({
    Title = 'Status',
    Desc = 'Idle',
})

local function u72(p71)
    pcall(function()
        u70:SetDesc(p71)
    end)
end
local function u84(p73)
    local v74 = u38(p73)

    if not v74 then
        u72("Can't find race")

        return false
    end

    local _QueueArea3 = v74:FindFirstChild('QueueArea')

    if not _QueueArea3 then
        u72('No queue area for ' .. p73)

        return false
    end

    local v76 = _QueueArea3.GetPivot and _QueueArea3:GetPivot() or _QueueArea3.CFrame

    if typeof(v76) ~= 'CFrame' or not v76 then
        v76 = CFrame.new(_QueueArea3.Position)
    end

    local v77 = v76 * CFrame.new(0, 0, -80)
    local v78 = tonumber(v74:GetAttribute('startDelay')) or 15
    local v79 = 1
    local v80 = os.clock()

    u72('Queueing ' .. p73 .. ' (try ' .. v79 .. ')')
    u36(v76)
    task.wait(1)

    local v81 = 8

    while u11 and u12 do
        if v74:GetAttribute('managerState') == 'Racing' then
            u72('Race starting')

            return true
        end

        local v82 = os.clock() - v80
        local v83 = u67(p73)

        if v81 < v82 and (v78 + 5 < v82 or (v83 or 1) <= 1) then
            u72('No players joined, retrying queue')
            u36(v77)
            task.wait(3)

            v79 = v79 + 1

            u72('Re-entering queue (try ' .. v79 .. ')')
            u36(v76)

            v80 = os.clock()
        end

        task.wait(0.5)
    end

    u72('Queue stopped')

    return false
end

local v95 = (function()
    local v85, v86, v87 = ipairs(u15)
    local v88 = {}

    while true do
        local v89

        v87, v89 = v85(v86, v87)

        if v87 == nil then
            break
        end

        local v90 = u38(v89)
        local v91 = tonumber
        local v92

        if v90 then
            v92 = v90:GetAttribute('numberOfLaps')
        else
            v92 = v90
        end

        local v93 = v91(v92) or 1
        local v94 = tostring(v90 and v90:GetAttribute('winnerReward') or '?')

        table.insert(v88, string.format('%s  |  Reward: $%s  |  Laps: %s', v89, v94, v93))
    end

    return v88
end)()
local u96 = u15[1] or 'Unknown Race'

v68:Dropdown({
    Flag = 'SelectRace',
    Title = 'Select Race',
    Values = v95,
    Value = v95[1],
    Callback = function(p97)
        if type(p97) == 'table' then
            p97 = p97[1] or p97
        end

        local v98 = p97:match('^(.-)%s+|') or p97

        u96 = v98

        u17('Selected ' .. v98)
        u72('Selected ' .. v98)
    end,
})

local function u112(p99)
    if not (u12 and u11) then
        return false
    end

    local v100 = u54(p99)

    if #v100 == 0 then
        u72('No checkpoints')
        u17('No checkpoints for ' .. p99)

        return false
    end

    local v101 = u38(p99)
    local v102 = tonumber
    local v103

    if v101 then
        v103 = v101:GetAttribute('numberOfLaps')
    else
        v103 = v101
    end

    local v104 = v102(v103) or 1
    local v105 = tostring(v101 and (v101:GetAttribute('winnerReward') or '?') or '?')

    if v101 and v101:GetAttribute('managerState') == 'Racing' then
        u72('Race in progress, waiting')

        while u11 and (u12 and v101:GetAttribute('managerState') == 'Racing') do
            task.wait(1)
        end

        u72('Queueing next race')
    end
    if not u84(p99) then
        return false
    end

    for v106 = 3, 1, -1 do
        if not u12 then
            return false
        end

        u72('Starting in ' .. v106)
        task.wait(1)
    end

    u72('GO')
    task.wait(1)

    for v107 = 1, v104 do
        if not u12 then
            return false
        end

        u72('Lap ' .. v107 .. ' of ' .. v104)

        local v108, v109, v110 = ipairs(v100)

        while true do
            local v111

            v110, v111 = v108(v109, v110)

            if v110 == nil then
                break
            end
            if not u12 then
                return false
            end

            u24(v111)
            u36(v111)
            task.wait(u10.delayBetweenTeleports)
        end
    end

    u25()
    u72('Finished | +' .. v105)
    u17('Finished ' .. p99 .. ' | +' .. v105)
    task.wait(2)

    return true
end
local function u116(p113)
    local _, v114 = u59(p113)

    if v114 then
        u36(v114)
        u72('Auto Racer stopped (Safe Zone)')
    else
        local v115 = u54(p113)

        if #v115 <= 0 then
            u72('Auto Racer stopped')
        else
            u36(v115[1])
            u72('Auto Racer stopped (Start Pos)')
        end
    end
end

v68:Toggle({
    Flag = 'AutoRacerToggle',
    Title = 'Auto Racer',
    Desc = 'Loops race forever until turned off',
    Default = false,
    Callback = function(p117)
        u12 = p117

        if p117 then
            u11 = true

            u72('Auto Racer ON')
            u17('Auto Racer Enabled')
            task.spawn(function()
                while u12 do
                    if not u112(u96) then
                        if not u12 then
                            break
                        end

                        task.wait(2)
                    end

                    task.wait(1)
                end

                u25()

                u11 = false

                u116(u96)
                u72('Idle')
            end)
        else
            u11 = false

            u25()
            u116(u96)
            u17('Auto Racer Disabled')
        end
    end,
})
v69:Button({
    Title = 'Walk (Exit Vehicle)',
    Desc = 'Exit your bike',
    Callback = function()
        local _Character = _LocalPlayer.Character
        local v119 = _Character and _Character:FindFirstChildOfClass('Humanoid')

        if v119 then
            v119.Sit = false
        end

        u17('You are now walking')
    end,
})
v69:Button({
    Title = 'Remove Throttle Limiter',
    Desc = 'Sets your bike max speed to 1000',
    Callback = function()
        local _UserId = _LocalPlayer.UserId
        local v121 = false
        local _Vehicles = _Workspace:FindFirstChild('Vehicles')

        if _Vehicles then
            local v123, v124, v125 = ipairs(_Vehicles:GetChildren())

            while true do
                local v126

                v125, v126 = v123(v124, v125)

                if v125 == nil then
                    break
                end
                if v126:IsA('Model') and v126:GetAttribute('CurrentOccupantUserId') == _UserId then
                    local _Engine = v126:FindFirstChild('Engine')

                    if _Engine then
                        _Engine:SetAttribute('forwardMaxSpeed', 1000)
                        u17('Throttle unlocked on ' .. v126.Name)

                        v121 = true

                        break
                    end
                end
            end
        end
        if not v121 then
            u17("Couldn't find your bike")
        end
    end,
})
u17('Devware loaded (Press Z to toggle UI)')
u72('Idle')
