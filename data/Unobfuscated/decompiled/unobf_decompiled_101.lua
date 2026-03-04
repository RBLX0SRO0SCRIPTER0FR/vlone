
local u1 = 'nnIxT0WwBXGFy1mBHc'
local u2 = false
local u3 = 5
local u4 = nil
local u5 = nil
local u6 = nil
local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _TextLabel = Instance.new('TextLabel')
local _TextLabel2 = Instance.new('TextLabel')
local _TextBox = Instance.new('TextBox')
local _TextButton = Instance.new('TextButton')
local _TextButton2 = Instance.new('TextButton')
local _TextLabel3 = Instance.new('TextLabel')
local _TextLabel4 = Instance.new('TextLabel')
local _UICorner = Instance.new('UICorner')

_ScreenGui.Parent = game.CoreGui
_Frame.Size = UDim2.new(0, 400, 0, 420)
_Frame.Position = UDim2.new(0.5, -200, 0.5, -210)
_Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_Frame.BorderSizePixel = 0
_Frame.BackgroundTransparency = 0.2
_Frame.Parent = _ScreenGui
_UICorner.CornerRadius = UDim.new(0, 15)
_UICorner.Parent = _Frame
_TextLabel.Text = 'Enter Key:'
_TextLabel.Size = UDim2.new(1, 0, 0.1, 0)
_TextLabel.Position = UDim2.new(0, 0, 0, 10)
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 24
_TextLabel.TextStrokeTransparency = 0.7
_TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Parent = _Frame
_TextLabel2.Text = 'ZKS v1.2'
_TextLabel2.Size = UDim2.new(1, 0, 0.1, 0)
_TextLabel2.Position = UDim2.new(0, 0, 0.12, 0)
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.Font = Enum.Font.GothamBold
_TextLabel2.TextSize = 18
_TextLabel2.TextStrokeTransparency = 0.7
_TextLabel2.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Parent = _Frame
_TextBox.Size = UDim2.new(0.9, 0, 0.15, 0)
_TextBox.Position = UDim2.new(0.05, 0, 0.27, 0)
_TextBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
_TextBox.BorderColor3 = Color3.fromRGB(0, 191, 255)
_TextBox.BorderSizePixel = 2
_TextBox.Font = Enum.Font.Gotham
_TextBox.TextSize = 18
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.PlaceholderText = 'Type the key'
_TextBox.PlaceholderColor3 = Color3.fromRGB(200, 200, 200)
_TextBox.Text = ''
_TextBox.Parent = _Frame
_UICorner:Clone().Parent = _TextBox
_TextButton.Text = 'Submit'
_TextButton.Size = UDim2.new(0.42, 0, 0.15, 0)
_TextButton.Position = UDim2.new(0.05, 0, 0.45, 0)
_TextButton.BackgroundColor3 = Color3.fromRGB(0, 102, 255)
_TextButton.BorderSizePixel = 0
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextSize = 20
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.AutoButtonColor = false
_TextButton.Parent = _Frame
_UICorner:Clone().Parent = _TextButton
_TextButton2.Text = 'Get Key'
_TextButton2.Size = UDim2.new(0.42, 0, 0.15, 0)
_TextButton2.Position = UDim2.new(0.53, 0, 0.45, 0)
_TextButton2.BackgroundColor3 = Color3.fromRGB(255, 102, 0)
_TextButton2.BorderSizePixel = 0
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.TextSize = 20
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.AutoButtonColor = false
_TextButton2.Parent = _Frame
_UICorner:Clone().Parent = _TextButton2
_TextLabel3.Text = 'Attempts Left: ' .. u3
_TextLabel3.Size = UDim2.new(1, 0, 0.1, 0)
_TextLabel3.Position = UDim2.new(0, 0, 0.62, 0)
_TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.Font = Enum.Font.Gotham
_TextLabel3.TextSize = 18
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Parent = _Frame
_TextLabel4.Text = ''
_TextLabel4.Size = UDim2.new(1, -20, 0.2, 0)
_TextLabel4.Position = UDim2.new(0, 10, 0.72, 0)
_TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel4.Font = Enum.Font.Gotham
_TextLabel4.TextSize = 16
_TextLabel4.TextWrapped = true
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.Parent = _Frame

local function u18(p17)
    setclipboard(p17)
end
local function u21(p19, p20)
    _TextLabel4.Text = p19
    _TextLabel4.TextColor3 = p20
    _TextLabel4.Font = Enum.Font.GothamBold

    task.delay(2, function()
        _TextLabel4.Text = ''
    end)
end

_TextButton2.MouseButton1Click:Connect(function()
    u18('https://zks1.blogspot.com/?post=6647202204450133014')
    u21('Link copied successfully! Paste in your browser to get the key.', Color3.fromRGB(0, 255, 0))
end)
_TextButton.MouseButton1Click:Connect(function()
    if _TextBox.Text ~= u1 then
        u3 = u3 - 1
        _TextLabel3.Text = 'Attempts Left: ' .. u3

        if u3 > 0 then
            u21('Sorry! This Is A Incorrect Key Click On Get Key Button To Get key', Color3.fromRGB(255, 0, 0))

            _TextBox.Text = ''
        else
            _ScreenGui:Destroy()
        end
    else
        u2 = true

        _ScreenGui:Destroy()
        loadMainScript()
    end
end)
_Frame.InputBegan:Connect(function(p22)
    if p22.UserInputType == Enum.UserInputType.MouseButton1 then
        u4 = true
        u5 = p22.Position
        u6 = _Frame.Position
    end
end)
_Frame.InputEnded:Connect(function(p23)
    if p23.UserInputType == Enum.UserInputType.MouseButton1 then
        u4 = false
    end
end)
_Frame.InputChanged:Connect(function(p24)
    if u4 and p24.UserInputType == Enum.UserInputType.MouseMovement then
        local v25 = p24.Position - u5

        _Frame.Position = UDim2.new(u6.X.Scale, u6.X.Offset + v25.X, u6.Y.Scale, u6.Y.Offset + v25.Y)
    end
end)

function loadMainScript()
    local v26 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
    local v27 = v26:CreateWindow({
        Title = 'NEOX HUB | FISCHv1.2',
        SubTitle = 'by hassanxzayn',
        TabWidth = 160,
        Size = UDim2.fromOffset(580, 460),
        Acrylic = true,
        Theme = 'Dark',
        MinimizeKey = Enum.KeyCode.LeftControl,
    })
    local v28 = {
        Home = v27:AddTab({
            Title = 'Home',
            Icon = 'rbxassetid://7733960981',
        }),
        Main = v27:AddTab({
            Title = 'Main',
            Icon = 'rbxassetid://7733749837',
        }),
        Misc = v27:AddTab({
            Title = 'Misc',
            Icon = 'rbxassetid://7733789088',
        }),
        Weather = v27:AddTab({
            Title = 'Weather',
            Icon = 'rbxassetid://7734068495',
        }),
        Teleport = v27:AddTab({
            Title = 'Teleport',
            Icon = 'rbxassetid://7733924216',
        }),
        Performance = v27:AddTab({
            Title = 'Performance',
            Icon = 'rbxassetid://7733955511',
        }),
        Settings = v27:AddTab({
            Title = 'Settings',
            Icon = 'settings',
        }),
    }
    local v29 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
    local v30 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()

    v29:SetLibrary(v26)
    v30:SetLibrary(v26)
    v30:BuildInterfaceSection(v28.Settings)
    v29:BuildConfigSection(v28.Settings)
    v27:SelectTab(1)
    v28.Home:AddButton({
        Title = 'Join our discord',
        Description = 'Click on this button to copy the invite link!',
        Callback = function()
            local v31 = 'https://discord.gg/99UuEwM9sX'

            if setclipboard then
                setclipboard(v31)
                print('Discord invite link copied to clipboard!')
            else
                print('setclipboard function not available.')
            end
        end,
    })
    v28.Home:AddParagraph({
        Title = 'About Our Discord',
        Content = 'NEOX HUB, the ultimate Roblox exploit hub, now has its very own Discord server! This is your go-to place to stay updated on all the latest features, scripts, and announcements. Here\u{2019}s what you can do in our server:\nStay Informed:\nGet real-time updates on the latest developments, script releases, and exploit features available in NEOX HUB.\nScript Requests:\nNeed a specific script? Submit your requests, and our team or community may create one for you.\nExclusive Giveaways:\nParticipate in exciting Robux giveaways exclusively for our Discord members.\nCommunity Interaction:\nConnect with like-minded exploit enthusiasts, share tips, and get help from a supportive community.\nMuch More:\nEnjoy sneak peeks, community events, and future features tailored for NEOX HUB users.',
    })
    v28.Home:AddParagraph({
        Title = 'Join us',
        Content = 'Join us now and take your Roblox experience to the next level with NEOX HUB\u{2019}s dedicated community!',
    })
    v28.Main:AddButton({
        Title = 'Sell Holding Fish',
        Description = 'Sold Fish That Is In Your Hand',
        Callback = function()
            Workspace:WaitForChild('world'):WaitForChild('npcs'):WaitForChild('Marc Merchant'):WaitForChild('merchant'):WaitForChild('sell'):InvokeServer()
        end,
    })
    v28.Main:AddButton({
        Title = 'Sell All Fishes',
        Description = 'Sold All Fishes That Are In You Inventory',
        Callback = function()
            Workspace:WaitForChild('world'):WaitForChild('npcs'):WaitForChild('Marc Merchant'):WaitForChild('merchant'):WaitForChild('sellall'):InvokeServer()
        end,
    })
    v28.Main:AddButton({
        Title = 'Appraise fish',
        Description = 'IDK',
        Callback = function()
            Workspace:WaitForChild('world'):WaitForChild('npcs'):WaitForChild('Appraiser'):WaitForChild('appraiser'):WaitForChild('appraise'):InvokeServer()
        end,
    })
    v28.Main:AddButton({
        Title = 'AutoReel + AutoShake + AutoCast',
        Description = 'All Combine With Better Verion',
        Callback = function()
            local _NEOXHUB = loadstring(game:HttpGet('https://raw.githubusercontent.com/Turtle-Brand/Turtle-Lib/main/source.lua'))():Window('NEOX HUB', {
                Color = Color3.fromRGB(25, 35, 45),
                Size = UDim2.new(0, 500, 0, 400),
            })
            local _Players = game:GetService('Players')
            local _StarterGui = game:GetService('StarterGui')
            local _GuiService = game:GetService('GuiService')
            local _ReplicatedStorage = game:GetService('ReplicatedStorage')
            local _VirtualInputManager = game:GetService('VirtualInputManager')

            game:GetService('UserInputService')

            local _LocalPlayer = _Players.LocalPlayer
            local u39 = false
            local u40 = nil
            local u41 = false
            local u42 = false
            local u43 = nil
            local u44 = 0

            local function u47(p45, p46)
                _StarterGui:SetCore('SendNotification', {
                    Title = 'NEOX HUB',
                    Text = p45,
                    Duration = p46 or 0.5,
                    Button1Text = 'Okay',
                })
            end
            local function u48()
                u39 = not u39

                if u39 then
                    u43 = _LocalPlayer.Character.HumanoidRootPart.Position

                    u47('Auto Farm: Enabled', 1.5)
                    task.spawn(function()
                        while u39 do
                            if u40 then
                                u40.events.shake:FireServer()
                                print('Shaking rod...')
                            end

                            task.wait(0.1)
                        end
                    end)
                else
                    u42 = false
                    u41 = false
                    _GuiService.SelectedObject = nil

                    if u40 then
                        u40.events.reset:FireServer()
                    end

                    u47('Auto Farm: Disabled', 1.5)
                end
            end

            _LocalPlayer.Character.ChildAdded:Connect(function(p49)
                if p49:IsA('Tool') and p49.Name:lower():find('rod') then
                    u40 = p49
                end
            end)
            _LocalPlayer.Character.ChildRemoved:Connect(function(p50)
                if p50 == u40 then
                    u39 = false
                    u42 = false
                    u41 = false
                    u40 = nil
                    _GuiService.SelectedObject = nil
                end
            end)
            _LocalPlayer.PlayerGui.DescendantAdded:Connect(function(p51)
                if u39 then
                    if p51.Name ~= 'button' or p51.Parent.Name ~= 'safezone' then
                        if p51.Name == 'playerbar' and p51.Parent.Name == 'bar' then
                            u42 = true

                            p51:GetPropertyChangedSignal('Position'):Wait()
                            _ReplicatedStorage.events.reelfinished:FireServer(100, true)

                            u44 = u44 + 1
                        end
                    else
                        task.wait(0.3)

                        _GuiService.SelectedObject = p51

                        _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Return, false, game)
                        _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Return, false, game)
                        task.wait(0.1)

                        _GuiService.SelectedObject = nil
                    end
                end
            end)
            _LocalPlayer.PlayerGui.DescendantRemoving:Connect(function(p52)
                if p52.Name == 'reel' then
                    u42 = false
                    u41 = false
                end
            end)
            task.spawn(function()
                while true do
                    if u39 and (not u41 and u40) then
                        u41 = true

                        task.wait(0.5)
                        u40.events.reset:FireServer()
                        u40.events.cast:FireServer(100.5)
                    end

                    task.wait()
                end
            end)
            task.spawn(function()
                while true do
                    if u39 then
                        _LocalPlayer.Character.HumanoidRootPart.Position = u43
                    end

                    task.wait(0.75)
                end
            end)
            _NEOXHUB:Button('Enable/Disable', function()
                u48()
            end)

            local _AutoFarmStatusOFF = _NEOXHUB:Label('Auto Farm Status: OFF', Color3.fromRGB(255, 165, 0))
            local _Catches0 = _NEOXHUB:Label('Catches: 0', Color3.fromRGB(127, 143, 166))

            task.spawn(function()
                while true do
                    if u39 then
                        _AutoFarmStatusOFF.Text = 'Auto Farm Status: ON'
                    else
                        _AutoFarmStatusOFF.Text = 'Auto Farm Status: OFF'
                    end

                    _Catches0.Text = 'Fishes Catches: ' .. u44

                    task.wait(1)
                end
            end)
        end,
    })
    v28.Misc:AddToggle('MyToggle', {
        Title = 'Freeze',
        Description = 'Freeze for Your Player',
        Default = false,
        Callback = function(p55)
            local _LocalPlayer2 = game:GetService('Players').LocalPlayer

            if _LocalPlayer2 and _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart') then
                if p55 then
                    _LocalPlayer2.Character.HumanoidRootPart.Anchored = true

                    print('Player is now frozen.')
                else
                    _LocalPlayer2.Character.HumanoidRootPart.Anchored = false

                    print('Player is now unfrozen.')
                end
            else
                warn('Player or HumanoidRootPart not found!')
            end
        end,
    })
    v28.Misc:AddButton({
        Title = 'Anti AFK',
        Description = 'Best For Farming',
        Callback = function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/hassanxzayn-lua/Anti-afk/main/antiafkbyhassanxzyn'))()
        end,
    })
    v28.Misc:AddToggle('UnlimitedOxygenToggle', {
        Title = 'Unlimited Oxygen',
        Description = 'Prevent your character from drowning by disabling oxygen.',
        Default = false,
        Callback = function(p57)
            local _LocalPlayer3 = game.Players.LocalPlayer
            local u59 = _LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait()

            if p57 then
                if u59 and u59:FindFirstChild('client') and u59.client:FindFirstChild('oxygen') then
                    local _oxygen = u59.client.oxygen

                    if _oxygen and _oxygen.Enabled then
                        _oxygen.Enabled = false

                        print('Unlimited Oxygen is ON')
                    end
                end

                _LocalPlayer3.CharacterAdded:Connect(function()
                    u59 = _LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait()

                    if u59 and (u59:FindFirstChild('client') and u59.client:FindFirstChild('oxygen')) then
                        local _oxygen2 = u59.client.oxygen

                        if _oxygen2 and _oxygen2.Enabled then
                            _oxygen2.Enabled = false
                        end
                    end
                end)
            elseif u59 and u59:FindFirstChild('client') and u59.client:FindFirstChild('oxygen') then
                local _oxygen3 = u59.client.oxygen

                if _oxygen3 and not _oxygen3.Enabled then
                    _oxygen3.Enabled = true

                    print('Oxygen is now enabled.')
                end
            end
        end,
    })
    v28.Misc:AddToggle('DisableSwimmingToggle', {
        Title = 'Disable Swimming',
        Description = 'Disable swimming for your character.',
        Default = false,
        Callback = function(p63)
            local _LocalPlayer4 = game.Players.LocalPlayer
            local v65 = _LocalPlayer4.Character or _LocalPlayer4.CharacterAdded:Wait()

            if v65 and v65:FindFirstChild('Humanoid') then
                local _Humanoid = v65:FindFirstChild('Humanoid')

                if _Humanoid then
                    if p63 then
                        _Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming, false)
                        print('Swimming disabled.')
                    else
                        _Humanoid:SetStateEnabled(Enum.HumanoidStateType.Swimming, true)
                        print('Swimming enabled.')
                    end
                end
            else
                warn('Humanoid not found!')
            end
        end,
    })
    v28.Misc:AddToggle('TeleportToggle', {
        Title = 'T + Left Click Teleport',
        Description = 'Enable or disable teleporting by pressing T + Left Click.',
        Default = false,
        Callback = function(p67)
            if hasUserToggled or isTeleportEnabled then
                isTeleportEnabled = p67

                if p67 then
                    if not connection then
                        connection = game:GetService('UserInputService').InputBegan:Connect(function(p68, p69)
                            if not p69 and (isTeleportEnabled and p68.UserInputType == Enum.UserInputType.MouseButton1) and game:GetService('UserInputService'):IsKeyDown(Enum.KeyCode.T) then
                                local _LocalPlayer5 = game:GetService('Players').LocalPlayer
                                local v71 = _LocalPlayer5:GetMouse()

                                _LocalPlayer5.Character:MoveTo(Vector3.new(v71.Hit.x, v71.Hit.y, v71.Hit.z))
                            end
                        end)
                    end
                elseif connection then
                    connection:Disconnect()

                    connection = nil
                end
            else
                hasUserToggled = true
                isTeleportEnabled = p67
            end
        end,
    })
    v28.Misc:AddToggle('InfiniteJumpToggle', {
        Title = 'Infinite Jumps',
        Description = 'Enable or disable infinite jumps.',
        Default = false,
        Callback = function(p72)
            _G.infinjump = p72
        end,
    })

    if not _G.infinJumpStarted then
        _G.infinJumpStarted = true
        _G.infinjump = false

        local _LocalPlayer6 = game:GetService('Players').LocalPlayer
        local v74 = _LocalPlayer6

        _LocalPlayer6.GetMouse(v74).KeyDown:Connect(function(p75)
            if _G.infinjump and p75:byte() == 32 then
                local _Character = _LocalPlayer6.Character

                if _Character then
                    _Character = _LocalPlayer6.Character:FindFirstChildOfClass('Humanoid')
                end
                if _Character then
                    _Character:ChangeState('Jumping')
                    wait()
                    _Character:ChangeState('Seated')
                end
            end
        end)
    end

    v28.Misc:AddSlider('SpeedSlider', {
        Title = 'WalkSpeed',
        Description = 'Increase Walk Speed',
        Default = 16,
        Min = 16,
        Max = 500,
        Rounding = 1,
        Callback = function(p77)
            game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p77
        end,
    })
    v28.Misc:AddSlider('JumpSlider', {
        Title = 'Jump Power',
        Description = 'Increase Jump Power',
        Default = 50,
        Min = 50,
        Max = 500,
        Rounding = 1,
        Callback = function(p78)
            game.Players.LocalPlayer.Character.Humanoid.JumpPower = p78
        end,
    })
    v28.Weather:AddToggle('DayNightToggle', {
        Title = 'Day/Night Cycle',
        Description = 'Enable or disable Day/Night cycle manipulation.',
        Default = false,
        Callback = function(p79)
            if p79 then
                if not _G.FullBrightExecuted then
                    _G.FullBrightEnabled = true

                    local v80 = _G
                    local v81 = {
                        Brightness = game:GetService('Lighting').Brightness,
                        ClockTime = game:GetService('Lighting').ClockTime,
                        FogEnd = game:GetService('Lighting').FogEnd,
                        GlobalShadows = game:GetService('Lighting').GlobalShadows,
                        Ambient = game:GetService('Lighting').Ambient,
                    }

                    v80.NormalLightingSettings = v81

                    game:GetService('Lighting'):GetPropertyChangedSignal('Brightness'):Connect(function()
                        if game:GetService('Lighting').Brightness ~= 1 and game:GetService('Lighting').Brightness ~= _G.NormalLightingSettings.Brightness then
                            _G.NormalLightingSettings.Brightness = game:GetService('Lighting').Brightness

                            if not _G.FullBrightEnabled then
                                repeat
                                    wait()
                                until _G.FullBrightEnabled
                            end

                            game:GetService('Lighting').Brightness = 1
                        end
                    end)
                    game:GetService('Lighting'):GetPropertyChangedSignal('ClockTime'):Connect(function()
                        if game:GetService('Lighting').ClockTime ~= 12 and game:GetService('Lighting').ClockTime ~= _G.NormalLightingSettings.ClockTime then
                            _G.NormalLightingSettings.ClockTime = game:GetService('Lighting').ClockTime

                            if not _G.FullBrightEnabled then
                                repeat
                                    wait()
                                until _G.FullBrightEnabled
                            end

                            game:GetService('Lighting').ClockTime = 12
                        end
                    end)
                    game:GetService('Lighting'):GetPropertyChangedSignal('FogEnd'):Connect(function()
                        if game:GetService('Lighting').FogEnd ~= 786543 and game:GetService('Lighting').FogEnd ~= _G.NormalLightingSettings.FogEnd then
                            _G.NormalLightingSettings.FogEnd = game:GetService('Lighting').FogEnd

                            if not _G.FullBrightEnabled then
                                repeat
                                    wait()
                                until _G.FullBrightEnabled
                            end

                            game:GetService('Lighting').FogEnd = 786543
                        end
                    end)
                    game:GetService('Lighting'):GetPropertyChangedSignal('GlobalShadows'):Connect(function()
                        if game:GetService('Lighting').GlobalShadows ~= false and game:GetService('Lighting').GlobalShadows ~= _G.NormalLightingSettings.GlobalShadows then
                            _G.NormalLightingSettings.GlobalShadows = game:GetService('Lighting').GlobalShadows

                            if not _G.FullBrightEnabled then
                                repeat
                                    wait()
                                until _G.FullBrightEnabled
                            end

                            game:GetService('Lighting').GlobalShadows = false
                        end
                    end)
                    game:GetService('Lighting'):GetPropertyChangedSignal('Ambient'):Connect(function()
                        if game:GetService('Lighting').Ambient ~= Color3.fromRGB(178, 178, 178) and game:GetService('Lighting').Ambient ~= _G.NormalLightingSettings.Ambient then
                            _G.NormalLightingSettings.Ambient = game:GetService('Lighting').Ambient

                            if not _G.FullBrightEnabled then
                                repeat
                                    wait()
                                until _G.FullBrightEnabled
                            end

                            game:GetService('Lighting').Ambient = Color3.fromRGB(178, 178, 178)
                        end
                    end)

                    game:GetService('Lighting').Brightness = 1
                    game:GetService('Lighting').ClockTime = 12
                    game:GetService('Lighting').FogEnd = 786543
                    game:GetService('Lighting').GlobalShadows = false
                    game:GetService('Lighting').Ambient = Color3.fromRGB(178, 178, 178)

                    local u82 = true

                    spawn(function()
                        repeat
                            wait()
                        until _G.FullBrightEnabled

                        while wait() do
                            if _G.FullBrightEnabled ~= u82 then
                                if _G.FullBrightEnabled then
                                    game:GetService('Lighting').Brightness = 1
                                    game:GetService('Lighting').ClockTime = 12
                                    game:GetService('Lighting').FogEnd = 786543
                                    game:GetService('Lighting').GlobalShadows = false
                                    game:GetService('Lighting').Ambient = Color3.fromRGB(178, 178, 178)
                                else
                                    game:GetService('Lighting').Brightness = _G.NormalLightingSettings.Brightness
                                    game:GetService('Lighting').ClockTime = _G.NormalLightingSettings.ClockTime
                                    game:GetService('Lighting').FogEnd = _G.NormalLightingSettings.FogEnd
                                    game:GetService('Lighting').GlobalShadows = _G.NormalLightingSettings.GlobalShadows
                                    game:GetService('Lighting').Ambient = _G.NormalLightingSettings.Ambient
                                end

                                u82 = not u82
                            end
                        end
                    end)
                end

                _G.FullBrightExecuted = true
                _G.FullBrightEnabled = not _G.FullBrightEnabled
            elseif _G.FullBrightEnabled then
                _G.FullBrightEnabled = false
                game:GetService('Lighting').Brightness = _G.NormalLightingSettings.Brightness
                game:GetService('Lighting').ClockTime = _G.NormalLightingSettings.ClockTime
                game:GetService('Lighting').FogEnd = _G.NormalLightingSettings.FogEnd
                game:GetService('Lighting').GlobalShadows = _G.NormalLightingSettings.GlobalShadows
                game:GetService('Lighting').Ambient = _G.NormalLightingSettings.Ambient
            end
        end,
    })
    v28.Weather:AddToggle('NoFogToggle', {
        Title = 'No Fog',
        Description = 'Disable fog in the game.',
        Default = false,
        Callback = function(p83)
            if p83 then
                game.Lighting.FogEnd = 100000
                game.Lighting.FogStart = 0
                game.Lighting.ClockTime = 14
                game.Lighting.Brightness = 2
                game.Lighting.GlobalShadows = false
            else
                game.Lighting.FogEnd = 786543
                game.Lighting.FogStart = 0
                game.Lighting.ClockTime = 12
                game.Lighting.Brightness = 1
                game.Lighting.GlobalShadows = true
            end
        end,
    })
    v28.Teleport:AddDropdown('TeleportLocationsDropdown', {
        Title = 'Teleport Locations',
        Description = 'Select a location to teleport to',
        Values = {
            'Altar',
            'arch',
            'birch',
            'brine',
            'deep',
            'deepshop',
            'enchant',
            'executive',
            'keepers',
            'mod_house',
            'moosewood',
            'mushgrove',
            'roslit',
            'snow',
            'snowcap',
            'spike',
            'statue',
            'sunstone',
            'swamp',
            'terrapin',
            'trident',
            'vertigo',
            'volcano',
            'wilson',
            'wilsons_rod',
        },
        Multi = false,
        Default = 'None',
        Callback = function(p84)
            local v85 = ({
                Altar = Vector3.new(1296.320068359375, -808.5519409179688, -298.93817138671875),
                arch = Vector3.new(998.966796875, 126.6849365234375, -1237.1434326171875),
                birch = Vector3.new(1742.3203125, 138.25787353515625, -2502.23779296875),
                brine = Vector3.new(-1794.10596, -145.849701, -3302.92358),
                deep = Vector3.new(-1510.88672, -237.695053, -2852.90674),
                deepshop = Vector3.new(-979.196411, -247.910156, -2699.87207),
                enchant = Vector3.new(1296.320068359375, -808.5519409179688, -298.93817138671875),
                executive = Vector3.new(-29.836761474609375, -250.48486328125, 199.11614990234375),
                keepers = Vector3.new(1296.320068359375, -808.5519409179688, -298.93817138671875),
                mod_house = Vector3.new(-30.205902099609375, -249.40594482421875, 204.0529022216797),
                moosewood = Vector3.new(383.10113525390625, 131.2406005859375, 243.93385314941406),
                mushgrove = Vector3.new(2501.48583984375, 127.7583236694336, -720.699462890625),
                roslit = Vector3.new(-1476.511474609375, 130.16842651367188, 671.685302734375),
                snow = Vector3.new(2648.67578125, 139.06605529785156, 2521.29736328125),
                snowcap = Vector3.new(2648.67578125, 139.06605529785156, 2521.29736328125),
                spike = Vector3.new(-1254.800537109375, 133.88555908203125, 1554.2021484375),
                statue = Vector3.new(72.8836669921875, 138.6964874267578, -1028.4193115234375),
                sunstone = Vector3.new(-933.259705, 128.143951, -1119.52063),
                swamp = Vector3.new(2501.48583984375, 127.7583236694336, -720.699462890625),
                terrapin = Vector3.new(-143.875244140625, 141.1676025390625, 1909.6070556640625),
                trident = Vector3.new(-1479.48987, -228.710632, -2391.39307),
                vertigo = Vector3.new(-112.007278, -492.901093, 1040.32788),
                volcano = Vector3.new(-1888.52319, 163.847565, 329.238281),
                wilson = Vector3.new(2938.80591, 277.474762, 2567.13379),
                wilsons_rod = Vector3.new(2879.2085, 135.07663, 2723.64233),
            })[p84]

            if v85 then
                local _LocalPlayer7 = game.Players.LocalPlayer

                if _LocalPlayer7 and _LocalPlayer7.Character and _LocalPlayer7.Character:FindFirstChild('HumanoidRootPart') then
                    _LocalPlayer7.Character.HumanoidRootPart.CFrame = CFrame.new(v85)
                end
            else
                warn('Invalid location selected!')
            end
        end,
    })
    v28.Teleport:AddDropdown('FishAreaTeleport', {
        Title = 'Fish Area Teleport',
        Description = 'Select a fish area to teleport to',
        Values = {
            'Roslit_Bay',
            'Ocean',
            'Snowcap_Pond',
            'Moosewood_Docks',
            'Deep_Ocean',
            'Vertigo',
            'Snowcap_Ocean',
            'Harvesters_Spike',
            'SunStone',
            'Roslit_Bay_Ocean',
            'Moosewood_Pond',
            'Terrapin_Ocean',
            'Isonade',
            'Moosewood_Ocean',
            'Roslit_Pond',
            'Moosewood_Ocean_Mythical',
            'Terrapin_Olm',
            'The_Arch',
            'Scallop_Ocean',
            'SunStone_Hidden',
            'Mushgrove_Stone',
            'Keepers_Altar',
            'Lava',
            'Roslit_Pond_Seaweed',
        },
        Default = 'None',
        Callback = function(p87)
            local v88 = ({
                Roslit_Bay = Vector3.new(-1663.73889, 149.234116, 495.498016),
                Ocean = Vector3.new(7665.104, 125.444443, 2601.59351),
                Snowcap_Pond = Vector3.new(2778.09009, 283.283783, 2580.323),
                Moosewood_Docks = Vector3.new(343.2359924316406, 133.61595153808594, 267.0580139160156),
                Deep_Ocean = Vector3.new(3569.07153, 125.480949, 6697.12695),
                Vertigo = Vector3.new(-137.697098, -736.86377, 1233.15271),
                Snowcap_Ocean = Vector3.new(3088.66699, 131.534332, 2587.11304),
                Harvesters_Spike = Vector3.new(-1234.61523, 125.228767, 1748.57166),
                SunStone = Vector3.new(-845.903992, 133.172211, -1163.57776),
                Roslit_Bay_Ocean = Vector3.new(-1708.09302, 155.000015, 384.928009),
                Moosewood_Pond = Vector3.new(509.735992, 152.000031, 302.173004),
                Terrapin_Ocean = Vector3.new(58.6469994, 135.499985, 2147.41699),
                Isonade = Vector3.new(-1060.99902, 121.164787, 953.996033),
                Moosewood_Ocean = Vector3.new(-167.642715, 125.19548, 248.009521),
                Roslit_Pond = Vector3.new(-1811.96997, 148.047089, 592.642517),
                Moosewood_Ocean_Mythical = Vector3.new(252.802994, 135.849625, 36.8839989),
                Terrapin_Olm = Vector3.new(22.0639992, 182.000015, 1944.36804),
                The_Arch = Vector3.new(1283.30896, 130.923569, -1165.29602),
                Scallop_Ocean = Vector3.new(23.2255898, 125.236847, 738.952271),
                SunStone_Hidden = Vector3.new(-1139.55701, 134.62204, -1076.94324),
                Mushgrove_Stone = Vector3.new(2525.36011, 131.000015, -776.184021),
                Keepers_Altar = Vector3.new(1307.13599, -805.292236, -161.363998),
                Lava = Vector3.new(-1959.86206, 193.144821, 271.960999),
                Roslit_Pond_Seaweed = Vector3.new(-1785.2869873046875, 148.15780639648438, 639.9299926757813),
            })[p87]

            if v88 then
                local _LocalPlayer8 = game.Players.LocalPlayer

                if _LocalPlayer8 and _LocalPlayer8.Character and _LocalPlayer8.Character:FindFirstChild('HumanoidRootPart') then
                    _LocalPlayer8.Character.HumanoidRootPart.CFrame = CFrame.new(v88)
                end
            else
                warn('Invalid location selected!')
            end
        end,
    })
    v28.Teleport:AddDropdown('Teleport To NPC', {
        Title = 'Teleport To NPC',
        Description = 'Select an NPC to teleport to',
        Values = {
            'Witch',
            'Quiet_Synph',
            'Pierre',
            'Phineas',
            'Paul',
            'Shipwright',
            'Angler',
            'Marc',
            'Lucas',
            'Latern_Keeper',
            'Latern_Keeper2',
            'Inn_Keeper',
            'Roslit_Keeper',
            'FishingNpc_1',
            'FishingNpc_2',
            'FishingNpc_3',
            'Henry',
            'Daisy',
            'Appraiser',
            'Merchant',
            'Mod_Keeper',
            'Ashe',
            'Alfredrickus',
        },
        Multi = false,
        Default = 'None',
        Callback = function(p90)
            local v91 = ({
                Witch = Vector3.new(409.638092, 134.451523, 311.403687),
                Quiet_Synph = Vector3.new(566.263245, 152.000031, 353.872101),
                Pierre = Vector3.new(391.38855, 135.348389, 196.712387),
                Phineas = Vector3.new(469.912292, 150.69342, 277.954987),
                Paul = Vector3.new(381.741882, 136.500031, 341.891022),
                Shipwright = Vector3.new(357.972595, 133.615967, 258.154541),
                Angler = Vector3.new(480.102478, 150.501053, 302.226898),
                Marc = Vector3.new(466.160034, 151.00206, 224.497086),
                Lucas = Vector3.new(449.33963, 181.999893, 180.689072),
                Latern_Keeper = Vector3.new(-39.0456772, -246.599976, 195.644363),
                Latern_Keeper2 = Vector3.new(-17.4230175, -304.970276, -14.529892),
                Inn_Keeper = Vector3.new(487.458466, 150.800034, 231.498932),
                Roslit_Keeper = Vector3.new(-1512.37891, 134.500031, 631.24353),
                FishingNpc_1 = Vector3.new(-1429.04138, 134.371552, 686.034424),
                FishingNpc_2 = Vector3.new(-1778.55408, 149.791779, 648.097107),
                FishingNpc_3 = Vector3.new(-1778.26807, 147.83165, 653.258606),
                Henry = Vector3.new(483.539307, 152.383057, 236.296143),
                Daisy = Vector3.new(581.550049, 165.490753, 213.499969),
                Appraiser = Vector3.new(453.182373, 150.500031, 206.908783),
                Merchant = Vector3.new(416.690521, 130.302628, 342.765289),
                Mod_Keeper = Vector3.new(-39.0905838, -245.141144, 195.837891),
                Ashe = Vector3.new(-1709.94055, 149.862411, 729.399536),
                Alfredrickus = Vector3.new(-1520.60632, 142.923264, 764.522034),
            })[p90]

            if v91 then
                local _LocalPlayer9 = game.Players.LocalPlayer

                if _LocalPlayer9 and _LocalPlayer9.Character and _LocalPlayer9.Character:FindFirstChild('HumanoidRootPart') then
                    _LocalPlayer9.Character.HumanoidRootPart.CFrame = CFrame.new(v91)
                end
            else
                warn('Invalid location selected!')
            end
        end,
    })
    v28.Teleport:AddDropdown('Teleport To Items', {
        Title = 'Teleport To Items',
        Description = 'Select an item to teleport to',
        Values = {
            'Training_Rod',
            'Plastic_Rod',
            'Lucky_Rod',
            'Kings_Rod',
            'Flimsy_Rod',
            'Nocturnal_Rod',
            'Fast_Rod',
            'Carbon_Rod',
            'Long_Rod',
            'Mythical_Rod',
            'Midas_Rod',
            'Trident_Rod',
            'Enchated_Altar',
            'Bait_Crate',
            'Quality_Bait_Crate',
            'Crab_Cage',
            'GPS',
            'Basic_Diving_Gear',
            'Fish_Radar',
        },
        Multi = false,
        Default = 'None',
        Callback = function(p93)
            local v94 = ({
                Training_Rod = Vector3.new(457.693848, 148.357529, 230.414307),
                Plastic_Rod = Vector3.new(454.425385, 148.169739, 229.172424),
                Lucky_Rod = Vector3.new(446.085999, 148.253006, 222.160004),
                Kings_Rod = Vector3.new(1375.57642, -810.201721, -303.509247),
                Flimsy_Rod = Vector3.new(471.107697, 148.36171, 229.642441),
                Nocturnal_Rod = Vector3.new(-141.874237, -515.313538, 1139.04529),
                Fast_Rod = Vector3.new(447.183563, 148.225739, 220.187454),
                Carbon_Rod = Vector3.new(454.083618, 150.590073, 225.328827),
                Long_Rod = Vector3.new(485.695038, 171.656326, 145.746109),
                Mythical_Rod = Vector3.new(389.716705, 132.588821, 314.042847),
                Midas_Rod = Vector3.new(401.981659, 133.258316, 326.325745),
                Trident_Rod = Vector3.new(-1484.34192, -222.325562, -2194.77002),
                Enchated_Altar = Vector3.new(1310.54651, -799.469604, -82.7303467),
                Bait_Crate = Vector3.new(384.575134, 135.351928, 337.534027),
                Quality_Bait_Crate = Vector3.new(-177.876, 144.472, 1932.844),
                Crab_Cage = Vector3.new(474.803589, 149.664566, 229.49469),
                GPS = Vector3.new(517.896729, 149.217636, 284.856842),
                Basic_Diving_Gear = Vector3.new(369.174774, 132.508835, 248.705368),
                Fish_Radar = Vector3.new(365.75177, 134.50499, 274.105804),
            })[p93]

            if v94 then
                local _LocalPlayer10 = game.Players.LocalPlayer

                if _LocalPlayer10 and _LocalPlayer10.Character and _LocalPlayer10.Character:FindFirstChild('HumanoidRootPart') then
                    _LocalPlayer10.Character.HumanoidRootPart.CFrame = CFrame.new(v94)
                end
            else
                warn('Invalid item selected!')
            end
        end,
    })
    v28.Performance:AddSlider('FPSCAP', {
        Title = 'FPS',
        Description = 'FPS - (Max - 4000)',
        Default = 60,
        Min = 1,
        Max = 4000,
        Rounding = 1,
        Callback = function(p96)
            setfpscap(p96)
        end,
    })
    v28.Performance:AddButton({
        Title = 'Anti Lag',
        Description = 'Improves FPS by disabling certain effects and reducing quality.',
        Callback = function()
            local v97 = game
            local _Workspace = v97.Workspace
            local _Lighting = v97.Lighting
            local _Terrain = _Workspace.Terrain

            _Terrain.WaterWaveSize = 0
            _Terrain.WaterWaveSpeed = 0
            _Terrain.WaterReflectance = 0
            _Terrain.WaterTransparency = 0
            _Lighting.GlobalShadows = false
            _Lighting.FogEnd = 9000000000
            _Lighting.Brightness = 0
            settings().Rendering.QualityLevel = 'Level01'

            local v101, v102, v103 = pairs(v97:GetDescendants())
            local v104 = true

            while true do
                local v105

                v103, v105 = v101(v102, v103)

                if v103 == nil then
                    break
                end
                if v105:IsA('Part') or (v105:IsA('Union') or (v105:IsA('CornerWedgePart') or v105:IsA('TrussPart'))) then
                    v105.Material = 'Plastic'
                    v105.Reflectance = 0
                elseif v105:IsA('Decal') or v105:IsA('Texture') and v104 then
                    v105.Transparency = 1
                elseif v105:IsA('ParticleEmitter') or v105:IsA('Trail') then
                    v105.Lifetime = NumberRange.new(0)
                elseif v105:IsA('Explosion') then
                    v105.BlastPressure = 1
                    v105.BlastRadius = 1
                elseif v105:IsA('Fire') or (v105:IsA('SpotLight') or v105:IsA('Smoke')) then
                    v105.Enabled = false
                elseif v105:IsA('MeshPart') then
                    v105.Material = 'Plastic'
                    v105.Reflectance = 0
                    v105.TextureID = 1.0385902758728955e16
                end
            end

            local v106, v107, v108 = pairs(_Lighting:GetChildren())

            while true do
                local v109

                v108, v109 = v106(v107, v108)

                if v108 == nil then
                    break
                end
                if v109:IsA('BlurEffect') or (v109:IsA('SunRaysEffect') or (v109:IsA('ColorCorrectionEffect') or (v109:IsA('BloomEffect') or v109:IsA('DepthOfFieldEffect')))) then
                    v109.Enabled = false
                end
            end

            print('Anti Lag settings applied!')
        end,
    })

    local _Players2 = game:GetService('Players')
    local _LocalPlayer11 = _Players2.LocalPlayer

    local function u117(p112)
        if p112 then
            local v113, v114, v115 = ipairs(p112:GetDescendants())

            while true do
                local v116

                v115, v116 = v113(v114, v115)

                if v115 == nil then
                    break
                end
                if v116:IsA('BasePart') and v116.Name ~= 'HumanoidRootPart' then
                    v116.Transparency = 1
                    v116.CanCollide = false
                elseif v116:IsA('Decal') then
                    v116.Transparency = 1
                elseif v116:IsA('Accessory') and v116:FindFirstChild('Handle') then
                    v116.Handle.Transparency = 1
                    v116.Handle.CanCollide = false
                end
            end
        end
    end
    local function u123(p118)
        if p118 then
            local v119, v120, v121 = ipairs(p118:GetDescendants())

            while true do
                local v122

                v121, v122 = v119(v120, v121)

                if v121 == nil then
                    break
                end
                if v122:IsA('BasePart') and v122.Name ~= 'HumanoidRootPart' then
                    v122.Transparency = 0
                    v122.CanCollide = true
                elseif v122:IsA('Decal') then
                    v122.Transparency = 0
                elseif v122:IsA('Accessory') and v122:FindFirstChild('Handle') then
                    v122.Handle.Transparency = 0
                    v122.Handle.CanCollide = true
                end
            end
        end
    end

    v28.Performance:AddToggle('HidePlayersToggle', {
        Title = 'Hide Other Players',
        Description = 'Toggle to hide or show other players in the game.',
        Default = false,
        Callback = function(p124)
            local v125 = _Players2
            local v126, v127, v128 = ipairs(v125:GetPlayers())

            while true do
                local v129

                v128, v129 = v126(v127, v128)

                if v128 == nil then
                    break
                end
                if v129 ~= _LocalPlayer11 then
                    v129.CharacterAdded:Connect(function(p130)
                        if p124 then
                            u117(p130)
                        else
                            u123(p130)
                        end
                    end)

                    if v129.Character then
                        if p124 then
                            u117(v129.Character)
                        else
                            u123(v129.Character)
                        end
                    end
                end
            end
        end,
    })

    local function u142()
        local _Workspace2 = game.Workspace
        local _Lighting2 = game.Lighting
        local _Terrain2 = _Workspace2.Terrain

        _Terrain2.WaterWaveSize = 0
        _Terrain2.WaterWaveSpeed = 0
        _Terrain2.WaterReflectance = 0
        _Terrain2.WaterTransparency = 0
        _Lighting2.GlobalShadows = false
        _Lighting2.FogEnd = 9000000000
        _Lighting2.Brightness = 0
        settings().Rendering.QualityLevel = 'Level01'

        local v134, v135, v136 = pairs(game:GetDescendants())

        while true do
            local v137

            v136, v137 = v134(v135, v136)

            if v136 == nil then
                break
            end
            if v137:IsA('BasePart') or v137:IsA('MeshPart') then
                v137.Material = 'SmoothPlastic'
                v137.Reflectance = 0
                v137.CastShadow = false
            elseif v137:IsA('Decal') then
                v137.Transparency = 1
            elseif v137:IsA('ParticleEmitter') or v137:IsA('Trail') then
                v137.Lifetime = NumberRange.new(0)
            elseif v137:IsA('Explosion') then
                v137.BlastPressure = 1
                v137.BlastRadius = 1
            elseif v137:IsA('Fire') or (v137:IsA('SpotLight') or v137:IsA('Smoke')) then
                v137.Enabled = false
            end
        end

        local v138, v139, v140 = pairs(_Lighting2:GetChildren())

        while true do
            local v141

            v140, v141 = v138(v139, v140)

            if v140 == nil then
                break
            end
            if v141:IsA('PostEffect') or v141:IsA('DepthOfFieldEffect') then
                v141.Enabled = false
            end
        end
    end

    v28.Performance:AddButton({
        Title = '1-Click FPS Boost',
        Description = 'Improves FPS by applying optimizations.',
        Callback = function()
            u142()
        end,
    })
end
