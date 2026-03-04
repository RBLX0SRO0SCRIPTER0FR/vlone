
local u1 = game.Players.LocalPlayer.Character or game.Players.LocalPlayer.CharacterAdded:Wait()

game.Players.LocalPlayer.CharacterAdded:Connect(function(p2)
    u1 = p2
end)

local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _ = game:GetService('Players').LocalPlayer
local u5 = false
local u6 = {}
local u7 = nil
local u8 = {
    'Head',
    'Torso',
    'Left Arm',
    'Right Arm',
    'Left Leg',
    'Right Leg',
}

local function u16(p9, p10)
    local v11, v12, v13 = ipairs(u8)

    while true do
        local v14

        v13, v14 = v11(v12, v13)

        if v13 == nil then
            break
        end

        local v15 = p10:FindFirstChild(v14)

        if v15 and v15:IsA('BasePart') then
            v15.Transparency = p9
        end
    end
end
local function u21()
    local v17, v18, v19 = pairs(u6)

    while true do
        local v20

        v19, v20 = v17(v18, v19)

        if v19 == nil then
            break
        end
        if v20 then
            v20:Disconnect()
        end
    end

    u6 = {}

    if u7 and u7.IsPlaying then
        u7:Stop()
    end
end
local function u26(p22)
    if p22 then
        local _Humanoid = p22:WaitForChild('Humanoid')
        local v24 = _Humanoid:FindFirstChildOfClass('Animator') or Instance.new('Animator', _Humanoid)
        local _Animation = Instance.new('Animation')

        _Animation.AnimationId = 'rbxassetid://110594561662054'
        u7 = v24:LoadAnimation(_Animation)
        u7.Priority = Enum.AnimationPriority.Action4

        if u5 then
            u16(0.5, p22)
            table.insert(u6, _RunService.Heartbeat:Connect(function()
                if not u7.IsPlaying then
                    u7:Play()
                end

                u7:AdjustSpeed(0)

                u7.TimePosition = 5
            end))
            table.insert(u6, _RunService.RenderStepped:Connect(function()
                if u7.IsPlaying then
                    u7:Stop()
                end
            end))
        else
            u16(0, p22)
        end
    end
end

local u27 = false
local u28 = false
local u29 = 50
local _R = Enum.KeyCode.R
local _LocalPlayer = game:GetService('Players').LocalPlayer
local u32 = nil
local u33 = nil

local function u35(p34)
    u33 = p34
    u32 = p34:FindFirstChildWhichIsA('Humanoid')
end

if _LocalPlayer.Character then
    u35(_LocalPlayer.Character)
end

_LocalPlayer.CharacterAdded:Connect(function(p36)
    p36:WaitForChild('HumanoidRootPart', 3)
    u35(p36)
end)
_UserInputService.InputBegan:Connect(function(p37, p38)
    if not p38 then
        if p37.KeyCode == _R then
            u28 = not u28

            print('TP Walking: ', u28)
        end
    end
end)
_RunService.Heartbeat:Connect(function(p39)
    if u27 and (u28 and (u33 and u32)) then
        if u32.MoveDirection.Magnitude > 0 then
            u33:TranslateBy(u32.MoveDirection * u29 * p39)
        end
    end
end)

local _E = Enum.KeyCode.E

_UserInputService.InputBegan:Connect(function(p41, p42)
    if p41.KeyCode == _E and not p42 then
        u5 = not u5

        u21()
        u26(u1)
    end
end)

local _Players = game:GetService('Players')
local _TextChatService = game:GetService('TextChatService')
local _LocalPlayer2 = _Players.LocalPlayer
local _RBXGeneral = _TextChatService:WaitForChild('TextChannels'):WaitForChild('RBXGeneral')
local u47 = false
local u48 = _LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()

task.spawn(function()
    while true do
        if u47 then
            u28 = false
            u5 = false

            u21()
            u26(u48)
        end

        task.wait(0.1)
    end
end)
_RBXGeneral.MessageReceived:Connect(function(p49)
    local v50 = p49.Text:lower()

    if v50 == '!boi' then
        u47 = true
    elseif v50 == '!unboi' then
        u47 = false
    end
end)

local u51 = loadstring(game:HttpGet('https://raw.githubusercontent.com/4lpaca-pin/CompKiller/refs/heads/main/src/source.luau'))()
local u52 = u51.newNotify()
local v53 = u51:ConfigManager({
    Directory = 'academic',
    Config = 'config',
})
local v54

if _UserInputService.TouchEnabled then
    v54 = UDim2.new(0, 350, 0, 350)
else
    v54 = UDim2.new(0, 485, 0, 565)
end

local u55 = u51.new({
    Name = 'academic',
    Keybind = 'LeftControl',
    Logo = 'rbxassetid://77606096354325',
    Scale = v54,
    TextSize = 15,
})

if _UserInputService.TouchEnabled then
    local _PlayerGui = game.Players.LocalPlayer.PlayerGui
    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.ResetOnSpawn = false
    _ScreenGui.Parent = _PlayerGui

    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(0, 150, 0, 45)
    _TextButton.Position = UDim2.new(0.5, -75, 0.7, -20)
    _TextButton.Text = 'Toggle Speed'
    _TextButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    _TextButton.TextColor3 = Color3.fromRGB(240, 240, 240)
    _TextButton.Font = Enum.Font.GothamBold
    _TextButton.TextSize = 16
    _TextButton.Active = true
    _TextButton.Draggable = true
    _TextButton.Parent = _ScreenGui

    local _UICorner = Instance.new('UICorner')

    _UICorner.CornerRadius = UDim.new(0, 10)
    _UICorner.Parent = _TextButton

    local _UIStroke = Instance.new('UIStroke')

    _UIStroke.Thickness = 1.5
    _UIStroke.Color = Color3.fromRGB(100, 100, 100)
    _UIStroke.Parent = _TextButton

    _TextButton.MouseEnter:Connect(function()
        _TextButton.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    end)
    _TextButton.MouseLeave:Connect(function()
        _TextButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    end)
    _TextButton.MouseButton1Click:Connect(function()
        u55:_ToggleUI()
    end)
end

local v61 = u55:Watermark()

v61:AddText({
    Icon = 'user',
    Text = game.Players.LocalPlayer.Name,
})
v61:AddText({
    Icon = 'clock',
    Text = u51:GetDate(),
})

local u62 = v61:AddText({
    Icon = 'timer',
    Text = 'TIME',
})

task.spawn(function()
    while true do
        task.wait()
        u62:SetText(u51:GetTimeNow())
    end
end)
v61:AddText({
    Icon = 'server',
    Text = 'ccgvb',
})
u55:DrawCategory({
    Name = 'Main',
})

local _PlayerGui2 = game.Players.LocalPlayer:WaitForChild('PlayerGui')
local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0, 120, 0, 40)
_TextButton2.Position = UDim2.new(0.9, 0, 0.9, 0)
_TextButton2.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
_TextButton2.BorderSizePixel = 0
_TextButton2.Text = 'Toggle UI'
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.TextScaled = true
_TextButton2.Font = Enum.Font.GothamSemibold
_TextButton2.Parent = _PlayerGui2
_TextButton2.Draggable = true

_TextButton2.MouseButton1Click:Connect(function()
    if u55 then
        u55:_ToggleUI()
    end
end)
print(u55)

local v65 = u55:DrawTab({
    Name = 'Main',
    Icon = 'gem',
    EnableScrolling = true,
})
local v66 = v65:DrawSection({
    Name = 'Cooldowns',
    Position = 'left',
})
local u67 = nil
local v74 = v66:AddToggle({
    Name = 'No Dash Cooldowns',
    Flag = 'Toggle_Example',
    Default = false,
    Risky = true,
    Callback = function(p68)
        if p68 then
            u67 = _RunService.Heartbeat:Connect(function()
                local v69 = u48
                local v70, v71, v72 = ipairs(v69:GetChildren())

                while true do
                    local v73

                    v72, v73 = v70(v71, v72)

                    if v72 == nil then
                        break
                    end
                    if v73:IsA('Folder') and string.find(v73.Name:lower(), 'dash') then
                        v73:Destroy()
                    end
                end
            end)
        else
            u67:Disconnect()
        end
    end,
})
local u75 = nil
local v82 = v66:AddToggle({
    Name = 'No Stun',
    Flag = 'Toggle_Example',
    Default = false,
    Callback = function(p76)
        if p76 then
            u75 = _RunService.Heartbeat:Connect(function()
                local v77 = u48
                local v78, v79, v80 = ipairs(v77:GetChildren())

                while true do
                    local v81

                    v80, v81 = v78(v79, v80)

                    if v80 == nil then
                        break
                    end
                    if v81:IsA('Folder') and string.find(v81.Name:lower(), 'stun') then
                        v81:Destroy()
                    end
                end
            end)
        else
            u75:Disconnect()
        end
    end,
})

if not _UserInputService.TouchEnabled then
    v74.Link:AddHelper({
        Text = 'Includes side, front dashes and air dashes',
    })
    v82.Link:AddHelper({
        Text = 'also lets you spam front dash (with no dash cooldowns)',
    })
end

local u83 = nil
local v84 = v65:DrawSection({
    Name = 'Misc',
    Position = 'right',
})

v84:AddToggle({
    Name = 'Anti combo',
    Flag = 'Toggle_Example2',
    Default = false,
    Callback = function(p85)
        if p85 then
            u83 = _RunService.Heartbeat:Connect(function()
                local v86 = u48
                local v87, v88, v89 = ipairs(v86:GetChildren())

                while true do
                    local v90

                    v89, v90 = v87(v88, v89)

                    if v89 == nil then
                        break
                    end
                    if v90:IsA('Folder') and string.find(v90.Name:lower(), 'ragdoll') then
                        v90:Destroy()
                    end
                end
            end)
        else
            u83:Disconnect()
        end
    end,
}).Link:AddHelper({
    Text = 'Glitches your ragdoll',
})
v84:AddToggle({
    Name = 'Invisibility',
    Flag = 'Toggle_Example5',
    Default = false,
    Risky = true,
    Callback = function(p91)
        u5 = p91

        u21()
        u26(u48)
    end,
}).Link:AddKeybind({
    Default = 'E',
    Callback = function(p92)
        _E = Enum.KeyCode[p92]
    end,
})

local u93 = nil
local v100 = v84:AddToggle({
    Name = 'Speedhack',
    Flag = 'Toggle_Example5',
    Default = false,
    Risky = true,
    Callback = function(p94)
        u27 = p94

        if _UserInputService.TouchEnabled then
            if p94 then
                local _PlayerGui3 = game.Players.LocalPlayer.PlayerGui
                local _ScreenGui2 = Instance.new('ScreenGui')

                _ScreenGui2.ResetOnSpawn = false
                _ScreenGui2.Parent = _PlayerGui3

                local _TextButton3 = Instance.new('TextButton')

                _TextButton3.Size = UDim2.new(0, 150, 0, 45)
                _TextButton3.Position = UDim2.new(0.5, -75, 0.7, -20)
                _TextButton3.Text = 'Toggle Speed'
                _TextButton3.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                _TextButton3.TextColor3 = Color3.fromRGB(240, 240, 240)
                _TextButton3.Font = Enum.Font.GothamBold
                _TextButton3.TextSize = 16
                _TextButton3.Active = true
                _TextButton3.Draggable = true
                _TextButton3.Parent = _ScreenGui2

                local _UICorner2 = Instance.new('UICorner')

                _UICorner2.CornerRadius = UDim.new(0, 10)
                _UICorner2.Parent = _TextButton3

                local _UIStroke2 = Instance.new('UIStroke')

                _UIStroke2.Thickness = 1.5
                _UIStroke2.Color = Color3.fromRGB(100, 100, 100)
                _UIStroke2.Parent = _TextButton3

                _TextButton3.MouseEnter:Connect(function()
                    _TextButton3.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
                end)
                _TextButton3.MouseLeave:Connect(function()
                    _TextButton3.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                end)
                _TextButton3.MouseButton1Click:Connect(function()
                    u28 = not u28
                end)

                u93 = _ScreenGui2
            elseif u93 then
                u93:Destroy()

                u93 = nil
            end
        end
    end,
})

if _UserInputService.TouchEnabled then
    local u101 = nil

    v84:AddToggle({
        Name = 'Speedhack',
        Default = false,
        Callback = function(p102)
            u27 = p102

            if p102 then
                local _PlayerGui4 = game.Players.LocalPlayer.PlayerGui
                local _ScreenGui3 = Instance.new('ScreenGui')

                _ScreenGui3.ResetOnSpawn = false
                _ScreenGui3.Parent = _PlayerGui4

                local _TextButton4 = Instance.new('TextButton')

                _TextButton4.Size = UDim2.new(0, 150, 0, 45)
                _TextButton4.Position = UDim2.new(0.5, -75, 0.7, -20)
                _TextButton4.Text = 'Toggle Speed'
                _TextButton4.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                _TextButton4.TextColor3 = Color3.fromRGB(240, 240, 240)
                _TextButton4.Font = Enum.Font.GothamBold
                _TextButton4.TextSize = 16
                _TextButton4.Active = true
                _TextButton4.Draggable = true
                _TextButton4.Parent = _ScreenGui3

                local _UICorner3 = Instance.new('UICorner')

                _UICorner3.CornerRadius = UDim.new(0, 10)
                _UICorner3.Parent = _TextButton4

                local _UIStroke3 = Instance.new('UIStroke')

                _UIStroke3.Thickness = 1.5
                _UIStroke3.Color = Color3.fromRGB(100, 100, 100)
                _UIStroke3.Parent = _TextButton4

                _TextButton4.MouseEnter:Connect(function()
                    _TextButton4.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
                end)
                _TextButton4.MouseLeave:Connect(function()
                    _TextButton4.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                end)
                _TextButton4.MouseButton1Click:Connect(function()
                    u28 = not u28
                end)

                u101 = _ScreenGui3
            elseif u101 then
                u101:Destroy()

                u101 = nil
            end
        end,
    })
end

v100.Link:AddKeybind({
    Default = 'R',
    Callback = function(p108)
        _R = Enum.KeyCode[p108]
    end,
})
v84:AddSlider({
    Name = 'Speed',
    Min = 1,
    Max = 1000,
    Default = 100,
    Round = 0,
    Flag = 'Slider_Example',
    Callback = function(p109)
        u29 = p109
    end,
})
v84:AddButton({
    Name = 'Rejoin Server',
    Callback = function()
        local _Players2 = game:GetService('Players')
        local _TeleportService = game:GetService('TeleportService')
        local _LocalPlayer3 = _Players2.LocalPlayer
        local _CFrame = (_LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame

        queue_on_teleport(string.format('\r\n            local player\r\n            repeat player = game.Players.LocalPlayer task.wait(0.1) until player\r\n            repeat task.wait(0.1) until player.Character\r\n            local hrp = player.Character:WaitForChild("HumanoidRootPart")\r\n            hrp.CFrame = CFrame.new(%f,%f,%f)\r\n            loadstring(game:HttpGet("https://raw.githubusercontent.com/solarastuff/hbg/refs/heads/main/academic.lua"))()\r\n        ', _CFrame.X, _CFrame.Y, _CFrame.Z))
        _TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, _LocalPlayer3)
    end,
})
v84:AddColorPicker({
    Name = 'VFX color',
    Default = Color3.fromRGB(0, 255, 140),
    Callback = function(p114)
        u48:SetAttribute('ColorForEffects', p114)
    end,
})

local u115 = nil

v84:AddDropdown({
    Name = 'Tp to areas',
    Default = 'Select a area..',
    Values = {
        'Middle',
        'Subway',
        'Bar',
        'On top of arena',
        'Background Buildings',
        'Outside of arena',
        'Bleachers',
    },
    Callback = function(p116)
        local _ = u48.HumanoidRootPart

        if p116 == 'Middle' then
            u115 = CFrame.new(114.775543, 3.75431371, -16.452486, 0.663068831, 7.193433049999999e-8, -0.748558402, -7.20341475e-8, 1, 3.2289705099999995e-8, 0.748558402, 3.25114726e-8, 0.663068831)
        elseif p116 == 'Subway' then
            u115 = CFrame.new(-398.530243, 3.49886942, -14.602375, 0.188732475, -8.3635685e-9, 0.982028544, -1.91592431e-9, 1, 8.88483864e-9, -0.982028544, -3.55834984e-9, 0.188732475)
        elseif p116 == 'Bar' then
            u115 = CFrame.new(592.639282, 3.29794168, -32.367836, 0.967337668, 1.06543672e-8, 0.253491372, -9.52459533e-9, 1, -5.68408831e-9, -0.253491372, 3.08402992e-9, 0.967337668)
        elseif p116 == 'On top of arena' then
            u115 = CFrame.new(392.639832, 482.161194, 207.597046, -0.29888314, 3.02290672e-8, -0.954289734, 1.42059961e-10, 1, 3.16325419e-8, 0.954289734, 9.31886657e-9, -0.29888314)
        elseif p116 == 'Background Buildings' then
            u115 = CFrame.new(-180.523239, 560.751221, -812.687866, -0.998323739, 1.2101319099999999e-8, -0.0578763746, 1.10051648e-8, 1, 1.92583158e-8, 0.0578763746, 1.8589096500000002e-8, -0.998323739)
        elseif p116 == 'Outside of arena' then
            u115 = CFrame.new(381.764526, 2.9985764, -559.127686, -0.897899628, -5.8495182e-8, 0.440200299, -6.107615040000001e-8, 1, 8.30288283e-9, -0.440200299, -1.9430583399999999e-8, -0.897899628)
        elseif p116 == 'Bleachers' then
            u115 = CFrame.new(243.31485, 111.059196, -538.578918, -0.982053936, 8.91356891e-8, 0.188600332, 1.06509169e-7, 1, 8.198317399999999e-8, -0.188600332, 1.00599564e-7, -0.982053936)
        end
    end,
})
v84:AddButton({
    Name = 'Tp',
    Callback = function()
        u48.HumanoidRootPart.CFrame = u115
    end,
})
u55:DrawCategory({
    Name = 'Misc',
})

local v117 = u55:DrawTab({
    Icon = 'settings-3',
    Name = 'Settings',
    Type = 'Single',
    EnableScrolling = true,
})
local v118 = u55:DrawTab({
    Icon = 'paintbrush',
    Name = 'Themes',
    Type = 'Single',
})
local v119 = v117:DrawSection({
    Name = 'UI Settings',
})

v119:AddToggle({
    Name = 'Alway Show Frame',
    Default = false,
    Callback = function(p120)
        u55.AlwayShowTab = p120
    end,
})
v119:AddColorPicker({
    Name = 'Highlight',
    Default = u51.Colors.Highlight,
    Callback = function(p121)
        u51.Colors.Highlight = p121

        u51:RefreshCurrentColor()
    end,
})
v119:AddColorPicker({
    Name = 'Toggle Color',
    Default = u51.Colors.Toggle,
    Callback = function(p122)
        u51.Colors.Toggle = p122

        u51:RefreshCurrentColor(p122)
    end,
})
v119:AddColorPicker({
    Name = 'Drop Color',
    Default = u51.Colors.DropColor,
    Callback = function(p123)
        u51.Colors.DropColor = p123

        u51:RefreshCurrentColor(p123)
    end,
})
v119:AddColorPicker({
    Name = 'Risky',
    Default = u51.Colors.Risky,
    Callback = function(p124)
        u51.Colors.Risky = p124

        u51:RefreshCurrentColor(p124)
    end,
})
v119:AddColorPicker({
    Name = 'Mouse Enter',
    Default = u51.Colors.MouseEnter,
    Callback = function(p125)
        u51.Colors.MouseEnter = p125

        u51:RefreshCurrentColor(p125)
    end,
})
v119:AddColorPicker({
    Name = 'Block Color',
    Default = u51.Colors.BlockColor,
    Callback = function(p126)
        u51.Colors.BlockColor = p126

        u51:RefreshCurrentColor(p126)
    end,
})
v119:AddColorPicker({
    Name = 'Background Color',
    Default = u51.Colors.BGDBColor,
    Callback = function(p127)
        u51.Colors.BGDBColor = p127

        u51:RefreshCurrentColor(p127)
    end,
})
v119:AddColorPicker({
    Name = 'Block Background Color',
    Default = u51.Colors.BlockBackground,
    Callback = function(p128)
        u51.Colors.BlockBackground = p128

        u51:RefreshCurrentColor(p128)
    end,
})
v119:AddColorPicker({
    Name = 'Stroke Color',
    Default = u51.Colors.StrokeColor,
    Callback = function(p129)
        u51.Colors.StrokeColor = p129

        u51:RefreshCurrentColor(p129)
    end,
})
v119:AddColorPicker({
    Name = 'High Stroke Color',
    Default = u51.Colors.HighStrokeColor,
    Callback = function(p130)
        u51.Colors.HighStrokeColor = p130

        u51:RefreshCurrentColor(p130)
    end,
})
v119:AddColorPicker({
    Name = 'Switch Color',
    Default = u51.Colors.SwitchColor,
    Callback = function(p131)
        u51.Colors.SwitchColor = p131

        u51:RefreshCurrentColor(p131)
    end,
})
v119:AddColorPicker({
    Name = 'Line Color',
    Default = u51.Colors.LineColor,
    Callback = function(p132)
        u51.Colors.LineColor = p132

        u51:RefreshCurrentColor(p132)
    end,
})
v119:AddButton({
    Name = 'Get Theme',
    Callback = function()
        local v133 = u51

        print(v133:GetTheme())
        u52.new({
            Title = 'Notification',
            Content = 'Copied Them Color to your clipboard',
            Duration = 5,
            Icon = 'rbxassetid://120245531583106',
        })
    end,
})
v118:DrawSection({
    Name = 'UI Themes',
}):AddDropdown({
    Name = 'Select Theme',
    Default = 'Default',
    Values = {
        'Default',
        'Dark Green',
        'Dark Blue',
        'Purple Rose',
        'Skeet',
    },
    Callback = function(p134)
        u51:SetTheme(p134)
    end,
})
u55:DrawConfig({
    Name = 'Config',
    Icon = 'folder',
    Config = v53,
}):Init()
