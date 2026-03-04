
local v1 = loadstring(game:HttpGet('https://github.com/Footagesus/WindUI/releases/latest/download/main.lua'))():CreateWindow({
    Title = 'Hendar Hub',
    Icon = 'monitor',
    Author = 'Shawarma',
    OpenButton = {
        Title = 'Open Menu',
        Icon = 'door-open',
        CornerRadius = UDim.new(0, 16),
        StrokeThickness = 2,
        Color = ColorSequence.new(Color3.fromHex('FF0F7B'), Color3.fromHex('F89B29')),
        OnlyMobile = false,
        Enabled = true,
        Draggable = true,
    },
})
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _Lighting = game:GetService('Lighting')
local _ProximityPromptService = game:GetService('ProximityPromptService')
local _UserInputService = game:GetService('UserInputService')

game:GetService('TweenService')

local _LocalPlayer = _Players.LocalPlayer
local _CurrentCamera = workspace.CurrentCamera
local u9 = 70
local u10 = false
local u11 = false
local u12 = false
local u13 = false
local u14 = false
local u15 = false
local u16 = false
local u17 = false
local v18 = v1:Tab({
    Title = 'Universal',
    Icon = 'settings',
    Locked = false,
})

v18:Select()
v18:Slider({
    Title = 'FOV',
    Desc = 'Field of View',
    Step = 1,
    Value = {
        Min = 70,
        Max = 120,
        Default = 70,
    },
    Callback = function(p19)
        u9 = p19
        _CurrentCamera.FieldOfView = p19
    end,
})
_RunService.RenderStepped:Connect(function()
    if _CurrentCamera and _CurrentCamera.FieldOfView ~= u9 then
        _CurrentCamera.FieldOfView = u9
    end
end)
v18:Toggle({
    Title = 'Anti AFK',
    Desc = 'Prevents getting kicked for AFK',
    Icon = 'user',
    Type = 'Checkbox',
    Value = false,
    Callback = function(p20)
        u10 = p20

        if p20 then
            _LocalPlayer.Idled:Connect(function()
                game:GetService('VirtualUser'):Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                task.wait(1)
                game:GetService('VirtualUser'):Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            end)
        end
    end,
})
v18:Toggle({
    Title = 'Third Person View',
    Desc = 'Switch to third person camera',
    Icon = 'video',
    Type = 'Checkbox',
    Value = false,
    Callback = function(p21)
        u16 = p21

        if p21 then
            _LocalPlayer.CameraMode = Enum.CameraMode.Classic
            _LocalPlayer.CameraMinZoomDistance = 8
            _LocalPlayer.CameraMaxZoomDistance = 20
        else
            _LocalPlayer.CameraMode = Enum.CameraMode.LockFirstPerson
            _LocalPlayer.CameraMinZoomDistance = 0
            _LocalPlayer.CameraMaxZoomDistance = 0
        end
    end,
})
v18:Toggle({
    Title = 'Unlock Max Zoom',
    Desc = 'Removes camera zoom limit',
    Icon = 'zoom-in',
    Type = 'Checkbox',
    Value = false,
    Callback = function(p22)
        u17 = p22

        if p22 then
            _LocalPlayer.CameraMaxZoomDistance = 999999
        else
            _LocalPlayer.CameraMaxZoomDistance = 0
        end
    end,
})

local u23 = nil

local function u24()
    _Lighting.Ambient = Color3.new(1, 1, 1)
    _Lighting.ColorShift_Top = Color3.new(1, 1, 1)
    _Lighting.ColorShift_Bottom = Color3.new(1, 1, 1)
end

v18:Toggle({
    Title = 'Fullbright',
    Desc = 'Makes everything bright',
    Icon = 'sun',
    Type = 'Checkbox',
    Value = false,
    Callback = function(p25)
        u11 = p25

        if p25 then
            u24()

            u23 = _Lighting.LightingChanged:Connect(u24)
        else
            if u23 then
                u23:Disconnect()

                u23 = nil
            end

            _Lighting.Ambient = Color3.new(0.5, 0.5, 0.5)
            _Lighting.ColorShift_Top = Color3.new(0, 0, 0)
            _Lighting.ColorShift_Bottom = Color3.new(0, 0, 0)
        end
    end,
})

local u26 = nil

local function u32(p27)
    local v28, v29, v30 = ipairs(p27:GetDescendants())

    while true do
        local v31

        v30, v31 = v28(v29, v30)

        if v30 == nil then
            break
        end
        if v31:IsA('BasePart') then
            v31.CanCollide = false
        end
    end
end

v18:Toggle({
    Title = 'Noclip',
    Desc = 'Walk through walls',
    Icon = 'git-merge',
    Type = 'Checkbox',
    Value = false,
    Callback = function(p33)
        u12 = p33

        if p33 then
            u26 = _RunService.Stepped:Connect(function()
                if _LocalPlayer.Character then
                    u32(_LocalPlayer.Character)
                end
            end)
        elseif u26 then
            u26:Disconnect()

            u26 = nil
        end
    end,
})
v18:Toggle({
    Title = 'Infinite Jump',
    Desc = 'Jump infinitely in air',
    Icon = 'move',
    Type = 'Checkbox',
    Value = false,
    Callback = function(p34)
        u13 = p34
    end,
})
_UserInputService.JumpRequest:Connect(function()
    if u13 then
        local _Character = _LocalPlayer.Character
        local v36 = _Character and _Character:FindFirstChildOfClass('Humanoid')

        if v36 then
            v36:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)
v18:Toggle({
    Title = 'Fast Interact',
    Desc = 'Instant button presses',
    Icon = 'zap',
    Type = 'Checkbox',
    Value = false,
    Callback = function(p37)
        u14 = p37
    end,
})
_ProximityPromptService.PromptButtonHoldBegan:Connect(function(p38)
    if u14 then
        fireproximityprompt(p38)
    end
end)
v18:Toggle({
    Title = 'Auto Interact',
    Desc = 'Automatically interact with prompts',
    Icon = 'repeat',
    Type = 'Checkbox',
    Value = false,
    Callback = function(p39)
        u15 = p39
    end,
})
_ProximityPromptService.PromptShown:Connect(function(p40)
    if u15 then
        task.wait(0.05)
        pcall(function()
            fireproximityprompt(p40)
        end)
    end
end)

local v41 = v1:Tab({
    Title = 'Movement',
    Icon = 'move',
    Locked = false,
})

v41:Button({
    Title = 'Discord',
    Desc = 'discord.gg/SYX99GChEE',
    Icon = 'users',
    Callback = function()
        print('Discord: discord.gg/SYX99GChEE')
    end,
})
v41:Slider({
    Title = 'WalkSpeed',
    Desc = 'Adjust walking speed',
    Step = 1,
    Value = {
        Min = 1,
        Max = 500,
        Default = 16,
    },
    Callback = function(p42)
        local v43 = _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('Humanoid')

        if v43 then
            v43.WalkSpeed = p42
        end
    end,
})
v41:Slider({
    Title = 'JumpPower',
    Desc = 'Adjust jump power',
    Step = 1,
    Value = {
        Min = 1,
        Max = 500,
        Default = 50,
    },
    Callback = function(p44)
        local v45 = _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('Humanoid')

        if v45 then
            v45.JumpPower = p44
        end
    end,
})
v41:Input({
    Title = 'Set WalkSpeed',
    Desc = 'Enter a value (1-1000)',
    Placeholder = 'Enter speed value',
    Callback = function(p46)
        local v47 = tonumber(p46)
        local v48 = v47 and _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('Humanoid')

        if v48 then
            v48.WalkSpeed = math.clamp(v47, 1, 1000)
        end
    end,
})

local v49 = v1:Tab({
    Title = 'ESP',
    Icon = 'eye',
    Locked = false,
})
local u50 = false
local u51 = false
local u52 = false
local u53 = false
local u54 = {}
local u55 = {}

v49:Toggle({
    Title = 'Highlight 1 (Green)',
    Desc = 'Green highlight on players',
    Icon = 'circle',
    Type = 'Checkbox',
    Value = false,
    Callback = function(p56)
        u50 = p56

        if p56 then
            local v57 = _Players
            local v58, v59, v60 = ipairs(v57:GetPlayers())

            while true do
                local v61

                v60, v61 = v58(v59, v60)

                if v60 == nil then
                    break
                end
                if v61 ~= _LocalPlayer and v61.Character then
                    local _Highlight = Instance.new('Highlight')

                    _Highlight.Name = 'HL1'
                    _Highlight.FillColor = Color3.fromRGB(0, 255, 0)
                    _Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                    _Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    _Highlight.Parent = v61.Character
                end
            end
        else
            local v63 = _Players
            local v64, v65, v66 = ipairs(v63:GetPlayers())

            while true do
                local v67

                v66, v67 = v64(v65, v66)

                if v66 == nil then
                    break
                end
                if v67.Character then
                    local _HL1 = v67.Character:FindFirstChild('HL1')

                    if _HL1 then
                        _HL1:Destroy()
                    end
                end
            end
        end
    end,
})

local function u70()
    local _Line = Drawing.new('Line')

    _Line.Color = Color3.fromRGB(0, 255, 0)
    _Line.Thickness = 2
    _Line.Transparency = 1

    return _Line
end

v49:Toggle({
    Title = 'Tracer 1',
    Desc = 'Line from bottom to players',
    Icon = 'arrow-down',
    Type = 'Checkbox',
    Value = false,
    Callback = function(p71)
        u53 = p71

        if not p71 then
            local v72, v73, v74 = pairs(u55)

            while true do
                local v75, v76 = v72(v73, v74)

                if v75 == nil then
                    break
                end

                local v77, v78, v79 = pairs(v76)

                v74 = v75

                while true do
                    local v80

                    v79, v80 = v77(v78, v79)

                    if v79 == nil then
                        break
                    end

                    v80:Remove()
                end

                u55[v75] = nil
            end
        end
    end,
})
_RunService.RenderStepped:Connect(function()
    if u53 then
        local v81 = _Players
        local v82, v83, v84 = ipairs(v81:GetPlayers())

        while true do
            local v85

            v84, v85 = v82(v83, v84)

            if v84 == nil then
                break
            end
            if v85 ~= _LocalPlayer and v85.Character then
                if not u55[v85] then
                    u55[v85] = {
                        u70(),
                    }
                end

                local _HumanoidRootPart = v85.Character:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart then
                    local v87, v88 = _CurrentCamera:WorldToViewportPoint(_HumanoidRootPart.Position)
                    local v89 = u55[v85][1]

                    v89.Visible = v88
                    v89.From = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y)
                    v89.To = Vector2.new(v87.X, v87.Y)
                end
            end
        end
    end
end)
v49:Toggle({
    Title = 'Highlight 2 (Yellow)',
    Desc = 'Yellow highlight with red outline',
    Icon = 'circle',
    Type = 'Checkbox',
    Value = false,
    Callback = function(p90)
        u51 = p90

        local v91 = _Players
        local v92, v93, v94 = ipairs(v91:GetPlayers())

        while true do
            local v95

            v94, v95 = v92(v93, v94)

            if v94 == nil then
                break
            end
            if v95.Character then
                local _HL2 = v95.Character:FindFirstChild('HL2')

                if p90 then
                    if not _HL2 then
                        local _Highlight2 = Instance.new('Highlight')

                        _Highlight2.Name = 'HL2'
                        _Highlight2.FillColor = Color3.fromRGB(255, 255, 0)
                        _Highlight2.OutlineColor = Color3.fromRGB(255, 0, 0)
                        _Highlight2.Parent = v95.Character
                    end
                elseif _HL2 then
                    _HL2:Destroy()
                end
            end
        end
    end,
})

local function u99()
    local _Line2 = Drawing.new('Line')

    _Line2.Color = Color3.fromRGB(0, 170, 255)
    _Line2.Thickness = 2
    _Line2.Transparency = 1

    return _Line2
end

v49:Toggle({
    Title = 'Tracer 2',
    Desc = 'Line from you to players',
    Icon = 'arrow-right',
    Type = 'Checkbox',
    Value = false,
    Callback = function(p100)
        u52 = p100

        if not p100 then
            local v101, v102, v103 = pairs(u54)

            while true do
                local v104

                v103, v104 = v101(v102, v103)

                if v103 == nil then
                    break
                end

                v104:Remove()
            end

            u54 = {}
        end
    end,
})
_RunService.RenderStepped:Connect(function()
    if u52 then
        local _Character2 = _LocalPlayer.Character

        if _Character2 then
            local _HumanoidRootPart2 = _Character2:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart2 then
                local v107 = _CurrentCamera:WorldToViewportPoint(_HumanoidRootPart2.Position)
                local v108 = _Players
                local v109, v110, v111 = ipairs(v108:GetPlayers())

                while true do
                    local v112

                    v111, v112 = v109(v110, v111)

                    if v111 == nil then
                        break
                    end
                    if v112 ~= _LocalPlayer and v112.Character then
                        local _HumanoidRootPart3 = v112.Character:FindFirstChild('HumanoidRootPart')

                        if _HumanoidRootPart3 then
                            if not u54[v112] then
                                u54[v112] = u99()
                            end

                            local v114, v115 = _CurrentCamera:WorldToViewportPoint(_HumanoidRootPart3.Position)

                            u54[v112].Visible = v115
                            u54[v112].From = Vector2.new(v107.X, v107.Y)
                            u54[v112].To = Vector2.new(v114.X, v114.Y)
                        end
                    end
                end
            end
        else
            return
        end
    else
        return
    end
end)

local v116, v117, v118 = ipairs({137826330724902, 128001665358186})
local u119 = _LocalPlayer
local v120 = _RunService
local v121 = false

while true do
    local v122

    v118, v122 = v116(v117, v118)

    if v118 == nil then
        break
    end
    if game.PlaceId == v122 then
        v121 = true

        break
    end
end

if v121 then
    local v123 = v1:Tab({
        Title = 'Scary Shawarma',
        Icon = 'coffee',
        Locked = false,
    })
    local u124 = false
    local u125 = Color3.fromRGB(0, 255, 0)
    local u126 = Color3.fromRGB(255, 0, 0)
    local u127 = Color3.fromRGB(0, 170, 255)

    local function u132()
        local v128, v129, v130 = ipairs(workspace:GetDescendants())

        while true do
            local v131

            v130, v131 = v128(v129, v130)

            if v130 == nil then
                break
            end
            if v131:IsA('Highlight') and v131.Name == 'HL' then
                v131:Destroy()
            end
            if v131:IsA('BoolValue') and v131.Name == 'ESP_HL' then
                v131:Destroy()
            end
        end
    end
    local function u137(p133, p134)
        if p133 and not p133:FindFirstChild('ESP_HL') then
            local _BoolValue = Instance.new('BoolValue')

            _BoolValue.Name = 'ESP_HL'
            _BoolValue.Parent = p133

            local _Highlight3 = Instance.new('Highlight')

            _Highlight3.Name = 'HL'
            _Highlight3.FillColor = p134
            _Highlight3.OutlineColor = p134
            _Highlight3.FillTransparency = 0.4
            _Highlight3.OutlineTransparency = 0
            _Highlight3.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            _Highlight3.Parent = p133
        end
    end

    v123:Toggle({
        Title = 'ESP Entities',
        Desc = 'Highlight game entities',
        Icon = 'ghost',
        Type = 'Checkbox',
        Value = false,
        Callback = function(p138)
            u124 = p138

            if not p138 then
                u132()
            end
        end,
    })
    v120.Heartbeat:Connect(function()
        if u124 then
            local _Hum = workspace:FindFirstChild('Hum')

            if _Hum then
                for v140 = 1, 24 do
                    local v141 = _Hum:FindFirstChild('Man' .. v140)

                    if v141 then
                        if v141:FindFirstChild('Man1') then
                            u137(v141.Man1, u125)
                        end
                    end
                end

                local _Man25santa = _Hum:FindFirstChild('Man25santa')

                if _Man25santa and _Man25santa:FindFirstChild('Man1') then
                    u137(_Man25santa.Man1, u125)
                end

                local _Cat = _Hum:FindFirstChild('Cat')

                if _Cat and _Cat:FindFirstChild('Man1') then
                    u137(_Cat.Man1, u125)
                end

                local _ManAN2 = _Hum:FindFirstChild('ManAN2')

                if _ManAN2 and _ManAN2:FindFirstChild('Man1') then
                    u137(_ManAN2.Man1, u125)
                end

                local _ManAN1 = _Hum:FindFirstChild('ManAN1')

                if _ManAN1 and _ManAN1:FindFirstChild('Man1') then
                    u137(_ManAN1.Man1, u127)
                end

                local v146, v147, v148 = ipairs({
                    'Internte',
                    'Mike',
                })

                while true do
                    local v149

                    v148, v149 = v146(v147, v148)

                    if v148 == nil then
                        break
                    end

                    local v150 = _Hum:FindFirstChild(v149)

                    if v150 and v150:FindFirstChild('Man1') then
                        u137(v150.Man1, u126)
                    end
                end

                for v151 = 1, 13 do
                    local v152 = _Hum:FindFirstChild('Anom' .. v151)

                    if v152 then
                        if v152:FindFirstChild('Man1') then
                            u137(v152.Man1, u126)
                        end
                    end
                end
                for v153 = 1, 13 do
                    local v154 = _Hum:FindFirstChild('Scream' .. v153)

                    if v154 then
                        u137(v154, u126)
                    end
                end

                local _Scream18 = _Hum:FindFirstChild('Scream18')

                if _Scream18 then
                    u137(_Scream18, u126)
                end

                local _Fail = workspace:FindFirstChild('Fail')

                if _Fail then
                    u137(_Fail, u126)
                end
            end
        else
            return
        end
    end)
    v123:Button({
        Title = 'TP to End (Die)',
        Desc = 'Teleport to black box area',
        Icon = 'skull',
        Callback = function()
            local _Character3 = u119.Character

            if _Character3 then
                local _HumanoidRootPart4 = _Character3:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart4 then
                    local _BlackBox = workspace:FindFirstChild('BlackBox')

                    if _BlackBox then
                        local v160 = _BlackBox:GetChildren()

                        if #v160 >= 10 then
                            local v161 = v160[10]

                            if v161:IsA('BasePart') then
                                _HumanoidRootPart4.CFrame = v161.CFrame + Vector3.new(0, 4, 0)
                            else
                                local v162 = v161:IsA('Model') and v161:FindFirstChildWhichIsA('BasePart', true)

                                if v162 then
                                    _HumanoidRootPart4.CFrame = v162.CFrame + Vector3.new(0, 4, 0)
                                end
                            end
                        end
                    end
                end
            else
                return
            end
        end,
    })
    v123:Button({
        Title = 'TP Home',
        Desc = 'Teleport to door base',
        Icon = 'home',
        Callback = function()
            local _Character4 = u119.Character

            if _Character4 then
                local _HumanoidRootPart5 = _Character4:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart5 then
                    local _Base = workspace:WaitForChild('Door'):WaitForChild('Base')

                    if _Base then
                        _HumanoidRootPart5.CFrame = _Base.CFrame + Vector3.new(0, 3, 0)
                    end
                end
            else
                return
            end
        end,
    })
    v123:Button({
        Title = 'TP to Trash',
        Desc = 'Stop the bus',
        Icon = 'trash-2',
        Callback = function()
            local _Character5 = u119.Character

            if _Character5 then
                local _HumanoidRootPart6 = _Character5:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart6 then
                    local _tr = workspace:WaitForChild('Street'):WaitForChild('tr')

                    if _tr then
                        if _tr:IsA('BasePart') then
                            _HumanoidRootPart6.CFrame = _tr.CFrame + Vector3.new(0, 3, 0)
                        else
                            local v169 = _tr:IsA('Model') and (_tr.PrimaryPart or _tr:FindFirstChildWhichIsA('BasePart', true))

                            if v169 then
                                _HumanoidRootPart6.CFrame = v169.CFrame + Vector3.new(0, 3, 0)
                            end
                        end
                    end
                end
            else
                return
            end
        end,
    })
    v123:Button({
        Title = 'Make Shawarma',
        Desc = 'Automatically make shawarma',
        Icon = 'utensils',
        Callback = function()
            local v170 = {
                workspace.Kit.Salad.Button.ProximityPrompt,
                workspace.Kit.Lavash.Button.ProximityPrompt,
                workspace.Kit.Cheese.Button.ProximityPrompt,
                workspace.Kebab.kebabmyaso['Kebab.040'].ProximityPrompt,
                workspace.Kit.Fry.Button.ProximityPrompt,
                workspace.Kit.Sauce.Button.ProximityPrompt,
                workspace.Kit.Board.ProximityPrompt,
                workspace.Kit.popcan.ProximityPrompt,
                workspace.Kit.Done.Lavash.ProximityPrompt,
            }
            local _Prompts = workspace.Cans.Prompts

            if _Prompts then
                for v172 = 28, 22, -1 do
                    local v173 = _Prompts:GetChildren()[v172]

                    if v173 then
                        if v173:IsA('ProximityPrompt') then
                            table.insert(v170, v173)
                        end
                    end
                end
                for v174 = 7, 5, -1 do
                    local v175 = _Prompts:GetChildren()[v174]

                    if v175 then
                        if v175:IsA('ProximityPrompt') then
                            table.insert(v170, v175)
                        end
                    end
                end

                local v176, v177, v178 = ipairs({
                    'popcan',
                    'popcan2',
                    'popcan3',
                    'popcan4',
                })

                while true do
                    local v179, v180 = v176(v177, v178)

                    if v179 == nil then
                        break
                    end

                    v178 = v179

                    local v181 = _Prompts:FindFirstChild(v180)

                    if v181 and v181:IsA('ProximityPrompt') then
                        table.insert(v170, v181)
                    end
                end
            end

            local v182, v183, v184 = ipairs(v170)

            while true do
                local u185

                v184, u185 = v182(v183, v184)

                if v184 == nil then
                    break
                end
                if u185 and u185:IsA('ProximityPrompt') then
                    u185.HoldDuration = 0
                    u185.MaxActivationDistance = 30
                    u185.RequiresLineOfSight = false

                    pcall(function()
                        fireproximityprompt(u185)
                    end)
                    task.wait(0.25)
                end
            end
        end,
    })
else
    v1:Tab({
        Title = 'Game Features',
        Icon = 'alert-circle',
        Locked = false,
    }):Label({
        Title = 'Game Not Supported',
        Desc = 'This game is not currently supported',
        Center = true,
    })
end

local v186 = v1:Tab({
    Title = 'Credits',
    Icon = 'heart',
    Locked = false,
})

v186:Label({
    Title = 'PhiPhai V2',
    Desc = 'by obi',
    Center = true,
})
v186:Button({
    Title = 'Join Discord',
    Desc = 'discord.gg/SYX99GChEE',
    Icon = 'message-circle',
    Callback = function()
        setclipboard('discord.gg/SYX99GChEE')
        print('Discord link copied to clipboard!')
    end,
})
v186:Label({
    Title = 'Features',
    Desc = 'Universal, Movement, ESP, Game Features',
    Center = true,
})
print('PhiPhai V2 WindUI Loaded!')
print('Discord: discord.gg/SYX99GChEE')
