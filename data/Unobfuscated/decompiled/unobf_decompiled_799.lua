
local _LocalPlayer = game.Players.LocalPlayer

function Player(p2)
    if p2 == '' then
        return nil
    end
    if p2 == 'random' then
        return game:GetService('Players'):GetPlayers()[math.random(1, #game:GetService('Players'):GetPlayers())]
    end

    local v3, v4, v5 = pairs(game:GetService('Players'):GetPlayers())

    while true do
        local v6

        v5, v6 = v3(v4, v5)

        if v5 == nil then
            break
        end
        if (v6.Name:lower():sub(1, #p2) == p2:lower() or v6.DisplayName:lower():sub(1, #p2) == p2) and (v6 and v6 ~= game.Players.LocalPlayer) then
            return v6
        end
    end
end

local v7 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()

loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()

local u8 = Fluent:CreateWindow({
    Title = '56r Hub | ',
    SubTitle = 'Dahood',
    TabWidth = 150,
    Size = UDim2.fromOffset(500, 350),
    Acrylic = true,
    Theme = 'Darker',
    MinimizeKey = Enum.KeyCode.LeftControl,
})
local v9 = {}
local v10 = u8

v9.Home = u8.AddTab(v10, {
    Title = 'Home',
    Icon = 'rbxassetid://11433532654',
})

local v11 = u8

v9.Main = u8.AddTab(v11, {
    Title = 'Main',
    Icon = 'rbxassetid://11326876816',
})

local v12 = u8

v9.Target = u8.AddTab(v12, {
    Title = 'Target',
    Icon = 'rbxassetid://12975590681',
})

local v13 = u8

v9.Misc = u8.AddTab(v13, {
    Title = 'Misc',
    Icon = 'rbxassetid://11419703033',
})

local v14 = u8

v9.Settings = u8.AddTab(v14, {
    Title = 'Settings',
    Icon = 'settings',
})

v7:Notify({
    Title = '56r Hub ',
    Content = 'Welcome To 56r Hub',
    SubContent = 'Thanks .',
    Duration = 3,
})

local v15 = u8

u8.SelectTab(v15, 1)
v9.Home:AddParagraph({
    Title = 'User Information',
    Content = 'DisplayName : ' .. _LocalPlayer.DisplayName .. '\n' .. 'Username : ' .. _LocalPlayer.Name,
})
v9.Home:AddParagraph({
    Title = 'Developer',
    Content = 'The Developer Is 56r',
})
v9.Home:AddButton({
    Title = 'Copy Discord Server',
    Description = 'Join The Discord Server To Get More Feature',
    Callback = function()
        print('nothing')
    end,
})
v9.Main:AddParagraph({
    Title = 'Auto',
    Content = 'Auto Farm , Auto Anything .',
})

local _Dropdown = v9.Main:AddDropdown('Dropdown', {
    Title = 'Choose Farm',
    Values = {
        'ATM',
        'Stomp',
        'Lettuce',
        'Money',
    },
    Multi = false,
    Default = 1,
})

_Dropdown:SetValue('ATM')
_Dropdown:OnChanged(function(p17)
    getgenv().FarmChoose = p17
end)

local u18 = nil
local _MyToggle = v9.Main:AddToggle('MyToggle', {
    Title = 'Auto Farm',
    Default = false,
})

v9.Main:AddToggle('MyToggle', {
    Title = 'Auto Stomp',
    Default = false,
}):OnChanged(function(p20)
    getgenv().AutoStomp = p20

    task.spawn(function()
        while getgenv().AutoStomp do
            pcall(function()
                local v21, v22, v23 = pairs(game.Players:GetPlayers())

                while true do
                    local v24

                    v23, v24 = v21(v22, v23)

                    if v23 == nil then
                        break
                    end
                    if v24 ~= Plr and v24.Character and (v24.Character:FindFirstChild('HumanoidRootPart') and (v24.Character:FindFirstChild('BodyEffects') and (v24.Character.BodyEffects:FindFirstChild('K.O') and (v24.Character.BodyEffects:FindFirstChild('K.O').Value and (Plr.Character.HumanoidRootPart.Position - v24.Character.HumanoidRootPart.Position).Magnitude < 6)))) then
                        game:GetService('ReplicatedStorage'):WaitForChild('MainEvent'):FireServer('Stomp')
                    end
                end
            end)
            task.wait(0.25)
        end
    end)
end)
v9.Main:AddToggle('MyToggle', {
    Title = 'Auto Block',
    Default = false,
}):OnChanged(function(p25)
    getgenv().AutoBlock = p25

    repeat
        task.wait()
        pcall(function()
            local v26, v27, v28 = pairs(game.Players:GetPlayers())

            while true do
                local v29

                v28, v29 = v26(v27, v28)

                if v28 == nil then
                    break
                end

                local _Magnitude = (_LocalPlayer.Character.HumanoidRootPart.Position - v29.Character.HumanoidRootPart.Position).Magnitude

                if v29.Character:FindFirstChild('BodyEffects'):FindFirstChild('Attacking').Value and _Magnitude < 6 then
                    game:GetService('ReplicatedStorage'):WaitForChild('MainEvent'):FireServer('Block', true)
                else
                    game:GetService('ReplicatedStorage'):WaitForChild('MainEvent'):FireServer('Block', false)
                end
            end
        end)
    until not getgenv().AutoBlock
end)
v9.Main:AddToggle('HighMediumArmor', {
    Title = 'Auto Buy High-Medium Armor',
    Default = false,
}):OnChanged(function(p31)
    getgenv().BuyHighArmor = p31

    local u32 = nil

    repeat
        task.wait()
        pcall(function()
            if tonumber(game:GetService('Players').LocalPlayer:FindFirstChild('DataFolder'):FindFirstChild('Information').ArmorSave.Value) < 31 then
                u32 = _LocalPlayer.Character.HumanoidRootPart.CFrame

                task.wait(0.1)

                _LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.Ignored.Shop['[High-Medium Armor] - $2513'].Head.CFrame

                task.wait()
                task.wait(0.1)
                fireclickdetector(workspace.Ignored.Shop['[High-Medium Armor] - $2513'].ClickDetector)
                task.wait(0.1)
                task.wait(0.1)

                _LocalPlayer.Character.HumanoidRootPart.CFrame = u32

                task.wait(0.1)
            end
        end)
    until not getgenv().BuyHighArmor
end)
v9.Main:AddParagraph({
    Title = 'Antis',
    Content = 'Nothing .',
})
v9.Main:AddToggle('MyToggle', {
    Title = 'Anti Stomp',
    Default = false,
}):OnChanged(function(p33)
    getgenv().AntiStomp = p33

    repeat
        task.wait()
        pcall(function()
            if _LocalPlayer.Character.BodyEffects['K.O'].Value then
                _LocalPlayer.Character:FindFirstChild('Head'):Destroy()
                _LocalPlayer.Character:FindFirstChild('HumanoidRootPart'):Destroy()
                _LocalPlayer.Character:FindFirstChild('LowerTorso'):Destroy()
            end
        end)
    until not getgenv().AntiStomp
end)
v9.Main:AddToggle('MyToggle', {
    Title = 'Anti Jail',
    Default = false,
}):OnChanged(function(p34)
    getgenv().AntiStomp = p34

    repeat
        task.wait()
        pcall(function()
            if _LocalPlayer.Character.BodyEffects.Cuff.Value then
                if _LocalPlayer.Backpack:FindFirstChild('[Key]') or _LocalPlayer.Character:FindFirstChild('[Key]') then
                    _LocalPlayer.Backpack:FindFirstChild('[Key]').Parent = _LocalPlayer.Character
                else
                    getgenv().SavePos = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.Ignored.Shop['[Key] - $137'].Head.CFrame * CFrame.new(0, -5, 0) * CFrame.Angles(math.pi * 0.5, 0, 0)

                    fireclickdetector(workspace.Ignored.Shop['[Key] - $137'].ClickDetector)
                    task.wait()

                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = getgenv().SavePos
                end
            end
        end)
    until not getgenv().AntiStomp
end)
v9.Main:AddToggle('MyToggle', {
    Title = 'Anti Cooldown Jump',
    Default = false,
}):OnChanged(function(p35)
    getgenv().AllowJumpPowerChange = p35

    local v36 = getrawmetatable(game)

    setreadonly(v36, false)

    local ___newindex = v36.__newindex

    v36.__newindex = newcclosure(function(p38, p39, p40)
        if not p38:IsA('Humanoid') or (p39 ~= 'JumpPower' or not getgenv().AllowJumpPowerChange) then
            return ___newindex(p38, p39, p40)
        end
    end)

    setreadonly(v36, true)
end)
v9.Main:AddToggle('MyToggle', {
    Title = 'Anti Enable Macro',
    Default = false,
}):OnChanged(function(p41)
    getgenv().AntiCameraChange = p41

    local v42 = getrawmetatable(game)

    setreadonly(v42, false)

    local ___newindex2 = v42.__newindex

    v42.__newindex = newcclosure(function(p44, p45, p46)
        if tostring(p44) ~= 'Camera' or (p45 ~= 'CameraType' or not getgenv().AntiCameraChange) then
            return ___newindex2(p44, p45, p46)
        end
    end)
end)
v9.Main:AddParagraph({
    Title = 'Speed | JumpPower | TpWalk',
    Content = 'The Developer Is 56r',
})

getgenv().WalkSpeed = game.Players.LocalPlayer.Character.Humanoid.WalkSpeed

v9.Main:AddSlider('Slider', {
    Title = 'Speed',
    Description = 'Bypassed Protection',
    Default = 16,
    Min = 16,
    Max = 500,
    Rounding = 1,
    Callback = function(p47)
        getgenv().WalkSpeed = p47
    end,
})
game:GetService('RunService').RenderStepped:Connect(function()
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = getgenv().WalkSpeed
end)
v9.Main:AddParagraph({
    Title = 'AimBot',
    Content = '56r Love U 3>',
})

local _Keybind = v9.Main:AddKeybind('Keybind', {
    Title = 'AimBot Bind',
    Mode = 'Hold',
    Default = 'E',
    ChangedCallback = function(p48)
        getgenv().AimBotBind = p48
    end,
})

v9.Main:AddToggle('MyToggle', {
    Title = 'Raycast',
    Default = false,
}):OnChanged(function(p50)
    getgenv().RaycastToggle = p50
end)
v9.Main:AddToggle('MyToggle', {
    Title = 'Aim Bot',
    Default = false,
}):OnChanged(function(p51)
    getgenv().AimBotToggle = p51
end)

local function u59(p52)
    local _LocalPlayer2 = game:GetService('Players').LocalPlayer
    local v54 = _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart')

    if v54 then
        v54 = _LocalPlayer2.Character.HumanoidRootPart.Position
    end

    local v55

    if p52 then
        v55 = p52:FindFirstChild('Head')
    else
        v55 = p52
    end
    if v54 and v55 then
        local v56 = v55.Position - v54
        local v57 = RaycastParams.new()

        v57.FilterDescendantsInstances = {
            _LocalPlayer2.Character,
        }
        v57.FilterType = Enum.RaycastFilterType.Blacklist

        local v58 = workspace:Raycast(v54, v56, v57)

        if v58 and v58.Instance:IsDescendantOf(p52) then
            return (v58.Position - v55.Position).Magnitude <= 2
        else
            return false
        end
    else
        return false
    end
end

game:GetService('RunService').RenderStepped:Connect(function()
    if _Keybind:GetState() and getgenv().AimBotToggle then
        local v60, v61, v62 = pairs(game:GetService('Players'):GetPlayers())

        while true do
            local v63

            v62, v63 = v60(v61, v62)

            if v62 == nil then
                break
            end
            if v63 ~= game:GetService('Players').LocalPlayer and v63.Character and (v63.Character:FindFirstChild('Head') and not v63.Character.BodyEffects['K.O'].Value) then
                local _Head = v63.Character.Head
                local v65, v66 = workspace.CurrentCamera:WorldToScreenPoint(_Head.Position)
                local v67 = Vector2.new(game:GetService('Players').LocalPlayer:GetMouse().X, game:GetService('Players').LocalPlayer:GetMouse().Y)

                if v66 and (Vector2.new(v65.X, v65.Y) - v67).Magnitude < 100 then
                    if not getgenv().RaycastToggle then
                        workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, _Head.Position)

                        break
                    end
                    if u59(v63.Character) then
                        workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, _Head.Position)

                        break
                    end
                end
            end
        end
    end
end)
v9.Target:AddInput('Input', {
    Title = 'Target Player',
    Default = '',
    Placeholder = 'Put Name Player Here',
    Numeric = false,
    Finished = true,
    Callback = function(p68)
        getgenv().TheTarget = Player(p68)
    end,
})

local _Dropdown2 = v9.Target:AddDropdown('Dropdown', {
    Title = 'Choose Attack',
    Values = {
        'Melee',
        'SilencerAR',
    },
    Multi = false,
    Default = 1,
})

_Dropdown2:SetValue('Melee')
_Dropdown2:OnChanged(function(p70)
    getgenv().ChooseAttack = p70
end)
v9.Target:AddToggle('MyToggle', {
    Title = 'View',
    Default = false,
}):OnChanged(function(p71)
    getgenv().View = p71

    if getgenv().View then
        task.wait()

        game.Workspace.Camera.CameraSubject = getgenv().TheTarget.Character.Humanoid

        task.wait()

        if not getgenv().View then
        end
    end

    task.wait()
    task.wait()

    game.Workspace.Camera.CameraSubject = _LocalPlayer.Character.Humanoid

    task.wait()
end)

getgenv().GetAmmo = false

v9.Target:AddToggle('MyToggle', {
    Title = 'Annoy',
    Default = false,
}):OnChanged(function(p72)
    local _LocalPlayer3 = game.Players.LocalPlayer

    getgenv().Attack = p72

    local v74 = getgenv()
    local v75

    if _LocalPlayer3.Character and _LocalPlayer3.Character:FindFirstChild('HumanoidRootPart') then
        v75 = _LocalPlayer3.Character.HumanoidRootPart.CFrame or nil
    else
        v75 = nil
    end

    v74.SavePos = v75

    if p72 then
        if getgenv().ChooseAttack ~= 'Melee' then
            if getgenv().ChooseAttack ~= 'SilencerAR' then
                if getgenv().SavePos then
                    _LocalPlayer3.Character.HumanoidRootPart.CFrame = getgenv().SavePos
                end
            else
                task.spawn(function()
                    repeat
                        task.wait()
                        pcall(function()
                            if _LocalPlayer3.Backpack:FindFirstChild(getgenv().Sla7) and not getgenv().GetAmmo then
                                _LocalPlayer3.Backpack:FindFirstChild(getgenv().Sla7).Parent = _LocalPlayer3.Character
                            end
                            if (_LocalPlayer3.Backpack:FindFirstChild(getgenv().Sla7) or _LocalPlayer3.Character:FindFirstChild(getgenv().Sla7)) and (getgenv().TheTarget and getgenv().TheTarget.Character and getgenv().TheTarget.Character:FindFirstChild('HumanoidRootPart')) then
                                if tonumber(_LocalPlayer3.PlayerGui.MainScreenGui.AmmoFrame.AmmoText.Text) <= 200 then
                                    _LocalPlayer3.Character[getgenv().Sla7].Parent = _LocalPlayer3.Character

                                    task.wait(0.1)

                                    getgenv().GetAmmo = true
                                    _LocalPlayer3.Character[getgenv().Sla7].Parent = _LocalPlayer3.Backpack

                                    task.wait(0.1)

                                    _LocalPlayer3.Character.HumanoidRootPart.CFrame = workspace.Ignored.Shop['200 [LMG Ammo] - $328'].Head.CFrame

                                    task.wait(0.1)
                                    fireclickdetector(workspace.Ignored.Shop['200 [LMG Ammo] - $328'].ClickDetector)
                                    task.wait()

                                    _LocalPlayer3.Character[getgenv().Sla7].Parent = _LocalPlayer3.Character

                                    task.wait(0.1)
                                else
                                    getgenv().GetAmmo = false

                                    if _LocalPlayer3.Character[getgenv().Sla7].Ammo.Value == 0 then
                                        game:GetService('ReplicatedStorage'):WaitForChild('MainEvent'):FireServer('Reload', game:GetService('Players').LocalPlayer.Character:WaitForChild(getgenv().Sla7))
                                    end
                                    if getgenv().TheTarget.Character.BodyEffects['K.O'].Value then
                                        _LocalPlayer3.Character.RightFoot.CFrame = CFrame.new(getgenv().TheTarget.Character.LowerTorso.Position)

                                        task.wait()
                                        game:GetService('ReplicatedStorage'):WaitForChild('MainEvent'):FireServer('Stomp')
                                        task.wait()
                                    elseif getgenv().TheTarget.Character:FindFirstChild('ForceField') then
                                        _LocalPlayer3.Character.HumanoidRootPart.CFrame = getgenv().TheTarget.Character.HumanoidRootPart.CFrame * CFrame.new(math.random(-30, 30), -30, math.random(-30, 30))
                                    else
                                        _LocalPlayer3.Character.HumanoidRootPart.CFrame = getgenv().TheTarget.Character.HumanoidRootPart.CFrame * CFrame.new(math.random(-3, 3), math.random(-3, 3), math.random(-3, 3))

                                        game:GetService('ReplicatedStorage'):WaitForChild('MainEvent'):FireServer('ShootGun', _LocalPlayer3.Character[getgenv().Sla7].Handle, (_LocalPlayer3.Character[getgenv().Sla7].Handle.CFrame * CFrame.new(2.5, 0.35, 0)).Position, select(1, require(game:GetService('ReplicatedStorage').Modules.GunHandler).shoot({
                                            Shooter = _LocalPlayer3.Character,
                                            Handle = _LocalPlayer3.Character[getgenv().Sla7].Handle,
                                            ForcedOrigin = (_LocalPlayer3.Character[getgenv().Sla7].Handle.CFrame * CFrame.new(2.5, 0.35, 0)).Position,
                                            AimPosition = (_LocalPlayer3.Character[getgenv().Sla7].Handle.CFrame * CFrame.new(2.5, 0.35, 0)).Position + (getgenv().TheTarget.Character.Head.Position - (_LocalPlayer3.Character[getgenv().Sla7].Handle.CFrame * CFrame.new(2.5, 0.35, 0)).Position).Unit * 200,
                                            BeamColor = Color3.new(1, 0.545098, 0.14902),
                                            Range = _LocalPlayer3.Character[getgenv().Sla7].Range.Value,
                                        })), select(2, require(game:GetService('ReplicatedStorage').Modules.GunHandler).shoot({
                                            Shooter = _LocalPlayer3.Character,
                                            Handle = _LocalPlayer3.Character[getgenv().Sla7].Handle,
                                            ForcedOrigin = (_LocalPlayer3.Character[getgenv().Sla7].Handle.CFrame * CFrame.new(2.5, 0.35, 0)).Position,
                                            AimPosition = (_LocalPlayer3.Character[getgenv().Sla7].Handle.CFrame * CFrame.new(2.5, 0.35, 0)).Position + (getgenv().TheTarget.Character.Head.Position - (_LocalPlayer3.Character[getgenv().Sla7].Handle.CFrame * CFrame.new(2.5, 0.35, 0)).Position).Unit * 200,
                                            BeamColor = Color3.new(1, 0.545098, 0.14902),
                                            Range = _LocalPlayer3.Character[getgenv().Sla7].Range.Value,
                                        })), select(3, require(game:GetService('ReplicatedStorage').Modules.GunHandler).shoot({
                                            Shooter = _LocalPlayer3.Character,
                                            Handle = _LocalPlayer3.Character[getgenv().Sla7].Handle,
                                            ForcedOrigin = (_LocalPlayer3.Character[getgenv().Sla7].Handle.CFrame * CFrame.new(2.5, 0.35, 0)).Position,
                                            AimPosition = (_LocalPlayer3.Character[getgenv().Sla7].Handle.CFrame * CFrame.new(2.5, 0.35, 0)).Position + (getgenv().TheTarget.Character.Head.Position - (_LocalPlayer3.Character[getgenv().Sla7].Handle.CFrame * CFrame.new(2.5, 0.35, 0)).Position).Unit * 200,
                                            BeamColor = Color3.new(1, 0.545098, 0.14902),
                                            Range = _LocalPlayer3.Character[getgenv().Sla7].Range.Value,
                                        })))
                                        _LocalPlayer3.Character[getgenv().Sla7].RemoteEvent:FireServer('Shoot')
                                    end
                                end
                            elseif not (_LocalPlayer3.Backpack:FindFirstChild(getgenv().Sla7) or _LocalPlayer3.Character:FindFirstChild(getgenv().Sla7)) then
                                _LocalPlayer3.Character.HumanoidRootPart.CFrame = workspace.Ignored.Shop['[LMG] - $4098'].Head.CFrame

                                task.wait()
                                fireclickdetector(workspace.Ignored.Shop['[LMG] - $4098'].ClickDetector)
                                task.wait()
                            end
                        end)
                    until not getgenv().Attack

                    if getgenv().SavePos then
                        _LocalPlayer3.Character.HumanoidRootPart.CFrame = getgenv().SavePos
                    end
                end)
            end
        else
            task.spawn(function()
                repeat
                    task.wait()
                    pcall(function()
                        if _LocalPlayer3.Backpack:FindFirstChild('Combat') then
                            _LocalPlayer3.Backpack.Combat.Parent = _LocalPlayer3.Character
                        end
                        if _LocalPlayer3.Character:FindFirstChild('Combat') and (getgenv().TheTarget and getgenv().TheTarget.Character) and getgenv().TheTarget.Character:FindFirstChild('HumanoidRootPart') then
                            if getgenv().TheTarget.Character.BodyEffects['K.O'].Value then
                                _LocalPlayer3.Character.RightFoot.CFrame = CFrame.new(getgenv().TheTarget.Character.LowerTorso.Position)

                                task.wait()
                                game:GetService('ReplicatedStorage'):WaitForChild('MainEvent'):FireServer('Stomp')
                                task.wait()
                            elseif getgenv().TheTarget.Character:FindFirstChild('ForceField') then
                                _LocalPlayer3.Character.HumanoidRootPart.CFrame = CFrame.new(getgenv().TheTarget.Character.LowerTorso.Position + Vector3.new(math.random(-50, 50), -20, math.random(-50, 50)))
                            else
                                _LocalPlayer3.Character.Combat:Activate()

                                if _LocalPlayer3.Character.BodyEffects.Movement:FindFirstChild('ReduceWalk') then
                                    _LocalPlayer3.Character.HumanoidRootPart.CFrame = CFrame.new(getgenv().TheTarget.Character.LowerTorso.Position)
                                else
                                    _LocalPlayer3.Character.HumanoidRootPart.CFrame = CFrame.new(getgenv().TheTarget.Character.LowerTorso.Position + Vector3.new(math.random(-50, 50), -20, math.random(-50, 50)))
                                end
                            end
                        end
                    end)
                until not getgenv().Attack

                if getgenv().SavePos then
                    _LocalPlayer3.Character.HumanoidRootPart.CFrame = getgenv().SavePos
                end
            end)

            getgenv().Sla7 = '[LMG]'
        end
    elseif getgenv().SavePos then
        _LocalPlayer3.Character.HumanoidRootPart.CFrame = getgenv().SavePos
    end
end)
v9.Target:AddToggle('MyToggle', {
    Title = 'Spam Calling',
    Default = false,
}):OnChanged(function(p76)
    getgenv().SpamCalling = p76

    repeat
        task.wait()
        pcall(function()
            game:GetService('ReplicatedStorage'):WaitForChild('MainEvent'):FireServer('PhoneCall', getgenv().TheTarget.Name)
        end)
    until not getgenv().SpamCalling
end)

local _Players = game:GetService('Players')
local _ = game:GetService('ReplicatedStorage')
local _Workspace = game:GetService('Workspace')
local _LocalPlayer4 = _Players.LocalPlayer
local _LMGToggle = v9.Target:AddToggle('LMGToggle', {
    Title = 'Enable LMG Bullet TP (Line of Sight)',
    Default = false,
})

getgenv().LMGBulletTP = false

_LMGToggle:OnChanged(function(p81)
    getgenv().LMGBulletTP = p81
end)
task.spawn(function()
    while true do
        repeat
            task.wait(0.1)
        until getgenv().LMGBulletTP

        pcall(BulletTP)
    end
end)

local function _(p82)
    local _Position = _LocalPlayer4.Character.HumanoidRootPart.Position

    if targetHead then
        local v84 = getgenv().TheTarget:FindFirstChild('Head').Position - _Position
        local v85 = RaycastParams.new()

        v85.FilterDescendantsInstances = {
            _LocalPlayer4.Character,
        }
        v85.FilterType = Enum.RaycastFilterType.Blacklist

        local v86 = _Workspace:Raycast(_LocalPlayer4.Character.HumanoidRootPart.Position, v84, v85)

        if v86 then
            if v86.Instance:IsDescendantOf(p82) then
                return (v86.Position - getgenv().TheTarget:FindFirstChild('Head').Position).Magnitude <= 2
            else
                return false
            end
        else
            return false
        end
    else
        return false
    end
end

v9.Target:AddButton({
    Title = 'Teleport',
    Description = 'Teleport To Target Player',
    Callback = function()
        u8:Dialog({
            Title = 'Teleport',
            Content = 'Are u Sure ?',
            Buttons = {
                {
                    Title = 'yes',
                    Callback = function()
                        _LocalPlayer4.Character.HumanoidRootPart.CFrame = getgenv().TheTarget.Character.HumanoidRootPart.CFrame
                    end,
                },
                {
                    Title = 'no',
                    Callback = function() end,
                },
            },
        })
    end,
})
v9.Target:AddButton({
    Title = 'Grab',
    Description = 'Grab Target To Ur CFrame If Target Died',
    Callback = function()
        u8:Dialog({
            Title = 'Grab',
            Content = 'Are u Sure ?',
            Buttons = {
                {
                    Title = 'yes',
                    Callback = function()
                        _LocalPlayer4.Character.HumanoidRootPart.CFrame = getgenv().TheTarget.Character.HumanoidRootPart.CFrame
                    end,
                },
                {
                    Title = 'no',
                    Callback = function() end,
                },
            },
        })
    end,
})

getgenv().VisualsTurn = false
getgenv().Name = false
getgenv().Box = false
getgenv().Tracer = false

v9.Misc:AddParagraph({
    Title = 'Visuals',
    Content = 'Highlight | Box | Lines | Name',
})
v9.Misc:AddToggle('MyToggle', {
    Title = 'Highlight',
    Default = false,
}):OnChanged(function(p87)
    getgenv().Highlight = p87
end)
v9.Misc:AddToggle('MyToggle', {
    Title = 'Boxs',
    Default = false,
}):OnChanged(function(p88)
    getgenv().Box = p88
end)
v9.Misc:AddToggle('MyToggle', {
    Title = 'Names',
    Default = false,
}):OnChanged(function(p89)
    getgenv().Name = p89
end)
v9.Misc:AddToggle('MyToggle', {
    Title = 'Tracers',
    Default = false,
}):OnChanged(function(p90)
    getgenv().Tracer = p90
end)

local _VisualsTurnOn = v9.Misc:AddToggle('VisualsTurnOn', {
    Title = 'Turn',
    Default = false,
})
local _Players2 = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _CurrentCamera = _Workspace.CurrentCamera
local _LocalPlayer5 = _Players2.LocalPlayer
local u96 = {}
local u97 = {}
local u98 = nil
local u99 = nil
local u100 = nil

local function u105(p101)
    if not u96[p101] then
        local _Square = Drawing.new('Square')

        _Square.Color = Color3.new(1, 1, 1)
        _Square.Thickness = 2
        _Square.Transparency = 1
        _Square.Visible = false

        local _Line = Drawing.new('Line')

        _Line.Color = Color3.new(1, 1, 1)
        _Line.Thickness = 1
        _Line.Transparency = 1
        _Line.Visible = false

        local _Text = Drawing.new('Text')

        _Text.Color = Color3.new(1, 1, 1)
        _Text.Size = 24
        _Text.Center = true
        _Text.Outline = true
        _Text.Visible = false
        _Text.Text = p101.DisplayName .. ' | ' .. p101.Name
        u96[p101] = {
            Box = _Square,
            Tracer = _Line,
            Name = _Text,
        }
    end
end
local function u111(p106)
    if u96[p106] then
        local v107, v108, v109 = pairs(u96[p106])

        while true do
            local v110

            v109, v110 = v107(v108, v109)

            if v109 == nil then
                break
            end

            v110.Visible = false

            v110:Remove()
        end

        u96[p106] = nil
    end
end
local function u114(p112)
    if u97[p112] then
        return
    elseif p112.Character then
        local _Highlight = Instance.new('Highlight')

        _Highlight.FillColor = Color3.new(0, 0, 0)
        _Highlight.FillTransparency = 0.5
        _Highlight.OutlineColor = Color3.new(1, 1, 1)
        _Highlight.OutlineTransparency = 0
        _Highlight.Adornee = p112.Character
        _Highlight.Parent = p112.Character
        u97[p112] = _Highlight
    end
end
local function u116(p115)
    if u97[p115] then
        u97[p115]:Destroy()

        u97[p115] = nil
    end
end
local function u129()
    if u98 then
        u98:Disconnect()

        u98 = nil
    end
    if u99 then
        u99:Disconnect()

        u99 = nil
    end
    if u100 then
        u100:Disconnect()

        u100 = nil
    end

    local v117, v118, v119 = pairs(u96)

    while true do
        local v120

        v119, v120 = v117(v118, v119)

        if v119 == nil then
            break
        end

        local v121, v122, v123 = pairs(v120)

        while true do
            local v124

            v123, v124 = v121(v122, v123)

            if v123 == nil then
                break
            end

            v124.Visible = false

            v124:Remove()
        end
    end

    u96 = {}

    local v125, v126, v127 = pairs(u97)

    while true do
        local v128

        v127, v128 = v125(v126, v127)

        if v127 == nil then
            break
        end

        v128:Destroy()
    end

    u97 = {}
end

_VisualsTurnOn:OnChanged(function(p130)
    getgenv().VisualsTurn = p130

    if p130 then
        local v131 = _Players2
        local v132, v133, v134 = pairs(v131:GetPlayers())

        while true do
            local v135

            v134, v135 = v132(v133, v134)

            if v134 == nil then
                break
            end
            if v135 ~= _LocalPlayer5 then
                u105(v135)

                if getgenv().Highlight then
                    u114(v135)
                end
            end
        end

        u99 = _Players2.PlayerAdded:Connect(function(p136)
            if p136 ~= _LocalPlayer5 then
                p136.CharacterAdded:Connect(function()
                    if getgenv().VisualsTurn then
                        u105(p136)

                        if getgenv().Highlight then
                            u114(p136)
                        end
                    end
                end)
            end
        end)
        u100 = _Players2.PlayerRemoving:Connect(function(p137)
            u111(p137)
            u116(p137)
        end)
        u98 = _RunService.RenderStepped:Connect(function()
            if getgenv().VisualsTurn then
                local v138, v139, v140 = pairs(u96)

                while true do
                    local v141

                    v140, v141 = v138(v139, v140)

                    if v140 == nil then
                        break
                    end
                    if v140.Character and (v140.Character:FindFirstChild('HumanoidRootPart') and (v140.Character:FindFirstChild('Humanoid') and v140.Character.Humanoid.Health > 0)) then
                        local v142, v143 = _CurrentCamera:WorldToViewportPoint(v140.Character.HumanoidRootPart.Position)

                        if v143 and v140.Character:FindFirstChild('Head') then
                            if getgenv().Box then
                                local v144 = _CurrentCamera:WorldToViewportPoint(v140.Character.Head.Position + Vector3.new(0, 0.5, 0))
                                local v145 = _CurrentCamera:WorldToViewportPoint(v140.Character.HumanoidRootPart.Position - Vector3.new(0, 3, 0))
                                local v146 = v144.Y - v145.Y
                                local v147 = 2500 / v142.Z

                                v141.Box.Size = Vector2.new(v147, v146)
                                v141.Box.Position = Vector2.new(v142.X - v147 / 2, v142.Y - v146 / 2)
                                v141.Box.Visible = true
                            else
                                v141.Box.Visible = false
                            end
                            if getgenv().Tracer then
                                v141.Tracer.From = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y)
                                v141.Tracer.To = Vector2.new(v142.X, v142.Y)
                                v141.Tracer.Visible = true
                            else
                                v141.Tracer.Visible = false
                            end
                            if getgenv().Name then
                                local v148 = _CurrentCamera:WorldToViewportPoint(v140.Character.Head.Position)

                                v141.Name.Text = v140.DisplayName .. ' | ' .. v140.Name
                                v141.Name.Position = Vector2.new(v148.X, v148.Y - 20)
                                v141.Name.Visible = true
                            else
                                v141.Name.Visible = false
                            end
                        else
                            v141.Box.Visible = false
                            v141.Tracer.Visible = false
                            v141.Name.Visible = false
                        end
                        if getgenv().Highlight then
                            if not u97[v140] then
                                u114(v140)
                            end
                        else
                            u116(v140)
                        end
                    else
                        v141.Box.Visible = false
                        v141.Tracer.Visible = false
                        v141.Name.Visible = false

                        u116(v140)
                    end
                end
            end
        end)
    else
        u129()
    end
end)

getgenv().FlySpeed = 50
getgenv().FlyMethod = 'Normal'

v9.Misc:AddParagraph({
    Title = 'Fly',
    Content = 'Bypassed Dahood Protection',
})

local _Dropdown3 = v9.Misc:AddDropdown('Dropdown', {
    Title = 'Fly Method',
    Values = {
        'Normal',
        'CFrame',
        'Superhero',
    },
    Multi = false,
    Default = 1,
})

_Dropdown3:SetValue('Normal')
_Dropdown3:OnChanged(function(p150)
    getgenv().FlyMethod = p150
end)
v9.Misc:AddSlider('Slider', {
    Title = 'Fly Speed',
    Description = 'Bird',
    Default = 50,
    Min = 50,
    Max = 500,
    Rounding = 1,
    Callback = function(p151)
        getgenv().FlySpeed = p151
    end,
})

local u152 = nil

v9.Misc:AddToggle('MyToggle', {
    Title = 'Fly Turn',
    Default = false,
}):OnChanged(function(p153)
    if p153 then
        if getgenv().FlyMethod ~= 'Normal' then
            if getgenv().FlyMethod == 'CFrame' then
                game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid').PlatformStand = true
                game.Players.LocalPlayer.Character:WaitForChild('LowerTorso').Anchored = true

                if CFrameFly then
                    CFrameFly:Disconnect()
                end

                CFrameFly = game:GetService('RunService').Heartbeat:Connect(function(p154)
                    game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid').MoveDirection = game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid').MoveDirection
                    game.Players.LocalPlayer.Character:WaitForChild('LowerTorso').CFrame = CFrame.new(game.Players.LocalPlayer.Character:WaitForChild('LowerTorso').Position) * (_Workspace.CurrentCamera.CFrame * CFrame.new(-game.Players.LocalPlayer.Character:WaitForChild('LowerTorso'):ToObjectSpace(_Workspace.CurrentCamera.CFrame).Position.X, -game.Players.LocalPlayer.Character:WaitForChild('LowerTorso'):ToObjectSpace(_Workspace.CurrentCamera.CFrame).Position.Y, -game.Players.LocalPlayer.Character:WaitForChild('LowerTorso'):ToObjectSpace(_Workspace.CurrentCamera.CFrame).Position.Z + 1) - _Workspace.CurrentCamera.CFrame.Position) * CFrame.new(CFrame.new(_Workspace.CurrentCamera.CFrame.Position, Vector3.new(game.Players.LocalPlayer.Character:WaitForChild('LowerTorso').Position.X, _Workspace.CurrentCamera.CFrame.Position.Y, game.Players.LocalPlayer.Character:WaitForChild('LowerTorso').Position.Z)):VectorToObjectSpace(game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid').MoveDirection * (getgenv().FlySpeed * p154)))
                end)
            end
        else
            game.Players.LocalPlayer.Character:WaitForChild('Humanoid').PlatformStand = true

            if game.Players.LocalPlayer.Character:FindFirstChild('Animate') then
                game.Players.LocalPlayer.Character.Animate.Disabled = true
            end

            game.Players.LocalPlayer.Character:WaitForChild('Humanoid'):SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
            game.Players.LocalPlayer.Character:WaitForChild('Humanoid'):SetStateEnabled(Enum.HumanoidStateType.Freefall, false)
            game.Players.LocalPlayer.Character:WaitForChild('Humanoid'):SetStateEnabled(Enum.HumanoidStateType.Landed, false)
            game.Players.LocalPlayer.Character:WaitForChild('Humanoid'):SetStateEnabled(Enum.HumanoidStateType.Jumping, false)
            game.Players.LocalPlayer.Character:WaitForChild('Humanoid'):ChangeState(Enum.HumanoidStateType.Physics)

            u152 = game:GetService('RunService').Stepped:Connect(function()
                pcall(function()
                    game.Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart').AssemblyLinearVelocity = ((game:GetService('UserInputService'):IsKeyDown(Enum.KeyCode.W) and _Workspace.CurrentCamera.CFrame.LookVector or Vector3.zero) + (game:GetService('UserInputService'):IsKeyDown(Enum.KeyCode.S) and -_Workspace.CurrentCamera.CFrame.LookVector or Vector3.zero) + (game:GetService('UserInputService'):IsKeyDown(Enum.KeyCode.A) and -_Workspace.CurrentCamera.CFrame.RightVector or Vector3.zero) + (game:GetService('UserInputService'):IsKeyDown(Enum.KeyCode.D) and _Workspace.CurrentCamera.CFrame.RightVector or Vector3.zero)) * (getgenv().FlySpeed or 50)
                    game.Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart').CFrame = CFrame.new(game.Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart').Position, game.Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart').Position + _Workspace.CurrentCamera.CFrame.LookVector.Unit)

                    game.Players.LocalPlayer.Character:WaitForChild('Humanoid'):ChangeState(Enum.HumanoidStateType.Freefall)
                end)
            end)
        end
    else
        game.Players.LocalPlayer.Character:WaitForChild('Humanoid'):SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
        game.Players.LocalPlayer.Character:WaitForChild('Humanoid'):SetStateEnabled(Enum.HumanoidStateType.Freefall, true)
        game.Players.LocalPlayer.Character:WaitForChild('Humanoid'):SetStateEnabled(Enum.HumanoidStateType.Landed, true)
        game.Players.LocalPlayer.Character:WaitForChild('Humanoid'):SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
        game.Players.LocalPlayer.Character:WaitForChild('Humanoid'):ChangeState(Enum.HumanoidStateType.GettingUp)

        if CFrameFly then
            CFrameFly:Disconnect()

            CFrameFly = nil
        end
        if u152 then
            u152:Disconnect()

            u152 = nil
        end

        game.Players.LocalPlayer.Character:WaitForChild('Humanoid').PlatformStand = false

        if game.Players.LocalPlayer.Character:FindFirstChild('Animate') then
            game.Players.LocalPlayer.Character.Animate.Disabled = false
        end

        game.Players.LocalPlayer.Character:WaitForChild('LowerTorso').Anchored = false

        game.Players.LocalPlayer.Character:WaitForChild('Humanoid'):ChangeState(Enum.HumanoidStateType.GettingUp)
    end
end)
v9.Misc:AddToggle('NoclipToggle', {
    Title = 'Noclip',
    Default = false,
}):OnChanged(function(p155)
    if p155 == true then
        game:GetService('RunService'):BindToRenderStep('Noclip', 0, function()
            local v156, v157, v158 = pairs(game.Players.LocalPlayer.Character:GetChildren())

            while true do
                local v159

                v158, v159 = v156(v157, v158)

                if v158 == nil then
                    break
                end
                if v159:IsA('BasePart') and v159.CanCollide == true then
                    v159.CanCollide = false
                end
            end
        end)
    elseif p155 == false then
        game:GetService('RunService'):UnbindFromRenderStep('Noclip')

        local v160, v161, v162 = pairs(game.Players.LocalPlayer.Character:GetChildren())

        while true do
            local v163

            v162, v163 = v160(v161, v162)

            if v162 == nil then
                break
            end
            if v163:IsA('BasePart') and v163.CanCollide == false then
                v163.CanCollide = true
            end
        end
    end
end)
v9.Misc:AddToggle('MyToggle', {
    Title = 'Infinite Jump',
    Default = false,
}):OnChanged(function(p164)
    _G.infinjump = p164

    game.Players.LocalPlayer:GetMouse().KeyDown:connect(function(p165)
        if _G.infinjump and p165:byte() == 32 then
            game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
            wait(0.1)
            game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Seated')
        end
    end)
end)
_MyToggle:OnChanged(function(p166)
    if p166 then
        getgenv().SaveCFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
        getgenv().AutoFarm = true

        if getgenv().FarmChoose == 'ATM' then
            Fluent.Options.NoclipToggle:SetValue(true)

            u18 = game:GetService('RunService').RenderStepped:Connect(function()
                pcall(function()
                    _LocalPlayer4.Character.Humanoid.PlatformStand = true
                    _LocalPlayer4.Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)

                    local v167, v168, v169 = pairs(_Workspace.Ignored.Drop:GetChildren())

                    while true do
                        local v170

                        v169, v170 = v167(v168, v169)

                        if v169 == nil then
                            break
                        end
                        if v170:IsA('Part') and (v170.Name == 'MoneyDrop' and (v170:FindFirstChild('ClickDetector') and (_LocalPlayer4.Character.HumanoidRootPart.Position - v170.Position).Magnitude < 20)) then
                            fireclickdetector(v170.ClickDetector)
                            task.wait(0.2)
                        end
                    end
                end)
            end)

            task.wait()
            pcall(function()
                local v171, v172, v173 = pairs(_Workspace.Cashiers:GetChildren())

                while true do
                    local v174

                    v173, v174 = v171(v172, v173)

                    if v173 == nil or not getgenv().AutoFarm then
                        break
                    end
                    if v174.Name == 'CA$HIER' and (v174:FindFirstChild('Open') and v174.Open.Size ~= Vector3.new(2.6, 0.5, 1.3)) then
                        if _LocalPlayer4.Character:FindFirstChild('Combat') then
                            _LocalPlayer4.Character:FindFirstChild('Combat').Parent = _LocalPlayer4.Backpack
                        end
                        if _LocalPlayer4.Backpack:FindFirstChild('Combat') then
                            _LocalPlayer4.Backpack:FindFirstChild('Combat').Parent = _LocalPlayer4.Character
                        end

                        while getgenv().AutoFarm and v174.Open.Size ~= Vector3.new(2.6, 0.5, 1.3) do
                            game.Workspace.Camera.CameraSubject = v174.Open

                            task.wait()

                            _LocalPlayer4.Character.Head.CFrame = v174.Open.CFrame * CFrame.new(0, -4.7, 0) * CFrame.Angles(math.pi * 0.5, 0, 0)

                            if _LocalPlayer4.Character:FindFirstChild('Combat') then
                                _LocalPlayer4.Character:FindFirstChild('Combat'):Activate()
                            end

                            task.wait(0.2)
                        end

                        task.wait(2)

                        break
                    end
                end
            end)

            if not getgenv().AutoFarm then
            end
        end
        if getgenv().FarmChoose ~= 'Lettuce' then
            if getgenv().FarmChoose == 'Stomp' then
                local u175 = {}

                repeat
                    task.wait()
                    pcall(function()
                        if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                            game.Players.LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
                            game.Players.LocalPlayer.Character.Humanoid.PlatformStand = true

                            local v176, v177, v178 = pairs(game.Players:GetPlayers())
                            local v179 = false

                            while true do
                                local u180

                                v178, u180 = v176(v177, v178)

                                if v178 == nil then
                                    break
                                end
                                if u180 ~= game.Players.LocalPlayer and u180.Character and u180.Character:FindFirstChild('BodyEffects') then
                                    u180.Character.BodyEffects:FindFirstChild('K.O')

                                    if u180.Character.BodyEffects:FindFirstChild('K.O') and (u180.Character.BodyEffects:FindFirstChild('K.O').Value and not u175[u180.Name] and u180.Character:FindFirstChild('UpperTorso')) then
                                        game.Players.LocalPlayer.Character.RightFoot.CFrame = CFrame.new(u180.Character:FindFirstChild('UpperTorso').Position)

                                        game:GetService('ReplicatedStorage'):WaitForChild('MainEvent'):FireServer('Stomp')
                                        task.spawn(function()
                                            task.wait(1)

                                            u175[u180.Name] = true
                                        end)

                                        v179 = true
                                    elseif not u180.Character.BodyEffects:FindFirstChild('K.O').Value and u175[u180.Name] then
                                        u175[u180.Name] = nil
                                    end
                                end
                            end

                            if not v179 then
                                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(game.Players.LocalPlayer.Character.HumanoidRootPart.Position + Vector3.new(0, 100, 0))
                            end
                        end
                    end)
                until not getgenv().AutoFarm
            end
        else
            repeat
                task.wait()
                pcall(function()
                    Fluent.Options.NoclipToggle:SetValue(true)

                    _LocalPlayer4.Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)

                    task.wait()

                    _LocalPlayer4.Character.Humanoid.PlatformStand = true

                    if _LocalPlayer4.Character:FindFirstChild('[Lettuce]') or _LocalPlayer4.Backpack:FindFirstChild('[Lettuce]') then
                        _LocalPlayer4.Character.HumanoidRootPart.CFrame = CFrame.new(-912, 101, 588)

                        task.wait()

                        if _LocalPlayer4.Character:FindFirstChild('[Lettuce]') then
                            _LocalPlayer4.Character:FindFirstChild('[Lettuce]'):Activate()
                        else
                            _LocalPlayer4.Backpack:FindFirstChild('[Lettuce]').Parent = _LocalPlayer4.Character
                        end
                    else
                        _LocalPlayer4.Character.HumanoidRootPart.CFrame = _Workspace.Ignored.Shop['[Lettuce] - $5'].Head.CFrame * CFrame.new(0, -5.5, 0) * CFrame.Angles(math.pi * 0.5, 0, 0)

                        task.wait()
                        fireclickdetector(_Workspace.Ignored.Shop['[Lettuce] - $5'].ClickDetector)
                        task.wait()
                    end
                end)
            until not getgenv().AutoFarm
        end
    else
        getgenv().AutoFarm = false

        if u18 then
            u18:Disconnect()
        end

        task.wait()
        Fluent.Options.NoclipToggle:SetValue(false)

        _LocalPlayer4.Character.Humanoid.PlatformStand = false

        task.wait()

        _LocalPlayer4.Character.Humanoid.PlatformStand = false

        task.wait()

        _LocalPlayer4.Character.Humanoid.PlatformStand = false

        task.wait()

        _LocalPlayer4.Character.HumanoidRootPart.CFrame = getgenv().SaveCFrame

        task.wait()

        game.Workspace.Camera.CameraSubject = _LocalPlayer4.Character.Humanoid

        task.wait()
    end
end)
