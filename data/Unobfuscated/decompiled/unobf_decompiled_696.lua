
repeat
    wait()
until game:IsLoaded()

print('Game Loaded')

repeat
    task.wait()
until game.Players.LocalPlayer.Character or game.Players.LocalPlayer.CharacterAdded:Wait()

print('Character loaded')

local v1 = 'https://raw.githubusercontent.com/Yv50/Ui-lib/main/'
local u2 = loadstring(game:HttpGet(v1 .. 'Library.lua'))()
local v3 = loadstring(game:HttpGet(v1 .. 'addons/ThemeManager.lua'))()
local v4 = loadstring(game:HttpGet(v1 .. 'addons/SaveManager.lua'))()
local u5 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Yv50/testing-stuff/refs/heads/main/pre'))()
local v6 = u2:CreateWindow({
    Title = 'Ruby | AOTR | discord.gg/cielbasement',
    Center = true,
    AutoShow = true,
    TabPadding = 8,
})
local v7 = {
    PlayerTab = v6:AddTab('Player'),
    WorldTab = v6:AddTab('World'),
    VisualTab = v6:AddTab('Visual'),
    MiscTab = v6:AddTab('Miscs'),
    ['UI Settings'] = v6:AddTab('UI Settings'),
}
local _Player = v7.PlayerTab:AddLeftGroupbox('Player')
local _World = v7.WorldTab:AddLeftGroupbox('World')
local _Visuals = v7.VisualTab:AddLeftGroupbox('Visuals')
local _Miscs = v7.MiscTab:AddLeftGroupbox('Miscs')
local _RunService = game:GetService('RunService')
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer

if not _LocalPlayer.Character then
    _LocalPlayer.CharacterAdded:Wait()
end

local _UserInputService = game:GetService('UserInputService')
local _TweenService = game:GetService('TweenService')
local _VirtualInputManager = game:GetService('VirtualInputManager')
local _Lighting = game:GetService('Lighting')
local _HttpService = game:GetService('HttpService')
local _CurrentCamera = workspace.CurrentCamera
local _TeleportService = game:GetService('TeleportService')
local u22 = {
    flying = false,
    flyingspeed = 100,
    speedhack = false,
    speedhackWalkSpeed = 100,
    infiniteJump = false,
    infiniteJumpPower = 50,
    noclip = false,
    fpsunlocker = false,
    fullbright = false,
    brightness = false,
    AutoReload = false,
    AutoEscape = false,
    NapeExpander = false,
    AutoKillTitan = false,
}

local function _(p23, p24, p25)
    local v26 = (Vector3.new(p23.Position.X, 0, p23.Position.Z) - Vector3.new(p24.Position.X, 0, p24.Position.Z)).Magnitude / p25

    return _TweenService:Create(p23, TweenInfo.new(v26, Enum.EasingStyle.Linear), {CFrame = p24})
end
local function u33()
    local u27 = 'https://games.roblox.com/v1/games/' .. game.PlaceId .. '/servers/Public?sortOrder=Asc&limit=100'

    local function v29(p28)
        return _HttpService:JSONDecode((game:HttpGet(u27 .. (p28 and '&cursor=' .. p28 or ''))))
    end

    local v30 = nil

    while true do
        local v31 = v29(v30)
        local v32 = v31.data[math.random(1, #v31.data / 3)]

        v30 = v31.nextPageCursor

        if v32 and (v32.playing < v32.maxPlayers and v32.id ~= game.JobId) then
            break
        end
        if not v30 then
            warn('No suitable server found, retrying...')
            u33()

            return
        end
    end

    _TeleportService:TeleportToPlaceInstance(game.PlaceId, v32.id, game.Players.LocalPlayer)
end

local u34 = nil
local u35 = nil
local u36 = nil

local function u39(p37)
    if not (u34 and u34.Parent) then
        u34 = Instance.new('BodyVelocity')
        u34.Velocity = Vector3.new(0, 0, 0)
        u34.MaxForce = Vector3.new(math.huge, 0, math.huge)

        local v38 = p37:FindFirstChild('Torso') or p37:FindFirstChild('HumanoidRootPart')

        if v38 then
            u34.Parent = v38
        end
    end
end
local function u44()
    local v40 = Vector3.new(0, 0, 0)
    local _CFrame = workspace.CurrentCamera.CFrame
    local _Unit = Vector3.new(_CFrame.LookVector.X, 0, _CFrame.LookVector.Z).Unit
    local _Unit2 = Vector3.new(_CFrame.RightVector.X, 0, _CFrame.RightVector.Z).Unit

    if _UserInputService:IsKeyDown(Enum.KeyCode.W) then
        v40 = v40 + _Unit
    end
    if _UserInputService:IsKeyDown(Enum.KeyCode.S) then
        v40 = v40 - _Unit
    end
    if _UserInputService:IsKeyDown(Enum.KeyCode.A) then
        v40 = v40 - _Unit2
    end
    if _UserInputService:IsKeyDown(Enum.KeyCode.D) then
        v40 = v40 + _Unit2
    end
    if _UserInputService:IsKeyDown(Enum.KeyCode.Space) then
        v40 = v40 + Vector3.new(0, 1, 0)
    end
    if _UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
        v40 = v40 - Vector3.new(0, 1, 0)
    end

    return v40.Magnitude > 0 and v40.Unit or Vector3.new(0, 0, 0)
end
local function u49(p45)
    if u22.flying and _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
        u35 = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

        if not u36 then
            u36 = u35.CFrame
        end

        local v46 = u44()

        if v46.Magnitude > 0 then
            u36 = u36 + v46 * u22.flyingspeed * p45
        end

        local _LookVector = workspace.CurrentCamera.CFrame.LookVector
        local _Unit3 = Vector3.new(_LookVector.X, 0, _LookVector.Z).Unit

        if _Unit3.Magnitude > 0 then
            u36 = CFrame.new(u36.Position, u36.Position + _Unit3)
        end

        u35.AssemblyLinearVelocity = Vector3.new()
        u35.CFrame = u36
    end
end
local function u51(p50)
    u22.flying = p50

    if u22.flying then
        _RunService:BindToRenderStep('Fly', Enum.RenderPriority.Input.Value, u49)
    else
        _RunService:UnbindFromRenderStep('Fly')

        u36 = nil
    end
end
local function u55(_)
    local _Character = game.Players.LocalPlayer.Character

    if u22.speedhack and (_Character and _Character:FindFirstChild('HumanoidRootPart')) then
        u39(_Character)

        local _Humanoid = _Character:FindFirstChild('Humanoid')

        if _Humanoid then
            local _MoveDirection = _Humanoid.MoveDirection

            if _MoveDirection and _MoveDirection.Magnitude > 0 then
                u34.Velocity = _MoveDirection * ((u22.speedhackWalkSpeed + _Humanoid.WalkSpeed) / 2)
            else
                u34.Velocity = Vector3.new(0, 0, 0)
            end
        end
    elseif u34 then
        u34:Destroy()

        u34 = nil
    end
end
local function u57(p56)
    u22.speedhack = p56

    if u22.speedhack then
        _RunService:BindToRenderStep('Speedhack', Enum.RenderPriority.Input.Value + (u22.flying and 1 or 0), u55)
    else
        _RunService:UnbindFromRenderStep('Speedhack')

        if u34 then
            u34:Destroy()

            u34 = nil
        end
    end
end
local function u58(_)
    if u34 then
        u34:Destroy()

        u34 = nil
    end
    if u22.speedhack then
        u57(false)
        u57(true)
    end
end

_Player:AddToggle('Fly', {
    Text = 'Fly',
    Default = false,
    Tooltip = 'Fly',
    Callback = function(p59)
        u51(p59)
    end,
}):AddKeyPicker('FlyKeybind', {
    Default = 'Y',
    SyncToggleState = true,
    Mode = 'Toggle',
    Text = 'Fly Keybind',
    NoUI = false,
    Callback = function(_) end,
})
_Player:AddSlider('FlySpeed', {
    Text = 'Fly Speed',
    Default = 100,
    Min = 0,
    Max = 5000,
    Rounding = 0,
    Compact = true,
    Callback = function(p60)
        u22.flyingspeed = p60
    end,
})

local u61 = game.Players.LocalPlayer.CharacterAdded:Connect(u58)

_Player:AddToggle('Speedhack', {
    Text = 'Speedhack',
    Default = false,
    Tooltip = 'Speedhack',
    Callback = function(p62)
        u57(p62)

        if p62 then
            if not u61 then
                u61 = game.Players.LocalPlayer.CharacterAdded:Connect(u58)
            end
        elseif u61 then
            u61:Disconnect()

            u61 = nil
        end
    end,
}):AddKeyPicker('SpeedhackKeybind', {
    Default = 'N',
    SyncToggleState = true,
    Mode = 'Toggle',
    Text = 'Speedhack Keybind',
    NoUI = false,
    Callback = function(_) end,
})
_Player:AddSlider('Speedhack Speed', {
    Text = 'Speedhack Speed',
    Default = 100,
    Min = 0,
    Max = 5000,
    Rounding = 0,
    Compact = true,
    Callback = function(p63)
        u22.speedhackWalkSpeed = p63
    end,
})
_Player:AddToggle('Infinite Jump', {
    Text = 'Infinite Jump',
    Default = false,
    Tooltip = 'Infinite Jump',
    Callback = function(p64)
        u22.infJump = p64

        if u22.infJump then
            while u22.infJump do
                local _Torso = game.Players.LocalPlayer.Character:FindFirstChild('Torso')

                if _Torso and _UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                    _Torso.Velocity = Vector3.new(_Torso.Velocity.X, u22.infjumpheight, _Torso.Velocity.Z)
                end

                task.wait(0.1)
            end
        end
    end,
}):AddKeyPicker('InfiniteJumpKeybind', {
    Default = 'H',
    SyncToggleState = true,
    Mode = 'Toggle',
    Text = 'Infinite Jump Keybind',
    NoUI = false,
    Callback = function(_) end,
})
_Player:AddSlider('InfiniteJump Height', {
    Text = 'InfiniteJump Height',
    Default = 50,
    Min = 0,
    Max = 1000,
    Rounding = 0,
    Compact = true,
    Callback = function(p66)
        u22.infjumpheight = p66
    end,
})

local u67 = nil

_Player:AddToggle('Noclip', {
    Text = 'Noclip',
    Default = false,
    Tooltip = 'noclip',
    Callback = function(p68)
        u22.noclip = p68

        if u67 then
            u67:Disconnect()

            u67 = nil
        end
        if p68 then
            if _LocalPlayer.Character then
                local _Head = _LocalPlayer.Character:FindFirstChild('Head')
                local _Torso2 = _LocalPlayer.Character:FindFirstChild('Torso')

                if _Head then
                    _Head.CanCollide = false
                end
                if _Torso2 then
                    _Torso2.CanCollide = false
                end
            end

            u67 = game:GetService('RunService').RenderStepped:Connect(function()
                if u22.noclip and _LocalPlayer.Character then
                    local _Head2 = _LocalPlayer.Character:FindFirstChild('Head')
                    local _Torso3 = _LocalPlayer.Character:FindFirstChild('Torso')

                    if _Head2 then
                        _Head2.CanCollide = false
                    end
                    if _Torso3 then
                        _Torso3.CanCollide = false
                    end
                end
            end)
        elseif _LocalPlayer.Character then
            local _Head3 = _LocalPlayer.Character:FindFirstChild('Head')
            local _Torso4 = _LocalPlayer.Character:FindFirstChild('Torso')

            if _Head3 then
                _Head3.CanCollide = true
            end
            if _Torso4 then
                _Torso4.CanCollide = true
            end
        end
    end,
}):AddKeyPicker('NoclipKeybind', {
    Default = '',
    SyncToggleState = true,
    Mode = 'Toggle',
    Text = 'Noclip Keybind',
    NoUI = false,
})
_Player:AddToggle('Auto Reload', {
    Text = 'Auto Reload',
    Default = false,
    Tooltip = 'Auto Reload',
    Callback = function(p75)
        u22.AutoReload = p75

        if u22.AutoReload then
            while u22.AutoReload and task.wait() do
                local v76, v77, v78 = pairs(game.Players.LocalPlayer.Character['Rig_' .. game.Players.LocalPlayer.Name]:GetChildren())

                while true do
                    local v79

                    v78, v79 = v76(v77, v78)

                    if v78 == nil then
                        break
                    end
                    if v79.Name == 'RightHand' or v79.Name == 'LeftHand' then
                        local v80, v81, v82 = pairs(v79:GetChildren())

                        while true do
                            local v83

                            v82, v83 = v80(v81, v82)

                            if v82 == nil then
                                break
                            end
                            if v83.Name == 'Blade_1' and (v83:GetAttribute('Broken') ~= nil and v83:GetAttribute('Broken') == true) then
                                _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.R, false, game)
                                _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.R, false, game)
                            end
                        end
                    end
                end
            end
        end
    end,
}):AddKeyPicker('AutoReload', {
    Default = '',
    SyncToggleState = true,
    Mode = 'Toggle',
    Text = 'Auto Reload',
    NoUI = false,
    Callback = function(_) end,
})
_Player:AddToggle('Auto Escape', {
    Text = 'Auto Escape',
    Default = false,
    Tooltip = 'Auto Escape',
    Callback = function(p84)
        u22.AutoEscape = p84

        if u22.AutoEscape then
            while u22.AutoEscape and task.wait(0.3) do
                local v85, v86, v87 = pairs(game:GetService('Players').LocalPlayer.PlayerGui.Interface.Buttons:GetChildren())

                while true do
                    local v88

                    v87, v88 = v85(v86, v87)

                    if v87 == nil then
                        break
                    end
                    if v88 then
                        _VirtualInputManager:SendKeyEvent(true, string.sub(tostring(v88), 1, 1), false, game)
                    end
                end
            end
        end
    end,
}):AddKeyPicker('Auto Escape', {
    Default = '',
    SyncToggleState = true,
    Mode = 'Toggle',
    Text = 'Auto Escape',
    NoUI = false,
    Callback = function(_) end,
})
_Player:AddButton('Refill', function()
    game:GetService('RunService').Heartbeat:Wait()

    local _CFrame2 = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame

    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.Unclimbable.ReloadDisplay.CFrame

    task.wait(0.1)
    _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.R, false, game)
    _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.R, false, game)
    task.wait()

    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = _CFrame2
end)
_World:AddToggle('NapeExpander', {
    Text = 'Nape Expander',
    Default = false,
    Tooltip = 'Nape Expander',
    Callback = function(p90)
        u22.NapeExpander = p90

        if u22.NapeExpander then
            while u22.NapeExpander and task.wait() do
                local _Titans = workspace:FindFirstChild('Titans')

                if _Titans then
                    local v92, v93, v94 = ipairs(_Titans:GetChildren())

                    while true do
                        local v95

                        v94, v95 = v92(v93, v94)

                        if v94 == nil then
                            break
                        end

                        local _Hitboxes = v95:FindFirstChild('Hitboxes')

                        if _Hitboxes then
                            local _Hit = _Hitboxes:FindFirstChild('Hit')

                            if _Hit then
                                local _Nape = _Hit:FindFirstChild('Nape')

                                if _Nape then
                                    _Nape.Size = Vector3.new(Options.NapeExpanderSize.Value, Options.NapeExpanderSize.Value, Options.NapeExpanderSize.Value)
                                    _Nape.Transparency = Options.NapeTransparency.Value
                                    _Nape.CanCollide = false
                                    _Nape.Anchored = false
                                end
                            end
                        end
                    end
                end
            end
        end
    end,
}):AddKeyPicker('NapeExpanderKeybind', {
    Default = '',
    SyncToggleState = true,
    Mode = 'Toggle',
    Text = 'Nape Expander Keybind',
    NoUI = false,
    Callback = function(_) end,
})
_World:AddSlider('NapeExpanderSize', {
    Text = 'Nape Expander Size',
    Default = 100,
    Min = 0,
    Max = 500,
    Rounding = 0,
    Compact = true,
    Callback = function(_) end,
})
_World:AddSlider('NapeTransparency', {
    Text = 'Nape Transparency',
    Default = 0,
    Min = 0,
    Max = 1,
    Rounding = 1,
    Compact = true,
    Callback = function(_) end,
})
_World:AddToggle('Auto Kill Titan', {
    Text = 'Auto Kill Titan',
    Default = false,
    Tooltip = 'Auto Kill Titan',
    Callback = function(p99)
        u22.AutoKillTitan = p99

        if u22.AutoKillTitan then
            while u22.AutoKillTitan and task.wait() do
                local _Titans2 = workspace:FindFirstChild('Titans')

                if _Titans2 then
                    local v101, v102, v103 = ipairs(_Titans2:GetChildren())

                    while true do
                        local v104

                        v103, v104 = v101(v102, v103)

                        if v103 == nil then
                            break
                        end

                        local _Hitboxes2 = v104:FindFirstChild('Hitboxes')

                        if _Hitboxes2 then
                            local _Hit2 = _Hitboxes2:FindFirstChild('Hit')

                            if _Hit2 then
                                local _Nape2 = _Hit2:FindFirstChild('Nape')

                                if _Nape2 then
                                    game:GetService('Players').LocalPlayer.Character:PivotTo(_Nape2.CFrame)
                                    _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
                                    _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
                                    _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
                                    task.wait(1)
                                    _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)

                                    break
                                end
                            end
                        end
                    end
                end
            end
        end
    end,
}):AddKeyPicker('Auto Kill Titan Keybind', {
    Default = '',
    SyncToggleState = true,
    Mode = 'Toggle',
    Text = 'Auto Kill Titan Keybind',
    NoUI = false,
    Callback = function(_) end,
})

local u108 = {
    PlayerESP = false,
    mobESP = false,
    ActiveMobs = {},
    ESPObjects = {},
    fontSize = 14,
    espDistance = 1000,
    MobESPColor = Color3.new(1, 1, 1),
}

local function u111(p109)
    local _Text = Drawing.new('Text')

    _Text.Visible = false
    _Text.Center = true
    _Text.Outline = true
    _Text.Color = p109
    _Text.Size = u108.fontSize

    return _Text
end
local function u114(p112)
    if u108.ActiveMobs[p112] then
        local v113 = u108.ActiveMobs[p112]

        if v113.espText then
            v113.espText:Remove()
        end
        if v113.highlight then
            v113.highlight:Destroy()
        end

        u108.ActiveMobs[p112] = nil
    end
end
local function u131(p115)
    if p115 and (p115:IsA('Model') and not u108.ActiveMobs[p115]) then
        local _Humanoid2 = p115:FindFirstChildOfClass('Humanoid')
        local _HumanoidRootPart = p115:FindFirstChild('HumanoidRootPart')

        if _Humanoid2 and _HumanoidRootPart then
            local u118 = u111(u108.MobESPColor)

            u118.Visible = false

            table.insert(u108.ESPObjects, u118)

            local _Highlight = Instance.new('Highlight')

            _Highlight.Parent = p115
            _Highlight.FillColor = u108.MobESPColor
            _Highlight.OutlineColor = u108.MobESPColor
            _Highlight.Enabled = false

            local v120 = {
                espText = u118,
                highlight = _Highlight,
            }

            u108.ActiveMobs[p115] = v120

            local u121 = 'UpdateESP_' .. p115:GetDebugId()

            local function v129()
                if p115 and (p115.Parent and (_Humanoid2 and (_HumanoidRootPart and u108.mobESP))) then
                    local _Character2 = _Players.LocalPlayer.Character

                    if _Character2 then
                        local _HumanoidRootPart2 = _Character2:FindFirstChild('HumanoidRootPart')

                        if _HumanoidRootPart2 then
                            local _Magnitude = (_HumanoidRootPart.Position - _HumanoidRootPart2.Position).Magnitude
                            local v125, v126 = _CurrentCamera:WorldToViewportPoint(_HumanoidRootPart.Position)

                            if _Magnitude > u108.espDistance or not v126 then
                                u118.Visible = false
                                _Highlight.Enabled = false
                            else
                                local v127 = _Humanoid2.MaxHealth > 0 and _Humanoid2.Health / _Humanoid2.MaxHealth * 100 or 0
                                local v128 = math.clamp(math.floor(v127), 0, 100)

                                u118.Text = string.format('[%s] [Dist: %.1f] [HP: %d%%]', p115.Name, _Magnitude, v128)
                                u118.Position = Vector2.new(v125.X, v125.Y - 50)
                                u118.Size = u108.fontSize
                                u118.Color = u108.MobESPColor
                                u118.Visible = true
                                _Highlight.Enabled = true
                            end
                        end
                    else
                        return
                    end
                else
                    _RunService:UnbindFromRenderStep(u121)
                    u114(p115)

                    return
                end
            end

            _RunService:BindToRenderStep(u121, Enum.RenderPriority.Camera.Value + 1, v129)
            p115.AncestryChanged:Connect(function(_, p130)
                if not p130 then
                    _RunService:UnbindFromRenderStep(u121)
                    u114(p115)
                end
            end)
        end
    else
        return
    end
end
local function u136()
    local v132, v133, v134 = ipairs(workspace:FindFirstChild('Titans'):GetChildren())

    while true do
        local v135

        v134, v135 = v132(v133, v134)

        if v134 == nil then
            break
        end
        if v135:IsA('Model') and not (_Players:FindFirstChild(v135.Name) or u108.ActiveMobs[v135]) then
            u131(v135)
        end
    end
end

workspace:FindFirstChild('Titans').ChildAdded:Connect(function(p137)
    if p137:IsA('Model') and (not _Players:FindFirstChild(p137.Name) and p137:WaitForChild('HumanoidRootPart')) then
        u131(p137)
    end
end)
_Visuals:AddToggle('MobESP', {
    Text = 'Mob ESP',
    Default = false,
    Tooltip = 'ESP mobs with name, distance, and health',
    Callback = function(p138)
        u108.mobESP = p138

        if u108.mobESP then
            u136()
        else
            local v139, v140, v141 = pairs(u108.ActiveMobs)

            while true do
                v141 = v139(v140, v141)

                if v141 == nil then
                    break
                end

                u114(v141)
            end

            u108.ESPObjects = {}
        end
    end,
}):AddColorPicker('MobColorPicker', {
    Default = u108.MobESPColor,
    Title = 'Mob ESP Color',
    Transparency = 0,
    Callback = function(p142)
        u108.MobESPColor = p142

        local v143, v144, v145 = pairs(u108.ActiveMobs)

        while true do
            local v146

            v145, v146 = v143(v144, v145)

            if v145 == nil then
                break
            end
            if v146.highlight then
                v146.highlight.FillColor = p142
            end
        end
    end,
})
_Visuals:AddToggle('PlayerESP', {
    Text = 'Player ESP',
    Default = false,
    Tooltip = 'ESP players with name, distance, and health',
    Callback = function(p147)
        u108.PlayerESP = p147

        if u108.PlayerESP then
            u5:load()
        else
            u5:unload()
        end
    end,
})
_Visuals:AddToggle('PlayerESPHighlight', {
    Text = 'Player ESP Highlight',
    Default = false,
    Tooltip = 'Enable Higlight',
    Callback = function(p148)
        u5.highlightEnabled = p148

        u5:updateTextColors()
    end,
})
_Visuals:AddSlider('Distance', {
    Text = 'ESP Distance',
    Default = 1000,
    Min = 0,
    Max = 10000,
    Rounding = 0,
    Callback = function(p149)
        u108.espDistance = p149
        u5.distance = p149
    end,
})
_Visuals:AddSlider('TextSizeSlider', {
    Text = 'Text Font Size',
    Default = 14,
    Min = 10,
    Max = 30,
    Rounding = 0,
    Compact = false,
    Callback = function(p150)
        u108.fontSize = p150

        u5:updateTextSize(p150)
    end,
})

local u151 = nil
local u152 = {}

_Visuals:AddToggle('NoFog', {
    Text = 'No Fog',
    Default = false,
    Tooltip = 'No Fog',
    Callback = function(p153)
        u22.nofog = p153

        if u22.nofog then
            u151 = _Lighting.FogEnd
            _Lighting.FogEnd = 100000

            local v154 = _Lighting
            local v155, v156, v157 = ipairs(v154:GetDescendants())

            while true do
                local v158

                v157, v158 = v155(v156, v157)

                if v157 == nil then
                    break
                end
                if v158:IsA('Atmosphere') then
                    table.insert(u152, v158)

                    v158.Parent = nil
                end
            end

            _Lighting.DescendantAdded:Connect(function(p159)
                if p159:IsA('Atmosphere') then
                    table.insert(u152, p159)

                    p159.Parent = nil
                end
            end)
        else
            _Lighting.FogEnd = u151

            local v160, v161, v162 = ipairs(u152)

            while true do
                local v163

                v162, v163 = v160(v161, v162)

                if v162 == nil then
                    break
                end

                v163.Parent = _Lighting
            end

            u152 = {}
        end
    end,
})

local u164 = nil

_Visuals:AddToggle('FullBright', {
    Text = 'FullBright',
    Default = false,
    Tooltip = 'Turns off darkness and shadows',
    Callback = function(p165)
        u22.fullbright = p165

        if u164 then
            u164:Disconnect()

            u164 = nil
        end
        if p165 then
            u164 = game:GetService('RunService').RenderStepped:Connect(function()
                game.Lighting.Brightness = u22.brightness or 2
                game.Lighting.ClockTime = 14
                game.Lighting.FogEnd = 100000
                game.Lighting.GlobalShadows = false
                game.Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
            end)
        else
            game.Lighting.Brightness = 1
            game.Lighting.ClockTime = 14
            game.Lighting.FogEnd = 1000000
            game.Lighting.GlobalShadows = true
            game.Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
        end
    end,
})
_Visuals:AddSlider('Brightness', {
    Text = 'Brightness',
    Default = 2,
    Min = 0,
    Max = 10,
    Rounding = 1,
    Callback = function(p166)
        u22.brightness = p166
    end,
})
_Miscs:AddButton('Serverhop', function()
    u33()
end)
_Miscs:AddInput('JobID', {
    Default = '',
    Numeric = false,
    Finished = false,
    Text = 'JobID',
    Tooltip = 'Job ID',
    Placeholder = '',
    Callback = function(_) end,
})
_Miscs:AddButton({
    Text = 'Join Server',
    Func = function()
        game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId, Options.JobID.Value, _Players.LocalPlayer)
    end,
    Tooltip = 'Join Server, Add the JobId on the textbox or uses the latest clipboard if empty',
})
_Miscs:AddButton({
    Text = 'Copy Server JobId',
    Func = function()
        setclipboard(game.JobId)
        u2:Notify(game.JobId .. ' Copied to clipboard', 10)
    end,
    Tooltip = 'Copy the server JobId to your clipboard',
})
_Miscs:AddToggle('FPS Unlockers', {
    Text = 'FPS Unlocker',
    Default = false,
    Tooltip = 'FPS Unlocker',
    Callback = function(p167)
        u22.fpsunlocker = p167

        if not u22.fpsunlocker then
            setfpscap(120)
        end
    end,
})
_Miscs:AddInput('FPS', {
    Default = 120,
    Numeric = true,
    Finished = true,
    Text = 'FPS',
    Tooltip = 'FPS',
    Placeholder = '',
    Callback = function(p168)
        if u22.fpsunlocker then
            setfpscap(tonumber(p168))
        end
    end,
})
_Miscs:AddButton({
    Text = 'FPS Boost',
    Func = function()
        local v173, v174 = pcall(function()
            local v169 = next
            local v170, v171 = game:GetDescendants()

            while true do
                local v172

                v171, v172 = v169(v170, v171)

                if v171 == nil then
                    break
                end
                if v172:IsA('Part') or (v172:IsA('Union') or v172:IsA('BasePart')) then
                    v172.Material = Enum.Material.SmoothPlastic
                end
                if v172:IsA('ParticleEmitter') or (v172:IsA('Smoke') or (v172:IsA('Explosion') or (v172:IsA('Sparkles') or v172:IsA('Fire')))) then
                    v172.Enabled = false
                end
                if v172:IsA('BloomEffect') or (v172:IsA('BlurEffect') or (v172:IsA('DepthOfFieldEffect') or v172:IsA('SunRaysEffect'))) then
                    v172.Enabled = false
                end
                if v172:IsA('Decal') or v172:IsA('Texture') then
                    v172.Texture = ''
                end
            end

            game.Lighting.GlobalShadows = false
            game.Lighting.FogColor = Color3.fromRGB(255, 255, 255)
            game.Lighting.FogEnd = math.huge
            game.Lighting.FogStart = math.huge
            game.Lighting.Ambient = Color3.fromRGB(255, 255, 255)
            game.Lighting.Brightness = 5
            game.Lighting.ColorShift_Bottom = Color3.fromRGB(255, 255, 255)
            game.Lighting.ColorShift_Top = Color3.fromRGB(255, 255, 255)
            game.Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
            game.Lighting.Outlines = true
        end)

        if not v173 then
            warn('An error occurred: ' .. v174)
        end
    end,
    Tooltip = 'Removes every textures',
})

local function u176(p175)
    u2.KeybindFrame.Visible = p175
end

u2:OnUnload(function()
    print('Unloaded!')

    u2.Unloaded = true
end)

local _Menu = v7['UI Settings']:AddLeftGroupbox('Menu')

_Menu:AddButton('Unload', function()
    u2:Unload()
end)
_Menu:AddLabel('Menu bind'):AddKeyPicker('MenuKeybind', {
    Default = 'End',
    NoUI = true,
    Text = 'Menu keybind',
})

u2.ToggleKeybind = Options.MenuKeybind

_Menu:AddToggle('KeybindPanel', {
    Text = 'Keybinds Menu',
    Default = true,
    Callback = function(p178)
        u176(p178)
    end,
})
v3:SetLibrary(u2)
v4:SetLibrary(u2)
v4:IgnoreThemeSettings()
v3:SetFolder('SexHub')
v4:SetFolder('SexHub/specific-game')
v4:BuildConfigSection(v7['UI Settings'])
v3:ApplyToTab(v7['UI Settings'])
v4:LoadAutoloadConfig()
