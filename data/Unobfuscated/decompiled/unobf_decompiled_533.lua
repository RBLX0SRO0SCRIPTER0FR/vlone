
local u1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local v2 = u1
local v3 = {
    Name = 'Esan HUB by Dextralon v.1 join discord for v.2',
    Icon = 0,
    LoadingTitle = 'Esan HUB Loading',
    LoadingSubtitle = 'by Dextralon',
    Theme = 'dark',
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
        Enabled = true,
        FolderName = 'EsanHUB',
        FileName = 'Big Hub',
    },
    Discord = {
        Enabled = true,
        Invite = 'nT4KBnykqs',
        RememberJoins = false,
    },
}
local v4 = u1.CreateWindow(v2, v3)
local v5 = u1

u1.Notify(v5, {
    Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Esan HUB',
    Content = 'Welcome! Enjoy your game!',
    Duration = 3,
})
hookfunction(game.Players.LocalPlayer.Kick, function()
    return nil
end)

local v6 = u1

u1.Notify(v6, {
    Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fe0f} Bypass Kick',
    Content = 'Enabled Successfully!',
    Duration = 2,
})

local _MainFeatures = v4:CreateTab('Main Features')
local _PlayerMods = v4:CreateTab('Player Mods')

v4:CreateTab('GK Service')

local _ServerService = v4:CreateTab('Server Service')
local u10 = false

_MainFeatures:CreateToggle({
    Name = 'Ultra instinct (Auto Goal + Magnet Ball)',
    CurrentValue = false,
    Callback = function(p11)
        u10 = p11

        task.spawn(function()
            while u10 and task.wait(0.4) do
                xpcall(function()
                    local v12, v13, v14 = pairs(workspace.Stadium.Teams:GetChildren())

                    while true do
                        local v15

                        v14, v15 = v12(v13, v14)

                        if v14 == nil then
                            break
                        end
                        if v15.Name ~= game.Players.LocalPlayer.Team.Name and game:GetService('Players').LocalPlayer:GetAttribute('HasBall') then
                            repeat
                                task.wait()

                                local v16 = {
                                    'ShotActivated',
                                    workspace:WaitForChild('Junk'):WaitForChild('Football'),
                                    Vector3.new(13.054858207702637, 1.623178243637085, -131.73794555664063),
                                    Vector3.new(5.412383079528809, 52.89044952392578, 68.7153549194336),
                                }

                                game:GetService('ReplicatedStorage'):WaitForChild('Packages'):WaitForChild('Knit'):WaitForChild('Services'):WaitForChild('ActionService'):WaitForChild('RE'):WaitForChild('PerformAction'):FireServer(unpack(v16))

                                workspace:WaitForChild('Junk'):WaitForChild('Football').CFrame = v15.Goal.Hitbox.CFrame
                            until not game:GetService('Players').LocalPlayer:GetAttribute('HasBall')

                            task.wait(1.2)

                            return
                        end

                        workspace.Junk.Football.CFrame = game.Players.LocalPlayer.Character.Hitbox.CFrame
                    end
                end, print)
            end
        end)
    end,
})
_MainFeatures:CreateToggle({
    Name = 'Teleport Tackle',
    CurrentValue = false,
    Callback = function(p17)
        Tackle = p17

        if Tackle then
            task.spawn(function()
                while Tackle and task.wait() do
                    xpcall(function()
                        local v18, v19, v20 = pairs(game:GetService('Players'):GetPlayers())

                        while true do
                            local v21

                            v20, v21 = v18(v19, v20)

                            if v20 == nil then
                                break
                            end
                            if v21 ~= game.Players.LocalPlayer and (v21.Team and (v21.Team ~= game.Players.LocalPlayer.Team and (v21:GetAttribute('HasBall') and (v21:GetAttribute('TeamPosition') ~= 'GK' and (v21.Character and v21.Character.PrimaryPart))))) then
                                game.Players.LocalPlayer.Character:PivotTo(v21.Character.PrimaryPart.CFrame * CFrame.new(0, 0, 2))
                                task.wait()

                                local v22 = {
                                    'TackleActivated',
                                    tick(),
                                }

                                game:GetService('ReplicatedStorage').Packages.Knit.Services.ActionService.RF.PerformActionThenGet:InvokeServer(unpack(v22))
                            end
                        end
                    end, print)
                end
            end)
        end
    end,
})
_MainFeatures:CreateToggle({
    Name = 'Bring Ball (Magnet Mode)',
    CurrentValue = false,
    Callback = function(p23)
        MagnetBall = p23

        task.spawn(function()
            while MagnetBall and task.wait(0.4) do
                xpcall(function()
                    workspace.Junk.Football.CFrame = game.Players.LocalPlayer.Character.Hitbox.CFrame
                end, print)
            end
        end)
    end,
})

local _Football = workspace:WaitForChild('Junk'):WaitForChild('Football')
local u25 = false
local u26 = 5
local u27 = nil

_MainFeatures:CreateToggle({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Enable Ball Floating',
    CurrentValue = false,
    Callback = function(p28)
        u25 = p28

        if u25 then
            if _Football and not _Football:FindFirstChild('FloatingForce') then
                u27 = Instance.new('BodyVelocity')
                u27.Name = 'FloatingForce'
                u27.Velocity = Vector3.new(0, u26, 0)
                u27.MaxForce = Vector3.new(0, math.huge, 0)
                u27.Parent = _Football
            end
        elseif _Football:FindFirstChild('FloatingForce') then
            _Football:FindFirstChild('FloatingForce'):Destroy()
        end
    end,
})
_MainFeatures:CreateSlider({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Adjust Float Power',
    Range = {1, 20},
    Increment = 1,
    Suffix = 'Speed',
    CurrentValue = u26,
    Callback = function(p29)
        u26 = p29

        if _Football and _Football:FindFirstChild('FloatingForce') then
            _Football.FloatingForce.Velocity = Vector3.new(0, u26, 0)
        end
    end,
})

local u30 = false
local u31 = 75

_PlayerMods:CreateToggle({
    Name = 'Enable Super Jump',
    CurrentValue = false,
    Callback = function(p32)
        u30 = p32
    end,
})
_PlayerMods:CreateSlider({
    Name = 'Adjust Jump Power',
    Range = {50, 150},
    Increment = 5,
    Suffix = 'Power',
    CurrentValue = u31,
    Callback = function(p33)
        u31 = p33
    end,
})
task.spawn(function()
    while task.wait() do
        local _Character = game.Players.LocalPlayer.Character

        if _Character and _Character:FindFirstChildOfClass('Humanoid') then
            _Character.Humanoid.JumpPower = u30 and u31 or 50
        end
    end
end)
_PlayerMods:CreateToggle({
    Name = 'Infinite Stamina',
    CurrentValue = false,
    Callback = function(p35)
        InfiniteStamina = p35
    end,
})
task.spawn(function()
    local v36 = require(game:GetService('ReplicatedStorage').Packages.Knit)

    while task.wait() do
        if InfiniteStamina then
            v36.SharedInterfaceStates.Stamina.Amount:set(math.huge)
        end
    end
end)

local u37 = false
local u38 = 32
local u39 = 16
local u40 = u39

_PlayerMods:CreateSlider({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Sprint Speed',
    Range = {16, 100},
    Increment = 1,
    Suffix = 'Speed',
    CurrentValue = u38,
    Callback = function(p41)
        u38 = p41
    end,
})
_PlayerMods:CreateToggle({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Enable Sprint',
    CurrentValue = false,
    Callback = function(p42)
        u37 = p42
    end,
})

local _UserInputService = game:GetService('UserInputService')

_UserInputService.InputBegan:Connect(function(p44, p45)
    if not p45 and (p44.KeyCode == Enum.KeyCode.LeftShift and u37) then
        u40 = u38

        local _LocalPlayer = game.Players.LocalPlayer
        local v47 = _LocalPlayer and _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChildOfClass('Humanoid')

        if v47 then
            v47.WalkSpeed = u40
        end
    end
end)
_UserInputService.InputEnded:Connect(function(p48)
    if p48.KeyCode == Enum.KeyCode.LeftShift then
        u40 = u39

        local _LocalPlayer2 = game.Players.LocalPlayer
        local v50 = _LocalPlayer2 and _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChildOfClass('Humanoid')

        if v50 then
            v50.WalkSpeed = u40
        end
    end
end)

local u51 = 4.521276473999023
local u52 = 31.327247619628906
local u53 = false
local u54 = false

_PlayerMods:CreateToggle({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Enable OP Hitbox',
    CurrentValue = false,
    Callback = function(p55)
        u53 = p55
    end,
})
_PlayerMods:CreateSlider({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Adjust Hitbox Size',
    Range = {10, 1000},
    Increment = 1,
    Suffix = 'Size',
    CurrentValue = u51,
    Callback = function(p56)
        u51 = p56
    end,
})
_PlayerMods:CreateToggle({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Enable OP Hitbox Goal',
    CurrentValue = false,
    Callback = function(p57)
        u54 = p57
    end,
})
_PlayerMods:CreateSlider({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Adjust Hitbox Goal Size',
    Range = {10, 1000},
    Increment = 1,
    Suffix = 'Size',
    CurrentValue = u52,
    Callback = function(p58)
        u52 = p58
    end,
})
_PlayerMods:CreateButton({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Reset Hitbox',
    Callback = function()
        local _Character2 = game.Players.LocalPlayer.Character

        if _Character2 and _Character2:FindFirstChild('Hitbox') then
            _Character2.Hitbox.Size = Vector3.new(4.521, 5.73, 2.398)
            u53 = false

            u1:Notify({
                Title = '\u{fffd}\u{fffd} Hitbox Reset',
                Content = 'Hitbox has been reset to default!',
                Duration = 2,
            })
        end
    end,
})
_PlayerMods:CreateButton({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Reset Goal Hitbox',
    Callback = function()
        local v60, v61, v62 = pairs(workspace.Stadium.Teams:GetChildren())

        while true do
            local v63

            v62, v63 = v60(v61, v62)

            if v62 == nil then
                break
            end
            if v63.Name ~= game.Players.LocalPlayer.Team.Name and v63.Goal and v63.Goal:FindFirstChild('Hitbox') then
                v63.Goal.Hitbox.Size = Vector3.new(31.327, 11.277, 8.339)
                u54 = false

                u1:Notify({
                    Title = '\u{fffd}\u{fffd} Goal Hitbox Reset',
                    Content = 'Goal Hitbox has been reset to default!',
                    Duration = 2,
                })
            end
        end
    end,
})
_PlayerMods:CreateSlider({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Hitbox Transparency',
    Range = {0, 1},
    Increment = 0.1,
    Suffix = 'Transparency',
    CurrentValue = 0.1,
    Callback = function(p64)
        local _Character3 = game.Players.LocalPlayer.Character

        if _Character3 and _Character3:FindFirstChild('Hitbox') then
            _Character3.Hitbox.Transparency = p64
        end
    end,
})
_PlayerMods:CreateSlider({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Hitbox Goal Transparency',
    Range = {0, 1},
    Increment = 0.1,
    Suffix = 'Transparency',
    CurrentValue = 0.1,
    Callback = function(p66)
        local v67, v68, v69 = pairs(workspace.Stadium.Teams:GetChildren())

        while true do
            local v70

            v69, v70 = v67(v68, v69)

            if v69 == nil then
                break
            end
            if v70.Name ~= game.Players.LocalPlayer.Team.Name and v70.Goal and v70.Goal:FindFirstChild('Hitbox') then
                v70.Goal.Hitbox.Transparency = p66
            end
        end
    end,
})
task.spawn(function()
    while task.wait() do
        local _Character4 = game.Players.LocalPlayer.Character

        if u53 and (_Character4 and _Character4:FindFirstChild('Hitbox')) then
            _Character4.Hitbox.Size = Vector3.new(u51, u51, u51)
        end
    end
end)
task.spawn(function()
    while task.wait() do
        local v72, v73, v74 = pairs(workspace.Stadium.Teams:GetChildren())

        while true do
            local v75

            v74, v75 = v72(v73, v74)

            if v74 == nil then
                break
            end
            if u54 and (v75.Name ~= game.Players.LocalPlayer.Team.Name and v75.Goal) and v75.Goal:FindFirstChild('Hitbox') then
                v75.Goal.Hitbox.Size = Vector3.new(u52, u52, u52)
            end
        end
    end
end)

local u76 = 'Home'
local u77 = 'CF'

_PlayerMods:CreateDropdown({
    Name = 'Choose Team',
    Options = {
        'Home',
        'Away',
    },
    CurrentOption = {u76},
    MultipleOptions = false,
    Callback = function(p78)
        u76 = p78[1]
    end,
})
_PlayerMods:CreateDropdown({
    Name = 'Pick a Positons',
    Options = {
        'CF',
        'LF',
        'RF',
        'CM',
        'LB',
        'RB',
        'GK',
    },
    CurrentOption = {u77},
    MultipleOptions = false,
    Flag = 'PositionDropdown',
    Callback = function(p79)
        u77 = p79[1]
    end,
})
_PlayerMods:CreateButton({
    Name = 'Join',
    Callback = function()
        local v80 = {}
        local v81 = {
            Team = game:GetService('Teams'):WaitForChild(u76),
            TeamPosition = u77,
        }

        v80[1] = v81

        game:GetService('ReplicatedStorage'):WaitForChild('__GamemodeComm'):WaitForChild('RE'):WaitForChild('_RequestJoin'):FireServer(unpack(v80))
    end,
})
_ServerService:CreateButton({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Rejoin Server',
    Callback = function()
        local _TeleportService = game:GetService('TeleportService')
        local _LocalPlayer3 = game:GetService('Players').LocalPlayer

        if _LocalPlayer3 then
            _TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, _LocalPlayer3)
        end
    end,
})

local v84 = u1

u1.Notify(v84, {
    Title = '\u{fffd}\u{fffd} Loaded!',
    Content = 'Esan HUB is ready to use!',
    Duration = 3,
})
