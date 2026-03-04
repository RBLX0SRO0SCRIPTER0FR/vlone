
local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/GamingScripter/Kavo-Ui/main/Darkrai%20Ui', true))()
local v2 = u1
local v3 = u1.Window(v2, 'Corolla Hub ', '', '', Enum.KeyCode.RightControl)

Tab1 = v3:Tab('Main')

Tab1:Seperator('Menu')

autoParryOn = false

function toggleAutoParry()
    if autoParryOn then
        autoParryOn = false

        print('Auto Parry Off')
    else
        autoParryOn = true

        loadstring(game:HttpGet('https://pastebin.com/raw/CsQuDFs1', true))()
        print('Auto Parry On')
    end
end

Tab1:Toggle('Auto Parry', false, toggleAutoParry)

autoClashOn = false

function toggleAutoClash()
    if autoClashOn then
        autoClashOn = false

        print('Auto Clash Off')
    else
        autoClashOn = true

        loadstring(game:HttpGet('https://pastebin.com/raw/t2391h1A', true))()
        print('Auto Clash On')
    end
end

Tab1:Toggle('Auto Clash', false, toggleAutoClash)

ViewPartOn = false

function toggleViewPart()
    if ViewPartOn then
        ViewPartOn = false

        print('View Part Off')
    else
        ViewPartOn = true

        loadstring(game:HttpGet('https://paste.gg/p/anonymous/58e95e224b32415396ea23c70a89c719/files/603fbac8a29e4ce19e0f38f5e356ec99/raw', true))()
        print('View Part On')
    end
end

Tab1:Toggle('View Part', false, toggleViewPart)

local u4 = false

Tab1:Toggle('Auto Collect Socks (NOT WORKING)', false, function()
    u4 = not u4

    if u4 then
        local v5 = loadstring(game:HttpGet('https://pastebin.com/raw/njBrTKjC', true))

        while true do
            wait(0.0001)

            if not u4 then
                break
            end

            v5()
        end

        print('Auto Collect Socks Off')
    else
        print('Auto Collect Socks On')
    end
end)
Tab1:Button('Remove Lag', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/CHndETNc', true))()
    print('Remove Lag ON')
end)
Tab1:Button('Super Remove Lag', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/UasL4LwW', true))()
    print('Super Remove Lag ON')
end)

Tab2 = v3:Tab('Anti Ability')

Tab2:Seperator('Anti Abilidade')
Tab2:Toggle('Anti Deflect/Rapture', false, function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Hosvile/Refinement/main/M%3ABlade%20Ball%20Mechanism', true))()
    print('Anti Deflect/Rapture On')
end)
Tab2:Toggle('Anti Telekinesis', false, function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Hosvile/Refinement/main/M%3ABlade%20Ball%20Mechanism', true))()
    print('Anti Telekinesis')
end)

Tab3 = v3:Tab('Shop')

Tab3:Seperator('Loja')
Tab3:Button('Open Normal Sword Box', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/65YQumBW', true))()
    print('Normal Sword Box Has Been Opened')
end)
Tab3:Button('Open Normal Explosion Box', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/Pzc2ZbD3', true))()
    print('Normal Explosion Box Has Been Opened')
end)
Tab3:Button('Spin Wheel', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/8CeKD1wD', true))()
    print('Spinning Wheel')
end)
Tab3:Toggle('Collect PlayTime Rewards', false, function()
    u4 = not u4

    if u4 then
        local v6 = loadstring(game:HttpGet('https://pastebin.com/raw/PvSsfyj3', true))

        while true do
            wait(0.0001)

            if not u4 then
                break
            end

            v6()
        end

        print('Auto Collect PL Rewards Off')
    else
        print('Auto Collect PL Rewards On')
    end
end)
Tab3:Toggle('Auto Open Normal Sword Box', false, function()
    u4 = not u4

    if u4 then
        local v7 = loadstring(game:HttpGet('https://pastebin.com/raw/x941EUUg', true))

        while true do
            wait(0.0001)

            if not u4 then
                break
            end

            v7()
        end

        print('Auto Sword Box Off')
    else
        print('Auto Sword Box On')
    end
end)
Tab3:Toggle('Auto Open Normal Explosion Box', false, function()
    u4 = not u4

    if u4 then
        local v8 = loadstring(game:HttpGet('https://pastebin.com/raw/0Ca8JGeQ', true))

        while true do
            wait(0.0001)

            if not u4 then
                break
            end

            v8()
        end

        print('Auto Explosion Box Off')
    else
        print('Auto Explosion Box On')
    end
end)
Tab3:Toggle('Auto Spin Wheel', false, function()
    u4 = not u4

    if u4 then
        local v9 = loadstring(game:HttpGet('https://pastebin.com/raw/Rr85JFp3', true))

        while true do
            wait(0.0001)

            if not u4 then
                break
            end

            v9()
        end

        print('Auto Spin Wheel Off')
    else
        print('Auto Spin Wheel On')
    end
end)

Tab4 = v3:Tab('+Scripts')

Tab4:Seperator('More Scripts')
Tab4:Button('Bedol Hub', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/3345-c-a-t-s-u-s/-beta-/main/AutoParry.lua', true))()
    print('Bedol Hub Executed')
end)
Tab4:Button('RedZHub', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/REDzHUB/BladeBall/main/redz9999', true))()
    print('RedZHub Executed')
end)
Tab4:Button('FFJ Script', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/FFJ1/Roblox-Exploits/main/scripts/autoparry.lua', true))()
    print('FFJ Executed')
end)
Tab4:Button('Sirius Hub', function()
    loadstring(game:HttpGet('https://sirius.menu/script', true))()
    print('Sirius Hub Executed')
end)

Tab5 = v3:Tab('Credits')

Tab5:Seperator('discord.gg/spf8NmD5Sh')
Tab5:Button('Creator/Owner: ViniZz7', function()
    print('CREATOR/OWNER IS VINIZZ7')
end)
Tab5:Button('Youtube: Corolla Hub', function()
    print('YOUTUBE: COROLLA HUB')
end)
Tab5:Button('TikTok: Corolla.Hub', function()
    print('TIKTOK: COROLLA.HUB')
end)

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'ScreenGui'
_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ScreenGui.ResetOnSpawn = false

local _TextButton = Instance.new('TextButton')

_TextButton.Name = 'Toggle'
_TextButton.Parent = _ScreenGui
_TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.Position = UDim2.new(0, 0, 0.454706937, 0)
_TextButton.Size = UDim2.new(0, 90, 0, 38)
_TextButton.Font = Enum.Font.SourceSans
_TextButton.Text = 'Corolla'
_TextButton.TextColor3 = Color3.fromRGB(248, 248, 248)
_TextButton.TextSize = 28
_TextButton.Draggable = true

_TextButton.MouseButton1Click:connect(function()
    u1:ToggleUi()
end)

local _UICorner = Instance.new('UICorner')

_UICorner.Name = 'Corner'
_UICorner.Parent = _TextButton
