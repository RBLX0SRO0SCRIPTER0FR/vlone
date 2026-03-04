
repeat
    task.wait(0.1)
until game:IsLoaded()

getgenv().beeconloaded = true

pcall(function()
    loadstring(game:HttpGet('https://pastefy.app/hnekDQDE/raw', true))()
    loadstring(game:HttpGet('https://pastefy.app/1lve7ZVH/raw', true))()
end)

local v1 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
local v2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
local v3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()
local v4 = v1:CreateWindow({
    Title = 'The Strongest Battlegrounds | Beecon Hub',
    SubTitle = 'by @BaconBossScripts On Youtube',
    TabWidth = 160,
    Size = UDim2.fromOffset(520, 320),
    Acrylic = false,
    Theme = 'Dark',
    MinimizeKey = Enum.KeyCode.LeftControl,
})
local u5 = {
    Setting = v4:AddTab({
        Title = 'Settings',
        Icon = 'file-cog',
    }),
    Main = v4:AddTab({
        Title = 'Main',
        Icon = 'home',
    }),
    Target = v4:AddTab({
        Title = 'Players',
        Icon = 'person-standing',
    }),
    Misc = v4:AddTab({
        Title = 'Misc',
        Icon = 'file-text',
    }),
    Credit = v4:AddTab({
        Title = 'Credit',
        Icon = 'scroll',
    }),
    Settings = v4:AddTab({
        Title = 'Gui Settings',
        Icon = 'settings',
    }),
}
local _Options = v1.Options

v1:Notify({
    Title = 'Hello',
    Content = 'Enjoy My Script',
    SubContent = "Don't Forget To Subscribe :D",
    Duration = 10,
})

local u7 = 100
local u8 = 5
local u9 = 5
local u10 = 5
local u11 = 0
local u12 = false
local u13 = nil
local u14 = 'Closest Player'
local u15 = nil
local _Players = game:GetService('Players')
local _ = game.Players.LocalPlayer
local _RunService = game:GetService('RunService')
local _TweenService = game:GetService('TweenService')
local _Character = _Players.LocalPlayer.Character
local _Heartbeat = _RunService.Heartbeat
local u21 = false

local function u26(p22)
    u21 = true

    local v23 = _Character

    if v23 then
        v23 = _Character:FindFirstChildWhichIsA('Humanoid')
    end

    while u21 and (_Character and (v23 and v23.Parent)) do
        local v24 = _Heartbeat:Wait()

        if v23.MoveDirection.Magnitude > 0 then
            local v25 = tonumber(p22[3]) or u8

            _Character:TranslateBy(v23.MoveDirection * v24 * 10 * v25)
        end
    end
end
local function u29(p27, p28)
    return (p27 - p28).Magnitude
end
local function u40()
    local v30 = _Players:GetPlayers()
    local _LocalPlayer = _Players.LocalPlayer
    local _huge = math.huge
    local v33, v34, v35 = ipairs(v30)
    local v36 = nil

    while true do
        local v37

        v35, v37 = v33(v34, v35)

        if v35 == nil then
            break
        end
        if v37 ~= _LocalPlayer then
            local _Character2 = v37.Character

            if _Character2 then
                _Character2 = _Character2:FindFirstChild('Humanoid')
            end
            if _Character2 and _Character2.Health > 0 then
                local _Health = _Character2.Health

                if _Health < _huge then
                    v36 = v37
                    _huge = _Health
                end
            end
        end
    end

    return v36
end
local function u53()
    local v41 = _Players:GetPlayers()
    local _LocalPlayer2 = _Players.LocalPlayer
    local v43

    if _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart') then
        v43 = _LocalPlayer2.Character.HumanoidRootPart.Position or nil
    else
        v43 = nil
    end
    if not v43 then
        return nil
    end

    local _huge2 = math.huge
    local v45, v46, v47 = ipairs(v41)
    local v48 = nil

    while true do
        local v49

        v47, v49 = v45(v46, v47)

        if v47 == nil then
            break
        end
        if v49 ~= _LocalPlayer2 then
            local _Character3 = v49.Character
            local v51

            if _Character3 then
                v51 = _Character3:FindFirstChild('Humanoid')
            else
                v51 = _Character3
            end
            if v51 and v51.Health > 0 then
                local v52 = u29(v43, _Character3.HumanoidRootPart.Position)

                if v52 < _huge2 then
                    v48 = v49
                    _huge2 = v52
                end
            end
        end
    end

    return v48
end

local u54 = 5

local function u64(p55)
    pcall(function()
        local _Character4 = _Players.LocalPlayer.Character

        if _Character4 then
            _Character4 = _Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
        end
        if _Character4 then
            local _LookVector = p55.LookVector

            if workspace:FindFirstChild('KingCrab') and u12 then
                u54 = u10
            else
                u54 = u9
            end

            local v58 = p55.Position - _LookVector * u54
            local v59 = Vector3.new(v58.X, v58.Y + u11, v58.Z)
            local v60 = CFrame.new(v59, p55.Position)
            local _Magnitude = (v60.Position - _Character4.Position).Magnitude
            local u62 = _TweenService:Create(_Character4, TweenInfo.new(_Magnitude / u7, Enum.EasingStyle.Linear), {CFrame = v60})
            local v63 = u62

            u62.Play(v63)
            u62.Completed:Connect(function()
                if not _Character4.Parent then
                    u62:Cancel()
                end
            end)
        end
    end)
end
local function u68()
    while _G.OBBY do
        if not (_Character and _Character:FindFirstChild('HumanoidRootPart')) then
            repeat
                task.wait(0.1)

                _Character = _Players.LocalPlayer.Character
            until _Character and _Character:FindFirstChild('HumanoidRootPart')
        end

        local v65 = u14 == 'Lowest Health Player' and u40() or u53()

        if v65 then
            local v66 = u12 and (workspace:FindFirstChild('KingCrab') and workspace.KingCrab.Body.CFrame)

            if not v66 then
                if v65.Character then
                    v66 = v65.Character:FindFirstChild('HumanoidRootPart') and v65.Character.HumanoidRootPart.CFrame or nil
                else
                    v66 = nil
                end
            end

            u13 = v66

            if u13 then
                local v67 = _Character

                if v67 then
                    v67 = _Character:FindFirstChild('HumanoidRootPart')
                end
                if v67 then
                    u15 = v67:FindFirstChild('Main') or Instance.new('BodyVelocity', v67)
                    u15.Name = 'Main'
                    u15.Velocity = Vector3.new(0, 0, 0)
                    u15.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)

                    u64(u13)
                end
            end
        end

        wait(1e-11)
    end
end

local v69 = _Players
local u70 = _Players.GetPlayers(v69)
local v71, v72, v73 = ipairs(u70)
local u74 = u15
local u75 = u14
local u76 = u11
local u77 = u9
local u78 = u10
local u79 = u8
local u80 = u12
local u81 = u7
local u82 = u64
local u83 = _Players
local u84 = {}

while true do
    local v85, v86 = v71(v72, v73)

    if v85 == nil then
        break
    end

    v73 = v85

    if v86.Name ~= u83.LocalPlayer.Name then
        table.insert(u84, v86.Name)
    end
end

local u87 = nil
local u88 = nil

local function u94()
    u88 = u5.Target:AddDropdown('SecPlayer', {
        Title = 'Select Player',
        Values = u84,
        Multi = false,
        Default = 1,
    })

    u88:OnChanged(function(p89)
        if type(p89) == 'string' then
            local v90, v91, v92 = ipairs(u70)

            while true do
                local v93

                v92, v93 = v90(v91, v92)

                if v92 == nil then
                    break
                end
                if v93.Name == p89 then
                    u87 = v93

                    break
                end
            end
        end
    end)
end

u94()
u5.Target:AddButton({
    Title = 'Refresh Player',
    Description = '',
    Callback = function()
        u88:Destroy()
        wait(0.1)

        u84 = {}
        u70 = u83:GetPlayers()

        local v95, v96, v97 = ipairs(u70)

        while true do
            local v98

            v97, v98 = v95(v96, v97)

            if v97 == nil then
                break
            end
            if v98.Name ~= u83.LocalPlayer.Name then
                table.insert(u84, v98.Name)
            end
        end

        u94()
    end,
})
u5.Target:AddToggle('OBBY2', {
    Title = 'Auto Farm Selected Player',
    Default = false,
}):OnChanged(function()
    _G.OBBY2 = _Options.OBBY2.Value

    if _G.OBBY2 then
        while _G.OBBY2 do
            local _Character5 = u83.LocalPlayer.Character

            if not (_Character5 and _Character5:FindFirstChild('HumanoidRootPart')) then
                repeat
                    task.wait(0.1)

                    local _Character6 = u83.LocalPlayer.Character
                until _Character6 and _Character6:FindFirstChild('HumanoidRootPart')
            end

            local v101 = u87 and u87.Character and u87.Character:FindFirstChild('HumanoidRootPart')

            if v101 then
                u74 = v101:FindFirstChild('Main') or Instance.new('BodyVelocity', v101)
                u74.Name = 'Main'
                u74.Velocity = Vector3.new(0, 0, 0)
                u74.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)

                u82(u87.Character.HumanoidRootPart.CFrame)
            end

            wait(0.00001)
        end
    elseif u74 then
        u74:Destroy()

        u74 = nil
    end
end)
_Options.OBBY2:SetValue(false)
u5.Setting:AddInput('InputTs', {
    Title = 'Tween Speed',
    Default = '100',
    Placeholder = 'input number',
    Numeric = true,
    Finished = true,
    Callback = function(p102)
        u81 = tonumber(p102)
    end,
})
u5.Setting:AddInput('InputXpos', {
    Title = 'Crab Behind Distance',
    Default = '5',
    Placeholder = 'input number',
    Numeric = true,
    Finished = true,
    Callback = function(p103)
        u78 = tonumber(p103)
    end,
})
u5.Setting:AddInput('InputYpos', {
    Title = 'Player Behind Distance',
    Default = '5',
    Placeholder = 'input number',
    Numeric = true,
    Finished = true,
    Callback = function(p104)
        u77 = tonumber(p104)
    end,
})
u5.Setting:AddInput('InputZpos', {
    Title = 'High Distance',
    Default = '0',
    Placeholder = 'input number',
    Numeric = true,
    Finished = true,
    Callback = function(p105)
        u76 = tonumber(p105)
    end,
})
u5.Setting:AddDropdown('Dropdown2', {
    Title = 'Select Player Farm',
    Values = {
        'Closest Player',
        'Lowest Health Player',
    },
    Multi = false,
    Default = 1,
}):OnChanged(function(p106)
    u75 = p106
end)
u5.Main:AddToggle('OBBY', {
    Title = 'Auto Farm Player',
    Default = false,
}):OnChanged(function()
    _G.OBBY = _Options.OBBY.Value

    if _G.OBBY then
        u68()
    elseif u74 then
        u74:Destroy()

        u74 = nil
    end
end)
_Options.OBBY:SetValue(false)
u5.Main:AddToggle('CRABB', {
    Title = 'Auto Farm Crab',
    Default = false,
}):OnChanged(function()
    _G.CRABB = _Options.CRABB.Value
    u80 = _G.CRABB
end)
_Options.CRABB:SetValue(false)

CCCC = u5.Main:AddToggle('CCCC', {
    Title = 'Auto Punch',
    Default = false,
})

CCCC:OnChanged(function()
    _G.CCCC = _Options.CCCC.Value

    if _G.CCCC then
        while _G.CCCC do
            task.spawn(function()
                local v107 = {
                    {
                        Goal = 'LeftClick',
                        Mobile = true,
                    },
                }

                game:GetService('Players').LocalPlayer.Character.Communicate:FireServer(unpack(v107))
            end)
            wait(0.1)
        end
    end
end)
_Options.CCCC:SetValue(false)

SKILL1 = u5.Main:AddToggle('SKILL1', {
    Title = 'Auto Use Skill 1',
    Default = false,
})

SKILL1:OnChanged(function()
    _G.SKILL1 = _Options.SKILL1.Value

    if _G.SKILL1 then
        while _G.SKILL1 do
            game:GetService('VirtualInputManager'):SendKeyEvent(true, 'One', false, game)
            game:GetService('VirtualInputManager'):SendKeyEvent(false, 'One', false, game)
            wait(0.1)
        end
    end
end)
_Options.SKILL1:SetValue(false)

SKILL2 = u5.Main:AddToggle('SKILL2', {
    Title = 'Auto Use Skill 2',
    Default = false,
})

SKILL2:OnChanged(function()
    _G.SKILL2 = _Options.SKILL2.Value

    if _G.SKILL2 then
        while _G.SKILL2 do
            game:GetService('VirtualInputManager'):SendKeyEvent(true, 'Two', false, game)
            game:GetService('VirtualInputManager'):SendKeyEvent(false, 'Two', false, game)
            wait(0.1)
        end
    end
end)
_Options.SKILL2:SetValue(false)

SKILL3 = u5.Main:AddToggle('SKILL3', {
    Title = 'Auto Use Skill 3',
    Default = false,
})

SKILL3:OnChanged(function()
    _G.SKILL3 = _Options.SKILL3.Value

    if _G.SKILL3 then
        while _G.SKILL3 do
            game:GetService('VirtualInputManager'):SendKeyEvent(true, 'Three', false, game)
            game:GetService('VirtualInputManager'):SendKeyEvent(false, 'Three', false, game)
            wait(0.1)
        end
    end
end)
_Options.SKILL3:SetValue(false)

SKILL4 = u5.Main:AddToggle('SKILL4', {
    Title = 'Auto Use Skill 4',
    Default = false,
})

SKILL4:OnChanged(function()
    _G.SKILL4 = _Options.SKILL4.Value

    if _G.SKILL4 then
        while _G.SKILL4 do
            game:GetService('VirtualInputManager'):SendKeyEvent(true, 'Four', false, game)
            game:GetService('VirtualInputManager'):SendKeyEvent(false, 'Four', false, game)
            wait(0.1)
        end
    end
end)
_Options.SKILL4:SetValue(false)

SKILL5 = u5.Main:AddToggle('SKILL5', {
    Title = 'Auto Active Rage Mode',
    Default = false,
})

SKILL5:OnChanged(function()
    _G.SKILL5 = _Options.SKILL5.Value

    if _G.SKILL5 then
        while _G.SKILL5 do
            game:GetService('VirtualInputManager'):SendKeyEvent(true, 'G', false, game)
            game:GetService('VirtualInputManager'):SendKeyEvent(false, 'G', false, game)
            wait(0.1)
        end
    end
end)
_Options.SKILL5:SetValue(false)
u5.Misc:AddInput('InputTpwalk', {
    Title = 'Tp Walk Speed',
    Default = '5',
    Placeholder = 'input number',
    Numeric = true,
    Finished = false,
    Callback = function(p108)
        u79 = tonumber(p108)
    end,
})
u5.Misc:AddButton({
    Title = 'Active Tp Walk',
    Description = '',
    Callback = function()
        pcall(function()
            u26({})
        end)
    end,
})
u5.Misc:AddButton({
    Title = 'Inf Jump',
    Description = '',
    Callback = function()
        pcall(function()
            local u109 = nil
            local u110 = false

            (function()
                if u109 then
                    u109:Disconnect()
                end

                u110 = false
                u109 = game:GetService('UserInputService').JumpRequest:Connect(function()
                    if not u110 then
                        u110 = true

                        local _Character7 = game.Players.LocalPlayer.Character
                        local v112 = _Character7 and _Character7:FindFirstChildOfClass('Humanoid')

                        if v112 then
                            v112:ChangeState(Enum.HumanoidStateType.Jumping)
                            wait()

                            u110 = false
                        end
                    end
                end)
            end)()
        end)
    end,
})
u5.Misc:AddToggle('RJ', {
    Title = 'Auto Rejoin When Get Kick',
    Default = false,
}):OnChanged(function()
    _G.RJ = _Options.RJ.Value

    if _G.RJ then
        local _TeleportService = game:GetService('TeleportService')
        local _LocalPlayer3 = game:GetService('Players').LocalPlayer
        local u117 = coroutine.create(function()
            local v115, v116 = pcall(function()
                _TeleportService:Teleport(game.PlaceId, _LocalPlayer3)
            end)

            if v116 and not v115 then
                warn(v116)
            end
        end)

        getgenv().rejoin = game:GetService('CoreGui').RobloxPromptGui.promptOverlay.ChildAdded:Connect(function(p118)
            if p118.Name == 'ErrorPrompt' and p118:FindFirstChild('MessageArea') and p118.MessageArea:FindFirstChild('ErrorFrame') then
                coroutine.resume(u117)
            end
        end)
    end
end)
_Options.RJ:SetValue(false)

local _afkk = u5.Misc:AddToggle('afkk', {
    Title = 'Anti AFK',
    Default = false,
})
local v120 = _afkk

_afkk.OnChanged(v120, function()
    _G.afkk = _afkk.Value

    if _G.afkk then
        spawn(function()
            local _VirtualUser = game:GetService('VirtualUser')

            game:GetService('Players').LocalPlayer.Idled:Connect(function()
                _VirtualUser:CaptureController()
                _VirtualUser:ClickButton2(Vector2.new())
            end)
        end)
    end
end)
_Options.afkk:SetValue(false)
u5.Credit:AddParagraph({
    Title = 'Click Button To Copy Link',
    Content = '',
})
u5.Credit:AddButton({
    Title = 'Buy Lifetime Key',
    Description = 'buy to support me :D',
    Callback = function()
        pcall(function()
            setclipboard('https://discordapp.com/users/955103993418375198')
        end)
    end,
})
u5.Credit:AddButton({
    Title = 'Youtube Channel',
    Description = 'check it now many good scripts :)',
    Callback = function()
        pcall(function()
            setclipboard('https://www.youtube.com/@BaconBossScripts')
        end)
    end,
})
u5.Credit:AddButton({
    Title = 'Discord',
    Description = 'stay turn for more update and report bug \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
    Callback = function()
        pcall(function()
            setclipboard('https://discord.gg/xUvY22gZp4')
        end)
    end,
})
v2:SetLibrary(v1)
v3:SetLibrary(v1)
v2:IgnoreThemeSettings()
v2:SetIgnoreIndexes({})
v3:SetFolder('FluentScriptHub')
v2:SetFolder('FluentScriptHub/specific-game')
v3:BuildInterfaceSection(u5.Settings)
v2:BuildConfigSection(u5.Settings)
v4:SelectTab(1)
v1:Notify({
    Title = 'Beecon Hub',
    Content = 'The script has been loaded.',
    Duration = 8,
})
v2:LoadAutoloadConfig()
