
local _VascalV2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Patskorn/GUI/main/Copy-SynapOver.lua'))():new('Vascal V2', '[Vascal:Carl]')
local _VascalCarlLocks = _VascalV2:Tap('Vascal Carl Locks')
local _Owners = _VascalV2:Tap('Owners')
local _locks = _VascalV2:Tap('locks')
local _misc = _VascalV2:Tap('misc')

_VascalCarlLocks:Button('Vascal Camlock tool', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Gwaporoblox/VascalCamlockTool/main/Sub-to-vascal'))()
    print('Button')
end)
_VascalCarlLocks:Button('Vascal AntiLock', function()
    local u6 = true
    local u7 = 'z'
    local u8 = 2.8
    local u9 = -35

    function AA()
        local _Velocity = game.Players.LocalPlayer.Character.HumanoidRootPart.Velocity

        game.Players.LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3.new(_Velocity.X, u9, _Velocity.Z)
        game.Players.LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3.new(_Velocity.X, _Velocity.Y, _Velocity.Z)
        game.Players.LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3.new(_Velocity.X, u9, _Velocity.Z)
        game.Players.LocalPlayer.Character.Humanoid.HipHeight = u8
    end

    game:GetService('UserInputService').InputBegan:Connect(function(p11)
        local v12 = u7

        if p11.KeyCode == Enum.KeyCode[v12:upper()] and not game:GetService('UserInputService'):GetFocusedTextBox() then
            if u6 then
                u6 = false
                game.Players.LocalPlayer.Character.Humanoid.HipHeight = u8
            elseif not u6 then
                u6 = true

                while u6 do
                    AA()
                    task.wait()
                end
            end
        end
    end)
    print('Button')
end)
_VascalCarlLocks:Button('Vascallock Button', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Gwaporoblox/VascalLock/main/README.md'))()
    print('Button')
end)
_VascalCarlLocks:Button('Vascal Silent Aim', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Gwaporoblox/VascalSilentaim/main/README.md'))()
    print('Button')
end)
_VascalCarlLocks:Button('Vascal Streamable', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Gwaporoblox/Sub-to-vascal/main/Vascal-Streamable'))()
    print('Button')
end)
_VascalCarlLocks:Button('Z tool for antilock', function()
    getgenv().keytoclick = 'z'
    tool = Instance.new('Tool')
    tool.RequiresHandle = false
    tool.Name = keytoclick

    tool.Activated:connect(function()
        game:service('VirtualInputManager'):SendKeyEvent(true, keytoclick, false, game)
    end)

    tool.Parent = game.Players.LocalPlayer.Backpack

    game.StarterGui:SetCore('SendNotification', {
        Title = 'Vascal',
        Text = 'Subscribe to vascal',
    })

    local _LocalPlayer = game.Players.LocalPlayer;

    (function()
        _LocalPlayer.CharacterAdded:Connect(onCharacterAdded)
    end)()
    _LocalPlayer.CharacterRemoving:Connect(function()
        tool.Parent = game.Players.LocalPlayer.Backpack
    end)
    print('Button')
end)
_VascalCarlLocks:Button('CarlLock Button (op sets) ', function()
    local _Players = game:GetService('Players')
    local _RunService = game:GetService('RunService')
    local _LocalPlayer2 = _Players.LocalPlayer

    game.Players.LocalPlayer:GetMouse()

    local u17 = false
    local u18 = 0.1768521

    function FindNearestEnemy()
        local _huge = math.huge
        local v20 = Vector2.new(game:GetService('GuiService'):GetScreenResolution().X / 2, game:GetService('GuiService'):GetScreenResolution().Y / 2)
        local v21, v22, v23 = ipairs(game:GetService('Players'):GetPlayers())
        local v24 = nil

        while true do
            local v25

            v23, v25 = v21(v22, v23)

            if v23 == nil then
                break
            end
            if v25 ~= _LocalPlayer2 then
                local _Character = v25.Character

                if _Character and (_Character:FindFirstChild('HumanoidRootPart') and _Character.Humanoid.Health > 0) then
                    local v27, v28 = game:GetService('Workspace').CurrentCamera:WorldToViewportPoint(_Character.HumanoidRootPart.Position)

                    if v28 then
                        local _Magnitude = (v20 - Vector2.new(v27.X, v27.Y)).Magnitude

                        if _Magnitude < _huge then
                            v24 = _Character.HumanoidRootPart
                            _huge = _Magnitude
                        end
                    end
                end
            end
        end

        return v24
    end

    local u30 = nil
    local u31 = nil

    _RunService.Heartbeat:Connect(function()
        if u17 ~= true then
            if u31 then
                u31:Destroy()
            end
        elseif u30 then
            local _CurrentCamera = workspace.CurrentCamera

            _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.p, u30.Position + u30.Velocity * u18)

            if u31 then
                u31.Enabled = true
                u31.Parent = u30
                u31.Face = Enum.NormalId.Front
            end
        end
    end)

    local _ScreenGui = Instance.new('ScreenGui')
    local _Frame = Instance.new('Frame')
    local _UICorner = Instance.new('UICorner')
    local _TextButton = Instance.new('TextButton')
    local _UICorner2 = Instance.new('UICorner')

    _ScreenGui.Name = 'Carl'
    _ScreenGui.Parent = game.CoreGui
    _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _Frame.Parent = _ScreenGui
    _Frame.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
    _Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame.BorderSizePixel = 0
    _Frame.Position = UDim2.new(0.133798108, 0, 0.20107238, 0)
    _Frame.Size = UDim2.new(0, 202, 0, 70)
    _Frame.Active = true
    _Frame.Draggable = true

    local function v38()
        _Frame.Position = UDim2.new(0.5, -_Frame.AbsoluteSize.X / 2, 0, -_Frame.AbsoluteSize.Y / 2)
    end

    v38()

    local v39 = _Frame

    _Frame.GetPropertyChangedSignal(v39, 'AbsoluteSize'):Connect(v38)

    _UICorner.Parent = _Frame
    _TextButton.Parent = _Frame
    _TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton.BackgroundTransparency = 5
    _TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton.BorderSizePixel = 0
    _TextButton.Position = UDim2.new(0.0792079195, 0, 0.18571429, 0)
    _TextButton.Size = UDim2.new(0, 170, 0, 44)
    _TextButton.Font = Enum.Font.SourceSansSemibold
    _TextButton.Text = 'Carl OFF'
    _TextButton.TextColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton.TextScaled = true
    _TextButton.TextSize = 11
    _TextButton.TextWrapped = true

    _TextButton.MouseButton1Click:Connect(function()
        u17 = not u17
        _TextButton.Text = u17 and 'Carl ON' or 'Carl OFF'
        u30 = u17 and FindNearestEnemy() or nil

        if u17 then
            u31 = Instance.new('SurfaceLight')
            u31.Color = Color3.fromRGB(0, 0, 0)
            u31.Brightness = 10
        elseif u31 then
            u31:Destroy()
        end
    end)

    _UICorner2.Parent = _TextButton

    print('Button')
end)
_Owners:Dropdown('Owners', {
    'Carl',
    'Vascal',
}, function(p40)
    print(p40)
end)
_locks:Button('Fake tryhard anim', function()
    while true do
        local _Animate = game.Players.LocalPlayer.Character.Animate

        _Animate.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=782841498'
        _Animate.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=782841498'
        _Animate.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=616168032'
        _Animate.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=616163682'
        _Animate.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=1083218792'
        _Animate.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=1083439238'
        _Animate.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=707829716'
        game.Players.LocalPlayer.Character.Humanoid.Jump = false

        wait(1)
    end
end)
_locks:Button('Keyboard Gui', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/advxzivhsjjdhxhsidifvsh/mobkeyboard/main/main.txt', true))()
    print('Button')
end)
_locks:Button('Nyula', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/advxzivhsjjdhxhsidifvsh/mobkeyboard/main/main.txt', true))()
    print('Button')
end)
_locks:Button('Kirbsware antilock', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/wenny69420/KirbswareScripts/main/MobileV3'))()
    print('Button')
end)
_locks:Button('bladlock gui', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/sdfesdfsedf/srgtergasdfs/main/wwwwwww', true))()
    print('Button')
end)
_locks:Button('shiftlock for macro', function()
    loadstring(game:HttpGet('https://scriptblox.com/raw/Baseplate-Universal-Script-Permanent-Shift-Lock-6924'))()
    print('Button')
end)
_locks:Button('Tpwalk gui', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/TheRealXORA/Roblox-Scripts/main/Tpwalk%20V4%20%5B%20BETA%20%5D.lua', true))()
    print('Button')
end)
_locks:Button('Triphub camlock', function()
    getgenv().Camlock_Settings = {
        Prediction = 0.159,
        AimPart = 'HumanoidRootPart',
        Key = 'q',
        AutoPrediction = true,
        Notification = true,
        Button = true,
        AntiGroundShots = false,
        UnderGroundResolver = false,
        Credits = 'space_0999',
        DiscordServer = 'discord.gg/SKhamGzTdn',
    }

    loadstring(game:HttpGet('https://raw.githubusercontent.com/elxocasXD/Trip-Hub/main/Scripts/Cam%20Lock.lua'))()
    print('Button')
end)
_misc:Button('fake tryhard animation', function()
    while true do
        local _Animate2 = game.Players.LocalPlayer.Character.Animate

        _Animate2.idle.Animation1.AnimationId = 'http://www.roblox.com/asset/?id=782841498'
        _Animate2.idle.Animation2.AnimationId = 'http://www.roblox.com/asset/?id=782841498'
        _Animate2.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=616168032'
        _Animate2.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=616163682'
        _Animate2.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=1083218792'
        _Animate2.climb.ClimbAnim.AnimationId = 'http://www.roblox.com/asset/?id=1083439238'
        _Animate2.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=707829716'
        game.Players.LocalPlayer.Character.Humanoid.Jump = false

        wait(1)
    end
end)
_misc:Button('2nd menu', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/carl1212s/skibd/main/README.md'))()
    print('Button')
end)
_misc:Button('Silent aim resolver', function()
    function Callback()
        local _HumanoidRootPart = Aiming.Selected.Character.HumanoidRootPart

        _HumanoidRootPart.Velocity = Vector3.new(_HumanoidRootPart.Velocity.X, 0, _HumanoidRootPart.Velocity.Y, _HumanoidRootPart.Velocity.Z)
        _HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(_HumanoidRootPart.Velocity.X, 0, _HumanoidRootPart.Velocity.Y, _HumanoidRootPart.Velocity.Z)
    end

    print('Button')
end)
