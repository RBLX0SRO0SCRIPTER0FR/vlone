
local v1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local v2 = v1:CreateWindow({
    Name = 'Rivals Script',
    LoadingTitle = 'Paradox',
    LoadingSubtitle = 'By isabella633',
    Theme = 'Amethyst',
    MinimizeKey = Enum.KeyCode.K,
    DisableRayfieldPrompts = true,
    DisableBuildWarnings = true,
    ConfigurationSaving = {
        Enabled = false,
        FolderName = 'Paradox',
        FileName = 'Paradox Hub',
    },
    Discord = {
        Enabled = true,
        Invite = 'g4FafAdwvS',
        RememberJoins = true,
    },
    KeySystem = false,
    KeySettings = {
        Title = 'Key | Paradox Hub',
        Subtitle = 'Key System',
        Note = 'Key In Discord Server https://discord.gg/g4FafAdwvS',
        FileName = 'ParadoxHubKey',
        SaveKey = true,
        GrabKeyFromSite = true,
        Key = {
            'https://pastebin.com/raw/2zBPVcPm',
        },
    },
})
local _Home = v2:CreateTab('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Home', nil)

_Home:CreateSection('Main')
v1:Notify({
    Title = 'You executed the script',
    Content = '',
    Duration = 5,
    Image = 13047715178,
    Actions = {
        Ignore = {
            Name = 'Okay!',
            Callback = function()
                print('The user tapped Okay!')
            end,
        },
    },
})

local _VirtualInputManager = game:GetService('VirtualInputManager')
local _RunService = game:GetService('RunService')
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer

if not _LocalPlayer.Character then
    _LocalPlayer.CharacterAdded:Wait()
end

game:GetService('Workspace')

local _CurrentCamera = workspace.CurrentCamera
local _UserInputService = game:GetService('UserInputService')
local v10 = _UserInputService
local u11 = _UserInputService.GetMouseLocation(v10)

_RunService.RenderStepped:Connect(function()
    u11 = _UserInputService:GetMouseLocation()
end)

local u12 = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
local u13 = {
    AimBot = {
        Checks = {
            TeamCheck = true,
            WallCheck = true,
            AliveCheck = true,
        },
        Fov = {
            Enable = true,
            Visible = true,
            Thickness = 0.6,
            Color = Color3.fromRGB(255, 255, 255),
            LockColor = Color3.fromRGB(255, 255, 255),
            OffColor = Color3.fromRGB(255, 0, 0),
            Filled = false,
            Size = 60,
        },
        Values = {
            Enable = true,
            Toggle = true,
            HitPart = 'HitboxHead',
            HitPartList = {
                'Head',
                'LeftFoot',
                'LeftHand',
                'LeftLowerArm',
                'LeftLowerLeg',
                'LeftUpperArm',
                'LowerTorso',
                'RightFoot',
                'RightHand',
                'RightLowerArm',
                'RightLowerLeg',
                'RightUpperArm',
                'RightUpperLeg',
                'UpperTorso',
                'HitboxBody',
                'FakeMass',
                'HitboxBodySmall',
                'HumanoidRootPart',
            },
            TriggerKey = nil,
        },
    },
    Esp = {
        Checks = {
            TeamCheck = true,
            WallCheck = false,
            AliveCheck = true,
        },
        Values = {
            Enabled = true,
            FillColor = Color3.fromRGB(255, 0, 0),
            FillTransparency = 0.5,
            OutlineColor = Color3.fromRGB(200, 200, 200),
            OutlineTransparency = 0,
        },
    },
}
local u15 = _Home:CreateToggle({
    Name = '[Retoggle to turn off and on] Silent and ESP [White means on, red means off]',
    CurrentValue = false,
    Flag = 'Toggle1',
    Callback = function(p14)
        u13.AimBot.Values.Enable = p14
        u13.Esp.Values.Enabled = p14
    end,
})
local _Circle = Drawing.new('Circle')

_Circle.Visible = u13.AimBot.Fov.Visible
_Circle.Thickness = u13.AimBot.Fov.Thickness
_Circle.Color = u13.AimBot.Fov.Color
_Circle.Filled = u13.AimBot.Fov.Filled
_Circle.Radius = u13.AimBot.Fov.Size
_Circle.Position = u11

_Home:CreateSlider({
    Name = 'FOV SIZE',
    Range = {1, 1000},
    Increment = 1,
    Suffix = ' FOV',
    CurrentValue = u13.AimBot.Fov.Size,
    Flag = 'FovSlider',
    Callback = function(p17)
        u13.AimBot.Fov.Size = p17
        _Circle.Radius = p17
    end,
})
_RunService.RenderStepped:Connect(function()
    _Circle.Position = u11
    _Circle.Radius = u13.AimBot.Fov.Size
end)
coroutine.wrap(function()
    local u18 = false

    local function v28(p19)
        local v20 = _Players
        local v21, v22, v23 = ipairs(v20:GetPlayers())

        while true do
            local v24

            v23, v24 = v21(v22, v23)

            if v23 == nil then
                break
            end
            if v24 ~= _LocalPlayer and v24.Character and (v24.Character:FindFirstChild(p19) and (not u13.AimBot.Checks.AliveCheck or (not v24.Character:FindFirstChildOfClass('Humanoid') or v24.Character.Humanoid.Health > 0))) then
                local v25 = workspace:FindPartOnRayWithIgnoreList(Ray.new(_CurrentCamera.CFrame.Position, (v24.Character[p19].Position - _CurrentCamera.CFrame.Position).Unit * (v24.Character[p19].Position - _CurrentCamera.CFrame.Position).Magnitude), {
                    _LocalPlayer.Character,
                    _CurrentCamera,
                })

                if (not u13.AimBot.Checks.WallCheck or v25 and v25:IsDescendantOf(v24.Character)) and not (u13.AimBot.Checks.TeamCheck and (v24.Character:FindFirstChild('HumanoidRootPart') and v24.Character.HumanoidRootPart:FindFirstChild('TeammateLabel'))) then
                    local v26 = _CurrentCamera:WorldToViewportPoint(v24.Character[p19].Position)
                    local _Magnitude = (Vector2.new(v26.X, v26.Y) - u11).Magnitude

                    if not u13.AimBot.Fov.Enable or u13.AimBot.Fov.Size >= _Magnitude then
                        return v24
                    end
                end
            end
        end
    end
    local function u29()
        if u13.AimBot.Values.Enable then
            u18 = not u18
        end
    end

    function u15.Callback(p30)
        u13.AimBot.Values.Enable = p30

        u29()
    end

    local v31 = u18

    while task.wait() do
        if u13.AimBot.Values.Enable and not _LocalPlayer.PlayerGui.MainGui.MainFrame.Lobby.Currency.Visible then
            local v32 = v28(u13.AimBot.Values.HitPart)

            if v32 == nil then
                _Circle.Color = u13.AimBot.Fov.Color
            else
                _Circle.Color = u13.AimBot.Fov.LockColor
            end
            if u13.AimBot.Values.Toggle == true and v31 == false then
                _Circle.Color = u13.AimBot.Fov.OffColor
            end
            if v32 and v32.Character and (v32.Character:FindFirstChild(u13.AimBot.Values.HitPart) and v31 and (_CurrentCamera:WorldToViewportPoint(v32.Character[u13.AimBot.Values.HitPart].Position).Z > 0 and u13.AimBot.Values.Toggle)) then
                _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position + (v32.Character[u13.AimBot.Values.HitPart].Position - _CurrentCamera.CFrame.Position).Unit * 0.5, v32.Character[u13.AimBot.Values.HitPart].Position)

                _VirtualInputManager:SendMouseButtonEvent(u12.X, u12.Y, 0, true, game, 0)
                task.wait()
                _VirtualInputManager:SendMouseButtonEvent(u12.X, u12.Y, 0, false, game, 0)
            end
        end
    end
end)()
coroutine.wrap(function()
    while task.wait() do
        local v33 = _Players
        local v34, v35, v36 = pairs(v33:GetPlayers())

        while true do
            local v37

            v36, v37 = v34(v35, v36)

            if v36 == nil then
                break
            end
            if v37 ~= _LocalPlayer and v37.Character then
                local _Esp = v37.Character:FindFirstChild('Esp')

                if u13.Esp.Checks.AliveCheck and (v37.Character:FindFirstChildOfClass('Humanoid') and v37.Character.Humanoid.Health <= 0) then
                    if _Esp then
                        _Esp:Destroy()
                    end
                elseif u13.Esp.Checks.TeamCheck and (v37.Character:FindFirstChild('HumanoidRootPart') and v37.Character.HumanoidRootPart:FindFirstChild('TeammateLabel')) then
                    if _Esp then
                        _Esp:Destroy()
                    end
                else
                    if not _Esp then
                        _Esp = Instance.new('Highlight')
                        _Esp.RobloxLocked = true
                        _Esp.Name = 'Esp'
                        _Esp.Adornee = v37.Character
                        _Esp.Parent = v37.Character
                    end
                    if _Esp then
                        if u13.Esp.Checks.WallCheck then
                            _Esp.DepthMode = Enum.HighlightDepthMode.Occluded
                        else
                            _Esp.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                        end

                        _Esp.Enabled = u13.Esp.Values.Enabled
                        _Esp.FillColor = u13.Esp.Values.FillColor
                        _Esp.FillTransparency = u13.Esp.Values.FillTransparency
                        _Esp.OutlineColor = u13.Esp.Values.OutlineColor
                        _Esp.OutlineTransparency = u13.Esp.Values.OutlineTransparency
                    end
                end
            end
        end
    end
end)()
coroutine.wrap(function()
    while task.wait(0.1) do
        local v39 = _Players
        local v40, v41, v42 = pairs(v39:GetPlayers())

        while true do
            local v43

            v42, v43 = v40(v41, v42)

            if v42 == nil then
                break
            end
            if v43 ~= _LocalPlayer and v43.Character and v43.Character:FindFirstChild('Humanoid') then
                local _Humanoid = v43.Character:FindFirstChild('Humanoid')
                local _Head = v43.Character:FindFirstChild('Head')

                if _Humanoid and (_Humanoid.Health > 0 and (_Head and not _Head:FindFirstChild('HealthBar'))) then
                    local _BillboardGui = Instance.new('BillboardGui')

                    _BillboardGui.Name = 'HealthBar'
                    _BillboardGui.Adornee = _Head
                    _BillboardGui.Size = UDim2.new(4, 0, 1, 0)
                    _BillboardGui.StudsOffset = Vector3.new(0, 2, 0)
                    _BillboardGui.AlwaysOnTop = true
                    _BillboardGui.Parent = _Head

                    local _Frame = Instance.new('Frame')

                    _Frame.Size = UDim2.new(1, 0, 0.2, 0)
                    _Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                    _Frame.BackgroundTransparency = 0.5
                    _Frame.Parent = _BillboardGui

                    local _Frame2 = Instance.new('Frame')

                    _Frame2.Size = UDim2.new(1, 0, 1, 0)
                    _Frame2.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                    _Frame2.Parent = _Frame

                    _Humanoid.HealthChanged:Connect(function()
                        local v49 = _Humanoid.Health / _Humanoid.MaxHealth

                        _Frame2.Size = UDim2.new(v49, 0, 1, 0)

                        if v49 < 0.3 then
                            _Frame2.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                        elseif v49 < 0.7 then
                            _Frame2.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
                        else
                            _Frame2.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
                        end
                    end)
                end
            end
        end
    end
end)()

local _TeleportService = game:GetService('TeleportService')
local _LocalPlayer2 = game:GetService('Players').LocalPlayer
local _PlaceId = game.PlaceId

_Home:CreateButton({
    Name = 'Rejoin Server',
    Callback = function()
        local v53, v54 = pcall(function()
            _TeleportService:Teleport(_PlaceId, _LocalPlayer2)
        end)

        if not v53 then
            warn('Failed to teleport: ' .. v54)
        end
    end,
})
_Home:CreateButton({
    Name = 'Share the discord! [Spams]',
    Callback = function()
        local v55 = {
            AutoChat_Time = 1,
            AutoChat_Delay = 1,
            AutoChat = true,
        }
        local _TextChatService = game:GetService('TextChatService')
        local _TargetTextChannel = _TextChatService.ChatInputBarConfiguration.TargetTextChannel

        local function v59(p58)
            if _TextChatService.ChatVersion ~= Enum.ChatVersion.LegacyChatService then
                _TargetTextChannel:SendAsync(p58)
            else
                game:GetService('ReplicatedStorage'):FindFirstChild('DefaultChatSystemChatEvents').SayMessageRequest:FireServer(p58, 'All')
            end
        end

        local v60 = '<J<O<I<N<T<H<E<D<I<S<C<O<R<D<F<O<R<T<H<E<S<C<R<I<P<T<sj4zH4QhSv'

        while task.wait(v55.AutoChat_Time) do
            v59(v60)
            print('Sent Message')
        end
    end,
})

local _Players2 = game:GetService('Players')
local _LocalPlayer3 = _Players2.LocalPlayer

local function u72()
    local v63 = _Players2
    local v64, v65, v66 = pairs(v63:GetPlayers())

    while true do
        local v67

        v66, v67 = v64(v65, v66)

        if v66 == nil then
            break
        end
        if v67 ~= _LocalPlayer3 and v67.Character and v67.Character:FindFirstChild('HumanoidRootPart') then
            local _Humanoid2 = v67.Character:FindFirstChildOfClass('Humanoid')

            if _Humanoid2 and _Humanoid2.Health > 0 then
                local _HumanoidRootPart = v67.Character.HumanoidRootPart
                local _Position = _HumanoidRootPart.Position
                local v71 = _Position - _HumanoidRootPart.CFrame.LookVector * 3

                _LocalPlayer3.Character:SetPrimaryPartCFrame(CFrame.new(v71, _Position))

                return
            end
        end
    end
end

_Home:CreateKeybind({
    Name = "Teleport Behind Enemy [Only meant for 1v1's not in public]",
    CurrentKeybind = 'Q',
    HoldToInteract = true,
    Flag = 'Keybind1',
    Callback = function(_)
        u72()
    end,
})

local _RAGE = v2:CreateTab('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} RAGE', nil)

_RAGE:CreateSection('RAGE')
_RAGE:CreateToggle({
    Name = 'Noclip',
    CurrentValue = false,
    Flag = 'Toggle1',
    Callback = function(p74)
        local _LocalPlayer4 = game:GetService('Players').LocalPlayer
        local _RunService2 = game:GetService('RunService')
        local v77 = nil

        if p74 then
            _RunService2.Stepped:Connect(function()
                if _LocalPlayer4.Character then
                    local v78, v79, v80 = pairs(_LocalPlayer4.Character:GetDescendants())

                    while true do
                        local v81

                        v80, v81 = v78(v79, v80)

                        if v80 == nil then
                            break
                        end
                        if v81:IsA('BasePart') and v81.CanCollide then
                            v81.CanCollide = false
                        end
                    end
                end
            end)
        else
            if v77 then
                v77:Disconnect()
            end
            if _LocalPlayer4.Character then
                local v82, v83, v84 = pairs(_LocalPlayer4.Character:GetDescendants())

                while true do
                    local v85

                    v84, v85 = v82(v83, v84)

                    if v84 == nil then
                        break
                    end
                    if v85:IsA('BasePart') then
                        v85.CanCollide = true
                    end
                end
            end
        end
    end,
})
_RAGE:CreateButton({
    Name = 'Infinite Jump',
    Callback = function()
        local _UserInputService2 = game:GetService('UserInputService')
        local _LocalPlayer5 = game:GetService('Players').LocalPlayer

        if _LocalPlayer5 then
            local u88 = true

            _UserInputService2.JumpRequest:Connect(function()
                local v89 = u88 and _LocalPlayer5.Character and _LocalPlayer5.Character:FindFirstChildOfClass('Humanoid')

                if v89 then
                    v89:ChangeState(Enum.HumanoidStateType.Jumping)
                end
            end)
            print('Infinite Jump activated!')
        else
            warn('This script must be run as a LocalScript.')
        end
    end,
})

local _ScreenGui = Instance.new('ScreenGui')
local _ImageButton = Instance.new('ImageButton')
local _UICorner = Instance.new('UICorner')

_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ImageButton.Parent = _ScreenGui
_ImageButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton.BorderSizePixel = 0
_ImageButton.Position = UDim2.new(0.120833337, 0, 0.0952890813, 0)
_ImageButton.Size = UDim2.new(0, 50, 0, 50)
_ImageButton.Image = 'rbxassetid://83582647628443'
_ImageButton.Draggable = true
_UICorner.Parent = _ImageButton

_ImageButton.MouseButton1Click:Connect(function()
    game:GetService('VirtualInputManager'):SendKeyEvent(true, Enum.KeyCode.K, false, game)
end)
