
local _TweenService = game:GetService('TweenService')
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'EnchantedHubLoader'
_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ScreenGui.ResetOnSpawn = false

local _Frame = Instance.new('Frame')

_Frame.Name = 'MainFrame'
_Frame.Size = UDim2.new(0, 400, 0, 180)
_Frame.Position = UDim2.new(0.5, -200, 0.5, -90)
_Frame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
_Frame.BorderSizePixel = 0
_Frame.BackgroundTransparency = 0.1
_Frame.Parent = _ScreenGui
_Frame.ClipsDescendants = true
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 16)

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0, 40)
_TextLabel.Position = UDim2.new(0, 0, 0, 10)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'Enchanted Hub #1'
_TextLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
_TextLabel.Font = Enum.Font.GothamBlack
_TextLabel.TextSize = 22
_TextLabel.Parent = _Frame

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(1, 0, 0, 30)
_TextLabel2.Position = UDim2.new(0, 0, 0, 60)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Text = 'Loading... 0%'
_TextLabel2.TextColor3 = Color3.new(1, 1, 1)
_TextLabel2.Font = Enum.Font.GothamMedium
_TextLabel2.TextSize = 18
_TextLabel2.Parent = _Frame

local _Frame2 = Instance.new('Frame')

_Frame2.Size = UDim2.new(0.8, 0, 0, 16)
_Frame2.Position = UDim2.new(0.1, 0, 0, 110)
_Frame2.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_Frame2.BorderSizePixel = 0
_Frame2.Parent = _Frame
Instance.new('UICorner', _Frame2).CornerRadius = UDim.new(1, 0)

local _Frame3 = Instance.new('Frame')

_Frame3.Size = UDim2.new(0, 0, 1, 0)
_Frame3.Position = UDim2.new(0, 0, 0, 0)
_Frame3.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
_Frame3.BorderSizePixel = 0
_Frame3.Parent = _Frame2
Instance.new('UICorner', _Frame3).CornerRadius = UDim.new(1, 0)

task.spawn(function()
    for v8 = 1, 100 do
        local v9 = v8

        _TextLabel2.Text = 'Loading... ' .. v9 .. '%'

        _TweenService:Create(_Frame3, TweenInfo.new(0.03, Enum.EasingStyle.Linear), {
            Size = UDim2.new(v9 / 100, 0, 1, 0),
        }):Play()
        task.wait(0.03)
    end

    _TweenService:Create(_Frame, TweenInfo.new(0.4), {BackgroundTransparency = 1}):Play()
    task.wait(0.5)
    _ScreenGui:Destroy()

    local _ScreenGui2 = Instance.new('ScreenGui')

    _ScreenGui2.Name = 'KeySystemGUI'
    _ScreenGui2.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
    _ScreenGui2.ResetOnSpawn = false

    local _Frame4 = Instance.new('Frame')

    _Frame4.Size = UDim2.new(0, 340, 0, 200)
    _Frame4.Position = UDim2.new(0.5, -170, 0.5, -100)
    _Frame4.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    _Frame4.BorderSizePixel = 0
    _Frame4.BackgroundTransparency = 0.03
    _Frame4.Parent = _ScreenGui2
    Instance.new('UICorner', _Frame4).CornerRadius = UDim.new(0, 12)

    local _TextLabel3 = Instance.new('TextLabel')

    _TextLabel3.Size = UDim2.new(1, 0, 0, 35)
    _TextLabel3.Position = UDim2.new(0, 0, 0, -35)
    _TextLabel3.Text = 'Enchanted Hub Key System'
    _TextLabel3.TextColor3 = Color3.fromRGB(255, 40, 40)
    _TextLabel3.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    _TextLabel3.Font = Enum.Font.GothamBlack
    _TextLabel3.TextSize = 18
    _TextLabel3.BorderSizePixel = 0
    _TextLabel3.Parent = _Frame4
    Instance.new('UICorner', _TextLabel3).CornerRadius = UDim.new(0, 8)

    local _TextBox = Instance.new('TextBox')

    _TextBox.Size = UDim2.new(0.9, 0, 0, 36)
    _TextBox.Position = UDim2.new(0.05, 0, 0, 20)
    _TextBox.Text = ''
    _TextBox.PlaceholderText = 'Enter your access key...'
    _TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    _TextBox.Font = Enum.Font.Gotham
    _TextBox.TextSize = 15
    _TextBox.ClearTextOnFocus = false
    _TextBox.BorderSizePixel = 0
    _TextBox.Parent = _Frame4
    Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 6)

    local _TextLabel4 = Instance.new('TextLabel')

    _TextLabel4.Size = UDim2.new(1, 0, 0, 20)
    _TextLabel4.Position = UDim2.new(0, 0, 0, 60)
    _TextLabel4.Text = ''
    _TextLabel4.TextColor3 = Color3.fromRGB(255, 70, 70)
    _TextLabel4.BackgroundTransparency = 1
    _TextLabel4.Font = Enum.Font.GothamSemibold
    _TextLabel4.TextSize = 13
    _TextLabel4.TextStrokeTransparency = 1
    _TextLabel4.TextWrapped = true
    _TextLabel4.Parent = _Frame4

    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(0.425, 0, 0, 32)
    _TextButton.Position = UDim2.new(0.05, 0, 0, 95)
    _TextButton.Text = 'Submit'
    _TextButton.TextColor3 = Color3.new(1, 1, 1)
    _TextButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    _TextButton.Font = Enum.Font.GothamBold
    _TextButton.TextSize = 15
    _TextButton.BorderSizePixel = 0
    _TextButton.AutoButtonColor = true
    _TextButton.Parent = _Frame4
    Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 6)

    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Size = UDim2.new(0.425, 0, 0, 32)
    _TextButton2.Position = UDim2.new(0.525, 0, 0, 95)
    _TextButton2.Text = 'Copy Key Link'
    _TextButton2.TextColor3 = Color3.new(1, 1, 1)
    _TextButton2.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    _TextButton2.Font = Enum.Font.GothamBold
    _TextButton2.TextSize = 15
    _TextButton2.BorderSizePixel = 0
    _TextButton2.AutoButtonColor = true
    _TextButton2.Parent = _Frame4
    Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 6)

    local _TextButton3 = Instance.new('TextButton')

    _TextButton3.Size = UDim2.new(0, 24, 0, 24)
    _TextButton3.Position = UDim2.new(1, -28, 0, 4)
    _TextButton3.Text = 'X'
    _TextButton3.TextColor3 = Color3.new(1, 1, 1)
    _TextButton3.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
    _TextButton3.Font = Enum.Font.GothamBold
    _TextButton3.TextSize = 14
    _TextButton3.BorderSizePixel = 0
    _TextButton3.Parent = _Frame4
    Instance.new('UICorner', _TextButton3).CornerRadius = UDim.new(0, 6)

    _TextButton3.MouseButton1Click:Connect(function()
        _ScreenGui2:Destroy()
    end)

    local u18 = false
    local u19 = nil
    local u20 = nil
    local u21 = nil

    local function u24(p22)
        local v23 = p22.Position - u20

        _Frame4.Position = UDim2.new(u21.X.Scale, u21.X.Offset + v23.X, u21.Y.Scale, u21.Y.Offset + v23.Y)
    end

    _TextLabel3.InputBegan:Connect(function(p25)
        if p25.UserInputType == Enum.UserInputType.MouseButton1 then
            u18 = true
            u20 = p25.Position
            u21 = _Frame4.Position

            p25.Changed:Connect(function()
                if p25.UserInputState == Enum.UserInputState.End then
                    u18 = false
                end
            end)
        end
    end)
    _TextLabel3.InputChanged:Connect(function(p26)
        if p26.UserInputType == Enum.UserInputType.MouseMovement then
            u19 = p26
        end
    end)
    game:GetService('UserInputService').InputChanged:Connect(function(p27)
        if p27 == u19 and u18 then
            u24(p27)
        end
    end)
    _TextButton.MouseButton1Click:Connect(function()
        if _TextBox.Text ~= 'iblameaabis' then
            _TextLabel4.Text = 'Invalid key. Please try again.'
        else
            _ScreenGui2:Destroy()

            local u28 = loadstring(game:HttpGetAsync('https://github.com/ActualMasterOogway/Fluent-Renewed/releases/latest/download/Fluent.luau'))()
            local v29 = loadstring(game:HttpGetAsync('https://raw.githubusercontent.com/ActualMasterOogway/Fluent-Renewed/master/Addons/SaveManager.luau'))()
            local v30 = loadstring(game:HttpGetAsync('https://raw.githubusercontent.com/ActualMasterOogway/Fluent-Renewed/master/Addons/InterfaceManager.luau'))()
            local u31 = u28:CreateWindow({
                Title = 'Enchanted Hub | Muscle Legends | v1.0.0',
                SubTitle = 'Pc Version || By iblameaabis',
                TabWidth = 160,
                Size = UDim2.fromOffset(1087, 690.5),
                Resize = true,
                MinSize = Vector2.new(470, 380),
                Acrylic = true,
                Theme = 'VSC Red',
                MinimizeKey = Enum.KeyCode.RightControl,
            })
            local u32 = {
                Rebirth = u31:CreateTab({
                    Title = 'Rebirthing',
                    Icon = 'flame',
                }),
                Teleport = u31:CreateTab({
                    Title = 'Teleport',
                    Icon = 'phosphor-map-pin-bold',
                }),
                AutoFarm = u31:CreateTab({
                    Title = 'Auto Farm',
                    Icon = 'biceps-flexed',
                }),
                Opti = u31:CreateTab({
                    Title = 'Optimizations',
                    Icon = 'phosphor-sparkle-bold',
                }),
                Killing = u31:CreateTab({
                    Title = 'Killing',
                    Icon = 'phosphor-sword-bold',
                }),
                AutoBuy = u31:CreateTab({
                    Title = 'Shop',
                    Icon = 'phosphor-shopping-cart-bold',
                }),
                Stats = u31:CreateTab({
                    Title = 'Stats',
                    Icon = 'circle-plus',
                }),
                Misc = u31:CreateTab({
                    Title = 'Miscellaneus',
                    Icon = 'command',
                }),
                Settings = u31:CreateTab({
                    Title = 'Settings',
                    Icon = 'settings',
                }),
            }

            u32.Rebirth:CreateInput('TargetRebirth', {
                Title = 'Target Rebirth Amount',
                Description = 'Enter your target rebirth goal',
                Default = '1',
                Placeholder = 'Enter amount...',
                Numeric = true,
                Finished = true,
                Callback = function(p33)
                    targetRebirthValue = tonumber(p33) or 1

                    updateStats()
                end,
            })

            local u34 = nil

            u32.Rebirth:CreateToggle('AutoRebirthTarget', {
                Title = 'Auto Rebirth (Target)',
                Description = 'Automatically rebirth until target is reached',
                Default = false,
                Callback = function(p35)
                    if p35 then
                        u34 = task.spawn(function()
                            while task.wait(0.1) do
                                if game.Players.LocalPlayer.leaderstats.Rebirths.Value >= targetRebirthValue then
                                    targetToggle:SetValue(false)

                                    break
                                end

                                game:GetService('ReplicatedStorage').rEvents.rebirthRemote:InvokeServer('rebirthRequest')
                            end
                        end)
                    elseif u34 then
                        task.cancel(u34)

                        u34 = nil
                    end
                end,
            })

            local u36 = nil

            u32.Rebirth:CreateToggle('AutoRebirthInfinite', {
                Title = 'Auto Rebirth (Infinite)',
                Description = 'Continuously rebirth without stopping',
                Default = false,
                Callback = function(p37)
                    if p37 then
                        u36 = task.spawn(function()
                            while task.wait(0.1) do
                                game:GetService('ReplicatedStorage').rEvents.rebirthRemote:InvokeServer('rebirthRequest')
                            end
                        end)
                    elseif u36 then
                        task.cancel(u36)

                        u36 = nil
                    end
                end,
            })

            local u38 = nil

            u32.Rebirth:CreateToggle('AutoSize', {
                Title = 'Auto Size 1',
                Description = 'Sets character size to 1 continuously',
                Default = false,
                Callback = function(p39)
                    if p39 then
                        u38 = task.spawn(function()
                            while task.wait(0) do
                                game:GetService('ReplicatedStorage').rEvents.changeSpeedSizeRemote:InvokeServer('changeSize', 1)
                            end
                        end)
                    elseif u38 then
                        task.cancel(u38)

                        u38 = nil
                    end
                end,
            })

            local u40 = nil

            u32.Rebirth:CreateToggle('KingTeleport', {
                Title = 'Auto Teleport to King',
                Description = 'Continuously teleport to Muscle King',
                Default = false,
                Callback = function(p41)
                    if p41 then
                        u40 = task.spawn(function()
                            while task.wait(0) do
                                if game.Players.LocalPlayer.Character then
                                    game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-8646, 17, -5738))
                                end
                            end
                        end)
                    elseif u40 then
                        task.cancel(u40)

                        u40 = nil
                    end
                end,
            })
            u32.Rebirth:CreateToggle('FrameToggle', {
                Title = 'Hide All Frames',
                Description = 'Toggle ON to hide all game frames',
                Default = false,
                Callback = function(p42)
                    local _ReplicatedStorage = game:GetService('ReplicatedStorage')
                    local v44, v45, v46 = pairs(_ReplicatedStorage:GetChildren())

                    while true do
                        local v47

                        v46, v47 = v44(v45, v46)

                        if v46 == nil then
                            break
                        end
                        if v47.Name:match('Frame$') then
                            v47.Visible = not p42
                        end
                    end
                end,
            })

            local u48 = false

            u32.Rebirth:CreateToggle('Auto Fast', {
                Title = 'Fast Rebirth (Requires 7 New Packs)',
                Description = '',
                Default = false,
                Callback = function(p49)
                    u48 = p49

                    if u48 then
                        spawn(function()
                            local _ReplicatedStorage2 = game:GetService('ReplicatedStorage')
                            local _LocalPlayer = game:GetService('Players').LocalPlayer

                            local function u61()
                                local _petsFolder = _LocalPlayer.petsFolder
                                local v53, v54, v55 = pairs(_petsFolder:GetChildren())

                                while true do
                                    local v56

                                    v55, v56 = v53(v54, v55)

                                    if v55 == nil then
                                        break
                                    end
                                    if v56:IsA('Folder') then
                                        local v57, v58, v59 = pairs(v56:GetChildren())

                                        while true do
                                            local v60

                                            v59, v60 = v57(v58, v59)

                                            if v59 == nil then
                                                break
                                            end

                                            _ReplicatedStorage2.rEvents.equipPetEvent:FireServer('unequipPet', v60)
                                        end
                                    end
                                end

                                task.wait(0.1)
                            end
                            local function v67(p62)
                                u61()
                                task.wait(0.01)

                                local v63, v64, v65 = pairs(_LocalPlayer.petsFolder.Unique:GetChildren())

                                while true do
                                    local v66

                                    v65, v66 = v63(v64, v65)

                                    if v65 == nil then
                                        break
                                    end
                                    if v66.Name == p62 then
                                        _ReplicatedStorage2.rEvents.equipPetEvent:FireServer('equipPet', v66)
                                    end
                                end
                            end

                            local v68 = u61

                            local function v75(p69)
                                local v70 = workspace.machinesFolder:FindFirstChild(p69)

                                if not v70 then
                                    local v71, v72, v73 = pairs(workspace:GetChildren())

                                    while true do
                                        local v74

                                        v73, v74 = v71(v72, v73)

                                        if v73 == nil then
                                            break
                                        end
                                        if v74:IsA('Folder') and v74.Name:find('machines') then
                                            v70 = v74:FindFirstChild(p69)

                                            if v70 then
                                                break
                                            end
                                        end
                                    end
                                end

                                return v70
                            end
                            local function v77()
                                local _VirtualInputManager = game:GetService('VirtualInputManager')

                                _VirtualInputManager:SendKeyEvent(true, 'E', false, game)
                                task.wait(0.1)
                                _VirtualInputManager:SendKeyEvent(false, 'E', false, game)
                            end

                            while u48 do
                                local v78 = 10000 + 5000 * _LocalPlayer.leaderstats.Rebirths.Value

                                if _LocalPlayer.ultimatesFolder:FindFirstChild('Golden Rebirth') then
                                    local _Value = _LocalPlayer.ultimatesFolder['Golden Rebirth'].Value

                                    v78 = math.floor(v78 * (1 - _Value * 0.1))
                                end

                                v68()
                                task.wait(0.1)
                                v67('Swift Samurai')

                                while _LocalPlayer.leaderstats.Strength.Value < v78 do
                                    for _ = 1, 15 do
                                        _LocalPlayer.muscleEvent:FireServer('rep')
                                    end

                                    task.wait()
                                end

                                v68()
                                task.wait(0.1)
                                v67('Tribal Overlord')

                                local _JungleBarLift = v75('Jungle Bar Lift')

                                if _JungleBarLift and _JungleBarLift:FindFirstChild('interactSeat') then
                                    _LocalPlayer.Character.HumanoidRootPart.CFrame = _JungleBarLift.interactSeat.CFrame * CFrame.new(0, 3, 0)

                                    repeat
                                        task.wait(0.1)
                                        v77()
                                    until _LocalPlayer.Character.Humanoid.Sit
                                end

                                local _Value2 = _LocalPlayer.leaderstats.Rebirths.Value

                                repeat
                                    _ReplicatedStorage2.rEvents.rebirthRemote:InvokeServer('rebirthRequest')
                                    task.wait(0.1)
                                until _Value2 < _LocalPlayer.leaderstats.Rebirths.Value

                                task.wait()
                            end
                        end)
                    end
                end,
            })

            local u82 = {
                ['Tiny Island'] = CFrame.new(-39.091819763183594, 5.9991278648376465, 1886.1307373046875),
                ['Frost Island'] = CFrame.new(-2623.022216796875, 5.84573221206665, -409.0733337402344),
                ['Mythical Island'] = CFrame.new(2250.778076171875, 5.844851970672607, 1073.2266845703125),
                ['Infernal Island'] = CFrame.new(-6758.9638671875, 5.845746040344238, -1284.918701171875),
                ['Legend Island'] = CFrame.new(4603.28173828125, 989.9984130859375, -3897.86572265625),
                ['Muscle King'] = CFrame.new(-8625.9287109375, 15.695758819580078, -5730.47216796875),
                ['Ancient Jungle Island'] = CFrame.new(-8642.2529296875, 6.275508880615234, 2380.506591796875),
            }
            local v83, v84, v85 = pairs(u82)
            local v86 = {}
            local u87 = nil

            while true do
                v85 = v83(v84, v85)

                if v85 == nil then
                    break
                end

                table.insert(v86, v85)
            end

            u32.Teleport:CreateDropdown('Teleport Location', {
                Title = 'Select Teleport Location',
                Values = v86,
                Multi = false,
                Default = 1,
            }):OnChanged(function(p88)
                u87 = u82[p88]
            end)
            u32.Teleport:Button({
                Title = 'Teleport',
                Description = 'Teleport to selected location',
                Callback = function()
                    if u87 then
                        local _LocalPlayer2 = game.Players.LocalPlayer;

                        (_LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()):SetPrimaryPartCFrame(u87)
                    else
                        warn('No location selected.')
                    end
                end,
            })

            local u90 = nil

            u32.AutoFarm:CreateToggle('Fast Punch (For Fast Glitch)', {
                Title = 'Fast Punch (For Fast Glitch)',
                Description = '',
                Default = false,
                Callback = function(p91)
                    local _LocalPlayer3 = game.Players.LocalPlayer

                    if p91 then
                        _G.punchanim = true

                        if u90 then
                            u90:Disconnect()
                        end

                        u90 = game:GetService('RunService').Heartbeat:Connect(function()
                            if _G.punchanim then
                                local _Character = _LocalPlayer3.Character

                                if _Character then
                                    local _Humanoid = _Character:FindFirstChildOfClass('Humanoid')
                                    local v95 = _LocalPlayer3.Backpack:FindFirstChild('Punch') or _Character:FindFirstChild('Punch')

                                    if v95 then
                                        local _attackTime = v95:FindFirstChild('attackTime')

                                        if _attackTime then
                                            _attackTime.Value = 0
                                        end
                                        if _Humanoid and v95.Parent ~= _Character then
                                            _Humanoid:EquipTool(v95)
                                        end

                                        v95:Activate()
                                    end
                                end
                            else
                                if u90 then
                                    u90:Disconnect()

                                    u90 = nil
                                end

                                return
                            end
                        end)
                    else
                        _G.punchanim = false

                        if u90 then
                            u90:Disconnect()

                            u90 = nil
                        end

                        local _Punch = _LocalPlayer3.Backpack:FindFirstChild('Punch')
                        local _Character2 = _LocalPlayer3.Character

                        if _Character2 then
                            _Character2 = _LocalPlayer3.Character:FindFirstChild('Punch')
                        end

                        local v99 = _Punch or _Character2

                        if v99 and v99:FindFirstChild('attackTime') then
                            v99.attackTime.Value = 0.35
                        end
                    end
                end,
            })

            local u100 = ''

            u32.AutoFarm:CreateToggle('TinyIslandRock', {
                Title = 'Tiny Island Rock',
                Description = 'Farm rocks at Tiny Island',
                Default = false,
                Callback = function(p101)
                    u100 = 'Tiny Island Rock'
                    getgenv().autoFarm = p101

                    while getgenv().autoFarm do
                        task.wait()

                        if game:GetService('Players').LocalPlayer.Durability.Value >= 0 then
                            local v102, v103, v104 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                            while true do
                                local v105

                                v104, v105 = v102(v103, v104)

                                if v104 == nil then
                                    break
                                end
                                if v105.Name == 'neededDurability' and v105.Value == 0 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                                    firetouchinterest(v105.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                                    firetouchinterest(v105.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                                    firetouchinterest(v105.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                                    firetouchinterest(v105.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                                    gettool()
                                end
                            end
                        end
                    end
                end,
            })
            u32.AutoFarm:CreateToggle('StarterIslandRock', {
                Title = 'Starter Island Rock',
                Description = 'Farm rocks at Starter Island',
                Default = false,
                Callback = function(p106)
                    u100 = 'Starter Island Rock'
                    getgenv().autoFarm = p106

                    while getgenv().autoFarm do
                        task.wait()

                        if game:GetService('Players').LocalPlayer.Durability.Value >= 100 then
                            local v107, v108, v109 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                            while true do
                                local v110

                                v109, v110 = v107(v108, v109)

                                if v109 == nil then
                                    break
                                end
                                if v110.Name == 'neededDurability' and v110.Value == 100 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                                    firetouchinterest(v110.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                                    firetouchinterest(v110.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                                    firetouchinterest(v110.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                                    firetouchinterest(v110.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                                    gettool()
                                end
                            end
                        end
                    end
                end,
            })
            u32.AutoFarm:CreateToggle('LegendBeachRock', {
                Title = 'Legend Beach Rock',
                Description = 'Farm rocks at Legend Beach',
                Default = false,
                Callback = function(p111)
                    u100 = 'Legend Beach Rock'
                    getgenv().autoFarm = p111

                    while getgenv().autoFarm do
                        task.wait()

                        if game:GetService('Players').LocalPlayer.Durability.Value >= 5000 then
                            local v112, v113, v114 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                            while true do
                                local v115

                                v114, v115 = v112(v113, v114)

                                if v114 == nil then
                                    break
                                end
                                if v115.Name == 'neededDurability' and v115.Value == 5000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                                    firetouchinterest(v115.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                                    firetouchinterest(v115.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                                    firetouchinterest(v115.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                                    firetouchinterest(v115.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                                    gettool()
                                end
                            end
                        end
                    end
                end,
            })

            function gettool()
                local v116, v117, v118 = pairs(game.Players.LocalPlayer.Backpack:GetChildren())

                while true do
                    local v119

                    v118, v119 = v116(v117, v118)

                    if v118 == nil then
                        break
                    end
                    if v119.Name == 'Punch' and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
                        game.Players.LocalPlayer.Character.Humanoid:EquipTool(v119)
                    end
                end

                game:GetService('Players').LocalPlayer.muscleEvent:FireServer('punch', 'leftHand')
                game:GetService('Players').LocalPlayer.muscleEvent:FireServer('punch', 'rightHand')
            end

            u32.AutoFarm:CreateToggle('FrostGymRock', {
                Title = 'Frost Gym Rock',
                Description = 'Farm rocks at Frost Gym',
                Default = false,
                Callback = function(p120)
                    u100 = 'Frost Gym Rock'
                    getgenv().autoFarm = p120

                    while getgenv().autoFarm do
                        task.wait()

                        if game:GetService('Players').LocalPlayer.Durability.Value >= 150000 then
                            local v121, v122, v123 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                            while true do
                                local v124

                                v123, v124 = v121(v122, v123)

                                if v123 == nil then
                                    break
                                end
                                if v124.Name == 'neededDurability' and v124.Value == 150000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                                    firetouchinterest(v124.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                                    firetouchinterest(v124.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                                    firetouchinterest(v124.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                                    firetouchinterest(v124.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                                    gettool()
                                end
                            end
                        end
                    end
                end,
            })
            u32.AutoFarm:CreateToggle('MythicalGymRock', {
                Title = 'Mythical Gym Rock',
                Description = 'Farm rocks at Mythical Gym',
                Default = false,
                Callback = function(p125)
                    u100 = 'Mythical Gym Rock'
                    getgenv().autoFarm = p125

                    while getgenv().autoFarm do
                        task.wait()

                        if game:GetService('Players').LocalPlayer.Durability.Value >= 400000 then
                            local v126, v127, v128 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                            while true do
                                local v129

                                v128, v129 = v126(v127, v128)

                                if v128 == nil then
                                    break
                                end
                                if v129.Name == 'neededDurability' and v129.Value == 400000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                                    firetouchinterest(v129.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                                    firetouchinterest(v129.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                                    firetouchinterest(v129.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                                    firetouchinterest(v129.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                                    gettool()
                                end
                            end
                        end
                    end
                end,
            })
            u32.AutoFarm:CreateToggle('EternalGymRock', {
                Title = 'Eternal Gym Rock',
                Description = 'Farm rocks at Eternal Gym',
                Default = false,
                Callback = function(p130)
                    u100 = 'Eternal Gym Rock'
                    getgenv().autoFarm = p130

                    while getgenv().autoFarm do
                        task.wait()

                        if game:GetService('Players').LocalPlayer.Durability.Value >= 750000 then
                            local v131, v132, v133 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                            while true do
                                local v134

                                v133, v134 = v131(v132, v133)

                                if v133 == nil then
                                    break
                                end
                                if v134.Name == 'neededDurability' and v134.Value == 750000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                                    firetouchinterest(v134.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                                    firetouchinterest(v134.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                                    firetouchinterest(v134.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                                    firetouchinterest(v134.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                                    gettool()
                                end
                            end
                        end
                    end
                end,
            })
            u32.AutoFarm:CreateToggle('LegendGymRock', {
                Title = 'Legend Gym Rock',
                Description = 'Farm rocks at Legend Gym',
                Default = false,
                Callback = function(p135)
                    u100 = 'Legend Gym Rock'
                    getgenv().autoFarm = p135

                    while getgenv().autoFarm do
                        task.wait()

                        if game:GetService('Players').LocalPlayer.Durability.Value >= 1000000 then
                            local v136, v137, v138 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                            while true do
                                local v139

                                v138, v139 = v136(v137, v138)

                                if v138 == nil then
                                    break
                                end
                                if v139.Name == 'neededDurability' and v139.Value == 1000000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                                    firetouchinterest(v139.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                                    firetouchinterest(v139.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                                    firetouchinterest(v139.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                                    firetouchinterest(v139.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                                    gettool()
                                end
                            end
                        end
                    end
                end,
            })
            u32.AutoFarm:CreateToggle('MuscleKingGymRock', {
                Title = 'Muscle King Gym Rock',
                Description = 'Farm rocks at Muscle King Gym',
                Default = false,
                Callback = function(p140)
                    u100 = 'Muscle King Gym Rock'
                    getgenv().autoFarm = p140

                    while getgenv().autoFarm do
                        task.wait()

                        if game:GetService('Players').LocalPlayer.Durability.Value >= 5000000 then
                            local v141, v142, v143 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                            while true do
                                local v144

                                v143, v144 = v141(v142, v143)

                                if v143 == nil then
                                    break
                                end
                                if v144.Name == 'neededDurability' and v144.Value == 5000000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                                    firetouchinterest(v144.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                                    firetouchinterest(v144.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                                    firetouchinterest(v144.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                                    firetouchinterest(v144.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                                    gettool()
                                end
                            end
                        end
                    end
                end,
            })
            u32.AutoFarm:CreateToggle('AncientJungleRock', {
                Title = 'Ancient Jungle Rock',
                Description = 'Farm rocks at Ancient Jungle',
                Default = false,
                Callback = function(p145)
                    u100 = 'Ancient Jungle Rock'
                    getgenv().autoFarm = p145

                    while getgenv().autoFarm do
                        task.wait()

                        if game:GetService('Players').LocalPlayer.Durability.Value >= 10000000 then
                            local v146, v147, v148 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                            while true do
                                local v149

                                v148, v149 = v146(v147, v148)

                                if v148 == nil then
                                    break
                                end
                                if v149.Name == 'neededDurability' and v149.Value == 10000000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                                    firetouchinterest(v149.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                                    firetouchinterest(v149.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                                    firetouchinterest(v149.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                                    firetouchinterest(v149.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                                    gettool()
                                end
                            end
                        end
                    end
                end,
            })
            u32.AutoFarm:CreateSection('Fast Farm')

            local function u151()
                local _VirtualInputManager2 = game:GetService('VirtualInputManager')

                _VirtualInputManager2:SendKeyEvent(true, 'E', false, game)
                task.wait(0.1)
                _VirtualInputManager2:SendKeyEvent(false, 'E', false, game)
            end
            local function u152()
                while getgenv().working and task.wait() do
                    game:GetService('Players').LocalPlayer.muscleEvent:FireServer('rep')
                end
            end
            local function u154(_, p153)
                if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = p153

                    task.wait(0.001)
                    u151()
                    u152()
                end
            end

            local u155 = {
                ['Bench Press'] = {
                    ['Starter Island'] = CFrame.new(-17.0609932, 3.31417918, -2.48164988),
                    ['Legend Beach'] = CFrame.new(470.334656, 3.31417966, -321.053925),
                    ['Frost Gym'] = CFrame.new(-3013.24194, 39.2158546, -335.036926),
                    ['Mythical Gym'] = CFrame.new(2371.7356, 39.2158546, 1246.31555),
                    ['Eternal Gym'] = CFrame.new(-7176.19141, 45.394104, -1106.31421),
                    ['Legend Gym'] = CFrame.new(4111.91748, 1020.46674, -3799.97217),
                    ['Muscle King Gym'] = CFrame.new(-8590.06152, 46.0167427, -6043.34717),
                    ['Jungle Gym'] = CFrame.new(-8173, 64, 1898),
                },
                Squat = {
                    ['Starter Island'] = CFrame.new(-48.8711243, 3.31417918, -11.8831778),
                    ['Legend Beach'] = CFrame.new(470.334656, 3.31417966, -321.053925),
                    ['Frost Gym'] = CFrame.new(-2933.47998, 29.6399612, -579.946045),
                    ['Mythical Gym'] = CFrame.new(2489.21484, 3.67686629, 849.051025),
                    ['Eternal Gym'] = CFrame.new(-7176.19141, 45.394104, -1106.31421),
                    ['Legend Gym'] = CFrame.new(4304.99023, 987.829956, -4124.2334),
                    ['Muscle King Gym'] = CFrame.new(-8940.12402, 13.1642084, -5699.13477),
                    ['Jungle Gym'] = CFrame.new(-8352, 34, 2878),
                },
                Deadlift = {
                    ['Starter Island'] = CFrame.new(-48.8711243, 3.31417918, -11.8831778),
                    ['Legend Beach'] = CFrame.new(470.334656, 3.31417966, -321.053925),
                    ['Frost Gym'] = CFrame.new(-2933.47998, 29.6399612, -579.946045),
                    ['Mythical Gym'] = CFrame.new(2489.21484, 3.67686629, 849.051025),
                    ['Eternal Gym'] = CFrame.new(-7176.19141, 45.394104, -1106.31421),
                    ['Legend Gym'] = CFrame.new(4304.99023, 987.829956, -4124.2334),
                    ['Muscle King Gym'] = CFrame.new(-8940.12402, 13.1642084, -5699.13477),
                },
                ['Pull Up'] = {
                    ['Starter Island'] = CFrame.new(-33.3047485, 3.31417918, -11.8831778),
                    ['Legend Beach'] = CFrame.new(470.334656, 3.31417966, -321.053925),
                    ['Frost Gym'] = CFrame.new(-2933.47998, 29.6399612, -579.946045),
                    ['Mythical Gym'] = CFrame.new(2489.21484, 3.67686629, 849.051025),
                    ['Eternal Gym'] = CFrame.new(-7176.19141, 45.394104, -1106.31421),
                    ['Legend Gym'] = CFrame.new(4304.99023, 987.829956, -4124.2334),
                    ['Muscle King Gym'] = CFrame.new(-8940.12402, 13.1642084, -5699.13477),
                    ['Jungle Gym'] = CFrame.new(-8666, 34, 2070),
                },
                Boulder = {
                    ['Starter Island'] = CFrame.new(-33.3047485, 3.31417918, -11.8831778),
                    ['Legend Beach'] = CFrame.new(470.334656, 3.31417966, -321.053925),
                    ['Frost Gym'] = CFrame.new(-2933.47998, 29.6399612, -579.946045),
                    ['Mythical Gym'] = CFrame.new(2489.21484, 3.67686629, 849.051025),
                    ['Eternal Gym'] = CFrame.new(-7176.19141, 45.394104, -1106.31421),
                    ['Legend Gym'] = CFrame.new(4304.99023, 987.829956, -4124.2334),
                    ['Muscle King Gym'] = CFrame.new(-8940.12402, 13.1642084, -5699.13477),
                    ['Jungle Gym'] = CFrame.new(-8621, 34, 2684),
                },
            }
            local v156, v157, v158 = ipairs({
                'Bench Press',
                'Squat',
                'Deadlift',
                'Pull Up',
                'Boulder',
            })
            local v159 = {
                'Starter Island',
                'Legend Beach',
                'Frost Gym',
                'Mythical Gym',
                'Eternal Gym',
                'Legend Gym',
                'Muscle King Gym',
                'Jungle Gym',
            }

            while true do
                local u160

                v158, u160 = v156(v157, v158)

                if v158 == nil then
                    break
                end

                u32.AutoFarm:CreateDropdown(u160 .. ' dropdown', {
                    Title = 'Select ' .. u160,
                    Description = 'Choose Your Training Location',
                    Values = v159,
                    Multi = false,
                    Default = 1,
                    Callback = function(p161)
                        _G['select' .. string.lower(string.gsub(u160, ' ', ''))] = p161
                    end,
                })
                u32.AutoFarm:CreateToggle(u160 .. ' Toggle', {
                    Title = 'Farm ' .. u160,
                    Description = 'Auto Trains ' .. u160,
                    Default = false,
                    Callback = function(p162)
                        getgenv().working = p162

                        if p162 then
                            local v163 = _G['select' .. string.lower(string.gsub(u160, ' ', ''))]

                            if u155[u160][v163] then
                                u154(u160, u155[u160][v163])
                            end
                        end
                    end,
                })
            end

            local v164, v165, u166 = pairs({
                ['Swift Samurai'] = 'Equip All Swift Samurai',
                ['Tribal Overlord'] = 'Equip All Tribal Overlord',
                ['Mighty Monster'] = 'Equip All Mighty Monster',
                ['Wild Wizard'] = 'Equip All Wild Wizard',
            })

            local function u176()
                local _petsFolder2 = game:GetService('Players').LocalPlayer:FindFirstChild('petsFolder')

                if _petsFolder2 then
                    local v168, v169, v170 = pairs(_petsFolder2:GetChildren())

                    while true do
                        local v171

                        v170, v171 = v168(v169, v170)

                        if v170 == nil then
                            break
                        end
                        if v171:IsA('Folder') then
                            local v172, v173, v174 = pairs(v171:GetChildren())

                            while true do
                                local v175

                                v174, v175 = v172(v173, v174)

                                if v174 == nil then
                                    break
                                end

                                game:GetService('ReplicatedStorage').rEvents.equipPetEvent:FireServer('unequipPet', v175)
                            end
                        end
                    end
                end
            end

            while true do
                local v177

                u166, v177 = v164(v165, u166)

                if u166 == nil then
                    break
                end

                u32.AutoFarm:CreateButton({
                    Title = v177,
                    Description = '',
                    Callback = function()
                        u176()

                        local v178, v179, v180 = pairs(game:GetService('Players').LocalPlayer.petsFolder.Unique:GetChildren())

                        while true do
                            local v181

                            v180, v181 = v178(v179, v180)

                            if v180 == nil then
                                break
                            end
                            if v181.Name == u166 then
                                game:GetService('ReplicatedStorage').rEvents.equipPetEvent:FireServer('equipPet', v181)
                            end
                        end
                    end,
                })
            end

            u32.Opti:CreateSection('Optimizations For Better Performance')
            u32.Opti:CreateToggle('RemoveTextures', {
                Title = 'Remove Textures',
                Description = '',
                Default = false,
                Callback = function(p182)
                    if p182 then
                        local v183, v184, v185 = pairs(game:GetDescendants())

                        while true do
                            local v186

                            v185, v186 = v183(v184, v185)

                            if v185 == nil then
                                break
                            end
                            if v186:IsA('Decal') or v186:IsA('Texture') then
                                v186.Transparency = 1
                            end
                        end

                        game:GetService('StarterGui'):SetCore('SendNotification', {
                            Title = 'Performance',
                            Text = 'Textures removed!',
                            Duration = 5,
                        })
                    end
                end,
            })
            u32.Opti:CreateToggle('ReduceGraphics', {
                Title = 'Reduce Graphics',
                Description = '',
                Default = false,
                Callback = function(p187)
                    if p187 then
                        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01

                        game:GetService('StarterGui'):SetCore('SendNotification', {
                            Title = 'Performance',
                            Text = 'Graphics reduced!',
                            Duration = 5,
                        })
                    end
                end,
            })
            u32.Opti:CreateToggle('DisableShadows', {
                Title = 'Disable Shadows',
                Description = '',
                Default = false,
                Callback = function(p188)
                    if p188 then
                        game:GetService('Lighting').GlobalShadows = false

                        game:GetService('StarterGui'):SetCore('SendNotification', {
                            Title = 'Performance',
                            Text = 'Shadows disabled!',
                            Duration = 5,
                        })
                    end
                end,
            })
            u32.Opti:CreateToggle('DisableEffects', {
                Title = 'Disable Effects',
                Description = '',
                Default = false,
                Callback = function(p189)
                    if p189 then
                        local v190, v191, v192 = pairs(game:GetDescendants())

                        while true do
                            local v193

                            v192, v193 = v190(v191, v192)

                            if v192 == nil then
                                break
                            end
                            if v193:IsA('ParticleEmitter') or (v193:IsA('Smoke') or (v193:IsA('Fire') or v193:IsA('Sparkles'))) then
                                v193.Enabled = false
                            end
                        end

                        local v194, v195, v196 = pairs(game:GetService('Lighting'):GetChildren())

                        while true do
                            local v197

                            v196, v197 = v194(v195, v196)

                            if v196 == nil then
                                break
                            end
                            if v197:IsA('BlurEffect') or (v197:IsA('SunRaysEffect') or (v197:IsA('ColorCorrectionEffect') or (v197:IsA('BloomEffect') or v197:IsA('DepthOfFieldEffect')))) then
                                v197.Enabled = false
                            end
                        end

                        game:GetService('StarterGui'):SetCore('SendNotification', {
                            Title = 'Performance',
                            Text = 'Effects disabled!',
                            Duration = 5,
                        })
                    end
                end,
            })
            u32.Opti:CreateToggle('SimplifyMaterials', {
                Title = 'Simplify Materials',
                Description = '',
                Default = false,
                Callback = function(p198)
                    if p198 then
                        local v199, v200, v201 = pairs(game:GetDescendants())

                        while true do
                            local v202

                            v201, v202 = v199(v200, v201)

                            if v201 == nil then
                                break
                            end
                            if v202:IsA('BasePart') and not v202:IsA('MeshPart') then
                                v202.Material = Enum.Material.SmoothPlastic

                                if not (v202.Parent and (v202.Parent:FindFirstChild('Humanoid') or v202.Parent.Parent:FindFirstChild('Humanoid'))) then
                                    v202.Reflectance = 0
                                end
                            end
                        end

                        game:GetService('StarterGui'):SetCore('SendNotification', {
                            Title = 'Performance',
                            Text = 'Materials simplified!',
                            Duration = 5,
                        })
                    end
                end,
            })
            u32.Opti:CreateToggle('RemoveFog', {
                Title = 'Remove Fog',
                Description = '',
                Default = false,
                Callback = function(p203)
                    if p203 then
                        game:GetService('Lighting').FogEnd = 10000000000

                        game:GetService('StarterGui'):SetCore('SendNotification', {
                            Title = 'Performance',
                            Text = 'Fog removed!',
                            Duration = 5,
                        })
                    end
                end,
            })
            u32.Opti:CreateToggle('AdvancedAntiLag', {
                Title = 'Anti Lag (Advanced)',
                Description = '',
                Default = false,
                Callback = function(p204)
                    if p204 then
                        local v205, v206, v207 = pairs(game:GetDescendants())

                        while true do
                            local v208

                            v207, v208 = v205(v206, v207)

                            if v207 == nil then
                                break
                            end
                            if v208:IsA('Decal') or v208:IsA('Texture') then
                                v208:Destroy()
                            end
                        end

                        local _Terrain = workspace:FindFirstChildOfClass('Terrain')

                        if _Terrain then
                            _Terrain.WaterWaveSize = 0
                            _Terrain.WaterWaveSpeed = 0
                            _Terrain.WaterReflectance = 0
                            _Terrain.WaterTransparency = 1
                            _Terrain.Decorations = false
                        end

                        local v210, v211, v212 = pairs(workspace:GetDescendants())

                        while true do
                            local v213

                            v212, v213 = v210(v211, v212)

                            if v212 == nil then
                                break
                            end
                            if v213:IsA('Explosion') or v213:IsA('Debris') then
                                v213:Destroy()
                            elseif v213:IsA('BasePart') and v213.Name:lower():find('debris') then
                                v213:Destroy()
                            end
                        end

                        local v214, v215, v216 = pairs(game:GetDescendants())

                        while true do
                            local v217

                            v216, v217 = v214(v215, v216)

                            if v216 == nil then
                                break
                            end
                            if v217:IsA('PointLight') or (v217:IsA('SurfaceLight') or v217:IsA('SpotLight')) then
                                v217.Enabled = false
                            end
                        end

                        local v218, v219, v220 = pairs(workspace:GetDescendants())

                        while true do
                            local v221

                            v220, v221 = v218(v219, v220)

                            if v220 == nil then
                                break
                            end
                            if v221:IsA('Sound') then
                                v221:Stop()
                            end
                        end

                        print('Anti-Lag Activated')
                    end
                end,
            })
            u32.Opti:CreateToggle('UltraFPSBooster', {
                Title = 'Ultra FPS Booster',
                Description = '',
                Default = false,
                Callback = function(p222)
                    if p222 then
                        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
                        settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01
                        settings().Rendering.EagerBulkExecution = true
                        settings().Rendering.ReloadAssets = false

                        local _Lighting = game:GetService('Lighting')

                        _Lighting.GlobalShadows = false
                        _Lighting.FogEnd = 10000000000
                        _Lighting.Brightness = 0
                        _Lighting.EnvironmentDiffuseScale = 0
                        _Lighting.EnvironmentSpecularScale = 0

                        local v224, v225, v226 = ipairs(game:GetDescendants())

                        while true do
                            local v227

                            v226, v227 = v224(v225, v226)

                            if v226 == nil then
                                break
                            end
                            if v227:IsA('ParticleEmitter') or (v227:IsA('Trail') or (v227:IsA('Smoke') or (v227:IsA('Fire') or v227:IsA('Sparkles')))) then
                                v227:Destroy()
                            elseif v227:IsA('PointLight') or (v227:IsA('SpotLight') or v227:IsA('SurfaceLight')) then
                                v227.Enabled = false
                            end
                        end

                        local v228, v229, v230 = pairs(game:GetDescendants())

                        while true do
                            local v231

                            v230, v231 = v228(v229, v230)

                            if v230 == nil then
                                break
                            end
                            if v231:IsA('Sound') then
                                v231:Stop()

                                v231.Volume = 0
                            end
                        end

                        local v232, v233, v234 = ipairs(game:GetDescendants())

                        while true do
                            local v235

                            v234, v235 = v232(v233, v234)

                            if v234 == nil then
                                break
                            end
                            if v235:IsA('Decal') or v235:IsA('Texture') then
                                v235:Destroy()
                            end
                        end

                        local _Terrain2 = workspace:FindFirstChildOfClass('Terrain')

                        if _Terrain2 then
                            _Terrain2.WaterWaveSize = 0
                            _Terrain2.WaterWaveSpeed = 0
                            _Terrain2.WaterReflectance = 0
                            _Terrain2.WaterTransparency = 1
                            _Terrain2.Decorations = false
                        end

                        local _LocalPlayer4 = game.Players.LocalPlayer
                        local _PlayerGui = _LocalPlayer4:FindFirstChild('PlayerGui')

                        if _PlayerGui then
                            local v239, v240, v241 = ipairs(_PlayerGui:GetDescendants())

                            while true do
                                local v242

                                v241, v242 = v239(v240, v241)

                                if v241 == nil then
                                    break
                                end
                                if v242:IsA('TextLabel') or (v242:IsA('ImageLabel') or v242:IsA('ImageButton')) then
                                    v242.Visible = false
                                end
                            end
                        end

                        local v243, v244, v245 = ipairs(_LocalPlayer4.Character:GetChildren())

                        while true do
                            local v246

                            v245, v246 = v243(v244, v245)

                            if v245 == nil then
                                break
                            end
                            if v246:IsA('Accessory') or v246:IsA('Clothing') then
                                v246:Destroy()
                            end
                        end

                        local _Humanoid2 = _LocalPlayer4.Character:FindFirstChildWhichIsA('Humanoid')

                        if _Humanoid2 then
                            local v248, v249, v250 = pairs(_Humanoid2:GetPlayingAnimationTracks())

                            while true do
                                local v251

                                v250, v251 = v248(v249, v250)

                                if v250 == nil then
                                    break
                                end

                                v251:Stop()
                            end
                        end

                        print('Ultra FPS Boost applied')
                    end
                end,
            })
            u32.Opti:CreateToggle('FullOptimization', {
                Title = 'Full Optimization',
                Description = '',
                Default = false,
                Callback = function(p252)
                    if p252 then
                        local v253, v254, v255 = pairs(game:GetDescendants())

                        while true do
                            local v256

                            v255, v256 = v253(v254, v255)

                            if v255 == nil then
                                break
                            end
                            if v256:IsA('ParticleEmitter') or (v256:IsA('Smoke') or (v256:IsA('Fire') or v256:IsA('Sparkles'))) then
                                v256.Enabled = false
                            end
                        end

                        local _Lighting2 = game:GetService('Lighting')

                        _Lighting2.GlobalShadows = false
                        _Lighting2.FogEnd = 9000000000
                        _Lighting2.Brightness = 0
                        settings().Rendering.QualityLevel = 1

                        local v258, v259, v260 = pairs(game:GetDescendants())

                        while true do
                            local v261

                            v260, v261 = v258(v259, v260)

                            if v260 == nil then
                                break
                            end
                            if v261:IsA('Decal') or v261:IsA('Texture') then
                                v261.Transparency = 1
                            elseif v261:IsA('BasePart') and not v261:IsA('MeshPart') then
                                v261.Material = Enum.Material.SmoothPlastic

                                if not (v261.Parent and (v261.Parent:FindFirstChild('Humanoid') or v261.Parent.Parent:FindFirstChild('Humanoid'))) then
                                    v261.Reflectance = 0
                                end
                            end
                        end

                        local v262, v263, v264 = pairs(_Lighting2:GetChildren())

                        while true do
                            local v265

                            v264, v265 = v262(v263, v264)

                            if v264 == nil then
                                break
                            end
                            if v265:IsA('BlurEffect') or (v265:IsA('SunRaysEffect') or (v265:IsA('ColorCorrectionEffect') or (v265:IsA('BloomEffect') or v265:IsA('DepthOfFieldEffect')))) then
                                v265.Enabled = false
                            end
                        end

                        game:GetService('StarterGui'):SetCore('SendNotification', {
                            Title = 'Optimization',
                            Text = 'Full optimization applied!',
                            Duration = 5,
                        })
                    end
                end,
            })
            u32.Killing:CreateToggle(' ', {
                Title = 'Auto Punch',
                Default = false,
                Callback = function(p266)
                    _G.punchanim = p266

                    if p266 then
                        task.spawn(function()
                            local _LocalPlayer5 = game.Players.LocalPlayer
                            local _Punch2 = _LocalPlayer5.Backpack:FindFirstChild('Punch')

                            if not _Punch2 then
                                _Punch2 = _LocalPlayer5.Character:FindFirstChild('Punch')
                            end

                            while _G.punchanim and _Punch2 do
                                if _Punch2.Parent ~= _LocalPlayer5.Character then
                                    _Punch2.Parent = _LocalPlayer5.Character
                                end

                                _Punch2:Activate()
                                task.wait()

                                _Punch2 = _LocalPlayer5.Backpack:FindFirstChild('Punch') or _LocalPlayer5.Character:FindFirstChild('Punch')
                            end
                        end)
                    end
                end,
            })
            u32.Killing:CreateToggle(' ', {
                Title = 'Fast Punch',
                Default = false,
                Callback = function(p269)
                    local _LocalPlayer6 = game.Players.LocalPlayer
                    local v271 = _LocalPlayer6.Backpack:FindFirstChild('Punch') or _LocalPlayer6.Character:FindFirstChild('Punch')

                    if v271 and v271:FindFirstChild('attackTime') then
                        v271.attackTime.Value = p269 and 0.0001 or 0.2
                    end
                end,
            })
            u32.Killing:CreateToggle(' ', {
                Title = 'Auto Kill Everyone',
                Description = 'Auto Kills All Players',
                Default = false,
                Callback = function(p272)
                    _G.autoKillActive = p272

                    if p272 then
                        task.spawn(function()
                            while _G.autoKillActive do
                                local _LocalPlayer7 = game.Players.LocalPlayer
                                local _Character3 = _LocalPlayer7.Character

                                if _Character3 then
                                    _Character3 = _LocalPlayer7.Character:FindFirstChild('RightHand')
                                end

                                local _Character4 = _LocalPlayer7.Character

                                if _Character4 then
                                    _Character4 = _LocalPlayer7.Character:FindFirstChild('LeftHand')
                                end

                                local v276, v277, v278 = ipairs(game.Players:GetPlayers())

                                while true do
                                    local v279

                                    v278, v279 = v276(v277, v278)

                                    if v278 == nil then
                                        break
                                    end
                                    if v279 ~= _LocalPlayer7 and v279.Character then
                                        local _HumanoidRootPart = v279.Character:FindFirstChild('HumanoidRootPart')

                                        if _HumanoidRootPart and (_Character3 and _Character4) then
                                            firetouchinterest(_Character3, _HumanoidRootPart, 1)
                                            firetouchinterest(_Character4, _HumanoidRootPart, 1)
                                            firetouchinterest(_Character3, _HumanoidRootPart, 0)
                                            firetouchinterest(_Character4, _HumanoidRootPart, 0)
                                        end
                                    end
                                end

                                task.wait(0.1)
                            end
                        end)
                    end
                end,
            })
            u32.Killing:CreateToggle(' ', {
                Title = 'Fast Kill',
                Description = 'Makes The Killing Fast ASF!',
                Default = false,
                Callback = function(p281)
                    _G.fastKill = p281

                    if p281 then
                        task.spawn(function()
                            while _G.fastKill do
                                local _LocalPlayer8 = game.Players.LocalPlayer
                                local v283 = game.Players:GetPlayers()
                                local v284, v285, v286 = pairs(v283)

                                while true do
                                    local v287

                                    v286, v287 = v284(v285, v286)

                                    if v286 == nil then
                                        break
                                    end
                                    if v287 ~= _LocalPlayer8 and v287.Character then
                                        local _HumanoidRootPart2 = v287.Character:FindFirstChild('HumanoidRootPart')
                                        local _Character5 = _LocalPlayer8.Character

                                        if _Character5 then
                                            _Character5 = _LocalPlayer8.Character:FindFirstChild('RightHand')
                                        end

                                        local _Character6 = _LocalPlayer8.Character

                                        if _Character6 then
                                            _Character6 = _LocalPlayer8.Character:FindFirstChild('LeftHand')
                                        end
                                        if _HumanoidRootPart2 and (_Character5 and _Character6) then
                                            firetouchinterest(_Character5, _HumanoidRootPart2, 1)
                                            firetouchinterest(_Character6, _HumanoidRootPart2, 1)
                                            firetouchinterest(_Character5, _HumanoidRootPart2, 0)
                                            firetouchinterest(_Character6, _HumanoidRootPart2, 0)
                                        end
                                    end
                                end

                                task.wait(0.05)
                            end
                        end)
                    end
                end,
            })
            u32.Killing:CreateToggle(' ', {
                Title = 'Auto Good Karma',
                Description = 'Only Kills Good Karma',
                Default = false,
                Callback = function(p291)
                    autoGoodKarma = p291

                    if p291 then
                        task.spawn(function()
                            while autoGoodKarma do
                                local _LocalPlayer9 = game.Players.LocalPlayer
                                local _Character7 = _LocalPlayer9.Character

                                if _Character7 then
                                    _Character7 = _LocalPlayer9.Character:FindFirstChild('RightHand')
                                end

                                local _Character8 = _LocalPlayer9.Character

                                if _Character8 then
                                    _Character8 = _LocalPlayer9.Character:FindFirstChild('LeftHand')
                                end

                                local v295, v296, v297 = ipairs(game.Players:GetPlayers())

                                while true do
                                    local v298

                                    v297, v298 = v295(v296, v297)

                                    if v297 == nil then
                                        break
                                    end
                                    if v298 ~= _LocalPlayer9 then
                                        local _evilKarma = v298:FindFirstChild('evilKarma')
                                        local _goodKarma = v298:FindFirstChild('goodKarma')

                                        if _evilKarma and (_goodKarma and _evilKarma.Value > _goodKarma.Value) then
                                            local _Character9 = v298.Character

                                            if _Character9 then
                                                _Character9 = v298.Character:FindFirstChild('HumanoidRootPart')
                                            end
                                            if _Character9 then
                                                firetouchinterest(_Character7, _Character9, 1)
                                                firetouchinterest(_Character8, _Character9, 1)
                                                firetouchinterest(_Character7, _Character9, 0)
                                                firetouchinterest(_Character8, _Character9, 0)
                                            end
                                        end
                                    end
                                end

                                task.wait(0.1)
                            end
                        end)
                    end
                end,
            })
            u32.Killing:CreateToggle(' ', {
                Title = 'Auto Bad Karma',
                Description = 'Only Kills Bad Karma',
                Default = false,
                Callback = function(p302)
                    autoBadKarma = p302

                    if p302 then
                        task.spawn(function()
                            while autoBadKarma do
                                local _LocalPlayer10 = game.Players.LocalPlayer
                                local _Character10 = _LocalPlayer10.Character

                                if _Character10 then
                                    _Character10 = _LocalPlayer10.Character:FindFirstChild('RightHand')
                                end

                                local _Character11 = _LocalPlayer10.Character

                                if _Character11 then
                                    _Character11 = _LocalPlayer10.Character:FindFirstChild('LeftHand')
                                end

                                local v306, v307, v308 = ipairs(game.Players:GetPlayers())

                                while true do
                                    local v309

                                    v308, v309 = v306(v307, v308)

                                    if v308 == nil then
                                        break
                                    end
                                    if v309 ~= _LocalPlayer10 then
                                        local _evilKarma2 = v309:FindFirstChild('evilKarma')
                                        local _goodKarma2 = v309:FindFirstChild('goodKarma')

                                        if _goodKarma2 and (_evilKarma2 and _goodKarma2.Value > _evilKarma2.Value) then
                                            local _Character12 = v309.Character

                                            if _Character12 then
                                                _Character12 = v309.Character:FindFirstChild('HumanoidRootPart')
                                            end
                                            if _Character12 then
                                                firetouchinterest(_Character10, _Character12, 1)
                                                firetouchinterest(_Character11, _Character12, 1)
                                                firetouchinterest(_Character10, _Character12, 0)
                                                firetouchinterest(_Character11, _Character12, 0)
                                            end
                                        end
                                    end
                                end

                                task.wait(0.1)
                            end
                        end)
                    end
                end,
            })
            u32.Killing:Button({
                Title = 'Auto Whitelist Friends',
                Description = 'Whitelist all your friends in the server',
                Callback = function()
                    local _LocalPlayer11 = game.Players.LocalPlayer

                    table.clear(whitelist)

                    local v314, v315, v316 = ipairs(game.Players:GetPlayers())

                    while true do
                        local u317

                        v316, u317 = v314(v315, v316)

                        if v316 == nil then
                            break
                        end

                        pcall(function()
                            if _LocalPlayer11:IsFriendsWith(u317.UserId) then
                                whitelist[u317.Name] = true
                            end
                        end)
                    end

                    local v318, v319, v320 = pairs(whitelist)
                    local v321 = {}

                    while true do
                        v320 = v318(v319, v320)

                        if v320 == nil then
                            break
                        end

                        table.insert(v321, v320)
                    end

                    Dropdown:Set(v321)
                    print('Friends Whitelisted:', v321)
                end,
            })

            local v322, v323, v324 = ipairs({
                {
                    name = 'RepSpeed',
                    title = '+5% Rep Speed',
                    description = '+5% Rep Speed',
                },
                {
                    name = 'PetSlot',
                    title = '+1 Pet Slot',
                    description = '+1 Pet Slot',
                },
                {
                    name = 'ItemCapacity',
                    title = '+10 Item Capacity',
                    description = '+10 Item Capacity',
                },
                {
                    name = 'DailySpin',
                    title = '+1 Daily Spin',
                    description = '+1 Daily Spin',
                },
                {
                    name = 'ChestRewards',
                    title = 'x2 Chest Rewards',
                    description = 'x2 Chest Rewards',
                },
                {
                    name = 'QuestRewards',
                    title = 'x2 Quest Rewards',
                    description = 'x2 Quest Rewards',
                },
                {
                    name = 'MuscleMind',
                    title = 'Muscle Mind',
                    description = 'Muscle Mind',
                },
                {
                    name = 'JungleSwift',
                    title = 'Jungle Swift',
                    description = 'Jungle Swift',
                },
                {
                    name = 'InfernalHealth',
                    title = 'Infernal Health',
                    description = 'Infernal Health',
                },
                {
                    name = 'GalaxyGains',
                    title = 'Galaxy Gains',
                    description = 'Galaxy Gains',
                },
                {
                    name = 'DemonDamage',
                    title = 'Demon Damage',
                    description = 'Demon Damage',
                },
                {
                    name = 'GoldenRebirth',
                    title = 'Golden Rebirth',
                    description = 'Golden Rebirth',
                },
            })

            local function v332(p325, p326, p327)
                return u32.AutoBuy:CreateToggle(p325, {
                    Title = p326,
                    Default = false,
                    Callback = function(p328)
                        if p328 then
                            local v329 = u31
                            local _Dialog = v329.Dialog
                            local v331 = {
                                Title = 'WARNING: ' .. p326,
                                Content = 'Do You Still Want To Buy? ' .. p327 .. '?',
                                Buttons = {
                                    {
                                        Title = 'Confirm',
                                        Callback = function()
                                            game:GetService('ReplicatedStorage').rEvents.ultimatesRemote:InvokeServer('upgradeUltimate', p325)
                                        end,
                                    },
                                    {
                                        Title = 'Cancel',
                                        Callback = function()
                                            task.wait(0.1)
                                            u28.Options[p325]:SetValue(false)
                                        end,
                                    },
                                },
                            }

                            _Dialog(v329, v331)
                        end
                    end,
                })
            end

            while true do
                local v333

                v324, v333 = v322(v323, v324)

                if v324 == nil then
                    break
                end

                print('Creating blackiez for', v333.name)
                v332(v333.name, v333.title, v333.description)
            end

            u32.Stats:AddSection('Stats Gained')

            local function u335(p334)
                if p334 >= 1000000000000000 then
                    return string.format('%.1fQa', p334 / 1000000000000000)
                elseif p334 >= 1000000000000 then
                    return string.format('%.1fT', p334 / 1000000000000)
                elseif p334 >= 1000000000 then
                    return string.format('%.1fB', p334 / 1000000000)
                elseif p334 >= 1000000 then
                    return string.format('%.1fM', p334 / 1000000)
                elseif p334 >= 1000 then
                    return string.format('%.1fK', p334 / 1000)
                else
                    return tostring(p334)
                end
            end

            local u336 = {
                TimeSpent = u32.Stats:CreateParagraph('TimeSpent', {
                    Title = 'Time Spent',
                    Content = 'Time spent in this server: 00:00',
                    TitleAlignment = 'Middle',
                    ContentAlignment = Enum.TextXAlignment.Left,
                }),
                StrengthGained = u32.Stats:CreateParagraph('StrengthGained', {
                    Title = 'Strength',
                    Content = 'Strength gained: 0',
                    TitleAlignment = 'Middle',
                    ContentAlignment = Enum.TextXAlignment.Center,
                }),
                DurabilityGained = u32.Stats:CreateParagraph('DurabilityGained', {
                    Title = 'Durability',
                    Content = 'Durability gained: 0',
                    TitleAlignment = 'Middle',
                    ContentAlignment = Enum.TextXAlignment.Right,
                }),
                AgilityGained = u32.Stats:CreateParagraph('AgilityGained', {
                    Title = 'Agility',
                    Content = 'Agility gained: 0',
                    TitleAlignment = 'Middle',
                    ContentAlignment = Enum.TextXAlignment.Left,
                }),
                KillsGained = u32.Stats:CreateParagraph('KillsGained', {
                    Title = 'Kills',
                    Content = 'Kills gained: 0',
                    TitleAlignment = 'Middle',
                    ContentAlignment = Enum.TextXAlignment.Center,
                }),
                EvilKarmaGained = u32.Stats:CreateParagraph('EvilKarmaGained', {
                    Title = 'Evil Karma',
                    Content = 'Evil Karma gained: 0',
                    TitleAlignment = 'Middle',
                    ContentAlignment = Enum.TextXAlignment.Right,
                }),
                GoodKarmaGained = u32.Stats:CreateParagraph('GoodKarmaGained', {
                    Title = 'Good Karma',
                    Content = 'Good Karma gained: 0',
                    TitleAlignment = 'Middle',
                    ContentAlignment = Enum.TextXAlignment.Left,
                }),
            }

            (function()
                local _LocalPlayer12 = game.Players.LocalPlayer

                if _LocalPlayer12 then
                    local _leaderstats = _LocalPlayer12:WaitForChild('leaderstats')
                    local _Strength = _leaderstats:WaitForChild('Strength')
                    local _Durability = _LocalPlayer12:WaitForChild('Durability')
                    local _Agility = _LocalPlayer12:WaitForChild('Agility')
                    local _Kills = _leaderstats:WaitForChild('Kills')
                    local _evilKarma3 = _LocalPlayer12:WaitForChild('evilKarma')
                    local _goodKarma3 = _LocalPlayer12:WaitForChild('goodKarma')
                    local _Value3 = _Strength.Value
                    local _Value4 = _Durability.Value
                    local _Value5 = _Agility.Value
                    local _Value6 = _Kills.Value
                    local _Value7 = _evilKarma3.Value
                    local _Value8 = _goodKarma3.Value
                    local u351 = tick()

                    local function v352()
                        u336.StrengthGained:SetContent('Strength gained: ' .. u335(_Strength.Value - _Value3))
                        u336.DurabilityGained:SetContent('Durability gained: ' .. u335(_Durability.Value - _Value4))
                        u336.AgilityGained:SetContent('Agility gained: ' .. u335(_Agility.Value - _Value5))
                        u336.KillsGained:SetContent('Kills gained: ' .. u335(_Kills.Value - _Value6))
                        u336.EvilKarmaGained:SetContent('Evil Karma gained: ' .. u335(_evilKarma3.Value - _Value7))
                        u336.GoodKarmaGained:SetContent('Good Karma gained: ' .. u335(_goodKarma3.Value - _Value8))
                    end
                    local function v356()
                        local v353 = tick() - u351
                        local v354 = math.floor(v353 / 60)
                        local v355 = math.floor(v353 % 60)

                        u336.TimeSpent:SetContent(string.format('Time spent in this server: %02d:%02d', v354, v355))
                    end

                    _Strength.Changed:Connect(v352)
                    _Durability.Changed:Connect(v352)
                    _Agility.Changed:Connect(v352)
                    _Kills.Changed:Connect(v352)
                    _evilKarma3.Changed:Connect(v352)
                    _goodKarma3.Changed:Connect(v352)
                    game:GetService('RunService').Heartbeat:Connect(v356)
                    v352()
                end
            end)()
            u32.Misc:CreateButton({
                Title = 'Permanent Shift Lock',
                Callback = function()
                    loadstring(game:HttpGet('https://pastebin.com/raw/CjNsnSDy'))()
                end,
            })
            u32.Misc:CreateButton({
                Title = 'Anti AFK',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/evxncodes/mainroblox/main/anti-afk', true))()
                end,
            })

            local u357 = 16

            u32.Misc:CreateInput('Input', {
                Title = 'Speed Input',
                Default = tostring(u357),
                Placeholder = 'Enter Speed',
                Numeric = true,
                Finished = false,
                Callback = function(p358)
                    local v359 = tonumber(p358)

                    if v359 then
                        u357 = v359

                        print('Speed set to:', u357)

                        if Options.MyToggle.Value then
                            applySpeed()
                        end
                    end
                end,
            })

            local _SpeedToggle = u32.Misc:CreateToggle('SpeedToggle', {
                Title = 'Enable Speed',
                Default = false,
            })

            local function u364()
                local _LocalPlayer13 = game.Players.LocalPlayer

                if _LocalPlayer13 then
                    local _Character13 = _LocalPlayer13.Character
                    local v363 = _Character13 and _Character13:FindFirstChildOfClass('Humanoid')

                    if v363 then
                        v363.WalkSpeed = Options.MyToggle.Value and u357 or 16
                    end
                end
            end

            _SpeedToggle:OnChanged(function()
                print('Toggle changed:', Options.MyToggle.Value)
                u364()
            end)
            game.Players.LocalPlayer.CharacterAdded:Connect(function(p365)
                p365:WaitForChild('Humanoid')

                if Options.MyToggle.Value then
                    task.wait(0.1)
                    u364()
                end
            end)
            u32.Misc:CreateToggle('Toggle_InfiniteJump', {
                Title = 'Infinite Jump',
                Default = false,
            }):OnChanged(function()
                if Options.Toggle_InfiniteJump.Value then
                    local _UserInputService = game:GetService('UserInputService')
                    local _LocalPlayer14 = game.Players.LocalPlayer
                    local _Humanoid3 = (_LocalPlayer14.Character or _LocalPlayer14.CharacterAdded:Wait()):WaitForChild('Humanoid')

                    _G.InfiniteJumpConnection = _UserInputService.JumpRequest:Connect(function()
                        if Options.Toggle_InfiniteJump.Value then
                            _Humanoid3:ChangeState(Enum.HumanoidStateType.Jumping)
                        end
                    end)

                    print('Infinite Jump enabled')
                else
                    if _G.InfiniteJumpConnection then
                        _G.InfiniteJumpConnection:Disconnect()

                        _G.InfiniteJumpConnection = nil
                    end

                    print('Infinite Jump disabled')
                end
            end)
            u32.Misc:CreateToggle('Toggle_NoClip', {
                Title = 'No Clip',
                Default = false,
            }):OnChanged(function()
                local _RunService = game:GetService('RunService')
                local _LocalPlayer15 = game.Players.LocalPlayer

                if Options.Toggle_NoClip.Value then
                    _G.NoclipConnection = _RunService.Stepped:Connect(function()
                        local _Character14 = _LocalPlayer15.Character

                        if _Character14 then
                            local v372, v373, v374 = pairs(_Character14:GetDescendants())

                            while true do
                                local v375

                                v374, v375 = v372(v373, v374)

                                if v374 == nil then
                                    break
                                end
                                if v375:IsA('BasePart') and v375.CanCollide then
                                    v375.CanCollide = false
                                end
                            end
                        end
                    end)

                    print('No Clip enabled')
                else
                    if _G.NoclipConnection then
                        _G.NoclipConnection:Disconnect()

                        _G.NoclipConnection = nil
                    end

                    print('No Clip disabled')
                end
            end)
            v29:SetLibrary(u28)
            v30:SetLibrary(u28)
            v29:IgnoreThemeSettings()
            v29:SetIgnoreIndexes({})
            v30:SetFolder('FluentScriptHub')
            v29:SetFolder('FluentScriptHub/specific-game')
            v30:BuildInterfaceSection(u32.Settings)
            v29:BuildConfigSection(u32.Settings)
            u31:SelectTab(1)
            u28:Notify({
                Title = 'Enchanted Hub',
                Content = 'PC Version Loaded!',
                Duration = 1,
            })
            v29:LoadAutoloadConfig()
            print('Correct key. Proceeding...')
        end
    end)
    _TextButton2.MouseButton1Click:Connect(function()
        setclipboard('https://rekonise.com/get-key-of-enchanted-hub-3p3up')
    end)
end)
