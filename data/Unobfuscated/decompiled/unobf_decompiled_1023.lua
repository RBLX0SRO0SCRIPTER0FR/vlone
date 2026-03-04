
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
    Title = '4 Games 1 Script | Beecon Hub',
    SubTitle = 'by @BaconBossScripts On Youtube',
    TabWidth = 160,
    Size = UDim2.fromOffset(520, 320),
    Acrylic = false,
    Theme = 'Dark',
    MinimizeKey = Enum.KeyCode.LeftControl,
})
local u5 = {
    Info = v4:AddTab({
        Title = 'Script Info',
        Icon = 'book-open',
    }),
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
local _Character = _Players.LocalPlayer.Character
local _Heartbeat = _RunService.Heartbeat
local u20 = false

local function u25(p21)
    u20 = true

    local v22 = _Character

    if v22 then
        v22 = _Character:FindFirstChildWhichIsA('Humanoid')
    end

    while u20 and (_Character and (v22 and v22.Parent)) do
        local v23 = _Heartbeat:Wait()

        if v22.MoveDirection.Magnitude > 0 then
            local v24 = tonumber(p21[3]) or u8

            _Character:TranslateBy(v22.MoveDirection * v23 * 10 * v24)
        end
    end
end
local function u28(p26, p27)
    return (p26 - p27).Magnitude
end
local function u39()
    local v29 = _Players:GetPlayers()
    local _LocalPlayer = _Players.LocalPlayer
    local _huge = math.huge
    local v32, v33, v34 = ipairs(v29)
    local v35 = nil

    while true do
        local v36

        v34, v36 = v32(v33, v34)

        if v34 == nil then
            break
        end
        if v36 ~= _LocalPlayer then
            local _Character2 = v36.Character

            if _Character2 then
                _Character2 = _Character2:FindFirstChild('Humanoid')
            end
            if _Character2 and _Character2.Health > 0 then
                local _Health = _Character2.Health

                if _Health < _huge then
                    v35 = v36
                    _huge = _Health
                end
            end
        end
    end

    return v35
end
local function u52()
    local v40 = _Players:GetPlayers()
    local _LocalPlayer2 = _Players.LocalPlayer
    local v42

    if _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart') then
        v42 = _LocalPlayer2.Character.HumanoidRootPart.Position or nil
    else
        v42 = nil
    end
    if not v42 then
        return nil
    end

    local _huge2 = math.huge
    local v44, v45, v46 = ipairs(v40)
    local v47 = nil

    while true do
        local v48

        v46, v48 = v44(v45, v46)

        if v46 == nil then
            break
        end
        if v48 ~= _LocalPlayer2 then
            local _Character3 = v48.Character
            local v50

            if _Character3 then
                v50 = _Character3:FindFirstChild('Humanoid')
            else
                v50 = _Character3
            end
            if v50 and v50.Health > 0 then
                local v51 = u28(v42, _Character3.HumanoidRootPart.Position)

                if v51 < _huge2 then
                    v47 = v48
                    _huge2 = v51
                end
            end
        end
    end

    return v47
end
local function u62(p53)
    pcall(function()
        local _Character4 = _Players.LocalPlayer.Character

        if _Character4 then
            _Character4 = _Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
        end
        if _Character4 then
            local _LookVector = p53.LookVector
            local v56 = p53.Position - _LookVector * u9
            local v57 = Vector3.new(v56.X, v56.Y + u10, v56.Z)
            local v58 = CFrame.new(v57, p53.Position)
            local _Magnitude = (v58.Position - _Character4.Position).Magnitude
            local u60 = _TweenService:Create(_Character4, TweenInfo.new(_Magnitude / u7, Enum.EasingStyle.Linear), {CFrame = v58})
            local v61 = u60

            u60.Play(v61)
            u60.Completed:Connect(function()
                if not _Character4.Parent then
                    u60:Cancel()
                end
            end)
        end
    end)
end
local function u66()
    while _G.OBBY do
        if not (_Character and _Character:FindFirstChild('HumanoidRootPart')) then
            repeat
                task.wait(0.1)

                _Character = _Players.LocalPlayer.Character
            until _Character and _Character:FindFirstChild('HumanoidRootPart')
        end

        local v63 = u12 == 'Lowest Health Player' and u39() or u52()

        if v63 then
            local v64

            if v63.Character then
                v64 = v63.Character:FindFirstChild('HumanoidRootPart') and v63.Character.HumanoidRootPart.CFrame or nil
            else
                v64 = nil
            end

            u11 = v64

            if u11 then
                local v65 = _Character

                if v65 then
                    v65 = _Character:FindFirstChild('HumanoidRootPart')
                end
                if v65 then
                    u13 = v65:FindFirstChild('Main') or Instance.new('BodyVelocity', v65)
                    u13.Name = 'Main'
                    u13.Velocity = Vector3.new(0, 0, 0)
                    u13.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)

                    u62(u11)
                end
            end
        end

        wait(1e-11)
    end
end

u5.Info:AddParagraph({
    Title = 'this script supports 4 games:',
    Content = '',
})
u5.Info:AddParagraph({
    Title = 'Jujutsu Shenanigans',
    Content = '',
})
u5.Info:AddParagraph({
    Title = 'Realm Rampage',
    Content = '',
})
u5.Info:AddParagraph({
    Title = 'Heroes Battlegrounds',
    Content = '',
})
u5.Info:AddParagraph({
    Title = 'Legends Battlegrounds',
    Content = '',
})

local v67 = _Players
local u68 = _Players.GetPlayers(v67)
local v69, v70, v71 = ipairs(u68)
local u72 = u7
local u73 = u13
local u74 = u8
local u75 = u62
local u76 = u12
local u77 = u10
local u78 = u9
local u79 = _Players
local u80 = {}

while true do
    local v81, v82 = v69(v70, v71)

    if v81 == nil then
        break
    end

    v71 = v81

    if v82.Name ~= u79.LocalPlayer.Name then
        table.insert(u80, v82.Name)
    end
end

local u83 = nil
local u84 = nil

local function u90()
    u84 = u5.Target:AddDropdown('SecPlayer', {
        Title = 'Select Player',
        Values = u80,
        Multi = false,
        Default = 1,
    })

    u84:OnChanged(function(p85)
        if type(p85) == 'string' then
            local v86, v87, v88 = ipairs(u68)

            while true do
                local v89

                v88, v89 = v86(v87, v88)

                if v88 == nil then
                    break
                end
                if v89.Name == p85 then
                    u83 = v89

                    break
                end
            end
        end
    end)
end

u90()
u5.Target:AddButton({
    Title = 'Refresh Player',
    Description = '',
    Callback = function()
        u84:Destroy()
        wait(0.1)

        u80 = {}
        u68 = u79:GetPlayers()

        local v91, v92, v93 = ipairs(u68)

        while true do
            local v94

            v93, v94 = v91(v92, v93)

            if v93 == nil then
                break
            end
            if v94.Name ~= u79.LocalPlayer.Name then
                table.insert(u80, v94.Name)
            end
        end

        u90()
    end,
})
u5.Target:AddToggle('OBBY2', {
    Title = 'Auto Farm Selected Player',
    Default = false,
}):OnChanged(function()
    _G.OBBY2 = _Options.OBBY2.Value

    if _G.OBBY2 then
        while _G.OBBY2 do
            local _Character5 = u79.LocalPlayer.Character

            if not (_Character5 and _Character5:FindFirstChild('HumanoidRootPart')) then
                repeat
                    task.wait(0.1)

                    local _Character6 = u79.LocalPlayer.Character
                until _Character6 and _Character6:FindFirstChild('HumanoidRootPart')
            end

            local v97 = u83 and u83.Character and u83.Character:FindFirstChild('HumanoidRootPart')

            if v97 then
                u73 = v97:FindFirstChild('Main') or Instance.new('BodyVelocity', v97)
                u73.Name = 'Main'
                u73.Velocity = Vector3.new(0, 0, 0)
                u73.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)

                u75(u83.Character.HumanoidRootPart.CFrame)
            end

            wait(0.00001)
        end
    elseif u73 then
        u73:Destroy()

        u73 = nil
    end
end)
_Options.OBBY2:SetValue(false)
u5.Setting:AddInput('InputTs', {
    Title = 'Tween Speed',
    Default = '100',
    Placeholder = 'input number',
    Numeric = true,
    Finished = true,
    Callback = function(p98)
        u72 = tonumber(p98)
    end,
})
u5.Setting:AddInput('InputYpos', {
    Title = 'Player Behind Distance',
    Default = '5',
    Placeholder = 'input number',
    Numeric = true,
    Finished = true,
    Callback = function(p99)
        u78 = tonumber(p99)
    end,
})
u5.Setting:AddInput('InputZpos', {
    Title = 'High Distance',
    Default = '0',
    Placeholder = 'input number',
    Numeric = true,
    Finished = true,
    Callback = function(p100)
        u77 = tonumber(p100)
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
}):OnChanged(function(p101)
    u76 = p101
end)
u5.Main:AddToggle('OBBY', {
    Title = 'Auto Farm Player',
    Default = false,
}):OnChanged(function()
    _G.OBBY = _Options.OBBY.Value

    if _G.OBBY then
        u66()
    elseif u73 then
        u73:Destroy()

        u73 = nil
    end
end)
_Options.OBBY:SetValue(false)

local u102 = {
    'Gojo',
    'Itadori',
    'Hakari',
    'Megumi',
    'Mahito',
}
local _PlaceId = game.PlaceId

local function u110()
    if _PlaceId ~= 9391468976 then
        if _PlaceId ~= 13076380114 then
            if _PlaceId ~= 17129858194 then
                if _PlaceId == 15269951959 then
                    local v104 = {
                        {
                            Request = 'M1Down',
                        },
                    }

                    game:GetService('Players').LocalPlayer.Character.Network:FireServer(unpack(v104))
                end
            else
                _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
                wait(1)
                _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
            end
        else
            task.spawn(function()
                local v105 = {
                    [1] = 'animval',
                    [2] = 'rbxassetid://15350829298',
                    [3] = 0.16200000047683716,
                    [4] = 2433.3153373972746,
                    [6] = CFrame.new(274.2107849121094, 2.9999804496765137, 328.0010681152344, 0.9688709378242493, -4.328358560456991e-9, 0.24756647646427155, -1.2491100598310823e-8, 1, 6.636852845076646e-8, -0.24756647646427155, -6.739491453799928e-8, 0.9688709378242493),
                    [9] = 0,
                }

                game:GetService('Players').LocalPlayer.Character.Main.RemoteEvent:FireServer(unpack(v105))
            end)
        end
    else
        local v106, v107, v108 = pairs(u102)

        while true do
            local v109

            v108, v109 = v106(v107, v108)

            if v108 == nil then
                break
            end

            game:GetService('ReplicatedStorage'):WaitForChild('Knit'):WaitForChild('Knit'):WaitForChild('Services'):WaitForChild(v109 .. 'Service'):WaitForChild('RE'):WaitForChild('Activated'):FireServer(unpack({false}))
        end
    end
end

u5.Main:AddToggle('CCCC', {
    Title = 'Auto Punch',
    Default = false,
}):OnChanged(function()
    _G.CCCC = _Options.CCCC.Value

    if _G.CCCC then
        while _G.CCCC do
            u110()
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
    Title = 'Auto Ultimate Mode',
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
    Callback = function(p111)
        u74 = tonumber(p111)
    end,
})
u5.Misc:AddButton({
    Title = 'Active Tp Walk',
    Description = '',
    Callback = function()
        pcall(function()
            u25({})
        end)
    end,
})
u5.Misc:AddButton({
    Title = 'Inf Jump',
    Description = '',
    Callback = function()
        pcall(function()
            local u112 = nil
            local u113 = false

            (function()
                if u112 then
                    u112:Disconnect()
                end

                u113 = false
                u112 = game:GetService('UserInputService').JumpRequest:Connect(function()
                    if not u113 then
                        u113 = true

                        local _Character7 = game.Players.LocalPlayer.Character
                        local v115 = _Character7 and _Character7:FindFirstChildOfClass('Humanoid')

                        if v115 then
                            v115:ChangeState(Enum.HumanoidStateType.Jumping)
                            wait()

                            u113 = false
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
        local u120 = coroutine.create(function()
            local v118, v119 = pcall(function()
                _TeleportService:Teleport(game.PlaceId, _LocalPlayer3)
            end)

            if v119 and not v118 then
                warn(v119)
            end
        end)

        getgenv().rejoin = game:GetService('CoreGui').RobloxPromptGui.promptOverlay.ChildAdded:Connect(function(p121)
            if p121.Name == 'ErrorPrompt' and p121:FindFirstChild('MessageArea') and p121.MessageArea:FindFirstChild('ErrorFrame') then
                coroutine.resume(u120)
            end
        end)
    end
end)
_Options.RJ:SetValue(false)

local _afkk = u5.Misc:AddToggle('afkk', {
    Title = 'Anti AFK',
    Default = false,
})
local v123 = _afkk

_afkk.OnChanged(v123, function()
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
