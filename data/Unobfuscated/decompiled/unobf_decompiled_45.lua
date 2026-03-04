
if game.PlaceId == 16743085090 then
    local v1, v2 = pcall(function()
        loadstring(game:HttpGet('https://gist.githubusercontent.com/ExploiterGuy/9ff1168f825faf779738132e1ae4b97e/raw/73893bf4558f6340eff7b1d8eafe9d5760e01938/Notification%2520UI%2520(Game%2520Name)'))()
    end)

    if not v1 then
        warn('Failed to load notification UI:', v2)
    end

    local v30, v31 = pcall(function()
        local v3 = loadstring(game:HttpGet('https://pastebin.com/raw/WRUyYTdY'))():MakeWindow({
            Name = 'ExploitFin',
            HidePremium = false,
            SaveConfig = true,
            ConfigFolder = 'Config',
        })
        local u4 = v3:MakeTab({
            Name = 'Players',
            Icon = 'rbxassetid://4483345998',
            PremiumOnly = false,
        })
        local _Players = game:GetService('Players')
        local _LocalPlayer = _Players.LocalPlayer;

        (function()
            local v7 = _Players
            local v8, v9, v10 = ipairs(v7:GetPlayers())

            while true do
                local u11

                v10, u11 = v8(v9, v10)

                if v10 == nil then
                    break
                end
                if u11 ~= _LocalPlayer then
                    u4:AddButton({
                        Name = u11.Name,
                        Callback = function()
                            print('Selected player:', u11.Name)

                            local v12 = {
                                _Players:WaitForChild(u11.Name),
                            }

                            game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Trading'):WaitForChild('TradeAccepted'):FireServer(unpack(v12))
                        end,
                    })
                end
            end
        end)()
        _Players.PlayerAdded:Connect(function(p13)
            if p13 ~= _LocalPlayer then
                u4:AddButton({
                    Name = p13.Name,
                    Callback = function()
                        print('Selected player:', p13.Name)

                        local v14 = {
                            _Players:WaitForChild(p13.Name),
                        }

                        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Trading'):WaitForChild('TradeAccepted'):FireServer(unpack(v14))
                    end,
                })
            end
        end)

        local v15 = v3:MakeTab({
            Name = 'Troll',
            Icon = 'rbxassetid://4483345998',
            PremiumOnly = false,
        })
        local _ReplicatedStorage = game:GetService('ReplicatedStorage')
        local _TradeAccepted = _ReplicatedStorage.Remotes.Trading.TradeAccepted
        local _CancelTrade = _ReplicatedStorage.Remotes.Trading.CancelTrade
        local u19 = false

        local function u27()
            local v20 = _Players:GetPlayers()
            local v21, v22, v23 = ipairs(v20)
            local v24 = {}

            while true do
                local v25

                v23, v25 = v21(v22, v23)

                if v23 == nil then
                    break
                end
                if v25 ~= _LocalPlayer then
                    table.insert(v24, v25)
                end
            end

            if #v24 ~= 0 then
                local v26 = v24[math.random(1, #v24)]

                print('Trading with:', v26.Name)
                _TradeAccepted:FireServer(v26)
                task.wait(0.2)
                _CancelTrade:FireServer()
            end
        end
        local function u28()
            while u19 do
                u27()
                task.wait(0.1)
            end
        end

        v15:AddToggle({
            Name = 'Auto Trade Random',
            Default = false,
            Callback = function(p29)
                u19 = p29

                print('Auto Suck:', p29)

                if u19 then
                    u28()
                end
            end,
        })
    end)

    if not v30 then
        warn('Failed to load library:', v31)
    end
else
    game.Players.LocalPlayer:Kick('Play the right game')
end
