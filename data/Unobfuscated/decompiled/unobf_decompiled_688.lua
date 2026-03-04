
local v1 = 'https://raw.githubusercontent.com/0xCiel/Obsidian/main/'
local u2 = loadstring(game:HttpGet(v1 .. 'Library.lua'))()
local v3 = loadstring(game:HttpGet(v1 .. 'addons/ThemeManager.lua'))()
local v4 = loadstring(game:HttpGet(v1 .. 'addons/SaveManager.lua'))()

loadstring(game:HttpGet('https://raw.githubusercontent.com/Yv50/testing-stuff/refs/heads/main/pre'))()

local _Options = u2.Options
local _ = u2.Toggles

u2.ForceCheckbox = false
u2.ShowToggleFrameInKeybinds = true

local v6 = u2:CreateWindow({
    Title = 'CIEL',
    Footer = "discord.gg/cielbasement | THIS IS FREE IF YOU\n'VE BOUGHT THIS YOU BEEN SCAMMED!",
    Icon = 17693908010,
    NotifySide = 'Right',
    ShowCustomCursor = false,
    IconSize = UDim2.fromOffset(50, 50),
})
local v7 = {
    Main = v6:AddTab('Main', 'code'),
    ESP = v6:AddTab('ESP', 'eye'),
    Settings = v6:AddTab('Settings', 'settings'),
    Debug = v6:AddTab('Debug', 'terminal'),
    SUS = v6:AddTab('SUS'),
    ['UI Settings'] = v6:AddTab('UI Settings', 'settings-2'),
}
local _Player = v7.Main:AddLeftGroupbox('Player', 'user')
local _World = v7.Main:AddRightGroupbox('World', 'earth')
local _Misc = v7.Main:AddRightGroupbox('Misc', 'leaf')
local _Visuals = v7.Main:AddLeftGroupbox('Visuals', 'scan-eye')
local _Settings = v7.Settings:AddLeftGroupbox('Settings', 'cog')
local _PlayerESP = v7.ESP:AddLeftGroupbox('Player ESP', 'target')
local _ESPSettings = v7.ESP:AddLeftGroupbox('ESP Settings', 'venetian-mask')

v7.ESP:AddRightGroupbox('Main ESP', 'goal')

local _Main = v7.Debug:AddLeftGroupbox('Main', 'terminal')
local _Aimbot = v7.Main:AddLeftGroupbox('Aimbot', 'crosshair')
local _Sus = v7.SUS:AddLeftGroupbox('Sus')
local v19 = cloneref or function(p18)
    return p18
end

v19(game:GetService('CoreGui'))

local u20 = v19(game:GetService('RunService'))
local u21 = v19(game:GetService('Players'))
local u22 = v19(u21.LocalPlayer)

v19(u22.Character or u22.CharacterAdded:Wait())

local u23 = v19(game:GetService('UserInputService'))
local u24 = v19(game:GetService('TweenService'))
local u25 = v19(game:GetService('VirtualInputManager'))
local u26 = v19(game:GetService('Lighting'))
local u27 = v19(game:GetService('HttpService'))
local u28 = v19(workspace.CurrentCamera)
local u29 = v19(game:GetService('TeleportService'))

v19(game:GetService('GuiService'))
v19(game:GetService('LogService'))

local u30 = {
    flying = false,
    flyingspeed = 100,
    speedhack = false,
    speedhackWalkSpeed = 100,
    infiniteJump = false,
    infjumpheight = 50,
    noclip = false,
    fpsunlocker = false,
    fullbright = false,
    brightness = false,
    antiafk = false,
    Freecam = false,
    FreeCamSens = 0.3,
    FreeCamSpeed = 0.5,
    fovchanger = false,
    CameraFOV = 70,
    NearbyPlayersNotifier = false,
    SpoofUID = false,
    ModNotifer = false,
    KickIfMod = false,
    Companion = false,
    randomstuff = false,
    noanims = false,
    noclipConnection = nil,
    noAnimsLoop = nil,
    charAddedConnection = nil,
    forcedTracks = {},
    originalTracks = {},
    AttachNearbyPlayers = false,
    attachtoselectedplayer = false,
    aimbotPlayers = true,
    aimbotMobs = false,
    aimbotVisible = false,
    aimbotFOV = 45,
    aimbotMode = 'Toggle',
    aimbotMethod = 'Camera',
    aimbotActive = false,
    showFov = false,
    aimbotXOffset = 0,
    aimbotYOffset = 0,
    aimbotsensitivity = 1,
    teamCheck = false,
    HitboxExpander = false,
    HitboxSize = 5,
    HitboxTransparency = 0.9,
}
local u31 = {
    'Hello Handsome!',
    "Don't worry! I'm always here for you!",
    'How are you today?',
    'Sending you a virtual hug <3',
    "Hope you're having a good day!",
}
local u32 = nil
local u33 = nil

local function u39(p34, p35)
    if u32 then
        if u32:FindFirstChild('SpeechBubble') then
            u32.SpeechBubble:Destroy()
        end

        local _Frame = Instance.new('Frame')

        _Frame.Name = 'SpeechBubble'
        _Frame.BackgroundTransparency = 1
        _Frame.Size = UDim2.new(0, 0, 0, 0)
        _Frame.Position = UDim2.new(0.55, 0, 0.1, 0)
        _Frame.AnchorPoint = Vector2.new(0.5, 1)
        _Frame.ZIndex = 3
        _Frame.Parent = u32

        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.Text = p34
        _TextLabel.Font = Enum.Font.Code
        _TextLabel.TextSize = 24
        _TextLabel.TextColor3 = Color3.new(1, 1, 1)
        _TextLabel.BackgroundColor3 = Color3.new(0, 0, 0)
        _TextLabel.BackgroundTransparency = 0.5
        _TextLabel.Size = UDim2.new(0, 0, 0, 0)
        _TextLabel.AutomaticSize = Enum.AutomaticSize.XY
        _TextLabel.Parent = _Frame

        local _UICorner = Instance.new('UICorner')

        _UICorner.CornerRadius = UDim.new(0, 8)
        _UICorner.Parent = _TextLabel

        _TextLabel:GetPropertyChangedSignal('AbsoluteSize'):Wait()

        _Frame.Size = UDim2.new(0, _TextLabel.AbsoluteSize.X + 0, 0, _TextLabel.AbsoluteSize.Y + 0)

        u24:Create(_Frame, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, _TextLabel.AbsoluteSize.X + 0, 0, _TextLabel.AbsoluteSize.Y + 40),
        }):Play()
        delay(p35 or 3, function()
            if _Frame and _Frame.Parent then
                _Frame:Destroy()
            end
        end)

        return _Frame
    end
end
local function u42(p40, p41)
    if u30.Companion then
        u39(p40, p41)
    else
        u2:Notify(p40, p41)
    end
end
local function u56(p43)
    local _Character = u22.Character

    if not (_Character and _Character:FindFirstChild('HumanoidRootPart')) then
        return false
    end

    local _HumanoidRootPart = _Character.HumanoidRootPart
    local _Position = p43.Position

    _HumanoidRootPart.Velocity = Vector3.zero
    _HumanoidRootPart.AssemblyLinearVelocity = Vector3.zero

    if _Options.TweenMode.Value == 'Normal' then
        if (_HumanoidRootPart.Position - _Position).Magnitude <= 10 then
            _HumanoidRootPart.CFrame = p43

            return true
        end

        local v47 = tick()
        local _Position2 = _HumanoidRootPart.Position
        local v49 = (_Position - _Position2).Magnitude / _Options.TweenSpeed.Value

        while tick() - v47 < v49 do
            local v50 = _Position2:Lerp(_Position, (tick() - v47) / v49)

            _HumanoidRootPart.CFrame = CFrame.new(v50, _Position)
            _HumanoidRootPart.Velocity = Vector3.zero
            _HumanoidRootPart.AssemblyLinearVelocity = Vector3.zero

            task.wait()
        end

        _HumanoidRootPart.CFrame = p43

        return true
    end
    if _Options.TweenMode.Value ~= 'Safe' then
        return false
    end

    local v51 = Vector3.new(_HumanoidRootPart.Position.X, _Position.Y + _Options.SafeModeHeight.Value, _HumanoidRootPart.Position.Z)

    _HumanoidRootPart.CFrame = CFrame.new(v51)

    local v52 = Vector3.new(_Position.X, _Position.Y + _Options.SafeModeHeight.Value, _Position.Z)
    local v53 = (v52 - v51).Magnitude / _Options.TweenSpeed.Value
    local v54 = tick()

    while tick() - v54 < v53 do
        local v55 = v51:Lerp(v52, (tick() - v54) / v53)

        _HumanoidRootPart.CFrame = CFrame.new(v55, v52)
        _HumanoidRootPart.Velocity = Vector3.zero
        _HumanoidRootPart.AssemblyLinearVelocity = Vector3.zero

        task.wait()
    end

    _HumanoidRootPart.CFrame = p43

    return true
end
local function u63()
    local u57 = 'https://games.roblox.com/v1/games/' .. game.PlaceId .. '/servers/Public?sortOrder=Asc&limit=100'

    local function v59(p58)
        return u27:JSONDecode((game:HttpGet(u57 .. (p58 and '&cursor=' .. p58 or ''))))
    end

    local v60 = nil

    while true do
        local v61 = v59(v60)
        local v62 = v61.data[math.random(1, #v61.data / 3)]

        v60 = v61.nextPageCursor

        if v62 and (v62.playing < v62.maxPlayers and v62.id ~= game.JobId) then
            break
        end
        if not v60 then
            warn('No suitable server found, retrying...')
            u63()

            return
        end
    end

    u29:TeleportToPlaceInstance(game.PlaceId, v62.id, game.Players.LocalPlayer)
end
local function u74(p64)
    local u65 = 'https://games.roblox.com/v1/games/' .. game.PlaceId .. '/servers/Public?sortOrder=Asc&limit=100'
    local v66 = nil

    local function v68(p67)
        return u27:JSONDecode((game:HttpGet(u65 .. (p67 and '&cursor=' .. p67 or ''))))
    end

    if not p64 then
        p64 = 0
    end
    if p64 <= v70.playing and (v70.playing < v70.maxPlayers and v70.id ~= game.JobId) then
        u29:TeleportToPlaceInstance(game.PlaceId, v70.id, game.Players.LocalPlayer)

        return
    end

    local v69, v70 = v72(v73, v69)

    if v69 ~= nil then
    end

    v66 = v71.nextPageCursor

    if not v66 then
        warn('No suitable server found with at least ' .. p64 .. ' players, retrying...')
        u74(p64)

        return
    end

    local v71 = v68(v66)
    local v72, v73

    v72, v73, v69 = ipairs(v71.data)
end

local u75 = nil
local u76 = nil

local function u88()
    if _Options.FlyMode.Value ~= 'MoveDirection' then
        if _Options.FlyMode.Value ~= 'Camera LookVector' then
            return
        else
            local _CFrame = workspace.CurrentCamera.CFrame
            local _Unit = _CFrame.LookVector.Unit
            local _Unit2 = _CFrame.RightVector.Unit
            local _MoveDirection = u22.Character:FindFirstChild('Humanoid').MoveDirection
            local _zero = Vector3.zero

            if _MoveDirection.Magnitude > 0 then
                local v82 = _MoveDirection:Dot(Vector3.new(_Unit.X, 0, _Unit.Z).Unit)
                local v83 = _MoveDirection:Dot(Vector3.new(_Unit2.X, 0, _Unit2.Z).Unit)

                _zero = _zero + _Unit * v82 + _Unit2 * v83
            end
            if u23:IsKeyDown(Enum.KeyCode.Space) then
                _zero = _zero + Vector3.new(0, 1, 0)
            end
            if u23:IsKeyDown(Enum.KeyCode.LeftControl) then
                _zero = _zero - Vector3.new(0, 1, 0)
            end
            if _zero.Magnitude <= 0 then
                return Vector3.zero
            else
                return _zero.Unit
            end
        end
    else
        local v84 = Vector3.new(0, 0, 0)
        local _CFrame2 = workspace.CurrentCamera.CFrame
        local _Unit3 = Vector3.new(_CFrame2.LookVector.X, 0, _CFrame2.LookVector.Z).Unit
        local _Unit4 = Vector3.new(_CFrame2.RightVector.X, 0, _CFrame2.RightVector.Z).Unit

        if u23:IsKeyDown(Enum.KeyCode.W) then
            v84 = v84 + _Unit3
        end
        if u23:IsKeyDown(Enum.KeyCode.S) then
            v84 = v84 - _Unit3
        end
        if u23:IsKeyDown(Enum.KeyCode.A) then
            v84 = v84 - _Unit4
        end
        if u23:IsKeyDown(Enum.KeyCode.D) then
            v84 = v84 + _Unit4
        end
        if u23:IsKeyDown(Enum.KeyCode.Space) then
            v84 = v84 + Vector3.new(0, 1, 0)
        end
        if u23:IsKeyDown(Enum.KeyCode.LeftControl) then
            v84 = v84 - Vector3.new(0, 1, 0)
        end

        return v84.Magnitude > 0 and v84.Unit or Vector3.new(0, 0, 0)
    end
end
local function u93(p89)
    if u30.flying and u22.Character and u22.Character:FindFirstChild('HumanoidRootPart') then
        u75 = u22.Character:FindFirstChild('HumanoidRootPart')

        if not u76 then
            u76 = u75.CFrame
        end

        local v90 = u88()

        if v90.Magnitude > 0 then
            u76 = u76 + v90 * u30.flyingspeed * p89
        end

        local _LookVector = workspace.CurrentCamera.CFrame.LookVector
        local _Unit5 = Vector3.new(_LookVector.X, 0, _LookVector.Z).Unit

        if _Unit5.Magnitude > 0 then
            u76 = CFrame.new(u76.Position, u76.Position + _Unit5)
        end

        u75.AssemblyLinearVelocity = Vector3.new()
        u75.CFrame = u76
    end
end
local function u95(p94)
    u30.flying = p94

    if u30.flying then
        u20:BindToRenderStep('Fly', Enum.RenderPriority.Input.Value, u93)
    else
        u20:UnbindFromRenderStep('Fly')

        u76 = nil
    end
end

_Player:AddInput('Coordinates', {
    Default = '',
    Numeric = false,
    Finished = false,
    Text = 'Coordinates',
    Tooltip = 'Format: X, Y, Z or X,Y,Z',
    Placeholder = '',
    Callback = function(_) end,
})
_Player:AddButton({
    Text = 'Tween to',
    Func = function()
        local _dssdssd, v97, v98 = _Options.Coordinates.Value:match('([%-%d%.]+)%s*,%s*([%-%d%.]+)%s*,%s*([%-%d%.]+)')

        if _dssdssd and (v97 and v98) then
            local v99 = tonumber(_dssdssd)
            local v100 = tonumber(v97)
            local v101 = tonumber(v98)

            if v99 and (v100 and v101) then
                u56(CFrame.new(v99, v100, v101))
            else
                warn("Invalid coordinates - couldn't convert to numbers")
            end
        else
            warn("Invalid coordinates format - use 'X, Y, Z'")
        end
    end,
    Tooltip = '',
})
_Player:AddButton({
    Text = 'Copy Current Position',
    Func = function()
        local _Character2 = game.Players.LocalPlayer.Character

        if _Character2 and _Character2:FindFirstChild('HumanoidRootPart') then
            local _Position3 = _Character2.HumanoidRootPart.Position

            setclipboard(tostring(_Position3))
            u42('Copied ' .. tostring(_Position3))
        else
            u42('Character or HumanoidRootPart not found')
        end
    end,
    Tooltip = 'Copies your current position to clipboard',
})
_Player:AddToggle('Fly', {
    Text = 'Fly',
    Default = false,
    Tooltip = 'Fly',
    Callback = function(p104)
        u95(p104)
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
    Callback = function(p105)
        u30.flyingspeed = p105
    end,
})
_Player:AddToggle('Speedhack', {
    Text = 'Speedhack',
    Default = false,
    Tooltip = 'Speedhack',
    Callback = function(p106)
        u30.speedhack = p106

        if u30.speedhack then
            u20:BindToRenderStep('Speedhack', Enum.RenderPriority.Input.Value + (u30.flying and 1 or 0), function(p107)
                local _Character3 = game.Players.LocalPlayer.Character

                if _Character3 then
                    local _Humanoid = _Character3:FindFirstChildOfClass('Humanoid')

                    if _Humanoid and _Humanoid.Health > 0 then
                        local _HumanoidRootPart2 = _Character3:FindFirstChild('HumanoidRootPart')

                        if _HumanoidRootPart2 then
                            local _MoveDirection2 = _Humanoid.MoveDirection

                            if _MoveDirection2 and _MoveDirection2.Magnitude > 0 then
                                _HumanoidRootPart2.CFrame = _HumanoidRootPart2.CFrame + _MoveDirection2 * (u30.speedhackWalkSpeed * p107)
                            end
                        end
                    else
                        return
                    end
                else
                    return
                end
            end)
        else
            u20:UnbindFromRenderStep('Speedhack')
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
_Player:AddSlider('SpeedhackSpeed', {
    Text = 'Speedhack Speed',
    Default = 100,
    Min = 0,
    Max = 5000,
    Rounding = 0,
    Compact = true,
    Callback = function(p112)
        u30.speedhackWalkSpeed = p112
    end,
})

local u113 = nil

_Player:AddToggle('InfiniteJump', {
    Text = 'Infinite Jump',
    Default = false,
    Tooltip = 'Infinite Jump',
    Callback = function(p114)
        u30.infiniteJump = p114

        if p114 then
            u113 = u23.JumpRequest:Connect(function()
                local _Character4 = game.Players.LocalPlayer.Character

                if _Character4 then
                    _Character4 = game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
                end
                if _Character4 then
                    _Character4.Velocity = Vector3.new(_Character4.Velocity.X, u30.infjumpheight, _Character4.Velocity.Z)
                end
            end)
        elseif u113 then
            u113:Disconnect()

            u113 = nil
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
_Player:AddSlider('InfiniteJumpHeight', {
    Text = 'InfiniteJump Height',
    Default = 50,
    Min = 0,
    Max = 1000,
    Rounding = 0,
    Compact = true,
    Callback = function(p116)
        u30.infjumpheight = p116
    end,
})
_Player:AddToggle('Noclip', {
    Text = 'Noclip',
    Default = false,
    Tooltip = 'noclip',
    Callback = function(p117)
        u30.noclip = p117

        if u30.noclipConnection then
            u30.noclipConnection:Disconnect()

            u30.noclipConnection = nil
        end
        if p117 then
            if u22.Character then
                local _Head = u22.Character:FindFirstChild('Head')
                local _Torso = u22.Character:FindFirstChild('Torso')

                if _Head then
                    _Head.CanCollide = false
                end
                if _Torso then
                    _Torso.CanCollide = false
                end
            end

            u30.noclipConnection = u20.RenderStepped:Connect(function()
                if u30.noclip and u22.Character then
                    local _Head2 = u22.Character:FindFirstChild('Head')
                    local _Torso2 = u22.Character:FindFirstChild('Torso')

                    if _Head2 then
                        _Head2.CanCollide = false
                    end
                    if _Torso2 then
                        _Torso2.CanCollide = false
                    end
                end
            end)
        elseif u22.Character then
            local _Head3 = u22.Character:FindFirstChild('Head')
            local _Torso3 = u22.Character:FindFirstChild('Torso')

            if _Head3 then
                _Head3.CanCollide = true
            end
            if _Torso3 then
                _Torso3.CanCollide = true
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
_Player:AddButton({
    Text = 'Kill Yourself',
    Func = function()
        game.Players.LocalPlayer.Character:FindFirstChild('Humanoid').Health = 0
    end,
    Tooltip = 'Commit Suicide',
})
_Player:AddToggle('NoAnims', {
    Text = 'No Animations',
    Default = false,
    Tooltip = 'Freezes character animations',
    Callback = function(p124)
        u30.noanims = p124

        if u30.noAnimsLoop then
            task.cancel(u30.noAnimsLoop)

            u30.noAnimsLoop = nil
        end
        if u30.noanims then
            local function v136(p125)
                local u126 = p125:FindFirstChildOfClass('Humanoid') or p125:WaitForChild('Humanoid', 2)

                if u126 then
                    local u127 = u126:FindFirstChildOfClass('Animator') or u126:WaitForChild('Animator', 2)

                    if u127 then
                        local _Animation = Instance.new('Animation')

                        _Animation.AnimationId = 'http://www.roblox.com/asset/?id=109212722752'
                        u30.noAnimsLoop = task.spawn(function()
                            while u30.noanims and (u126 and u126.Parent) do
                                local v129 = u127
                                local v130, v131, v132 = pairs(v129:GetPlayingAnimationTracks())
                                local v133 = nil

                                while true do
                                    local u134

                                    v132, u134 = v130(v131, v132)

                                    if v132 == nil then
                                        break
                                    end
                                    if u134.Animation.AnimationId == _Animation.AnimationId then
                                        v133 = u134
                                    else
                                        if not table.find(u30.originalTracks, u134) then
                                            table.insert(u30.originalTracks, u134)
                                        end

                                        pcall(function()
                                            u134:Stop()
                                            task.defer(u134.Destroy, u134)
                                        end)
                                    end
                                end

                                if not v133 then
                                    local v135 = u127:LoadAnimation(_Animation)

                                    table.insert(u30.forcedTracks, v135)

                                    v135.Priority = Enum.AnimationPriority.Core

                                    v135:AdjustSpeed(0)
                                    v135:Play()
                                end

                                task.wait(0.1)
                            end
                        end)
                    end
                else
                    return
                end
            end

            if u22.Character then
                v136(u22.Character)
            end
        else
            local v137, v138, v139 = pairs(u30.forcedTracks)

            while true do
                local u140

                v139, u140 = v137(v138, v139)

                if v139 == nil then
                    break
                end

                pcall(function()
                    u140:Stop()
                    u140:Destroy()
                end)
            end

            u30.forcedTracks = {}

            local v141, v142, v143 = pairs(originalTracks)

            while true do
                local u144

                v143, u144 = v141(v142, v143)

                if v143 == nil then
                    break
                end

                pcall(function()
                    u144:Play()
                end)
            end

            u30.originalTracks = {}
        end
    end,
}):AddKeyPicker('NoAnimsKeybind', {
    Default = '',
    SyncToggleState = true,
    Mode = 'Toggle',
    Text = 'No Anims Keybind',
    NoUI = false,
})
_World:AddToggle('HitboxExpander', {
    Text = 'Hitbox Expander',
    Default = u30.HitboxExpander,
    Tooltip = 'doesnt work in every games',
    Callback = function(p145)
        u30.HitboxExpander = p145

        if p145 then
            while u30.HitboxExpander do
                local v146 = u21
                local v147, v148, v149 = pairs(v146:GetPlayers())

                while true do
                    local v150

                    v149, v150 = v147(v148, v149)

                    if v149 == nil then
                        break
                    end
                    if v150 ~= u21.LocalPlayer and v150.Character then
                        local _Head4 = v150.Character:FindFirstChild('Head')

                        if _Head4 then
                            _Head4.Size = Vector3.new(u30.HitboxSize, u30.HitboxSize, u30.HitboxSize)
                            _Head4.Transparency = u30.HitboxTransparency
                            _Head4.CanCollide = false
                            _Head4.Material = Enum.Material.Neon
                            _Head4.Color = Color3.fromRGB(255, 0, 0)
                        end
                    end
                end

                task.wait()
            end

            local v152 = u21
            local v153, v154, v155 = pairs(v152:GetPlayers())

            while true do
                local v156

                v155, v156 = v153(v154, v155)

                if v155 == nil then
                    break
                end
                if v156 ~= u21.LocalPlayer and v156.Character then
                    local _Head5 = v156.Character:FindFirstChild('Head')

                    if _Head5 then
                        _Head5.Size = Vector3.new(2, 1, 1)
                        _Head5.Transparency = 0
                        _Head5.CanCollide = true
                        _Head5.Material = Enum.Material.SmoothPlastic
                        _Head5.Color = Color3.fromRGB(255, 224, 189)
                    end
                end
            end
        else
            local v158 = u21
            local v159, v160, v161 = pairs(v158:GetPlayers())

            while true do
                local v162

                v161, v162 = v159(v160, v161)

                if v161 == nil then
                    break
                end
                if v162 ~= u21.LocalPlayer and v162.Character then
                    local _Head6 = v162.Character:FindFirstChild('Head')

                    if _Head6 then
                        _Head6.Size = Vector3.new(2, 1, 1)
                        _Head6.Transparency = 0
                        _Head6.CanCollide = true
                        _Head6.Material = Enum.Material.SmoothPlastic
                        _Head6.Color = Color3.fromRGB(255, 224, 189)
                    end
                end
            end
        end
    end,
})
_World:AddSlider('HitboxSize', {
    Text = 'Hitbox Size',
    Default = 0.9,
    Min = 0,
    Max = 20,
    Rounding = 0,
    Callback = function(p164)
        u30.HitboxSize = p164
    end,
})
_World:AddSlider('HitboxTransparency', {
    Text = 'Hitbox Transparency',
    Default = 0.9,
    Min = 0,
    Max = 1,
    Rounding = 1,
    Callback = function(p165)
        u30.HitboxTransparency = p165
    end,
})
_World:AddToggle('AttachNearbyPlayers', {
    Text = 'Attach To Nearby Players',
    Default = false,
    Tooltip = 'Attach To Nearby Players',
    Callback = function(p166)
        u30.AttachNearbyPlayers = p166

        if p166 then
            coroutine.wrap(function()
                local _Players = game:GetService('Players')
                local _LocalPlayer = _Players.LocalPlayer

                while u30.AttachNearbyPlayers and task.wait() do
                    local u169 = false

                    local function v170()
                        u169 = true
                    end

                    local _Character5 = _LocalPlayer.Character

                    if _Character5 then
                        _Character5 = _Character5:FindFirstChild('HumanoidRootPart')
                    end
                    if _Character5 then
                        local v172, v173, v174 = ipairs(_Players:GetPlayers())

                        while true do
                            local v175

                            v174, v175 = v172(v173, v174)

                            if v174 == nil then
                                break
                            end
                            if not u30.AttachNearbyPlayers then
                                v170()
                            end
                            if v175 ~= _LocalPlayer then
                                local _Character6 = v175.Character
                                local v177

                                if _Character6 then
                                    v177 = _Character6:FindFirstChildOfClass('Humanoid')
                                else
                                    v177 = _Character6
                                end
                                if v177 and v177.Health > 0 then
                                    while v177.Health > 0 and (u30.AttachNearbyPlayers and task.wait()) do
                                        local v178

                                        if _Character6 then
                                            v178 = _Character6:FindFirstChild('HumanoidRootPart')
                                        else
                                            v178 = _Character6
                                        end
                                        if not (v178 and v178:IsDescendantOf(workspace)) then
                                            v170()
                                        end
                                        if (_Character5.Position - v178.Position).Magnitude > _Options.MobsRange.Value then
                                            v170()
                                        end

                                        local v179 = CFrame.new(0, _Options.MobsHeight.Value, _Options.MobsDistance.Value)

                                        u56(v178.CFrame * v179)

                                        if _Options.MobsHeight.Value ~= 0 or _Options.MobsDistance.Value ~= 0 then
                                            _Character5.CFrame = CFrame.lookAt(_Character5.Position, v178.Position)
                                        end
                                    end
                                end
                            end
                        end
                    end
                    if u169 then
                        break
                    end
                end
            end)()
        end
    end,
}):AddKeyPicker('AttachNearbyPlayersKeybind', {
    Default = '',
    SyncToggleState = true,
    Mode = 'Toggle',
    Text = 'Attach Nearby Players',
    NoUI = false,
})
_World:AddToggle('AttachToSelectedPlayer', {
    Text = 'Attach To Selected Player',
    Default = false,
    Tooltip = 'Attach To Selected Player',
    Callback = function(p180)
        u30.attachtoselectedplayer = p180

        if p180 then
            coroutine.wrap(function()
                local _LocalPlayer2 = game:GetService('Players').LocalPlayer

                while u30.attachtoselectedplayer and task.wait() do
                    local u182 = false

                    local function v183()
                        u182 = true
                    end

                    local _Character7 = _LocalPlayer2.Character

                    if _Character7 then
                        _Character7 = _Character7:FindFirstChild('HumanoidRootPart')
                    end
                    if _Character7 then
                        local _Value = _Options.PlayersToAttachTo.Value

                        if _Value and _Value ~= _LocalPlayer2 then
                            local _Character8 = _Value.Character
                            local v187

                            if _Character8 then
                                v187 = _Character8:FindFirstChildOfClass('Humanoid')
                            else
                                v187 = _Character8
                            end
                            if v187 and v187.Health > 0 then
                                while v187.Health > 0 and (u30.attachtoselectedplayer and task.wait()) do
                                    local v188

                                    if _Character8 then
                                        v188 = _Character8:FindFirstChild('HumanoidRootPart')
                                    else
                                        v188 = _Character8
                                    end
                                    if not (v188 and v188:IsDescendantOf(workspace)) then
                                        v183()
                                    end
                                    if (_Character7.Position - v188.Position).Magnitude > _Options.MobsRange.Value then
                                        v183()
                                    end

                                    local v189 = CFrame.new(0, _Options.MobsHeight.Value, _Options.MobsDistance.Value)

                                    u56(v188.CFrame * v189)

                                    if _Options.MobsHeight.Value ~= 0 or _Options.MobsDistance.Value ~= 0 then
                                        _Character7.CFrame = CFrame.lookAt(_Character7.Position, v188.Position)
                                    end
                                end
                            end
                        end
                    end
                    if u182 then
                        break
                    end
                end
            end)()
        end
    end,
}):AddKeyPicker('AttachToSelectedPlayerKeybind', {
    Default = '',
    SyncToggleState = true,
    Mode = 'Toggle',
    Text = 'Attach To Selected Player',
    NoUI = false,
})
_World:AddDropdown('PlayersToAttachTo', {
    SpecialType = 'Player',
    ExcludeLocalPlayer = true,
    Text = 'Players',
    Tooltip = 'Select a player to attach to',
    Callback = function(_) end,
})
_World:AddSlider('MobsRange', {
    Text = 'Range',
    Default = 1000,
    Min = 0,
    Max = 10000,
    Rounding = 0,
    Callback = function(_) end,
})
_World:AddSlider('MobsDistance', {
    Text = 'Distance',
    Default = 0,
    Min = -50,
    Max = 50,
    Rounding = 0,
    Callback = function(_) end,
})
_World:AddSlider('MobsHeight', {
    Text = 'Height',
    Default = 0,
    Min = -50,
    Max = 50,
    Rounding = 0,
    Callback = function(_) end,
})

local u190 = {
    PlayerESP = false,
    PlayerTracer = false,
    TracerThickness = 2,
    TracerColor = Color3.new(1, 1, 1),
    fontSize = 14,
    espDistance = 1000,
}
local u191 = {
    PlayerESPEnabled = false,
    PlayerESPColor = Color3.fromRGB(255, 255, 255),
    PlayerHighlightEnabled = false,
    PlayerHighlightTransparency = 0.5,
    FixedESPSize = 100,
    ActivePlayers = {},
    Connections = {},
}

local function u192()
    return Drawing.new('Line')
end

local u193 = {}
local u194 = {}

local function u196(p195)
    if u193[p195] then
        if u193[p195].Remove then
            u193[p195]:Remove()
        end

        u193[p195] = nil
    end
    if u194[p195] then
        u194[p195]:Disconnect()

        u194[p195] = nil
    end
end
local function u203(p197)
    if p197 ~= u22 then
        if u190.PlayerTracer then
            if p197.Character then
                local _HumanoidRootPart3 = p197.Character:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart3 then
                    if not u193[p197] then
                        u193[p197] = u192()
                    end

                    local v199 = u193[p197]
                    local v200, v201 = u28:WorldToViewportPoint(_HumanoidRootPart3.Position)
                    local v202 = Vector2.new(u28.ViewportSize.X / 2, u28.ViewportSize.Y)

                    if v201 then
                        v199.From = Vector2.new(v200.X, v200.Y)
                        v199.To = v202
                        v199.Color = u190.TracerColor
                        v199.Thickness = u190.TracerThickness
                        v199.Visible = true
                    else
                        v199.Visible = false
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
local function u205(p204)
    if p204 ~= u22 then
        if not u193[p204] then
            u193[p204] = u192()
            u194[p204] = u20.RenderStepped:Connect(function()
                u203(p204)
            end)
        end
    else
        return
    end
end
local function u213()
    local v206 = u21
    local v207, v208, v209 = ipairs(v206:GetPlayers())

    while true do
        local v210

        v209, v210 = v207(v208, v209)

        if v209 == nil then
            break
        end
        if v210 ~= u22 then
            u205(v210)
        end
    end

    u21.PlayerAdded:Connect(function(p211)
        if p211 ~= u22 then
            u205(p211)
        end
    end)
    u21.PlayerRemoving:Connect(function(p212)
        u196(p212)
    end)
end
local function v219(p214)
    u190.PlayerTracer = p214

    if p214 then
        u213()
    else
        local v215, v216, v217 = pairs(u193)

        while true do
            local v218

            v217, v218 = v215(v216, v217)

            if v217 == nil then
                break
            end

            u196(v217)
        end

        table.clear(u193)
    end

    u196(u22)
end
local function u226(p220)
    local u221 = u191.ActivePlayers[p220]

    if u221 then
        local v222, v223, v224 = pairs({
            u221.espText,
            u221.box,
            u221.healthBar,
            u221.healthOutline,
        })

        while true do
            local u225

            v224, u225 = v222(v223, v224)

            if v224 == nil then
                break
            end
            if u225 and u225.Remove then
                pcall(function()
                    u225:Remove()
                end)
            end
        end

        if u221.highlight then
            pcall(function()
                u221.highlight:Destroy()
            end)
        end
        if u221.ancestryConnection then
            pcall(function()
                u221.ancestryConnection:Disconnect()
            end)
        end
        if u221.deathConnection then
            pcall(function()
                u221.deathConnection:Disconnect()
            end)
        end
        if u221.renderName then
            pcall(function()
                u20:UnbindFromRenderStep(u221.renderName)
            end)
        end

        u191.ActivePlayers[p220] = nil
    end
end
local function u259(p227)
    if p227 and (p227:IsA('Model') and not u191.ActivePlayers[p227]) then
        local _Humanoid2 = p227:FindFirstChildOfClass('Humanoid')
        local _HumanoidRootPart4 = p227:FindFirstChild('HumanoidRootPart')
        local _Head7 = p227:FindFirstChild('Head')

        if _Humanoid2 and (_HumanoidRootPart4 and _Head7) then
            u21:GetPlayerFromCharacter(p227)

            local _Text = Drawing.new('Text')

            _Text.Visible = false
            _Text.Center = true
            _Text.Outline = true
            _Text.Color = u191.PlayerESPColor

            local _Square = Drawing.new('Square')

            _Square.Color = u191.PlayerESPColor
            _Square.Thickness = 1
            _Square.Filled = false
            _Square.Visible = false

            local _Square2 = Drawing.new('Square')

            _Square2.Color = Color3.new(1, 1, 1)
            _Square2.Filled = false
            _Square2.Thickness = 1
            _Square2.Visible = false

            local _Square3 = Drawing.new('Square')

            _Square3.Filled = true
            _Square3.Visible = false

            local _Highlight = Instance.new('Highlight')

            _Highlight.Parent = p227
            _Highlight.FillColor = u191.PlayerESPColor
            _Highlight.OutlineColor = u191.PlayerESPColor
            _Highlight.FillTransparency = u191.PlayerHighlightTransparency
            _Highlight.OutlineTransparency = u191.PlayerHighlightTransparency

            local _PlayerHighlightEnabled = u191.PlayerHighlightEnabled

            if _PlayerHighlightEnabled then
                _PlayerHighlightEnabled = u191.PlayerESPEnabled
            end

            _Highlight.Enabled = _PlayerHighlightEnabled

            local v237 = 'ESP_' .. p227:GetDebugId()

            u20:BindToRenderStep(v237, Enum.RenderPriority.Camera.Value + 1, function()
                if p227 and (p227.Parent and (_Humanoid2 and (_HumanoidRootPart4 and (_Head7 and u191.PlayerESPEnabled)))) then
                    local _Character9 = u21.LocalPlayer.Character

                    if _Character9 then
                        local _HumanoidRootPart5 = _Character9:FindFirstChild('HumanoidRootPart')

                        if _HumanoidRootPart5 then
                            local _Magnitude = (_HumanoidRootPart4.Position - _HumanoidRootPart5.Position).Magnitude
                            local v241, v242 = u28:WorldToViewportPoint(_HumanoidRootPart4.Position)
                            local _, v243 = u28:WorldToViewportPoint(_Head7.Position)

                            if _Magnitude > u190.espDistance or not (v242 and v243) then
                                _Text.Visible = false
                                _Square.Visible = false
                                _Square3.Visible = false
                                _Square2.Visible = false
                                _Highlight.Enabled = false
                            else
                                local _FixedESPSize = u191.FixedESPSize
                                local v245 = _FixedESPSize * 2.5
                                local v246 = _FixedESPSize * 5
                                local v247 = v241.Z <= 0 and 1 or 1 / (v241.Z * 0.1)
                                local v248 = v245 * v247
                                local v249 = v246 * v247
                                local v250 = 50 * v247
                                local v251 = math.clamp(_Humanoid2.Health / math.max(_Humanoid2.MaxHealth, 1), 0, 1)
                                local v252 = Color3.fromRGB(255 * (1 - v251), 255 * v251, 0)
                                local v253 = v241.X - v248 / 2 - v250 - 4
                                local v254 = v241.Y - v249 / 2

                                _Square.Position = Vector2.new(v241.X - v248 / 2, v241.Y - v249 / 2)
                                _Square.Size = Vector2.new(v248, v249)
                                _Square.Visible = true
                                _Square.Color = u191.PlayerESPColor
                                _Square2.Position = Vector2.new(v253 - 1, v254 - 1)
                                _Square2.Size = Vector2.new(v250 + 2, v249 + 2)
                                _Square2.Visible = true
                                _Square3.Position = Vector2.new(v253, v254 + v249 * (1 - v251))
                                _Square3.Size = Vector2.new(v250, v249 * v251)
                                _Square3.Color = v252
                                _Square3.Visible = true
                                _Text.Text = string.format('[%s][%.0f/%.0f][%.1fm]', p227.Name, _Humanoid2.Health, _Humanoid2.MaxHealth, _Magnitude)
                                _Text.Position = Vector2.new(v241.X, v241.Y - v249 / 2 - u190.fontSize - 2)
                                _Text.Visible = true
                                _Text.Size = u190.fontSize
                                _Text.Color = u191.PlayerESPColor

                                local v255 = _Highlight
                                local _PlayerHighlightEnabled2 = u191.PlayerHighlightEnabled

                                if _PlayerHighlightEnabled2 then
                                    _PlayerHighlightEnabled2 = u191.PlayerESPEnabled
                                end

                                v255.Enabled = _PlayerHighlightEnabled2
                                _Highlight.FillColor = u191.PlayerESPColor
                                _Highlight.OutlineColor = u191.PlayerESPColor
                            end
                        end
                    else
                        return
                    end
                else
                    u226(p227)

                    return
                end
            end)

            local v258 = {
                espText = _Text,
                box = _Square,
                healthBar = _Square3,
                healthOutline = _Square2,
                highlight = _Highlight,
                ancestryConnection = p227.AncestryChanged:Connect(function(_, p257)
                    if not p257 then
                        u226(p227)
                    end
                end),
                deathConnection = _Humanoid2.Died:Connect(function()
                    u226(p227)
                end),
                renderName = v237,
            }

            u191.ActivePlayers[p227] = v258
        end
    else
        return
    end
end

_PlayerESP:AddToggle('PlayerESPEnabled', {
    Text = 'Player ESP',
    Default = u191.PlayerESPEnabled,
    Callback = function(p260)
        u191.PlayerESPEnabled = p260

        if p260 then
            coroutine.wrap(function()
                local v261, v262, v263 = ipairs(u191.Connections)

                while true do
                    local v264

                    v263, v264 = v261(v262, v263)

                    if v263 == nil then
                        break
                    end
                    if v264 then
                        v264:Disconnect()
                    end
                end

                u191.Connections = {}

                local function v269(p265)
                    if p265 ~= u21.LocalPlayer then
                        local function v267(p266)
                            if p265.Character and u191.ActivePlayers[p265.Character] then
                                u226(p265.Character)
                            end
                            if not u191.ActivePlayers[p266] then
                                u259(p266, p265)
                            end
                        end

                        if p265.Character and not u191.ActivePlayers[p265.Character] then
                            v267(p265.Character)
                        end

                        local v268 = p265.CharacterAdded:Connect(v267)

                        table.insert(u191.Connections, v268)
                    end
                end

                while u191.PlayerESPEnabled and task.wait(0.1) do
                    local v270 = u21
                    local v271, v272, v273 = ipairs(v270:GetPlayers())

                    while true do
                        local v274

                        v273, v274 = v271(v272, v273)

                        if v273 == nil then
                            break
                        end
                        if v274 ~= u21.LocalPlayer and (v274.Character and not u191.ActivePlayers[v274.Character]) then
                            u259(v274.Character, v274)
                        end
                    end
                end

                local v275 = u21.PlayerAdded:Connect(v269)

                table.insert(u191.Connections, v275)

                local v276 = u21
                local v277, v278, v279 = ipairs(v276:GetPlayers())

                while true do
                    local v280

                    v279, v280 = v277(v278, v279)

                    if v279 == nil then
                        break
                    end

                    v269(v280)
                end

                local v282 = u21.PlayerRemoving:Connect(function(p281)
                    if p281.Character and u191.ActivePlayers[p281.Character] then
                        u226(p281.Character)
                    end
                end)

                table.insert(u191.Connections, v282)
            end)()
        else
            local v283, v284, v285 = ipairs(u191.Connections)

            while true do
                local v286

                v285, v286 = v283(v284, v285)

                if v285 == nil then
                    break
                end
                if v286 then
                    v286:Disconnect()
                end
            end

            u191.Connections = {}

            local v287, v288, v289 = pairs(u191.ActivePlayers)

            while true do
                local v290

                v289, v290 = v287(v288, v289)

                if v289 == nil then
                    break
                end
                if v290.espText then
                    v290.espText:Remove()
                end
                if v290.box then
                    v290.box:Remove()
                end
                if v290.healthBar then
                    v290.healthBar:Remove()
                end
                if v290.healthOutline then
                    v290.healthOutline:Remove()
                end
                if v290.highlight then
                    v290.highlight:Destroy()
                end
                if v290.ancestryConnection then
                    v290.ancestryConnection:Disconnect()
                end

                u20:UnbindFromRenderStep(v290.renderName)
            end

            u191.ActivePlayers = {}
        end
    end,
}):AddColorPicker('PlayerESPColor', {
    Default = u191.PlayerESPColor,
    Title = 'Player ESP Color',
    Transparency = 0,
    Callback = function(p291)
        u191.PlayerESPColor = p291

        local v292, v293, v294 = pairs(u191.ActivePlayers)

        while true do
            local v295

            v294, v295 = v292(v293, v294)

            if v294 == nil then
                break
            end
            if v295.espText then
                v295.espText.Color = p291
            end
            if v295.box then
                v295.box.Color = p291
            end
            if v295.highlight then
                v295.highlight.FillColor = p291
                v295.highlight.OutlineColor = p291
            end
        end
    end,
}):AddKeyPicker('Player ESP', {
    Default = '',
    SyncToggleState = true,
    Mode = 'Toggle',
    Text = 'Player ESP',
    NoUI = false,
})
_PlayerESP:AddToggle('PlayerHighlightEnabled', {
    Text = 'Highlight',
    Default = false,
    Callback = function(p296)
        u191.PlayerHighlightEnabled = p296

        local v297, v298, v299 = pairs(u191.ActivePlayers)

        while true do
            local v300

            v299, v300 = v297(v298, v299)

            if v299 == nil then
                break
            end
            if v300.highlight then
                local _highlight = v300.highlight
                local v302

                if p296 then
                    v302 = u191.PlayerESPEnabled
                else
                    v302 = p296
                end

                _highlight.Enabled = v302
            end
        end
    end,
})
_PlayerESP:AddSlider('PlayerHighlightTransparency', {
    Text = 'Highlight Transparency',
    Default = u191.PlayerHighlightTransparency,
    Min = 0,
    Max = 1,
    Rounding = 2,
    Compact = true,
    Callback = function(p303)
        u191.PlayerHighlightTransparency = p303

        local v304, v305, v306 = pairs(u191.ActivePlayers)

        while true do
            local v307

            v306, v307 = v304(v305, v306)

            if v306 == nil then
                break
            end
            if v307.highlight then
                v307.highlight.FillTransparency = p303
                v307.highlight.OutlineTransparency = p303
            end
        end
    end,
})
_PlayerESP:AddToggle('PlayerTracer', {
    Text = 'Player Tracer',
    Default = false,
    Tooltip = 'Enable Tracer Lines to Players',
    Callback = v219,
}):AddColorPicker('TracerColor', {
    Default = u190.TracerColor,
    Title = 'Tracer Color',
    Transparency = 0,
    Callback = function(p308)
        u190.TracerColor = p308
    end,
})
_PlayerESP:AddSlider('TracerThickness', {
    Text = 'Tracer Thickness',
    Default = u190.TracerThickness,
    Min = 1,
    Max = 5,
    Rounding = 1,
    Compact = true,
    Callback = function(p309)
        u190.TracerThickness = p309
    end,
})
_ESPSettings:AddSlider('Distance', {
    Text = 'ESP Distance',
    Default = 1000,
    Min = 0,
    Max = 10000,
    Rounding = 0,
    Compact = true,
    Callback = function(p310)
        u190.espDistance = p310
    end,
})
_ESPSettings:AddSlider('TextSizeSlider', {
    Text = 'Text Font Size',
    Default = 14,
    Min = 10,
    Max = 30,
    Rounding = 0,
    Compact = true,
    Callback = function(p311)
        u190.fontSize = p311
    end,
})

local function u320()
    local v312 = {}
    local _LocalPlayer3 = u21.LocalPlayer
    local v314

    if u30.teamCheck and _LocalPlayer3.Team then
        v314 = _LocalPlayer3.Team
    else
        v314 = nil
    end

    local v315 = u21
    local v316, v317, v318 = ipairs(v315:GetPlayers())

    while true do
        local v319

        v318, v319 = v316(v317, v318)

        if v318 == nil then
            break
        end
        if v319 ~= _LocalPlayer3 and v319.Character and (v319.Character:FindFirstChild('HumanoidRootPart') and u30.aimbotPlayers) then
            if u30.teamCheck then
                if v319.Team ~= v314 then
                    table.insert(v312, v319.Character)
                end
            else
                table.insert(v312, v319.Character)
            end
        end
    end

    return v312
end
local function u326(p321)
    if not (p321 and p321.Parent) then
        return false
    end

    local _CurrentCamera = workspace.CurrentCamera
    local _Character10 = u21.LocalPlayer.Character

    if not (_CurrentCamera and _Character10) then
        return false
    end

    local v324 = Ray.new(_CurrentCamera.CFrame.Position, (p321.Position - _CurrentCamera.CFrame.Position).Unit * 1000)
    local v325 = workspace:FindPartOnRayWithIgnoreList(v324, {_Character10, _CurrentCamera})

    if v325 then
        v325 = v325:IsDescendantOf(p321.Parent)
    end

    return v325
end
local function u335(p327)
    local _Value2 = _Options.AimPart.Value

    if _Value2 == 'Head' and p327:FindFirstChild('Head') then
        return p327.Head
    end
    if _Value2 == 'Torso' then
        if p327:FindFirstChild('HumanoidRootPart') then
            return p327.HumanoidRootPart
        end
        if p327:FindFirstChild('Torso') then
            return p327.Torso
        end
    elseif _Value2 == 'Random' then
        local v329, v330, v331 = ipairs({
            'Head',
            'HumanoidRootPart',
            'Torso',
        })
        local v332 = {}

        while true do
            local v333

            v331, v333 = v329(v330, v331)

            if v331 == nil then
                break
            end

            local v334 = p327:FindFirstChild(v333)

            if v334 then
                table.insert(v332, v334)
            end
        end

        if #v332 > 0 then
            return v332[math.random(1, #v332)]
        end
    end

    return p327:FindFirstChild('HumanoidRootPart') or p327:FindFirstChild('Head')
end
local function u349()
    local _CurrentCamera2 = workspace.CurrentCamera

    if not _CurrentCamera2 then
        return nil
    end

    local v337 = u23:GetMouseLocation()
    local _huge = math.huge
    local v339 = u320()
    local v340, v341, v342 = ipairs(v339)
    local v343 = nil

    while true do
        local v344

        v342, v344 = v340(v341, v342)

        if v342 == nil then
            break
        end

        local v345 = u335(v344)

        if v345 and v345:IsA('BasePart') then
            local v346, v347 = _CurrentCamera2:WorldToViewportPoint(v345.Position)

            if v347 and (math.deg(math.acos(_CurrentCamera2.CFrame.LookVector:Dot((v345.Position - _CurrentCamera2.CFrame.Position).Unit))) <= (u30.aimbotFOV or 90) / 2 and (not u30.aimbotVisible or u326(v345))) then
                local _Magnitude2 = (v337 - Vector2.new(v346.X, v346.Y)).Magnitude

                if _Magnitude2 < _huge then
                    v343 = v345
                    _huge = _Magnitude2
                end
            end
        end
    end

    return v343
end
local function u351(p350)
    if p350 == 'MB1' then
        return Enum.UserInputType.MouseButton1
    elseif p350 == 'MB2' then
        return Enum.UserInputType.MouseButton2
    else
        return nil
    end
end

local u352 = nil

_Aimbot:AddDropdown('AimbotMode', {
    Text = 'Aimbot Mode',
    Default = 'Toggle',
    Values = {
        'Toggle',
        'Hold',
        'Always',
    },
    Tooltip = 'Aimbot Mode',
    Callback = function(p353)
        u30.aimbotMode = p353
        u30.aimbotActive = p353 == 'Always'
    end,
})
_Aimbot:AddDropdown('AimbotMethod', {
    Text = 'Aimbot Method',
    Default = 'Camera',
    Values = {
        'Camera',
        'mousemoverel',
    },
    Tooltip = 'Aimbot Method',
    Callback = function(p354)
        u30.aimbotMethod = p354
    end,
})
_Aimbot:AddDropdown('AimPart', {
    Text = 'Aim Part',
    Default = 'Head',
    Values = {
        'Head',
        'Torso',
        'Random',
    },
    Tooltip = 'Select Aim Part',
    Callback = function(_) end,
})
u23.InputBegan:Connect(function(p355, p356)
    if not p356 then
        local v357 = u351(_Options.AimbotKeybind.Value)

        if v357 and (p355.UserInputType == v357 and u30.aimbotMode == 'Hold') then
            u30.aimbotActive = true
        end
    end
end)
u23.InputEnded:Connect(function(p358, p359)
    if not p359 then
        local v360 = u351(_Options.AimbotKeybind.Value)

        if v360 and (p358.UserInputType == v360 and u30.aimbotMode == 'Hold') then
            u30.aimbotActive = false
        end
    end
end)
_Aimbot:AddLabel('Aimbot Keybind'):AddKeyPicker('AimbotKeybind', {
    Default = 'MB2',
    SyncToggleState = false,
    Mode = 'Toggle',
    Text = 'Aimbot Keybind',
    NoUI = true,
    Callback = function()
        if u30.aimbotMode == 'Toggle' then
            u30.aimbotActive = not u30.aimbotActive
        end
    end,
})
_Aimbot:AddToggle('Aimbot', {
    Text = 'Aimbot',
    Default = false,
    Tooltip = 'Aimbot',
    Callback = function(p361)
        u30.aimbotEnabled = p361

        if p361 then
            if u30.aimbotMode == 'Always' then
                u30.aimbotActive = true
            end
        else
            u30.aimbotActive = false
        end
        if u352 then
            u352:Disconnect()

            u352 = nil
        end
        if p361 then
            local u362 = Vector2.new(0, 0)

            u352 = game:GetService('RunService').RenderStepped:Connect(function()
                if u30.aimbotActive then
                    local v363 = u349()
                    local v364 = v363 and workspace.CurrentCamera

                    if v364 then
                        local _Position4 = v363.Position

                        if (u30.aimbotXOffset or 0) ~= 0 or (u30.aimbotYOffset or 0) ~= 0 then
                            local v366 = v364:WorldToViewportPoint(_Position4)
                            local v367 = Vector2.new(v366.X + (u30.aimbotXOffset or 0), v366.Y + (u30.aimbotYOffset or 0))
                            local v368 = v364:ViewportPointToRay(v367.X, v367.Y)

                            _Position4 = v368.Origin + v368.Direction * 100
                        end

                        local v369 = u30.aimbotsensitivity or 1

                        if u30.aimbotMethod ~= 'mousemoverel' then
                            local v370 = v364.CFrame.LookVector:Lerp((_Position4 - v364.CFrame.Position).Unit, (math.clamp(v369 * 0.1, 0.01, 1)))

                            v364.CFrame = CFrame.new(v364.CFrame.Position, v364.CFrame.Position + v370)
                        else
                            local v371 = v364:WorldToViewportPoint(_Position4)
                            local v372 = u23:GetMouseLocation()

                            u362 = u362 + (Vector2.new(v371.X, v371.Y) + Vector2.new(u30.aimbotXOffset or 0, u30.aimbotYOffset or 0) - v372) * v369

                            local v373 = 10
                            local v374 = Vector2.new(math.clamp(u362.X, -v373, v373), math.clamp(u362.Y, -v373, v373))

                            mousemoverel(v374.X, v374.Y)

                            u362 = u362 - v374
                        end
                    end
                end
            end)
        end
    end,
})
_Aimbot:AddToggle('Aimbot Players', {
    Text = 'Target Players',
    Default = true,
    Tooltip = 'Aimbot Players',
    Callback = function(p375)
        u30.aimbotPlayers = p375
    end,
})
_Aimbot:AddToggle('Visible Only', {
    Text = 'Visible Only',
    Default = false,
    Tooltip = 'Only target visible enemies',
    Callback = function(p376)
        u30.aimbotVisible = p376
    end,
})
_Aimbot:AddToggle('TeamCheck', {
    Text = 'Team Check',
    Default = false,
    Tooltip = 'Team Check',
    Callback = function(p377)
        u30.teamCheck = p377
    end,
})
_Aimbot:AddSlider('Aimbot Sensitivity', {
    Text = 'Aimbot Sensitivity',
    Default = 1,
    Min = 0.1,
    Max = 5,
    Rounding = 2,
    Compact = true,
    Callback = function(p378)
        u30.aimbotsensitivity = p378
    end,
})
_Aimbot:AddSlider('Aimbot X Offset', {
    Text = 'Aimbot X Offset',
    Default = 0,
    Min = -300,
    Max = 300,
    Rounding = 0,
    Compact = true,
    Callback = function(p379)
        u30.aimbotXOffset = p379
    end,
})
_Aimbot:AddSlider('Aimbot Y Offset', {
    Text = 'Aimbot Y Offset',
    Default = 0,
    Min = -300,
    Max = 300,
    Rounding = 0,
    Compact = true,
    Callback = function(p380)
        u30.aimbotYOffset = p380
    end,
})

local u381 = nil

local function u382()
    return math.tan(math.rad(1)) * (u28.ViewportSize.Y / 2)
end

_Aimbot:AddToggle('Show FOV', {
    Text = 'Show FOV',
    Default = false,
    Tooltip = 'Show FOV',
    Callback = function(p383)
        u30.showFov = p383

        if p383 then
            if not u381 then
                u381 = Drawing.new('Circle')
                u381.Thickness = 1
                u381.NumSides = 100
                u381.Filled = false
                u381.Radius = u30.aimbotFOV * u382()
                u381.Color = Color3.fromRGB(255, 255, 255)
                u381.Position = Vector2.new(u28.ViewportSize.X / 2, u28.ViewportSize.Y / 2)
            end

            u381.Visible = true
        elseif u381 then
            u381.Visible = false
        end
    end,
})
_Aimbot:AddSlider('Aimbot FOV', {
    Text = 'Aimbot FOV',
    Default = 45,
    Min = 1,
    Max = 120,
    Rounding = 0,
    Compact = true,
    Callback = function(p384)
        u30.aimbotFOV = p384

        if u30.showFov and u381 then
            u381.Radius = p384 * u382()
        end
    end,
})

local function v385()
    if u381 then
        u381.Position = Vector2.new(u28.ViewportSize.X / 2, u28.ViewportSize.Y / 2)
        u381.Radius = u30.aimbotFOV * u382()
    end
end

local v386 = u28

u28.GetPropertyChangedSignal(v386, 'ViewportSize'):Connect(v385)

local v387 = u28

u28.GetPropertyChangedSignal(v387, 'FieldOfView'):Connect(v385)

local u388 = {}
local u389 = nil
local u390 = nil
local u391 = nil
local u392 = 0

local function u397(p393, p394)
    if u30.ChatLoggerEnabled and u390 then
        local u395 = string.sub(p394, 1, 1) == ':' or string.sub(p394, 1, 1) == ';' and Color3.fromRGB(255, 0, 0) or ((string.sub(p394, 1, 2) == '/w' or (string.sub(p394, 1, 7) == '/whisper' or (string.sub(p394, 1, 5) == '/team' or string.sub(p394, 1, 2) == '/t'))) and Color3.fromRGB(0, 0, 255) or Color3.fromRGB(255, 255, 255))

        task.spawn(function()
            local _TextLabel2 = Instance.new('TextLabel')

            _TextLabel2.Text = p393.Name .. ': ' .. p394
            _TextLabel2.Size = UDim2.new(1, -10, 0, 20)
            _TextLabel2.Position = UDim2.new(0, 5, 0, u392)
            _TextLabel2.Font = Enum.Font.SourceSansSemibold
            _TextLabel2.TextColor3 = u395
            _TextLabel2.TextStrokeTransparency = 0
            _TextLabel2.BackgroundTransparency = 1
            _TextLabel2.TextSize = 14
            _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
            _TextLabel2.ZIndex = 2
            _TextLabel2.Parent = u390
            u392 = u392 + 20
            u390.CanvasSize = UDim2.new(0, 0, 0, u392)
        end)
    end
end

_Visuals:AddToggle('ChatLogger', {
    Text = 'Chat Logger',
    Default = false,
    Tooltip = 'Chat Logger',
    Callback = function(p398)
        u30.ChatLoggerEnabled = p398

        if p398 then
            u389 = Instance.new('ScreenGui')

            local _Frame2 = Instance.new('Frame')
            local _TextBox = Instance.new('TextBox')

            u389.Name = 'ChatGui'
            u389.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
            u389.ResetOnSpawn = false
            _Frame2.Parent = u389
            _Frame2.BackgroundTransparency = 1
            _Frame2.BorderSizePixel = 0
            _Frame2.Position = UDim2.new(0.027, 0, 0.565, 0)
            _Frame2.Size = UDim2.new(0, 250, 0, 400)
            _Frame2.Active = true
            _Frame2.Draggable = true
            u391 = Instance.new('ImageLabel')
            u391.Name = 'BackgroundImage'
            u391.Parent = _Frame2
            u391.BackgroundTransparency = 1
            u391.ImageTransparency = 0
            u391.Size = UDim2.new(1, 0, 0, 350)
            u391.Position = UDim2.new(0, 0, 0, 25)
            u391.Image = 'rbxassetid://98877635213013'
            u391.ZIndex = 0
            u390 = Instance.new('ScrollingFrame')
            u390.Name = 'LogPanel'
            u390.Parent = _Frame2
            u390.BackgroundTransparency = 1
            u390.Size = UDim2.new(1, 0, 0, 350)
            u390.Position = UDim2.new(0, 0, 0, 25)
            u390.ScrollBarThickness = 8
            u390.CanvasSize = UDim2.new(0, 0, 0, 0)
            u390.ScrollingDirection = Enum.ScrollingDirection.Y
            u390.ClipsDescendants = true
            u390.ZIndex = 1
            _TextBox.Name = 'ImageIdBox'
            _TextBox.Parent = _Frame2
            _TextBox.Position = UDim2.new(0, 0, 1, -25)
            _TextBox.Size = UDim2.new(0.5, 0, 0, 25)
            _TextBox.PlaceholderText = 'Background ID'
            _TextBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
            _TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextBox.ClearTextOnFocus = false
            _TextBox.Text = 'rbxassetid://98877635213013'
            _TextBox.TextScaled = false
            _TextBox.Font = Enum.Font.Code
            _TextBox.ZIndex = 2

            _TextBox.FocusLost:Connect(function(p401)
                if p401 and u391 then
                    local _Text2 = _TextBox.Text

                    if _Text2 ~= '' then
                        if not _Text2:match('^rbxassetid://') then
                            _Text2 = 'rbxassetid://' .. _Text2
                        end

                        u391.Image = _Text2
                    end
                end
            end)

            u392 = 0

            local v403, v404, v405 = pairs(game.Players:GetPlayers())

            while true do
                local u406

                v405, u406 = v403(v404, v405)

                if v405 == nil then
                    break
                end

                u388[u406] = u406.Chatted:Connect(function(p407)
                    u397(u406, p407)
                end)
            end

            game.Players.PlayerAdded:Connect(function(p408)
                u388[p408] = p408.Chatted:Connect(function(p409)
                    u397(p408, p409)
                end)
            end)
        else
            local v410, v411, v412 = pairs(u388)

            while true do
                local v413

                v412, v413 = v410(v411, v412)

                if v412 == nil then
                    break
                end

                v413:Disconnect()
            end

            u388 = {}

            if u389 then
                u389:Destroy()

                u389 = nil
                u390 = nil
                u391 = nil
            end
        end
    end,
})

local u414 = nil

local function u416(p415)
    if p415 then
        pcall(function()
            u22:RequestStreamAroundAsync(p415)
        end)

        if not (p415.Character and p415.Character:FindFirstChildOfClass('Humanoid')) then
            p415.CharacterAdded:Wait()
        end

        u28.CameraSubject = p415.Character:FindFirstChildOfClass('Humanoid') or p415.Character:WaitForChild('Humanoid')
    end
end
local function u417()
    pcall(function()
        u22:RequestStreamAroundAsync(u22)
    end)

    if not (u22.Character and u22.Character:FindFirstChildOfClass('Humanoid')) then
        u22.CharacterAdded:Wait()
    end

    u28.CameraSubject = u22.Character:FindFirstChildOfClass('Humanoid') or u22.Character:WaitForChild('Humanoid')
end

_Visuals:AddDropdown('Players', {
    SpecialType = 'Player',
    Text = 'Players',
    Tooltip = 'Players to spectate',
    Callback = function(p418)
        u414 = p418
    end,
})
_Visuals:AddButton({
    Text = 'Spectate Player',
    Func = function()
        u30.SpectatePlayers = not u30.SpectatePlayers

        if u30.SpectatePlayers and u414 then
            u416(u414)
        else
            u417()
        end
    end,
    Tooltip = 'Toggle Spectating',
})

local _FogEnd = u26.FogEnd
local u420 = {}

_Visuals:AddToggle('NoFog', {
    Text = 'No Fog',
    Default = false,
    Tooltip = 'No Fog',
    Callback = function(p421)
        u30.nofog = p421

        if u30.nofog then
            _FogEnd = u26.FogEnd
            u26.FogEnd = 100000
            u26.FogStart = _FogEnd

            local v422 = u26
            local v423, v424, v425 = ipairs(v422:GetDescendants())

            while true do
                local v426

                v425, v426 = v423(v424, v425)

                if v425 == nil then
                    break
                end
                if v426:IsA('Atmosphere') then
                    table.insert(u420, v426)

                    v426.Parent = nil
                end
            end

            local v428 = u26.DescendantAdded:Connect(function(p427)
                if p427:IsA('Atmosphere') then
                    table.insert(u420, p427)

                    p427.Parent = nil
                end
            end)

            table.insert(u420, v428)
        else
            if _FogEnd then
                u26.FogEnd = _FogEnd
                u26.FogStart = 0
            end

            local v429, v430, v431 = ipairs(u420)

            while true do
                local v432

                v431, v432 = v429(v430, v431)

                if v431 == nil then
                    break
                end
                if typeof(v432) ~= 'Instance' or not v432:IsA('Atmosphere') then
                    if typeof(v432) == 'RBXScriptConnection' then
                        v432:Disconnect()
                    end
                else
                    v432.Parent = u26
                end
            end

            u420 = {}
        end
    end,
}):AddKeyPicker('NoFog', {
    Default = '',
    SyncToggleState = true,
    Mode = 'Toggle',
    Text = 'No Fog Keybind',
    NoUI = false,
})

local u433 = nil

_Visuals:AddToggle('FullBright', {
    Text = 'FullBright',
    Default = false,
    Tooltip = 'Fullbright',
    Callback = function(p434)
        u30.fullbright = p434

        if u433 then
            u433:Disconnect()

            u433 = nil
        end
        if u30.fullbright then
            u433 = u20.RenderStepped:Connect(function()
                game.Lighting.Brightness = u30.brightness or 2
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
}):AddKeyPicker('Fullbright', {
    Default = '',
    SyncToggleState = true,
    Mode = 'Toggle',
    Text = 'FullBright Keybind',
    NoUI = false,
})
_Visuals:AddSlider('Brightness', {
    Text = 'Brightness',
    Default = 2,
    Min = 0,
    Max = 10,
    Rounding = 1,
    Compact = true,
    Callback = function(p435)
        u30.brightness = p435
    end,
})

FreecamConnection = {}

_Visuals:AddToggle('Freecam', {
    Text = 'Free Cam',
    Default = false,
    Tooltip = 'Free Cam',
    Callback = function(p436)
        u30.Freecam = p436

        local v437, v438, v439 = pairs(FreecamConnection)

        while true do
            local v440, v441 = v437(v438, v439)

            if v440 == nil then
                break
            end

            v439 = v440

            if v441 then
                v441:Disconnect()
            end
        end

        FreecamConnection = {}

        if u30.Freecam then
            local u442 = {}
            local u443 = false

            u28.CameraType = Enum.CameraType.Scriptable

            local function v451()
                if u443 then
                    local v444 = u23:GetMouseDelta()
                    local _CFrame3 = u28.CFrame
                    local v446 = _CFrame3:ToEulerAngles(Enum.RotationOrder.YZX)
                    local v447 = math.deg(v446) + v444.Y

                    if (v447 > 65 or v447 < -65) and ((v446 >= 0 or v444.Y >= 0) and (0 >= v446 or v444.Y <= 0)) then
                        v444 = Vector2.new(v444.X, 0)
                    end

                    local v448 = _CFrame3 * CFrame.Angles(-math.rad(v444.Y), 0, 0)
                    local v449 = CFrame.Angles(0, -math.rad(v444.X), 0) * (v448 - v448.Position) + v448.Position
                    local v450 = CFrame.lookAt(v449.Position, v449.Position + v449.LookVector)

                    if v444 ~= Vector2.new(0, 0) then
                        u28.CFrame = u28.CFrame:Lerp(v450, u30.FreeCamSens)
                    end

                    u23.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
                else
                    u23.MouseBehavior = Enum.MouseBehavior.Default
                end
                if u442['Enum.KeyCode.W'] then
                    u28.CFrame = u28.CFrame * CFrame.new(Vector3.new(0, 0, -u30.FreeCamSpeed))
                end
                if u442['Enum.KeyCode.A'] then
                    u28.CFrame = u28.CFrame * CFrame.new(Vector3.new(-u30.FreeCamSpeed, 0, 0))
                end
                if u442['Enum.KeyCode.S'] then
                    u28.CFrame = u28.CFrame * CFrame.new(Vector3.new(0, 0, u30.FreeCamSpeed))
                end
                if u442['Enum.KeyCode.D'] then
                    u28.CFrame = u28.CFrame * CFrame.new(Vector3.new(u30.FreeCamSpeed, 0, 0))
                end
            end

            table.insert(FreecamConnection, u20.RenderStepped:Connect(v451))

            local u452 = {
                'Enum.KeyCode.W',
                'Enum.KeyCode.A',
                'Enum.KeyCode.S',
                'Enum.KeyCode.D',
            }

            table.insert(FreecamConnection, u23.InputBegan:Connect(function(p453)
                local v454, v455, v456 = pairs(u452)

                while true do
                    local v457

                    v456, v457 = v454(v455, v456)

                    if v456 == nil then
                        break
                    end
                    if v457 == tostring(p453.KeyCode) then
                        u442[v457] = true
                    end
                end

                if p453.UserInputType == Enum.UserInputType.MouseButton2 then
                    u443 = true
                end
            end))
            table.insert(FreecamConnection, u23.InputEnded:Connect(function(p458)
                local v459, v460, v461 = pairs(u442)

                while true do
                    v461 = v459(v460, v461)

                    if v461 == nil then
                        break
                    end
                    if v461 == tostring(p458.KeyCode) then
                        u442[v461] = false
                    end
                end

                if p458.UserInputType == Enum.UserInputType.MouseButton2 then
                    u443 = false
                end
            end))
        else
            workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
        end
    end,
}):AddKeyPicker('FreeCam', {
    Default = '',
    SyncToggleState = true,
    Mode = 'Toggle',
    Text = 'Freecam Keybind',
    NoUI = false,
})
_Visuals:AddSlider('FreeCamSens', {
    Text = 'Free Cam Sensitivity',
    Default = 0.3,
    Min = 0,
    Max = 5,
    Rounding = 1,
    Compact = true,
    Callback = function(p462)
        u30.FreeCamSens = p462
    end,
})
_Visuals:AddSlider('FreeCamSpeed', {
    Text = 'Free Cam Speed',
    Default = 0.5,
    Min = 0,
    Max = 50,
    Rounding = 1,
    Compact = true,
    Callback = function(p463)
        u30.FreeCamSpeed = p463
    end,
})
_Visuals:AddToggle('FOVChanger', {
    Text = 'FOV Changer',
    Default = false,
    Tooltip = 'Fov Changer',
    Callback = function(p464)
        u30.fovchanger = p464

        if u30.fovchanger then
            u28.FieldOfView = u30.CameraFOV
        else
            u28.FieldOfView = 70
        end
    end,
})
_Visuals:AddSlider('FOV', {
    Text = 'Camera FOV',
    Default = 70,
    Min = 0,
    Max = 120,
    Rounding = 1,
    Compact = true,
    Callback = function(p465)
        if u30.fovchanger then
            u28.FieldOfView = p465
        end
    end,
})
_Visuals:AddInput('CompanionImage', {
    Default = '90829454950031',
    Numeric = true,
    Finished = false,
    Text = 'Companion Image ID',
    Tooltip = 'Retoggle to refresh',
    Placeholder = '',
    Callback = function(_) end,
})
_Visuals:AddToggle('Companion', {
    Text = 'Companion',
    Default = false,
    Tooltip = 'Companion',
    Callback = function(p466)
        u30.Companion = p466

        if u30.Companion then
            u33 = Instance.new('ScreenGui')
            u33.Name = 'StickerCompanionGui'
            u33.ResetOnSpawn = false
            u33.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            u33.Parent = u22:WaitForChild('PlayerGui')
            u32 = Instance.new('ImageLabel')
            u32.Name = 'StickerImage'
            u32.Size = UDim2.new(0, 300, 0, 300)
            u32.Position = UDim2.new(0.95, 0, 1, 0)
            u32.AnchorPoint = Vector2.new(1, 1)
            u32.BackgroundTransparency = 1
            u32.Image = 'rbxassetid://' .. _Options.CompanionImage.Value
            u32.ScaleType = Enum.ScaleType.Fit
            u32.ZIndex = 2
            u32.Parent = u33
        elseif u33 and u32 then
            u33:Destroy()
            u32:Destroy()

            u33 = nil
            u32 = nil
        end
    end,
})

local u467 = {
    'Wake up!!',
    "Don't leave me alone :(",
    'Wakey Wakey',
    'Hey! stop dazing off',
    'Please come back',
    "It's lonely without you",
}

u22.Idled:Connect(function()
    if #u467 ~= 0 then
        u39(u467[math.random(0, #u467)], 3)
    end
end)

local u468 = {
    'Imagine dying',
    'Skill Issue',
    'You suck ass',
    'Tips: Press Alt + F4',
    'Get good',
    'My grandma plays better than you',
}

u22.CharacterAdded:Connect(function(p469)
    p469:WaitForChild('Humanoid').Died:Connect(function()
        if #u468 ~= 0 then
            u39(u468[math.random(0, #u468)], 3)
        end
    end)
end)
_Visuals:AddToggle('StickerSpeechBubble', {
    Text = 'Random Stuff',
    Default = true,
    Tooltip = 'it says random bullshit',
    Callback = function(p470)
        u30.randomstuff = p470

        if u30.randomstuff then
            while u30.randomstuff and task.wait(math.random(10, 20)) do
                if #u31 == 0 then
                    return
                end

                u39(u31[math.random(0, #u31)], 3)
            end
        end
    end,
})

local u471 = nil
local u472 = {}

local function u481(p473)
    if p473 then
        u471 = u20.Heartbeat:Connect(function()
            if u22.Character and u22.Character:FindFirstChild('HumanoidRootPart') then
                local v474 = u21
                local v475, v476, v477 = ipairs(v474:GetPlayers())

                while true do
                    local v478

                    v477, v478 = v475(v476, v477)

                    if v477 == nil then
                        break
                    end
                    if v478 ~= u22 then
                        local _Character11 = v478.Character

                        if _Character11 then
                            _Character11 = v478.Character:FindFirstChild('HumanoidRootPart')
                        end
                        if _Character11 then
                            local _Magnitude3 = (u22.Character.HumanoidRootPart.Position - _Character11.Position).Magnitude

                            if _Magnitude3 >= _Options.NearbyPlayerNotifierDistance.Value or u472[_Character11] then
                                if _Options.NearbyPlayerNotifierDistance.Value < _Magnitude3 and u472[_Character11] then
                                    u472[_Character11] = nil

                                    u2:Notify(string.format('%s is no longer nearby [%d]', v478.Name, _Magnitude3), 10)
                                end
                            else
                                u472[_Character11] = true

                                u2:Notify(string.format('%s is nearby [%d]', v478.Name, _Magnitude3), 10)
                            end
                        end
                    end
                end
            end
        end)
    elseif u471 then
        u471:Disconnect()

        u471 = nil
    end
end

_Misc:AddToggle('NearbyPlayersNotifier', {
    Text = 'Nearby Players Notifier',
    Default = false,
    Tooltip = 'Notifies nearby Players',
    Callback = function(p482)
        u481(p482)
    end,
})
_Misc:AddSlider('NearbyPlayerNotifierDistance', {
    Text = 'Nearby Player Notifier Distance',
    Default = 500,
    Min = 0,
    Max = 10000,
    Rounding = 0,
    Callback = function(_) end,
})

local u483 = nil

_Misc:AddToggle('AntiAFK', {
    Text = 'Anti AFK',
    Default = false,
    Tooltip = 'Anti AFK',
    Callback = function(p484)
        u30.antiafk = p484

        if u30.antiafk then
            if u483 then
                u483:Disconnect()

                u483 = nil
            end

            u483 = u22.Idled:Connect(function()
                u25:SendMouseButtonEvent(0, 0, 0, true, game, 0)
                task.wait()
                u25:SendMouseButtonEvent(0, 0, 0, false, game, 0)
            end)
        end
    end,
})
_Misc:AddButton({
    Text = 'Serverhop',
    Func = function()
        u63()
    end,
})
_Misc:AddInput('MinPlayers', {
    Default = '',
    Numeric = true,
    Finished = false,
    Text = 'Minimum Players',
    Tooltip = 'Minimum Players to serverhop to',
    Placeholder = '',
    Callback = function(_) end,
})
_Misc:AddButton({
    Text = 'Serverhop (Min Players)',
    Func = function()
        u74(tonumber(_Options.MinPlayers.Value))
    end,
})
_Misc:AddButton({
    Text = 'Rejoin',
    Func = function()
        u29:TeleportToPlaceInstance(game.PlaceId, game.JobId, u21.LocalPlayer)
    end,
})
_Misc:AddInput('JobID', {
    Default = '',
    Numeric = false,
    Finished = false,
    Text = 'JobID',
    Tooltip = 'Job ID',
    Placeholder = '',
    Callback = function(_) end,
})
_Misc:AddButton({
    Text = 'Join Server',
    Func = function()
        u29:TeleportToPlaceInstance(game.PlaceId, _Options.JobID.Value, u21.LocalPlayer)
    end,
    Tooltip = 'Join Server, Add the JobId on the textbox',
})
_Misc:AddButton({
    Text = 'Copy Server JobId',
    Func = function()
        setclipboard(game.JobId)
        u42(game.JobId .. ' Copied!', 10)
    end,
    Tooltip = 'Copy the server JobId to your clipboard',
})
_Misc:AddToggle('FPSUnlockers', {
    Text = 'FPS Unlocker',
    Default = false,
    Tooltip = 'FPS Unlocker',
    Callback = function(p485)
        u30.fpsunlocker = p485

        if not u30.fpsunlocker then
            setfpscap(120)
        end
    end,
})
_Misc:AddInput('FPS', {
    Default = 120,
    Numeric = true,
    Finished = true,
    Text = 'FPS',
    Tooltip = 'FPS',
    Placeholder = '',
    Callback = function(p486)
        if u30.fpsunlocker then
            setfpscap(tonumber(p486))
        end
    end,
})
_Misc:AddButton({
    Text = 'FPS Boost',
    Func = function()
        local v491, v492 = pcall(function()
            local v487 = next
            local v488, v489 = game:GetDescendants()

            while true do
                local v490

                v489, v490 = v487(v488, v489)

                if v489 == nil then
                    break
                end
                if v490:IsA('Part') or (v490:IsA('Union') or v490:IsA('BasePart')) then
                    v490.Material = Enum.Material.SmoothPlastic
                end
                if v490:IsA('ParticleEmitter') or (v490:IsA('Smoke') or (v490:IsA('Explosion') or (v490:IsA('Sparkles') or v490:IsA('Fire')))) then
                    v490.Enabled = false
                end
                if v490:IsA('BloomEffect') or (v490:IsA('BlurEffect') or (v490:IsA('DepthOfFieldEffect') or v490:IsA('SunRaysEffect'))) then
                    v490.Enabled = false
                end
                if v490:IsA('Decal') or v490:IsA('Texture') then
                    v490.Texture = ''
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

        if not v491 then
            warn('An error occurred: ' .. v492)
        end
    end,
    Tooltip = 'Removes every textures',
})
_Settings:AddDropdown('TweenMode', {
    Values = {
        'Normal',
        'Safe',
    },
    Default = 1,
    Multi = false,
    Text = 'Tween Mode',
    Tooltip = 'Tween Mode',
    Callback = function(_) end,
})
_Settings:AddSlider('TweenSpeed', {
    Text = 'Tween Speed',
    Default = 100,
    Min = 0,
    Max = 700,
    Rounding = 0,
    Compact = true,
    Callback = function(_) end,
})
_Settings:AddSlider('SafeModeHeight', {
    Text = 'Safe Mode Height',
    Default = 1000,
    Min = 0,
    Max = 100000,
    Rounding = 0,
    Compact = true,
    Callback = function(_) end,
})
_Settings:AddDropdown('FlyMode', {
    Values = {
        'MoveDirection',
        'Camera LookVector',
    },
    Default = 2,
    Multi = false,
    Text = 'Fly Mode',
    Tooltip = 'Fly Mode',
    Callback = function(_) end,
})
_Main:AddButton('Open Console', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/0xCiel/scripts/refs/heads/main/console.lua', true))()
end)
_Main:AddButton('Infinite Yield', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/edgeiy/infiniteyield/master/source'))()
end)
_Main:AddButton('Dex Explorer', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/infyiff/backup/main/dex.lua'))()
end)
_Main:AddButton('Remote Spy', function()
    if _Options.RemoteSpyVersion.Value ~= 'SimpleSpy' then
        if _Options.RemoteSpyVersion.Value == 'OctoSpy' then
            loadstring(game:HttpGet('https://raw.githubusercontent.com/InfernusScripts/Octo-Spy/refs/heads/main/Main.lua', true))()
        end
    else
        loadstring(game:HttpGet('https://github.com/exxtremestuffs/SimpleSpySource/raw/master/SimpleSpy.lua'))()
    end
end)
_Main:AddDropdown('RemoteSpyVersion', {
    Values = {
        'SimpleSpy',
        'OctoSpy',
    },
    Default = 1,
    Multi = false,
    Text = 'Remote Spy Version',
    Tooltip = 'Remote Spy Version',
    Callback = function(_) end,
})

local u493 = nil
local u494 = 'Zenless_Zone_Zero'
local u495 = 1
local u496 = true

local function u497()
    if u496 then
        return u494 .. ' rating:safe'
    else
        return u494
    end
end
local function v505()
    local v498 = u497()
    local v499 = u27
    local _httpsdanboorudonmaiuspostsjsontagsslimit1 = string.format('https://danbooru.donmai.us/posts.json?tags=%s&limit=1', v499:UrlEncode(v498))
    local v502, v503 = pcall(function()
        local v501 = {
            Url = _httpsdanboorudonmaiuspostsjsontagsslimit1,
            Method = 'GET',
        }

        return request(v501)
    end)

    if v502 and (v503 and v503.StatusCode == 200) then
        local v504 = tonumber(v503.Headers['X-Total-Count']) or 1000

        return math.max(1, math.ceil(v504 / u495))
    else
        warn('Failed to get max page')

        return 1000
    end
end
local function u516(p506)
    local v507 = u497()
    local v508 = math.random(1, p506)
    local v509 = u27
    local _httpsdanboorudonmaiuspostsjsontagsspagedlimitd = string.format('https://danbooru.donmai.us/posts.json?tags=%s&page=%d&limit=%d', v509:UrlEncode(v507), v508, u495)
    local v512, u513 = pcall(function()
        local v511 = {
            Url = _httpsdanboorudonmaiuspostsjsontagsspagedlimitd,
            Method = 'GET',
        }

        return request(v511)
    end)

    if not v512 or (not u513 or u513.StatusCode ~= 200) then
        return nil
    end

    local v514, v515 = pcall(function()
        return u27:JSONDecode(u513.Body)
    end)

    return v514 and (v515 and (#v515 ~= 0 and v515[1].file_url)) and {
        url = v515[1].file_url,
        width = v515[1].image_width,
        height = v515[1].image_height,
    } or nil
end
local function u517()
    if u493 then
        pcall(function()
            u493.Visible = false
            u493.Data = nil

            u493:Remove()
        end)

        u493 = nil
    end
end
local function u528(p518)
    u517()

    local _ViewportSize = u28.ViewportSize
    local v520 = math.min(_ViewportSize.X / p518.width, _ViewportSize.Y / p518.height)
    local v521 = p518.width * v520
    local v522 = p518.height * v520
    local v523 = (_ViewportSize.X - v521) / 2
    local v524 = (_ViewportSize.Y - v522) / 2
    local v525, v526 = pcall(function()
        return game:HttpGet(p518.url)
    end)

    if v525 then
        local _Image = Drawing.new('Image')

        _Image.Data = v526
        _Image.Size = Vector2.new(v521, v522)
        _Image.Position = Vector2.new(v523, v524)
        _Image.Visible = true
        u493 = _Image
    end
end

local u529 = v505()

local function u531()
    local v530 = u516(u529)

    if v530 then
        u528(v530)
    else
        u42('failed image')
    end
end

_Sus:AddLabel('this uses danbooru, pls add keybind to remove image cuz some images cover your whole screen, empty the tags if u want pure random', true)
_Sus:AddInput('Tags', {
    Default = u494,
    Numeric = false,
    Finished = false,
    Text = 'Tags',
    Tooltip = 'put underscore intead of space',
    Placeholder = '',
    Callback = function(p532)
        u494 = p532
    end,
})
_Sus:AddToggle('SFWMode', {
    Text = 'SFW Only',
    Default = true,
    Callback = function(p533)
        u496 = p533
    end,
})
_Sus:AddButton('Generate Random Image', function()
    u531()
end)
_Sus:AddButton('Remove Image', function()
    u517()
end)
_Sus:AddLabel('Remove Image Keybind'):AddKeyPicker('Remove Image', {
    Default = '',
    SyncToggleState = false,
    Mode = 'Toggle',
    Text = 'Remove Image Keybind',
    NoUI = true,
    Callback = function()
        u517()
    end,
})

local _Menu = v7['UI Settings']:AddLeftGroupbox('Menu')

_Menu:AddButton('Unload', function()
    u2:Unload()
end)
_Menu:AddLabel('Menu bind'):AddKeyPicker('MenuKeybind', {
    Default = 'End',
    NoUI = true,
    Text = 'Menu keybind',
})

u2.ToggleKeybind = _Options.MenuKeybind

_Menu:AddToggle('KeybindPanel', {
    Text = 'Keybinds Menu',
    Default = true,
    Callback = function(p535)
        u2.KeybindFrame.Visible = p535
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
u2:OnUnload(function()
    print('Unloaded!')

    u2.Unloaded = true
end)
u2:Notify('Fully Loaded!', 5)
