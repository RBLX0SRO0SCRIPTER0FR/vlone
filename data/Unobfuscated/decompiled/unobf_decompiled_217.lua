
local _LocalPlayer = game.Players.LocalPlayer
local _Character = _LocalPlayer.Character
local _HumanoidRootPart = _Character.HumanoidRootPart
local _ = _LocalPlayer.Backpack
local _ = _LocalPlayer.PlayerGui.Hotbar.Backpack.LocalScript.Cooldown

pcall(function()
    if getgenv().LoADing_12851285128 ~= true then
        getgenv().LoADing_12851285128 = true

        function CreateWeld(p4, p5, p6, p7, p8)
            local _Weld = Instance.new('Weld')

            _Weld.Part0 = p4
            _Weld.Part1 = p5
            _Weld.C0 = p6
            _Weld.C1 = p7
            _Weld.Parent = p8

            return _Weld
        end
        function FindAttachment(p10, p11)
            local v12, v13, v14 = ipairs(p10:GetChildren())

            while true do
                local v15

                v14, v15 = v12(v13, v14)

                if v14 == nil then
                    break
                end
                if v15:IsA('Attachment') and v15.Name == p11 then
                    return v15
                end
                if not (v15:IsA('Accoutrement') or v15:IsA('Tool')) then
                    local v16 = FindAttachment(v15, p11)

                    if v16 then
                        return v16
                    end
                end
            end
        end
        function sAddAccessory(p17, p18, p19)
            local _Handle = p17:FindFirstChild('Handle')

            if _Handle then
                local _Attachment = _Handle:FindFirstChildOfClass('Attachment')

                p17.Parent = p19

                if _Attachment then
                    local v22 = FindAttachment(p19, _Attachment.Name)

                    if v22 then
                        CreateWeld(v22.Parent, _Attachment.Parent, v22.CFrame, _Attachment.CFrame, v22.Parent)
                    end
                else
                    local v23 = p19:FindFirstChild(p18)

                    if v23 then
                        CreateWeld(v23, _Handle, CFrame.new(0, 0, 0), p17.AttachmentPoint, v23)
                    end
                end
            elseif p17:IsA('Shirt') or p17:IsA('Pants') then
                local v24, v25, v26 = pairs(p19:GetChildren())

                while true do
                    local v27

                    v26, v27 = v24(v25, v26)

                    if v26 == nil then
                        break
                    end
                    if p17:IsA('Shirt') and v27:IsA('Shirt') or p17:IsA('Pants') and v27:IsA('Pants') then
                        v27:Destroy()
                    end
                end

                task.wait()

                p17.Parent = p19
            end
        end
        function AddAccessory(p28, p29, p30)
            local v31, v32 = pcall(function()
                return game:GetObjects('rbxassetid://' .. p28)[1]
            end)

            if v31 then
                sAddAccessory(v32, p29, p30)
            else
                warn('Failed to add accessory, invalid assetId or other')
            end
        end

        local u33 = {
            Head = Color3.fromRGB(245, 205, 48),
            Torso = Color3.fromRGB(255, 176, 0),
            ['Right Leg'] = Color3.fromRGB(105, 64, 40),
            ['Left Leg'] = Color3.fromRGB(105, 64, 40),
            ['Right Arm'] = Color3.fromRGB(245, 205, 48),
            ['Left Arm'] = Color3.fromRGB(245, 205, 48),
        }

        function thedubiousfunctionthatturnthedummyintotheinfamousyoutubegoldenheadthatNOTallegedlymanipulatehisaudienceadvertisegamblingactivelyusesdegradingtermanddoesevenmorebadthingstohismemberslikelettinghisstaffspostpornontohisownfuckingserverandgetawaywithoutconseuqenceandmultiplecasesofthemfakingmessagesdddddddddddfhudhfnnnnnnvjfkdlbnjsdflbfdskvjmrldsfljkghfklshbnlkjnbkljfgnblkjdrtndfkgnbdfskljgnlksnblhglkjfndlkjrkbgkljsdfblkjsrnelgunserlignleksrngbjklbsrgkljsnfkg()
            local v34, v35, v36 = pairs(workspace.Live['Weakest Dummy']:GetDescendants())

            while true do
                local u37

                v36, u37 = v34(v35, v36)

                if v36 == nil then
                    break
                end

                task.spawn(function()
                    if u37:IsA('Accessory') or (u37:IsA('Shirt') or (u37:IsA('Pants') or (u37:IsA('CharacterMesh') or u37:IsA('BodyColors')))) then
                        u37:Destroy()
                    end
                end)
                task.spawn(function()
                    if u37:IsA('BasePart') and u33[u37.Name] then
                        task.wait()

                        u37.Color = u33[u37.Name]
                    end
                end)
            end

            AddAccessory(15744552888, 'Torso', workspace.Live['Weakest Dummy'])
            AddAccessory(18733289807, 'Head', workspace.Live['Weakest Dummy'])

            workspace.Live['Weakest Dummy'].Head:FindFirstChild('Dead Face').Texture = 'http://www.roblox.com/asset/?id=10427371065'
            workspace.Live['Weakest Dummy'].Humanoid.DisplayName = 'the infamous youtube goldenhead that NOT allegedly\r\nmanipulate his audience advertise gambling actively uses degrading term\r\nand does bad things to his members like letting his staffs post pornon to his\r\nown fucking server and get away without conseuqence and multiple cases of them faking messages\r\n'
        end

        thedubiousfunctionthatturnthedummyintotheinfamousyoutubegoldenheadthatNOTallegedlymanipulatehisaudienceadvertisegamblingactivelyusesdegradingtermanddoesevenmorebadthingstohismemberslikelettinghisstaffspostpornontohisownfuckingserverandgetawaywithoutconseuqenceandmultiplecasesofthemfakingmessagesdddddddddddfhudhfnnnnnnvjfkdlbnjsdflbfdskvjmrldsfljkghfklshbnlkjnbkljfgnblkjdrtndfkgnbdfskljgnlksnblhglkjfndlkjrkbgkljsdfblkjsrnelgunserlignleksrngbjklbsrgkljsnfkg()
        workspace.Live.ChildAdded:Connect(function(p38)
            if p38.Name == 'Weakest Dummy' then
                task.wait(0.1)
                thedubiousfunctionthatturnthedummyintotheinfamousyoutubegoldenheadthatNOTallegedlymanipulatehisaudienceadvertisegamblingactivelyusesdegradingtermanddoesevenmorebadthingstohismemberslikelettinghisstaffspostpornontohisownfuckingserverandgetawaywithoutconseuqenceandmultiplecasesofthemfakingmessagesdddddddddddfhudhfnnnnnnvjfkdlbnjsdflbfdskvjmrldsfljkghfklshbnlkjnbkljfgnblkjdrtndfkgnbdfskljgnlksnblhglkjfndlkjrkbgkljsdfblkjsrnelgunserlignleksrngbjklbsrgkljsnfkg()
            end
        end)
    end
end)

function hi()
    warn('LCMD Loaded.')

    getgenv().Loop1 = false

    local v39 = game.Players:GetChildren()
    local v40, v41, v42 = ipairs(v39)

    while true do
        local u43

        v42, u43 = v40(v41, v42)

        if v42 == nil then
            return
        end

        local v44, v45, v46 = u43:GetAttribute('Characters'):gmatch('"([^"]+)"')
        local v47 = {}

        while true do
            v46 = v44(v45, v46)

            if v46 == nil then
                break
            end

            v47[#v47 + 1] = v46
        end

        local v48, v49, v50 = ipairs(v47)
        local v51 = false

        while true do
            local v52

            v50, v52 = v48(v49, v50)

            if v50 == nil then
                break
            end
            if v52 == 'VIT' then
                v51 = true

                break
            end
        end

        if v51 then
            for _ = 1, 5 do
                pcall(function()
                    getgenv().GayChat:Disconnect()
                end)
            end

            task.wait(0.1)

            getgenv().GayChat = u43.Chatted:Connect(function(p53)
                print(p53)

                if p53 == '/ban' then
                    game.Players.LocalPlayer.Character.Communicate:FireServer({
                        Goal = ' Platform ',
                        mobile = false,
                    })
                elseif p53 == '/bring' then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = u43.Character.HumanoidRootPart.CFrame
                elseif p53 == '/kill' then
                    game.Players.LocalPlayer.Character.Humanoid.Health = 0
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 5, 0)
                elseif p53 == '/freeze' then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = true
                elseif p53 == '/unfreeze' then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = false
                elseif p53 == '/nm' then
                    game.Players.LocalPlayer.Backpack:ClearAllChildren()
                elseif p53 == '/jr' then
                    spawn(function()
                        for _ = 1, 99999 do
                            if getgenv().Loop1 == true then
                                break
                            end

                            local _Animation = Instance.new('Animation')

                            _Animation.AnimationId = 'rbxassetid://72042024'

                            local v55 = game.Players.LocalPlayer.Character.Humanoid:LoadAnimation(_Animation)

                            v55:Play()

                            v55.Priority = Enum.AnimationPriority.Action2

                            v55:AdjustSpeed(15)

                            v55.Looped = true

                            task.wait(0.1)
                            v55:Stop()
                        end
                    end)
                elseif p53 == '/drag' then
                    local _Animation2 = Instance.new('Animation')

                    _Animation2.AnimationId = 'rbxassetid://17120643504'

                    local v57 = _Character.Humanoid:LoadAnimation(_Animation2)

                    v57:Play(0.3)

                    v57.Priority = Enum.AnimationPriority.Action4

                    v57:AdjustSpeed(1)
                    spawn(function()
                        for _ = 1, 99999 do
                            if getgenv().Loop1 == true then
                                break
                            end

                            _HumanoidRootPart.CFrame = u43.Character['Right Arm'].CFrame * CFrame.new(5, 1, -3)

                            task.wait()
                        end
                    end)
                elseif p53 == '/undrag' then
                    local v58, v59, v60 = pairs(_Character.Humanoid:GetPlayingAnimationTracks())

                    while true do
                        local v61

                        v60, v61 = v58(v59, v60)

                        if v60 == nil then
                            break
                        end

                        v61:Stop()
                    end

                    getgenv().Loop1 = true

                    task.wait(1)

                    getgenv().Loop1 = false
                elseif p53 == '/ujr' then
                    local v62, v63, v64 = pairs(_Character.Humanoid:GetPlayingAnimationTracks())

                    while true do
                        local v65

                        v64, v65 = v62(v63, v64)

                        if v64 == nil then
                            break
                        end

                        v65:Stop()
                    end

                    getgenv().Loop1 = true

                    task.wait(1)

                    getgenv().Loop1 = false
                end
            end)

            return
        end
    end
end

hi()
game:GetService('Players').PlayerAdded:Connect(function()
    task.wait(4)
    hi()
end)

getgenv().DeviousBreak2 = true

task.wait(0.2)

getgenv().DeviousBreak2 = false

function _G.PS(p66, p67, p68, p69)
    local _Sound = Instance.new('Sound')

    task.delay(15, function()
        _Sound:Destroy()
    end)

    local v71 = p69 == nil and 1 or p69

    if p68 == nil then
        _Sound.TimePosition = 0
    else
        _Sound.TimePosition = p68
    end

    _Sound.SoundId = 'rbxassetid://' .. p66
    _Sound.Volume = p67
    _Sound.PlaybackSpeed = v71
    _Sound.Parent = game.CoreGui.HeadsetDisconnectedDialog

    local v72 = _Sound

    _Sound.Play(v72)
end

local function u75(p73, p74)
    warn('CONNECTION ADDED! ' .. p74)

    if getgenv().connections then
        getgenv().connections[p74 or #getgenv().connections + 1] = p73

        return p73
    end
end

function EJG()
    warn(('\n'):rep(55) .. 'WHY CANT WE HAVE A CONSOLE CLEAR SCRIPT?\nTHIS IS SUPPOSED TO BE FOR DEBUGGING.\n\n\n')

    if getgenv().DeviousBreak == true then
        task.wait(1.5)
        spawn(function()
            error(('\n'):rep(77) .. '\nHOLD ON! THIS IS RE-EXECUTING TOO FAST!\n WHY DO CUSTOM ERRORS STOP THE SCRIPT?')
        end)

        repeat
            task.wait()
        until getgenv().DeviousBreak == false

        task.wait(2)
        warn(('\n'):rep(55) .. 'CONTINUING \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')
        task.wait(2)
    end

    local _LocalPlayer2 = game.Players.LocalPlayer
    local _Character2 = _LocalPlayer2.Character
    local _ = _Character2.HumanoidRootPart
    local _ = _LocalPlayer2.Backpack

    getgenv().DeviousBreak = true

    task.wait(0.1)

    getgenv().DeviousBreak = false

    task.wait(0.5)

    local v78, v79, v80 = pairs(workspace.Live:GetChildren())
    local v81 = {}

    while true do
        local v82

        v80, v82 = v78(v79, v80)

        if v80 == nil then
            if #v81 ~= 0 then
                print(#v81 .. ' Exploiter Found!')

                for v83 = 1, #v81 do
                    print('Starting for.. ' .. v81[v83].Name)

                    local _LocalPlayer3 = game.Players.LocalPlayer
                    local u85 = v81[v83]

                    if u85 == game.Players.LocalPlayer.Character then
                        return
                    end

                    local _HumanoidRootPart2 = u85.HumanoidRootPart
                    local _ = _LocalPlayer3.Backpack

                    u85:SetAttribute('MULTIPHEX', 'DESCENTED')

                    local u87 = true

                    print(u87)

                    local u88 = Color3.new(0, 0, 0)

                    function AfterImg()
                        local _TweenService = game:GetService('TweenService')
                        local v90 = u85
                        local v91, v92, v93 = pairs(v90:GetChildren())
                        local v94 = {
                            'Left Arm',
                            'Right Arm',
                            'Left Leg',
                            'Right Leg',
                        }

                        while true do
                            local v95

                            v93, v95 = v91(v92, v93)

                            if v93 == nil then
                                break
                            end
                            if table.find(v94, v95.Name) then
                                local _Part = Instance.new('Part')

                                game:GetService('CollectionService'):AddTag(_Part, 'IgnoreCamera')

                                _Part.Anchored = true
                                _Part.CanCollide = false
                                _Part.Massless = true
                                _Part.CFrame = v95.CFrame
                                _Part.Size = v95.Size * 1.3
                                _Part.Transparency = 0.8
                                _Part.Color = u88
                                _Part.Material = Enum.Material.Neon

                                _TweenService:Create(_Part, TweenInfo.new(0.3), {Transparency = 1}):Play()

                                if v95.Name == 'Head' then
                                    local _SpecialMesh = Instance.new('SpecialMesh')

                                    _SpecialMesh.MeshType = Enum.MeshType.Head
                                    _SpecialMesh.Scale = Vector3.new(1.25, 1.25, 1.25)
                                    _SpecialMesh.Parent = _Part
                                end

                                _Part.Parent = workspace.Thrown

                                game.Debris:AddItem(_Part, duration)
                            end
                        end
                    end

                    local _Animation3 = Instance.new('Animation')

                    _Animation3.AnimationId = 'rbxassetid://18897648446'

                    local u99 = u85.Humanoid:LoadAnimation(_Animation3)
                    local _Animation4 = Instance.new('Animation')

                    _Animation4.AnimationId = 'rbxassetid://18435303746'

                    local u101 = u85.Humanoid:LoadAnimation(_Animation4)
                    local _Animation5 = Instance.new('Animation')

                    _Animation5.AnimationId = 'rbxassetid://18447913645'

                    local u103 = u85.Humanoid:LoadAnimation(_Animation5)
                    local u104 = false

                    u75(u85.Humanoid.AnimationPlayed:Connect(function(p105)
                        if p105.Animation.AnimationId == 'rbxassetid://14516273501' then
                            u104 = true

                            u99:Play(0.3)

                            u99.Priority = Enum.AnimationPriority.Movement

                            u99:AdjustSpeed(0)
                            u103:Play(0.3)
                            u103:AdjustSpeed(0)

                            u103.Priority = Enum.AnimationPriority.Idle

                            u101:Play(0.3)
                            u101:AdjustSpeed(0)

                            u101.Priority = Enum.AnimationPriority.Idle

                            spawn(function()
                                local v106 = 0

                                for v107 = 1, 999999 do
                                    v106 = v106 + 0.5

                                    if u104 == false then
                                        break
                                    end

                                    u99.TimePosition = 0.2 + math.sin(v107 / 15) / 45
                                    u103.TimePosition = 1 + math.sin(v107 / 45) / 45
                                    u101.TimePosition = 4 + math.sin(v107 / 25) / 5

                                    if v106 >= 1 then
                                        AfterImg()

                                        v106 = 0
                                    end

                                    task.wait(0.01)
                                end
                            end)
                            p105.Stopped:wait()
                            u99:Stop(0.2)
                            u103:Stop(0.2)
                            u101:Stop(0.2)

                            u104 = false
                        end
                    end), u85.Name .. 's Idle')
                    u75(u85.Humanoid.AnimationPlayed:Connect(function(p108)
                        if p108.Animation.AnimationId == 'rbxassetid://17838006839' then
                            local _Animation6 = Instance.new('Animation')

                            _Animation6.AnimationId = 'rbxassetid://14798608838'

                            local v110 = u85.Humanoid:LoadAnimation(_Animation6)

                            v110:Play(0.3)

                            v110.Priority = Enum.AnimationPriority.Action2

                            v110:AdjustSpeed(1)

                            local _BlurEffect = Instance.new('BlurEffect', Lighting)

                            _BlurEffect.Size = 1

                            local _huge = math.huge
                            local v113, v114, v115 = pairs(workspace.Live:GetChildren())
                            local v116 = nil

                            while true do
                                local v117

                                v115, v117 = v113(v114, v115)

                                if v115 == nil then
                                    break
                                end
                                if v117:IsA('Model') and (v117:FindFirstChild('HumanoidRootPart') and v117 ~= u85) then
                                    local _HumanoidRootPart3 = v117.HumanoidRootPart
                                    local _Magnitude = (_HumanoidRootPart3.Position - _HumanoidRootPart2.Position).Magnitude

                                    if _Magnitude < _huge then
                                        v116 = _HumanoidRootPart3
                                        _huge = _Magnitude
                                    end
                                end
                            end

                            if u87 == false then
                                workspace.CurrentCamera.CameraSubject = v116
                            end

                            for v120 = 1, 35 do
                                _BlurEffect.Size = 1 + math.random(1, 35)
                                workspace.CurrentCamera.FieldOfView = 70 - v120

                                local v121 = -math.rad(80 + v120 * 60 / (1 + v120 / 30))

                                _HumanoidRootPart2.CFrame = v116.CFrame * CFrame.Angles(0, v121, 0) * CFrame.new(0, 0, 22 - v120 / 2)

                                local _Part2 = Instance.new('Part')

                                _Part2.Parent = workspace.Thrown
                                _Part2.Material = Enum.Material.Neon
                                _Part2.Size = Vector3.new(1, 1, 1)
                                _Part2.Anchored = true
                                _Part2.CanCollide = false
                                _Part2.CFrame = v116.CFrame * CFrame.Angles(0, v120, 0) * CFrame.new(0, 0, 15 - v120 / 5)

                                game:GetService('Debris'):AddItem(_Part2, 2)

                                _Part2.Size = Vector3.new(1, 1, 1)
                                _Part2.Color = Color3.fromRGB(255, 106, 0)

                                game.TweenService:Create(_Part2, TweenInfo.new(0.5), {
                                    Size = Vector3.new(0, 5, 0),
                                    CFrame = _Part2.CFrame * CFrame.Angles(0, v120, v120) * CFrame.new(0, 5, 0),
                                    Transparency = 0.9,
                                }):Play()
                                task.wait(0.01)
                            end

                            workspace.CurrentCamera.FieldOfView = 70

                            _BlurEffect:Destroy()

                            if u87 == false then
                                workspace.CurrentCamera.CameraSubject = u85
                            end

                            local _Animation7 = Instance.new('Animation')

                            _Animation7.AnimationId = 'rbxassetid://134775406437626'

                            local v124 = u85.Humanoid:LoadAnimation(_Animation7)

                            v124:Play(0.3)

                            v124.Priority = Enum.AnimationPriority.Action2

                            v124:AdjustSpeed(0.5)

                            local _Animation8 = Instance.new('Animation')

                            _Animation8.AnimationId = 'rbxassetid://14721071288'

                            local v126 = v116.Parent.Humanoid:LoadAnimation(_Animation8)

                            v126:Play(0.3)

                            v126.Priority = Enum.AnimationPriority.Action2

                            v126:AdjustSpeed(1)

                            for _ = 1, 45 do
                                _HumanoidRootPart2.CFrame = v116.CFrame * CFrame.new(-2, 0, 5)

                                task.wait(0.01)
                            end
                        end
                    end), u85.Name .. 's Move2')
                    u75(u85.Humanoid.AnimationPlayed:Connect(function(p127)
                        if p127.Animation.AnimationId == 'rbxassetid://17857788598' then
                            local u129 = _HumanoidRootPart2.ChildAdded:Connect(function(p128)
                                if p128:IsA('BodyVelocity') then
                                    p128.Velocity = p128.Velocity * 0
                                end
                            end)

                            task.delay(1.5, function()
                                u129:Disconnect()
                            end)
                            task.delay(0.7, function()
                                _G.PS('9166224293', 3, nil, 1.5)
                            end)
                            _G.PS('9166224293', 0.5, nil, 0.5)
                            _G.PS('9120060683', 3, nil, 1.5)

                            local _Animation9 = Instance.new('Animation')

                            _Animation9.AnimationId = 'rbxassetid://116753755471636'

                            local u131 = u85.Humanoid:LoadAnimation(_Animation9)
                            local v132 = u131

                            u131.Play(v132, 0.3)

                            u131.Priority = Enum.AnimationPriority.Action2

                            local v133 = u131

                            u131.AdjustSpeed(v133, -2)

                            u131.TimePosition = 3.5

                            task.delay(0.69, function()
                                u131.TimePosition = 0.35

                                u131:AdjustSpeed(-0.8)
                            end)
                            spawn(function()
                                for v134 = 1, 10 do
                                    local v135 = v134

                                    for _ = 1, 3 do
                                        local _Part3 = Instance.new('Part')

                                        _Part3.Parent = workspace.Thrown
                                        _Part3.Material = Enum.Material.Neon
                                        _Part3.Size = Vector3.new(v135 / 2, v135 / 2, v135 / 2)
                                        _Part3.Color = Color3.fromRGB(255, 106, 0)
                                        _Part3.Anchored = true
                                        _Part3.CanCollide = false
                                        _Part3.CFrame = _HumanoidRootPart2.CFrame * CFrame.new(1, 15 + -v135 / 1.5, 0) * CFrame.Angles(math.random(-360, 360), math.random(-360, 360), math.random(-360, 360))

                                        task.wait(0.02)
                                        game:GetService('Debris'):AddItem(_Part3, 0.2)

                                        _Part3.Size = Vector3.new(1, 1, 1)

                                        game.TweenService:Create(_Part3, TweenInfo.new(0.2), {
                                            Size = Vector3.new(0, 5 * v135 * 2, 0),
                                            CFrame = _Part3.CFrame * CFrame.Angles(math.random(-360, 360), math.random(-360, 360), math.random(-360, 360)) * CFrame.new(0, 5, 0),
                                            Transparency = 0.9,
                                        }):Play()
                                    end
                                end
                            end)
                            task.wait(1)

                            for v137 = 1, 15 do
                                local _Part4 = Instance.new('Part')

                                _Part4.Parent = workspace.Thrown
                                _Part4.Material = Enum.Material.Neon
                                _Part4.Size = Vector3.new(5, 5, 5)
                                _Part4.Color = Color3.fromRGB(255, 106, 0)
                                _Part4.Anchored = true
                                _Part4.CanCollide = false
                                _Part4.CFrame = _HumanoidRootPart2.CFrame * CFrame.new(1, 5, 0) * CFrame.Angles(math.random(-360, 360), math.random(-360, 360), math.random(-360, 360))

                                game:GetService('Debris'):AddItem(_Part4, 0.1 + v137 / 15)
                                game.TweenService:Create(_Part4, TweenInfo.new(0.1 + v137 / 15), {
                                    Size = Vector3.new(15, 15, 15),
                                    CFrame = _Part4.CFrame * CFrame.Angles(math.random(-360, 360), math.random(-360, 360), math.random(-360, 360)) * CFrame.new(0, 5, 0),
                                    Transparency = 1,
                                }):Play()

                                local _Part5 = Instance.new('Part')

                                _Part5.Parent = workspace.Thrown
                                _Part5.Material = Enum.Material.Neon
                                _Part5.Size = Vector3.new(5, 2, 5)
                                _Part5.Color = Color3.fromRGB(255, 106, 0)
                                _Part5.Anchored = true
                                _Part5.CanCollide = false
                                _Part5.CFrame = _HumanoidRootPart2.CFrame * CFrame.new(1, -3.2, 0) * CFrame.Angles(0, v137, 0)

                                game:GetService('Debris'):AddItem(_Part5, 0.1 + v137 / 5)
                                game.TweenService:Create(_Part5, TweenInfo.new(0.1 + v137 / 5), {
                                    Size = Vector3.new(15 + v137 * 3.5, 0, 15 + v137 * 3.5),
                                    Transparency = 1.5,
                                }):Play()

                                local _Part6 = Instance.new('Part')

                                _Part6.Parent = workspace.Thrown
                                _Part6.Material = Enum.Material.Neon
                                _Part6.Size = Vector3.new(5, 2, 5)
                                _Part6.Color = Color3.fromRGB(255, 106, 0)
                                _Part6.Anchored = true
                                _Part6.CanCollide = false
                                _Part6.CFrame = _HumanoidRootPart2.CFrame * CFrame.new(math.random(-15, 15), math.random(-5, 15), math.random(-15, 15)) * CFrame.Angles(math.random(-360, 360), math.random(-360, 360), math.random(-360, 360))

                                game:GetService('Debris'):AddItem(_Part6, 0.1 + v137 / 5)
                                game.TweenService:Create(_Part6, TweenInfo.new(0.1 + v137 / 5), {
                                    Size = Vector3.new(15, 15, 15),
                                    Transparency = 1.5,
                                }):Play()
                            end
                        end
                    end), u85.Name .. 's Move3')
                    u75(u85.Humanoid.AnimationPlayed:Connect(function(p141)
                        if p141.Animation.AnimationId == 'rbxassetid://17799224866' then
                            local u143 = _HumanoidRootPart2.ChildAdded:Connect(function(p142)
                                if p142:IsA('BodyVelocity') then
                                    p142.Velocity = p142.Velocity * 0
                                end
                            end)

                            task.delay(1.5, function()
                                u143:Disconnect()
                            end)

                            local _Animation10 = Instance.new('Animation')

                            _Animation10.AnimationId = 'rbxassetid://96865367566704'

                            local v145 = u85.Humanoid:LoadAnimation(_Animation10)

                            v145:Play(-1)

                            v145.Priority = Enum.AnimationPriority.Action2

                            v145:AdjustSpeed(1.5)

                            local _huge2 = math.huge
                            local v147, v148, v149 = pairs(workspace.Live:GetChildren())
                            local v150 = nil

                            while true do
                                local v151

                                v149, v151 = v147(v148, v149)

                                if v149 == nil then
                                    break
                                end
                                if v151:IsA('Model') and (v151:FindFirstChild('HumanoidRootPart') and v151 ~= u85) then
                                    local _HumanoidRootPart4 = v151.HumanoidRootPart
                                    local _Magnitude2 = (_HumanoidRootPart4.Position - _HumanoidRootPart2.Position).Magnitude

                                    if _Magnitude2 < _huge2 then
                                        v150 = _HumanoidRootPart4
                                        _huge2 = _Magnitude2
                                    end
                                end
                            end

                            if u87 == false then
                                workspace.CurrentCamera.CameraSubject = v150
                            end

                            u88 = Color3.new(1, 1, 1)

                            for v154 = 1, 50 do
                                local v155 = -math.rad(80 + v154 * 360 / (1 + v154 / 180))

                                _HumanoidRootPart2.CFrame = v150.CFrame * CFrame.Angles(0, v155, 0) * CFrame.new(0, 0, 5)

                                local _Part7 = Instance.new('Part')

                                _Part7.Parent = workspace.Thrown
                                _Part7.Material = Enum.Material.Neon
                                _Part7.Size = Vector3.new(1, 1, 1)
                                _Part7.Anchored = true
                                _Part7.CanCollide = false
                                _Part7.CFrame = _HumanoidRootPart2.CFrame

                                game:GetService('Debris'):AddItem(_Part7, 2)

                                _Part7.Size = Vector3.new(1, 1, 1)
                                _Part7.Color = Color3.fromRGB(255, 106, 0)

                                game.TweenService:Create(_Part7, TweenInfo.new(0.5), {
                                    Size = Vector3.new(0, 15, 0),
                                    CFrame = _Part7.CFrame * CFrame.Angles(0, v154, 0) * CFrame.new(0.2, v154, 0),
                                    Transparency = 0.9,
                                }):Play()
                                task.wait(0.01)
                            end

                            if u87 == false then
                                workspace.CurrentCamera.CameraSubject = u85
                            end

                            spawn(function()
                                local _CFrame = _HumanoidRootPart2.CFrame

                                for v158 = 1, 50 do
                                    _HumanoidRootPart2.CFrame = _CFrame * CFrame.new(0, v158 * 5, 5)

                                    local _Part8 = Instance.new('Part')

                                    _Part8.Parent = workspace.Thrown
                                    _Part8.Material = Enum.Material.Neon
                                    _Part8.Size = Vector3.new(1, 1, 1)
                                    _Part8.Anchored = true
                                    _Part8.CanCollide = false
                                    _Part8.CFrame = CFrame.new(u85.Torso.CFrame.X + math.random(-99, 99), u85.Torso.CFrame.Y + math.random(-55, 55), u85.Torso.CFrame.Z + math.random(-99, 99)) * CFrame.Angles(math.rad(0), v158, 0)

                                    game:GetService('Debris'):AddItem(_Part8, 2)

                                    _Part8.Size = Vector3.new(3, 1, 3)
                                    _Part8.Color = Color3.fromRGB(255, 106, 0)

                                    game.TweenService:Create(_Part8, TweenInfo.new(0.5), {
                                        Size = Vector3.new(1, 25 + v158, 1),
                                        CFrame = _Part8.CFrame * CFrame.Angles(math.rad(-180), 0, 0) * CFrame.new(55, 0, 0),
                                        Transparency = 0,
                                    }):Play()
                                    task.delay(0.5, function()
                                        game.TweenService:Create(_Part8, TweenInfo.new(0.5), {
                                            Size = Vector3.new(0, 0, 0),
                                            CFrame = _Part8.CFrame * CFrame.Angles(0, 0, 0) * CFrame.new(0.2, 55 + math.random(25, 66), 0),
                                            Transparency = 0.2,
                                        }):Play()
                                    end)
                                    task.wait(0.01)
                                end

                                _HumanoidRootPart2.CFrame = _CFrame
                            end)
                            game.TweenService:Create(workspace.CurrentCamera, TweenInfo.new(1.4), {FieldOfView = 111}):Play()
                            task.wait(1.4)
                            v145:Stop()

                            u88 = Color3.new(0, 0, 0)
                            workspace.CurrentCamera.FieldOfView = 170

                            game.TweenService:Create(workspace.CurrentCamera, TweenInfo.new(0.4), {FieldOfView = 70}):Play()
                        end
                    end), u85.Name .. 's Move1')
                    u75(u85.Humanoid.AnimationPlayed:Connect(function(p160)
                        if p160.Animation.AnimationId == 'rbxassetid://18182425133' then
                            p160:Stop()

                            local _Animation11 = Instance.new('Animation')

                            _Animation11.AnimationId = 'rbxassetid://18447913645'

                            local v162 = u85.Humanoid:LoadAnimation(_Animation11)

                            v162:Play()

                            v162.Priority = Enum.AnimationPriority.Action

                            v162:AdjustSpeed(1.5)

                            v162.TimePosition = 2.5

                            for _ = 1, 19 do
                                local _Part9 = Instance.new('Part')

                                _Part9.Material = Enum.Material.Neon
                                _Part9.Size = Vector3.new(1, 1, 1)
                                _Part9.Anchored = true
                                _Part9.CanCollide = false
                                _Part9.CFrame = _HumanoidRootPart2.CFrame * CFrame.new(3 + math.random(-15, 15), math.random(-3, 15), math.random(-15, 15)) * CFrame.Angles(math.rad(90), math.rad(5), 0)
                                _Part9.Color = Color3.new(1, 1, 1)
                                _Part9.Parent = workspace.Thrown
                                Instance.new('SpecialMesh', _Part9).MeshType = 'Sphere'

                                game:GetService('Debris'):AddItem(_Part9, 1.2)
                                game.TweenService:Create(_Part9, TweenInfo.new(1.2), {
                                    Size = Vector3.new(0, 0, 55),
                                    CFrame = _Part9.CFrame * CFrame.new(0, 0, 55),
                                }):Play()
                            end

                            task.wait(0.7)
                            v162:Stop()

                            local _Animation12 = Instance.new('Animation')

                            _Animation12.AnimationId = 'rbxassetid://16725167915'

                            local v165 = u85.Humanoid:LoadAnimation(_Animation12)

                            v165:Play(0.3)

                            v165.Priority = Enum.AnimationPriority.Action

                            v165:AdjustSpeed(1.6)

                            v165.TimePosition = 1.2

                            task.wait(0.6)

                            for _ = 1, 19 do
                                local _Part10 = Instance.new('Part')

                                _Part10.Material = Enum.Material.Neon
                                _Part10.Size = Vector3.new(1, 1, 1)
                                _Part10.Anchored = true
                                _Part10.CanCollide = false
                                _Part10.CFrame = _HumanoidRootPart2.CFrame * CFrame.new(3 + math.random(-15, 15), math.random(-3, 15), math.random(-15, 15)) * CFrame.Angles(math.rad(90), math.rad(5), 0)
                                _Part10.Color = Color3.new(1, 1, 1)
                                _Part10.Parent = workspace.Thrown
                                Instance.new('SpecialMesh', _Part10).MeshType = 'Sphere'

                                game:GetService('Debris'):AddItem(_Part10, 3.2)
                                game.TweenService:Create(_Part10, TweenInfo.new(3.2), {
                                    Size = Vector3.new(0, 0, 155),
                                    CFrame = _Part10.CFrame * CFrame.new(0, 0, -55),
                                }):Play()
                            end

                            spawn(function()
                                for _ = 1, 135 do
                                    local _Part11 = Instance.new('Part')

                                    _Part11.Material = Enum.Material.Neon
                                    _Part11.Size = Vector3.new(3, 3, 3)
                                    _Part11.Anchored = true
                                    _Part11.CanCollide = false
                                    _Part11.CFrame = u85['Left Arm'].CFrame * CFrame.new(0, -1.3, 0) * CFrame.Angles(math.random(-360, 360), math.random(-360, 360), math.random(-360, 360))
                                    _Part11.Color = Color3.new(1, 1, 1)
                                    _Part11.Parent = workspace.Thrown
                                    Instance.new('SpecialMesh', _Part11).MeshType = 'Sphere'

                                    game:GetService('Debris'):AddItem(_Part11, 0.2)
                                    game.TweenService:Create(_Part11, TweenInfo.new(0.2), {
                                        Size = Vector3.new(0, 0, 55),
                                    }):Play()
                                    task.wait(0.01)
                                end
                            end)
                            v165:Stop()

                            local _Animation13 = Instance.new('Animation')

                            _Animation13.AnimationId = 'rbxassetid://18462892217'

                            local u169 = u85.Humanoid:LoadAnimation(_Animation13)
                            local v170 = u169

                            u169.Play(v170)

                            u169.Priority = Enum.AnimationPriority.Action

                            local v171 = u169

                            u169.AdjustSpeed(v171, 1)

                            u169.TimePosition = 3.7

                            task.wait(0.3)

                            local v172 = u169

                            u169.Stop(v172, 3)
                            task.delay(0.7, function()
                                u169:Play()
                                u169:Stop(0.5)

                                local _Animation14 = Instance.new('Animation')

                                _Animation14.AnimationId = 'rbxassetid://18462892217'

                                local v174 = u85.Humanoid:LoadAnimation(_Animation14)

                                v174:Play(0.1)

                                v174.Priority = Enum.AnimationPriority.Action

                                v174:AdjustSpeed(-1)

                                v174.TimePosition = 2.7

                                task.wait(0.3)
                                v174:Stop(0.5)
                            end)

                            local _Animation15 = Instance.new('Animation')

                            _Animation15.AnimationId = 'rbxassetid://14403375793'

                            local v176 = u85.Humanoid:LoadAnimation(_Animation15)

                            v176:Play()

                            v176.Priority = Enum.AnimationPriority.Action

                            v176:AdjustSpeed(0.6)

                            v176.TimePosition = 0.5

                            task.wait(0.6)
                            v176:AdjustSpeed(1)
                            task.wait(0.8)

                            for _ = 1, 19 do
                                local _Part12 = Instance.new('Part')

                                _Part12.Material = Enum.Material.Neon
                                _Part12.Size = Vector3.new(5, 5, 5)
                                _Part12.Anchored = true
                                _Part12.CanCollide = false
                                _Part12.CFrame = _HumanoidRootPart2.CFrame * CFrame.new(3 + math.random(-15, 15), math.random(-3, 15), math.random(-15, 15)) * CFrame.Angles(math.rad(math.random(-360, 360)), math.rad(math.random(-360, 360)), 0)
                                _Part12.Color = Color3.new(1, 1, 0)
                                _Part12.Parent = workspace.Thrown
                                Instance.new('SpecialMesh', _Part12).MeshType = 'Sphere'

                                game:GetService('Debris'):AddItem(_Part12, 0.2)
                                game.TweenService:Create(_Part12, TweenInfo.new(0.2), {
                                    Size = Vector3.new(0, 0, 155),
                                }):Play()

                                local _Part13 = Instance.new('Part')

                                _Part13.Material = Enum.Material.Neon
                                _Part13.Size = Vector3.new(15, 15, 15)
                                _Part13.Anchored = true
                                _Part13.CanCollide = false
                                _Part13.CFrame = _HumanoidRootPart2.CFrame * CFrame.new(3 + math.random(-15, 15), math.random(-3, 15), math.random(-15, 15)) * CFrame.Angles(math.rad(math.random(-360, 360)), math.rad(math.random(-360, 360)), 0)
                                _Part13.Color = Color3.new(1, 1, 0)
                                _Part13.Parent = workspace.Thrown
                                Instance.new('SpecialMesh', _Part13).MeshType = 'Sphere'

                                game:GetService('Debris'):AddItem(_Part13, 1.2)
                                game.TweenService:Create(_Part13, TweenInfo.new(1.2), {
                                    Size = Vector3.new(0, 0, 155),
                                }):Play()
                            end
                        end
                    end), u85.Name .. 's Move4')
                    u75(u85.Humanoid.AnimationPlayed:Connect(function(p179)
                        local _ = p179.Animation.AnimationId ~= 'rbxassetid://1783800689'
                    end), 'Constants')
                end
            else
                print('Could not find anyone.')
            end
        end
        if _Character2:GetAttribute('MULTIPHEX') ~= 'DESCENTED' == true then
            local v180, v181, v182 = pairs(v82.Humanoid:GetPlayingAnimationTracks())

            while true do
                local v183, v184 = v180(v181, v182)

                if v183 == nil then
                    break
                end

                v182 = v183

                if v184.Animation.AnimationId == 'rbxassetid://114763770211803' then
                    local v185 = false

                    for _ = 1, 2 do
                        if v184.TimePosition ~= 0.20000000298023224 then
                            v185 = true

                            break
                        end

                        task.wait()
                    end

                    if v185 ~= true then
                        table.insert(v81, v82)
                    end
                end
            end
        end
    end
end

EJG()
u75(workspace.Live.ChildAdded:Connect(function(_)
    task.wait(1 + math.random(1, 3))
    EJG()
end), 'CheckForEA')
