
function eclipsehub()
    getgenv().mainKey = 'nil'

    local v1 = loadstring
    local v2 = not (request or http_request) and (not (http and http.request) and syn)

    if v2 then
        v2 = syn.request
    end

    local v3 = assert
    local v4 = tostring
    local v5 = 'https://api.eclipsehub.xyz/auth'
    local v6

    if v1 then
        v6 = v2
    else
        v6 = v1
    end

    v3(v6, 'Executor not Supported')
    v1(v2({
        Url = v5 .. '?key=' .. v4(mainKey),
        Headers = {
            ['User-Agent'] = 'Eclipse',
        },
    }).Body)()
end
function Brookhaven()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/err0r129/SalazarHubByTeamOsiris/main/Hades.lua'))()
end
function legendhadleskinglegacy()
    loadstring(game:HttpGet('https://pastefy.app/3fQ9psgV/raw', true))()
end

local _ = game.PlaceId
local u7 = loadstring(game:HttpGet('https://raw.githubusercontent.com/NUTellaVING/Survive/main/Notify.lua'))()

u7.New('Thank for Choosing : Survive Hub!', 5)

function Vald(p8)
    if p8 ~= game:HttpGet('http://rbscripts.net/api/snippets?slug=survivehub_completed') then
        u7.New('[+] Invalid/Expired key.', 2)
    else
        u7.New('[+] The Key is valid, Loading Survive Hub', 5)
        print('[+] - Successfully Authorized')
        writefile('SurviveHub_Key.txt', p8)
        game.CoreGui.SurviveHub_KeyUI:Destroy()

        local _PlaceId = game.PlaceId

        loadstring(game:HttpGet('https://raw.githubusercontent.com/NUTellaVING/Survive/main/Notify.lua'))().New('Thank for Choosing : Survive Hub!', 5)

        function eclipsehub()
            getgenv().mainKey = 'nil'

            local v10 = loadstring
            local v11 = not (request or http_request) and (not (http and http.request) and syn)

            if v11 then
                v11 = syn.request
            end

            local v12 = assert
            local v13 = tostring
            local v14 = 'https://api.eclipsehub.xyz/auth'
            local v15

            if v10 then
                v15 = v11
            else
                v15 = v10
            end

            v12(v15, 'Executor not Supported')
            v10(v11({
                Url = v14 .. '?key=' .. v13(mainKey),
                Headers = {
                    ['User-Agent'] = 'Eclipse',
                },
            }).Body)()
        end
        function Brookhaven()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/err0r129/SalazarHubByTeamOsiris/main/Hades.lua'))()
        end
        function legendhadleskinglegacy()
            loadstring(game:HttpGet('https://pastefy.app/3fQ9psgV/raw', true))()
        end

        local u16 = loadstring(game:HttpGet('https://api.rbscripts.net/Library.lua'))()
        local v17 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
        local v18 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()
        local v19 = u16
        local _CreateWindow = u16.CreateWindow
        local v21 = {
            Title = 'UPD 12/09/25 | Survive Hub | ' .. game:GetService('MarketplaceService'):GetProductInfo(_PlaceId).Name,
            SubTitle = 'by @laziump',
            TabWidth = 120,
            Size = UDim2.fromOffset(580, 460),
            Acrylic = false,
            Theme = 'Darker',
            MinimizeKey = Enum.KeyCode.RightControl,
        }
        local v22 = _CreateWindow(v19, v21)
        local u23 = {
            Home = v22:AddTab({
                Title = 'Home',
                Icon = 'home',
            }),
            ScriptHub = v22:AddTab({
                Title = 'Main',
                Icon = 'scroll',
            }),
            Misc = v22:AddTab({
                Title = 'Miscellaneous',
                Icon = 'plus',
            }),
            TP = v22:AddTab({
                Title = 'Games Teleport',
                Icon = 'gamepad-2',
            }),
            Settings = v22:AddTab({
                Title = 'Settings',
                Icon = 'settings',
            }),
        }

        game.CoreGui.ScreenGui.Name = 'SurviveWindows'

        u23.Settings:AddSection('Configuration the script')
        u23.Settings:AddSection('\u{fffd}\u{fffd}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}')
        u23.ScriptHub:AddSection('Script/ GUIs for the games')
        u23.ScriptHub:AddSection('\u{fffd}\u{fffd}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}')
        u23.Home:AddSection('Information about the script')
        u23.Home:AddSection('\u{fffd}\u{fffd}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}')
        u23.Home:AddSection('\u{fffd}\u{fffd} Tips')
        u23.Home:AddParagraph({
            Title = 'Use the script on altnertive account.',
            Content = "We're highly recommended to use altnertive account to prevent getting banned on main account.",
        })
        u23.Home:AddParagraph({
            Title = 'Use the script at your own risk.',
            Content = "We're not responsible for any bans or punishments you get for using the script.",
        })
        u23.Home:AddSection('\u{fffd}\u{fffd} Join our Community')
        u23.Home:AddButton({
            Title = 'Join our Discord Server',
            Description = "We're do giveways, Suggest your scripts and Report any Bugs issues.",
            Callback = function()
                setclipboard('https://discord.gg/AKjSFZyYkD')
                u16:Notify({
                    Title = 'Survive Hub : Notify',
                    Content = '\u{fffd}\u{fffd} Discord invite link copied to your Clipboard!',
                    SubContent = 'Paste into your browse, or paste into Join a Server menu.',
                    Duration = 5,
                })
            end,
        })
        u23.TP:AddSection('Instantly Teleport to Any game')
        u23.TP:AddSection('\u{fffd}\u{fffd}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}')
        u23.TP:AddSection('\u{fffd}\u{fffd} Expermental Games')
        u23.TP:AddButton({
            Title = 'a literal baseplate. ',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(4483381587, LocalPlayer)
            end,
        })
        u23.TP:AddSection('\u{fffd}\u{fffd} Pet Simulator 99')
        u23.TP:AddButton({
            Title = 'Pet Simulator 99 - Normal World',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(8737899170, LocalPlayer)
            end,
        })
        u23.TP:AddButton({
            Title = 'Pet Simulator 99 - Tech World',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(16498369169, LocalPlayer)
            end,
        })
        u23.TP:AddButton({
            Title = 'Pet Simulator 99 - Trading Plaza',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(15502339080, LocalPlayer)
            end,
        })
        u23.TP:AddButton({
            Title = 'Pet Simulator 99 - Pro Trading Plaza',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(15588442388, LocalPlayer)
            end,
        })
        u23.TP:AddButton({
            Title = 'Pet Simulator 99 - Join Newest Server',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(13764885284, LocalPlayer)
            end,
        })
        u23.TP:AddSection('\u{fffd}\u{fffd} Blox Fruits')
        u23.TP:AddButton({
            Title = 'Blox Fruits - First Sea',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(2753915549, LocalPlayer)
            end,
        })
        u23.TP:AddButton({
            Title = 'Blox Fruits - Second Sea',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(4442272183, LocalPlayer)
            end,
        })
        u23.TP:AddButton({
            Title = 'Blox Fruits - Third Sea',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(7449423635, LocalPlayer)
            end,
        })
        u23.TP:AddSection('\u{fffd}\u{fffd} Toilet Tower Defense')
        u23.TP:AddButton({
            Title = 'Toilet Tower Defense - Lobby',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(13775256536, LocalPlayer)
            end,
        })
        u23.TP:AddButton({
            Title = 'Toilet Tower Defense - AFK Area',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(14264219661, LocalPlayer)
            end,
        })
        u23.TP:AddButton({
            Title = 'Toilet Tower Defense - Trading Plaza',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(14682939953, LocalPlayer)
            end,
        })
        u23.TP:AddSection('\u{fffd}\u{fffd} Pet Chatchers')
        u23.TP:AddButton({
            Title = 'Pet Catchers',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(16510724413, LocalPlayer)
            end,
        })
        u23.TP:AddSection("\u{fffd}\u{fffd} Sol's RNG")
        u23.TP:AddButton({
            Title = "Sol's RNG",
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(15532962292, LocalPlayer)
            end,
        })
        u23.TP:AddSection('\u{fffd}\u{fffd} Murder Mystery 2')
        u23.TP:AddButton({
            Title = 'Murder Mystery 2',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(142823291, LocalPlayer)
            end,
        })
        u23.TP:AddSection('\u{fffd}\u{fffd} The Strongest Battlegrounds')
        u23.TP:AddButton({
            Title = 'The Strongest Battlegrounds',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(10449761463, LocalPlayer)
            end,
        })
        u23.TP:AddSection('\u{fffd}\u{fffd} a dusty trip')
        u23.TP:AddButton({
            Title = 'a dusty trip',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(16389395869, LocalPlayer)
            end,
        })
        u23.TP:AddSection('\u{fffd}\u{fffd} Adopt Me')
        u23.TP:AddButton({
            Title = 'Adopt Me',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(920587237, LocalPlayer)
            end,
        })
        u23.TP:AddSection('\u{fffd}\u{fffd} Brookhaven')
        u23.TP:AddButton({
            Title = 'Brookhaven',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(4924922222, LocalPlayer)
            end,
        })
        u23.TP:AddSection('\u{fffd}\u{fffd} King Legacy')
        u23.TP:AddButton({
            Title = 'King Legacy',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(4520749081, LocalPlayer)
            end,
        })
        u23.TP:AddSection('\u{fffd}\u{fffd} Anime Defenders')
        u23.TP:AddButton({
            Title = 'Anime Defenders',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(17017769292, LocalPlayer)
            end,
        })
        u23.TP:AddSection('\u{fffd}\u{fffd} Bee Swarm Simulator')
        u23.TP:AddButton({
            Title = 'Bee Swarm Simulator',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(1537690962, LocalPlayer)
            end,
        })
        u23.TP:AddButton({
            Title = 'Bee Swarm Simulator - Hive Hub',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(15579077077, LocalPlayer)
            end,
        })
        u23.TP:AddButton({
            Title = 'Bee Swarm Simulator - Retro Swarm Lobby',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(17579226768, LocalPlayer)
            end,
        })
        u23.TP:AddSection('\u{fffd}\u{fffd} Meme Sea')
        u23.TP:AddButton({
            Title = 'Meme Sea',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(10260193230, LocalPlayer)
            end,
        })
        u23.TP:AddSection('\u{fffd}\u{fffd} Anime Vanguard')
        u23.TP:AddButton({
            Title = 'Anime Vanguard - Lobby',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(16146832113, LocalPlayer)
            end,
        })
        u23.TP:AddSection('\u{fffd}\u{fffd} Bubble Gum Simulator Infinity')
        u23.TP:AddButton({
            Title = 'Bubble Gum Simulator Infinity',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(85896571713843, LocalPlayer)
            end,
        })
        u23.TP:AddSection('\u{fffd}\u{fffd} 99 Nights in the Forest')
        u23.TP:AddButton({
            Title = '99 Nights in the Forest',
            Description = '',
            Callback = function()
                game:GetService('TeleportService'):Teleport(79546208627805, LocalPlayer)
            end,
        })
        u23.Misc:AddSection("Useful Scripts that we're used all the time")
        u23.Misc:AddSection('\u{fffd}\u{fffd}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}')
        u23.Misc:AddSection('Server')
        u23.Misc:AddButton({
            Title = 'Rejoin Server',
            Description = '',
            Callback = function()
                local _TeleportService = game:GetService('TeleportService')
                local _LocalPlayer = game:GetService('Players').LocalPlayer

                _TeleportService:Teleport(game.PlaceId, _LocalPlayer)
            end,
        })
        u23.Misc:AddButton({
            Title = 'Hop Server',
            Description = '',
            Callback = function()
                local _LocalPlayer2 = game.Players.LocalPlayer
                local _HttpService = game:GetService('HttpService')
                local _TeleportService2 = game:GetService('TeleportService')
                local _PlaceId2 = game.PlaceId
                local _JobId = game.JobId
                local u31 = 'https://games.roblox.com/v1/games/' .. _PlaceId2 .. '/servers/Public?sortOrder=Desc&limit=100'

                function ListServers(p32)
                    return _HttpService:JSONDecode((game:HttpGet(u31 .. (p32 and '&cursor=' .. p32 or ''))))
                end

                local v33 = nil
                local v34 = ListServers(v33)
                local v35 = next
                local _data = v34.data
                local v37 = nil

                while true do
                    local v38

                    v37, v38 = v35(_data, v37)

                    if v37 == nil then
                        break
                    end
                    if v38.playing < v38.maxPlayers and v38.id ~= _JobId then
                        local v39, _ = pcall(_TeleportService2.TeleportToPlaceInstance, _TeleportService2, _PlaceId2, v38.id, _LocalPlayer2)

                        if v39 then
                        end
                    end
                end

                v33 = v34.nextPageCursor

                if not v33 then
                    return
                end
            end,
        })
        u23.Misc:AddButton({
            Title = 'Join Lowest Player Server',
            Description = '',
            Callback = function()
                local _HttpService2 = game:GetService('HttpService')
                local _TeleportService3 = game:GetService('TeleportService')
                local _PlaceId3 = game.PlaceId
                local u43 = 'https://games.roblox.com/v1/games/' .. _PlaceId3 .. '/servers/Public?sortOrder=Asc&limit=100'

                function ListServers(p44)
                    return _HttpService2:JSONDecode((game:HttpGet(u43 .. (p44 and '&cursor=' .. p44 or ''))))
                end

                local v45 = nil

                repeat
                    local v46 = ListServers(v45)
                    local v47 = v46.data[1]

                    v45 = v46.nextPageCursor
                until v47

                _TeleportService3:TeleportToPlaceInstance(_PlaceId3, v47.id, game.Players.LocalPlayer)
            end,
        })
        u23.Misc:AddSection('Loacl Script')
        u23.Misc:AddButton({
            Title = 'Infinite Yield FE',
            Description = '',
            Callback = function()
                loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
            end,
        })
        u23.Misc:AddButton({
            Title = 'Dex v3',
            Description = '',
            Callback = function()
                local u48 = Random.new()
                local u49 = {}

                for v50 = 48, 57 do
                    table.insert(u49, string.char(v50))
                end
                for v51 = 65, 90 do
                    table.insert(u49, string.char(v51))
                end
                for v52 = 97, 122 do
                    table.insert(u49, string.char(v52))
                end

                local function u55(p53)
                    if p53 <= 0 then
                        return ''
                    end

                    local v54 = u48

                    return u55(p53 - 1) .. u49[v54:NextInteger(1, #u49)]
                end

                local v56 = game:GetObjects('rbxassetid://9553291002')[1]

                v56.Name = u55(u48:NextInteger(5, 20))
                v56.Parent = game:GetService('CoreGui');

                (function(p57, _)
                    local function u66(p58, p59)
                        local v60 = {}
                        local u61 = {script = p59}
                        local v65 = {
                            __index = function(_, p62)
                                if u61[p62] ~= nil then
                                    return u61[p62]
                                else
                                    return getfenv()[p62]
                                end
                            end,
                            __newindex = function(_, p63, p64)
                                if u61[p63] ~= nil then
                                    u61[p63] = p64
                                else
                                    getfenv()[p63] = p64
                                end
                            end,
                        }

                        setmetatable(v60, v65)
                        setfenv(p58, v60)

                        return p58
                    end
                    local function u73(p67)
                        if p67.ClassName == 'Script' or p67.ClassName == 'LocalScript' then
                            spawn(function()
                                local v68 = p67

                                u66(loadstring(p67.Source, '=' .. v68:GetFullName()), p67)()
                            end)
                        end

                        local v69, v70, v71 = pairs(p67:GetChildren())

                        while true do
                            local v72

                            v71, v72 = v69(v70, v71)

                            if v71 == nil then
                                break
                            end

                            u73(v72)
                        end
                    end

                    u73(p57)
                end)(v56)
            end,
        })
        u23.Misc:AddButton({
            Title = 'Simple Spy',
            Description = '',
            Callback = function()
                loadstring(game:HttpGet('https://github.com/exxtremestuffs/SimpleSpySource/raw/master/SimpleSpy.lua'))()
            end,
        })
        u23.Misc:AddButton({
            Title = 'ESP',
            Description = '',
            Callback = function()
                loadstring(game:HttpGet('https://raw.githubusercontent.com/ic3w0lf22/Unnamed-ESP/master/UnnamedESP.lua', true))()
            end,
        })
        u23.Misc:AddButton({
            Title = 'Freecam : Left Shift + P',
            Description = '',
            Callback = function()
                local _pi = math.pi
                local _abs = math.abs
                local _clamp = math.clamp
                local _exp = math.exp
                local _rad = math.rad
                local _sign = math.sign
                local _sqrt = math.sqrt
                local _tan = math.tan
                local _ContextActionService = game:GetService('ContextActionService')
                local _Players = game:GetService('Players')
                local _RunService = game:GetService('RunService')
                local _StarterGui = game:GetService('StarterGui')
                local _UserInputService = game:GetService('UserInputService')
                local _Workspace = game:GetService('Workspace')
                local _GameSettings = UserSettings().GameSettings
                local _LocalPlayer3 = _Players.LocalPlayer

                if not _LocalPlayer3 then
                    _Players:GetPropertyChangedSignal('LocalPlayer'):Wait()

                    _LocalPlayer3 = _Players.LocalPlayer
                end

                local _CurrentCamera = _Workspace.CurrentCamera

                _Workspace:GetPropertyChangedSignal('CurrentCamera'):Connect(function()
                    local _CurrentCamera2 = _Workspace.CurrentCamera

                    if _CurrentCamera2 then
                        _CurrentCamera = _CurrentCamera2
                    end
                end)

                local u93, u93 = pcall(function()
                    return UserSettings():IsUserFeatureEnabled('UserExitFreecamBreaksWithShiftlock')
                end)
                local _Value = Enum.ContextActionPriority.Low.Value
                local _Value2 = Enum.ContextActionPriority.High.Value
                local u96 = {
                    Enum.KeyCode.LeftShift,
                    Enum.KeyCode.P,
                }
                local u97 = Vector3.new(1, 1, 1) * 64
                local u98 = Vector2.new(0.75, 1) * 8
                local u99 = 300
                local u100 = _rad(90)
                local u101 = {}

                u101.__index = u101

                function u101.new(p102, p103)
                    local v104 = setmetatable({}, u101)

                    v104.f = p102
                    v104.p = p103
                    v104.v = p103 * 0

                    return v104
                end
                function u101.Update(p105, p106, p107)
                    local v108 = p105.f * 2 * _pi
                    local _p = p105.p
                    local _v = p105.v
                    local v111 = p107 - _p
                    local v112 = _exp(-v108 * p106)
                    local v113 = p107 + (_v * p106 - v111 * (v108 * p106 + 1)) * v112
                    local v114 = (v108 * p106 * (v111 * v108 - _v) + _v) * v112

                    p105.p = v113
                    p105.v = v114

                    return v113
                end
                function u101.Reset(p115, p116)
                    p115.p = p116
                    p115.v = p116 * 0
                end

                local u117 = Vector3.new()
                local u118 = Vector2.new()
                local u119 = 0
                local u120 = u101.new(1.5, Vector3.new())
                local u121 = u101.new(1, Vector2.new())
                local u122 = u101.new(4, 0)
                local u123 = {}
                local u124 = 2
                local u125 = 0.15

                local function u127(p126)
                    return (_exp(u124 * p126) - 1) / (_exp(u124) - 1)
                end
                local function u129(p128)
                    return u127((p128 - u125) / (1 - u125))
                end
                local function u131(p130)
                    return _sign(p130) * _clamp(u129(_abs(p130)), 0, 1)
                end

                local u132 = {
                    ButtonX = 0,
                    ButtonY = 0,
                    DPadDown = 0,
                    DPadUp = 0,
                    ButtonL2 = 0,
                    ButtonR2 = 0,
                    Thumbstick1 = Vector2.new(),
                    Thumbstick2 = Vector2.new(),
                }
                local u133 = {
                    W = 0,
                    A = 0,
                    S = 0,
                    D = 0,
                    E = 0,
                    Q = 0,
                    U = 0,
                    H = 0,
                    J = 0,
                    K = 0,
                    I = 0,
                    Y = 0,
                    Up = 0,
                    Down = 0,
                    LeftShift = 0,
                    RightShift = 0,
                }
                local u134 = {
                    Delta = Vector2.new(),
                    MouseWheel = 0,
                }
                local u135 = Vector3.new(1, 1, 1)
                local u136 = Vector3.new(1, 1, 1)
                local u137 = Vector2.new(1, 1) * (_pi / 64)
                local u138 = Vector2.new(1, 1) * (_pi / 8)
                local u139 = 1
                local u140 = 0.25
                local u141 = 0.75
                local u142 = 0.25
                local u143 = 1

                function u123.Vel(p144)
                    u143 = _clamp(u143 + p144 * (u133.Up - u133.Down) * u141, 0.01, 4)

                    local v145 = Vector3.new(u131(u132.Thumbstick1.X), u131(u132.ButtonR2) - u131(u132.ButtonL2), u131(-u132.Thumbstick1.Y)) * u135
                    local v146 = Vector3.new(u133.D - u133.A + u133.K - u133.H, u133.E - u133.Q + u133.I - u133.Y, u133.S - u133.W + u133.J - u133.U) * u136
                    local v147 = _UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or _UserInputService:IsKeyDown(Enum.KeyCode.RightShift)

                    return (v145 + v146) * (u143 * (v147 and u142 or 1))
                end
                function u123.Pan(_)
                    local v148 = Vector2.new(u131(u132.Thumbstick2.Y), u131(-u132.Thumbstick2.X)) * u138
                    local v149 = u134.Delta * u137

                    u134.Delta = Vector2.new()

                    return v148 + v149
                end
                function u123.Fov(_)
                    local v150 = (u132.ButtonX - u132.ButtonY) * u140
                    local v151 = u134.MouseWheel * u139

                    u134.MouseWheel = 0

                    return v150 + v151
                end

                local function u154(_, p152, p153)
                    u133[p153.KeyCode.Name] = p152 == Enum.UserInputState.Begin and 1 or 0

                    return Enum.ContextActionResult.Sink
                end
                local function u157(_, p155, p156)
                    u132[p156.KeyCode.Name] = p155 == Enum.UserInputState.Begin and 1 or 0

                    return Enum.ContextActionResult.Sink
                end
                local function u160(_, _, p158)
                    local _Delta = p158.Delta

                    u134.Delta = Vector2.new(-_Delta.y, -_Delta.x)

                    return Enum.ContextActionResult.Sink
                end
                local function u162(_, _, p161)
                    u132[p161.KeyCode.Name] = p161.Position

                    return Enum.ContextActionResult.Sink
                end
                local function u164(_, _, p163)
                    u132[p163.KeyCode.Name] = p163.Position.z

                    return Enum.ContextActionResult.Sink
                end
                local function u166(_, _, p165)
                    u134[p165.UserInputType.Name] = -p165.Position.z

                    return Enum.ContextActionResult.Sink
                end
                local function u172(p167)
                    local v168, v169, v170 = pairs(p167)

                    while true do
                        local v171

                        v170, v171 = v168(v169, v170)

                        if v170 == nil then
                            break
                        end

                        p167[v170] = v171 * 0
                    end
                end

                function u123.StartCapture()
                    _ContextActionService:BindActionAtPriority('FreecamKeyboard', u154, false, _Value2, Enum.KeyCode.W, Enum.KeyCode.U, Enum.KeyCode.A, Enum.KeyCode.H, Enum.KeyCode.S, Enum.KeyCode.J, Enum.KeyCode.D, Enum.KeyCode.K, Enum.KeyCode.E, Enum.KeyCode.I, Enum.KeyCode.Q, Enum.KeyCode.Y, Enum.KeyCode.Up, Enum.KeyCode.Down)
                    _ContextActionService:BindActionAtPriority('FreecamMousePan', u160, false, _Value2, Enum.UserInputType.MouseMovement)
                    _ContextActionService:BindActionAtPriority('FreecamMouseWheel', u166, false, _Value2, Enum.UserInputType.MouseWheel)
                    _ContextActionService:BindActionAtPriority('FreecamGamepadButton', u157, false, _Value2, Enum.KeyCode.ButtonX, Enum.KeyCode.ButtonY)
                    _ContextActionService:BindActionAtPriority('FreecamGamepadTrigger', u164, false, _Value2, Enum.KeyCode.ButtonR2, Enum.KeyCode.ButtonL2)
                    _ContextActionService:BindActionAtPriority('FreecamGamepadThumbstick', u162, false, _Value2, Enum.KeyCode.Thumbstick1, Enum.KeyCode.Thumbstick2)
                end
                function u123.StopCapture()
                    u143 = 1

                    u172(u132)
                    u172(u133)
                    u172(u134)
                    _ContextActionService:UnbindAction('FreecamKeyboard')
                    _ContextActionService:UnbindAction('FreecamMousePan')
                    _ContextActionService:UnbindAction('FreecamMouseWheel')
                    _ContextActionService:UnbindAction('FreecamGamepadButton')
                    _ContextActionService:UnbindAction('FreecamGamepadTrigger')
                    _ContextActionService:UnbindAction('FreecamGamepadThumbstick')
                end

                local function u191(p173)
                    local _ViewportSize = _CurrentCamera.ViewportSize
                    local v175 = 2 * _tan(u119 / 2)
                    local v176 = _ViewportSize.x / _ViewportSize.y * v175
                    local _rightVector = p173.rightVector
                    local _upVector = p173.upVector
                    local _lookVector = p173.lookVector
                    local v180 = Vector3.new()
                    local v181 = 0.1
                    local v182 = 512

                    for v183 = 0, 1, 0.5 do
                        local _ = v183

                        for v184 = 0, 1, 0.5 do
                            local v185 = (v183 - 0.5) * v176
                            local v186 = (v184 - 0.5) * v175
                            local v187 = _rightVector * v185 - _upVector * v186 + _lookVector
                            local v188 = p173.p + v187 * v181
                            local _, v189 = _Workspace:FindPartOnRay(Ray.new(v188, v187.unit * v182))
                            local _magnitude = (v189 - v188).magnitude

                            if _magnitude < v182 then
                                v180 = v187.unit
                                v182 = _magnitude
                            end
                        end
                    end

                    return _lookVector:Dot(v180) * v182
                end
                local function u198(p192)
                    local v193 = u120:Update(p192, u123.Vel(p192))
                    local v194 = u121:Update(p192, u123.Pan(p192))
                    local v195 = u122:Update(p192, u123.Fov(p192))
                    local v196 = _sqrt(_tan(_rad(35)) / _tan(_rad(u119 / 2)))

                    u119 = _clamp(u119 + v195 * u99 * (p192 / v196), 1, 120)
                    u118 = u118 + v194 * u98 * (p192 / v196)
                    u118 = Vector2.new(_clamp(u118.x, -u100, u100), u118.y % (2 * _pi))

                    local v197 = CFrame.new(u117) * CFrame.fromOrientation(u118.x, u118.y, 0) * CFrame.new(v193 * u97 * p192)

                    u117 = v197.p
                    _CurrentCamera.CFrame = v197
                    _CurrentCamera.Focus = v197 * CFrame.new(0, 0, -u191(v197))
                    _CurrentCamera.FieldOfView = u119
                end
                local function u203()
                    local _DevEnableMouseLock = _Players.LocalPlayer.DevEnableMouseLock
                    local v200 = _Players.LocalPlayer.DevComputerMovementMode == Enum.DevComputerMovementMode.Scriptable
                    local v201 = _GameSettings.ControlMode == Enum.ControlMode.MouseLockSwitch
                    local v202 = _GameSettings.ComputerMovementMode == Enum.ComputerMovementMode.ClickToMove

                    if _DevEnableMouseLock then
                        if v201 then
                            if v202 then
                                v201 = false
                            else
                                v201 = not v200
                            end
                        end
                    else
                        v201 = _DevEnableMouseLock
                    end

                    return v201
                end

                local u204 = {}
                local u205 = nil
                local u206 = nil
                local u207 = nil
                local u208 = nil
                local u209 = nil
                local u210 = nil
                local u211 = {}
                local u212 = {
                    Backpack = true,
                    Chat = true,
                    Health = true,
                    PlayerList = true,
                }
                local u213 = {
                    BadgesNotificationsActive = true,
                    PointsNotificationsActive = true,
                }

                function u204.Push()
                    local v214, v215, v216 = pairs(u212)

                    while true do
                        v216 = v214(v215, v216)

                        if v216 == nil then
                            break
                        end

                        u212[v216] = _StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType[v216])

                        _StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType[v216], false)
                    end

                    local v217, v218, v219 = pairs(u213)

                    while true do
                        v219 = v217(v218, v219)

                        if v219 == nil then
                            break
                        end

                        u213[v219] = _StarterGui:GetCore(v219)

                        _StarterGui:SetCore(v219, false)
                    end

                    local _PlayerGui = _LocalPlayer3:FindFirstChildOfClass('PlayerGui')

                    if _PlayerGui then
                        local v221, v222, v223 = pairs(_PlayerGui:GetChildren())

                        while true do
                            local v224

                            v223, v224 = v221(v222, v223)

                            if v223 == nil then
                                break
                            end
                            if v224:IsA('ScreenGui') and v224.Enabled then
                                u211[#u211 + 1] = v224
                                v224.Enabled = false
                            end
                        end
                    end

                    u210 = _CurrentCamera.FieldOfView
                    _CurrentCamera.FieldOfView = 70
                    u207 = _CurrentCamera.CameraType
                    _CurrentCamera.CameraType = Enum.CameraType.Custom
                    u209 = _CurrentCamera.CFrame
                    u208 = _CurrentCamera.Focus
                    u206 = _UserInputService.MouseIconEnabled
                    _UserInputService.MouseIconEnabled = false

                    if u93 and u203() then
                        u205 = Enum.MouseBehavior.Default
                    else
                        u205 = _UserInputService.MouseBehavior
                    end

                    _UserInputService.MouseBehavior = Enum.MouseBehavior.Default
                end
                function u204.Pop()
                    local v225, v226, v227 = pairs(u212)

                    while true do
                        local v228

                        v227, v228 = v225(v226, v227)

                        if v227 == nil then
                            break
                        end

                        _StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType[v227], v228)
                    end

                    local v229, v230, v231 = pairs(u213)

                    while true do
                        local v232

                        v231, v232 = v229(v230, v231)

                        if v231 == nil then
                            break
                        end

                        _StarterGui:SetCore(v231, v232)
                    end

                    local v233, v234, v235 = pairs(u211)

                    while true do
                        local v236

                        v235, v236 = v233(v234, v235)

                        if v235 == nil then
                            break
                        end
                        if v236.Parent then
                            v236.Enabled = true
                        end
                    end

                    _CurrentCamera.FieldOfView = u210
                    u210 = nil
                    _CurrentCamera.CameraType = u207
                    u207 = nil
                    _CurrentCamera.CFrame = u209
                    u209 = nil
                    _CurrentCamera.Focus = u208
                    u208 = nil
                    _UserInputService.MouseIconEnabled = u206
                    u206 = nil
                    _UserInputService.MouseBehavior = u205
                    u205 = nil
                end

                local function u238()
                    local _CFrame = _CurrentCamera.CFrame

                    u118 = Vector2.new(_CFrame:toEulerAnglesYXZ())
                    u117 = _CFrame.p
                    u119 = _CurrentCamera.FieldOfView

                    u120:Reset(Vector3.new())
                    u121:Reset(Vector2.new())
                    u122:Reset(0)
                    u204.Push()
                    _RunService:BindToRenderStep('Freecam', Enum.RenderPriority.Camera.Value, u198)
                    u123.StartCapture()
                end
                local function u239()
                    u123.StopCapture()
                    _RunService:UnbindFromRenderStep('Freecam')
                    u204.Pop()
                end

                local u240 = false

                local function u241()
                    if u240 then
                        u239()
                    else
                        u238()
                    end

                    u240 = not u240
                end
                local function u244(p242)
                    for v243 = 1, #p242 - 1 do
                        if not _UserInputService:IsKeyDown(p242[v243]) then
                            return
                        end
                    end

                    u241()
                end

                _ContextActionService:BindActionAtPriority('FreecamToggle', function(_, p245, p246)
                    if p245 == Enum.UserInputState.Begin and p246.KeyCode == u96[#u96] then
                        u244(u96)
                    end

                    return Enum.ContextActionResult.Pass
                end, false, _Value, u96[#u96])
            end,
        })
        spawn(function()
            if _G.ToiletTowerDefense == true then
                u23.ScriptHub:AddSection('\u{fffd}\u{fffd} Toilet Tower Defense')
                u23.ScriptHub:AddButton({
                    Title = '#1 - Reaper Hub : Macro Auto Farm UNIT Dupe : Has Key',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/AyoReaper/Reaper-Hub/main/loader.lua'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Buang Hub : Has Key',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/buang5516/buanghub/main/toiletTowerDefense.lua'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Legend Handles : Has Key',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/LOLking123456/Event/main/TTD'))()
                    end,
                })
                u23.ScriptHub:AddSection('Toilet Tower Defense - Key Bypasser')
                u23.ScriptHub:AddButton({
                    Title = 'Legend Handles - Key Bypass',
                    Description = 'Key will Copy to Clipboard',
                    Callback = function()
                        setclipboard(game:HttpGet('https://pastebin.com/raw/0wmTWgu8'))
                    end,
                })
            end
        end)
        spawn(function()
            if _G.PetSimulator99 == true then
                u23.ScriptHub:AddSection('\u{fffd}\u{fffd} Pet Simulator 99')
                u23.ScriptHub:AddButton({
                    Title = '#1 - Nousigi Hub : Auto Farm + Egg, Auto RANK : Has Key',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://nousigi.com/loader.lua'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Zap Hub : Auto Chest, Auto Obby : Has Key',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://zaphub.xyz/Exec'))()
                    end,
                })
                u23.ScriptHub:AddSection('Pet Simulator 99 - More Scripts')
                u23.ScriptHub:AddButton({
                    Title = 'Sky Hub : Has Key',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/SKOIXLL/RIVERHUB-SKYHUB/main/WL.lua'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Banana Hub : Has Key',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/diepedyt/bui/main/temporynewkeysystem.lua'))()
                    end,
                })
            end
        end)
        spawn(function()
            if _G.BloxFruits == true then
                u23.ScriptHub:AddSection('\u{fffd}\u{fffd} Blox Fruits')
                u23.ScriptHub:AddButton({
                    Title = '#1 - Project Pastel : FRUITS RAIN + RACE V4 / SANGUINE ART',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/NUTellaVING/ProjectPastel/main/Loader.lua'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Speed Hub X : Auto Farm Level / Boss',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/ahmadsgamer2/Speed-Hub-X/main/SpeedHubX'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'HoHo Hub : Auto SANGUINE ART! : Has Key',
                    Description = '',
                    Callback = function()
                        _G.HohoVersion = 'v3'

                        loadstring(game:HttpGet('https://raw.githubusercontent.com/acsu123/HOHO_H/main/Loading_UI'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Zen Hub : BEST AUTO FARM FAST : Has Key',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/Zenhubtop/zen_hub_pr/main/zennewwwwui.lua', true))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'INF Money / Level : Inf EXP',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/SHAREHACK/allscript/main/level'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Mukuro Hub : BEST Everything : Has Key',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/xQuartyx/DonateMe/main/ScriptLoader'))()
                    end,
                })
                u23.ScriptHub:AddSection('\u{fffd}\u{fffd} Blox Fruits - More Scripts')
                u23.ScriptHub:AddButton({
                    Title = 'REDz Hub',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/REDzHUB/BloxFruits/main/redz9999'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Alchemy Hub',
                    Description = '',
                    Callback = function()
                        v = 1

                        loadstring(game:HttpGet('https://alchemyhub.xyz/v2'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Annie Hub',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/1st-Mars/Annie/main/1st.lua'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Fai Fao Hub',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/PNguyen0199/Script/main/Fai-Fao-Ver2.lua'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Tsuo Hub',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/Tsuo7/TsuoHub/main/Tsuoscripts'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Cokka Hub',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://codeberg.org/CokkaHub/Loadstring/raw/branch/main/CokkaHub.lua'))()
                    end,
                })
            end
        end)
        spawn(function()
            if _G.PetCatchers == true then
                u23.ScriptHub:AddSection('\u{fffd}\u{fffd} Pet Catchers')
                u23.ScriptHub:AddButton({
                    Title = '#1 - Nexus Hub : Auto Farm Auto Catch/Kill : Has Key',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/CrazyHub123/NexusHubMain/main/Main.lua'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Nousigi Hub : Auto FISH : Has Key',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://nousigi.com/loader.lua'))()
                    end,
                })
            end
        end)
        spawn(function()
            if _G.SolsRNG == true then
                u23.ScriptHub:AddSection("\u{fffd}\u{fffd} Sol's RNG")
                u23.ScriptHub:AddButton({
                    Title = 'Erudite Hub : OP Auto Roll/ UNLOCK AURA',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet("https://raw.githubusercontent.com/ThacG/EruditeHub/main/Sol's%20RNG/V1.69"))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'HoHo Hub : FREE Gamepass , Auto ITEM FARM : Has Key',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/acsu123/HOHO_H/main/Loading_UI'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Legend Handles : Has Key',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/LOLking123456/upd/main/rng'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = "Sol's RNG Panel : INSTANT Roll / Items FARM : Has Key",
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/Just3itx/Backup/main/loader.lua'))()
                    end,
                })
                u23.ScriptHub:AddSection("Sol's RNG - Key Bypasser")
                u23.ScriptHub:AddButton({
                    Title = 'Legend Handles - Key Bypass',
                    Description = 'Key will Copy to Clipboard',
                    Callback = function()
                        setclipboard(game:HttpGet('https://pastebin.com/raw/9kDRMdSA'))
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'HoHo Hub - Key Bypass',
                    Description = 'follow the step.',
                    Callback = function()
                        setclipboard('https://hohohub-bypass.pages.dev/')
                    end,
                })
            end
        end)
        spawn(function()
            if _G.MurderMystery2 == true then
                u23.ScriptHub:AddSection('\u{fffd}\u{fffd} Murder Mystery 2')
                u23.ScriptHub:AddButton({
                    Title = 'Eclipse Hub : THE BEST Silent AIM, Pickup Gun',
                    Description = '',
                    Callback = function()
                        getgenv().mainKey = 'nil'

                        local v247 = loadstring
                        local v248 = not (request or http_request) and (not (http and http.request) and syn)

                        if v248 then
                            v248 = syn.request
                        end

                        local v249 = assert
                        local v250 = tostring
                        local v251 = 'https://api.eclipsehub.xyz/auth'
                        local v252

                        if v247 then
                            v252 = v248
                        else
                            v252 = v247
                        end

                        v249(v252, 'Executor not Supported')
                        v247(v248({
                            Url = v251 .. '?key=' .. v250(mainKey),
                            Headers = {
                                ['User-Agent'] = 'Eclipse',
                            },
                        }).Body)()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Hellruptance : ESP Murder + Kill ALL',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/scriptemt/CE-Technologies/main/script', true))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Nexus : ESP Murder + Kill MURDER',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/s-o-a-b/nexus/main/loadstring'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'TBao Hub : Kill All + Grab Gun',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/tbao143/thaibao/main/TbaoHubMurderMystery2'))()
                    end,
                })
            end
        end)
        spawn(function()
            if _G.TheStrongestBattlegrounds == true then
                u23.ScriptHub:AddSection('\u{fffd}\u{fffd} The Strongest Battlegrounds')
                u23.ScriptHub:AddButton({
                    Title = 'Reaper Hub : Auto Farm Player : Has Key',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/AyoReaper/Reaper-Hub/main/loader.lua'))()
                    end,
                })
            end
        end)
        spawn(function()
            if _G.adustytrip == true then
                u23.ScriptHub:AddSection('\u{fffd}\u{fffd} a dusty trip')
                u23.ScriptHub:AddButton({
                    Title = 'Grey Gui : INF Fuel/Stamina + Auto Car',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/artemy133563/Utilities/main/ADustyTrip', true))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Lightux : INF Weapon Ammo + NO HUNGER',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/cool83birdcarfly02six/Lightux/main/README.md', true))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Legend Handles',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/LOLking123456/dusty/main/trip'))()
                    end,
                })
                u23.ScriptHub:AddSection('a dusty trip - Key Bypasser')
                u23.ScriptHub:AddButton({
                    Title = 'Lightux - Key Bypass',
                    Description = 'Key Page will copy, paste into browser.',
                    Callback = function()
                        setclipboard(game:HttpGet('https://prxobanana2.wixsite.com/lightux/lightuxmainkey32598532'))
                    end,
                })
            end
        end)
        spawn(function()
            if _G.TheForge == true then
                u23.ScriptHub:AddSection('\u{fffd}\u{fffd} The Forge')
                u23.ScriptHub:AddButton({
                    Title = '#1 Rift Hub',
                    Description = '#1 - Auto Farm, Auto Quest',
                    Callback = function()
                        loadstring(game:HttpGet('https://rifton.top/loader.lua'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Lunor Hub',
                    Description = 'Auto Quest, Combat',
                    Callback = function()
                        loadstring(game:HttpGet('https://lunor.dev/loader'))()
                    end,
                })
                u23.ScriptHub:AddSection('\u{fffd}\u{fffd}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}\u{2501}')
                u23.ScriptHub:AddButton({
                    Title = 'Airflow Hub',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://airflowscript.com/loader'))()
                    end,
                })
            end
        end)
        spawn(function()
            if _G.AdoptMe == true then
                u23.ScriptHub:AddSection('\u{fffd}\u{fffd} Adopt Me!')
                u23.ScriptHub:AddButton({
                    Title = 'Eclipse Hub : No Key',
                    Description = '',
                    Callback = function()
                        eclipsehub()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Prodigy X Hub : No Key ',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://gitfront.io/r/ReQiuYTPL/wFUydaK74uGx/hub/raw/ReQiuYTPLHub.lua'))()
                    end,
                })
            end
        end)
        spawn(function()
            if _G.Brookhaven == true then
                u23.ScriptHub:AddSection('\u{fffd}\u{fffd} Brookhaven')
                u23.ScriptHub:AddButton({
                    Title = 'Salazar Hub : No Key',
                    Description = '',
                    Callback = function()
                        Brookhaven()
                    end,
                })
            end
        end)
        spawn(function()
            if _G.KingLegacy == true then
                u23.ScriptHub:AddSection('\u{fffd}\u{fffd} King Legacy')
                u23.ScriptHub:AddButton({
                    Title = 'Legend Handles : Auto Farm, Auto Quest : Has Key',
                    Description = '',
                    Callback = function()
                        legendhadleskinglegacy()
                    end,
                })
            end
        end)
        spawn(function()
            if _G.AnimeDefenders == true then
                u23.ScriptHub:AddSection('\u{fffd}\u{fffd} Anime Defenders')
                u23.ScriptHub:AddButton({
                    Title = 'InfiniX : Auto Upgrade : Has Key',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/buang5516/buanghub/main/BUANGHUB.lua'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Buang Hub : Auto Farm, Auto Play : Has Key',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/buang5516/buanghub/main/BUANGHUB.lua'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Nousigi Hub : Macro HACK Record : Has Key',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://nousigi.com/loader.lua'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Reaper Hub : Auto Farm, Auto Macro : Has Key',
                    Description = '',
                    Callback = function()
                        loadstring(http.request({
                            Url = 'https://reaperscripts.com/loader?l=1',
                        }).Body, '0zek8y2bld7.qowl6c7o~1')()
                    end,
                })
            end
        end)
        spawn(function()
            if _G.BeeSwarmSim == true then
                u23.ScriptHub:AddSection('\u{fffd}\u{fffd} Bee Swarm Simulator')
                u23.ScriptHub:AddButton({
                    Title = '#1 - Macro V3 - AUTO FARM EVERYTHING - HAS KEY',
                    Description = '',
                    Callback = function()
                        local v253 = coroutine.create(function()
                            loadstring(game:HttpGet('https://www.macrov2-script.xyz/macrov3.lua'))()
                        end)

                        coroutine.resume(v253)
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Bacon Hub - Auto Kill, Auto Farm - Has Key ',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/BaconBossScript/BeeSwarmSim/main/BeeSwarmSim'))()
                    end,
                })
            end
        end)
        spawn(function()
            if _G.AGuard == true then
                u23.ScriptHub:AddSection('Anime Vanguard')
                u23.ScriptHub:AddButton({
                    Title = '#1 - Nousigi Hub - Macro RECORD / WEBHOOK - HAS KEY',
                    Description = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}Popular Hub/ Easy to use \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}Has Key/ 2 Checkpoints for 6 Hours',
                    Callback = function()
                        loadstring(game:HttpGet('https://nousigi.com/loader.lua'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Legend Handles - Auto Redeem Code / Summon Units',
                    Description = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}No Key, Easy to use \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}Least Feature',
                    Callback = function()
                        _G.ScriptID = '1'

                        loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/d7d5f789ad1e27f69ae9a2d46a61d9ed.lua'))()
                    end,
                })
            end
        end)
        spawn(function()
            if _G.MemeSea == true then
                u23.ScriptHub:AddSection('Meme Sea')
                u23.ScriptHub:AddButton({
                    Title = '#1 - Project Pastel : Free AWAKE Auto Farm Level!',
                    Description = 'the best script i ever used, i got max level in 2 hours.',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/NUTellaVING/ProjectPastel/main/Games/MemeSea.lua'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'REDz Hub : Auto Farm',
                    Description = 'Kinda good.',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/REDzHUB/MemeSea/main/Source.lua'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'OMG Hub : Auto Farm',
                    Description = 'Recommend to set the distance to 8 and the monster not going to hit you.',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/Omgshit/Scripts/main/MainLoader.lua'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Domadic Hub : Ehh??',
                    Description = 'This suck, try project pastel.',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/Domadicoof/Domadicoof/main/Xzibits/Meme%20Sea%20Script'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Shiny Hub : Ehh??',
                    Description = "Just don't try this please",
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/ZaqueHub/ShinyHub-MMSea/main/MEME%20SEA%20PROTECT.txt'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Elgato Hub : Has Key',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/TranVanBao1411/ElgatoHub/main/Loader.lua'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Yuto Hub : Has Key',
                    Description = '',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/Binintrozza/yutv2e/main/Yutohub'))()
                    end,
                })
            end
        end)
        spawn(function()
            if _G.BGSI == true then
                u23.ScriptHub:AddSection('\u{fffd}\u{fffd} Bubble Gum Simulator Infinity')
                u23.ScriptHub:AddButton({
                    Title = '#1 - Idiot Hub \u{2503} Keyless ',
                    Description = 'Has everything you looking for without key',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/IdiotHub/Scripts/refs/heads/main/BGSI/main.lua'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Noodle Hub \u{2503} Keyless',
                    Description = 'Great one for the Keyless Highly recommended',
                    Callback = function()
                        loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/ccdad1ca682e93c37c06f5d84e65fecb.lua'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = '#1 - Strelizia \u{2503} Has Key',
                    Description = 'This is the best script! 2-Linkvertise or 2-Work.ink Key System',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/0vma/Strelizia/refs/heads/main/Loader.lua', true))()
                    end,
                })
                u23.ScriptHub:AddSection('More Scripts')
                u23.ScriptHub:AddButton({
                    Title = 'Vertex \u{2503} Keyless',
                    Description = 'Working pretty great has basic feature you need',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/de-ishi/scripts/refs/heads/main/Aze_Loader'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Sigma Hub \u{2503} Keyless',
                    Description = 'basic feature but alot are broken',
                    Callback = function()
                        loadstring(game:HttpGet('https://pastebin.com/raw/Jg9SwU8B', true))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Ronix Hub \u{2503} Keyless',
                    Description = 'Has basic feature *NOT RECOMMEND FOR MOBILE* ',
                    Callback = function()
                        loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/c0db4ce76d9ee8a944f4fef9891421a0.lua'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Azed \u{2503} Has Key',
                    Description = 'Lot of function are broken / 2 Linkvertise Key System',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/de-ishi/scripts/refs/heads/main/Aze_Loader'))()
                    end,
                })
            end
        end)
        spawn(function()
            if _G.GAG == true then
                u23.ScriptHub:AddSection('\u{fffd}\u{fffd} Grow a Garden!')
                u23.ScriptHub:AddButton({
                    Title = '#1 - No-Lag \u{2503} Keyless ',
                    Description = 'Auto Plant/Buy/Sell/Collect without key',
                    Callback = function()
                        loadstring(game:HttpGetAsync('https://raw.githubusercontent.com/NoLag-id/No-Lag-HUB/refs/heads/main/Loader/LoaderV1.lua'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = '#1 - Lunor Hub \u{2503} Has Key ',
                    Description = 'Worth it for key system, Auto Plant/Buy/Sell/Collect',
                    Callback = function()
                        loadstring(game:HttpGet('https://lunor.dev/loader'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Speed Hub \u{2503} Keyless when it on weekend ',
                    Description = 'Simple and have everything you need!',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/AhmadV99/Speed-Hub-X/main/Speed%20Hub%20X.lua', true))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Kiciahook Hub \u{2503} Keyless ',
                    Description = "Just simple function, Can't do much",
                    Callback = function()
                        loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/b7d180acad508c48c140afe43d01ea0c.lua'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'Tora_IsMe \u{2503} Keyless ',
                    Description = "Outdated, just simple auto collect n' sell",
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/gumanba/Scripts/main/GrowaGarden'))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = "ameicaa's sript \u{2503} Keyless",
                    Description = 'Great one for the Keyless NOT RECOMMEND FOR MOBILE',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/ameicaa1/Grow-a-Garden/main/Grow_A_Garden.lua'))()
                    end,
                })
                u23.ScriptHub:AddSection('More Scripts')
                u23.ScriptHub:AddButton({
                    Title = '#1 - BeboMods \u{2503} Has Key',
                    Description = 'Great script but 3 Lootlink Key System',
                    Callback = function()
                        loadstring(game:HttpGet('loadstring(game:HttpGet("https://raw.githubusercontent.com/Bebo-Mods/BeboScripts/refs/heads/main/GrowAGarden.lua"))()', true))()
                    end,
                })
                u23.ScriptHub:AddButton({
                    Title = 'TBao Hub \u{2503} Keyless',
                    Description = 'has basic feature u need',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/tbao143/game/refs/heads/main/TbaoHubGrowGarden'))()
                    end,
                })
            end
        end)
        spawn(function()
            if _G.DR == true then
                u23.ScriptHub:AddSection('\u{fffd}\u{fffd} Dead Rails')
                u23.ScriptHub:AddButton({
                    Title = '#1 - Nat Hub \u{2503} Keyless',
                    Description = 'THE BEST Auto Bond Farm ever exsited',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/ArdyBotzz/NatHub/refs/heads/master/NatHub.lua'))()
                    end,
                })
            end
        end)
        spawn(function()
            if _G.NightsForest == true then
                u23.ScriptHub:AddSection('\u{fffd}\u{fffd} 99 Nights in the Forest')
                u23.ScriptHub:AddButton({
                    Title = '#1 - Voidware | Keyless',
                    Description = 'Best script for 99 Nights in the Forest',
                    Callback = function()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/VapeVoidware/VW-Add/main/loader.lua', true))()
                    end,
                })
            end
        end)

        if game.PlaceId == 8737899170 or (game.PlaceId == 15502339080 or (game.PlaceId == 15588442388 or game.PlaceId == 16498369169)) then
            _G.PetSimulator99 = true
        elseif game.PlaceId == 2753915549 or (game.PlaceId == 4442272183 or game.PlaceId == 7449423635) then
            _G.BloxFruits = true
        elseif game.PlaceId == 13775256536 or (game.PlaceId == 14082129854 or (game.PlaceId == 14264219661 or game.PlaceId == 14682939953)) then
            _G.ToiletTowerDefense = true
        elseif game.PlaceId ~= 16510724413 then
            if game.PlaceId ~= 15532962292 then
                if game.PlaceId == 142823291 or (game.PlaceId == 335132309 or (game.PlaceId == 636649648 or game.PlaceId == 5928494131)) then
                    _G.MurderMystery2 = true
                elseif game.PlaceId == 10449761463 or game.PlaceId == 12360882630 then
                    _G.TheStrongestBattlegrounds = true
                elseif game.PlaceId == 16389395869 or game.PlaceId == 16389398622 then
                    _G.adustytrip = true
                elseif game.PlaceId ~= 920587237 then
                    if game.PlaceId ~= 4924922222 then
                        if game.PlaceId ~= 4520749081 then
                            if game.PlaceId == 17017769292 or game.PlaceId == 17018663967 then
                                _G.AnimeDefenders = true
                            elseif game.PlaceId == 15579077077 or (game.PlaceId == 17579225831 or (game.PlaceId == 1537690962 or game.PlaceId == 17579226768)) then
                                _G.BeeSwarmSim = true
                            elseif game.PlaceId == 10260193230 or game.PlaceId == 11487720177 then
                                _G.MemeSea = true
                            elseif game.PlaceId == 16146832113 or game.PlaceId == 16277809958 then
                                _G.AGuard = true
                            elseif game.PlaceId ~= 85896571713843 then
                                if game.PlaceId ~= 126884695634066 then
                                    if game.PlaceId == 116495829188952 or game.PlaceId == 70876832253163 then
                                        _G.DR = true
                                    elseif game.PlaceId ~= 79546208627805 then
                                        if game.PlaceId == 76558904092080 or game.PlaceId == 129009554587176 then
                                            _G.TheForge = true
                                        else
                                            _G.PetSimulator99 = true
                                            _G.BloxFruits = true
                                            _G.ToiletTowerDefense = true
                                            _G.PetCatchers = true
                                            _G.SolsRNG = true
                                            _G.MurderMystery2 = true
                                            _G.TheStronagestBattlegrounds = true
                                            _G.adustytrip = true
                                            _G.AdoptMe = true
                                            _G.Brookhaven = true
                                            _G.KingLegacy = true
                                            _G.AnimeDefenders = true
                                            _G.BeeSwarmSim = true
                                            _G.BGSI = true
                                            _G.MemeSea = true
                                            _G.AGuard = true
                                            _G.GAG = true
                                            _G.DR = true
                                            _G.NightsForest = true
                                            _G.TheForge = true
                                        end
                                    else
                                        _G.NightsForest = true
                                    end
                                else
                                    _G.GAG = true
                                end
                            else
                                _G.BGSI = true
                            end
                        else
                            _G.KingLegacy = true
                        end
                    else
                        _G.Brookhaven = true
                    end
                else
                    _G.AdoptMe = true
                end
            else
                _G.SolsRNG = true
            end
        else
            _G.PetCatchers = true
        end

        v17:SetLibrary(u16)
        v18:SetLibrary(u16)
        v17:IgnoreThemeSettings()
        v17:SetIgnoreIndexes({})
        v18:SetFolder('Survive')
        v17:SetFolder('Survive/specific-game')
        v18:BuildInterfaceSection(u23.Settings)
        v22:SelectTab(1)

        local v254 = u16

        u16.Notify(v254, {
            Title = 'Survive has been loaded.',
            Content = 'Thank for choosing our script, Enjoy exploiting :)',
            Duration = 5,
        })
        v17:LoadAutoloadConfig()

        local _ScreenGui = Instance.new('ScreenGui')
        local _ImageButton = Instance.new('ImageButton')

        _ScreenGui.Name = 'SurviveHidder'
        _ScreenGui.Parent = game.CoreGui.SurviveWindows
        _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        _ImageButton.Parent = _ScreenGui
        _ImageButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _ImageButton.BackgroundTransparency = 1
        _ImageButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _ImageButton.BorderSizePixel = 0
        _ImageButton.Position = UDim2.new(0.0601662882, 0, 0.187928393, -1)
        _ImageButton.Size = UDim2.new(0, 60, 0, 60)
        _ImageButton.Image = 'http://www.roblox.com/asset/?id=17065620934'

        local function v257()
            Instance.new('LocalScript', _ImageButton).Parent.MouseButton1Click:Connect(function()
                game:GetService('VirtualInputManager'):SendKeyEvent(true, Enum.KeyCode.LeftControl, false, game)
            end)
        end

        coroutine.wrap(v257)()

        local function v271()
            local _LocalScript = Instance.new('LocalScript', _ImageButton)
            local _UserInputService2 = game:GetService('UserInputService')
            local _Parent = _LocalScript.Parent
            local u261 = nil
            local u262 = nil
            local u263 = nil
            local u264 = nil

            local function u267(p265)
                local v266 = p265.Position - u263

                _Parent.Position = UDim2.new(u264.X.Scale, u264.X.Offset + v266.X, u264.Y.Scale, u264.Y.Offset + v266.Y)
            end

            _Parent.InputBegan:Connect(function(p268)
                if p268.UserInputType == Enum.UserInputType.MouseButton1 or p268.UserInputType == Enum.UserInputType.Touch then
                    u261 = true
                    u263 = p268.Position
                    u264 = _Parent.Position

                    p268.Changed:Connect(function()
                        if p268.UserInputState == Enum.UserInputState.End then
                            u261 = false
                        end
                    end)
                end
            end)
            _Parent.InputChanged:Connect(function(p269)
                if p269.UserInputType == Enum.UserInputType.MouseMovement or p269.UserInputType == Enum.UserInputType.Touch then
                    u262 = p269
                end
            end)
            _UserInputService2.InputChanged:Connect(function(p270)
                if p270 == u262 and u261 then
                    u267(p270)
                end
            end)
        end

        coroutine.wrap(v271)()
    end
end

local _ScreenGui2 = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _TextLabel = Instance.new('TextLabel')
local _TextLabel2 = Instance.new('TextLabel')
local _TextBox = Instance.new('TextBox')
local _TextButton = Instance.new('TextButton')
local _UICorner = Instance.new('UICorner')
local _TextLabel3 = Instance.new('TextLabel')
local _TextButton2 = Instance.new('TextButton')
local _UICorner2 = Instance.new('UICorner')
local _Frame2 = Instance.new('Frame')
local _TextLabel4 = Instance.new('TextLabel')

Instance.new('UIGradient')

local _UICorner3 = Instance.new('UICorner')
local _TextButton3 = Instance.new('TextButton')
local _TextButton4 = Instance.new('TextButton')
local _UICorner4 = Instance.new('UICorner')
local _UIAspectRatioConstraint = Instance.new('UIAspectRatioConstraint')

_ScreenGui2.Name = 'SurviveHub_KeyUI'
_ScreenGui2.Parent = game.CoreGui
_ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_Frame.Parent = _ScreenGui2
_Frame.BackgroundColor3 = Color3.fromRGB(21, 21, 21)
_Frame.BorderColor3 = Color3.fromRGB(82, 166, 239)
_Frame.BorderSizePixel = 0
_Frame.Position = UDim2.new(0.284073653, 0, 0.224073653, 0)
_Frame.Size = UDim2.new(0, 452, 0, 270)
_TextLabel.Name = 'SurvHead'
_TextLabel.Parent = _Frame
_TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.BackgroundTransparency = 1
_TextLabel.BorderColor3 = Color3.fromRGB(222, 222, 222)
_TextLabel.BorderSizePixel = 1
_TextLabel.Position = UDim2.new(0.0442477874, 0, 0.05185185, 0)
_TextLabel.Size = UDim2.new(0, 151, 0, 20)
_TextLabel.Font = Enum.Font.GothamMedium
_TextLabel.Text = 'Survive Hub - Whitelist'
_TextLabel.TextColor3 = Color3.fromRGB(171, 171, 171)
_TextLabel.TextScaled = false
_TextLabel.TextSize = 17
_TextLabel.TextWrapped = false
_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel2.Name = 'Desc'
_TextLabel2.Parent = _Frame
_TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel2.BorderSizePixel = 0
_TextLabel2.Position = UDim2.new(0.0442477874, 0, 0.125925928, 0)
_TextLabel2.Size = UDim2.new(0, 411, 0, 34)
_TextLabel2.Font = Enum.Font.GothamBold
_TextLabel2.Text = "Complete the Key System to obtain the key and you'll be able to use this scripts."
_TextLabel2.TextColor3 = Color3.fromRGB(238, 238, 238)
_TextLabel2.TextScaled = true
_TextLabel2.TextSize = 15
_TextLabel2.TextWrapped = true
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
_TextBox.Name = 'KeyBox'
_TextBox.Parent = _Frame
_TextBox.BackgroundColor3 = Color3.fromRGB(21, 21, 21)
_TextBox.BorderColor3 = Color3.fromRGB(54, 54, 54)
_TextBox.Position = UDim2.new(0.0752212405, 0, 0.292592585, 0)
_TextBox.Size = UDim2.new(0, 384, 0, 35)
_TextBox.Font = Enum.Font.GothamBold
_TextBox.Text = ''
_TextBox.TextColor3 = Color3.fromRGB(223, 223, 223)
_TextBox.TextSize = 14
_TextBox.TextWrapped = true
_TextButton.Name = 'CopyKey'
_TextButton.Parent = _Frame
_TextButton.BackgroundColor3 = Color3.new(0.039216, 0.039216, 0.039216)
_TextButton.BorderColor3 = Color3.fromRGB(82, 166, 239)
_TextButton.BorderSizePixel = 2
_TextButton.Position = UDim2.new(0.0752212405, 0, 0.462962955, 0)
_TextButton.Size = UDim2.new(0, 185, 0, 42)
_TextButton.Font = Enum.Font.GothamBold
_TextButton.Text = 'Get Key'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextSize = 16
_UICorner.CornerRadius = UDim.new(0, 4)
_UICorner.Parent = _TextButton
_TextLabel3.Name = 'TiredOfKey'
_TextLabel3.Parent = _Frame
_TextLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel3.BorderSizePixel = 0
_TextLabel3.Position = UDim2.new(0.279734523, 0, 0.618518531, 0)
_TextLabel3.Size = UDim2.new(0, 172, 0, 24)
_TextLabel3.Font = Enum.Font.GothamBold
_TextLabel3.Text = 'Join our Community Server'
_TextLabel3.TextColor3 = Color3.fromRGB(171, 171, 171)
_TextLabel3.TextScaled = true
_TextLabel3.TextSize = 16
_TextLabel3.TextWrapped = false
_TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
_TextButton2.Name = 'BuyPrem'
_TextButton2.Parent = _Frame
_TextButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.BorderColor3 = Color3.fromRGB(82, 166, 239)
_TextButton2.BorderSizePixel = 2
_TextButton2.Position = UDim2.new(0.265486717, 0, 0.714814842, 0)
_TextButton2.Size = UDim2.new(0, 212, 0, 38)
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.Text = 'Join Discord!'
_TextButton2.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.TextSize = 16
_UICorner2.CornerRadius = UDim.new(0, 4)
_UICorner2.Parent = _TextButton2
_Frame2.Parent = _Frame
_Frame2.BackgroundColor3 = Color3.fromRGB(75, 75, 75)
_Frame2.BackgroundTransparency = 1
_Frame2.BorderColor3 = Color3.fromRGB(27, 42, 53)
_Frame2.BorderSizePixel = 0
_Frame2.Position = UDim2.new(0.474891514, 0, 0.454652518, 0)
_Frame2.Size = UDim2.new(0, 423, 0, 100)
_TextLabel4.Name = 'RBText'
_TextLabel4.Parent = _Frame2
_TextLabel4.AnchorPoint = Vector2.new(0.5, 0.5)
_TextLabel4.BackgroundColor3 = Color3.fromRGB(75, 75, 75)
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.BorderColor3 = Color3.fromRGB(27, 42, 53)
_TextLabel4.Position = UDim2.new(0.025087487, 0, 1.27371919, 0)
_TextLabel4.Size = UDim2.new(0.504666686, 0, 0.382561654, 0)
_TextLabel4.Font = Enum.Font.GothamBold
_TextLabel4.Text = 'Giveaway + Report Bug!'
_TextLabel4.TextColor3 = Color3.new(0.878431, 0.878431, 0.878431)
_TextLabel4.TextScaled = true
_TextLabel4.TextSize = 14
_TextLabel4.TextWrapped = true
_UICorner3.CornerRadius = UDim.new(0.0199999991, 0)
_UICorner3.Parent = _Frame
_TextButton3.Name = 'CloseBT'
_TextButton3.Parent = _Frame
_TextButton3.BackgroundColor3 = Color3.fromRGB(21, 21, 21)
_TextButton3.BorderColor3 = Color3.fromRGB(82, 166, 239)
_TextButton3.BorderSizePixel = 0
_TextButton3.Position = UDim2.new(0.938053071, 0, 0.025925925, 0)
_TextButton3.Size = UDim2.new(0, 20, 0, 20)
_TextButton3.Font = Enum.Font.FredokaOne
_TextButton3.Text = 'X'
_TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton3.TextScaled = true
_TextButton3.TextSize = 14
_TextButton3.TextWrapped = true
_TextButton4.Name = 'CheckKey'
_TextButton4.Parent = _Frame
_TextButton4.BackgroundColor3 = Color3.new(0.039216, 0.039216, 0.039216)
_TextButton4.BorderColor3 = Color3.fromRGB(82, 166, 239)
_TextButton4.BorderSizePixel = 2
_TextButton4.Position = UDim2.new(0.515486717, 0, 0.462962955, 0)
_TextButton4.Size = UDim2.new(0, 185, 0, 42)
_TextButton4.Font = Enum.Font.GothamBold
_TextButton4.Text = 'Check Key'
_TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton4.TextSize = 16
_UICorner4.CornerRadius = UDim.new(0, 4)
_UICorner4.Parent = _TextButton4
_UIAspectRatioConstraint.Parent = _ScreenGui2
_UIAspectRatioConstraint.AspectRatio = 1.05

local function v290()
    local _LocalScript2 = Instance.new('LocalScript', _TextButton)

    _LocalScript2.Parent.MouseButton1Click:Connect(function()
        setclipboard('https://rbscripts.net/a/survivehub_getkey')
        u7.New('[+] Key Link has been Copid to clipboard.', 5)

        local _ = _LocalScript2.Parent.Parent.KeyBox.Text
    end)
end

coroutine.wrap(v290)()

local function v291()
    Instance.new('LocalScript', _TextButton2).Parent.MouseButton1Click:Connect(function()
        setclipboard('https://discord.rbscripts.net/')
        u7.New('[+] Invite Link has been Copid to clipboard.', 5)
    end)
end

coroutine.wrap(v291)()

local function v295()
    local _LocalScript3 = Instance.new('LocalScript', _TextButton3)
    local _Parent2 = _LocalScript3.Parent
    local _Frame3 = _LocalScript3.Parent.Parent.Parent.Frame

    _Parent2.MouseButton1Click:Connect(function()
        u7.New('[+] User closed the UI.', 5)
        game:GetService('TweenService'):Create(_Frame3, TweenInfo.new(0.45, Enum.EasingStyle.Linear), {
            Position = UDim2.new(0.5, 0, -1.5, 0),
        }):Play()
        task.wait(0.45)
        game.CoreGui.SurviveHub_KeyUI:Destroy()
        game.CoreGui.SurviveHub_Notify:Destroy()
    end)
end

coroutine.wrap(v295)()

local function v298()
    local _LocalScript4 = Instance.new('LocalScript', _TextButton4)

    _LocalScript4.Parent.MouseButton1Click:Connect(function()
        u7.New('[+] Checking is the key valid.', 5)

        local _Text = _LocalScript4.Parent.Parent.KeyBox.Text

        Vald(_Text)
    end)
end

coroutine.wrap(v298)()

local function v312()
    local _LocalScript5 = Instance.new('LocalScript', _Frame)
    local _UserInputService3 = game:GetService('UserInputService')
    local _Frame4 = _LocalScript5.Parent.Parent.Frame
    local u302 = false
    local u303 = nil
    local u304 = nil
    local u305 = nil

    local function u308(p306)
        if u302 then
            local v307 = p306.Position - u304

            _Frame4.Position = UDim2.new(u305.X.Scale, u305.X.Offset + v307.X, u305.Y.Scale, u305.Y.Offset + v307.Y)
        end
    end

    _Frame4.InputBegan:Connect(function(p309)
        if p309.UserInputType == Enum.UserInputType.MouseButton1 or p309.UserInputType == Enum.UserInputType.Touch then
            u302 = true
            u304 = p309.Position
            u305 = _Frame4.Position

            p309.Changed:Connect(function()
                if p309.UserInputState == Enum.UserInputState.End then
                    u302 = false
                end
            end)
        end
    end)
    _Frame4.InputChanged:Connect(function(p310)
        if p310.UserInputType == Enum.UserInputType.MouseMovement or p310.UserInputType == Enum.UserInputType.Touch then
            u303 = p310
        end
    end)
    _UserInputService3.InputChanged:Connect(function(p311)
        if p311 == u303 then
            u308(p311)
        end
    end)
end

coroutine.wrap(v312)()

if isfile('SurviveHub_Key.txt') then
    u7.New('[+] Checking Saved Key.', 2)

    local _SurviveHub_Keytxt = readfile('SurviveHub_Key.txt')

    Vald(_SurviveHub_Keytxt)
end
