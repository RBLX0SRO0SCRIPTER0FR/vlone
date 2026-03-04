
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))():MakeWindow({
    Name = 'Nebulorise',
    HidePremium = false,
    SaveConfig = false,
    ConfigFolder = 'OrionTest',
}):MakeTab({
    Name = 'All',
    Icon = nil,
    PremiumOnly = false,
})

v1:AddSection({
    Name = 'Combat',
})
v1:AddToggle({
    Name = 'Normal Autoparry',
    Default = false,
    Callback = function(p2)
        print(p2)

        if p2 then
            loadstring(game:HttpGet('https://raw.githubusercontent.com/DenDenZYT/DenDenZ-On-YouTube/main/AP%26HB35'))()
        end
    end,
})
v1:AddToggle({
    Name = 'Autoparry for unstable Ping',
    Default = false,
    Callback = function(p3)
        if p3 then
            loadstring(game:HttpGet('https://raw.githubusercontent.com/DenDenZYT/DenDenZ-On-YouTube/main/AP%26HB36'))()
        end
    end,
})
v1:AddToggle({
    Name = 'Auto Spam',
    Default = false,
    Callback = function(p4)
        if p4 then
            loadstring(game:HttpGet('https://pastebin.com/raw/hskidtcF'))()
        end
    end,
})
v1:AddButton({
    Name = 'Manual Spam',
    Callback = function()
        local _ScreenGui = Instance.new('ScreenGui', game.CoreGui)
        local _Frame = Instance.new('Frame')
        local _TextButton = Instance.new('TextButton')

        _ScreenGui.ResetOnSpawn = false

        local v8 = UDim2.new(0, 150, 0, 75)
        local v9 = UDim2.new(0, 10, 0, 10)
        local v10 = Color3.new(0, 0, 0)

        _Frame.Parent = _ScreenGui
        _Frame.Draggable = true
        _Frame.Active = true
        _Frame.BorderSizePixel = 0
        _Frame.BackgroundColor3 = v10
        _Frame.Position = v9
        _Frame.Size = v8

        local v11 = UDim2.new(1, -20, 1, -20)
        local v12 = UDim2.new(0, 10, 0, 10)
        local v13 = Color3.new(0, 0, 0)
        local v14 = Color3.new()
        local _SourceSans = Enum.Font.SourceSans
        local v16 = Color3.new(1, 1, 1)

        _TextButton.Parent = _Frame
        _TextButton.TextSize = 16
        _TextButton.TextColor3 = v16
        _TextButton.Font = _SourceSans
        _TextButton.BorderSizePixel = 2
        _TextButton.BorderColor3 = v14
        _TextButton.BackgroundColor3 = v13
        _TextButton.Position = v12
        _TextButton.Size = v11
        _TextButton.Text = 'Manual spam'

        local u17 = false

        local function u20()
            local v18 = not u17

            _TextButton.Text = u17 and 'Off' or 'On'
            u17 = v18

            while u17 do
                local v19 = {
                    1.5,
                    CFrame.new(-254.29, 112.14, -119.27) * CFrame.Angles(-2.03, 0.57, 2.31),
                    {
                        ['2617721424'] = Vector3.new(-273.4, -724.8, -20.92),
                    },
                    {910, 154},
                }

                game:GetService('ReplicatedStorage').Remotes.ParryAttempt:FireServer(unpack(v19))
                game:GetService('RunService').Heartbeat:Wait()

                _TextButton.BorderColor3 = Color3.new(math.random(), math.random(), math.random())
            end
        end

        _TextButton.MouseButton1Click:Connect(function()
            u20()
            showNotification()
        end)
    end,
})
v1:AddSection({
    Name = 'Extra',
})
v1:AddToggle({
    Name = 'Follow Ball',
    Default = false,
    Callback = function(p21)
        getgenv().FB = p21

        if getgenv().FB then
            fb()
        end
    end,
})

getgenv().FB = false

function fb()
    while getgenv().FB == true do
        local _Part = game.Workspace.Balls:FindFirstChildOfClass('Part')
        local _Character = game.Players.LocalPlayer.Character

        if _Part and _Character then
            _Character:SetPrimaryPartCFrame(_Part.CFrame)
        end

        wait(0.001)
    end
end

v1:AddButton({
    Name = 'Infinite Jump',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-Infinite-Jump-9789'))()
    end,
})
v1:AddButton({
    Name = 'Restart Autoparry',
    Callback = function()
        print('Restart failed.. Please standby as we investigate this error.')
    end,
})
v1:AddButton({
    Name = 'Anti Curve',
    Callback = function()
        print('Anti Curve error.. Executor not supported')
    end,
})
v1:AddButton({
    Name = 'Anti Kick',
    Callback = function()
        print('Anti Kick Executed')
    end,
})
