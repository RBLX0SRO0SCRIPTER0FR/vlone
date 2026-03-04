
if game:HttpGet('https://raw.githubusercontent.com/Edaruph/Services/main/less'):match('^%s*(.-)%s*$') ~= getgenv().Key then
    game.Players.LocalPlayer:Kick('Key was changed, join to discord server, ITS FREE! https://discord.gg/hf3YXAsPbq')
else
    local v1, v2, v3 = pairs(game:GetService('Workspace').FE.Settings:GetChildren())

    while true do
        local v4, v5 = v1(v2, v3)

        if v4 == nil then
            break
        end

        v3 = v4

        if v5.Name == 'BName' then
            v5:Destroy()
        end
    end

    local v6, v7, v8 = pairs(game.Players.LocalPlayer.Character:GetChildren())

    while true do
        local v9, v10 = v6(v7, v8)

        if v9 == nil then
            break
        end

        v8 = v9

        if v10.Name == ' ' then
            v10:Destroy()
        end
    end

    local v11, v12, v13 = pairs(game.Players.LocalPlayer.Character:GetChildren())

    while true do
        local v14, v15 = v11(v12, v13)

        if v14 == nil then
            break
        end

        v13 = v14

        if v15:IsA('LocalScript') and (string.match(v15.Name, '%d') or string.match(v15.Name, ' ')) then
            v15:Destroy()
        end
    end

    local v16, v17, v18 = pairs(game.Players.LocalPlayer.PlayerGui.Start:GetChildren())

    while true do
        local v19, v20 = v16(v17, v18)

        if v19 == nil then
            break
        end

        v18 = v19

        if v20:IsA('LocalScript') and (string.match(v20.Name, '%d') or string.match(v20.Name, ' ')) then
            v20:Destroy()
        end
    end

    local v21, v22, v23 = pairs(game.Players.LocalPlayer.PlayerGui.Start:GetChildren())

    while true do
        local v24, v25 = v21(v22, v23)

        if v24 == nil then
            break
        end

        v23 = v24

        if v25.Name == 'CheckPlayerW' then
            v25:Destroy()
        end
    end

    local v26, v27, v28 = pairs(game.StarterGui.Start:GetChildren())

    while true do
        local v29, v30 = v26(v27, v28)

        if v29 == nil then
            break
        end

        v28 = v29

        if v30.Name == 'CheckPlayerW' then
            v30:Destroy()
        end
    end

    local v31, v32, v33 = pairs(game.StarterPlayer.StarterCharacterScripts:GetDescendants())

    while true do
        local v34, v35 = v31(v32, v33)

        if v34 == nil then
            break
        end

        v33 = v34

        if v35.Name == ' ' then
            v35:Destroy()
        end
    end

    game.Players.LocalPlayer.CharacterAdded:Connect(function()
        wait(0.5)

        local v36, v37, v38 = pairs(game.Players.LocalPlayer.Character:GetChildren())

        while true do
            local v39

            v38, v39 = v36(v37, v38)

            if v38 == nil then
                break
            end
            if v39.Name == ' ' then
                v39:Destroy()
            end
        end
    end)

    local v40, v41, v42 = pairs(game.StarterGui.Start:GetChildren())

    while true do
        local v43, v44 = v40(v41, v42)

        if v43 == nil then
            break
        end

        v42 = v43

        if v44.Name == 'Gradient' then
            v44:Destroy()
        end
    end

    local v45, v46, v47 = pairs(game.Players.LocalPlayer.PlayerGui.Start:GetChildren())

    while true do
        local v48, v49 = v45(v46, v47)

        if v48 == nil then
            break
        end

        v47 = v48

        if v49.Name == 'Gradient' then
            v49:Destroy()
        end
    end

    local u50 = {
        React = {
            Enabled = false,
            Avgskillprobability = 5,
            Saveforce = 75,
        },
        Reach = {
            Enabled = false,
            Studs = 3,
        },
        Antiballfling = {
            Enabled = false,
            Clip = false,
            WaitTime = 0.1,
        },
    }
    local u51 = {
        box = {
            boxsize = Vector3.new(4, 0, 4),
            markerOffset = Vector3.new(0, -1, 0),
            boxtransparency = 1,
            cancollide = true,
        },
    }
    local u52 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Edaruph/My-Scripts/main/Lib/Main.lua', true))()
    local v53 = {}
    local v54 = u52

    v53.Combat = u52.addTab(v54, 'Combat', '')

    local v55 = u52

    v53.Visuals = u52.addTab(v55, 'Visuals', '')

    local v56 = u52

    v53.Settings = u52.addTab(v56, 'Settings', '')

    local _left = v53.Combat:createGroup('left', 'Reach')

    _left:addButton({
        text = 'Appearing Normal',
        callback = function(_)
            if game.Lighting[game.Players.LocalPlayer.Name].PreferredFoot.Value ~= 2 then
                if game.Lighting[game.Players.LocalPlayer.Name].PreferredFoot.Value == 1 then
                    game.Players.LocalPlayer.Character['Right Leg'].Massless = true
                    RightLeg = Instance.new('Part', game.Players.LocalPlayer.Character)
                    RightLeg.Name = 'Right Leg'
                    RightLeg.CanCollide = false
                    RightLeg.Color = game.Players.LocalPlayer.Character['Right Leg'].Color
                    RightLeg.Size = Vector3.new(1, 2, 1)
                    RightLeg.Locked = true
                    RightLeg.Position = game.Players.LocalPlayer.Character['Right Leg'].Position

                    local _Attachment = Instance.new('Attachment', RightLeg)

                    _Attachment.Name = 'RightFootAttachment'
                    _Attachment.Position = Vector3.new(0, -1, 0)

                    local _Motor6D = Instance.new('Motor6D', game.Players.LocalPlayer.Character.Torso)

                    _Motor6D.Name = 'Fake Right Hip'
                    _Motor6D.C0 = CFrame.new(1, -1, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0)
                    _Motor6D.C1 = CFrame.new(0.5, 1, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0)
                    _Motor6D.CurrentAngle = 0
                    _Motor6D.DesiredAngle = 0
                    _Motor6D.MaxVelocity = 0.1
                    _Motor6D.Part0 = game.Players.LocalPlayer.Character.Torso
                    _Motor6D.Part1 = RightLeg
                end
            else
                game.Players.LocalPlayer.Character['Left Leg'].Massless = true
                LeftLeg = Instance.new('Part', game.Players.LocalPlayer.Character)
                LeftLeg.Name = 'Left Leg'
                LeftLeg.CanCollide = false
                LeftLeg.Color = game.Players.LocalPlayer.Character['Left Leg'].Color
                LeftLeg.Size = Vector3.new(1, 2, 1)
                LeftLeg.Locked = true
                LeftLeg.Position = game.Players.LocalPlayer.Character['Left Leg'].Position

                local _Attachment2 = Instance.new('Attachment', LeftLeg)

                _Attachment2.Name = 'LeftFootAttachment'
                _Attachment2.Position = Vector3.new(0, -1, 0)

                local _Motor6D2 = Instance.new('Motor6D', game.Players.LocalPlayer.Character.Torso)

                _Motor6D2.Name = 'Fake Left Hip'
                _Motor6D2.C0 = CFrame.new(-1, -1, 0, 0, 0, -1, 0, 1, 0, 1, 0, 0)
                _Motor6D2.C1 = CFrame.new(-0.5, 1, 0, 0, 0, -1, 0, 1, 0, 1, 0, 0)
                _Motor6D2.CurrentAngle = 0
                _Motor6D2.DesiredAngle = 0
                _Motor6D2.MaxVelocity = 0.1
                _Motor6D2.Part0 = game.Players.LocalPlayer.Character.Torso
                _Motor6D2.Part1 = LeftLeg
            end
        end,
    })
    _left:addButton({
        text = 'Disable',
        callback = function(_)
            disablereach()
            library:Notify('Reach disabled', 5)
        end,
    })
    _left:addSlider({
        text = 'Reach Slider',
        min = 1,
        max = 25,
        suffix = 'studs',
        float = 0.25,
        default = 1,
        flag = 'reach_slider',
        callback = function(p62)
            if game.Players.LocalPlayer.Character.Humanoid.RigType ~= Enum.HumanoidRigType.R6 then
                if game.Players.LocalPlayer.Character.Humanoid.RigType == Enum.HumanoidRigType.R15 then
                    if game.Lighting[game.Players.LocalPlayer.Name].PreferredFoot.Value ~= 2 then
                        game.Players.LocalPlayer.Character.RightLowerLeg.Transparency = 1
                        game.Players.LocalPlayer.Character.RightLowerLeg.Massless = true
                        game.Players.LocalPlayer.Character.RightLowerLeg.Size = Vector3.new(p62, 2, p62)
                    else
                        game.Players.LocalPlayer.Character.LeftLowerLeg.Transparency = 1
                        game.Players.LocalPlayer.Character.LeftLowerLeg.Massless = true
                        game.Players.LocalPlayer.Character.LeftLowerLeg.Size = Vector3.new(p62, 2, p62)
                    end
                end
            elseif game.Lighting[game.Players.LocalPlayer.Name].PreferredFoot.Value ~= 2 then
                if p62 == 1 then
                    game.Players.LocalPlayer.Character['Right Leg'].Transparency = 0
                else
                    game.Players.LocalPlayer.Character['Right Leg'].Transparency = 1
                end

                game.Players.LocalPlayer.Character['Right Leg'].Massless = true
                game.Players.LocalPlayer.Character['Right Leg'].Size = Vector3.new(p62, 2, p62)
            else
                if p62 == 1 then
                    game.Players.LocalPlayer.Character['Left Leg'].Transparency = 0
                else
                    game.Players.LocalPlayer.Character['Left Leg'].Transparency = 1
                end

                game.Players.LocalPlayer.Character['Left Leg'].Massless = true
                game.Players.LocalPlayer.Character['Left Leg'].Size = Vector3.new(p62, 2, p62)
            end
        end,
    })

    local _left2 = v53.Combat:createGroup('left', 'React')

    _left2:addToggle({
        text = 'Enable',
        default = false,
        flag = 'Enable_React',
        callback = function(p64)
            u50.React.Enabled = p64
        end,
    })
    _left2:addSlider({
        text = 'Avgskillprobability',
        min = 1,
        max = 25,
        suffix = 's',
        float = 0.25,
        default = 3,
        flag = 'avgskillprobability_slider',
        callback = function(p65)
            u50.React.Avgskillprobability = p65
        end,
    })
    _left2:addSlider({
        text = 'Save Force',
        min = 1,
        max = 200,
        suffix = 'x',
        float = 0.25,
        default = 16,
        flag = 'saveforce_slider',
        callback = function(p66)
            u50.React.Saveforce = p66
        end,
    })

    local _right = v53.Combat:createGroup('right', 'Antiballfling')

    _right:addToggle({
        text = 'Enable',
        default = false,
        flag = 'Enable_Antiballfling',
        callback = function(p68)
            u50.Antiballfling.Enabled = p68
        end,
    })
    _right:addToggle({
        text = 'Clip',
        default = false,
        flag = 'Clip_Antiballfling',
        callback = function(p69)
            u50.Antiballfling.Clip = p69
        end,
    })
    _right:addSlider({
        text = 'Wait Time',
        min = 0.1,
        max = 3,
        suffix = 'x',
        float = 0.1,
        default = 0.1,
        flag = 'waittime_slider',
        callback = function(p70)
            u50.Antiballfling.WaitTime = p70
        end,
    })

    local _left3 = v53.Combat:createGroup('left', 'Air Dribble')

    _left3:addButton({
        text = 'Enable',
        callback = function(_)
            airdribble()
        end,
    })
    _left3:addButton({
        text = 'Best Settings',
        callback = function(_)
            u51.box.boxsize = Vector3.new(5, 0, 5)

            airdribble()
        end,
    })
    _left3:addSlider({
        text = 'Box Slider',
        min = 1,
        max = 25,
        suffix = 'size',
        float = 0.25,
        default = 5,
        flag = 'box_slider',
        callback = function(p72)
            u51.box.boxsize = Vector3.new(p72, 0, p72)
        end,
    })

    local _right2 = v53.Combat:createGroup('right', 'Ball')

    _right2:addToggle({
        text = 'Fly On Ball',
        default = false,
        flag = 'Clip_Antiballfling',
        callback = function(p74)
            _G.FLY = p74

            while _G.FLY do
                game.Players.LocalPlayer.Character:MoveTo(game.Workspace.TPSSystem.TPS.Position)
                wait()
            end
        end,
    })
    _right2:addToggle({
        text = 'CanCollide',
        default = true,
        flag = 'Clip_Antiballfling',
        callback = function(p75)
            game:GetService('Workspace').TPSSystem.TPS.CanCollide = p75
        end,
    })

    local _left4 = v53.Visuals:createGroup('left', 'Res Changer')

    _left4:addToggle({
        text = 'CBRO Mode',
        default = false,
        flag = 'Toggle_Skatemain_Resolution',
        callback = function(p77)
            if p77 then
                getgenv().Resolution.skatemain = 0.75
            else
                getgenv().Resolution.skatemain = 1
            end
        end,
    })

    local u78 = false
    local u79 = 60

    _left4:addToggle({
        text = 'Enable FOV',
        default = false,
        flag = 'fov_toggle',
        callback = function(p80)
            if p80 then
                u78 = true
                game.Workspace.CurrentCamera.FieldOfView = u79
            else
                u78 = false
                game.Workspace.CurrentCamera.FieldOfView = 60
            end
        end,
    })
    _left4:addSlider({
        text = 'Field of View',
        min = 1,
        max = 120,
        suffix = 'fov',
        float = 1,
        default = 60,
        flag = 'fov_slider',
        callback = function(p81)
            u79 = p81

            if u78 then
                game.Workspace.CurrentCamera.FieldOfView = p81
            end
        end,
    })
    v53.Visuals:createGroup('left', 'Ping'):addSlider({
        text = 'Lag Changer',
        min = 0,
        max = 1,
        suffix = 'lag',
        float = 0.1,
        default = 0,
        flag = 'lag_changer',
        callback = function(p82)
            settings():GetService('NetworkSettings').IncomingReplicationLag = tonumber(p82)
        end,
    })

    local _right3 = v53.Visuals:createGroup('right', 'World')

    _right3:addButton({
        text = 'Realistic RTX',
        callback = function(_)
            game.Lighting.FogEnd = 17000
            game.Lighting.FogStart = 0
            game.Lighting.FogColor = Color3.fromRGB(132, 196, 245)

            local _Lighting = game.Lighting

            _Lighting.GlobalShadows = true
            _Lighting.Ambient = Color3.fromRGB(130, 170, 200)
            _Lighting.Brightness = 2
            _Lighting.ColorShift_Bottom = Color3.fromRGB(160, 211, 250)
            _Lighting.ColorShift_Top = Color3.fromRGB(255, 247, 237)
            _Lighting.EnvironmentDiffuseScale = 0.105
            _Lighting.EnvironmentSpecularScale = 0.522
            _Lighting.OutdoorAmbient = Color3.fromRGB(51, 54, 67)
            _Lighting.ShadowSoftness = 0.1
        end,
    })
    _right3:addButton({
        text = 'Goal Effect',
        callback = function(_)
            local u85 = game:GetObjects('rbxassetid://14967407622')[1]

            game.Workspace.RedScore:GetPropertyChangedSignal('Value'):Connect(function()
                u85.Parent = game.Workspace.BlueGoal.Part

                wait(12)

                u85.Parent = nil
            end)
            game.Workspace.BlueScore:GetPropertyChangedSignal('Value'):Connect(function()
                u85.Parent = game.Workspace.RedGoal.Part

                wait(12)

                u85.Parent = nil
            end)
        end,
    })

    local _left5 = v53.Visuals:createGroup('left', 'Ball')
    local _Sound = game.Workspace.TPSSystem.TPS.Sound

    _left5:addList({
        text = 'Ball Sound:',
        multiselect = false,
        values = {
            'Default',
            'OOF!',
            'Neverlose',
            'Rust',
            'Bruh',
            'TF2',
            'UwU',
        },
        flag = 'ball_sounds_list',
        callback = function(p88)
            if p88 == 'Default' then
                _Sound.SoundId = 'rbxassetid://2516069845'
                _Sound.PlaybackSpeed = 0.7
                _Sound.Volume = 0.7
            elseif p88 == 'OOF!' then
                _Sound.SoundId = 'rbxassetid://5143383166'
                _Sound.PlaybackSpeed = 1
                _Sound.Volume = 2
            elseif p88 == 'Neverlose' then
                _Sound.SoundId = 'rbxassetid://6607204501'
                _Sound.PlaybackSpeed = 0.7
                _Sound.Volume = 0.7
            elseif p88 == 'Rust' then
                _Sound.SoundId = 'rbxassetid://1255040462'
                _Sound.PlaybackSpeed = 0.7
                _Sound.Volume = 0.7
            elseif p88 == 'Bruh' then
                _Sound.SoundId = 'rbxassetid://4275842574'
                _Sound.PlaybackSpeed = 0.7
                _Sound.Volume = 0.7
            elseif p88 == 'TF2' then
                _Sound.SoundId = 'rbxassetid://2868331684'
                _Sound.PlaybackSpeed = 0.7
                _Sound.Volume = 0.7
            elseif p88 == 'UwU' then
                _Sound.SoundId = 'rbxassetid://8679659744'
                _Sound.PlaybackSpeed = 0.7
                _Sound.Volume = 0.7
            end
        end,
    })

    local _TPS = game.Workspace.TPSSystem.TPS

    _left5:addList({
        text = 'Ball Texture:',
        multiselect = false,
        values = {
            'Black Square',
            'Adidas B',
            'World Cup',
            'Speed Cell',
            'Orange',
            'Jabulani',
            'Rainbow',
            'Champion League',
        },
        flag = 'ball_texture_list',
        callback = function(p90)
            if p90 == 'Black' then
                local v91 = 'rbxassetid://3303396947'

                _TPS.Decal1.Texture = v91
                _TPS.Decal2.Texture = v91
                _TPS.Decal3.Texture = v91
                _TPS.Decal4.Texture = v91
                _TPS.Decal5.Texture = v91
                _TPS.Decal6.Texture = v91
            elseif p90 == 'Adidas B' then
                local v92 = 'http://www.roblox.com/asset/?id=137668136'

                _TPS.Decal1.Texture = v92
                _TPS.Decal2.Texture = v92
                _TPS.Decal3.Texture = v92
                _TPS.Decal4.Texture = v92
                _TPS.Decal5.Texture = v92
                _TPS.Decal6.Texture = v92
            elseif p90 == 'World Cup' then
                local v93 = 'http://www.roblox.com/asset/?id=17277667014'

                _TPS.Decal1.Texture = v93
                _TPS.Decal2.Texture = v93
                _TPS.Decal3.Texture = v93
                _TPS.Decal4.Texture = v93
                _TPS.Decal5.Texture = v93
                _TPS.Decal6.Texture = v93
            elseif p90 == 'Speed Cell' then
                local v94 = 'http://www.roblox.com/asset/?id=17277687200'

                _TPS.Decal1.Texture = v94
                _TPS.Decal2.Texture = v94
                _TPS.Decal3.Texture = v94
                _TPS.Decal4.Texture = v94
                _TPS.Decal5.Texture = v94
                _TPS.Decal6.Texture = v94
            elseif p90 == 'Orange' then
                local v95 = 'http://www.roblox.com/asset/?id=17277659700'

                _TPS.Decal1.Texture = v95
                _TPS.Decal2.Texture = v95
                _TPS.Decal3.Texture = v95
                _TPS.Decal4.Texture = v95
                _TPS.Decal5.Texture = v95
                _TPS.Decal6.Texture = v95
            elseif p90 == 'Jabulani' then
                local v96 = 'http://www.roblox.com/asset/?id=76614961'

                _TPS.Decal1.Texture = v96
                _TPS.Decal2.Texture = v96
                _TPS.Decal3.Texture = v96
                _TPS.Decal4.Texture = v96
                _TPS.Decal5.Texture = v96
                _TPS.Decal6.Texture = v96
            elseif p90 == 'Rainbow' then
                local v97 = 'rbxassetid://17277900664'

                _TPS.Decal1.Texture = v97
                _TPS.Decal2.Texture = v97
                _TPS.Decal3.Texture = v97
                _TPS.Decal4.Texture = v97
                _TPS.Decal5.Texture = v97
                _TPS.Decal6.Texture = v97
            elseif p90 == 'Champion League' then
                local v98 = 'rbxassetid://17277944455'

                _TPS.Decal1.Texture = v98
                _TPS.Decal2.Texture = v98
                _TPS.Decal3.Texture = v98
                _TPS.Decal4.Texture = v98
                _TPS.Decal5.Texture = v98
                _TPS.Decal6.Texture = v98
            end
        end,
    })

    local _left6 = v53.Settings:createGroup('left', 'UI Keybind')

    _left6:addToggle({
        text = 'Menu Bind',
        default = true,
        flag = 'MenuBind_Toggle',
        callback = function(_) end,
    }):addKeybind({
        text = 'Menu Bind',
        type = 'toggle',
        key = Enum.KeyCode.K,
        flag = 'menubindkeybind_toggle',
        callback = function(p100)
            u52.keybind = p100
        end,
    })
    _left6:addButton({
        text = 'Copy Join Code',
        callback = function(_)
            setclipboard(("game:GetService('TeleportService'):TeleportToPlaceInstance(%s, '%s')"):format(game.PlaceId, game.JobId))
            u52:Notify('fobro - succesfully copied join code!', 5)
        end,
    })
    _left6:addButton({
        text = 'rejoin',
        callback = function(_)
            game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId, game.JobId)
            library:Notify('fobro - succesfully rejoining server!', 5)
        end,
    })

    if getgenv().Resolution == nil then
        getgenv().Resolution = {skatemain = 1}
    end

    local _CurrentCamera = workspace.CurrentCamera

    game:GetService('RunService').RenderStepped:Connect(function()
        local _skatemain = getgenv().Resolution.skatemain

        _CurrentCamera.CFrame = _CurrentCamera.CFrame * CFrame.new(0, 0, 0, 1, 0, 0, 0, _skatemain, 0, 0, 0, 1)
    end)

    function vibesky()
        local _Lighting2 = game.Lighting
        local _Sky = Instance.new('Sky')

        _Sky.Parent = _Lighting2
        _Sky.CelestialBodiesShown = true
        _Sky.MoonTextureId = 'rbxasset://sky/moon.jpg'
        _Sky.SkyboxBk = 'rbxassetid://159067838'
        _Sky.SkyboxDn = 'rbxassetid://159067646'
        _Sky.SkyboxFt = 'rbxassetid://159067838'
        _Sky.SkyboxLf = 'rbxassetid://159067744'
        _Sky.SkyboxRt = 'rbxassetid://159067744'
        _Sky.SkyboxUp = 'rbxassetid://159067921'
        _Sky.StarCount = '3000'
        _Sky.SunAngularSize = '21'
        _Sky.SunTextureId = 'rbxasset://sky/sun.jpg'

        local _Atmosphere = Instance.new('Atmosphere')

        _Atmosphere.Parent = _Lighting2
        _Atmosphere.Color = Color3.new(250, 250, 250)
        _Atmosphere.Decay = Color3.new(255, 255, 255)

        local _BloomEffect = Instance.new('BloomEffect')

        _BloomEffect.Parent = _Lighting2
        _BloomEffect.Enabled = true
        _BloomEffect.Intensity = '0.4'
        _BloomEffect.Size = '24'
        _BloomEffect.Threshold = '0.95'

        local _BlurEffect = Instance.new('BlurEffect')

        _BlurEffect.Parent = _Lighting2
        _BlurEffect.Enabled = true
        _BlurEffect.Size = '1.7'

        local _DepthOfFieldEffect = Instance.new('DepthOfFieldEffect')

        _DepthOfFieldEffect.Parent = _Lighting2
        _DepthOfFieldEffect.Enabled = true
        _DepthOfFieldEffect.FarIntensity = '0.1'
        _DepthOfFieldEffect.FocusDistance = '0.05'
        _DepthOfFieldEffect.InFocusRadius = '39'
        _DepthOfFieldEffect.NearIntensity = '0.75'

        local _SunRaysEffect = Instance.new('SunRaysEffect')

        _SunRaysEffect.Parent = _Lighting2
        _SunRaysEffect.Enabled = true
        _SunRaysEffect.Intensity = '0.25'
        _SunRaysEffect.Spread = '1'
        _Lighting2.ClockTime = '14.5'
        _Lighting2.GeographicLatitude = '0'
        _Lighting2.TimeOfDay = '14:30:00'
        _Lighting2.ExposureCompensation = '0'
    end
    function airdribble()
        local _TPS2 = game.Workspace.TPSSystem.TPS

        function makemarker(p111, _)
            local _Part = Instance.new('Part', p111)

            _Part.Name = 'TPS'
            _Part.Size = u51.box.boxsize
            _Part.Anchored = true
            _Part.Transparency = u51.box.boxtransparency
            _Part.CanCollide = true

            return _Part
        end

        UDim2.new(2, 0, 2, 0)

        local u113 = makemarker(_TPS2.Parent, _TPS2)

        local function u115(p114)
            wait(1)

            p114.CanCollide = true
        end

        game:GetService('RunService').Stepped:Connect(function(_)
            u113.CFrame = CFrame.new(_TPS2.Position + u51.box.markerOffset)

            local _LocalPlayer = game.Players.LocalPlayer

            if _LocalPlayer and _TPS2:IsA('Part') then
                local _Character = _LocalPlayer.Character

                if _Character and _Character:FindFirstChild('Head') then
                    local _Head = _Character.Head

                    if (_TPS2.Position - _Head.Position).Magnitude < u51.box.boxsize.Y / 2 then
                        _TPS2.CanCollide = false

                        u115(_TPS2)
                    end
                end
            end
        end)
    end
    function disablereach()
        if game.Lighting[game.Players.LocalPlayer.Name].PreferredFoot.Value ~= 2 then
            if game.Lighting[game.Players.LocalPlayer.Name].PreferredFoot.Value == 1 then
                game.Players.LocalPlayer.Character['Right Leg'].Size = Vector3.new(1, 2, 1)
                game.Players.LocalPlayer.Character['Right Leg'].Transparency = 0
            end
        else
            game.Players.LocalPlayer.Character['Left Leg'].Size = Vector3.new(1, 2, 1)
            game.Players.LocalPlayer.Character['Left Leg'].Transparency = 0
        end
        if LeftLeg then
            LeftLeg:Destroy()
        end
        if RightLeg then
            RightLeg:Destroy()
        end

        local v119, v120, v121 = pairs(game.Players.LocalPlayer.Character.Torso:GetDescendants())

        while true do
            local v122

            v121, v122 = v119(v120, v121)

            if v121 == nil then
                break
            end
            if v122.Name == 'Fake Left Hip' or v122.Name == 'Fake Right Hip' then
                v122:Destroy()
            end
        end
    end

    local u123 = 3
    local _Avgskillprobability = u50.React.Avgskillprobability
    local _TPS3 = game:GetService('Workspace').TPSSystem.TPS
    local _LocalPlayer2 = game.Players.LocalPlayer
    local _RightLeg = _LocalPlayer2.Character['Right Leg']
    local _LeftLeg = _LocalPlayer2.Character['Left Leg']
    local _RightArm = _LocalPlayer2.Character['Right Arm']
    local _LeftArm = _LocalPlayer2.Character['Left Arm']
    local _Torso = _LocalPlayer2.Character.Torso
    local _ = _LocalPlayer2.Character.Head
    local _Fix1 = game:GetService('Workspace').GKSystem.Fix1
    local _ = u50.React.Saveforce
    local u133 = false
    local u134 = false
    local u135 = 1
    local u136 = 1
    local u137 = 0
    local u138 = 5
    local u139 = {
        _RightLeg,
        _LeftLeg,
        _Torso,
        _RightArm,
        _LeftArm,
    }
    local u140 = nil
    local u141 = 0
    local u142 = 0.5
    local u143 = 1
    local u144 = 5
    local u145 = 5

    function onKicked(p146)
        if u50.React.Enabled and contains(u139, p146) then
            if game.Players.LocalPlayer.Character:IsDescendantOf(_Fix1) and game.Players.LocalPlayer.Character.Humanoid:GetState() == Enum.HumanoidStateType.Seated then
                return
            end
            if (_TPS3.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= u138 and (p146 == _RightLeg or p146 == _LeftLeg) then
                local _lookVector = p146.CFrame.lookVector
                local v148 = math.random(u123 * u123)

                if _TPS3.Velocity.Magnitude >= _Avgskillprobability then
                    local _unit = _TPS3.Velocity.unit
                    local _Magnitude = _TPS3.Velocity.Magnitude

                    if u133 then
                        if tick() - u137 >= u142 then
                            u141 = 0
                        else
                            u141 = u141 + 1

                            if u145 <= u141 then
                                u141 = 0
                                u144 = u144 * u135
                            end
                        end

                        _TPS3.Velocity = _lookVector * v148 + _unit * _Magnitude + Vector3.new(-1, 0, 0) * u135
                    elseif u134 then
                        if u145 <= u141 then
                            u141 = 0
                            u144 = u144 * u136
                        end
                    else
                        u141 = 0
                    end

                    _TPS3.Velocity = _lookVector * v148 + _unit * _Magnitude + Vector3.new(1, 0, 0) * u136
                elseif u140 then
                    _TPS3.Velocity = _lookVector * v148 + Vector3.new(u140.power * u143, 0, 0)
                    u140 = nil
                else
                    _TPS3.Velocity = _lookVector * v148
                end

                u137 = tick()
            end
        end
    end

    _TPS3.Touched:Connect(onKicked)

    function contains(p151, p152)
        local v153, v154, v155 = pairs(p151)

        while true do
            local v156

            v155, v156 = v153(v154, v155)

            if v155 == nil then
                break
            end
            if v156 == p152 then
                return true
            end
        end

        return false
    end

    local _LocalPlayer3 = game.Players.LocalPlayer
    local _RunService = game:GetService('RunService')
    local u159 = nil

    u159 = _RunService.Stepped:Connect(function()
        if u50.Antiballfling.Enabled then
            local _Clip = u50.Antiballfling.Clip

            wait(u50.Antiballfling.WaitTime)

            if not _Clip and _LocalPlayer3.Character ~= nil then
                local v161, v162, v163 = pairs(_LocalPlayer3.Character:GetDescendants())

                while true do
                    local v164

                    v163, v164 = v161(v162, v163)

                    if v163 == nil then
                        break
                    end
                    if v164:IsA('BasePart') and (v164.CanCollide == false and (v164.Name == 'Right Leg' or (v164.Name == 'Right Arm' or (v164.Name == 'Left Arm' or v164.Name == 'Torso')))) then
                        v164.CanCollide = false
                    end
                end
            end
        else
            u159:Disconnect()
        end
    end)
end
