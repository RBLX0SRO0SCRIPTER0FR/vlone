
local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Hyper0002/Dark/refs/heads/main/Lib'))()

game:GetService('Players')
game:GetService('TextChatService')
game:GetService('ReplicatedStorage')
game:GetService('RunService')
game:GetService('TweenService')
game:GetService('UserInputService')
game:GetService('StarterGui')
game:GetService('Lighting')
game:GetService('SoundService')
game:GetService('HttpService')
game:GetService('MarketplaceService')
game:GetService('Workspace')

local v2 = u1:CreateWindow({
    Name = 'Dark Hub',
    Icon = 0,
    LoadingTitle = 'Dark Hub - Better Anime',
    LoadingSubtitle = 'by GalaxyPro \u{e000}',
    Theme = 'Default',
    DisableRayfieldPrompts = true,
    DisableBuildWarnings = true,
    ConfigurationSaving = {
        Enabled = true,
        FolderName = 'DarkHub-BetterAnime',
        FileName = 'Dark',
    },
    Discord = {
        Enabled = true,
        Invite = 'darkhub',
        RememberJoins = true,
    },
    KeySystem = false,
    KeySettings = {
        Title = 'Dark Hub',
        Subtitle = 'Get The Key By Doing Linkversi! \u{2b07}',
        Note = 'https://ossified-inky-scion.glitch.me/',
        FileName = 'darkhubxbakey',
        SaveKey = true,
        GrabKeyFromSite = true,
        Key = {
            'Galaxy',
            'https://raw.githubusercontent.com/GalaxyPro02/Dark-Hub/refs/heads/main/Dark%20Hub%20Key',
            'https://fbe55c28-0256-406a-8350-4e2f2736836d-00-1tq1vwix2dy8d.worf.replit.dev/raw/githubusercontent.com/GalaxyPro02/Dark-Hub/refs/heads/main/Dark%20Hub%20Key',
        },
    },
})
local _Info = v2:CreateTab('Info', 92539125268353)
local _Main = v2:CreateTab('Main', 102147803782371)
local _BetterAnime = v2:CreateTab('Better Anime', 77277051304500)
local _Visuals = v2:CreateTab('Visuals', 124066082533356)
local _Settings = v2:CreateTab('Settings', 78158664689994)
local v8 = _Info

_Info.CreateSection(v8, 'Dark Hub Info')
task.spawn(function()
    _Info:CreateLabel('Dark Hub Made By: GalaxyPro \u{e000}')

    local _TextChatService = game:GetService('TextChatService')
    local _Players = game:GetService('Players')

    function _TextChatService.OnIncomingMessage(p11)
        local _TextChatMessageProperties = Instance.new('TextChatMessageProperties')

        if p11.TextSource then
            local v13 = _Players:GetPlayerByUserId(p11.TextSource.UserId)

            if v13 and v13.Name == 'BloxFruitNoobWomen' then
                _TextChatMessageProperties.PrefixText = "<font color='#000000'>[Creator]</font> " .. p11.PrefixText
                _TextChatMessageProperties.PrefixText = _TextChatMessageProperties.PrefixText:gsub(v13.Name, v13.Name .. ' \u{e000}')
            end
        end

        return _TextChatMessageProperties
    end
end)
_Main:CreateLabel('Sorry Because My English Not Good \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}', 4483362458, Color3.fromRGB(255, 255, 255), false)

local u14 = tick()
local v15 = _Info
local u16 = _Info.CreateLabel(v15, 'Executed Time: 0m')

task.spawn(function()
    while true do
        local v17 = math.floor(tick() - u14)
        local v18 = math.floor(v17 / 60)
        local v19 = math.floor(v18 / 60)
        local v20 = v18 % 60

        u16:Set('Executed Time: ' .. (v19 > 0 and v19 .. 'h ' .. v20 .. 'm' or v20 .. 'm'))
        task.wait(10)
    end
end)

local v21 = _Info

_Info.CreateSection(v21, 'Executor Info')

local v22 = 'Unknown'

if identifyexecutor then
    v22 = identifyexecutor()
elseif KRNL_LOADED then
    v22 = 'KRNL'
elseif is_sirhurt_closure then
    v22 = 'SirHurt'
elseif syn and syn.protect_gui then
    v22 = 'Synapse X'
elseif getexecutorname then
    v22 = getexecutorname()
end

local v23 = _Info

_Info.CreateLabel(v23, 'Executor: ' .. v22)

local v24 = _Info

_Info.CreateSection(v24, 'Player Info')

local v25 = _Info

_Info.CreateLabel(v25, 'Display Name: ' .. game.Players.LocalPlayer.DisplayName)

local v26 = _Info

_Info.CreateLabel(v26, 'Player Username: ' .. game.Players.LocalPlayer.Name)

local v27 = _Info

_Info.CreateLabel(v27, 'Account Age: ' .. game.Players.LocalPlayer.AccountAge .. ' days')

local v28 = _Info

_Info.CreateSection(v28, 'Server Info')

local v29 = _Info
local u30 = _Info.CreateLabel(v29, 'Server Uptime: Checking...')
local v31 = _Info
local u32 = _Info.CreateLabel(v31, 'Players Online: ' .. #game.Players:GetPlayers())
local v33 = _Info

_Info.CreateLabel(v33, 'Server Job ID: ' .. game.JobId)
task.spawn(function()
    while true do
        local v34 = os.clock()
        local v35 = math.floor(v34 / 60)
        local v36 = math.floor(v35 / 60)
        local v37 = v35 % 60

        u30:Set('Server Uptime: ' .. (v36 > 0 and v36 .. 'h ' .. v37 .. 'm' or v37 .. 'm'))
        task.wait(10)
    end
end)
game.Players.PlayerAdded:Connect(function()
    u32:Set('Players Online: ' .. #game.Players:GetPlayers())
end)
game.Players.PlayerRemoving:Connect(function()
    u32:Set('Players Online: ' .. #game.Players:GetPlayers())
end)
_Main:CreateSection('Hitbox - PvP/Fun')

local _Players2 = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _LocalPlayer = _Players2.LocalPlayer
local u41 = 5
local u42 = false
local u43 = 0.5
local u44 = false

_Main:CreateSlider({
    Name = 'Hitbox Size',
    Range = {2, 10},
    Increment = 1,
    Suffix = '',
    CurrentValue = 5,
    Flag = 'HitboxSizeSlider',
    Callback = function(p45)
        u41 = p45
    end,
})
_Main:CreateToggle({
    Name = 'Hitbox Expand',
    CurrentValue = false,
    Flag = 'HitboxExpandToggle',
    Callback = function(p46)
        u42 = p46
    end,
})
_Main:CreateSlider({
    Name = 'Box Transparent',
    Range = {0, 10},
    Increment = 1,
    Suffix = '',
    CurrentValue = 5,
    Flag = 'BoxTransparencySlider',
    Callback = function(p47)
        u43 = p47 / 10
    end,
})
_Main:CreateToggle({
    Name = 'Box',
    CurrentValue = false,
    Flag = 'BoxToggle',
    Callback = function(p48)
        u44 = p48
    end,
})
_RunService.RenderStepped:Connect(function()
    local v49 = _Players2
    local v50, v51, v52 = ipairs(v49:GetPlayers())

    while true do
        local v53

        v52, v53 = v50(v51, v52)

        if v52 == nil then
            break
        end
        if v53 ~= _LocalPlayer and v53.Character and v53.Character:FindFirstChild('HumanoidRootPart') then
            local _HumanoidRootPart = v53.Character.HumanoidRootPart

            if u42 then
                _HumanoidRootPart.Size = Vector3.new(u41, u41, u41)
                _HumanoidRootPart.Transparency = 1
                _HumanoidRootPart.CanCollide = false
            else
                _HumanoidRootPart.Size = Vector3.new(2, 2, 1)
                _HumanoidRootPart.Transparency = 1
                _HumanoidRootPart.CanCollide = false
            end

            local _BoxVisual = _HumanoidRootPart:FindFirstChild('BoxVisual')

            if u44 then
                if _BoxVisual then
                    _BoxVisual.Size = _HumanoidRootPart.Size
                    _BoxVisual.Transparency = u43
                    _BoxVisual.Color3 = v53.Team and v53.Team.TeamColor.Color or Color3.fromRGB(255, 255, 255)
                    _BoxVisual.Visible = true
                else
                    local _BoxHandleAdornment = Instance.new('BoxHandleAdornment')

                    _BoxHandleAdornment.Name = 'BoxVisual'
                    _BoxHandleAdornment.Adornee = _HumanoidRootPart
                    _BoxHandleAdornment.AlwaysOnTop = true
                    _BoxHandleAdornment.ZIndex = 10
                    _BoxHandleAdornment.Size = _HumanoidRootPart.Size
                    _BoxHandleAdornment.Color3 = v53.Team and v53.Team.TeamColor.Color or Color3.fromRGB(255, 255, 255)
                    _BoxHandleAdornment.Transparency = u43
                    _BoxHandleAdornment.Parent = _HumanoidRootPart
                end
            elseif _BoxVisual then
                _BoxVisual:Destroy()
            end
        end
    end
end)
_Main:CreateSection('Swords')

local u57 = false
local u58 = true
local u59 = 15
local _LocalPlayer2 = game:GetService('Players').LocalPlayer

_Main:CreateSlider({
    Name = 'Sword Aura Range',
    Range = {1, 30},
    Increment = 1,
    Suffix = ' studs',
    CurrentValue = 5,
    Flag = 'AuraRange',
    Callback = function(p61)
        u59 = p61
    end,
})
_Main:CreateToggle({
    Name = 'Sword Aura',
    CurrentValue = false,
    Flag = 'SwordAuraToggle',
    Callback = function(p62)
        u57 = p62

        u1:Notify({
            Title = 'Sword Aura',
            Content = 'Sword Aura has been ' .. (p62 and 'Enabled' or 'Disabled'),
            Duration = 4,
            Image = 4483362458,
        })
    end,
})
_Main:CreateToggle({
    Name = 'Team Check',
    CurrentValue = true,
    Flag = 'TeamCheckToggle',
    Callback = function(p63)
        u58 = p63

        u1:Notify({
            Title = 'Team Check',
            Content = 'Team Check has been ' .. (p63 and 'Enabled' or 'Disabled'),
            Duration = 4,
            Image = 4483362458,
        })
    end,
})
game:GetService('RunService').RenderStepped:Connect(function()
    if u57 then
        local v64, v65, v66 = ipairs(game.Players:GetPlayers())

        while true do
            local v67

            v66, v67 = v64(v65, v66)

            if v66 == nil then
                break
            end
            if v67 ~= _LocalPlayer2 and v67.Character and (v67.Character:FindFirstChild('Humanoid') and v67.Character.Humanoid.Health > 0 and (v67.Character:FindFirstChild('HumanoidRootPart') and (not u58 or v67.Team ~= _LocalPlayer2.Team) and (not v67.Team or v67.Team.Name ~= 'Spectator') and _LocalPlayer2:DistanceFromCharacter(v67.Character.HumanoidRootPart.Position) <= u59)) then
                local _Character = _LocalPlayer2.Character

                if _Character then
                    _Character = _LocalPlayer2.Character:FindFirstChildOfClass('Tool')
                end
                if _Character and _Character:FindFirstChild('Handle') then
                    _Character:Activate()

                    local v69, v70, v71 = ipairs(v67.Character:GetChildren())

                    while true do
                        local v72

                        v71, v72 = v69(v70, v71)

                        if v71 == nil then
                            break
                        end
                        if v72:IsA('BasePart') then
                            firetouchinterest(_Character.Handle, v72, 0)
                            firetouchinterest(_Character.Handle, v72, 1)
                        end
                    end
                end
            end
        end
    end
end)
_Main:CreateSection('Better Aim [ Helpful ]')

local _Players3 = game:GetService('Players')
local _RunService2 = game:GetService('RunService')
local _LocalPlayer3 = _Players3.LocalPlayer
local u76 = false
local u77 = true
local u78 = nil
local u79 = 50

_Main:CreateSlider({
    Name = 'Aimbot Speed',
    Range = {1, 50},
    Increment = 1,
    CurrentValue = 50,
    Flag = 'AimbotSpeed',
    Callback = function(p80)
        u79 = p80

        u1:Notify({
            Title = 'Aimbot Speed',
            Content = 'Speed set to ' .. tostring(p80),
            Duration = 3,
            Image = 4483362458,
        })
    end,
})
_Main:CreateToggle({
    Name = 'Team Check',
    CurrentValue = true,
    Flag = 'AimbotTeamCheck',
    Callback = function(p81)
        u77 = p81

        u1:Notify({
            Title = 'Team Check',
            Content = u77 and 'Enabled (Won\u{2019}t target teammates)' or 'Disabled (Will target all)',
            Duration = 3,
            Image = 4483362458,
        })
    end,
})
_Main:CreateToggle({
    Name = 'Aimbot (Look at Nearest Enemy)',
    CurrentValue = false,
    Flag = 'AimbotToggle',
    Callback = function(p82)
        u76 = p82

        if u76 then
            u1:Notify({
                Title = 'Aimbot Activated',
                Content = 'Character will face nearest enemy (ignores Spectators)',
                Duration = 3,
                Image = 4483362458,
            })

            u78 = _RunService2.RenderStepped:Connect(function()
                local _Character2 = _LocalPlayer3.Character

                if _Character2 then
                    _Character2 = _Character2:FindFirstChild('HumanoidRootPart')
                end
                if _Character2 then
                    local _huge = math.huge
                    local v85 = _Players3
                    local v86, v87, v88 = ipairs(v85:GetPlayers())
                    local v89 = nil

                    while true do
                        local v90

                        v88, v90 = v86(v87, v88)

                        if v88 == nil then
                            break
                        end
                        if v90 ~= _LocalPlayer3 and v90.Character and (v90.Character:FindFirstChild('Head') and (tostring(v90.Team):lower() ~= 'spectator' and (not u77 or v90.Team ~= _LocalPlayer3.Team))) then
                            local _Magnitude = (v90.Character.Head.Position - _Character2.Position).Magnitude

                            if _Magnitude < _huge then
                                v89 = v90
                                _huge = _Magnitude
                            end
                        end
                    end

                    if v89 and v89.Character and v89.Character:FindFirstChild('Head') then
                        local _Position = v89.Character.Head.Position
                        local v93 = CFrame.lookAt(_Character2.Position, Vector3.new(_Position.X, _Character2.Position.Y, _Position.Z))

                        _Character2.CFrame = _Character2.CFrame:Lerp(v93, u79 / 50)
                    end
                end
            end)
        else
            if u78 then
                u78:Disconnect()

                u78 = nil
            end

            u1:Notify({
                Title = 'Aimbot Deactivated',
                Content = 'No longer targeting enemies',
                Duration = 3,
                Image = 4483362458,
            })
        end
    end,
})

local _Players4 = game:GetService('Players')
local _RunService3 = game:GetService('RunService')
local _LocalPlayer4 = _Players4.LocalPlayer
local _CurrentCamera = workspace.CurrentCamera
local u98 = false
local u99 = nil
local u100 = 5

_Main:CreateSlider({
    Name = 'Camlock Speed',
    Range = {1, 50},
    Increment = 1,
    CurrentValue = 5,
    Flag = 'CamlockSpeed',
    Callback = function(p101)
        u100 = p101

        u1:Notify({
            Title = 'Camlock Speed',
            Content = 'Rotation speed set to ' .. tostring(p101),
            Duration = 3,
            Image = 4483362458,
        })
    end,
})
_Main:CreateToggle({
    Name = 'Camlock (Look at Nearest Enemy)',
    CurrentValue = false,
    Flag = 'CamlockToggle',
    Callback = function(p102)
        u98 = p102

        if u98 then
            u1:Notify({
                Title = 'Camlock Activated',
                Content = 'Camera is now locking onto nearest enemy (excluding Spectators)',
                Duration = 3,
                Image = 4483362458,
            })

            u99 = _RunService3.RenderStepped:Connect(function()
                local _Character3 = _LocalPlayer4.Character

                if _Character3 then
                    _Character3 = _Character3:FindFirstChild('HumanoidRootPart')
                end
                if _Character3 then
                    local _huge2 = math.huge
                    local v105 = _Players4
                    local v106, v107, v108 = ipairs(v105:GetPlayers())
                    local v109 = nil

                    while true do
                        local v110

                        v108, v110 = v106(v107, v108)

                        if v108 == nil then
                            break
                        end
                        if v110 ~= _LocalPlayer4 and v110.Character and (v110.Character:FindFirstChild('Head') and tostring(v110.Team):lower() ~= 'spectator') then
                            local _Magnitude2 = (v110.Character.Head.Position - _Character3.Position).Magnitude

                            if _Magnitude2 < _huge2 then
                                v109 = v110
                                _huge2 = _Magnitude2
                            end
                        end
                    end

                    if v109 and v109.Character and v109.Character:FindFirstChild('Head') then
                        local _Position2 = v109.Character.Head.Position
                        local _Position3 = _CurrentCamera.CFrame.Position
                        local v114 = CFrame.lookAt(_Position3, _Position2)

                        _CurrentCamera.CFrame = _CurrentCamera.CFrame:Lerp(v114, u100 / 50)
                    end
                end
            end)
        else
            if u99 then
                u99:Disconnect()

                u99 = nil
            end

            u1:Notify({
                Title = 'Camlock Deactivated',
                Content = 'Camera no longer tracking enemies',
                Duration = 3,
                Image = 4483362458,
            })
        end
    end,
})
_Main:CreateSection('Auto Jump [ Helpful ]')

local _Players5 = game:GetService('Players')
local _LocalPlayer5 = _Players5.LocalPlayer
local u117 = 'Always'
local u118 = 10
local u119 = 1
local u120 = false
local u121 = false

_Main:CreateDropdown({
    Name = 'Jump Mode',
    Options = {
        'Always',
        'Near Player',
    },
    CurrentOption = 'Always',
    Callback = function(p122)
        u117 = p122
    end,
})
_Main:CreateSlider({
    Name = 'Near Player Distance',
    Range = {5, 50},
    Increment = 1,
    Suffix = 'Studs',
    CurrentValue = 10,
    Callback = function(p123)
        u118 = p123
    end,
})
_Main:CreateSlider({
    Name = 'Jump Speed',
    Range = {1, 5},
    Increment = 1,
    Suffix = 'Seconds',
    CurrentValue = 1,
    Callback = function(p124)
        u119 = p124
    end,
})
_Main:CreateToggle({
    Name = 'Auto Jump',
    CurrentValue = false,
    Callback = function(p125)
        u120 = p125

        u1:Notify({
            Title = 'Auto Jump',
            Content = (p125 and 'Enabled' or 'Disabled') .. ' (Mode: ' .. u117 .. ')',
            Duration = 5,
            Image = 4483362458,
        })
    end,
})
_Main:CreateToggle({
    Name = 'Team Check',
    CurrentValue = false,
    Callback = function(p126)
        u121 = p126
    end,
})
task.spawn(function()
    while true do
        repeat
            task.wait(0.1)
        until u120

        local v127 = _LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:Wait()
        local v128

        if v127 then
            v128 = v127:FindFirstChildOfClass('Humanoid')
        else
            v128 = v127
        end
        if v127 then
            v127 = v127:FindFirstChild('HumanoidRootPart')
        end
        if v128 and v127 then
            if u117 ~= 'Always' then
                if u117 == 'Near Player' then
                    local v129 = _Players5
                    local v130, v131, v132 = ipairs(v129:GetPlayers())
                    local v133 = false

                    while true do
                        local v134

                        v132, v134 = v130(v131, v132)

                        if v132 == nil then
                            break
                        end

                        local u135 = false

                        local function v136()
                            u135 = true
                        end

                        if v134 ~= _LocalPlayer5 and v134.Character and (v134.Character:FindFirstChild('HumanoidRootPart') and (not v134.Team or v134.Team.Name ~= 'Spectator') and ((not u121 or v134.Team == _LocalPlayer5.Team) and (v134.Character.HumanoidRootPart.Position - v127.Position).Magnitude <= u118)) then
                            v136()

                            v133 = true
                        end
                        if u135 then
                        end
                    end

                    if v133 then
                        v128:ChangeState(Enum.HumanoidStateType.Jumping)
                        task.wait(u119)
                    end
                end
            else
                v128:ChangeState(Enum.HumanoidStateType.Jumping)
                task.wait(0.3)
            end
        end
    end
end)
_Main:CreateSection('Follow/Walk [ New! ]')

local _Players6 = game:GetService('Players')
local _RunService4 = game:GetService('RunService')
local _LocalPlayer6 = _Players6.LocalPlayer
local u140 = 'Nearest Player'
local u141 = 'Straight'
local u142 = false
local u143 = true
local u144 = true
local u146 = _Main:CreateDropdown({
    Name = 'Choose Player',
    Options = {
        'Nearest Player',
        'Lowest Health',
    },
    CurrentOption = 'Nearest Player',
    Flag = 'FollowDropdown',
    Callback = function(p145)
        u140 = p145
    end,
})

_Main:CreateDropdown({
    Name = 'Follow Type',
    Options = {
        'Straight',
        'Back',
    },
    CurrentOption = 'Straight',
    Flag = 'FollowType',
    Callback = function(p147)
        u141 = p147
    end,
})
_Main:CreateToggle({
    Name = 'Follow Player',
    CurrentValue = false,
    Flag = 'FollowToggle',
    Callback = function(p148)
        u142 = p148

        u1:Notify({
            Title = 'Follow',
            Content = p148 and 'Following Enabled' or 'Following Disabled',
            Duration = 5,
        })
    end,
})
_Main:CreateToggle({
    Name = 'Team Check',
    CurrentValue = true,
    Flag = 'NoTeamFollowToggle',
    Callback = function(p149)
        u143 = p149

        u1:Notify({
            Title = 'Team Follow',
            Content = p149 and "Won't Follow Teammates" or 'Following Teammates Enabled',
            Duration = 5,
        })
    end,
})

local function v156()
    local v150 = _Players6
    local v151, v152, v153 = ipairs(v150:GetPlayers())
    local v154 = {
        'Nearest Player',
        'Lowest Health',
    }

    while true do
        local v155

        v153, v155 = v151(v152, v153)

        if v153 == nil then
            break
        end
        if v155 ~= _LocalPlayer6 then
            table.insert(v154, v155.DisplayName)
        end
    end

    u146:Refresh(v154, true)
end

_Players6.PlayerAdded:Connect(v156)
_Players6.PlayerRemoving:Connect(v156)
v156()
_RunService4.RenderStepped:Connect(function()
    if not u142 then
        return
    end
    if not (_LocalPlayer6.Character and _LocalPlayer6.Character:FindFirstChild('HumanoidRootPart')) then
        return
    end

    local _huge3 = math.huge
    local _huge4 = math.huge
    local v159 = _Players6
    local v160, v161, v162 = ipairs(v159:GetPlayers())
    local v163 = nil

    while true do
        local v164

        v162, v164 = v160(v161, v162)

        if v162 == nil then
            v164 = v163

            break
        end

        local u165 = false

        local function v166()
            u165 = true
        end

        if v164 == _LocalPlayer6 or not v164.Character or (not v164.Character:FindFirstChild('HumanoidRootPart') or (not v164.Character:FindFirstChild('Humanoid') or u144 and (v164.Team and v164.Team.Name == 'Spectator'))) then
            v164 = v163
        else
            local _Magnitude3 = (v164.Character.HumanoidRootPart.Position - _LocalPlayer6.Character.HumanoidRootPart.Position).Magnitude
            local _Health = v164.Character.Humanoid.Health

            if u143 and v164.Team == _LocalPlayer6.Team then
                v164 = v163
            elseif u140 ~= 'Nearest Player' or _Magnitude3 >= _huge3 then
                if u140 ~= 'Lowest Health' or (_Health >= _huge4 or 0 >= _Health) then
                    if v164.DisplayName ~= u140 then
                        v164 = v163
                    else
                        v166()
                    end
                else
                    _huge4 = _Health
                end
            else
                _huge3 = _Magnitude3
            end
        end
        if u165 then
            break
        end

        v163 = v164
    end

    local v169 = v164 and v164.Character and (v164.Character:FindFirstChild('HumanoidRootPart') and _LocalPlayer6.Character:FindFirstChild('Humanoid'))

    if v169 then
        local v170 = u141 == 'Back' and -v164.Character.HumanoidRootPart.CFrame.LookVector * 3 or Vector3.new()

        v169:MoveTo(v164.Character.HumanoidRootPart.Position + v170)
    end
end)
_Main:CreateToggle({
    Name = 'Block Spectator',
    CurrentValue = true,
    Flag = 'BlockSpectatorToggle',
    Callback = function(p171)
        u144 = p171

        u1:Notify({
            Title = 'Spectator Block',
            Content = p171 and "Won't Follow Spectators" or 'Following Spectators Enabled',
            Duration = 5,
        })
    end,
})
_Main:CreateSection('Trolls [ Updated ] Maybe Still some bugs')

local _Players7 = game:GetService('Players')
local _RunService5 = game:GetService('RunService')
local _LocalPlayer7 = _Players7.LocalPlayer
local u175 = 10000
local u176 = false
local u177 = nil
local u178 = 'WalkFling'

_Main:CreateDropdown({
    Name = 'Fling Type',
    Options = {
        'WalkFling',
        'TweenFling [Soon]',
        'TeleportFling [Soon]',
    },
    CurrentOption = 'WalkFling',
    Flag = 'FlingTypeDropdown',
    Callback = function(p179)
        u178 = p179
    end,
})
_Main:CreateSlider({
    Name = 'Fling Strength',
    Range = {1000, 50000},
    Increment = 1000,
    CurrentValue = u175,
    Flag = 'FlingStrengthSlider',
    Callback = function(p180)
        u175 = p180
    end,
})
_Main:CreateToggle({
    Name = 'Fling',
    CurrentValue = false,
    Flag = 'WalkFlingToggle',
    Callback = function(p181)
        u176 = p181

        if u176 and u178 == 'WalkFling' then
            u1:Notify({
                Title = 'Fling Enabled',
                Content = 'WalkFling is now active.',
                Duration = 5,
                Image = 4483362458,
            })

            u177 = _RunService5.Heartbeat:Connect(function()
                local _Character4 = _LocalPlayer7.Character

                if _Character4 and _Character4:FindFirstChild('HumanoidRootPart') then
                    local _HumanoidRootPart2 = _Character4.HumanoidRootPart
                    local v184 = _Players7
                    local v185, v186, v187 = ipairs(v184:GetPlayers())

                    while true do
                        local v188

                        v187, v188 = v185(v186, v187)

                        if v187 == nil then
                            break
                        end
                        if v188 ~= _LocalPlayer7 and v188.Character and v188.Character:FindFirstChild('HumanoidRootPart') then
                            local _HumanoidRootPart3 = v188.Character.HumanoidRootPart
                            local _Magnitude4 = (_HumanoidRootPart2.Position - _HumanoidRootPart3.Position).Magnitude

                            if _Magnitude4 < 5 and _Magnitude4 <= 500 then
                                _HumanoidRootPart3.AssemblyLinearVelocity = (_HumanoidRootPart3.Position - _HumanoidRootPart2.Position).Unit * u175
                            end
                        end
                    end
                end
            end)
        else
            if u177 then
                u177:Disconnect()

                u177 = nil
            end

            u1:Notify({
                Title = 'Fling Disabled',
                Content = 'Fling has been turned off.',
                Duration = 5,
                Image = 4483362458,
            })
        end
    end,
})
_Main:CreateSection('Safe Mode [ Updated ]')

local _Players8 = game:GetService('Players')
local _RunService6 = game:GetService('RunService')
local _LocalPlayer8 = _Players8.LocalPlayer
local u194 = Vector3.new(-1.745, 75, 9.762)
local u195 = nil
local u196 = false

_Main:CreateSlider({
    Name = 'Safe Mode HP',
    Range = {0, 99},
    Increment = 1,
    Suffix = 'HP',
    CurrentValue = 30,
    Flag = 'SafeModeHP',
    Callback = function(p197)
        getgenv().SafeModeHP = p197
    end,
})
_Main:CreateToggle({
    Name = 'Safe Mode',
    CurrentValue = false,
    Flag = 'SafeModeToggle',
    Callback = function(p198)
        getgenv().SafeModeToggle = p198

        u1:Notify({
            Title = 'Safe Mode ' .. (p198 and 'Enabled' or 'Disabled'),
            Content = p198 and 'You will teleport to safety when HP is low.' or 'Safe Mode is now off.',
            Duration = 5,
            Image = 4483362458,
        })
    end,
})
_Main:CreateSlider({
    Name = 'Teleport Back HP',
    Range = {0, 99},
    Increment = 1,
    Suffix = 'HP',
    CurrentValue = 50,
    Flag = 'TeleportBackHP',
    Callback = function(p199)
        getgenv().TeleportBackHP = p199
    end,
})
_Main:CreateToggle({
    Name = 'Teleport Back',
    CurrentValue = false,
    Flag = 'TeleportBackToggle',
    Callback = function(p200)
        getgenv().TeleportBackToggle = p200

        u1:Notify({
            Title = 'Teleport Back ' .. (p200 and 'Enabled' or 'Disabled'),
            Content = p200 and "You'll return when HP is recovered." or 'Teleport Back is now off.',
            Duration = 5,
            Image = 4483362458,
        })
    end,
})
_RunService6.Heartbeat:Connect(function()
    local _Character5 = _LocalPlayer8.Character
    local v202

    if _Character5 then
        v202 = _Character5:FindFirstChild('Humanoid')
    else
        v202 = _Character5
    end
    if _Character5 then
        _Character5 = _Character5:FindFirstChild('HumanoidRootPart')
    end
    if v202 and _Character5 then
        if getgenv().SafeModeToggle and (v202.Health <= (getgenv().SafeModeHP or 30) and not u196) then
            u195 = _Character5.Position
            _Character5.CFrame = CFrame.new(u194)
            u196 = true

            u1:Notify({
                Title = 'Safe Mode Triggered',
                Content = 'Teleported to Safe Zone!',
                Duration = 5,
                Image = 4483362458,
            })
        end
        if getgenv().TeleportBackToggle and (v202.Health >= (getgenv().TeleportBackHP or 50) and u196) then
            _Character5.CFrame = CFrame.new(u195)
            u196 = false

            u1:Notify({
                Title = 'Returned',
                Content = 'Teleported back to previous spot.',
                Duration = 5,
                Image = 4483362458,
            })
        end
    end
end)
_Main:CreateSection('No Clip')
_Main:CreateToggle({
    Name = 'Remove Barrier',
    CurrentValue = false,
    Flag = 'DestroyBarrier',
    Callback = function(p203)
        local v204 = p203 and workspace.Baseplate:FindFirstChild('Barrier')

        if v204 then
            v204:Destroy()
        end
    end,
})
_Main:CreateSection('Movement')

local _RunService7 = game:GetService('RunService')
local _LocalPlayer9 = game.Players.LocalPlayer
local u207 = nil
local u208 = 16
local u209 = 50
local u210 = true
local u211 = true
local u212 = nil

local function u213()
    u207 = (_LocalPlayer9.Character or _LocalPlayer9.CharacterAdded:Wait()):WaitForChild('Humanoid')
end

u213()
_LocalPlayer9.CharacterAdded:Connect(function()
    u213()
end)
_Main:CreateSlider({
    Name = 'Speed Slider',
    Range = {16, 100},
    Increment = 1,
    Suffix = 'Speed',
    CurrentValue = u208,
    Flag = 'SpeedSlider',
    Callback = function(p214)
        u208 = p214

        if u207 then
            u207.WalkSpeed = u208
        end
    end,
})
_Main:CreateToggle({
    Name = 'Speed Loop On/Off',
    CurrentValue = true,
    Flag = 'SpeedLoopToggle',
    Callback = function(p215)
        u210 = p215

        if u212 then
            u212:Disconnect()

            u212 = nil
        end
        if p215 then
            u212 = _RunService7.Heartbeat:Connect(function()
                if u207 and u207.WalkSpeed ~= u208 then
                    u207.WalkSpeed = u208
                end
            end)
        end
    end,
})
_Main:CreateButton({
    Name = 'Reset Speed',
    Callback = function()
        u208 = 16

        if u207 then
            u207.WalkSpeed = 16
        end

        u1:Notify({
            Title = 'Speed Reset',
            Content = 'WalkSpeed has been reset to 16',
            Duration = 6.5,
            Image = 4483362458,
        })
    end,
})
_Main:CreateSlider({
    Name = 'Jump Power Slider',
    Range = {50, 150},
    Increment = 5,
    Suffix = 'Jump',
    CurrentValue = u209,
    Flag = 'JumpPowerSlider',
    Callback = function(p216)
        u209 = p216

        if u207 then
            u207.JumpPower = u209
        end
    end,
})
_RunService7.Heartbeat:Connect(function()
    if u211 and (u207 and u207.JumpPower ~= u209) then
        u207.JumpPower = u209
    end
end)
_Main:CreateButton({
    Name = 'Reset Jump Power',
    Callback = function()
        u209 = 50

        if u207 then
            u207.JumpPower = 50
        end

        u1:Notify({
            Title = 'Jump Power Reset',
            Content = 'JumpPower has been reset to 50',
            Duration = 6.5,
            Image = 4483362458,
        })
    end,
})
_BetterAnime:CreateSection('Infinite Coins')
_BetterAnime:CreateToggle({
    Name = 'Infinite Coins',
    CurrentValue = false,
    Flag = 'InfiniteCoinsToggle',
    Callback = function(p217)
        running = p217

        if running then
            task.spawn(function()
                while running do
                    game.ReplicatedStorage.Event.Sword.UnlockSword:FireServer('Dark Hub')
                    task.wait(0.1)
                end
            end)
        end
    end,
})
_BetterAnime:CreateToggle({
    Name = 'Fast Infinite Coins [Laggy]',
    CurrentValue = false,
    Flag = 'fastInfiniteCoinsToggle',
    Callback = function(p218)
        running = p218

        if running then
            task.spawn(function()
                while running do
                    for _ = 1, 10 do
                        game.ReplicatedStorage.Event.Sword.UnlockSword:FireServer('Dark Hub')
                    end

                    task.wait(0.1)
                end
            end)
        end
    end,
})
_BetterAnime:CreateSection('Anime Request')

local u219 = {
    {
        Name = 'One Piece',
        ID = 1,
    },
    {
        Name = 'Naruto Shippuden',
        ID = 2,
    },
    {
        Name = 'Dragon Ball',
        ID = 3,
    },
    {
        Name = 'Bleach',
        ID = 4,
    },
    {
        Name = 'Attack on Titan',
        ID = 5,
    },
    {
        Name = 'Demon Slayer',
        ID = 6,
    },
    {
        Name = 'Sword Art Online',
        ID = 7,
    },
    {
        Name = 'Hunter x Hunter',
        ID = 8,
    },
    {
        Name = 'Jujutsu Kaisen',
        ID = 9,
    },
    {
        Name = 'My Hero Academia',
        ID = 10,
    },
    {
        Name = 'No Game No Life',
        ID = 11,
    },
    {
        Name = 'That Time I Got Reincarnated as a Slime',
        ID = 12,
    },
    {
        Name = "Frieren: Beyond Journey's End",
        ID = 13,
    },
    {
        Name = 'Kaguya-sama: Love Is War',
        ID = 14,
    },
    {
        Name = 'Steins;Gate',
        ID = 15,
    },
    {
        Name = 'The Apothecary Diaries',
        ID = 16,
    },
    {
        Name = 'Vinland Saga',
        ID = 17,
    },
    {
        Name = 'The Dangers in My Heart',
        ID = 18,
    },
    {
        Name = 'Mob Psycho 100',
        ID = 19,
    },
    {
        Name = 'Fullmetal Alchemist',
        ID = 20,
    },
    {
        Name = 'Violet Evergarden',
        ID = 21,
    },
    {
        Name = 'BOCCHI THE ROCK!',
        ID = 22,
    },
    {
        Name = 'Code Geass',
        ID = 23,
    },
    {
        Name = '86 EIGHTY-SIX',
        ID = 24,
    },
    {
        Name = 'Spirited Away',
        ID = 25,
    },
    {
        Name = 'Cowboy Bebop',
        ID = 26,
    },
    {
        Name = 'Your Name.',
        ID = 27,
    },
    {
        Name = 'Odd Taxi',
        ID = 28,
    },
    {
        Name = 'The Saga of Tanya the Evil',
        ID = 29,
    },
    {
        Name = 'Made in Abyss',
        ID = 30,
    },
    {
        Name = 'Oshi No Ko',
        ID = 31,
    },
    {
        Name = 'Dungeon Meshi',
        ID = 32,
    },
    {
        Name = 'Gurren Lagann',
        ID = 33,
    },
    {
        Name = 'SPY X FAMILY',
        ID = 34,
    },
    {
        Name = 'Chainsaw Man',
        ID = 35,
    },
    {
        Name = 'Bungo Stray Dogs',
        ID = 36,
    },
    {
        Name = 'Overlord',
        ID = 37,
    },
    {
        Name = 'Death Note',
        ID = 38,
    },
    {
        Name = 'Re:ZERO -Starting Life in Another World-',
        ID = 39,
    },
    {
        Name = 'One Punch Man',
        ID = 40,
    },
    {
        Name = "Konosuba: God's Blessing on This Wonderful World!",
        ID = 41,
    },
    {
        Name = 'Komi Can\u{2019}t Communicate',
        ID = 42,
    },
    {
        Name = 'Tokyo Revengers',
        ID = 43,
    },
    {
        Name = 'Dr. STONE',
        ID = 44,
    },
    {
        Name = 'Angel Beats!',
        ID = 45,
    },
    {
        Name = 'Fairy Tail',
        ID = 46,
    },
    {
        Name = 'Ranking of Kings',
        ID = 47,
    },
    {
        Name = 'Mushoku Tensei',
        ID = 48,
    },
    {
        Name = 'Kaiju No.8',
        ID = 49,
    },
    {
        Name = 'Neon Genesis Evangelion',
        ID = 50,
    },
    {
        Name = 'The Promised Neverland',
        ID = 51,
    },
    {
        Name = 'The Rising of the Shield Hero',
        ID = 52,
    },
    {
        Name = 'To Your Eternity',
        ID = 53,
    },
    {
        Name = 'Anohana: The Flower We Saw That Day',
        ID = 54,
    },
    {
        Name = 'BEASTARS',
        ID = 55,
    },
    {
        Name = 'Parasyte',
        ID = 56,
    },
    {
        Name = 'The Disastrous Life of Saiki K.',
        ID = 57,
    },
    {
        Name = 'The Eminence in Shadow',
        ID = 58,
    },
    {
        Name = 'Pokemon',
        ID = 59,
    },
    {
        Name = 'Digimon',
        ID = 60,
    },
    {
        Name = 'Blue Lock',
        ID = 61,
    },
    {
        Name = 'Clannad',
        ID = 62,
    },
    {
        Name = 'A Silent Voice',
        ID = 63,
    },
    {
        Name = 'Assassination Classroom',
        ID = 64,
    },
    {
        Name = 'Akame ga Kill!',
        ID = 65,
    },
    {
        Name = 'Black Clover',
        ID = 66,
    },
    {
        Name = 'Classroom of the Elite',
        ID = 67,
    },
    {
        Name = 'ERASED',
        ID = 68,
    },
    {
        Name = 'Horimiya',
        ID = 69,
    },
    {
        Name = "Miss Kobayashi's Dragon Maid",
        ID = 70,
    },
    {
        Name = 'My Dress-Up Darling',
        ID = 71,
    },
    {
        Name = 'Plastic Memories',
        ID = 72,
    },
    {
        Name = 'Tokyo Ghoul',
        ID = 73,
    },
    {
        Name = 'Your lie in April',
        ID = 74,
    },
    {
        Name = 'HAIKYU!!',
        ID = 75,
    },
    {
        Name = 'Noragami',
        ID = 76,
    },
    {
        Name = 'Rascal Does Not Dream of Bunny Girl Senpai',
        ID = 77,
    },
    {
        Name = 'Toradora!',
        ID = 78,
    },
    {
        Name = 'The Seven Deadly Sins',
        ID = 79,
    },
    {
        Name = 'DARLING in the FRANXX',
        ID = 80,
    },
    {
        Name = 'Blue Exorcist',
        ID = 81,
    },
    {
        Name = 'Death Parade',
        ID = 82,
    },
    {
        Name = "JoJo's Bizarre Adventure",
        ID = 83,
    },
    {
        Name = 'Kakegurui',
        ID = 84,
    },
    {
        Name = 'Fire Force',
        ID = 85,
    },
    {
        Name = 'The Future Diary',
        ID = 86,
    },
    {
        Name = 'Kill la Kill',
        ID = 87,
    },
    {
        Name = 'My Deer Friend Nokotan',
        ID = 88,
    },
    {
        Name = 'Charlotte',
        ID = 89,
    },
    {
        Name = 'Food Wars!',
        ID = 90,
    },
    {
        Name = 'The Devil is a Part-Timer!',
        ID = 91,
    },
    {
        Name = 'Another',
        ID = 92,
    },
    {
        Name = 'Danmachi',
        ID = 93,
    },
    {
        Name = 'Soul Eater',
        ID = 94,
    },
    {
        Name = 'My Teen Romantic Comedy SNAFU',
        ID = 95,
    },
    {
        Name = 'Dororo',
        ID = 96,
    },
    {
        Name = 'Weathering With You',
        ID = 97,
    },
    {
        Name = 'Hyouka',
        ID = 98,
    },
    {
        Name = 'Tower of God',
        ID = 99,
    },
    {
        Name = 'Banana Fish',
        ID = 100,
    },
}
local u220 = 1
local u221 = 2
local u222 = false

local function v228()
    local v223, v224, v225 = ipairs(u219)
    local v226 = {}

    while true do
        local v227

        v225, v227 = v223(v224, v225)

        if v225 == nil then
            break
        end

        table.insert(v226, v227.Name)
    end

    return v226
end
local function u234(p229)
    local v230, v231, v232 = ipairs(u219)

    while true do
        local v233

        v232, v233 = v230(v231, v232)

        if v232 == nil then
            break
        end
        if v233.Name == p229 then
            return v233.ID
        end
    end

    return nil
end

_BetterAnime:CreateDropdown({
    Name = 'Select Anime 1',
    Options = v228(),
    CurrentOption = {
        'One Piece',
    },
    MultipleOptions = false,
    Flag = 'Dropdown1',
    Callback = function(p235)
        local v236 = u234(p235[1])

        if v236 then
            u220 = v236
        end
    end,
})
_BetterAnime:CreateDropdown({
    Name = 'Select Anime 2',
    Options = v228(),
    CurrentOption = {
        'Naruto Shippuden',
    },
    MultipleOptions = false,
    Flag = 'Dropdown2',
    Callback = function(p237)
        local v238 = u234(p237[1])

        if v238 then
            u221 = v238
        end
    end,
})
_BetterAnime:CreateToggle({
    Name = 'Loop Request Anime',
    CurrentValue = false,
    Flag = 'LoopRequestAnimeToggle',
    Callback = function(p239)
        u222 = p239

        if u222 then
            task.spawn(function()
                while u222 do
                    local v240 = {u220, u221}

                    game:GetService('ReplicatedStorage').Event.requestAnimeEvent:FireServer(unpack(v240))
                    task.wait(0)
                end
            end)
        end
    end,
})
_BetterAnime:CreateButton({
    Name = 'Request Anime',
    Callback = function()
        local v241 = {u220, u221}

        game:GetService('ReplicatedStorage').Event.requestAnimeEvent:FireServer(unpack(v241))
    end,
})
_BetterAnime:CreateSection('Crates')

local _LocalPlayer10 = game:GetService('Players').LocalPlayer
local u243 = _LocalPlayer10.Character or _LocalPlayer10.CharacterAdded:Wait()
local v244 = u243
local u245 = u243.WaitForChild(v244, 'HumanoidRootPart')
local _BuyPrompt = workspace.Crate.BasicCrate.Base.BuyPrompt
local u247 = 5
local u248 = false

local function u250()
    if u243 and u245 then
        local _CFrame = u245.CFrame

        u245.CFrame = _BuyPrompt.Parent.CFrame + Vector3.new(0, 3, 0)

        task.wait(0.1)
        fireproximityprompt(_BuyPrompt)

        u245.CFrame = _CFrame
    end
end

_BetterAnime:CreateSlider({
    Name = 'Crate Delay',
    Range = {1, 30},
    Increment = 1,
    Suffix = 's',
    CurrentValue = 5,
    Flag = 'CrateDelay',
    Callback = function(p251)
        u247 = p251

        u1:Notify({
            Title = 'Dark Hub - Better Anime',
            Content = 'Crate delay set to ' .. p251 .. 's',
            Duration = 3,
            Image = 4483362458,
        })
    end,
})
_BetterAnime:CreateToggle({
    Name = 'Auto Open Crate',
    CurrentValue = false,
    Flag = 'Crate1',
    Callback = function(p252)
        u248 = p252

        if p252 then
            u1:Notify({
                Title = 'Dark Hub - Better Anime',
                Content = 'Auto Crate opening enabled',
                Duration = 3,
                Image = 4483362458,
            })
            spawn(function()
                while u248 do
                    u250()
                    task.wait(u247)
                end
            end)
        else
            u1:Notify({
                Title = 'Dark Hub - Better Anime',
                Content = 'Auto Crate opening disabled',
                Duration = 3,
                Image = 4483362458,
            })
        end
    end,
})

local _Players9 = game:GetService('Players')
local _Lighting = game:GetService('Lighting')
local _CrateFrame = _Players9.LocalPlayer:WaitForChild('PlayerGui'):WaitForChild('OpenedCrateGui'):WaitForChild('CrateFrame')
local _Blur = _Lighting:WaitForChild('Blur')
local _Visible = _CrateFrame.Visible
local _Enabled = _Blur.Enabled

_BetterAnime:CreateToggle({
    Name = 'Hide Crate Popup ',
    CurrentValue = false,
    Flag = 'HideCrateUI',
    Callback = function(p259)
        if p259 then
            _CrateFrame.Visible = false
            _Blur.Enabled = false

            u1:Notify({
                Title = 'Dark Hub - Better Anime',
                Content = 'Crate popup hidden',
                Duration = 3,
                Image = 4483362458,
            })
        else
            _CrateFrame.Visible = _Visible
            _Blur.Enabled = _Enabled

            u1:Notify({
                Title = 'Dark Hub - Better Anime',
                Content = 'Crate popup restored',
                Duration = 3,
                Image = 4483362458,
            })
        end
    end,
})
_Visuals:CreateSection('Roblox Verified Badge')
_Visuals:CreateButton({
    Name = '\u{e000} Verified Badge [Soon]',
    Callback = function()
        u1:Notify({
            Title = 'Dark Hub - Better Anime',
            Content = 'Verified Badge Currently Not Working!',
            Duration = 4,
            Image = 4483362458,
        })
    end,
})
_Visuals:CreateSection('Fake ViP Gamepass')
_Visuals:CreateButton({
    Name = 'Get ViP Tag',
    Callback = function()
        local _TextChatService2 = game:GetService('TextChatService')
        local _Players10 = game:GetService('Players')
        local _LocalPlayer11 = _Players10.LocalPlayer

        u1:Notify({
            Title = 'Dark Hub - Better Anime',
            Content = 'You Got Fake ViP Successfully',
            Duration = 6.5,
            Image = 4483362458,
        })

        function _TextChatService2.OnIncomingMessage(p263)
            local _TextChatMessageProperties2 = Instance.new('TextChatMessageProperties')

            if p263.TextSource and _Players10:GetPlayerByUserId(p263.TextSource.UserId) == _LocalPlayer11 then
                _TextChatMessageProperties2.PrefixText = "<font color='#FFFF00'>[\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}]</font> " .. p263.PrefixText
            end

            return _TextChatMessageProperties2
        end
    end,
})
_Visuals:CreateSection('Custom Tags')

local _Players11 = game:GetService('Players')
local _TextChatService3 = game:GetService('TextChatService')
local _LocalPlayer12 = _Players11.LocalPlayer
local u268 = ''
local u269 = '#FFFFFF'

_Visuals:CreateInput({
    Name = 'Custom Tag Text',
    CurrentValue = '',
    PlaceholderText = 'Enter tag text (e.g. VIP)',
    RemoveTextAfterFocusLost = false,
    Flag = 'Input1',
    Callback = function(p270)
        u268 = p270
    end,
})
_Visuals:CreateColorPicker({
    Name = 'Tag Color Picker',
    Color = Color3.fromRGB(255, 255, 255),
    Flag = 'ColorPicker1',
    Callback = function(p271)
        local v272 = math.floor(p271.R * 255)
        local v273 = math.floor(p271.G * 255)
        local v274 = math.floor(p271.B * 255)

        u269 = string.format('#%02X%02X%02X', v272, v273, v274)
    end,
})
_Visuals:CreateButton({
    Name = 'Apply Custom Tag',
    Callback = function()
        if u268 ~= '' then
            function _TextChatService3.OnIncomingMessage(p275)
                local _TextChatMessageProperties3 = Instance.new('TextChatMessageProperties')

                if p275.TextSource and _Players11:GetPlayerByUserId(p275.TextSource.UserId) == _LocalPlayer12 then
                    _TextChatMessageProperties3.PrefixText = string.format("<font color='%s'>[%s]</font> %s", u269, u268, p275.PrefixText)
                end

                return _TextChatMessageProperties3
            end

            u1:Notify({
                Title = 'Dark Hub - Better Anime',
                Content = 'Custom Tag Applied Successfully!',
                Duration = 6.5,
                Image = 4483362458,
            })
        else
            u1:Notify({
                Title = 'Dark Hub - Better Anime',
                Content = 'Please enter a tag before applying!',
                Duration = 6.5,
                Image = 4483362458,
            })
        end
    end,
})
_Visuals:CreateSection('Player')

local _Players12 = game:GetService('Players')
local _RunService8 = game:GetService('RunService')
local _LocalPlayer13 = _Players12.LocalPlayer
local u280 = false
local u281 = false
local u282 = {}
local u283 = {}
local u284 = {}

local function u286(p285)
    if u282[p285] then
        u282[p285]:Destroy()

        u282[p285] = nil
    end
end
local function u292(p287)
    if u283[p287] then
        u283[p287]:Destroy()

        u283[p287] = nil
    end
    if u284[p287] then
        local v288, v289, v290 = pairs(u284[p287])

        while true do
            local v291

            v290, v291 = v288(v289, v290)

            if v290 == nil then
                break
            end
            if v291.Disconnect then
                v291:Disconnect()
            end
        end

        u284[p287] = nil
    end
end
local function u306(p293)
    if p293 == _LocalPlayer13 or not p293.Character then
        return
    else
        local _Head = p293.Character:FindFirstChild('Head')

        if _Head then
            u286(p293)

            local _BillboardGui = Instance.new('BillboardGui')

            _BillboardGui.Name = 'PlayerESP'
            _BillboardGui.Adornee = _Head
            _BillboardGui.Size = UDim2.new(0, 100, 0, 45)
            _BillboardGui.StudsOffset = Vector3.new(0, 2.5, 0)
            _BillboardGui.AlwaysOnTop = true
            _BillboardGui.Parent = _Head

            local function v298(p296)
                local _TextLabel = Instance.new('TextLabel')

                _TextLabel.Size = UDim2.new(1, 0, 0, 10)
                _TextLabel.Position = UDim2.new(0, 0, 0, p296)
                _TextLabel.BackgroundTransparency = 1
                _TextLabel.TextColor3 = Color3.new(1, 1, 1)
                _TextLabel.TextStrokeTransparency = 0.5
                _TextLabel.Font = Enum.Font.GothamBold
                _TextLabel.TextScaled = true
                _TextLabel.Text = ''
                _TextLabel.Parent = _BillboardGui

                return _TextLabel
            end

            local u299 = v298(0)
            local u300 = v298(10)
            local u301 = v298(20)

            u282[p293] = _BillboardGui

            local u302 = nil

            u302 = _RunService8.RenderStepped:Connect(function()
                if p293.Character and p293.Character:FindFirstChild('Head') then
                    local _Head2 = p293.Character.Head
                    local _Humanoid = p293.Character:FindFirstChildOfClass('Humanoid')
                    local v305 = math.floor((_Head2.Position - _LocalPlayer13.Character.Head.Position).Magnitude)

                    u299.TextColor3 = p293.Team and p293.Team.TeamColor.Color or Color3.new(1, 1, 1)
                    u299.Text = p293.DisplayName
                    u300.Text = 'HP: ' .. (_Humanoid and math.floor(_Humanoid.Health) or 0)
                    u301.Text = 'Dist: ' .. v305
                else
                    u286(p293)

                    if u302 then
                        u302:Disconnect()
                    end
                end
            end)

            p293.CharacterAdded:Connect(function()
                wait(1)

                if u280 then
                    u306(p293)
                end
            end)
        end
    end
end
local function u324(p307)
    if p307 == _LocalPlayer13 or not p307.Character then
        return
    else
        local _Head3 = p307.Character:FindFirstChild('Head')

        if _Head3 then
            u292(p307)

            local _BillboardGui2 = Instance.new('BillboardGui')

            _BillboardGui2.Name = 'PlayerStatESP'
            _BillboardGui2.Adornee = _Head3
            _BillboardGui2.Size = UDim2.new(0, 100, 0, 35)
            _BillboardGui2.StudsOffset = Vector3.new(0, 1.5, 0)
            _BillboardGui2.AlwaysOnTop = true
            _BillboardGui2.Parent = _Head3

            local _TextLabel2 = Instance.new('TextLabel')

            _TextLabel2.Size = UDim2.new(1, 0, 1, 0)
            _TextLabel2.BackgroundTransparency = 1
            _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextLabel2.TextStrokeTransparency = 0.5
            _TextLabel2.Font = Enum.Font.GothamBold
            _TextLabel2.TextScaled = true
            _TextLabel2.Text = 'Loading...'
            _TextLabel2.Parent = _BillboardGui2
            u283[p307] = _BillboardGui2

            local function v314()
                local _leaderstats = p307:FindFirstChild('leaderstats')
                local v312

                if _leaderstats then
                    v312 = _leaderstats:FindFirstChild('Wins')
                else
                    v312 = _leaderstats
                end
                if _leaderstats then
                    _leaderstats = _leaderstats:FindFirstChild('Kills')
                end

                local _Data = p307:FindFirstChild('Data')

                if _Data then
                    _Data = p307.Data:FindFirstChild('Coins')
                end

                _TextLabel2.Text = string.format('Wins: %s | Kills: %s | Coins: %s', v312 and v312.Value or '0', _leaderstats and _leaderstats.Value or '0', _Data and _Data.Value or '0')
            end

            local v315 = {}
            local _leaderstats2 = p307:FindFirstChild('leaderstats')

            if _leaderstats2 then
                local v317, v318, v319 = pairs(_leaderstats2:GetChildren())

                while true do
                    local v320

                    v319, v320 = v317(v318, v319)

                    if v319 == nil then
                        break
                    end

                    table.insert(v315, v320.Changed:Connect(v314))
                end
            end

            local v321 = p307
            local v322 = p307.FindFirstChild(v321, 'Data')
            local v323 = v322 and v322:FindFirstChild('Coins')

            if v323 then
                table.insert(v315, v323.Changed:Connect(v314))
            end

            v314()

            u284[p307] = v315

            p307.CharacterAdded:Connect(function()
                wait(1)

                if u281 then
                    u324(p307)
                end
            end)
        end
    end
end
local function u330()
    local v325 = _Players12
    local v326, v327, v328 = pairs(v325:GetPlayers())

    while true do
        local v329

        v328, v329 = v326(v327, v328)

        if v328 == nil then
            break
        end
        if u280 then
            u306(v329)
        else
            u286(v329)
        end
    end
end
local function u336()
    local v331 = _Players12
    local v332, v333, v334 = pairs(v331:GetPlayers())

    while true do
        local v335

        v334, v335 = v332(v333, v334)

        if v334 == nil then
            break
        end
        if u281 then
            u324(v335)
        else
            u292(v335)
        end
    end
end

_Players12.PlayerAdded:Connect(function(p337)
    p337.CharacterAdded:Connect(function()
        wait(1)

        if u280 then
            u306(p337)
        end
        if u281 then
            u324(p337)
        end
    end)
end)
_Players12.PlayerRemoving:Connect(function(p338)
    u286(p338)
    u292(p338)
end)
_Visuals:CreateToggle({
    Name = 'Player ESP',
    CurrentValue = false,
    Flag = 'PlayerESP_Toggle',
    Callback = function(p339)
        u280 = p339

        u330()
        u1:Notify({
            Title = 'Player ESP',
            Content = p339 and 'ESP Enabled!' or 'ESP Disabled!',
            Duration = 4,
            Image = 4483362458,
        })
    end,
})
_Visuals:CreateToggle({
    Name = 'Player Stats ESP',
    CurrentValue = false,
    Flag = 'PlayerStatESP_Toggle',
    Callback = function(p340)
        u281 = p340

        u336()
        u1:Notify({
            Title = 'Player Stats ESP',
            Content = p340 and 'Stats Enabled!' or 'Stats Disabled!',
            Duration = 4,
            Image = 4483362458,
        })
    end,
})
_Visuals:CreateSection('Player Stats')

local u341 = nil
local u342 = nil
local u343 = nil
local _LocalPlayer14 = game.Players.LocalPlayer
local _leaderstats3 = _LocalPlayer14:WaitForChild('leaderstats')
local _Data2 = _LocalPlayer14:WaitForChild('Data')
local u347 = _leaderstats3:FindFirstChild('Wins') and (_leaderstats3.Wins.Value or 0) or 0
local u348 = _leaderstats3:FindFirstChild('Kills') and (_leaderstats3.Kills.Value or 0) or 0
local u349 = _Data2:FindFirstChild('Coins') and (_Data2.Coins.Value or 0) or 0

_Visuals:CreateInput({
    Name = 'Wins',
    CurrentValue = '',
    PlaceholderText = 'Enter amount of Wins you want',
    RemoveTextAfterFocusLost = false,
    Flag = 'WinsInput',
    Callback = function(p350)
        u341 = tonumber(p350)
    end,
})
_Visuals:CreateButton({
    Name = 'Apply Wins',
    Callback = function()
        local v351 = _leaderstats3 and u341 and _leaderstats3:FindFirstChild('Wins')

        if v351 then
            v351.Value = u341

            u1:Notify({
                Title = 'Wins Updated',
                Content = 'Wins set to ' .. u341,
                Duration = 6.5,
                Image = 4483362458,
            })
        end
    end,
})
_Visuals:CreateInput({
    Name = 'Kills',
    CurrentValue = '',
    PlaceholderText = 'Enter amount of Kills you want',
    RemoveTextAfterFocusLost = false,
    Flag = 'KillsInput',
    Callback = function(p352)
        u342 = tonumber(p352)
    end,
})
_Visuals:CreateButton({
    Name = 'Apply Kills',
    Callback = function()
        local v353 = _leaderstats3 and u342 and _leaderstats3:FindFirstChild('Kills')

        if v353 then
            v353.Value = u342

            u1:Notify({
                Title = 'Kills Updated',
                Content = 'Kills set to ' .. u342,
                Duration = 6.5,
                Image = 4483362458,
            })
        end
    end,
})
_Visuals:CreateInput({
    Name = 'Coins',
    CurrentValue = '',
    PlaceholderText = 'Enter amount of Coins you want',
    RemoveTextAfterFocusLost = false,
    Flag = 'CoinsInput',
    Callback = function(p354)
        u343 = tonumber(p354)
    end,
})
_Visuals:CreateButton({
    Name = 'Apply Coins',
    Callback = function()
        local v355 = _Data2 and u343 and _Data2:FindFirstChild('Coins')

        if v355 then
            v355.Value = u343

            u1:Notify({
                Title = 'Coins Updated',
                Content = 'Coins set to ' .. u343,
                Duration = 6.5,
                Image = 4483362458,
            })
        end
    end,
})
_Visuals:CreateButton({
    Name = 'Reset to Saved Stats',
    Callback = function()
        if _leaderstats3:FindFirstChild('Wins') then
            _leaderstats3.Wins.Value = u347
        end
        if _leaderstats3:FindFirstChild('Kills') then
            _leaderstats3.Kills.Value = u348
        end
        if _Data2:FindFirstChild('Coins') then
            _Data2.Coins.Value = u349
        end

        u1:Notify({
            Title = 'Old Data Restored',
            Content = 'Wins, Kills, and Coins reset. Rejoin to fully reset everything.',
            Duration = 7,
            Image = 4483362458,
        })
    end,
})
_Visuals:CreateSection('Game')

local u356 = {
    Brightness = game.Lighting.Brightness,
    ClockTime = game.Lighting.ClockTime,
    FogEnd = game.Lighting.FogEnd,
    GlobalShadows = game.Lighting.GlobalShadows,
    OutdoorAmbient = game.Lighting.OutdoorAmbient,
}
local u357 = false
local u358 = 3

_Visuals:CreateSlider({
    Name = 'Brightness Level',
    Range = {1, 10},
    Increment = 1,
    CurrentValue = u358,
    Flag = 'BrightnessSlider',
    Callback = function(p359)
        u358 = p359

        if u357 then
            game.Lighting.Brightness = u358
        end
    end,
})
_Visuals:CreateToggle({
    Name = 'Full Bright',
    CurrentValue = false,
    Flag = 'FullBright',
    Callback = function(p360)
        u357 = p360

        if p360 then
            game.Lighting.Brightness = u358
            game.Lighting.ClockTime = 14
            game.Lighting.FogEnd = 100000
            game.Lighting.GlobalShadows = false
            game.Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
        else
            game.Lighting.Brightness = u356.Brightness
            game.Lighting.ClockTime = u356.ClockTime
            game.Lighting.FogEnd = u356.FogEnd
            game.Lighting.GlobalShadows = u356.GlobalShadows
            game.Lighting.OutdoorAmbient = u356.OutdoorAmbient
        end
    end,
})
_Settings:CreateSection('Player')
_Settings:CreateButton({
    Name = 'Reset Character',
    Callback = function()
        _LocalPlayer14.Character:BreakJoints()
    end,
})
_Settings:CreateSection('Server')

local _TeleportService = game:GetService('TeleportService')
local _LocalPlayer15 = game:GetService('Players').LocalPlayer
local _PlaceId = game.PlaceId
local u364 = ''

_Settings:CreateInput({
    Name = 'Server Job Id',
    CurrentValue = '',
    PlaceholderText = 'Enter Job Id Here!',
    RemoveTextAfterFocusLost = false,
    Flag = 'jobid1',
    Callback = function(p365)
        u364 = p365
    end,
})
_Settings:CreateButton({
    Name = 'Join Server',
    Callback = function()
        if u364 == '' or typeof(u364) ~= 'string' then
            u1:Notify({
                Title = 'Join Server Failed',
                Content = 'Please enter a valid Job ID first.',
                Duration = 4,
                Image = 4483362458,
            })
        else
            pcall(function()
                _TeleportService:TeleportToPlaceInstance(_PlaceId, u364, _LocalPlayer15)
            end)
        end
    end,
})
_Settings:CreateButton({
    Name = 'Copy Server JobId',
    Callback = function()
        local _JobId = game.JobId

        if _JobId and _JobId ~= '' then
            setclipboard(_JobId)
            u1:Notify({
                Title = 'Copied!',
                Content = 'Server JobId has been copied to clipboard.',
                Duration = 6.5,
                Image = 4483362458,
            })
        else
            u1:Notify({
                Title = 'Failed!',
                Content = 'Could not retrieve JobId. Are you in a live server?',
                Duration = 6.5,
                Image = 4483362458,
            })
        end
    end,
})
_Settings:CreateButton({
    Name = 'Rejoin Server',
    Callback = function()
        game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId, game.JobId, _LocalPlayer14)
    end,
})
_Settings:CreateButton({
    Name = 'Server Hop',
    Callback = function()
        u1:Notify({
            Title = 'Server Hopping...',
            Content = 'Searching for a new server to join.',
            Duration = 3,
            Image = 4483362458,
        })

        local _TeleportService2 = game:GetService('TeleportService')
        local _HttpService = game:GetService('HttpService')
        local _PlaceId2 = game.PlaceId

        task.wait(3)

        local v370, v371 = pcall(function()
            return _HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. _PlaceId2 .. '/servers/Public?sortOrder=Desc&limit=100'))
        end)

        if v370 and (v371 and v371.data) then
            local v372, v373, v374 = pairs(v371.data)
            local v375 = _PlaceId2

            while true do
                local v376

                v374, v376 = v372(v373, v374)

                if v374 == nil then
                    break
                end
                if v376.playing < v376.maxPlayers and v376.id ~= game.JobId then
                    _TeleportService2:TeleportToPlaceInstance(v375, v376.id, game.Players.LocalPlayer)

                    return
                end
            end

            u1:Notify({
                Title = 'No Server Found',
                Content = "Couldn't find a different server to hop to.",
                Duration = 6.5,
                Image = 4483362458,
            })
        else
            u1:Notify({
                Title = 'Error',
                Content = 'Failed to fetch server list.',
                Duration = 6.5,
                Image = 4483362458,
            })
        end
    end,
})

local _Players13 = game:GetService('Players')
local _TeleportService3 = game:GetService('TeleportService')
local _LocalPlayer16 = _Players13.LocalPlayer
local u380 = 15118223068
local u381 = ''

_Settings:CreateInput({
    Name = 'Enter Server Join Code',
    CurrentValue = '',
    PlaceholderText = 'Paste Job ID or Share Link',
    RemoveTextAfterFocusLost = false,
    Flag = 'JoinInput',
    Callback = function(p382)
        u381 = string.match(p382, 'code=([%w%-]+)') or p382
    end,
})
_Settings:CreateButton({
    Name = 'Join Server',
    Callback = function()
        if u381 ~= '' then
            u1:Notify({
                Title = 'Teleporting',
                Content = 'Attempting to join server...',
                Duration = 3,
                Image = 4483362458,
            })
            _TeleportService3:TeleportToPlaceInstance(u380, u381, _LocalPlayer16)
        else
            u1:Notify({
                Title = 'Error',
                Content = 'Please enter a valid Job ID or Share Link.',
                Duration = 5,
                Image = 4483362458,
            })
        end
    end,
})
_Settings:CreateButton({
    Name = 'Copy Server Join Script',
    Callback = function()
        local _JobId2 = game.JobId
        local _PlaceId3 = game.PlaceId

        if _JobId2 == '' or not _PlaceId3 then
            u1:Notify({
                Title = 'Failed!',
                Content = 'Could not retrieve join info. Are you in a real server?',
                Duration = 6.5,
                Image = 4483362458,
            })
        else
            local v385 = 'game:GetService("TeleportService"):TeleportToPlaceInstance(' .. _PlaceId3 .. ', "' .. _JobId2 .. '", game.Players.LocalPlayer)'

            setclipboard(v385)
            u1:Notify({
                Title = 'Copied!',
                Content = 'Server join script copied to clipboard.',
                Duration = 6.5,
                Image = 4483362458,
            })
        end
    end,
})
_Settings:CreateSection('Fps Boosters')
_Settings:CreateButton({
    Name = 'Fps Boosters [Buggy]',
    Callback = function()
        local v386, v387, v388 = pairs(game:GetDescendants())

        while true do
            local v389

            v388, v389 = v386(v387, v388)

            if v388 == nil then
                break
            end
            if v389:IsA('ParticleEmitter') or (v389:IsA('Trail') or (v389:IsA('Smoke') or v389:IsA('Fire'))) then
                v389.Enabled = false
            elseif v389:IsA('Decal') or v389:IsA('Texture') then
                v389:Destroy()
            elseif v389:IsA('PointLight') or (v389:IsA('SpotLight') or v389:IsA('SurfaceLight')) then
                v389.Enabled = false
            end
        end

        local _Lighting2 = game:GetService('Lighting')

        _Lighting2.GlobalShadows = false
        _Lighting2.FogEnd = 100000
        _Lighting2.Brightness = 0
        _Lighting2.EnvironmentDiffuseScale = 0
        _Lighting2.EnvironmentSpecularScale = 0

        local _Terrain = workspace:FindFirstChildOfClass('Terrain')

        if _Terrain then
            _Terrain.WaterWaveSize = 0
            _Terrain.WaterWaveSpeed = 0
            _Terrain.WaterReflectance = 0
            _Terrain.WaterTransparency = 1
        end

        local v392, v393, v394 = pairs(workspace:GetDescendants())

        while true do
            local v395

            v394, v395 = v392(v393, v394)

            if v394 == nil then
                break
            end
            if v395:IsA('BasePart') then
                v395.Material = Enum.Material.SmoothPlastic
                v395.Reflectance = 0
            end
        end

        game:GetService('TweenService'):Create(game:GetService('Workspace').Camera, TweenInfo.new(1), {FieldOfView = 70}):Play()
        u1:Notify({
            Title = 'FPS Booster Enabled',
            Content = 'Game optimized for smoother performance!',
            Duration = 6.5,
            Image = 4483362458,
        })
    end,
})
_Settings:CreateButton({
    Name = 'Anti Crash',
    Callback = function()
        local _RunService9 = game:GetService('RunService')
        local _Debris = game:GetService('Debris')
        local v398, v399, v400 = pairs(game:GetDescendants())

        while true do
            local v401

            v400, v401 = v398(v399, v400)

            if v400 == nil then
                break
            end
            if v401:IsA('ParticleEmitter') or (v401:IsA('Trail') or v401:IsA('Explosion')) then
                v401.Enabled = false
            elseif v401:IsA('Sound') and v401.Playing then
                v401.Volume = 0.2
            end
        end

        _RunService9.Stepped:Connect(function()
            collectgarbage('collect')
            sethiddenproperty(game:GetService('Players').LocalPlayer, 'MaximumSimulationRadius', 0)
            sethiddenproperty(game:GetService('Players').LocalPlayer, 'SimulationRadius', 0)
        end)
        task.spawn(function()
            while true do
                if #workspace:GetDescendants() > 1500 then
                    local v402, v403, v404 = ipairs(workspace:GetDescendants())

                    while true do
                        local v405

                        v404, v405 = v402(v403, v404)

                        if v404 == nil then
                            break
                        end
                        if v405:IsA('Accessory') or (v405:IsA('Tool') or v405:IsA('Hat')) then
                            _Debris:AddItem(v405, 0)
                        end
                    end
                end

                task.wait(5)
            end
        end)
        u1:Notify({
            Title = 'Anti-Crash Enabled',
            Content = 'Anti Crash is active!',
            Duration = 6.5,
            Image = 4483362458,
        })
    end,
})
_Settings:CreateSection('Dark Hub')
_Settings:CreateButton({
    Name = 'Destroy GUI',
    Callback = function()
        u1:Notify({
            Title = 'Closing GUI...',
            Content = 'Dark Hub UI will be destroyed shortly.',
            Duration = 4,
            Image = 4483362458,
        })
        task.delay(4, function()
            u1:Destroy()
        end)
    end,
})
_Settings:CreateButton({
    Name = 'Copy Discord Link',
    Callback = function()
        setclipboard('https://discord.gg/F3QzKxpZrA')
        u1:Notify({
            Title = 'Copied!',
            Content = 'Discord invite link has been copied to clipboard.',
            Duration = 6.5,
            Image = 4483362458,
        })
    end,
})
