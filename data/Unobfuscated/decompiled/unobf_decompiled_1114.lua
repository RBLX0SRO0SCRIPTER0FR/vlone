
local v1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local v2 = v1:CreateWindow({
    Name = 'Eclipse\u{fe31}Freemium',
    LoadingTitle = 'Loading Freemium Features...',
    LoadingSubtitle = 'by Vexy',
    ConfigurationSaving = {
        Enabled = true,
        FolderName = nil,
        FileName = 'Eclipse Freemium Hub',
    },
    Discord = {
        Enabled = true,
        Invite = '4HQGgJ3FGn',
        RememberJoins = true,
    },
    KeySystem = true,
    KeySettings = {
        Title = 'Eclipse Hub',
        Subtitle = 'Key System',
        Note = 'Join the Discord for key ',
        FileName = 'EclipseHub',
        SaveKey = true,
        GrabKeyFromSite = false,
        Key = {
            'h89awu9wuirtuh',
        },
    },
})

v1:Notify({
    Title = 'Eclipse Freemium Loaded',
    Content = 'Features Loaded.',
    Duration = 6.5,
    Image = 4483362458,
})

local _Main = v2:CreateTab('Main', 4483362458)

_Main:CreateSection('Main Features')

local u4 = 16
local u5 = 16
local u6 = nil

_Main:CreateSlider({
    Name = 'Walkspeed Hack',
    Range = {0, 70},
    Increment = 1,
    CurrentValue = u4,
    Flag = 'SpeedSlider',
    Callback = function(p7)
        u4 = p7

        if u6 then
            game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = u4
        end
    end,
})
_Main:CreateToggle({
    Name = 'Toggle Walkspeed Hack',
    CurrentValue = false,
    Flag = 'ToggleSpeed',
    Callback = function(p8)
        if p8 then
            u6 = game:GetService('RunService').Stepped:Connect(function()
                game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = u4
            end)
        else
            if u6 then
                u6:Disconnect()

                u6 = nil
            end

            game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = u5
        end
    end,
})

local u9 = nil

_Main:CreateToggle({
    Name = 'No Fog',
    CurrentValue = false,
    Flag = 'ToggleNoFog',
    Callback = function(p10)
        game.Lighting.FogEnd = p10 and 0 or 1000

        if p10 then
            u9 = game.Lighting:FindFirstChild('Sky')

            if u9 then
                u9:Destroy()
            end
        elseif not game.Lighting:FindFirstChild('Sky') then
            u9 = Instance.new('Sky')
            u9.Parent = game.Lighting
        end
    end,
})
game.Players.LocalPlayer.CharacterAdded:Connect(function(p11)
    local _Humanoid = p11:WaitForChild('Humanoid')

    if isNoAnimEnabled then
        _Humanoid:ChangeState(Enum.HumanoidStateType.Physics)

        atmosphere = game:GetService('Lighting'):FindFirstChild('Atmosphere')

        if atmosphere then
            atmosphere:Destroy()
        end
    end
end)
game.Players.LocalPlayer.CharacterAdded:Connect(function(p13)
    local _Humanoid2 = p13:WaitForChild('Humanoid')

    if isNoAnimEnabled then
        _Humanoid2:ChangeState(Enum.HumanoidStateType.Physics)

        atmosphere = game:GetService('Lighting'):FindFirstChild('Atmosphere')

        if atmosphere then
            atmosphere:Destroy()
        end
    end
end)

local u15 = nil

_Main:CreateToggle({
    Name = 'Infinite Jump',
    CurrentValue = false,
    Flag = 'ToggleInfiniteJump',
    Callback = function(p16)
        if p16 then
            u15 = game:GetService('UserInputService').InputBegan:Connect(function(p17, p18)
                local v19 = p17.KeyCode == Enum.KeyCode.Space and (not p18 and game.Players.LocalPlayer.Character)

                if v19 then
                    v19:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
                end
            end)
        elseif u15 then
            u15:Disconnect()

            u15 = nil
        end
    end,
})
_Main:CreateSection('Animation Features')

local u20 = false

_Main:CreateToggle({
    Name = 'No Anim (Not Working)',
    CurrentValue = false,
    Flag = 'ToggleNoAnim',
    Callback = function(p21)
        u20 = p21

        local _Character = game.Players.LocalPlayer.Character
        local v23 = _Character and _Character:FindFirstChildOfClass('Humanoid')

        if v23 then
            if u20 then
                v23:ChangeState(Enum.HumanoidStateType.Physics)
            else
                v23:ChangeState(Enum.HumanoidStateType.GettingUp)
            end
        end
    end,
})
game.Players.LocalPlayer.CharacterAdded:Connect(function(p24)
    local _Humanoid3 = p24:WaitForChild('Humanoid')

    if u20 then
        _Humanoid3:ChangeState(Enum.HumanoidStateType.Physics)
    end
end)

local u26 = false

_Main:CreateToggle({
    Name = 'No Ragdoll',
    CurrentValue = false,
    Flag = 'ToggleNoRagdoll',
    Callback = function(p27)
        u26 = p27

        local _Character2 = game.Players.LocalPlayer.Character
        local v29 = _Character2 and _Character2:FindFirstChildOfClass('Humanoid')

        if v29 then
            v29.BreakJointsOnDeath = not u26
        end
    end,
})
game.Players.LocalPlayer.CharacterAdded:Connect(function(p30)
    p30:WaitForChild('Humanoid').BreakJointsOnDeath = not u26
end)

local _ESP = v2:CreateTab('ESP', 4483362458)

_ESP:CreateSection('ESP Features')

local u32 = {}
local u33 = {}
local u34 = false
local u35 = 1600

_ESP:CreateToggle({
    Name = 'Toggle PlayerESP',
    CurrentValue = false,
    Flag = 'Toggle10',
    Callback = function(p36)
        local _RunService = game:GetService('RunService')
        local _Players = game:GetService('Players')
        local _LocalPlayer = _Players.LocalPlayer

        u34 = p36

        local function v48()
            local v40, v41, v42 = ipairs(u32)

            while true do
                local v43

                v42, v43 = v40(v41, v42)

                if v42 == nil then
                    break
                end

                v43:Disconnect()
            end

            u32 = {}

            local v44, v45, v46 = pairs(u33)

            while true do
                local v47

                v46, v47 = v44(v45, v46)

                if v46 == nil then
                    break
                end
                if v47 and v47.Parent then
                    v47:Destroy()
                end
            end

            u33 = {}
        end

        if p36 then
            local function u59(p49, p50)
                if p49 ~= _LocalPlayer then
                    local _Humanoid4 = p50:FindFirstChildOfClass('Humanoid')
                    local _Head = p50:FindFirstChild('Head')

                    if _Humanoid4 and _Head then
                        local _BillboardGui = Instance.new('BillboardGui')

                        _BillboardGui.Size = UDim2.new(0, 200, 0, 50)
                        _BillboardGui.Adornee = _Head
                        _BillboardGui.StudsOffset = Vector3.new(0, 5, 0)
                        _BillboardGui.AlwaysOnTop = true
                        _BillboardGui.Parent = _Head

                        local _TextLabel = Instance.new('TextLabel')

                        _TextLabel.Size = UDim2.new(1, 0, 1, 0)
                        _TextLabel.BackgroundTransparency = 1
                        _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                        _TextLabel.TextStrokeTransparency = 0.5
                        _TextLabel.TextScaled = true
                        _TextLabel.Text = 'Loading...'
                        _TextLabel.Parent = _BillboardGui
                        u33[p49.Name] = _BillboardGui

                        local function v56()
                            if p50.Parent and _Head then
                                local v55 = _LocalPlayer.Character and (_LocalPlayer.Character:FindFirstChild('HumanoidRootPart') and (_LocalPlayer.Character.HumanoidRootPart.Position - p50.HumanoidRootPart.Position).Magnitude or 0) or 0

                                _TextLabel.Text = string.format('%s\nDistance: %d studs', p49.Name, math.floor(v55))
                            else
                                _BillboardGui:Destroy()

                                u33[p49.Name] = nil
                            end
                        end

                        local u57 = _RunService.RenderStepped:Connect(v56)

                        table.insert(u32, u57)
                        p50.AncestryChanged:Connect(function(_, p58)
                            if not p58 then
                                _BillboardGui:Destroy()
                                u57:Disconnect()

                                u33[p49.Name] = nil
                            end
                        end)
                    end
                else
                    return
                end
            end
            local function v66()
                local v60 = _Players
                local v61, v62, v63 = pairs(v60:GetPlayers())

                while true do
                    local v64

                    v63, v64 = v61(v62, v63)

                    if v63 == nil then
                        break
                    end
                    if v64 ~= _LocalPlayer then
                        local _Character3 = v64.Character

                        if _Character3 and _Character3:FindFirstChild('HumanoidRootPart') then
                            _Character3:FindFirstChild('Head')

                            if (_LocalPlayer.Character.HumanoidRootPart.Position - _Character3.HumanoidRootPart.Position).Magnitude > u35 then
                                if u33[v64.Name] then
                                    u33[v64.Name]:Destroy()

                                    u33[v64.Name] = nil
                                end
                            elseif not u33[v64.Name] then
                                u59(v64, _Character3)
                            end
                        end
                    end
                end
            end

            local v67 = _RunService.RenderStepped:Connect(v66)

            table.insert(u32, v67)

            local function v69(p68)
                if u33[p68.Name] then
                    u33[p68.Name]:Destroy()

                    u33[p68.Name] = nil
                end
            end

            local v70 = _Players.PlayerRemoving:Connect(v69)

            table.insert(u32, v70)
        else
            v48()
        end
    end,
})

local _AutoFarm = v2:CreateTab('Auto Farm', 4483362458)

_AutoFarm:CreateSection('Auto Farming Features')
_AutoFarm:CreateToggle({
    Name = 'Rifle Autofarm',
    CurrentValue = false,
    Flag = 'ToggleRifleAutofarm',
    Callback = function(_)
        local _LocalPlayer2 = game.Players.LocalPlayer
        local u73 = _LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()
        local v74 = u73
        local u75 = u73.WaitForChild(v74, 'HumanoidRootPart')
        local u76 = 'Rifle'

        local function u77()
            return u73:FindFirstChild(u76) ~= nil
        end
        local function u81()
            if u77() then
                local u78 = {
                    'reload',
                    {Gun = u76},
                }
                local v79, v80 = pcall(function()
                    game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('CIcklcon'):WaitForChild('gunFunctions'):InvokeServer(unpack(u78))
                end)

                if v79 then
                    print('Reload successful.')
                else
                    warn('Reload failed: ' .. tostring(v80))
                end
            else
                warn('Cannot reload because the rifle is not equipped.')
            end
        end
        local function u85(p82, p83)
            local v84 = {
                'fire',
                {
                    Start = p82,
                    Gun = u76,
                    joe = 'true',
                    Position = p83,
                },
            }

            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('CIcklcon'):FireServer(unpack(v84))
        end
        local function u90()
            local v86, v87, v88 = pairs(game.Workspace.NPCs:GetChildren())

            while true do
                local v89

                v88, v89 = v86(v87, v88)

                if v88 == nil then
                    break
                end
                if v89:FindFirstChild('Regen') then
                    return v89
                end
            end

            return nil
        end

        (function()
            while true do
                for _ = 1, 15 do
                    if u77() then
                        local v91 = u90()

                        if v91 then
                            local _CFrame = u75.CFrame
                            local _Head2 = v91:FindFirstChild('Head')

                            if _Head2 then
                                _Head2 = v91.Head.Position
                            end
                            if _Head2 then
                                u85(_CFrame, _Head2)
                            else
                                warn('Target NPC does not have a head.')
                            end
                        else
                            warn('No valid NPC found with a Regen script.')
                        end

                        u81()
                    else
                        warn('Player does not have the Rifle equipped.')
                    end

                    wait(0.33)
                end

                wait(5)
            end
        end)()
    end,
})

local _ChestsESP = v2:CreateTab('Chests ESP', 4483362458)

_ChestsESP:CreateSection('Chest ESP')

local u95 = {}

local function v122(p96, p97)
    return function(p98)
        if p98 then
            local function u100(p99)
                if p99.ObjectText:find(p96) then
                    return p97
                end
            end
            local function u112(p101)
                if p101.PrimaryPart then
                    local _PrimaryPart = p101.PrimaryPart
                    local _ProximityPrompt = _PrimaryPart:FindFirstChildOfClass('ProximityPrompt')

                    if _ProximityPrompt and _ProximityPrompt.ObjectText:find(p96) then
                        local v104 = u100(_ProximityPrompt)

                        if v104 then
                            local _BillboardGui2 = Instance.new('BillboardGui')

                            _BillboardGui2.Size = UDim2.new(0, 100, 0, 50)
                            _BillboardGui2.Adornee = _PrimaryPart
                            _BillboardGui2.StudsOffset = Vector3.new(0, p101:GetExtentsSize().Y + 1, 0)
                            _BillboardGui2.AlwaysOnTop = true

                            local _TextLabel2 = Instance.new('TextLabel')

                            _TextLabel2.Size = UDim2.new(1, 0, 1, 0)
                            _TextLabel2.BackgroundTransparency = 1
                            _TextLabel2.TextColor3 = v104
                            _TextLabel2.TextStrokeTransparency = 0
                            _TextLabel2.TextScaled = true
                            _TextLabel2.Text = _ProximityPrompt.ObjectText
                            _TextLabel2.Parent = _BillboardGui2
                            _BillboardGui2.Parent = _PrimaryPart
                            u95[p96] = u95[p96] or {}

                            table.insert(u95[p96], _BillboardGui2)

                            local _LocalPlayer3 = game.Players.LocalPlayer
                            local u108 = _LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait()
                            local u109 = nil

                            u109 = game:GetService('RunService').RenderStepped:Connect(function()
                                if p101.Parent and u108 and u108:FindFirstChild('HumanoidRootPart') then
                                    local _HumanoidRootPart = u108:FindFirstChild('HumanoidRootPart')
                                    local _Magnitude = (_PrimaryPart.Position - _HumanoidRootPart.Position).Magnitude

                                    _TextLabel2.Text = _ProximityPrompt.ObjectText .. ' | ' .. math.floor(_Magnitude) .. ' studs'
                                else
                                    _BillboardGui2:Destroy()
                                    u109:Disconnect()
                                end
                            end)
                        end
                    else
                        return
                    end
                else
                    return
                end
            end

            (function()
                local v113, v114, v115 = pairs(workspace.Effects:GetChildren())

                while true do
                    local v116

                    v115, v116 = v113(v114, v115)

                    if v115 == nil then
                        break
                    end
                    if v116:IsA('Model') and v116:FindFirstChildWhichIsA('BasePart') then
                        u112(v116)
                    end
                end
            end)()
            workspace.Effects.DescendantAdded:Connect(function(p117)
                if p117:IsA('Model') and p117:FindFirstChildWhichIsA('BasePart') then
                    u112(p117)
                end
            end)
        else
            local v118, v119, v120 = pairs(u95[p96] or {})

            while true do
                local v121

                v120, v121 = v118(v119, v120)

                if v120 == nil then
                    break
                end

                v121:Destroy()
            end

            u95[p96] = {}
        end
    end
end

_ChestsESP:CreateToggle({
    Name = 'Toggle Legendary Chest',
    CurrentValue = false,
    Flag = 'Toggle6',
    Callback = v122('Legendary', Color3.fromRGB(255, 215, 0)),
})
_ChestsESP:CreateToggle({
    Name = 'Toggle Rare Chest',
    CurrentValue = false,
    Flag = 'Toggle7',
    Callback = v122('Rare', Color3.fromRGB(0, 0, 255)),
})
_ChestsESP:CreateToggle({
    Name = 'Toggle Uncommon Chest',
    CurrentValue = false,
    Flag = 'Toggle8',
    Callback = v122('Uncommon', Color3.fromRGB(0, 255, 0)),
})
_ChestsESP:CreateToggle({
    Name = 'Toggle Common Chest',
    CurrentValue = false,
    Flag = 'Toggle9',
    Callback = v122('Common', Color3.fromRGB(169, 169, 169)),
})
