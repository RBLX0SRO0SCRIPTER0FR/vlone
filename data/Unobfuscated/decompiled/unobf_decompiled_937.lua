
local v1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))():CreateWindow({
    Name = 'Night Slayer Hub',
    Icon = 'skull',
    LoadingTitle = 'Night Slayer Hub',
    LoadingSubtitle = 'by babyrosts',
    ShowText = 'Senpai Hub',
    Theme = 'Midnight',
    ToggleUIKeybind = 'K',
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
        Enabled = true,
        FolderName = ud,
        FileName = 'Night Slayer Hub',
    },
    Discord = {
        Enabled = false,
        Invite = 'noinvitelink',
        RememberJoins = true,
    },
    KeySystem = true,
    KeySettings = {
        Title = 'Night Slayer Hub',
        Subtitle = 'Key System',
        Note = 'https://discord.gg/TnEvytWux',
        FileName = 'Key',
        SaveKey = true,
        GrabKeyFromSite = false,
        Key = {
            '5678',
        },
    },
})
local _Misc = v1:CreateTab('Misc', 4483362458)
local _Local = v1:CreateTab('Local', 4483362458)
local _Esp = v1:CreateTab('Esp', 4483362458)
local _Dummy = v1:CreateTab('Dummy', 4483362458)
local _Tech = v1:CreateTab('Tech', 4483362458)
local _Auto = v1:CreateTab('Auto', 4483362458)
local _Server = v1:CreateTab('Server', 4483362458)
local _AutoBlock = v1:CreateTab('Auto Block', 4483362458)
local _Admin = v1:CreateTab('Admin', 4483362458)

_Misc:CreateButton({
    Name = 'M1 Reach',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Kietba/Kietba/refs/heads/main/M1%20Reach%20Rework'))()
    end,
})
_Misc:CreateButton({
    Name = 'Aimbot',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Kietba/Kietba/refs/heads/main/Aimlock%20By%20YQANTG'))()
    end,
})
_Misc:CreateButton({
    Name = 'FaceLock',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Kietba/Kietba/refs/heads/Tsb/FACELOCK'))()
    end,
})
_Misc:CreateButton({
    Name = 'Block Aimlock',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Kietba/Kietba/refs/heads/main/Block%20Aimlock'))()
    end,
})
_Misc:CreateButton({
    Name = 'Orbit',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Kietba/Kietba/refs/heads/main/Orbit%20by%20YQANTG'))()
    end,
})
_Misc:CreateButton({
    Name = 'Fake Dash ( Q )',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Kietba/Kietba/refs/heads/main/Fake%20Dash%20Q'))()
    end,
})
_Misc:CreateButton({
    Name = 'No Slide Dash EndLag',
    Callback = function()
        loadstring(game:HttpGet('https://Slaphello/No-endlag-side-dash/refs/heads/main/No%20endlag%20side%20dash'))()
    end,
})
_Misc:CreateButton({
    Name = 'Keyboard',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/AZYsGithub/Delta-Scripts/refs/heads/main/MobileKeyboard.txt'))()
    end,
})

local _LocalPlayer = game.Players.LocalPlayer
local u12 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local v13 = u12
local u14 = u12.WaitForChild(v13, 'Humanoid')
local u15 = false
local u16 = nil
local u17 = {}
local u18 = 0
local u19 = nil

local function u32()
    local _Animation = Instance.new('Animation')

    _Animation.AnimationId = 'rbxassetid://114586157428274'

    u14:LoadAnimation(_Animation):Play()

    u16 = Instance.new('Highlight')
    u16.Adornee = u12
    u16.FillTransparency = 1
    u16.OutlineTransparency = 0
    u16.OutlineColor = Color3.fromRGB(255, 0, 255)
    u16.Parent = u12

    local v21, v22, v23 = pairs({
        'UpperTorso',
        'LowerTorso',
        'HumanoidRootPart',
    })

    while true do
        local v24

        v23, v24 = v21(v22, v23)

        if v23 == nil then
            break
        end

        local v25 = u12:FindFirstChild(v24)

        if v25 then
            local _Attachment = Instance.new('Attachment', v25)
            local _ParticleEmitter = Instance.new('ParticleEmitter', _Attachment)

            _ParticleEmitter.Name = 'DarkAura'
            _ParticleEmitter.Rate = 30
            _ParticleEmitter.Lifetime = NumberRange.new(1.2, 2)
            _ParticleEmitter.Speed = NumberRange.new(2, 5)
            _ParticleEmitter.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 3),
                NumberSequenceKeypoint.new(1, 0),
            })
            _ParticleEmitter.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.1),
                NumberSequenceKeypoint.new(1, 1),
            })
            _ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(15, 15, 15))
            _ParticleEmitter.Rotation = NumberRange.new(0, 360)
            _ParticleEmitter.RotSpeed = NumberRange.new(-90, 90)
            _ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
            _ParticleEmitter.ZOffset = -1

            table.insert(u17, _ParticleEmitter)
        end
    end

    u19 = game:GetService('RunService').RenderStepped:Connect(function(p28)
        if u15 and u16 then
            u18 = u18 + p28 * 0.25

            local v29 = math.sin(u18) * 127 + 128
            local v30 = math.sin(u18 + 2) * 127 + 128
            local v31 = math.sin(u18 + 4) * 127 + 128

            u16.OutlineColor = Color3.fromRGB(v29, v30, v31)
        end
    end)
end
local function u37()
    if u16 then
        u16:Destroy()

        u16 = nil
    end

    local v33, v34, v35 = pairs(u17)

    while true do
        local v36

        v35, v36 = v33(v34, v35)

        if v35 == nil then
            break
        end
        if v36 then
            v36:Destroy()
        end
    end

    u17 = {}

    if u19 then
        u19:Disconnect()

        u19 = nil
    end
end

_Local:CreateToggle({
    Name = 'Aura ( Client )',
    CurrentValue = false,
    Flag = 'AuraToggle',
    Callback = function(p38)
        u15 = p38

        if p38 then
            u32()
        else
            u37()
        end
    end,
})

local u39 = false
local u40 = 'rbxassetid://10470389827'
local u41 = nil
local u42 = nil

local function u48(p43)
    local v44, v45, v46 = ipairs(p43:GetPlayingAnimationTracks())

    while true do
        local v47

        v46, v47 = v44(v45, v46)

        if v46 == nil then
            break
        end
        if v47.Animation and v47.Animation.AnimationId == u40 then
            v47:Stop()
            v47:Destroy()
        end
    end
end
local function u51()
    local _Humanoid = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('Humanoid')

    u42 = task.spawn(function()
        while u39 and (_Humanoid and _Humanoid.Parent) do
            u48(_Humanoid)
            task.wait(0.05)
        end
    end)
    u41 = _Humanoid.AnimationPlayed:Connect(function(p50)
        if p50.Animation and p50.Animation.AnimationId == u40 then
            p50:Stop()
            p50:Destroy()
        end
    end)
end
local function u52()
    if u41 then
        u41:Disconnect()

        u41 = nil
    end
    if u42 then
        task.cancel(u42)

        u42 = nil
    end
end

_Local:CreateToggle({
    Name = 'Invisible Block',
    CurrentValue = false,
    Flag = 'InvisibleBlockToggle',
    Callback = function(p53)
        u39 = p53

        if p53 then
            u51()
            _LocalPlayer.CharacterAdded:Connect(function()
                if u39 then
                    task.wait(1)
                    u51()
                end
            end)
        else
            u52()
        end
    end,
})

local function u56()
    _G.StunBypass = game:GetService('RunService').RenderStepped:Connect(function()
        local _Character = game.Players.LocalPlayer.Character

        if _Character then
            if _Character:FindFirstChild('Stunned') then
                _Character.Stunned:Destroy()
            end

            local _Humanoid2 = _Character:FindFirstChild('Humanoid')

            if _Humanoid2 then
                _Humanoid2.PlatformStand = false

                if _Humanoid2.WalkSpeed == 0 then
                    _Humanoid2.WalkSpeed = 16
                end
            end
        end
    end)
end
local function u57()
    if _G.StunBypass then
        _G.StunBypass:Disconnect()

        _G.StunBypass = nil
    end
end

_Local:CreateToggle({
    Name = 'No Stun',
    CurrentValue = false,
    Flag = 'NoStunToggle',
    Callback = function(p58)
        if p58 then
            u56()
        else
            u57()
        end
    end,
})

local function u61()
    _G.NoSlowLoop = game:GetService('RunService').RenderStepped:Connect(function()
        local _Character2 = game.Players.LocalPlayer.Character
        local v60 = _Character2 and _Character2:FindFirstChild('Humanoid')

        if v60 then
            if v60.WalkSpeed < 20 then
                v60.WalkSpeed = 20
            end

            v60.PlatformStand = false
        end
    end)
end
local function u62()
    if _G.NoSlowLoop then
        _G.NoSlowLoop:Disconnect()

        _G.NoSlowLoop = nil
    end
end

_Local:CreateToggle({
    Name = 'No Slowed',
    CurrentValue = false,
    Flag = 'NoSlowedToggle',
    Callback = function(p63)
        if p63 then
            u61()
        else
            u62()
        end
    end,
})

local u64 = false
local u65 = {}
local u66 = {}

local function u71(p67)
    if p67 ~= _LocalPlayer then
        if u66[p67] then
            return
        else
            local _Head = p67:FindFirstChild('Head')

            if _Head then
                local _BillboardGui = Instance.new('BillboardGui')

                _BillboardGui.Name = 'NameESP'
                _BillboardGui.Size = UDim2.new(0, 100, 0, 20)
                _BillboardGui.StudsOffset = Vector3.new(0, 2.2, 0)
                _BillboardGui.AlwaysOnTop = true
                _BillboardGui.Adornee = _Head
                _BillboardGui.Parent = _Head

                local _TextLabel = Instance.new('TextLabel')

                _TextLabel.Size = UDim2.new(1, 0, 1, 0)
                _TextLabel.BackgroundTransparency = 1
                _TextLabel.Text = p67.Name
                _TextLabel.TextColor3 = Color3.fromRGB(100, 255, 255)
                _TextLabel.TextStrokeTransparency = 0.4
                _TextLabel.TextScaled = true
                _TextLabel.Font = Enum.Font.GothamBold
                _TextLabel.Parent = _BillboardGui
                u66[p67] = _BillboardGui
            end
        end
    else
        return
    end
end
local function u83()
    local v72, v73, v74 = ipairs(game.Players:GetPlayers())

    while true do
        local v75

        v74, v75 = v72(v73, v74)

        if v74 == nil then
            break
        end
        if v75.Character then
            u71(v75.Character)
        end
    end

    table.insert(u65, game.Players.PlayerAdded:Connect(function(p76)
        p76.CharacterAdded:Connect(function(p77)
            repeat
                task.wait()
            until p77:FindFirstChild('Head')

            u71(p77)
        end)
    end))

    local v78, v79, v80 = ipairs(game.Players:GetPlayers())

    while true do
        local v81

        v80, v81 = v78(v79, v80)

        if v80 == nil then
            break
        end
        if v81 ~= _LocalPlayer then
            table.insert(u65, v81.CharacterAdded:Connect(function(p82)
                repeat
                    task.wait()
                until p82:FindFirstChild('Head')

                u71(p82)
            end))
        end
    end
end
local function u92()
    local v84, v85, v86 = pairs(u66)

    while true do
        local v87

        v86, v87 = v84(v85, v86)

        if v86 == nil then
            break
        end
        if v87 then
            v87:Destroy()
        end
    end

    u66 = {}

    local v88, v89, v90 = ipairs(u65)

    while true do
        local v91

        v90, v91 = v88(v89, v90)

        if v90 == nil then
            break
        end
        if v91 then
            v91:Disconnect()
        end
    end

    u65 = {}
end

_Esp:CreateToggle({
    Name = 'ESP Name',
    CurrentValue = false,
    Flag = 'ESPNameToggle',
    Callback = function(p93)
        u64 = p93

        if p93 then
            u83()
        else
            u92()
        end
    end,
})

local u94 = false
local u95 = {}
local u96 = {}

local function u100(p97, p98)
    if p98 ~= _LocalPlayer then
        if not u96[p98] then
            local _Highlight = Instance.new('Highlight')

            _Highlight.Name = 'PlayerHighlight'
            _Highlight.Adornee = p97
            _Highlight.FillTransparency = 1
            _Highlight.OutlineTransparency = 0
            _Highlight.OutlineColor = Color3.fromRGB(255, 0, 0)
            _Highlight.Parent = p97
            u96[p98] = _Highlight
        end
    else
        return
    end
end
local function u112()
    local v101, v102, v103 = ipairs(game.Players:GetPlayers())

    while true do
        local v104

        v103, v104 = v101(v102, v103)

        if v103 == nil then
            break
        end
        if v104.Character then
            u100(v104.Character, v104)
        end
    end

    table.insert(u95, game.Players.PlayerAdded:Connect(function(p105)
        table.insert(u95, p105.CharacterAdded:Connect(function(p106)
            repeat
                task.wait()
            until p106:FindFirstChild('HumanoidRootPart')

            u100(p106, p105)
        end))
    end))

    local v107, v108, v109 = ipairs(game.Players:GetPlayers())

    while true do
        local u110

        v109, u110 = v107(v108, v109)

        if v109 == nil then
            break
        end
        if u110 ~= _LocalPlayer then
            table.insert(u95, u110.CharacterAdded:Connect(function(p111)
                repeat
                    task.wait()
                until p111:FindFirstChild('HumanoidRootPart')

                u100(p111, u110)
            end))
        end
    end
end
local function u121()
    local v113, v114, v115 = pairs(u96)

    while true do
        local v116

        v115, v116 = v113(v114, v115)

        if v115 == nil then
            break
        end
        if v116 then
            v116:Destroy()
        end
    end

    u96 = {}

    local v117, v118, v119 = ipairs(u95)

    while true do
        local v120

        v119, v120 = v117(v118, v119)

        if v119 == nil then
            break
        end
        if v120 then
            v120:Disconnect()
        end
    end

    u95 = {}
end

_Esp:CreateToggle({
    Name = 'Highlight',
    CurrentValue = false,
    Flag = 'HighlightToggle',
    Callback = function(p122)
        u94 = p122

        if p122 then
            u112()
        else
            u121()
        end
    end,
})

local u123 = false
local u124 = {}
local u125 = {}

local function u129(p126)
    if p126 ~= _LocalPlayer then
        if u124[p126] then
            return
        elseif p126.Character then
            local _HumanoidRootPart = p126.Character:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart then
                local _BoxHandleAdornment = Instance.new('BoxHandleAdornment')

                _BoxHandleAdornment.Name = 'PurpleBox'
                _BoxHandleAdornment.Adornee = _HumanoidRootPart
                _BoxHandleAdornment.AlwaysOnTop = true
                _BoxHandleAdornment.ZIndex = 5
                _BoxHandleAdornment.Size = Vector3.new(2, 2, 1)
                _BoxHandleAdornment.Color3 = Color3.fromRGB(170, 0, 255)
                _BoxHandleAdornment.Transparency = 0.3
                _BoxHandleAdornment.Parent = _HumanoidRootPart
                u124[p126] = _BoxHandleAdornment
            end
        else
            return
        end
    else
        return
    end
end
local function u141()
    local v130, v131, v132 = pairs(game.Players:GetPlayers())

    while true do
        local v133

        v132, v133 = v130(v131, v132)

        if v132 == nil then
            break
        end
        if v133.Character then
            u129(v133)
        end
    end

    table.insert(u125, game.Players.PlayerAdded:Connect(function(p134)
        table.insert(u125, p134.CharacterAdded:Connect(function(p135)
            repeat
                task.wait()
            until p135:FindFirstChild('HumanoidRootPart')

            u129(p134)
        end))
    end))

    local v136, v137, v138 = ipairs(game.Players:GetPlayers())

    while true do
        local u139

        v138, u139 = v136(v137, v138)

        if v138 == nil then
            break
        end
        if u139 ~= _LocalPlayer then
            table.insert(u125, u139.CharacterAdded:Connect(function(p140)
                repeat
                    task.wait()
                until p140:FindFirstChild('HumanoidRootPart')

                u129(u139)
            end))
        end
    end
end
local function u150()
    local v142, v143, v144 = pairs(u124)

    while true do
        local v145

        v144, v145 = v142(v143, v144)

        if v144 == nil then
            break
        end
        if v145 then
            v145:Destroy()
        end
    end

    u124 = {}

    local v146, v147, v148 = ipairs(u125)

    while true do
        local v149

        v148, v149 = v146(v147, v148)

        if v148 == nil then
            break
        end
        if v149 then
            v149:Disconnect()
        end
    end

    u125 = {}
end

_Esp:CreateToggle({
    Name = 'Show HRP',
    CurrentValue = false,
    Flag = 'ShowHRPToggle',
    Callback = function(p151)
        u123 = p151

        if p151 then
            u141()
        else
            u150()
        end
    end,
})

local u152 = nil
local u153 = nil

local function u155()
    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Name = 'PlayerCountGui'
    _ScreenGui.ResetOnSpawn = false
    _ScreenGui.IgnoreGuiInset = true
    _ScreenGui.Parent = _LocalPlayer:WaitForChild('PlayerGui')
    u153 = Instance.new('TextLabel')
    u153.Size = UDim2.new(0, 220, 0, 50)
    u153.Position = UDim2.new(0.5, -100, 0, 50)
    u153.BackgroundTransparency = 1
    u153.TextColor3 = Color3.new(1, 1, 1)
    u153.TextStrokeTransparency = 0.2
    u153.TextStrokeColor3 = Color3.new(0, 0, 0)
    u153.TextScaled = true
    u153.Font = Enum.Font.GothamBlack
    u153.TextTransparency = 1
    u153.Text = 'Players: ' .. #game.Players:GetPlayers()
    u153.Parent = _ScreenGui

    TweenService:Create(u153, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()

    u152 = RunService.RenderStepped:Connect(function()
        if u153 then
            u153.Text = 'Players: ' .. #game.Players:GetPlayers()
        end
    end)
end
local function u157()
    if u152 then
        u152:Disconnect()

        u152 = nil
    end
    if u153 then
        u153:Destroy()

        u153 = nil
    end

    local _PlayerCountGui = _LocalPlayer:FindFirstChild('PlayerGui'):FindFirstChild('PlayerCountGui')

    if _PlayerCountGui then
        _PlayerCountGui:Destroy()
    end
end

_Esp:CreateToggle({
    Name = 'Show Count',
    CurrentValue = false,
    Flag = 'ShowCountToggle',
    Callback = function(p158)
        if p158 then
            u155()
        else
            u157()
        end
    end,
})

local u159 = {}
local u160 = {}
local u161 = false

local function u164(p162)
    if not u159[p162] then
        local _Highlight2 = Instance.new('Highlight')

        _Highlight2.Adornee = p162
        _Highlight2.FillTransparency = 1
        _Highlight2.OutlineTransparency = 0
        _Highlight2.OutlineColor = Color3.fromRGB(170, 0, 255)
        _Highlight2.Parent = p162
        u159[p162] = _Highlight2
    end
end
local function u171()
    local _Live = workspace:FindFirstChild('Live')

    if _Live then
        local v166, v167, v168 = pairs(_Live:GetChildren())

        while true do
            local v169

            v168, v169 = v166(v167, v168)

            if v168 == nil then
                break
            end
            if v169:IsA('Model') and v169.Name == 'Weakest Dummy' then
                u164(v169)
            end
        end

        table.insert(u160, _Live.ChildAdded:Connect(function(p170)
            if p170:IsA('Model') and p170.Name == 'Weakest Dummy' then
                task.wait(0.2)
                u164(p170)
            end
        end))
    end
end
local function u180()
    local v172, v173, v174 = pairs(u159)

    while true do
        local v175

        v174, v175 = v172(v173, v174)

        if v174 == nil then
            break
        end
        if v175 then
            v175:Destroy()
        end
    end

    u159 = {}

    local v176, v177, v178 = pairs(u160)

    while true do
        local v179

        v178, v179 = v176(v177, v178)

        if v178 == nil then
            break
        end
        if v179 then
            v179:Disconnect()
        end
    end

    u160 = {}
end

_Dummy:CreateToggle({
    Name = 'Highlight',
    CurrentValue = false,
    Flag = 'DummyHighlightToggle',
    Callback = function(p181)
        u161 = p181

        if p181 then
            u171()
        else
            u180()
        end
    end,
})

local u182 = {}
local u183 = {}
local u184 = false

local function u189(p185)
    if u182[p185] then
        return
    else
        local _HumanoidRootPart2 = p185:FindFirstChild('HumanoidRootPart')

        if _HumanoidRootPart2 then
            local _BillboardGui2 = Instance.new('BillboardGui')

            _BillboardGui2.Name = 'NameTag'
            _BillboardGui2.Size = UDim2.new(0, 100, 0, 25)
            _BillboardGui2.Adornee = _HumanoidRootPart2
            _BillboardGui2.AlwaysOnTop = true
            _BillboardGui2.StudsOffset = Vector3.new(0, 3.5, 0)
            _BillboardGui2.Parent = p185

            local _TextLabel2 = Instance.new('TextLabel')

            _TextLabel2.Size = UDim2.new(1, 0, 1, 0)
            _TextLabel2.BackgroundTransparency = 1
            _TextLabel2.Text = p185.Name
            _TextLabel2.TextColor3 = Color3.fromRGB(255, 200, 0)
            _TextLabel2.TextStrokeTransparency = 0.2
            _TextLabel2.TextScaled = true
            _TextLabel2.Font = Enum.Font.GothamBold
            _TextLabel2.Parent = _BillboardGui2
            u182[p185] = _BillboardGui2
        end
    end
end
local function u196()
    local _Live2 = workspace:FindFirstChild('Live')

    if _Live2 then
        local v191, v192, v193 = pairs(_Live2:GetChildren())

        while true do
            local v194

            v193, v194 = v191(v192, v193)

            if v193 == nil then
                break
            end
            if v194:IsA('Model') and v194.Name == 'Weakest Dummy' then
                u189(v194)
            end
        end

        table.insert(u183, _Live2.ChildAdded:Connect(function(p195)
            if p195:IsA('Model') and p195.Name == 'Weakest Dummy' then
                task.wait(0.2)
                u189(p195)
            end
        end))
    end
end
local function u205()
    local v197, v198, v199 = pairs(u182)

    while true do
        local v200

        v199, v200 = v197(v198, v199)

        if v199 == nil then
            break
        end
        if v200 then
            v200:Destroy()
        end
    end

    u182 = {}

    local v201, v202, v203 = ipairs(u183)

    while true do
        local v204

        v203, v204 = v201(v202, v203)

        if v203 == nil then
            break
        end
        if v204 then
            v204:Disconnect()
        end
    end

    u183 = {}
end

_Dummy:CreateToggle({
    Name = 'Show Name',
    CurrentValue = false,
    Flag = 'ShowNameToggle',
    Callback = function(p206)
        u184 = p206

        if p206 then
            u196()
        else
            u205()
        end
    end,
})

local u207 = nil
local u208 = false
local u209 = 5
local u210 = 2
local u211 = 0

local function u222()
    local _Live3 = workspace:FindFirstChild('Live')

    if not _Live3 then
        return nil
    end

    local _Character3 = _LocalPlayer.Character

    if not (_Character3 and _Character3:FindFirstChild('HumanoidRootPart')) then
        return nil
    end

    local _Position = _Character3.HumanoidRootPart.Position
    local _huge = math.huge
    local v216, v217, v218 = pairs(_Live3:GetChildren())
    local v219 = nil

    while true do
        local v220

        v218, v220 = v216(v217, v218)

        if v218 == nil then
            break
        end
        if v220:IsA('Model') and (v220.Name == 'Weakest Dummy' and v220:FindFirstChild('HumanoidRootPart')) then
            local _Magnitude = (v220.HumanoidRootPart.Position - _Position).Magnitude

            if _Magnitude < _huge then
                v219 = v220
                _huge = _Magnitude
            end
        end
    end

    return v219
end
local function u230()
    u211 = 0
    u207 = game:GetService('RunService').RenderStepped:Connect(function(p223)
        local _Character4 = _LocalPlayer.Character

        if _Character4 and _Character4:FindFirstChild('HumanoidRootPart') then
            local _HumanoidRootPart3 = _Character4.HumanoidRootPart
            local v226 = u222()

            if v226 and v226:FindFirstChild('HumanoidRootPart') then
                local _Position2 = v226.HumanoidRootPart.Position

                u211 = u211 + p223 * u210

                local v228 = _Position2 + Vector3.new(math.cos(u211) * u209, 0, math.sin(u211) * u209)
                local v229 = _HumanoidRootPart3.CFrame - _HumanoidRootPart3.Position

                _HumanoidRootPart3.CFrame = CFrame.new(v228) * v229
            end
        else
            return
        end
    end)
end
local function u231()
    if u207 then
        u207:Disconnect()

        u207 = nil
    end
end

_Dummy:CreateToggle({
    Name = 'Orbit',
    CurrentValue = false,
    Flag = 'OrbitToggle',
    Callback = function(p232)
        u208 = p232

        if p232 then
            u230()
        else
            u231()
        end
    end,
})
_Dummy:CreateButton({
    Name = 'Tween',
    Callback = function()
        local _Character5 = _LocalPlayer.Character

        if _Character5 and _Character5:FindFirstChild('HumanoidRootPart') then
            local _HumanoidRootPart4 = _Character5.HumanoidRootPart
            local v235 = u222()

            if v235 and v235:FindFirstChild('HumanoidRootPart') then
                local _Position3 = v235.HumanoidRootPart.Position
                local v237 = Vector3.new(_Position3.X, _HumanoidRootPart4.Position.Y, _Position3.Z)
                local v238 = _HumanoidRootPart4.CFrame - _HumanoidRootPart4.Position
                local v239 = CFrame.new(v237) * v238

                game:GetService('TweenService'):Create(_HumanoidRootPart4, TweenInfo.new(0.6, Enum.EasingStyle.Sine), {CFrame = v239}):Play()
            end
        end
    end,
})
_Dummy:CreateButton({
    Name = 'Teleport',
    Callback = function()
        local _Character6 = _LocalPlayer.Character

        if _Character6 and _Character6:FindFirstChild('HumanoidRootPart') then
            local _HumanoidRootPart5 = _Character6.HumanoidRootPart
            local v242 = u222()

            if v242 and v242:FindFirstChild('HumanoidRootPart') then
                local _Position4 = v242.HumanoidRootPart.Position
                local v244 = Vector3.new(_Position4.X, _HumanoidRootPart5.Position.Y, _Position4.Z)
                local v245 = _HumanoidRootPart5.CFrame - _HumanoidRootPart5.Position

                _HumanoidRootPart5.CFrame = CFrame.new(v244) * v245
            end
        end
    end,
})
_Tech:CreateButton({
    Name = 'M1 Reset',
    Callback = function()
        getgenv().keybinds = {
            m1reset = Enum.KeyCode.R,
            emotedash = Enum.KeyCode.T,
            rotation = Enum.KeyCode.H,
        }

        loadstring(game:HttpGet('https://raw.githubusercontent.com/Slaphello/M1-Reset-And-Emote-Dash-TSB-OLD-/refs/heads/main/M1R%26ED%20TSB'))()
    end,
})
_Tech:CreateButton({
    Name = 'Auto Kyoto',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Kietba/Kietba/refs/heads/main/Auto%20kyoto%20ma%20hoa'))()
    end,
})
_Tech:CreateButton({
    Name = 'Loop Dash',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Kietba/Kietba/refs/heads/main/Loop%20Dash%20Rework%20Script%20Real'))()
    end,
})
_Tech:CreateButton({
    Name = 'Lethal Dash',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Kietba/Kietba/refs/heads/main/Lethal%20Dash%20Script'))()
    end,
})
_Tech:CreateButton({
    Name = 'Oreo Dash',
    Callback = function()
        loadstring('loadstring(game:HttpGet("https://raw.githubusercontent.com/Kietba/Kietba/refs/heads/main/Oreo%20Tech%20Script"))()')()
    end,
})
_Tech:CreateButton({
    Name = 'Tornado Dash',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Kietba/Kietba/refs/heads/main/Idk%20lolololol'))()
    end,
})
_Tech:CreateButton({
    Name = 'Supa Dash',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Kietba/Kietba/refs/heads/main/Supa%20tech%20script'))()
    end,
})
_Tech:CreateButton({
    Name = 'BackDash ( MB )',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Kietba/Kietba/refs/heads/main/BackDash%20Tech'))()
    end,
})
_Tech:CreateButton({
    Name = 'BackDash ( PC )',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Kietba/Kietba/refs/heads/main/BackDash%20For%20Pc'))()
    end,
})
_Admin:CreateButton({
    Name = 'Infinite Yield',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
    end,
})
_Admin:CreateButton({
    Name = 'Nameless',
    Callback = function()
        loadstring(game:HttpGet('https://github.com/FilteringEnabled/NamelessAdmin/blob/main/Source?raw=true'))()
    end,
})

local u246 = false
local u247 = nil
local u248 = 'rbxassetid://13294471966'
local u249 = 0.23

local function u252()
    local v250 = {
        {
            Dash = Enum.KeyCode.W,
            Key = Enum.KeyCode.Q,
            Goal = 'KeyPress',
        },
    }
    local _Character7 = _LocalPlayer.Character

    if _Character7 and _Character7:FindFirstChild('Communicate') then
        _Character7.Communicate:FireServer(unpack(v250))
    end
end
local function u254()
    local _Character8 = _LocalPlayer.Character

    if _Character8 then
        _Character8 = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
    end
    if _Character8 then
        _Character8.CFrame = _Character8.CFrame * CFrame.new(0, 0, 3)
    end
end
local function u256()
    u247 = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p255)
        if p255.Animation and (p255.Animation.AnimationId == u248 and not u246) then
            u246 = true

            task.delay(u249, function()
                u254()
                u252()
            end)
            task.delay(5, function()
                u246 = false
            end)
        end
    end)
end

_Auto:CreateToggle({
    Name = 'Auto Twisted',
    CurrentValue = false,
    Flag = 'AutoTwistedToggle',
    Callback = function(p257)
        if p257 then
            u256()
            _LocalPlayer.CharacterAdded:Connect(function()
                task.wait(1)
                u256()
            end)
        elseif u247 then
            u247:Disconnect()

            u247 = nil
        end
    end,
})

local _TweenService = game:GetService('TweenService')
local _CurrentCamera = workspace.CurrentCamera
local u260 = false
local u261 = nil
local u262 = nil

local function u272()
    print('\u{fffd}\u{fffd} Swipe + Dash Triggered')

    local v263 = {
        {
            Dash = Enum.KeyCode.W,
            Key = Enum.KeyCode.Q,
            Goal = 'KeyPress',
        },
    }
    local _Character9 = _LocalPlayer.Character

    if _Character9 and _Character9:FindFirstChild('Communicate') then
        _Character9.Communicate:FireServer(unpack(v263))
    end

    local _CFrame = _CurrentCamera.CFrame
    local v266 = _CFrame * CFrame.Angles(40, math.rad(-90), 180)

    _CurrentCamera.CameraType = Enum.CameraType.Scriptable

    local v267 = _TweenService:Create(_CurrentCamera, TweenInfo.new(0.1, Enum.EasingStyle.Sine), {CFrame = v266})

    v267:Play()
    v267.Completed:Wait()
    wait(0.00001)

    local v268 = _TweenService:Create(_CurrentCamera, TweenInfo.new(0.001, Enum.EasingStyle.Sine), {CFrame = _CFrame})

    v268:Play()
    v268.Completed:Wait()
    wait(0.1)

    local v269 = _TweenService
    local v270 = {
        CFrame = _CFrame * CFrame.Angles(math.rad(-6), math.rad(20), 0),
    }
    local v271 = v269:Create(_CurrentCamera, TweenInfo.new(0.0001, Enum.EasingStyle.Sine), v270)

    v271:Play()
    v271.Completed:Wait()

    _CurrentCamera.CameraType = Enum.CameraType.Custom
end
local function u277(p273)
    u261 = p273.AnimationPlayed:Connect(function(p274)
        if p274.Animation and (p274.Animation.AnimationId == u248 and not u260) then
            u260 = true

            print('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Ph\u{e1}t hi\u{1ec7}n animation:', u248)

            local _Character10 = _LocalPlayer.Character

            if _Character10 then
                _Character10 = _Character10:FindFirstChild('HumanoidRootPart')
            end
            if _Character10 then
                local v276 = _Character10.CFrame.LookVector * -1

                _Character10.CFrame = _Character10.CFrame + v276
            end

            task.delay(0.25, function()
                u272()
                wait(5)

                u260 = false
            end)
        end
    end)
end
local function u281()
    local _Humanoid3 = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('Humanoid')
    local _Animator = _Humanoid3:FindFirstChildOfClass('Animator')

    if _Animator then
        u277(_Animator)
    else
        _Humanoid3.ChildAdded:Connect(function(p280)
            if p280:IsA('Animator') then
                u277(p280)
            end
        end)
    end
end

_Auto:CreateToggle({
    Name = 'Instant Twisted',
    CurrentValue = false,
    Flag = 'InstantTwistedToggle',
    Callback = function(p282)
        if p282 then
            u281()

            u262 = _LocalPlayer.CharacterAdded:Connect(u281)
        else
            if u261 then
                u261:Disconnect()

                u261 = nil
            end
            if u262 then
                u262:Disconnect()

                u262 = nil
            end
        end
    end,
})

local u283 = 'rbxassetid://12296113986'
local u284 = false
local u285 = nil
local u286 = nil

local function u288()
    local _Character11 = _LocalPlayer.Character

    if _Character11 then
        _Character11 = _Character11:FindFirstChild('Humanoid')
    end
    if _Character11 then
        _Character11.Jump = true
    end
end
local function u290()
    local _Character12 = _LocalPlayer.Character

    if _Character12 then
        _Character12 = _Character12:FindFirstChild('Humanoid')
    end
    if _Character12 then
        _Character12.Jump = false
    end
end
local function u294()
    local _Character13 = _LocalPlayer.Character

    if _Character13 then
        _Character13 = _Character13:FindFirstChild('HumanoidRootPart')
    end
    if _Character13 then
        local _CFrame2 = _Character13.CFrame
        local v293 = -_CFrame2.LookVector

        _Character13.CFrame = CFrame.lookAt(_CFrame2.Position, _CFrame2.Position + v293)
        _CurrentCamera.CFrame = CFrame.lookAt(_CurrentCamera.CFrame.Position, _CurrentCamera.CFrame.Position + v293)
    end
end
local function u297()
    local _Character14 = _LocalPlayer.Character

    if _Character14 then
        _Character14 = _Character14:FindFirstChild('Communicate')
    end
    if _Character14 then
        local v296 = {
            {
                Dash = Enum.KeyCode.W,
                Key = Enum.KeyCode.Q,
                Goal = 'KeyPress',
            },
        }

        _Character14:FireServer(unpack(v296))
    end
end
local function u300(p298)
    u285 = p298.AnimationPlayed:Connect(function(p299)
        if p299.Animation and (p299.Animation.AnimationId == u283 and not u284) then
            u284 = true

            u288()
            task.delay(2, function()
                u297()
                task.delay(0.26, function()
                    u294()
                    u290()

                    u284 = false
                end)
            end)
        end
    end)
end
local function u301()
    u300(((_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('Humanoid')))
end

_Auto:CreateToggle({
    Name = 'Auto Supa',
    CurrentValue = false,
    Flag = 'AutoSupaToggle',
    Callback = function(p302)
        if p302 then
            u301()

            u286 = _LocalPlayer.CharacterAdded:Connect(u301)
        else
            if u285 then
                u285:Disconnect()

                u285 = nil
            end
            if u286 then
                u286:Disconnect()

                u286 = nil
            end
        end
    end,
})

local u303 = 'rbxassetid://12273188754'
local u304 = nil
local u305 = false

_Auto:CreateToggle({
    Name = 'Flowing + Grasp',
    CurrentValue = false,
    Flag = 'FlowingGraspToggle',
    Callback = function(p306)
        u305 = p306

        if u304 then
            u304:Disconnect()

            u304 = nil
        end
        if u305 then
            local u307 = false
            local u308 = false

            u304 = game:GetService('RunService').RenderStepped:Connect(function()
                local _Character15 = _LocalPlayer.Character

                if not _Character15 then
                    return
                end

                local _Humanoid4 = _Character15:FindFirstChild('Humanoid')
                local _HumanoidRootPart6 = _Character15:FindFirstChild('HumanoidRootPart')

                if not (_Humanoid4 and _HumanoidRootPart6) then
                    return
                end

                local v312, v313, v314 = ipairs(_Humanoid4:GetPlayingAnimationTracks())
                local v315 = false

                while true do
                    local v316

                    v314, v316 = v312(v313, v314)

                    if v314 == nil then
                        break
                    end
                    if v316.Animation and v316.Animation.AnimationId == u303 then
                        v315 = true

                        break
                    end
                end

                if v315 and not (u307 or u308) then
                    u307 = true
                    u308 = true

                    task.delay(1.8, function()
                        local v317 = _HumanoidRootPart6.CFrame + _HumanoidRootPart6.CFrame.LookVector * 24
                        local v318 = _TweenService:Create(_HumanoidRootPart6, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {CFrame = v317})

                        v318:Play()
                        v318.Completed:Wait()

                        local _HuntersGrasp = _LocalPlayer.Backpack:FindFirstChild("Hunter's Grasp")
                        local _Communicate = _Character15:FindFirstChild('Communicate')

                        if _HuntersGrasp and _Communicate then
                            _Communicate:FireServer(unpack({
                                {
                                    Tool = _HuntersGrasp,
                                    Goal = 'Console Move',
                                },
                            }))
                        end

                        u307 = false
                    end)
                elseif not v315 then
                    u308 = false
                end
            end)
        end
    end,
})

local u321 = 'rbxassetid://10503381238'
local u322 = Vector3.new(0, 8, 0)
local u323 = false
local u324 = nil

_Auto:CreateToggle({
    Name = 'Upper + Grasp',
    CurrentValue = false,
    Flag = 'UpperGraspToggle',
    Callback = function(p325)
        u323 = p325

        if u324 then
            u324:Disconnect()

            u324 = nil
        end
        if u323 then
            local u326 = false
            local u327 = false
            local u328 = false

            u324 = game:GetService('RunService').RenderStepped:Connect(function()
                local _Character16 = _LocalPlayer.Character
                local u330

                if _Character16 then
                    u330 = _Character16:FindFirstChild('HumanoidRootPart')
                else
                    u330 = _Character16
                end

                local v331

                if _Character16 then
                    v331 = _Character16:FindFirstChild('Humanoid')
                else
                    v331 = _Character16
                end
                if not (_Character16 and (u330 and v331)) then
                    return
                end

                local v332, v333, v334 = ipairs(v331:GetPlayingAnimationTracks())
                local v335 = false

                while true do
                    local v336

                    v334, v336 = v332(v333, v334)

                    if v334 == nil then
                        break
                    end
                    if v336.Animation and v336.Animation.AnimationId == u321 then
                        v335 = true

                        break
                    end
                end

                if v335 and not (u326 or (u327 or u328)) then
                    u326 = true
                    u327 = true
                    u328 = true

                    task.delay(0.18, function()
                        local v337 = nil
                        local v338 = 7
                        local _Live4 = workspace:FindFirstChild('Live')

                        if _Live4 then
                            local v340, v341, v342 = ipairs(_Live4:GetChildren())

                            while true do
                                local v343

                                v342, v343 = v340(v341, v342)

                                if v342 == nil then
                                    break
                                end
                                if v343:IsA('Model') and v343 ~= _Character16 then
                                    local v344 = v343:FindFirstChild('Torso') or v343:FindFirstChild('UpperTorso')

                                    if v344 then
                                        local _Magnitude2 = (u330.Position - v344.Position).Magnitude

                                        if _Magnitude2 <= v338 then
                                            v338 = _Magnitude2
                                            v337 = v344
                                        end
                                    end
                                end
                            end
                        end
                        if v337 then
                            local v346 = v337.Position + u322
                            local v347 = _TweenService:Create(u330, TweenInfo.new(0.1, Enum.EasingStyle.Linear), {
                                CFrame = CFrame.new(v346),
                            })

                            v347:Play()
                            v347.Completed:Wait()
                        end

                        local _HuntersGrasp2 = _LocalPlayer.Backpack:FindFirstChild("Hunter's Grasp")
                        local _Communicate2 = _Character16:FindFirstChild('Communicate')

                        if _HuntersGrasp2 and _Communicate2 then
                            _Communicate2:FireServer(unpack({
                                {
                                    Tool = _HuntersGrasp2,
                                    Goal = 'Console Move',
                                },
                            }))
                        end

                        u326 = false

                        task.delay(15, function()
                            u328 = false
                        end)
                    end)
                elseif not v335 then
                    u327 = false
                end
            end)
        end
    end,
})
_Server:CreateButton({
    Name = 'Anti Lag',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Kietba/Kietba/refs/heads/main/Antilag%20script'))()
    end,
})
_Server:CreateButton({
    Name = 'Rejoin',
    Callback = function()
        local _TeleportService = game:GetService('TeleportService')
        local _LocalPlayer2 = game.Players.LocalPlayer
        local _ScreenGui2 = Instance.new('ScreenGui')

        _ScreenGui2.Name = 'RejoinGui'
        _ScreenGui2.Parent = _LocalPlayer2:WaitForChild('PlayerGui')

        local _TextLabel3 = Instance.new('TextLabel')

        _TextLabel3.Size = UDim2.new(0.3, 0, 0.2, 0)
        _TextLabel3.Position = UDim2.new(0.35, 0, 0.4, 0)
        _TextLabel3.TextScaled = true
        _TextLabel3.BackgroundTransparency = 1
        _TextLabel3.TextColor3 = Color3.new(1, 1, 1)
        _TextLabel3.Font = Enum.Font.GothamBold
        _TextLabel3.Text = ''
        _TextLabel3.Parent = _ScreenGui2

        for v354 = 5, 1, -1 do
            _TextLabel3.Text = 'Rejoining in ' .. v354 .. '...'

            task.wait(1)
        end

        _ScreenGui2:Destroy()
        _TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, _LocalPlayer2)
    end,
})
_Server:CreateButton({
    Name = 'Server Hop',
    Callback = function()
        local _TeleportService2 = game:GetService('TeleportService')
        local _HttpService = game:GetService('HttpService')
        local _LocalPlayer3 = game.Players.LocalPlayer
        local _PlaceId = game.PlaceId
        local _ScreenGui3 = Instance.new('ScreenGui')

        _ScreenGui3.Name = 'ServerHopGui'
        _ScreenGui3.Parent = _LocalPlayer3:WaitForChild('PlayerGui')

        local _TextLabel4 = Instance.new('TextLabel')

        _TextLabel4.Size = UDim2.new(0.3, 0, 0.2, 0)
        _TextLabel4.Position = UDim2.new(0.35, 0, 0.4, 0)
        _TextLabel4.TextScaled = true
        _TextLabel4.BackgroundTransparency = 1
        _TextLabel4.TextColor3 = Color3.new(1, 1, 1)
        _TextLabel4.Font = Enum.Font.GothamBold
        _TextLabel4.Text = ''
        _TextLabel4.Parent = _ScreenGui3

        for v361 = 5, 1, -1 do
            _TextLabel4.Text = 'Hopping in ' .. v361 .. '...'

            task.wait(1)
        end

        _ScreenGui3:Destroy()

        local v369 = (function()
            local v362 = {}
            local v363, v364 = pcall(function()
                return _HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100'))
            end)

            if v363 and (v364 and v364.data) then
                local v365, v366, v367 = pairs(v364.data)

                while true do
                    local v368

                    v367, v368 = v365(v366, v367)

                    if v367 == nil then
                        break
                    end
                    if v368.playing < v368.maxPlayers and v368.id ~= game.JobId then
                        table.insert(v362, v368.id)
                    end
                end
            end

            return #v362 > 0 and v362[math.random(1, #v362)] or nil
        end)()

        if v369 then
            _TeleportService2:TeleportToPlaceInstance(_PlaceId, v369, _LocalPlayer3)
        else
            warn('\u{fffd}\u{fffd}\u{fe0f} Kh\u{f4}ng t\u{ec}m \u{111}\u{1b0}\u{1ee3}c server kh\u{e1}c.')
        end
    end,
})
_Server:CreateButton({
    Name = 'Small Server',
    Callback = function()
        local _TeleportService3 = game:GetService('TeleportService')
        local _HttpService2 = game:GetService('HttpService')
        local _LocalPlayer4 = game.Players.LocalPlayer
        local _PlaceId2 = game.PlaceId
        local _ScreenGui4 = Instance.new('ScreenGui')

        _ScreenGui4.Name = 'SmallServerGui'
        _ScreenGui4.Parent = _LocalPlayer4:WaitForChild('PlayerGui')

        local _TextLabel5 = Instance.new('TextLabel')

        _TextLabel5.Size = UDim2.new(0.3, 0, 0.2, 0)
        _TextLabel5.Position = UDim2.new(0.35, 0, 0.4, 0)
        _TextLabel5.TextScaled = true
        _TextLabel5.BackgroundTransparency = 1
        _TextLabel5.TextColor3 = Color3.new(1, 1, 1)
        _TextLabel5.Font = Enum.Font.GothamBold
        _TextLabel5.Text = ''
        _TextLabel5.Parent = _ScreenGui4

        for v376 = 5, 1, -1 do
            _TextLabel5.Text = 'T\u{ec}m server < 5 ng\u{1b0}\u{1edd}i trong ' .. v376 .. '...'

            task.wait(1)
        end

        _ScreenGui4:Destroy()

        local v386 = (function()
            local v377 = ''
            local v378 = {}

            for _ = 1, 5 do
                local u379 = 'https://games.roblox.com/v1/games/' .. _PlaceId2 .. '/servers/Public?sortOrder=Asc&limit=100'

                if v377 ~= '' then
                    u379 = u379 .. '&cursor=' .. v377
                end

                local v380, v381 = pcall(function()
                    return _HttpService2:JSONDecode(game:HttpGet(u379))
                end)

                if not (v380 and (v381 and v381.data)) then
                    break
                end

                local v382, v383, v384 = pairs(v381.data)

                while true do
                    local v385

                    v384, v385 = v382(v383, v384)

                    if v384 == nil then
                        break
                    end
                    if v385.playing < 5 and v385.id ~= game.JobId then
                        table.insert(v378, v385.id)
                    end
                end

                if not v381.nextPageCursor then
                    break
                end

                v377 = v381.nextPageCursor
            end

            return #v378 > 0 and v378[math.random(1, #v378)] or nil
        end)()

        if v386 then
            _TeleportService3:TeleportToPlaceInstance(_PlaceId2, v386, _LocalPlayer4)
        else
            warn('\u{fffd}\u{fffd}\u{fe0f} Kh\u{f4}ng t\u{ec}m \u{111}\u{1b0}\u{1ee3}c server < 5 ng\u{1b0}\u{1edd}i.')
        end
    end,
})
_Server:CreateButton({
    Name = 'Exit Server',
    Callback = function()
        local _LocalPlayer5 = game.Players.LocalPlayer
        local v388 = _LocalPlayer5
        local _ScreenGui5 = Instance.new('ScreenGui', _LocalPlayer5.WaitForChild(v388, 'PlayerGui'))

        _ScreenGui5.ResetOnSpawn = false
        _ScreenGui5.Name = 'ExitConfirmGui'

        local _Frame = Instance.new('Frame', _ScreenGui5)

        _Frame.Size = UDim2.new(0.5, 0, 0.3, 0)
        _Frame.Position = UDim2.new(0.25, 0, 0.35, 0)
        _Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        _Frame.BorderSizePixel = 0
        _Frame.BackgroundTransparency = 0.1

        local _TextLabel6 = Instance.new('TextLabel', _Frame)

        _TextLabel6.Size = UDim2.new(1, 0, 0.4, 0)
        _TextLabel6.Text = 'Do you want to exit server?'
        _TextLabel6.TextColor3 = Color3.new(1, 1, 1)
        _TextLabel6.BackgroundTransparency = 1
        _TextLabel6.TextScaled = true
        _TextLabel6.Font = Enum.Font.GothamBold

        local _TextButton = Instance.new('TextButton', _Frame)

        _TextButton.Size = UDim2.new(0.4, 0, 0.3, 0)
        _TextButton.Position = UDim2.new(0.1, 0, 0.55, 0)
        _TextButton.Text = 'Yes'
        _TextButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        _TextButton.TextColor3 = Color3.new(1, 1, 1)
        _TextButton.TextScaled = true
        _TextButton.Font = Enum.Font.GothamBold

        local _TextButton2 = Instance.new('TextButton', _Frame)

        _TextButton2.Size = UDim2.new(0.4, 0, 0.3, 0)
        _TextButton2.Position = UDim2.new(0.5, 0, 0.55, 0)
        _TextButton2.Text = 'No'
        _TextButton2.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
        _TextButton2.TextColor3 = Color3.new(1, 1, 1)
        _TextButton2.TextScaled = true
        _TextButton2.Font = Enum.Font.GothamBold

        _TextButton.MouseButton1Click:Connect(function()
            _LocalPlayer5:Kick('B\u{1ea1}n \u{111}\u{e3} tho\u{e1}t kh\u{1ecf}i server.')
        end)
        _TextButton2.MouseButton1Click:Connect(function()
            _ScreenGui5:Destroy()
        end)
    end,
})
_Server:CreateButton({
    Name = 'Check Ping',
    Callback = function()
        local _LocalPlayer6 = game:GetService('Players').LocalPlayer
        local _ScreenGui6 = Instance.new('ScreenGui')

        _ScreenGui6.Name = 'PingDisplay'
        _ScreenGui6.ResetOnSpawn = false
        _ScreenGui6.Parent = _LocalPlayer6:WaitForChild('PlayerGui')

        local _TextLabel7 = Instance.new('TextLabel')

        _TextLabel7.Size = UDim2.new(0, 150, 0, 40)
        _TextLabel7.Position = UDim2.new(1, -160, 0, 10)
        _TextLabel7.BackgroundTransparency = 0.4
        _TextLabel7.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        _TextLabel7.TextColor3 = Color3.new(1, 1, 1)
        _TextLabel7.Font = Enum.Font.GothamBold
        _TextLabel7.TextSize = 20
        _TextLabel7.Text = 'PING: -- ms'
        _TextLabel7.Parent = _ScreenGui6

        while true do
            local v397 = math.floor(_LocalPlayer6:GetNetworkPing() * 1000)

            _TextLabel7.Text = 'PING: ' .. v397 .. ' ms'

            if v397 <= 80 then
                _TextLabel7.TextColor3 = Color3.fromRGB(0, 255, 0)
            elseif v397 <= 150 then
                _TextLabel7.TextColor3 = Color3.fromRGB(255, 170, 0)
            else
                _TextLabel7.TextColor3 = Color3.fromRGB(255, 0, 0)
            end

            wait(1)
        end
    end,
})
_Server:CreateToggle({
    Name = 'Anti Kick',
    CurrentValue = false,
    Flag = 'AntiKickToggle',
    Callback = function(p398)
        local _Players = game:GetService('Players')
        local _StarterGui = game:GetService('StarterGui')
        local _LocalPlayer7 = _Players.LocalPlayer
        local u402 = {}

        local function u406()
            local v403 = getrawmetatable(game)
            local ___namecall = v403.__namecall

            setreadonly(v403, false)

            v403.__namecall = newcclosure(function(p405, ...)
                if getnamecallmethod() ~= 'Kick' or p405 ~= _LocalPlayer7 then
                    return ___namecall(p405, ...)
                end

                warn('[\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} AntiKick]: Kick blocked (Namecall)')

                return nil
            end)

            function _LocalPlayer7.Kick()
                warn('[\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} AntiKick]: Kick blocked (Direct)')

                return nil
            end

            setreadonly(v403, true)
        end
        local function u408()
            local v407 = _StarterGui.MessageBoxPrompted:Connect(function()
                warn('[\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} AntiKick]: MessageBox blocked')
            end)

            table.insert(u402, v407)
        end
        local function u414()
            local v409, v410, v411 = pairs(getgc(true))

            while true do
                local v412

                v411, v412 = v409(v410, v411)

                if v411 == nil then
                    break
                end
                if typeof(v412) == 'function' and islclosure(v412) then
                    local v413 = debug.getinfo(v412)

                    if v413.name and string.lower(v413.name):match('kick') then
                        hookfunction(v412, function()
                            warn('[\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} AntiKick]: Exploit Kick blocked')

                            return nil
                        end)
                    end
                end
            end
        end
        local function v415()
            u406()
            u408()
            u414()
        end
        local function v420()
            local v416, v417, v418 = ipairs(u402)

            while true do
                local u419

                v418, u419 = v416(v417, v418)

                if v418 == nil then
                    break
                end
                if typeof(u419) == 'RBXScriptConnection' then
                    pcall(function()
                        u419:Disconnect()
                    end)
                end
            end

            table.clear(u402)
        end

        if p398 then
            v415()
        else
            v420()
        end
    end,
})
_AutoBlock:CreateButton({
    Name = 'Notpaki Block',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Cyborg883/TSB/refs/heads/main/CombatGui'))()
    end,
})
_Local:CreateButton({
    Name = 'Goku Miui',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/IdkRandomUsernameok/PublicAssets/refs/heads/main/Releases/MUI.lua'))()
    end,
})
_Local:CreateToggle({
    Name = 'No Anim Ult',
    CurrentValue = false,
    Flag = 'NoAnimUltToggle',
    Callback = function(p421)
        local _Players2 = game:GetService('Players')
        local _RunService = game:GetService('RunService')
        local _LocalPlayer8 = _Players2.LocalPlayer

        if not _LocalPlayer8.Character then
            _LocalPlayer8.CharacterAdded:Wait()
        end

        local u425 = p421
        local u426 = {
            '12447707844',
            '12342141464',
            '12772543293',
        }

        local function u432(p427)
            local v428, v429, v430 = pairs(u426)

            while true do
                local v431

                v430, v431 = v428(v429, v430)

                if v430 == nil then
                    break
                end
                if p427:find(v431) then
                    return true
                end
            end

            return false
        end

        if _G.BlockAnimConnection then
            _G.BlockAnimConnection:Disconnect()

            _G.BlockAnimConnection = nil
        end
        if p421 then
            _G.BlockAnimConnection = _RunService.Stepped:Connect(function()
                if u425 then
                    local _Character17 = _LocalPlayer8.Character

                    if _Character17 then
                        local _Humanoid5 = _Character17:FindFirstChildOfClass('Humanoid')
                        local v435 = _Humanoid5 and _Humanoid5:FindFirstChildOfClass('Animator')

                        if v435 then
                            local v436, v437, v438 = ipairs(v435:GetPlayingAnimationTracks())

                            while true do
                                local u439

                                v438, u439 = v436(v437, v438)

                                if v438 == nil then
                                    break
                                end

                                local _Animation2 = u439.Animation

                                if _Animation2 and u432(_Animation2.AnimationId) then
                                    u439:Stop(0)
                                    pcall(function()
                                        u439:Destroy()
                                    end)
                                    print('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} D\u{1eeb}ng animation b\u{1ecb} ch\u{1eb7}n: ' .. _Animation2.AnimationId)
                                end
                            end
                        end
                    end
                else
                    return
                end
            end)
        end
    end,
})
_Local:CreateToggle({
    Name = 'Face Camera Y',
    CurrentValue = false,
    Flag = 'FaceCameraYToggle',
    Callback = function(p441)
        local _Players3 = game:GetService('Players')
        local _RunService2 = game:GetService('RunService')
        local _Workspace = game:GetService('Workspace')
        local _LocalPlayer9 = _Players3.LocalPlayer
        local _CurrentCamera2 = _Workspace.CurrentCamera

        if _G.FaceCamConnection then
            _G.FaceCamConnection:Disconnect()

            _G.FaceCamConnection = nil
        end
        if p441 then
            _G.FaceCamConnection = _RunService2.RenderStepped:Connect(function()
                local _Character18 = _LocalPlayer9.Character

                if _Character18 then
                    local _HumanoidRootPart7 = _Character18:FindFirstChild('HumanoidRootPart')

                    if _HumanoidRootPart7 then
                        local _LookVector = _CurrentCamera2.CFrame.LookVector
                        local _Unit = Vector3.new(_LookVector.X, 0, _LookVector.Z).Unit

                        _HumanoidRootPart7.CFrame = CFrame.new(_HumanoidRootPart7.Position, _HumanoidRootPart7.Position + _Unit)
                    end
                else
                    return
                end
            end)
        end
    end,
})
_Auto:CreateToggle({
    Name = 'Slide + M1',
    CurrentValue = false,
    Flag = 'SlideM1Toggle',
    Callback = function(p451)
        local _LocalPlayer10 = game:GetService('Players').LocalPlayer
        local u453 = {
            ['10480796021'] = true,
            ['10480793962'] = true,
        }

        if _G.SlideM1Connection then
            _G.SlideM1Connection:Disconnect()

            _G.SlideM1Connection = nil
        end
        if p451 then
            local function u461(p454)
                local _Humanoid6 = p454:WaitForChild('Humanoid', 3)
                local v456

                if _Humanoid6 then
                    v456 = _Humanoid6:FindFirstChildOfClass('Animator')
                else
                    v456 = _Humanoid6
                end

                local _Communicate3 = p454:FindFirstChild('Communicate')

                if _Humanoid6 and (v456 and _Communicate3) then
                    local u458 = false

                    if _G.SlideM1AnimConnection then
                        _G.SlideM1AnimConnection:Disconnect()
                    end

                    _G.SlideM1AnimConnection = v456.AnimationPlayed:Connect(function(p459)
                        if p451 then
                            local _d = p459.Animation.AnimationId:match('%d+')

                            if _d and (u453[_d] and not u458) then
                                u458 = true

                                _Communicate3:FireServer({
                                    Mobile = true,
                                    Goal = 'LeftClick',
                                })
                                _Communicate3:FireServer({
                                    Goal = 'LeftClickRelease',
                                    Mobile = true,
                                })
                                task.delay(1.5, function()
                                    u458 = false
                                end)
                            end
                        end
                    end)
                end
            end

            if _LocalPlayer10.Character then
                u461(_LocalPlayer10.Character)
            end
            if _G.SlideM1CharConnection then
                _G.SlideM1CharConnection:Disconnect()
            end

            _G.SlideM1CharConnection = _LocalPlayer10.CharacterAdded:Connect(function(p462)
                task.wait(1)

                if p451 then
                    u461(p462)
                end
            end)
        else
            if _G.SlideM1AnimConnection then
                _G.SlideM1AnimConnection:Disconnect()

                _G.SlideM1AnimConnection = nil
            end
            if _G.SlideM1CharConnection then
                _G.SlideM1CharConnection:Disconnect()

                _G.SlideM1CharConnection = nil
            end
        end
    end,
})
_Auto:CreateToggle({
    Name = 'Auto Surf',
    CurrentValue = false,
    Flag = 'AutoSurfToggle',
    Callback = function(p463)
        local _Players4 = game:GetService('Players')
        local _TweenService2 = game:GetService('TweenService')
        local _RunService3 = game:GetService('RunService')
        local _LocalPlayer11 = _Players4.LocalPlayer
        local u468 = 'rbxassetid://12309835105'
        local u469 = p463
        local u470 = false
        local v471 = nil
        local v472 = nil

        if u469 then
            local function u473()
                return _LocalPlayer11.Character or _LocalPlayer11.CharacterAdded:Wait()
            end
            local function u479()
                local _Humanoid7 = u473():FindFirstChildOfClass('Humanoid')

                if not _Humanoid7 then
                    return false
                end

                local v475, v476, v477 = ipairs(_Humanoid7:GetPlayingAnimationTracks())

                while true do
                    local v478

                    v477, v478 = v475(v476, v477)

                    if v477 == nil then
                        break
                    end
                    if v478.Animation and v478.Animation.AnimationId == u468 then
                        return true
                    end
                end

                return false
            end
            local function u484()
                local _HumanoidRootPart8 = u473():FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart8 then
                    _HumanoidRootPart8.Anchored = false

                    local _Unit2 = _HumanoidRootPart8.CFrame.LookVector.Unit
                    local v482 = _HumanoidRootPart8.CFrame + _Unit2 * 50
                    local v483 = _TweenService2:Create(_HumanoidRootPart8, TweenInfo.new(0.78, Enum.EasingStyle.Linear), {CFrame = v482})

                    v483:Play()
                    v483.Completed:Wait()
                end
            end

            _RunService3.RenderStepped:Connect(function()
                if u469 then
                    if not u470 then
                        if u479() then
                            u470 = true

                            task.wait(0.6)
                            u484()
                            task.wait(1.5)

                            u470 = false
                        end
                    end
                else
                    return
                end
            end)

            if _LocalPlayer11.Character then
                u473()
            end
            if v472 then
                v472:Disconnect()
            end

            _LocalPlayer11.CharacterAdded:Connect(function()
                task.wait(1)

                if u469 then
                    u473()
                end
            end)
        else
            if v472 then
                v472:Disconnect()
            end
            if v471 then
                v471:Disconnect()
            end
        end
    end,
})
_Auto:CreateToggle({
    Name = 'True DownSlam',
    CurrentValue = false,
    Flag = 'TrueDownSlamToggle',
    Callback = function(p485)
        local _Players5 = game:GetService('Players')
        local _RunService4 = game:GetService('RunService')
        local _Workspace2 = game:GetService('Workspace')
        local _LocalPlayer12 = _Players5.LocalPlayer
        local _CurrentCamera3 = _Workspace2.CurrentCamera
        local u491 = {
            ['rbxassetid://13532600125'] = true,
            ['rbxassetid://10469630950'] = true,
            ['rbxassetid://13296577783'] = true,
            ['rbxassetid://13370310513'] = true,
            ['rbxassetid://15240216931'] = true,
            ['rbxassetid://16515520431'] = true,
            ['rbxassetid://17889461810'] = true,
        }
        local u492 = {
            ['rbxassetid://13532604085'] = true,
            ['rbxassetid://10469639222'] = true,
            ['rbxassetid://13295919399'] = true,
            ['rbxassetid://13378751717'] = true,
            ['rbxassetid://15240176873'] = true,
            ['rbxassetid://16515448089'] = true,
            ['rbxassetid://17889471098'] = true,
        }
        local u493 = p485
        local u494 = {}

        local function u497()
            local v495 = _LocalPlayer12.Character or _LocalPlayer12.CharacterAdded:Wait()
            local _Humanoid8 = v495:WaitForChild('Humanoid')

            v495.PrimaryPart = v495:WaitForChild('HumanoidRootPart')

            return v495, _Humanoid8
        end

        local u498, u499 = u497()

        local function u506()
            if u498 and u498.PrimaryPart then
                local _CameraSubject = _CurrentCamera3.CameraSubject

                _CurrentCamera3.CameraSubject = nil

                local v501 = u498:GetPivot()
                local v502 = v501 + Vector3.new(0, 7, 0)
                local v503 = 10
                local v504 = 0.1

                for v505 = 1, v503 do
                    u498:PivotTo(v501:Lerp(v502, v505 / v503))
                    task.wait(v504 / v503)
                end

                _CurrentCamera3.CameraSubject = _CameraSubject
            end
        end

        _RunService4.RenderStepped:Connect(function()
            if u493 then
                if _LocalPlayer12.Character ~= u498 then
                    local v507, v508 = u497()

                    u499 = v508
                    u498 = v507
                end

                local v509 = u499
                local v510, v511, v512 = pairs(v509:GetPlayingAnimationTracks())

                while true do
                    local v513

                    v512, v513 = v510(v511, v512)

                    if v512 == nil then
                        break
                    end

                    local v514 = tostring(v513.Animation.AnimationId)
                    local v515 = tick()

                    if u491[v514] and (not u494[v514] or v515 - u494[v514] > 0.5) then
                        u494[v514] = v515

                        task.delay(0.15, u506)
                    elseif u492[v514] and (not u494[v514] or v515 - u494[v514] > 0.5) then
                        u494[v514] = v515

                        task.delay(0.15, function()
                            u499:ChangeState(Enum.HumanoidStateType.Jumping)
                        end)
                    end
                end
            end
        end)
    end,
})
_Auto:CreateToggle({
    Name = 'Whirlwind Dunk',
    CurrentValue = false,
    Flag = 'WhirlwindDunkToggle',
    Callback = function(p516)
        local _Players6 = game:GetService('Players')
        local _RunService5 = game:GetService('RunService')
        local _LocalPlayer13 = _Players6.LocalPlayer
        local u520 = 'rbxassetid://12296113986'
        local u521 = false
        local u522 = nil

        if _G.TeleportAnimConnection then
            _G.TeleportAnimConnection:Disconnect()

            _G.TeleportAnimConnection = nil
        end
        if p516 then
            _G.TeleportAnimConnection = _RunService5.RenderStepped:Connect(function()
                local _Character19 = _LocalPlayer13.Character

                if not _Character19 or u521 then
                    return
                end

                local _Humanoid9 = _Character19:FindFirstChildWhichIsA('Humanoid')
                local _HumanoidRootPart9 = _Character19:FindFirstChild('HumanoidRootPart')

                if not (_Humanoid9 and _HumanoidRootPart9) then
                    return
                end

                local v526, v527, v528 = ipairs(_Humanoid9:GetPlayingAnimationTracks())

                while true do
                    local v529

                    v528, v529 = v526(v527, v528)

                    if v528 == nil then
                        break
                    end
                    if v529.Animation and v529.Animation.AnimationId == u520 then
                        if u522 == v529 then
                            return
                        end

                        u522 = v529
                        u521 = true

                        task.delay(1.3, function()
                            if _HumanoidRootPart9 and _HumanoidRootPart9.Parent then
                                _HumanoidRootPart9.CFrame = _HumanoidRootPart9.CFrame + Vector3.new(0, 5, 0)
                            end

                            u521 = false
                        end)

                        break
                    end
                end

                if u522 and not u522.IsPlaying then
                    u522 = nil
                end
            end)
        end
    end,
})

local u530 = {
    ['Flowing Water'] = {
        'Garou',
        Color3.fromRGB(0, 170, 255),
    },
    ['Crushed Rock'] = {
        'Garou',
        Color3.fromRGB(0, 170, 255),
    },
    ['Normal Punch'] = {
        'Saitama',
        Color3.fromRGB(139, 69, 19),
    },
    ['Serious Punch'] = {
        'Saitama',
        Color3.fromRGB(139, 69, 19),
    },
    ['Binding Cloth'] = {
        'Monster Form',
        Color3.fromRGB(255, 0, 0),
    },
    Beatdown = {
        'Brutal Demon',
        Color3.fromRGB(255, 255, 255),
    },
    ['Death Blow'] = {
        'Brutal Demon',
        Color3.fromRGB(255, 255, 255),
    },
    ['Blitz Shot'] = {
        'Cyborg',
        Color3.fromRGB(255, 140, 0),
    },
    ['Flamewave Cannon'] = {
        'Cyborg',
        Color3.fromRGB(255, 140, 0),
    },
    ['Explosive Shuriken'] = {
        'Sonic',
        Color3.fromRGB(255, 105, 180),
    },
    Carnage = {
        'Sonic',
        Color3.fromRGB(255, 105, 180),
    },
    ['Atmos Cleave'] = {
        'Blade Master',
        Color3.fromRGB(255, 255, 0),
    },
    ['Atomic Slash'] = {
        'Blade Master',
        Color3.fromRGB(255, 255, 0),
    },
    ['Crushing Pull'] = {
        'Tatsumaki',
        Color3.fromRGB(0, 255, 0),
    },
    ['Psychic Ricochet'] = {
        'Tatsumaki',
        Color3.fromRGB(0, 255, 0),
    },
    ['Bullet Barrage'] = {
        'Martial Artist',
        Color3.fromRGB(128, 0, 128),
    },
    ['Earth Splitting Strike'] = {
        'Martial Artist',
        Color3.fromRGB(128, 0, 128),
    },
}
local _Folder = Instance.new('Folder', workspace)

_Folder.Name = 'DynamicESP'

local u532 = false

local function u539(p533)
    local _Backpack = p533:FindFirstChildOfClass('Backpack')

    if not _Backpack then
        return 'Tech Prodigy', Color3.fromRGB(200, 200, 200)
    end

    local v535, v536, v537 = pairs(u530)

    while true do
        local v538

        v537, v538 = v535(v536, v537)

        if v537 == nil then
            break
        end
        if _Backpack:FindFirstChild(v537) then
            return v538[1], v538[2]
        end
    end

    return 'Tech Prodigy', Color3.fromRGB(200, 200, 200)
end
local function u546(p540, p541, p542)
    local _Character20 = p540.Character

    if _Character20 and _Character20:FindFirstChild('Head') then
        if not _Folder:FindFirstChild(p540.Name) then
            local _BillboardGui3 = Instance.new('BillboardGui')

            _BillboardGui3.Name = p540.Name
            _BillboardGui3.Adornee = _Character20.Head
            _BillboardGui3.Size = UDim2.new(0, 100, 0, 20)
            _BillboardGui3.StudsOffset = Vector3.new(3.5, 0.5, 0)
            _BillboardGui3.AlwaysOnTop = true
            _BillboardGui3.Parent = _Folder

            local _TextLabel8 = Instance.new('TextLabel', _BillboardGui3)

            _TextLabel8.Size = UDim2.new(1, 0, 1, 0)
            _TextLabel8.BackgroundTransparency = 1
            _TextLabel8.Text = p541
            _TextLabel8.TextColor3 = p542
            _TextLabel8.Font = Enum.Font.GothamBold
            _TextLabel8.TextScaled = false
            _TextLabel8.TextSize = 12
            _TextLabel8.TextStrokeTransparency = 0.6
            _TextLabel8.TextTransparency = 1

            _TweenService:Create(_TextLabel8, TweenInfo.new(0.3), {
                TextTransparency = 0,
                TextStrokeTransparency = 0.3,
            }):Play()
        end
    else
        return
    end
end
local function u552()
    local v547 = _Folder
    local v548, v549, v550 = ipairs(v547:GetChildren())

    while true do
        local v551

        v550, v551 = v548(v549, v550)

        if v550 == nil then
            break
        end

        v551:Destroy()
    end
end
local function u556(p553)
    if p553 ~= game.Players.LocalPlayer then
        if p553.Character and p553.Character:FindFirstChild('Head') then
            local v554, v555 = u539(p553)

            u546(p553, v554, v555)
        end
    else
        return
    end
end
local function u561()
    u552()

    local v557, v558, v559 = ipairs(game.Players:GetPlayers())

    while true do
        local v560

        v559, v560 = v557(v558, v559)

        if v559 == nil then
            break
        end

        u556(v560)
    end
end

_Esp:CreateToggle({
    Name = 'Esp Character',
    CurrentValue = false,
    Flag = 'EspCharacterToggle',
    Callback = function(p562)
        u532 = p562

        if u532 then
            u561()

            local v563, v564, v565 = pairs(game.Players:GetPlayers())

            while true do
                local u566

                v565, u566 = v563(v564, v565)

                if v565 == nil then
                    break
                end

                u566.CharacterAdded:Connect(function()
                    if u532 then
                        task.wait(1)
                        u556(u566)
                    end
                end)
            end

            game.Players.PlayerAdded:Connect(function(p567)
                p567.CharacterAdded:Connect(function()
                    if u532 then
                        task.wait(1)
                        u556(p567)
                    end
                end)
            end)
            task.spawn(function()
                while u532 do
                    u561()
                    task.wait(2)
                end
            end)
        else
            u552()
        end
    end,
})
_Local:CreateToggle({
    Name = 'No Anim Ult',
    CurrentValue = false,
    Flag = 'NoAnimUltToggle',
    Callback = function(p568)
        local _Players7 = game:GetService('Players')
        local _RunService6 = game:GetService('RunService')
        local _LocalPlayer14 = _Players7.LocalPlayer

        if not _LocalPlayer14.Character then
            _LocalPlayer14.CharacterAdded:Wait()
        end

        local u572 = p568
        local u573 = {
            '12447707844',
            '12342141464',
            '12772543293',
        }

        local function u579(p574)
            local v575, v576, v577 = pairs(u573)

            while true do
                local v578

                v577, v578 = v575(v576, v577)

                if v577 == nil then
                    break
                end
                if p574:find(v578) then
                    return true
                end
            end

            return false
        end

        if _G.BlockAnimConnection then
            _G.BlockAnimConnection:Disconnect()

            _G.BlockAnimConnection = nil
        end
        if p568 then
            _G.BlockAnimConnection = _RunService6.Stepped:Connect(function()
                if u572 then
                    local _Character21 = _LocalPlayer14.Character

                    if _Character21 then
                        local _Humanoid10 = _Character21:FindFirstChildOfClass('Humanoid')
                        local v582 = _Humanoid10 and _Humanoid10:FindFirstChildOfClass('Animator')

                        if v582 then
                            local v583, v584, v585 = ipairs(v582:GetPlayingAnimationTracks())

                            while true do
                                local u586

                                v585, u586 = v583(v584, v585)

                                if v585 == nil then
                                    break
                                end

                                local _Animation3 = u586.Animation

                                if _Animation3 and u579(_Animation3.AnimationId) then
                                    u586:Stop(0)
                                    pcall(function()
                                        u586:Destroy()
                                    end)
                                    print('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} D\u{1eeb}ng animation b\u{1ecb} ch\u{1eb7}n: ' .. _Animation3.AnimationId)
                                end
                            end
                        end
                    end
                else
                    return
                end
            end)
        end
    end,
})
_Local:CreateToggle({
    Name = 'Face Camera Y',
    CurrentValue = false,
    Flag = 'FaceCameraYToggle',
    Callback = function(p588)
        local _Players8 = game:GetService('Players')
        local _RunService7 = game:GetService('RunService')
        local _Workspace3 = game:GetService('Workspace')
        local _LocalPlayer15 = _Players8.LocalPlayer
        local _CurrentCamera4 = _Workspace3.CurrentCamera

        if _G.FaceCamConnection then
            _G.FaceCamConnection:Disconnect()

            _G.FaceCamConnection = nil
        end
        if p588 then
            _G.FaceCamConnection = _RunService7.RenderStepped:Connect(function()
                local _Character22 = _LocalPlayer15.Character

                if _Character22 then
                    local _HumanoidRootPart10 = _Character22:FindFirstChild('HumanoidRootPart')

                    if _HumanoidRootPart10 then
                        local _LookVector2 = _CurrentCamera4.CFrame.LookVector
                        local _Unit3 = Vector3.new(_LookVector2.X, 0, _LookVector2.Z).Unit

                        _HumanoidRootPart10.CFrame = CFrame.new(_HumanoidRootPart10.Position, _HumanoidRootPart10.Position + _Unit3)
                    end
                else
                    return
                end
            end)
        end
    end,
})
v1:Show()
