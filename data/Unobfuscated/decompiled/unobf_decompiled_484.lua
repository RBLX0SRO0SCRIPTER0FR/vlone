
task.wait(0.5)
pcall(function()
    memorystats.restore('Gui')
end)

local v1 = cloneref(game:GetService('Workspace'))

cloneref(game:GetService('RunService'))
cloneref(game:GetService('Players'))

local _CoreGui = game:GetService('CoreGui')
local u3 = cloneref(game:GetService('Lighting'))
local u4 = loadstring(game:HttpGet('https://raw.githubusercontent.com/BurnHubz/eclipse/refs/heads/main/Skyboxes.lua', true))()
local u5 = {
    aimbot = {target = nil},
    functions = {},
}
local _aimbot = getgenv().MYSTERIUM.aimbot
local _ESP = getgenv().MYSTERIUM.ESP
local _ = _ESP.Connections

game:GetService('RunService')

local _Players = game:GetService('Players')

game:GetService('UserInputService')

local _LocalPlayer = _Players.LocalPlayer
local _CurrentCamera = game.Workspace.CurrentCamera
local _CurrentCamera2 = v1.CurrentCamera
local u12 = tick()
local _ = _Players.LocalPlayer
local _ = game.FindFirstChild
local u13 = {
    ['Wooden Bow'] = 'http://inxel.pro/MYSTERIUM/Assets/Wooden%20Bow.png',
    Crossbow = 'http://inxel.pro/MYSTERIUM/Assets/Crossbow.png',
    ['Salvaged SMG'] = 'http://inxel.pro/MYSTERIUM/Assets/Salvaged%20SMG.png',
    ['Salvaged AK47'] = 'http://inxel.pro/MYSTERIUM/Assets/Salvaged%20AK47.png',
    ['Salvaged AK74u'] = 'http://inxel.pro/MYSTERIUM/Assets/Salvaged%20AK74u.png',
    ['Salvaged M14'] = 'http://inxel.pro/MYSTERIUM/Assets/Salvaged%20M14.png',
    ['Salvaged Python'] = 'http://inxel.pro/MYSTERIUM/Assets/Salvaged%20Python.png',
    ['Military PKM'] = 'http://inxel.pro/MYSTERIUM/Assets/Military%20PKM.png',
    ['Military M4A1'] = 'http://inxel.pro/MYSTERIUM/Assets/Military%20M4A1.png',
    ["Bruno's M4A1"] = 'http://inxel.pro/MYSTERIUM/Assets/Bruno%27s%20M4A1.png',
    ['Military Barrett'] = 'http://inxel.pro/MYSTERIUM/Assets/Military%20Barrett.png',
    ['Salvaged Skorpion'] = 'http://inxel.pro/MYSTERIUM/Assets/Salvaged%20Skorpion.png',
    ['Salvaged Pump Action'] = 'http://inxel.pro/MYSTERIUM/Assets/Salvaged%20Pump%20Action.png',
    ['Military AA12'] = 'http://inxel.pro/MYSTERIUM/Assets/Military%20AA12.png',
    ['Salvaged Break Action'] = 'http://inxel.pro/MYSTERIUM/Assets/Salvaged%20Break%20Action.png',
    ['Salvaged Pipe Rifle'] = 'http://inxel.pro/MYSTERIUM/Assets/Salvaged%20Pipe%20Rifle.png',
    ['Salvaged P250'] = 'http://inxel.pro/MYSTERIUM/Assets/Salvaged%20P250.png',
    ['Nail Gun'] = 'http://inxel.pro/MYSTERIUM/Assets/Nail%20Gun.png',
    ['Military USP'] = 'http://inxel.pro/MYSTERIUM/Assets/Military%20USP.png',
    ['Candy Cane'] = 'http://inxel.pro/MYSTERIUM/Assets/Candy%20Cane.png',
    ['Bone Tool'] = 'http://inxel.pro/MYSTERIUM/Assets/Bone%20Tool.png',
    Machete = 'http://inxel.pro/MYSTERIUM/Assets/Machete.png',
    ['Iron Shard Hatchet'] = 'http://inxel.pro/MYSTERIUM/Assets/Iron%20Shard%20Hatchet.png',
    ['Iron Shard Pickaxe'] = 'http://inxel.pro/MYSTERIUM/Assets/Iron%20Shard%20Pickaxe.png',
    ['Stone Hatchet'] = 'http://inxel.pro/MYSTERIUM/Assets/Stone%20Hatchet.png',
    ['Stone Pickaxe'] = 'http://inxel.pro/MYSTERIUM/Assets/Stone%20Pickaxe.png',
    ['Steel Axe'] = 'http://inxel.pro/MYSTERIUM/Assets/Steel%20Axe.png',
    ['Steel Pickaxe'] = 'http://inxel.pro/MYSTERIUM/Assets/Steel%20Pickaxe.png',
    ['Saw Bat'] = 'http://inxel.pro/MYSTERIUM/Assets/Saw%20Bat.png',
    ['Salvaged Shovel'] = 'http://inxel.pro/MYSTERIUM/Assets/Salvaged%20Shovel.png',
    ['Steel Shovel'] = 'http://inxel.pro/MYSTERIUM/Assets/Steel%20Shovel.png',
    ['Mining Drill'] = 'http://inxel.pro/MYSTERIUM/Assets/Mining%20Drill.png',
    Chainsaw = 'http://inxel.pro/MYSTERIUM/Assets/Chainsaw.png',
    ['Wooden Spear'] = 'http://inxel.pro/MYSTERIUM/Assets/Wooden%20Spear.png',
    ['Timed Charge'] = 'http://inxel.pro/MYSTERIUM/Assets/Timed%20Charge.png',
    ['Small Medkit'] = 'http://inxel.pro/MYSTERIUM/Assets/Small%20Medkit.png',
    ['Military Grenade'] = 'http://inxel.pro/MYSTERIUM/Assets/Military%20Grenade.png',
    ['Care Package Signal'] = 'http://inxel.pro/MYSTERIUM/Assets/Care%20Package%20Signal.png',
    ['Dynamite Bundle'] = 'http://inxel.pro/MYSTERIUM/Assets/Dynamite%20Bundle.png',
    ['Dynamite Stick'] = 'http://inxel.pro/MYSTERIUM/Assets/Dynamite%20Stick.png',
}
local u33 = {
    Create = function(_, p14, p15)
        if typeof(p14) == 'string' then
            p14 = Instance.new(p14) or p14
        end

        local v16, v17, v18 = pairs(p15)

        while true do
            local v19

            v18, v19 = v16(v17, v18)

            if v18 == nil then
                break
            end

            p14[v18] = v19
        end

        return p14
    end,
    GetPlayerTool = function(_, p20)
        local v21, v22, v23 = pairs(p20:GetChildren())

        while true do
            local v24

            v23, v24 = v21(v22, v23)

            if v23 == nil then
                break
            end
            if v24.Name ~= 'HolsterModel' and (v24:IsA('Model') and (v24.Name ~= 'Hair' and (v24:FindFirstChild('Detail') or (v24:FindFirstChild('Main') or (v24:FindFirstChild('Handle') or (v24:FindFirstChild('Attachments') or (v24:FindFirstChild('ArrowAttach') or v24:FindFirstChild('Attach')))))))) and v24.PrimaryPart then
                return v24.Name
            end
        end

        return 'none'
    end,
    GetPlayerToolImg = function(_, p25)
        local v26, v27, v28 = pairs(p25:GetChildren())

        while true do
            local v29

            v28, v29 = v26(v27, v28)

            if v28 == nil then
                break
            end
            if v29.Name ~= 'HolsterModel' and (v29:IsA('Model') and (v29.Name ~= 'Hair' and (v29:FindFirstChild('Detail') or (v29:FindFirstChild('Main') or (v29:FindFirstChild('Handle') or (v29:FindFirstChild('Attachments') or (v29:FindFirstChild('ArrowAttach') or v29:FindFirstChild('Attach')))))))) and v29.PrimaryPart then
                return u13[v29.Name]
            end
        end

        return nil
    end,
    FadeOutOnDist = function(_, p30, p31)
        local v32 = math.max(0.1, 1 - p31 / _ESP.MaxDistance)

        if p30:IsA('TextLabel') then
            p30.TextTransparency = 1 - v32
        elseif p30:IsA('ImageLabel') then
            p30.ImageTransparency = 1 - v32
        elseif p30:IsA('UIStroke') then
            p30.Transparency = 1 - v32
        elseif p30:IsA('Frame') and (p30 == Healthbar or p30 == BehindHealthbar) then
            p30.BackgroundTransparency = 1 - v32
        elseif p30:IsA('Frame') then
            p30.BackgroundTransparency = 1 - v32
        elseif p30:IsA('Highlight') then
            p30.FillTransparency = 1 - v32
            p30.OutlineTransparency = 1 - v32
        end
    end,
}
local v34 = u33
local u35 = u33.Create(v34, 'ScreenGui', {
    Parent = _CoreGui,
    Name = 'ESPHolder',
})

local function u37(p36)
    if u35:FindFirstChild(p36.Name) then
        u35[p36.Name]:Destroy()
    end
end
local function u65(p38)
    coroutine.wrap(u37)(p38)

    local _TextLabel = u33:Create('TextLabel', {
        Parent = u35,
        Position = UDim2.new(0.5, 0, 0, -11),
        Size = UDim2.new(0, 100, 0, 20),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        Font = Enum.Font.Code,
        TextSize = _ESP.FontSize,
        TextStrokeTransparency = 0,
        TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
        RichText = true,
    })
    local _TextLabel2 = u33:Create('TextLabel', {
        Parent = u35,
        Position = UDim2.new(0.5, 0, 0, 11),
        Size = UDim2.new(0, 100, 0, 20),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        Font = Enum.Font.Code,
        TextSize = _ESP.FontSize,
        TextStrokeTransparency = 0,
        TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
        RichText = true,
    })
    local _TextLabel3 = u33:Create('TextLabel', {
        Parent = u35,
        Position = UDim2.new(0.5, 0, 0, 31),
        Size = UDim2.new(0, 100, 0, 20),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        Font = Enum.Font.Code,
        TextSize = _ESP.FontSize,
        TextStrokeTransparency = 0,
        TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
        RichText = true,
    })
    local _Frame = u33:Create('Frame', {
        Parent = u35,
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 0.75,
        BorderSizePixel = 0,
    })
    local _UIStroke = u33:Create('UIStroke', {
        Parent = _Frame,
        Enabled = _ESP.Drawing.Boxes.Gradient,
        Transparency = 0,
        Color = Color3.fromRGB(255, 255, 255),
        LineJoinMode = Enum.LineJoinMode.Miter,
    })
    local _Frame2 = u33:Create('Frame', {
        Parent = u35,
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 0,
    })
    local _Frame3 = u33:Create('Frame', {
        Parent = u35,
        ZIndex = -1,
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        BackgroundTransparency = 0,
    })

    u33:Create('UIGradient', {
        Parent = _Frame2,
        Enabled = _ESP.Drawing.Healthbar.Gradient,
        Rotation = -90,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, _ESP.Drawing.Healthbar.GradientRGB1),
            ColorSequenceKeypoint.new(0.5, _ESP.Drawing.Healthbar.GradientRGB2),
            ColorSequenceKeypoint.new(1, _ESP.Drawing.Healthbar.GradientRGB3),
        }),
    })

    local _TextLabel4 = u33:Create('TextLabel', {
        Parent = u35,
        Position = UDim2.new(0.5, 0, 0, 31),
        Size = UDim2.new(0, 100, 0, 20),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        Font = Enum.Font.Code,
        TextSize = _ESP.FontSize,
        TextStrokeTransparency = 0,
        TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
    })
    local _ImageLabel = u33:Create('ImageLabel', {
        Parent = u35,
        BackgroundTransparency = 1,
        BorderColor3 = Color3.fromRGB(0, 0, 0),
        BorderSizePixel = 0,
        Size = UDim2.new(0, 40, 0, 40),
    })

    u33:Create('UIGradient', {
        Parent = _ImageLabel,
        Rotation = -90,
        Enabled = _ESP.Drawing.Weapons.Gradient,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, _ESP.Drawing.Weapons.GradientRGB1),
            ColorSequenceKeypoint.new(1, _ESP.Drawing.Weapons.GradientRGB2),
        }),
    })

    local _TextLabel5 = u33:Create('TextLabel', {
        Parent = u35,
        Position = UDim2.new(1, 0, 0, 0),
        Size = UDim2.new(0, 100, 0, 20),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        Font = Enum.Font.Code,
        TextSize = _ESP.FontSize,
        TextStrokeTransparency = 0,
        TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
    })
    local _TextLabel6 = u33:Create('TextLabel', {
        Parent = u35,
        Position = UDim2.new(1, 0, 0, 0),
        Size = UDim2.new(0, 100, 0, 20),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        Font = Enum.Font.Code,
        TextSize = _ESP.FontSize,
        TextStrokeTransparency = 0,
        TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
    })

    local function v64()
        local u50 = nil

        local function u51()
            _Frame.Visible = false
            _TextLabel.Visible = false
            _TextLabel2.Visible = false
            _TextLabel3.Visible = false
            _Frame2.Visible = false
            _Frame3.Visible = false
            _TextLabel4.Visible = false
            _ImageLabel.Visible = false
            _TextLabel5.Visible = false
            _TextLabel6.Visible = false

            if not p38 then
                u35:Destroy()
                u50:Disconnect()
            end
        end

        local _ = game:GetService('RunService').RenderStepped:Connect(function()
            if p38.Character and p38.Character:FindFirstChild('HumanoidRootPart') then
                local _HumanoidRootPart = p38.Character.HumanoidRootPart
                local _Humanoid = p38.Character:WaitForChild('Humanoid')
                local v54, v55 = _CurrentCamera2:WorldToScreenPoint(_HumanoidRootPart.Position)
                local v56 = (_CurrentCamera2.CFrame.Position - _HumanoidRootPart.Position).Magnitude / 3.5714285714

                if v55 and v56 <= _ESP.MaxDistance then
                    local v57 = _HumanoidRootPart.Size.Y * _CurrentCamera2.ViewportSize.Y / (v54.Z * 2)
                    local v58 = 3 * v57
                    local v59 = 4.5 * v57

                    if _ESP.FadeOut.OnDistance then
                        u33:FadeOutOnDist(_Frame, v56)
                        u33:FadeOutOnDist(_UIStroke, v56)
                        u33:FadeOutOnDist(_TextLabel, v56)
                        u33:FadeOutOnDist(_TextLabel2, v56)
                        u33:FadeOutOnDist(_TextLabel3, v56)
                        u33:FadeOutOnDist(_Frame2, v56)
                        u33:FadeOutOnDist(_Frame3, v56)
                        u33:FadeOutOnDist(_TextLabel4, v56)
                        u33:FadeOutOnDist(_ImageLabel, v56)
                        u33:FadeOutOnDist(_TextLabel5, v56)
                        u33:FadeOutOnDist(_TextLabel6, v56)
                    end
                    if _ESP.TeamCheck and p38 ~= _LocalPlayer and (_LocalPlayer.Team ~= p38.Team and p38.Team or not (_LocalPlayer.Team or p38.Team)) and p38.Character and (p38.Character:FindFirstChild('HumanoidRootPart') and p38.Character:FindFirstChild('Humanoid')) then
                        _Frame.Position = UDim2.new(0, v54.X - v58 / 2, 0, v54.Y - v59 / 2)
                        _Frame.Size = UDim2.new(0, v58, 0, v59)
                        _Frame.Visible = _ESP.Drawing.Boxes.Full.Enabled

                        if _ESP.Drawing.Boxes.Filled.Enabled then
                            _Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)

                            if _ESP.Drawing.Boxes.GradientFill then
                                _Frame.BackgroundTransparency = _ESP.Drawing.Boxes.Filled.Transparency
                            else
                                _Frame.BackgroundTransparency = 1
                            end

                            _Frame.BorderSizePixel = 1
                        else
                            _Frame.BackgroundTransparency = 1
                        end

                        u12 = tick()

                        local v60 = _Humanoid.Health / _Humanoid.MaxHealth

                        _Frame2.Visible = _ESP.Drawing.Healthbar.Enabled
                        _Frame2.Position = UDim2.new(0, v54.X - v58 / 2 - 6, 0, v54.Y - v59 / 2 + v59 * (1 - v60))
                        _Frame2.Size = UDim2.new(0, _ESP.Drawing.Healthbar.Width, 0, v59 * v60)
                        _Frame3.Visible = _ESP.Drawing.Healthbar.Enabled
                        _Frame3.Position = UDim2.new(0, v54.X - v58 / 2 - 6, 0, v54.Y - v59 / 2)
                        _Frame3.Size = UDim2.new(0, _ESP.Drawing.Healthbar.Width, 0, v59)

                        if _ESP.Drawing.Healthbar.HealthText then
                            local v61 = math.floor(_Humanoid.Health / _Humanoid.MaxHealth * 100)

                            _TextLabel4.Position = UDim2.new(0, v54.X - v58 / 2 - 6, 0, v54.Y - v59 / 2 + v59 * (1 - v61 / 100) + 3)
                            _TextLabel4.Text = tostring(v61)
                            _TextLabel4.Visible = _Humanoid.Health < _Humanoid.MaxHealth

                            if _ESP.Drawing.Healthbar.Lerp then
                                _TextLabel4.TextColor3 = v60 >= 0.75 and Color3.fromRGB(0, 255, 0) or (v60 >= 0.5 and Color3.fromRGB(255, 255, 0) or (0.25 <= v60 and Color3.fromRGB(255, 170, 0) or Color3.fromRGB(255, 0, 0)))
                            else
                                _TextLabel4.TextColor3 = _ESP.Drawing.Healthbar.HealthTextRGB
                            end
                        end

                        _TextLabel.Visible = _ESP.Drawing.Names.Enabled
                        _TextLabel.Text = string.format('%s', p38.Name)
                        _TextLabel.Position = UDim2.new(0, v54.X, 0, v54.Y - v59 / 2 - 9)

                        if _ESP.Drawing.Distances.Enabled then
                            if _ESP.Drawing.Distances.Position ~= 'Bottom' then
                                if _ESP.Drawing.Distances.Position == 'Text' then
                                    _TextLabel3.Position = UDim2.new(0, v54.X, 0, v54.Y + v59 / 2 + 8)
                                    _ImageLabel.Position = UDim2.new(0, v54.X - 21, 0, v54.Y + v59 / 2 + 5)
                                    _TextLabel2.Visible = false
                                    _TextLabel.Text = string.format('%s [%d]', p38.Name, math.floor(v56))
                                    _TextLabel.Visible = _ESP.Drawing.Names.Enabled
                                end
                            else
                                _TextLabel3.Position = UDim2.new(0, v54.X, 0, v54.Y + v59 / 2 + 18)
                                _ImageLabel.Position = UDim2.new(0, v54.X - 21, 0, v54.Y + v59 / 2 + 15)
                                _TextLabel2.Position = UDim2.new(0, v54.X, 0, v54.Y + v59 / 2 + 7)
                                _TextLabel2.Text = string.format('%d meters', math.floor(v56))
                                _TextLabel2.Visible = true
                            end
                        end

                        local v62 = u33:GetPlayerTool(p38.Character)

                        _TextLabel3.Text = _ESP.Drawing.Weapons.Enabled and string.format('[<font color="rgb(%d, %d, %d)">' .. v62 .. '</font>]', _ESP.Drawing.Weapons.WeaponTextRGB.R * 255, _ESP.Drawing.Weapons.WeaponTextRGB.G * 255, _ESP.Drawing.Weapons.WeaponTextRGB.B * 255) or ''
                        _TextLabel3.Visible = _ESP.Drawing.Weapons.Enabled

                        local v63 = u33:GetPlayerToolImg(p38.Character)

                        _ImageLabel.ImageColor3 = _ESP.Drawing.Weapons.RGB

                        if v63 then
                            _ImageLabel.Visible = _ESP.Drawing.Weapons.Icons
                            _ImageLabel.Image = v63
                        else
                            _ImageLabel.Visible = false
                        end
                    else
                        u51()
                    end
                else
                    u51()
                end
            else
                u51()
            end
        end)
    end

    coroutine.wrap(v64)()
end

local v66, v67, v68 = pairs(game:GetService('Players'):GetPlayers())
local u69 = _LocalPlayer

while true do
    local v70

    v68, v70 = v66(v67, v68)

    if v68 == nil then
        break
    end
    if v70.Name ~= u69.Name then
        coroutine.wrap(u65)(v70)
    end
end

game:GetService('Players').PlayerAdded:Connect(function(p71)
    coroutine.wrap(u65)(p71)
end)

local _Circle = Drawing.new('Circle')
local _fov_circle = _aimbot.fov_circle
local v74 = Color3.fromRGB(255, 255, 255)

_Circle.Thickness = 1
_Circle.Color = v74
_Circle.Visible = _fov_circle

local _Circle2 = Drawing.new('Circle')
local v76 = Color3.fromRGB(255, 255, 255)

_Circle2.Filled = true
_Circle2.Radius = 2
_Circle2.Visible = true
_Circle2.Color = v76

function u5.functions.closest_to_mouse(_)
    local _huge = math.huge
    local _TeamColor = u69.TeamColor
    local v79 = _aimbot.fov_circle and _aimbot.radius or 0
    local v80, v81, v82 = ipairs(game:GetService('Players'):GetPlayers())
    local v83 = nil

    while true do
        local v84

        v82, v84 = v80(v81, v82)

        if v82 == nil then
            break
        end
        if v84 ~= u69 and v84.Character then
            local _Humanoid2 = v84.Character:FindFirstChild('Humanoid')
            local _HumanoidRootPart2 = v84.Character:FindFirstChild('HumanoidRootPart')
            local _Head = v84.Character:FindFirstChild('Head')

            if _Humanoid2 and (_Humanoid2.Health > 0 and (_HumanoidRootPart2 and _Head)) then
                local v88, v89 = _CurrentCamera:WorldToViewportPoint(v84.Character[_aimbot.bone].Position)

                if v89 then
                    local _TeamColor2 = v84.TeamColor
                    local v91 = Vector2.new(v88.X, v88.Y) - game:GetService('UserInputService'):GetMouseLocation()

                    if u69.Character:FindFirstChild('HumanoidRootPart') and v84.Character:FindFirstChild('HumanoidRootPart') then
                        local _Magnitude = v91.Magnitude

                        if (_aimbot.distance == 0 or (v84.Character.HumanoidRootPart.Position - u69.Character.HumanoidRootPart.Position).Magnitude / 3.5714285714 < _aimbot.distance) and (_Magnitude <= _huge and (not _TeamColor or (not _TeamColor2 or (not _aimbot.teamcheck or _TeamColor2 ~= _TeamColor)))) then
                            if not _aimbot.fov_circle or _Magnitude <= v79 then
                                v83 = v84
                                _huge = _Magnitude
                            end
                        end
                    end
                end
            end
        end
    end

    return v83
end

game:GetService('UserInputService').InputBegan:Connect(function(p93)
    if p93.UserInputType == Enum.UserInputType.MouseButton2 and _aimbot.enabled then
        while p93.UserInputState ~= Enum.UserInputState.End do
            local _aimbot2 = u5.functions.closest_to_mouse('aimbot')

            if _aimbot2 then
                u5.aimbot.target = _aimbot2

                break
            end

            task.wait()
        end
    end
end)
game:GetService('UserInputService').InputEnded:Connect(function(p95)
    if p95.UserInputType == Enum.UserInputType.MouseButton2 then
        u5.aimbot.target = nil
    end
end)
game:GetService('RunService').RenderStepped:Connect(function()
    if MYSTERIUM.aimbot.enabled then
        local _aimbot3 = MYSTERIUM.aimbot
        local _target = u5.aimbot.target

        u5.functions.closest_to_mouse('aimbot')

        if _target and _target.Character and _target.Character:FindFirstChild(_aimbot3.bone) then
            local _Character = _target.Character
            local v99 = _Character[_aimbot3.bone] or _Character:FindFirstChild('Head')
            local _Position = v99.Position
            local v101 = v99.Velocity or Vector3.new(0, 0, 0)
            local _CurrentCamera3 = workspace.CurrentCamera
            local _Position2 = _CurrentCamera3.CFrame.Position
            local v104 = _aimbot3.bulletSpeed or 1000
            local v105 = _aimbot3.Shake or 0
            local v106 = _aimbot3.speed or 0.2

            if _aimbot3.autoprediction then
                _Position = _Position + Vector3.new(v101.X, 0, v101.Z) * ((_Position - _Position2).Magnitude / v104)
            end

            local v107 = _Position + Vector3.new(math.random(-v105, v105) / 100, 0, math.random(-v105, v105) / 100)
            local v108 = CFrame.lookAt(_Position2, v107)

            _CurrentCamera3.CFrame = _CurrentCamera3.CFrame:Lerp(v108, v106)
        end

        _Circle.Position = Vector2.new(game:GetService('UserInputService'):GetMouseLocation().X, game:GetService('UserInputService'):GetMouseLocation().Y)

        if _aimbot3.dynamic then
            _Circle.Radius = 0.65 / math.tan(math.rad(game.Workspace.Camera.FieldOfView / 2)) * _aimbot3.radius
        else
            _Circle.Radius = _aimbot3.radius
        end

        u3.Ambient = Color3.fromRGB(255, 255, 255)
        u3.OutdoorAmbient = Color3.fromRGB(255, 255, 255)

        local _CFrame = _CurrentCamera.CFrame

        _CurrentCamera.CFrame = _CFrame + (_CFrame.LookVector * -0.5 + _CFrame.RightVector * 0 + _CFrame.UpVector * 0)
        _Circle2.Position = Vector2.new(game:GetService('UserInputService'):GetMouseLocation().X, game:GetService('UserInputService'):GetMouseLocation().Y)

        local v110 = u3:FindFirstChildOfClass('Sky') or Instance.new('Sky', u3)
        local _Default = u4.Default
        local v112, v113, v114 = ipairs({
            'SkyboxBk',
            'SkyboxDn',
            'SkyboxFt',
            'SkyboxLf',
            'SkyboxRt',
            'SkyboxUp',
        })

        while true do
            local v115

            v114, v115 = v112(v113, v114)

            if v114 == nil then
                break
            end

            v110[v115] = 'rbxassetid://' .. _Default[v114]
        end

        u3.GlobalShadows = false
    end
end)
