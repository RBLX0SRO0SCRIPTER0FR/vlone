
local _RunService = game:GetService('RunService')
local _TweenService = game:GetService('TweenService')

game:GetService('VirtualUser')

local _VirtualInputManager = game:GetService('VirtualInputManager')

game:GetService('TeleportService')

local _LocalPlayer = game.Players.LocalPlayer
local u5 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local v6 = u5
local u7 = u5.WaitForChild(v6, 'HumanoidRootPart')

TweenInfo.new(1, Enum.EasingStyle.Linear)

local v8 = u5

u5.WaitForChild(v8, 'Humanoid')
game:GetService('UserInputService')
game:GetService('HttpService')

local function u15(p9, p10)
    if u5 and u5:FindFirstChild('HumanoidRootPart') then
        local _HumanoidRootPart = u5.HumanoidRootPart
        local v12 = CFrame.new(p9)
        local v13 = (_HumanoidRootPart.Position - p9).Magnitude / p10
        local v14 = _TweenService:Create(_HumanoidRootPart, TweenInfo.new(v13, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {CFrame = v12})

        v14:Play()

        return v14
    end
end

if getgenv().Config.Performance['Safe Mode'] then
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Pixeluted/adoniscries/main/Source.lua', true))()
end

task.spawn(function()
    while wait(0.1) do
        settings():GetService('NetworkSettings').IncomingReplicationLag = 0.15
    end
end)

getgenv().farm = true

task.wait(1)

if game.PlaceId ~= 3978370137 then
    if game.PlaceId == 1730877806 then
        spawn(function()
            while wait(1.25) do
                if getgenv().PublicServer ~= true then
                    pcall(function()
                        wait(2)

                        local v16 = {
                            getgenv().Config['Private Code'],
                        }

                        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('reserved'):InvokeServer(unpack(v16))
                    end)
                end
            end
        end)
        spawn(function()
            while wait(3) do
                if getgenv().PublicServer ~= true then
                    pcall(function()
                        local _Regular = game:GetService('Players').LocalPlayer.PlayerGui.chooseType.Frame.Options.Regular

                        if _Regular then
                            local v18 = getconnections(_Regular.MouseButton1Click)
                            local v19, v20, v21 = pairs(v18)

                            while true do
                                local v22

                                v21, v22 = v19(v20, v21)

                                if v21 == nil then
                                    break
                                end

                                v22:Fire()
                            end
                        end
                    end)
                end
            end
        end)
    end
else
    game:GetService('Players').LocalPlayer.Idled:connect(function()
        game:GetService('VirtualUser'):Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        wait(1)
        game:GetService('VirtualUser'):Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    end)

    if getgenv().Config.Performance['White Screen'] then
        _RunService:Set3dRenderingEnabled(false)
    else
        _RunService:Set3dRenderingEnabled(true)
    end

    local function v29(p23)
        local _d, v25, v26 = p23:gmatch('"([^"]+)":(%d+)')
        local v27 = {}

        while true do
            local v28

            v26, v28 = _d(v25, v26)

            if v26 == nil then
                break
            end

            v27[v26] = tonumber(v28)
        end

        return v27
    end

    spawn(function()
        while wait(0.1) and getgenv().farm do
            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('stats'):FireServer(unpack({
                'GunMastery',
                nil,
                1,
            }))
        end
    end)
    spawn(function()
        while game.PlaceId == 3978370137 do
            game:GetService('Players').LocalPlayer.PlayerGui.HealthBars[tostring(game:GetService('Players').LocalPlayer.Name)].NameT.Text = 'Winter Hub Premium'

            if game.Workspace.PlayerCharacters[tostring(game.Players.LocalPlayer.Name)]:FindFirstChild('FallDamage') then
                game.Workspace.PlayerCharacters[tostring(game.Players.LocalPlayer.Name)].FallDamage:Destroy()
            end

            task.wait(1)
        end
    end)

    getgenv().fallSpeed = 0.01
    getgenv().AntiFall = _RunService.Heartbeat:Connect(function()
        if u5 and (u5:FindFirstChild('Humanoid') and u5.Humanoid:GetState() == Enum.HumanoidStateType.Freefall) then
            u5.HumanoidRootPart.Velocity = Vector3.new(0, -getgenv().fallSpeed, 0)
        end
    end)

    local _Text = game:GetService('Players').LocalPlayer.PlayerGui.HUD.Main.Bars.Experience.Detail.Level.Text
    local u31 = tonumber(string.sub(_Text, 7, string.len(_Text)))

    if game.Workspace.NPCs:FindFirstChild('Bandit') then
        getgenv().AtFishman = false
        getgenv().IsStarter = true
    elseif game.Workspace.NPCs:FindFirstChild('Fishman Karate User') then
        getgenv().IsStarter = false
        getgenv().AtFishman = true

        print('fishman island detected')
    end

    task.wait(1)

    if getgenv().IsStarter then
        local v32 = tostring('Stats' .. game.Players.LocalPlayer.Name)
        local u33 = v29((tostring(game:GetService('ReplicatedStorage')[v32].Inventory.Inventory.Value)))
        local _Rifle = (function(p34)
            return u33[p34] or 0
        end)('Rifle')
        local v36 = game:GetService('Players').LocalPlayer.PlayerGui.HUD.Main.Peli.TextLabel.Text:gsub(',', '')
        local v37 = tonumber(string.sub(v36, 3, string.len(v36)))
        local u38 = Vector3.new(955.5250244140625, 5.037651538848877, 1145.3916015625)
        local v39 = Vector3.new(980.4105834960938, 5.912651538848877, 1132.950439453125)

        task.wait(1)

        if _Rifle >= 1 then
            if not game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle') then
                game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Tools'):InvokeServer(unpack({
                    'equip',
                    'Rifle',
                }))
            end

            task.wait(0.5)

            function TPtoFishman()
                u15(Vector3.new(5638.4609375, -93.96235656738281, -16611.19140625), 150).Completed:Connect(function()
                    task.wait(5)

                    if game.Workspace.NPCs:FindFirstChild('Fishman Karate User') then
                        getgenv().AtFishman = true
                    else
                        task.wait(2.5)
                        TPtoFishman()
                    end
                end)
            end

            u15(Vector3.new(931.2430419921875, 5.69999885559082, 879.5681762695313), 50).Completed:Wait()
            u15(Vector3.new(931.2430419921875, -5.69999885559082, 879.5681762695313), 50).Completed:Wait()
            u15(Vector3.new(5679.55908203125, -5.38095760345459, -16434.591796875), 52).Completed:Wait()
            u15(Vector3.new(5682.76953125, 4.037662982940674, -16458.93359375), 65).Completed:Wait()
            TPtoFishman()
            task.wait(1)

            repeat
                wait()
            until getgenv().AtFishman

            u15(Vector3.new(7976.1630859375, -2152.831787109375, -17074.53125), 65).Completed:Connect(function()
                task.wait(0.5)
                game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('SetSpawn'):FireServer()
                task.wait(0.5)
            end)
            print('Start farm')

            if not game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle') then
                game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Tools'):InvokeServer(unpack({
                    'equip',
                    'Rifle',
                }))
            end

            task.wait(0.1)

            local _ = {}

            u38(function()
                while getgenv().farm do
                    if game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle') then
                        local _Rifle2 = game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle')

                        game.Players.LocalPlayer.Character.Humanoid:UnequipTools()
                        game.Players.LocalPlayer.Character.Humanoid:EquipTool(_Rifle2)
                    elseif not game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle') then
                        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Tools'):InvokeServer(unpack({
                            'equip',
                            'Rifle',
                        }))
                    end

                    wait(0.5)
                end
            end)
            game.Players.LocalPlayer.Character.Humanoid:UnequipTools()
            task.wait(0.5)

            local _Rifle3 = game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle')

            if _Rifle3 and game.Workspace.NPCs:FindFirstChild('Fishman Karate User') then
                game.Players.LocalPlayer.Character.Humanoid:EquipTool(_Rifle3)
                task.wait(2)
                _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, true, game, 0)
                task.wait(0.1)
                _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, false, game, 0)
                task.wait(1)
                _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, true, game, 0)
                task.wait(0.1)
                _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, false, game, 0)
                task.wait(2)
            end

            u15(Vector3.new(7852.03369140625, -2152.86865234375, -16983.2734375), 65).Completed:Wait()
            u15(Vector3.new(7822.67529296875, -2159.86865234375, -17139.80859375), 65).Completed:Wait()
            task.spawn(function()
                while getgenv().farm do
                    local _Text2 = game.Players.LocalPlayer.PlayerGui.HUD.Main.Bars.Experience.Detail.Level.Text

                    if tonumber(string.sub(_Text2, 7, string.len(_Text2))) >= 190 and not game.Players.LocalPlayer.PlayerGui.Quest.Enabled then
                        u15(Vector3.new(7733.62841796875, -2175.868408203125, -17222.77734375), 60).Completed:Wait()
                        task.wait(0.1)
                        game:GetService('ReplicatedStorage').Events.Quest:InvokeServer(unpack({
                            {
                                'takequest',
                                'Help becky',
                            },
                        }))
                        task.wait(0.25)
                        u15(Vector3.new(7822.67529296875, -2159.86865234375, -17139.80859375), 65).Completed:Wait()
                    end

                    task.wait(1)
                end
            end)
            task.spawn(function()
                while getgenv().farm do
                    if game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle') then
                        game.Players.LocalPlayer.Character.Humanoid:EquipTool(game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle'))
                    end

                    game:GetService('ReplicatedStorage').Events.CIcklcon.gunFunctions:InvokeServer(unpack({
                        'reload',
                        {
                            Gun = 'Rifle',
                        },
                    }))
                    task.wait(0.1)

                    if game.Workspace.NPCs:WaitForChild('Fishman Karate User'):FindFirstChild('Head') and game.Workspace.NPCs:FindFirstChild('Fishman Karate User'):FindFirstChild('Humanoid').Health > 0 then
                        local v43 = {
                            'fire',
                            {
                                Start = game.Workspace.CurrentCamera.CFrame,
                                Gun = 'Rifle',
                                joe = 'true',
                                Position = game.Workspace.NPCs:WaitForChild('Fishman Karate User').Head.Position,
                            },
                        }

                        game:GetService('ReplicatedStorage').Events.CIcklcon:FireServer(unpack(v43))
                    end
                end
            end)
            u38(function()
                while wait(1) do
                    local v44 = tonumber(string.sub(game:GetService('Players').LocalPlayer.PlayerGui.HUD.Main.Peli.TextLabel.Text:gsub(',', ''), 3, string.len(game:GetService('Players').LocalPlayer.PlayerGui.HUD.Main.Peli.TextLabel.Text:gsub(',', ''))))

                    if not game:GetService('Players').LocalPlayer.PlayerGui.Modes.Frame.GeneralBars.Buso.Visible and (u31 >= 80 and 25000 <= v44) then
                        getgenv().farm = false
                        getgenv().getBuso = true
                    end
                end
            end)
            u38(function()
                while wait(0.1) do
                    if getgenv().getBuso then
                        repeat
                            wait()
                        until not getgenv().farm

                        if game.Workspace.NPCs:FindFirstChild('Fishman Karate User') or game.Workspace.NPCs:FindFirstChild('Becky') then
                            u15(Vector3.new(u7.Position.X, u7.Position.Y + 80, u7.Position.Z), 3000).Completed:Wait()
                            u15(Vector3.new(8581.4716796875, u7.Position.Y, -17088.537109375), 65).Completed:Wait()
                        end

                        game.Players.LocalPlayer.Character.Humanoid:UnequipTools()

                        local _Rifle4 = game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle')

                        if _Rifle4 then
                            game.Players.LocalPlayer.Character.Humanoid:EquipTool(_Rifle4)
                            task.wait(2)
                            _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, true, game, 0)
                            _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, false, game, 0)
                            task.wait(0.5)
                            _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, true, game, 0)
                            _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, false, game, 0)

                            if tonumber(string.sub(game:GetService('Players').LocalPlayer.PlayerGui.HUD.Main.Bars.Experience.Detail.Level.Text, 7, #game:GetService('Players').LocalPlayer.PlayerGui.HUD.Main.Bars.Experience.Detail.Level.Text)) >= 80 then
                                local _Position = u7.Position

                                game:GetService('ReplicatedStorage')

                                local u47 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
                                local v48 = u47
                                local v49 = u47.WaitForChild(v48, 'HumanoidRootPart')

                                u38(function()
                                    while wait(1.25) and autoBuso.Value do
                                        local v50 = game:GetService('Players').LocalPlayer.Character or game:GetService('Players').LocalPlayer.CharacterAdded:Wait()
                                        local v51 = {
                                            'Sky Walk2',
                                            {
                                                char = v50,
                                                cf = v50:WaitForChild('HumanoidRootPart').CFrame,
                                            },
                                        }

                                        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Skill'):InvokeServer(unpack(v51))
                                    end
                                end)

                                getgenv().fallSpeed = 0.01
                                getgenv().AntiFall = _RunService.Heartbeat:Connect(function()
                                    if u47 and (u47:FindFirstChild('Humanoid') and autoBuso.Value and u47.Humanoid:GetState() == Enum.HumanoidStateType.Freefall) then
                                        u47.HumanoidRootPart.Velocity = Vector3.new(0, -getgenv().fallSpeed, 0)
                                    end
                                end)

                                u15(Vector3.new(_Position.X, 500, _Position.Z), 6000).Completed:Wait()
                                u15(Vector3.new(-6382.95947265625, 500.4823532104492, 1802.1962890625), 40).Completed:Wait()
                                u15(Vector3.new(-6382.95947265625, 500.4823532104492, 1802.1962890625), 6000).Completed:Wait()
                                u15(Vector3.new(-6565.357421875, 500.48231506347656, 1995.443603515625), 70).Completed:Wait()
                                u15(Vector3.new(-6565.357421875, 169.4822998046875, 1995.443603515625), 6000).Completed:Wait()
                                game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Quest'):InvokeServer(unpack({
                                    {
                                        'takequest',
                                        'Road to Armament',
                                    },
                                }))
                                task.wait(1)
                                u15(Vector3.new(-6565.357421875, 500.48231506347656, 1995.443603515625), 3000).Completed:Wait()
                                u15(Vector3.new(-6787.23291015625, 500.48231506347656, 2023.3067626953125), 80).Completed:Wait()
                                u15(Vector3.new(-6787.24853515625, 84.83236694335938, 2029.2176513671875), 6000).Completed:Wait()
                                task.wait(1.5)

                                v49.CFrame = CFrame.new(v49.Position, v49.Position + (Vector3.new(0, 0, 10000) - v49.Position).unit)

                                wait(0.5)

                                local _ = {}

                                game.Players.LocalPlayer.Character.Humanoid:UnequipTools()
                                task.wait(0.5)

                                local _Rifle5 = game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle')

                                if _Rifle5 then
                                    game.Players.LocalPlayer.Character.Humanoid:EquipTool(_Rifle5)
                                    task.wait(2)
                                    _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, true, game, 0)
                                    task.wait(0.1)
                                    _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, false, game, 0)
                                    task.wait(1)
                                    _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, true, game, 0)
                                    task.wait(0.1)
                                    _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, false, game, 0)
                                    task.wait(2)
                                end

                                task.spawn(function()
                                    while Options.autoBuso.Value do
                                        if game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle') then
                                            game.Players.LocalPlayer.Character.Humanoid:EquipTool(game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle'))
                                        end

                                        game:GetService('ReplicatedStorage').Events.CIcklcon.gunFunctions:InvokeServer(unpack({
                                            'reload',
                                            {
                                                Gun = 'Rifle',
                                            },
                                        }))
                                        task.wait(0.1)

                                        if game.Workspace.NPCs:WaitForChild('Fishman Karate User'):FindFirstChild('Head') and game.Workspace.NPCs:FindFirstChild('Fishman Karate User'):FindFirstChild('Humanoid').Health > 0 then
                                            local v53 = {
                                                'fire',
                                                {
                                                    Start = game.Workspace.CurrentCamera.CFrame,
                                                    Gun = 'Rifle',
                                                    joe = 'true',
                                                    Position = game.Workspace.NPCs:WaitForChild('Yeti').Head.Position,
                                                },
                                            }

                                            game:GetService('ReplicatedStorage').Events.CIcklcon:FireServer(unpack(v53))
                                        end

                                        task.wait(0.1)
                                    end
                                end)
                                u38(function()
                                    while wait(1) do
                                        if game:GetService('Players').LocalPlayer.PlayerGui.Modes.Frame.GeneralBars.Buso.Visible then
                                            getgenv().farm = true
                                            getgenv().autoBuso = false

                                            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('KnockedOut'):FireServer(unpack({
                                                'self',
                                            }))
                                        end
                                    end
                                end)
                            end
                        end
                    end
                end
            end)
        elseif 300 <= v37 and getgenv().IsStarter then
            u15(u38, 75).Completed:Wait()
            u15(v39, 80).Completed:Wait()
            task.wait(0.2)

            local v54 = {
                workspace:WaitForChild('BuyableItems'):WaitForChild('Rifle'),
                1,
            }

            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Shop'):InvokeServer(unpack(v54))
            task.wait(1)
        else
            local v55 = {
                Vector3.new(1018.872802734375, 10.16976547241211, 1125.7366943359375),
                Vector3.new(1054.3089599609375, 7.044766902923584, 1219.970458984375),
                Vector3.new(998.4519653320313, 10.169764518737793, 1245.376708984375),
                Vector3.new(941.1746215820313, 9.761739730834961, 1266.9261474609375),
                Vector3.new(893.37109375, 27.044761657714844, 1216.872314453125),
                Vector3.new(908.5928344726563, 82.2781753540039, 984.9365844726563),
                Vector3.new(1005.4070434570313, 81.99517059326172, 984.6062622070313),
                Vector3.new(955.5250244140625, 5.037651538848877, 1145.3916015625),
            }
            local v56 = 1

            while wait(0.1) do
                if #v55 < v56 then
                    local v57 = game:GetService('Players').LocalPlayer.PlayerGui.HUD.Main.Peli.TextLabel.Text:gsub(',', '')

                    if tonumber(string.sub(v57, 3, string.len(v57))) >= 300 then
                        break
                    end

                    v56 = 1
                end

                u15(v55[v56], 75).Completed:Wait()
                print('Got chest: ' .. v56)
                _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
                wait(0.75)
                _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)

                v56 = v56 + 1
            end

            u15(u38, 60).Completed:Wait()
            u15(v39, 80).Completed:Wait()

            local v58 = {
                workspace:WaitForChild('BuyableItems'):WaitForChild('Rifle'),
                1,
            }

            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Shop'):InvokeServer(unpack(v58))
            task.wait(2)

            if not game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle') then
                game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Tools'):InvokeServer(unpack({
                    'equip',
                    'Rifle',
                }))
            end

            task.wait(5)
        end

        function TPtoFishman()
            u15(Vector3.new(5638.4609375, -93.96235656738281, -16611.19140625), 150).Completed:Connect(function()
                task.wait(5)

                if game.Workspace.NPCs:FindFirstChild('Fishman Karate User') then
                    getgenv().AtFishman = true
                else
                    task.wait(3)
                    TPtoFishman()
                end
            end)
        end

        u15(Vector3.new(931.2430419921875, 5.69999885559082, 879.5681762695313), 50).Completed:Connect(function()
            u15(Vector3.new(931.2430419921875, -5.69999885559082, 879.5681762695313), 50).Completed:Connect(function()
                u15(Vector3.new(5679.55908203125, -5.38095760345459, -16434.591796875), 52).Completed:Connect(function()
                    u15(Vector3.new(5682.76953125, 4.037662982940674, -16458.93359375), 65).Completed:Connect(function()
                        TPtoFishman()
                    end)
                end)
            end)
        end)

        repeat
            wait()
        until getgenv().AtFishman

        u15(Vector3.new(7976.1630859375, -2152.831787109375, -17074.53125), 65).Completed:Connect(function()
            task.wait(0.5)
            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('SetSpawn'):FireServer()
            task.wait(1)
        end)
        print('Start farm')

        local _ = {}

        u38(function()
            while getgenv().farm do
                if game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle') then
                    local _Rifle6 = game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle')

                    game.Players.LocalPlayer.Character.Humanoid:UnequipTools()
                    game.Players.LocalPlayer.Character.Humanoid:EquipTool(_Rifle6)
                end

                wait(0.5)
            end
        end)
        game.Players.LocalPlayer.Character.Humanoid:UnequipTools()
        task.wait(0.5)

        local _Rifle7 = game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle')

        if _Rifle7 and game.Workspace.NPCs:FindFirstChild('Fishman Karate User') then
            game.Players.LocalPlayer.Character.Humanoid:EquipTool(_Rifle7)
            task.wait(2)
            _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, true, game, 0)
            task.wait(0.1)
            _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, false, game, 0)
            task.wait(1)
            _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, true, game, 0)
            task.wait(0.1)
            _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, false, game, 0)
            task.wait(2)
        end

        u15(Vector3.new(7852.03369140625, -2152.86865234375, -16983.2734375), 65).Completed:Wait()
        u15(Vector3.new(7822.67529296875, -2159.86865234375, -17139.80859375), 65).Completed:Wait()
        task.spawn(function()
            while getgenv().farm do
                local _Text3 = game.Players.LocalPlayer.PlayerGui.HUD.Main.Bars.Experience.Detail.Level.Text

                if tonumber(string.sub(_Text3, 7, string.len(_Text3))) >= 190 and not game.Players.LocalPlayer.PlayerGui.Quest.Enabled then
                    u15(Vector3.new(7733.62841796875, -2175.868408203125, -17222.77734375), 60).Completed:Wait()
                    task.wait(0.1)
                    game:GetService('ReplicatedStorage').Events.Quest:InvokeServer(unpack({
                        {
                            'takequest',
                            'Help becky',
                        },
                    }))
                    task.wait(0.25)
                    u15(Vector3.new(7822.67529296875, -2159.86865234375, -17139.80859375), 65).Completed:Wait()
                end

                task.wait(1)
            end
        end)
        task.spawn(function()
            while getgenv().farm do
                if game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle') then
                    game.Players.LocalPlayer.Character.Humanoid:EquipTool(game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle'))
                end

                game:GetService('ReplicatedStorage').Events.CIcklcon.gunFunctions:InvokeServer(unpack({
                    'reload',
                    {
                        Gun = 'Rifle',
                    },
                }))
                task.wait(0.1)

                if game.Workspace.NPCs:WaitForChild('Fishman Karate User'):FindFirstChild('Head') and game.Workspace.NPCs:FindFirstChild('Fishman Karate User'):FindFirstChild('Humanoid').Health > 0 then
                    local v62 = {
                        'fire',
                        {
                            Start = game.Workspace.CurrentCamera.CFrame,
                            Gun = 'Rifle',
                            joe = 'true',
                            Position = game.Workspace.NPCs:WaitForChild('Fishman Karate User').Head.Position,
                        },
                    }

                    game:GetService('ReplicatedStorage').Events.CIcklcon:FireServer(unpack(v62))
                end
            end
        end)
        u38(function()
            while wait(1) do
                local v63 = tonumber(string.sub(game:GetService('Players').LocalPlayer.PlayerGui.HUD.Main.Peli.TextLabel.Text:gsub(',', ''), 3, string.len(game:GetService('Players').LocalPlayer.PlayerGui.HUD.Main.Peli.TextLabel.Text:gsub(',', ''))))

                if not game:GetService('Players').LocalPlayer.PlayerGui.Modes.Frame.GeneralBars.Buso.Visible and (u31 >= 80 and 25000 <= v63) then
                    getgenv().farm = false
                    getgenv().getBuso = true
                end
            end
        end)
        u38(function()
            while wait(0.1) do
                if getgenv().getBuso then
                    repeat
                        wait()
                    until not getgenv().farm

                    if game.Workspace.NPCs:FindFirstChild('Fishman Karate User') or game.Workspace.NPCs:FindFirstChild('Becky') then
                        u15(Vector3.new(u7.Position.X, u7.Position.Y + 80, u7.Position.Z), 3000).Completed:Wait()
                        u15(Vector3.new(8581.4716796875, u7.Position.Y, -17088.537109375), 65).Completed:Wait()
                    end

                    game.Players.LocalPlayer.Character.Humanoid:UnequipTools()

                    local _Rifle8 = game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle')

                    if _Rifle8 then
                        game.Players.LocalPlayer.Character.Humanoid:EquipTool(_Rifle8)
                        task.wait(2)
                        _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, true, game, 0)
                        _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, false, game, 0)
                        task.wait(0.5)
                        _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, true, game, 0)
                        _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, false, game, 0)

                        if tonumber(string.sub(game:GetService('Players').LocalPlayer.PlayerGui.HUD.Main.Bars.Experience.Detail.Level.Text, 7, #game:GetService('Players').LocalPlayer.PlayerGui.HUD.Main.Bars.Experience.Detail.Level.Text)) >= 80 then
                            local _Position2 = u7.Position

                            game:GetService('ReplicatedStorage')

                            local _HumanoidRootPart2 = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')

                            u38(function()
                                while wait(1.25) and autoBuso.Value do
                                    local v67 = game:GetService('Players').LocalPlayer.Character or game:GetService('Players').LocalPlayer.CharacterAdded:Wait()
                                    local v68 = {
                                        'Sky Walk2',
                                        {
                                            char = v67,
                                            cf = v67:WaitForChild('HumanoidRootPart').CFrame,
                                        },
                                    }

                                    game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Skill'):InvokeServer(unpack(v68))
                                end
                            end)
                            u15(Vector3.new(_Position2.X, 500, _Position2.Z), 6000).Completed:Wait()
                            u15(Vector3.new(-6382.95947265625, 500.4823532104492, 1802.1962890625), 40).Completed:Wait()
                            u15(Vector3.new(-6382.95947265625, 500.4823532104492, 1802.1962890625), 6000).Completed:Wait()
                            u15(Vector3.new(-6565.357421875, 500.48231506347656, 1995.443603515625), 70).Completed:Wait()
                            u15(Vector3.new(-6565.357421875, 169.4822998046875, 1995.443603515625), 6000).Completed:Wait()
                            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Quest'):InvokeServer(unpack({
                                {
                                    'takequest',
                                    'Road to Armament',
                                },
                            }))
                            task.wait(1)
                            u15(Vector3.new(-6565.357421875, 500.48231506347656, 1995.443603515625), 3000).Completed:Wait()
                            u15(Vector3.new(-6787.23291015625, 500.48231506347656, 2023.3067626953125), 80).Completed:Wait()
                            u15(Vector3.new(-6787.24853515625, 84.83236694335938, 2029.2176513671875), 6000).Completed:Wait()
                            task.wait(1.5)

                            _HumanoidRootPart2.CFrame = CFrame.new(_HumanoidRootPart2.Position, _HumanoidRootPart2.Position + (Vector3.new(0, 0, 10000) - _HumanoidRootPart2.Position).unit)

                            wait(0.5)

                            local _ = {}

                            game.Players.LocalPlayer.Character.Humanoid:UnequipTools()
                            task.wait(0.5)

                            local _Rifle9 = game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle')

                            if _Rifle9 then
                                game.Players.LocalPlayer.Character.Humanoid:EquipTool(_Rifle9)
                                task.wait(2)
                                _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, true, game, 0)
                                task.wait(0.1)
                                _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, false, game, 0)
                                task.wait(1)
                                _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, true, game, 0)
                                task.wait(0.1)
                                _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, false, game, 0)
                                task.wait(2)
                            end

                            task.spawn(function()
                                while Options.autoBuso.Value do
                                    if game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle') then
                                        game.Players.LocalPlayer.Character.Humanoid:EquipTool(game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle'))
                                    end

                                    game:GetService('ReplicatedStorage').Events.CIcklcon.gunFunctions:InvokeServer(unpack({
                                        'reload',
                                        {
                                            Gun = 'Rifle',
                                        },
                                    }))
                                    task.wait(0.1)

                                    if game.Workspace.NPCs:WaitForChild('Fishman Karate User'):FindFirstChild('Head') and game.Workspace.NPCs:FindFirstChild('Fishman Karate User'):FindFirstChild('Humanoid').Health > 0 then
                                        local v70 = {
                                            'fire',
                                            {
                                                Start = game.Workspace.CurrentCamera.CFrame,
                                                Gun = 'Rifle',
                                                joe = 'true',
                                                Position = game.Workspace.NPCs:WaitForChild('Yeti').Head.Position,
                                            },
                                        }

                                        game:GetService('ReplicatedStorage').Events.CIcklcon:FireServer(unpack(v70))
                                    end

                                    task.wait(0.1)
                                end
                            end)
                            u38(function()
                                while wait(1) do
                                    if game:GetService('Players').LocalPlayer.PlayerGui.Modes.Frame.GeneralBars.Buso.Visible then
                                        getgenv().farm = true
                                        getgenv().autoBuso = false

                                        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('KnockedOut'):FireServer(unpack({
                                            'self',
                                        }))
                                    end
                                end
                            end)
                        end
                    end
                end
            end
        end)
    elseif getgenv().AtFishman then
        print('Start farm')

        if not game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle') then
            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Tools'):InvokeServer(unpack({
                'equip',
                'Rifle',
            }))
        end

        task.wait(0.1)

        local _ = {}

        spawn(function()
            while getgenv().farm do
                if game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle') then
                    local _Rifle10 = game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle')

                    game.Players.LocalPlayer.Character.Humanoid:UnequipTools()
                    game.Players.LocalPlayer.Character.Humanoid:EquipTool(_Rifle10)
                elseif not game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle') then
                    game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Tools'):InvokeServer(unpack({
                        'equip',
                        'Rifle',
                    }))
                end

                wait(0.5)
            end
        end)
        game.Players.LocalPlayer.Character.Humanoid:UnequipTools()
        task.wait(0.5)

        local _Rifle11 = game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle')

        if _Rifle11 and game.Workspace.NPCs:FindFirstChild('Fishman Karate User') then
            game.Players.LocalPlayer.Character.Humanoid:EquipTool(_Rifle11)
            task.wait(2)
            _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, true, game, 0)
            task.wait(0.1)
            _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, false, game, 0)
            task.wait(1)
            _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, true, game, 0)
            task.wait(0.1)
            _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, false, game, 0)
            task.wait(2)
        end

        u15(Vector3.new(7852.03369140625, -2152.86865234375, -16983.2734375), 65).Completed:Wait()
        u15(Vector3.new(7822.67529296875, -2159.86865234375, -17139.80859375), 65).Completed:Wait()
        task.spawn(function()
            while getgenv().farm do
                local _Text4 = game.Players.LocalPlayer.PlayerGui.HUD.Main.Bars.Experience.Detail.Level.Text

                if tonumber(string.sub(_Text4, 7, string.len(_Text4))) >= 190 and not game.Players.LocalPlayer.PlayerGui.Quest.Enabled then
                    u15(Vector3.new(7733.62841796875, -2175.868408203125, -17222.77734375), 60).Completed:Wait()
                    task.wait(0.1)
                    game:GetService('ReplicatedStorage').Events.Quest:InvokeServer(unpack({
                        {
                            'takequest',
                            'Help becky',
                        },
                    }))
                    task.wait(0.25)
                    u15(Vector3.new(7822.67529296875, -2159.86865234375, -17139.80859375), 65).Completed:Wait()
                end

                task.wait(1)
            end
        end)
        task.spawn(function()
            while getgenv().farm do
                if game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle') then
                    game.Players.LocalPlayer.Character.Humanoid:EquipTool(game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle'))
                end

                game:GetService('ReplicatedStorage').Events.CIcklcon.gunFunctions:InvokeServer(unpack({
                    'reload',
                    {
                        Gun = 'Rifle',
                    },
                }))
                task.wait(0.1)

                if game.Workspace.NPCs:WaitForChild('Fishman Karate User'):FindFirstChild('Head') and game.Workspace.NPCs:FindFirstChild('Fishman Karate User'):FindFirstChild('Humanoid').Health > 0 then
                    local v74 = {
                        'fire',
                        {
                            Start = game.Workspace.CurrentCamera.CFrame,
                            Gun = 'Rifle',
                            joe = 'true',
                            Position = game.Workspace.NPCs:WaitForChild('Fishman Karate User').Head.Position,
                        },
                    }

                    game:GetService('ReplicatedStorage').Events.CIcklcon:FireServer(unpack(v74))
                end
            end
        end)
        spawn(function()
            while wait(1) do
                local v75 = tonumber(string.sub(game:GetService('Players').LocalPlayer.PlayerGui.HUD.Main.Peli.TextLabel.Text:gsub(',', ''), 3, string.len(game:GetService('Players').LocalPlayer.PlayerGui.HUD.Main.Peli.TextLabel.Text:gsub(',', ''))))

                if not game:GetService('Players').LocalPlayer.PlayerGui.Modes.Frame.GeneralBars.Buso.Visible and (u31 >= 80 and 25000 <= v75) then
                    getgenv().farm = false
                    getgenv().getBuso = true
                end
            end
        end)
        spawn(function()
            while wait(0.1) do
                if getgenv().getBuso then
                    repeat
                        wait()
                    until not getgenv().farm

                    if game.Workspace.NPCs:FindFirstChild('Fishman Karate User') or game.Workspace.NPCs:FindFirstChild('Becky') then
                        u15(Vector3.new(u7.Position.X, u7.Position.Y + 80, u7.Position.Z), 3000).Completed:Wait()
                        u15(Vector3.new(8581.4716796875, u7.Position.Y, -17088.537109375), 65).Completed:Wait()
                    end

                    game.Players.LocalPlayer.Character.Humanoid:UnequipTools()

                    local _Rifle12 = game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle')

                    if _Rifle12 then
                        game.Players.LocalPlayer.Character.Humanoid:EquipTool(_Rifle12)
                        task.wait(2)
                        _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, true, game, 0)
                        _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, false, game, 0)
                        task.wait(0.5)
                        _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, true, game, 0)
                        _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, false, game, 0)

                        if tonumber(string.sub(game:GetService('Players').LocalPlayer.PlayerGui.HUD.Main.Bars.Experience.Detail.Level.Text, 7, #game:GetService('Players').LocalPlayer.PlayerGui.HUD.Main.Bars.Experience.Detail.Level.Text)) >= 80 then
                            local _Position3 = u7.Position

                            game:GetService('ReplicatedStorage')

                            local u78 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
                            local v79 = u78
                            local v80 = u78.WaitForChild(v79, 'HumanoidRootPart')

                            spawn(function()
                                while wait(1.25) and autoBuso.Value do
                                    local v81 = game:GetService('Players').LocalPlayer.Character or game:GetService('Players').LocalPlayer.CharacterAdded:Wait()
                                    local v82 = {
                                        'Sky Walk2',
                                        {
                                            char = v81,
                                            cf = v81:WaitForChild('HumanoidRootPart').CFrame,
                                        },
                                    }

                                    game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Skill'):InvokeServer(unpack(v82))
                                end
                            end)

                            getgenv().fallSpeed = 0.01
                            getgenv().AntiFall = _RunService.Heartbeat:Connect(function()
                                if u78 and (u78:FindFirstChild('Humanoid') and autoBuso.Value and u78.Humanoid:GetState() == Enum.HumanoidStateType.Freefall) then
                                    u78.HumanoidRootPart.Velocity = Vector3.new(0, -getgenv().fallSpeed, 0)
                                end
                            end)

                            u15(Vector3.new(_Position3.X, 500, _Position3.Z), 6000).Completed:Wait()
                            u15(Vector3.new(-6382.95947265625, 500.4823532104492, 1802.1962890625), 40).Completed:Wait()
                            u15(Vector3.new(-6382.95947265625, 500.4823532104492, 1802.1962890625), 6000).Completed:Wait()
                            u15(Vector3.new(-6565.357421875, 500.48231506347656, 1995.443603515625), 70).Completed:Wait()
                            u15(Vector3.new(-6565.357421875, 169.4822998046875, 1995.443603515625), 6000).Completed:Wait()
                            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Quest'):InvokeServer(unpack({
                                {
                                    'takequest',
                                    'Road to Armament',
                                },
                            }))
                            task.wait(1)
                            u15(Vector3.new(-6565.357421875, 500.48231506347656, 1995.443603515625), 3000).Completed:Wait()
                            u15(Vector3.new(-6787.23291015625, 500.48231506347656, 2023.3067626953125), 80).Completed:Wait()
                            u15(Vector3.new(-6787.24853515625, 84.83236694335938, 2029.2176513671875), 6000).Completed:Wait()
                            task.wait(1.5)

                            v80.CFrame = CFrame.new(v80.Position, v80.Position + (Vector3.new(0, 0, 10000) - v80.Position).unit)

                            wait(0.5)

                            local _ = {}

                            game.Players.LocalPlayer.Character.Humanoid:UnequipTools()
                            task.wait(0.5)

                            local _Rifle13 = game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle')

                            if _Rifle13 then
                                game.Players.LocalPlayer.Character.Humanoid:EquipTool(_Rifle13)
                                task.wait(2)
                                _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, true, game, 0)
                                task.wait(0.1)
                                _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, false, game, 0)
                                task.wait(1)
                                _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, true, game, 0)
                                task.wait(0.1)
                                _VirtualInputManager:SendMouseButtonEvent(200, 200, 0, false, game, 0)
                                task.wait(2)
                            end

                            task.spawn(function()
                                while Options.autoBuso.Value do
                                    if game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle') then
                                        game.Players.LocalPlayer.Character.Humanoid:EquipTool(game.Players.LocalPlayer.Backpack:FindFirstChild('Rifle'))
                                    end

                                    game:GetService('ReplicatedStorage').Events.CIcklcon.gunFunctions:InvokeServer(unpack({
                                        'reload',
                                        {
                                            Gun = 'Rifle',
                                        },
                                    }))
                                    task.wait(0.1)

                                    if game.Workspace.NPCs:WaitForChild('Fishman Karate User'):FindFirstChild('Head') and game.Workspace.NPCs:FindFirstChild('Fishman Karate User'):FindFirstChild('Humanoid').Health > 0 then
                                        local v84 = {
                                            'fire',
                                            {
                                                Start = game.Workspace.CurrentCamera.CFrame,
                                                Gun = 'Rifle',
                                                joe = 'true',
                                                Position = game.Workspace.NPCs:WaitForChild('Yeti').Head.Position,
                                            },
                                        }

                                        game:GetService('ReplicatedStorage').Events.CIcklcon:FireServer(unpack(v84))
                                    end

                                    task.wait(0.1)
                                end
                            end)
                            spawn(function()
                                while wait(1) do
                                    if game:GetService('Players').LocalPlayer.PlayerGui.Modes.Frame.GeneralBars.Buso.Visible then
                                        getgenv().farm = true
                                        getgenv().autoBuso = false

                                        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('KnockedOut'):FireServer(unpack({
                                            'self',
                                        }))
                                    end
                                end
                            end)
                        end
                    end
                end
            end
        end)
    end
end
