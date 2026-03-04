
if game.PlaceId == 11815767793 or game.PlaceId == 13076380114 then
    local u1 = {
        Notification = Instance.new('ScreenGui'),
        Frame = Instance.new('Frame'),
        UICorner = Instance.new('UICorner'),
        UIStroke = Instance.new('UIStroke'),
        TextLabel = Instance.new('TextLabel'),
        ['Frame 2'] = Instance.new('Frame'),
        UIListLayout = Instance.new('UIListLayout'),
        TextButton = Instance.new('TextButton'),
        ['UICorner 2'] = Instance.new('UICorner'),
        ['UIStroke 2'] = Instance.new('UIStroke'),
    }

    u1.Notification.Name = 'Notification'
    u1.Notification.Parent = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')
    u1.Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    u1.Frame.Size = UDim2.new(0, 0, 0, 0)
    u1.Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    u1.Frame.BackgroundColor3 = Color3.fromRGB(10, 140, 175)
    u1.Frame.BorderSizePixel = 0
    u1.Frame.Name = 'Frame'
    u1.Frame.Parent = u1.Notification
    u1.UICorner.Name = 'UICorner'
    u1.UICorner.Parent = u1.Frame
    u1.UIStroke.Color = Color3.fromRGB(0, 220, 255)
    u1.UIStroke.Thickness = 4
    u1.UIStroke.Name = 'UIStroke'
    u1.UIStroke.Parent = u1.Frame
    u1.TextLabel.Position = UDim2.new(0, 10, 0, 7)
    u1.TextLabel.Size = UDim2.new(1, -20, 0, 80)
    u1.TextLabel.BackgroundTransparency = 1
    u1.TextLabel.FontFace = Font.new('rbxasset://fonts/families/Creepster.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    u1.TextLabel.Text = 'THIS SCRIPT WAS FUCKING MADE BY: JuanchoLucas / elrandom / 00Fazee'
    u1.TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    u1.TextLabel.TextSize = 20
    u1.TextLabel.TextWrapped = true
    u1.TextLabel.Name = 'TextLabel'
    u1.TextLabel.Parent = u1.Frame
    u1['Frame 2'].Position = UDim2.new(0, 10, 1, -50)
    u1['Frame 2'].Size = UDim2.new(1, -20, 0, 40)
    u1['Frame 2'].BackgroundTransparency = 1
    u1['Frame 2'].Name = 'Frame'
    u1['Frame 2'].Parent = u1.Frame
    u1.UIListLayout.Padding = UDim.new(0, 10)
    u1.UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    u1.UIListLayout.FillDirection = Enum.FillDirection.Horizontal
    u1.UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    u1.UIListLayout.Name = 'UIListLayout'
    u1.UIListLayout.Parent = u1['Frame 2']
    u1.TextButton.Size = UDim2.new(0.4, 0, 0, 30)
    u1.TextButton.BackgroundColor3 = Color3.fromRGB(0, 220, 255)
    u1.TextButton.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    u1.TextButton.Text = 'Okay'
    u1.TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    u1.TextButton.TextSize = 16
    u1.TextButton.TextWrapped = true
    u1.TextButton.Name = 'TextButton'
    u1.TextButton.Parent = u1['Frame 2']
    u1['UICorner 2'].CornerRadius = UDim.new(0, 6)
    u1['UICorner 2'].Name = 'UICorner'
    u1['UICorner 2'].Parent = u1.TextButton
    u1['UIStroke 2'].Color = Color3.fromRGB(255, 255, 255)
    u1['UIStroke 2'].Name = 'UIStroke'
    u1['UIStroke 2'].Parent = u1.TextButton

    local _TweenService = game:GetService('TweenService')
    local v3 = _TweenService:Create(u1.Frame, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 300, 0, 120),
    })
    local u4 = _TweenService:Create(u1.Frame, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 0, 0, 0),
    })

    v3:Play()
    u1.TextButton.MouseButton1Click:Connect(function()
        u4:Play()
        u4.Completed:Connect(function()
            setclipboard('so sigma!')
            u1.Notification:Destroy()
        end)
    end)
end

getgenv().debugMode = false

local _ = game.Workspace.CurrentCamera.FieldOfView
local _LocalPlayer = game.Players.LocalPlayer
local _ = game.Players.LocalPlayer.DisplayName
local v6 = game:GetService('UserInputService'):GetPlatform() == Enum.Platform.Windows and 'PC' or 'Mobile'
local _AccountAge = game.Players.LocalPlayer.AccountAge
local v8 = 'v2.0'
local _Name = game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId).Name

if getgenv().debugMode or not _G.ScriptLoaded then
    if not getgenv().debugMode then
        _G.ScriptLoaded = true
    end
    if game.PlaceId == 11815767793 or game.PlaceId == 13076380114 then
        local u10 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Snxdfer/back-ups-for-libs/refs/heads/main/OrionV2.lua'))()

        if game.PlaceId ~= 11815767793 then
            if game.PlaceId ~= 13076380114 then
                game:GetService('StarterGui'):SetCore('SendNotification', {
                    Title = 'Script',
                    Text = 'This script is not for this game!',
                    Duration = 6,
                })
            else
                local v11 = u10:MakeWindow({
                    Name = 'Heroes Battlegrounds | ' .. v8,
                    IntroEnabled = true,
                    IntroText = 'Heroes Battlegrounds',
                    IntroIcon = 'rbxassetid://10723345749',
                    HidePremium = false,
                    SaveConfig = false,
                    ConfigFolder = 'HB',
                })
                local v12 = v11:MakeTab({
                    Name = 'Information',
                    Icon = 'rbxassetid://10723415903',
                    PremiumOnly = false,
                })

                v12:AddLabel('Username: | ' .. _LocalPlayer.Name .. '')
                v12:AddLabel('Display Name: | ' .. _LocalPlayer.DisplayName .. '')
                v12:AddLabel('Account Age: | ' .. tostring(_AccountAge) .. ' Days old')
                v12:AddLabel('Device: | ' .. v6 .. '')
                v12:AddLabel('Executor: | ' .. identifyexecutor() .. '')

                local v13 = v11:MakeTab({
                    Name = 'Main',
                    Icon = 'rbxassetid://10723407389',
                    PremiumOnly = false,
                })

                v13:AddToggle({
                    Name = 'Enable CFrame Walkspeed',
                    Default = false,
                    Callback = function(p14)
                        isWalking = p14
                    end,
                })
                v13:AddBind({
                    Name = 'CFrame Walkspeed Bind',
                    Default = Enum.KeyCode.T,
                    Hold = false,
                    Callback = function()
                        if isWalking then
                            if walking then
                                walking = false
                            else
                                walking = true

                                spawn(function()
                                    local _LocalPlayer2 = game:GetService('Players').LocalPlayer

                                    repeat
                                        wait()
                                    until _LocalPlayer2.Character

                                    local _RunService = game:GetService('RunService')

                                    while walking and isWalking do
                                        local _HumanoidRootPart = _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart')
                                        local _Humanoid = _LocalPlayer2.Character:FindFirstChild('Humanoid')

                                        if _HumanoidRootPart and _Humanoid then
                                            _HumanoidRootPart.CFrame = _HumanoidRootPart.CFrame + _Humanoid.MoveDirection * getgenv().Multiplier
                                        end

                                        _RunService.Stepped:wait()
                                    end
                                end)
                            end
                        end
                    end,
                })
                v13:AddSlider({
                    Name = 'CFrame Speed',
                    Min = 1,
                    Max = 4,
                    Default = 1,
                    Color = Color3.fromRGB(255, 255, 255),
                    Increment = 1,
                    ValueName = '',
                    Callback = function(p19)
                        getgenv().Multiplier = p19
                    end,
                })
                v13:AddSlider({
                    Name = 'FOV (Field Of View)',
                    Min = 70,
                    Max = 120,
                    Default = 70,
                    Color = Color3.fromRGB(255, 255, 255),
                    Increment = 1,
                    ValueName = '',
                    Callback = function(p20)
                        game.Workspace.CurrentCamera.FieldOfView = p20
                    end,
                })

                local v21 = v11:MakeTab({
                    Name = 'Others',
                    Icon = 'rbxassetid://10723423881',
                    PremiumOnly = false,
                })

                v21:AddButton({
                    Name = 'Infinite Yield FE',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
                    end,
                })
                v21:AddButton({
                    Name = 'Nameless Admin',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/Snxdfer/nameless-admin/refs/heads/main/namelessadmin.lua'))()
                    end,
                })
                v21:AddButton({
                    Name = 'Anti AFK',
                    Callback = function()
                        local _LocalPlayer3 = game:GetService('Players').LocalPlayer
                        local _VirtualUser = game:GetService('VirtualUser')

                        _LocalPlayer3.Idled:Connect(function()
                            _VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                            wait(1)
                            _VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                        end)

                        local v24 = _VirtualUser

                        _VirtualUser.CaptureController(v24)

                        local v25 = _VirtualUser

                        _VirtualUser.ClickButton2(v25, Vector2.new())
                        game.Players.LocalPlayer.Idled:Connect(function()
                            _VirtualUser:CaptureController()
                            _VirtualUser:ClickButton2(Vector2.new())
                        end)
                        _LocalPlayer3.Idled:Connect(function()
                            _VirtualUser:CaptureController()
                            _VirtualUser:ClickButton1(Vector2.new())
                        end)
                        u10:MakeNotification({
                            Name = 'Anti AFK',
                            Content = 'Anti AFK has been activated.',
                            Image = 'rbxassetid://10734920149',
                            Time = 5,
                        })
                    end,
                })
                v21:AddButton({
                    Name = 'Anti Lag',
                    Callback = function()
                        u10:MakeNotification({
                            Name = 'Anti Lag',
                            Content = 'Anti Lag has been activated.',
                            Image = 'rbxassetid://10734951173',
                            Time = 5,
                        })

                        local v26 = next
                        local v27, v28 = game:GetDescendants()
                        local v29 = {
                            Textures = true,
                            VisualEffects = true,
                            Parts = true,
                            Particles = true,
                            Sky = true,
                        }
                        local v30 = {}
                        local v31 = {FullBright = false}

                        while true do
                            local v32

                            v28, v32 = v26(v27, v28)

                            if v28 == nil then
                                break
                            end
                            if v29.Parts and (v32:IsA('Part') or (v32:IsA('Union') or v32:IsA('BasePart'))) then
                                v32.Material = Enum.Material.SmoothPlastic

                                table.insert(v30, 1, v32)
                            end
                            if v29.Particles and (v32:IsA('ParticleEmitter') or (v32:IsA('Smoke') or (v32:IsA('Explosion') or (v32:IsA('Sparkles') or v32:IsA('Fire'))))) then
                                v32.Enabled = false

                                table.insert(v30, 1, v32)
                            end
                            if v29.VisualEffects and (v32:IsA('BloomEffect') or (v32:IsA('BlurEffect') or (v32:IsA('DepthOfFieldEffect') or v32:IsA('SunRaysEffect')))) then
                                v32.Enabled = false

                                table.insert(v30, 1, v32)
                            end
                            if v29.Textures and (v32:IsA('Decal') or v32:IsA('Texture')) then
                                v32.Texture = ''

                                table.insert(v30, 1, v32)
                            end
                            if v29.Sky and v32:IsA('Sky') then
                                v32.Parent = nil

                                table.insert(v30, 1, v32)
                            end
                        end

                        game:GetService('TestService'):Message('Effects Disabler Script : Successfully disabled ' .. #v30 .. ' assets / effects. Settings :')

                        local v33 = next
                        local v34 = nil

                        while true do
                            local v35

                            v34, v35 = v33(v29, v34)

                            if v34 == nil then
                                break
                            end

                            print(tostring(v34) .. ': ' .. tostring(v35))
                        end

                        if v31.FullBright then
                            local _Lighting = game:GetService('Lighting')

                            _Lighting.FogColor = Color3.fromRGB(255, 255, 255)
                            _Lighting.FogEnd = math.huge
                            _Lighting.FogStart = math.huge
                            _Lighting.Ambient = Color3.fromRGB(255, 255, 255)
                            _Lighting.Brightness = 5
                            _Lighting.ColorShift_Bottom = Color3.fromRGB(255, 255, 255)
                            _Lighting.ColorShift_Top = Color3.fromRGB(255, 255, 255)
                            _Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
                            _Lighting.Outlines = true
                        end
                    end,
                })

                local v37 = v11:MakeTab({
                    Name = 'Aimbot',
                    Icon = 'rbxassetid://10734977012',
                    PremiumOnly = false,
                })
                local u38 = false
                local u39 = false
                local _E = Enum.KeyCode.E
                local _RunService2 = game:GetService('RunService')
                local u42 = 'Head'
                local u43 = nil
                local u44 = 0

                local function u57()
                    local _LocalPlayer4 = game.Players.LocalPlayer
                    local _CurrentCamera = workspace.CurrentCamera

                    if u43 and u43.Character and u43.Character:FindFirstChild(u42) then
                        local _, v47 = _CurrentCamera:WorldToViewportPoint(u43.Character[u42].Position)

                        if v47 then
                            return u43
                        end
                    end

                    local _huge = math.huge
                    local v49, v50, v51 = pairs(game.Players:GetPlayers())
                    local v52 = nil

                    while true do
                        local v53

                        v51, v53 = v49(v50, v51)

                        if v51 == nil then
                            break
                        end
                        if v53 ~= _LocalPlayer4 and v53.Character and v53.Character:FindFirstChild(u42) then
                            local v54, v55 = _CurrentCamera:WorldToViewportPoint(v53.Character[u42].Position)

                            if v55 then
                                local _Magnitude = (Vector2.new(v54.X, v54.Y) - Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)).Magnitude

                                if _Magnitude < _huge then
                                    v52 = v53
                                    _huge = _Magnitude
                                end
                            end
                        end
                    end

                    if v52 then
                        u43 = v52
                        u44 = tick()
                    end

                    return u43
                end
                local function u60()
                    if u38 and (u39 and u43) then
                        local _CurrentCamera2 = workspace.CurrentCamera

                        if u43.Character and u43.Character:FindFirstChild(u42) then
                            local _Position = u43.Character[u42].Position

                            _CurrentCamera2.CFrame = CFrame.new(_CurrentCamera2.CFrame.Position, _Position)
                        else
                            u43 = nil
                        end
                    end
                end
                local function u61()
                    if u38 then
                        u39 = not u39

                        if not u39 then
                            u43 = nil
                        end

                        u10:MakeNotification({
                            Name = 'Aimbot Toggled',
                            Content = 'Aimbot is now ' .. (u39 and 'Enabled' or 'Disabled'),
                            Image = 'rbxassetid://4483345998',
                            Time = 5,
                        })
                    end
                end

                v37:AddToggle({
                    Name = 'Enable Aimbot',
                    Default = false,
                    Callback = function(p62)
                        u38 = p62

                        if not p62 then
                            u39 = false
                            u43 = nil
                        end
                    end,
                })
                v37:AddBind({
                    Name = 'Aimbot Toggle Key',
                    Default = _E,
                    Hold = false,
                    Callback = function()
                        u61()
                    end,
                })
                v37:AddDropdown({
                    Name = 'Aim Point',
                    Default = 'Head',
                    Options = {
                        'Head',
                        'Torso',
                    },
                    Callback = function(p63)
                        if p63 == 'Head' then
                            u42 = 'Head'
                        elseif p63 == 'Torso' then
                            u42 = 'UpperTorso'
                        end
                    end,
                })
                _RunService2.RenderStepped:Connect(function()
                    if u38 and u39 then
                        u57()
                    end

                    u60()
                end)

                local v64 = v11:MakeTab({
                    Name = 'Visuals',
                    Icon = 'rbxassetid://10723346959',
                    PremiumOnly = false,
                })

                v64:AddToggle({
                    Name = 'Outline ESP & Player Names',
                    Default = false,
                    Callback = function(p65)
                        getgenv().enabled = p65
                        getgenv().filluseteamcolor = false
                        getgenv().outlineuseteamcolor = false
                        getgenv().fillcolor = Color3.new(0, 0, 0)
                        getgenv().outlinecolor = Color3.new(0.4, 0.058823529411764705, 0.8196078431372549)
                        getgenv().filltrans = 0.7
                        getgenv().outlinetrans = 0.1

                        local u66 = false
                        local _ESPHolder = game.CoreGui:FindFirstChild('ESPHolder')

                        if not _ESPHolder then
                            _ESPHolder = Instance.new('Folder')
                            _ESPHolder.Name = 'ESPHolder'
                            _ESPHolder.Parent = game.CoreGui
                        end
                        if getgenv().enabled == false then
                            _ESPHolder:Destroy()
                        end
                        if u66 == false and _ESPHolder:FindFirstChild(game.Players.LocalPlayer.Name) then
                            _ESPHolder:FindFirstChild(game.Players.LocalPlayer.Name):Destroy()
                        end
                        if getgenv().enabled == true then
                            getgenv().enabled = false
                            getgenv().enabled = true
                        end

                        local function u87()
                            if getgenv().enabled then
                                task.wait(0.1)

                                local _LocalPlayer5 = game.Players.LocalPlayer
                                local v69, v70, v71 = pairs(game.Players:GetChildren())

                                while true do
                                    local v72

                                    v71, v72 = v69(v70, v71)

                                    if v71 == nil then
                                        break
                                    end

                                    local _Character = v72.Character

                                    if _Character and _Character:FindFirstChild('HumanoidRootPart') then
                                        local v74 = _ESPHolder:FindFirstChild(v72.Name) or Instance.new('Highlight')

                                        v74.Name = v72.Name

                                        if u66 ~= false or v74.Name ~= game.Players.LocalPlayer.Name then
                                            v74.Parent = _ESPHolder

                                            if getgenv().filluseteamcolor then
                                                v74.FillColor = v72.TeamColor.Color
                                            else
                                                v74.FillColor = getgenv().fillcolor
                                            end
                                            if getgenv().outlineuseteamcolor then
                                                v74.OutlineColor = v72.TeamColor.Color
                                            else
                                                v74.OutlineColor = getgenv().outlinecolor
                                            end

                                            v74.FillTransparency = getgenv().filltrans
                                            v74.OutlineTransparency = getgenv().outlinetrans
                                            v74.Adornee = _Character
                                            v74.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

                                            if getgenv().enabled then
                                                local _Head = _Character:FindFirstChild('Head')

                                                if _Head and not _Head:FindFirstChild('ESPName') then
                                                    local _BillboardGui = Instance.new('BillboardGui')

                                                    _BillboardGui.Name = 'ESPName'
                                                    _BillboardGui.Adornee = _Head
                                                    _BillboardGui.Size = UDim2.new(0, 200, 0, 50)
                                                    _BillboardGui.StudsOffset = Vector3.new(0, 3, 0)
                                                    _BillboardGui.AlwaysOnTop = true

                                                    local _TextLabel = Instance.new('TextLabel')

                                                    _TextLabel.Text = v72.Name
                                                    _TextLabel.Size = UDim2.new(1, 0, 1, 0)
                                                    _TextLabel.BackgroundTransparency = 1
                                                    _TextLabel.TextColor3 = Color3.fromRGB(102, 15, 209)
                                                    _TextLabel.TextStrokeTransparency = 0.5
                                                    _TextLabel.TextSize = 12
                                                    _TextLabel.Font = Enum.Font.GothamBold
                                                    _TextLabel.Parent = _BillboardGui
                                                    _BillboardGui.Parent = _Head

                                                    local function v79()
                                                        local _magnitude = (_LocalPlayer5.Character.HumanoidRootPart.Position - _Character.HumanoidRootPart.Position).magnitude

                                                        _TextLabel.TextSize = math.clamp(30 - _magnitude / 5, 12, 30)
                                                    end

                                                    game:GetService('RunService').Heartbeat:Connect(v79)
                                                end
                                            end
                                        end
                                    end
                                end
                            else
                                local v80, v81, v82 = pairs(game.Players:GetChildren())

                                while true do
                                    local v83

                                    v82, v83 = v80(v81, v82)

                                    if v82 == nil then
                                        break
                                    end

                                    local _Character2 = v83.Character

                                    if _Character2 then
                                        local _Head2 = _Character2:FindFirstChild('Head')

                                        if _Head2 then
                                            local _ESPName = _Head2:FindFirstChild('ESPName')

                                            if _ESPName then
                                                _ESPName:Destroy()
                                            end
                                        end
                                    end
                                end
                            end
                        end

                        u87()
                        game:GetService('RunService').Heartbeat:Connect(function()
                            u87()
                        end)
                        game.Players.PlayerAdded:Connect(function(p88)
                            p88.CharacterAdded:Connect(function()
                                u87()
                            end)
                        end)
                    end,
                })

                local _Players = game:GetService('Players')
                local _GuiService = game:GetService('GuiService')
                local _RunService3 = game:GetService('RunService')
                local u92 = _Players.LocalPlayer:GetMouse()
                local u93 = 25
                local u94 = 12
                local _Circle = Drawing.new('Circle')

                _Circle.Transparency = 1
                _Circle.Thickness = 2
                _Circle.Filled = false

                local u96 = false
                local u97 = Color3.fromRGB(255, 0, 0)

                local function u99()
                    if _Circle then
                        _Circle.Visible = u96
                        _Circle.Radius = u93 * 3

                        local v98 = _GuiService

                        _Circle.Position = Vector2.new(u92.X, u92.Y + v98:GetGuiInset().Y)
                        _Circle.NumSides = u94
                        _Circle.Color = u97
                    end
                end

                _RunService3.Heartbeat:Connect(function()
                    u99()
                end)
                v64:AddToggle({
                    Name = 'Show FOV Circle',
                    Default = false,
                    Callback = function(p100)
                        u96 = p100
                    end,
                })
                v64:AddColorpicker({
                    Name = 'FOV Ring Color',
                    Default = Color3.fromRGB(255, 0, 0),
                    Callback = function(p101)
                        u97 = p101
                    end,
                })
                v64:AddSlider({
                    Name = 'FOV Radius',
                    Min = 20,
                    Max = 70,
                    Default = 20,
                    Color = Color3.fromRGB(255, 255, 255),
                    Increment = 1,
                    ValueName = '',
                    Callback = function(p102)
                        u93 = p102
                    end,
                })

                local _Players2 = game:GetService('Players')
                local _RunService4 = game:GetService('RunService')
                local _LocalPlayer6 = _Players2.LocalPlayer
                local v106 = _LocalPlayer6
                local _ScreenGui = Instance.new('ScreenGui', _LocalPlayer6.WaitForChild(v106, 'PlayerGui'))

                local function u116(p108, p109, p110)
                    local v111 = Instance.new(p108)
                    local v112, v113, v114 = pairs(p109)

                    while true do
                        local v115

                        v114, v115 = v112(v113, v114)

                        if v114 == nil then
                            break
                        end

                        v111[v114] = v115
                    end

                    v111.Parent = p110

                    return v111
                end

                local _Frame = u116('Frame', {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.9, 0, 0.1, 0),
                    Size = UDim2.new(0, 250, 0, 250),
                    BackgroundColor3 = Color3.new(0, 0, 0),
                    BackgroundTransparency = 0.5,
                    BorderSizePixel = 0,
                    ClipsDescendants = true,
                }, _ScreenGui)

                u116('UICorner', {
                    CornerRadius = UDim.new(1, 0),
                }, _Frame)

                local u118 = {}
                local u119 = false

                local function u121(p120)
                    u119 = p120
                    _Frame.Visible = u119
                end
                local function v138()
                    if u119 then
                        local _Character3 = _LocalPlayer6.Character

                        if _Character3 then
                            _Character3 = _Character3:FindFirstChild('HumanoidRootPart')
                        end
                        if _Character3 then
                            local v123 = _Players2
                            local v124, v125, v126 = ipairs(v123:GetPlayers())
                            local v127 = {}

                            while true do
                                local v128

                                v126, v128 = v124(v125, v126)

                                if v126 == nil then
                                    break
                                end

                                local _Character4 = v128.Character

                                if _Character4 then
                                    _Character4 = v128.Character:FindFirstChild('HumanoidRootPart')
                                end
                                if _Character4 and ((_Character4.Position - _Character3.Position).Magnitude <= 100 or v128 == _LocalPlayer6) then
                                    local v130 = _Character4.Position - _Character3.Position
                                    local _X = v130.X
                                    local _Z = v130.Z
                                    local v133 = u118[v128]

                                    if not v133 then
                                        v133 = {
                                            frame = u116('Frame', {
                                                AnchorPoint = Vector2.new(0.5, 0.5),
                                                Size = UDim2.new(0, 10, 0, 10),
                                                BorderSizePixel = 0,
                                                ZIndex = 2,
                                            }, _Frame),
                                            label = u116('TextLabel', {
                                                AnchorPoint = Vector2.new(0.5, 0),
                                                Size = UDim2.new(0, 50, 0, 15),
                                                BackgroundTransparency = 1,
                                                TextScaled = true,
                                                TextColor3 = Color3.new(1, 1, 1),
                                                TextStrokeTransparency = 0.8,
                                                ZIndex = 3,
                                                Font = Enum.Font.SourceSans,
                                                Text = v128.Name,
                                            }, _Frame),
                                        }

                                        u116('UICorner', {
                                            CornerRadius = UDim.new(1, 0),
                                        }, v133.frame)

                                        u118[v128] = v133
                                    end

                                    v133.frame.BackgroundColor3 = v128 == _LocalPlayer6 and Color3.new(0, 1, 0) or Color3.new(1, 0, 0)
                                    v133.frame.Position = UDim2.new(0.5, _X, 0.5, _Z)
                                    v133.label.Position = UDim2.new(0.5, _X, 0.5, _Z - 15)
                                    v127[v128] = true
                                end
                            end

                            local v134, v135, v136 = pairs(u118)

                            while true do
                                local v137

                                v136, v137 = v134(v135, v136)

                                if v136 == nil then
                                    break
                                end
                                if not v127[v136] then
                                    v137.frame:Destroy()
                                    v137.label:Destroy()

                                    u118[v136] = nil
                                end
                            end
                        end
                    else
                        return
                    end
                end

                _RunService4.RenderStepped:Connect(v138)
                v64:AddToggle({
                    Name = 'Radar (HUD)',
                    Default = false,
                    Callback = function(p139)
                        u121(p139)
                    end,
                })

                local v140 = v11:MakeTab({
                    Name = 'Fun Stuff',
                    Icon = 'rbxassetid://10723435069',
                    PremiumOnly = false,
                })
                local _LocalPlayer7 = game.Players.LocalPlayer
                local u142 = 20
                local u143 = false

                local function u145(p144)
                    if p144 then
                        p144 = p144:FindFirstChild('HumanoidRootPart')
                    end

                    return p144
                end

                v140:AddToggle({
                    Name = 'Spin',
                    Default = false,
                    Callback = function(p146)
                        u143 = p146

                        if p146 then
                            local v147, v148, v149 = pairs(u145(_LocalPlayer7.Character):GetChildren())

                            while true do
                                local v150

                                v149, v150 = v147(v148, v149)

                                if v149 == nil then
                                    break
                                end
                                if v150.Name == 'Spinning' then
                                    v150:Destroy()
                                end
                            end

                            local _BodyAngularVelocity = Instance.new('BodyAngularVelocity')

                            _BodyAngularVelocity.Name = 'Spinning'
                            _BodyAngularVelocity.Parent = u145(_LocalPlayer7.Character)
                            _BodyAngularVelocity.MaxTorque = Vector3.new(0, math.huge, 0)
                            _BodyAngularVelocity.AngularVelocity = Vector3.new(0, u142, 0)
                        else
                            local v152, v153, v154 = pairs(u145(_LocalPlayer7.Character):GetChildren())

                            while true do
                                local v155

                                v154, v155 = v152(v153, v154)

                                if v154 == nil then
                                    break
                                end
                                if v155.Name == 'Spinning' then
                                    v155:Destroy()
                                end
                            end
                        end
                    end,
                })
                v140:AddTextbox({
                    Name = 'Spin Speed',
                    Default = '20',
                    TextDisappear = false,
                    Callback = function(p156)
                        local v157 = tonumber(p156)

                        if v157 then
                            u142 = v157

                            if u143 then
                                local v158, v159, v160 = pairs(u145(_LocalPlayer7.Character):GetChildren())

                                while true do
                                    local v161

                                    v160, v161 = v158(v159, v160)

                                    if v160 == nil then
                                        break
                                    end
                                    if v161.Name == 'Spinning' then
                                        v161.AngularVelocity = Vector3.new(0, u142, 0)
                                    end
                                end
                            end
                        end
                    end,
                })
                v11:MakeTab({
                    Name = 'Config',
                    Icon = 'rbxassetid://10734950309',
                    PremiumOnly = false,
                }):AddButton({
                    Name = 'Destroy UI',
                    Callback = function()
                        u10:Destroy()
                    end,
                })
                u10:MakeNotification({
                    Name = 'Notification',
                    Content = 'Loaded ' .. _Name,
                    Image = 'rbxassetid://4483345998',
                    Time = 7,
                })
                u10:MakeNotification({
                    Name = 'Notification',
                    Content = 'THIS SCRIPT WAS FUCKING MADE BY: JuanchoLucas',
                    Image = 'rbxassetid://4483345998',
                    Time = 7,
                })
                u10:Init()
            end
        else
            local v162 = u10:MakeWindow({
                Name = 'Ultimate Battlegrounds | ' .. v8,
                IntroEnabled = true,
                IntroText = 'Ultimate Battlegrounds',
                IntroIcon = 'rbxassetid://10723345749',
                HidePremium = false,
                SaveConfig = false,
                ConfigFolder = 'UB',
            })
            local v163 = v162:MakeTab({
                Name = 'Information',
                Icon = 'rbxassetid://10723415903',
                PremiumOnly = false,
            })

            v163:AddLabel('Username: | ' .. _LocalPlayer.Name .. '')
            v163:AddLabel('Display Name: | ' .. _LocalPlayer.DisplayName .. '')
            v163:AddLabel('Account Age: | ' .. tostring(_AccountAge) .. ' Days old')
            v163:AddLabel('Device: | ' .. v6 .. '')
            v163:AddLabel('Executor: | ' .. identifyexecutor() .. '')

            local v164 = v162:MakeTab({
                Name = 'Main',
                Icon = 'rbxassetid://10723407389',
                PremiumOnly = false,
            })
            local u165 = false
            local u166 = false

            v164:AddToggle({
                Name = 'Enable CFrame Walkspeed',
                Default = false,
                Callback = function(p167)
                    u165 = p167
                end,
            })
            v164:AddBind({
                Name = 'CFrame Walkspeed Bind',
                Default = Enum.KeyCode.T,
                Hold = false,
                Callback = function()
                    if u165 then
                        if u166 then
                            u166 = false
                        else
                            u166 = true

                            spawn(function()
                                local _LocalPlayer8 = game:GetService('Players').LocalPlayer

                                repeat
                                    wait()
                                until _LocalPlayer8.Character

                                local _RunService5 = game:GetService('RunService')

                                while u166 and u165 do
                                    local _HumanoidRootPart2 = _LocalPlayer8.Character:FindFirstChild('HumanoidRootPart')
                                    local _Humanoid2 = _LocalPlayer8.Character:FindFirstChild('Humanoid')

                                    if _HumanoidRootPart2 and _Humanoid2 then
                                        _HumanoidRootPart2.CFrame = _HumanoidRootPart2.CFrame + _Humanoid2.MoveDirection * getgenv().Multiplier
                                    end

                                    _RunService5.Stepped:wait()
                                end
                            end)
                        end
                    end
                end,
            })
            v164:AddSlider({
                Name = 'CFrame Speed',
                Min = 1,
                Max = 4,
                Default = 1,
                Color = Color3.fromRGB(255, 255, 255),
                Increment = 1,
                ValueName = '',
                Callback = function(p172)
                    getgenv().Multiplier = p172
                end,
            })
            v164:AddSlider({
                Name = 'FOV (Field Of View)',
                Min = 70,
                Max = 120,
                Default = 70,
                Color = Color3.fromRGB(255, 255, 255),
                Increment = 1,
                ValueName = '',
                Callback = function(p173)
                    game.Workspace.CurrentCamera.FieldOfView = p173
                end,
            })
            v164:AddToggle({
                Name = 'Infinite Jump',
                Default = false,
                Callback = function(p174)
                    getgenv().InfJ = p174

                    game:GetService('UserInputService').JumpRequest:connect(function()
                        if InfJ == true then
                            game:GetService('Players').LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
                        end
                    end)
                end,
            })

            local v175 = v162:MakeTab({
                Name = 'Others',
                Icon = 'rbxassetid://10723423881',
                PremiumOnly = false,
            })

            v175:AddButton({
                Name = 'Infinite Yield FE',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
                end,
            })
            v175:AddButton({
                Name = 'Nameless Admin',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Snxdfer/nameless-admin/refs/heads/main/namelessadmin.lua'))()
                end,
            })
            v175:AddButton({
                Name = 'Anti AFK',
                Callback = function()
                    local _LocalPlayer9 = game:GetService('Players').LocalPlayer
                    local _VirtualUser2 = game:GetService('VirtualUser')

                    _LocalPlayer9.Idled:Connect(function()
                        _VirtualUser2:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                        wait(1)
                        _VirtualUser2:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                    end)

                    local v178 = _VirtualUser2

                    _VirtualUser2.CaptureController(v178)

                    local v179 = _VirtualUser2

                    _VirtualUser2.ClickButton2(v179, Vector2.new())
                    game.Players.LocalPlayer.Idled:Connect(function()
                        _VirtualUser2:CaptureController()
                        _VirtualUser2:ClickButton2(Vector2.new())
                    end)
                    _LocalPlayer9.Idled:Connect(function()
                        _VirtualUser2:CaptureController()
                        _VirtualUser2:ClickButton1(Vector2.new())
                    end)
                    u10:MakeNotification({
                        Name = 'Anti AFK',
                        Content = 'Anti AFK has been activated.',
                        Image = 'rbxassetid://10734920149',
                        Time = 5,
                    })
                end,
            })
            v175:AddButton({
                Name = 'Anti Lag',
                Callback = function()
                    u10:MakeNotification({
                        Name = 'Anti Lag',
                        Content = 'Anti Lag has been activated.',
                        Image = 'rbxassetid://10734951173',
                        Time = 5,
                    })

                    local v180 = next
                    local v181, v182 = game:GetDescendants()
                    local v183 = {
                        Textures = true,
                        VisualEffects = true,
                        Parts = true,
                        Particles = true,
                        Sky = true,
                    }
                    local v184 = {}
                    local v185 = {FullBright = false}

                    while true do
                        local v186

                        v182, v186 = v180(v181, v182)

                        if v182 == nil then
                            break
                        end
                        if v183.Parts and (v186:IsA('Part') or (v186:IsA('Union') or v186:IsA('BasePart'))) then
                            v186.Material = Enum.Material.SmoothPlastic

                            table.insert(v184, 1, v186)
                        end
                        if v183.Particles and (v186:IsA('ParticleEmitter') or (v186:IsA('Smoke') or (v186:IsA('Explosion') or (v186:IsA('Sparkles') or v186:IsA('Fire'))))) then
                            v186.Enabled = false

                            table.insert(v184, 1, v186)
                        end
                        if v183.VisualEffects and (v186:IsA('BloomEffect') or (v186:IsA('BlurEffect') or (v186:IsA('DepthOfFieldEffect') or v186:IsA('SunRaysEffect')))) then
                            v186.Enabled = false

                            table.insert(v184, 1, v186)
                        end
                        if v183.Textures and (v186:IsA('Decal') or v186:IsA('Texture')) then
                            v186.Texture = ''

                            table.insert(v184, 1, v186)
                        end
                        if v183.Sky and v186:IsA('Sky') then
                            v186.Parent = nil

                            table.insert(v184, 1, v186)
                        end
                    end

                    game:GetService('TestService'):Message('Effects Disabler Script : Successfully disabled ' .. #v184 .. ' assets / effects. Settings :')

                    local v187 = next
                    local v188 = nil

                    while true do
                        local v189

                        v188, v189 = v187(v183, v188)

                        if v188 == nil then
                            break
                        end

                        print(tostring(v188) .. ': ' .. tostring(v189))
                    end

                    if v185.FullBright then
                        local _Lighting2 = game:GetService('Lighting')

                        _Lighting2.FogColor = Color3.fromRGB(255, 255, 255)
                        _Lighting2.FogEnd = math.huge
                        _Lighting2.FogStart = math.huge
                        _Lighting2.Ambient = Color3.fromRGB(255, 255, 255)
                        _Lighting2.Brightness = 5
                        _Lighting2.ColorShift_Bottom = Color3.fromRGB(255, 255, 255)
                        _Lighting2.ColorShift_Top = Color3.fromRGB(255, 255, 255)
                        _Lighting2.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
                        _Lighting2.Outlines = true
                    end
                end,
            })

            local v191 = v162:MakeTab({
                Name = 'Aimbot',
                Icon = 'rbxassetid://10734977012',
                PremiumOnly = false,
            })
            local u192 = false
            local u193 = false
            local _E2 = Enum.KeyCode.E
            local _RunService6 = game:GetService('RunService')
            local u196 = 'Head'
            local u197 = nil
            local u198 = 0

            local function u211()
                local _LocalPlayer10 = game.Players.LocalPlayer
                local _CurrentCamera3 = workspace.CurrentCamera

                if u197 and u197.Character and u197.Character:FindFirstChild(u196) then
                    local _, v201 = _CurrentCamera3:WorldToViewportPoint(u197.Character[u196].Position)

                    if v201 then
                        return u197
                    end
                end

                local _huge2 = math.huge
                local v203, v204, v205 = pairs(game.Players:GetPlayers())
                local v206 = nil

                while true do
                    local v207

                    v205, v207 = v203(v204, v205)

                    if v205 == nil then
                        break
                    end
                    if v207 ~= _LocalPlayer10 and v207.Character and v207.Character:FindFirstChild(u196) then
                        local v208, v209 = _CurrentCamera3:WorldToViewportPoint(v207.Character[u196].Position)

                        if v209 then
                            local _Magnitude2 = (Vector2.new(v208.X, v208.Y) - Vector2.new(_CurrentCamera3.ViewportSize.X / 2, _CurrentCamera3.ViewportSize.Y / 2)).Magnitude

                            if _Magnitude2 < _huge2 then
                                v206 = v207
                                _huge2 = _Magnitude2
                            end
                        end
                    end
                end

                if v206 then
                    u197 = v206
                    u198 = tick()
                end

                return u197
            end
            local function u214()
                if u192 and (u193 and u197) then
                    local _CurrentCamera4 = workspace.CurrentCamera

                    if u197.Character and u197.Character:FindFirstChild(u196) then
                        local _Position2 = u197.Character[u196].Position

                        _CurrentCamera4.CFrame = CFrame.new(_CurrentCamera4.CFrame.Position, _Position2)
                    else
                        u197 = nil
                    end
                end
            end
            local function u215()
                if u192 then
                    u193 = not u193

                    if not u193 then
                        u197 = nil
                    end

                    u10:MakeNotification({
                        Name = 'Aimbot Toggled',
                        Content = 'Aimbot is now ' .. (u193 and 'Enabled' or 'Disabled'),
                        Image = 'rbxassetid://4483345998',
                        Time = 5,
                    })
                end
            end

            v191:AddToggle({
                Name = 'Enable Aimbot',
                Default = false,
                Callback = function(p216)
                    u192 = p216

                    if not p216 then
                        u193 = false
                        u197 = nil
                    end
                end,
            })
            v191:AddBind({
                Name = 'Aimbot Toggle Key',
                Default = _E2,
                Hold = false,
                Callback = function()
                    u215()
                end,
            })
            v191:AddDropdown({
                Name = 'Aim Point',
                Default = 'Head',
                Options = {
                    'Head',
                    'Torso',
                },
                Callback = function(p217)
                    if p217 == 'Head' then
                        u196 = 'Head'
                    elseif p217 == 'Torso' then
                        u196 = 'UpperTorso'
                    end
                end,
            })
            _RunService6.RenderStepped:Connect(function()
                if u192 and u193 then
                    u211()
                end

                u214()
            end)

            local u218 = v162:MakeTab({
                Name = 'Visuals',
                Icon = 'rbxassetid://10723346959',
                PremiumOnly = false,
            })

            u218:AddToggle({
                Name = 'Outline ESP & Player Names',
                Default = false,
                Callback = function(p219)
                    getgenv().enabled = p219
                    getgenv().filluseteamcolor = false
                    getgenv().outlineuseteamcolor = false
                    getgenv().fillcolor = Color3.new(0, 0, 0)
                    getgenv().outlinecolor = Color3.new(0.4, 0.058823529411764705, 0.8196078431372549)
                    getgenv().filltrans = 0.7
                    getgenv().outlinetrans = 0.1

                    local u220 = false
                    local _ESPHolder2 = game.CoreGui:FindFirstChild('ESPHolder')

                    if not _ESPHolder2 then
                        _ESPHolder2 = Instance.new('Folder')
                        _ESPHolder2.Name = 'ESPHolder'
                        _ESPHolder2.Parent = game.CoreGui
                    end
                    if getgenv().enabled == false then
                        _ESPHolder2:Destroy()
                    end
                    if u220 == false and _ESPHolder2:FindFirstChild(game.Players.LocalPlayer.Name) then
                        _ESPHolder2:FindFirstChild(game.Players.LocalPlayer.Name):Destroy()
                    end
                    if getgenv().enabled == true then
                        getgenv().enabled = false
                        getgenv().enabled = true
                    end

                    local function u241()
                        if getgenv().enabled then
                            task.wait(0.1)

                            local _LocalPlayer11 = game.Players.LocalPlayer
                            local v223, v224, v225 = pairs(game.Players:GetChildren())

                            while true do
                                local v226

                                v225, v226 = v223(v224, v225)

                                if v225 == nil then
                                    break
                                end

                                local _Character5 = v226.Character

                                if _Character5 and _Character5:FindFirstChild('HumanoidRootPart') then
                                    local v228 = _ESPHolder2:FindFirstChild(v226.Name) or Instance.new('Highlight')

                                    v228.Name = v226.Name

                                    if u220 ~= false or v228.Name ~= game.Players.LocalPlayer.Name then
                                        v228.Parent = _ESPHolder2

                                        if getgenv().filluseteamcolor then
                                            v228.FillColor = v226.TeamColor.Color
                                        else
                                            v228.FillColor = getgenv().fillcolor
                                        end
                                        if getgenv().outlineuseteamcolor then
                                            v228.OutlineColor = v226.TeamColor.Color
                                        else
                                            v228.OutlineColor = getgenv().outlinecolor
                                        end

                                        v228.FillTransparency = getgenv().filltrans
                                        v228.OutlineTransparency = getgenv().outlinetrans
                                        v228.Adornee = _Character5
                                        v228.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

                                        if getgenv().enabled then
                                            local _Head3 = _Character5:FindFirstChild('Head')

                                            if _Head3 and not _Head3:FindFirstChild('ESPName') then
                                                local _BillboardGui2 = Instance.new('BillboardGui')

                                                _BillboardGui2.Name = 'ESPName'
                                                _BillboardGui2.Adornee = _Head3
                                                _BillboardGui2.Size = UDim2.new(0, 200, 0, 50)
                                                _BillboardGui2.StudsOffset = Vector3.new(0, 3, 0)
                                                _BillboardGui2.AlwaysOnTop = true

                                                local _TextLabel2 = Instance.new('TextLabel')

                                                _TextLabel2.Text = v226.Name
                                                _TextLabel2.Size = UDim2.new(1, 0, 1, 0)
                                                _TextLabel2.BackgroundTransparency = 1
                                                _TextLabel2.TextColor3 = Color3.fromRGB(102, 15, 209)
                                                _TextLabel2.TextStrokeTransparency = 0.5
                                                _TextLabel2.TextSize = 12
                                                _TextLabel2.Font = Enum.Font.GothamBold
                                                _TextLabel2.Parent = _BillboardGui2
                                                _BillboardGui2.Parent = _Head3

                                                local function v233()
                                                    local _magnitude2 = (_LocalPlayer11.Character.HumanoidRootPart.Position - _Character5.HumanoidRootPart.Position).magnitude

                                                    _TextLabel2.TextSize = math.clamp(30 - _magnitude2 / 5, 12, 30)
                                                end

                                                game:GetService('RunService').Heartbeat:Connect(v233)
                                            end
                                        end
                                    end
                                end
                            end
                        else
                            local v234, v235, v236 = pairs(game.Players:GetChildren())

                            while true do
                                local v237

                                v236, v237 = v234(v235, v236)

                                if v236 == nil then
                                    break
                                end

                                local _Character6 = v237.Character

                                if _Character6 then
                                    local _Head4 = _Character6:FindFirstChild('Head')

                                    if _Head4 then
                                        local _ESPName2 = _Head4:FindFirstChild('ESPName')

                                        if _ESPName2 then
                                            _ESPName2:Destroy()
                                        end
                                    end
                                end
                            end
                        end
                    end

                    u241()
                    game:GetService('RunService').Heartbeat:Connect(function()
                        u241()
                    end)
                    game.Players.PlayerAdded:Connect(function(p242)
                        p242.CharacterAdded:Connect(function()
                            u241()
                        end)
                    end)
                end,
            })

            local _Players3 = game:GetService('Players')
            local _GuiService2 = game:GetService('GuiService')
            local _RunService7 = game:GetService('RunService')
            local u246 = _Players3.LocalPlayer:GetMouse()
            local u247 = 25
            local u248 = 12
            local _Circle2 = Drawing.new('Circle')

            _Circle2.Transparency = 1
            _Circle2.Thickness = 2
            _Circle2.Filled = false

            local u250 = false
            local u251 = Color3.fromRGB(255, 0, 0)

            local function u253()
                if _Circle2 then
                    _Circle2.Visible = u250
                    _Circle2.Radius = u247 * 3

                    local v252 = _GuiService2

                    _Circle2.Position = Vector2.new(u246.X, u246.Y + v252:GetGuiInset().Y)
                    _Circle2.NumSides = u248
                    _Circle2.Color = u251
                end
            end

            _RunService7.Heartbeat:Connect(function()
                u253()
            end)
            u218:AddToggle({
                Name = 'Show FOV Circle',
                Default = false,
                Callback = function(p254)
                    u250 = p254
                end,
            })
            u218:AddColorpicker({
                Name = 'FOV Ring Color',
                Default = Color3.fromRGB(255, 0, 0),
                Callback = function(p255)
                    u251 = p255
                end,
            })
            u218:AddSlider({
                Name = 'FOV Radius',
                Min = 20,
                Max = 70,
                Default = 20,
                Color = Color3.fromRGB(255, 255, 255),
                Increment = 1,
                ValueName = '',
                Callback = function(p256)
                    u247 = p256
                end,
            })

            local _Players4 = game:GetService('Players')
            local _RunService8 = game:GetService('RunService')
            local _LocalPlayer12 = _Players4.LocalPlayer
            local v260 = _LocalPlayer12
            local _ScreenGui2 = Instance.new('ScreenGui', _LocalPlayer12.WaitForChild(v260, 'PlayerGui'))

            local function u270(p262, p263, p264)
                local v265 = Instance.new(p262)
                local v266, v267, v268 = pairs(p263)

                while true do
                    local v269

                    v268, v269 = v266(v267, v268)

                    if v268 == nil then
                        break
                    end

                    v265[v268] = v269
                end

                v265.Parent = p264

                return v265
            end

            local _Frame2 = u270('Frame', {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.9, 0, 0.1, 0),
                Size = UDim2.new(0, 250, 0, 250),
                BackgroundColor3 = Color3.new(0, 0, 0),
                BackgroundTransparency = 0.5,
                BorderSizePixel = 0,
                ClipsDescendants = true,
            }, _ScreenGui2)

            u270('UICorner', {
                CornerRadius = UDim.new(1, 0),
            }, _Frame2)

            local u272 = {}
            local u273 = false

            local function u275(p274)
                u273 = p274
                _Frame2.Visible = u273
            end
            local function v292()
                if u273 then
                    local _Character7 = _LocalPlayer12.Character

                    if _Character7 then
                        _Character7 = _Character7:FindFirstChild('HumanoidRootPart')
                    end
                    if _Character7 then
                        local v277 = _Players4
                        local v278, v279, v280 = ipairs(v277:GetPlayers())
                        local v281 = {}

                        while true do
                            local v282

                            v280, v282 = v278(v279, v280)

                            if v280 == nil then
                                break
                            end

                            local _Character8 = v282.Character

                            if _Character8 then
                                _Character8 = v282.Character:FindFirstChild('HumanoidRootPart')
                            end
                            if _Character8 and ((_Character8.Position - _Character7.Position).Magnitude <= 100 or v282 == _LocalPlayer12) then
                                local v284 = _Character8.Position - _Character7.Position
                                local _X2 = v284.X
                                local _Z2 = v284.Z
                                local v287 = u272[v282]

                                if not v287 then
                                    v287 = {
                                        frame = u270('Frame', {
                                            AnchorPoint = Vector2.new(0.5, 0.5),
                                            Size = UDim2.new(0, 10, 0, 10),
                                            BorderSizePixel = 0,
                                            ZIndex = 2,
                                        }, _Frame2),
                                        label = u270('TextLabel', {
                                            AnchorPoint = Vector2.new(0.5, 0),
                                            Size = UDim2.new(0, 50, 0, 15),
                                            BackgroundTransparency = 1,
                                            TextScaled = true,
                                            TextColor3 = Color3.new(1, 1, 1),
                                            TextStrokeTransparency = 0.8,
                                            ZIndex = 3,
                                            Font = Enum.Font.SourceSans,
                                            Text = v282.Name,
                                        }, _Frame2),
                                    }

                                    u270('UICorner', {
                                        CornerRadius = UDim.new(1, 0),
                                    }, v287.frame)

                                    u272[v282] = v287
                                end

                                v287.frame.BackgroundColor3 = v282 == _LocalPlayer12 and Color3.new(0, 1, 0) or Color3.new(1, 0, 0)
                                v287.frame.Position = UDim2.new(0.5, _X2, 0.5, _Z2)
                                v287.label.Position = UDim2.new(0.5, _X2, 0.5, _Z2 - 15)
                                v281[v282] = true
                            end
                        end

                        local v288, v289, v290 = pairs(u272)

                        while true do
                            local v291

                            v290, v291 = v288(v289, v290)

                            if v290 == nil then
                                break
                            end
                            if not v281[v290] then
                                v291.frame:Destroy()
                                v291.label:Destroy()

                                u272[v290] = nil
                            end
                        end
                    end
                else
                    return
                end
            end

            _RunService8.RenderStepped:Connect(v292)
            u218:AddToggle({
                Name = 'Radar (HUD)',
                Default = false,
                Callback = function(p293)
                    u275(p293)
                end,
            })

            local _LocalPlayer13 = game.Players.LocalPlayer
            local u295 = _LocalPlayer13.Character or _LocalPlayer13.CharacterAdded:Wait()
            local u296 = 7
            local u297 = Color3.new(0, 1, 0)
            local u298 = nil

            local function u301()
                if not u298 then
                    u298 = Instance.new('Part')
                    u298.Shape = Enum.PartType.Ball
                    u298.Size = Vector3.new(u296, u296, u296)
                    u298.Material = Enum.Material.ForceField
                    u298.Color = u297
                    u298.Anchored = true
                    u298.CanCollide = false
                    u298.Parent = workspace
                    u298.CastShadow = false

                    local function u299()
                        if u295 and u295:FindFirstChild('HumanoidRootPart') then
                            u298.Position = u295.HumanoidRootPart.Position
                        end
                    end

                    local u300 = nil

                    u300 = game:GetService('RunService').Heartbeat:Connect(function()
                        if u295 and u295.Parent then
                            u299()
                        else
                            u300:Disconnect()
                            u298:Destroy()

                            u298 = nil
                        end
                    end)
                end
            end
            local function u302()
                if u298 then
                    u298:Destroy()

                    u298 = nil
                end
            end

            u218:AddToggle({
                Name = 'Forcefield Ball',
                Default = false,
                Callback = function(p303)
                    if p303 then
                        u301()
                    else
                        u302()
                    end
                end,
            })
            u218:AddSlider({
                Name = 'Ball Size',
                Min = 7,
                Max = 15,
                Default = 7,
                Color = Color3.fromRGB(255, 255, 255),
                Increment = 1,
                ValueName = '',
                Callback = function(p304)
                    u296 = p304

                    if u298 then
                        local v305 = TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

                        game:GetService('TweenService'):Create(u298, v305, {
                            Size = Vector3.new(u296, u296, u296),
                        }):Play()
                    end
                end,
            })
            u218:AddColorpicker({
                Name = 'Ball Color',
                Default = Color3.new(0, 1, 0),
                Callback = function(p306)
                    u297 = p306

                    if u298 then
                        u298.Color = u297
                    end
                end,
            })
            _LocalPlayer13.CharacterAdded:Connect(function(p307)
                u295 = p307

                if u218:GetToggleState('Forcefield Ball') then
                    u302()
                    u301()
                end
            end)

            local v308 = v162:MakeTab({
                Name = 'Fun Stuff',
                Icon = 'rbxassetid://10723435069',
                PremiumOnly = false,
            })
            local _LocalPlayer14 = game.Players.LocalPlayer
            local u310 = 20
            local u311 = false

            local function u313(p312)
                if p312 then
                    p312 = p312:FindFirstChild('HumanoidRootPart')
                end

                return p312
            end

            v308:AddToggle({
                Name = 'Spin',
                Default = false,
                Callback = function(p314)
                    u311 = p314

                    if p314 then
                        local v315, v316, v317 = pairs(u313(_LocalPlayer14.Character):GetChildren())

                        while true do
                            local v318

                            v317, v318 = v315(v316, v317)

                            if v317 == nil then
                                break
                            end
                            if v318.Name == 'Spinning' then
                                v318:Destroy()
                            end
                        end

                        local _BodyAngularVelocity2 = Instance.new('BodyAngularVelocity')

                        _BodyAngularVelocity2.Name = 'Spinning'
                        _BodyAngularVelocity2.Parent = u313(_LocalPlayer14.Character)
                        _BodyAngularVelocity2.MaxTorque = Vector3.new(0, math.huge, 0)
                        _BodyAngularVelocity2.AngularVelocity = Vector3.new(0, u310, 0)
                    else
                        local v320, v321, v322 = pairs(u313(_LocalPlayer14.Character):GetChildren())

                        while true do
                            local v323

                            v322, v323 = v320(v321, v322)

                            if v322 == nil then
                                break
                            end
                            if v323.Name == 'Spinning' then
                                v323:Destroy()
                            end
                        end
                    end
                end,
            })
            v308:AddTextbox({
                Name = 'Spin Speed',
                Default = '20',
                TextDisappear = false,
                Callback = function(p324)
                    local v325 = tonumber(p324)

                    if v325 then
                        u310 = v325

                        if u311 then
                            local v326, v327, v328 = pairs(u313(_LocalPlayer14.Character):GetChildren())

                            while true do
                                local v329

                                v328, v329 = v326(v327, v328)

                                if v328 == nil then
                                    break
                                end
                                if v329.Name == 'Spinning' then
                                    v329.AngularVelocity = Vector3.new(0, u310, 0)
                                end
                            end
                        end
                    end
                end,
            })
            v162:MakeTab({
                Name = 'Config',
                Icon = 'rbxassetid://10734950309',
                PremiumOnly = false,
            }):AddButton({
                Name = 'Destroy UI',
                Callback = function()
                    u10:Destroy()
                end,
            })
            u10:MakeNotification({
                Name = 'Notification',
                Content = 'Loaded ' .. _Name,
                Image = 'rbxassetid://4483345998',
                Time = 7,
            })
            u10:MakeNotification({
                Name = 'Credits',
                Content = 'THIS SCRIPT WAS FUCKING MADE BY: JuanchoLucas',
                Image = 'rbxassetid://4483345998',
                Time = 15,
            })
            u10:Init()
        end
    end
else
    game:GetService('StarterGui'):SetCore('SendNotification', {
        Title = 'Script',
        Text = 'Script is already running!',
        Duration = 6,
    })
end
