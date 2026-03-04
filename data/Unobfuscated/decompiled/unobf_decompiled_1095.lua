
local _LocalPlayer = game:GetService('Players').LocalPlayer

local function u3(p2)
    if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
        _LocalPlayer.Character.HumanoidRootPart.Anchored = not p2
    end
end
local function u6(p4, p5)
    getgenv().flwwing = p4

    while wait() do
        if not getgenv().flwwing then
            u3(true)

            break
        end

        u3(false)
        wait()
        game.Players.LocalPlayer.Character.Humanoid:MoveTo(p5)
    end
end
local function u12(p7, p8)
    local v9 = p7.Name:lower()
    local v10 = p7.DisplayName:lower()
    local v11 = p8:lower()

    return (v9 == v11 or v10 == v11) and true or ((v9:find(v11, 1, true) or v10:find(v11, 1, true)) and true or false)
end

local u13 = {
    'AK_ADMEN1',
    'I_LOVEYOU12210',
    'KRZXY_9',
    'Xeni_he07',
    'I_LOVEYOU11210',
    'AK_ADMEN2',
    'GYATT_DAMN1',
    'ddddd',
    'IIIlIIIllIlIllIII',
    'AliKhammas1234',
    'dgthgcnfhhbsd',
    'AliKhammas',
    'YournothimbuddyXD',
    'AK_ADMEN2',
    'BloxiAstra',
    '29Kyooo',
    'ImOn_ValveIndex',
    '328ml',
    'BasedLion25',
    'Akksosdmdokdkddmkd',
    'BOTGTMPStudio2',
    'damir123loin',
    'goekayhack',
    'goekayball',
    'goekayball2',
    'goetemp_1',
    'Whitelisttestingg',
    'Robloxian74630436',
    'sheluvstutu',
    'browhatthebadass',
    'SunSetzDown',
    'TheSadMan198',
    'FellFlower2',
    'xXLuckyXx187',
    'lIIluckyIIII',
}
local u14 = {
    '.rejoin',
    '.fast',
    '.normal',
    '.slow',
    '.unfloat',
    '.float',
    '.void',
    '.jump',
    '.trip',
    '.sit',
    '.freeze',
    '.unfreeze',
    '.kick',
    '.kill',
    '.bring',
    '.js',
    '.js2',
    '.invert',
    '.uninvert',
    '.spin',
    '.unspin',
    '.privland',
    '.crash',
    '.smartwalktome',
    '.walktome',
    '.control',
    '.uncontrol',
    '.fling',
    '.follow',
    '.unfollow',
    '.spam',
    '.warn',
    '.suspend',
    '.knock',
    '.scare',
}
local u15 = {}
local u16 = {}
local u17 = {}
local u18 = {}

local function u20(p19)
    game.StarterGui:SetCore('ChatMakeSystemMessage', {
        Text = p19,
        Color = Color3.new(1, 0, 0),
        Font = Enum.Font.SourceSans,
        FontSize = Enum.FontSize.Size24,
    })
end
local function u43(p21)
    local _ScreenGui = Instance.new('ScreenGui', p21.PlayerGui)

    _ScreenGui.Name = 'CommandGui'

    local _Frame = Instance.new('Frame', _ScreenGui)

    _Frame.Size = UDim2.new(0.3, 0, 0.4, 0)
    _Frame.Position = UDim2.new(0.35, 0, 0.3, 0)
    _Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    _Frame.BackgroundTransparency = 0.1
    _Frame.BorderSizePixel = 2
    _Frame.BorderColor3 = Color3.fromRGB(255, 255, 255)

    local _TextLabel = Instance.new('TextLabel', _Frame)

    _TextLabel.Size = UDim2.new(1, 0, 0.1, 0)
    _TextLabel.Position = UDim2.new(0, 0, 0, 0)
    _TextLabel.Text = 'Owner Commands'
    _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Font = Enum.Font.SourceSansBold
    _TextLabel.TextSize = 24

    local _ScrollingFrame = Instance.new('ScrollingFrame', _Frame)

    _ScrollingFrame.Size = UDim2.new(1, 0, 0.8, 0)
    _ScrollingFrame.Position = UDim2.new(0, 0, 0.1, 0)
    _ScrollingFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    _ScrollingFrame.ScrollBarThickness = 8
    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 5, 0)
    Instance.new('UIListLayout', _ScrollingFrame).Padding = UDim.new(0, 5)

    local v26, v27, v28 = ipairs(u14)

    while true do
        local v29

        v28, v29 = v26(v27, v28)

        if v28 == nil then
            break
        end

        local _TextLabel2 = Instance.new('TextLabel', _ScrollingFrame)

        _TextLabel2.Size = UDim2.new(1, 0, 0, 30)
        _TextLabel2.Text = v29
        _TextLabel2.TextColor3 = Color3.new(1, 1, 1)
        _TextLabel2.BackgroundTransparency = 1
        _TextLabel2.Font = Enum.Font.SourceSans
        _TextLabel2.TextSize = 20
    end

    local _TextButton = Instance.new('TextButton', _Frame)

    _TextButton.Size = UDim2.new(0.3, 0, 0.1, 0)
    _TextButton.Position = UDim2.new(0.35, 0, 0.9, 0)
    _TextButton.Text = 'Close'
    _TextButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    _TextButton.TextColor3 = Color3.new(1, 1, 1)
    _TextButton.Font = Enum.Font.SourceSans
    _TextButton.TextSize = 18

    _TextButton.MouseButton1Click:Connect(function()
        _ScreenGui:Destroy()
    end)

    local u32 = nil
    local u33 = nil
    local u34 = nil
    local u35 = nil
    local _UserInputService = game:GetService('UserInputService')

    local function u39(p37)
        local v38 = p37.Position - u34

        _Frame.Position = UDim2.new(u35.X.Scale, u35.X.Offset + v38.X, u35.Y.Scale, u35.Y.Offset + v38.Y)
    end

    _Frame.InputBegan:Connect(function(p40)
        if p40.UserInputType == Enum.UserInputType.MouseButton1 or p40.UserInputType == Enum.UserInputType.Touch then
            u32 = true
            u34 = p40.Position
            u35 = _Frame.Position

            p40.Changed:Connect(function()
                if p40.UserInputState == Enum.UserInputState.End then
                    u32 = false
                end
            end)
        end
    end)
    _Frame.InputChanged:Connect(function(p41)
        if p41.UserInputType == Enum.UserInputType.MouseMovement or p41.UserInputType == Enum.UserInputType.Touch then
            u33 = p41
        end
    end)
    _UserInputService.InputChanged:Connect(function(p42)
        if p42 == u33 and u32 then
            u39(p42)
        end
    end)
end
local function u217(p44)
    p44.Chatted:Connect(function(p45)
        local v46 = p45:lower()
        local _Ss, v48 = v46:match('^(%S+)%s+(.*)$')

        if _Ss and v48 then
            v46 = _Ss
        end

        local v49 = nil
        local v50

        if v48 then
            local v51, v52, v53 = ipairs(game.Players:GetPlayers())

            while true do
                v53, v50 = v51(v52, v53)

                if v53 == nil then
                    v50 = v49

                    break
                end
                if u12(v50, v48) then
                    break
                end
            end
        else
            v50 = v49
        end

        local _LocalPlayer2 = game.Players.LocalPlayer

        if not v48 or v50 and v50 == _LocalPlayer2 then
            if v46 == '.ownercmds' then
                u43(_LocalPlayer2)
            elseif v46 == '.rejoin' then
                game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId, game.JobId, _LocalPlayer2)
            elseif v46 == '.fast' then
                _LocalPlayer2.Character.Humanoid.WalkSpeed = 50
            elseif v46 == '.normal' then
                _LocalPlayer2.Character.Humanoid.WalkSpeed = 16
            elseif v46 == '.slow' then
                _LocalPlayer2.Character.Humanoid.WalkSpeed = 5
            elseif v46 == '.privland' then
                local u55 = Vector3.new(9998, 10051, 10002)
                local _LocalPlayer3 = game.Players.LocalPlayer
                local u57 = _LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait();

                (function()
                    if u57 and u57:FindFirstChild('HumanoidRootPart') then
                        u57.HumanoidRootPart.CFrame = CFrame.new(u55)
                    else
                        warn('Character or HumanoidRootPart not found!')
                    end
                end)()
            elseif v46 == '.unfloat' then
                _LocalPlayer2.Character.HumanoidRootPart.Anchored = false
            elseif v46 == '.float' then
                _LocalPlayer2.Character.HumanoidRootPart.CFrame = _LocalPlayer2.Character.HumanoidRootPart.CFrame + Vector3.new(0, 5, 0)

                wait(0.3)

                _LocalPlayer2.Character.HumanoidRootPart.Anchored = true
            elseif v46 == '.void' then
                _LocalPlayer2.Character.HumanoidRootPart.CFrame = CFrame.new(1000000, 1000000, 1000000)
            elseif v46 == '.jump' then
                _LocalPlayer2.Character.Humanoid.Jump = true
            elseif v46 == '.trip' then
                local _Humanoid = _LocalPlayer2.Character.Humanoid
                local _HumanoidRootPart = _LocalPlayer2.Character.HumanoidRootPart
                local _MeshPart = Instance.new('MeshPart')

                _MeshPart.MeshId = 'rbxassetid://7076530645'
                _MeshPart.TextureID = 'rbxassetid://7076530688'
                _MeshPart.Size = Vector3.new(0.7, 1, 0.8)
                _MeshPart.Anchored = true
                _MeshPart.CanCollide = false
                _MeshPart.Parent = workspace

                local _Sound = Instance.new('Sound')

                _Sound.SoundId = 'rbxassetid://8317474936'
                _Sound.Volume = 1
                _Sound.Parent = _HumanoidRootPart

                local v62 = _HumanoidRootPart.Position + Vector3.new(0, 0, -2)
                local v63 = Vector3.new(0, -10, 0)
                local v64 = workspace:Raycast(v62, v63)

                if v64 then
                    _MeshPart.CFrame = CFrame.new(v64.Position) * CFrame.Angles(math.rad(90), math.rad(math.random(0, 360)), 0)
                else
                    _MeshPart.CFrame = _HumanoidRootPart.CFrame * CFrame.new(0, -2.5, -2)
                end

                local _TweenService = game:GetService('TweenService')

                _TweenService:Create(_HumanoidRootPart, TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    CFrame = _HumanoidRootPart.CFrame * CFrame.new(0, 0, -3),
                }):Play()
                task.wait(0.3)
                _TweenService:Create(_HumanoidRootPart, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    CFrame = _HumanoidRootPart.CFrame * CFrame.new(0, -0.5, -4) * CFrame.Angles(math.rad(90), 0, 0),
                }):Play()
                _Humanoid:ChangeState(Enum.HumanoidStateType.FallingDown)
                task.wait(2)
                _Humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
                task.wait(0.5)
                _Humanoid:ChangeState(Enum.HumanoidStateType.None)
                task.wait(1)
                _MeshPart:Destroy()
                _Sound:Destroy()
            elseif v46 == '.sit' then
                _LocalPlayer2.Character.Humanoid.Sit = true
            elseif v46 == '.crash' then
                getgenv().crash = true

                if getgenv().crash then
                    while true do end
                end
            elseif v46 == '.smartwalktome' then
                local _PathfindingService = game:GetService('PathfindingService')
                local _Humanoid2 = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
                local _HumanoidRootPart2 = game.Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart')
                local v69 = _PathfindingService:CreatePath()
                local _Folder = Instance.new('Folder')

                _Folder.Name = 'Waypoints'
                _Folder.Parent = workspace

                u3(false)
                v69:ComputeAsync(_HumanoidRootPart2.Position, p44.Character.HumanoidRootPart.Position)

                local v71 = v69:GetWaypoints()
                local v72, v73, v74 = ipairs(v71)
                local v75 = {}

                while true do
                    local v76

                    v74, v76 = v72(v73, v74)

                    if v74 == nil then
                        break
                    end

                    table.insert(v75, v76)

                    local _Part = Instance.new('Part')

                    _Part.Anchored = true
                    _Part.Shape = 'Ball'
                    _Part.Size = Vector3.one * 0.5
                    _Part.Position = v76.Position + Vector3.new(0, 2, 0)
                    _Part.CanCollide = false
                    _Part.Parent = workspace.Waypoints
                    _Part.Name = 'Point' .. tostring(v74)
                end

                local v78, v79, v80 = ipairs(v75)

                while true do
                    local v81, v82 = v78(v79, v80)

                    if v81 == nil then
                        break
                    end

                    v80 = v81

                    if v82.Action == Enum.PathWaypointAction.Jump then
                        _Humanoid2:ChangeState(Enum.HumanoidStateType.Jumping)
                    end

                    _Humanoid2:MoveTo(v82.Position)
                    _Humanoid2.MoveToFinished:Wait()

                    workspace.Waypoints['Point' .. tostring(v81)].BrickColor = BrickColor.new('Camo')
                    workspace.Waypoints['Point' .. tostring(v81)].Material = 'Neon'
                end

                u3(true)
                game.Workspace.Waypoints:Destroy()
            elseif v46 == '.walktome' then
                local _HumanoidRootPart3 = p44.Character:WaitForChild('HumanoidRootPart')
                local u84 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait();

                (function(p85)
                    if u84 and u84:FindFirstChild('Humanoid') then
                        local _Humanoid3 = u84.Humanoid

                        u3(false)
                        _Humanoid3:MoveTo(p85.Position)
                        _Humanoid3.MoveToFinished:Wait()
                        u3(true)
                    end
                end)(_HumanoidRootPart3)
            elseif v46 == '.control' then
                local v87, v88, v89 = game.Workspace:GetDescendants()

                local function v91(p90)
                    if p90:IsA('Seat') or p90:IsA('VehicleSeat') then
                        p90.Disabled = true
                        p90.CanCollide = false
                    end
                end

                while true do
                    local v92

                    v89, v92 = v87(v88, v89)

                    if v89 == nil then
                        break
                    end

                    v91(v92)
                end

                game.Workspace.DescendantAdded:Connect(v91)
                u3(false)

                local _RunService = game:GetService('RunService')
                local _Players = game:GetService('Players')

                getgenv().controlling = true

                local _LocalPlayer4 = _Players.LocalPlayer
                local v96 = p44

                if not v96 then
                    warn('Target player not found!')

                    return
                end

                local u97 = _LocalPlayer4.Character or _LocalPlayer4.CharacterAdded:Wait()
                local u98 = v96.Character or v96.CharacterAdded:Wait()
                local _HumanoidRootPart4 = u97:WaitForChild('HumanoidRootPart')
                local _Humanoid4 = u97:WaitForChild('Humanoid')
                local v101 = u98
                local u102 = u98.WaitForChild(v101, 'HumanoidRootPart')
                local v103 = u98

                u98.WaitForChild(v103, 'Humanoid')

                local u104 = 5
                local u105 = 0.2
                local u106 = 50
                local u107 = 2
                local u108 = 3
                local _Position = u102.Position
                local _CFrame = u102.CFrame
                local _Position2 = _HumanoidRootPart4.Position
                local u112 = Vector3.new(0, 0, 0)

                local function u118(p113)
                    local v114 = Vector3.new(p113.X, p113.Y + u107, p113.Z)
                    local v115 = Vector3.new(p113.X, p113.Y - u107, p113.Z)
                    local v116 = RaycastParams.new()

                    v116.FilterType = Enum.RaycastFilterType.Exclude
                    v116.FilterDescendantsInstances = {u97, u98}

                    local v117 = workspace:Raycast(v114, v115 - v114, v116)

                    if v117 then
                        return v117.Position.Y + u108
                    else
                        return p113.Y
                    end
                end

                _RunService.RenderStepped:Connect(function(p119)
                    if getgenv().controlling then
                        if u97.Parent and u98.Parent then
                            _Position = u102.Position
                            _CFrame = u102.CFrame

                            local v120 = _Position + _CFrame.RightVector.Unit * u104
                            local v121 = u118(v120)
                            local v122 = Vector3.new(v120.X, v121, v120.Z)

                            _Position2 = _HumanoidRootPart4.Position

                            local v123 = _Position2:Lerp(v122, u105)

                            u112 = (v123 - _Position2) / p119

                            if u106 < u112.Magnitude then
                                u112 = u112.Unit * u106
                            end

                            _HumanoidRootPart4.Velocity = u112

                            local v124 = _CFrame - _CFrame.Position

                            _HumanoidRootPart4.CFrame = CFrame.new(v123) * v124
                            _HumanoidRootPart4.Velocity = Vector3.new(_HumanoidRootPart4.Velocity.X, math.min(_HumanoidRootPart4.Velocity.Y, 0), _HumanoidRootPart4.Velocity.Z)
                        end
                    else
                        return
                    end
                end)

                _Humanoid4.Jump = false
            elseif v46 == '.uncontrol' then
                getgenv().controlling = false

                u3(true)

                local v125, v126, v127 = game.Workspace:GetDescendants()

                local function v129(p128)
                    if p128:IsA('Seat') or p128:IsA('VehicleSeat') then
                        p128.Disabled = false
                        p128.CanCollide = true
                    end
                end

                while true do
                    local v130

                    v127, v130 = v125(v126, v127)

                    if v127 == nil then
                        break
                    end

                    v129(v130)
                end

                game.Workspace.DescendantAdded:Connect(v129)
            elseif v46 == '.fling' then
                game.Players.LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3.new(250, 250, 250)
                game.Players.LocalPlayer.Character.Humanoid.Sit = true
            elseif v46 == '.freeze' then
                _LocalPlayer2.Character.HumanoidRootPart.Anchored = true
                u15[_LocalPlayer2.UserId] = true
            elseif v46 == '.unfreeze' then
                local v131, v132, v133 = pairs(u15)

                while true do
                    local v134 = v131(v132, v133)

                    if v134 == nil then
                        break
                    end

                    v133 = v134

                    local v135 = game.Players:GetPlayerByUserId(v134)

                    if v135 and v135.Character then
                        v135.Character.HumanoidRootPart.Anchored = false
                    end
                end

                u15 = {}
            elseif v46 == '.kick' then
                _LocalPlayer2:Kick('Kicked')
            elseif v46 == '.follow' then
                u6(true, p44.Character.HumanoidRootPart.Position)
            elseif v46 == '.unfollow' then
                u6(false, p44.Character.HumanoidRootPart.Position)
            elseif v46 == '.spam' then
                u20('nigga fuck nigga fuck nigga bitch nigger faggot fuck you sex hot faggot i hate niggers alot')
                u20('nigga fuck nigga fuck nigga bitch nigger faggot fuck you sex hot faggot i hate niggers alot')
                u20('nigga fuck nigga fuck nigga bitch nigger faggot fuck you sex hot faggot i hate niggers alot')
                u20('nigga fuck nigga fuck nigga bitch nigger faggot fuck you sex hot faggot i hate niggers alot')
                u20('nigga fuck nigga fuck nigga bitch nigger faggot fuck you sex hot faggot i hate niggers alot')
                u20('nigga fuck nigga fuck nigga bitch nigger faggot fuck you sex hot faggot i hate niggers alot')
                u20('nigga fuck nigga fuck nigga bitch nigger faggot fuck you sex hot faggot i hate niggers alot')
                u20('nigga fuck nigga fuck nigga bitch nigger faggot fuck you sex hot faggot i hate niggers alot')
                u20('nigga fuck nigga fuck nigga bitch nigger faggot fuck you sex hot faggot i hate niggers alot')
            elseif v46 == '.warn' then
                local _ScreenGui2 = Instance.new('ScreenGui')
                local _Frame2 = Instance.new('Frame')
                local _Frame3 = Instance.new('Frame')
                local _TextButton2 = Instance.new('TextButton')
                local _UISizeConstraint = Instance.new('UISizeConstraint')
                local _ImageLabel = Instance.new('ImageLabel')
                local _Frame4 = Instance.new('Frame')
                local _UIListLayout = Instance.new('UIListLayout')
                local _Frame5 = Instance.new('Frame')
                local _UIListLayout2 = Instance.new('UIListLayout')
                local _Frame6 = Instance.new('Frame')
                local _UIListLayout3 = Instance.new('UIListLayout')
                local _TextLabel3 = Instance.new('TextLabel')
                local _TextLabel4 = Instance.new('TextLabel')
                local _ImageLabel2 = Instance.new('ImageLabel')
                local _UIPadding = Instance.new('UIPadding')
                local _UIScale = Instance.new('UIScale')

                _ScreenGui2.Name = 'RobloxVoiceChatPromptGui'
                _ScreenGui2.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
                _ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                _ScreenGui2.DisplayOrder = 9
                _Frame2.Name = 'Content'
                _Frame2.Parent = _ScreenGui2
                _Frame2.BackgroundTransparency = 1
                _Frame2.Size = UDim2.new(1, 0, 1, 0)
                _Frame3.Name = 'Toast1'
                _Frame3.Parent = _Frame2
                _Frame3.BackgroundTransparency = 1
                _Frame3.Size = UDim2.new(1, 0, 1, 0)
                _TextButton2.Name = 'ToastContainer'
                _TextButton2.Parent = _Frame3
                _TextButton2.AnchorPoint = Vector2.new(0.5, 0)
                _TextButton2.BackgroundTransparency = 1
                _TextButton2.Position = UDim2.new(0.5, 0, 0, -148)
                _TextButton2.Size = UDim2.new(1, -24, 0, 93)
                _TextButton2.Text = ''
                _UISizeConstraint.Parent = _TextButton2
                _UISizeConstraint.MaxSize = Vector2.new(400, math.huge)
                _UISizeConstraint.MinSize = Vector2.new(24, 60)
                _ImageLabel.Name = 'Toast'
                _ImageLabel.Parent = _TextButton2
                _ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                _ImageLabel.BackgroundTransparency = 1
                _ImageLabel.BorderSizePixel = 0
                _ImageLabel.LayoutOrder = 1
                _ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
                _ImageLabel.Size = UDim2.new(1, 0, 1, 0)
                _ImageLabel.Image = 'rbxasset://LuaPackages/Packages/_Index/FoundationImages/FoundationImages/SpriteSheets/img_set_1x_2.png'
                _ImageLabel.ImageColor3 = Color3.fromRGB(57, 59, 61)
                _ImageLabel.ImageRectOffset = Vector2.new(490, 267)
                _ImageLabel.ImageRectSize = Vector2.new(21, 21)
                _ImageLabel.ScaleType = Enum.ScaleType.Slice
                _ImageLabel.SliceCenter = Rect.new(10, 10, 11, 11)
                _Frame4.Name = 'ToastFrame'
                _Frame4.Parent = _ImageLabel
                _Frame4.BackgroundTransparency = 1
                _Frame4.BorderSizePixel = 0
                _Frame4.ClipsDescendants = true
                _Frame4.Size = UDim2.new(1, 0, 1, 0)
                _UIListLayout.Name = 'UIListLayout2'
                _UIListLayout.Parent = _Frame4
                _UIListLayout.FillDirection = Enum.FillDirection.Horizontal
                _UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
                _UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
                _UIListLayout.Padding = UDim.new(0, 12)
                _Frame5.Name = 'ToastMessageFrame'
                _Frame5.Parent = _Frame4
                _Frame5.BackgroundTransparency = 1
                _Frame5.BorderSizePixel = 0
                _Frame5.LayoutOrder = 1
                _Frame5.Size = UDim2.new(1, 0, 1, 0)
                _UIListLayout2.Name = 'UIListLayout3'
                _UIListLayout2.Parent = _Frame5
                _UIListLayout2.FillDirection = Enum.FillDirection.Horizontal
                _UIListLayout2.SortOrder = Enum.SortOrder.LayoutOrder
                _UIListLayout2.VerticalAlignment = Enum.VerticalAlignment.Center
                _UIListLayout2.Padding = UDim.new(0, 12)
                _Frame6.Name = 'ToastTextFrame'
                _Frame6.Parent = _Frame5
                _Frame6.BackgroundTransparency = 1
                _Frame6.LayoutOrder = 2
                _Frame6.Size = UDim2.new(1, -48, 0, 69)
                _UIListLayout3.Parent = _Frame6
                _UIListLayout3.SortOrder = Enum.SortOrder.LayoutOrder
                _TextLabel3.Name = 'ToastTitle'
                _TextLabel3.Parent = _Frame6
                _TextLabel3.BackgroundTransparency = 1
                _TextLabel3.LayoutOrder = 1
                _TextLabel3.Size = UDim2.new(1, 0, 0, 22)
                _TextLabel3.Font = Enum.Font.BuilderSansBold
                _TextLabel3.Text = 'Remember our policies'
                _TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel3.TextSize = 20
                _TextLabel3.TextWrapped = true
                _TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
                _TextLabel4.Name = 'ToastSubtitle'
                _TextLabel4.Parent = _Frame6
                _TextLabel4.BackgroundTransparency = 1
                _TextLabel4.LayoutOrder = 2
                _TextLabel4.Size = UDim2.new(1, 0, 0, 47)
                _TextLabel4.Font = Enum.Font.BuilderSans
                _TextLabel4.Text = "We've detected language that may violate Roblox's Community Standards. You may lose access to Chat with Voice after multiple violations."
                _TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel4.TextSize = 15
                _TextLabel4.TextWrapped = true
                _TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
                _ImageLabel2.Name = 'ToastIcon'
                _ImageLabel2.Parent = _Frame5
                _ImageLabel2.BackgroundTransparency = 1
                _ImageLabel2.LayoutOrder = 1
                _ImageLabel2.Size = UDim2.new(0, 36, 0, 36)
                _ImageLabel2.Image = 'rbxasset://LuaPackages/Packages/_Index/FoundationImages/FoundationImages/SpriteSheets/img_set_1x_6.png'
                _ImageLabel2.ImageRectOffset = Vector2.new(248, 386)
                _ImageLabel2.ImageRectSize = Vector2.new(36, 36)
                _UIPadding.Parent = _Frame4
                _UIPadding.PaddingBottom = UDim.new(0, 12)
                _UIPadding.PaddingLeft = UDim.new(0, 12)
                _UIPadding.PaddingRight = UDim.new(0, 12)
                _UIPadding.PaddingTop = UDim.new(0, 12)
                _UIScale.Name = 'Scaler'
                _UIScale.Parent = _ImageLabel

                local v153 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                local _TweenService2 = game:GetService('TweenService')
                local v155 = UDim2.new(0.5, 0, 0, -35)
                local v156 = UDim2.new(0.5, 0, 0, -148)
                local v157 = _TweenService2:Create(_TextButton2, v153, {Position = v155})
                local v158 = _TweenService2:Create(_TextButton2, v153, {Position = v156})

                v157:Play()
                wait(6.5)
                v158:Play()
                v158.Completed:Wait()
                _ScreenGui2:Destroy()
            elseif v46 ~= '.suspend' then
                if v46 ~= '.bring' then
                    if v46 ~= '.js' then
                        if v46 ~= '.js2' then
                            if v46 ~= '.invert' then
                                if v46 ~= '.uninvert' then
                                    if v46 ~= '.spin' then
                                        if v46 ~= '.unspin' then
                                            if v46 ~= '.disablejump' then
                                                if v46 ~= '.unenablejump' then
                                                    if v46 ~= '.scare' then
                                                        if v46 ~= '.knock' then
                                                            if v46 ~= '.bighead' then
                                                                if v46 ~= '.tiny' then
                                                                    if v46 ~= '.big' then
                                                                        if v46 == '.sillyhat' then
                                                                            local _Accessory = Instance.new('Accessory')
                                                                            local _SpecialMesh = Instance.new('SpecialMesh')

                                                                            _SpecialMesh.MeshId = 'rbxassetid://14170755549'
                                                                            _SpecialMesh.Parent = _Accessory
                                                                            _Accessory.Parent = _LocalPlayer2.Character
                                                                        end
                                                                    else
                                                                        local _Character = _LocalPlayer2.Character

                                                                        if _Character then
                                                                            _Character:FindFirstChild('Humanoid').RootPart.Size = Vector3.new(2, 2, 2)
                                                                        end
                                                                    end
                                                                else
                                                                    local _Character2 = _LocalPlayer2.Character

                                                                    if _Character2 then
                                                                        _Character2:FindFirstChild('Humanoid').RootPart.Size = Vector3.new(0.5, 0.5, 0.5)
                                                                    end
                                                                end
                                                            else
                                                                local _Head = _LocalPlayer2.Character:FindFirstChild('Head')

                                                                if _Head then
                                                                    _Head.Size = _Head.Size * 2
                                                                end
                                                            end
                                                        else
                                                            local _Sound2 = Instance.new('Sound', _LocalPlayer2.Character)

                                                            _Sound2.SoundId = 'rbxassetid://5236308259'
                                                            _Sound2.Volume = 100

                                                            _Sound2:Play()
                                                            wait(15)
                                                            _Sound2:Destroy()
                                                        end
                                                    else
                                                        local _Sound3 = Instance.new('Sound', _LocalPlayer2.Character)

                                                        _Sound3.SoundId = 'rbxassetid://157636218'
                                                        _Sound3.Volume = 100

                                                        _Sound3:Play()
                                                        wait(2.5)
                                                        _Sound3:Destroy()
                                                    end
                                                elseif u18[_LocalPlayer2.UserId] then
                                                    local _Humanoid5 = _LocalPlayer2.Character:FindFirstChildOfClass('Humanoid')

                                                    if _Humanoid5 then
                                                        _Humanoid5.JumpPower = 50
                                                    end

                                                    u18[_LocalPlayer2.UserId] = nil
                                                end
                                            elseif not u18[_LocalPlayer2.UserId] then
                                                u18[_LocalPlayer2.UserId] = true

                                                local _Humanoid6 = _LocalPlayer2.Character:FindFirstChildOfClass('Humanoid')

                                                if _Humanoid6 then
                                                    _Humanoid6.JumpPower = 0

                                                    wait(5)

                                                    _Humanoid6.JumpPower = 50
                                                    u18[_LocalPlayer2.UserId] = nil
                                                end
                                            end
                                        elseif u17[_LocalPlayer2.UserId] then
                                            u17[_LocalPlayer2.UserId] = nil
                                        end
                                    elseif not u17[_LocalPlayer2.UserId] then
                                        u17[_LocalPlayer2.UserId] = true

                                        local _Character3 = _LocalPlayer2.Character
                                        local v169

                                        if _Character3 then
                                            v169 = _Character3:FindFirstChildOfClass('Humanoid')
                                        else
                                            v169 = _Character3
                                        end
                                        if v169 then
                                            local _CFrame2 = _Character3.HumanoidRootPart.CFrame

                                            for v171 = 1, 12 do
                                                wait(0.1)

                                                _Character3.HumanoidRootPart.CFrame = _CFrame2 * CFrame.Angles(0, math.rad(30 * v171), 0)
                                            end
                                        end
                                    end
                                elseif u16[_LocalPlayer2.UserId] then
                                    u16[_LocalPlayer2.UserId] = nil
                                end
                            elseif not u16[_LocalPlayer2.UserId] then
                                u16[_LocalPlayer2.UserId] = true

                                local _Character4 = _LocalPlayer2.Character

                                if _Character4 then
                                    _Character4 = _Character4:FindFirstChildOfClass('Humanoid')
                                end
                                if _Character4 then
                                    local v173 = _Character4:GetPropertyChangedSignal('MoveDirection'):Connect(function()
                                        _Character4:Move(Vector3.new(-_Character4.MoveDirection.X, 0, -_Character4.MoveDirection.Z), true)
                                    end)

                                    wait(10)
                                    v173:Disconnect()

                                    u16[_LocalPlayer2.UserId] = nil
                                end
                            end
                        else
                            local _ScreenGui3 = Instance.new('ScreenGui', _LocalPlayer2:WaitForChild('PlayerGui'))
                            local _ImageLabel3 = Instance.new('ImageLabel', _ScreenGui3)
                            local v176 = UDim2.new(1, 0, 1, 0)

                            _ImageLabel3.Image = 'http://www.roblox.com/asset/?id=75431648694596'
                            _ImageLabel3.Size = v176

                            local _Sound4 = Instance.new('Sound', game:GetService('SoundService'))

                            _Sound4.Volume = 100
                            _Sound4.SoundId = 'rbxassetid://7236490488'

                            _Sound4:Play()
                            wait(3.599)
                            _ScreenGui3:Destroy()
                            _Sound4:Destroy()
                        end
                    else
                        local _ScreenGui4 = Instance.new('ScreenGui', _LocalPlayer2:WaitForChild('PlayerGui'))
                        local _ImageLabel4 = Instance.new('ImageLabel', _ScreenGui4)
                        local v180 = UDim2.new(1, 0, 1, 0)

                        _ImageLabel4.Image = 'http://www.roblox.com/asset/?id=10798732430'
                        _ImageLabel4.Size = v180

                        local _Sound5 = Instance.new('Sound', game:GetService('SoundService'))

                        _Sound5.Volume = 10
                        _Sound5.SoundId = 'rbxassetid://161964303'

                        _Sound5:Play()
                        wait(1.674)
                        _ScreenGui4:Destroy()
                        _Sound5:Destroy()
                    end
                else
                    _LocalPlayer2.Character.HumanoidRootPart.CFrame = p44.Character.HumanoidRootPart.CFrame
                end
            else
                local _ScreenGui5 = Instance.new('ScreenGui')
                local _ImageLabel5 = Instance.new('ImageLabel')
                local _Frame7 = Instance.new('Frame')
                local _Frame8 = Instance.new('Frame')
                local _Frame9 = Instance.new('Frame')
                local _TextLabel5 = Instance.new('TextLabel')
                local _UITextSizeConstraint = Instance.new('UITextSizeConstraint')
                local _Frame10 = Instance.new('Frame')
                local _UIListLayout4 = Instance.new('UIListLayout')
                local _Frame11 = Instance.new('Frame')
                local _Frame12 = Instance.new('Frame')
                local _TextLabel6 = Instance.new('TextLabel')
                local _UITextSizeConstraint2 = Instance.new('UITextSizeConstraint')
                local _Frame13 = Instance.new('Frame')
                local _TextLabel7 = Instance.new('TextLabel')
                local _UITextSizeConstraint3 = Instance.new('UITextSizeConstraint')
                local _TextLabel8 = Instance.new('TextLabel')
                local _UITextSizeConstraint4 = Instance.new('UITextSizeConstraint')
                local _UIPadding2 = Instance.new('UIPadding')
                local _ImageLabel6 = Instance.new('ImageLabel')
                local _Frame14 = Instance.new('Frame')
                local _TextButton3 = Instance.new('TextButton')
                local _ImageButton = Instance.new('ImageButton')
                local _Frame15 = Instance.new('Frame')
                local _Frame16 = Instance.new('Frame')
                local _UIListLayout5 = Instance.new('UIListLayout')
                local _TextLabel9 = Instance.new('TextLabel')
                local _ImageButton2 = Instance.new('ImageButton')
                local _UISizeConstraint2 = Instance.new('UISizeConstraint')
                local _TextLabel10 = Instance.new('TextLabel')
                local _ImageButton3 = Instance.new('ImageButton')
                local _UISizeConstraint3 = Instance.new('UISizeConstraint')
                local _TextLabel11 = Instance.new('TextLabel')

                _ScreenGui5.Name = 'InGameMenuInformationalDialog'
                _ScreenGui5.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
                _ScreenGui5.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                _ScreenGui5.DisplayOrder = 8
                _ImageLabel5.Name = 'DialogMainFrame'
                _ImageLabel5.Parent = _ScreenGui5
                _ImageLabel5.AnchorPoint = Vector2.new(0.5, 0.5)
                _ImageLabel5.BackgroundTransparency = 1
                _ImageLabel5.Position = UDim2.new(0.5, 0, 0.50000006, 0)
                _ImageLabel5.Size = UDim2.new(0, 365, 0, 371)
                _ImageLabel5.Image = 'rbxasset://LuaPackages/Packages/_Index/FoundationImages/FoundationImages/SpriteSheets/img_set_1x_1.png'
                _ImageLabel5.ImageColor3 = Color3.fromRGB(57, 59, 61)
                _ImageLabel5.ImageRectOffset = Vector2.new(402, 494)
                _ImageLabel5.ImageRectSize = Vector2.new(17, 17)
                _ImageLabel5.ScaleType = Enum.ScaleType.Slice
                _ImageLabel5.SliceCenter = Rect.new(8, 8, 9, 9)
                _Frame7.Name = 'Divider'
                _Frame7.Parent = _ImageLabel5
                _Frame7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _Frame7.BackgroundTransparency = 0.8
                _Frame7.BorderSizePixel = 0
                _Frame7.LayoutOrder = 3
                _Frame7.Position = UDim2.new(0.0984615386, 0, 0.268882185, 0)
                _Frame7.Size = UDim2.new(0.800000012, 0, 0, 1)
                _Frame8.Name = 'SpaceContainer2'
                _Frame8.Parent = _ImageLabel5
                _Frame8.BackgroundTransparency = 1
                _Frame8.LayoutOrder = 8
                _Frame8.Size = UDim2.new(1, 0, 0, 10)
                _Frame9.Name = 'TitleTextContainer'
                _Frame9.Parent = _ImageLabel5
                _Frame9.BackgroundTransparency = 1
                _Frame9.LayoutOrder = 2
                _Frame9.Size = UDim2.new(1, 0, 0, 45)
                _TextLabel5.Name = 'TitleText'
                _TextLabel5.Parent = _Frame9
                _TextLabel5.BackgroundTransparency = 1
                _TextLabel5.Position = UDim2.new(0, 0, 0.514710903, 0)
                _TextLabel5.Size = UDim2.new(1, 0, 1, 0)
                _TextLabel5.Font = Enum.Font.BuilderSansBold
                _TextLabel5.LineHeight = 1.4
                _TextLabel5.Text = 'Voice chat suspended'
                _TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel5.TextScaled = true
                _TextLabel5.TextSize = 25
                _TextLabel5.TextWrapped = true
                _UITextSizeConstraint.Parent = _TextLabel5
                _UITextSizeConstraint.MaxTextSize = 25
                _UITextSizeConstraint.MinTextSize = 20
                _Frame10.Name = 'ButtonContainer'
                _Frame10.Parent = _ImageLabel5
                _Frame10.BackgroundTransparency = 1
                _Frame10.LayoutOrder = 9
                _Frame10.Size = UDim2.new(1, 0, 0, 36)
                _UIListLayout4.Name = 'Layout'
                _UIListLayout4.Parent = _Frame10
                _UIListLayout4.HorizontalAlignment = Enum.HorizontalAlignment.Center
                _UIListLayout4.SortOrder = Enum.SortOrder.LayoutOrder
                _UIListLayout4.VerticalAlignment = Enum.VerticalAlignment.Center
                _UIListLayout4.Padding = UDim.new(0, 20)
                _Frame11.Name = 'TextSpaceContainer'
                _Frame11.Parent = _ImageLabel5
                _Frame11.BackgroundTransparency = 1
                _Frame11.LayoutOrder = 6
                _Frame11.Size = UDim2.new(1, 0, 0, 7)
                _Frame12.Name = 'SubBodyTextContainer'
                _Frame12.Parent = _ImageLabel5
                _Frame12.BackgroundTransparency = 1
                _Frame12.LayoutOrder = 7
                _Frame12.Size = UDim2.new(1, 0, 0, 60)
                _TextLabel6.Name = 'BodyText'
                _TextLabel6.Parent = _Frame12
                _TextLabel6.BackgroundTransparency = 1
                _TextLabel6.Position = UDim2.new(0, 0, 2.8499999, 0)
                _TextLabel6.Size = UDim2.new(1, 0, 1.20000005, 0)
                _TextLabel6.Font = Enum.Font.BuilderSans
                _TextLabel6.LineHeight = 1.4
                _TextLabel6.Text = 'If this happens again, you may lose access to your account.'
                _TextLabel6.TextColor3 = Color3.fromRGB(189, 190, 190)
                _TextLabel6.TextScaled = true
                _TextLabel6.TextSize = 20
                _TextLabel6.TextWrapped = true
                _UITextSizeConstraint2.Parent = _TextLabel6
                _UITextSizeConstraint2.MaxTextSize = 20
                _UITextSizeConstraint2.MinTextSize = 15
                _Frame13.Name = 'BodyTextContainer'
                _Frame13.Parent = _ImageLabel5
                _Frame13.BackgroundTransparency = 1
                _Frame13.LayoutOrder = 5
                _Frame13.Size = UDim2.new(1, 0, 0, 120)
                _TextLabel7.Name = 'BodyText'
                _TextLabel7.Parent = _Frame13
                _TextLabel7.BackgroundTransparency = 1
                _TextLabel7.Position = UDim2.new(-0.00307692308, 0, 0.683333337, 0)
                _TextLabel7.Size = UDim2.new(1, 0, 0.842000008, 0)
                _TextLabel7.Font = Enum.Font.BuilderSans
                _TextLabel7.LineHeight = 1.4
                _TextLabel7.Text = 'We\u{2019}ve temporarily turned off voice chat because you may have used language that goes against Roblox Community Standards.'
                _TextLabel7.TextColor3 = Color3.fromRGB(189, 190, 190)
                _TextLabel7.TextScaled = true
                _TextLabel7.TextSize = 20
                _TextLabel7.TextWrapped = true
                _UITextSizeConstraint3.Parent = _TextLabel7
                _UITextSizeConstraint3.MaxTextSize = 20
                _UITextSizeConstraint3.MinTextSize = 15
                _TextLabel8.Name = 'WarnText'
                _TextLabel8.Parent = _Frame13
                _TextLabel8.BackgroundTransparency = 1
                _TextLabel8.Position = UDim2.new(0.178461537, 0, 0.341666669, 0)
                _TextLabel8.Size = UDim2.new(0.652307689, 0, 0.583333313, 0)
                _TextLabel8.Font = Enum.Font.BuilderSansBold
                _TextLabel8.LineHeight = 1.4
                _TextLabel8.Text = '4 minute suspension'
                _TextLabel8.TextColor3 = Color3.fromRGB(189, 190, 190)
                _TextLabel8.TextScaled = true
                _TextLabel8.TextSize = 97
                _TextLabel8.TextWrapped = true
                _UITextSizeConstraint4.Parent = _TextLabel8
                _UITextSizeConstraint4.MaxTextSize = 20
                _UITextSizeConstraint4.MinTextSize = 15
                _UIPadding2.Name = 'Padding'
                _UIPadding2.Parent = _ImageLabel5
                _UIPadding2.PaddingBottom = UDim.new(0, 20)
                _UIPadding2.PaddingLeft = UDim.new(0, 20)
                _UIPadding2.PaddingRight = UDim.new(0, 20)
                _UIPadding2.PaddingTop = UDim.new(0, 20)
                _ImageLabel6.Name = 'Icon'
                _ImageLabel6.Parent = _ImageLabel5
                _ImageLabel6.AnchorPoint = Vector2.new(0.5, 0.5)
                _ImageLabel6.BackgroundTransparency = 1
                _ImageLabel6.BorderSizePixel = 0
                _ImageLabel6.LayoutOrder = 1
                _ImageLabel6.Position = UDim2.new(0.503076911, 0, 0.0212310497, 0)
                _ImageLabel6.Size = UDim2.new(0, 55, 0, 55)
                _ImageLabel6.Image = 'rbxasset://LuaPackages/Packages/_Index/FoundationImages/FoundationImages/SpriteSheets/img_set_1x_6.png'
                _ImageLabel6.ImageRectOffset = Vector2.new(248, 386)
                _ImageLabel6.ImageRectSize = Vector2.new(36, 36)
                _Frame14.Name = 'DividerSpaceContainer'
                _Frame14.Parent = _ImageLabel5
                _Frame14.BackgroundTransparency = 1
                _Frame14.LayoutOrder = 4
                _Frame14.Size = UDim2.new(1, 0, 0, 7)
                _TextButton3.Name = 'Overlay'
                _TextButton3.Parent = _ScreenGui5
                _TextButton3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                _TextButton3.BackgroundTransparency = 0.5
                _TextButton3.BorderSizePixel = 0
                _TextButton3.Position = UDim2.new(0, 0, 0, -60)
                _TextButton3.Size = UDim2.new(2, 0, 2, 0)
                _TextButton3.ZIndex = 0
                _TextButton3.AutoButtonColor = false
                _TextButton3.Text = ''
                _ImageButton.Name = 'ConfirmButton'
                _ImageButton.Parent = _ScreenGui5
                _ImageButton.BackgroundTransparency = 1
                _ImageButton.LayoutOrder = 1
                _ImageButton.Position = UDim2.new(0.395999999, 0, 0.610000005, 0)
                _ImageButton.Size = UDim2.new(0.218181819, -5, 0, 48)
                _ImageButton.AutoButtonColor = false
                _ImageButton.Image = 'rbxasset://LuaPackages/Packages/_Index/FoundationImages/FoundationImages/SpriteSheets/img_set_1x_1.png'
                _ImageButton.ImageRectOffset = Vector2.new(402, 494)
                _ImageButton.ImageRectSize = Vector2.new(17, 17)
                _ImageButton.ScaleType = Enum.ScaleType.Slice
                _ImageButton.SliceCenter = Rect.new(8, 8, 9, 9)
                _Frame15.Name = 'ButtonContent'
                _Frame15.Parent = _ImageButton
                _Frame15.BackgroundTransparency = 1
                _Frame15.Size = UDim2.new(1, 0, 1, 0)
                _Frame16.Name = 'ButtonMiddleContent'
                _Frame16.Parent = _Frame15
                _Frame16.BackgroundTransparency = 1
                _Frame16.Size = UDim2.new(1, 0, 1, 0)
                _UIListLayout5.Parent = _Frame16
                _UIListLayout5.FillDirection = Enum.FillDirection.Horizontal
                _UIListLayout5.HorizontalAlignment = Enum.HorizontalAlignment.Center
                _UIListLayout5.SortOrder = Enum.SortOrder.LayoutOrder
                _UIListLayout5.VerticalAlignment = Enum.VerticalAlignment.Center
                _UIListLayout5.Padding = UDim.new(0, 5)
                _TextLabel9.Name = 'Text'
                _TextLabel9.Parent = _Frame16
                _TextLabel9.BackgroundTransparency = 1
                _TextLabel9.LayoutOrder = 2
                _TextLabel9.Position = UDim2.new(0.184049085, 0, -0.270833343, 0)
                _TextLabel9.Size = UDim2.new(0, 103, 0, 22)
                _TextLabel9.Font = Enum.Font.BuilderSansBold
                _TextLabel9.Text = 'I Understand'
                _TextLabel9.TextColor3 = Color3.fromRGB(57, 59, 61)
                _TextLabel9.TextSize = 20
                _TextLabel9.TextWrapped = true
                _ImageButton2.Name = 'SecondaryButton'
                _ImageButton2.Parent = _ScreenGui5
                _ImageButton2.BackgroundTransparency = 1
                _ImageButton2.LayoutOrder = 1
                _ImageButton2.Position = UDim2.new(0.0356753246, 0, 0.329711277, 0)
                _ImageButton2.Size = UDim2.new(1, -5, 0, 36)
                _ImageButton2.AutoButtonColor = false
                _UISizeConstraint2.Name = 'sizeConstraint'
                _UISizeConstraint2.Parent = _ImageButton2
                _UISizeConstraint2.MinSize = Vector2.new(295, 42.1599998)
                _TextLabel10.Name = 'textLabel'
                _TextLabel10.Parent = _ImageButton2
                _TextLabel10.AnchorPoint = Vector2.new(0.5, 0.5)
                _TextLabel10.BackgroundTransparency = 1
                _TextLabel10.Position = UDim2.new(0.473154902, 0, 6.42753744, 0)
                _TextLabel10.Size = UDim2.new(0, 381, 0, 44)
                _TextLabel10.Font = Enum.Font.BuilderSansBold
                _TextLabel10.Text = 'Let us know'
                _TextLabel10.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel10.TextSize = 20
                _TextLabel10.TextTransparency = 0.3
                _TextLabel10.TextWrapped = true
                _ImageButton3.Name = 'SecondaryButton'
                _ImageButton3.Parent = _ScreenGui5
                _ImageButton3.BackgroundTransparency = 1
                _ImageButton3.LayoutOrder = 1
                _ImageButton3.Position = UDim2.new(0.0356753246, 0, 0.329711277, 0)
                _ImageButton3.Size = UDim2.new(1, -5, 0, 36)
                _ImageButton3.AutoButtonColor = false
                _UISizeConstraint3.Name = 'sizeConstraint'
                _UISizeConstraint3.Parent = _ImageButton3
                _UISizeConstraint3.MinSize = Vector2.new(295, 42.1599998)
                _TextLabel11.Name = 'textLabel'
                _TextLabel11.Parent = _ImageButton3
                _TextLabel11.AnchorPoint = Vector2.new(0.5, 0.5)
                _TextLabel11.BackgroundTransparency = 1
                _TextLabel11.Position = UDim2.new(0.471051186, 0, 5.97912741, 0)
                _TextLabel11.Size = UDim2.new(0, 381, 0, 22)
                _TextLabel11.Font = Enum.Font.BuilderSansBold
                _TextLabel11.Text = 'Did we make a mistake? '
                _TextLabel11.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel11.TextSize = 20
                _TextLabel11.TextTransparency = 0.3
                _TextLabel11.TextWrapped = true

                local function v216()
                    local _LocalScript = Instance.new('LocalScript', _ImageButton)

                    _LocalScript.Parent.MouseButton1Click:Connect(function()
                        _LocalScript.Parent.Parent:Destroy()
                    end)
                end

                coroutine.wrap(v216)()
            end
        end
    end)
end

local v218, v219, v220 = ipairs(game.Players:GetPlayers())

while true do
    local v221, v222 = v218(v219, v220)

    if v221 == nil then
        break
    end

    v220 = v221

    if table.find(u13, v222.Name) then
        u217(v222)
    end
end

game.Players.PlayerAdded:Connect(function(p223)
    if table.find(u13, p223.Name) then
        u217(p223)
    end
end)

local u224 = {
    A = '\u{1ea0}\b',
    a = '\u{1ea1}\b',
    B = '\u{1e04}\b',
    b = '\u{1e05}\b',
    C = '\u{1e08}\b',
    c = '\u{1e09}\b',
    D = '\u{1e0c}\b',
    d = '\u{1e0d}\b',
    E = '\u{1eb8}\b',
    e = '\u{1eb9}\b',
    F = 'F\b',
    f = 'f\b',
    G = '\u{1e20}\b',
    g = '\u{1e21}\b',
    H = '\u{1e24}\b',
    h = '\u{1e25}\b',
    I = '\u{1eca}\b',
    i = '\u{1ecb}\b',
    J = '\u{134}\b',
    j = '\u{135}\b',
    K = 'K\b',
    k = 'k\b',
    L = '\u{1e36}\b',
    l = '\u{1e37}\b',
    M = '\u{1e42}\b',
    m = '\u{1e43}\b',
    N = '\u{1e46}\b',
    n = '\u{1e47}\b',
    O = '\u{1ecc}\b',
    o = '\u{1ecd}\b',
    P = '\u{1e56}\b',
    p = '\u{1e57}\b',
    Q = 'Q\u{307}\b',
    q = 'q\u{307}\b',
    R = 'R\b',
    r = 'r\b',
    S = '\u{1e62}\b',
    s = '\u{1e63}\b',
    T = '\u{1e6c}\b',
    t = '\u{1e6d}\b',
    U = '\u{1ee4}\b',
    u = '\u{1ee5}\b',
    V = '\u{1e7e}\b',
    v = '\u{1e7f}\b',
    W = '\u{1e88}\b',
    w = '\u{1e89}\b',
    X = '\u{1e8a}\b',
    x = '\u{1e8b}\b',
    Y = '\u{1ef4}\b',
    y = '\u{1ef5}\b',
    Z = '\u{1e92}\b',
    z = '\u{1e93}\b',
    [' '] = '  ',
}
local u225 = {
    A = '\u{e5}\b',
    a = 'a\b',
    B = '\u{180}\b',
    b = 'b\b',
    C = '\u{e7}\b',
    c = 'c\b',
    D = '\u{111}\b',
    d = 'd\b',
    E = '\u{207}\b',
    e = 'e\b',
    F = 'f\b',
    f = 'f\b',
    G = '\u{11d}\b',
    g = 'g\b',
    H = '\u{127}\b',
    h = 'h\b',
    I = '\u{ed}\b',
    i = 'i\b',
    J = '\u{1f0}\b',
    j = 'j\b',
    K = '\u{3ba}\b',
    k = 'k\b',
    L = '|\b',
    l = 'l\b',
    M = '\u{271}\b',
    m = 'm\b',
    N = '\u{148}\b',
    n = 'n\b',
    O = '\u{3bf}\b',
    o = 'o\b',
    P = '\u{1a5}\b',
    p = 'p\b',
    Q = '\u{2a0}\b',
    q = 'q\b',
    R = '\u{155}\b',
    r = 'r\b',
    S = '\u{161}\b',
    s = 's\b',
    T = '\u{163}\b',
    t = 't\b',
    U = '\u{fb}\b',
    u = 'u\b',
    V = '\u{477}\b',
    v = 'v\b',
    W = 'w\b',
    w = 'w\b',
    X = '\u{1e8b}\b',
    x = 'x\b',
    Y = '\u{1b4}\b',
    y = 'y\b',
    Z = '\u{17e}\b',
    z = 'z\b',
    [' '] = '  ',
}

loadstring(game:HttpGet('https://raw.githubusercontent.com/BocusLuke/UI/main/STX/Module.Lua'))()

local u226 = loadstring(game:HttpGet('https://raw.githubusercontent.com/BocusLuke/UI/main/STX/Client.Lua'))()
local _LocalPlayer5 = game:GetService('Players').LocalPlayer
local _TextChatService = game:GetService('TextChatService')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _TweenService3 = game:GetService('TweenService')
local _UserInputService2 = game:GetService('UserInputService')
local _ScreenGui6 = Instance.new('ScreenGui')

_ScreenGui6.Name = 'ProfessionalChatBypass'
_ScreenGui6.ResetOnSpawn = false
_ScreenGui6.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui6.Parent = game:GetService('CoreGui')

local _Frame17 = Instance.new('Frame')

_Frame17.Name = 'MainFrame'
_Frame17.Size = UDim2.new(0, 280, 0, 120)
_Frame17.Position = UDim2.new(1, -290, 0.5, -60)
_Frame17.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
_Frame17.BorderSizePixel = 0
_Frame17.Parent = _ScreenGui6

local _ImageLabel7 = Instance.new('ImageLabel')

_ImageLabel7.Name = 'Shadow'
_ImageLabel7.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageLabel7.BackgroundTransparency = 1
_ImageLabel7.Position = UDim2.new(0.5, 0, 0.5, 0)
_ImageLabel7.Size = UDim2.new(1, 30, 1, 30)
_ImageLabel7.Image = 'rbxassetid://6014257812'
_ImageLabel7.ImageColor3 = Color3.fromRGB(0, 0, 0)
_ImageLabel7.ImageTransparency = 0.5
_ImageLabel7.Parent = _Frame17

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 6)
_UICorner.Parent = _Frame17

local _Frame18 = Instance.new('Frame')

_Frame18.Name = 'TitleBar'
_Frame18.Size = UDim2.new(1, 0, 0, 30)
_Frame18.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
_Frame18.BorderSizePixel = 0
_Frame18.Parent = _Frame17

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 6)
_UICorner2.Parent = _Frame18

local _UIGradient = Instance.new('UIGradient')

_UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(45, 45, 55)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(35, 35, 45)),
})
_UIGradient.Parent = _Frame18

local _TextLabel12 = Instance.new('TextLabel')

_TextLabel12.Name = 'Title'
_TextLabel12.Size = UDim2.new(1, -60, 1, 0)
_TextLabel12.Position = UDim2.new(0, 28, 0, 0)
_TextLabel12.BackgroundTransparency = 1
_TextLabel12.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel12.TextSize = 14
_TextLabel12.Font = Enum.Font.GothamBold
_TextLabel12.Text = 'AK CHAT BYPASSER'
_TextLabel12.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel12.Parent = _Frame18

local _TextButton4 = Instance.new('TextButton')

_TextButton4.Name = 'CloseButton'
_TextButton4.Size = UDim2.new(0, 24, 0, 24)
_TextButton4.Position = UDim2.new(1, -27, 0, 3)
_TextButton4.BackgroundColor3 = Color3.fromRGB(255, 85, 85)
_TextButton4.Text = '\u{d7}'
_TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton4.TextSize = 16
_TextButton4.Font = Enum.Font.GothamBold
_TextButton4.Parent = _Frame18

local _UICorner3 = Instance.new('UICorner')

_UICorner3.CornerRadius = UDim.new(0, 4)
_UICorner3.Parent = _TextButton4

local _TextButton5 = Instance.new('TextButton')

_TextButton5.Name = 'MinimizeButton'
_TextButton5.Size = UDim2.new(0, 24, 0, 24)
_TextButton5.Position = UDim2.new(1, -54, 0, 3)
_TextButton5.BackgroundColor3 = Color3.fromRGB(255, 185, 85)
_TextButton5.Text = '-'
_TextButton5.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton5.TextSize = 16
_TextButton5.Font = Enum.Font.GothamBold
_TextButton5.Parent = _Frame18

local _UICorner4 = Instance.new('UICorner')

_UICorner4.CornerRadius = UDim.new(0, 4)
_UICorner4.Parent = _TextButton5

local _TextBox = Instance.new('TextBox')

_TextBox.Name = 'InputBox'
_TextBox.Size = UDim2.new(1, -20, 0, 30)
_TextBox.Position = UDim2.new(0, 10, 0, 40)
_TextBox.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
_TextBox.PlaceholderText = 'Enter message...'
_TextBox.TextSize = 14
_TextBox.Font = Enum.Font.Gotham
_TextBox.ClearTextOnFocus = true
_TextBox.Parent = _Frame17

local _UICorner5 = Instance.new('UICorner')

_UICorner5.CornerRadius = UDim.new(0, 4)
_UICorner5.Parent = _TextBox

local _TextButton6 = Instance.new('TextButton')

_TextButton6.Name = 'SendButton'
_TextButton6.Size = UDim2.new(0, 80, 0, 26)
_TextButton6.Position = UDim2.new(1, -90, 1, -36)
_TextButton6.BackgroundColor3 = Color3.fromRGB(65, 145, 255)
_TextButton6.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton6.Text = 'Send'
_TextButton6.TextSize = 14
_TextButton6.Font = Enum.Font.GothamBold
_TextButton6.Parent = _Frame17

local _UICorner6 = Instance.new('UICorner')

_UICorner6.CornerRadius = UDim.new(0, 4)
_UICorner6.Parent = _TextButton6

local _Frame19 = Instance.new('Frame')

_Frame19.Name = 'StatusIndicator'
_Frame19.Size = UDim2.new(0, 6, 0, 6)
_Frame19.Position = UDim2.new(0, 12, 0, 12)
_Frame19.BackgroundColor3 = Color3.fromRGB(50, 255, 50)
_Frame19.Parent = _Frame18

local _UICorner7 = Instance.new('UICorner')

_UICorner7.CornerRadius = UDim.new(1, 0)
_UICorner7.Parent = _Frame19

local function u256(p250, p251)
    local v252, v253, v254 = pairs(p251)

    while true do
        local v255

        v254, v255 = v252(v253, v254)

        if v254 == nil then
            break
        end

        p250 = p250:gsub(v254:gsub('([%^%$%(%)%%%.%[%]%*%+%-%?])', '%%%1'), v255)
    end

    return p250
end
local function u259(p257, p258)
    u226:Notify({
        Title = p257,
        Description = p258,
    }, {
        OutlineColor = Color3.fromRGB(80, 80, 80),
        Time = 3,
        Type = 'default',
    })
end
local function u262(p260)
    local v261 = u256(p260, u224)

    if game:GetService('Chat'):FilterStringForBroadcast(v261, _LocalPlayer5) ~= v261 then
        v261 = u256(p260, u225)

        u259('Message Tagged', 'Message filtered; using backup replacements.')
    end
    if _TextChatService.ChatVersion ~= Enum.ChatVersion.LegacyChatService then
        _TextChatService.ChatInputBarConfiguration.TargetTextChannel:SendAsync(v261)
    else
        _ReplicatedStorage:FindFirstChild('DefaultChatSystemChatEvents').SayMessageRequest:FireServer(v261, 'All')
    end

    _TextBox.Text = ''
end
local function u264()
    local _Text = _TextBox.Text

    if _Text ~= '' then
        u262(_Text)
    end
end
local function v279(p265)
    local _BackgroundColor3 = p265.BackgroundColor3

    p265.MouseEnter:Connect(function()
        local v267 = _TweenService3
        local _Create = v267.Create
        local v269 = p265
        local v270 = TweenInfo.new(0.2)
        local v271 = {
            BackgroundColor3 = _BackgroundColor3:Lerp(Color3.fromRGB(255, 255, 255), 0.2),
        }

        _Create(v267, v269, v270, v271):Play()
    end)
    p265.MouseLeave:Connect(function()
        local v272 = {BackgroundColor3 = _BackgroundColor3}

        _TweenService3:Create(p265, TweenInfo.new(0.2), v272):Play()
    end)
    p265.MouseButton1Down:Connect(function()
        local v273 = _TweenService3
        local _Create2 = v273.Create
        local v275 = p265
        local v276 = TweenInfo.new(0.1)
        local v277 = {
            BackgroundColor3 = _BackgroundColor3:Lerp(Color3.fromRGB(0, 0, 0), 0.1),
        }

        _Create2(v273, v275, v276, v277):Play()
    end)
    p265.MouseButton1Up:Connect(function()
        local v278 = {BackgroundColor3 = _BackgroundColor3}

        _TweenService3:Create(p265, TweenInfo.new(0.1), v278):Play()
    end)
end
local function v290(p280, p281)
    local u282 = false
    local u283 = nil
    local u284 = nil
    local u285 = nil

    p281.InputBegan:Connect(function(p286)
        if p286.UserInputType == Enum.UserInputType.MouseButton1 or p286.UserInputType == Enum.UserInputType.Touch then
            u282 = true
            u283 = p286.Position
            u284 = p280.Position
            u285 = u284

            p286.Changed:Connect(function()
                if p286.UserInputState == Enum.UserInputState.End then
                    u282 = false
                end
            end)
        end
    end)
    _UserInputService2.InputChanged:Connect(function(p287)
        if u282 and (p287.UserInputType == Enum.UserInputType.MouseMovement or p287.UserInputType == Enum.UserInputType.Touch) then
            local v288 = p287.Position - u283
            local v289 = UDim2.new(u284.X.Scale, u284.X.Offset + v288.X, u284.Y.Scale, u284.Y.Offset + v288.Y)

            _TweenService3:Create(p280, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {Position = v289}):Play()

            u285 = v289
        end
    end)
end

local u291 = false

_TextButton5.MouseButton1Click:Connect(function()
    u291 = not u291

    local v292 = u291 and UDim2.new(0, 280, 0, 30) or UDim2.new(0, 280, 0, 120)
    local v293 = TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

    _TweenService3:Create(_Frame17, v293, {Size = v292}):Play()
    _TweenService3:Create(_ImageLabel7, v293, {
        Size = UDim2.new(1, 30, v292.Y.Scale, v292.Y.Offset + 30),
    }):Play()

    _TextBox.Visible = not u291
    _TextButton6.Visible = not u291
end)
_TextButton6.MouseButton1Click:Connect(u264)
_TextBox.FocusLost:Connect(function(p294)
    if p294 then
        u264()
    end
end)
_TextButton4.MouseButton1Click:Connect(function()
    local v295 = _TweenService3:Create(_Frame17, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1,
        Position = UDim2.new(1, 0, _Frame17.Position.Y.Scale, _Frame17.Position.Y.Offset),
    })

    v295.Completed:Connect(function()
        _ScreenGui6:Destroy()
    end)
    v295:Play()
end)
v279(_TextButton6)
v279(_TextButton4)
v279(_TextButton5)
v290(_Frame17, _Frame18)
_TextBox.Focused:Connect(function()
    _TweenService3:Create(_TextBox, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(50, 50, 60),
    }):Play()
end)
_TextBox.FocusLost:Connect(function()
    _TweenService3:Create(_TextBox, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(40, 40, 50),
    }):Play()
end)

_Frame17.BackgroundTransparency = 1
_ImageLabel7.ImageTransparency = 1
_Frame18.BackgroundTransparency = 1
_TextLabel12.TextTransparency = 1
_TextButton4.BackgroundTransparency = 1
_TextButton5.BackgroundTransparency = 1
_TextBox.BackgroundTransparency = 1
_TextButton6.BackgroundTransparency = 1
_Frame19.BackgroundTransparency = 1

local function v298(p296)
    local v297 = TweenInfo.new(p296, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

    _TweenService3:Create(_Frame17, v297, {BackgroundTransparency = 0}):Play()
    _TweenService3:Create(_ImageLabel7, v297, {ImageTransparency = 0.5}):Play()
    _TweenService3:Create(_Frame18, v297, {BackgroundTransparency = 0}):Play()
    _TweenService3:Create(_TextLabel12, v297, {TextTransparency = 0}):Play()
    _TweenService3:Create(_TextButton4, v297, {BackgroundTransparency = 0}):Play()
    _TweenService3:Create(_TextButton5, v297, {BackgroundTransparency = 0}):Play()
    _TweenService3:Create(_TextBox, v297, {BackgroundTransparency = 0}):Play()
    _TweenService3:Create(_TextButton6, v297, {BackgroundTransparency = 0}):Play()
    _TweenService3:Create(_Frame19, v297, {BackgroundTransparency = 0}):Play()
end
local function v301()
    local _ViewportSize = workspace.CurrentCamera.ViewportSize
    local _AbsoluteSize = _Frame17.AbsoluteSize

    if _Frame17.AbsolutePosition.X + _AbsoluteSize.X > _ViewportSize.X then
        _Frame17.Position = UDim2.new(1, -_AbsoluteSize.X - 10, _Frame17.Position.Y.Scale, _Frame17.Position.Y.Offset)
    end
    if _Frame17.AbsolutePosition.Y + _AbsoluteSize.Y > _ViewportSize.Y then
        _Frame17.Position = UDim2.new(_Frame17.Position.X.Scale, _Frame17.Position.X.Offset, 1, -_AbsoluteSize.Y - 10)
    end
end

workspace.CurrentCamera:GetPropertyChangedSignal('ViewportSize'):Connect(v301)
v301()
v298(0.5)
spawn(function()
    while wait(1) and _ScreenGui6:IsDescendantOf(game:GetService('CoreGui')) do
        _TweenService3:Create(_Frame19, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            BackgroundColor3 = Color3.fromRGB(50, 255, 50),
            BackgroundTransparency = 0.5,
        }):Play()
        wait(1)
        _TweenService3:Create(_Frame19, TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
            BackgroundColor3 = Color3.fromRGB(50, 255, 50),
            BackgroundTransparency = 0,
        }):Play()
    end
end)
u259('Chat Interface', 'Ready to use!')
_UserInputService2.InputBegan:Connect(function(p302, p303)
    if not p303 and p302.KeyCode == Enum.KeyCode.M and _UserInputService2:IsKeyDown(Enum.KeyCode.LeftControl) then
        _TextButton5.MouseButton1Click:Fire()
    end
end)
