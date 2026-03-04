
task.spawn(function()
    hookfunction(print, function(p1)
        if string.find(p1:lower(), 'http') then
            while true do end
        else
            return
        end
    end)
    hookfunction(warn, function(p2)
        if string.find(p2:lower(), 'http') then
            while true do end
        else
            return
        end
    end)
    hookfunction(error, function(p3)
        if string.find(p3:lower(), 'http') then
            while true do end
        else
            return
        end
    end)
    hookfunction(writefile, function(p4, p5)
        if string.find(p5:lower(), 'http') or (string.find(p5:lower(), '//') or string.find(p5:lower(), 'https://discord.com/api/webhooks/')) then
            while true do end
        else
            return originalWrite(p4, p5)
        end
    end)
    hookfunction(appendfile, function(p6, p7)
        if string.find(p7:lower(), 'http') or (string.find(p7:lower(), '//') or string.find(p7:lower(), 'https://discord.com/api/webhooks/')) then
            while true do end
        else
            return originalAppend(p6, p7)
        end
    end)
    game.DescendantAdded:Connect(function(p8)
        if p8 and (p8:IsA('TextLabel') or (p8:IsA('TextButton') or p8:IsA('Message'))) and string.find(p8.Text:lower(), 'http') then
            while true do end
        else
            return
        end
    end)

    getgenv().rconsoletitle = nil
    getgenv().rconsoleprint = nil
    getgenv().rconsolewarn = nil
    getgenv().rconsoleinfo = nil
    getgenv().rconsolerr = nil
    getgenv().clonefunction = function()
        while true do end
    end

    game.CoreGui.ChildAdded:Connect(function(p9)
        if p9.Name:lower() == 'devconsolemaster' then
            while true do end
        else
            p9:Destroy()

            return
        end
    end)

    local u10 = nil

    u10 = hookmetamethod(game, '__namecall', newcclosure(function(p11, ...)
        local v12 = getnamecallmethod():lower()

        if v12 == 'rconsoleprint' or (v12 == 'rconsoleinfo' or (v12 == 'rconsolewarn' or v12 == 'rconsolerr')) then
            while true do end
        else
            return u10(p11, ...)
        end
    end))
end)

local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _TextLabel = Instance.new('TextLabel')

_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ScreenGui.ResetOnSpawn = false
_Frame.Size = UDim2.new(0, 200, 0, 50)
_Frame.Position = UDim2.new(0.5, -100, 0.5, -25)
_Frame.Draggable = true
_Frame.Active = true
_Frame.Parent = _ScreenGui
_TextLabel.Size = UDim2.new(1, 0, 1, 0)
_TextLabel.Text = 'Kills: 0'
_TextLabel.Parent = _Frame

local function v16()
    _TextLabel.Text = 'Kills: ' .. game.Players.LocalPlayer.leaderstats.Kills.Value
end

game.Players.LocalPlayer.leaderstats.Kills.Changed:Connect(v16)
v16()
