
local _Notify = loadstring(game:HttpGet('https://raw.githubusercontent.com/Kinlei/Dynissimo/main/Scripts/AkaliNotif.lua'))().Notify

game:GetService('MarketplaceService')

local _HttpService = game:GetService('HttpService')
local _LocalPlayer = game:GetService('Players').LocalPlayer
local _ = game.PlaceId
local _ = game.JobId
local v4 = request or http_request or (http and http.request or syn.request)
local u5 = _HttpService:JSONDecode(v4({
    Url = 'http://httpbin.org/get',
    Method = 'GET',
}).Body)
local _ = u5.headers['User-Agent']

function Stats(p6, p7)
    local v8, v9, v10 = pairs(u5.headers)

    while true do
        local v11

        v10, v11 = v8(v9, v10)

        if v10 == nil then
            v11 = p7
            v10 = p6

            break
        end
        if string.match(v10, 'Fingerprint') then
            break
        end
    end

    return v10, v11
end

local _, v12 = Stats()
local v13 = loadstring(game:HttpGet('https://raw.githubusercontent.com/OptioniaI/RLOG/refs/heads/main/WL.lua'))()
local v14 = loadstring(game:HttpGet('https://raw.githubusercontent.com/OptioniaI/RLOG/refs/heads/main/BL.lua'))()

loadstring(game:HttpGet('https://pastebin.com/raw/HsgUsHKT'))()

if getgenv().RebelStatus then
    _Notify({
        Title = 'Offline:',
        Description = 'Rebel Hub is currently being updated now - Make sure to report bugs in the discord',
        Duration = 5,
    })
    v4({
        Url = 'http://127.0.0.1:6463/rpc?v=1',
        Method = 'POST',
        Headers = {
            ['Content-Type'] = 'application/json',
            Origin = 'https://discord.com',
        },
        Body = _HttpService:JSONEncode({
            cmd = 'INVITE_BROWSER',
            args = {
                code = '3rdN6V9hQf',
            },
        }),
    })
elseif v13[v12] then
    _Notify({
        Title = 'Rebel Hub',
        Description = 'Whitelisted!',
        Duration = 5,
    })

    getgenv().RebelPaid = true

    loadstring(game:HttpGet('https://raw.githubusercontent.com/OptioniaI/RLOG/refs/heads/main/GETVERSION.lua'))()

    local _TextChatService = game:GetService('TextChatService')
    local _TeleportService = game:GetService('TeleportService')
    local _ReplicatedStorage = game:GetService('ReplicatedStorage')
    local _TweenService = game:GetService('TweenService')
    local _HttpService2 = game:GetService('HttpService')
    local _VirtualUser = game:GetService('VirtualUser')
    local _RunService = game:GetService('RunService')
    local _Workspace = game:GetService('Workspace')
    local _CoreGui = game:GetService('CoreGui')
    local _Players = game:GetService('Players')
    local _RBXGeneral = _TextChatService:WaitForChild('TextChannels'):WaitForChild('RBXGeneral')
    local _Structure = _Workspace:FindFirstChild('Structure')
    local _Gifts = _Workspace:FindFirstChild('Gifts')
    local _SpawnLocation = _Structure.SpawnLocation
    local _KillPart = _Structure.KillPart
    local _KillPart2 = _KillPart.KillPart
    local _StudEvent = _ReplicatedStorage.Remotes:WaitForChild('StudEvent')
    local _UnibarMenu = _CoreGui:FindFirstChild('TopBarApp').TopBarApp.UnibarLeftFrame.UnibarMenu
    local __2 = _UnibarMenu['2']['2']
    local __3 = _UnibarMenu['2']['3']
    local _Camera = _Workspace.Camera
    local _LocalPlayer2 = _Players.LocalPlayer
    local _Client = _LocalPlayer2:WaitForChild('PlayerScripts'):WaitForChild('Client')
    local u38 = not request and (not (http and http.request or http_request) and (not (fluxus and fluxus.request) and syn))

    if u38 then
        u38 = syn.request
    end

    function Shorten(p39)
        local v40 = _Players
        local v41, v42, v43 = pairs(v40:GetPlayers())
        local v44 = {}

        while true do
            local v45

            v43, v45 = v41(v42, v43)

            if v43 == nil then
                break
            end
            if v45.Name:lower():sub(1, #p39) == p39:lower() or v45.DisplayName:lower():sub(1, #p39) == p39:lower() then
                table.insert(v44, v45)
            end
        end

        return v44
    end
    function GetServerNames()
        local v46 = _Players
        local v47, v48, v49 = ipairs(v46:GetPlayers())
        local v50 = {}

        while true do
            local v51

            v49, v51 = v47(v48, v49)

            if v49 == nil then
                break
            end
            if v51 ~= _LocalPlayer2 then
                table.insert(v50, v51.Name)
            end
        end

        return v50
    end
    function Round(p52, p53)
        return tonumber(string.format('%.' .. (p53 or 0) .. 'f', p52))
    end
    function GetKDR(p54)
        local v55 = p54.Kills.Value / p54.Deaths.Value

        return Round(v55, 2)
    end
    function CheckWhitelist(p56)
        local v57, v58, v59 = ipairs(getgenv().Rebel.Main.Whitelist)

        while true do
            local v60

            v59, v60 = v57(v58, v59)

            if v59 == nil then
                break
            end
            if v60 == p56 then
                return true
            end
        end

        return false
    end
    function RemoveWhitelist(p61)
        local v62, v63, v64 = ipairs(getgenv().Rebel.Main.Whitelist)

        while true do
            local v65

            v64, v65 = v62(v63, v64)

            if v64 == nil then
                break
            end
            if v65 == p61 then
                table.remove(getgenv().Rebel.Main.Whitelist, v64)

                break
            end
        end
    end
    function IsInSpawn(p66)
        local v67 = CFrame.new(0, 0, 0)
        local v68 = math.abs(p66.X - v67.Position.X)
        local v69 = math.abs(p66.Z - v67.Position.Z)

        return v68 <= 27.5 and v69 <= 27.5
    end
    function GetFPS(p70)
        local v71 = math.floor(1 / _RunService.Heartbeat:Wait())

        p70.Text = string.format('%d FPS', v71)
    end
    function ServerHop()
        pcall(function()
            if u38 then
                local v72 = {}
                local v73, u74 = pcall(function()
                    return u38({
                        Url = string.format('https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Desc&limit=100&excludeFullGames=true', game.PlaceId),
                    })
                end)

                if v73 and (u74 and u74.Body) then
                    local v75, v76 = pcall(function()
                        return _HttpService2:JSONDecode(u74.Body)
                    end)

                    if v75 and (v76 and v76.data) then
                        local v77, v78, v79 = ipairs(v76.data)

                        while true do
                            local v80

                            v79, v80 = v77(v78, v79)

                            if v79 == nil then
                                break
                            end
                            if type(v80) == 'table' and (tonumber(v80.playing) and (tonumber(v80.maxPlayers) and (v80.playing < v80.maxPlayers and v80.id ~= game.JobId))) then
                                table.insert(v72, v80.id)
                            end
                        end
                    end
                end
                if #v72 <= 0 then
                    return
                end

                _TeleportService:TeleportToPlaceInstance(game.PlaceId, v72[math.random(1, #v72)], _LocalPlayer2)
            end
        end)
    end
    function StaffServerHop(p81)
        pcall(function()
            if u38 then
                local v82 = {}
                local v83, u84 = pcall(function()
                    return u38({
                        Url = string.format('https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Desc&limit=100&excludeFullGames=true', game.PlaceId),
                    })
                end)

                if v83 and (u84 and u84.Body) then
                    local v85, v86 = pcall(function()
                        return _HttpService2:JSONDecode(u84.Body)
                    end)

                    if v85 and (v86 and v86.data) then
                        local v87, v88, v89 = ipairs(v86.data)

                        while true do
                            local v90

                            v89, v90 = v87(v88, v89)

                            if v89 == nil then
                                break
                            end
                            if type(v90) == 'table' and (tonumber(v90.playing) and (tonumber(v90.maxPlayers) and (v90.playing < v90.maxPlayers and v90.id ~= game.JobId))) then
                                table.insert(v82, v90.id)
                            end
                        end
                    end
                end
                if #v82 <= 0 then
                    _LocalPlayer2:Kick('* Staff Detection *\n' .. p81.Name .. ' is a staff member.')

                    getgenv().Rebel.Miscellaneous.Rejoin = false

                    AutoRejoinToggle:Set(false)
                else
                    _TeleportService:TeleportToPlaceInstance(game.PlaceId, v82[math.random(1, #v82)], _LocalPlayer2)
                end
            end
        end)
    end
    function ServerRejoin()
        pcall(function()
            _TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, _LocalPlayer2)
        end)
    end
    function AntiKickScreen()
        pcall(function()
            if _CoreGui.RobloxPromptGui.promptOverlay:FindFirstChild('ErrorPrompt') then
                _TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, _LocalPlayer2)
            end
        end)
    end
    function MapModifier(p91)
        if p91 == 'Default' then
            local v92 = next
            local v93, v94 = _Structure:GetChildren()

            while true do
                local v95

                v94, v95 = v92(v93, v94)

                if v94 == nil then
                    break
                end
                if v95:IsA('BasePart') then
                    if table.find({
                        'Baseplate',
                    }, v95.Name) then
                        v95.Material = 'Grass'
                        v95.Color = Color3.fromRGB(139, 171, 87)
                    elseif table.find({
                        'Deco',
                        'KillLeaderboard',
                        'SurvivalLeaderboard',
                    }, v95.Name) then
                        v95.Material = 'Plastic'
                        v95.Color = Color3.fromRGB(209, 167, 109)
                    elseif table.find({
                        'Part',
                        'Border',
                    }, v95.Name) then
                        v95.Material = 'Plastic'
                        v95.Color = Color3.fromRGB(185, 147, 96)
                    end

                    _KillPart2.Transparency = 0.2
                    _KillPart2.Material = 'SmoothPlastic'
                    _KillPart2.Color = Color3.fromRGB(145, 146, 228)
                end
            end
        elseif p91 == 'Summer' then
            local v96 = next
            local v97, v98 = _Structure:GetChildren()

            while true do
                local v99

                v98, v99 = v96(v97, v98)

                if v98 == nil then
                    break
                end
                if v99:IsA('BasePart') then
                    if table.find({
                        'Baseplate',
                    }, v99.Name) then
                        v99.Material = 'Sand'
                        v99.Color = Color3.fromRGB(253, 234, 141)
                    elseif table.find({
                        'Deco',
                        'KillLeaderboard',
                        'SurvivalLeaderboard',
                    }, v99.Name) then
                        v99.Color = Color3.fromRGB(254, 243, 187)
                    elseif table.find({
                        'Part',
                        'Border',
                    }, v99.Name) then
                        v99.Color = Color3.fromRGB(215, 197, 154)
                    end

                    _KillPart2.Transparency = 0.2
                    _KillPart2.Material = 'SmoothPlastic'
                    _KillPart2.Color = Color3.fromRGB(253, 234, 141)
                end
            end
        elseif p91 == 'Spooky' then
            local v100 = {
                CFrame.new(0, 0.0524, -15),
                CFrame.new(-14, 0.024, 15),
                CFrame.new(0, 0.025, 15),
                CFrame.new(0, 0.524, -15),
                CFrame.new(14, 1.524, 15),
                CFrame.new(0, -2.001, 0),
                CFrame.new(15, 2.024, 0),
                CFrame.new(-15, -2.476, 0),
                CFrame.new(0, -3.475, 0),
                CFrame.new(1, 9.05, 31),
            }

            function IsInCFrameTable(p101, p102)
                local v103 = next
                local v104 = nil

                while true do
                    local v105

                    v104, v105 = v103(p102, v104)

                    if v104 == nil then
                        break
                    end
                    if (p101.Position - v105.Position).Magnitude < 0.001 then
                        return true
                    end
                end

                return false
            end

            local v106 = next
            local v107, v108 = _Structure:GetChildren()

            while true do
                local v109

                v108, v109 = v106(v107, v108)

                if v108 == nil then
                    break
                end
                if v109:IsA('BasePart') then
                    if table.find({
                        'Baseplate',
                    }, v109.Name) then
                        v109.Material = Enum.Material.Ground
                        v109.Color = Color3.fromRGB(27, 42, 53)
                    elseif table.find({
                        'Deco',
                        'Border',
                    }, v109.Name) then
                        v109.Material = Enum.Material.Plastic

                        if IsInCFrameTable(v109.CFrame, v100) then
                            v109.Color = Color3.fromRGB(27, 42, 53)
                        else
                            v109.Color = Color3.fromRGB(213, 115, 61)
                        end
                    elseif table.find({
                        'KillLeaderboard',
                        'SurvivalLeaderboard',
                    }, v109.Name) then
                        v109.Material = Enum.Material.Plastic
                        v109.Color = Color3.fromRGB(213, 115, 61)
                    elseif table.find({
                        'Part',
                    }, v109.Name) then
                        v109.Material = Enum.Material.Plastic
                        v109.Color = Color3.fromRGB(213, 115, 61)
                    end

                    _KillPart2.Transparency = 0.5
                    _KillPart2.Material = Enum.Material.Neon
                    _KillPart2.Color = Color3.fromRGB(213, 115, 61)
                end
            end
        elseif p91 == 'Winter' then
            local v110 = next
            local v111, v112 = _Structure:GetChildren()

            while true do
                local v113

                v112, v113 = v110(v111, v112)

                if v112 == nil then
                    break
                end
                if v113:IsA('BasePart') then
                    if table.find({
                        'Baseplate',
                    }, v113.Name) then
                        v113.Material = 'Snow'
                        v113.Color = Color3.fromRGB(223, 223, 222)
                    elseif table.find({
                        'Deco',
                        'Border',
                        'KillLeaderboard',
                        'SurvivalLeaderboard',
                    }, v113.Name) then
                        v113.Material = 'Snow'
                        v113.Color = Color3.fromRGB(163, 162, 165)
                    elseif table.find({
                        'Part',
                    }, v113.Name) then
                        v113.Material = 'Snow'
                        v113.Color = Color3.fromRGB(205, 205, 205)
                    end

                    _KillPart2.Transparency = 0.2
                    _KillPart2.Material = 'SmoothPlastic'
                    _KillPart2.Color = Color3.fromRGB(163, 162, 165)
                end
            end
        end
    end
    function ESP(p114)
        if p114 ~= _LocalPlayer2 and p114.Character and (p114.Character:FindFirstChild('Head') and not p114.Character.Head:FindFirstChild('HUD2')) then
            local _HUD = p114.Character.Head:FindFirstChild('HUD')
            local _BillboardGui = Instance.new('BillboardGui', p114.Character.Head)
            local _Frame = Instance.new('Frame', _BillboardGui)
            local _TextLabel = Instance.new('TextLabel', _Frame)

            _HUD.StudsOffset = Vector3.new(0, 8, 0)
            _HUD.AlwaysOnTop = true
            _HUD.MaxDistance = math.huge
            _BillboardGui.Name = 'HUD2'
            _BillboardGui.Enabled = true
            _BillboardGui.AlwaysOnTop = true
            _BillboardGui.MaxDistance = math.huge
            _BillboardGui.Size = UDim2.new(2, 0, 2, 0)
            _BillboardGui.StudsOffset = Vector3.new(0, 6, 0)
            _Frame.Name = 'NameDisplay'
            _Frame.Size = UDim2.new(4, 0, 2, 0)
            _Frame.Position = UDim2.new(-1.5, 0, 0, 0)
            _Frame.BackgroundTransparency = 1
            _TextLabel.Text = p114.Name
            _TextLabel.Font = 'Arial'
            _TextLabel.TextScaled = true
            _TextLabel.BackgroundTransparency = 1
            _TextLabel.TextStrokeTransparency = 0
            _TextLabel.Size = UDim2.new(1, 0, 1, 0)
            _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)

            _RunService.Stepped:Connect(function()
                pcall(function()
                    if getgenv().Rebel.Player.ESP then
                        if IsInSpawn(p114.Character.HumanoidRootPart.Position) then
                            _LocalPlayer2.NameDisplayDistance = 0
                            _TextLabel.TextTransparency = 0.7

                            if p114 and not table.find(getgenv().Rebel.Main.Whitelist, p114.UserId) then
                                _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                                _TextLabel.Text = 'Name: ' .. p114.Name .. '\nDistance: ' .. Round((_LocalPlayer2.Character.HumanoidRootPart.Position - p114.Character.HumanoidRootPart.Position).Magnitude) .. '\nKDR: ' .. GetKDR(p114)
                            else
                                _TextLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
                                _TextLabel.Text = 'Name: ' .. p114.Name .. '\nDistance: ' .. Round((_LocalPlayer2.Character.HumanoidRootPart.Position - p114.Character.HumanoidRootPart.Position).Magnitude) .. '\nKDR: ' .. GetKDR(p114)
                            end
                            if p114.Character.Humanoid.Health <= 0 then
                                _TextLabel.TextColor3 = Color3.fromRGB(248, 169, 169)
                                _TextLabel.Text = 'Name: ' .. p114.Name .. '\nDistance: ' .. Round((_LocalPlayer2.Character.HumanoidRootPart.Position - p114.Character.HumanoidRootPart.Position).Magnitude) .. '\nKDR: ' .. GetKDR(p114)
                            end
                        else
                            _LocalPlayer2.NameDisplayDistance = 0
                            _TextLabel.TextTransparency = 0

                            if p114 and not table.find(getgenv().Rebel.Main.Whitelist, p114.UserId) then
                                _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                                _TextLabel.Text = 'Name: ' .. p114.Name .. '\nDistance: ' .. Round((_LocalPlayer2.Character.HumanoidRootPart.Position - p114.Character.HumanoidRootPart.Position).Magnitude) .. '\nKDR: ' .. GetKDR(p114)
                            else
                                _TextLabel.TextColor3 = Color3.fromRGB(172, 189, 255)
                                _TextLabel.Text = 'Name: ' .. p114.Name .. '\nDistance: ' .. Round((_LocalPlayer2.Character.HumanoidRootPart.Position - p114.Character.HumanoidRootPart.Position).Magnitude) .. '\nKDR: ' .. GetKDR(p114)
                            end
                            if p114.Character.Humanoid.Health <= 0 then
                                _TextLabel.TextColor3 = Color3.fromRGB(248, 169, 169)
                                _TextLabel.Text = 'Name: ' .. p114.Name .. '\nDistance: ' .. Round((_LocalPlayer2.Character.HumanoidRootPart.Position - p114.Character.HumanoidRootPart.Position).Magnitude) .. '\nKDR: ' .. GetKDR(p114)
                            end
                        end
                    else
                        _LocalPlayer2.NameDisplayDistance = 100
                    end
                end)
            end)
        end
    end
    function NoESP()
        pcall(function()
            local v119 = _Players
            local v120, v121, v122 = pairs(v119:GetPlayers())

            while true do
                local v123

                v122, v123 = v120(v121, v122)

                if v122 == nil then
                    break
                end
                if v123 ~= _LocalPlayer2 then
                    v123.Character.Head.HUD.StudsOffset = Vector3.new(0, 3, 0)
                    v123.Character.Head.HUD.AlwaysOnTop = false

                    v123.Character.Head.HUD2:Remove()

                    _LocalPlayer2.NameDisplayDistance = 100
                end
            end
        end)
    end
    function Hide(p124)
        if p124 == true then
            pcall(function()
                if _KillPart:FindFirstChild('FakeKill') then
                    _KillPart:FindFirstChild('FakeKill'):Remove()
                end
                if _LocalPlayer2.Character:FindFirstChild('AnimationFolder') then
                    _LocalPlayer2.Character:FindFirstChild('AnimationFolder'):Remove()
                end

                local _Head = _LocalPlayer2.Character:FindFirstChild('Head')

                _Head.CanCollide = true
                _Head.HUD.Size = UDim2.new(2, 0, 0.75, 0)
                _Head.HUD.MaxDistance = 100
                _Head.HUD.AlwaysOnTop = true

                local v126 = _Structure
                local v127, v128, v129 = pairs(v126:GetDescendants())

                while true do
                    local v130

                    v129, v130 = v127(v128, v129)

                    if v129 == nil then
                        break
                    end
                    if v130:IsA('BasePart') and not table.find(getgenv().Rebel.Tables.Structures, v130.Name) then
                        v130.CanCollide = false
                    end
                end

                local _Part = Instance.new('Part', _KillPart)
                local _Folder = Instance.new('Folder', _LocalPlayer2.Character)
                local _Animation = Instance.new('Animation', _Folder)
                local _Animation2 = Instance.new('Animation', _Folder)

                _Part.Transparency = 0.2
                _Part.Name = 'FakeKill'
                _Part.Material = _KillPart2.Material
                _Part.CanCollide = true
                _Part.CastShadow = false
                _Part.Anchored = true
                _Part.Massless = true
                _Part.CFrame = CFrame.new(0, -83, 0)
                _Part.Size = Vector3.new(2048, 160, 2048)
                _Part.Color = _KillPart2.Color
                _KillPart2.CFrame = CFrame.new(0, -9000000000, 0)
                _Folder.Name = 'AnimationFolder'
                _Animation.Name = 'Animation1'
                _Animation.AnimationId = 'rbxassetid://282574440'
                _Animation2.Name = 'Animation2'
                _Animation2.AnimationId = 'rbxassetid://35154961'

                local v135 = _LocalPlayer2.Character:FindFirstChild('Humanoid'):LoadAnimation(_Animation)
                local v136 = _LocalPlayer2.Character:FindFirstChild('Humanoid'):LoadAnimation(_Animation2)

                v135:Play()

                v135.TimePosition = 3.15

                v136:Play()

                v136.TimePosition = 3.2

                local v137 = next
                local v138, v139 = _LocalPlayer2.Character:FindFirstChild('Humanoid'):GetPlayingAnimationTracks()

                while true do
                    local v140

                    v139, v140 = v137(v138, v139)

                    if v139 == nil then
                        break
                    end

                    v140:AdjustSpeed(0)
                end

                _LocalPlayer2.Character:FindFirstChild('Head').CanCollide = false
                _LocalPlayer2.Character:FindFirstChild('Animate').Disabled = true
            end)
        else
            pcall(function()
                local _Head2 = _LocalPlayer2.Character:FindFirstChild('Head')

                _Head2.CanCollide = true
                _Head2.HUD.Size = UDim2.new(2, 0, 0.75, 0)
                _Head2.HUD.MaxDistance = 100
                _Head2.HUD.AlwaysOnTop = false
                _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart').CFrame = _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart').CFrame * CFrame.new(0, 5, 0)

                local v142 = next
                local v143, v144 = _LocalPlayer2.Character:FindFirstChild('Humanoid'):GetPlayingAnimationTracks()

                while true do
                    local v145

                    v144, v145 = v142(v143, v144)

                    if v144 == nil then
                        break
                    end

                    v145:Stop()
                end

                local v146 = _Structure
                local v147, v148, v149 = pairs(v146:GetDescendants())

                while true do
                    local v150

                    v149, v150 = v147(v148, v149)

                    if v149 == nil then
                        break
                    end
                    if v150:IsA('BasePart') and not table.find(getgenv().Rebel.Tables.Structures, v150.Name) then
                        v150.CanCollide = true
                    end
                end

                _LocalPlayer2.Character:FindFirstChild('Animate').Enabled = true
                _KillPart2.Position = Vector3.new(0, -83.5, 0)

                _KillPart:FindFirstChild('FakeKill'):Remove()
                _LocalPlayer2.Character:FindFirstChild('AnimationFolder'):Remove()
            end)
        end
    end
    function AddHighlight(p151, p152)
        if p152 == 1 then
            if p151.Character then
                if p151.Character:FindFirstChild('Staff_Chams') then
                    p151.Character:FindFirstChild('Staff_Chams'):Destroy()
                end

                local _Highlight = Instance.new('Highlight', p151.Character)

                _Highlight.Name = 'Staff_Chams'
                _Highlight.Adornee = p151.Character
                _Highlight.FillTransparency = 0
                _Highlight.OutlineTransparency = 0
                _Highlight.FillColor = Color3.fromHSV(tick() % 0.01 / 0.01, 1, 1)
                _Highlight.OutlineColor = Color3.fromHSV(tick() % 0.01 / 0.01, 1, 1)
            end
        elseif p152 == 2 and p151.Character then
            if p151.Character:FindFirstChild('Player_Chams') then
                p151.Character:FindFirstChild('Player_Chams'):Destroy()
            end

            local _Highlight2 = Instance.new('Highlight', p151.Character)

            _Highlight2.Name = 'Player_Chams'
            _Highlight2.Adornee = p151.Character
            _Highlight2.FillTransparency = 0
            _Highlight2.OutlineTransparency = 0
            _Highlight2.FillColor = Color3.fromRGB(0, 0, 0)
            _Highlight2.OutlineColor = Color3.fromRGB(255, 255, 255)

            task.wait(0.01)

            _Highlight2.FillColor = Color3.fromRGB(255, 255, 255)
            _Highlight2.OutlineColor = Color3.fromRGB(0, 0, 0)
        end
    end
    function AntiBoundary()
        local _Position = _LocalPlayer2.Character.HumanoidRootPart.Position

        if _Position.Y > 12.85 then
            local v156 = Vector3.new(_Position.X, 12.85, _Position.Z)

            _LocalPlayer2.Character.HumanoidRootPart.CFrame = CFrame.new(v156)
        end
    end
    function OldGroundPosition()
        local _Position2 = _LocalPlayer2.Character.HumanoidRootPart.Position
        local _Y = _Position2.Y

        if 0 < _Y and _Y < 1 then
            local v159 = Vector3.new(_Position2.X, 0, _Position2.Z)

            _LocalPlayer2.Character.HumanoidRootPart.CFrame = CFrame.new(v159)
        end
    end
    function CheatBypass()
        pcall(function()
            local v160, v161, v162 = pairs(getgc())

            while true do
                local v163

                v162, v163 = v160(v161, v162)

                if v162 == nil then
                    break
                end
                if type(v163) == 'function' and (getfenv(v163).script == _Client and getupvalue(v163, 1) == _LocalPlayer2) then
                    setupvalue(v163, 1, nil)
                end
            end
        end)

        hook = hookfunction(getrawmetatable(Game).__namecall, newcclosure(function(p164, ...)
            if getnamecallmethod() == 'FireServer' and tostring(p164) == '2Event' then
                return task.wait(math.huge)
            end

            pcall(function()
                _LocalPlayer2.Character.Anticheat2.Disabled = true
            end)

            return hook(p164, ...)
        end))
    end
    function ExecuteReach()
        pcall(function()
            if getgenv().Rebel.Main.Reach then
                if _LocalPlayer2.Character:FindFirstChildOfClass('Tool') then
                    if _Camera:FindFirstChild('Visualizer') then
                        _Camera:FindFirstChild('Visualizer'):Destroy()
                    end

                    local _Part2 = Instance.new('Part', _Camera)

                    _Part2.Name = 'Visualizer'
                    _Part2.Anchored = true
                    _Part2.Massless = true
                    _Part2.CanCollide = false
                    _Part2.CastShadow = false
                    _Part2.Shape = Enum.PartType.Ball
                    _Part2.Material = Enum.Material.Neon
                    _Part2.Size = Vector3.new(getgenv().Rebel.Main.Range, getgenv().Rebel.Main.Range, getgenv().Rebel.Main.Range)
                    _Part2.CFrame = _LocalPlayer2.Character.HumanoidRootPart.CFrame

                    if getgenv().Rebel.Main.Visualizer then
                        _Part2.Transparency = 0.8
                    else
                        _Part2.Transparency = 1
                    end
                    if getgenv().Rebel.Configurations.Rainbow then
                        getgenv().Rebel.Configurations.Color = Color3.fromHSV(tick() % 10 / 10, 0.7, 0.7)
                        _Part2.Color = getgenv().Rebel.Configurations.Color

                        ReachColor:Set(getgenv().Rebel.Configurations.Color)
                    else
                        _Part2.Color = getgenv().Rebel.Configurations.Color
                    end
                elseif _Camera:FindFirstChild('Visualizer') then
                    _Camera:FindFirstChild('Visualizer'):Destroy()
                end

                local v166 = next
                local v167, v168 = _Players:GetPlayers()

                while true do
                    local v169

                    v168, v169 = v166(v167, v168)

                    if v168 == nil then
                        break
                    end
                    if v169 ~= _LocalPlayer2 and v169.Character and (v169.Character:FindFirstChild('Humanoid') and (v169.Character:FindFirstChild('Humanoid').Health > 0 and not (table.find(getgenv().Rebel.Main.Whitelist, v169.UserId) or IsInSpawn(v169.Character.HumanoidRootPart.Position)) and (v169.Character:FindFirstChild('HumanoidRootPart') and (_LocalPlayer2.Character:FindFirstChild('HumanoidRootPart') and (v169.Character:FindFirstChild('HumanoidRootPart').Position - _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart').Position).Magnitude < getgenv().Rebel.Main.Range)))) then
                        local v170 = next
                        local v171, v172 = v169.Character:GetChildren()

                        while true do
                            local v173

                            v172, v173 = v170(v171, v172)

                            if v172 == nil then
                                break
                            end
                            if v173:IsA('BasePart') and table.find({
                                'Head',
                                'Torso',
                                'HumanoidRootPart',
                                'Left Arm',
                                'Right Arm',
                                'Left Leg',
                                'Right Leg',
                            }, v173.Name) then
                                for _ = 1, getgenv().Rebel.Main.Damage do
                                    firetouchinterest(_LocalPlayer2.Character:FindFirstChildOfClass('Tool').Handle, v173, 0)
                                    firetouchinterest(_LocalPlayer2.Character:FindFirstChildOfClass('Tool').Handle, v173, 1)
                                end
                            end
                        end
                    end
                end
            end
        end)
    end
    function ExecuteBoxReach()
        pcall(function()
            local v174 = next
            local v175, v176 = _Gifts:GetChildren()

            while true do
                local v177

                v176, v177 = v174(v175, v176)

                if v176 == nil then
                    break
                end
                if v177:IsA('BasePart') and (_LocalPlayer2.Character.HumanoidRootPart.Position - v177.Position).Magnitude < 30 then
                    firetouchinterest(v177, _LocalPlayer2.Character.HumanoidRootPart, 0)
                    firetouchinterest(v177, _LocalPlayer2.Character.HumanoidRootPart, 1)
                end
            end
        end)
    end
    function ExecuteStaffDetection()
        pcall(function()
            if getgenv().Rebel.Miscellaneous.Staff then
                local v178 = _Players
                local v179, v180, v181 = pairs(v178:GetPlayers())

                while true do
                    local v182

                    v181, v182 = v179(v180, v181)

                    if v181 == nil then
                        break
                    end
                    if v182:GetRankInGroup(7548958) ~= 255 then
                        if v182:GetRankInGroup(7548958) ~= 240 then
                            if v182:GetRankInGroup(7548958) ~= 5 then
                                if v182:GetRankInGroup(7548958) == 1 then
                                    AddHighlight(v182, 1)
                                    StaffServerHop(v182)
                                end
                            else
                                AddHighlight(v182, 1)
                                StaffServerHop(v182)
                            end
                        else
                            AddHighlight(v182, 1)
                            StaffServerHop(v182)
                        end
                    else
                        AddHighlight(v182, 1)
                        StaffServerHop(v182)
                    end
                end
            elseif not getgenv().Rebel.Miscellaneous.Staff then
                local v183 = next
                local v184, v185 = _Players:GetPlayers()

                while true do
                    local v186

                    v185, v186 = v183(v184, v185)

                    if v185 == nil then
                        break
                    end
                    if v186.Character:FindFirstChild('Staff_Chams') then
                        v186.Character:FindFirstChild('Staff_Chams'):Destroy()
                    end
                end
            end
        end)
    end
    function ExecuteMapTheme()
        pcall(function()
            if getgenv().Rebel.Miscellaneous.MapTheme ~= nil then
                MapModifier(getgenv().Rebel.Miscellaneous.MapTheme)
            end
        end)
    end
    function ExecuteESP()
        pcall(function()
            if getgenv().Rebel.Player.ESP then
                local v187 = _Players
                local v188, v189, v190 = pairs(v187:GetPlayers())

                while true do
                    local v191

                    v190, v191 = v188(v189, v190)

                    if v190 == nil then
                        break
                    end

                    ESP(v191)

                    _LocalPlayer2.NameDisplayDistance = 0
                end
            elseif not getgenv().Rebel.Player.ESP then
                NoESP()

                Variant:FindFirstChild('Head').HUD.MaxDistance = 100
                _LocalPlayer2.NameDisplayDistance = 100
            end
        end)
    end
    function ExecuteSpeed()
        pcall(function()
            if _LocalPlayer2.Character.Anticheat2.Disabled and getgenv().Rebel.Player.Speed then
                _LocalPlayer2.Character.HumanoidRootPart.Velocity = Vector3.new(_LocalPlayer2.Character.Humanoid.MoveDirection.X * getgenv().Rebel.Player.Modifier, _LocalPlayer2.Character.HumanoidRootPart.Velocity.Y, _LocalPlayer2.Character.Humanoid.MoveDirection.Z * getgenv().Rebel.Player.Modifier)
            end
        end)
    end
    function ExecuteHeight()
        pcall(function()
            if _LocalPlayer2.Character.Anticheat2.Disabled and _LocalPlayer2.Character.Humanoid then
                _LocalPlayer2.Character.Humanoid.HipHeight = tonumber(getgenv().Rebel.Player.Height)
            end
        end)
    end
    function ExecuteSwingTool()
        pcall(function()
            if getgenv().Rebel.Main.Swing and _LocalPlayer2.Character.Humanoid.Health > 0 and _LocalPlayer2.Character:FindFirstChildOfClass('Tool') then
                _LocalPlayer2.Character:FindFirstChildOfClass('Tool'):Activate()
            end
        end)
    end
    function ExecuteUnhideOnDeath()
        pcall(function()
            if _LocalPlayer2.Character.Humanoid.Health <= 0 then
                getgenv().Rebel.Player.Hiding = false

                Hide(getgenv().Rebel.Player.Hiding)
                HideToggle:Set(getgenv().Rebel.Player.Hiding)
                HideLabel:Set('Hide Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)
            end
        end)
    end
    function ExecuteProtectPlayer()
        pcall(function()
            local v192 = _Players[getgenv().Rebel.Main.Protecting]

            if not IsInSpawn(v192.Character.HumanoidRootPart.Position) then
                _LocalPlayer2.Character.Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)

                _LocalPlayer2.Character.HumanoidRootPart.Velocity = Vector3.zero
                _LocalPlayer2.Character.HumanoidRootPart.CFrame = v192.Character.HumanoidRootPart.CFrame * CFrame.new(0, 8, 0) * CFrame.Angles(math.rad(90), 0, 0)

                local v193 = next
                local v194, v195 = _Players:GetPlayers()

                while true do
                    local v196

                    v195, v196 = v193(v194, v195)

                    if v195 == nil then
                        break
                    end
                    if v196 ~= _LocalPlayer2 and (v196.Character.Humanoid.Health > 0 and (not table.find(getgenv().Rebel.Main.Whitelist, v196.UserId) and (not IsInSpawn(v196.Character.HumanoidRootPart.Position) and (v196.Character.HumanoidRootPart.Position - v192.Character.HumanoidRootPart.Position).Magnitude < 30))) then
                        local _CFrame = _LocalPlayer2.Character.HumanoidRootPart.CFrame
                        local v198 = (_LocalPlayer2.Character.HumanoidRootPart.Position - v196.Character.HumanoidRootPart.Position).Magnitude / tonumber(math.huge)

                        _TweenService:Create(_LocalPlayer2.Character.HumanoidRootPart, TweenInfo.new(v198, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                            CFrame = v196.Character.HumanoidRootPart.CFrame * CFrame.new(-1.5, 0, 0),
                        }):Play()
                        task.wait(0.15)

                        _LocalPlayer2.Character.HumanoidRootPart.CFrame = _CFrame
                    end
                end

                if _LocalPlayer2.Character.Humanoid.Health <= 0 and v192.Character.Humanoid.Health <= 0 then
                    getgenv().Rebel.Main.Protecting = ''
                end
            end
        end)
    end
    function ExecuteAntiKick()
        pcall(function()
            if getgenv().Rebel.Miscellaneous.Rejoin then
                AntiKickScreen()
            end
        end)
    end
    function ExecuteCheckStats()
        pcall(function()
            local v199 = _Players[getgenv().Rebel.Player.Stats]
            local _leaderstats = v199.leaderstats
            local _Value = _leaderstats.TopTime.Value
            local _Value2 = _leaderstats.TimeAlive.Value
            local _Value3 = v199.Kills.Value
            local _Value4 = v199.Deaths.Value
            local v205 = GetKDR(v199)

            StatisticsParagraph:Set({
                Title = v199.Name .. "'s Stats",
                Content = 'TopTime: ' .. _Value .. '\nTimeAlive: ' .. _Value2 .. '\nKills: ' .. _Value3 .. '\nDeaths: ' .. _Value4 .. '\nKill Death Ratio: ' .. v205,
            })
        end)
    end

    getgenv().Rebel = {
        Commands = {
            Prefix = '.',
        },
        Tables = {
            Structures = {
                'KillPart',
                'SpawnLocation',
                'KillLeaderboard',
                'SurvivalLeaderboard',
            },
        },
        Main = {
            Whitelist = {},
            Messages = {
                'rebel hub on top',
                'legends hub???',
                'demolished {t}',
                'call a mod \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
                '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
                'OtherScripts.Parent = nil',
            },
            Protecting = '',
            Reach = false,
            Swing = false,
            Visualizer = false,
            Toxic = false,
            Range = 30,
            Damage = 10,
        },
        Player = {
            Stats = '',
            Spectate = false,
            Boundary = false,
            Hiding = false,
            Speed = false,
            ESP = false,
            Modifier = 16,
            Height = 0,
        },
        Configurations = {
            Color = Color3.fromRGB(0, 0, 0),
            Rainbow = false,
        },
        Miscellaneous = {
            MapTheme = 'Default',
            FPS = true,
            Bypass = false,
            Staff = false,
            AntiAFK = false,
            Rejoin = false,
            Load = false,
        },
    }

    local v206 = loadstring(game:HttpGet('http://pastebin.com/raw/BE6GVEdS'))()
    local u207 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
    local v208 = u207
    local u209 = u207.CreateWindow(v208, {
        Name = 'Rebel Hub ' .. v206(),
        Icon = 130958163891975,
        LoadingTitle = 'Rebel Hub',
        LoadingSubtitle = 'by Rebel - v1.0.1p ' .. v206(),
        Theme = 'DarkBlue',
        DisableRayfieldPrompts = true,
        DisableBuildWarnings = false,
        ConfigurationSaving = {
            Enabled = true,
            FolderName = 'RebelHub',
            FileName = 'Rebel Hub',
        },
        Discord = {
            Enabled = false,
            Invite = '',
            RememberJoins = true,
        },
        KeySystem = false,
        KeySettings = {
            Title = 'Key System',
            Subtitle = '#1 Scripter',
            Note = 'Key: rebel',
            FileName = 'AdminPanelKey',
            SaveKey = true,
            GrabKeyFromSite = false,
            Key = {
                'rebel',
            },
        },
    })

    CheatBypass()
    _TextChatService.TextChannels.RBXSystem:DisplaySystemMessage("<font color='rgb(141, 196, 240)' size='25'>Welcome to Rebel Hub, " .. _LocalPlayer2.Name .. '</font> <font color=\'rgb(255, 255, 255)\' size=\'20\'>\nTo use chat commands use the prefix "' .. getgenv().Rebel.Commands.Prefix .. '"</font>')

    local v210 = u209
    local v211 = u209.CreateTab(v210, 'Main', 10708917081)

    v211:CreateSection('Reach Sliders')

    local u231 = v211:CreateDropdown({
        Name = 'Whitelist User',
        Options = GetServerNames(),
        CurrentOption = {},
        MultipleOptions = true,
        Callback = function(p212)
            local v213, v214, v215 = ipairs(p212)

            while true do
                local v216

                v215, v216 = v213(v214, v215)

                if v215 == nil then
                    break
                end

                local v217 = _Players

                table.insert(getgenv().Rebel.Main.Whitelist, v217:FindFirstChild(v216).UserId)
                u207:Notify({
                    Title = 'Rebel Hub',
                    Content = _Players:FindFirstChild(v216).Name .. ' Whitelisted!',
                    Duration = 5,
                    Image = 134341920489415,
                })
            end

            local v218, v219, v220 = ipairs(getgenv().Rebel.Main.Whitelist)

            while true do
                local v221

                v220, v221 = v218(v219, v220)

                if v220 == nil then
                    return
                end

                local v222, v223, v224 = ipairs(p212)
                local v225 = false

                while true do
                    local v226

                    v224, v226 = v222(v223, v224)

                    if v224 == nil then
                        break
                    end
                    if _Players:FindFirstChild(v226) and _Players:FindFirstChild(v226).UserId == v221 then
                        v225 = true

                        break
                    end
                end

                if not v225 then
                    local v227, v228, v229 = ipairs(getgenv().Rebel.Main.Whitelist)

                    while true do
                        local v230

                        v229, v230 = v227(v228, v229)

                        if v229 == nil then
                            break
                        end
                        if v230 == v221 then
                            table.remove(getgenv().Rebel.Main.Whitelist, v229)

                            if _Players:GetPlayerByUserId(v221) then
                                u207:Notify({
                                    Title = 'Rebel Hub',
                                    Content = _Players:GetPlayerByUserId(v221).Name .. ' Un-Whitelisted!',
                                    Duration = 2.5,
                                    Image = 134341920489415,
                                })
                            end

                            break
                        end
                    end
                end
            end
        end,
    })

    v211:CreateButton({
        Name = 'Clear Whitelist',
        Callback = function()
            table.clear(getgenv().Rebel.Main.Whitelist)
            u231:Refresh(GetServerNames())
            u231:Refresh(GetServerNames())
            u231:Set({})
        end,
    })
    v211:CreateButton({
        Name = 'Refresh List',
        Callback = function()
            u231:Refresh(GetServerNames())
        end,
    })
    v211:CreateSlider({
        Name = 'Reach Range',
        Range = {0, 50},
        Increment = 10,
        CurrentValue = getgenv().Rebel.Main.Range,
        Flag = 'ReachSliderFlag',
        Callback = function(p232)
            getgenv().Rebel.Main.Range = tonumber(p232)
        end,
    })
    v211:CreateSlider({
        Name = 'Damage',
        Range = {5, 25},
        Increment = 5,
        CurrentValue = getgenv().Rebel.Main.Damage,
        Flag = 'DamageSliderFlag',
        Callback = function(p233)
            getgenv().Rebel.Main.Damage = tonumber(p233)
        end,
    })
    v211:CreateSection('Reach Toggles')
    v211:CreateDivider(true)

    local _ReachStatusOff = v211:CreateLabel('Reach Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)

    v211:CreateToggle({
        Name = 'Reach Status',
        CurrentValue = getgenv().Rebel.Main.Reach,
        Flag = 'ReachToggleFlag',
        Callback = function(p235)
            getgenv().Rebel.Main.Reach = p235

            if getgenv().Rebel.Main.Reach then
                _ReachStatusOff:Set('Reach Status: On', 12826899508, Color3.fromRGB(25, 25, 25), false)
            elseif not getgenv().Rebel.Main.Reach then
                _ReachStatusOff:Set('Reach Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)
            end
        end,
    })

    local _SwingStatusOff = v211:CreateLabel('Swing Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)

    v211:CreateToggle({
        Name = 'Swing Status',
        CurrentValue = getgenv().Rebel.Main.Swing,
        Flag = 'SwingToggleFlag',
        Callback = function(p237)
            getgenv().Rebel.Main.Swing = p237

            if getgenv().Rebel.Main.Swing then
                _SwingStatusOff:Set('Swing Status: On', 12826899508, Color3.fromRGB(25, 25, 25), false)
            elseif not getgenv().Rebel.Main.Swing then
                _SwingStatusOff:Set('Swing Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)
            end
        end,
    })

    local _VisualizerStatusOff = v211:CreateLabel('Visualizer Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)

    v211:CreateToggle({
        Name = 'Visualizer Status',
        CurrentValue = getgenv().Rebel.Main.Visualizer,
        Flag = 'VisualizerToggleFlag',
        Callback = function(p239)
            getgenv().Rebel.Main.Visualizer = p239

            if getgenv().Rebel.Main.Visualizer then
                _VisualizerStatusOff:Set('Visualizer Status: On', 12826899508, Color3.fromRGB(25, 25, 25), false)
            elseif not getgenv().Rebel.Main.Visualizer then
                _VisualizerStatusOff:Set('Visualizer Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)
            end
        end,
    })

    local _ToxicStatusOff = v211:CreateLabel('Toxic Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)

    v211:CreateToggle({
        Name = 'Kill Say Status',
        CurrentValue = getgenv().Rebel.Main.Toxic,
        Flag = 'ToxicToggleFlag',
        Callback = function(p241)
            getgenv().Rebel.Main.Toxic = p241

            if getgenv().Rebel.Main.Toxic then
                _ToxicStatusOff:Set('Toxic Status: On', 12826899508, Color3.fromRGB(25, 25, 25), false)
            elseif not getgenv().Rebel.Main.Toxic then
                _ToxicStatusOff:Set('Toxic Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)
            end
        end,
    })

    local v242 = u209
    local v243 = u209.CreateTab(v242, 'Player', 17132521951)

    v243:CreateSection('Player')

    local u245 = v243:CreateSlider({
        Name = 'Speed Modifier',
        Range = {16, 55},
        Increment = 1,
        CurrentValue = getgenv().Rebel.Player.Modifier,
        Flag = 'SpeedSliderFlag',
        Callback = function(p244)
            getgenv().Rebel.Player.Modifier = tonumber(p244)
        end,
    })
    local u247 = v243:CreateSlider({
        Name = 'Height Modifier',
        Range = {0, 5},
        Increment = 1,
        CurrentValue = getgenv().Rebel.Player.Height,
        Flag = 'HeightSliderFlag',
        Callback = function(p246)
            getgenv().Rebel.Player.Height = tonumber(p246)
        end,
    })

    v243:CreateSection('Player Toggles')
    v243:CreateDivider(true)

    local _BoundaryStatusOff = v243:CreateLabel('Boundary Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)

    v243:CreateToggle({
        Name = 'Boundary Counter',
        CurrentValue = getgenv().Rebel.Player.Boundary,
        Flag = 'BoundaryToggleFlag',
        Callback = function(p249)
            getgenv().Rebel.Player.Boundary = p249

            if getgenv().Rebel.Player.Boundary then
                _BoundaryStatusOff:Set('Boundary Status: On', 12826899508, Color3.fromRGB(25, 25, 25), false)
            else
                _BoundaryStatusOff:Set('Boundary Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)
            end
        end,
    })

    local _HideStatusOff = v243:CreateLabel('Hide Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)
    local u252 = v243:CreateToggle({
        Name = 'Conceal Player',
        CurrentValue = getgenv().Rebel.Player.Hiding,
        Flag = 'HideToggleFlag',
        Callback = function(p251)
            getgenv().Rebel.Player.Hiding = p251

            if getgenv().Rebel.Player.Hiding then
                Hide(getgenv().Rebel.Player.Hiding)
                _HideStatusOff:Set('Hide Status: On', 12826899508, Color3.fromRGB(25, 25, 25), false)
            else
                Hide(getgenv().Rebel.Player.Hiding)
                _HideStatusOff:Set('Hide Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)
            end
        end,
    })
    local _SpeedStatusOff = v243:CreateLabel('Speed Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)

    v243:CreateToggle({
        Name = 'Speed Status',
        CurrentValue = getgenv().Rebel.Player.Speed,
        Flag = 'SpeedToggleFlag',
        Callback = function(p254)
            getgenv().Rebel.Player.Speed = p254

            if getgenv().Rebel.Player.Speed then
                _SpeedStatusOff:Set('Speed Status: On', 12826899508, Color3.fromRGB(25, 25, 25), false)
            elseif not getgenv().Rebel.Player.Speed then
                _SpeedStatusOff:Set('Speed Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)
            end
        end,
    })

    local v255 = u209
    local v256 = u209.CreateTab(v255, 'Configurations', 6594776225)

    v256:CreateSection('Configurations')

    local u258 = v256:CreateColorPicker({
        Name = 'Reach Color',
        Color = getgenv().Rebel.Configurations.Color,
        Flag = 'ReachColorFlag',
        Callback = function(p257)
            getgenv().Rebel.Configurations.Color = p257
        end,
    })

    v256:CreateSection('Configurations Toggles')
    v256:CreateDivider(true)

    local _RainbowReachStatusOff = v256:CreateLabel('Rainbow Reach Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)

    v256:CreateToggle({
        Name = 'Rainbow Reach Status',
        CurrentValue = getgenv().Rebel.Configurations.Rainbow,
        Flag = 'RainbowReachToggleFlag',
        Callback = function(p260)
            getgenv().Rebel.Configurations.Rainbow = p260

            if getgenv().Rebel.Configurations.Rainbow then
                _RainbowReachStatusOff:Set('Rainbow Reach Status: On', 12826899508, Color3.fromRGB(25, 25, 25), false)
                u258:Set(Color3.fromRGB(0, 255, 0))
            elseif not getgenv().Rebel.Configurations.Rainbow then
                _RainbowReachStatusOff:Set('Rainbow Reach Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)
                u258:Set(Color3.fromRGB(255, 0, 0))
            end
        end,
    })

    local v261 = u209
    local v262 = u209.CreateTab(v261, 'Commands', 16149179345)

    v262:CreateSection('Statistics')

    local u268 = v262:CreateDropdown({
        Name = 'Stats User',
        Options = GetServerNames(),
        CurrentOption = {},
        MultipleOptions = false,
        Callback = function(p263)
            local v264 = next
            local v265 = p263
            local v266 = nil

            while true do
                local v267

                v266, v267 = v264(p263, v266)

                if v266 == nil then
                    break
                end

                getgenv().Rebel.Player.Stats = table.unpack(v265)
            end
        end,
    })

    StatisticsParagraph = v262:CreateParagraph({
        Title = "NA's Stats",
        Content = 'TopTime: \nTimeAlive: \nKills: \nDeaths: \nKill Death Ratio: ',
    })

    v262:CreateButton({
        Name = 'Refresh List',
        Callback = function()
            u268:Refresh(GetServerNames())
        end,
    })
    v262:CreateButton({
        Name = 'Clear Stats',
        Callback = function()
            getgenv().Rebel.Player.Stats = ''

            u268:Refresh(GetServerNames())
            StatisticsParagraph:Set({
                Title = "NA's Stats",
                Content = 'TopTime: \nTimeAlive: \nKills: \nDeaths: \nKill Death Ratio: ',
            })
        end,
    })
    v262:CreateButton({
        Name = 'Reset Prefix',
        Callback = function()
            getgenv().Rebel.Commands.Prefix = '.'
        end,
    })
    v262:CreateInput({
        Name = 'Insert Prefix',
        CurrentValue = getgenv().Rebel.Commands.Prefix,
        PlaceholderText = 'Prefix',
        RemoveTextAfterFocusLost = false,
        Flag = 'StatsPrefixInput',
        Callback = function(p269)
            getgenv().Rebel.Commands.Prefix = p269

            u207:Notify({
                Title = 'Rebel Hub',
                Content = 'Prefix: ' .. getgenv().Rebel.Commands.Prefix,
                Duration = 2.5,
                Image = 134341920489415,
            })
        end,
    })
    v262:CreateSection('Commands')
    v262:CreateDivider(true)

    local u270 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'p / prefix', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u271 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'wl / whitelist (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u272 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'uw / unwl / unwhitelist (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u273 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'c / clear / clearwl / clearwhitelist', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u274 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'wln / whitelistnearest', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u275 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'wla / whitelistall', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u276 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 't / target (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u277 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'ka / killall', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u278 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'pro / protect (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u279 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'unp / unprotect', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u280 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'v / view (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u281 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'unv / unview', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u282 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 's / speed (NUMBER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u283 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'h /height (NUMBER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u284 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 're / refresh', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u285 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'tre / tweenrefresh', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u286 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'chams (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u287 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'esp', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u288 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'unesp', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u289 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'sf / safe', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u290 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'veil / hide', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u291 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'time', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u292 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'faketime', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u293 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'to / goto (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u294 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'stats (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u295 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'kdr (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u296 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'rj / rejoin', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u297 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'hop / serverhop', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local u298 = v262:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'vsw / veilsword', 16149179345, Color3.fromRGB(25, 25, 25), false)
    local v299 = u209
    local v300 = u209.CreateTab(v299, 'Miscellaneous', 96957318452720)

    v300:CreateSection('Miscellaneous')
    v300:CreateDropdown({
        Name = 'Themes',
        Options = {
            'Default',
            'AmberGlow',
            'Amethyst',
            'Bloom',
            'DarkBlue',
            'Green',
            'Light',
            'Ocean',
            'Serenity',
        },
        CurrentOption = 'Default',
        MultipleOptions = false,
        Flag = 'ThemeFlag',
        Callback = function(p301)
            u209.ModifyTheme(p301[1])
        end,
    })
    v300:CreateDropdown({
        Name = 'Map Themes',
        Options = {
            'Default',
            'Summer',
            'Spooky',
            'Winter',
        },
        CurrentOption = getgenv().Rebel.Miscellaneous.MapTheme,
        MultipleOptions = false,
        Flag = 'MapThemeFlag',
        Callback = function(p302)
            getgenv().Rebel.Miscellaneous.MapTheme = p302[1]
        end,
    })
    v300:CreateSection('Miscellaneous Toggles')
    v300:CreateDivider(true)

    local _AntiCheatBypassStatusInactive = v300:CreateLabel('Anti-Cheat Bypass Status: Inactive', 282241292, Color3.fromRGB(25, 25, 25), false)

    if _LocalPlayer2.Character.Anticheat2.Disabled then
        _AntiCheatBypassStatusInactive:Set('Anti-Cheat Bypass Status: On', 12826899508, Color3.fromRGB(25, 25, 25), false)
    else
        _AntiCheatBypassStatusInactive:Set('Anti-Cheat Bypass Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)
    end

    v300:CreateToggle({
        Name = 'Staff Detect',
        CurrentValue = getgenv().Rebel.Miscellaneous.Staff,
        Flag = 'StaffToggleFlag',
        Callback = function(p304)
            getgenv().Rebel.Miscellaneous.Staff = p304

            if getgenv().Rebel.Miscellaneous.Staff then
                u207:Notify({
                    Title = 'Rebel Hub',
                    Content = 'Staff Detector Activated!',
                    Duration = 2.5,
                    Image = 134341920489415,
                })
            else
                u207:Notify({
                    Title = 'Rebel Hub',
                    Content = 'Staff Detector De-Activated!',
                    Duration = 2.5,
                    Image = 134341920489415,
                })
            end
        end,
    })
    v300:CreateToggle({
        Name = 'Anti-AFK',
        CurrentValue = getgenv().Rebel.Miscellaneous.AntiAFK,
        Flag = 'AntiAFKToggleFlag',
        Callback = function(p305)
            getgenv().Rebel.Miscellaneous.AntiAFK = p305

            if not AntiAFKGlobal or _G.AntiAFKGlobalDebug then
                pcall(function()
                    getgenv().AntiAFKGlobal = true
                end)

                if getgenv().Rebel.Miscellaneous.AntiAFK then
                    local v306 = getconnections or get_signal_cons

                    if v306 then
                        local v307, v308, v309 = pairs(v306(_LocalPlayer2.Idled))

                        while true do
                            local v310

                            v309, v310 = v307(v308, v309)

                            if v309 == nil then
                                break
                            end
                            if v310.Disable then
                                v310:Disable()
                            elseif v310.Disconnect then
                                v310:Disconnect()
                            end
                        end
                    else
                        local u311 = cloneref(_VirtualUser)

                        _LocalPlayer2.Idled:Connect(function()
                            u311:CaptureController()
                            u311:ClickButton2(Vector2.new())
                        end)
                    end

                    u207:Notify({
                        Title = 'Rebel Hub',
                        Content = 'Anti-AFK Activated!',
                        Duration = 2.5,
                        Image = 134341920489415,
                    })
                elseif not getgenv().Rebel.Miscellaneous.AntiAFK then
                    u207:Notify({
                        Title = 'Rebel Hub',
                        Content = 'Please rejoin to disable Anti-AFK bypass!',
                        Duration = 2.5,
                        Image = 134341920489415,
                    })
                end
            end
        end,
    })
    v300:CreateToggle({
        Name = 'Auto Rejoin',
        CurrentValue = getgenv().Rebel.Miscellaneous.Rejoin,
        Flag = 'AutoRejoinToggleFlag',
        Callback = function(p312)
            getgenv().Rebel.Miscellaneous.Rejoin = p312

            u207:Notify({
                Title = 'Rebel Hub',
                Content = getgenv().Rebel.Miscellaneous.Rejoin and 'Auto Rejoin Activated!' or 'Auto Rejoin De-Activated!',
                Duration = 2.5,
                Image = 134341920489415,
            })
        end,
    })
    v300:CreateToggle({
        Name = 'Auto Load',
        CurrentValue = getgenv().Rebel.Miscellaneous.Load,
        Flag = 'AutoLoadToggleFlag',
        Callback = function(p313)
            getgenv().Rebel.Miscellaneous.Load = p313

            if getgenv().Rebel.Miscellaneous.Load then
                queue_on_teleport('loadstring(game:HttpGet("https://raw.githubusercontent.com/OptioniaI/Rebel/main/main.lua"))();')
            end
        end,
    })
    v300:CreateSection('Miscellaneous Buttons')
    v300:CreateDivider(true)
    v300:CreateButton({
        Name = 'Rejoin',
        Callback = function()
            ServerRejoin()
        end,
    })

    local u314 = v300:CreateButton({
        Name = 'Server Hop',
        Callback = function()
            ServerHop()
        end,
    })

    v300:CreateSection('Scripts')
    v300:CreateDivider(true)
    v300:CreateButton({
        Name = 'Infinite Yield',
        Callback = function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
        end,
    })
    v300:CreateButton({
        Name = 'Dark Dex',
        Callback = function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/infyiff/backup/main/dex.lua'))()
        end,
    })

    local v315 = u207

    u207.LoadConfiguration(v315)

    function ExecuteCommandsListUpdate()
        pcall(function()
            u270:Set(getgenv().Rebel.Commands.Prefix .. 'p / prefix', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u271:Set(getgenv().Rebel.Commands.Prefix .. 'wl / whitelist (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u272:Set(getgenv().Rebel.Commands.Prefix .. 'uw / unwl / unwhitelist (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u273:Set(getgenv().Rebel.Commands.Prefix .. 'c / clear / clearwl / clearwhitelist', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u274:Set(getgenv().Rebel.Commands.Prefix .. 'wln / whitelistnearest', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u275:Set(getgenv().Rebel.Commands.Prefix .. 'wla / whitelistall', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u276:Set(getgenv().Rebel.Commands.Prefix .. 't / target (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u277:Set(getgenv().Rebel.Commands.Prefix .. 'ka / killall', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u278:Set(getgenv().Rebel.Commands.Prefix .. 'pro / protect (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u279:Set(getgenv().Rebel.Commands.Prefix .. 'unp / unprotect', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u280:Set(getgenv().Rebel.Commands.Prefix .. 'v / view (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u281:Set(getgenv().Rebel.Commands.Prefix .. 'unv / unview', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u282:Set(getgenv().Rebel.Commands.Prefix .. 's / speed (NUMBER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u283:Set(getgenv().Rebel.Commands.Prefix .. 'h /height (NUMBER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u284:Set(getgenv().Rebel.Commands.Prefix .. 're / refresh', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u285:Set(getgenv().Rebel.Commands.Prefix .. 'tre / tweenrefresh', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u286:Set(getgenv().Rebel.Commands.Prefix .. 'chams (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u287:Set(getgenv().Rebel.Commands.Prefix .. 'esp', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u288:Set(getgenv().Rebel.Commands.Prefix .. 'unesp', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u289:Set(getgenv().Rebel.Commands.Prefix .. 'sf / safe', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u290:Set(getgenv().Rebel.Commands.Prefix .. 'veil / hide', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u291:Set(getgenv().Rebel.Commands.Prefix .. 'time', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u292:Set(getgenv().Rebel.Commands.Prefix .. 'faketime', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u293:Set(getgenv().Rebel.Commands.Prefix .. 'to / goto (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u294:Set(getgenv().Rebel.Commands.Prefix .. 'stats (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u295:Set(getgenv().Rebel.Commands.Prefix .. 'kdr (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u296:Set(getgenv().Rebel.Commands.Prefix .. 'rj / rejoin', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u297:Set(getgenv().Rebel.Commands.Prefix .. 'hop / serverhop', 16149179345, Color3.fromRGB(25, 25, 25), false)
            u298:Set(getgenv().Rebel.Commands.Prefix .. 'vsw / veilsword', 16149179345, Color3.fromRGB(25, 25, 25), false)
        end)
    end

    _RunService.PreRender:Connect(function()
        pcall(function()
            ExecuteReach()
            ExecuteBoxReach()
            ExecuteStaffDetection()
            ExecuteMapTheme()
            ExecuteESP()
            ExecuteSpeed()
            ExecuteHeight()
            ExecuteSwingTool()
            ExecuteUnhideOnDeath()
            ExecuteProtectPlayer()
            ExecuteAntiKick()
            ExecuteCheckStats()
            ExecuteCommandsListUpdate()
        end)
    end)

    function _TextChatService.OnIncomingMessage(p316)
        if _TextChatService:FindFirstChild('TextChatMessageProperties') then
            _TextChatService:FindFirstChild('TextChatMessageProperties'):Destroy()
        end

        local _TextChatMessageProperties = Instance.new('TextChatMessageProperties', _TextChatService)

        if _Players:GetPlayerByUserId(p316.TextSource.UserId) == _LocalPlayer2 then
            local v318 = p316.Text:lower()

            if string.sub(v318, 1, 1) == getgenv().Rebel.Commands.Prefix then
                local v319 = string.find(v318, ' ')
                local v320

                if v319 then
                    v320 = string.sub(v318, 2, v319 - 1)
                else
                    v320 = string.sub(v318, 2)
                end
                if v320 == 'p' or v320 == 'prefix' then
                    local v321 = string.sub(v318, v319 + 1)

                    getgenv().Rebel.Commands.Prefix = v321

                    u207:Notify({
                        Title = 'Rebel Hub',
                        Content = 'Prefix: ' .. getgenv().Rebel.Commands.Prefix,
                        Duration = 2.5,
                        Image = 134341920489415,
                    })
                elseif v320 == 're' or v320 == 'refresh' then
                    local _CFrame2 = _LocalPlayer2.Character:WaitForChild('HumanoidRootPart').CFrame

                    _LocalPlayer2.Character.Humanoid.Health = 0

                    task.wait(0.1)

                    local v323 = next
                    local v324, v325 = _LocalPlayer2.Character:GetChildren()

                    while true do
                        local v326

                        v325, v326 = v323(v324, v325)

                        if v325 == nil then
                            break
                        end
                        if v326:IsA('Accessory') then
                            v326.Handle.Anchored = true
                        elseif v326:IsA('BasePart') then
                            v326.Anchored = true

                            v326:Remove()
                        end
                    end

                    _LocalPlayer2.CharacterAdded:Wait():WaitForChild('HumanoidRootPart').CFrame = _CFrame2
                elseif v320 == 'tre' or v320 == 'tweenrefresh' then
                    local _CFrame3 = _LocalPlayer2.Character.HumanoidRootPart.CFrame

                    _LocalPlayer2.Character.Humanoid.Health = 0

                    task.wait(0.1)

                    local v328 = next
                    local v329, v330 = _LocalPlayer2.Character:GetChildren()

                    while true do
                        local v331

                        v330, v331 = v328(v329, v330)

                        if v330 == nil then
                            break
                        end
                        if v331:IsA('Accessory') then
                            v331.Handle.Anchored = true
                        elseif v331:IsA('BasePart') then
                            v331.Anchored = true

                            v331:Remove()
                        end
                    end

                    _LocalPlayer2.CharacterAdded:Wait()
                    _TweenService:Create(_LocalPlayer2.Character:WaitForChild('HumanoidRootPart'), TweenInfo.new((_LocalPlayer2.Character:WaitForChild('HumanoidRootPart').Position - _CFrame3.Position).Magnitude / tonumber(55), Enum.EasingStyle.Linear), {CFrame = _CFrame3}):Play()
                elseif v320 == 'chams' then
                    local v332 = string.sub(v318, v319 + 1)
                    local v333, v334, v335 = pairs(Shorten(v332))

                    while true do
                        local v336

                        v335, v336 = v333(v334, v335)

                        if v335 == nil then
                            break
                        end
                        if v336 ~= _LocalPlayer2 and v336.Character.Humanoid.Health > 0 then
                            repeat
                                task.wait()
                                AddHighlight(v336, 2)
                            until v336.Character.Humanoid.Health <= 0
                        end
                    end
                elseif v320 == 'esp' then
                    getgenv().Rebel.Player.ESP = true
                elseif v320 == 'unesp' then
                    getgenv().Rebel.Player.ESP = false
                elseif v320 == 'vsw' or v320 == 'veilsword' then
                    local v337 = _LocalPlayer2.Character:FindFirstChildOfClass('Tool') or _LocalPlayer2.Backpack:FindFirstChildOfClass('Tool')

                    if v337 then
                        v337.Parent = _LocalPlayer2.Backpack
                        v337.GripPos = Vector3.new(1500, 0, 0)
                        v337.Parent = _LocalPlayer2.Character
                    end

                    task.wait(0.01)

                    if _LocalPlayer2.Character.Humanoid then
                        local v338 = next
                        local v339, v340 = _LocalPlayer2.Character.Humanoid:GetPlayingAnimationTracks()

                        while true do
                            local v341

                            v340, v341 = v338(v339, v340)

                            if v340 == nil then
                                break
                            end

                            v341:Stop()
                        end
                    end
                elseif v320 == 'v' or v320 == 'view' then
                    local v342 = string.sub(v318, v319 + 1)

                    getgenv().Rebel.Player.Spectate = true

                    local v343 = next
                    local v344, v345 = Shorten(v342)

                    while true do
                        local u346

                        v345, u346 = v343(v344, v345)

                        if v345 == nil then
                            break
                        end
                        if u346 ~= _LocalPlayer2 and u346.Character and u346.Character:FindFirstChild('Humanoid') then
                            local u347 = nil

                            u347 = _Players.PlayerRemoving:Connect(function(p348)
                                if p348 == u346 then
                                    getgenv().Rebel.Player.Spectate = false

                                    u347:Disconnect()

                                    if _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('Humanoid') then
                                        _Workspace.CurrentCamera.CameraSubject = _LocalPlayer2.Character.Humanoid
                                    end
                                end
                            end)

                            repeat
                                task.wait()

                                _Workspace.CurrentCamera.CameraSubject = u346.Character.Humanoid
                            until getgenv().Rebel.Player.Spectate == false
                        end
                    end
                elseif v320 == 'unv' or v320 == 'unview' then
                    getgenv().Rebel.Player.Spectate = false

                    task.wait(0.1)

                    _Workspace.CurrentCamera.CameraSubject = _LocalPlayer2.Character.Humanoid
                elseif v320 == 'to' or v320 == 'goto' then
                    local v349 = string.sub(v318, v319 + 1)

                    if getgenv().Rebel.Player.Hiding then
                        local v350, v351, v352 = pairs(Shorten(v349))

                        while true do
                            local u353

                            v352, u353 = v350(v351, v352)

                            if v352 == nil then
                                break
                            end
                            if u353 ~= _LocalPlayer2 and u353.Character.Humanoid.Health > 0 then
                                local u354 = nil

                                u354 = _RunService.PreRender:Connect(function()
                                    pcall(function()
                                        local v355 = (_LocalPlayer2.Character.HumanoidRootPart.Position - u353.Character.HumanoidRootPart.Position).Magnitude / tonumber(55)

                                        _TweenService:Create(_LocalPlayer2.Character.HumanoidRootPart, TweenInfo.new(v355, Enum.EasingStyle.Linear), {
                                            CFrame = u353.Character.HumanoidRootPart.CFrame * CFrame.new(0, -3, 0),
                                        }):Play()

                                        if (u353.Character.HumanoidRootPart.Position - _LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude >= 5 then
                                            if u353.Character.Humanoid.Health <= 0 then
                                                u354:Disconnect()
                                            end
                                        else
                                            u354:Disconnect()
                                        end
                                    end)
                                end)
                            end
                        end
                    else
                        local v356, v357, v358 = pairs(Shorten(v349))

                        while true do
                            local u359

                            v358, u359 = v356(v357, v358)

                            if v358 == nil then
                                break
                            end
                            if u359 ~= _LocalPlayer2 and u359.Character.Humanoid.Health > 0 then
                                local u360 = nil

                                u360 = _RunService.PreRender:Connect(function()
                                    pcall(function()
                                        local v361 = (_LocalPlayer2.Character.HumanoidRootPart.Position - u359.Character.HumanoidRootPart.Position).Magnitude / tonumber(55)

                                        _TweenService:Create(_LocalPlayer2.Character.HumanoidRootPart, TweenInfo.new(v361, Enum.EasingStyle.Linear), {
                                            CFrame = u359.Character.HumanoidRootPart.CFrame,
                                        }):Play()

                                        if (u359.Character.HumanoidRootPart.Position - _LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude >= 5 then
                                            if u359.Character.Humanoid.Health <= 0 then
                                                u360:Disconnect()
                                            end
                                        else
                                            u360:Disconnect()
                                        end
                                    end)
                                end)
                            end
                        end
                    end
                elseif v320 == 'stats' then
                    local v362 = string.sub(v318, v319 + 1)
                    local v363 = next
                    local v364, v365 = Shorten(v362)

                    while true do
                        local v366

                        v365, v366 = v363(v364, v365)

                        if v365 == nil then
                            break
                        end

                        getgenv().Rebel.Player.Stats = v366

                        u207:Notify({
                            Title = 'Rebel Hub',
                            Content = 'Check Commands Tab to see ' .. v366.Name .. "'s stats.",
                            Duration = 2.5,
                            Image = 134341920489415,
                        })
                    end
                elseif v320 == 'kdr' then
                    local v367 = string.sub(v318, v319 + 1)
                    local v368 = next
                    local v369, v370 = Shorten(v367)

                    while true do
                        local v371

                        v370, v371 = v368(v369, v370)

                        if v370 == nil then
                            break
                        end
                        if v371 ~= _LocalPlayer2 then
                            u207:Notify({
                                Title = 'Rebel Hub',
                                Content = v371.Name .. "'s KDR:\n" .. GetKDR(v371),
                                Duration = 2.5,
                                Image = 134341920489415,
                            })
                        end
                    end
                elseif v320 == 'faketime' then
                    if _Gifts:FindFirstChild('PartOne') then
                        _Gifts:FindFirstChild('PartOne'):Remove()
                    end
                    if _Gifts:FindFirstChild('PartTwo') then
                        _Gifts:FindFirstChild('PartTwo'):Remove()
                    end

                    local _Part3 = Instance.new('Part', _Gifts)
                    local _Part4 = Instance.new('Part', _Gifts)

                    _Part3.Name = 'PartOne'
                    _Part3.Anchored = true
                    _Part3.CanCollide = false
                    _Part3.Size = Vector3.new(4, 4, 4)
                    _Part3.CFrame = CFrame.new(0, 5, -55)
                    _Part3.Material = 'Asphalt'
                    _Part4.Name = 'PartTwo'
                    _Part4.Anchored = true
                    _Part4.CanCollide = false
                    _Part4.Size = Vector3.new(4, 4, 4)
                    _Part4.CFrame = CFrame.new(0, 5, 55)
                    _Part4.Material = 'Asphalt'

                    _Part3.Touched:Connect(function()
                        _Part3:Destroy()
                    end)
                    _Part4.Touched:Connect(function()
                        _Part4:Destroy()
                    end)
                elseif v320 == 'time' then
                    function PlayTween(p374, p375, p376)
                        if p374 and p374.Parent then
                            local v377 = _TweenService:Create(_LocalPlayer2.Character.HumanoidRootPart, TweenInfo.new((_LocalPlayer2.Character.HumanoidRootPart.Position - p374.Position).Magnitude / p376, Enum.EasingStyle.Linear), {CFrame = p375})

                            v377:Play()
                            v377.Completed:Wait()
                        end
                    end

                    local v378 = 0

                    if getgenv().Rebel.Player.Hiding then
                        local v379 = _Gifts
                        local v380, v381, v382 = ipairs(v379:GetChildren())

                        while true do
                            local v383

                            v382, v383 = v380(v381, v382)

                            if v382 == nil then
                                break
                            end
                            if v383:IsA('BasePart') and v383.Parent ~= nil then
                                v378 = v378 + 1

                                local _ = _LocalPlayer2.Character.HumanoidRootPart.CFrame

                                PlayTween(v383, v383.CFrame * CFrame.new(0, -3, 0), 55)
                                task.wait(0.25)
                                PlayTween(_SpawnLocation, _SpawnLocation.CFrame * CFrame.new(2, -3, 0), 55)
                            end
                        end
                    else
                        local v384 = _Gifts
                        local v385, v386, v387 = ipairs(v384:GetChildren())

                        while true do
                            local v388

                            v387, v388 = v385(v386, v387)

                            if v387 == nil then
                                break
                            end
                            if v388:IsA('BasePart') and v388.Parent ~= nil then
                                v378 = v378 + 1

                                local _ = _LocalPlayer2.Character.HumanoidRootPart.CFrame

                                PlayTween(v388, v388.CFrame, 55)
                                task.wait(0.25)
                                PlayTween(_SpawnLocation, _SpawnLocation.CFrame * CFrame.new(2, 2.5, 0), 55)
                            end
                        end
                    end
                elseif v320 == 'veil' or v320 == 'hide' then
                    getgenv().Rebel.Player.Hiding = not getgenv().Rebel.Player.Hiding

                    if getgenv().Rebel.Player.Hiding then
                        Hide(getgenv().Rebel.Player.Hiding)
                        u252:Set(getgenv().Rebel.Player.Hiding)
                        _HideStatusOff:Set('Hide Status: On', 12826899508, Color3.fromRGB(25, 25, 25), false)
                    else
                        Hide(getgenv().Rebel.Player.Hiding)
                        u252:Set(getgenv().Rebel.Player.Hiding)
                        _HideStatusOff:Set('Hide Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)
                    end
                elseif v320 == 'sf' or v320 == 'safe' then
                    if getgenv().Rebel.Player.Hiding then
                        local v389 = (_LocalPlayer2.Character.HumanoidRootPart.Position - _SpawnLocation.Position).Magnitude / tonumber(55)

                        _TweenService:Create(_LocalPlayer2.Character.HumanoidRootPart, TweenInfo.new(v389, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                            CFrame = _SpawnLocation.CFrame * CFrame.new(0, -3, 0),
                        }):Play()
                    else
                        local v390 = (_LocalPlayer2.Character.HumanoidRootPart.Position - _SpawnLocation.Position).Magnitude / tonumber(55)

                        _TweenService:Create(_LocalPlayer2.Character.HumanoidRootPart, TweenInfo.new(v390, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                            CFrame = _SpawnLocation.CFrame * CFrame.new(0, 2.5, 0),
                        }):Play()
                    end
                elseif v320 == 'pro' or v320 == 'protect' then
                    local v391 = string.sub(v318, v319 + 1)
                    local v392 = next
                    local v393, v394 = Shorten(v391)

                    while true do
                        local v395

                        v394, v395 = v392(v393, v394)

                        if v394 == nil then
                            break
                        end
                        if v395 ~= _LocalPlayer2 and table.find(getgenv().Rebel.Main.Whitelist, v395.UserId) then
                            getgenv().Rebel.Main.Protecting = v395.Name
                        end
                    end
                elseif v320 == 'unp' or v320 == 'unprotect' then
                    getgenv().Rebel.Main.Protecting = ''

                    _LocalPlayer2.Character.Humanoid:ChangeState(3)
                elseif v320 == 'ka' or v320 == 'killall' then
                    local v396 = next
                    local v397, v398 = _Players:GetPlayers()

                    while true do
                        local v399

                        v398, v399 = v396(v397, v398)

                        if v398 == nil then
                            break
                        end
                        if v399 ~= _LocalPlayer2 and (v399.Character.Humanoid.Health > 0 and not (table.find(getgenv().Rebel.Main.Whitelist, v399.UserId) or IsInSpawn(v399.Character.HumanoidRootPart.Position))) then
                            local _CFrame4 = _LocalPlayer2.Character.HumanoidRootPart.CFrame
                            local v401 = (_LocalPlayer2.Character.HumanoidRootPart.Position - v399.Character.HumanoidRootPart.Position).Magnitude / tonumber(math.huge)

                            _TweenService:Create(_LocalPlayer2.Character.HumanoidRootPart, TweenInfo.new(v401, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                CFrame = v399.Character.HumanoidRootPart.CFrame * CFrame.new(-1.5, 0, 0),
                            }):Play()
                            task.wait(0.07)

                            _LocalPlayer2.Character.HumanoidRootPart.CFrame = _CFrame4
                        end
                    end
                elseif v320 == 't' or v320 == 'target' then
                    local v402 = string.sub(v318, v319 + 1)

                    if getgenv().Rebel.Player.Hiding then
                        local v403 = next
                        local v404, v405 = Shorten(v402)

                        while true do
                            local v406

                            v405, v406 = v403(v404, v405)

                            if v405 == nil then
                                break
                            end
                            if v406.Character.Humanoid.Health > 0 and not (table.find(getgenv().Rebel.Main.Whitelist, v406.UserId) or IsInSpawn(v406.Character.HumanoidRootPart.Position)) then
                                local _CFrame5 = _LocalPlayer2.Character.HumanoidRootPart.CFrame
                                local v408 = (_LocalPlayer2.Character.HumanoidRootPart.Position - v406.Character.HumanoidRootPart.Position).Magnitude / tonumber(math.huge)

                                _TweenService:Create(_LocalPlayer2.Character.HumanoidRootPart, TweenInfo.new(v408, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                    CFrame = v406.Character.HumanoidRootPart.CFrame * CFrame.new(-1.5, -3, 0),
                                }):Play()
                                task.wait(0.075)

                                _LocalPlayer2.Character.HumanoidRootPart.CFrame = _CFrame5
                            end
                        end
                    else
                        local v409 = next
                        local v410, v411 = Shorten(v402)

                        while true do
                            local v412

                            v411, v412 = v409(v410, v411)

                            if v411 == nil then
                                break
                            end
                            if v412.Character.Humanoid.Health > 0 and not (table.find(getgenv().Rebel.Main.Whitelist, v412.UserId) or IsInSpawn(v412.Character.HumanoidRootPart.Position)) then
                                local _CFrame6 = _LocalPlayer2.Character.HumanoidRootPart.CFrame
                                local v414 = (_LocalPlayer2.Character.HumanoidRootPart.Position - v412.Character.HumanoidRootPart.Position).Magnitude / tonumber(math.huge)

                                _TweenService:Create(_LocalPlayer2.Character.HumanoidRootPart, TweenInfo.new(v414, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                    CFrame = v412.Character.HumanoidRootPart.CFrame * CFrame.new(-1.5, 0, 0),
                                }):Play()
                                task.wait(0.075)

                                _LocalPlayer2.Character.HumanoidRootPart.CFrame = _CFrame6
                            end
                        end
                    end
                elseif v320 == 'wln' or v320 == 'whitelistnearest' then
                    local v415 = next
                    local v416, v417 = _Players:GetPlayers()

                    while true do
                        local v418

                        v417, v418 = v415(v416, v417)

                        if v417 == nil then
                            break
                        end
                        if v418 ~= _LocalPlayer2 and (not CheckWhitelist(v418.UserId) and (v418.Character.HumanoidRootPart.Position - _LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude < 30) then
                            table.insert(getgenv().Rebel.Main.Whitelist, v418.UserId)
                            u207:Notify({
                                Title = 'Rebel Hub',
                                Content = v418.Name .. ' Whitelisted!',
                                Duration = 2.5,
                                Image = 134341920489415,
                            })
                            u231:Refresh(GetServerNames())
                        end
                    end
                elseif v320 == 'wla' or v320 == 'whitelistall' then
                    local v419 = next
                    local v420, v421 = _Players:GetPlayers()

                    while true do
                        local v422

                        v421, v422 = v419(v420, v421)

                        if v421 == nil then
                            break
                        end
                        if v422 ~= _LocalPlayer2 and not CheckWhitelist(v422.UserId) then
                            table.insert(getgenv().Rebel.Main.Whitelist, v422.UserId)
                            u207:Notify({
                                Title = 'Rebel Hub',
                                Content = 'Whitelisted Everyone!',
                                Duration = 2.5,
                                Image = 134341920489415,
                            })
                            u231:Refresh(GetServerNames())
                        end
                    end
                elseif v320 == 'wl' or v320 == 'whitelist' then
                    local v423 = string.sub(v318, v319 + 1)
                    local v424 = next
                    local v425, v426 = Shorten(v423)

                    while true do
                        local v427

                        v426, v427 = v424(v425, v426)

                        if v426 == nil then
                            break
                        end
                        if v427 ~= _LocalPlayer2 and not CheckWhitelist(v427.UserId) then
                            table.insert(getgenv().Rebel.Main.Whitelist, v427.UserId)
                            u207:Notify({
                                Title = 'Rebel Hub',
                                Content = v427.Name .. ' Whitelisted!',
                                Duration = 2.5,
                                Image = 134341920489415,
                            })
                            u231:Refresh(GetServerNames())

                            break
                        end
                    end
                elseif v320 == 'uw' or (v320 == 'unwl' or v320 == 'unwhitelist') then
                    local v428 = string.sub(v318, v319 + 1)
                    local v429 = next
                    local v430, v431 = Shorten(v428)

                    while true do
                        local v432

                        v431, v432 = v429(v430, v431)

                        if v431 == nil then
                            break
                        end
                        if v432 ~= _LocalPlayer2 then
                            RemoveWhitelist(v432.UserId)
                            u207:Notify({
                                Title = 'Rebel Hub',
                                Content = v432.Name .. ' Un-Whitelisted!',
                                Duration = 2.5,
                                Image = 134341920489415,
                            })

                            break
                        end
                    end
                elseif v320 == 'c' or (v320 == 'clear' or (v320 == 'clearwl' or v320 == 'clearwhitelist')) then
                    table.clear(getgenv().Rebel.Main.Whitelist)
                    u231:Refresh(GetServerNames())
                    u231:Set({})
                    u207:Notify({
                        Title = 'Rebel Hub',
                        Content = 'Whitelist Cleared!',
                        Duration = 2.5,
                        Image = 134341920489415,
                    })
                elseif v320 == 's' or v320 == 'speed' then
                    local v433 = string.sub(v318, v319 + 1)

                    getgenv().Rebel.Player.Modifier = tonumber(v433)

                    u245:Set(getgenv().Rebel.Player.Modifier)
                elseif v320 == 'h' or v320 == 'height' then
                    local v434 = string.sub(v318, v319 + 1)

                    getgenv().Rebel.Player.Height = tonumber(v434)

                    u247:Set(getgenv().Rebel.Player.Height)
                elseif v320 == 'rj' or v320 == 'rejoin' then
                    ServerRejoin()
                elseif v320 == 'hop' or v320 == 'serverhop' then
                    u314()
                end

                _TextChatMessageProperties.PrefixText = ''
                _TextChatMessageProperties.Text = ''

                return false
            end
        end

        return _TextChatMessageProperties
    end

    _StudEvent.OnClientEvent:Connect(function(p435, p436)
        if typeof(p435) == 'Instance' and (typeof(p436) == 'Instance' and (p435:IsA('Player') and (p436:IsA('Player') and (p436 == _LocalPlayer2 and getgenv().Rebel.Main.Toxic)))) then
            _RBXGeneral:SendAsync((getgenv().Rebel.Main.Messages[math.random(#getgenv().Rebel.Main.Messages)]:gsub('{p}', _LocalPlayer2.Name):gsub('{t}', p435.Name)))
        end
    end)

    while task.wait() do
        pcall(function()
            if getgenv().Rebel.Player.Boundary then
                AntiBoundary()
                OldGroundPosition()
            end
        end)
        pcall(function()
            if getgenv().Rebel.Miscellaneous.FPS then
                __2.Size = UDim2.new(1.25, 0, 1, 0)

                if __3:FindFirstChild('Title') then
                    __3:FindFirstChild('Title'):Destroy()
                end

                local _TextLabel2 = Instance.new('TextLabel', __3)

                _TextLabel2.TextScaled = true
                _TextLabel2.Name = 'Title'
                _TextLabel2.Text = '999 FPS'
                _TextLabel2.Transparency = 1
                _TextLabel2.TextTransparency = 0
                _TextLabel2.TextStrokeTransparency = 0
                _TextLabel2.Size = UDim2.new(0.2, 0, 1, 0)
                _TextLabel2.Position = UDim2.new(0.96, 0, 0, 0)
                _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)

                GetFPS(_TextLabel2)
            end
        end)
    end
elseif v14[v12] then
    _Notify({
        Title = 'Rebel Hub',
        Description = 'Blacklisted!',
        Duration = 5,
    })
    setclipboard('https://discord.gg/3rdN6V9hQf')
    v4({
        Url = 'http://127.0.0.1:6463/rpc?v=1',
        Method = 'POST',
        Headers = {
            ['Content-Type'] = 'application/json',
            Origin = 'https://discord.com',
        },
        Body = _HttpService:JSONEncode({
            cmd = 'INVITE_BROWSER',
            args = {
                code = '3rdN6V9hQf',
            },
        }),
    })
    task.wait(1)
    _LocalPlayer:Kick('Rebel:\n\nYou are blacklisted from Rebel Hub.\n\nDiscord: https://discord.gg/3rdN6V9hQf')
else
    _Notify({
        Title = 'Error',
        Description = 'You are not whitelisted',
        Duration = 5,
    })
end
