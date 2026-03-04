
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
    Title = 'Fruit Battlegrounds | Beecon Hub',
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
local u10 = 0
local u11 = nil
local u12 = 'Closest Player'
local u13 = nil
local _VirtualInputManager = game:GetService('VirtualInputManager')
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _TweenService = game:GetService('TweenService')
local _Play = game:GetService('Players').LocalPlayer.PlayerGui.UI.MainMenu.Buttons.Play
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
local function u63(p54)
    pcall(function()
        local _Character4 = _Players.LocalPlayer.Character

        if _Character4 then
            _Character4 = _Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
        end
        if _Character4 then
            local _LookVector = p54.LookVector
            local v57 = p54.Position - _LookVector * u9
            local v58 = Vector3.new(v57.X, v57.Y + u10, v57.Z)
            local v59 = CFrame.new(v58, p54.Position)
            local _Magnitude = (v59.Position - _Character4.Position).Magnitude
            local u61 = _TweenService:Create(_Character4, TweenInfo.new(_Magnitude / u7, Enum.EasingStyle.Linear), {CFrame = v59})
            local v62 = u61

            u61.Play(v62)
            u61.Completed:Connect(function()
                if not _Character4.Parent then
                    u61:Cancel()
                end
            end)
        end
    end)
end
local function u67()
    while _G.OBBY do
        if not (_Character and _Character:FindFirstChild('HumanoidRootPart')) then
            repeat
                task.wait(0.1)

                _Character = _Players.LocalPlayer.Character
            until _Character and _Character:FindFirstChild('HumanoidRootPart')
        end

        local v64 = u12 == 'Lowest Health Player' and u40() or u53()

        if v64 then
            local v65

            if v64.Character then
                v65 = v64.Character:FindFirstChild('HumanoidRootPart') and v64.Character.HumanoidRootPart.CFrame or nil
            else
                v65 = nil
            end

            u11 = v65

            if u11 then
                local v66 = _Character

                if v66 then
                    v66 = _Character:FindFirstChild('HumanoidRootPart')
                end
                if v66 then
                    u13 = v66:FindFirstChild('Main') or Instance.new('BodyVelocity', v66)
                    u13.Name = 'Main'
                    u13.Velocity = Vector3.new(0, 0, 0)
                    u13.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)

                    u63(u11)
                end
            end
        end

        wait(1e-11)
    end
end

local v68 = _Players
local u69 = _Players.GetPlayers(v68)
local v70, v71, v72 = ipairs(u69)
local u73 = u8
local u74 = u7
local u75 = u13
local u76 = u10
local u77 = u9
local u78 = u63
local u79 = u12
local u80 = _Players
local u81 = {}

while true do
    local v82, v83 = v70(v71, v72)

    if v82 == nil then
        break
    end

    v72 = v82

    if v83.Name ~= u80.LocalPlayer.Name then
        table.insert(u81, v83.Name)
    end
end

local u84 = nil
local u85 = nil

local function u91()
    u85 = u5.Target:AddDropdown('SecPlayer', {
        Title = 'Select Player',
        Values = u81,
        Multi = false,
        Default = 1,
    })

    u85:OnChanged(function(p86)
        if type(p86) == 'string' then
            local v87, v88, v89 = ipairs(u69)

            while true do
                local v90

                v89, v90 = v87(v88, v89)

                if v89 == nil then
                    break
                end
                if v90.Name == p86 then
                    u84 = v90

                    break
                end
            end
        end
    end)
end

u91()
u5.Target:AddButton({
    Title = 'Refresh Player',
    Description = '',
    Callback = function()
        u85:Destroy()
        wait(0.1)

        u81 = {}
        u69 = u80:GetPlayers()

        local v92, v93, v94 = ipairs(u69)

        while true do
            local v95

            v94, v95 = v92(v93, v94)

            if v94 == nil then
                break
            end
            if v95.Name ~= u80.LocalPlayer.Name then
                table.insert(u81, v95.Name)
            end
        end

        u91()
    end,
})
u5.Target:AddToggle('OBBY2', {
    Title = 'Auto Farm Selected Player',
    Default = false,
}):OnChanged(function()
    _G.OBBY2 = _Options.OBBY2.Value

    if _G.OBBY2 then
        while _G.OBBY2 do
            local _Character5 = u80.LocalPlayer.Character

            if not (_Character5 and _Character5:FindFirstChild('HumanoidRootPart')) then
                repeat
                    task.wait(0.1)

                    local _Character6 = u80.LocalPlayer.Character
                until _Character6 and _Character6:FindFirstChild('HumanoidRootPart')
            end

            local v98 = u84 and u84.Character and u84.Character:FindFirstChild('HumanoidRootPart')

            if v98 then
                u75 = v98:FindFirstChild('Main') or Instance.new('BodyVelocity', v98)
                u75.Name = 'Main'
                u75.Velocity = Vector3.new(0, 0, 0)
                u75.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)

                u78(u84.Character.HumanoidRootPart.CFrame)
            end

            wait(0.00001)
        end
    elseif u75 then
        u75:Destroy()

        u75 = nil
    end
end)
_Options.OBBY2:SetValue(false)
u5.Setting:AddInput('InputTs', {
    Title = 'Tween Speed',
    Default = '100',
    Placeholder = 'input number',
    Numeric = true,
    Finished = true,
    Callback = function(p99)
        u74 = tonumber(p99)
    end,
})
u5.Setting:AddInput('InputYpos', {
    Title = 'Player Behind Distance',
    Default = '5',
    Placeholder = 'input number',
    Numeric = true,
    Finished = true,
    Callback = function(p100)
        u77 = tonumber(p100)
    end,
})
u5.Setting:AddInput('InputZpos', {
    Title = 'High Distance',
    Default = '0',
    Placeholder = 'input number',
    Numeric = true,
    Finished = true,
    Callback = function(p101)
        u76 = tonumber(p101)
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
}):OnChanged(function(p102)
    u79 = p102
end)
u5.Main:AddToggle('OBBY', {
    Title = 'Auto Farm Player',
    Default = false,
}):OnChanged(function()
    _G.OBBY = _Options.OBBY.Value

    if _G.OBBY then
        u67()
    elseif u75 then
        u75:Destroy()

        u75 = nil
    end
end)
_Options.OBBY:SetValue(false)

local _Part = Instance.new('Part')

_Part.Name = 'farm lv'
_Part.Parent = workspace
_Part.CFrame = CFrame.new(math.random(1, 500), 500, math.random(1, 500))
_Part.Size = Vector3.new(50, 1, 50)
_Part.Transparency = 0.4
_Part.Anchored = true

u5.Main:AddToggle('SAFE', {
    Title = 'Safe Zone For Farm Lv',
    Default = false,
}):OnChanged(function()
    _G.SAFE = _Options.SAFE.Value

    if _G.SAFE then
        while _G.SAFE do
            local _Character7 = u80.LocalPlayer.Character

            if not (_Character7 and _Character7:FindFirstChild('HumanoidRootPart')) then
                repeat
                    task.wait(0.1)

                    _Character7 = u80.LocalPlayer.Character
                until _Character7 and _Character7:FindFirstChild('HumanoidRootPart')
            end

            _Character7.HumanoidRootPart.CFrame = workspace['farm lv'].CFrame + Vector3.new(0, 3, 0)

            wait(1)
        end
    end
end)
_Options.SAFE:SetValue(false)
u5.Main:AddToggle('CCCC', {
    Title = 'Auto Punch',
    Default = false,
}):OnChanged(function()
    _G.CCCC = _Options.CCCC.Value

    if _G.CCCC then
        while _G.CCCC do
            task.spawn(function()
                game:GetService('ReplicatedStorage'):WaitForChild('Replicator'):InvokeServer(unpack({
                    'Core',
                    'M1',
                    {},
                }))
            end)
            wait(0.1)
        end
    end
end)
_Options.CCCC:SetValue(false)

SKILL1 = u5.Main:AddToggle('SKILL1', {
    Title = 'Auto Use Skill',
    Default = false,
})

SKILL1:OnChanged(function()
    _G.SKILL1 = _Options.SKILL1.Value

    if _G.SKILL1 then
        while _G.SKILL1 do
            game:GetService('VirtualInputManager'):SendKeyEvent(true, 'One', false, game)
            game:GetService('VirtualInputManager'):SendKeyEvent(false, 'One', false, game)
            _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
            _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
            wait(0.2)
            game:GetService('VirtualInputManager'):SendKeyEvent(true, 'Two', false, game)
            game:GetService('VirtualInputManager'):SendKeyEvent(false, 'Two', false, game)
            _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
            _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
            wait(0.2)
            game:GetService('VirtualInputManager'):SendKeyEvent(true, 'Three', false, game)
            game:GetService('VirtualInputManager'):SendKeyEvent(false, 'Three', false, game)
            _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
            _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
            wait(0.2)
            game:GetService('VirtualInputManager'):SendKeyEvent(true, 'Four', false, game)
            game:GetService('VirtualInputManager'):SendKeyEvent(false, 'Four', false, game)
            _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
            _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
            wait(0.2)
            game:GetService('VirtualInputManager'):SendKeyEvent(true, 'Five', false, game)
            game:GetService('VirtualInputManager'):SendKeyEvent(false, 'Five', false, game)
            _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
            _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
            wait(0.2)
            game:GetService('VirtualInputManager'):SendKeyEvent(true, 'Six', false, game)
            game:GetService('VirtualInputManager'):SendKeyEvent(false, 'Six', false, game)
            _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
            _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
            wait(0.2)
        end
    end
end)
_Options.SKILL1:SetValue(false)

getgenv().Pos11 = {
    X = _Play.AbsolutePosition.X,
    Y = _Play.AbsolutePosition.Y,
}

u5.Main:AddToggle('DIE', {
    Title = 'Auto Click Play When Die',
    Default = false,
}):OnChanged(function()
    _G.DIE = _Options.DIE.Value

    if _G.DIE then
        while _G.DIE do
            _VirtualInputManager:SendMouseButtonEvent(Pos11.X + 55, Pos11.Y + 55, 0, true, game, 1)
            wait(0.1)
            _VirtualInputManager:SendMouseButtonEvent(Pos11.X + 55, Pos11.Y + 55, 0, false, game, 1)
            wait(1.5)
        end
    end
end)
_Options.DIE:SetValue(false)
u5.Misc:AddInput('InputTpwalk', {
    Title = 'Tp Walk Speed',
    Default = '5',
    Placeholder = 'input number',
    Numeric = true,
    Finished = false,
    Callback = function(p105)
        u73 = tonumber(p105)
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
            local u106 = nil
            local u107 = false

            (function()
                if u106 then
                    u106:Disconnect()
                end

                u107 = false
                u106 = game:GetService('UserInputService').JumpRequest:Connect(function()
                    if not u107 then
                        u107 = true

                        local _Character8 = game.Players.LocalPlayer.Character
                        local v109 = _Character8 and _Character8:FindFirstChildOfClass('Humanoid')

                        if v109 then
                            v109:ChangeState(Enum.HumanoidStateType.Jumping)
                            wait()

                            u107 = false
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
        local u114 = coroutine.create(function()
            local v112, v113 = pcall(function()
                _TeleportService:Teleport(game.PlaceId, _LocalPlayer3)
            end)

            if v113 and not v112 then
                warn(v113)
            end
        end)

        getgenv().rejoin = game:GetService('CoreGui').RobloxPromptGui.promptOverlay.ChildAdded:Connect(function(p115)
            if p115.Name == 'ErrorPrompt' and p115:FindFirstChild('MessageArea') and p115.MessageArea:FindFirstChild('ErrorFrame') then
                coroutine.resume(u114)
            end
        end)
    end
end)
_Options.RJ:SetValue(false)

local _afkk = u5.Misc:AddToggle('afkk', {
    Title = 'Anti AFK',
    Default = false,
})
local v117 = _afkk

_afkk.OnChanged(v117, function()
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
