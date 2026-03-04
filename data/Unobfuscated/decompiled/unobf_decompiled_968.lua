
if not game:IsLoaded() then
    game.Loaded:Wait()
end

local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer
local u3 = Vector3.new(0, 0, 0)

function Notify(p4, p5, p6)
    local _ScreenGui = Instance.new('ScreenGui')
    local _Frame = Instance.new('Frame', _ScreenGui)
    local _TextLabel = Instance.new('TextLabel', _Frame)
    local _TextLabel2 = Instance.new('TextLabel', _Frame)

    _ScreenGui.Name = 'NotificationOof'
    _ScreenGui.Parent = game.CoreGui
    _Frame.Name = 'MainFrame'
    _Frame.BackgroundColor3 = Color3.new(0.156863, 0.156863, 0.156863)
    _Frame.BorderSizePixel = 0
    _Frame.Position = UDim2.new(1, 5, 0, 50)
    _Frame.Size = UDim2.new(0, 330, 0, 100)
    _TextLabel.BackgroundColor3 = Color3.new(0, 0, 0)
    _TextLabel.BackgroundTransparency = 0.89999997615814
    _TextLabel.Size = UDim2.new(1, 0, 0, 30)
    _TextLabel.Font = Enum.Font.SourceSansSemibold
    _TextLabel.Text = p4
    _TextLabel.TextColor3 = Color3.new(255, 0, 255)
    _TextLabel.TextSize = 25
    _TextLabel2.BackgroundColor3 = Color3.new(0, 0, 0)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Position = UDim2.new(0, 0, 0, 30)
    _TextLabel2.Size = UDim2.new(1, 0, 1, -30)
    _TextLabel2.Font = Enum.Font.SourceSans
    _TextLabel2.Text = p5
    _TextLabel2.TextColor3 = Color3.new(255, 0, 255)
    _TextLabel2.TextSize = 15

    wait(0.1)
    _Frame:TweenPosition(UDim2.new(1, -330, 0, 50), 'Out', 'Sine', 0.5)
    wait(p6)
    _Frame:TweenPosition(UDim2.new(1, 5, 0, 50), 'Out', 'Sine', 0.5)
    wait(10)
    _ScreenGui:Destroy()
end

task.spawn(function()
    repeat
        task.wait()
    until game:IsLoaded()

    local _floor = math.floor
    local _cos = math.cos
    local _ = math.sin
    local _acos = math.acos
    local _pi = math.pi
    local v15 = 0
    local u16 = 200
    local v17 = {0.1, 1}
    local v18 = {
        -200,
        200,
    }

    while task.wait() and v15 <= gcinfo() do
        v15 = gcinfo()
    end

    task.wait(0.3)

    local u19 = gcinfo() + u16
    local u20 = 0

    local function u21()
        return _floor(u19 + (_acos(_cos(_pi * u20)) / _pi * (u16 * 2) + -u16))
    end

    hookfunction(getrenv().gcinfo, function()
        return u21()
    end)

    local u22 = nil

    u22 = hookfunction(getrenv().collectgarbage, function(_, ...)
        local v23 = nil
        local v24, _ = pcall(u22, v23, ...)

        if v24 and v23 == 'count' then
            return u21()
        else
            return u22(v23, ...)
        end
    end)

    game:GetService('RunService').Stepped:Connect(function()
        if _acos(_cos(_pi * u20)) / _pi * (u16 * 2) + -u16 <= _acos(_cos(_pi * u20 + 0.01)) / _pi * (u16 * 2) + -u16 then
            u20 = u20 + 0.01
        else
            u20 = u20 + 0.07
        end
    end)

    local v25 = next
    local v26 = v17
    local v27 = nil

    while true do
        local v28

        v27, v28 = v25(v17, v27)

        if v27 == nil then
            break
        end

        v26[v27] = v28 * 10000
    end

    local _ = math.random(v26[1], v26[2]) / 10000

    while wait(v26) do
        local _ = math.random(u16 + v18[1], u16 + v18[2])
        local _ = math.random(v26[1], v26[2]) / 10000
    end
end)
task.spawn(function()
    repeat
        task.wait()
    until game:IsLoaded()

    local v29 = cloneref(game:GetService('RunService'))
    local v30 = cloneref(game:GetService('Stats'))
    local u31 = v30:GetTotalMemoryUsageMb()
    local u32 = 0

    v29.Stepped:Connect(function()
        u32 = Random.new():NextNumber(-10, 10)
    end)

    local function u33()
        return u31 + u32
    end

    local u34 = nil

    u34 = hookmetamethod(game, '__namecall', function(p35, ...)
        local v36 = getnamecallmethod()

        if checkcaller() or (typeof(p35) ~= 'Instance' or v36 ~= 'GetTotalMemoryUsageMb' and v36 ~= 'getTotalMemoryUsageMb') or p35.ClassName ~= 'Stats' then
            return u34(p35, ...)
        else
            return u33()
        end
    end)

    hookfunction(v30.GetTotalMemoryUsageMb, function(p37)
        local _ = checkcaller() or (typeof(p37) ~= 'Instance' or p37.ClassName ~= 'Stats')
    end)
end)
task.spawn(function()
    repeat
        task.wait()
    until game:IsLoaded()

    local v38 = cloneref(game:GetService('RunService'))
    local v39 = cloneref(game:GetService('Stats'))
    local u40 = v39:GetMemoryUsageMbForTag(Enum.DeveloperMemoryTag.Gui)
    local u41 = 0

    v38.Stepped:Connect(function()
        u41 = Random.new():NextNumber(-0.1, 0.1)
    end)

    local function u42()
        return u40 + u41
    end

    local u43 = nil

    u43 = hookmetamethod(game, '__namecall', function(p44, ...)
        local v45 = getnamecallmethod()

        if checkcaller() or (typeof(p44) ~= 'Instance' or v45 ~= 'GetMemoryUsageMbForTag' and v45 ~= 'getMemoryUsageMbForTag') or p44.ClassName ~= 'Stats' then
            return u43(p44, ...)
        else
            return u42()
        end
    end)

    hookfunction(v39.GetMemoryUsageMbForTag, function(p46)
        local _ = checkcaller() or (typeof(p46) ~= 'Instance' or p46.ClassName ~= 'Stats')
    end)
end)

local v47 = cloneref(game:GetService('ContentProvider'))
local u48 = cloneref(game:GetService('CoreGui'))
local u49 = nil
local u50 = nil
local u51 = {}

game:GetService('ContentProvider'):PreloadAsync({u48}, function(p52)
    if not p52:find('rbxassetid://') then
        table.insert(u51, p52)
    end
end)

local v53, v54, v55 = pairs(game:GetDescendants())
local u56 = u51
local u57 = {}

while true do
    local v58, v59 = v53(v54, v55)

    if v58 == nil then
        break
    end

    v55 = v58

    if v59:IsA('ImageLabel') and not (v59.Image:find('rbxassetid://') and v59:IsDescendantOf(u48)) then
        table.insert(u57, v59.Image)
    end
end

function randomizeTable(p60)
    local v61 = #p60

    while v61 > 0 do
        local v62 = math.random(v61)
        local v63 = p60[v62]

        p60[v62] = p60[v61]
        p60[v61] = v63
        v61 = v61 - 1
    end

    return p60
end

local u64 = nil

u64 = hookmetamethod(game, '__namecall', function(p65, p66, ...)
    local v67 = getnamecallmethod()

    if not checkcaller() and (v67 == 'preloadAsync' or v67 == 'PreloadAsync') and (p66 and (p66[1] and (p65.ClassName == 'ContentProvider' and (p66 ~= nil and (typeof(p66[1]) == 'Instance' and (table.find(p66, u48) or table.find(p66, game))))))) then
        if p66[1] == u48 then
            u49 = randomizeTable(u56)

            return u64(p65, u49, ...)
        end
        if p66[1] == game then
            u50 = randomizeTable(u57)

            return u64(p65, u50, ...)
        end
    end

    return u64(p65, p66, ...)
end)

local u68 = nil

u68 = hookfunction(v47.PreloadAsync, function(p69, p70, p71)
    if not checkcaller() and (typeof(p69) == 'Instance' and (tostring(p69) == 'ContentProvider' and (typeof(p70) == 'table' and (table.find(p70, u48) or table.find(p70, game))))) and not (table.find(p70, true) or table.find(p70, false)) then
        if p70[1] == u48 then
            u49 = randomizeTable(u56)

            return u68(p69, u49, p71)
        end
        if p70[1] == game then
            u50 = randomizeTable(u57)

            return u68(p69, u50, p71)
        end
    end

    return u68(p69, p70, p71)
end)

local _IsDescendantOf = game.IsDescendantOf
local u73 = nil

u73 = hookmetamethod(game, '__namecall', function(p74, ...)
    local v75 = getnamecallmethod()

    if not checkcaller() and (typeof(p74) == 'Instance' and (v75 == 'GetFocusedTextBox' and p74.ClassName == 'UserInputService')) then
        local u76 = u73(p74, ...)

        if u76 and typeof(u76) == 'Instance' then
            local _, v77 = pcall(function()
                _IsDescendantOf(u76, Bypassed_Dex)
            end)

            if v77 and v77:match('The current identity') then
                return nil
            end
        end
    end

    return u73(p74, ...)
end)

local u78 = {}
local u79 = nil

u79 = hookfunction(getrenv().newproxy, function(...)
    local v80 = u79(...)

    table.insert(u78, v80)

    return v80
end)

cloneref(game:GetService('RunService')).Stepped:Connect(function()
    local v81, v82, v83 = pairs(u78)

    while true do
        local v84

        v83, v84 = v81(v82, v83)

        if v83 == nil then
            break
        end

        local _ = not (v84 == nil)
    end
end)
_Players.PlayerRemoving:Connect(function(p85)
    if p85 == _Players.LocalPlayer then
        game:Shutdown()
    end
end)
game:GetService('RunService').Heartbeat:Connect(function()
    if _LocalPlayer and _LocalPlayer.Character then
        _LocalPlayer.Character:SetPrimaryPartCFrame(CFrame.new(u3))
    end
end)

local _LocalPlayer2 = game:GetService('Players').LocalPlayer
local u87 = nil
local u88 = nil
local u89 = nil

local function u90()
    u89 = game:GetService('RunService').Heartbeat:Connect(function()
        if not u88 then
            u87 = _LocalPlayer2.Character:FindFirstChildOfClass('Humanoid').RootPart.CFrame
        end
    end)

    _LocalPlayer2.Character:FindFirstChildOfClass('Humanoid').RootPart:GetPropertyChangedSignal('CFrame'):Connect(function()
        u88 = true
        _LocalPlayer2.Character:FindFirstChildOfClass('Humanoid').RootPart.CFrame = u87

        game:GetService('RunService').Heartbeat:Wait()

        u88 = false
    end)
    _LocalPlayer2.Character:FindFirstChildOfClass('Humanoid').Died:Connect(function()
        u89:Disconnect()
    end)
end

_LocalPlayer2.CharacterAdded:Connect(function(p91)
    repeat
        game:GetService('RunService').Heartbeat:Wait()
    until p91:FindFirstChildOfClass('Humanoid')
    repeat
        game:GetService('RunService').Heartbeat:Wait()
    until p91:FindFirstChildOfClass('Humanoid').RootPart

    u90()
end)
_LocalPlayer2.CharacterRemoving:Connect(function()
    u89:Disconnect()
end)
u90()
assert(getrawmetatable)

grm = getrawmetatable(game)

setreadonly(grm, false)

old = grm.__namecall
grm.__namecall = newcclosure(function(p92, ...)
    local v93 = {...}

    if tostring(v93[1]) ~= 'Walkspeed' then
        if tostring(v93[1]) ~= 'Velocity' then
            if tostring(v93[1]) ~= 'Gravity' then
                if tostring(v93[1]) ~= 'Ban' then
                    if tostring(v93[1]) ~= 'GetService' then
                        if tostring(v93[1]) ~= 'UserId' then
                            if tostring(v93[1]) ~= 'Name' then
                                if tostring(v93[1]) ~= 'Kick' then
                                    if tostring(v93[1]) ~= 'Handle' then
                                        if tostring(v93[1]) ~= 'Jumppower' then
                                            if tostring(v93[1]) ~= 'Health' then
                                                return old(p92, ...)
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
    else
        return
    end
end)

local _LocalPlayer3 = game:GetService('Players').LocalPlayer
local u95 = nil

u95 = hookmetamethod(game, '__index', function(p96, p97)
    if checkcaller() or (p97 ~= 'PlatformStand' or (p96.ClassName ~= 'Humanoid' or (not p96.Parent or (not _LocalPlayer3.Character or p96.Parent ~= _LocalPlayer3.Character)))) then
        return u95(p96, p97)
    else
        return false
    end
end)

game.DescendantAdded:Connect(function(p98)
    if p98.ClassName:find('Body') and (_LocalPlayer3.Character and p98:IsDescendantOf(_LocalPlayer3.Character)) then
        local u99 = nil
        local u100 = nil

        u99 = hookmetamethod(p98, '__index', newcclosure(function(p101, ...)
            if checkcaller() or p101 ~= p98 then
                return u99(p101, ...)
            end

            local v102, _ = pcall(u99, p101, ...)

            if not v102 then
                local _ = error
            end
        end))
        u100 = hookmetamethod(p98, '__namecall', newcclosure(function(p103, ...)
            if checkcaller() or p103 ~= p98 then
                return u100(p103, ...)
            end

            local v104, _ = pcall(u100, p103, ...)

            if not v104 then
                local _ = error
            end
        end))
    end
end)

while true do
    game.Players.LocalPlayer.Character.Torso.Anchored = false

    wait(0.1)
end
