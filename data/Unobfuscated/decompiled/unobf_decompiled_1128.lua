
local u1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer
local _ReplicatedStorage = game:GetService('ReplicatedStorage')

game:GetService('StarterGui')

local _RunService = game:GetService('RunService')
local _Workspace = game:GetService('Workspace')
local v7 = u1
local v8 = u1.CreateWindow(v7, {
    Name = '\u{fffd}\u{fffd}\u{8f9e}\u{811a}\u{672c}',
    LoadingTitle = '\u{fffd}\u{fffd}\u{8f9e} - \u{529f}\u{80fd}\u{52a0}\u{8f7d}\u{4e2d}',
    LoadingSubtitle = '\u{fffd}\u{fffd}\u{5728}\u{521d}\u{59cb}\u{5316}\u{529f}\u{80fd}',
    ConfigurationSaving = {
        Enabled = true,
        FolderName = '\u{fffd}\u{fffd}\u{8f9e}\u{811a}\u{672c}',
        FileName = '\u{fffd}\u{fffd}\u{7f6e}',
    },
    Discord = {
        Enabled = false,
        Invite = 'noinvitelink',
        RememberJoins = true,
    },
    KeySystem = false,
})
local v9 = u1

u1.Notify(v9, {
    Title = '\u{fffd}\u{fffd}\u{8f9e}\u{811a}\u{672c}',
    Content = '\u{fffd}\u{fffd}\u{8fce}\u{4f7f}\u{7528}\u{ff0c}\u{529f}\u{80fd}\u{5df2}\u{5c31}\u{7eea}',
    Duration = 4,
    Image = 4483345998,
})

local v10 = v8:CreateTab('\u{fffd}\u{fffd}\u{8005}\u{4fe1}\u{606f}', 4483345998)

v10:CreateSection('\u{fffd}\u{fffd}\u{8005}\u{4fe1}\u{606f}')
v10:CreateLabel('\u{fffd}\u{fffd}\u{8005}: \u{7d20}\u{8f9e}')
v10:CreateLabel('\u{fffd}\u{fffd}\u{8005}QQ: 1627515558')
v10:CreateLabel('QQ\u{7fa4}: 1627515558')
v10:CreateSection('\u{fffd}\u{fffd}\u{6377}\u{64cd}\u{4f5c}')
v10:CreateButton({
    Name = '\u{fffd}\u{fffd}\u{5236}\u{4f5c}\u{8005}QQ',
    Callback = function()
        if setclipboard then
            setclipboard('1627515558')
            u1:Notify({
                Name = '\u{fffd}\u{fffd}\u{529f}',
                Content = 'QQ\u{5df2}\u{590d}\u{5236}',
                Duration = 2,
            })
        end
    end,
})
v10:CreateButton({
    Name = '\u{fffd}\u{fffd}\u{5236}QQ\u{7fa4}',
    Callback = function()
        if setclipboard then
            setclipboard('1627515558')
            u1:Notify({
                Name = '\u{fffd}\u{fffd}\u{529f}',
                Content = 'QQ\u{7fa4}\u{5df2}\u{590d}\u{5236}',
                Duration = 2,
            })
        end
    end,
})

local v11 = v8:CreateTab('\u{fffd}\u{fffd}\u{5bb6}\u{4fe1}\u{606f}', 4483345998)

v11:CreateSection('\u{fffd}\u{fffd}\u{7840}\u{4fe1}\u{606f}')

local u12 = '\u{fffd}\u{fffd}\u{77e5}'

pcall(function()
    u12 = identifyexecutor() or '\u{fffd}\u{fffd}\u{77e5}'
end)
v11:CreateLabel('\u{fffd}\u{fffd}\u{6237}\u{540d}: ' .. _LocalPlayer.Name)
v11:CreateLabel('\u{fffd}\u{fffd}\u{6237}ID: ' .. tostring(_LocalPlayer.UserId))
v11:CreateLabel('\u{fffd}\u{fffd}\u{5165}\u{5668}: ' .. u12)
v11:CreateLabel('\u{fffd}\u{fffd}\u{52a1}\u{5668}ID: ' .. tostring(game.GameId))

local v13 = v8:CreateTab('\u{fffd}\u{fffd}\u{51fa}\u{4e00}\u{628a}\u{5251}\u{529f}\u{80fd}', 4483345998)
local u14 = false
local u15 = nil
local v16 = 1
local u17 = v16

local function u21()
    if u14 then
        u1:Notify({
            Name = '\u{fffd}\u{fffd}\u{793a}',
            Content = '\u{fffd}\u{fffd}\u{7ecf}\u{5728}\u{81ea}\u{52a8}\u{83b7}\u{53d6}\u{7ecf}\u{9a8c}\u{4e2d}',
            Duration = 2,
        })
    else
        u14 = true
        u15 = spawn(function()
            while u14 do
                local u18 = {
                    'Boss10',
                }
                local v19, v20 = pcall(function()
                    game:GetService('ReplicatedStorage').Remotes.Events.WinBossEvent:FireServer(unpack(u18))
                end)

                if not v19 then
                    u1:Notify({
                        Name = '\u{fffd}\u{fffd}\u{8bef}',
                        Content = '\u{fffd}\u{fffd}\u{53d1}\u{5931}\u{8d25}: ' .. tostring(v20),
                        Duration = 2,
                    })
                end

                wait(u17)
            end
        end)

        u1:Notify({
            Name = '\u{fffd}\u{fffd}\u{59cb}',
            Content = '\u{fffd}\u{fffd}\u{5f00}\u{59cb}\u{81ea}\u{52a8}\u{83b7}\u{53d6}\u{7ecf}\u{9a8c}',
            Duration = 2,
        })
    end
end
local function u22()
    if u14 then
        u14 = false

        if u15 then
            coroutine.close(u15)

            u15 = nil
        end

        u1:Notify({
            Name = '\u{fffd}\u{fffd}\u{6b62}',
            Content = '\u{fffd}\u{fffd}\u{505c}\u{6b62}\u{81ea}\u{52a8}\u{83b7}\u{53d6}\u{7ecf}\u{9a8c}',
            Duration = 2,
        })
    else
        u1:Notify({
            Name = '\u{fffd}\u{fffd}\u{793a}',
            Content = '\u{fffd}\u{fffd}\u{524d}\u{672a}\u{5728}\u{81ea}\u{52a8}\u{83b7}\u{53d6}\u{7ecf}\u{9a8c}',
            Duration = 2,
        })
    end
end

v13:CreateSection('\u{fffd}\u{fffd}\u{52a8}\u{83b7}\u{53d6}\u{7ecf}\u{9a8c}')
v13:CreateToggle({
    Name = '\u{fffd}\u{fffd}\u{52a8}\u{83b7}\u{53d6}\u{7ecf}\u{9a8c}',
    CurrentValue = false,
    Flag = 'AutoExpToggle',
    Callback = function(p23)
        if p23 then
            u21()
        else
            u22()
        end
    end,
})
v13:CreateInput({
    Name = '\u{fffd}\u{fffd}\u{7f6e}\u{5237}\u{7ecf}\u{9a8c}\u{7b49}\u{5f85}\u{65f6}\u{95f4} (\u{79d2})',
    PlaceholderText = '\u{fffd}\u{fffd}\u{8ba4}1\u{79d2}',
    CurrentValue = tostring(v16),
    Callback = function(p24)
        local v25 = tonumber(p24)

        if v25 and 0 < v25 then
            u17 = v25

            u1:Notify({
                Name = '\u{fffd}\u{fffd}\u{529f}',
                Content = '\u{fffd}\u{fffd}\u{5f85}\u{65f6}\u{95f4}\u{5df2}\u{8bbe}\u{7f6e}\u{4e3a} ' .. v25,
                Duration = 2,
            })
        else
            u1:Notify({
                Name = '\u{fffd}\u{fffd}\u{8bef}',
                Content = '\u{fffd}\u{fffd}\u{8f93}\u{5165}\u{6709}\u{6548}\u{7684}\u{6b63}\u{6570}',
                Duration = 2,
            })
        end
    end,
})
v13:CreateSection('\u{fffd}\u{fffd}\u{7528}\u{529f}\u{80fd}')
v13:CreateButton({
    Name = '\u{fffd}\u{fffd}\u{542f}',
    Callback = function()
        local u26 = {1}
        local v27, v28 = pcall(function()
            game:GetService('ReplicatedStorage').Remotes.Events.RemoveC:FireServer(unpack(u26))
        end)

        if v27 then
            u1:Notify({
                Name = '\u{fffd}\u{fffd}\u{529f}',
                Content = '\u{fffd}\u{fffd}\u{542f}\u{529f}\u{80fd}\u{6267}\u{884c}\u{6210}\u{529f}',
                Duration = 2,
            })
        else
            u1:Notify({
                Name = '\u{fffd}\u{fffd}\u{8bef}',
                Content = '\u{fffd}\u{fffd}\u{542f}\u{529f}\u{80fd}\u{6267}\u{884c}\u{5931}\u{8d25}: ' .. tostring(v28),
                Duration = 2,
            })
        end
    end,
})
v13:CreateButton({
    Name = '\u{fffd}\u{fffd}\u{95ed}',
    Callback = function()
        local u29 = {0}
        local v30, v31 = pcall(function()
            game:GetService('ReplicatedStorage').Remotes.Events.RemoveC:FireServer(unpack(u29))
        end)

        if v30 then
            u1:Notify({
                Name = '\u{fffd}\u{fffd}\u{529f}',
                Content = '\u{fffd}\u{fffd}\u{95ed}\u{529f}\u{80fd}\u{6267}\u{884c}\u{6210}\u{529f}',
                Duration = 2,
            })
        else
            u1:Notify({
                Name = '\u{fffd}\u{fffd}\u{8bef}',
                Content = '\u{fffd}\u{fffd}\u{95ed}\u{529f}\u{80fd}\u{6267}\u{884c}\u{5931}\u{8d25}: ' .. tostring(v31),
                Duration = 2,
            })
        end
    end,
})

local u32 = nil
local u33 = false
local u34 = 5
local u35 = {
    'Vincent12345qw',
    true,
    false,
}

v13:CreateSection('\u{fffd}\u{fffd}\u{52a8}PVP')
v13:CreateButton({
    Name = '\u{fffd}\u{fffd}\u{59cb}\u{81ea}\u{52a8}PVP',
    Callback = function()
        if u33 then
            u1:Notify({
                Name = '\u{fffd}\u{fffd}\u{793a}',
                Content = '\u{fffd}\u{fffd}\u{52a8}PVP\u{5df2}\u{7ecf}\u{5728}\u{8fd0}\u{884c}',
                Duration = 2,
            })
        else
            u33 = true

            u1:Notify({
                Name = '\u{fffd}\u{fffd}\u{529f}',
                Content = '\u{fffd}\u{fffd}\u{52a8}PVP\u{5df2}\u{542f}\u{52a8}',
                Duration = 2,
            })
            spawn(function()
                while u33 do
                    local v36, v37 = pcall(function()
                        game:GetService('ReplicatedStorage').Remotes.Events.WinEvent_PVP:FireServer(unpack(u35))
                    end)

                    if v36 then
                        u1:Notify({
                            Name = '\u{fffd}\u{fffd}\u{5229}',
                            Content = '\u{fffd}\u{fffd}\u{529f}\u{89e6}\u{53d1}PVP\u{4e8b}\u{4ef6}',
                            Duration = 2,
                        })
                    else
                        u1:Notify({
                            Name = '\u{fffd}\u{fffd}\u{8d25}',
                            Content = 'PVP\u{4ea4}\u{4e92}\u{5931}\u{8d25}: ' .. tostring(v37),
                            Duration = 2,
                        })
                    end

                    wait(u34)
                end
            end)
        end
    end,
})
v13:CreateButton({
    Name = '\u{fffd}\u{fffd}\u{6b62}\u{81ea}\u{52a8}PVP',
    Callback = function()
        if u33 then
            local u38 = {0}
            local v39, v40 = pcall(function()
                game:GetService('ReplicatedStorage').Remotes.Events.RemoveC:FireServer(unpack(u38))
            end)

            if v39 then
                u33 = false

                u1:Notify({
                    Name = '\u{fffd}\u{fffd}\u{529f}',
                    Content = '\u{fffd}\u{fffd}\u{52a8}PVP\u{5df2}\u{505c}\u{6b62}',
                    Duration = 2,
                })
            else
                u1:Notify({
                    Name = '\u{fffd}\u{fffd}\u{8bef}',
                    Content = '\u{fffd}\u{fffd}\u{6b62}\u{5931}\u{8d25}: ' .. tostring(v40),
                    Duration = 2,
                })
            end
        else
            u1:Notify({
                Name = '\u{fffd}\u{fffd}\u{793a}',
                Content = '\u{fffd}\u{fffd}\u{52a8}PVP\u{672a}\u{8fd0}\u{884c}',
                Duration = 2,
            })
        end
    end,
})

local _nico = v8:CreateTab('nico\u{4e0b}\u{4e00}\u{4e2a}\u{673a}\u{5668}\u{4eba}\u{529f}\u{80fd}', 4483345998)
local u42 = false
local u43 = 1
local u44 = 1
local u45 = nil

local function u47()
    if not u45 then
        local _stats = _LocalPlayer:FindFirstChild('stats')

        if _stats then
            _stats = _LocalPlayer.stats:FindFirstChild('score')
        end

        u45 = _stats

        if not u45 then
            u1:Notify({
                Name = '\u{fffd}\u{fffd}\u{8bef}',
                Content = '\u{fffd}\u{fffd}\u{627e}\u{5230}\u{79ef}\u{5206}\u{5bf9}\u{8c61}',
                Duration = 3,
            })

            return false
        end
    end

    return true
end
local function u48()
    if u42 then
        u1:Notify({
            Name = '\u{fffd}\u{fffd}\u{793a}',
            Content = '\u{fffd}\u{fffd}\u{5f00}\u{542f}\u{81ea}\u{52a8}\u{79ef}\u{5206}',
            Duration = 2,
        })

        return
    elseif u47() then
        u42 = true

        u1:Notify({
            Name = '\u{fffd}\u{fffd}\u{59cb}',
            Content = '\u{fffd}\u{fffd}\u{52a8}\u{83b7}\u{53d6}\u{79ef}\u{5206}\u{5df2}\u{542f}\u{52a8}',
            Duration = 2,
        })
        spawn(function()
            while u42 do
                pcall(function()
                    u45.Value = u45.Value + u44
                end)
                wait(u43)
            end
        end)
    end
end
local function u49()
    if u42 then
        u42 = false

        u1:Notify({
            Name = '\u{fffd}\u{fffd}\u{6b62}',
            Content = '\u{fffd}\u{fffd}\u{52a8}\u{83b7}\u{53d6}\u{79ef}\u{5206}\u{5df2}\u{5173}\u{95ed}',
            Duration = 2,
        })
    else
        u1:Notify({
            Name = '\u{fffd}\u{fffd}\u{793a}',
            Content = '\u{fffd}\u{fffd}\u{5f00}\u{542f}\u{81ea}\u{52a8}\u{79ef}\u{5206}',
            Duration = 2,
        })
    end
end
local function v50()
    pcall(function()
        game:GetService('ReplicatedStorage'):WaitForChild('events'):WaitForChild('player'):WaitForChild('char'):WaitForChild('respawnchar'):FireServer()
        u1:Notify({
            Name = '\u{fffd}\u{fffd}\u{529f}',
            Content = '\u{fffd}\u{fffd}\u{4f20}\u{9001}\u{81f3}\u{5b89}\u{5168}\u{70b9}',
            Duration = 2,
        })
    end)
end

_nico:CreateToggle({
    Name = '\u{fffd}\u{fffd}\u{52a8}\u{83b7}\u{53d6}\u{79ef}\u{5206}',
    CurrentValue = false,
    Flag = 'AutoScoreToggle',
    Callback = function(p51)
        if p51 then
            u48()
        else
            u49()
        end
    end,
})
_nico:CreateInput({
    Name = '\u{fffd}\u{fffd}\u{7f6e}\u{79ef}\u{5206}\u{95f4}\u{9694}\u{ff08}\u{79d2}\u{ff09}',
    PlaceholderText = '\u{fffd}\u{fffd}\u{8ba4}1\u{79d2}',
    CurrentValue = tostring(u43),
    Callback = function(p52)
        local v53 = tonumber(p52)

        if v53 and 0 < v53 then
            u43 = v53

            u1:Notify({
                Name = '\u{fffd}\u{fffd}\u{529f}',
                Content = '\u{fffd}\u{fffd}\u{9694}\u{5df2}\u{8bbe}\u{7f6e}\u{4e3a} ' .. v53 .. ' \u{79d2}',
                Duration = 2,
            })
        else
            u1:Notify({
                Name = '\u{fffd}\u{fffd}\u{8bef}',
                Content = '\u{fffd}\u{fffd}\u{8f93}\u{5165}\u{6709}\u{6548}\u{6570}\u{5b57}',
                Duration = 2,
            })
        end
    end,
})
_nico:CreateInput({
    Name = '\u{fffd}\u{fffd}\u{7f6e}\u{6bcf}\u{6b21}\u{79ef}\u{5206}\u{589e}\u{91cf}',
    PlaceholderText = '\u{fffd}\u{fffd}\u{8ba4}1\u{5206}',
    CurrentValue = tostring(u44),
    Callback = function(p54)
        local v55 = tonumber(p54)

        if v55 and 0 < v55 then
            u44 = v55

            u1:Notify({
                Name = '\u{fffd}\u{fffd}\u{529f}',
                Content = '\u{fffd}\u{fffd}\u{6b21}\u{589e}\u{52a0} ' .. v55 .. ' \u{79ef}\u{5206}',
                Duration = 2,
            })
        else
            u1:Notify({
                Name = '\u{fffd}\u{fffd}\u{8bef}',
                Content = '\u{fffd}\u{fffd}\u{8f93}\u{5165}\u{6709}\u{6548}\u{6570}\u{5b57}',
                Duration = 2,
            })
        end
    end,
})
_nico:CreateSection('\u{fffd}\u{fffd}\u{9001}\u{529f}\u{80fd}')
_nico:CreateButton({
    Name = '\u{fffd}\u{fffd}\u{9001}\u{5230}\u{5b89}\u{5168}\u{70b9}',
    Callback = v50,
})
_nico:CreateSection('\u{fffd}\u{fffd}\u{5668}\u{4eba}\u{900f}\u{89c6}')

local u56 = false
local u57 = nil
local u58 = nil

local function u63(p59)
    local _BoxHandleAdornment = Instance.new('BoxHandleAdornment')

    _BoxHandleAdornment.Name = 'BotHighlight'
    _BoxHandleAdornment.Adornee = p59
    _BoxHandleAdornment.AlwaysOnTop = true
    _BoxHandleAdornment.ZIndex = 1
    _BoxHandleAdornment.Color3 = Color3.fromRGB(0, 255, 100)
    _BoxHandleAdornment.Transparency = 0.7
    _BoxHandleAdornment.Size = p59:GetExtentsSize() * 1.1

    local _BillboardGui = Instance.new('BillboardGui')

    _BillboardGui.Name = 'BotNameTag'
    _BillboardGui.Adornee = p59.PrimaryPart or (p59:FindFirstChild('HumanoidRootPart') or p59:GetChildren()[1])
    _BillboardGui.Size = UDim2.new(4, 0, 1.5, 0)
    _BillboardGui.StudsOffset = Vector3.new(0, 2.5, 0)
    _BillboardGui.AlwaysOnTop = true

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Size = UDim2.new(1, 0, 1, 0)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Font = Enum.Font.SourceSansBold
    _TextLabel.Text = p59.Name
    _TextLabel.TextColor3 = Color3.new(1, 1, 1)
    _TextLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
    _TextLabel.TextStrokeTransparency = 0.3
    _TextLabel.TextSize = 18
    _TextLabel.Parent = _BillboardGui
    _BoxHandleAdornment.Parent = p59
    _BillboardGui.Parent = p59
end
local function u70()
    local v64, v65, v66 = ipairs(workspace.bots:GetChildren())

    while true do
        local v67

        v66, v67 = v64(v65, v66)

        if v66 == nil then
            break
        end

        local _BotHighlight = v67:FindFirstChild('BotHighlight')
        local _BotNameTag = v67:FindFirstChild('BotNameTag')

        if _BotHighlight then
            _BotHighlight.Size = v67:GetExtentsSize() * 1.1
        else
            u63(v67)
        end
        if _BotNameTag then
            _BotNameTag.Adornee = v67.PrimaryPart or (v67:FindFirstChild('HumanoidRootPart') or v67:GetChildren()[1])
        end
    end
end
local function u76()
    local v71, v72, v73 = ipairs(workspace.bots:GetChildren())

    while true do
        local v74

        v73, v74 = v71(v72, v73)

        if v73 == nil then
            break
        end

        u63(v74)
    end

    u58 = workspace.bots.ChildAdded:Connect(function(p75)
        u63(p75)
    end)
    u57 = _RunService.Heartbeat:Connect(u70)

    u1:Notify({
        Name = '\u{fffd}\u{fffd}\u{793a}',
        Content = '\u{fffd}\u{fffd}\u{5668}\u{4eba}\u{900f}\u{89c6}\u{5df2}\u{5f00}\u{542f}',
        Duration = 2,
    })
end
local function u83()
    if u57 then
        u57:Disconnect()

        u57 = nil
    end
    if u58 then
        u58:Disconnect()

        u58 = nil
    end

    local v77, v78, v79 = ipairs(workspace.bots:GetChildren())

    while true do
        local v80

        v79, v80 = v77(v78, v79)

        if v79 == nil then
            break
        end

        local _BotHighlight2 = v80:FindFirstChild('BotHighlight')
        local _BotNameTag2 = v80:FindFirstChild('BotNameTag')

        if _BotHighlight2 then
            _BotHighlight2:Destroy()
        end
        if _BotNameTag2 then
            _BotNameTag2:Destroy()
        end
    end

    u1:Notify({
        Name = '\u{fffd}\u{fffd}\u{793a}',
        Content = '\u{fffd}\u{fffd}\u{5668}\u{4eba}\u{900f}\u{89c6}\u{5df2}\u{5173}\u{95ed}',
        Duration = 2,
    })
end

_nico:CreateToggle({
    Name = '\u{fffd}\u{fffd}\u{542f}\u{673a}\u{5668}\u{4eba}\u{900f}\u{89c6}',
    CurrentValue = false,
    Flag = 'BotESPToggle',
    Callback = function(p84)
        u56 = p84

        if p84 then
            u76()
        else
            u83()
        end
    end,
})
_nico:CreateSection('\u{fffd}\u{fffd}\u{52a8}\u{8fde}\u{8df3}')

local u85 = false
local u86 = nil
local u87 = 0.3

local function u88()
    return _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
end
local function u90(p89)
    return p89:FindFirstChildOfClass('Humanoid') or p89:WaitForChild('Humanoid', 5)
end
local function u92()
    if not u85 then
        u85 = true
        u86 = spawn(function()
            while u85 do
                local v91 = u90((u88()))

                if v91 and v91.Health > 0 then
                    v91.Jump = true
                end

                wait(u87)
            end
        end)

        u1:Notify({
            Name = '\u{fffd}\u{fffd}\u{8df3}',
            Content = '\u{fffd}\u{fffd}\u{5f00}\u{542f}',
            Duration = 2,
        })
    end
end
local function u93()
    if u85 then
        u85 = false

        if u86 then
            coroutine.close(u86)

            u86 = nil
        end

        u1:Notify({
            Name = '\u{fffd}\u{fffd}\u{8df3}',
            Content = '\u{fffd}\u{fffd}\u{5173}\u{95ed}',
            Duration = 2,
        })
    end
end

_nico:CreateToggle({
    Name = '\u{fffd}\u{fffd}\u{542f}\u{81ea}\u{52a8}\u{8fde}\u{8df3}',
    CurrentValue = false,
    Flag = 'AutoJumpToggle',
    Callback = function(p94)
        if p94 then
            u92()
        else
            u93()
        end
    end,
})
_nico:CreateInput({
    Name = '\u{fffd}\u{fffd}\u{8dc3}\u{95f4}\u{9694}\u{ff08}\u{79d2}\u{ff09}',
    PlaceholderText = '\u{fffd}\u{fffd}\u{8ba4}0.3',
    CurrentValue = tostring(u87),
    Callback = function(p95)
        local v96 = tonumber(p95)

        if v96 and (0.05 < v96 and v96 < 2) then
            u87 = v96

            u1:Notify({
                Name = '\u{fffd}\u{fffd}\u{8df3}',
                Content = '\u{fffd}\u{fffd}\u{9694}\u{5df2}\u{8bbe}\u{7f6e}\u{4e3a}' .. v96,
                Duration = 2,
            })
        end
    end,
})
_nico:CreateSection('\u{fffd}\u{fffd}\u{6b65}\u{901f}\u{5ea6}\u{4fee}\u{6539}')

local u97 = {
    target = 80,
    active = false,
    monitor = nil,
    humanoid = nil,
}

local function u100()
    local v98 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
    local v99 = v98:FindFirstChildOfClass('Humanoid') or v98:WaitForChild('Humanoid', 5)

    if v99 then
        u97.humanoid = v99
    else
        u1:Notify({
            Name = '\u{fffd}\u{fffd}\u{5ea6}\u{9519}\u{8bef}',
            Content = '\u{fffd}\u{fffd}\u{627e}\u{5230}\u{79fb}\u{52a8}\u{7ec4}\u{4ef6}',
            Duration = 3,
        })
    end

    return v99
end
local function u102()
    if u97.monitor then
        u97.monitor:Disconnect()

        u97.monitor = nil
    end

    local v101 = u100()

    if v101 then
        v101.WalkSpeed = u97.target

        u1:Notify({
            Name = '\u{fffd}\u{fffd}\u{5ea6}\u{8bbe}\u{7f6e}',
            Content = '\u{fffd}\u{fffd}\u{5f00}\u{542f}\u{ff0c}\u{5f53}\u{524d}\u{901f}\u{5ea6}: ' .. u97.target,
            Duration = 2,
        })

        u97.monitor = _RunService.Heartbeat:Connect(function()
            if u97.active then
                if u97.humanoid and u97.humanoid.WalkSpeed ~= u97.target then
                    u97.humanoid.WalkSpeed = u97.target
                end
            end
        end)
    else
        u97.active = false
    end
end
local function u103()
    if u97.monitor then
        u97.monitor:Disconnect()

        u97.monitor = nil
    end
    if u97.humanoid then
        u97.humanoid.WalkSpeed = 30

        u1:Notify({
            Name = '\u{fffd}\u{fffd}\u{5ea6}\u{8bbe}\u{7f6e}',
            Content = '\u{fffd}\u{fffd}\u{5173}\u{95ed}\u{ff0c}\u{6062}\u{590d}\u{9ed8}\u{8ba4}\u{901f}\u{5ea6}',
            Duration = 2,
        })
    end

    u97.humanoid = nil
end

_nico:CreateSlider({
    Name = '\u{fffd}\u{fffd}\u{5ea6}\u{503c} (1-200)',
    Range = {1, 200},
    Increment = 1,
    CurrentValue = u97.target,
    Flag = 'SpeedSlider_NicoBot',
    Callback = function(p104)
        u97.target = p104

        if u97.active and u97.humanoid then
            u97.humanoid.WalkSpeed = p104
        end
    end,
})
_nico:CreateToggle({
    Name = '\u{fffd}\u{fffd}\u{542f}\u{901f}\u{5ea6}\u{4fee}\u{6539}',
    CurrentValue = false,
    Flag = 'SpeedToggle_NicoBot',
    Callback = function(p105)
        u97.active = p105

        if p105 then
            u102()
        else
            u103()
        end
    end,
})
_nico:CreateLabel('\u{fffd}\u{fffd}\u{793a}\u{ff1a}\u{901f}\u{5ea6}\u{5efa}\u{8bae}\u{8bbe}\u{7f6e}30-150\u{ff0c}\u{8fc7}\u{9ad8}\u{53ef}\u{80fd}\u{5bfc}\u{81f4}\u{5f02}\u{5e38}')
_nico:CreateSection('\u{fffd}\u{fffd}\u{52a8}\u{51fb}\u{6740}\u{529f}\u{80fd}')

local u106 = {
    enabled = false,
    loopThread = nil,
    checkInterval = 0.5,
    killRange = math.huge,
    safeZones = {},
}

local function u121(p107)
    local _Character = p107.Character

    if not (_Character and _Character.PrimaryPart) then
        return false
    end
    if #u106.safeZones == 0 then
        local v109 = _Workspace
        local v110, v111, v112 = ipairs(v109:GetDescendants())

        while true do
            local v113

            v112, v113 = v110(v111, v112)

            if v112 == nil then
                break
            end
            if v113:IsA('BasePart') and (v113.Name:lower():find('safezone') or v113.Name:find('\u{fffd}\u{fffd}\u{5168}\u{533a}')) then
                table.insert(u106.safeZones, v113)
            end
        end
    end

    local _Position = _Character.PrimaryPart.Position
    local v115, v116, v117 = ipairs(u106.safeZones)

    while true do
        local v118

        v117, v118 = v115(v116, v117)

        if v117 == nil then
            break
        end

        local v119 = v118.Size / 2
        local _Position2 = v118.Position

        if _Position.X >= _Position2.X - v119.X and (_Position.X <= _Position2.X + v119.X and (_Position.Y >= _Position2.Y - v119.Y and (_Position.Y <= _Position2.Y + v119.Y and (_Position.Z >= _Position2.Z - v119.Z and _Position.Z <= _Position2.Z + v119.Z)))) then
            return true
        end
    end

    return false
end
local function u130()
    local v122 = _Players
    local v123, v124, v125 = ipairs(v122:GetPlayers())
    local v126 = {}

    while true do
        local v127

        v125, v127 = v123(v124, v125)

        if v125 == nil then
            break
        end
        if v127 ~= _LocalPlayer then
            local _Character2 = v127.Character
            local v129

            if _Character2 then
                v129 = _Character2:FindFirstChildOfClass('Humanoid')
            else
                v129 = _Character2
            end
            if _Character2 and (v129 and (v129.Health > 0 and not u121(v127))) then
                table.insert(v126, v127)
            end
        end
    end

    return v126
end
local function u136(p131)
    local _Character3 = _LocalPlayer.Character
    local _Character4 = p131.Character

    if not (_Character3 and (_Character4 and (_Character3.PrimaryPart and _Character4.PrimaryPart))) then
        return false
    end

    local _Position3 = _Character4.PrimaryPart.Position

    _Character3.PrimaryPart.CFrame = CFrame.new(_Position3)

    return pcall(function()
        local _RangeKillEvent = _ReplicatedStorage.Remotes:FindFirstChild('RangeKillEvent')

        if _RangeKillEvent then
            _RangeKillEvent:FireServer(_Position3, u106.killRange)
        else
            _ReplicatedStorage.Remotes:FindFirstChild('KillEvent'):FireServer(p131)
        end
    end)
end
local function u142()
    if not u106.loopThread then
        u106.enabled = true
        u106.loopThread = spawn(function()
            while u106.enabled do
                local v137 = u130()

                if #v137 > 0 then
                    local v138, v139, v140 = ipairs(v137)

                    while true do
                        local v141

                        v140, v141 = v138(v139, v140)

                        if v140 == nil or not u106.enabled then
                            break
                        end

                        u136(v141)
                        _RunService.Heartbeat:Wait()
                    end
                end

                wait(u106.checkInterval)
            end
        end)
    end
end
local function u143()
    u106.enabled = false

    if u106.loopThread then
        coroutine.close(u106.loopThread)

        u106.loopThread = nil
    end

    u106.safeZones = {}
end

_nico:CreateToggle({
    Name = '\u{fffd}\u{fffd}\u{542f}\u{81ea}\u{52a8}\u{51fb}\u{6740}',
    CurrentValue = false,
    Callback = function(p144)
        if p144 then
            u142()
        else
            u143()
        end
    end,
})
_nico:CreateInput({
    Name = '\u{fffd}\u{fffd}\u{6d4b}\u{95f4}\u{9694}\u{ff08}\u{79d2}\u{ff09}',
    PlaceholderText = '\u{fffd}\u{fffd}\u{8ba4}0.5\u{79d2}',
    CurrentValue = tostring(u106.checkInterval),
    Callback = function(p145)
        local v146 = tonumber(p145)

        if v146 and 0.1 <= v146 then
            u106.checkInterval = v146
        end
    end,
})
_nico:CreateInput({
    Name = '\u{fffd}\u{fffd}\u{6740}\u{8303}\u{56f4}\u{ff08} studs\u{ff09}',
    PlaceholderText = '\u{fffd}\u{fffd}\u{524d}\u{5df2}\u{8bbe}\u{4e3a}\u{6700}\u{5927}\u{503c}',
    CurrentValue = '\u{fffd}\u{fffd}\u{5927}\u{503c}',
    Callback = function(p147)
        local v148 = tonumber(p147)

        if v148 then
            u106.killRange = v148
        end
    end,
})

local _PVP = v8:CreateTab('\u{fffd}\u{fffd}\u{62e9}PVP\u{5bf9}\u{624b}', 4483345998)
local v150 = _PVP

_PVP.CreateSection(v150, '\u{fffd}\u{fffd}\u{7ebf}\u{73a9}\u{5bb6}');
(function()
    local v151 = _Players:GetPlayers()
    local v152, v153, v154 = pairs(v151)

    while true do
        local u155

        v154, u155 = v152(v153, v154)

        if v154 == nil then
            break
        end
        if u155 ~= _LocalPlayer then
            _PVP:CreateButton({
                Name = u155.Name,
                Callback = function()
                    u32 = u155

                    u1:Notify({
                        Name = '\u{fffd}\u{fffd}\u{62e9}\u{6210}\u{529f}',
                        Content = '\u{fffd}\u{fffd}\u{9009}\u{62e9} ' .. u155.Name,
                        Duration = 2,
                    })
                end,
            })
        end
    end
end)()

local v156 = v8:CreateTab('\u{fffd}\u{fffd}\u{72f1}', 4483345998)
local u157 = false
local u158 = nil
local u159 = nil
local u160 = nil
local u161 = nil
local u162 = nil

local function u170()
    u161 = nil

    local v163, v164, v165 = ipairs({
        'Cash',
        'cash',
        'Money',
        'money',
        'Coins',
        'coins',
    })

    while true do
        local v166

        v165, v166 = v163(v164, v165)

        if v165 == nil then
            break
        end

        local _leaderstats = _LocalPlayer:FindFirstChild('leaderstats')

        if _leaderstats then
            _leaderstats = _LocalPlayer.leaderstats:FindFirstChild(v166)
        end

        local v168 = not _leaderstats and _LocalPlayer:FindFirstChild('stats')

        if v168 then
            v168 = _LocalPlayer.stats:FindFirstChild(v166)
        end

        local v169 = v168 or _LocalPlayer:FindFirstChild(v166)

        if v169 and (v169:IsA('IntValue') or v169:IsA('NumberValue')) then
            u161 = v169

            u1:Notify({
                Content = '\u{fffd}\u{fffd}\u{5230}\u{73b0}\u{91d1}\u{5bf9}\u{8c61}\u{ff1a}' .. v169:GetFullName(),
                Duration = 2,
            })

            return
        end
    end

    u1:Notify({
        Content = '\u{fffd}\u{fffd}\u{627e}\u{5230}\u{73b0}\u{91d1}\u{ff08}\u{4e0d}\u{5f71}\u{54cd}\u{5237}\u{53d6}\u{ff09}',
        Duration = 5,
    })
end
local function u177()
    u160 = nil

    local _Finish = string.gsub('Finish', '%a', function(p171)
        return '[' .. p171:upper() .. p171:lower() .. ']'
    end)
    local v173, v174, v175 = ipairs(workspace:GetDescendants())

    while true do
        local v176

        v175, v176 = v173(v174, v175)

        if v175 == nil then
            break
        end
        if v176.Name:match(_Finish) and v176:IsA('BasePart') then
            u160 = v176

            u1:Notify({
                Content = '\u{fffd}\u{fffd}\u{5230}\u{7ec8}\u{70b9}\u{ff1a}' .. u160.Name,
                Duration = 2,
            })

            return
        end
    end

    u1:Notify({
        Content = '\u{fffd}\u{fffd}\u{627e}\u{5230}\u{7ec8}\u{70b9}\u{ff01}\u{8bf7}\u{5237}\u{65b0}\u{91cd}\u{8bd5}',
        Duration = 5,
    })
end
local function u183(p178)
    local v179 = Ray.new(p178.Position, Vector3.new(0, -100, 0))
    local v180, v181 = workspace:FindPartOnRay(v179, p178)
    local v182 = p178.Position + Vector3.new(0, 3, 0)

    if v180 and (v180.Transparency < 1 and not v180:IsA('Terrain')) then
        v182 = v181 + Vector3.new(0, 1, 0)
    end

    u159.CFrame = CFrame.new(v182)

    u1:Notify({
        Content = '\u{fffd}\u{fffd}\u{4f20}\u{9001}\u{81f3}' .. p178.Name,
        Duration = 1,
    })
end
local function u184()
    while true do
        while true do
            if not u157 then
                return
            end
            if not u160 then
                break
            end

            u183(u160)
            wait(2)

            if u161 then
                u1:Notify({
                    Content = '\u{fffd}\u{fffd}\u{91d1}\u{ff1a}' .. u161.Value,
                    Duration = 1,
                })
            end

            wait(1)
        end

        u177()
        wait(3)

        if u160 then
        end
    end
end

v156:CreateSection('\u{fffd}\u{fffd}\u{5fc3}\u{529f}\u{80fd}')
v156:CreateToggle({
    Name = '\u{fffd}\u{fffd}\u{52a8}\u{7ec8}\u{70b9}\u{5faa}\u{73af}',
    CurrentValue = false,
    Callback = function(p185)
        u157 = p185

        if p185 then
            u158 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
            u159 = u158:WaitForChild('HumanoidRootPart')

            u170()
            u177()

            u162 = coroutine.create(u184)

            coroutine.resume(u162)
        else
            if u162 then
                coroutine.close(u162)

                u162 = nil
            end

            u157 = false

            u1:Notify({
                Content = '\u{fffd}\u{fffd}\u{5f3a}\u{5236}\u{505c}\u{6b62}',
                Duration = 2,
            })
        end
    end,
})
v156:CreateSection('\u{fffd}\u{fffd}\u{52a9}\u{64cd}\u{4f5c}')
v156:CreateButton({
    Name = '\u{fffd}\u{fffd}\u{5236}\u{5237}\u{65b0}\u{ff08}\u{73b0}\u{91d1}+\u{7ec8}\u{70b9}\u{ff09}',
    Callback = function()
        u170()
        u177()
    end,
})
v156:CreateLabel('\u{fffd}\u{fffd}\u{80fd}\u{8bf4}\u{660e}\u{ff1a}\u{81ea}\u{52a8}\u{5faa}\u{73af}\u{4f20}\u{9001}\u{81f3}\u{7ec8}\u{70b9}\u{89e6}\u{53d1}\u{7ed3}\u{7b97}\u{ff0c}\u{5305}\u{542b}\u{9632}\u{843d}\u{6c34}\u{8bbe}\u{8ba1}')
