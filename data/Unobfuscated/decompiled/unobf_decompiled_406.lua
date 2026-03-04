
local _TSBAutoTechBETA = loadstring(game:HttpGet('https://raw.githubusercontent.com/bloodball/-back-ups-for-libs/main/wizard'))():NewWindow('TSB | Auto Tech (BETA)')
local _AdvancedTechs = _TSBAutoTechBETA:NewSection('Advanced Techs')
local _DelayKeybindsPc = _TSBAutoTechBETA:NewSection('Delay + Keybinds(Pc)')
local _VirtualInputManager = game:GetService('VirtualInputManager')

game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'Important Note',
    Text = 'If you want to set a keybind, please press Enter after typing in',
    Duration = 12,
})
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'Make By Notpaki on Youtube',
    Text = 'https://www.youtube.com/@notpaki',
    Duration = 2,
})

local _LocalPlayer = game.Players.LocalPlayer
local u6 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local v7 = u6
local u8 = u6.WaitForChild(v7, 'HumanoidRootPart')

local function v10(p9)
    u6 = p9
    u8 = u6:WaitForChild('HumanoidRootPart')
end

_LocalPlayer.CharacterAdded:Connect(v10)

local u11 = 25
local u12 = 0.15
local _LocalPlayer2 = game.Players.LocalPlayer
local _Character = _LocalPlayer2.Character

if _Character then
    _Character = _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart')
end

local _CurrentCamera = game.Workspace.CurrentCamera

local function u24()
    local _huge = math.huge
    local v17, v18, v19 = pairs(game.Players:GetPlayers())
    local v20 = nil

    while true do
        local v21

        v19, v21 = v17(v18, v19)

        if v19 == nil then
            break
        end
        if v21 ~= _LocalPlayer2 then
            local _Character2 = v21.Character

            if _Character2 and _Character2:FindFirstChild('HumanoidRootPart') then
                local _Magnitude = (_Character.Position - _Character2.HumanoidRootPart.Position).Magnitude

                if _Magnitude < _huge then
                    v20 = v21
                    _huge = _Magnitude
                end
            end
        end
    end

    return v20, _huge
end
local function u27()
    local _Live = game.Workspace:FindFirstChild('Live')

    if _Live then
        local _WeakestDummy = _Live:FindFirstChild('Weakest Dummy')

        if _WeakestDummy and _WeakestDummy:FindFirstChild('HumanoidRootPart') then
            return _WeakestDummy, (_Character.Position - _WeakestDummy.HumanoidRootPart.Position).Magnitude
        end
    end

    return nil, math.huge
end
local function u31(p28)
    if p28 and p28:FindFirstChild('HumanoidRootPart') then
        local _HumanoidRootPart = p28:FindFirstChild('HumanoidRootPart')
        local v30 = tick()

        while tick() - v30 < u12 do
            _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, _HumanoidRootPart.Position)

            task.wait()
        end
    end
end
local function u40()
    if _Character then
        local v32, v33 = u24()
        local v34, v35 = u27()
        local v36

        if v34 and (v35 < v33 and v35 <= u11) then
            v36 = v34:FindFirstChild('HumanoidRootPart')
        else
            if not v32 or v33 > u11 then
                return
            end

            v34 = v32.Character
            v36 = v32.Character:FindFirstChild('HumanoidRootPart')
        end
        if v36 then
            u31(v34)

            local _Position = v36.Position
            local _LookVector = v36.CFrame.LookVector
            local v39 = _Position + _LookVector * 2

            _Character.CFrame = CFrame.new(v39, v39 + _LookVector)
        end
    end
end

local u41 = 1
local u42 = nil
local u43 = nil
local u44 = nil
local u45 = nil

_DelayKeybindsPc:CreateDropdown('Backdash cancel moves', {
    '1',
    '2',
    '3',
    '4',
}, 1, function(p46)
    u41 = tonumber(p46)
end)
_DelayKeybindsPc:CreateTextbox('Backdash cancel keybind', function(p47)
    if p47 and #p47 > 0 then
        u42 = Enum.KeyCode[p47:upper()]
    end
end)

local function u49()
    local v48 = nil

    if u41 ~= 1 then
        if u41 ~= 2 then
            if u41 ~= 3 then
                if u41 == 4 then
                    v48 = Enum.KeyCode.Four
                end
            else
                v48 = Enum.KeyCode.Three
            end
        else
            v48 = Enum.KeyCode.Two
        end
    else
        v48 = Enum.KeyCode.One
    end

    _VirtualInputManager:SendKeyEvent(true, v48, false, game)
    wait(0.05)
    _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.S, false, game)
    _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
    wait(0.05)
    _VirtualInputManager:SendKeyEvent(false, v48, false, game)
    _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.S, false, game)
    _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
end

_AdvancedTechs:CreateButton('Backdash cancel', u49)
game:GetService('UserInputService').InputBegan:Connect(function(p50)
    if u42 and p50.KeyCode == u42 then
        u49()
    end
end)
_DelayKeybindsPc:CreateTextbox('Sidedash cancel keybind', function(p51)
    if p51 and #p51 > 0 then
        u43 = Enum.KeyCode[p51:upper()]
    end
end)

local function u52()
    _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.W, false, game)
    _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
    _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
    _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.W, false, game)
    _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.D, false, game)
    _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
    _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.D, false, game)
    _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
end

_AdvancedTechs:CreateButton('Sidedash cancel', u52)
game:GetService('UserInputService').InputBegan:Connect(function(p53)
    if u43 and p53.KeyCode == u43 then
        u52()
    end
end)
_DelayKeybindsPc:CreateTextbox('M1 reset keybind', function(p54)
    if p54 and #p54 > 0 then
        u44 = Enum.KeyCode[p54:upper()]
    end
end)

local function u55()
    _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
    _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
    wait(0.28)
    _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.D, false, game)
    _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
    _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
    _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.D, false, game)
    wait(0.49)
    _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.W, false, game)
    _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
    _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
    _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.W, false, game)
    wait(0.5)
    u40()
end

_AdvancedTechs:CreateButton('M1 reset (not true:<)', u55)
game:GetService('UserInputService').InputBegan:Connect(function(p56)
    if u44 and p56.KeyCode == u44 then
        u55()
    end
end)
_DelayKeybindsPc:CreateTextbox('Emote backdash keybind', function(p57)
    if p57 and #p57 > 0 then
        u45 = Enum.KeyCode[p57:upper()]
    end
end)

local function u59()
    local v58 = {
        {
            Goal = 'Emote',
            Emote = 'Crush',
        },
    }

    game:GetService('Players').LocalPlayer.Character.Communicate:FireServer(unpack(v58))
    _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.S, false, game)
    wait(0.01)
    _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
    _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
    _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.S, false, game)
    _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
    _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
    wait(0.06)
    _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
    wait(0.05)
    _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
end

_AdvancedTechs:CreateButton('Emote backdash(Low ping)', u59)
game:GetService('UserInputService').InputBegan:Connect(function(p60)
    if u45 and p60.KeyCode == u45 then
        u59()
    end
end)
