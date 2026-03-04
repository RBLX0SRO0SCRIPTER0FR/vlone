
if game.PlaceId ~= 9825515356 then
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Pixeluted/adoniscries/main/Source.lua', true))()

    local _CoreGui = game:GetService('CoreGui')

    game:GetService('TweenService')
    game:GetService('UserInputService')

    local _StarterGui = game:GetService('StarterGui')
    local _ScreenGui = Instance.new('ScreenGui', _CoreGui)

    _ScreenGui.Name = 'KeyUI'
    _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _ScreenGui.ResetOnSpawn = false

    local _Frame = Instance.new('Frame', _ScreenGui)

    _Frame.Size = UDim2.new(0, 500, 0, 300)
    _Frame.Position = UDim2.new(0.5, -250, 0.5, -150)
    _Frame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
    _Frame.BorderSizePixel = 0
    _Frame.Active = true
    _Frame.Draggable = true

    local _Frame2 = Instance.new('Frame', _Frame)

    _Frame2.Size = UDim2.new(1, 0, 0, 30)
    _Frame2.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    _Frame2.BorderSizePixel = 0

    local _ImageLabel = Instance.new('ImageLabel', _Frame2)

    _ImageLabel.Size = UDim2.new(0, 25, 0, 25)
    _ImageLabel.Position = UDim2.new(0, 5, 0, 2)
    _ImageLabel.Image = 'rbxassetid://110314637434659'
    _ImageLabel.BackgroundTransparency = 1

    local _TextLabel = Instance.new('TextLabel', _Frame2)

    _TextLabel.Text = 'Loader.exe'
    _TextLabel.Font = Enum.Font.Code
    _TextLabel.TextSize = 14
    _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Position = UDim2.new(0, 35, 0, 6)
    _TextLabel.Size = UDim2.new(0, 200, 0, 20)
    _TextLabel.TextXAlignment = Enum.TextXAlignment.Left

    local _TextButton = Instance.new('TextButton', _Frame2)

    _TextButton.Size = UDim2.new(0, 30, 0, 30)
    _TextButton.Position = UDim2.new(1, -30, 0, 0)
    _TextButton.Text = 'X'
    _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton.BackgroundTransparency = 1
    _TextButton.TextScaled = true
    _TextButton.Font = Enum.Font.Code

    _TextButton.MouseButton1Click:Connect(function()
        _ScreenGui:Destroy()
    end)

    local _TextLabel2 = Instance.new('TextLabel', _Frame)

    _TextLabel2.Size = UDim2.new(1, 0, 0, 80)
    _TextLabel2.Position = UDim2.new(0.5, -180, 0, 40)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Font = Enum.Font.Code
    _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel2.TextYAlignment = Enum.TextYAlignment.Top
    _TextLabel2.TextSize = 12
    _TextLabel2.Text = '\r\n _____            _     _       ______   _ _      \r\n|  __ \\          | |   | |     |  ____| | (_)     \r\n| |  | | __ _  __| | __| |_   _| |__ ___| |___  __\r\n| |  | |/ _` |/ _` |/ _` | | | |  __/ _ \\ | \\ \\/ /\r\n| |__| | (_| | (_| | (_| | |_| | | |  __/ | |>  < \r\n|_____/ \\__,_|\\__,_|\\__,_|\\__, |_|  \\___|_|_/_/\\_\\\r\n                           __/ |                  \r\n                          |___/                  \r\n'

    local _TextLabel3 = Instance.new('TextLabel', _Frame)

    _TextLabel3.Position = UDim2.new(0, 20, 0, 140)
    _TextLabel3.Size = UDim2.new(0, 100, 0, 20)
    _TextLabel3.BackgroundTransparency = 1
    _TextLabel3.Text = '<font color="rgb(255,0,0)">[ - ]</font> Key:'
    _TextLabel3.Font = Enum.Font.Code
    _TextLabel3.TextSize = 14
    _TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel3.RichText = true

    local _TextBox = Instance.new('TextBox', _Frame)

    _TextBox.Position = UDim2.new(0, 110, 0, 140)
    _TextBox.Size = UDim2.new(0, 200, 0, 20)
    _TextBox.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
    _TextBox.BorderSizePixel = 0
    _TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextBox.Font = Enum.Font.Code
    _TextBox.TextSize = 14
    _TextBox.ClearTextOnFocus = false
    _TextBox.Text = ''

    local _TextLabel4 = Instance.new('TextLabel', _Frame)

    _TextLabel4.Position = UDim2.new(0, 20, 0, 180)
    _TextLabel4.Size = UDim2.new(0, 400, 0, 20)
    _TextLabel4.BackgroundTransparency = 1
    _TextLabel4.Font = Enum.Font.Code
    _TextLabel4.TextSize = 14
    _TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel4.RichText = true
    _TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel4.Text = ''

    local _TextLabel5 = Instance.new('TextLabel', _Frame)

    _TextLabel5.Position = UDim2.new(0.5, -100, 1, -30)
    _TextLabel5.Size = UDim2.new(0, 200, 0, 25)
    _TextLabel5.BackgroundTransparency = 1
    _TextLabel5.Font = Enum.Font.Code
    _TextLabel5.TextSize = 14
    _TextLabel5.TextXAlignment = Enum.TextXAlignment.Center
    _TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel5.Text = ''

    local u14 = 'DaddyFelix'

    _TextBox.FocusLost:Connect(function(p15)
        if p15 then
            if _TextBox.Text ~= u14 then
                _TextLabel4.Text = '<font color="rgb(255,0,0)">[ - ]</font> Invalid Key!'
                _TextLabel5.Text = ''
            else
                _TextLabel4.Text = '<font color="rgb(0,255,0)">[ + ]</font> Authenticated!'

                task.wait(1)

                _TextLabel5.Text = 'Closing panel in 3...'

                task.wait(1)

                _TextLabel5.Text = 'Closing panel in 2...'

                task.wait(1)

                _TextLabel5.Text = 'Closing panel in 1...'

                task.wait(0.5)
                _ScreenGui:Destroy()
                _StarterGui:SetCore('SendNotification', {
                    Title = 'Silent Aim',
                    Text = 'Enabled',
                    Duration = 5,
                })

                local _Workspace = game:GetService('Workspace')
                local _Players = game:GetService('Players')
                local _RunService = game:GetService('RunService')
                local _LocalPlayer = _Players.LocalPlayer
                local _CurrentCamera = _Workspace.CurrentCamera
                local u21 = nil
                local u22 = nil
                local u23 = nil
                local u24 = {
                    Settings = {
                        Toggled = true,
                        AimPart = 'HumanoidRootPart',
                        HitChance = 100,
                        Autopred = true,
                        Prediction = {
                            Toggled = true,
                            Horizontal = 0.10102456,
                            Vertical = 0.100983536,
                            JumpOffset = 0.09,
                            Resolve = false,
                        },
                        Circle = {
                            Visible = true,
                            Color = Color3.fromRGB(255, 255, 255),
                            Transparency = 0.9,
                            Thickness = 1.2,
                            NumSides = 100,
                            Radius = 100,
                            Filled = false,
                        },
                        WallCheck = true,
                        MethodType = '__namecall',
                    },
                }
                local _Circle = Drawing.new('Circle')

                _Circle.Visible = u24.Settings.Circle.Visible
                _Circle.Color = u24.Settings.Circle.Color
                _Circle.Transparency = u24.Settings.Circle.Transparency
                _Circle.Thickness = u24.Settings.Circle.Thickness
                _Circle.NumSides = u24.Settings.Circle.NumSides
                _Circle.Radius = u24.Settings.Circle.Radius
                _Circle.Filled = u24.Settings.Circle.Filled

                local function u30(p26)
                    local _Position = _CurrentCamera.CFrame.Position
                    local v28 = (p26.Position - _Position).Unit * (p26.Position - _Position).Magnitude
                    local v29 = RaycastParams.new()

                    v29.FilterDescendantsInstances = {
                        _LocalPlayer.Character,
                        p26.Parent,
                    }
                    v29.FilterType = Enum.RaycastFilterType.Blacklist

                    return _Workspace:Raycast(_Position, v28, v29) ~= nil
                end
                local function u33(p31)
                    local _Position2 = _CurrentCamera.CFrame.Position

                    return (p31.Position - _Position2).Unit:Dot(_CurrentCamera.CFrame.LookVector) > 0
                end
                local function u44()
                    local _huge = math.huge
                    local v35 = _Players
                    local v36, v37, v38 = ipairs(v35:GetPlayers())
                    local v39 = nil

                    while true do
                        local v40

                        v38, v40 = v36(v37, v38)

                        if v38 == nil then
                            break
                        end
                        if v40 ~= _LocalPlayer and v40.Character then
                            local v41 = v40.Character:FindFirstChild(u24.Settings.AimPart)

                            if v41 and v41:IsA('BasePart') then
                                local v42 = _CurrentCamera:WorldToViewportPoint(v41.Position)
                                local _Magnitude = (Vector2.new(v42.X, v42.Y) - Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)).Magnitude

                                if _Magnitude <= _Circle.Radius and _Magnitude < _huge then
                                    if u24.Settings.WallCheck then
                                        if not u30(v41) then
                                            if u33(v41) then
                                                v39 = v40
                                                _huge = _Magnitude
                                            end
                                        end
                                    elseif u33(v41) then
                                        v39 = v40
                                        _huge = _Magnitude
                                    end
                                end
                            end
                        end
                    end

                    return v39
                end

                _RunService.RenderStepped:Connect(function()
                    u21 = u44()

                    if u21 and u21.Character and u21.Character:FindFirstChild(u24.Settings.AimPart) then
                        u22 = u21.Character
                        u23 = u22:FindFirstChild(u24.Settings.AimPart)

                        if u24.Settings.Resolve then
                            local v45, v46, v47 = pairs(u21.Character:GetDescendants())

                            while true do
                                local v48

                                v47, v48 = v45(v46, v47)

                                if v47 == nil then
                                    break
                                end
                                if v48:IsA('BasePart') then
                                    v48.Velocity = u21.Character.Humanoid.MoveDirection * 16
                                    v48.AssemblyLinearVelocity = u21.Character.Humanoid.MoveDirection * 16
                                end
                            end
                        end
                    end

                    _Circle.Position = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
                end)

                local v49 = getrawmetatable(game)
                local u50 = v49[u24.Settings.MethodType]

                setreadonly(v49, false)
                math.randomseed(os.time())

                v49[u24.Settings.MethodType] = newcclosure(function(...)
                    local v51 = {...}

                    if not u24.Settings.Toggled or (getnamecallmethod() ~= 'FireServer' or not (u21 and (u22 and u23))) then
                        return u50(...)
                    end

                    local v52 = u22.Humanoid.FloorMaterial == Enum.Material.Air and u24.Settings.Prediction.JumpOffset or 0
                    local v53 = Vector3.new(u23.Velocity.X * u24.Settings.Prediction.Horizontal, u23.Velocity.Y * u24.Settings.Prediction.Vertical + v52, u23.Velocity.Z * u24.Settings.Prediction.Horizontal)
                    local v54 = math.random(100) <= u24.Settings.HitChance
                    local v55, v56, v57 = ipairs(v51)

                    while true do
                        local v58

                        v57, v58 = v55(v56, v57)

                        if v57 == nil then
                            break
                        end
                        if typeof(v58) ~= 'Vector3' then
                            if typeof(v58) == 'table' then
                                local v59, v60, v61 = pairs(v58)

                                while true do
                                    local v62

                                    v61, v62 = v59(v60, v61)

                                    if v61 == nil then
                                        break
                                    end
                                    if typeof(v62) == 'Vector3' and v54 then
                                        if u24.Settings.Prediction.Toggled then
                                            v58[v61] = u23.Position + v53
                                        else
                                            v58[v61] = u23.Position
                                        end
                                    end
                                end
                            end
                        elseif v54 then
                            if u24.Settings.Prediction.Toggled then
                                v51[v57] = u23.Position + v53
                            else
                                v51[v57] = u23.Position
                            end
                        end
                    end

                    return u50(unpack(v51))
                end)

                if getgenv().AutoPred == true then
                    pingvalue = game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValueString()
                    split = string.split(pingvalue, '(')
                    ping = tonumber(split[1])

                    if ping >= 225 then
                        if ping >= 215 then
                            if ping >= 205 then
                                if ping >= 190 then
                                    if ping >= 180 then
                                        if ping >= 170 then
                                            if ping >= 160 then
                                                if ping >= 150 then
                                                    if ping >= 140 then
                                                        if ping >= 130 then
                                                            if ping >= 120 then
                                                                if ping >= 110 then
                                                                    if ping >= 105 then
                                                                        if ping >= 90 then
                                                                            if ping >= 80 then
                                                                                if ping >= 70 then
                                                                                    if ping >= 60 then
                                                                                        if ping >= 50 then
                                                                                            if ping >= 40 then
                                                                                                if ping >= 30 then
                                                                                                    if ping < 20 then
                                                                                                        getgenv().Prediction = 0.11
                                                                                                    end
                                                                                                else
                                                                                                    getgenv().Prediction = 0.12
                                                                                                end
                                                                                            else
                                                                                                getgenv().Prediction = 0.126
                                                                                            end
                                                                                        else
                                                                                            getgenv().Prediction = 0.12846
                                                                                        end
                                                                                    else
                                                                                        getgenv().Prediction = 0.1343
                                                                                    end
                                                                                else
                                                                                    getgenv().Prediction = 0.136354
                                                                                end
                                                                            else
                                                                                getgenv().Prediction = 0.14211
                                                                            end
                                                                        else
                                                                            getgenv().Prediction = 0.146373
                                                                        end
                                                                    else
                                                                        getgenv().Prediction = 0.149533
                                                                    end
                                                                else
                                                                    getgenv().Prediction = 0.155
                                                                end
                                                            else
                                                                getgenv().Prediction = 0.155
                                                            end
                                                        else
                                                            getgenv().Prediction = 0.165
                                                        end
                                                    else
                                                        getgenv().Prediction = 0.165
                                                    end
                                                else
                                                    getgenv().Prediction = 0.165
                                                end
                                            else
                                                getgenv().Prediction = 0.17
                                            end
                                        else
                                            getgenv().Prediction = 0.174
                                        end
                                    else
                                        getgenv().Prediction = 0.177
                                    end
                                else
                                    getgenv().Prediction = 0.18474
                                end
                            else
                                getgenv().Prediction = 0.209
                            end
                        else
                            getgenv().Prediction = 0.24
                        end
                    else
                        getgenv().Prediction = 1.4
                    end
                end

                print('[+] Fucked By Daddy Felix')
            end
        end
    end)
else
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Pixeluted/adoniscries/main/Source.lua', true))()

    local _CoreGui2 = game:GetService('CoreGui')

    game:GetService('TweenService')
    game:GetService('UserInputService')

    local _StarterGui2 = game:GetService('StarterGui')
    local _ScreenGui2 = Instance.new('ScreenGui', _CoreGui2)

    _ScreenGui2.Name = 'KeyUI'
    _ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _ScreenGui2.ResetOnSpawn = false

    local _Frame3 = Instance.new('Frame', _ScreenGui2)

    _Frame3.Size = UDim2.new(0, 500, 0, 300)
    _Frame3.Position = UDim2.new(0.5, -250, 0.5, -150)
    _Frame3.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
    _Frame3.BorderSizePixel = 0
    _Frame3.Active = true
    _Frame3.Draggable = true

    local _Frame4 = Instance.new('Frame', _Frame3)

    _Frame4.Size = UDim2.new(1, 0, 0, 30)
    _Frame4.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    _Frame4.BorderSizePixel = 0

    local _ImageLabel2 = Instance.new('ImageLabel', _Frame4)

    _ImageLabel2.Size = UDim2.new(0, 25, 0, 25)
    _ImageLabel2.Position = UDim2.new(0, 5, 0, 2)
    _ImageLabel2.Image = 'rbxassetid://110314637434659'
    _ImageLabel2.BackgroundTransparency = 1

    local _TextLabel6 = Instance.new('TextLabel', _Frame4)

    _TextLabel6.Text = 'Loader.exe'
    _TextLabel6.Font = Enum.Font.Code
    _TextLabel6.TextSize = 14
    _TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel6.BackgroundTransparency = 1
    _TextLabel6.Position = UDim2.new(0, 35, 0, 6)
    _TextLabel6.Size = UDim2.new(0, 200, 0, 20)
    _TextLabel6.TextXAlignment = Enum.TextXAlignment.Left

    local _TextButton2 = Instance.new('TextButton', _Frame4)

    _TextButton2.Size = UDim2.new(0, 30, 0, 30)
    _TextButton2.Position = UDim2.new(1, -30, 0, 0)
    _TextButton2.Text = 'X'
    _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton2.BackgroundTransparency = 1
    _TextButton2.TextScaled = true
    _TextButton2.Font = Enum.Font.Code

    _TextButton2.MouseButton1Click:Connect(function()
        _ScreenGui2:Destroy()
    end)

    local _TextLabel7 = Instance.new('TextLabel', _Frame3)

    _TextLabel7.Size = UDim2.new(1, 0, 0, 80)
    _TextLabel7.Position = UDim2.new(0.5, -180, 0, 40)
    _TextLabel7.BackgroundTransparency = 1
    _TextLabel7.Font = Enum.Font.Code
    _TextLabel7.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel7.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel7.TextYAlignment = Enum.TextYAlignment.Top
    _TextLabel7.TextSize = 12
    _TextLabel7.Text = '\r\n _____            _     _       ______   _ _      \r\n|  __ \\          | |   | |     |  ____| | (_)     \r\n| |  | | __ _  __| | __| |_   _| |__ ___| |___  __\r\n| |  | |/ _` |/ _` |/ _` | | | |  __/ _ \\ | \\ \\/ /\r\n| |__| | (_| | (_| | (_| | |_| | | |  __/ | |>  < \r\n|_____/ \\__,_|\\__,_|\\__,_|\\__, |_|  \\___|_|_/_/\\_\\\r\n                           __/ |                  \r\n                          |___/                  \r\n'

    local _TextLabel8 = Instance.new('TextLabel', _Frame3)

    _TextLabel8.Position = UDim2.new(0, 20, 0, 140)
    _TextLabel8.Size = UDim2.new(0, 100, 0, 20)
    _TextLabel8.BackgroundTransparency = 1
    _TextLabel8.Text = '<font color="rgb(255,0,0)">[ - ]</font> Key:'
    _TextLabel8.Font = Enum.Font.Code
    _TextLabel8.TextSize = 14
    _TextLabel8.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel8.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel8.RichText = true

    local _TextBox2 = Instance.new('TextBox', _Frame3)

    _TextBox2.Position = UDim2.new(0, 110, 0, 140)
    _TextBox2.Size = UDim2.new(0, 200, 0, 20)
    _TextBox2.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
    _TextBox2.BorderSizePixel = 0
    _TextBox2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextBox2.Font = Enum.Font.Code
    _TextBox2.TextSize = 14
    _TextBox2.ClearTextOnFocus = false
    _TextBox2.Text = ''

    local _TextLabel9 = Instance.new('TextLabel', _Frame3)

    _TextLabel9.Position = UDim2.new(0, 20, 0, 180)
    _TextLabel9.Size = UDim2.new(0, 400, 0, 20)
    _TextLabel9.BackgroundTransparency = 1
    _TextLabel9.Font = Enum.Font.Code
    _TextLabel9.TextSize = 14
    _TextLabel9.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel9.RichText = true
    _TextLabel9.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel9.Text = ''

    local _TextLabel10 = Instance.new('TextLabel', _Frame3)

    _TextLabel10.Position = UDim2.new(0.5, -100, 1, -30)
    _TextLabel10.Size = UDim2.new(0, 200, 0, 25)
    _TextLabel10.BackgroundTransparency = 1
    _TextLabel10.Font = Enum.Font.Code
    _TextLabel10.TextSize = 14
    _TextLabel10.TextXAlignment = Enum.TextXAlignment.Center
    _TextLabel10.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel10.Text = ''

    local u76 = 'DaddyFelix'

    _TextBox2.FocusLost:Connect(function(p77)
        if p77 then
            if _TextBox2.Text ~= u76 then
                _TextLabel9.Text = '<font color="rgb(255,0,0)">[ - ]</font> Invalid Key!'
                _TextLabel10.Text = ''
            else
                _TextLabel9.Text = '<font color="rgb(0,255,0)">[ + ]</font> Authenticated!'

                task.wait(1)

                _TextLabel10.Text = 'Closing panel in 3...'

                task.wait(1)

                _TextLabel10.Text = 'Closing panel in 2...'

                task.wait(1)

                _TextLabel10.Text = 'Closing panel in 1...'

                task.wait(0.5)
                _ScreenGui2:Destroy()
                _StarterGui2:SetCore('SendNotification', {
                    Title = 'HC Silent Aim',
                    Text = 'Enabled',
                    Duration = 5,
                })

                getgenv().CrackThis = {
                    Aiming = {
                        Enabled = true,
                        PredictionX = 0.069,
                        PredictionY = 0.069,
                        FOV = 100,
                        FOVCircle = true,
                    },
                }

                local _Players2 = game:GetService('Players')
                local _RunService2 = game:GetService('RunService')
                local _CurrentCamera2 = workspace.CurrentCamera
                local _LocalPlayer2 = _Players2.LocalPlayer
                local u82 = nil

                if getgenv().CrackThis.Aiming.FOVCircle then
                    local _Circle2 = Drawing.new('Circle')

                    _Circle2.Color = Color3.fromRGB(255, 255, 255)
                    _Circle2.Thickness = 1.2
                    _Circle2.Radius = getgenv().CrackThis.Aiming.FOV
                    _Circle2.Filled = false
                    _Circle2.Transparency = 0.9
                    _Circle2.Position = Vector2.new(_CurrentCamera2.ViewportSize.X / 2, _CurrentCamera2.ViewportSize.Y / 2)

                    _RunService2.RenderStepped:Connect(function()
                        _Circle2.Position = Vector2.new(_CurrentCamera2.ViewportSize.X / 2, _CurrentCamera2.ViewportSize.Y / 2)
                        _Circle2.Radius = getgenv().CrackThis.Aiming.FOV
                        _Circle2.Visible = getgenv().CrackThis.Aiming.Enabled
                    end)
                end

                local function u99()
                    local _FOV = getgenv().CrackThis.Aiming.FOV
                    local _huge2 = math.huge
                    local v86 = Vector2.new(_CurrentCamera2.ViewportSize.X / 2, _CurrentCamera2.ViewportSize.Y / 2)
                    local v87 = _Players2
                    local v88, v89, v90 = ipairs(v87:GetPlayers())
                    local v91 = nil
                    local v92 = nil

                    while true do
                        local v93

                        v90, v93 = v88(v89, v90)

                        if v90 == nil then
                            break
                        end
                        if v93 ~= _LocalPlayer2 and v93.Character and (v93.Character:FindFirstChild('Humanoid') and v93.Character.Humanoid.Health > 0) then
                            local v94

                            if v93.Character:FindFirstChild('Humanoid'):GetState() ~= Enum.HumanoidStateType.Freefall then
                                v94 = v93.Character:FindFirstChild('HumanoidRootPart')
                            else
                                v94 = v93.Character:FindFirstChild('LowerTorso')
                            end
                            if v94 then
                                local v95, v96 = _CurrentCamera2:WorldToViewportPoint(v94.Position)
                                local _Magnitude2 = (Vector2.new(v95.X, v95.Y) - v86).Magnitude
                                local _Magnitude3 = (v94.Position - _CurrentCamera2.CFrame.Position).Magnitude

                                if v96 and _Magnitude2 <= _FOV then
                                    if _Magnitude3 < _huge2 then
                                        v92 = v94
                                        v91 = v93
                                        _huge2 = _Magnitude3
                                    end
                                end
                            end
                        end
                    end

                    return v91, v92
                end

                if game.PlaceId == 9825515356 then
                    local _Framework = _LocalPlayer2.PlayerGui:WaitForChild('Framework')
                    local u101 = getsenv(_Framework)

                    local function u103()
                        if not u82 then
                            return Vector3.new()
                        end

                        local _AssemblyLinearVelocity = u82.AssemblyLinearVelocity

                        return u82.Position + Vector3.new(_AssemblyLinearVelocity.X * getgenv().CrackThis.Aiming.PredictionX, _AssemblyLinearVelocity.Y * getgenv().CrackThis.Aiming.PredictionY, _AssemblyLinearVelocity.Z * getgenv().CrackThis.Aiming.PredictionX)
                    end

                    _RunService2.PostSimulation:Connect(function()
                        if getgenv().CrackThis.Aiming.Enabled then
                            local _, v104 = u99()

                            u82 = v104

                            if u82 and u101 then
                                u101._G.MOUSE_POSITION = u103()
                            end
                        else
                            u82 = nil
                        end
                    end)
                end

                print('[+] Fucked By Daddy Felix')
            end
        end
    end)
end
