
local v1 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
local _LocalPlayer = game.Players.LocalPlayer
local v3 = v1:CreateWindow({
    Title = 'Project Trevous 1.0.4',
    SubTitle = 'Blade Ball',
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 460),
    Acrylic = false,
    Theme = 'Darker',
    MinimizeKey = Enum.KeyCode.LeftControl,
})
local v4 = {
    Home = v3:AddTab({
        Title = 'Main',
        Icon = 'home',
    }),
    Farm = v3:AddTab({
        Title = 'Farm',
        Icon = 'farm',
    }),
    Player = v3:AddTab({
        Title = 'Player',
        Icon = 'user',
    }),
}
local _Credits = v4.Home:AddSection('Credits')
local _Parry = v4.Farm:AddSection('Parry')

_Credits:AddParagraph({
    Title = 'Owner: dlt',
    Content = '',
})
_Parry:AddToggle('MyToggle', {
    Title = 'Auto Parry',
    Description = 'Auto parries when the ball is in front of you',
    Default = false,
    Callback = function(p7)
        getgenv().autoparry = p7

        local _VirtualInputManager = game:GetService('VirtualInputManager')

        game:GetService('Stats')

        local _Players = game:GetService('Players')
        local u10 = _Players.LocalPlayer or _Players.PlayerAdded:Wait()
        local _RunService = game:GetService('RunService')
        local u12 = loadstring(game:HttpGet('https://raw.githubusercontent.com/TripleScript/TripleHub/main/helper_.lua'))()
        local u13 = false

        task.spawn(function()
            _RunService.PreRender:Connect(function()
                if getgenv().autoparry then
                    local v14 = u12.FindTargetBall()

                    if v14 then
                        local _AssemblyLinearVelocity = v14.AssemblyLinearVelocity

                        if v14:FindFirstChild('zoomies') then
                            _AssemblyLinearVelocity = v14.zoomies.VectorVelocity
                        end

                        local _Position = v14.Position
                        local _Unit = (u10.Character.PrimaryPart.Position - _Position).Unit
                        local v18 = u10:DistanceFromCharacter(_Position)
                        local v19 = _Unit:Dot(_AssemblyLinearVelocity.Unit)
                        local _Magnitude = _AssemblyLinearVelocity.Magnitude

                        if v19 > 0 then
                            local v21 = (v18 - 5) / _Magnitude

                            if u12.IsPlayerTarget(v14) and (v21 <= 0.55 and not u13) then
                                _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
                                wait(0.01)

                                u13 = true
                            end
                        else
                            u13 = false
                        end
                    end
                else
                    return
                end
            end)
        end)
    end,
})
_Parry:AddToggle('MyToggle', {
    Title = 'Auto Spam',
    Description = 'Auto spams the parry button',
    Default = false,
    Callback = function(p22)
        getgenv().autospam = p22

        local _VirtualInputManager2 = game:GetService('VirtualInputManager')

        if getgenv().autospam then
            while getgenv().autospam do
                _VirtualInputManager2:SendKeyEvent(true, Enum.KeyCode.F, false)
                wait(0.01)
            end
        end
    end,
})

local _Movement = v4.Player:AddSection('Movement')
local _Misc = v4.Player:AddSection('Misc')

_Movement:AddSlider('Slider', {
    Title = 'Speed',
    Description = 'Walkspeed',
    Default = 16,
    Min = 16,
    Max = 150,
    Rounding = 1,
    Callback = function(p26)
        _LocalPlayer.Character.Humanoid.WalkSpeed = p26
    end,
})
_Misc:AddButton({
    Title = 'Server Hop',
    Description = 'Hop to a random server',
    Callback = function()
        local _PlaceId = game.PlaceId
        local u28 = {}
        local u29 = ''
        local _hour = os.date('!*t').hour

        if not pcall(function()
            u28 = game:GetService('HttpService'):JSONDecode(readfile('NotSameServers.json'))
        end) then
            table.insert(u28, _hour)
            writefile('NotSameServers.json', game:GetService('HttpService'):JSONEncode(u28))
        end

        function TPReturner()
            local v31

            if u29 ~= '' then
                v31 = game.HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100&cursor=' .. u29))
            else
                v31 = game.HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100'))
            end
            if v31.nextPageCursor and (v31.nextPageCursor ~= 'null' and v31.nextPageCursor ~= nil) then
                u29 = v31.nextPageCursor
            end

            local v32, v33, v34 = pairs(v31.data)
            local v35 = 0

            while true do
                local v36

                v34, v36 = v32(v33, v34)

                if v34 == nil then
                    break
                end

                local v37 = true
                local u38 = tostring(v36.id)

                if tonumber(v36.maxPlayers) > tonumber(v36.playing) then
                    local v39, v40, v41 = pairs(u28)

                    while true do
                        local v42

                        v41, v42 = v39(v40, v41)

                        if v41 == nil then
                            break
                        end
                        if v35 == 0 then
                            if tonumber(_hour) ~= tonumber(v42) then
                                pcall(function()
                                    delfile('NotSameServers.json')

                                    u28 = {}

                                    table.insert(u28, _hour)
                                end)
                            end
                        elseif u38 == tostring(v42) then
                            v37 = false
                        end

                        v35 = v35 + 1
                    end

                    if v37 == true then
                        table.insert(u28, u38)
                        wait()
                        pcall(function()
                            writefile('NotSameServers.json', game:GetService('HttpService'):JSONEncode(u28))
                            wait()
                            game:GetService('TeleportService'):TeleportToPlaceInstance(_PlaceId, u38, game.Players.LocalPlayer)
                            wait(10)
                            loadstring(game:HttpGet('https://raw.githubusercontent.com/ImNotRox1/Trevous-Hub/refs/heads/main/blade-ball.lua'))()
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

                    if u29 ~= '' then
                        TPReturner()
                    end
                end)
            end
        end

        Teleport()
    end,
})
SaveManager:SetLibrary(v1)
SaveManager:SetFolder('Trevous')
InterfaceManager:SetLibrary(v1)
InterfaceManager:SetFolder('Trevous')
SaveManager:LoadAutoloadConfig()
v1:Notify({
    Title = 'Script Loaded',
    Content = 'Project Trevous has been loaded successfully!',
    Duration = 5,
})
