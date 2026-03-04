
local _Players = game:GetService('Players')

_Players.LocalPlayer:WaitForChild('PlayerGui')

local v2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua'))()

v2.TransparencyValue = 0.2

v2:SetTheme('Dark')

local v3 = v2:CreateWindow({
    Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}Fight in a Supermarket!',
    Icon = 'megaphone',
    Author = 'Xscripts',
    Size = UDim2.fromOffset(580, 400),
    Theme = 'Dark',
    Acrylic = true,
})
local v4 = v3:Tab({
    Title = 'Main',
    Icon = 'dollar-sign',
    Opened = true,
})
local u5 = 1000000000
local u6 = false
local u7 = 1

local function u12()
    local v8, v9, v10 = pairs(workspace:GetDescendants())

    while true do
        local v11

        v10, v11 = v8(v9, v10)

        if v10 == nil then
            break
        end
        if v11:IsA('BasePart') and v11.Name == 'MoneyHitbox' then
            v11.Size = Vector3.new(u5, u5, u5)
        end
    end
end

v4:Input({
    Title = 'Loop Time (seconds)',
    Value = tostring(u7),
    Placeholder = 'Enter seconds...',
    Callback = function(p13)
        local v14 = tonumber(p13)

        if v14 and 0 < v14 then
            u7 = v14

            print('Loop time set to:', u7)
        else
            print('Invalid input! Enter a number > 0')
        end
    end,
})
v4:Button({
    Title = 'Get Cash',
    Icon = 'dollar-sign',
    Variant = 'Primary',
    Callback = function()
        u12()
        print('Get Cash button clicked!')
    end,
})
v4:Toggle({
    Title = 'Get Cash Loop',
    Icon = 'repeat',
    Value = false,
    Callback = function(p15)
        u6 = p15

        print('Get Cash Loop is now:', p15)
        spawn(function()
            while u6 do
                u12()
                task.wait(u7)
            end
        end)
    end,
})

local v16 = v3:Tab({
    Title = 'OP',
    Icon = 'shield',
    Opened = true,
})
local u17 = false
local u18 = nil
local u19 = nil
local u20 = nil

local function u22()
    local _Humanoid = _Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid')

    if _Humanoid and _Humanoid.RootPart then
        u18 = game:GetService('RunService').Heartbeat:Connect(function()
            if not u20 then
                u19 = _Humanoid.RootPart.CFrame
            end
        end)

        _Humanoid.RootPart:GetPropertyChangedSignal('CFrame'):Connect(function()
            if u17 then
                u20 = true
                _Humanoid.RootPart.CFrame = u19

                game:GetService('RunService').Heartbeat:Wait()

                u20 = false
            end
        end)
        _Humanoid.Died:Connect(function()
            if u18 then
                u18:Disconnect()
            end
        end)
    end
end
local function u23()
    if u18 then
        u18:Disconnect()

        u18 = nil
    end
end

_Players.LocalPlayer.CharacterAdded:Connect(function(p24)
    repeat
        task.wait()
    until p24:FindFirstChildOfClass('Humanoid')
    repeat
        task.wait()
    until p24:FindFirstChildOfClass('Humanoid').RootPart

    if u17 then
        u22()
    end
end)
_Players.LocalPlayer.CharacterRemoving:Connect(function()
    u23()
end)
v16:Toggle({
    Title = 'Desync',
    Icon = 'shuffle',
    Value = false,
    Callback = function(p25)
        u17 = p25

        if p25 then
            u22()
            print('Desync enabled')
        else
            u23()
            print('Desync disabled')
        end
    end,
})

local u26 = false

v16:Toggle({
    Title = 'Noclip',
    Icon = 'zap',
    Value = false,
    Callback = function(p27)
        u26 = p27

        print('Noclip toggled:', p27)
    end,
})
game:GetService('RunService').Stepped:Connect(function()
    if u26 and _Players.LocalPlayer.Character then
        local v28, v29, v30 = ipairs(_Players.LocalPlayer.Character:GetDescendants())

        while true do
            local v31

            v30, v31 = v28(v29, v30)

            if v30 == nil then
                break
            end
            if v31:IsA('BasePart') and v31.CanCollide then
                v31.CanCollide = false
            end
        end
    end
end)
