
loadstring(game:HttpGet('https://raw.githubusercontent.com/user885325/ghjkadfghkjabhk/refs/heads/main/sb_anticheatbypass.lua'))()

local u1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local v2 = u1
local v3 = {
    Name = 'Slap Battles Slap Farm GUI',
    LoadingTitle = 'Slap Battles \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
    LoadingSubtitle = 'by user885325',
    ConfigurationSaving = {
        Enabled = true,
        FolderName = 'RayfieldConfig',
        FileName = 'SlapBattlesConfig',
    },
    Discord = {
        Enabled = true,
        Invite = 'FechNWc2fZ',
        RememberJoins = true,
    },
}
local v4 = u1.CreateWindow(v2, v3)
local _Info = v4:CreateTab('Info', 7733964719)

_Info:CreateLabel('Script made by user885325')
_Info:CreateLabel("I'm not responsible for any bans/slap resets!!!")
_Info:CreateButton({
    Name = 'Copy Discord Invite',
    Callback = function()
        setclipboard('https://discord.gg/FechNWc2fZ')
        u1:Notify({
            Title = 'Copied to clipboard!',
            Content = 'The invite link has been copied to your clipboard!',
            Duration = 5,
            Image = 4483345998,
        })
    end,
})

local _Safe = v4:CreateTab('Safe', 7734059095)

_Safe:CreateToggle({
    Name = 'Slapple AutoFarm',
    CurrentValue = false,
    Callback = function(p7)
        SlappleFarm = p7

        while SlappleFarm do
            if game.Players.LocalPlayer.Character:FindFirstChild('entered') then
                local v8, v9, v10 = pairs(workspace.Arena.island5.Slapples:GetChildren())

                while true do
                    local v11

                    v10, v11 = v8(v9, v10)

                    if v10 == nil then
                        break
                    end
                    if game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') and (game.Players.LocalPlayer.Character:FindFirstChild('entered') and v11.Name == 'Slapple') or v11.Name == 'GoldenSlapple' and v11:FindFirstChild('Glove') and v11.Glove:FindFirstChildWhichIsA('TouchTransmitter') then
                        firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, v11.Glove, 0)
                        firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, v11.Glove, 1)
                    end
                end
            end

            task.wait()
        end
    end,
})

local u12 = false

_Safe:CreateToggle({
    Name = 'Orbit Glove Infinite Orbit Speed',
    CurrentValue = false,
    Callback = function(p13)
        u12 = p13

        while u12 do
            local v14 = game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') and game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChild('OrbitGloves')

            if v14 then
                v14.HingePart.HingeConstraint.AngularVelocity = -99999
            end

            wait(0.1)
        end

        local v15 = game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') and game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChild('OrbitGloves')

        if v15 then
            v15.HingePart.HingeConstraint.AngularVelocity = 99999

            wait(0.3)

            v15.HingePart.HingeConstraint.AngularVelocity = -5
        end
    end,
})

local _SemiSafe = v4:CreateTab('Semi-Safe', 7733993147)

_SemiSafe:CreateToggle({
    Name = 'Baller Slap Farm (use ability yourself)',
    CurrentValue = false,
    Callback = function(p17)
        BallerSlap = p17

        while BallerSlap do
            if game.Players.LocalPlayer.Character:FindFirstChild('entered') then
                local _Name = game.Players.LocalPlayer.Name
                local v19 = {
                    workspace:WaitForChild('\u{c5}Baller' .. _Name):WaitForChild('Head'),
                }

                game:GetService('ReplicatedStorage'):WaitForChild('GeneralHit'):FireServer(unpack(v19))
                task.wait(0.1)
            end

            task.wait(0.1)
        end
    end,
})
_SemiSafe:CreateSlider({
    Name = 'Glove Hitbox',
    Range = {0, 20},
    Increment = 0.5,
    Suffix = 'Size',
    CurrentValue = 2.5,
    Flag = 'GloveHitbox',
    Callback = function(p20)
        local _LocalPlayer = game.Players.LocalPlayer;

        (function()
            local v22, v23, v24 = ipairs(_LocalPlayer.Backpack:GetChildren())

            while true do
                local v25, u26 = v22(v23, v24)

                if v25 == nil then
                    break
                end

                v24 = v25

                if u26:IsA('Tool') and u26:FindFirstChild('Glove') then
                    local _Glove = u26.Glove
                    local _FakeGlove = u26:FindFirstChild('FakeGlove')

                    if not _FakeGlove then
                        _FakeGlove = _Glove:Clone()
                        _FakeGlove.Name = 'FakeGlove'
                        _FakeGlove.Parent = u26
                        _FakeGlove.Anchored = false
                        _FakeGlove.CanCollide = false
                        _FakeGlove.Transparency = 0
                    end

                    local v29, v30, v31 = ipairs(_Glove:GetChildren())

                    while true do
                        local v32

                        v31, v32 = v29(v30, v31)

                        if v31 == nil then
                            break
                        end
                        if v32:IsA('Decal') or v32:IsA('Texture') then
                            v32:Clone().Parent = _FakeGlove
                        end
                    end

                    local v33, v34, v35 = ipairs(_Glove:GetChildren())

                    while true do
                        local v36

                        v35, v36 = v33(v34, v35)

                        if v35 == nil then
                            break
                        end
                        if v36:IsA('Decal') or v36:IsA('Texture') then
                            v36:Destroy()
                        end
                    end

                    _FakeGlove.CFrame = _Glove.CFrame
                    _Glove.Transparency = 1
                    _Glove.Size = Vector3.new(p20, p20, p20)

                    if not _Glove:FindFirstChild('HitboxVisualizer') then
                        local _SelectionBox = Instance.new('SelectionBox')

                        _SelectionBox.Name = 'HitboxVisualizer'
                        _SelectionBox.Adornee = _Glove
                        _SelectionBox.Parent = _Glove
                    end

                    task.spawn(function()
                        while _FakeGlove and (_Glove and (_FakeGlove.Parent == u26 and _Glove.Parent == u26)) do
                            _FakeGlove.CFrame = _Glove.CFrame

                            task.wait()
                        end
                    end)
                end
            end

            local _Character = _LocalPlayer.Character

            if _Character then
                local _Tool = _Character:FindFirstChildOfClass('Tool')

                if _Tool and _Tool:FindFirstChild('Glove') then
                    local _Glove2 = _Tool.Glove
                    local v41, v42, v43 = ipairs(_Glove2:GetChildren())

                    while true do
                        local v44, v45 = v41(v42, v43)

                        if v44 == nil then
                            break
                        end

                        v43 = v44

                        if v45:IsA('Decal') or v45:IsA('Texture') then
                            v45:Destroy()
                        end
                    end

                    local _FakeGlove2 = _Tool:FindFirstChild('FakeGlove')

                    if not _FakeGlove2 then
                        _FakeGlove2 = _Glove2:Clone()
                        _FakeGlove2.Name = 'FakeGlove'
                        _FakeGlove2.Parent = _Tool
                        _FakeGlove2.Anchored = false
                        _FakeGlove2.CanCollide = false
                        _FakeGlove2.Transparency = 0
                    end

                    local v47, v48, v49 = ipairs(_Glove2:GetChildren())

                    while true do
                        local v50, v51 = v47(v48, v49)

                        if v50 == nil then
                            break
                        end

                        v49 = v50

                        if v51:IsA('Decal') or v51:IsA('Texture') then
                            v51:Clone().Parent = _FakeGlove2
                        end
                    end

                    _FakeGlove2.CFrame = _Glove2.CFrame
                    _Glove2.Transparency = 1
                    _Glove2.Size = Vector3.new(p20, p20, p20)

                    if not _Glove2:FindFirstChild('HitboxVisualizer') then
                        local _SelectionBox2 = Instance.new('SelectionBox')

                        _SelectionBox2.Name = 'HitboxVisualizer'
                        _SelectionBox2.Adornee = _Glove2
                        _SelectionBox2.Parent = _Glove2
                    end

                    task.spawn(function()
                        while _FakeGlove2 and (_Glove2 and (_FakeGlove2.Parent == _Tool and _Glove2.Parent == _Tool)) do
                            _FakeGlove2.CFrame = _Glove2.CFrame

                            task.wait()
                        end
                    end)
                end
            end
        end)()
    end,
})

local _Risky = v4:CreateTab('Risky', 7734058599)

_Risky:CreateToggle({
    Name = 'Slow Slap Farm (boxer glove needed) [\u{2705} STABLE]',
    CurrentValue = false,
    Callback = function(p54)
        BoxerFarmEnabled = p54

        local function v57(p55)
            local _LocalPlayer2 = game.Players.LocalPlayer

            return _LocalPlayer2 and _LocalPlayer2:FindFirstChild('_unlockedGloves') and (_LocalPlayer2._unlockedGloves:FindFirstChild(p55) and _LocalPlayer2._unlockedGloves:FindFirstChild(p55).Value == true) and true or false
        end
        local function v59(p58)
            game:GetService('StarterGui'):SetCore('SendNotification', {
                Title = 'Note',
                Text = p58,
                Duration = 5,
            })
        end

        local _Lobby = workspace.Lobby

        if BoxerFarmEnabled then
            if not v57('Boxer') then
                v59('You must have the Boxer glove first.')

                return
            end

            v59('Boxer glove exists, starting slap farm...')
            spawn(function()
                while BoxerFarmEnabled do
                    if game.Players.LocalPlayer.Character and (game.Players.LocalPlayer.Character:FindFirstChild('isInArena') and (game.Players.LocalPlayer.Character.isInArena.Value == true and game.Players.LocalPlayer.leaderstats.Glove.Value ~= 'Boxer')) then
                        repeat
                            wait()
                        until game.Players.LocalPlayer.Character and (game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') and game.Players.LocalPlayer.Character.Humanoid.Health > 0)

                        wait(1)
                    end
                    if game.Players.LocalPlayer.leaderstats and (game.Players.LocalPlayer.leaderstats:FindFirstChild('Glove') and game.Players.LocalPlayer.leaderstats.Glove.Value ~= 'Boxer') then
                        fireclickdetector(_Lobby.Boxer.ClickDetector)
                    end

                    for _ = 1, 30 do
                        local v61, v62, v63 = pairs(game.Players:GetPlayers())

                        while true do
                            local v64

                            v63, v64 = v61(v62, v63)

                            if v63 == nil then
                                break
                            end
                            if not BoxerFarmEnabled then
                                return
                            end

                            game:GetService('ReplicatedStorage').Events.Boxing:FireServer(unpack({v64, false}))
                            game:GetService('ReplicatedStorage').Events.Boxing:FireServer(unpack({v64, true}))
                            wait(0.01)
                        end
                    end

                    wait(0.01)
                end
            end)
        end
    end,
})
_Risky:CreateToggle({
    Name = 'Fast Slap Farm (el gato + replica) [\u{26a0}\u{fe0f} UNSTABLE]',
    CurrentValue = false,
    Callback = function(p65)
        ToggleEnabled = p65

        while ToggleEnabled do
            if workspace:FindFirstChild('Safespot') == nil then
                local _Part = Instance.new('Part', workspace)

                _Part.Name = 'Safespot'
                _Part.Position = Vector3.new(10000, -50, 10000)
                _Part.Size = Vector3.new(500, 100, 500)
                _Part.Anchored = true
                _Part.CanCollide = true
                _Part.Transparency = 0.5
            end

            fireclickdetector(workspace.Lobby['el gato'].ClickDetector)
            wait(0.5)
            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Cat'):FireServer()
            wait(0.3)
            game:GetService('ReplicatedStorage'):WaitForChild('GeneralAbility'):FireServer()
            fireclickdetector(workspace.Lobby.Replica.ClickDetector)
            wait(0.3)

            local _Character2 = game.Players.LocalPlayer.Character

            if _Character2 and _Character2:FindFirstChild('HumanoidRootPart') then
                _Character2.HumanoidRootPart.CFrame = workspace.Lobby.Teleport2.CFrame

                wait(0.3)

                _Character2.HumanoidRootPart.CFrame = workspace.Safespot.CFrame + Vector3.new(0, 25, 0)

                wait(0.5)

                _Character2.HumanoidRootPart.Anchored = true

                wait(0.1)
            end

            game:GetService('ReplicatedStorage'):WaitForChild('Duplicate'):FireServer()
            wait(0.5)

            _Character2.HumanoidRootPart.Anchored = false

            local _Name2 = game.Players.LocalPlayer.Name
            local v69 = workspace:FindFirstChild('\u{c5}' .. _Name2)

            while v69 and (v69:FindFirstChild('Torso') and ToggleEnabled) do
                game:GetService('ReplicatedStorage'):WaitForChild('ReplicaHit'):FireServer(v69.Torso)
                wait(0.001)

                v69 = workspace:FindFirstChild('\u{c5}' .. _Name2)
            end

            if _Character2 and _Character2:FindFirstChild('Humanoid') then
                _Character2.Humanoid.Health = 0
            end

            repeat
                wait(0.5)

                local _Character3 = game.Players.LocalPlayer.Character
            until _Character3 and (_Character3:FindFirstChild('Humanoid') and _Character3.Humanoid.Health > 0)

            wait(1)
        end
    end,
})

local _Other = v4:CreateTab('Other', 8997385628)

_Other:CreateButton({
    Name = 'Get Boxer Glove',
    Callback = function()
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'NOTE',
            Text = 'PLEASE EXECUTE THE SCRIPT THAT WAS COPIED TO YOUR CLIPBOARD AFTER YOU GET TELEPORTED TO BRAZIL.',
            Duration = 5,
        })
        setclipboard("if game.PlaceId==7234087065 then game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame=CFrame.new(4231.26123046875,3505.86376953125,270.4519958496094)wait(0.5)fireclickdetector(workspace.BoxingGloves.ClickDetector)wait(1)game:GetService('TeleportService'):Teleport(6403373529)end")
        wait(5)
        game:GetService('TeleportService'):Teleport(7234087065)
    end,
})
_Other:CreateButton({
    Name = 'Serverhop',
    Callback = function()
        Time = 1

        repeat
            wait()
        until game:IsLoaded()

        wait(Time)

        local _PlaceId = game.PlaceId
        local u73 = {}
        local u74 = ''
        local _hour = os.date('!*t').hour

        function TPReturner()
            local v76

            if u74 ~= '' then
                v76 = game.HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100&cursor=' .. u74))
            else
                v76 = game.HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100'))
            end
            if v76.nextPageCursor and (v76.nextPageCursor ~= 'null' and v76.nextPageCursor ~= nil) then
                u74 = v76.nextPageCursor
            end

            local v77, v78, v79 = pairs(v76.data)
            local v80 = 0

            while true do
                local v81

                v79, v81 = v77(v78, v79)

                if v79 == nil then
                    break
                end

                local v82 = true
                local u83 = tostring(v81.id)

                if tonumber(v81.maxPlayers) > tonumber(v81.playing) then
                    local v84, v85, v86 = pairs(u73)

                    while true do
                        local v87

                        v86, v87 = v84(v85, v86)

                        if v86 == nil then
                            break
                        end
                        if v80 == 0 then
                            if tonumber(_hour) ~= tonumber(v87) then
                                pcall(function()
                                    delfile('NotSameServers.json')

                                    u73 = {}

                                    table.insert(u73, _hour)
                                end)
                            end
                        elseif u83 == tostring(v87) then
                            v82 = false
                        end

                        v80 = v80 + 1
                    end

                    if v82 == true then
                        table.insert(u73, u83)
                        wait()
                        pcall(function()
                            writefile('NotSameServers.json', game:GetService('HttpService'):JSONEncode(u73))
                            wait()
                            game:GetService('TeleportService'):TeleportToPlaceInstance(_PlaceId, u83, game.Players.LocalPlayer)
                        end)
                        wait(4)
                    end
                end
            end
        end
        function Teleport()
            while wait() do
                pcall(function()
                    TPReturner()

                    if u74 ~= '' then
                        TPReturner()
                    end
                end)
            end
        end

        Teleport()
    end,
})
_Other:CreateButton({
    Name = 'Rejoin',
    Callback = function()
        local _TeleportService = game:GetService('TeleportService')
        local _LocalPlayer3 = game:GetService('Players').LocalPlayer

        _TeleportService:Teleport(game.PlaceId, _LocalPlayer3)
    end,
})
_Other:CreateButton({
    Name = 'Destroy UI',
    Callback = function()
        u1:Destroy()
    end,
})
