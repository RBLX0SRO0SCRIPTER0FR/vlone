
if not game:IsLoaded() then
    game.Loaded:Wait()
end
if game.PlaceId ~= 18794863104 then
    if game.PlaceId == 18199615050 then
        local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Giangplay/Script/main/Orion_Library_PE_V2.lua'))()
        local v2 = u1

        u1.MakeWindow(v2, {
            IntroText = '\u{6076}\u{9b54}\u{5b66}(\u{5dc5}\u{5cf0}HUB)',
            IntroIcon = 'rbxassetid://129483530478597',
            Name = 'Sybau Hub - \u{6076}\u{9b54}\u{5b66}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fe0f} (\u{5927}\u{5385})' .. ' | ' .. identifyexecutor(),
            IntroToggleIcon = 'rbxassetid://7734091286',
            HidePremium = false,
            SaveConfig = true,
            IntroEnabled = true,
            ConfigFolder = 'sybayghostgameorsum',
        }):MakeTab({
            Name = '\u{961f}\u{4f0d}',
            Icon = 'rbxassetid://10216760174',
            PremiumOnly = false,
        }):AddButton({
            Name = '\u{9080}\u{8bf7}\u{6240}\u{6709}\u{4eba}',
            Callback = function()
                if game.Players.LocalPlayer:GetAttribute('IsPartyLeader') ~= true then
                    u1:MakeNotification({
                        Name = '\u{8b66}\u{544a}',
                        Content = '\u{4f60}\u{4e0d}\u{662f}\u{961f}\u{957f}!',
                        Image = 'rbxassetid://7733658504',
                        Time = 5,
                    })
                else
                    u1:MakeNotification({
                        Name = '\u{8b66}\u{544a}',
                        Content = '\u{6b63}\u{5728}\u{9080}\u{8bf7}\u{670d}\u{52a1}\u{5668}\u{4e2d}\u{7684}\u{6240}\u{6709}\u{4eba}..',
                        Image = 'rbxassetid://7733658504',
                        Time = 5,
                    })

                    local v3, v4, v5 = pairs(game.Players:GetChildren())

                    while true do
                        local v6

                        v5, v6 = v3(v4, v5)

                        if v5 == nil then
                            break
                        end
                        if v6 ~= game.Players.LocalPlayer and v6:GetAttribute('TeamInvites') then
                            if v6:GetAttribute('TeamInvites') ~= 'Everyone' then
                                if v6:GetAttribute('TeamInvites') == 'Friends' and game.Players.LocalPlayer:IsFriendsWith(v6.UserId) then
                                    game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('InvitePlayerToParty'):FireServer(v6)
                                    task.wait(0.65)
                                end
                            else
                                game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('InvitePlayerToParty'):FireServer(v6)
                                task.wait(0.65)
                            end
                        end
                    end

                    u1:MakeNotification({
                        Name = '\u{8b66}\u{544a}',
                        Content = '\u{5b8c}\u{6210}!',
                        Image = 'rbxassetid://7733658504',
                        Time = 5,
                    })
                end
            end,
        })
    end
else
    local function u66()
        game:GetService('ReplicatedStorage')
        game:GetService('UserInputService')

        local _RunService = game:GetService('RunService')
        local _LocalPlayer = game:GetService('Players').LocalPlayer
        local _PlayerScripts = _LocalPlayer:WaitForChild('PlayerScripts')

        _PlayerScripts:WaitForChild('Events')

        local u10 = workspace:FindFirstChild('LIDAR_V2') or Instance.new('Folder')
        local _CurrentCamera = workspace.CurrentCamera

        u10.Name = 'LIDAR_V2'
        u10.Parent = workspace

        local function u37(p12, p13, p14)
            local v15 = p13 * p14
            local v16 = v15 * p12
            local v17 = math.ceil(v16)
            local v18 = v15 / v17
            local v19 = math.sqrt(v18)
            local v20 = p14 / v19
            local v21 = math.floor(v20)
            local v22 = p13 / v19
            local v23 = math.floor(v22)
            local v24 = {}

            for v25 = 0, v21 - 1 do
                local v26 = v25

                for v27 = 0, v23 - 1 do
                    if v17 <= #v24 then
                        break
                    end

                    local _random = math.random
                    local v29 = v27 * v19
                    local v30 = (v27 + 1) * v19 - 1
                    local v31 = _random(v29, (math.min(v30, p13)))
                    local _random2 = math.random
                    local v33 = v26 * v19
                    local v34 = (v26 + 1) * v19 - 1
                    local v35 = _random2(v33, (math.min(v34, p14)))
                    local _new = Vector2.new

                    table.insert(v24, _new(v31, v35))
                end
            end

            return v24
        end
        local function u48(p38)
            local v39 = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
            local v40 = (p38 - v39).Magnitude / (v39.Magnitude * 0.7)
            local v41 = math.clamp(v40, 0, 1)
            local v42

            if v41 < 0.5 then
                local v43 = v41 * 2

                v42 = Color3.new(1 - v43, v43, 0)
            else
                local v44 = (v41 - 0.5) * 2

                v42 = Color3.new(v44, 1, v44)
            end

            local v45, v46, v47 = v42:ToHSV()

            return Color3.fromHSV(v45, v46, v47 * 0.7)
        end
        local function u55(p49, p50)
            local v51 = p50:ViewportPointToRay(p49.X, p49.Y)
            local v52 = RaycastParams.new()

            v52.FilterDescendantsInstances = {
                _LocalPlayer.Character,
            }
            v52.FilterType = Enum.RaycastFilterType.Exclude

            local v53 = workspace:Raycast(v51.Origin, v51.Direction * 1000, v52)

            if v53 and v53 then
                local v54 = _PlayerScripts.ItemControllers:WaitForChild('LIDAR Scanner').Part:Clone()

                v54.Position = v53.Position
                v54.Color = u48(p49)
                v54.Parent = u10
            end
        end

        (function()
            local v56 = u37(0.001, _CurrentCamera.ViewportSize.X, _CurrentCamera.ViewportSize.Y)

            workspace.LIDAR:ClearAllChildren()

            local v57 = workspace:FindFirstChild('Ghost'):Clone()
            local v58, v59, v60 = v57:GetDescendants()

            while true do
                local v61

                v60, v61 = v58(v59, v60)

                if v60 == nil then
                    break
                end
                if v61:IsA('BasePart') then
                    v61.CanCollide = false
                    v61.CanQuery = true
                    v61.Anchored = true
                    v61.CollisionGroup = 'Default'
                    v61.Transparency = 1
                end
            end

            v57.Parent = workspace

            local v62, v63, v64 = ipairs(v56)

            while true do
                local v65

                v64, v65 = v62(v63, v64)

                if v64 == nil then
                    break
                end
                if v64 % 100 == 0 then
                    _RunService.Heartbeat:Wait()
                end

                u55(v65, _CurrentCamera)
            end

            v57:Destroy()
        end)()
    end

    local u67 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Giangplay/Script/main/Orion_Library_PE_V2.lua'))()
    local v68 = u67
    local v69 = u67.MakeWindow(v68, {
        IntroText = '\u{6076}\u{9b54}\u{5b66}(\u{5dc5}\u{5cf0}HUB)',
        IntroIcon = 'rbxassetid://129483530478597',
        Name = 'Sybau Hub\u{ff3b}AlexPT\u{6388}\u{6743}\u{6c49}\u{5316}\u{ff3d} - \u{6076}\u{9b54}\u{5b66}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fe0f}' .. ' | ' .. identifyexecutor(),
        IntroToggleIcon = 'rbxassetid://7734091286',
        HidePremium = false,
        SaveConfig = true,
        IntroEnabled = true,
        ConfigFolder = 'sybayghostgameorsum',
    })
    local u70 = {
        SeeGhost = false,
        prints = nil,
        question = '\u{4f60}\u{5728}\u{54ea}\u{91cc}?',
        sayInchat = false,
        sayInchat2 = false,
        playerChatted = {},
        ghostSeePlayerDistance = 15,
        ghostSeePlayerEnabled = false,
        seechats = 'all',
        warningHunt = nil,
    }
    local u71 = false
    local v72 = v69:MakeTab({
        Name = '\u{9b3c}\u{9b42}',
        Icon = 'rbxassetid://10216760174',
        PremiumOnly = false,
    })
    local v73 = v69:MakeTab({
        Name = '\u{73a9}\u{5bb6}',
        Icon = 'rbxassetid://2795572803',
        PremiumOnly = false,
    })
    local v74 = v69:MakeTab({
        Name = '\u{89c6}\u{89c9}',
        Icon = '',
        PremiumOnly = false,
    })
    local v75 = v69:MakeTab({
        Name = '\u{7269}\u{54c1}',
        Icon = 'rbxassetid://129483530478597',
        PremiumOnly = false,
    })
    local v76 = v69:MakeTab({
        Name = '\u{623f}\u{95f4}',
        Icon = 'rbxassetid://11558483282',
        PremiumOnly = false,
    })
    local v77 = v69:MakeTab({
        Name = '\u{6076}\u{641e}',
        Icon = 'rbxassetid://7733917120',
        PremiumOnly = false,
    })

    local function u79(p78)
        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('AskSpiritBoxFromUI'):FireServer(p78)
    end
    local function u81()
        local _Ghost = workspace:WaitForChild('Ghost')

        return {
            age = tostring(_Ghost:GetAttribute('Age')),
            favroom = _Ghost:GetAttribute('FavoriteRoom'),
            crntroom = _Ghost:GetAttribute('CurrentRoom'),
            gender = _Ghost:GetAttribute('Gender'),
            mdlName = _Ghost:GetAttribute('VisualModel'),
        }
    end

    function roundToDecimal(p82, p83)
        local v84 = 10 ^ p83

        return math.floor(p82 * v84 + 0.5) / v84
    end

    workspace:WaitForChild('Ghost'):GetAttributeChangedSignal('LaserVisible'):Connect(function()
        if workspace:WaitForChild('Ghost'):GetAttribute('LaserVisible') == true and (workspace:WaitForChild('Ghost'):GetAttribute('Transparency') and workspace:WaitForChild('Ghost'):GetAttribute('Transparency') < 1) then
            u71 = true
        end
    end)
    workspace:WaitForChild('Ghost'):GetAttributeChangedSignal('Transparency'):Connect(function()
        if workspace:WaitForChild('Ghost'):GetAttribute('Transparency') < 1 and (workspace:WaitForChild('Ghost'):GetAttribute('LaserVisible') and workspace:WaitForChild('Ghost'):GetAttribute('LaserVisible') == true) then
            u71 = true
        end
    end)
    v72:AddToggle({
        Name = '\u{663e}\u{793a}\u{9b3c}\u{9b42}',
        Default = false,
        Callback = function(p85)
            u70.SeeGhost = p85

            if p85 == true then
                while u70.SeeGhost == true do
                    task.wait()

                    if u70.SeeGhost ~= true then
                        if workspace:WaitForChild('Ghost'):GetAttribute('VisualModel') ~= 'Biter' or game.Players.LocalPlayer:GetAttribute('TrypophobiaSafe') ~= true then
                            local v86, v87, v88 = pairs(workspace:WaitForChild('Ghost').VisibleParts:GetDescendants())

                            while true do
                                local v89

                                v88, v89 = v86(v87, v88)

                                if v88 == nil then
                                    break
                                end
                                if v89:IsA('BasePart') then
                                    v89.Transparency = workspace:WaitForChild('Ghost'):GetAttribute('Transparency')
                                elseif v89:IsA('ParticleEmitter') or v89:IsA('Light') then
                                    v89.Enabled = workspace:WaitForChild('Ghost'):GetAttribute('Transparency') < 1
                                end
                            end
                        else
                            workspace:WaitForChild('Ghost'):WaitForChild('HumanoidRootPart'):WaitForChild('Cat'):WaitForChild('ImageLabel').ImageTransparency = workspace:WaitForChild('Ghost'):GetAttribute('Transparency')
                        end
                    elseif workspace:WaitForChild('Ghost'):GetAttribute('VisualModel') ~= 'Biter' or game.Players.LocalPlayer:GetAttribute('TrypophobiaSafe') ~= true then
                        if workspace:WaitForChild('Ghost'):GetAttribute('Transparency') then
                            if workspace:WaitForChild('Ghost'):GetAttribute('Transparency') > 0.25 then
                                local v90, v91, v92 = pairs(workspace:WaitForChild('Ghost').VisibleParts:GetDescendants())

                                while true do
                                    local v93

                                    v92, v93 = v90(v91, v92)

                                    if v92 == nil then
                                        break
                                    end
                                    if v93:IsA('BasePart') then
                                        v93.Transparency = 0.25
                                    elseif v93:IsA('ParticleEmitter') or v93:IsA('Light') then
                                        v93.Enabled = true
                                    end
                                end
                            else
                                local v94, v95, v96 = pairs(workspace:WaitForChild('Ghost').VisibleParts:GetDescendants())

                                while true do
                                    local v97

                                    v96, v97 = v94(v95, v96)

                                    if v96 == nil then
                                        break
                                    end
                                    if v97:IsA('BasePart') then
                                        v97.Transparency = workspace:WaitForChild('Ghost'):GetAttribute('Transparency')
                                    elseif v97:IsA('ParticleEmitter') or v97:IsA('Light') then
                                        v97.Enabled = true
                                    end
                                end
                            end
                        else
                            local v98, v99, v100 = pairs(workspace:WaitForChild('Ghost').VisibleParts:GetDescendants())

                            while true do
                                local v101

                                v100, v101 = v98(v99, v100)

                                if v100 == nil then
                                    break
                                end
                                if v101:IsA('BasePart') then
                                    v101.Transparency = 0.25
                                elseif v101:IsA('ParticleEmitter') or v101:IsA('Light') then
                                    v101.Enabled = true
                                end
                            end
                        end
                    else
                        workspace:WaitForChild('Ghost'):WaitForChild('HumanoidRootPart'):WaitForChild('Cat'):WaitForChild('ImageLabel').ImageTransparency = 0.25
                    end
                end
            else
                local v102, v103, v104 = pairs(workspace:WaitForChild('Ghost').VisibleParts:GetDescendants())

                while true do
                    local v105

                    v104, v105 = v102(v103, v104)

                    if v104 == nil then
                        break
                    end
                    if v105:IsA('BasePart') then
                        v105.Transparency = 1
                    elseif v105:IsA('ParticleEmitter') or v105:IsA('Light') then
                        v105.Enabled = false
                    end
                end
            end
        end,
    })
    v72:AddToggle({
        Name = '\u{663e}\u{793a}\u{9b3c}\u{9b42}\u{624b}\u{5370}',
        Default = false,
        Callback = function(p106)
            if u70.prints then
                u70.prints:Disconnect()

                u70.prints = nil
            end
            if p106 == true then
                local v107, v108, v109 = pairs(workspace.Handprints:GetChildren())

                while true do
                    local v110

                    v109, v110 = v107(v108, v109)

                    if v109 == nil then
                        break
                    end

                    v110:FindFirstChildOfClass('Decal').Transparency = 0
                end

                u70.prints = workspace.Handprints.ChildAdded:Connect(function(p111)
                    p111:FindFirstChildOfClass('Decal').Transparency = 0
                end)
            else
                if u70.prints then
                    u70.prints:Disconnect()

                    u70.prints = nil
                end

                local v112, v113, v114 = pairs(workspace.Handprints:GetChildren())

                while true do
                    local v115

                    v114, v115 = v112(v113, v114)

                    if v114 == nil then
                        break
                    end

                    v115:FindFirstChildOfClass('Decal').Transparency = 1
                end
            end
        end,
    })
    v72:AddButton({
        Name = '\u{83b7}\u{53d6}\u{9b3c}\u{9b42}\u{4fe1}\u{606f}',
        Callback = function()
            local v116 = u81()

            if u70.sayInchat ~= false then
                u79('\u{9b3c}\u{9b42}\u{662f}\u{4e00}\u{4e2a}' .. string.lower(v116.gender) .. ', \u{5e74}\u{9f84} ' .. v116.age .. ' \u{5b83}\u{6700}\u{559c}\u{6b22}\u{7684}\u{623f}\u{95f4}\u{662f} ' .. string.lower(v116.favroom))
            else
                u67:MakeNotification({
                    Name = '\u{9b3c}\u{9b42}\u{4fe1}\u{606f}',
                    Content = v116.gender .. ' | \u{5e74}\u{9f84} ' .. v116.age .. '\n\u{9b3c}\u{9b42}\u{623f}\u{95f4} | ' .. v116.favroom,
                    Image = 'rbxassetid://7733658504',
                    Time = 5,
                })
            end
        end,
    })
    v72:AddButton({
        Name = '\u{83b7}\u{53d6}\u{9b3c}\u{9b42}\u{5f53}\u{524d}\u{623f}\u{95f4}',
        Callback = function()
            local v117 = u81()

            if u70.sayInchat ~= false then
                u79('\u{9b3c}\u{9b42}\u{5728}' .. string.lower(v117.crntroom))
            else
                u67:MakeNotification({
                    Name = '\u{9b3c}\u{9b42}\u{4fe1}\u{606f}',
                    Content = v117.crntroom,
                    Image = 'rbxassetid://7733658504',
                    Time = 5,
                })
            end
        end,
    })
    v72:AddToggle({
        Name = '\u{5728}\u{804a}\u{5929}\u{4e2d}\u{663e}\u{793a}\u{9b3c}\u{9b42}\u{4fe1}\u{606f}',
        Default = false,
        Callback = function(p118)
            u70.sayInchat = p118
        end,
    })
    v72:AddSlider({
        Name = '\u{9b3c}\u{9b42}\u{63a5}\u{8fd1}\u{901a}\u{77e5}(\u{8ddd}\u{79bb})',
        Min = 5,
        Max = 25,
        Default = 15,
        Increment = 1,
        ValueName = '\u{8ddd}\u{79bb}',
        Callback = function(p119)
            u70.ghostSeePlayerDistance = p119
        end,
    })
    v72:AddToggle({
        Name = '\u{9b3c}\u{9b42}\u{63a5}\u{8fd1}\u{901a}\u{77e5}(\u{4ec5}\u{5728}\u{72e9}\u{730e}\u{65f6}\u{6709}\u{6548})',
        Default = false,
        Callback = function(p120)
            u70.ghostSeePlayerEnabled = p120

            if p120 == true then
                while u70.ghostSeePlayerEnabled do
                    task.wait(1)
                    task.spawn(function()
                        local _Magnitude = (workspace:WaitForChild('Ghost'):WaitForChild('HumanoidRootPart').Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude

                        if _Magnitude <= u70.ghostSeePlayerDistance and 5 <= _Magnitude and workspace:WaitForChild('Ghost'):GetAttribute('Hunting') then
                            if workspace:WaitForChild('Ghost'):GetAttribute('Hunting') == false then
                                return
                            end

                            u67:MakeNotification({
                                Name = '\u{9b3c}\u{9b42}\u{8b66}\u{544a}',
                                Content = '\u{9b3c}\u{9b42}\u{8ddd}\u{79bb}\u{4f60}' .. tostring(math.floor(_Magnitude)) .. '\u{5355}\u{4f4d}',
                                Image = 'rbxassetid://7733658504',
                                Time = 3.5,
                            })
                        end
                    end)
                end
            end
        end,
    })
    v72:AddToggle({
        Name = '\u{9b3c}\u{9b42}\u{72e9}\u{730e}\u{4e8b}\u{4ef6}\u{901a}\u{77e5}',
        Default = false,
        Callback = function(p122)
            if p122 == true then
                u70.warningHunt = workspace:WaitForChild('Ghost'):GetAttributeChangedSignal('Hunting'):Connect(function()
                    if workspace:WaitForChild('Ghost'):GetAttribute('Hunting') ~= true then
                        u67:MakeNotification({
                            Name = '\u{72e9}\u{730e}\u{8b66}\u{544a}',
                            Content = '\u{9b3c}\u{9b42}\u{7ed3}\u{675f}\u{72e9}\u{730e}!',
                            Image = 'rbxassetid://7733658504',
                            Time = 5,
                        })
                    else
                        u67:MakeNotification({
                            Name = '\u{72e9}\u{730e}\u{8b66}\u{544a}',
                            Content = '\u{9b3c}\u{9b42}\u{5f00}\u{59cb}\u{72e9}\u{730e}!',
                            Image = 'rbxassetid://7733658504',
                            Time = 5,
                        })
                    end
                end)
            elseif u70.warningHunt then
                u70.warningHunt:Disconnect()
            end
        end,
    })

    local function u130()
        local v123 = workspace.SaltPiles:GetChildren()
        local v124, v125, v126 = pairs(v123)
        local v127 = {}
        local v128 = {}

        while true do
            local v129

            v126, v129 = v124(v125, v126)

            if v126 == nil then
                break
            end
            if v129.Name ~= 'SaltLine' then
                if v129.Name == 'DisturbedSaltLine' then
                    table.insert(v127, v129)
                end
            else
                table.insert(v128, v129)
            end
        end

        return {
            NormalPiles = v128,
            DisturbedPiles = v127,
        }
    end

    v72:AddButton({
        Name = '\u{89e6}\u{53d1}\u{6240}\u{6709}\u{76d0}\u{5806}',
        Callback = function()
            local v131 = u130()

            if #v131.NormalPiles <= 0 then
                u67:MakeNotification({
                    Name = '\u{76d0}\u{5806}\u{89e6}\u{53d1}',
                    Content = '\u{6ca1}\u{6709}\u{76d0}\u{5806}!',
                    Image = 'rbxassetid://7733658504',
                    Time = 3.5,
                })
            else
                local v132, v133, v134 = pairs(v131.NormalPiles)

                while true do
                    local u135

                    v134, u135 = v132(v133, v134)

                    if v134 == nil then
                        break
                    end

                    task.spawn(function()
                        local v136 = u135

                        firetouchinterest(workspace.Ghost.Torso, v136:WaitForChild('GhostTracker'), 0)

                        local v137 = u135

                        firetouchinterest(workspace.Ghost.Torso, v137:WaitForChild('GhostTracker'), 1)
                    end)
                end
            end
        end,
    })
    v72:AddLabel('\u{9b3c}\u{9b42}\u{68c0}\u{67e5}')
    v72:AddButton({
        Name = '\u{68c0}\u{67e5}\u{662f}\u{5426}\u{4e3a}\u{65e0}\u{5934}\u{9a91}\u{58eb}',
        Callback = function()
            local _Ghost2 = workspace:WaitForChild('Ghost')

            if _Ghost2:GetAttribute('Headless') then
                if _Ghost2:GetAttribute('Headless') ~= true then
                    u67:MakeNotification({
                        Name = '\u{65e0}\u{5934}\u{9a91}\u{58eb}\u{68c0}\u{67e5}',
                        Content = '\u{9b3c}\u{9b42}\u{4e0d}\u{662f}\u{65e0}\u{5934}\u{9a91}\u{58eb}',
                        Image = 'rbxassetid://7733658504',
                        Time = 3.5,
                    })
                else
                    u67:MakeNotification({
                        Name = '\u{65e0}\u{5934}\u{9a91}\u{58eb}\u{68c0}\u{67e5}',
                        Content = '\u{9b3c}\u{9b42}\u{662f}\u{65e0}\u{5934}\u{9a91}\u{58eb}!',
                        Image = 'rbxassetid://7733658504',
                        Time = 3.5,
                    })
                end
            else
                u67:MakeNotification({
                    Name = '\u{65e0}\u{5934}\u{9a91}\u{58eb}\u{68c0}\u{67e5}',
                    Content = '\u{9b3c}\u{9b42}\u{4e0d}\u{662f}\u{65e0}\u{5934}\u{9a91}\u{58eb}',
                    Image = 'rbxassetid://7733658504',
                    Time = 3.5,
                })
            end
        end,
    })
    v72:AddButton({
        Name = '\u{68c0}\u{67e5}\u{9b3c}\u{9b42}\u{7403}\u{4f53}',
        Callback = function()
            if workspace:FindFirstChild('GhostOrb') then
                u67:MakeNotification({
                    Name = '\u{9b3c}\u{9b42}\u{7403}\u{4f53}\u{68c0}\u{67e5}',
                    Content = '\u{6709}\u{9b3c}\u{9b42}\u{7403}\u{4f53}',
                    Image = 'rbxassetid://7733658504',
                    Time = 3.5,
                })
            else
                u67:MakeNotification({
                    Name = '\u{9b3c}\u{9b42}\u{7403}\u{4f53}\u{68c0}\u{67e5}',
                    Content = '\u{6ca1}\u{6709}\u{9b3c}\u{9b42}\u{7403}\u{4f53}',
                    Image = 'rbxassetid://7733658504',
                    Time = 3.5,
                })
            end
        end,
    })
    v72:AddButton({
        Name = '\u{68c0}\u{67e5}\u{624b}\u{5370}',
        Callback = function()
            if #workspace.Handprints:GetChildren() <= 0 then
                u67:MakeNotification({
                    Name = '\u{624b}\u{5370}\u{68c0}\u{67e5}',
                    Content = '\u{6ca1}\u{6709}\u{624b}\u{5370}',
                    Image = 'rbxassetid://7733658504',
                    Time = 3.5,
                })
            else
                u67:MakeNotification({
                    Name = '\u{624b}\u{5370}\u{68c0}\u{67e5}',
                    Content = '\u{6709}\u{624b}\u{5370}',
                    Image = 'rbxassetid://7733658504',
                    Time = 3.5,
                })
            end
        end,
    })
    v72:AddButton({
        Name = '\u{68c0}\u{67e5}\u{6fc0}\u{5149}\u{53ef}\u{89c1}\u{6027}',
        Callback = function()
            if u71 then
                u67:MakeNotification({
                    Name = '\u{6fc0}\u{5149}\u{53ef}\u{89c1}\u{6027}\u{68c0}\u{67e5}',
                    Content = '\u{9b3c}\u{9b42}\u{5bf9}\u{6fc0}\u{5149}\u{53ef}\u{89c1}!',
                    Image = 'rbxassetid://7733658504',
                    Time = 3.5,
                })
            else
                u67:MakeNotification({
                    Name = '\u{6fc0}\u{5149}\u{53ef}\u{89c1}\u{6027}\u{68c0}\u{67e5}',
                    Content = '\u{9b3c}\u{9b42}\u{5bf9}\u{6fc0}\u{5149}\u{4e0d}\u{53ef}\u{89c1}\n\u{8fd9}\u{53ef}\u{80fd}\u{662f}\u{9519}\u{8bef}\u{ff0c}\u{8bf7}\u{786e}\u{4fdd}\u{5c06}\u{6fc0}\u{5149}\u{6295}\u{5f71}\u{4eea}\u{653e}\u{5728}\u{9b3c}\u{9b42}\u{559c}\u{6b22}\u{7684}\u{623f}\u{95f4}',
                    Image = 'rbxassetid://7733658504',
                    Time = 7.5,
                })
            end
        end,
    })

    local u139 = false
    local u140 = false
    local u141 = false

    v72:AddButton({
        Name = '\u{68c0}\u{67e5}\u{662f}\u{5426}\u{4e3a}\u{5e7d}\u{7075}(\u{4f1a}\u{89e6}\u{53d1}\u{6240}\u{6709}\u{76d0}\u{7ebf})',
        Callback = function()
            if u141 ~= true then
                u141 = true

                local v142 = u130()

                if u139 ~= false then
                    if u140 then
                        u67:MakeNotification({
                            Name = '\u{5e7d}\u{7075}\u{68c0}\u{67e5}',
                            Content = '\u{68c0}\u{6d4b}\u{5230}\u{5e7d}\u{7075}!',
                            Image = 'rbxassetid://7733658504',
                            Time = 3.5,
                        })

                        u141 = false
                    else
                        u67:MakeNotification({
                            Name = '\u{5e7d}\u{7075}\u{68c0}\u{67e5}',
                            Content = '\u{4e0d}\u{662f}\u{5e7d}\u{7075}!',
                            Image = 'rbxassetid://7733658504',
                            Time = 3.5,
                        })

                        u141 = false
                    end
                elseif #v142.DisturbedPiles > 0 then
                    u67:MakeNotification({
                        Name = '\u{5e7d}\u{7075}\u{68c0}\u{67e5}',
                        Content = '\u{4e0d}\u{662f}\u{5e7d}\u{7075}!',
                        Image = 'rbxassetid://7733658504',
                        Time = 3.5,
                    })

                    u141 = false
                elseif #v142.NormalPiles <= 0 then
                    u67:MakeNotification({
                        Name = '\u{5e7d}\u{7075}\u{68c0}\u{67e5}',
                        Content = '\u{8bf7}\u{653e}\u{7f6e}\u{76d0}\u{7ebf}!',
                        Image = 'rbxassetid://7733658504',
                        Time = 3.5,
                    })

                    u141 = false
                else
                    u67:MakeNotification({
                        Name = '\u{5e7d}\u{7075}\u{68c0}\u{67e5}',
                        Content = '\u{6b63}\u{5728}\u{68c0}\u{67e5}\u{5e7d}\u{7075}..',
                        Image = 'rbxassetid://7733658504',
                        Time = 3.5,
                    })

                    local u143 = nil

                    u143 = workspace.SaltPiles.ChildAdded:Connect(function(p144)
                        if p144.Name == 'DisturbedSaltLine' then
                            u139 = true

                            u143:Disconnect()

                            u143 = nil

                            u67:MakeNotification({
                                Name = '\u{5e7d}\u{7075}\u{68c0}\u{67e5}',
                                Content = '\u{4e0d}\u{662f}\u{5e7d}\u{7075}!',
                                Image = 'rbxassetid://7733658504',
                                Time = 3.5,
                            })

                            u141 = false
                        end
                    end)

                    local v145, v146, v147 = pairs(v142.NormalPiles)
                    local u148 = u143

                    while true do
                        local u149

                        v147, u149 = v145(v146, v147)

                        if v147 == nil then
                            break
                        end

                        task.spawn(function()
                            local v150 = u149

                            firetouchinterest(workspace.Ghost.Torso, v150:WaitForChild('GhostTracker'), 0)

                            local v151 = u149

                            firetouchinterest(workspace.Ghost.Torso, v151:WaitForChild('GhostTracker'), 1)
                        end)
                    end

                    task.delay(2.5, function()
                        if u148 then
                            u148:Disconnect()

                            u148 = nil

                            if u139 ~= true then
                                u67:MakeNotification({
                                    Name = '\u{5e7d}\u{7075}\u{68c0}\u{67e5}',
                                    Content = '\u{68c0}\u{6d4b}\u{5230}\u{5e7d}\u{7075}!',
                                    Image = 'rbxassetid://7733658504',
                                    Time = 3.5,
                                })

                                u140 = true
                                u141 = false
                            else
                                u67:MakeNotification({
                                    Name = '\u{5e7d}\u{7075}\u{68c0}\u{67e5}',
                                    Content = '\u{4e0d}\u{662f}\u{5e7d}\u{7075}!',
                                    Image = 'rbxassetid://7733658504',
                                    Time = 3.5,
                                })

                                u141 = false
                            end
                        end
                    end)
                end
            end
        end,
    })
    v73:AddToggle({
        Name = '\u{901a}\u{77e5}\u{804a}\u{5929}\u{6d88}\u{606f}',
        Default = false,
        Callback = function(p152)
            if p152 == false then
                local v153, v154, v155 = pairs(u70.playerChatted)

                while true do
                    local v156

                    v155, v156 = v153(v154, v155)

                    if v155 == nil then
                        break
                    end

                    v156:Disconnect()
                end
            else
                local v157, v158, v159 = pairs(game.Players:GetChildren())

                while true do
                    local u160

                    v159, u160 = v157(v158, v159)

                    if v159 == nil then
                        break
                    end

                    task.spawn(function()
                        if u160 ~= game.Players.LocalPlayer then
                            u70.playerChatted[u160.Name] = u160.Chatted:Connect(function(p161)
                                task.spawn(function()
                                    local _Name = u160.Name

                                    if workspace:WaitForChild('Ragdolls'):FindFirstChild(u160.Name) then
                                        _Name = _Name .. ' (\u{6b7b}\u{4ea1})'

                                        if u70.seechats == 'alive' then
                                            return
                                        end
                                    elseif u70.seechats == 'dead' then
                                        return
                                    end

                                    u67:MakeNotification({
                                        Name = _Name .. ' \u{8bf4}:',
                                        Content = p161,
                                        Image = 'rbxassetid://124871982298256',
                                        Time = 10,
                                    })

                                    if u70.sayInchat2 == true then
                                        u79(_Name .. ' \u{8bf4}: ' .. p161)
                                    end
                                end)
                            end)
                        end
                    end)
                end
            end
        end,
    })
    v73:AddDropdown({
        Name = '\u{8981}\u{901a}\u{77e5}\u{7684}\u{6d88}\u{606f}',
        Default = 'all',
        Options = {
            'all',
            'alive',
            'dead',
        },
        Callback = function(p163)
            u70.seechats = p163
        end,
    })
    v73:AddToggle({
        Name = '\u{5728}\u{804a}\u{5929}\u{4e2d}\u{901a}\u{77e5}\u{6d88}\u{606f}',
        Default = false,
        Callback = function(p164)
            u70.sayInchat2 = p164
        end,
    })
    v75:AddButton({
        Name = '\u{4f7f}\u{7528}\u{6fc0}\u{5149}\u{626b}\u{63cf}\u{4eea}',
        Callback = function()
            u66()
        end,
    })
    v75:AddButton({
        Name = '\u{901a}\u{77e5}\u{6240}\u{6709}\u{7a00}\u{6709}\u{7269}\u{54c1}',
        Callback = function()
            local v165, v166, v167 = pairs(workspace:WaitForChild('Items'):GetChildren())
            local v168 = false

            while true do
                local v169

                v167, v169 = v165(v166, v167)

                if v167 == nil then
                    break
                end
                if v169:GetAttribute('ItemName') then
                    local _ItemName = v169:GetAttribute('ItemName')
                    local v171 = (not v169:GetAttribute('Uninteractable') or v169:GetAttribute('Uninteractable') ~= true) and true or false

                    if v169:GetAttribute('Broken') and v169:GetAttribute('Broken') == true then
                        v171 = false
                    end
                    if v171 then
                        if _ItemName == 'Energy Drink' or (_ItemName == 'Music Box' or (_ItemName == 'Umbra Board' or _ItemName == 'Energy Watch')) then
                            u67:MakeNotification({
                                Name = '\u{7a00}\u{6709}\u{7269}\u{54c1}\u{8b66}\u{544a}',
                                Content = '\u{53d1}\u{73b0}\u{7a00}\u{6709}\u{7269}\u{54c1} ' .. _ItemName,
                                Image = 'rbxassetid://7733658504',
                                Time = 3.5,
                            })

                            local _Highlight = Instance.new('Highlight')

                            _Highlight.Parent = v169
                            _Highlight.FillColor = Color3.fromRGB(37, 161, 255)

                            game:GetService('Debris'):AddItem(_Highlight, 5)

                            v168 = true
                        elseif tonumber(v169.Name) >= 100 then
                            u67:MakeNotification({
                                Name = '\u{7a00}\u{6709}\u{7269}\u{54c1}\u{8b66}\u{544a}',
                                Content = '\u{53d1}\u{73b0}\u{7a00}\u{6709}\u{7269}\u{54c1} ' .. _ItemName,
                                Image = 'rbxassetid://7733658504',
                                Time = 3.5,
                            })

                            local _Highlight2 = Instance.new('Highlight')

                            _Highlight2.Parent = v169
                            _Highlight2.FillColor = Color3.fromRGB(37, 161, 255)

                            game:GetService('Debris'):AddItem(_Highlight2, 5)

                            v168 = true
                        end
                    end
                end
            end

            if not v168 then
                u67:MakeNotification({
                    Name = '\u{7a00}\u{6709}\u{7269}\u{54c1}\u{8b66}\u{544a}',
                    Content = '\u{672a}\u{627e}\u{5230}\u{7a00}\u{6709}\u{7269}\u{54c1}',
                    Image = 'rbxassetid://7733658504',
                    Time = 3.5,
                })
            end
        end,
    })
    v75:AddButton({
        Name = '\u{5207}\u{6362}\u{4fdd}\u{9669}\u{4e1d}\u{76d2}',
        Callback = function()
            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('ToggleFuseBox'):FireServer()
        end,
    })
    v75:AddButton({
        Name = '\u{83b7}\u{53d6}\u{80be}\u{4e0a}\u{817a}\u{7d20}\u{63d0}\u{5347}',
        Callback = function()
            game.Players.LocalPlayer:SetAttribute('AdrenalineBoost', true)
        end,
    })
    v75:AddButton({
        Name = '\u{4fee}\u{590d}\u{76f8}\u{673a}\u{76d1}\u{89c6}\u{5668}',
        Callback = function()
            workspace:SetAttribute('Weather', 'Clear')
        end,
    })
    v75:AddButton({
        Name = '\u{4fee}\u{590d}\u{80fd}\u{91cf}\u{76d1}\u{89c6}\u{5668}',
        Callback = function()
            workspace:FindFirstChild('EnergyMonitorFeed', true):SetAttribute('Broken', false)
        end,
    })
    v75:AddLabel('\u{7075}\u{76d2}')
    v75:AddDropdown({
        Name = '\u{7075}\u{76d2}\u{95ee}\u{9898}',
        Default = '\u{4f60}\u{5728}\u{54ea}\u{91cc}?',
        Options = {
            '\u{4f60}\u{5728}\u{54ea}\u{91cc}?',
            '\u{4f60}\u{5728}\u{9644}\u{8fd1}\u{5417}?',
            '\u{4f60}\u{79bb}\u{5f97}\u{8fdc}\u{5417}?',
            '\u{4f60}\u{548c}\u{6211}\u{540c}\u{5904}\u{4e00}\u{5ba4}\u{5417}?',
            '\u{8fd9}\u{91cc}\u{6709}\u{9b3c}\u{5417}?',
            '\u{4f60}\u{60f3}\u{8981}\u{4ec0}\u{4e48}?',
            '\u{4f60}\u{4e3a}\u{4ec0}\u{4e48}\u{5728}\u{8fd9}\u{91cc}?',
            '\u{4f60}\u{7684}\u{76ee}\u{7684}\u{662f}\u{4ec0}\u{4e48}?',
            '\u{4f60}\u{60f3}\u{8ba9}\u{6211}\u{4eec}\u{79bb}\u{5f00}\u{5417}?',
            '\u{4f60}\u{4ec0}\u{4e48}\u{65f6}\u{5019}\u{53bb}\u{4e16}\u{7684}?',
            '\u{4f60}\u{6b7b}\u{4e86}\u{591a}\u{4e45}\u{4e86}?',
            '\u{4f60}\u{4ec0}\u{4e48}\u{65f6}\u{5019}\u{7a7f}\u{8d8a}\u{7684}?',
        },
        Callback = function(p174)
            u70.question = p174
        end,
    })
    v75:AddButton({
        Name = '\u{7075}\u{76d2}\u{63d0}\u{95ee}',
        Callback = function()
            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('AskSpiritBoxFromUI'):FireServer(u70.question)
        end,
    })
    v75:AddButton({
        Name = '\u{7075}\u{76d2}\u{968f}\u{673a}\u{63d0}\u{95ee}',
        Callback = function()
            local v175 = {
                '\u{4f60}\u{5728}\u{54ea}\u{91cc}?',
                '\u{4f60}\u{5728}\u{9644}\u{8fd1}\u{5417}?',
                '\u{4f60}\u{79bb}\u{5f97}\u{8fdc}\u{5417}?',
                '\u{4f60}\u{548c}\u{6211}\u{540c}\u{5904}\u{4e00}\u{5ba4}\u{5417}?',
                '\u{8fd9}\u{91cc}\u{6709}\u{9b3c}\u{5417}?',
                '\u{4f60}\u{60f3}\u{8981}\u{4ec0}\u{4e48}?',
                '\u{4f60}\u{4e3a}\u{4ec0}\u{4e48}\u{5728}\u{8fd9}\u{91cc}?',
                '\u{4f60}\u{7684}\u{76ee}\u{7684}\u{662f}\u{4ec0}\u{4e48}?',
                '\u{4f60}\u{60f3}\u{8ba9}\u{6211}\u{4eec}\u{79bb}\u{5f00}\u{5417}?',
                '\u{4f60}\u{4ec0}\u{4e48}\u{65f6}\u{5019}\u{53bb}\u{4e16}\u{7684}?',
                '\u{4f60}\u{6b7b}\u{4e86}\u{591a}\u{4e45}\u{4e86}?',
                '\u{4f60}\u{4ec0}\u{4e48}\u{65f6}\u{5019}\u{7a7f}\u{8d8a}\u{7684}?',
            }

            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('AskSpiritBoxFromUI'):FireServer(v175[math.random(1, #v175)])
        end,
    })

    local u176 = false

    v77:AddToggle({
        Name = '\u{5237}\u{95e8}(\u{5361}\u{987f})',
        Default = false,
        Callback = function(p177)
            u176 = p177

            if u176 then
                while u176 do
                    task.wait()

                    local v178, v179, v180 = pairs(workspace.Doors:GetChildren())

                    while true do
                        local v181

                        v180, v181 = v178(v179, v180)

                        if v180 == nil then
                            break
                        end
                        if v181:GetAttribute('Locked') then
                            if v181:GetAttribute('Locked') == false then
                                game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('ClientChangeDoorState'):FireServer(v181:WaitForChild('Door'))
                            end
                        else
                            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('ClientChangeDoorState'):FireServer(v181:WaitForChild('Door'))
                        end
                    end
                end
            end
        end,
    })

    local u182 = false

    v77:AddToggle({
        Name = '\u{5237}\u{706f}(\u{5361}\u{987f})',
        Default = false,
        Callback = function(p183)
            u182 = p183

            if u182 then
                while u182 do
                    task.wait()

                    local v184, v185, v186 = pairs(workspace.Map.Rooms:GetChildren())

                    while true do
                        local v187

                        v186, v187 = v184(v185, v186)

                        if v186 == nil then
                            break
                        end
                        if v187:FindFirstChild('LightSwitch') then
                            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('UseLightSwitch'):FireServer(v187)
                        end
                    end
                end
            end
        end,
    })

    local u188 = false

    v77:AddButton({
        Name = '\u{8ba9}\u{6240}\u{6709}\u{7269}\u{54c1}\u{6d88}\u{5931}',
        Callback = function()
            if u188 == false then
                u188 = true

                while task.wait() do
                    local v189, v190, v191 = pairs(workspace.Items:GetChildren())

                    while true do
                        local v192

                        v191, v192 = v189(v190, v191)

                        if v191 == nil then
                            break
                        end
                        if v192.PrimaryPart then
                            local _BodyPosition = Instance.new('BodyPosition', v192.PrimaryPart)

                            _BodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                            _BodyPosition.Position = Vector3.new(1000000, 1000000, 1000000)
                        end
                    end

                    local v194, v195, v196 = pairs(game.Players:GetChildren())

                    while true do
                        local v197

                        v196, v197 = v194(v195, v196)

                        if v196 == nil then
                            break
                        end

                        local _ToolsHolder = v197:WaitForChild('ToolsHolder')
                        local v199, v200, v201 = pairs(_ToolsHolder:GetChildren())

                        while true do
                            local v202

                            v201, v202 = v199(v200, v201)

                            if v201 == nil then
                                break
                            end
                            if v202.PrimaryPart then
                                local _BodyPosition2 = Instance.new('BodyPosition', v202.PrimaryPart)

                                _BodyPosition2.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                                _BodyPosition2.Position = Vector3.new(1000000, 1000000, 1000000)
                            end
                        end
                    end
                end
            end
        end,
    })
    v76:AddButton({
        Name = '\u{83b7}\u{53d6}\u{5f53}\u{524d}\u{623f}\u{95f4}\u{6e29}\u{5ea6}',
        Callback = function()
            local _CurrentRoom = game.Players.LocalPlayer:GetAttribute('CurrentRoom')

            if workspace:WaitForChild('Map'):WaitForChild('Rooms'):FindFirstChild(_CurrentRoom) and workspace:WaitForChild('Map'):WaitForChild('Rooms'):WaitForChild(_CurrentRoom):GetAttribute('Temperature') then
                u67:MakeNotification({
                    Name = '\u{623f}\u{95f4}\u{6e29}\u{5ea6}\u{68c0}\u{67e5}',
                    Content = _CurrentRoom .. '\u{7684}\u{6e29}\u{5ea6}\u{662f} ' .. tostring(workspace:WaitForChild('Map'):WaitForChild('Rooms'):WaitForChild(_CurrentRoom):GetAttribute('Temperature')),
                    Image = 'rbxassetid://7733658504',
                    Time = 3.5,
                })
            end
        end,
    })

    local u205 = nil
    local u206 = false

    local function u208(p207)
        if u206 == false then
            u206 = true

            u67:MakeNotification({
                Name = '\u{623f}\u{95f4}\u{6e29}\u{5ea6}\u{68c0}\u{67e5}(\u{9b3c}\u{9b42})',
                Content = p207 .. '\u{7684}\u{6e29}\u{5ea6}\u{4f4e}\u{4e8e}0\u{b0}C!',
                Image = 'rbxassetid://7733658504',
                Time = 3.5,
            })
            task.wait(2.5)

            u206 = false
        end
    end

    v76:AddToggle({
        Name = '\u{901a}\u{77e5}\u{9b3c}\u{9b42}\u{623f}\u{95f4}\u{6e29}\u{5ea6}\u{4f4e}\u{4e8e}0\u{b0}C',
        Default = false,
        Callback = function(p209)
            if p209 == false then
                if u205 then
                    u205:Disconnect()

                    u205 = nil
                end
            else
                local _favroom = u81().favroom

                if workspace:WaitForChild('Map'):WaitForChild('Rooms'):WaitForChild(_favroom):GetAttribute('Temperature') <= 0 then
                    u208(_favroom)
                end

                u205 = workspace:WaitForChild('Map'):WaitForChild('Rooms'):WaitForChild(_favroom):GetAttributeChangedSignal('Temperature'):Connect(function()
                    if workspace:WaitForChild('Map'):WaitForChild('Rooms'):WaitForChild(_favroom):GetAttribute('Temperature') <= 0 then
                        u208(_favroom)
                    end
                end)
            end
        end,
    })
    v76:AddToggle({
        Name = '\u{7a7f}\u{95e8}\u{65e0}\u{78b0}\u{649e}',
        Default = false,
        Callback = function(p211)
            local v212, v213, v214 = pairs(workspace.Doors:GetChildren())

            while true do
                local u215

                v214, u215 = v212(v213, v214)

                if v214 == nil then
                    break
                end

                task.spawn(function()
                    local v216, v217, v218 = pairs(u215:WaitForChild('Door'):GetChildren())

                    while true do
                        local v219

                        v218, v219 = v216(v217, v218)

                        if v218 == nil then
                            break
                        end
                        if v219:IsA('BasePart') and v219.Name ~= 'GhostTracker' then
                            v219.CanCollide = not p211
                        end
                    end
                end)
            end
        end,
    })
    v74:AddToggle({
        Name = '\u{6700}\u{5927}\u{4eae}\u{5ea6}',
        Default = false,
        Callback = function(p220)
            if p220 == true then
                game.Lighting.Brightness = 2
                game.Lighting.ClockTime = 14
                game.Lighting.GlobalShadows = false
                game.Lighting.OutdoorAmbient = Color3.fromRGB(209, 209, 209)
            else
                game.Lighting.Brightness = 0
                game.Lighting.ClockTime = 0
                game.Lighting.GlobalShadows = true
                game.Lighting.OutdoorAmbient = Color3.fromRGB(0, 0, 0)
            end
        end,
    })
end
