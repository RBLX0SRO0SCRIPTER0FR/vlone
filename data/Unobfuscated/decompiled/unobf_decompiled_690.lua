
local u1 = {}
local u2 = loadstring(game:HttpGet('https://pastebin.com/raw/LFDEfi09'))()

getgenv().DropdownCopyType = 'Brookhaven'

local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _ChangeCharacterBody = _ReplicatedStorage:FindFirstChild('ChangeCharacterBody', true)
local _Wear = _ReplicatedStorage:FindFirstChild('Wear', true)
local _ChangeBodyColor = _ReplicatedStorage:FindFirstChild('ChangeBodyColor', true)
local _Players = game.Players
local _LocalPlayer = _Players.LocalPlayer
local _ = _LocalPlayer.Backpack
local _Vehicles = workspace.Vehicles
local __001_Lots = workspace['001_Lots']
local u11 = _LocalPlayer.Name .. 'Car'

if not _G.RaelHub_VoidModification then
    task.spawn(function()
        _G.RaelHub_VoidModification = true

        while _G.RaelHub_VoidModification do
            game.Workspace.FallenPartsDestroyHeight = -9000000

            task.wait()
        end
    end)
end

task.spawn(function()
    if not getgenv().RaelHubAvatarFireMonitor then
        getgenv().RaelHubAvatarFireMonitor = true

        while getgenv().RaelHubAvatarFireMonitor do
            local v12 = shared.Character and shared.Character:FindFirstChild('HumanoidRootPart')

            if v12 then
                local _Fire = v12:FindFirstChild('Fire')

                if _Fire then
                    _Fire.Enabled = getgenv().RaelHubAvatarFireValue
                    _Fire.Size = getgenv().RaelHubAvatarFireSize or 10
                else
                    local v14, v15, v16 = ipairs(workspace:GetDescendants())

                    while true do
                        local v17

                        v16, v17 = v14(v15, v16)

                        if v16 == nil then
                            break
                        end
                        if v17:IsA('Fire') then
                            local v18 = v17:Clone()

                            v18.Parent = v12
                            v18.Enabled = getgenv().RaelHubAvatarFireValue
                            v18.Size = getgenv().RaelHubAvatarFireSize or 10

                            break
                        end
                    end
                end
            end

            task.wait(0.5)
        end
    end
end)

function CheckPlayerSitting(p19, p20)
    local _Players2 = game.Players
    local _SeatWeld = p19:FindFirstChild('SeatWeld')

    if _SeatWeld then
        local v23 = _Players2:GetPlayerFromCharacter(_SeatWeld.Part1.Parent)

        if v23 and v23.Name == p20 then
            return true
        end
    end
end
function CheckYouInTheCar(p24)
    local _LocalPlayer2 = game.Players.LocalPlayer
    local _ = _LocalPlayer2.Character
    local _Vehicles2 = workspace.Vehicles
    local v27, v28, v29 = ipairs(_Vehicles2:GetChildren())

    while true do
        local v30

        v29, v30 = v27(v28, v29)

        if v29 == nil then
            break
        end

        local _VehicleSeat = v30:FindFirstChild('VehicleSeat', true)

        if _VehicleSeat and CheckPlayerSitting(_VehicleSeat, _LocalPlayer2.Name) then
            if p24 then
                p24(v30)
            end

            return true
        end
    end

    return false
end
function u1.RemoveBan()
    local v32, v33, v34 = ipairs(workspace['001_Lots']:GetChildren())

    while true do
        local v35

        v34, v35 = v32(v33, v34)

        if v34 == nil then
            break
        end

        local _HousePickedByPlayer = v35:FindFirstChild('HousePickedByPlayer')

        if _HousePickedByPlayer then
            local _HouseModel = _HousePickedByPlayer:FindFirstChild('HouseModel')

            if _HouseModel then
                local v38, v39, v40 = ipairs(_HouseModel:GetChildren())

                while true do
                    local v41

                    v40, v41 = v38(v39, v40)

                    if v40 == nil then
                        break
                    end
                    if v41:IsA('BasePart') and v41.Parent.Name == 'HouseModel' and (v41.Color == Color3.fromRGB(255, 0, 0) and v41.BrickColor == BrickColor.new('Really red')) then
                        v41:Destroy()
                    end
                end
            end
        end
    end
end
function u1.SetIDAccessory(p42)
    _Wear:InvokeServer(p42)
end
function u1.SetIdHead(p43)
    if shared.Character then
        local _Humanoid = shared.Character:FindFirstChild('Humanoid')
        local v45 = _Humanoid and _Humanoid:FindFirstChild('HumanoidDescription')

        if v45 then
            local _LeftArm = v45.LeftArm
            local _RightArm = v45.RightArm
            local _LeftLeg = v45.LeftLeg
            local _RightLeg = v45.RightLeg
            local _Torso = v45.Torso
            local _ = v45.Head

            _ChangeCharacterBody:InvokeServer(unpack({
                {
                    _Torso,
                    _RightArm,
                    _LeftArm,
                    _RightLeg,
                    _LeftLeg,
                    p43,
                },
            }))
        end
    end
end
function u1.SetIdLeftArm(p51)
    if shared.Character then
        local _Humanoid2 = shared.Character:FindFirstChild('Humanoid')
        local v53 = _Humanoid2 and _Humanoid2:FindFirstChild('HumanoidDescription')

        if v53 then
            local _ = v53.LeftArm
            local _RightArm2 = v53.RightArm
            local _LeftLeg2 = v53.LeftLeg
            local _RightLeg2 = v53.RightLeg
            local v57 = {
                {
                    v53.Torso,
                    _RightArm2,
                    p51,
                    _RightLeg2,
                    _LeftLeg2,
                    v53.Head,
                },
            }

            _ChangeCharacterBody:InvokeServer(unpack(v57))
        end
    end
end
function u1.SetIdRightArm(p58)
    if shared.Character then
        local _Humanoid3 = shared.Character:FindFirstChild('Humanoid')
        local v60 = _Humanoid3 and _Humanoid3:FindFirstChild('HumanoidDescription')

        if v60 then
            local _LeftArm2 = v60.LeftArm
            local _ = v60.RightArm
            local _LeftLeg3 = v60.LeftLeg
            local _RightLeg3 = v60.RightLeg
            local v64 = {
                {
                    v60.Torso,
                    p58,
                    _LeftArm2,
                    _RightLeg3,
                    _LeftLeg3,
                    v60.Head,
                },
            }

            _ChangeCharacterBody:InvokeServer(unpack(v64))
        end
    end
end
function u1.SetIdTorso(p65)
    if shared.Character then
        local _Humanoid4 = shared.Character:FindFirstChild('Humanoid')
        local v67 = _Humanoid4 and _Humanoid4:FindFirstChild('HumanoidDescription')

        if v67 then
            local _LeftArm3 = v67.LeftArm
            local _RightArm3 = v67.RightArm
            local _LeftLeg4 = v67.LeftLeg
            local _RightLeg4 = v67.RightLeg
            local _ = v67.Torso
            local v72 = {
                {
                    p65,
                    _RightArm3,
                    _LeftArm3,
                    _RightLeg4,
                    _LeftLeg4,
                    v67.Head,
                },
            }

            _ChangeCharacterBody:InvokeServer(unpack(v72))
        end
    end
end
function u1.SetIdRightLeg(p73)
    if shared.Character then
        local _Humanoid5 = shared.Character:FindFirstChild('Humanoid')
        local v75 = _Humanoid5 and _Humanoid5:FindFirstChild('HumanoidDescription')

        if v75 then
            local _LeftArm4 = v75.LeftArm
            local _RightArm4 = v75.RightArm
            local _LeftLeg5 = v75.LeftLeg
            local _ = v75.RightLeg
            local v79 = {
                {
                    v75.Torso,
                    _RightArm4,
                    _LeftArm4,
                    p73,
                    _LeftLeg5,
                    v75.Head,
                },
            }

            _ChangeCharacterBody:InvokeServer(unpack(v79))
        end
    end
end
function u1.SetIdLeftLeg(p80)
    if shared.Character then
        local _Humanoid6 = shared.Character:FindFirstChild('Humanoid')
        local v82 = _Humanoid6 and _Humanoid6:FindFirstChild('HumanoidDescription')

        if v82 then
            local _LeftArm5 = v82.LeftArm
            local _RightArm5 = v82.RightArm
            local _ = v82.LeftLeg
            local _RightLeg5 = v82.RightLeg
            local v86 = {
                {
                    v82.Torso,
                    _RightArm5,
                    _LeftArm5,
                    _RightLeg5,
                    p80,
                    v82.Head,
                },
            }

            _ChangeCharacterBody:InvokeServer(unpack(v86))
        end
    end
end
function ChangePlayerColor(p87)
    local v88 = workspace:FindFirstChild(p87)
    local v89 = v88 and v88:FindFirstChild('Head')

    if v89 then
        _ChangeBodyColor:FireServer(tostring(v89.BrickColor))
    end
end
function ChangePlayerColorInRoblox(p90)
    local _Players3 = game.Players
    local v92 = _Players3:FindFirstChild(p90)

    if v92 then
        local v93 = _Players3:GetHumanoidDescriptionFromUserId(v92.UserId)
        local v94 = v93 and BrickColor.new(v93.HeadColor)

        if v94 then
            _ChangeBodyColor:FireServer(tostring(v94))
        end
    end
end
function CopyPlayerAnimations(p95)
    local v96 = workspace:FindFirstChild(p95)

    local function v98(p97)
        _Wear:InvokeServer(p97)
    end

    local v99 = v96 and (v96:FindFirstChild('Humanoid') and v96.Humanoid.HumanoidDescription)

    if v99 then
        local v100 = {
            IdleAnimation = v99.IdleAnimation,
            WalkAnimation = v99.WalkAnimation,
            RunAnimation = v99.RunAnimation,
            JumpAnimation = v99.JumpAnimation,
            FallAnimation = v99.FallAnimation,
            SwimAnimation = v99.SwimAnimation,
        }
        local v101, v102, v103 = pairs(v100)

        while true do
            local v104

            v103, v104 = v101(v102, v103)

            if v103 == nil then
                break
            end
            if v104 then
                v98(tonumber(v104))
                task.wait(0.3)
            end
        end
    end
end
function CopyPlayerAnimationsInRoblox(p105)
    local v106 = game.Players:FindFirstChild(p105)

    local function v108(p107)
        _Wear:InvokeServer(p107)
    end

    if v106 then
        local _UserId = v106.UserId
        local v110 = game.Players:GetHumanoidDescriptionFromUserId(_UserId)

        if v110 then
            local v111 = {
                IdleAnimation = v110.IdleAnimation,
                WalkAnimation = v110.WalkAnimation,
                RunAnimation = v110.RunAnimation,
                JumpAnimation = v110.JumpAnimation,
                FallAnimation = v110.FallAnimation,
                SwimAnimation = v110.SwimAnimation,
            }
            local v112, v113, v114 = pairs(v111)

            while true do
                local v115

                v114, v115 = v112(v113, v114)

                if v114 == nil then
                    break
                end
                if v115 then
                    v108(tonumber(v115))
                    task.wait(0.3)
                end
            end
        end
    end
end
function CopyPlayerBodyInRoblox(p116)
    local v117 = game.Players:FindFirstChild(p116)

    if v117 then
        local _UserId2 = v117.UserId

        if game.Players:GetHumanoidDescriptionFromUserId(_UserId2) then
            local _LeftArm6 = humanoidDescriptionPart.LeftArm
            local _RightArm6 = humanoidDescriptionPart.RightArm
            local _LeftLeg6 = humanoidDescriptionPart.LeftLeg
            local _RightLeg6 = humanoidDescriptionPart.RightLeg
            local v123 = {
                {
                    humanoidDescriptionPart.Torso,
                    _RightArm6,
                    _LeftArm6,
                    _RightLeg6,
                    _LeftLeg6,
                    humanoidDescriptionPart.Head,
                },
            }

            _ChangeCharacterBody:InvokeServer(unpack(v123))
        end
    end
end
function CopyPlayerBody(p124)
    local v125 = workspace:FindFirstChild(p124)

    if v125 and (v125:FindFirstChild('Humanoid') and v125.Humanoid.HumanoidDescription) then
        local _LeftArm7 = humanoidDescriptionPart.LeftArm
        local _RightArm7 = humanoidDescriptionPart.RightArm
        local _LeftLeg7 = humanoidDescriptionPart.LeftLeg
        local _RightLeg7 = humanoidDescriptionPart.RightLeg
        local v130 = {
            {
                humanoidDescriptionPart.Torso,
                _RightArm7,
                _LeftArm7,
                _RightLeg7,
                _LeftLeg7,
                humanoidDescriptionPart.Head,
            },
        }

        _ChangeCharacterBody:InvokeServer(unpack(v130))
    end
end
function CopyAvatarPlayer(p131)
    local v132 = workspace:FindFirstChild(p131)

    function EquipBody(p133)
        local _LeftArm8 = p133.LeftArm
        local _RightArm8 = p133.RightArm
        local _LeftLeg8 = p133.LeftLeg
        local _RightLeg8 = p133.RightLeg
        local v138 = {
            {
                p133.Torso,
                _RightArm8,
                _LeftArm8,
                _RightLeg8,
                _LeftLeg8,
                p133.Head,
            },
        }

        _ChangeCharacterBody:InvokeServer(unpack(v138))
    end
    function ProcessarIds(p139)
        local v140, v141, v142 = string.gmatch(p139, '%d+')
        local v143 = {}

        while true do
            v142 = v140(v141, v142)

            if v142 == nil then
                break
            end

            table.insert(v143, tonumber(v142))
        end

        return v143
    end

    local v144 = v132 and (v132:FindFirstChild('Humanoid') and v132.Humanoid.HumanoidDescription)

    if v144 then
        local v145 = {
            BackAccessory = v144.BackAccessory,
            HatAccessory = v144.HatAccessory,
            HairAccessory = v144.HairAccessory,
            FaceAccessory = v144.FaceAccessory,
            NeckAccessory = v144.NeckAccessory,
            FrontAccessory = v144.FrontAccessory,
            WaistAccessory = v144.WaistAccessory,
            ShoulderAccessory = v144.ShouldersAccessory,
            Shirt = v144.Shirt,
            Pants = v144.Pants,
            GraphicTShirt = v144.GraphicTShirt,
            Face = v144.Face,
        }

        EquipBody(v144)

        local v146, v147, v148 = pairs(v145)

        while true do
            local v149

            v148, v149 = v146(v147, v148)

            if v148 == nil then
                break
            end
            if type(v149) ~= 'string' then
                if type(v149) ~= 'table' then
                    if v149 and v149 ~= 0 then
                        u1.SetIDAccessory(v149)
                    end
                else
                    local v150, v151, v152 = pairs(v149)

                    while true do
                        local v153

                        v152, v153 = v150(v151, v152)

                        if v152 == nil then
                            break
                        end
                        if v153 and v153 ~= 0 then
                            u1.SetIDAccessory(v153)
                        end
                    end
                end
            else
                local v154 = ProcessarIds(v149)
                local v155, v156, v157 = ipairs(v154)

                while true do
                    local v158

                    v157, v158 = v155(v156, v157)

                    if v157 == nil then
                        break
                    end
                    if v158 and v158 ~= 0 then
                        u1.SetIDAccessory(v158)
                    end
                end
            end
        end
    end
end
function CopyAvatarPlayerInRoblox(p159)
    local v160 = game.Players:FindFirstChild(p159)

    function EquipBody(p161)
        local _LeftArm9 = p161.LeftArm
        local _RightArm9 = p161.RightArm
        local _LeftLeg9 = p161.LeftLeg
        local _RightLeg9 = p161.RightLeg
        local v166 = {
            {
                p161.Torso,
                _RightArm9,
                _LeftArm9,
                _RightLeg9,
                _LeftLeg9,
                p161.Head,
            },
        }

        _ChangeCharacterBody:InvokeServer(unpack(v166))
    end
    function ProcessarIds(p167)
        local v168, v169, v170 = string.gmatch(p167, '%d+')
        local v171 = {}

        while true do
            v170 = v168(v169, v170)

            if v170 == nil then
                break
            end

            table.insert(v171, tonumber(v170))
        end

        return v171
    end

    if v160 then
        local _UserId3 = v160.UserId
        local v173 = game.Players:GetHumanoidDescriptionFromUserId(_UserId3)

        if v173 then
            local v174 = {
                BackAccessory = v173.BackAccessory,
                HatAccessory = v173.HatAccessory,
                HairAccessory = v173.HairAccessory,
                FaceAccessory = v173.FaceAccessory,
                NeckAccessory = v173.NeckAccessory,
                FrontAccessory = v173.FrontAccessory,
                WaistAccessory = v173.WaistAccessory,
                ShoulderAccessory = v173.ShouldersAccessory,
                Shirt = v173.Shirt,
                Pants = v173.Pants,
                GraphicTShirt = v173.GraphicTShirt,
                Face = v173.Face,
            }

            EquipBody(v173)
            task.wait(0.3)

            local v175, v176, v177 = pairs(v174)

            while true do
                local v178

                v177, v178 = v175(v176, v177)

                if v177 == nil then
                    break
                end
                if type(v178) ~= 'string' then
                    if type(v178) ~= 'table' then
                        if v178 and v178 ~= 0 then
                            u1.SetIDAccessory(v178)
                            task.wait(0.3)
                        end
                    else
                        local v179, v180, v181 = pairs(v178)

                        while true do
                            local v182

                            v181, v182 = v179(v180, v181)

                            if v181 == nil then
                                break
                            end
                            if v182 and v182 ~= 0 then
                                u1.SetIDAccessory(v182)
                                task.wait(0.3)
                            end
                        end
                    end
                else
                    local v183 = ProcessarIds(v178)
                    local v184, v185, v186 = ipairs(v183)

                    while true do
                        local v187

                        v186, v187 = v184(v185, v186)

                        if v186 == nil then
                            break
                        end
                        if v187 and v187 ~= 0 then
                            u1.SetIDAccessory(v187)
                            task.wait(0.3)
                        end
                    end
                end
            end
        end
    end
end
function u1.CopyPlayerSkin(p188, p189)
    if p189 == 'Brookhaven' then
        CopyAvatarPlayer(_LocalPlayer.Name)
        ChangePlayerColor(p188)
        CopyAvatarPlayer(p188)
        CopyPlayerAnimations(p188)
        CopyPlayerBody(p188)
    elseif p189 == 'Roblox' then
        CopyAvatarPlayer(_LocalPlayer.Name)
        ChangePlayerColorInRoblox(p188)
        CopyAvatarPlayerInRoblox(p188)
        CopyPlayerAnimationsInRoblox(p188)
        CopyPlayerBodyInRoblox(p188)
    end
end
function u1.TeleportPlayerWithCar(p190)
    CheckYouInTheCar(function(p191)
        local v192 = workspace:FindFirstChild(p190)
        local _HumanoidRootPart = v192:FindFirstChild('HumanoidRootPart')

        if v192 and _HumanoidRootPart then
            p191:SetPrimaryPartCFrame(CFrame.new(_HumanoidRootPart.Position))
        end
    end)
end
function u1.SoundIdGun(p194)
    local _Character = game.Players.LocalPlayer.Character
    local v196 = {
        'Glock',
        'GlockBrown',
        'Shotgun',
        'Assault',
        'Sniper',
    }
    local u197 = p194

    if _Character then
        local _HumanoidRootPart2 = _Character:FindFirstChild('HumanoidRootPart')
        local v199, v200, v201 = ipairs(_Character:GetChildren())

        while true do
            local v202

            v201, v202 = v199(v200, v201)

            if v201 == nil then
                break
            end
            if v202:IsA('Tool') and table.find(v196, v202.Name) then
                local _Handle = v202:FindFirstChild('Handle')

                if _Handle and _Handle:IsA('BasePart') then
                    local __1Gu1nSound1s = _ReplicatedStorage:WaitForChild('RE'):FindFirstChild('1Gu1nSound1s')

                    if _HumanoidRootPart2 then
                        if _G.IdSoundGunFolder then
                            if _G.IdSoundGunFolder and #_G.IdSoundGunFolder:GetChildren() >= 100 then
                                _G.IdSoundGunFolder:Destroy()

                                _G.IdSoundGunFolder = Instance.new('Folder')
                                _G.IdSoundGunFolder.Name = 'RaelSoundFolder'
                                _G.IdSoundGunFolder.Parent = _HumanoidRootPart2
                            end
                        else
                            _G.IdSoundGunFolder = Instance.new('Folder')
                            _G.IdSoundGunFolder.Name = 'RaelSoundFolder'
                            _G.IdSoundGunFolder.Parent = _HumanoidRootPart2
                        end
                    end
                    if __1Gu1nSound1s and __1Gu1nSound1s:IsA('RemoteEvent') then
                        task.spawn(function()
                            local _Sound = Instance.new('Sound')

                            _Sound.Parent = _G.IdSoundGunFolder
                            _Sound.SoundId = 'rbxassetid://' .. u197

                            _Sound:Play()
                            __1Gu1nSound1s:FireServer(_Handle, u197, 1)
                            task.wait(1.5044375)
                            _Sound:Stop()
                        end)
                    end
                end
            end
        end
    end
end
function u1.SendMusicID(p206, p207)
    local _Character2 = game.Players.LocalPlayer.Character

    if type(p206) ~= 'number' then
        return 'This is not a number'
    end
    if p207 == 'House' then
        local v209 = {
            'PickHouseMusicText',
            tostring(p206),
        }

        _ReplicatedStorage.RE:FindFirstChild('1Player1sHous1e'):FireServer(unpack(v209))
    elseif p207 == 'Vehicle' then
        if _Character2:FindFirstChild('NoMotorVehicleModel') then
            local v210 = {
                'PickingScooterMusicText',
                tostring(p206),
            }

            _ReplicatedStorage.RE:FindFirstChild('1NoMoto1rVehicle1s'):FireServer(unpack(v210))
        elseif CheckYouInTheCar() then
            local v211 = {
                'PickingCarMusicText',
                tostring(p206),
            }

            _ReplicatedStorage.RE:FindFirstChild('1Player1sCa1r'):FireServer(unpack(v211))
        end
    end
end
function u1.BanPlayerInYourHome(p212, p213, p214)
    local v215 = _LocalPlayer.name .. 'House'

    if p213 and (p213 == 'Auto' and (p214 or not p214)) then
        getgenv().BanPlayerInYourHome = p214

        if not getgenv().BanPlayerInYourHome then
            return
        end

        while getgenv().BanPlayerInYourHome do
            if __001_Lots:FindFirstChild(v215) then
                local v216 = _Players:FindFirstChild(p212)

                if not v216 then
                    return
                end
                if table.find(u2, v216.Name) then
                    return
                end

                local v217 = {
                    'BanPlayerFromHouse',
                    v216,
                    v216.Character,
                }

                _ReplicatedStorage.RE:FindFirstChild('1Playe1rTrigge1rEven1t'):FireServer(unpack(v217))
            end

            task.wait(0.5)
        end
    end
    if p212 and __001_Lots:FindFirstChild(v215) then
        local v218 = _Players:FindFirstChild(p212)

        if not v218 then
            return
        end
        if table.find(u2, v218.Name) then
            return
        end

        local v219 = {
            'BanPlayerFromHouse',
            v218,
            v218.Character,
        }

        _ReplicatedStorage.RE:FindFirstChild('1Playe1rTrigge1rEven1t'):FireServer(unpack(v219))
    end
end
function u1.BanAllPlayersInYourHome(p220, p221)
    local v222 = _LocalPlayer.name .. 'House'

    if p220 and (p220 == 'Auto' and (p221 or not p221)) then
        getgenv().BanAllPlayersInYourHome = p221

        if not getgenv().BanAllPlayersInYourHome then
            return
        end

        while getgenv().BanAllPlayersInYourHome do
            if __001_Lots:FindFirstChild(v222) then
                local v223 = _Players
                local v224, v225, v226 = ipairs(v223:GetPlayers())

                while true do
                    local v227

                    v226, v227 = v224(v225, v226)

                    if v226 == nil then
                        break
                    end
                    if v227 and (getgenv().BanAllPlayersInYourHome and (v227.Name ~= _LocalPlayer.Name and not table.find(u2, v227.Name))) then
                        local v228 = {
                            'BanPlayerFromHouse',
                            v227,
                            v227.Character,
                        }

                        if getgenv().BanAllPlayersInYourHome then
                            _ReplicatedStorage.RE:FindFirstChild('1Playe1rTrigge1rEven1t'):FireServer(unpack(v228))
                        end

                        task.wait(0.1)
                    end
                end

                task.wait(3)
            end
        end
    end
    if not p220 and p221 == nil and __001_Lots:FindFirstChild(v222) then
        local v229 = _Players
        local v230, v231, v232 = ipairs(v229:GetPlayers())

        while true do
            local v233

            v232, v233 = v230(v231, v232)

            if v232 == nil then
                break
            end
            if v233 and (v233.Name ~= _LocalPlayer.Name and not table.find(u2, v233.Name)) then
                local v234 = {
                    'BanPlayerFromHouse',
                    v233,
                    v233.Character,
                }

                _ReplicatedStorage.RE:FindFirstChild('1Playe1rTrigge1rEven1t'):FireServer(unpack(v234))
                task.wait(0.1)
            end
        end
    end
end
function u1.PullCar(p235, p236)
    getgenv().RaelHubPullCarValue = p236

    if shared.Character then
        local v237 = workspace.Vehicles:FindFirstChild(p235)
        local _HumanoidRootPart3 = shared.Character:FindFirstChild('HumanoidRootPart')
        local _Position = _HumanoidRootPart3.Position

        if v237 and getgenv().RaelHubPullCarValue then
            local v240, v241, v242 = ipairs(v237:GetDescendants())
            local v243 = nil

            while true do
                local v244

                v242, v244 = v240(v241, v242)

                if v242 == nil then
                    break
                end
                if v244.Name == 'VehicleSeat' then
                    v243 = v244
                end
            end
            while getgenv().RaelHubPullCarValue and not CheckPlayerSitting(v243, _LocalPlayer.Name) do
                _HumanoidRootPart3.CFrame = CFrame.new(v243.Position)

                task.wait(0.5)
            end

            task.wait(0.5)

            if getgenv().RaelHubPullCarValue then
                v237:SetPrimaryPartCFrame(CFrame.new(_Position))
            end
        end
    end
end
function u1.NoSeatVehicles(p245)
    getgenv().NoSeatVehicles = p245

    local function u257(p246)
        local v247 = _Vehicles
        local v248, v249, v250 = ipairs(v247:GetChildren())

        while true do
            local v251

            v250, v251 = v248(v249, v250)

            if v250 == nil then
                break
            end

            local _Body = v251:FindFirstChild('Body', true)

            if _Body then
                local v253, v254, v255 = ipairs(_Body:GetChildren())

                while true do
                    local v256

                    v255, v256 = v253(v254, v255)

                    if v255 == nil then
                        break
                    end
                    if v256:IsA('VehicleSeat') or v256:IsA('Seat') then
                        v256.CanTouch = p246
                    end
                end
            end
        end
    end

    task.spawn(function()
        while getgenv().NoSeatVehicles do
            u257(false)
            task.wait()
        end

        u257(true)
    end)
end
function u1.NoSeatTool(p258)
    getgenv().NoSeatTool = p258

    local function u274(p259)
        local _Players4 = game:GetService('Players')
        local v261, v262, v263 = ipairs(_Players4:GetPlayers())

        while true do
            local v264

            v263, v264 = v261(v262, v263)

            if v263 == nil then
                break
            end

            local _Character3 = v264.Character

            if _Character3 then
                local v266, v267, v268 = ipairs(_Character3:GetChildren())

                while true do
                    local v269

                    v268, v269 = v266(v267, v268)

                    if v268 == nil then
                        break
                    end
                    if v269:IsA('Tool') then
                        local v270, v271, v272 = ipairs(v269:GetChildren())

                        while true do
                            local v273

                            v272, v273 = v270(v271, v272)

                            if v272 == nil then
                                break
                            end
                            if v273:IsA('Seat') then
                                v273.CanTouch = p259
                            end
                        end
                    end
                end
            end
        end
    end

    task.spawn(function()
        while getgenv().NoSeatTool do
            u274(false)
            task.wait()
        end

        u274(true)
    end)
end
function u1.DontSitDown(p275)
    getgenv().DontSitDown = p275

    local function u281(p276)
        if _LocalPlayer.Character then
            local v277, v278, v279 = ipairs(_LocalPlayer.Character:GetChildren())

            while true do
                local v280

                v279, v280 = v277(v278, v279)

                if v279 == nil then
                    break
                end
                if v280:IsA('BasePart') then
                    v280.CanTouch = p276
                end
            end
        end
    end

    task.spawn(function()
        while getgenv().DontSitDown do
            u281(false)
            task.wait()
        end

        u281(true)
    end)
end
function GoToTheVehicle(p282)
    local _TypeVehicle = p282.TypeVehicle
    local _NameVehicle = p282.NameVehicle
    local _CFrameVehicle = p282.CFrameVehicle
    local _HumanoidRootPart4 = shared.Character:FindFirstChild('HumanoidRootPart')
    local __1Ca1r = _ReplicatedStorage:FindFirstChild('1Ca1r', true)
    local __1Ca1r2 = _ReplicatedStorage:FindFirstChild('1Ca1r', true)

    if _HumanoidRootPart4 and (__1Ca1r and getgenv().TrollSystemWithVehicle) then
        local function v289()
            __1Ca1r2:FireServer('DeleteAllVehicles')
            task.wait(0.3)

            shared.Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
            shared.Character.HumanoidRootPart.RotVelocity = Vector3.new(0, 0, 0)
            shared.Character.HumanoidRootPart.CFrame = _G.SaveYourPosition
        end

        _G.SaveYourPosition = _HumanoidRootPart4.CFrame
        _HumanoidRootPart4.CFrame = _CFrameVehicle

        task.wait(0.3)

        if not getgenv().TrollSystemWithVehicle then
            v289()

            return nil
        end

        repeat
            _ReplicatedStorage.RE:FindFirstChild('1Ca1r'):FireServer(_TypeVehicle, _NameVehicle)
            task.wait(0.3)
        until _Vehicles:FindFirstChild(u11) or not getgenv().TrollSystemWithVehicle

        task.wait(1)

        if not getgenv().TrollSystemWithVehicle then
            v289()

            return nil
        end

        local v290 = _Vehicles:FindFirstChild(u11)
        local v291 = v290 and v290:FindFirstChild('VehicleSeat', true)

        if v291 then
            repeat
                task.wait(0.2)

                _HumanoidRootPart4.CFrame = CFrame.new(v291.Position)
            until CheckPlayerSitting(v291, _LocalPlayer.Name)

            return true
        end
    end
end
function GoToTargetVehicle(p292)
    local v293 = workspace:FindFirstChild(p292)
    local v294 = _Vehicles:FindFirstChild(u11)

    if v293 and v294 then
        local __1Ca1r3 = _ReplicatedStorage:FindFirstChild('1Ca1r', true)
        local _HumanoidRootPart5 = v293:FindFirstChild('HumanoidRootPart')
        local _Body2 = v294:FindFirstChild('Body', true)
        local v298, v299, v300 = ipairs(v294:GetDescendants())
        local v301 = 0
        local v302 = 0
        local v303 = 0
        local v304 = 0

        while true do
            local v305

            v300, v305 = v298(v299, v300)

            if v300 == nil then
                break
            end
            if v305:IsA('BasePart') then
                v305.CanCollide = false
            end
        end

        if _HumanoidRootPart5 and (_Body2 and __1Ca1r3) then
            _G.GetTargetVehicleValue = true

            while _G.GetTargetVehicleValue and getgenv().TrollSystemWithVehicle do
                task.wait()

                v301 = v301 + math.rad(10)

                local v306 = 10
                local v307 = math.cos(v301) * v306
                local v308 = math.sin(v301) * v306
                local v309 = _HumanoidRootPart5.Position + Vector3.new(v307, 0, v308)

                v302 = v302 + math.rad(30)
                v303 = v303 + math.rad(30)
                v304 = v304 + math.rad(30)

                v294:SetPrimaryPartCFrame(CFrame.new(v309) * CFrame.Angles(v302, v303, v304))

                local v310, v311, v312 = ipairs(_Body2:GetChildren())

                while true do
                    local v313

                    v312, v313 = v310(v311, v312)

                    if v312 == nil then
                        break
                    end
                    if v313:IsA('Seat') and CheckPlayerSitting(v313, p292) then
                        _G.GetTargetVehicleValue = false

                        return _HumanoidRootPart5
                    end
                end
            end

            if not getgenv().TrollSystemWithVehicle then
                __1Ca1r3:FireServer('DeleteAllVehicles')
                task.wait(0.5)

                shared.Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
                shared.Character.HumanoidRootPart.RotVelocity = Vector3.new(0, 0, 0)
                shared.Character.HumanoidRootPart.CFrame = _G.SaveYourPosition

                return nil
            end
        end
    end
end
function FlingPlayerWithVehicle(p314)
    local v315 = _Vehicles:FindFirstChild(u11)
    local _HumanoidRootPart6 = shared.Character:FindFirstChild('HumanoidRootPart')
    local __1Ca1r4 = _ReplicatedStorage:FindFirstChild('1Ca1r', true)

    if v315 and __1Ca1r4 then
        local _VehicleSeat2 = v315:FindFirstChild('VehicleSeat', true)

        if not (_VehicleSeat2 and (_HumanoidRootPart6 and getgenv().TrollSystemWithVehicle)) then
            __1Ca1r4:FireServer('DeleteAllVehicles')
            task.wait(0.5)

            shared.Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
            shared.Character.HumanoidRootPart.RotVelocity = Vector3.new(0, 0, 0)
            shared.Character.HumanoidRootPart.CFrame = _G.SaveYourPosition

            return nil
        end

        local _BodyGyro = Instance.new('BodyGyro')

        _BodyGyro.Parent = v315.PrimaryPart
        _BodyGyro.MaxTorque = Vector3.new(1000000000, 1000000000, 1000000000)
        _BodyGyro.P = 1000000000
        _BodyGyro.CFrame = CFrame.Angles(math.rad(math.random(-180, 180)), math.rad(math.random(-180, 180)), math.rad(math.random(-180, 180)))

        local v320 = math.rad(math.random(-45, 45))
        local v321 = math.rad(math.random(-45, 45))
        local _Unit = Vector3.new(math.sin(v320) * math.cos(v321), 1, math.sin(v321)).Unit
        local _BodyVelocity = Instance.new('BodyVelocity')

        _BodyVelocity.Parent = v315.PrimaryPart
        _BodyVelocity.Velocity = _Unit * 1000000000
        _BodyVelocity.MaxForce = Vector3.new(1000000000, 1000000000, 1000000000)

        task.wait(0.3)
        _VehicleSeat2:Destroy()
        task.wait(0.2)

        _HumanoidRootPart6.Velocity = Vector3.new(0, 0, 0)
        _HumanoidRootPart6.RotVelocity = Vector3.new(0, 0, 0)
        _HumanoidRootPart6.CFrame = _G.SaveYourPosition

        task.wait(1)
        __1Ca1r4:FireServer('DeleteAllVehicles')

        getgenv().TrollSystemWithVehicle = false

        if p314 then
            p314()
        end
    end
end
function KillPlayerWithVehicle(p324)
    local v325 = _Vehicles:FindFirstChild(u11)

    shared.Character:FindFirstChild('HumanoidRootPart')

    local __1Ca1r5 = _ReplicatedStorage:FindFirstChild('1Ca1r', true)

    if not (v325 and (__1Ca1r5 and getgenv().TrollSystemWithVehicle)) then
        __1Ca1r5:FireServer('DeleteAllVehicles')
        task.wait(0.5)

        shared.Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
        shared.Character.HumanoidRootPart.RotVelocity = Vector3.new(0, 0, 0)
        shared.Character.HumanoidRootPart.CFrame = _G.SaveYourPosition

        return nil
    end

    v325:MoveTo(Vector3.new(-70.26860046386719, -800, -60.77721405029297))
    task.wait(1)
    task.spawn(function()
        _ReplicatedStorage.RE:FindFirstChild('1Ca1r'):FireServer('DeleteAllVehicles')
    end)

    shared.Character.HumanoidRootPart.CFrame = _G.SaveYourPosition
    getgenv().TrollSystemWithVehicle = false

    if p324 then
        p324()
    end
end
function PullPlayerWithVehicle(p327)
    local v328 = _Vehicles:FindFirstChild(u11)

    shared.Character:FindFirstChild('HumanoidRootPart')

    local __1Ca1r6 = _ReplicatedStorage:FindFirstChild('1Ca1r', true)

    if not (v328 and (__1Ca1r6 and getgenv().TrollSystemWithVehicle)) then
        __1Ca1r6:FireServer('DeleteAllVehicles')
        task.wait(0.5)

        shared.Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
        shared.Character.HumanoidRootPart.RotVelocity = Vector3.new(0, 0, 0)
        shared.Character.HumanoidRootPart.CFrame = _G.SaveYourPosition

        return nil
    end

    v328:SetPrimaryPartCFrame(_G.SaveYourPosition)
    task.wait(1)
    task.spawn(function()
        __1Ca1r6:FireServer('DeleteAllVehicles')
    end)

    getgenv().TrollSystemWithVehicle = false

    if p327 then
        p327()
    end
end
function u1.KillPlayerWithBus(p330, p331, p332)
    getgenv().TrollSystemWithVehicle = p331

    if GoToTheVehicle({
        TypeVehicle = 'PickingCar',
        NameVehicle = 'SchoolBus',
        CFrameVehicle = CFrame.new(1130.1878662109375, 75.99999237060547, -1091.9298095703125),
    }) and GoToTargetVehicle(p330) then
        KillPlayerWithVehicle(p332)
    end
end
function u1.PullPlayerWithBus(p333, p334, p335)
    getgenv().TrollSystemWithVehicle = p334

    if GoToTheVehicle({
        TypeVehicle = 'PickingCar',
        NameVehicle = 'SchoolBus',
        CFrameVehicle = CFrame.new(1130.1878662109375, 75.99999237060547, -1091.9298095703125),
    }) and GoToTargetVehicle(p333) then
        PullPlayerWithVehicle(p335)
    end
end
function u1.FlingPlayerWithBus(p336, p337, p338)
    getgenv().TrollSystemWithVehicle = p337

    if GoToTheVehicle({
        TypeVehicle = 'PickingCar',
        NameVehicle = 'SchoolBus',
        CFrameVehicle = CFrame.new(1130.1878662109375, 75.99999237060547, -1091.9298095703125),
    }) and GoToTargetVehicle(p336) then
        FlingPlayerWithVehicle(p338)
    end
end
function u1.FlingPlayerWithBoat(p339, p340, p341)
    getgenv().TrollSystemWithVehicle = p340

    if GoToTheVehicle({
        TypeVehicle = 'PickingBoat',
        NameVehicle = 'MilitaryBoatFree',
        CFrameVehicle = CFrame.new(1754, -2, 58),
    }) and GoToTargetVehicle(p339) then
        FlingPlayerWithVehicle(p341)
    end
end
function u1.FlingPlayerWithCouch(p342, p343, p344)
    getgenv().TrollSystemWithCouch = p343

    task.spawn(function()
        local u345 = workspace:FindFirstChild(p342)

        if shared.Character and u345 then
            _G.SaveYourPosition = shared.Character.HumanoidRootPart.CFrame

            local function u346()
                return _LocalPlayer.Backpack:FindFirstChild('Couch')
            end
            local function u347()
                if shared.Character then
                    return shared.Character:FindFirstChild('Couch')
                else
                    return nil
                end
            end
            local function v350()
                local _Humanoid7 = shared.Character:FindFirstChild('Humanoid')
                local v349 = u346()

                if v349 and _Humanoid7 then
                    _Humanoid7:EquipTool(v349)
                    task.wait(0.5)
                end
            end
            local function v372()
                if u347() then
                    local _HumanoidRootPart7 = shared.Character:FindFirstChild('HumanoidRootPart')
                    local _HumanoidRootPart8 = u345:FindFirstChild('HumanoidRootPart')
                    local _Humanoid8 = u345:FindFirstChild('Humanoid')
                    local v354 = 0
                    local v355 = 0
                    local v356 = 0
                    local v357 = 0

                    if _HumanoidRootPart7 and (_HumanoidRootPart8 and _Humanoid8) then
                        _G.GetTargetCouchValue = true

                        while _G.GetTargetCouchValue and getgenv().TrollSystemWithCouch do
                            local v358 = _Humanoid8.MoveDirection.Magnitude <= 0 and 2 or 8

                            task.wait()

                            v354 = v354 + math.rad(10)

                            local _Couch = shared.Character:FindFirstChild('Couch')
                            local v360 = math.cos(v354) * v358
                            local v361 = math.sin(v354) * v358
                            local v362 = _HumanoidRootPart8.Position + Vector3.new(v360, -3, v361)

                            v355 = v355 + math.rad(30)
                            v356 = v356 + math.rad(30)
                            v357 = v357 + math.rad(30)
                            _HumanoidRootPart7.CFrame = CFrame.new(v362) * CFrame.Angles(v355, v356, v357)

                            if _Couch then
                                local v363, v364, v365 = ipairs(_Couch:GetChildren())

                                while true do
                                    local v366

                                    v365, v366 = v363(v364, v365)

                                    if v365 == nil then
                                        break
                                    end
                                    if v366:IsA('Seat') and CheckPlayerSitting(v366, p342) then
                                        _G.GetTargetCouchValue = false
                                    end
                                end
                            end
                        end

                        if getgenv().TrollSystemWithCouch then
                            local _BodyGyro2 = Instance.new('BodyGyro')

                            _BodyGyro2.Parent = _HumanoidRootPart7
                            _BodyGyro2.MaxTorque = Vector3.new(1000000000, 1000000000, 1000000000)
                            _BodyGyro2.P = 1000000000
                            _BodyGyro2.CFrame = CFrame.Angles(math.rad(math.random(-180, 180)), math.rad(math.random(-180, 180)), math.rad(math.random(-180, 180)))

                            local v368 = math.rad(math.random(-45, 45))
                            local v369 = math.rad(math.random(-45, 45))
                            local _Unit2 = Vector3.new(math.sin(v368) * math.cos(v369), 1, math.sin(v369)).Unit
                            local _BodyVelocity2 = Instance.new('BodyVelocity')

                            _BodyVelocity2.Parent = _HumanoidRootPart7
                            _BodyVelocity2.Velocity = _Unit2 * 1000000000
                            _BodyVelocity2.MaxForce = Vector3.new(1000000000, 1000000000, 1000000000)

                            task.wait(0.3)
                            _BodyGyro2:Destroy()
                            _BodyVelocity2:Destroy()
                            _ReplicatedStorage.RE:FindFirstChild('1Clea1rTool1s'):FireServer('PlayerWantsToDeleteTool', 'Couch')
                            task.wait(0.2)

                            _HumanoidRootPart7.Velocity = Vector3.new(0, 0, 0)
                            _HumanoidRootPart7.RotVelocity = Vector3.new(0, 0, 0)
                            _HumanoidRootPart7.CFrame = _G.SaveYourPosition
                            getgenv().TrollSystemWithCouch = false

                            if p344 then
                                p344()
                            end
                        else
                            _ReplicatedStorage.RE:FindFirstChild('1Clea1rTool1s'):FireServer('PlayerWantsToDeleteTool', 'Couch')

                            _HumanoidRootPart7.CFrame = _G.SaveYourPosition
                        end
                    end
                else
                    warn("[Erro] You don't have the sofa equipped!")
                end
            end

            if u346() or (u347() or not getgenv().TrollSystemWithCouch) then
                if u346() and (not u347() and getgenv().TrollSystemWithCouch) then
                    v350()
                    v372()
                elseif not u346() and (u347() and getgenv().TrollSystemWithCouch) then
                    v372()
                end
            else
                _ReplicatedStorage.RE:FindFirstChild('1Too1l'):InvokeServer('PickingTools', 'Couch')
                v350()
                v372()
            end
        else
            warn('[Erro] Your character does not exist')
        end
    end)
end
function u1.KillPlayerWithCouch(p373, p374, p375)
    getgenv().TrollSystemWithCouch = p374

    task.spawn(function()
        local u376 = workspace:FindFirstChild(p373)

        if shared.Character and u376 then
            _G.SaveYourPosition = shared.Character.HumanoidRootPart.CFrame

            local function u377()
                return _LocalPlayer.Backpack:FindFirstChild('Couch')
            end
            local function u378()
                if shared.Character then
                    return shared.Character:FindFirstChild('Couch')
                else
                    return nil
                end
            end
            local function v381()
                local _Humanoid9 = shared.Character:FindFirstChild('Humanoid')
                local v380 = u377()

                if v380 and _Humanoid9 then
                    _Humanoid9:EquipTool(v380)
                    task.wait(0.5)
                end
            end
            local function v398()
                if u378() then
                    local _HumanoidRootPart9 = shared.Character:FindFirstChild('HumanoidRootPart')
                    local _HumanoidRootPart10 = u376:FindFirstChild('HumanoidRootPart')
                    local _Humanoid10 = u376:FindFirstChild('Humanoid')
                    local v385 = 0
                    local v386 = 0
                    local v387 = 0
                    local v388 = 0

                    if _HumanoidRootPart9 and (_HumanoidRootPart10 and _Humanoid10) then
                        _G.GetTargetCouchValue = true

                        while _G.GetTargetCouchValue and getgenv().TrollSystemWithCouch do
                            local v389 = _Humanoid10.MoveDirection.Magnitude <= 0 and 2 or 8

                            task.wait()

                            v385 = v385 + math.rad(10)

                            local _Couch2 = shared.Character:FindFirstChild('Couch')
                            local v391 = math.cos(v385) * v389
                            local v392 = math.sin(v385) * v389
                            local v393 = _HumanoidRootPart10.Position + Vector3.new(v391, -3, v392)

                            v386 = v386 + math.rad(30)
                            v387 = v387 + math.rad(30)
                            v388 = v388 + math.rad(30)
                            _HumanoidRootPart9.CFrame = CFrame.new(v393) * CFrame.Angles(v386, v387, v388)

                            if _Couch2 then
                                local v394, v395, v396 = ipairs(_Couch2:GetChildren())

                                while true do
                                    local v397

                                    v396, v397 = v394(v395, v396)

                                    if v396 == nil then
                                        break
                                    end
                                    if v397:IsA('Seat') and CheckPlayerSitting(v397, p373) then
                                        _G.GetTargetCouchValue = false
                                    end
                                end
                            end
                        end

                        if getgenv().TrollSystemWithCouch then
                            _HumanoidRootPart9.CFrame = CFrame.new(-70.26860046386719, -800, -60.77721405029297)

                            task.wait(0.5)
                            task.spawn(function()
                                _ReplicatedStorage.RE:FindFirstChild('1Clea1rTool1s'):FireServer('PlayerWantsToDeleteTool', 'Couch')

                                _HumanoidRootPart9.CFrame = _G.SaveYourPosition
                                getgenv().TrollSystemWithCouch = false

                                if p375 then
                                    p375()
                                end
                            end)
                        else
                            _ReplicatedStorage.RE:FindFirstChild('1Clea1rTool1s'):FireServer('PlayerWantsToDeleteTool', 'Couch')

                            _HumanoidRootPart9.CFrame = _G.SaveYourPosition
                        end
                    end
                else
                    warn("[Erro] You don't have the sofa equipped!")
                end
            end

            if u377() or (u378() or not getgenv().TrollSystemWithCouch) then
                if u377() and (not u378() and getgenv().TrollSystemWithCouch) then
                    v381()
                    v398()
                elseif not u377() and (u378() and getgenv().TrollSystemWithCouch) then
                    v398()
                end
            else
                _ReplicatedStorage.RE:FindFirstChild('1Too1l'):InvokeServer('PickingTools', 'Couch')
                v381()
                v398()
            end
        else
            warn('[Erro] Your character does not exist')
        end
    end)
end
function u1.PullPlayerWithCouch(p399, p400, p401)
    getgenv().TrollSystemWithCouch = p400

    task.spawn(function()
        local u402 = workspace:FindFirstChild(p399)

        if shared.Character and u402 then
            _G.SaveYourPosition = shared.Character.HumanoidRootPart.CFrame

            local function u403()
                return _LocalPlayer.Backpack:FindFirstChild('Couch')
            end
            local function u404()
                if shared.Character then
                    return shared.Character:FindFirstChild('Couch')
                else
                    return nil
                end
            end
            local function v407()
                local _Humanoid11 = shared.Character:FindFirstChild('Humanoid')
                local v406 = u403()

                if v406 and _Humanoid11 then
                    _Humanoid11:EquipTool(v406)
                    task.wait(0.5)
                end
            end
            local function v424()
                if u404() then
                    local _HumanoidRootPart11 = shared.Character:FindFirstChild('HumanoidRootPart')
                    local _HumanoidRootPart12 = u402:FindFirstChild('HumanoidRootPart')
                    local _Humanoid12 = u402:FindFirstChild('Humanoid')
                    local v411 = 0
                    local v412 = 0
                    local v413 = 0
                    local v414 = 0

                    if _HumanoidRootPart11 and (_HumanoidRootPart12 and _Humanoid12) then
                        _G.GetTargetCouchValue = true

                        while _G.GetTargetCouchValue and getgenv().TrollSystemWithCouch do
                            local v415 = _Humanoid12.MoveDirection.Magnitude <= 0 and 2 or 8

                            task.wait()

                            v411 = v411 + math.rad(10)

                            local _Couch3 = shared.Character:FindFirstChild('Couch')
                            local v417 = math.cos(v411) * v415
                            local v418 = math.sin(v411) * v415
                            local v419 = _HumanoidRootPart12.Position + Vector3.new(v417, -3, v418)

                            v412 = v412 + math.rad(30)
                            v413 = v413 + math.rad(30)
                            v414 = v414 + math.rad(30)
                            _HumanoidRootPart11.CFrame = CFrame.new(v419) * CFrame.Angles(v412, v413, v414)

                            if _Couch3 then
                                local v420, v421, v422 = ipairs(_Couch3:GetChildren())

                                while true do
                                    local v423

                                    v422, v423 = v420(v421, v422)

                                    if v422 == nil then
                                        break
                                    end
                                    if v423:IsA('Seat') and CheckPlayerSitting(v423, p399) then
                                        _G.GetTargetCouchValue = false
                                    end
                                end
                            end
                        end

                        if getgenv().TrollSystemWithCouch then
                            _HumanoidRootPart11.CFrame = _G.SaveYourPosition

                            task.wait(0.5)
                            task.spawn(function()
                                _ReplicatedStorage.RE:FindFirstChild('1Clea1rTool1s'):FireServer('PlayerWantsToDeleteTool', 'Couch')

                                _HumanoidRootPart11.CFrame = _G.SaveYourPosition
                                getgenv().TrollSystemWithCouch = false

                                if p401 then
                                    p401()
                                end
                            end)
                        else
                            _ReplicatedStorage.RE:FindFirstChild('1Clea1rTool1s'):FireServer('PlayerWantsToDeleteTool', 'Couch')

                            _HumanoidRootPart11.CFrame = _G.SaveYourPosition
                        end
                    end
                else
                    warn("[Erro] You don't have the sofa equipped!")
                end
            end

            if u403() or (u404() or not getgenv().TrollSystemWithCouch) then
                if u403() and (not u404() and getgenv().TrollSystemWithCouch) then
                    v407()
                    v424()
                elseif not u403() and (u404() and getgenv().TrollSystemWithCouch) then
                    v424()
                end
            else
                _ReplicatedStorage.RE:FindFirstChild('1Too1l'):InvokeServer('PickingTools', 'Couch')
                v407()
                v424()
            end
        else
            warn('[Erro] Your character does not exist')
        end
    end)
end
function u1.AvatarInvisible()
    CopyAvatarPlayer(_LocalPlayer.Name)

    local v425 = {
        {
            102344834840946,
            70400527171038,
            376530220,
            0,
            0,
            134082579,
        },
    }

    _ChangeCharacterBody:InvokeServer(unpack(v425))
    _Wear:InvokeServer(111858803548721)
end

warn('Laelmano24 modules loaded successfully')

return u1
