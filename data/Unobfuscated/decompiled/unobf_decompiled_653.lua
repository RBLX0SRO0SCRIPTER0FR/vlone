
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Wreston00/Orionlib/main/source.lua'))():MakeWindow({
    Name = 'Tps | Street Soccer',
    HidePremium = false,
    SaveConfig = false,
    ConfigFolder = 'OrionTest',
    IntroText = 'Wreston',
})

v1:MakeTab({
    Name = 'Home',
    Icon = 'rbxassetid://7733960981',
    PremiumOnly = false,
}):AddLabel('Script Owner Wreston Youtube Nick wreston1')

local v2 = v1:MakeTab({
    Name = 'Reach',
    Icon = 'rbxassetid://7733770843',
    PremiumOnly = false,
})

v2:AddButton({
    Name = '2 Stud',
    Callback = function()
        local u3 = 2

        local function v11()
            local _LocalPlayer = game.Players.LocalPlayer
            local _Character = _LocalPlayer.Character
            local _Humanoid = _Character:FindFirstChild('Humanoid')

            if _Humanoid then
                local _RigType = _Humanoid.RigType
                local _HumanoidRootPart = _Character:FindFirstChild('HumanoidRootPart')
                local _PreferredFoot = game.Lighting[_LocalPlayer.Name]:FindFirstChild('PreferredFoot')

                if _RigType == Enum.HumanoidRigType.R6 or _RigType == Enum.HumanoidRigType.R15 then
                    local _TPS = game.Workspace.TPSSystem.TPS

                    if (_HumanoidRootPart.Position - _TPS.Position).Magnitude <= u3 then
                        if _PreferredFoot and _PreferredFoot.Value == 1 then
                            firetouchinterest(_Character['Right Leg'], _TPS, 0)
                            firetouchinterest(_Character['Right Leg'], _TPS, 1)
                        elseif _PreferredFoot and _PreferredFoot.Value == 2 then
                            firetouchinterest(_Character['Left Leg'], _TPS, 0)
                            firetouchinterest(_Character['Left Leg'], _TPS, 1)
                        end
                    end
                end
            end
        end

        game:GetService('RunService').RenderStepped:Connect(v11)
    end,
})
v2:AddButton({
    Name = '3 Stud',
    Callback = function()
        local u12 = 3

        local function v20()
            local _LocalPlayer2 = game.Players.LocalPlayer
            local _Character2 = _LocalPlayer2.Character
            local _Humanoid2 = _Character2:FindFirstChild('Humanoid')

            if _Humanoid2 then
                local _RigType2 = _Humanoid2.RigType
                local _HumanoidRootPart2 = _Character2:FindFirstChild('HumanoidRootPart')
                local _PreferredFoot2 = game.Lighting[_LocalPlayer2.Name]:FindFirstChild('PreferredFoot')

                if _RigType2 == Enum.HumanoidRigType.R6 or _RigType2 == Enum.HumanoidRigType.R15 then
                    local _TPS2 = game.Workspace.TPSSystem.TPS

                    if (_HumanoidRootPart2.Position - _TPS2.Position).Magnitude <= u12 then
                        if _PreferredFoot2 and _PreferredFoot2.Value == 1 then
                            firetouchinterest(_Character2['Right Leg'], _TPS2, 0)
                            firetouchinterest(_Character2['Right Leg'], _TPS2, 1)
                        elseif _PreferredFoot2 and _PreferredFoot2.Value == 2 then
                            firetouchinterest(_Character2['Left Leg'], _TPS2, 0)
                            firetouchinterest(_Character2['Left Leg'], _TPS2, 1)
                        end
                    end
                end
            end
        end

        game:GetService('RunService').RenderStepped:Connect(v20)
    end,
})
v2:AddButton({
    Name = '4 Stud',
    Callback = function()
        local u21 = 4

        local function v29()
            local _LocalPlayer3 = game.Players.LocalPlayer
            local _Character3 = _LocalPlayer3.Character
            local _Humanoid3 = _Character3:FindFirstChild('Humanoid')

            if _Humanoid3 then
                local _RigType3 = _Humanoid3.RigType
                local _HumanoidRootPart3 = _Character3:FindFirstChild('HumanoidRootPart')
                local _PreferredFoot3 = game.Lighting[_LocalPlayer3.Name]:FindFirstChild('PreferredFoot')

                if _RigType3 == Enum.HumanoidRigType.R6 or _RigType3 == Enum.HumanoidRigType.R15 then
                    local _TPS3 = game.Workspace.TPSSystem.TPS

                    if (_HumanoidRootPart3.Position - _TPS3.Position).Magnitude <= u21 then
                        if _PreferredFoot3 and _PreferredFoot3.Value == 1 then
                            firetouchinterest(_Character3['Right Leg'], _TPS3, 0)
                            firetouchinterest(_Character3['Right Leg'], _TPS3, 1)
                        elseif _PreferredFoot3 and _PreferredFoot3.Value == 2 then
                            firetouchinterest(_Character3['Left Leg'], _TPS3, 0)
                            firetouchinterest(_Character3['Left Leg'], _TPS3, 1)
                        end
                    end
                end
            end
        end

        game:GetService('RunService').RenderStepped:Connect(v29)
    end,
})
v2:AddButton({
    Name = '5 Stud',
    Callback = function()
        local u30 = 5

        local function v38()
            local _LocalPlayer4 = game.Players.LocalPlayer
            local _Character4 = _LocalPlayer4.Character
            local _Humanoid4 = _Character4:FindFirstChild('Humanoid')

            if _Humanoid4 then
                local _RigType4 = _Humanoid4.RigType
                local _HumanoidRootPart4 = _Character4:FindFirstChild('HumanoidRootPart')
                local _PreferredFoot4 = game.Lighting[_LocalPlayer4.Name]:FindFirstChild('PreferredFoot')

                if _RigType4 == Enum.HumanoidRigType.R6 or _RigType4 == Enum.HumanoidRigType.R15 then
                    local _TPS4 = game.Workspace.TPSSystem.TPS

                    if (_HumanoidRootPart4.Position - _TPS4.Position).Magnitude <= u30 then
                        if _PreferredFoot4 and _PreferredFoot4.Value == 1 then
                            firetouchinterest(_Character4['Right Leg'], _TPS4, 0)
                            firetouchinterest(_Character4['Right Leg'], _TPS4, 1)
                        elseif _PreferredFoot4 and _PreferredFoot4.Value == 2 then
                            firetouchinterest(_Character4['Left Leg'], _TPS4, 0)
                            firetouchinterest(_Character4['Left Leg'], _TPS4, 1)
                        end
                    end
                end
            end
        end

        game:GetService('RunService').RenderStepped:Connect(v38)
    end,
})
v2:AddButton({
    Name = '6 Stud',
    Callback = function()
        local u39 = 6

        local function v47()
            local _LocalPlayer5 = game.Players.LocalPlayer
            local _Character5 = _LocalPlayer5.Character
            local _Humanoid5 = _Character5:FindFirstChild('Humanoid')

            if _Humanoid5 then
                local _RigType5 = _Humanoid5.RigType
                local _HumanoidRootPart5 = _Character5:FindFirstChild('HumanoidRootPart')
                local _PreferredFoot5 = game.Lighting[_LocalPlayer5.Name]:FindFirstChild('PreferredFoot')

                if _RigType5 == Enum.HumanoidRigType.R6 or _RigType5 == Enum.HumanoidRigType.R15 then
                    local _TPS5 = game.Workspace.TPSSystem.TPS

                    if (_HumanoidRootPart5.Position - _TPS5.Position).Magnitude <= u39 then
                        if _PreferredFoot5 and _PreferredFoot5.Value == 1 then
                            firetouchinterest(_Character5['Right Leg'], _TPS5, 0)
                            firetouchinterest(_Character5['Right Leg'], _TPS5, 1)
                        elseif _PreferredFoot5 and _PreferredFoot5.Value == 2 then
                            firetouchinterest(_Character5['Left Leg'], _TPS5, 0)
                            firetouchinterest(_Character5['Left Leg'], _TPS5, 1)
                        end
                    end
                end
            end
        end

        game:GetService('RunService').RenderStepped:Connect(v47)
    end,
})
v2:AddButton({
    Name = '7 Stud',
    Callback = function()
        local u48 = 7

        local function v56()
            local _LocalPlayer6 = game.Players.LocalPlayer
            local _Character6 = _LocalPlayer6.Character
            local _Humanoid6 = _Character6:FindFirstChild('Humanoid')

            if _Humanoid6 then
                local _RigType6 = _Humanoid6.RigType
                local _HumanoidRootPart6 = _Character6:FindFirstChild('HumanoidRootPart')
                local _PreferredFoot6 = game.Lighting[_LocalPlayer6.Name]:FindFirstChild('PreferredFoot')

                if _RigType6 == Enum.HumanoidRigType.R6 or _RigType6 == Enum.HumanoidRigType.R15 then
                    local _TPS6 = game.Workspace.TPSSystem.TPS

                    if (_HumanoidRootPart6.Position - _TPS6.Position).Magnitude <= u48 then
                        if _PreferredFoot6 and _PreferredFoot6.Value == 1 then
                            firetouchinterest(_Character6['Right Leg'], _TPS6, 0)
                            firetouchinterest(_Character6['Right Leg'], _TPS6, 1)
                        elseif _PreferredFoot6 and _PreferredFoot6.Value == 2 then
                            firetouchinterest(_Character6['Left Leg'], _TPS6, 0)
                            firetouchinterest(_Character6['Left Leg'], _TPS6, 1)
                        end
                    end
                end
            end
        end

        game:GetService('RunService').RenderStepped:Connect(v56)
    end,
})
v2:AddButton({
    Name = '8 Stud',
    Callback = function()
        local u57 = 8

        local function v65()
            local _LocalPlayer7 = game.Players.LocalPlayer
            local _Character7 = _LocalPlayer7.Character
            local _Humanoid7 = _Character7:FindFirstChild('Humanoid')

            if _Humanoid7 then
                local _RigType7 = _Humanoid7.RigType
                local _HumanoidRootPart7 = _Character7:FindFirstChild('HumanoidRootPart')
                local _PreferredFoot7 = game.Lighting[_LocalPlayer7.Name]:FindFirstChild('PreferredFoot')

                if _RigType7 == Enum.HumanoidRigType.R6 or _RigType7 == Enum.HumanoidRigType.R15 then
                    local _TPS7 = game.Workspace.TPSSystem.TPS

                    if (_HumanoidRootPart7.Position - _TPS7.Position).Magnitude <= u57 then
                        if _PreferredFoot7 and _PreferredFoot7.Value == 1 then
                            firetouchinterest(_Character7['Right Leg'], _TPS7, 0)
                            firetouchinterest(_Character7['Right Leg'], _TPS7, 1)
                        elseif _PreferredFoot7 and _PreferredFoot7.Value == 2 then
                            firetouchinterest(_Character7['Left Leg'], _TPS7, 0)
                            firetouchinterest(_Character7['Left Leg'], _TPS7, 1)
                        end
                    end
                end
            end
        end

        game:GetService('RunService').RenderStepped:Connect(v65)
    end,
})
v2:AddButton({
    Name = '10 Stud',
    Callback = function()
        local u66 = 10

        local function v74()
            local _LocalPlayer8 = game.Players.LocalPlayer
            local _Character8 = _LocalPlayer8.Character
            local _Humanoid8 = _Character8:FindFirstChild('Humanoid')

            if _Humanoid8 then
                local _RigType8 = _Humanoid8.RigType
                local _HumanoidRootPart8 = _Character8:FindFirstChild('HumanoidRootPart')
                local _PreferredFoot8 = game.Lighting[_LocalPlayer8.Name]:FindFirstChild('PreferredFoot')

                if _RigType8 == Enum.HumanoidRigType.R6 or _RigType8 == Enum.HumanoidRigType.R15 then
                    local _TPS8 = game.Workspace.TPSSystem.TPS

                    if (_HumanoidRootPart8.Position - _TPS8.Position).Magnitude <= u66 then
                        if _PreferredFoot8 and _PreferredFoot8.Value == 1 then
                            firetouchinterest(_Character8['Right Leg'], _TPS8, 0)
                            firetouchinterest(_Character8['Right Leg'], _TPS8, 1)
                        elseif _PreferredFoot8 and _PreferredFoot8.Value == 2 then
                            firetouchinterest(_Character8['Left Leg'], _TPS8, 0)
                            firetouchinterest(_Character8['Left Leg'], _TPS8, 1)
                        end
                    end
                end
            end
        end

        game:GetService('RunService').RenderStepped:Connect(v74)
    end,
})
v1:MakeTab({
    Name = 'Level',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
}):AddButton({
    Name = 'Level Gui',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/bloodball/-back-ups-for-libs/main/discord'))():Window('LocalPlayer Tab'):Server('Level Gui By Wreston', ''):Channel('Wreston'):Textbox('Level Changer', '0', true, function(p75)
            local u76 = tonumber(p75)
            local v77 = getrawmetatable(game)

            setreadonly(v77, false)

            local ___index = v77.__index

            function v77.__index(p79, p80)
                if (tostring(p79) == 'PPLevel' or tostring(p79) == 'Level') and tostring(p80) == 'Value' then
                    return u76
                else
                    return ___index(p79, p80)
                end
            end

            setreadonly(v77, true)
        end)
    end,
})

local v81 = v1:MakeTab({
    Name = 'Gamepass',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v81:AddButton({
    Name = 'Faster Cooldown',
    Callback = function()
        game:GetService('Players').LocalPlayer.PlayerGui.Start.GamePassMenu.Items.Cooldown.Tick.Visible = true
        game:GetService('Players').LocalPlayer.PlayerGui.Start.GamePassMenu.Items.Cooldown.Cooldown.Style = 'RobloxRoundButton'
        game:GetService('Players').LocalPlayer.PlayerGui.Start.PowerShot.PowerValue.Value = 30
    end,
})
v81:AddButton({
    Name = 'More Curve(Fixed)',
    Callback = function()
        game:GetService('Players').LocalPlayer.PlayerGui.Start.GamePassMenu.Items.WoodenFloor.Tick.Visible = true
        game:GetService('Players').LocalPlayer.PlayerGui.Start.GamePassMenu.Items.WoodenFloor.WoodenFloor.Style = 'RobloxRoundButton'

        game.Players.LocalPlayer.Character.Humanoid.AnimationPlayed:Connect(function(p82)
            if table.find({
                'OldMKickL',
                'OldMKick',
                'OldLKickL',
                'OldLKick',
                'MKickL',
                'MKick',
                'LKickL',
                'LKick',
                'OldDribbleL',
                'OldDribble',
                'DribbleL',
                'Dribble',
            }, p82.Name) and (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game.Workspace.TPSSystem.TPS.Position).Magnitude < 155.45 then
                if game.Players.LocalPlayer.Backpack.Curving.Value ~= 155.45 then
                    if game.Players.LocalPlayer.Backpack.Curving.Value == 154.45 then
                        wait(0.1)

                        local _TPS9 = game:GetService('Workspace').TPSSystem.TPS
                        local _HumanoidRootPart9 = game:GetService('Players').LocalPlayer.Character.HumanoidRootPart
                        local _KickC2 = game:GetService('Workspace').FE.Actions.KickC2

                        _KickC2:FireServer(_TPS9, _HumanoidRootPart9)
                        wait(0.2)
                        _KickC2:FireServer(_TPS9, _HumanoidRootPart9)
                    end
                else
                    wait(0.1)

                    local _TPS10 = game:GetService('Workspace').TPSSystem.TPS
                    local _HumanoidRootPart10 = game:GetService('Players').LocalPlayer.Character.HumanoidRootPart
                    local _KickC1 = game:GetService('Workspace').FE.Actions.KickC1

                    _KickC1:FireServer(_TPS10, _HumanoidRootPart10)
                    wait(0.1)
                    _KickC1:FireServer(_TPS10, _HumanoidRootPart10)
                end
            end
        end)
    end,
})
v81:AddButton({
    Name = 'Blue Flame',
    Callback = function()
        game:GetService('Players').LocalPlayer.PlayerGui.Start.GamePassMenu.Items.BlueFlame.Tick.Visible = true
        game:GetService('Players').LocalPlayer.PlayerGui.Start.GamePassMenu.Items.BlueFlame.BlueFlame.Style = 'RobloxRoundButton'
        game:GetService('Players').LocalPlayer.PlayerGui.Start.PowerShot.Image = 'rbxassetid://5366457711'
        game:GetService('Players').LocalPlayer.Backpack.FValue.Value = 2
    end,
})
v81:AddButton({
    Name = 'Powerful Tackle',
    Callback = function()
        game:GetService('Players').LocalPlayer.PlayerGui.Start.GamePassMenu.Items.RandomWeather.Tick.Visible = true
        game:GetService('Players').LocalPlayer.PlayerGui.Start.GamePassMenu.Items.RandomWeather.RandomWeather.Style = 'RobloxRoundButton'
        game:GetService('Players').LocalPlayer.Backpack.TackleGamePass.Value = true
        AnimationTackleLoop = game.Players.LocalPlayer.Character.Humanoid.AnimationPlayed:Connect(function(p89)
            if (p89.Name == 'TackleL' or (p89.Name == 'Tackle' or (p89.Name == 'OldTackleL' or p89.Name == 'OldTackle'))) and (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game.Workspace.TPSSystem.TPS.Position).Magnitude < 4.87 then
                wait(0.8)

                local _TPS11 = game:GetService('Workspace').TPSSystem.TPS
                local _HumanoidRootPart11 = game:GetService('Players').LocalPlayer.Character.HumanoidRootPart
                local v92 = Vector3.new(4000000, 700, 4000000)

                game:GetService('Workspace').FE.Actions.KickG1:FireServer(_TPS11, _HumanoidRootPart11, 30, v92)
            end
        end)
        game:GetService('Players').LocalPlayer.PlayerGui.Start.GamePassMenu.Items.RandomWeather.Tick.Visible = false
        game:GetService('Players').LocalPlayer.PlayerGui.Start.GamePassMenu.Items.RandomWeather.RandomWeather.Style = 'RobloxRoundDefaultButton'
        game:GetService('Players').LocalPlayer.Backpack.TackleGamePass.Value = false

        AnimationTackleLoop:Disconnect()
    end,
})

local v93 = v1:MakeTab({
    Name = 'React',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v93:AddLabel('React')
v93:AddButton({
    Name = 'Best React',
    Callback = function()
        game:GetService('RunService').RenderStepped:Connect(function()
            if game.Players.LocalPlayer.Character.Humanoid.RigType ~= Enum.HumanoidRigType.R6 then
                if game.Players.LocalPlayer.Character.Humanoid.RigType == Enum.HumanoidRigType.R15 and (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game.Workspace.TPSSystem.TPS.Position).Magnitude <= 3 then
                    if game.Lighting[game.Players.LocalPlayer.Name].PreferredFoot.Value ~= 1 then
                        if game.Lighting[game.Players.LocalPlayer.Name].PreferredFoot.Value == 2 then
                            firetouchinterest(game.Players.LocalPlayer.Character.LeftLowerLeg, game.Workspace.TPSSystem.TPS, 0)
                            firetouchinterest(game.Players.LocalPlayer.Character.LeftLowerLeg, game.Workspace.TPSSystem.TPS, 1)
                        end
                    else
                        firetouchinterest(game.Players.LocalPlayer.Character.RightLowerLeg, game.Workspace.TPSSystem.TPS, 0)
                        firetouchinterest(game.Players.LocalPlayer.Character.RightLowerLeg, game.Workspace.TPSSystem.TPS, 1)
                    end
                end
            elseif (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - game.Workspace.TPSSystem.TPS.Position).Magnitude <= 3 then
                if game.Lighting[game.Players.LocalPlayer.Name].PreferredFoot.Value ~= 1 then
                    if game.Lighting[game.Players.LocalPlayer.Name].PreferredFoot.Value == 2 then
                        firetouchinterest(game.Players.LocalPlayer.Character['Left Leg'], game.Workspace.TPSSystem.TPS, 0)
                        firetouchinterest(game.Players.LocalPlayer.Character['Left Leg'], game.Workspace.TPSSystem.TPS, 1)
                    end
                else
                    firetouchinterest(game.Players.LocalPlayer.Character['Right Leg'], game.Workspace.TPSSystem.TPS, 0)
                    firetouchinterest(game.Players.LocalPlayer.Character['Right Leg'], game.Workspace.TPSSystem.TPS, 1)
                end
            end
        end)
    end,
})

local v94 = v1:MakeTab({
    Name = 'Air Dribble Helper',
    Icon = 'rbxassetid://7733965313',
    PremiumOnly = false,
})

v94:AddTextbox({
    Name = 'Air Drible Box Size',
    Default = '',
    TextDisappear = true,
    Callback = function(p95)
        local v96 = getgenv()
        local v97 = {
            box = {
                boxsize = Vector3.new(p95, 0, p95),
                markerOffset = Vector3.new(0, -1, 0),
                boxtransparency = 1,
            },
        }

        v96.boxsettings = v97

        local _TPS12 = game.Workspace.TPSSystem.TPS

        function makemarker(p99, _)
            local _Part = Instance.new('Part', p99)

            _Part.Name = 'TPS'
            _Part.Size = boxsettings.box.boxsize
            _Part.Anchored = true
            _Part.Transparency = boxsettings.box.boxtransparency

            return _Part
        end

        UDim2.new(2, 0, 2, 0)

        local u101 = makemarker(_TPS12.Parent, _TPS12)

        game:GetService('RunService').Stepped:Connect(function(_)
            u101.CFrame = CFrame.new(_TPS12.Position + boxsettings.box.markerOffset)
        end)
    end,
})
v94:AddLabel('Auto Working')

local v102 = v1:MakeTab({
    Name = 'Cracks',
    Icon = 'rbxassetid://7733770755',
    PremiumOnly = false,
})

v102:AddButton({
    Name = 'Cornhub Crack',
    Callback = function()
        loadstring(game:HttpGet('https://paste.ee/r/TracU'))()
    end,
})
v102:AddButton({
    Name = 'Turbo Crack',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/GithubUset/Turbos-Street-Soccer/main/turbos_tps_gui_FREE.lua'))()
    end,
})
v102:AddButton({
    Name = 'Dolla Crack',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/alestafannn/reach-script-universal/b5aa4889545fa5e9cb00d2b053ce158aa7c3bdcf/loader'))()
    end,
})
v102:AddButton({
    Name = 'Athena Pc Crack',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/athenascript/athenapc/eda047220076b904924ad32013efb88f4ceaeca5/lua'))()
    end,
})

local v103 = v1:MakeTab({
    Name = 'Other',
    Icon = 'rbxassetid://7743877487',
    PremiumOnly = false,
})

v103:AddButton({
    Name = 'Anti Ball Fling',
    Callback = function()
        local _LocalPlayer9 = game.Players.LocalPlayer
        local _RunService = game:GetService('RunService')

        Clip = false

        wait(0.1)

        local function v110()
            if Clip == false and _LocalPlayer9.Character ~= nil then
                local v106, v107, v108 = pairs(_LocalPlayer9.Character:GetDescendants())

                while true do
                    local v109

                    v108, v109 = v106(v107, v108)

                    if v108 == nil then
                        break
                    end
                    if v109:IsA('BasePart') and (v109.CanCollide == true and v109.Name == 'Right Leg') or (v109.Name == 'Right Arm' or (v109.Name == 'Left Arm' or (v109.Name == 'Right Arm' or v109.Name == 'Torso'))) then
                        v109.CanCollide = false
                    end
                end
            end
        end

        Noclipping = _RunService.Stepped:Connect(v110)
    end,
})

local u111 = false

v103:AddToggle({
    Name = 'Fly Ball',
    Default = false,
    Callback = function(p112)
        u111 = p112

        if p112 then
            while u111 do
                game.Players.LocalPlayer.Character:MoveTo(game.Workspace.TPSSystem.TPS.Position)
                wait()
            end
        end
    end,
})

local u113 = false

v103:AddToggle({
    Name = 'Stop Ball',
    Default = false,
    Callback = function(p114)
        u113 = p114

        if u113 then
            while u113 do
                wait()

                for _ = 1, 10 do
                    if not u113 then
                        break
                    end

                    local _TPS13 = game:GetService('Workspace').TPSSystem.TPS
                    local _HumanoidRootPart12 = game:GetService('Players').LocalPlayer.Character.HumanoidRootPart
                    local v117 = Vector3.new(4000000, 0, 4000000)

                    game:GetService('Workspace').FE.Actions.KickG1:FireServer(_TPS13, _HumanoidRootPart12, 0, v117)
                end
            end
        end
    end,
})
v103:AddDropdown({
    Name = 'Ball Sound',
    Default = 'Default',
    Options = {
        'Default',
        'Siu',
        'Neverlose',
        'Rust',
        'Bruh',
        'TF2',
        'UwU',
        'Minipekka',
    },
    Callback = function(p118)
        local _Sound = game.Workspace.TPSSystem.TPS.Sound

        if p118 == 'Default' then
            _Sound.SoundId = 'rbxassetid://2516069845'
            _Sound.PlaybackSpeed = 0.7
            _Sound.Volume = 0.7
        elseif p118 == 'Siu' then
            _Sound.SoundId = 'rbxassetid://7779900880'
            _Sound.PlaybackSpeed = 1
            _Sound.Volume = 0.7
        elseif p118 == 'Neverlose' then
            _Sound.SoundId = 'rbxassetid://6607204501'
            _Sound.PlaybackSpeed = 0.7
            _Sound.Volume = 0.7
        elseif p118 == 'Rust' then
            _Sound.SoundId = 'rbxassetid://1255040462'
            _Sound.PlaybackSpeed = 0.7
            _Sound.Volume = 0.7
        elseif p118 == 'Bruh' then
            _Sound.SoundId = 'rbxassetid://4275842574'
            _Sound.PlaybackSpeed = 0.7
            _Sound.Volume = 0.7
        elseif p118 == 'TF2' then
            _Sound.SoundId = 'rbxassetid://2868331684'
            _Sound.PlaybackSpeed = 0.7
            _Sound.Volume = 0.7
        elseif p118 == 'UwU' then
            _Sound.SoundId = 'rbxassetid://8679659744'
            _Sound.PlaybackSpeed = 0.7
            _Sound.Volume = 0.7
        elseif p118 == 'Minipekka' then
            _Sound.SoundId = 'rbxassetid://8182017316'
            _Sound.PlaybackSpeed = 0.7
            _Sound.Volume = 0.7
        end
    end,
})
