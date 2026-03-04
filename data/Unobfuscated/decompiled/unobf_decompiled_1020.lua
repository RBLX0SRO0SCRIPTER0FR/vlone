
local u1 = false
local u2 = '1c2c2'
local u3 = 'Unknown'
local u4 = 'not_loaded'

local function u9(p5, p6, p7)
    local v8 = ''

    for _ = 0, p5 do
        v8 = v8 .. string.char(math.random(p6, p7))
    end

    return v8
end
local function u10()
    return syn and (syn.request and (is_redirection_enabled and not (is_sirhurt_closure or (pebc_execute or WrapGlobal)))) and (not jit and 'fake_Synapse X') or (PLATFORM_ANDROID and (UPDATED_FLUXUS and (Fluxus_LOADED and (fluxus and (fluxus.request and 'Fluxus Android')))) or (fluxus and (fluxus.request and (fluxus.queue_on_teleport and 'fake_Fluxus Windows')) or printuiconsole and (import and (getfpscap and (runautoexec and 'fake_Script-Ware')))) or (secure_load and 'fake_Sentinel' or is_sirhurt_closure and 'fake_SirHurt V4' or (pebc_execute and 'fake_ProtoSmasher' or KRNL_LOADED and 'fake_Krnl')) or (WrapGlobal and 'fake_based on WRD-API' or isvm and 'fake_Proxo' or (shadow_env and 'fake_Shadow' or jit and 'fake_based on EasyExploits') or ((getreg or function()
        return {}
    end)().CalamariLuaEnv and 'fake_Calamari' or (unit and 'fake_Unit' or identifyexecutor()))))
end

local v265, v266 = pcall(function(p11)
    if SAKTKIA51 == nil or not SAKTKIA51.EXECUTED then
        if p11[1] ~= nil and (type(p11[1]) == 'string' and string.len(p11[1]) <= 128) then
            u3 = p11[1]
        end

        local v12 = tick()
        local u13 = 0
        local _HttpService = game:GetService('HttpService')

        local function u16(p15)
            return coroutine.wrap(p15)()
        end

        local u17 = nil

        (function()
            if isfolder then
                if isfolder('SAKTKIA51script') then
                    delfolder('SAKTKIA51script')
                elseif isfolder('SAKTKIA51_v1a0a1') then
                    delfolder('SAKTKIA51_v1a0a1')
                elseif isfolder('SAKTKIA51_v1a0a2') then
                    delfolder('SAKTKIA51_v1a0a2')
                elseif isfolder('SAKTKIA51_files') then
                    if isfolder('SAKTKIA51_files/IreXion') then
                        if not isfile('SAKTKIA51_files/IreXion/' .. u2 .. '.lua') then
                            writefile('SAKTKIA51_files/IreXion/' .. u2 .. '.lua', '--[[SAKTKIA v' .. u2 .. ' update\nby HtB1526 with Freebob_ux228]]')
                        end
                    else
                        makefolder('SAKTKIA51_files/IreXion')
                    end
                else
                    makefolder('SAKTKIA51_files')
                end
            else
                game.StarterGui:SetCore('ChatMakeSystemMessage', {
                    Text = 'YOUR EXECUTOR SHOULD SUPPORT isfolder() TO RUN THIS SCRIPT',
                    Color = Color3.fromRGB(255, 0, 0),
                    TextSize = 30,
                })
                script:Destroy()
            end
        end)()

        local function u29(p18, p19, p20)
            local v21 = ''
            local v22 = ''
            local v23 = 'SAKTKIA51_files/IreXion/.log'

            if p18 == 0 then
                v21 = '[CORE] '
            elseif p18 == 1 then
                v21 = '[UI] '
            elseif p18 == 2 then
                v21 = '[CONFIG.json] '
            elseif p18 == 99999 then
                local _t = os.date('!*t', os.time())
                local v25 = tostring

                if not isfile(v23) then
                    writefile(v23, '[CORE] First run: ' .. v25(_t.day) .. '.' .. v25(_t.month) .. '.' .. v25(_t.year) .. '\n')
                end

                appendfile(v23, string.rep('_', 128) .. '\n')

                return ''
            end
            if p20 == nil then
                u13 = u13 + 1
                v22 = '[0x' .. tostring(u13) .. '] '
            end
            if not isfile(v23) then
                writefile(v23, '')
            end

            local _t2 = os.date('!*t', os.time())
            local v27 = tostring
            local v28 = v27(_t2.day) .. '.' .. v27(_t2.month) .. '.' .. v27(_t2.year) .. ' ' .. v27(_t2.hour) .. ':' .. v27(_t2.min) .. ':' .. v27(_t2.sec) .. ' => '

            appendfile(v23, v28 .. v21 .. v22 .. p19 .. '\n')
        end

        u29(99999)
        u29(0, 'Running global config ...')

        local u30 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Freebobux228rblx/Freebobux228_scripts/main/SAKTKIA51/version.lua'))()
        local _Domain = u30.Domain

        local function u38(p32)
            local v33, v34, v35 = pairs(p32:split(''))
            local v36 = ''

            while true do
                local v37

                v35, v37 = v33(v34, v35)

                if v35 == nil then
                    break
                end
                if tonumber(v37) ~= nil then
                    v36 = v36 .. v37
                end
            end

            return tonumber(v36)
        end
        local function u45(p39, p40, p41)
            local function v44(p42, p43)
                u29(0, p42)

                if rconsoleprint then
                    rconsoleprint(p42 .. (p43 and '\n' or ''))
                elseif p42:sub(1, 2) ~= '@@' then
                    print(p42)
                end
            end

            v44('Catched exception: "' .. p39 .. '"', not p40)

            if rconsoleprint then
                v44('@@LIGHT_CYAN@@', false)
            end
            if p40 then
                wait(0.01)
                v44('Exception not handled | Trace: ' .. p41)
                wait(0.01)
                LocalPlayer:Kick('\n' .. p41)
            else
                wait(0.001)
                v44('Ignoring...')
            end
        end

        function _setclipboard(p46)
            local v47 = not setclipboard and (not (toclipboard or set_clipboard) and (not (Clipboard and Clipboard.set) and syn))

            if v47 then
                v47 = syn.write_clipboard
            end
            if v47 then
                v47(p46)
            else
                u45('M:setclipboard', false, '')
            end
        end

        u16(function()
            u29(0, 'Checking version ...')

            if u30.IS_SAKTKIA51_PATCHED then
                game.StarterGui:SetCore('ChatMakeSystemMessage', {
                    Text = 'SAKTKIA WAS UPDATED | USE SCRIPT AT UR OWN RISK',
                    Color = Color3.fromRGB(255, 0, 0),
                    TextSize = 20,
                })
            end
            if (getscripthash or function(_)
                return u30.ach
            end)(game.Players.LocalPlayer.PlayerScripts.GameAnalyticsClient) ~= u30.ach then
                u29(0, 'Anti-Exploit script signature was changed! Saved in global cfg=' .. u30.ach .. ' / new: ' .. getscripthash(game.Players.LocalPlayer.PlayerScripts.GameAnalyticsClient), false)
            end
            if u2 == u30.LatestVersion or (u38(u30.LatestVersion) <= u38(u2) or u1) then
                game.StarterGui:SetCore('ChatMakeSystemMessage', {
                    Text = 'Latest Version!',
                    Color = Color3.fromRGB(0, 255, 0),
                    TextSize = 25,
                })
            else
                game.StarterGui:SetCore('ChatMakeSystemMessage', {
                    Text = 'OUTDATED! GET NEW VERSION AT ' .. u30.SCRIPT_LINK .. '\nAlso check your clipboard!',
                    Color = Color3.fromRGB(255, 0, 0),
                    TextSize = 25,
                })
                _setclipboard(u30.SCRIPT_LINK)
            end
        end)

        local _Folder = Instance.new('Folder', game.CoreGui)

        local function v52(p49, p50)
            local v51 = Instance.new(p49, _Folder)

            v51.Name = u9(math.random(16, 32), 65, 122)
            v51.Text = p50

            return v51
        end

        if not game:IsLoaded() then
            local _Message = v52('Message', 'SAKTKIA51 Waiting for game load')

            u29(0, 'Waiting for the game load ...', false)
            game.Loaded:Wait()
            _Message:Destroy()
        end

        u29(0, 'Initilizating Library, LocalPlayer, HttpService ...')

        local v54 = _Folder

        _Folder.Destroy(v54)

        _Folder = nil

        if not isfile('SAKTKIA51_files/IreXion/Lib.lua') then
            writefile('SAKTKIA51_files/IreXion/Lib.lua', '--[[\nIreXion UI\nThe best UI Library that is!\nScripter of lib: RegularVynixu\n[!]: Dear SAKTKIA51 user, dont delete this file! It a UI Library]]\n' .. game:HttpGet('https://raw.githubusercontent.com/diyar2137237243/irexion-backup/main/someshit'):split('\n')[21])
        end

        local _CoreGui = game.CoreGui
        local _LocalPlayer = game.Players.LocalPlayer
        local u58 = (function()
            local v57 = loadstring(readfile('SAKTKIA51_files/IreXion/Lib.lua'))

            if type(v57) ~= 'function' then
                v57 = loadstring(game:HttpGet('https://raw.githubusercontent.com/diyar2137237243/irexion-backup/main/someshit'))
            end

            return v57()
        end)()
        local _Folder2 = Instance.new('Folder', _CoreGui)
        local _BoolValue = Instance.new('BoolValue', _CoreGui)

        if u10() ~= 'Solara' then
            local function u70(p61)
                if getconnections then
                    local v62, v63, v64 = pairs(p61)

                    while true do
                        local v65

                        v64, v65 = v62(v63, v64)

                        if v64 == nil then
                            break
                        end

                        local v66, v67, v68 = pairs(getconnections(v65))

                        while true do
                            local u69

                            v68, u69 = v66(v67, v68)

                            if v68 == nil then
                                break
                            end

                            pcall(function()
                                u69:Disable()
                            end)
                        end
                    end
                end
            end
            local function v78(p71, p72)
                local v73, v74, v75 = pairs(p71:GetDescendants())
                local v76 = 'NOT_FOUND'

                while true do
                    local v77

                    v75, v77 = v73(v74, v75)

                    if v75 == nil then
                        break
                    end
                    if v77.Name == p72 then
                        v76 = v77
                    end
                end

                return v76
            end

            u29(0, 'Creating emulator of LocalDescendant and GameAnalyticsError ...', false)

            local u79 = {}
            local u80 = v78(game.ReplicatedStorage, 'LocalDescendant')
            local u81 = v78(game.ReplicatedStorage, 'GameAnalyticsError')
            local _RemoteEvents = game.ReplicatedStorage['Remote Events']
            local _ReplicatedStorage = game.ReplicatedStorage

            if u80 == 'NOT_FOUND' then
                u29(0, '! FAILED TO FIND LocalDescendant !', false)
            else
                table.insert(u79, u80.AncestryChanged)

                _RemoteEvents = u80.Parent
            end
            if u81 == 'NOT_FOUND' then
                u29(0, '! FAILED TO FIND GameAnalyticsError !', false)
            else
                table.insert(u79, u81.AncestryChanged)

                _ReplicatedStorage = u81.Parent
            end

            pcall(function()
                u70(u79)
            end)
            wait(1e-7)
            pcall(function()
                if getconnections then
                    if u80 ~= 'NOT_FOUND' then
                        u80:Destroy()
                    end
                    if u81 ~= 'NOT_FOUND' then
                        u81:Destroy()
                    end
                end
            end)

            local function u88(p84, p85)
                local _RemoteEvent = Instance.new('RemoteEvent')
                local _RemoteEvent2 = Instance.new('RemoteEvent')

                _RemoteEvent.Name = 'LocalDescendant'
                _RemoteEvent.Parent = p84
                _RemoteEvent2.Name = 'GameAnalyticsError'
                _RemoteEvent2.Parent = p85
            end

            pcall(function()
                if getconnections then
                    local v89 = {
                        'AncestryChanged',
                        'ChildAdded',
                        'ChildRemoved',
                        'DescendantAdded',
                        'DescendantRemoving',
                    }
                    local v90, v91, v92 = pairs(v89)

                    while true do
                        local v93

                        v92, v93 = v90(v91, v92)

                        if v92 == nil then
                            break
                        end

                        local v94, v95, v96 = pairs(getconnections(game.ReplicatedStorage['Remote Events'][v93]))

                        while true do
                            local u97

                            v96, u97 = v94(v95, v96)

                            if v96 == nil then
                                break
                            end

                            pcall(function()
                                u97:Disable()
                            end)
                        end
                    end

                    u29(0, 'Running emulator of LocalDescendant and GameAnalyticsError ...', false)
                    u88(_RemoteEvents, _ReplicatedStorage or game.ReplicatedStorage)
                    wait(1e-6)

                    local v98, v99, v100 = pairs(v89)

                    while true do
                        local v101

                        v100, v101 = v98(v99, v100)

                        if v100 == nil then
                            break
                        end

                        local v102, v103, v104 = pairs(getconnections(game.ReplicatedStorage['Remote Events'][v101]))

                        while true do
                            local u105

                            v104, u105 = v102(v103, v104)

                            if v104 == nil then
                                break
                            end

                            pcall(function()
                                u105:Enable()
                            end)
                        end
                    end
                elseif hookmetamethod then
                    local u106 = nil

                    u106 = hookmetamethod(game, '__namecall', newcclosure(function(p107, ...)
                        if p107 ~= _LocalPlayer or (getnamecallmethod() ~= 'Kick' or checkcaller()) then
                            return u106(p107, ...)
                        else
                            return nil
                        end
                    end))

                    if u80 ~= 'NOT_FOUND' then
                        u80:Destroy()
                    end
                    if u81 ~= 'NOT_FOUND' then
                        u81:Destroy()
                    end

                    u88(_RemoteEvents, _ReplicatedStorage or game.ReplicatedStorage)
                else
                    if string.lower(script:GetFullName()) == 'localscript' then
                        script.Name = u9(math.random(0, 32), 65, 122)
                    end

                    game.StarterGui:SetCore('ChatMakeSystemMessage', {
                        Text = 'YOUR EXECUTOR DOESNT SUPPORT getconnections() and hookmetamethod(), AND SCRIPT CANNOT TO CREATE A FAKE LocalDescendant, USE SCRIPT AT YOUR OWN RISK!!!',
                        Color = Color3.fromRGB(255, 0, 0),
                        TextSize = 20,
                    })
                end
            end)
        end

        local u108 = u9(math.random(32, 64), 65, 122)

        _Folder2.Name = u9(math.random(16, 32), 65, 122)

        u29(0, 'Checking identifyexecutor ...')

        if type(identifyexecutor) ~= 'function' then
            u45('M:identifyexecutor', true, 'Exploit not supported! | Missing: identifyexecutor()')
        end

        u29(0, 'EXPLOIT = ' .. u10(), false)
        u29(0, 'Checking requirements ...')

        local u109 = not queue_on_teleport and (not (syn and syn.queue_on_teleport) and fluxus)

        if u109 then
            u109 = fluxus.queue_on_teleport
        end
        if u10() ~= 'based on WRD-API' then
            if u10() ~= 'Proxo' then
                if not hookfunction then
                    u45('M:hookfunction', false, '')
                end
                if type(rconsoleprint) ~= 'function' then
                    u45('M:rconsoleprint', false, '')
                end
                if rconsoleprint then
                    local v110 = 'SAKTKIA51 - #1 Free script for "Survive and kill the killers in Area51 !!!"'

                    rconsolename(v110)
                    rconsoleinfo(v110)
                    rconsoleinfo('Official telegram channel: t.me/saktkia51s !! Best roblox scripts: t.me/arceusxscripts')
                    rconsoleinfo('this bot bypasses key-system in Fluxus, Delta, Vega X, and more! t.me/ArxBypass_bot')
                    rconsoleinfo('Rafanchik = Gay ass skid monkey')
                end

                u29(0, 'Setting "Already running" ...')

                getgenv().SAKTKIA51 = {
                    EXECUTED = true,
                    IE1C = false,
                    EI2C = false,
                }

                u29(0, 'Checking PlaceId ...')

                if table.find({
                    155382109,
                    2092166489,
                    5740483929,
                    3182083477,
                    2092167559,
                    1076129670,
                    2675280735,
                    6054929905,
                    3508248007,
                    10886353373,
                    4678052190,
                }, game.PlaceId) or u1 then
                    local u111 = {
                        UI = {
                            FPS = 120,
                            Keep = true,
                            AutoSaveSec = 60,
                        },
                        boxes = {
                            Speed = 16,
                            Jump = 48,
                            FOV = 70,
                        },
                        toggles = {
                            RemoveFog = false,
                            TailsPopup = false,
                            InkPopup = false,
                            RemoveSlendermanPopup = false,
                            InfAmmo = false,
                            NerfKillers = false,
                            PaPMenu = false,
                            EquipallTools = false,
                            DisableLog = false,
                            ReturnOldSoundtrack = true,
                            KickIfModJoined = true,
                        },
                    }

                    if isfolder then
                        local v112 = nil

                        if isfolder('SAKTKIA51_v1b1b2') then
                            if isfile('SAKTKIA51_v1b1b2/config.json') then
                                v112 = readfile('SAKTKIA51_v1b1b2/config.json')
                            end

                            delfolder('SAKTKIA51_v1b1b2')
                        elseif isfolder('SAKTKIA51_v1b1b1') then
                            if isfile('SAKTKIA51_v1b1b1/config.json') then
                                v112 = readfile('SAKTKIA51_v1b1b1/config.json')
                            end

                            delfolder('SAKTKIA51_v1b1b1')
                        end
                        if isfolder('SAKTKIA51_v1b1b3') then
                            if isfile('SAKTKIA51_v1b1b3/config.json') then
                                v112 = readfile('SAKTKIA51_v1b1b3/config.json')
                            end

                            delfolder('SAKTKIA51_v1b1b3')
                        elseif isfolder('SAKTKIA51_v1b1b4') then
                            if isfile('SAKTKIA51_v1b1b4/config.json') then
                                v112 = readfile('SAKTKIA51_v1b1b4/config.json')
                            end

                            delfolder('SAKTKIA51_v1b1b4')
                        end
                        if isfile('SAKTKIA51_files/IreXion/config.json') then
                            u29(2, 'Reading cfg ...')

                            u17 = _HttpService:JSONDecode(readfile('SAKTKIA51_files/IreXion/config.json'))

                            if u17.toggles.DisableLog == nil then
                                u17.toggles.DisableLog = false
                            end
                            if u17.toggles.KickIfModJoined == nil then
                                u17.toggles.KickIfModJoined = true
                            end
                            if u17.toggles.ReturnOldSoundtrack == nil then
                                u17.toggles.ReturnOldSoundtrack = true
                            end
                            if u17.UI.AutoSaveSec == nil then
                                u17.UI.AutoSaveSec = 60
                            end
                            if u17.toggles.RemoveSlendermanPopup == nil then
                                u17.toggles.RemoveSlendermanPopup = false
                            end
                            if u17.toggles.InkPopup == nil then
                                u17.toggles.InkPopup = false
                            end
                            if u17.UI.SetNewTheme ~= nil then
                                u17.UI.SetNewTheme = nil
                            end

                            writefile('SAKTKIA51_files/IreXion/config.json', _HttpService:JSONEncode(u17))
                        else
                            u29(2, 'cfg not setted, setting ...')

                            if v112 then
                                u17 = _HttpService:JSONDecode(v112)
                            else
                                u17 = u111
                            end

                            u29(2, 'Writing cfg ...')
                            writefile('SAKTKIA51_files/IreXion/config.json', _HttpService:JSONEncode(u17))

                            u111 = u17
                        end
                    end

                    local function u117(p113, p114, p115)
                        local _CFrame = _LocalPlayer.Character.HumanoidRootPart.CFrame

                        _LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(p113, p114, p115)

                        wait(1e-8)

                        _LocalPlayer.Character.HumanoidRootPart.CFrame = _CFrame
                    end
                    local function u119()
                        local v118 = _HttpService

                        writefile('SAKTKIA51_files/IreXion/config.json', v118:JSONEncode(u111))
                    end

                    u29(0, 'Initilizating serverhop function ...')

                    local function u126()
                        local v120 = {}
                        local v121 = _HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/') .. game.PlaceId .. '/servers/Public?sortOrder=Asc&limit=100')

                        if v121 and v121.data then
                            local v122, v123, v124 = pairs(v121.data)

                            while true do
                                local v125

                                v124, v125 = v122(v123, v124)

                                if v124 == nil then
                                    break
                                end
                                if type(v125) == 'table' and (tonumber(v125.playing) and (tonumber(v125.maxPlayers) and (v125.playing < v125.maxPlayers and v125.id ~= game.JobId))) then
                                    table.insert(v120, 1, v125.id)
                                end
                            end
                        end
                        if #v120 <= 0 then
                            game.StarterGui:SetCore('ChatMakeSystemMessage', {
                                Text = "Couldn't find a server, retrying...",
                                Color = Color3.fromRGB(0, 255, 255),
                                TextSize = 25,
                            })
                            wait(1)
                            u126()
                        else
                            u119()
                            wait()
                            game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId, v120[math.random(1, #v120)], _LocalPlayer)
                        end
                    end

                    u29(0, 'Initilizating getgun function ...')
                    u29(1, 'Creating UI ...')

                    local v127 = {
                        u9(10, 65, 90),
                        u9(17, 97, 122),
                    }
                    local v128 = u58:AddGui({
                        Title = v127,
                        ThemeColor = Color3.fromRGB(0, 255, 255),
                        ToggleKey = Enum.KeyCode.M,
                    })
                    local u129 = u38
                    local u130 = u30
                    local v131 = u126
                    local v132 = u29
                    local u133 = u119

                    local function v135(p134)
                        u16(function()
                            firetouchinterest(_LocalPlayer.Character.Torso, workspace.Weapons[p134].Hitbox, 0)
                            wait(0.01)
                            firetouchinterest(_LocalPlayer.Character.Torso, workspace.Weapons[p134].Hitbox, 1)
                        end)
                    end

                    repeat
                        wait()
                    until _CoreGui[v127[1] .. ' ' .. v127[2] ]

                    wait()

                    _CoreGui[v127[1] .. ' ' .. v127[2] ].Name = u108

                    wait()

                    if _BoolValue.Value then
                        _CoreGui[u108].Enabled = false
                    end

                    local function u138(p136)
                        if setfpscap then
                            setfpscap(u111.UI.FPS)
                        end

                        getgenv().SAKTKIA51 = nil

                        if rconsoleclear then
                            rconsoleclear()
                        end

                        _CoreGui[u108]:Destroy()
                        _Folder2:Destroy()

                        if writefile then
                            local v137 = _HttpService

                            writefile('SAKTKIA51_files/IreXion/config.json', v137:JSONEncode(u111))
                        end
                        if not p136 then
                            script:Destroy()
                        end
                    end

                    v132(1, 'Setting new ui colors ...')

                    local v139 = _CoreGui[u108]

                    v139.TopBar.Title_Holder.Title1.TextColor3 = Color3.fromRGB(0, 255, 255)
                    v139.TopBar.Title_Holder.Title1.Text = 'SAKTKIA51 <'
                    v139.TopBar.Title_Holder.Title1.Size = UDim2.new(0, 145, 0, 14)
                    v139.TopBar.Title_Holder.Title1.Position = UDim2.new(0, 0, 0, 0)
                    v139.TopBar.Title_Holder.Title2.Text = '> By Freebob_ux228'
                    v139.TopBar.Title_Holder.Title2.TextColor3 = Color3.fromRGB(0, 255, 255)
                    v139.TopBar.Title_Holder.Title2.Size = UDim2.new(0, 145, 0, 14)
                    v139.TopBar.Title_Holder.Title2.Position = UDim2.new(0, 112, 0, 0)
                    v139.TopBar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                    v139.TopBar.Top_Filling.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                    v139.TopBar.Top_Line.BackgroundColor3 = Color3.fromRGB(0, 0, 255)
                    v139.TopBar.Main_Holder.Main_Rounding.BackgroundColor3 = Color3.fromRGB(0, 0, 255)
                    v139.TopBar.Main_Holder.Main.BackgroundColor3 = Color3.fromRGB(0, 0, 0)

                    v132(0, 'Checking for main menu ...')

                    if game.PlaceId ~= 155382109 then
                        v132(0, 'Initilizating setws,setjp,setfov ...')

                        local u140 = false

                        local function v146(p141)
                            if tonumber(p141) == nil then
                                return 0
                            end
                            if not u140 and u10() ~= 'Solara' then
                                if hookmetamethod then
                                    if not SPOOFER_LOADED then
                                        local u142 = nil

                                        u142 = hookmetamethod(game, '__index', newcclosure(function(...)
                                            if ({...})[2] ~= 'WalkSpeed' or checkcaller() then
                                                return u142(...)
                                            else
                                                return 16 + math.random(1, 4)
                                            end
                                        end))
                                        u140 = true
                                    end
                                else
                                    local v143 = getrawmetatable(game)
                                    local ___index = v143.__index

                                    setreadonly(v143, false)

                                    v143.__index = newcclosure(function(...)
                                        if ({...})[2] ~= 'WalkSpeed' or checkcaller() then
                                            return ___index(...)
                                        else
                                            return 16 + math.random(1, 4)
                                        end
                                    end)
                                    u140 = true
                                end
                            end
                            if p141 >= 25 then
                                u58:Notify('Setting speed >25 is extremly unlegit, and can be detected via Server-Side, u accepting risks of ban?', function(p145)
                                    if p145 then
                                        _LocalPlayer.Character.Humanoid.WalkSpeed = p141
                                        u111.boxes.Speed = p141
                                    end
                                end)
                            else
                                _LocalPlayer.Character.Humanoid.WalkSpeed = p141
                                u111.boxes.Speed = p141
                            end
                        end
                        local function v148(p147)
                            _LocalPlayer.Character.Humanoid.JumpPower = p147
                            u111.boxes.Jump = p147
                        end
                        local function v150(p149)
                            workspace.Camera.FieldOfView = p149
                            u111.boxes.FOV = p149
                        end

                        v132(1, 'Creating Tabs and Categories ...')

                        local _Settings = v128:AddTab('Game Settings'):AddCategory('Settings')
                        local _Settings2 = v128:AddTab('Gun Settings'):AddCategory('Settings')
                        local v153 = nil
                        local v154 = nil
                        local v155 = nil

                        if table.find({2092166489, 5740483929, 3182083477}, game.PlaceId) then
                            v153 = v128:AddTab('Classic modes'):AddCategory('Classic modes')
                        elseif game.PlaceId == 4678052190 then
                            v154 = v128:AddTab('Juggernaut mode'):AddCategory('')
                        end
                        if not table.find({
                            1076129670,
                            2675280735,
                            6054929905,
                            3508248007,
                            10886353373,
                            4678052190,
                        }, game.PlaceId) then
                            v155 = v128:AddTab('Teleport to badges'):AddCategory('Badges')
                        end

                        local _Getguns = v128:AddTab('Get guns')
                        local _Oldguns = _Getguns:AddCategory('Old guns')
                        local _Newguns = _Getguns:AddCategory('New guns')

                        if game.PlaceId == 4678052190 then
                            _Getguns:Hide()
                        end

                        local _PaP = v128:AddTab('PaP'):AddCategory('PaP')
                        local _Credits = v128:AddTab('Credits'):AddCategory('Credits')

                        if workspace.AREA51.Outside:FindFirstChild('ParkourQuest') then
                            local _Huh = v128:AddTab('Winter Event'):AddCategory('Huh?..')

                            _Huh:AddButton('Complete event', function()
                                local v162 = 60 + math.random(15, 60)

                                u58:Notify('You will be teleported in ' .. tostring(v162) .. ' seconds')

                                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(457, 513, 676)

                                task.wait(v162)

                                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(526, 575, 690)
                            end)
                            _Huh:AddButton('Remove Freeze Ray from soldiers', function()
                                local v163, v164, v165 = pairs(workspace.AREA51.Outside.ParkourQuest.Soldiers:GetChildren())

                                while true do
                                    local v166

                                    v165, v166 = v163(v164, v165)

                                    if v165 == nil then
                                        break
                                    end
                                    if v166:FindFirstChild('FreezeRay') then
                                        v166.FreezeRay:Destroy()
                                    end
                                end
                            end)
                        end

                        v132(1, 'Starting creating functions in "Game Settings" ...')
                        _Settings:AddBox('Jump', v148)
                        _Settings:AddBox('WalkSpeed', v146)
                        _Settings:AddBox('FOV', v150)
                        _Settings:AddButton('Rejoin', function()
                            game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId, game.JobId)
                        end)
                        _Settings:AddButton('ServerHop', v131)

                        local u167 = {
                            FS = game.Lighting.FogStart,
                            FE = game.Lighting.FogEnd,
                            B = game.Lighting.Brightness,
                            CT = game.Lighting.ClockTime,
                        }

                        _Settings:AddToggle('Remove Fog', u17.toggles.RemoveFog, function(p168)
                            if p168 then
                                game.Lighting.FogStart = math.huge
                                game.Lighting.FogEnd = math.huge
                                game.Lighting.Brightness = 2
                                game.Lighting.ClockTime = 12
                            else
                                game.Lighting.FogStart = u167.FS
                                game.Lighting.FogEnd = u167.FE
                                game.Lighting.Brightness = u167.B
                                game.Lighting.ClockTime = u167.CT
                            end

                            u111.toggles.RemoveFog = p168
                        end)
                        _Settings:AddButton("Remove Damager's", function()
                            local v169, v170, v171 = pairs(workspace.AREA51:GetDescendants())

                            while true do
                                local v172

                                v171, v172 = v169(v170, v171)

                                if v171 == nil then
                                    break
                                end
                                if v172.Name == 'TouchInterest' and (v172.Parent.Name == 'MapLimit' or (v172.Parent.Parent.Name == 'Liquide' or (v172.Parent.Parent.Name == 'Barbeles' or (v172.Parent.Parent.Name == 'Cactus' or (v172.Parent.Name == 'Kill' or (v172.Parent.Parent.Name == 'Polluted Water' or (v172.Parent.Parent.Name == 'Deadly' or (v172.Parent.Parent.Name == 'Spinner' or v172.Parent.Parent.Parent.Name == 'Spikes')))))))) then
                                    v172:Destroy()
                                end
                            end
                        end)
                        _Settings:AddToggle('Remove Tails Popup', u17.toggles.TailsPopup, function(p173)
                            _LocalPlayer.PlayerGui.TailsPopup.Enabled = not p173
                            u111.toggles.TailsPopup = p173
                        end)
                        _LocalPlayer.PlayerGui.ChildAdded:Connect(function(p174)
                            if string.lower(p174.Name) == 'ink' and u111.toggles.InkPopup or string.lower(p174.Name) == 'slender' and u111.toggles.RemoveSlendermanPopup then
                                p174.Enabled = false
                            end
                        end)
                        _Settings:AddToggle('Remove Ink Popup', u17.toggles.InkPopup, function(p175)
                            u111.toggles.InkPopup = p175
                        end)
                        _Settings:AddToggle('Remove Slenderman jumpscare', u17.toggles.RemoveSlendermanPopup, function(p176)
                            u111.toggles.RemoveSlendermanPopup = p176
                        end)
                        _Settings:AddButton('Remove damage from radioactive', function()
                            local v177, v178, v179 = pairs(workspace.AREA51.RadioactiveArea:GetChildren())

                            while true do
                                local v180

                                v179, v180 = v177(v178, v179)

                                if v179 == nil then
                                    break
                                end
                                if v180.Name == 'Entrance' then
                                    v180:Destroy()
                                end
                            end
                        end)
                        _Settings:AddButton('Infinite energy drink', function()
                            local u181 = nil

                            if pcall(function()
                                if pcall(function()
                                    return _LocalPlayer.Character.Energy
                                end) then
                                    u181 = _LocalPlayer.Character.Energy
                                else
                                    u181 = _LocalPlayer.Backpack.Energy
                                end
                            end) then
                                u181.Ammo.Changed:Connect(function()
                                    u181.Ammo.Value = 4
                                end)
                            else
                                u58:Notify('Failed to get instance of the Energy drink, maybe you dont have gamepass')
                            end
                        end)
                        v132(1, 'Starting creating functions in "Guns Settings" ...')
                        _Settings2:AddToggle('Infinite ammo (Legit)', u17.toggles.InfAmmo, function(p182)
                            if p182 and getgc then
                                _LocalPlayer.Character.Humanoid:UnequipTools()

                                local v183, v184, v185 = pairs(getgc(true))

                                while true do
                                    local v186

                                    v185, v186 = v183(v184, v185)

                                    if v185 == nil then
                                        break
                                    end
                                    if type(v186) == 'table' and rawget(v186, 'ammo') then
                                        v186.ammo = math.huge
                                        v186.stored_ammo = v186.max_stored
                                    end
                                end
                            else
                                if not getgc then
                                    u58:Notify("Your exploit doesn't support getgc()! u cannot use infinite ammo.")
                                end

                                local _CFrame2 = workspace.AREA51.PlantRoom['Box of Shells'].Box.CFrame

                                workspace.AREA51.PlantRoom['Box of Shells'].Box.CFrame = _LocalPlayer.Character.HumanoidRootPart.CFrame
                                workspace.AREA51.PlantRoom['Box of Shells'].Box.CanCollide = false

                                wait(1e-21)

                                workspace.AREA51.PlantRoom['Box of Shells'].Box.CFrame = _CFrame2
                                workspace.AREA51.PlantRoom['Box of Shells'].Box.CanCollide = true
                            end

                            u111.toggles.InfAmmo = p182
                        end)

                        if hookfunction then
                            _Settings2:AddButton('Infinite ammo (not legit, to disable: rejoin)', function()
                                local u188 = nil
                                local _ = hookfunction(require(game:GetService('ReplicatedStorage').Weapon).fire, function(p189, p190)
                                    p189.ammo = math.huge
                                    p189.stored_ammo = math.huge
                                    p189.max_ammo = math.huge
                                    p189.max_stored = math.huge

                                    return u188(p189, p190)
                                end)
                            end)
                        else
                            _Settings2:AddLabel('You cannot use "not legit inf ammo"')
                            _Settings2:AddLabel('Bc ur executor not support hookfunction')
                        end

                        _Settings2:AddToggle('Equip all Tools', u17.toggles.EquipallTools, function(p191)
                            if p191 then
                                local v192, v193, v194 = pairs(_LocalPlayer.Backpack:GetChildren())

                                while true do
                                    local v195

                                    v194, v195 = v192(v193, v194)

                                    if v194 == nil then
                                        break
                                    end
                                    if v195:IsA('Tool') then
                                        v195.Parent = _LocalPlayer.Character
                                    end

                                    wait(0.01)
                                end
                            else
                                _LocalPlayer.Character.Humanoid:UnequipTools()
                            end

                            u111.toggles.EquipallTools = p191
                        end)

                        if table.find({2092166489, 5740483929, 3182083477}, game.PlaceId) then
                            v132(1, 'Starting creating functions in "Classic modes" ...')
                            v153:AddButton('Get Ammo', function()
                                if getgc then
                                    local v196, v197, v198 = pairs(getgc(true))

                                    while true do
                                        local v199

                                        v198, v199 = v196(v197, v198)

                                        if v198 == nil then
                                            break
                                        end
                                        if type(v199) == 'table' and rawget(v199, 'ammo') then
                                            v199.stored_ammo = v199.max_stored
                                            v199.ammo = v199.max_ammo
                                        end
                                    end
                                else
                                    local _CFrame3 = workspace.AREA51.PlantRoom['Box of Shells'].Box.CFrame

                                    workspace.AREA51.PlantRoom['Box of Shells'].Box.CFrame = _LocalPlayer.Character.HumanoidRootPart.CFrame
                                    workspace.AREA51.PlantRoom['Box of Shells'].Box.CanCollide = false

                                    wait(1e-21)

                                    workspace.AREA51.PlantRoom['Box of Shells'].Box.CFrame = _CFrame3
                                    workspace.AREA51.PlantRoom['Box of Shells'].Box.CanCollide = true
                                end
                            end)
                            v153:AddToggle('Nerf Killers', u17.toggles.NerfKillers, function(p201)
                                u111.toggles.NerfKillers = p201

                                if p201 then
                                    local u202 = true

                                    u16(function()
                                        local v203, v204, v205 = pairs(workspace.Killers:GetDescendants())

                                        if v206:IsA('TouchTransmitter') or v206:IsA('Tool') then
                                            v206:Destroy()
                                        end

                                        local v206

                                        v205, v206 = v203(v204, v205)

                                        if v205 ~= nil then
                                        else
                                        end

                                        wait(0.01)

                                        if not u202 then
                                            return
                                        end
                                    end)
                                end
                            end)
                        end
                        if game.PlaceId == 4678052190 then
                            v132(1, 'Starting creating functions in "Juggernaut mode" ...')

                            local v207, v208, v209 = pairs(workspace.Weapons:GetChildren())
                            local u210 = {}

                            while true do
                                local v211

                                v209, v211 = v207(v208, v209)

                                if v209 == nil then
                                    break
                                end

                                table.insert(u210, v211.Name)
                            end

                            local _Guns = v154:AddDropdown('Guns', u210, function(p212)
                                local _CFrame4 = _LocalPlayer.Character.HumanoidRootPart.CFrame

                                _LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.Weapons[p212].Hitbox.CFrame

                                wait(1e-21)

                                _LocalPlayer.Character.HumanoidRootPart.CFrame = _CFrame4
                            end)

                            local function u224()
                                local v215, v216, v217 = pairs(u210)

                                while true do
                                    local v218

                                    v217, v218 = v215(v216, v217)

                                    if v217 == nil then
                                        break
                                    end

                                    _Guns:RemoveItem(v218)
                                end

                                u210 = {}

                                local v219, v220, v221 = pairs(workspace.Weapons:GetChildren())

                                while true do
                                    local v222

                                    v221, v222 = v219(v220, v221)

                                    if v221 == nil then
                                        break
                                    end

                                    local _Name = v222.Name

                                    table.insert(u210, _Name)
                                    _Guns:AddItem(_Name)
                                end
                            end

                            game.ReplicatedStorage.Playing.Changed:Connect(function(p225)
                                if p225 then
                                    u16(function()
                                        u58:Notify('received game start, waiting 5 secs to update guns')
                                        task.wait(5)
                                        u224()
                                    end)
                                else
                                    local v226, v227, v228 = pairs(u210)

                                    while true do
                                        local v229

                                        v228, v229 = v226(v227, v228)

                                        if v228 == nil then
                                            break
                                        end

                                        _Guns:RemoveItem(v229)
                                    end

                                    u210 = {}
                                end
                            end)

                            if game.ReplicatedStorage.Playing.Value then
                                u224()
                            end

                            v154:AddButton('Update available guns', u224)
                            v154:AddLabel('if dropdown with guns has not changed')
                            v154:AddLabel('after the start of the round, press "Update available guns"')
                            v132(1, 'Creating function: "Who is juggernaut" ...')
                            v154:AddButton('Who is juggernaut?', function()
                                local v230, v231, v232 = pairs(_LocalPlayer.Parent:GetChildren())

                                while true do
                                    local v233

                                    v232, v233 = v230(v231, v232)

                                    if v232 == nil then
                                        break
                                    end
                                    if v233.Character.Name ~= v233.Name then
                                        u58:Notify(v233.Name .. '(Display Name: ' .. v233.DisplayName .. ') is a juggernaut (' .. v233.Character.Name .. ')')

                                        break
                                    end
                                end
                            end)
                        end
                        if not table.find({
                            1076129670,
                            2675280735,
                            6054929905,
                            3508248007,
                            10886353373,
                            4678052190,
                        }, game.PlaceId) then
                            v132(1, 'Starting creating functions in "Badges" ...')
                            v155:AddButton('Get All Badges', function()
                                local v234, v235, v236 = pairs(workspace.AREA51:GetDescendants())

                                while true do
                                    local v237

                                    v236, v237 = v234(v235, v236)

                                    if v236 == nil then
                                        break
                                    end
                                    if v237.Name == 'Badge Giver' then
                                        firetouchinterest(_LocalPlayer.Character.Torso, v237.Parent, 0)
                                        wait()
                                        firetouchinterest(_LocalPlayer.Character.Torso, v237.Parent, 1)
                                    end
                                end

                                u117(179.90618896484, 269.89102172852, 98.307098388672)
                                wait(0.01)
                                u117(33.283180236816, 314.14108276367, 204.16526794434)
                            end)
                            v155:AddButton('Atomic bomb', function()
                                u117(160.51556396484, 346.42596435547, 554.3388671875)
                            end)
                            v155:AddButton('The ultimate secret', function()
                                u117(237.35568237305, 336.67205810547, 472.03335571289)
                            end)
                            v155:AddButton('Helpful killers', function()
                                u117(129.26658630371, 327.72839355469, 373.76513671875)
                            end)
                            v155:AddButton('The way out', function()
                                u117(261.52389526367, 357.80004882813, 570.84118652344)
                            end)
                            v155:AddButton('Execution room', function()
                                u117(33.283180236816, 314.14108276367, 204.16526794434)
                            end)
                            v155:AddButton('Cleaner two', function()
                                u117(179.90618896484, 269.89102172852, 98.307098388672)
                            end)
                        end

                        v132(1, 'Starting creating functions in "Get Guns" ...')
                        _Oldguns:AddDropdown('Old guns', {
                            'M14',
                            'M16A2/M203',
                            'MP5k',
                            'RayGun',
                            'SVD',
                        }, v135)
                        _Newguns:AddDropdown('New guns', {
                            'AK-47',
                            'AWP',
                            'G36C',
                            'Desert Eagle',
                            'M4A1',
                            'M1014',
                            'AN-94',
                            'P90',
                            'DB Shotgun',
                            'Colt Anaconda',
                            'Flamethrower',
                        }, v135)
                        v132(1, 'Starting creating function in "PAP" ...')
                        _PaP:AddToggle('PaP Menu', u17.toggles.PaPMenu, function(p238)
                            firetouchinterest(_LocalPlayer.Character.Torso, workspace.PACKAPUNCH.GUI, p238 and 0 or 1)

                            u111.toggles.PaPMenu = p238
                        end)
                        v132(1, 'Starting creating functions and labels in "Credits" ...')
                        _Credits:AddDualLabel({
                            'UI',
                            'RegularVynixu',
                        })
                        _Credits:AddDualLabel({
                            'Scripter',
                            'Freebob_ux228',
                        })
                        _Credits:AddDualLabel({
                            'Scripter #2',
                            'HtB1526',
                        })
                        _Credits:AddLabel('Version: v' .. u2)
                        _Credits:AddLabel('Global Version: v' .. u130.LatestVersion)
                        _Credits:AddButton('Check for updates', function()
                            if u2 == u130.LatestVersion or u129(u130.LatestVersion) <= u129(u2) then
                                u58:Notify('You using latest version!')
                            else
                                u58:Notify('Update Detected! Do you want to update script?', function(p239)
                                    if p239 then
                                        u58:Notify('Updating script...')

                                        getgenv().SAKTKIA51 = nil

                                        loadstring(game:HttpGet('https://raw.githubusercontent.com/Freebobux228rblx/Freebobux228_scripts/main/SAKTKIA51/SAKTKIA51.lua'))()
                                        u138(1)
                                        u58:Notify('Script updated!')
                                        script:Destroy()
                                    else
                                        u58:Notify('Update canceled')
                                    end
                                end)
                            end
                        end)
                        _Credits:AddToggle('Run script after Teleport', u17.UI.Keep, function(p240)
                            u111.UI.Keep = p240
                        end)
                        _Credits:AddToggle('Disable log from game', u17.toggles.DisableLog, function(p241)
                            u111.toggles.DisableLog = p241
                        end)

                        if hookfunction then
                            v132(0, 'Initilizating "Disable log from game" ...')

                            local u242 = nil

                            u242 = hookfunction(getrenv().print, newcclosure(function(...)
                                local v243 = ({...})[1]

                                if v243 == 'Tool added' or v243 == 'Weld added' then
                                    if u111.toggles.DisableLog and not checkcaller() then
                                        return nil
                                    else
                                        return u242(...)
                                    end
                                else
                                    return u242(...)
                                end
                            end))
                        end

                        _Credits:AddLabel('(Disables annoying prints with "Tool/Weld added")')
                        _Credits:AddLabel('Your executor is "' .. u10() .. '"')
                        _Credits:AddBox('Set auto cfg save', function(p244)
                            local v245 = p244 == '0' and '1' or p244

                            u111.UI.AutoSaveSec = tonumber(v245) or 60

                            u58:Notify('Auto CFG Save setted to: ' .. tostring(u111.UI.AutoSaveSec) .. ' secs')
                        end)
                        _Credits:AddToggle('Kick on moderator joined', u17.toggles.KickIfModJoined, function(p246)
                            u111.toggles.KickIfModJoined = p246
                        end)
                        _Credits:AddBox('Set FPS', function(p247)
                            if p247 == '0' then
                                p247 = 10240 * math.random(1, 4)
                            end

                            setfpscap(p247)

                            u111.UI.FPS = p247
                        end)
                        _Credits:AddLabel('OFFICIAL TELEGRAM CHANNEL: @saktkia51s')
                        _Credits:AddButton('Copy link', function()
                            u58:Notify('Paste link in ur browser')
                            _setclipboard('https://t.me/saktkia51s')
                        end)
                        _Credits:AddButton('Close GUI', u138)
                        v132(0, 'Firing setws,setjp,setfov ...')
                        v146(u17.boxes.Speed)
                        v148(u17.boxes.Jump)
                        v150(u17.boxes.FOV)

                        if setfpscap then
                            v132(0, 'Setting fps from config.json ...')
                            setfpscap(u17.UI.FPS)
                        end

                        v132(0, 'Setting queue_on_teleport ...')
                        _LocalPlayer.OnTeleport:Connect(function(p248)
                            if p248 == Enum.TeleportState.Started then
                                u133()

                                if u17.UI.Keep and (getgenv().SAKTKIA51 ~= nil and (SAKTKIA51.EXECUTED and u109)) then
                                    u109("loadstring(game:HttpGet'https://raw.githubusercontent.com/Freebobux228rblx/Freebobux228_scripts/main/SAKTKIA51/SAKTKIA51.lua')('" .. u3 .. "')")
                                end
                            end
                        end)
                        v132(0, 'Running auto save function ...')
                        u16(function()
                            local function u250(p249)
                                while wait(p249) do
                                    if getgenv().SAKTKIA51 ~= nil and SAKTKIA51.EXECUTED then
                                        u133()

                                        if p249 ~= u17.UI.AutoSaveSec then
                                            u250(u17.UI.AutoSaveSec)

                                            break
                                        end
                                    end
                                end
                            end

                            game.Close:Connect(u133)
                            u250(u17.UI.AutoSaveSec)
                        end)
                        v132(0, 'Running Anti Mod ...')
                        u16(function()
                            local function v259()
                                if SAKTKIA51 ~= nil and SAKTKIA51.EXECUTED then
                                    local v251, v252, v253 = pairs(_LocalPlayer.Parent:GetChildren())

                                    while true do
                                        local v254

                                        v253, v254 = v251(v252, v253)

                                        if v253 == nil then
                                            break
                                        end

                                        local v255, v256, v257 = pairs({53738651, 310707518})

                                        while true do
                                            local v258

                                            v257, v258 = v255(v256, v257)

                                            if v257 == nil then
                                                break
                                            end
                                            if v254.UserId == v258 and u111.toggles.KickIfModJoined then
                                                _LocalPlayer:Kick('Moderator joined, serverhopping...')
                                                shop()
                                            end
                                        end
                                    end
                                end
                            end

                            v259()
                            _LocalPlayer.Parent.PlayerAdded:Connect(v259)
                        end)
                        v132(0, 'Finalising loading ...')

                        u111 = u17

                        u58:Notify('Thanks you for using my script <3.')
                        v132(0, 'Loaded in: ' .. tostring(math.floor((tick() - v12) * 1000)) .. ' ms', false)

                        if string.lower(_Domain) ~= 'no' then
                            game:HttpGet('https://' .. _Domain .. '/report-stats.php?StatsMode=saktkia51&identifyexecutor=' .. tostring(u10()) .. '&saktkia51sver=' .. u2 .. '&gsf=' .. u3)
                        end
                    else
                        v132(0, 'Main menu, loading ...')

                        local _Settings3 = v128:AddTab('Game Settings'):AddCategory('Settings')

                        _Settings3:AddToggle('Return old soundtrack (nostalgic)', u17.toggles.ReturnOldSoundtrack, function(p261)
                            if p261 then
                                if getcustomasset or getsynasset then
                                    if not isfile('SAKTKIA51_files/old_soundtrack_mainmenu.ogg') then
                                        writefile('SAKTKIA51_files/old_soundtrack_mainmenu.ogg', game:HttpGet('https://static.wikia.nocookie.net/roblox-survive-and-kill-the-killers-in-area-51/images/8/87/Grisly_Reminder_-_Midnight_Syndicate.ogg'))
                                    end

                                    _LocalPlayer.PlayerGui.Topbar.Manager.Enabled = not p261

                                    local _Music = workspace.Music

                                    _Music.SoundId = (getcustomasset or getsynasset)('SAKTKIA51_files/old_soundtrack_mainmenu.ogg')
                                    _Music.Playing = p261
                                    _Music.Looped = p261
                                end
                            else
                                _LocalPlayer.PlayerGui.Topbar.Manager.Enabled = not p261
                                workspace.Music.Looped = not p261
                            end

                            u111.toggles.ReturnOldSoundtrack = T
                        end)
                        _Settings3:AddLabel('Your executor should support custom asseting')
                        v132(0, 'Running auto save function ...')
                        u16(function()
                            local function u264(p263)
                                while wait(p263) do
                                    if getgenv().SAKTKIA51 ~= nil and SAKTKIA51.EXECUTED then
                                        u133()

                                        if p263 ~= u17.UI.AutoSaveSec then
                                            u264(u17.UI.AutoSaveSec)

                                            break
                                        end
                                    end
                                end
                            end

                            game.Close:Connect(u133)
                            u264(u17.UI.AutoSaveSec)
                        end)
                        v132(0, 'Finalising loading ...')

                        u111 = u17

                        u58:Notify('Thanks you for using my script <3.')
                        _Settings3:AddButton('Close UI', u138)
                        v132(0, 'Loaded in: ' .. tostring(math.floor((tick() - v12) * 1000)) .. ' ms', false)
                    end
                else
                    u58:Notify('You runned script not from SAKTKIA51 (aka Area51)')

                    getgenv().SAKTKIA51 = nil

                    return
                end
            else
                v52('Hint', u9(1024, 65, 122))
                v52('Message', u9(1024, 65, 122))
                wait(0.1)
                _LocalPlayer:Kick('\n#Say-No-To-Proxo')
                wait(5)
                game:shutdown()

                return
            end
        else
            v52('Hint', u9(1024, 65, 122))
            v52('Message', u9(1024, 65, 122))
            wait(0.1)
            _LocalPlayer:Kick('\n#Say-No-To-WeAreDevsAPI')
            wait(5)
            game:shutdown()

            return
        end
    else
        game.StarterGui:SetCore('ChatMakeSystemMessage', {
            Text = 'Script is already running!',
            Color = Color3.fromRGB(255, 0, 0),
            TextSize = 30,
        })

        return
    end
end, {...})

if v266 ~= nil and not v265 then
    pcall(function(p267)
        if u4 == 'not_loaded' then
            u4 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Freebobux228rblx/Freebobux228_scripts/main/SAKTKIA51/version.lua'))().Domain
        end

        getgenv().SAKTKIA51 = nil

        if string.lower(u4) == 'no' then
            local v268 = 'SAKTKIA51_files/IreXion/crash-' .. u9(16, 65, 122) .. '.log'

            writefile(v268, 'SAKTKIA51 Errored!\n')

            repeat
                wait()
            until isfile(v268)

            wait()
            appendfile(v268, p267)
            appendfile(v268, '\nExploit: ' .. tostring(u10()) .. '\n')
            appendfile(v268, 'Debug info: PID_' .. tostring(game.PlaceId) .. '|PV_' .. tostring(game.PlaceVersion) .. '|SVER_' .. u2 .. '|gsf_' .. u3)

            local _Message2 = Instance.new('Message', game.CoreGui)

            _Message2.Name = u9(math.random(16, 32), 65, 122)
            _Message2.Text = 'SEND CRASH LOG (workspace/' .. v268 .. ') IN TELEGRAM: @saktkia51schat'

            task.wait(60)
            _Message2:Destroy()
        else
            game:HttpGet('https://' .. u4 .. '/report-stats.php?StatsMode=saktkia51&Error=' .. p267:split(':')[3] .. '&identifyexecutor=' .. tostring(u10()) .. '&saktkia51sver=' .. u2 .. '&saktkia51pver=' .. tostring(game.PlaceId) .. '_' .. tostring(game.PlaceVersion) .. '&gsf=' .. u3)
        end
    end, v266)
end
