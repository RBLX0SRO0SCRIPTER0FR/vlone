
game:GetService('HttpService')

local _Players = game:GetService('Players')
local v2, v3 = pcall(function()
    return game:HttpGet('https://pastebin.com/raw/Ldb82fdz')
end)

if v2 then
    if v3 == 'true' then
        local _Preview = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/UI-Libs/main/discord%20lib.txt'))():Window('nunbug|https://discord.gg/uchbqdJB9p'):Server('Preview', '')
        local _Players2 = game:GetService('Players')
        local _ReplicatedStorage = game:GetService('ReplicatedStorage')
        local _UserInputService = game:GetService('UserInputService')
        local _LocalPlayer = _Players2.LocalPlayer
        local u9 = false
        local u10 = 100
        local u11 = nil
        local u12 = nil

        local function u22()
            u11 = coroutine.create(function()
                while u9 do
                    local _UnlockableTools = _ReplicatedStorage:FindFirstChild('UnlockableTools')

                    if _UnlockableTools then
                        _UnlockableTools = _ReplicatedStorage.UnlockableTools:FindFirstChild('Fist')
                    end

                    local v14 = _UnlockableTools and _UnlockableTools:FindFirstChild('Customization')

                    if v14 then
                        v14 = _UnlockableTools.Customization:FindFirstChild('Sounds')
                    end
                    if v14 then
                        local v15 = _Players2
                        local v16, v17, v18 = ipairs(v15:GetPlayers())

                        while true do
                            local v19

                            v18, v19 = v16(v17, v18)

                            if v18 == nil then
                                break
                            end
                            if v19 ~= _LocalPlayer and v19.Character then
                                local _Humanoid = v19.Character:FindFirstChild('Humanoid')

                                if _Humanoid and _Humanoid.Health > 0 then
                                    local v21 = {
                                        'Hit',
                                        {
                                            LoadAssets = function() end,
                                            MinimumHitDistance = 100,
                                            CanBleed = true,
                                            CanDie = false,
                                            Damage = u10,
                                            Sounds = v14,
                                            ToolName = 'Fist',
                                        },
                                        {
                                            'LowerTorso',
                                            'RightHand',
                                            'UpperTorso',
                                        },
                                        {_Humanoid},
                                        false,
                                    }

                                    _ReplicatedStorage:WaitForChild('Remotes'):WaitForChild('OnHit'):FireServer(unpack(v21))
                                end
                            end
                        end
                    end

                    task.wait(0.25)
                end
            end)

            coroutine.resume(u11)
        end
        local function u29()
            u12 = coroutine.create(function()
                while u9 do
                    local v23 = _Players2
                    local v24, v25, v26 = ipairs(v23:GetPlayers())

                    while true do
                        local v27

                        v26, v27 = v24(v25, v26)

                        if v26 == nil then
                            break
                        end
                        if v27 ~= _LocalPlayer and v27.Character and v27.Character:FindFirstChild('HumanoidRootPart') then
                            local _Character = _LocalPlayer.Character

                            if _Character then
                                _Character = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
                            end
                            if _Character then
                                _Character.CFrame = v27.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
                            end

                            task.wait(0.05)
                        end
                    end

                    task.wait(0.05)
                end
            end)

            coroutine.resume(u12)
        end
        local function u30()
            u9 = false
        end
        local function u31()
            u9 = true

            u22()
            u29()
        end

        local _Toggles = _Preview:Channel('Toggles')
        local v33 = _Toggles

        _Toggles.Toggle(v33, 'KILL ALL', false, function(p34)
            if p34 then
                u31()
            else
                u30()
            end
        end)
        _UserInputService.InputBegan:Connect(function(p35, p36)
            if not p36 and p35.KeyCode == Enum.KeyCode.K then
                u9 = not u9

                if u9 then
                    u31()
                else
                    u30()
                end

                _Toggles:Update('Aura + TP Loop', u9)
            end
        end)
    else
        _Players.LocalPlayer:Kick('Access denied. script is currently closed. Join the Discord: https://discord.gg/uchbqdJB9p')
    end
else
    _Players.LocalPlayer:Kick('Failed to verify whitelist status. Try again later.')

    return
end
