
local u1 = nil
local _LocalPlayer = game:GetService('Players').LocalPlayer
local _ = game:GetService('Workspace').CurrentCamera

_LocalPlayer:GetMouse()

getgenv().PredictionBackUp = getgenv().Silent.Settings.Prediction

local u3 = workspace.CurrentCamera.ViewportSize * 0.5
local _ = game:GetService('Workspace').CurrentCamera

_LocalPlayer:GetMouse()

local _Circle = Drawing.new('Circle')

local function u5()
    _Circle.Radius = Silent.FOV.Size * 3.05
    _Circle.Visible = Silent.FOV.Enabled
    _Circle.Transparency = Silent.FOV.Transparency
    _Circle.Filled = Silent.FOV.Filled
    _Circle.Color = Silent.FOV.Color
    _Circle.Thickness = Silent.FOV.Thickness
    _Circle.Position = u3

    return _Circle
end
local function _(p6)
    return V3(p6.X, math.clamp(p6.Y, -5, 10), p6.Z)
end

local _Players = game:GetService('Players')
local _LocalPlayer2 = _Players.LocalPlayer
local v9 = _LocalPlayer2

_LocalPlayer2.GetMouse(v9)
game:GetService('Players')

local _ = game:GetService('Players').LocalPlayer

game:GetService('Players').LocalPlayer:GetMouse()

local _CurrentCamera = game:GetService('Workspace').CurrentCamera

local function u15(p11, p12)
    if not getgenv().Silent.Settings.WallCheck then
        return true
    end

    local _p = _CurrentCamera.CFrame.p
    local v14 = Ray.new(_p, p11 - _p)

    return game:GetService('Workspace'):FindPartOnRayWithIgnoreList(v14, p12) == nil
end
local function u25()
    closestDist = _Circle.Radius
    closestPlr = nil

    local v16 = _Players
    local v17, v18, v19 = pairs(v16:GetPlayers())

    while true do
        local u20

        v19, u20 = v17(v18, v19)

        if v19 == nil then
            break
        end

        pcall(function()
            local v21 = (u20 ~= _LocalPlayer2 and u20.Character and true or false) and (u20.Character:FindFirstChild('Humanoid') and u20.Character.Humanoid.Health > 0 and (u20.Character:FindFirstChild('HumanoidRootPart') or u20.Character.PrimaryPart))

            if v21 then
                local v22, v23 = _CurrentCamera:WorldToViewportPoint(v21.Position)

                if v23 then
                    local _magnitude = (Vector2.new(v22.X, v22.Y) - _Circle.Position).magnitude

                    if _magnitude < closestDist and u15(u20.Character.PrimaryPart.Position, {
                        game:GetService('Players').LocalPlayer,
                        u20.Character,
                    }) then
                        closestPlr = u20
                        closestDist = _magnitude
                    end
                end
            end
        end)
    end

    return closestPlr
end

game:GetService('RunService').PostSimulation:connect(function()
    u1 = u25()
end)
game:GetService('RunService').PostSimulation:connect(function()
    u5()
end)

local _Part = Instance.new('Part', game.Workspace)

function makemarker(p27, p28, p29, p30, p31)
    local _BillboardGui = Instance.new('BillboardGui', p27)

    _BillboardGui.Name = 'PP'
    _BillboardGui.Adornee = p28
    _BillboardGui.Size = UDim2.new(p30, p31, p30, p31)
    _BillboardGui.AlwaysOnTop = true

    local _Frame = Instance.new('Frame', _BillboardGui)

    _Frame.Size = UDim2.new(0, 0, 0, 0)
    _Frame.Transparency = 1
    _Frame.BackgroundTransparency = 1
    _Frame.BackgroundColor3 = p29

    local _UICorner = Instance.new('UICorner', _Frame)

    _UICorner.CornerRadius = UDim.new(0, 0)
    _UICorner.CornerRadius = UDim.new(0, 0)

    return _BillboardGui
end

task.spawn(function()
    _Part.Anchored = true
    _Part.CanCollide = false
    _Part.Size = Vector3.new(0, 0, 0)
    _Part.Transparency = 1

    makemarker(_Part, _Part, Color3.fromRGB(115, 0, 0), 1, 0)
end)
game:GetService('RunService').PreRender:connect(function()
    if u1 then
        if u1 ~= nil then
            if getgenv().Silent.Settings.Enabled and (getgenv().Silent.Settings.Visualize and u1.Character ~= nil) and u1.Character:FindFirstChild('HumanoidRootPart') or getgenv().Silent.Settings.Enabled and u1.Character ~= nil and u1.Character:FindFirstChild('HumanoidRootPart') then
                _Part.CFrame = CFrame.new(u1.Character.HumanoidRootPart.Position + u1.Character.HumanoidRootPart.Velocity * getgenv().PredictionBackUp)
            end

            pingvalue = game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValueString()
            split = string.split(pingvalue, '(')
            ping = tonumber(split[1])

            if getgenv().Silent.Settings.AutoPrediction == true then
                if ping <= 300 then
                    if ping <= 290 then
                        if ping <= 280 then
                            if ping <= 270 then
                                if ping <= 260 then
                                    if ping <= 250 then
                                        if ping <= 240 then
                                            if ping <= 230 then
                                                if ping <= 220 then
                                                    if ping <= 210 then
                                                        if ping <= 200 then
                                                            if ping <= 190 then
                                                                if ping <= 180 then
                                                                    if ping <= 180 then
                                                                        if ping <= 170 then
                                                                            if ping <= 160 then
                                                                                if ping <= 150 then
                                                                                    if ping <= 140 then
                                                                                        if ping <= 130 then
                                                                                            if ping <= 120 then
                                                                                                if ping <= 110 then
                                                                                                    if ping <= 100 then
                                                                                                        if ping <= 90 then
                                                                                                            if ping <= 80 then
                                                                                                                if ping <= 70 then
                                                                                                                    if ping <= 50 then
                                                                                                                        if ping <= 40 then
                                                                                                                            if ping <= 30 then
                                                                                                                                if ping <= 20 then
                                                                                                                                    if ping > 10 then
                                                                                                                                        getgenv().Silent.Settings.Prediction = 0.1287
                                                                                                                                    end
                                                                                                                                else
                                                                                                                                    getgenv().Silent.Settings.Prediction = 0.1312
                                                                                                                                end
                                                                                                                            else
                                                                                                                                getgenv().Silent.Settings.Prediction = 0.1312
                                                                                                                            end
                                                                                                                        else
                                                                                                                            getgenv().Silent.Settings.Prediction = 0.142
                                                                                                                        end
                                                                                                                    else
                                                                                                                        getgenv().Silent.Settings.Prediction = 0.14267
                                                                                                                    end
                                                                                                                else
                                                                                                                    getgenv().Silent.Settings.Prediction = 0.1642
                                                                                                                end
                                                                                                            else
                                                                                                                getgenv().Silent.Settings.Prediction = 0.1745
                                                                                                            end
                                                                                                        else
                                                                                                            getgenv().Silent.Settings.Prediction = 0.1749573
                                                                                                        end
                                                                                                    else
                                                                                                        getgenv().Silent.Settings.Prediction = 0.18533
                                                                                                    end
                                                                                                else
                                                                                                    getgenv().Silent.Settings.Prediction = 0.18642271
                                                                                                end
                                                                                            else
                                                                                                getgenv().Silent.Settings.Prediction = 0.1966
                                                                                            end
                                                                                        else
                                                                                            getgenv().Silent.Settings.Prediction = 0.12057
                                                                                        end
                                                                                    else
                                                                                        getgenv().Silent.Settings.Prediction = 0.25
                                                                                    end
                                                                                else
                                                                                    getgenv().Silent.Settings.Prediction = 0.271
                                                                                end
                                                                            else
                                                                                getgenv().Silent.Settings.Prediction = 0.2754
                                                                            end
                                                                        else
                                                                            getgenv().Silent.Settings.Prediction = 0.28
                                                                        end
                                                                    else
                                                                        getgenv().Silent.Settings.Prediction = 0.25291198328
                                                                    end
                                                                else
                                                                    getgenv().Silent.Settings.Prediction = 0.28291198328
                                                                end
                                                            else
                                                                getgenv().Silent.Settings.Prediction = 0.2911
                                                            end
                                                        else
                                                            getgenv().Silent.Settings.Prediction = 0.2915
                                                        end
                                                    else
                                                        getgenv().Silent.Settings.Prediction = 0.295
                                                    end
                                                else
                                                    getgenv().Silent.Settings.Prediction = 0.3
                                                end
                                            else
                                                getgenv().Silent.Settings.Prediction = 0.33
                                            end
                                        else
                                            getgenv().Silent.Settings.Prediction = 0.34
                                        end
                                    else
                                        getgenv().Silent.Settings.Prediction = 0.3148
                                    end
                                else
                                    getgenv().Silent.Settings.Prediction = 0.4158
                                end
                            else
                                getgenv().Silent.Settings.Prediction = 0.4385
                            end
                        else
                            getgenv().Silent.Settings.Prediction = 0.44
                        end
                    else
                        getgenv().Silent.Settings.Prediction = 0.422
                    end
                else
                    getgenv().Silent.Settings.Prediction = 0.434
                end
            end
        else
            _Part.CFrame = CFrame.new(0, 9999, 0)
        end
    else
        _Part.CFrame = CFrame.new(0, 9999, 0)

        return
    end
end)

local v35 = getrawmetatable(game)
local ___namecall = v35.__namecall

setreadonly(v35, false)

v35.__namecall = newcclosure(function(...)
    local v37 = {...}

    if u1 == nil or (not Silent.Settings.Enabled or (getnamecallmethod() ~= 'FireServer' or not table.find({
        'UpdateMousePos',
        'GetMousePos',
        'MousePos',
        'MOUSE',
        'MousePosUpdate',
    }, v37[2]))) then
        return ___namecall(...)
    end

    v37[3] = u1.Character[Silent.Settings.AimPart].CFrame.Position + u1.Character.HumanoidRootPart.AssemblyLinearVelocity * getgenv().Silent.Settings.Prediction

    return ___namecall(unpack(v37))
end)
