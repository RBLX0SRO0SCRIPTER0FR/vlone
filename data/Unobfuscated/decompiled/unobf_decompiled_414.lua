
local _Players = game:GetService('Players')
local _Workspace = game:GetService('Workspace')
local _RunService = game:GetService('RunService')

game:GetService('UserInputService')
game:GetService('TweenService')

local _LocalPlayer = _Players.LocalPlayer
local _World = _Workspace:FindFirstChild('World')
local u6

if _World then
    u6 = _World:FindFirstChild('Zones')
else
    u6 = _World
end

local u7

if u6 then
    u7 = u6:FindFirstChild('_NoDig')
else
    u7 = u6
end

getgenv().settings = {
    autoDig = false,
    autoHit = false,
    removeCrater = false,
    hitAccuracy = 0.95,
    reactionTime = 0.02,
    predictiveHitting = true,
    safeMode = false,
    debugMode = false,
    speedHack = false,
    jumpPower = false,
    walkSpeed = 16,
    jumpHeight = 50,
    originalWalkSpeed = 16,
    originalJumpPower = 50,
}

local u8 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local v9 = u8
local v10 = u8.CreateWindow(v9, {
    Name = 'NexaHub | DIG Pro+',
    LoadingTitle = 'NexaHub Enhanced',
    LoadingSubtitle = 'Made by SSN | Bug-Fixed Version',
    ConfigurationSaving = {
        Enabled = true,
        FolderName = 'NexaHubConfig',
        FileName = 'ProSettings',
    },
})
local _Main = v10:CreateTab('Main', 4483362458)
local _Settings = v10:CreateTab('Settings', 4483362458)
local _Movement = v10:CreateTab('Movement', 4483362458)
local _Info = v10:CreateTab('Info', 4483362458)
local u15 = {
    autoDig = nil,
    autoHit = nil,
    crater = nil,
    speed = nil,
    jump = nil,
    characterAdded = nil,
    heartbeat = nil,
}

local function u17()
    local _Character = _LocalPlayer.Character

    if _Character then
        return _Character:FindFirstChildOfClass('Tool')
    else
        return nil
    end
end
local function u19()
    local _Character2 = _LocalPlayer.Character

    if _Character2 then
        return _Character2:FindFirstChildOfClass('Humanoid')
    else
        return nil
    end
end
local function u21(p20)
    if u15[p20] then
        u15[p20]:Disconnect()

        u15[p20] = nil
    end
end
local function u24()
    _World = _Workspace:FindFirstChild('World')

    local v22 = _World

    if v22 then
        v22 = _World:FindFirstChild('Zones')
    end

    u6 = v22

    local v23 = u6

    if v23 then
        v23 = u6:FindFirstChild('_NoDig')
    end

    u7 = v23

    if _World and (u6 and u7) then
        return true
    end
    if settings.debugMode then
        u8:Notify({
            Title = 'Debug: Structure Check',
            Content = 'Game structure missing, retrying...',
            Duration = 2,
        })
    end

    return false
end
local function u25()
    return not settings.safeMode and 0 or math.random(-10, 10) / 1000
end
local function u28()
    u21('speed')

    if settings.speedHack then
        local function u27()
            local v26 = u19()

            if v26 then
                v26.WalkSpeed = settings.walkSpeed

                if settings.debugMode then
                    print('Speed applied:', settings.walkSpeed)
                end
            end
        end

        u27()

        u15.speed = _LocalPlayer.CharacterAdded:Connect(function()
            task.wait(1)
            u27()
        end)
    end
end
local function u31()
    u21('jump')

    if settings.jumpPower then
        local function u30()
            local v29 = u19()

            if v29 then
                v29.JumpPower = settings.jumpHeight

                if settings.debugMode then
                    print('Jump power applied:', settings.jumpHeight)
                end
            end
        end

        u30()

        u15.jump = _LocalPlayer.CharacterAdded:Connect(function()
            task.wait(1)
            u30()
        end)
    end
end
local function u33()
    local v32 = u19()

    if v32 then
        v32.WalkSpeed = settings.originalWalkSpeed
        v32.JumpPower = settings.originalJumpPower
    end
end
local function u39()
    u21('autoDig')

    if settings.autoDig then
        if u24() then
            local function u36(p34)
                if settings.autoDig then
                    if p34:IsA('Tool') then
                        if p34.Name:find('Shovel') then
                            task.wait(0.4 + u25())

                            if p34.Parent then
                                local v35 = settings.removeCrater and u7:FindFirstChild(_LocalPlayer.Name .. '_Crater_Hitbox')

                                if v35 then
                                    v35:Destroy()

                                    if settings.debugMode then
                                        u8:Notify({
                                            Title = 'Debug: Crater Removed',
                                            Content = 'Cleared crater',
                                            Duration = 1,
                                        })
                                    end
                                end

                                pcall(function()
                                    p34:Activate()
                                end)

                                if settings.debugMode then
                                    u8:Notify({
                                        Title = 'Debug: Auto-Dig',
                                        Content = 'Shovel activated!',
                                        Duration = 0.8,
                                    })
                                end
                            end
                        else
                            return
                        end
                    else
                        return
                    end
                else
                    return
                end
            end

            local _Character3 = _LocalPlayer.Character

            if _Character3 then
                u15.autoDig = _Character3.ChildAdded:Connect(u36)
            end

            u15.characterAdded = _LocalPlayer.CharacterAdded:Connect(function(p38)
                if settings.autoDig then
                    task.wait(1)

                    if u15.autoDig then
                        u15.autoDig:Disconnect()
                    end

                    u15.autoDig = p38.ChildAdded:Connect(u36)
                end
            end)
        end
    else
        return
    end
end

local u40 = {}

local function u61()
    u21('autoHit')
    u21('heartbeat')

    if settings.autoHit then
        if u24() then
            local function v60(p41)
                if settings.autoHit then
                    if p41.Name == 'Dig' then
                        task.wait(0.1)

                        local _Safezone = p41:FindFirstChild('Safezone')

                        if _Safezone then
                            _Safezone = _Safezone:FindFirstChild('Holder')
                        end

                        local u43

                        if _Safezone then
                            u43 = _Safezone:FindFirstChild('Area_Strong')
                        else
                            u43 = _Safezone
                        end
                        if _Safezone then
                            _Safezone = _Safezone:FindFirstChild('PlayerBar')
                        end
                        if u43 and _Safezone then
                            u40 = {
                                positions = {},
                                timestamps = {},
                                lastHit = 0,
                                isActive = true,
                            }
                            u15.heartbeat = _RunService.Heartbeat:Connect(function()
                                if settings.autoHit and u40.isActive then
                                    if p41.Parent then
                                        local v44 = tick()
                                        local v45, v46 = pcall(function()
                                            return _Safezone.Position.X.Scale
                                        end)

                                        if v45 then
                                            local _Scale = u43.Position.X.Scale
                                            local _Scale2 = u43.Size.X.Scale

                                            table.insert(u40.positions, {
                                                pos = v46,
                                                time = v44,
                                            })

                                            if #u40.positions > 5 then
                                                table.remove(u40.positions, 1)
                                            end
                                            if #u40.positions >= 3 then
                                                local v49 = 0
                                                local v50 = 0

                                                for v51 = 2, #u40.positions do
                                                    local v52 = u40.positions[v51].pos - u40.positions[v51 - 1].pos
                                                    local v53 = u40.positions[v51].time - u40.positions[v51 - 1].time

                                                    if v53 > 0 then
                                                        v49 = v49 + v52 / v53
                                                        v50 = v50 + 1
                                                    end
                                                end

                                                if v50 > 0 then
                                                    v49 = v49 / v50
                                                end

                                                local v54 = v46 + v49 * (settings.reactionTime + u25())
                                                local v55 = _Scale2 * settings.hitAccuracy
                                                local v56 = _Scale - v55 / 2
                                                local v57 = _Scale + v55 / 2
                                                local v58

                                                if settings.predictiveHitting then
                                                    v58 = v56 <= v54 and v54 <= v57
                                                else
                                                    v58 = v56 <= v46 and v46 <= v57
                                                end

                                                local u59 = v58 and (v44 - u40.lastHit > 0.15 and u17())

                                                if u59 then
                                                    pcall(function()
                                                        u59:Activate()
                                                    end)

                                                    u40.lastHit = v44

                                                    if settings.debugMode then
                                                        u8:Notify({
                                                            Title = 'Debug: Hit',
                                                            Content = string.format('Hit! Pos: %.3f Target: %.3f', v46, _Scale),
                                                            Duration = 0.5,
                                                        })
                                                    end
                                                end
                                            end
                                        end
                                    else
                                        u40.isActive = false

                                        return
                                    end
                                else
                                    return
                                end
                            end)

                            p41.AncestryChanged:Connect(function()
                                if not p41.Parent then
                                    u40.isActive = false

                                    u21('heartbeat')
                                end
                            end)
                        elseif settings.debugMode then
                            u8:Notify({
                                Title = 'Debug: Error',
                                Content = 'Dig UI components not found!',
                                Duration = 2,
                            })
                        end
                    else
                        return
                    end
                else
                    return
                end
            end

            u15.autoHit = _LocalPlayer.PlayerGui.ChildAdded:Connect(v60)
        end
    else
        return
    end
end
local function u64()
    u21('crater')

    if settings.removeCrater then
        if u24() then
            u15.crater = _LocalPlayer:GetAttributeChangedSignal('IsDigging'):Connect(function()
                if settings.removeCrater then
                    if not _LocalPlayer:GetAttribute('IsDigging') then
                        task.wait(0.1)

                        local u62 = u7:FindFirstChild(_LocalPlayer.Name .. '_Crater_Hitbox')

                        if u62 then
                            pcall(function()
                                u62:Destroy()
                            end)

                            if settings.debugMode then
                                u8:Notify({
                                    Title = 'Debug: Crater Removed',
                                    Content = 'Crater cleared!',
                                    Duration = 1,
                                })
                            end
                        end

                        task.wait(0.3)

                        local u63 = u17()

                        if u63 then
                            pcall(function()
                                u63:Activate()
                            end)
                        end
                    end
                end
            end)
        end
    else
        return
    end
end

_Main:CreateToggle({
    Name = 'Auto-Dig (Fixed)',
    CurrentValue = settings.autoDig,
    Flag = 'AutoDigToggle',
    Callback = function(p65)
        settings.autoDig = p65

        if p65 then
            u39()
            u8:Notify({
                Title = 'Auto-Dig',
                Content = 'Enhanced auto-dig enabled!',
                Duration = 2,
            })
        else
            u21('autoDig')
            u21('characterAdded')
            u8:Notify({
                Title = 'Auto-Dig',
                Content = 'Auto-dig disabled!',
                Duration = 2,
            })
        end
    end,
})
_Main:CreateToggle({
    Name = 'Auto-Hit (Fixed)',
    CurrentValue = settings.autoHit,
    Flag = 'AutoHitToggle',
    Callback = function(p66)
        settings.autoHit = p66

        if p66 then
            u61()
            u8:Notify({
                Title = 'Auto-Hit',
                Content = 'Bug-fixed auto-hit enabled!',
                Duration = 2,
            })
        else
            u21('autoHit')
            u21('heartbeat')
            u8:Notify({
                Title = 'Auto-Hit',
                Content = 'Auto-hit disabled!',
                Duration = 2,
            })
        end
    end,
})
_Main:CreateToggle({
    Name = 'Remove Crater',
    CurrentValue = settings.removeCrater,
    Flag = 'RemoveCraterToggle',
    Callback = function(p67)
        settings.removeCrater = p67

        if p67 then
            u64()
            u8:Notify({
                Title = 'Crater Removal',
                Content = 'Crater removal enabled!',
                Duration = 2,
            })
        else
            u21('crater')
            u8:Notify({
                Title = 'Crater Removal',
                Content = 'Crater removal disabled!',
                Duration = 2,
            })
        end
    end,
})
_Movement:CreateToggle({
    Name = 'Speed Hack',
    CurrentValue = settings.speedHack,
    Flag = 'SpeedHackToggle',
    Callback = function(p68)
        settings.speedHack = p68

        if p68 then
            u28()
            u8:Notify({
                Title = 'Speed Hack',
                Content = 'Speed hack enabled!',
                Duration = 2,
            })
        else
            u21('speed')
            u33()
            u8:Notify({
                Title = 'Speed Hack',
                Content = 'Speed hack disabled!',
                Duration = 2,
            })
        end
    end,
})
_Movement:CreateSlider({
    Name = 'Walk Speed',
    Range = {16, 200},
    Increment = 1,
    CurrentValue = settings.walkSpeed,
    Flag = 'WalkSpeedSlider',
    Callback = function(p69)
        settings.walkSpeed = p69

        local v70 = settings.speedHack and u19()

        if v70 then
            v70.WalkSpeed = p69
        end
        if settings.debugMode then
            u8:Notify({
                Title = 'Walk Speed',
                Content = 'Set to ' .. p69,
                Duration = 1,
            })
        end
    end,
})
_Movement:CreateToggle({
    Name = 'Jump Power',
    CurrentValue = settings.jumpPower,
    Flag = 'JumpPowerToggle',
    Callback = function(p71)
        settings.jumpPower = p71

        if p71 then
            u31()
            u8:Notify({
                Title = 'Jump Power',
                Content = 'Jump power enabled!',
                Duration = 2,
            })
        else
            u21('jump')
            u33()
            u8:Notify({
                Title = 'Jump Power',
                Content = 'Jump power disabled!',
                Duration = 2,
            })
        end
    end,
})
_Movement:CreateSlider({
    Name = 'Jump Height',
    Range = {50, 500},
    Increment = 10,
    CurrentValue = settings.jumpHeight,
    Flag = 'JumpHeightSlider',
    Callback = function(p72)
        settings.jumpHeight = p72

        local v73 = settings.jumpPower and u19()

        if v73 then
            v73.JumpPower = p72
        end
        if settings.debugMode then
            u8:Notify({
                Title = 'Jump Height',
                Content = 'Set to ' .. p72,
                Duration = 1,
            })
        end
    end,
})
_Settings:CreateSlider({
    Name = 'Hit Accuracy',
    Range = {0.5, 1},
    Increment = 0.01,
    CurrentValue = settings.hitAccuracy,
    Flag = 'HitAccuracySlider',
    Callback = function(p74)
        settings.hitAccuracy = p74

        u8:Notify({
            Title = 'Accuracy',
            Content = string.format('%.0f%%', p74 * 100),
            Duration = 1,
        })
    end,
})
_Settings:CreateSlider({
    Name = 'Reaction Time (ms)',
    Range = {10, 100},
    Increment = 5,
    CurrentValue = settings.reactionTime * 1000,
    Flag = 'ReactionTimeSlider',
    Callback = function(p75)
        settings.reactionTime = p75 / 1000

        u8:Notify({
            Title = 'Reaction Time',
            Content = p75 .. 'ms',
            Duration = 1,
        })
    end,
})
_Settings:CreateToggle({
    Name = 'Predictive Hitting',
    CurrentValue = settings.predictiveHitting,
    Flag = 'PredictiveHittingToggle',
    Callback = function(p76)
        settings.predictiveHitting = p76

        u8:Notify({
            Title = 'Predictive Hitting',
            Content = p76 and 'Enabled' or 'Disabled',
            Duration = 1,
        })
    end,
})
_Settings:CreateToggle({
    Name = 'Safe Mode',
    CurrentValue = settings.safeMode,
    Flag = 'SafeModeToggle',
    Callback = function(p77)
        settings.safeMode = p77

        u8:Notify({
            Title = 'Safe Mode',
            Content = p77 and 'Enabled' or 'Disabled',
            Duration = 1,
        })
    end,
})
_Settings:CreateToggle({
    Name = 'Debug Mode',
    CurrentValue = settings.debugMode,
    Flag = 'DebugModeToggle',
    Callback = function(p78)
        settings.debugMode = p78

        u8:Notify({
            Title = 'Debug Mode',
            Content = p78 and 'Enabled' or 'Disabled',
            Duration = 1,
        })
    end,
})
_Settings:CreateKeybind({
    Name = 'Emergency Stop',
    CurrentKeybind = 'P',
    HoldToInteract = false,
    Flag = 'EmergencyStopKeybind',
    Callback = function()
        settings.autoDig = false
        settings.autoHit = false
        settings.removeCrater = false
        settings.speedHack = false
        settings.jumpPower = false

        local v79, v80, v81 = pairs(u15)

        while true do
            local v82

            v81, v82 = v79(v80, v81)

            if v81 == nil then
                break
            end

            u21(v81)
        end

        u33()
        u8:Notify({
            Title = 'EMERGENCY STOP',
            Content = 'All features disabled!',
            Duration = 5,
        })
    end,
})
_Info:CreateParagraph({
    Title = 'NexaHub Pro+',
    Content = 'Enhanced Roblox script with advanced features including auto-dig, auto-hit, movement hacks, and more. Join our Discord for updates, support, and exclusive scripts!',
})
_Info:CreateButton({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Join Discord Server',
    Callback = function()
        local u83 = 'https://discord.gg/Cz7cCNDUfG'

        pcall(function()
            if setclipboard then
                setclipboard(u83)
            elseif toclipboard then
                toclipboard(u83)
            elseif Clipboard and Clipboard.set then
                Clipboard.set(u83)
            end
        end)
        u8:Notify({
            Title = 'Discord Server',
            Content = 'Link copied! Paste in browser to join our Discord server.',
            Duration = 6,
        })
    end,
})
_Info:CreateParagraph({
    Title = 'Features',
    Content = '\u{2022} Auto-Dig with crater removal\n\u{2022} Perfect accuracy auto-hit\n\u{2022} Speed & Jump power hacks\n\u{2022} Anti-detection safe mode\n\u{2022} Emergency stop hotkey\n\u{2022} Debug mode for troubleshooting',
})
_Info:CreateParagraph({
    Title = 'Support',
    Content = 'Having issues? Join our Discord for:\n\u{2022} Technical support\n\u{2022} Script updates\n\u{2022} Feature requests\n\u{2022} Community help',
})
task.spawn(function()
    local v84 = u19()

    if v84 then
        settings.originalWalkSpeed = v84.WalkSpeed
        settings.originalJumpPower = v84.JumpPower
    end
end)

local v85 = u8

u8.Notify(v85, {
    Title = 'NexaHub Pro+ Loaded',
    Content = 'Bug-fixed version with movement hacks!',
    Duration = 4,
    Image = 4483362458,
})

local v86 = u8

u8.LoadConfiguration(v86)
