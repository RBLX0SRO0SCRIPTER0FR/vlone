
if Key == nil or Key ~= 'Oswasjad109' then
    while true do
        wait(1)
    end
else
    local u1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
    local v2 = u1
    local v3 = u1.CreateWindow(v2, {
        Name = 'TbiGui Window - Beta',
        Icon = 0,
        LoadingTitle = 'TbiGui Interface',
        LoadingSubtitle = 'by tbi',
        Theme = 'Default',
        DisableRayfieldPrompts = false,
        DisableBuildWarnings = false,
        ConfigurationSaving = {
            Enabled = false,
            FolderName = nil,
            FileName = 'TBIGUI',
        },
        Discord = {
            Enabled = false,
            Invite = '',
            RememberJoins = true,
        },
        KeySystem = false,
        KeySettings = {
            Title = 'Untitled',
            Subtitle = 'Key System',
            Note = 'No method of obtaining the key is provided',
            FileName = 'Key',
            SaveKey = false,
            GrabKeyFromSite = true,
            Key = {
                'Hello',
                'hi',
            },
        },
    })

    function Notification(p4)
        u1:Notify({
            Title = 'Error',
            Content = p4,
            Duration = 3,
            Image = nil,
        })
    end
    function InfoNotification(p5)
        u1:Notify({
            Title = 'Info',
            Content = p5,
            Duration = 3,
            Image = nil,
        })
    end

    local _RunService = game:GetService('RunService')
    local _VirtualUser = game:service('VirtualUser')
    local _LocalPlayer = game.Players.LocalPlayer
    local _inventory = require(game.ReplicatedStorage.ClientModules.Core.ClientData).get_data()[_LocalPlayer.Name].inventory
    local _ = _inventory.pets

    PlayerPetsTabel = {}
    PlayersPets = {}
    FirstSelectedPet = 'None'
    SecondSelectedPet = 'None'

    local u10 = tick()
    local u11 = Vector3.new(200, 2, 200)
    local u12 = Color3.new(0.231373, 0.231373, 0.231373)
    local v13 = next
    local v14, v15 = getgc()
    local u16 = false
    local u17 = {ShootingStar = false}
    local u18 = 1
    local u19 = {
        PetAutofarm = false,
        AgePotionFarm = false,
    }
    local u20 = {
        SwitchOut = false,
        FarmAllPets = false,
    }
    local u21 = 50
    local u22 = 0
    local u23 = 'https://discord.gg/TFUD4S7z6q'
    local u24 = 2
    local u25 = nil
    local u26 = false
    local u27 = nil
    local u28 = false
    local u29 = false

    while true do
        local v30, v31 = v13(v14, v15)

        if v30 == nil then
            break
        end

        v15 = v30

        if type(v31) == 'function' and (islclosure(v31) and table.find(getconstants(v31), 'LocationAPI/SetLocation')) then
            u27 = v31
        end
    end

    local function u35(p32, p33, p34)
        get_thread_identity()
        set_thread_identity(2)
        u27(p32, p33, p34)
        set_thread_identity(7)
    end
    local function u36()
        if workspace.HouseInteriors.blueprint:FindFirstChildWhichIsA('Model') then
            return workspace.HouseInteriors.blueprint:FindFirstChildWhichIsA('Model').Name
        else
            return false
        end
    end
    local function u37()
        if workspace.Interiors:FindFirstChildWhichIsA('Model') then
            if string.find(workspace.Interiors:FindFirstChildWhichIsA('Model').Name, 'MainMap') or string.find(workspace.Interiors:FindFirstChildWhichIsA('Model').Name, 'Neighborhood') then
                return false
            else
                return workspace.Interiors:FindFirstChildWhichIsA('Model').Name
            end
        else
            return false
        end
    end
    local function u38()
        if workspace.Interiors:FindFirstChildWhichIsA('Model') then
            if string.find(workspace.Interiors:FindFirstChildWhichIsA('Model').Name, 'MainMap') then
                return workspace.Interiors:FindFirstChildWhichIsA('Model').Name
            else
                return false
            end
        else
            return false
        end
    end
    local function u39()
        if workspace.Interiors:FindFirstChildWhichIsA('Model') then
            if string.find(workspace.Interiors:FindFirstChildWhichIsA('Model').Name, 'Neighborhood') then
                return workspace.Interiors:FindFirstChildWhichIsA('Model').Name
            else
                return false
            end
        else
            return false
        end
    end
    local function u41(p40)
        if u37() == p40 then
            return true
        end

        u35(p40, 'MainDoor', {})

        while u37() ~= p40 do
            wait()
        end

        return u36() and true or false
    end
    local function u42()
        u35('MainMap', 'Neighborhood/MainDoor', {})

        while not u38() do
            wait()
        end

        return u38() and true or false
    end
    local function u43()
        u35('housing', 'MainDoor', {house_owner = _LocalPlayer})

        while not u36() do
            wait()
        end

        return u36() and true or false
    end
    local function u44()
        u35('Neighborhood', 'MainDoor', {})

        while not u39() do
            wait()
        end

        return u39() and true or false
    end

    function GetNumberBeforeEqual(p45)
        return string.match(p45, '^(%d+)')
    end
    function GetIdBeforeMinus(p46)
        return string.match(p46, '^(.-)-')
    end
    function getLastSegment(p47)
        return string.match(p47, '.*/(.*)')
    end
    function extractName(p48)
        local v49 = string.find(p48, '!')
        local v50 = string.find(p48, '::')

        if v49 then
            return string.sub(p48, 1, v49 - 1)
        end
        if v50 then
            local _ = string.sub
            local _ = v50 - 1
        end

        return p48
    end
    function CheckIfOtherAutofarm(p51)
        local v52, v53, v54 = pairs(u19)

        while true do
            local v55

            v54, v55 = v52(v53, v54)

            if v54 == nil then
                break
            end
            if v54 ~= p51 and v55 == true then
                return true
            end
        end

        return false
    end
    function CheckIfOtherExtra(p56)
        local v57, v58, v59 = pairs(u20)

        while true do
            local v60

            v59, v60 = v57(v58, v59)

            if v59 == nil then
                break
            end
            if v59 ~= p56 and v60 == true then
                return true
            end
        end

        return false
    end
    function GetPetNeeds(p61)
        local _ailments = require(game.ReplicatedStorage.Fsys).load('ClientData').get_server(game.Players.LocalPlayer, 'ailments_manager').ailments
        local v63, v64, v65 = pairs(_ailments)
        local v66 = {}

        while true do
            local v67

            v65, v67 = v63(v64, v65)

            if v65 == nil then
                break
            end
            if v65 == p61 then
                local v68, v69, v70 = pairs(v67)

                while true do
                    local v71

                    v70, v71 = v68(v69, v70)

                    if v70 == nil then
                        break
                    end

                    local v72, v73, v74 = pairs(v71)
                    local v75 = v70

                    while true do
                        local v76

                        v74, v76 = v72(v73, v74)

                        if v74 == nil then
                            break
                        end

                        v66[v71.kind] = {Id = v75}
                    end
                end
            end
        end

        return v66
    end
    function GetPlayerInterior()
        if workspace:FindFirstChild('HouseInteriors').furniture:FindFirstChildWhichIsA('Folder') then
            if string.find(workspace:FindFirstChild('HouseInteriors').furniture:FindFirstChildWhichIsA('Folder').Name, _LocalPlayer.Name) then
                return 'House'
            elseif workspace.Interiors:FindFirstChildWhichIsA('Model') then
                return extractName(workspace.Interiors:FindFirstChildWhichIsA('Model').Name)
            else
                return nil
            end
        elseif workspace.Interiors:FindFirstChildWhichIsA('Model') then
            return extractName(workspace.Interiors:FindFirstChildWhichIsA('Model').Name)
        else
            return nil
        end
    end
    function GetCurrentPet(p77)
        local v78 = next
        local v79, v80 = require(game.ReplicatedStorage.ClientModules.Game.PetEntities.PetEntityManager).get_local_owned_pet_entities()

        while true do
            local v81

            v80, v81 = v78(v79, v80)

            if v80 == nil then
                break
            end
            if string.find(v81.unique_id, p77, 1, true) then
                return v81
            end
        end
    end
    function GetFurniture(p82)
        local _HouseInteriors = workspace:WaitForChild('HouseInteriors')
        local v84, v85, v86 = pairs(_HouseInteriors:WaitForChild('furniture'):GetChildren())

        while true do
            local v87

            v86, v87 = v84(v85, v86)

            if v86 == nil then
                break
            end

            task.wait()

            local v88, v89, v90 = pairs(v87:GetChildren())

            while true do
                local v91

                v90, v91 = v88(v89, v90)

                if v90 == nil then
                    break
                end

                task.wait()

                if v91.Name == p82 then
                    return getLastSegment(v87.Name)
                end
            end
        end

        return false
    end
    function EquipPet(p92)
        require(game.ReplicatedStorage.Fsys).load('RouterClient').get('ToolAPI/Equip'):InvokeServer(unpack({
            p92,
            {
                equip_as_last = false,
                use_sound_delay = true,
            },
        }))

        local v93 = tick()
        local v94 = false

        task.wait(0.1)

        local _pets = require(game.ReplicatedStorage.Fsys).load('ClientData').get_data()[game.Players.LocalPlayer.Name].equip_manager.pets
        local v96, v97, v98 = pairs(_pets)

        if v99.unique == p92 then
            v94 = true
        end

        local v99

        v98, v99 = v96(v97, v98)

        if v98 ~= nil then
        end
        if v94 or (tick() - v93 >= 10 or not (u19.PetAutofarm or u19.AgePotionFarm)) then
            return
        end
    end
    function UnequipPet(p100)
        local v101 = {
            p100,
            {
                equip_as_last = false,
                use_sound_delay = true,
            },
        }

        require(game.ReplicatedStorage.Fsys).load('RouterClient').get('ToolAPI/Unequip'):InvokeServer(unpack(v101))
    end
    function UnequipAllPets()
        local _pets2 = require(game.ReplicatedStorage.Fsys).load('ClientData').get_data()[game.Players.LocalPlayer.Name].equip_manager.pets
        local v103, v104, v105 = pairs(_pets2)

        while true do
            local v106

            v105, v106 = v103(v104, v105)

            if v105 == nil then
                break
            end
            if v106.unique then
                UnequipPet(v106.unique)
            end
        end
    end
    function GetPetAge(p107)
        local _pets3 = require(game.ReplicatedStorage.ClientModules.Core.ClientData).get_data()[_LocalPlayer.Name].inventory.pets
        local v109, v110, v111 = pairs(_pets3)

        while true do
            local v112

            v111, v112 = v109(v110, v111)

            if v111 == nil then
                break
            end
            if v111 == p107 and v112.properties then
                return v112.properties.age
            end
        end

        return false
    end
    function RemovePetBcDone(_, p113)
        if u20.SwitchOut then
            UpdatePetDropdown()

            if p113 == 1 then
                local v114, v115, v116 = pairs(PlayersPets)

                while true do
                    local v117

                    v116, v117 = v114(v115, v116)

                    if v116 == nil then
                        break
                    end
                    if (not PlayersPets[FirstSelectedPet] or (not PlayersPets[FirstSelectedPet].id or v117.id ~= PlayersPets[FirstSelectedPet].id)) and ((not PlayersPets[SecondSelectedPet] or (not PlayersPets[SecondSelectedPet].id or v117.id ~= PlayersPets[SecondSelectedPet].id)) and (v117.kind == PlayersPets[FirstSelectedPet].kind and (v117.age < 6 and p113 == 1))) then
                        FirstSelectedPet = v116

                        UpdatePlayerPets()

                        return
                    end
                end

                if p113 == 1 then
                    FirstSelectedPet = 'None'

                    UpdatePlayerPets()

                    return
                end
            elseif p113 == 2 then
                local v118, v119, v120 = pairs(PlayersPets)

                while true do
                    local v121

                    v120, v121 = v118(v119, v120)

                    if v120 == nil then
                        break
                    end
                    if (not PlayersPets[FirstSelectedPet] or (not PlayersPets[FirstSelectedPet].id or v121.id ~= PlayersPets[FirstSelectedPet].id)) and ((not PlayersPets[SecondSelectedPet] or (not PlayersPets[SecondSelectedPet].id or v121.id ~= PlayersPets[SecondSelectedPet].id)) and (v121.kind == PlayersPets[SecondSelectedPet].kind and (v121.age < 6 and p113 == 2))) then
                        SecondSelectedPet = v120

                        UpdatePlayerPets()

                        return
                    end
                end

                if p113 == 2 then
                    SecondSelectedPet = 'None'

                    UpdatePlayerPets()

                    return
                end
            end
            if p113 == 1 then
                FirstSelectedPet = 'None'
            elseif p113 == 2 then
                SecondSelectedPet = 'None'
            end

            UpdatePlayerPets()
        elseif u20.FarmAllPets then
            UpdatePetDropdown()

            if p113 == 1 then
                local v122, v123, v124 = pairs(PlayersPets)

                while true do
                    local v125

                    v124, v125 = v122(v123, v124)

                    if v124 == nil then
                        break
                    end
                    if (not PlayersPets[FirstSelectedPet] or (not PlayersPets[FirstSelectedPet].id or v125.id ~= PlayersPets[FirstSelectedPet].id)) and ((not PlayersPets[SecondSelectedPet] or (not PlayersPets[SecondSelectedPet].id or v125.id ~= PlayersPets[SecondSelectedPet].id)) and (v125.age < 6 and p113 == 1)) then
                        FirstSelectedPet = v124

                        UpdatePlayerPets()

                        return
                    end
                end

                if p113 == 1 then
                    FirstSelectedPet = 'None'

                    UpdatePlayerPets()

                    return
                end
            elseif p113 == 2 then
                local v126, v127, v128 = pairs(PlayersPets)

                while true do
                    local v129

                    v128, v129 = v126(v127, v128)

                    if v128 == nil then
                        break
                    end
                    if (not PlayersPets[FirstSelectedPet] or (not PlayersPets[FirstSelectedPet].id or v129.id ~= PlayersPets[FirstSelectedPet].id)) and ((not PlayersPets[SecondSelectedPet] or (not PlayersPets[SecondSelectedPet].id or v129.id ~= PlayersPets[SecondSelectedPet].id)) and (v129.age < 6 and p113 == 2)) then
                        SecondSelectedPet = v128

                        UpdatePlayerPets()

                        return
                    end
                end

                if p113 == 2 then
                    SecondSelectedPet = 'None'

                    UpdatePlayerPets()

                    return
                end
            end
        else
            if p113 == 1 then
                FirstSelectedPet = 'None'
            elseif p113 == 2 then
                SecondSelectedPet = 'None'
            end

            UpdatePlayerPets()
        end
    end
    function UpdatePlayerPets()
        UnequipAllPets()

        if FirstSelectedPet ~= 'None' then
            EquipPet(PlayersPets[FirstSelectedPet].id)
        end
        if SecondSelectedPet ~= 'None' then
            EquipPet(PlayersPets[SecondSelectedPet].id)
        end
    end
    function ResetPlayerPets()
        if FirstSelectedPet ~= 'None' then
            FirstSelectedPet = 'None'

            FirstPetDropdown:Set({
                'None',
            })
        end
        if SecondSelectedPet ~= 'None' then
            SecondSelectedPet = 'None'

            SecondPetDropdown:Set({
                'None',
            })
        end
    end
    function CheckPlayerHouseLocked()
        task.spawn(function()
            while true do
                repeat
                    task.wait(0.3)
                until require(game.ReplicatedStorage.ClientModules.Game.HouseClient).is_door_locked()

                require(game.ReplicatedStorage.Fsys).load('RouterClient').get('HousingAPI/SetDoorLocked'):InvokeServer(unpack({false}))
                InfoNotification('Unlocked house! The house must be unlocked for the script to work properly')
            end
        end)
    end

    CheckPlayerHouseLocked()

    local function u141(p130)
        local u131 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
        local _Humanoid = u131:WaitForChild('Humanoid')

        if p130 then
            if u28 then
                return
            end

            u28 = true

            local function u137(p133, p134)
                local v135 = math.cos(p134) * u21
                local v136 = math.sin(p134) * u21

                return p133 + Vector3.new(v135, 0, v136)
            end

            local _Position = u131.PrimaryPart.Position
            local u139 = 0

            _RunService:BindToRenderStep('CircleMovement', Enum.RenderPriority.Character.Value, function(p140)
                if u28 then
                    u22 = u22 + u24 * p140

                    _Humanoid:MoveTo((u137(_Position, u22)))

                    _Position = u131.PrimaryPart.Position
                    u139 = u139 + p140

                    if u18 <= u139 then
                        _Humanoid.Jump = true
                        u139 = 0
                    end
                end
            end)
        else
            u28 = false

            _RunService:UnbindFromRenderStep('CircleMovement')
            _Humanoid:Move(Vector3.new(0, 0, 0), false)
            _Humanoid:MoveTo(u131.PrimaryPart.Position)
            task.spawn(function()
                task.wait(0.1)

                _Humanoid.Jump = true
            end)
        end
    end

    function updatePlatformForLocalPlayer()
        if _LocalPlayer and _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
            local _HumanoidRootPart = _LocalPlayer.Character.HumanoidRootPart

            if workspace:FindFirstChild('PlayerPlatform') then
                u25 = workspace:FindFirstChild('PlayerPlatform')
            end
            if not (u25 or workspace:FindFirstChild('PlayerPlatform')) then
                u25 = Instance.new('Part')
                u25.Size = u11
                u25.Color = u12
                u25.Anchored = true
                u25.CanCollide = true
                u25.Name = 'PlayerPlatform'
                u25.Parent = workspace
            end
            if math.abs(u25.Position.Y - (_HumanoidRootPart.Position.Y - (_HumanoidRootPart.Size.Y / 2 + u25.Size.Y / 2) - 2)) > 10 then
                u25.Position = _HumanoidRootPart.Position - Vector3.new(0, _HumanoidRootPart.Size.Y / 2 + u25.Size.Y / 2 + 2, 0)
            end

            u25.Color = u12
        end
    end
    function SetPlatformForPlayer(p143)
        u26 = p143

        if u26 then
            spawn(function()
                while u26 do
                    updatePlatformForLocalPlayer()
                    task.wait(0.5)
                end
            end)
        end
    end
    function DeleteAllPlatforms()
        local v144, v145, v146 = pairs(workspace:GetChildren())

        while true do
            local v147

            v146, v147 = v144(v145, v146)

            if v146 == nil then
                break
            end
            if v147:IsA('Part') and v147.Name == 'PlayerPlatform' then
                v147:Destroy()
            end
        end

        u25 = nil
    end

    local u148 = false

    function SetDropDown(p149)
        u148 = true

        if p149 == '1' then
            wait(0.2)
            Notification('Dont select the same Pet')
            FirstPetDropdown:Set({
                'None',
            })

            FirstSelectedPet = 'None'
        end
        if p149 == '2' then
            wait(0.2)
            Notification('Dont select the same Pet')
            SecondPetDropdown:Set({
                'None',
            })

            SecondSelectedPet = 'None'
        end
        if p149 == '3' then
            wait(0.2)
            Notification('Please select Main Pet first')
            SecondPetDropdown:Set({
                'None',
            })

            SecondSelectedPet = 'None'
        end
        if p149 == '4' then
            wait(0.2)
            Notification('You dont have 2x pets equip')
            SecondPetDropdown:Set({
                'None',
            })

            SecondSelectedPet = 'None'
        end

        u148 = false
    end
    function UpdatePetDropdown()
        PlayersPets = {}
        PlayerPetsTabel = {}

        local _pets4 = require(game.ReplicatedStorage.ClientModules.Core.ClientData).get_data()[_LocalPlayer.Name].inventory.pets
        local v151, v152, v153 = pairs(_pets4)
        local v154 = 1

        while true do
            local v155

            v153, v155 = v151(v152, v153)

            if v153 == nil then
                break
            end

            task.wait()

            if v155.id ~= 'practice_dog' then
                table.insert(PlayerPetsTabel, v154 .. '=' .. v155.id .. ': ' .. v155.properties.age)

                PlayersPets[v154] = {
                    id = v153,
                    kind = v155.id,
                    age = v155.properties.age,
                }
                v154 = v154 + 1
            end
        end

        FirstPetDropdown:Refresh(PlayerPetsTabel)
        SecondPetDropdown:Refresh(PlayerPetsTabel)
    end

    local _Main = v3:CreateTab('Main', 'monitor')

    _Main:CreateSection('Main')
    _Main:CreateLabel('This adopt me script is in beta and still under development! There may still be bugs', 'info', nil, false)
    _Main:CreateLabel('mystery, pet me pet need and baby autofarm not supported yet', 'info', nil, false)
    _Main:CreateSlider({
        Name = 'Player Walk Speed',
        Range = {0, 100},
        Increment = 1,
        Suffix = 'WalkSpeed',
        CurrentValue = 16,
        Flag = 'Slider1',
        Callback = function(p157)
            local _LocalPlayer2 = game.Players.LocalPlayer;

            (_LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()):WaitForChild('Humanoid').WalkSpeed = p157
        end,
    })
    _Main:CreateSlider({
        Name = 'Player Jump Power',
        Range = {0, 250},
        Increment = 1,
        Suffix = 'JumpPower',
        CurrentValue = 50,
        Flag = 'Slider2',
        Callback = function(p159)
            local _LocalPlayer3 = game.Players.LocalPlayer;

            (_LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait()):WaitForChild('Humanoid').JumpPower = p159
        end,
    })
    _Main:CreateToggle({
        Name = 'Anti Afk',
        CurrentValue = false,
        Flag = 'ToggleAfk',
        Callback = function(p161)
            u29 = p161
        end,
    })
    game:service('Players').LocalPlayer.Idled:Connect(function()
        if u29 then
            _VirtualUser:CaptureController()
            _VirtualUser:ClickButton2(Vector2.new())
        end
    end)

    local _Autofarm = v3:CreateTab('Autofarm', 'mouse-pointer')

    _Autofarm:CreateSection('Settings')
    _Autofarm:CreateColorPicker({
        Name = 'Pick Color for Platform',
        Color = Color3.new(0.231373, 0.231373, 0.231373),
        Flag = 'ColorPicker1',
        Callback = function(p163)
            u12 = p163
        end,
    })
    _Autofarm:CreateButton({
        Name = 'Destroy Platform',
        Callback = function()
            DeleteAllPlatforms()
        end,
    })
    _Autofarm:CreateSection('Pet Selection')
    _Autofarm:CreateLabel('Info for the Dropdown: (Order=PetId: PetAge)', 'info', nil, false)

    FirstPetDropdown = _Autofarm:CreateDropdown({
        Name = 'Select First Pet',
        Options = PlayerPetsTabel,
        CurrentOption = {
            'None',
        },
        MultipleOptions = false,
        Flag = 'Dropdown1',
        Callback = function(p164)
            local v165, v166, v167 = pairs(p164)

            while true do
                local v168

                v167, v168 = v165(v166, v167)

                if v167 == nil then
                    break
                end
                if SecondSelectedPet == tonumber(GetNumberBeforeEqual(p164[v167])) or tonumber(GetNumberBeforeEqual(p164[v167])) == nil then
                    if p164[v167] ~= 'None' then
                        SetDropDown('1')

                        break
                    end
                else
                    FirstSelectedPet = tonumber(GetNumberBeforeEqual(p164[v167]))

                    UpdatePlayerPets()
                end
            end
        end,
    })
    SecondPetDropdown = _Autofarm:CreateDropdown({
        Name = 'Select Second Pet',
        Options = PlayerPetsTabel,
        CurrentOption = {
            'None',
        },
        MultipleOptions = false,
        Flag = 'Dropdown1',
        Callback = function(p169)
            if u148 then
                return
            end
            if require(game.ReplicatedStorage.Fsys).load('ClientData').get('subscription_manager').equip_2x_pets.active then
                local v170, v171, v172 = pairs(p169)

                while true do
                    local v173

                    v172, v173 = v170(v171, v172)

                    if v172 == nil then
                        break
                    end
                    if FirstSelectedPet == 'None' then
                        if p169[v172] ~= 'None' then
                            SetDropDown('3')

                            break
                        end
                    elseif FirstSelectedPet == tonumber(GetNumberBeforeEqual(p169[v172])) or tonumber(GetNumberBeforeEqual(p169[v172])) == nil then
                        if p169[v172] ~= 'None' then
                            SetDropDown('2')

                            break
                        end
                    else
                        SecondSelectedPet = tonumber(GetNumberBeforeEqual(p169[v172]))

                        UpdatePlayerPets()
                    end
                end
            else
                SetDropDown('4')
            end
        end,
    })

    UpdatePetDropdown()
    _Autofarm:CreateButton({
        Name = 'Refresh Pets Dropdown',
        Callback = function()
            UpdatePetDropdown()
        end,
    })
    _Autofarm:CreateButton({
        Name = 'Reset Pets Dropdown',
        Callback = function()
            ResetPlayerPets()
        end,
    })
    _Autofarm:CreateSection('Pet Autofarm')

    local u175 = _Autofarm:CreateToggle({
        Name = 'Autofarm selected Pets',
        CurrentValue = false,
        Flag = 'Toggle1',
        Callback = function(p174)
            u19.PetAutofarm = p174

            if p174 then
                AutoFarmPetFunc()
            else
                SetPlatformForPlayer(false)
            end
        end,
    })
    local u177 = _Autofarm:CreateToggle({
        Name = 'Autofarm Age Potions',
        CurrentValue = false,
        Flag = 'Toggle3',
        Callback = function(p176)
            u19.AgePotionFarm = p176

            if p176 then
                AutoFarmAgePotionFunc()
            else
                SetPlatformForPlayer(false)
            end
        end,
    })

    _Autofarm:CreateSection('Extras')

    local u179 = _Autofarm:CreateToggle({
        Name = 'Switch out same Pet when Fullgrown',
        CurrentValue = false,
        Flag = 'Toggle2',
        Callback = function(p178)
            if p178 then
                PetSwitchOutToggleFunc()
            else
                u20.SwitchOut = false
            end
        end,
    })

    function PetSwitchOutToggleFunc()
        if CheckIfOtherExtra('SwitchOut') then
            wait(0.2)
            u179:Set(false)

            u20.SwitchOut = false

            Notification('An other extra option is turned on, you cant use this one!')
        else
            u20.SwitchOut = true
        end
    end

    local u181 = _Autofarm:CreateToggle({
        Name = 'Farm all pets (will switch to random pet)',
        CurrentValue = false,
        Flag = 'Toggle6',
        Callback = function(p180)
            if p180 then
                FarmAllPetsToggleFunc()
            else
                u20.FarmAllPets = false
            end
        end,
    })

    function FarmAllPetsToggleFunc()
        if CheckIfOtherExtra('FarmAllPets') then
            wait(0.2)
            u181:Set(false)

            u20.FarmAllPets = false

            Notification('An other extra option is turned on, you cant use this one!')
        else
            u20.FarmAllPets = true
        end
    end

    _Autofarm:CreateSection('Events')
    _Autofarm:CreateButton({
        Name = 'Farm Shooting Stars',
        Callback = function()
            FarmShootingStar()
        end,
    })

    local _Misc = v3:CreateTab('Misc', 'circle-ellipsis')

    _Misc:CreateSection('Discord')
    _Misc:CreateLabel('Any problems? Join our discord server below', 'circle-help', nil, false)
    _Misc:CreateButton({
        Name = 'Copy discord link to clipboard',
        Callback = function()
            setclipboard(tostring(u23))
            InfoNotification('Copied discord link')
        end,
    })
    _Misc:CreateSection('Infos')
    _Misc:CreateParagraph({
        Title = 'Furniture that the script automatically buys if not available in the house:',
        Content = '- BasicCrib\n- StylishShower\n- AilmentsRefresh2024CheapWaterBowl\n- AilmentsRefresh2024CheapFoodBowl\n- Toilet',
    })

    function PetWait(p183, p184, p185, p186)
        if p183 then
            local v187 = tick()

            repeat
                task.wait(0.5)
            until GetPlayerInterior() == p184 or (tick() - v187 >= 10 or not (u19.PetAutofarm or u19.AgePotionFarm))

            if tick() - v187 >= 10 then
                return true
            end

            return
        end

        local v188 = tick()

        while true do
            task.wait(0.5)

            local v189, v190, v191 = pairs(GetPetNeeds(PlayersPets[p185].id))
            local v192 = false

            while true do
                local v193

                v191, v193 = v189(v190, v191)

                if v191 == nil then
                    break
                end
                if v191 == p184 then
                    v192 = true
                end
            end

            if not v192 or (tick() - v188 >= 60 or not (u19.PetAutofarm or u19.AgePotionFarm)) then
                task.wait(p186)

                return true
            end
        end
    end
    function DoPetNeed(p194, p195)
        if u19.PetAutofarm or u19.AgePotionFarm then
            if p194 == 'sleepy' then
                u42()
                u43()

                local u196 = false

                task.spawn(function()
                    PetWait(false, 'sleepy', p195, 1)

                    u196 = true
                end)
                task.spawn(function()
                    while not u196 do
                        task.wait(0.1)

                        if not GetFurniture('BasicCrib') then
                            if GetPlayerInterior() == 'House' then
                                local v197 = {}
                                local v198 = {
                                    {
                                        properties = {
                                            cframe = CFrame.new(),
                                        },
                                        kind = 'basiccrib',
                                    },
                                }

                                v197[1] = v198

                                require(game.ReplicatedStorage.Fsys).load('RouterClient').get('HousingAPI/BuyFurnitures'):InvokeServer(unpack(v197))
                            end

                            u42()
                            u43()
                        end
                        if GetCurrentPet(PlayersPets[p195].id) and GetCurrentPet(PlayersPets[p195].id).base then
                            local v199 = {
                                game:GetService('Players').LocalPlayer,
                                GetFurniture('BasicCrib'),
                                'UseBlock',
                                {
                                    cframe = _LocalPlayer.Character.HumanoidRootPart.CFrame,
                                },
                                GetCurrentPet(PlayersPets[p195].id).base.pet_model.Parent,
                            }

                            require(game.ReplicatedStorage.Fsys).load('RouterClient').get('HousingAPI/ActivateFurniture'):InvokeServer(unpack(v199))
                        end
                    end
                end)

                repeat
                    task.wait(0.1)
                until u196
            elseif p194 == 'dirty' then
                u42()
                u43()

                local u200 = false

                task.spawn(function()
                    PetWait(false, 'dirty', p195, 1)

                    u200 = true
                end)
                task.spawn(function()
                    while not u200 do
                        task.wait(0.1)

                        if not GetFurniture('StylishShower') then
                            if GetPlayerInterior() == 'House' then
                                local v201 = {}
                                local v202 = {
                                    {
                                        properties = {
                                            cframe = CFrame.new(),
                                        },
                                        kind = 'stylishshower',
                                    },
                                }

                                v201[1] = v202

                                require(game.ReplicatedStorage.Fsys).load('RouterClient').get('HousingAPI/BuyFurnitures'):InvokeServer(unpack(v201))
                            end

                            u42()
                            u43()
                        end
                        if GetCurrentPet(PlayersPets[p195].id) and GetCurrentPet(PlayersPets[p195].id).base then
                            local v203 = {
                                game:GetService('Players').LocalPlayer,
                                GetFurniture('StylishShower'),
                                'UseBlock',
                                {
                                    cframe = _LocalPlayer.Character.HumanoidRootPart.CFrame,
                                },
                                GetCurrentPet(PlayersPets[p195].id).base.pet_model.Parent,
                            }

                            require(game.ReplicatedStorage.Fsys).load('RouterClient').get('HousingAPI/ActivateFurniture'):InvokeServer(unpack(v203))
                        end
                    end
                end)

                repeat
                    task.wait(0.1)
                until u200
            elseif p194 == 'thirsty' then
                u42()
                u43()

                local u204 = false

                task.spawn(function()
                    PetWait(false, 'thirsty', p195, 1)

                    u204 = true
                end)
                task.spawn(function()
                    while not u204 do
                        task.wait(0.1)

                        if not GetFurniture('AilmentsRefresh2024CheapWaterBowl') then
                            if GetPlayerInterior() == 'House' then
                                local v205 = {}
                                local v206 = {
                                    {
                                        properties = {
                                            cframe = CFrame.new(),
                                        },
                                        kind = 'ailments_refresh_2024_cheap_water_bowl',
                                    },
                                }

                                v205[1] = v206

                                require(game.ReplicatedStorage.Fsys).load('RouterClient').get('HousingAPI/BuyFurnitures'):InvokeServer(unpack(v205))
                            end

                            u42()
                            u43()
                        end
                        if GetCurrentPet(PlayersPets[p195].id) and GetCurrentPet(PlayersPets[p195].id).base then
                            local v207 = {
                                game:GetService('Players').LocalPlayer,
                                GetFurniture('AilmentsRefresh2024CheapWaterBowl'),
                                'UseBlock',
                                {
                                    cframe = _LocalPlayer.Character.HumanoidRootPart.CFrame,
                                },
                                GetCurrentPet(PlayersPets[p195].id).base.pet_model.Parent,
                            }

                            require(game.ReplicatedStorage.Fsys).load('RouterClient').get('HousingAPI/ActivateFurniture'):InvokeServer(unpack(v207))
                        end
                    end
                end)

                repeat
                    task.wait(0.1)
                until u204
            elseif p194 == 'sick' then
                u41('Hospital')

                local u208 = false

                task.spawn(function()
                    PetWait(false, 'sick', p195, 1)

                    u208 = true
                end)
                task.spawn(function()
                    while not u208 do
                        task.wait(0.1)

                        if not GetFurniture('Doctor') then
                            u41('Hospital')
                        end

                        local v209 = {
                            GetFurniture('Doctor'),
                            'UseBlock',
                            'Yes',
                            game:GetService('Players').LocalPlayer.Character,
                        }

                        require(game.ReplicatedStorage.Fsys).load('RouterClient').get('HousingAPI/ActivateInteriorFurniture'):InvokeServer(unpack(v209))
                    end
                end)

                repeat
                    task.wait(0.1)
                until u208
            elseif p194 == 'hungry' then
                u42()
                u43()

                local u210 = false

                task.spawn(function()
                    PetWait(false, 'hungry', p195, 1)

                    u210 = true
                end)
                task.spawn(function()
                    while not u210 do
                        task.wait(0.1)

                        if not GetFurniture('AilmentsRefresh2024CheapFoodBowl') then
                            if GetPlayerInterior() == 'House' then
                                local v211 = {}
                                local v212 = {
                                    {
                                        properties = {
                                            cframe = CFrame.new(),
                                        },
                                        kind = 'ailments_refresh_2024_cheap_food_bowl',
                                    },
                                }

                                v211[1] = v212

                                require(game.ReplicatedStorage.Fsys).load('RouterClient').get('HousingAPI/BuyFurnitures'):InvokeServer(unpack(v211))
                            end

                            u42()
                            u43()
                        end
                        if GetCurrentPet(PlayersPets[p195].id) and GetCurrentPet(PlayersPets[p195].id).base then
                            local v213 = {
                                game:GetService('Players').LocalPlayer,
                                GetFurniture('AilmentsRefresh2024CheapFoodBowl'),
                                'UseBlock',
                                {
                                    cframe = _LocalPlayer.Character.HumanoidRootPart.CFrame,
                                },
                                GetCurrentPet(PlayersPets[p195].id).base.pet_model.Parent,
                            }

                            require(game.ReplicatedStorage.Fsys).load('RouterClient').get('HousingAPI/ActivateFurniture'):InvokeServer(unpack(v213))
                        end
                    end
                end)

                repeat
                    task.wait(0.1)
                until u210
            elseif p194 == 'toilet' then
                u42()
                u43()

                local u214 = false

                task.spawn(function()
                    PetWait(false, 'toilet', p195, 1)

                    u214 = true
                end)
                task.spawn(function()
                    while not u214 do
                        task.wait(0.1)

                        if not GetFurniture('Toilet') then
                            if GetPlayerInterior() == 'House' then
                                local v215 = {}
                                local v216 = {
                                    {
                                        properties = {
                                            cframe = CFrame.new(),
                                        },
                                        kind = 'toilet',
                                    },
                                }

                                v215[1] = v216

                                require(game.ReplicatedStorage.Fsys).load('RouterClient').get('HousingAPI/BuyFurnitures'):InvokeServer(unpack(v215))
                            end

                            u42()
                            u43()
                        end
                        if GetCurrentPet(PlayersPets[p195].id) and GetCurrentPet(PlayersPets[p195].id).base then
                            local v217 = {
                                game:GetService('Players').LocalPlayer,
                                GetFurniture('Toilet'),
                                'Seat1',
                                {
                                    cframe = _LocalPlayer.Character.HumanoidRootPart.CFrame,
                                },
                                GetCurrentPet(PlayersPets[p195].id).base.pet_model.Parent,
                            }

                            require(game.ReplicatedStorage.Fsys).load('RouterClient').get('HousingAPI/ActivateFurniture'):InvokeServer(unpack(v217))
                        end
                    end
                end)

                repeat
                    task.wait(0.1)
                until u214
            elseif p194 == 'ride' then
                u44()

                if PetWait(true, 'Neighborhood') then
                    return
                end

                local _ = require(game.ReplicatedStorage.ClientModules.Core.ClientData).get_data()[_LocalPlayer.Name].inventory
                local _strollers = _inventory.strollers
                local v219, v220, v221 = pairs(_strollers)
                local v222 = nil

                while true do
                    local v223

                    v221, v223 = v219(v220, v221)

                    if v221 == nil then
                        break
                    end
                    if v223.id == 'stroller-default' then
                        v222 = v221
                    end
                end

                task.wait(0.5)

                if not v222 then
                    return
                end

                require(game.ReplicatedStorage.Fsys).load('RouterClient').get('ToolAPI/Equip'):InvokeServer(unpack({
                    v222,
                    {
                        equip_as_last = false,
                        use_sound_delay = true,
                    },
                }))
                task.wait(0.5)

                if not game:GetService('Players').LocalPlayer.Character:FindFirstChild('StrollerTool') then
                    return
                end
                if GetCurrentPet(PlayersPets[p195].id) and GetCurrentPet(PlayersPets[p195].id).base then
                    local v224 = {
                        GetCurrentPet(PlayersPets[p195].id).base.pet_model.Parent,
                        game:GetService('Players').LocalPlayer.Character.StrollerTool.ModelHandle.TouchToSits.TouchToSit,
                    }

                    require(game.ReplicatedStorage.Fsys).load('RouterClient').get('AdoptAPI/UseStroller'):InvokeServer(unpack(v224))
                end

                u141(true)
                PetWait(false, 'ride', p195, 1)
                u141(false)
                require(game.ReplicatedStorage.Fsys).load('RouterClient').get('ToolAPI/Unequip'):InvokeServer(unpack({v222}))
                task.wait(1)
            elseif p194 == 'play' then
                u44()

                if PetWait(true, 'Neighborhood') then
                    return
                end

                local _ = require(game.ReplicatedStorage.ClientModules.Core.ClientData).get_data()[_LocalPlayer.Name].inventory
                local _toys = _inventory.toys
                local v226, v227, v228 = pairs(_toys)
                local v229 = nil

                while true do
                    local v230

                    v228, v230 = v226(v227, v228)

                    if v228 == nil then
                        break
                    end
                    if v230.id == 'squeaky_bone_default' then
                        v229 = v228
                    end
                end

                task.wait(0.5)

                if not v229 then
                    return
                end

                task.wait(0.5)

                for _ = 1, 3 do
                    require(game.ReplicatedStorage.Fsys).load('RouterClient').get('ToolAPI/Equip'):InvokeServer(unpack({
                        v229,
                        {
                            equip_as_last = false,
                            use_sound_delay = true,
                        },
                    }))
                    task.wait(0.5)
                    require(game.ReplicatedStorage.Fsys).load('RouterClient').get('PetObjectAPI/CreatePetObject'):InvokeServer(unpack({
                        '__Enum_PetObjectCreatorType_1',
                        {
                            reaction_name = 'ThrowToyReaction',
                            unique_id = v229,
                        },
                    }))
                    task.wait(5)
                end

                task.wait(0.1)
                require(game.ReplicatedStorage.Fsys).load('RouterClient').get('ToolAPI/Unequip'):InvokeServer(unpack({v229}))
                task.wait(1)
            elseif p194 == 'salon' then
                u41('Salon')

                if PetWait(true, 'Salon') then
                    return
                end

                PetWait(false, 'salon', p195, 1)
            elseif p194 == 'bored' then
                u42()

                _LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.Interiors:FindFirstChildWhichIsA('Model'):GetModelCFrame():ToWorldSpace(CFrame.new(0, 0, -6))
                _LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-407.915375, 30.9580212, -1768.10535)

                if PetWait(true, 'MainMap') then
                    return
                end

                PetWait(false, 'bored', p195, 1)
            elseif p194 == 'camping' then
                u42()

                _LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.Interiors:FindFirstChildWhichIsA('Model'):GetModelCFrame():ToWorldSpace(CFrame.new(0, 0, -6))
                _LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-13.1087923, 30.8056011, -1051.61743)

                if PetWait(true, 'MainMap') then
                    return
                end

                PetWait(false, 'camping', p195, 1)
            elseif p194 == 'beach_party' then
                u42()

                _LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.Interiors:FindFirstChildWhichIsA('Model'):GetModelCFrame():ToWorldSpace(CFrame.new(0, 0, -6))
                _LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-560.11261, 28.8687973, -1473.39978)

                if PetWait(true, 'MainMap') then
                    return
                end

                PetWait(false, 'beach_party', p195, 1)
            elseif p194 == 'pizza_party' then
                u41('PizzaShop')
                PetWait(false, 'pizza_party', p195, 1)
            elseif p194 == 'school' then
                u41('School')
                PetWait(false, 'school', p195, 1)
            elseif p194 == 'walk' then
                u44()

                if PetWait(true, 'Neighborhood') then
                    return
                end

                u141(true)
                PetWait(false, 'walk', p195, 1)
                u141(false)
                task.wait(1)
            end

            return true
        end
    end
    function AutoFarmAgePotionFunc()
        task.spawn(function()
            if CheckIfOtherAutofarm('AgePotionFarm') then
                wait(0.2)
                u177:Set(false)

                u19.AgePotionFarm = false

                Notification('An other Autofarm is turned on, you cant use this one!')
            else
                while true do
                    SetPlatformForPlayer(true)
                    task.wait(0.1)

                    if tick() - u10 > 30 then
                        u10 = tick()

                        UpdatePlayerPets()
                    end
                    if not u19.AgePotionFarm then
                        break
                    end
                    if FirstSelectedPet ~= 'None' then
                        if PlayersPets[FirstSelectedPet].age < 6 then
                            wait(0.2)
                            u177:Set(false)

                            u19.AgePotionFarm = false

                            Notification('Main selected Pet must be fullgrown')
                        else
                            local v231 = GetPetNeeds(PlayersPets[FirstSelectedPet].id)
                            local v232, v233, v234 = pairs(v231)

                            while true do
                                local v235

                                v234, v235 = v232(v233, v234)

                                if v234 == nil then
                                    break
                                end
                                if v234 ~= 'mystery' and (v234 ~= 'pet_me' and u19.AgePotionFarm) then
                                    if v231[v234] ~= nil then
                                        if FirstSelectedPet ~= 'None' and not DoPetNeed(v234, FirstSelectedPet) then
                                            warn('Something went wrong with the petneed: ' .. v234)
                                        end
                                    else
                                        print('Need ' .. v234 .. ' already done.')
                                    end
                                end
                            end
                        end
                    end
                    if SecondSelectedPet ~= 'None' then
                        if PlayersPets[SecondSelectedPet].age < 6 then
                            wait(0.2)
                            u177:Set(false)

                            u19.AgePotionFarm = false

                            Notification('Second selected Pet must be fullgrown')
                        else
                            local v236 = GetPetNeeds(PlayersPets[SecondSelectedPet].id)
                            local v237, v238, v239 = pairs(v236)

                            while true do
                                local v240

                                v239, v240 = v237(v238, v239)

                                if v239 == nil then
                                    break
                                end
                                if v239 ~= 'mystery' and (v239 ~= 'pet_me' and u19.AgePotionFarm) then
                                    if v236[v239] ~= nil then
                                        if SecondSelectedPet ~= 'None' and not DoPetNeed(v239, SecondSelectedPet) then
                                            warn('Something went wrong with the petneed: ' .. v239)
                                        end
                                    else
                                        print('Need ' .. v239 .. ' already done (Second Pet).')
                                    end
                                end
                            end
                        end
                    end

                    SetPlatformForPlayer(false)
                    task.wait(2)
                end

                SetPlatformForPlayer(false)
            end
        end)
    end
    function AutoFarmPetFunc()
        task.spawn(function()
            if CheckIfOtherAutofarm('PetAutofarm') then
                wait(0.2)
                u175:Set(false)

                u19.PetAutofarm = false

                Notification('An other Autofarm is turned on, you cant use this one!')
            else
                while true do
                    SetPlatformForPlayer(true)
                    task.wait(0.1)

                    if tick() - u10 > 30 then
                        u10 = tick()

                        UpdatePlayerPets()
                    end
                    if not u19.PetAutofarm then
                        break
                    end
                    if FirstSelectedPet ~= 'None' then
                        local v241 = GetPetNeeds(PlayersPets[FirstSelectedPet].id)
                        local v242, v243, v244 = pairs(v241)

                        while true do
                            local v245

                            v244, v245 = v242(v243, v244)

                            if v244 == nil then
                                break
                            end
                            if v244 ~= 'mystery' and (v244 ~= 'pet_me' and u19.PetAutofarm) then
                                if v241[v244] ~= nil then
                                    if FirstSelectedPet ~= 'None' then
                                        if GetPetAge(PlayersPets[FirstSelectedPet].id) >= 6 then
                                            RemovePetBcDone(PlayersPets[FirstSelectedPet].id, 1)

                                            return AutoFarmPetFunc()
                                        end
                                        if not DoPetNeed(v244, FirstSelectedPet) then
                                            warn('Something went wrong with the petneed: ' .. v244)
                                        end
                                    end
                                else
                                    print('Need ' .. v244 .. ' already done.')
                                end
                            end
                        end
                    end
                    if SecondSelectedPet ~= 'None' then
                        local v246 = GetPetNeeds(PlayersPets[SecondSelectedPet].id)
                        local v247, v248, v249 = pairs(v246)

                        while true do
                            local v250

                            v249, v250 = v247(v248, v249)

                            if v249 == nil then
                                break
                            end
                            if v249 ~= 'mystery' and (v249 ~= 'pet_me' and u19.PetAutofarm) then
                                if v246[v249] ~= nil then
                                    if SecondSelectedPet ~= 'None' then
                                        if GetPetAge(PlayersPets[SecondSelectedPet].id) >= 6 then
                                            RemovePetBcDone(PlayersPets[SecondSelectedPet].id, 2)

                                            return AutoFarmPetFunc()
                                        end
                                        if not DoPetNeed(v249, SecondSelectedPet) then
                                            warn('Something went wrong with the petneed: ' .. v249)
                                        end
                                    end
                                else
                                    print('Need ' .. v249 .. ' already done (Second Pet).')
                                end
                            end
                        end
                    end

                    SetPlatformForPlayer(false)
                    task.wait(2)
                end

                SetPlatformForPlayer(false)
            end
        end)
    end
    function Change()
        if not u16 then
            spawn(function()
                u16 = true

                task.wait(1)

                u16 = false
            end)
        end
    end

    game.Players.LocalPlayer:WaitForChild('PlayerGui'):WaitForChild('AltCurrencyIndicatorApp'):WaitForChild('CurrencyIndicator'):WaitForChild('Container'):WaitForChild('Amount').Changed:Connect(function(p251)
        if p251 == 'Text' then
            Change()
        end
    end)

    function FarmShootingStar()
        if u17.ShootingStar then
            wait(0.2)
            Notification('Player is already farming shooting stars. Please wait until it is done!')
        else
            u17.ShootingStar = true

            InfoNotification('Teleporting to MainMap')

            if GetPlayerInterior() ~= 'MainMap' then
                u42()

                _LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.Interiors:FindFirstChildWhichIsA('Model'):GetModelCFrame():ToWorldSpace(CFrame.new(0, 0, -6))
                _LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-247.35408, 17.3820152, -1518.88879)

                if PetWait(true, 'MainMap') then
                    return
                end

                InfoNotification('Farming')

                local v252, v253, v254 = pairs(workspace.Interiors:FindFirstChildWhichIsA('Model').Event.Moon2025.ShootingStarLocations:GetChildren())

                while true do
                    local v255

                    v254, v255 = v252(v253, v254)

                    if v254 == nil then
                        break
                    end
                    if u16 then
                        task.wait(1)
                    else
                        task.wait(0.1)
                    end

                    local v256 = {
                        'MainMap',
                        v255.Name,
                    }

                    require(game.ReplicatedStorage.Fsys).load('RouterClient').get('MoonAPI/ShootingStarCollected'):FireServer(unpack(v256))
                end
            end

            InfoNotification('All possible shooting stars farmed!')

            u17.ShootingStar = false
        end
    end

    require(game.ReplicatedStorage.ClientDB.Housing.FurnitureDB)

    local _ = require(game.ReplicatedStorage.Fsys).load('ClientData').get_data()[game.Players.LocalPlayer.Name]
    local v257 = require(game.ReplicatedStorage.Fsys).load('ClientData').get_server(game.Players.LocalPlayer, 'house_exteriors')[10]
    local v258, v259, v260 = pairs(v257)

    while true do
        local v261

        v260, v261 = v258(v259, v260)

        if v260 == nil then
            break
        end

        print(v260)
    end

    return
end
