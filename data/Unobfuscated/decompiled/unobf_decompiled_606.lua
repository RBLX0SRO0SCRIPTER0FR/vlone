
getgenv().RebelFree = true

loadstring(game:HttpGet('https://raw.githubusercontent.com/OptioniaI/RLOG/refs/heads/main/GETVERSION.lua'))()

local _TextChatService = game:GetService('TextChatService')
local _TeleportService = game:GetService('TeleportService')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _TweenService = game:GetService('TweenService')
local _HttpService = game:GetService('HttpService')
local _VirtualUser = game:GetService('VirtualUser')
local _RunService = game:GetService('RunService')
local _Workspace = game:GetService('Workspace')
local _CoreGui = game:GetService('CoreGui')
local _Players = game:GetService('Players')
local _RBXGeneral = _TextChatService:WaitForChild('TextChannels'):WaitForChild('RBXGeneral')
local _Structure = _Workspace:FindFirstChild('Structure')

_Workspace:FindFirstChild('Gifts')

local _SpawnLocation = _Structure.SpawnLocation
local _KillPart = _Structure.KillPart.KillPart
local _StudEvent = _ReplicatedStorage.Remotes:WaitForChild('StudEvent')
local _UnibarMenu = _CoreGui:FindFirstChild('TopBarApp').TopBarApp.UnibarLeftFrame.UnibarMenu
local __2 = _UnibarMenu['2']['2']
local __3 = _UnibarMenu['2']['3']
local _Camera = _Workspace.Camera
local _LocalPlayer = _Players.LocalPlayer
local _Client = _LocalPlayer:WaitForChild('PlayerScripts'):WaitForChild('Client')
local u22 = not request and (not (http and http.request or http_request) and (not (fluxus and fluxus.request) and syn))

if u22 then
    u22 = syn.request
end

function Shorten(p23)
    local v24 = _Players
    local v25, v26, v27 = pairs(v24:GetPlayers())
    local v28 = {}

    while true do
        local v29

        v27, v29 = v25(v26, v27)

        if v27 == nil then
            break
        end
        if v29.Name:lower():sub(1, #p23) == p23:lower() or v29.DisplayName:lower():sub(1, #p23) == p23:lower() then
            table.insert(v28, v29)
        end
    end

    return v28
end
function GetServerNames()
    local v30 = _Players
    local v31, v32, v33 = ipairs(v30:GetPlayers())
    local v34 = {}

    while true do
        local v35

        v33, v35 = v31(v32, v33)

        if v33 == nil then
            break
        end
        if v35 ~= _LocalPlayer then
            table.insert(v34, v35.Name)
        end
    end

    return v34
end
function CheckWhitelist(p36)
    local v37, v38, v39 = ipairs(getgenv().Rebel.Main.Whitelist)

    while true do
        local v40

        v39, v40 = v37(v38, v39)

        if v39 == nil then
            break
        end
        if v40 == p36 then
            return true
        end
    end

    return false
end
function RemoveWhitelist(p41)
    local v42, v43, v44 = ipairs(getgenv().Rebel.Main.Whitelist)

    while true do
        local v45

        v44, v45 = v42(v43, v44)

        if v44 == nil then
            break
        end
        if v45 == p41 then
            table.remove(getgenv().Rebel.Main.Whitelist, v44)

            break
        end
    end
end
function IsInSpawn(p46)
    local v47 = CFrame.new(0, 0, 0)
    local v48 = math.abs(p46.X - v47.Position.X)
    local v49 = math.abs(p46.Z - v47.Position.Z)

    return v48 <= 27.5 and v49 <= 27.5
end
function GetFPS(p50)
    local v51 = math.floor(1 / _RunService.Heartbeat:Wait())

    p50.Text = string.format('%d FPS', v51)
end
function ServerHop()
    pcall(function()
        if u22 then
            local v52 = {}
            local v53, u54 = pcall(function()
                return u22({
                    Url = string.format('https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Desc&limit=100&excludeFullGames=true', game.PlaceId),
                })
            end)

            if v53 and (u54 and u54.Body) then
                local v55, v56 = pcall(function()
                    return _HttpService:JSONDecode(u54.Body)
                end)

                if v55 and (v56 and v56.data) then
                    local v57, v58, v59 = ipairs(v56.data)

                    while true do
                        local v60

                        v59, v60 = v57(v58, v59)

                        if v59 == nil then
                            break
                        end
                        if type(v60) == 'table' and (tonumber(v60.playing) and (tonumber(v60.maxPlayers) and (v60.playing < v60.maxPlayers and v60.id ~= game.JobId))) then
                            table.insert(v52, v60.id)
                        end
                    end
                end
            end
            if #v52 <= 0 then
                return
            end

            _TeleportService:TeleportToPlaceInstance(game.PlaceId, v52[math.random(1, #v52)], _LocalPlayer)
        end
    end)
end
function StaffServerHop(p61)
    pcall(function()
        if u22 then
            local v62 = {}
            local v63, u64 = pcall(function()
                return u22({
                    Url = string.format('https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Desc&limit=100&excludeFullGames=true', game.PlaceId),
                })
            end)

            if v63 and (u64 and u64.Body) then
                local v65, v66 = pcall(function()
                    return _HttpService:JSONDecode(u64.Body)
                end)

                if v65 and (v66 and v66.data) then
                    local v67, v68, v69 = ipairs(v66.data)

                    while true do
                        local v70

                        v69, v70 = v67(v68, v69)

                        if v69 == nil then
                            break
                        end
                        if type(v70) == 'table' and (tonumber(v70.playing) and (tonumber(v70.maxPlayers) and (v70.playing < v70.maxPlayers and v70.id ~= game.JobId))) then
                            table.insert(v62, v70.id)
                        end
                    end
                end
            end
            if #v62 <= 0 then
                _LocalPlayer:Kick('* Staff Detection *\n' .. p61.Name .. ' is a staff member.')

                getgenv().Rebel.Miscellaneous.Rejoin = false

                AutoRejoinToggle:Set(false)
            else
                _TeleportService:TeleportToPlaceInstance(game.PlaceId, v62[math.random(1, #v62)], _LocalPlayer)
            end
        end
    end)
end
function ServerRejoin()
    pcall(function()
        _TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, _LocalPlayer)
    end)
end
function AntiKickScreen()
    pcall(function()
        if _CoreGui.RobloxPromptGui.promptOverlay:FindFirstChild('ErrorPrompt') then
            _TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, _LocalPlayer)
        end
    end)
end
function MapModifier(p71)
    if p71 == 'Default' then
        local v72 = next
        local v73, v74 = _Structure:GetChildren()

        while true do
            local v75

            v74, v75 = v72(v73, v74)

            if v74 == nil then
                break
            end
            if v75:IsA('BasePart') then
                if table.find({
                    'Baseplate',
                }, v75.Name) then
                    v75.Material = 'Grass'
                    v75.Color = Color3.fromRGB(139, 171, 87)
                elseif table.find({
                    'Deco',
                    'KillLeaderboard',
                    'SurvivalLeaderboard',
                }, v75.Name) then
                    v75.Material = 'Plastic'
                    v75.Color = Color3.fromRGB(209, 167, 109)
                elseif table.find({
                    'Part',
                    'Border',
                }, v75.Name) then
                    v75.Material = 'Plastic'
                    v75.Color = Color3.fromRGB(185, 147, 96)
                end

                _KillPart.Transparency = 0.2
                _KillPart.Material = 'SmoothPlastic'
                _KillPart.Color = Color3.fromRGB(145, 146, 228)
            end
        end
    elseif p71 == 'Summer' then
        local v76 = next
        local v77, v78 = _Structure:GetChildren()

        while true do
            local v79

            v78, v79 = v76(v77, v78)

            if v78 == nil then
                break
            end
            if v79:IsA('BasePart') then
                if table.find({
                    'Baseplate',
                }, v79.Name) then
                    v79.Material = 'Sand'
                    v79.Color = Color3.fromRGB(253, 234, 141)
                elseif table.find({
                    'Deco',
                    'KillLeaderboard',
                    'SurvivalLeaderboard',
                }, v79.Name) then
                    v79.Color = Color3.fromRGB(254, 243, 187)
                elseif table.find({
                    'Part',
                    'Border',
                }, v79.Name) then
                    v79.Color = Color3.fromRGB(215, 197, 154)
                end

                _KillPart.Transparency = 0.2
                _KillPart.Material = 'SmoothPlastic'
                _KillPart.Color = Color3.fromRGB(253, 234, 141)
            end
        end
    elseif p71 == 'Spooky' then
        local v80 = {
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

        function IsInCFrameTable(p81, p82)
            local v83 = next
            local v84 = nil

            while true do
                local v85

                v84, v85 = v83(p82, v84)

                if v84 == nil then
                    break
                end
                if (p81.Position - v85.Position).Magnitude < 0.001 then
                    return true
                end
            end

            return false
        end

        local v86 = next
        local v87, v88 = _Structure:GetChildren()

        while true do
            local v89

            v88, v89 = v86(v87, v88)

            if v88 == nil then
                break
            end
            if v89:IsA('BasePart') then
                if table.find({
                    'Baseplate',
                }, v89.Name) then
                    v89.Material = Enum.Material.Ground
                    v89.Color = Color3.fromRGB(27, 42, 53)
                elseif table.find({
                    'Deco',
                    'Border',
                }, v89.Name) then
                    v89.Material = Enum.Material.Plastic

                    if IsInCFrameTable(v89.CFrame, v80) then
                        v89.Color = Color3.fromRGB(27, 42, 53)
                    else
                        v89.Color = Color3.fromRGB(213, 115, 61)
                    end
                elseif table.find({
                    'KillLeaderboard',
                    'SurvivalLeaderboard',
                }, v89.Name) then
                    v89.Material = Enum.Material.Plastic
                    v89.Color = Color3.fromRGB(213, 115, 61)
                elseif table.find({
                    'Part',
                }, v89.Name) then
                    v89.Material = Enum.Material.Plastic
                    v89.Color = Color3.fromRGB(213, 115, 61)
                end

                _KillPart.Transparency = 0.5
                _KillPart.Material = Enum.Material.Neon
                _KillPart.Color = Color3.fromRGB(213, 115, 61)
            end
        end
    elseif p71 == 'Winter' then
        local v90 = next
        local v91, v92 = _Structure:GetChildren()

        while true do
            local v93

            v92, v93 = v90(v91, v92)

            if v92 == nil then
                break
            end
            if v93:IsA('BasePart') then
                if table.find({
                    'Baseplate',
                }, v93.Name) then
                    v93.Material = 'Snow'
                    v93.Color = Color3.fromRGB(223, 223, 222)
                elseif table.find({
                    'Deco',
                    'Border',
                    'KillLeaderboard',
                    'SurvivalLeaderboard',
                }, v93.Name) then
                    v93.Material = 'Snow'
                    v93.Color = Color3.fromRGB(163, 162, 165)
                elseif table.find({
                    'Part',
                }, v93.Name) then
                    v93.Material = 'Snow'
                    v93.Color = Color3.fromRGB(205, 205, 205)
                end

                _KillPart.Transparency = 0.2
                _KillPart.Material = 'SmoothPlastic'
                _KillPart.Color = Color3.fromRGB(163, 162, 165)
            end
        end
    end
end
function ESP(p94)
    if p94 ~= _LocalPlayer and p94.Character and (p94.Character:FindFirstChild('Head') and not p94.Character.Head:FindFirstChild('HUD2')) then
        local _HUD = p94.Character.Head:FindFirstChild('HUD')
        local _BillboardGui = Instance.new('BillboardGui', p94.Character.Head)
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
        _TextLabel.Text = p94.Name
        _TextLabel.Font = 'Arial'
        _TextLabel.TextScaled = true
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.TextStrokeTransparency = 0
        _TextLabel.Size = UDim2.new(1, 0, 1, 0)
        _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)

        _RunService.Stepped:Connect(function()
            pcall(function()
                if getgenv().Rebel.Player.ESP then
                    if IsInSpawn(p94.Character.HumanoidRootPart.Position) then
                        _LocalPlayer.NameDisplayDistance = 0
                        _TextLabel.TextTransparency = 0.7

                        if p94 and not table.find(getgenv().Rebel.Main.Whitelist, p94.UserId) then
                            _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                            _TextLabel.Text = 'Name: ' .. p94.Name .. '\nDistance: ' .. Round((_LocalPlayer.Character.HumanoidRootPart.Position - p94.Character.HumanoidRootPart.Position).Magnitude)
                        else
                            _TextLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
                            _TextLabel.Text = 'Name: ' .. p94.Name .. '\nDistance: ' .. Round((_LocalPlayer.Character.HumanoidRootPart.Position - p94.Character.HumanoidRootPart.Position).Magnitude)
                        end
                        if p94.Character.Humanoid.Health <= 0 then
                            _TextLabel.TextColor3 = Color3.fromRGB(248, 169, 169)
                            _TextLabel.Text = 'Name: ' .. p94.Name .. '\nDistance: ' .. Round((_LocalPlayer.Character.HumanoidRootPart.Position - p94.Character.HumanoidRootPart.Position).Magnitude)
                        end
                    else
                        _LocalPlayer.NameDisplayDistance = 0
                        _TextLabel.TextTransparency = 0

                        if p94 and not table.find(getgenv().Rebel.Main.Whitelist, p94.UserId) then
                            _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                            _TextLabel.Text = 'Name: ' .. p94.Name .. '\nDistance: ' .. Round((_LocalPlayer.Character.HumanoidRootPart.Position - p94.Character.HumanoidRootPart.Position).Magnitude)
                        else
                            _TextLabel.TextColor3 = Color3.fromRGB(172, 189, 255)
                            _TextLabel.Text = 'Name: ' .. p94.Name .. '\nDistance: ' .. Round((_LocalPlayer.Character.HumanoidRootPart.Position - p94.Character.HumanoidRootPart.Position).Magnitude)
                        end
                        if p94.Character.Humanoid.Health <= 0 then
                            _TextLabel.TextColor3 = Color3.fromRGB(248, 169, 169)
                            _TextLabel.Text = 'Name: ' .. p94.Name .. '\nDistance: ' .. Round((_LocalPlayer.Character.HumanoidRootPart.Position - p94.Character.HumanoidRootPart.Position).Magnitude)
                        end
                    end
                else
                    _LocalPlayer.NameDisplayDistance = 100
                end
            end)
        end)
    end
end
function NoESP()
    pcall(function()
        local v99 = _Players
        local v100, v101, v102 = pairs(v99:GetPlayers())

        while true do
            local v103

            v102, v103 = v100(v101, v102)

            if v102 == nil then
                break
            end
            if v103 ~= _LocalPlayer then
                v103.Character.Head.HUD.StudsOffset = Vector3.new(0, 3, 0)
                v103.Character.Head.HUD.AlwaysOnTop = false

                v103.Character.Head.HUD2:Remove()

                _LocalPlayer.NameDisplayDistance = 100
            end
        end
    end)
end
function AddHighlight(p104, p105)
    if p105 == 1 then
        if p104.Character then
            if p104.Character:FindFirstChild('Staff_Chams') then
                p104.Character:FindFirstChild('Staff_Chams'):Destroy()
            end

            local _Highlight = Instance.new('Highlight', p104.Character)

            _Highlight.Name = 'Staff_Chams'
            _Highlight.Adornee = p104.Character
            _Highlight.FillTransparency = 0
            _Highlight.OutlineTransparency = 0
            _Highlight.FillColor = Color3.fromHSV(tick() % 0.01 / 0.01, 1, 1)
            _Highlight.OutlineColor = Color3.fromHSV(tick() % 0.01 / 0.01, 1, 1)
        end
    elseif p105 == 2 and p104.Character then
        if p104.Character:FindFirstChild('Player_Chams') then
            p104.Character:FindFirstChild('Player_Chams'):Destroy()
        end

        local _Highlight2 = Instance.new('Highlight', p104.Character)

        _Highlight2.Name = 'Player_Chams'
        _Highlight2.Adornee = p104.Character
        _Highlight2.FillTransparency = 0
        _Highlight2.OutlineTransparency = 0
        _Highlight2.FillColor = Color3.fromRGB(0, 0, 0)
        _Highlight2.OutlineColor = Color3.fromRGB(255, 255, 255)

        task.wait(0.01)

        _Highlight2.FillColor = Color3.fromRGB(255, 255, 255)
        _Highlight2.OutlineColor = Color3.fromRGB(0, 0, 0)
    end
end
function CheatBypass()
    pcall(function()
        local v108, v109, v110 = pairs(getgc())

        while true do
            local v111

            v110, v111 = v108(v109, v110)

            if v110 == nil then
                break
            end
            if type(v111) == 'function' and (getfenv(v111).script == _Client and getupvalue(v111, 1) == _LocalPlayer) then
                setupvalue(v111, 1, nil)
            end
        end
    end)

    hook = hookfunction(getrawmetatable(Game).__namecall, newcclosure(function(p112, ...)
        if getnamecallmethod() == 'FireServer' and tostring(p112) == '2Event' then
            return task.wait(math.huge)
        end

        pcall(function()
            _LocalPlayer.Character.Anticheat2.Disabled = true
        end)

        return hook(p112, ...)
    end))
end
function ExecuteReach()
    pcall(function()
        if getgenv().Rebel.Main.Reach then
            if _LocalPlayer.Character:FindFirstChildOfClass('Tool') then
                if _Camera:FindFirstChild('Visualizer') then
                    _Camera:FindFirstChild('Visualizer'):Destroy()
                end

                local _Part = Instance.new('Part', _Camera)

                _Part.Name = 'Visualizer'
                _Part.Anchored = true
                _Part.Massless = true
                _Part.CanCollide = false
                _Part.CastShadow = false
                _Part.Shape = Enum.PartType.Ball
                _Part.Material = Enum.Material.Neon
                _Part.Size = Vector3.new(getgenv().Rebel.Main.Range, getgenv().Rebel.Main.Range, getgenv().Rebel.Main.Range)
                _Part.CFrame = _LocalPlayer.Character.HumanoidRootPart.CFrame

                if getgenv().Rebel.Main.Visualizer then
                    _Part.Transparency = 0.8
                else
                    _Part.Transparency = 1
                end
                if getgenv().Rebel.Configurations.Rainbow then
                    getgenv().Rebel.Configurations.Color = Color3.fromHSV(tick() % 10 / 10, 0.7, 0.7)
                    _Part.Color = getgenv().Rebel.Configurations.Color

                    ReachColor:Set(getgenv().Rebel.Configurations.Color)
                else
                    _Part.Color = getgenv().Rebel.Configurations.Color
                end
            elseif _Camera:FindFirstChild('Visualizer') then
                _Camera:FindFirstChild('Visualizer'):Destroy()
            end

            local v114 = next
            local v115, v116 = _Players:GetPlayers()

            while true do
                local v117

                v116, v117 = v114(v115, v116)

                if v116 == nil then
                    break
                end
                if v117 ~= _LocalPlayer and v117.Character and (v117.Character:FindFirstChild('Humanoid') and (v117.Character.Humanoid.Health > 0 and not (table.find(getgenv().Rebel.Main.Whitelist, v117.UserId) or IsInSpawn(v117.Character.HumanoidRootPart.Position))) and (v117.Character:FindFirstChild('HumanoidRootPart') and (_LocalPlayer.Character:FindFirstChild('HumanoidRootPart') and (v117.Character:FindFirstChild('HumanoidRootPart').Position - _LocalPlayer.Character:FindFirstChild('HumanoidRootPart').Position).Magnitude < getgenv().Rebel.Main.Range))) then
                    local v118 = next
                    local v119, v120 = v117.Character:GetChildren()

                    while true do
                        local v121

                        v120, v121 = v118(v119, v120)

                        if v120 == nil then
                            break
                        end
                        if v121:IsA('BasePart') and table.find({
                            'Head',
                            'Torso',
                            'HumanoidRootPart',
                            'Left Arm',
                            'Right Arm',
                            'Left Leg',
                            'Right Leg',
                        }, v121.Name) then
                            for _ = 1, getgenv().Rebel.Main.Damage do
                                firetouchinterest(_LocalPlayer.Character:FindFirstChildOfClass('Tool').Handle, v121, 0)
                                firetouchinterest(_LocalPlayer.Character:FindFirstChildOfClass('Tool').Handle, v121, 1)
                            end
                        end
                    end
                end
            end
        end
    end)
end
function ExecuteStaffDetection()
    pcall(function()
        if getgenv().Rebel.Miscellaneous.Staff then
            local v122 = _Players
            local v123, v124, v125 = pairs(v122:GetPlayers())

            while true do
                local v126

                v125, v126 = v123(v124, v125)

                if v125 == nil then
                    break
                end
                if v126:GetRankInGroup(7548958) ~= 255 then
                    if v126:GetRankInGroup(7548958) ~= 240 then
                        if v126:GetRankInGroup(7548958) ~= 5 then
                            if v126:GetRankInGroup(7548958) == 1 then
                                AddHighlight(v126, 1)
                                StaffServerHop(v126)
                            end
                        else
                            AddHighlight(v126, 1)
                            StaffServerHop(v126)
                        end
                    else
                        AddHighlight(v126, 1)
                        StaffServerHop(v126)
                    end
                else
                    AddHighlight(v126, 1)
                    StaffServerHop(v126)
                end
            end
        elseif not getgenv().Rebel.Miscellaneous.Staff then
            local v127 = next
            local v128, v129 = _Players:GetPlayers()

            while true do
                local v130

                v129, v130 = v127(v128, v129)

                if v129 == nil then
                    break
                end
                if v130.Character:FindFirstChild('Staff_Chams') then
                    v130.Character:FindFirstChild('Staff_Chams'):Destroy()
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
            local v131 = _Players
            local v132, v133, v134 = pairs(v131:GetPlayers())

            while true do
                local v135

                v134, v135 = v132(v133, v134)

                if v134 == nil then
                    break
                end

                ESP(v135)

                _LocalPlayer.NameDisplayDistance = 0
            end
        elseif not getgenv().Rebel.Player.ESP then
            NoESP()

            Variant:FindFirstChild('Head').HUD.MaxDistance = 100
            _LocalPlayer.NameDisplayDistance = 100
        end
    end)
end
function ExecuteSpeed()
    pcall(function()
        if _LocalPlayer.Character.Anticheat2.Disabled and getgenv().Rebel.Player.Speed then
            _LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3.new(_LocalPlayer.Character.Humanoid.MoveDirection.X * getgenv().Rebel.Player.Modifier, _LocalPlayer.Character.HumanoidRootPart.Velocity.Y, _LocalPlayer.Character.Humanoid.MoveDirection.Z * getgenv().Rebel.Player.Modifier)
        end
    end)
end
function ExecuteHeight()
    pcall(function()
        if _LocalPlayer.Character.Anticheat2.Disabled and _LocalPlayer.Character.Humanoid then
            _LocalPlayer.Character.Humanoid.HipHeight = tonumber(getgenv().Rebel.Player.Height)
        end
    end)
end
function ExecuteSwingTool()
    pcall(function()
        if getgenv().Rebel.Main.Swing and _LocalPlayer.Character.Humanoid.Health > 0 and _LocalPlayer.Character:FindFirstChildOfClass('Tool') then
            _LocalPlayer.Character:FindFirstChildOfClass('Tool'):Activate()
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
        Reach = false,
        Swing = false,
        Visualizer = false,
        Range = 30,
        Damage = 10,
    },
    Player = {
        Stats = '',
        Spectate = false,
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

local v136 = loadstring(game:HttpGet('http://pastebin.com/raw/BE6GVEdS'))()
local u137 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local v138 = u137
local u139 = u137.CreateWindow(v138, {
    Name = 'Rebel Hub Free ' .. v136(),
    Icon = 130958163891975,
    LoadingTitle = 'Rebel Hub Free',
    LoadingSubtitle = 'by Rebel - v1.0.1f ' .. v136(),
    Theme = 'DarkBlue',
    DisableRayfieldPrompts = true,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
        Enabled = false,
        FolderName = 'RebelHub',
        FileName = 'Rebel Hub Free',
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
_TextChatService.TextChannels.RBXSystem:DisplaySystemMessage("<font color='rgb(141, 196, 240)' size='25'>Welcome to Rebel Hub Free, " .. _LocalPlayer.Name .. '</font> <font color=\'rgb(255, 255, 255)\' size=\'20\'>\nTo use chat commands use the prefix "' .. getgenv().Rebel.Commands.Prefix .. '"</font>')

local v140 = u139
local v141 = u139.CreateTab(v140, 'Main', 10708917081)

v141:CreateSection('Reach Sliders')

local u161 = v141:CreateDropdown({
    Name = 'Whitelist User',
    Options = GetServerNames(),
    CurrentOption = {},
    MultipleOptions = true,
    Callback = function(p142)
        local v143, v144, v145 = ipairs(p142)

        while true do
            local v146

            v145, v146 = v143(v144, v145)

            if v145 == nil then
                break
            end

            local v147 = _Players

            table.insert(getgenv().Rebel.Main.Whitelist, v147:FindFirstChild(v146).UserId)
            u137:Notify({
                Title = 'Rebel Hub',
                Content = _Players:FindFirstChild(v146).Name .. ' Whitelisted!',
                Duration = 5,
                Image = 134341920489415,
            })
        end

        local v148, v149, v150 = ipairs(getgenv().Rebel.Main.Whitelist)

        while true do
            local v151

            v150, v151 = v148(v149, v150)

            if v150 == nil then
                return
            end

            local v152, v153, v154 = ipairs(p142)
            local v155 = false

            while true do
                local v156

                v154, v156 = v152(v153, v154)

                if v154 == nil then
                    break
                end
                if _Players:FindFirstChild(v156) and _Players:FindFirstChild(v156).UserId == v151 then
                    v155 = true

                    break
                end
            end

            if not v155 then
                local v157, v158, v159 = ipairs(getgenv().Rebel.Main.Whitelist)

                while true do
                    local v160

                    v159, v160 = v157(v158, v159)

                    if v159 == nil then
                        break
                    end
                    if v160 == v151 then
                        table.remove(getgenv().Rebel.Main.Whitelist, v159)

                        if _Players:GetPlayerByUserId(v151) then
                            u137:Notify({
                                Title = 'Rebel Hub',
                                Content = _Players:GetPlayerByUserId(v151).Name .. ' Un-Whitelisted!',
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

v141:CreateButton({
    Name = 'Clear Whitelist',
    Callback = function()
        table.clear(getgenv().Rebel.Main.Whitelist)
        u161:Refresh(GetServerNames())
        u161:Refresh(GetServerNames())
        u161:Set({})
    end,
})
v141:CreateButton({
    Name = 'Refresh List',
    Callback = function()
        u161:Refresh(GetServerNames())
    end,
})
v141:CreateSlider({
    Name = 'Reach Range',
    Range = {0, 50},
    Increment = 10,
    CurrentValue = getgenv().Rebel.Main.Range,
    Flag = 'FreeReachSliderFlag',
    Callback = function(p162)
        getgenv().Rebel.Main.Range = tonumber(p162)
    end,
})
v141:CreateSlider({
    Name = 'Damage',
    Range = {5, 25},
    Increment = 5,
    CurrentValue = getgenv().Rebel.Main.Damage,
    Flag = 'FreeDamageSliderFlag',
    Callback = function(p163)
        getgenv().Rebel.Main.Damage = tonumber(p163)
    end,
})
v141:CreateSection('Reach Toggles')
v141:CreateDivider(true)

local _ReachStatusOff = v141:CreateLabel('Reach Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)

v141:CreateToggle({
    Name = 'Reach Status',
    CurrentValue = getgenv().Rebel.Main.Reach,
    Flag = 'FreeReachToggleFlag',
    Callback = function(p165)
        getgenv().Rebel.Main.Reach = p165

        if getgenv().Rebel.Main.Reach then
            _ReachStatusOff:Set('Reach Status: On', 12826899508, Color3.fromRGB(25, 25, 25), false)
        elseif not getgenv().Rebel.Main.Reach then
            _ReachStatusOff:Set('Reach Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)
        end
    end,
})

local _SwingStatusOff = v141:CreateLabel('Swing Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)

v141:CreateToggle({
    Name = 'Swing Status',
    CurrentValue = getgenv().Rebel.Main.Swing,
    Flag = 'FreeSwingToggleFlag',
    Callback = function(p167)
        getgenv().Rebel.Main.Swing = p167

        if getgenv().Rebel.Main.Swing then
            _SwingStatusOff:Set('Swing Status: On', 12826899508, Color3.fromRGB(25, 25, 25), false)
        elseif not getgenv().Rebel.Main.Swing then
            _SwingStatusOff:Set('Swing Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)
        end
    end,
})

local _VisualizerStatusOff = v141:CreateLabel('Visualizer Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)

v141:CreateToggle({
    Name = 'Visualizer Status',
    CurrentValue = getgenv().Rebel.Main.Visualizer,
    Flag = 'FreeVisualizerToggleFlag',
    Callback = function(p169)
        getgenv().Rebel.Main.Visualizer = p169

        if getgenv().Rebel.Main.Visualizer then
            _VisualizerStatusOff:Set('Visualizer Status: On', 12826899508, Color3.fromRGB(25, 25, 25), false)
        elseif not getgenv().Rebel.Main.Visualizer then
            _VisualizerStatusOff:Set('Visualizer Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)
        end
    end,
})

local v170 = u139
local v171 = u139.CreateTab(v170, 'Player', 17132521951)

v171:CreateSection('Player')

local u173 = v171:CreateSlider({
    Name = 'Speed Modifier',
    Range = {16, 55},
    Increment = 1,
    CurrentValue = getgenv().Rebel.Player.Modifier,
    Flag = 'FreeSpeedSliderFlag',
    Callback = function(p172)
        getgenv().Rebel.Player.Modifier = tonumber(p172)
    end,
})
local u175 = v171:CreateSlider({
    Name = 'Height Modifier',
    Range = {0, 5},
    Increment = 1,
    CurrentValue = getgenv().Rebel.Player.Height,
    Flag = 'FreeHeightSliderFlag',
    Callback = function(p174)
        getgenv().Rebel.Player.Height = tonumber(p174)
    end,
})

v171:CreateSection('Player Toggles')
v171:CreateDivider(true)
v171:CreateLabel('Boundary Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)

local _SpeedStatusOff = v171:CreateLabel('Speed Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)

v171:CreateToggle({
    Name = 'Speed Status',
    CurrentValue = getgenv().Rebel.Player.Speed,
    Flag = 'FreeSpeedToggleFlag',
    Callback = function(p177)
        getgenv().Rebel.Player.Speed = p177

        if getgenv().Rebel.Player.Speed then
            _SpeedStatusOff:Set('Speed Status: On', 12826899508, Color3.fromRGB(25, 25, 25), false)
        elseif not getgenv().Rebel.Player.Speed then
            _SpeedStatusOff:Set('Speed Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)
        end
    end,
})

local v178 = u139
local v179 = u139.CreateTab(v178, 'Configurations', 6594776225)

v179:CreateSection('Configurations')

local u181 = v179:CreateColorPicker({
    Name = 'Reach Color',
    Color = getgenv().Rebel.Configurations.Color,
    Flag = 'FreeReachColorFlag',
    Callback = function(p180)
        getgenv().Rebel.Configurations.Color = p180
    end,
})

v179:CreateSection('Configurations Toggles')
v179:CreateDivider(true)

local _RainbowReachStatusOff = v179:CreateLabel('Rainbow Reach Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)

v179:CreateToggle({
    Name = 'Rainbow Reach Status',
    CurrentValue = getgenv().Rebel.Configurations.Rainbow,
    Flag = 'FreeRainbowReachToggleFlag',
    Callback = function(p183)
        getgenv().Rebel.Configurations.Rainbow = p183

        if getgenv().Rebel.Configurations.Rainbow then
            _RainbowReachStatusOff:Set('Rainbow Reach Status: On', 12826899508, Color3.fromRGB(25, 25, 25), false)
            u181:Set(Color3.fromRGB(0, 255, 0))
        elseif not getgenv().Rebel.Configurations.Rainbow then
            _RainbowReachStatusOff:Set('Rainbow Reach Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)
            u181:Set(Color3.fromRGB(255, 0, 0))
        end
    end,
})

local v184 = u139
local v185 = u139.CreateTab(v184, 'Commands', 16149179345)

v185:CreateSection('Commands')
v185:CreateButton({
    Name = 'Reset Prefix',
    Callback = function()
        getgenv().Rebel.Commands.Prefix = '.'
    end,
})
v185:CreateInput({
    Name = 'Insert Prefix',
    CurrentValue = getgenv().Rebel.Commands.Prefix,
    PlaceholderText = 'Prefix',
    RemoveTextAfterFocusLost = false,
    Flag = 'FreeStatsPrefixInput',
    Callback = function(p186)
        getgenv().Rebel.Commands.Prefix = p186

        u137:Notify({
            Title = 'Rebel Hub',
            Content = 'Prefix: ' .. getgenv().Rebel.Commands.Prefix,
            Duration = 2.5,
            Image = 134341920489415,
        })
    end,
})
v185:CreateSection('Commands')
v185:CreateDivider(true)

local u187 = v185:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'p / prefix', 16149179345, Color3.fromRGB(25, 25, 25), false)
local u188 = v185:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'wl / whitelist (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
local u189 = v185:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'uw / unwl / unwhitelist (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
local u190 = v185:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'c / clear / clearwl / clearwhitelist', 16149179345, Color3.fromRGB(25, 25, 25), false)
local u191 = v185:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'wln / whitelistnearest', 16149179345, Color3.fromRGB(25, 25, 25), false)
local u192 = v185:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'wla / whitelistall', 16149179345, Color3.fromRGB(25, 25, 25), false)
local u193 = v185:CreateLabel(getgenv().Rebel.Commands.Prefix .. 't / target (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
local u194 = v185:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'v / view (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
local u195 = v185:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'unv / unview', 16149179345, Color3.fromRGB(25, 25, 25), false)
local u196 = v185:CreateLabel(getgenv().Rebel.Commands.Prefix .. 's / speed (NUMBER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
local u197 = v185:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'h /height (NUMBER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
local u198 = v185:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'chams (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
local u199 = v185:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'esp', 16149179345, Color3.fromRGB(25, 25, 25), false)
local u200 = v185:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'unesp', 16149179345, Color3.fromRGB(25, 25, 25), false)
local u201 = v185:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'sf / safe', 16149179345, Color3.fromRGB(25, 25, 25), false)
local u202 = v185:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'rj / rejoin', 16149179345, Color3.fromRGB(25, 25, 25), false)
local u203 = v185:CreateLabel(getgenv().Rebel.Commands.Prefix .. 'hop / serverhop', 16149179345, Color3.fromRGB(25, 25, 25), false)
local v204 = u139
local v205 = u139.CreateTab(v204, 'Miscellaneous', 96957318452720)

v205:CreateSection('Miscellaneous')
v205:CreateDropdown({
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
    Flag = 'FreeThemeFlag',
    Callback = function(p206)
        u139.ModifyTheme(p206[1])
    end,
})
v205:CreateDropdown({
    Name = 'Map Themes',
    Options = {
        'Default',
        'Summer',
        'Spooky',
        'Winter',
    },
    CurrentOption = getgenv().Rebel.Miscellaneous.MapTheme,
    MultipleOptions = false,
    Flag = 'FreeMapThemeFlag',
    Callback = function(p207)
        getgenv().Rebel.Miscellaneous.MapTheme = p207[1]
    end,
})
v205:CreateSection('Miscellaneous Toggles')
v205:CreateDivider(true)

local _AntiCheatBypassStatusInactive = v205:CreateLabel('Anti-Cheat Bypass Status: Inactive', 282241292, Color3.fromRGB(25, 25, 25), false)

if _LocalPlayer.Character.Anticheat2.Disabled then
    _AntiCheatBypassStatusInactive:Set('Anti-Cheat Bypass Status: On', 12826899508, Color3.fromRGB(25, 25, 25), false)
else
    _AntiCheatBypassStatusInactive:Set('Anti-Cheat Bypass Status: Off', 9954141283, Color3.fromRGB(25, 25, 25), false)
end

v205:CreateToggle({
    Name = 'Staff Detect',
    CurrentValue = getgenv().Rebel.Miscellaneous.Staff,
    Flag = 'FreeStaffToggleFlag',
    Callback = function(p209)
        getgenv().Rebel.Miscellaneous.Staff = p209

        if getgenv().Rebel.Miscellaneous.Staff then
            u137:Notify({
                Title = 'Rebel Hub',
                Content = 'Staff Detector Activated!',
                Duration = 2.5,
                Image = 134341920489415,
            })
        else
            u137:Notify({
                Title = 'Rebel Hub',
                Content = 'Staff Detector De-Activated!',
                Duration = 2.5,
                Image = 134341920489415,
            })
        end
    end,
})
v205:CreateToggle({
    Name = 'Anti-AFK',
    CurrentValue = getgenv().Rebel.Miscellaneous.AntiAFK,
    Flag = 'FreeAntiAFKToggleFlag',
    Callback = function(p210)
        getgenv().Rebel.Miscellaneous.AntiAFK = p210

        if not AntiAFKGlobal or _G.AntiAFKGlobalDebug then
            pcall(function()
                getgenv().AntiAFKGlobal = true
            end)

            if getgenv().Rebel.Miscellaneous.AntiAFK then
                local v211 = getconnections or get_signal_cons

                if v211 then
                    local v212, v213, v214 = pairs(v211(_LocalPlayer.Idled))

                    while true do
                        local v215

                        v214, v215 = v212(v213, v214)

                        if v214 == nil then
                            break
                        end
                        if v215.Disable then
                            v215:Disable()
                        elseif v215.Disconnect then
                            v215:Disconnect()
                        end
                    end
                else
                    local u216 = cloneref(_VirtualUser)

                    _LocalPlayer.Idled:Connect(function()
                        u216:CaptureController()
                        u216:ClickButton2(Vector2.new())
                    end)
                end

                u137:Notify({
                    Title = 'Rebel Hub',
                    Content = 'Anti-AFK Activated!',
                    Duration = 2.5,
                    Image = 134341920489415,
                })
            elseif not getgenv().Rebel.Miscellaneous.AntiAFK then
                u137:Notify({
                    Title = 'Rebel Hub',
                    Content = 'Please rejoin to disable Anti-AFK bypass!',
                    Duration = 2.5,
                    Image = 134341920489415,
                })
            end
        end
    end,
})
v205:CreateToggle({
    Name = 'Auto Rejoin',
    CurrentValue = getgenv().Rebel.Miscellaneous.Rejoin,
    Flag = 'FreeAutoRejoinFlag',
    Callback = function(p217)
        getgenv().Rebel.Miscellaneous.Rejoin = p217

        u137:Notify({
            Title = 'Rebel Hub',
            Content = getgenv().Rebel.Miscellaneous.Rejoin and 'Auto Rejoin Activated!' or 'Auto Rejoin De-Activated!',
            Duration = 2.5,
            Image = 134341920489415,
        })
    end,
})
v205:CreateToggle({
    Name = 'Auto Load',
    CurrentValue = getgenv().Rebel.Miscellaneous.Load,
    Flag = 'FreeAutoLoadToggleFlag',
    Callback = function(p218)
        getgenv().Rebel.Miscellaneous.Load = p218

        if getgenv().Rebel.Miscellaneous.Load then
            queue_on_teleport('loadstring(game:HttpGet("https://raw.githubusercontent.com/OptioniaI/Rebel/main/free.lua"))();')
        end
    end,
})
v205:CreateSection('Miscellaneous Buttons')
v205:CreateDivider(true)
v205:CreateButton({
    Name = 'Rejoin',
    Callback = function()
        ServerRejoin()
    end,
})

local u219 = v205:CreateButton({
    Name = 'Server Hop',
    Callback = function()
        ServerHop()
    end,
})

v205:CreateSection('Scripts')
v205:CreateDivider(true)
v205:CreateButton({
    Name = 'Infinite Yield',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
    end,
})
v205:CreateButton({
    Name = 'Dark Dex',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/infyiff/backup/main/dex.lua'))()
    end,
})

local v220 = u137

u137.LoadConfiguration(v220)

function ExecuteCommandsListUpdate()
    pcall(function()
        u187:Set(getgenv().Rebel.Commands.Prefix .. 'p / prefix', 16149179345, Color3.fromRGB(25, 25, 25), false)
        u188:Set(getgenv().Rebel.Commands.Prefix .. 'wl / whitelist (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
        u189:Set(getgenv().Rebel.Commands.Prefix .. 'uw / unwl / unwhitelist (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
        u190:Set(getgenv().Rebel.Commands.Prefix .. 'c / clear / clearwl / clearwhitelist', 16149179345, Color3.fromRGB(25, 25, 25), false)
        u191:Set(getgenv().Rebel.Commands.Prefix .. 'wln / whitelistnearest', 16149179345, Color3.fromRGB(25, 25, 25), false)
        u192:Set(getgenv().Rebel.Commands.Prefix .. 'wla / whitelistall', 16149179345, Color3.fromRGB(25, 25, 25), false)
        u193:Set(getgenv().Rebel.Commands.Prefix .. 't / target (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
        u194:Set(getgenv().Rebel.Commands.Prefix .. 'v / view (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
        u195:Set(getgenv().Rebel.Commands.Prefix .. 'unv / unview', 16149179345, Color3.fromRGB(25, 25, 25), false)
        u196:Set(getgenv().Rebel.Commands.Prefix .. 's / speed (NUMBER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
        u197:Set(getgenv().Rebel.Commands.Prefix .. 'h /height (NUMBER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
        u198:Set(getgenv().Rebel.Commands.Prefix .. 'chams (USER)', 16149179345, Color3.fromRGB(25, 25, 25), false)
        u199:Set(getgenv().Rebel.Commands.Prefix .. 'esp', 16149179345, Color3.fromRGB(25, 25, 25), false)
        u200:Set(getgenv().Rebel.Commands.Prefix .. 'unesp', 16149179345, Color3.fromRGB(25, 25, 25), false)
        u201:Set(getgenv().Rebel.Commands.Prefix .. 'sf / safe', 16149179345, Color3.fromRGB(25, 25, 25), false)
        u202:Set(getgenv().Rebel.Commands.Prefix .. 'rj / rejoin', 16149179345, Color3.fromRGB(25, 25, 25), false)
        u203:Set(getgenv().Rebel.Commands.Prefix .. 'hop / serverhop', 16149179345, Color3.fromRGB(25, 25, 25), false)
    end)
end

_RunService.PreRender:Connect(function()
    pcall(function()
        ExecuteReach()
        ExecuteStaffDetection()
        ExecuteMapTheme()
        ExecuteESP()
        ExecuteSpeed()
        ExecuteHeight()
        ExecuteSwingTool()
        ExecuteAntiKick()
        ExecuteCommandsListUpdate()
    end)
end)

function _TextChatService.OnIncomingMessage(p221)
    if _TextChatService:FindFirstChild('TextChatMessageProperties') then
        _TextChatService:FindFirstChild('TextChatMessageProperties'):Destroy()
    end

    local _TextChatMessageProperties = Instance.new('TextChatMessageProperties', _TextChatService)

    if _Players:GetPlayerByUserId(p221.TextSource.UserId) == _LocalPlayer then
        local v223 = p221.Text:lower()

        if string.sub(v223, 1, 1) == getgenv().Rebel.Commands.Prefix then
            local v224 = string.find(v223, ' ')
            local v225

            if v224 then
                v225 = string.sub(v223, 2, v224 - 1)
            else
                v225 = string.sub(v223, 2)
            end
            if v225 == 'p' or v225 == 'prefix' then
                local v226 = string.sub(v223, v224 + 1)

                getgenv().Rebel.Commands.Prefix = v226

                u137:Notify({
                    Title = 'Rebel Hub',
                    Content = 'Prefix: ' .. getgenv().Rebel.Commands.Prefix,
                    Duration = 2.5,
                    Image = 134341920489415,
                })
            elseif v225 == 'chams' then
                local v227 = string.sub(v223, v224 + 1)
                local v228, v229, v230 = pairs(Shorten(v227))

                while true do
                    local v231

                    v230, v231 = v228(v229, v230)

                    if v230 == nil then
                        break
                    end
                    if v231 ~= _LocalPlayer and v231.Character.Humanoid.Health > 0 then
                        repeat
                            task.wait()
                            AddHighlight(v231, 2)
                        until v231.Character.Humanoid.Health <= 0
                    end
                end
            elseif v225 == 'esp' then
                getgenv().Rebel.Player.ESP = true
            elseif v225 == 'unesp' then
                getgenv().Rebel.Player.ESP = false
            elseif v225 == 'v' or v225 == 'view' then
                local v232 = string.sub(v223, v224 + 1)

                getgenv().Rebel.Player.Spectate = true

                local v233 = next
                local v234, v235 = Shorten(v232)

                while true do
                    local u236

                    v235, u236 = v233(v234, v235)

                    if v235 == nil then
                        break
                    end
                    if u236 ~= _LocalPlayer and u236.Character and u236.Character:FindFirstChild('Humanoid') then
                        local u237 = nil

                        u237 = _Players.PlayerRemoving:Connect(function(p238)
                            if p238 == u236 then
                                getgenv().Rebel.Player.Spectate = false

                                u237:Disconnect()

                                if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('Humanoid') then
                                    _Workspace.CurrentCamera.CameraSubject = _LocalPlayer.Character.Humanoid
                                end
                            end
                        end)

                        repeat
                            task.wait()

                            _Workspace.CurrentCamera.CameraSubject = u236.Character.Humanoid
                        until getgenv().Rebel.Player.Spectate == false
                    end
                end
            elseif v225 == 'unv' or v225 == 'unview' then
                getgenv().Rebel.Player.Spectate = false

                task.wait(0.1)

                _Workspace.CurrentCamera.CameraSubject = _LocalPlayer.Character.Humanoid
            elseif v225 == 'sf' or v225 == 'safe' then
                if getgenv().Rebel.Player.Hiding then
                    local v239 = (_LocalPlayer.Character.HumanoidRootPart.Position - _SpawnLocation.Position).Magnitude / tonumber(55)

                    _TweenService:Create(_LocalPlayer.Character.HumanoidRootPart, TweenInfo.new(v239, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                        CFrame = _SpawnLocation.CFrame * CFrame.new(0, -3, 0),
                    }):Play()
                else
                    local v240 = (_LocalPlayer.Character.HumanoidRootPart.Position - _SpawnLocation.Position).Magnitude / tonumber(55)

                    _TweenService:Create(_LocalPlayer.Character.HumanoidRootPart, TweenInfo.new(v240, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                        CFrame = _SpawnLocation.CFrame * CFrame.new(0, 2.5, 0),
                    }):Play()
                end
            elseif v225 == 't' or v225 == 'target' then
                local v241 = string.sub(v223, v224 + 1)

                if getgenv().Rebel.Player.Hiding then
                    local v242 = next
                    local v243, v244 = Shorten(v241)

                    while true do
                        local v245

                        v244, v245 = v242(v243, v244)

                        if v244 == nil then
                            break
                        end
                        if v245.Character.Humanoid.Health > 0 and not (table.find(getgenv().Rebel.Main.Whitelist, v245.UserId) or IsInSpawn(v245.Character.HumanoidRootPart.Position)) then
                            local _CFrame = _LocalPlayer.Character.HumanoidRootPart.CFrame
                            local v247 = (_LocalPlayer.Character.HumanoidRootPart.Position - v245.Character.HumanoidRootPart.Position).Magnitude / tonumber(math.huge)

                            _TweenService:Create(_LocalPlayer.Character.HumanoidRootPart, TweenInfo.new(v247, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                CFrame = v245.Character.HumanoidRootPart.CFrame * CFrame.new(-1.5, -3, 0),
                            }):Play()
                            task.wait(0.075)

                            _LocalPlayer.Character.HumanoidRootPart.CFrame = _CFrame
                        end
                    end
                else
                    local v248 = next
                    local v249, v250 = Shorten(v241)

                    while true do
                        local v251

                        v250, v251 = v248(v249, v250)

                        if v250 == nil then
                            break
                        end
                        if v251.Character.Humanoid.Health > 0 and not (table.find(getgenv().Rebel.Main.Whitelist, v251.UserId) or IsInSpawn(v251.Character.HumanoidRootPart.Position)) then
                            local _CFrame2 = _LocalPlayer.Character.HumanoidRootPart.CFrame
                            local v253 = (_LocalPlayer.Character.HumanoidRootPart.Position - v251.Character.HumanoidRootPart.Position).Magnitude / tonumber(math.huge)

                            _TweenService:Create(_LocalPlayer.Character.HumanoidRootPart, TweenInfo.new(v253, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                                CFrame = v251.Character.HumanoidRootPart.CFrame * CFrame.new(-1.5, 0, 0),
                            }):Play()
                            task.wait(0.075)

                            _LocalPlayer.Character.HumanoidRootPart.CFrame = _CFrame2
                        end
                    end
                end
            elseif v225 == 'wln' or v225 == 'whitelistnearest' then
                local v254 = next
                local v255, v256 = _Players:GetPlayers()

                while true do
                    local v257

                    v256, v257 = v254(v255, v256)

                    if v256 == nil then
                        break
                    end
                    if v257 ~= _LocalPlayer and (not CheckWhitelist(v257.UserId) and (v257.Character.HumanoidRootPart.Position - _LocalPlayer.Character.HumanoidRootPart.Position).Magnitude < 30) then
                        table.insert(getgenv().Rebel.Main.Whitelist, v257.UserId)
                        u137:Notify({
                            Title = 'Rebel Hub',
                            Content = v257.Name .. ' Whitelisted!',
                            Duration = 2.5,
                            Image = 134341920489415,
                        })
                        u161:Refresh(GetServerNames())
                    end
                end
            elseif v225 == 'wla' or v225 == 'whitelistall' then
                local v258 = next
                local v259, v260 = _Players:GetPlayers()

                while true do
                    local v261

                    v260, v261 = v258(v259, v260)

                    if v260 == nil then
                        break
                    end
                    if v261 ~= _LocalPlayer and not CheckWhitelist(v261.UserId) then
                        table.insert(getgenv().Rebel.Main.Whitelist, v261.UserId)
                        u137:Notify({
                            Title = 'Rebel Hub',
                            Content = 'Whitelisted Everyone!',
                            Duration = 2.5,
                            Image = 134341920489415,
                        })
                        u161:Refresh(GetServerNames())
                    end
                end
            elseif v225 == 'wl' or v225 == 'whitelist' then
                local v262 = string.sub(v223, v224 + 1)
                local v263 = next
                local v264, v265 = Shorten(v262)

                while true do
                    local v266

                    v265, v266 = v263(v264, v265)

                    if v265 == nil then
                        break
                    end
                    if v266 ~= _LocalPlayer and not CheckWhitelist(v266.UserId) then
                        table.insert(getgenv().Rebel.Main.Whitelist, v266.UserId)
                        u137:Notify({
                            Title = 'Rebel Hub',
                            Content = v266.Name .. ' Whitelisted!',
                            Duration = 2.5,
                            Image = 134341920489415,
                        })
                        u161:Refresh(GetServerNames())

                        break
                    end
                end
            elseif v225 == 'uw' or (v225 == 'unwl' or v225 == 'unwhitelist') then
                local v267 = string.sub(v223, v224 + 1)
                local v268 = next
                local v269, v270 = Shorten(v267)

                while true do
                    local v271

                    v270, v271 = v268(v269, v270)

                    if v270 == nil then
                        break
                    end
                    if v271 ~= _LocalPlayer then
                        RemoveWhitelist(v271.UserId)
                        u137:Notify({
                            Title = 'Rebel Hub',
                            Content = v271.Name .. ' Un-Whitelisted!',
                            Duration = 2.5,
                            Image = 134341920489415,
                        })

                        break
                    end
                end
            elseif v225 == 'c' or (v225 == 'clear' or (v225 == 'clearwl' or v225 == 'clearwhitelist')) then
                table.clear(getgenv().Rebel.Main.Whitelist)
                u161:Refresh(GetServerNames())
                u161:Set({})
                u137:Notify({
                    Title = 'Rebel Hub',
                    Content = 'Whitelist Cleared!',
                    Duration = 2.5,
                    Image = 134341920489415,
                })
            elseif v225 == 's' or v225 == 'speed' then
                local v272 = string.sub(v223, v224 + 1)

                getgenv().Rebel.Player.Modifier = tonumber(v272)

                u173:Set(getgenv().Rebel.Player.Modifier)
            elseif v225 == 'h' or v225 == 'height' then
                local v273 = string.sub(v223, v224 + 1)

                getgenv().Rebel.Player.Height = tonumber(v273)

                u175:Set(getgenv().Rebel.Player.Height)
            elseif v225 == 'rj' or v225 == 'rejoin' then
                ServerRejoin()
            elseif v225 == 'hop' or v225 == 'serverhop' then
                u219()
            end

            _TextChatMessageProperties.PrefixText = ''
            _TextChatMessageProperties.Text = ''

            return false
        end
    end

    return _TextChatMessageProperties
end

_StudEvent.OnClientEvent:Connect(function(p274, p275)
    if typeof(p274) == 'Instance' and (typeof(p275) == 'Instance' and (p274:IsA('Player') and (p275:IsA('Player') and (p275 == _LocalPlayer and getgenv().Rebel.Main.Toxic)))) then
        _RBXGeneral:SendAsync((getgenv().Rebel.Main.Messages[math.random(#getgenv().Rebel.Main.Messages)]:gsub('{p}', _LocalPlayer.Name):gsub('{t}', p274.Name)))
    end
end)

while task.wait() do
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
