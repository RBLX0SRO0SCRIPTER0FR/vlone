
if getgenv().UHLoaded then
    pcall(function()
        getgenv().UH:Destroy()
    end)
    pcall(function()
        game:GetService('CoreGui'):FindFirstChild('UltimateHubKeySystem'):Destroy()
    end)
    pcall(function()
        game:GetService('CoreGui'):FindFirstChild('Rayfield'):Destroy()
    end)

    local v1 = getgenv()
    local v2 = getgenv()

    getgenv().UHLoaded = nil
    v2.UHCore = nil
    v1.UH = nil

    task.wait(0.3)
end

getgenv().UHLoaded = true

local u3 = {
    WorkInkAPI = 'https://work.ink/_api/v2/token/isValid/',
    ValidationURL = 'https://work.ink/29pu/validation',
    GetKeyLink = 'https://work.ink/29pu/key-sistem-3',
    CU = 'https://raw.githubusercontent.com/trianaq765-cmd/lootlabs-keysystem-/refs/heads/main/Protected_2260249086296060.lua%20(1).txt',
    JSONBIN_API_KEY = '$2a$10$09hYhYz6HZuMRBTFlYiB6.zvDbFM36T2bRfzRasUuZtxMvk7rEnzW',
    JSONBIN_BIN_ID = '694287801a35bc08958002b4',
    SV = true,
    KF = 'UltimateHubKey.txt',
    UF = 'UltimateHubUser.txt',
    MA = 5,
    CT = 60,
    OneKeyOneUser = true,
}
local u4 = 0
local u5 = 0
local _HttpService = game:GetService('HttpService')
local _TweenService = game:GetService('TweenService')
local _Players = game:GetService('Players')
local _CoreGui = game:GetService('CoreGui')
local _StarterGui = game:GetService('StarterGui')
local _LocalPlayer = _Players.LocalPlayer

local function u14(p12, p13)
    if writefile then
        pcall(writefile, p12, p13)
    end
end
local function u18(p15)
    if isfile and readfile then
        local v16, v17 = pcall(function()
            if isfile(p15) then
                return readfile(p15)
            else
                return nil
            end
        end)

        if v16 then
            return v17
        end
    end

    return nil
end
local function u20(p19)
    if isfile and delfile then
        pcall(function()
            if isfile(p19) then
                delfile(p19)
            end
        end)
    end
end
local function u22(p21)
    if setclipboard then
        pcall(setclipboard, p21)
    end
end
local function u38()
    local v30 = {
        function()
            local v23 = gethwid

            if v23 then
                v23 = gethwid()
            end

            return v23
        end,
        function()
            local v24 = getexecutorhwid

            if v24 then
                v24 = getexecutorhwid()
            end

            return v24
        end,
        function()
            local v25 = syn and syn.cache_hwid

            if v25 then
                v25 = syn.cache_hwid()
            end

            return v25
        end,
        function()
            local v26 = fluxus and fluxus.get_hwid

            if v26 then
                v26 = fluxus.get_hwid()
            end

            return v26
        end,
        function()
            local v27 = get_hwid

            if v27 then
                v27 = get_hwid()
            end

            return v27
        end,
        function()
            local v28 = HWID

            if v28 then
                v28 = HWID()
            end

            return v28
        end,
        function()
            local v29 = getexecutorname

            if v29 then
                v29 = getexecutorname() .. '_' .. _LocalPlayer.UserId
            end

            return v29
        end,
    }
    local v31, v32, v33 = ipairs(v30)
    local v34 = nil

    while true do
        local v35

        v33, v35 = v31(v32, v33)

        if v33 == nil then
            break
        end

        local v36, v37 = pcall(v35)

        if v36 and (v37 and v37 ~= '') then
            v34 = tostring(v37)

            break
        end
    end

    if v34 then
        return v34 .. '_' .. _LocalPlayer.UserId
    else
        return 'NOHWID_' .. _LocalPlayer.UserId .. '_' .. _LocalPlayer.Name
    end
end
local function u39()
    return u3.JSONBIN_API_KEY ~= '' and (string.sub(u3.JSONBIN_API_KEY, 1, 4) == '$2a$' and (u3.JSONBIN_BIN_ID ~= '' and #u3.JSONBIN_BIN_ID >= 20))
end
local function u49(p40, p41, p42, p43)
    local u44 = not (syn and syn.request) and (not (request or http_request) and (not (fluxus and fluxus.request) and delta))

    if u44 then
        u44 = delta.request
    end
    if u44 then
        local v45, v46 = pcall(function()
            return u44({
                Url = p40,
                Method = p41 or 'GET',
                Headers = p42 or {},
                Body = p43,
            })
        end)

        if v45 and v46 then
            return v46
        end
    end
    if p41 == 'GET' or not p41 then
        local v47, v48 = pcall(function()
            return game:HttpGet(p40)
        end)

        if v47 then
            return {
                Body = v48,
                StatusCode = 200,
            }
        end
    end

    return nil
end
local function u53()
    if not u39() then
        return {}
    end

    local u50 = u49('https://api.jsonbin.io/v3/b/' .. u3.JSONBIN_BIN_ID .. '/latest', 'GET', {
        ['X-Master-Key'] = u3.JSONBIN_API_KEY,
    })

    if u50 and u50.Body then
        local v51, v52 = pcall(function()
            return _HttpService:JSONDecode(u50.Body)
        end)

        if v51 and v52 then
            return v52.record or v52
        end
    end

    return {}
end
local function u57(p54)
    if not u39() then
        return false
    end

    local v55 = _HttpService
    local v56 = u49('https://api.jsonbin.io/v3/b/' .. u3.JSONBIN_BIN_ID, 'PUT', {
        ['Content-Type'] = 'application/json',
        ['X-Master-Key'] = u3.JSONBIN_API_KEY,
    }, v55:JSONEncode(p54))

    if v56 then
        v56 = v56.StatusCode == 200
    end

    return v56
end
local function u61(p58, p59)
    if u39() then
        local v60 = u53()

        if v60[p58] then
            if v60[p58].user ~= p59 then
                return false, 'bound_other', v60[p58]
            else
                return true, 'verified', v60[p58]
            end
        else
            return true, 'new', nil
        end
    else
        return true, 'no_database', nil
    end
end
local function u65(p62, p63)
    if not u39() then
        return true
    end

    local v64 = u53()

    v64[p62] = {
        user = p63,
        userName = _LocalPlayer.Name,
        odId = _LocalPlayer.UserId,
        boundAt = os.time(),
        boundDate = os.date('%Y-%m-%d %H:%M:%S'),
    }

    return u57(v64)
end
local function u72(p66)
    if not p66 or p66 == '' then
        return false
    end

    local v67, v68, v69 = ipairs({
        'openurl',
        'OpenURL',
        'open_url',
        'browseurl',
        'BrowseURL',
        'browse_url',
    })

    while true do
        local v70

        v69, v70 = v67(v68, v69)

        if v69 == nil then
            break
        end

        local v71 = getgenv()[v70] or (getfenv()[v70] or _G[v70])

        if v71 and (type(v71) == 'function' and pcall(v71, p66)) then
            return true
        end
    end

    pcall(function()
        if syn and syn.open_browser then
            syn.open_browser(p66)
        end
    end)
    pcall(function()
        if fluxus and fluxus.open_browser then
            fluxus.open_browser(p66)
        end
    end)

    return false
end
local function u76(p73, p74, p75)
    pcall(function()
        _StarterGui:SetCore('SendNotification', {
            Title = p73 or 'Ultimate Hub',
            Text = p74 or '',
            Duration = p75 or 5,
        })
    end)
end

local u77 = {}

local function u90(p78)
    if not p78 or p78 == '' then
        return false, 'Please enter a key!'
    end

    local _ss = p78:gsub('^%s*(.-)%s*$', '%1')

    if #_ss < 5 then
        return false, 'Key too short!'
    end
    if u77[_ss] and os.time() - u77[_ss].time < 300 then
        return u77[_ss].valid, u77[_ss].msg
    end

    local v81, v82 = pcall(function()
        local v80 = _HttpService

        return _HttpService:JSONDecode(game:HttpGet(u3.ValidationURL .. '?token=' .. v80:UrlEncode(_ss)))
    end)
    local v83 = v81 and (v82 and (v82.valid == true or (v82.success == true or v82.status == 'valid'))) and true or false

    if not v83 then
        local v84, v85 = pcall(function()
            return _HttpService:JSONDecode(game:HttpGet(u3.WorkInkAPI .. _ss))
        end)

        v83 = v84 and (v85 and v85.valid == true) and true or v83
    end
    if not v83 then
        u77[_ss] = {
            valid = false,
            msg = 'Invalid key!',
            time = os.time(),
        }

        return false, 'Invalid key!'
    end
    if u3.OneKeyOneUser then
        local v86 = u38()
        local _, v87, v88 = u61(_ss, v86)

        if v87 == 'bound_other' then
            local v89 = not (v88 and v88.userName) and 'Unknown' or v88.userName

            u77[_ss] = {
                valid = false,
                msg = 'Key bound to: ' .. v89,
                time = os.time(),
            }

            return false, 'Key bound to: ' .. v89
        end
        if v87 == 'new' then
            u65(_ss, v86)

            u77[_ss] = {
                valid = true,
                msg = 'Key Registered!',
                time = os.time(),
            }

            return true, 'Key Valid! (Registered)'
        end
        if v87 == 'verified' then
            u77[_ss] = {
                valid = true,
                msg = 'Welcome back!',
                time = os.time(),
            }

            return true, 'Key Valid! (Welcome back)'
        end
    end

    u77[_ss] = {
        valid = true,
        msg = 'Key Valid!',
        time = os.time(),
    }

    return true, 'Key Valid!'
end
local function v140()
    local _UHCore = getgenv().UHCore

    if not _UHCore then
        pcall(function()
            loadstring(game:HttpGet(u3.CU))()
        end)
        task.wait(0.5)

        _UHCore = getgenv().UHCore

        if not _UHCore then
            return
        end
    end

    pcall(function()
        _CoreGui:FindFirstChild('UltimateHubKeySystem'):Destroy()
    end)
    task.wait(0.2)

    local _S = _UHCore.S
    local u93 = nil

    if pcall(function()
        u93 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
    end) and u93 then
        function u93.Notify() end

        local v94 = u93
        local v95 = u93.CreateWindow(v94, {
            Name = 'Ultimate Hub V9.2 | ToingDC',
            LoadingTitle = 'Ultimate Hub',
            LoadingSubtitle = 'by ToingDC',
            ConfigurationSaving = {Enabled = false},
            KeySystem = false,
        })

        getgenv().UH = v95

        local _ESP = v95:CreateTab('ESP', 4483362458)

        _ESP:CreateSection('Player ESP')
        _ESP:CreateToggle({
            Name = 'Killer ESP',
            CurrentValue = false,
            Callback = function(p97)
                if p97 then
                    _UHCore.StartKillerESP()
                else
                    _UHCore.StopKillerESP()
                end
            end,
        })
        _ESP:CreateToggle({
            Name = 'Survivor ESP',
            CurrentValue = false,
            Callback = function(p98)
                if p98 then
                    _UHCore.StartSurvivorESP()
                else
                    _UHCore.StopSurvivorESP()
                end
            end,
        })
        _ESP:CreateSection('Object ESP')
        _ESP:CreateToggle({
            Name = 'Generator ESP',
            CurrentValue = false,
            Callback = function(p99)
                if p99 then
                    _UHCore.StartGenESP()
                else
                    _UHCore.StopGenESP()
                end
            end,
        })
        _ESP:CreateToggle({
            Name = 'Pallet ESP',
            CurrentValue = false,
            Callback = function(p100)
                if p100 then
                    _UHCore.StartPalletESP()
                else
                    _UHCore.StopPalletESP()
                end
            end,
        })

        local _Survivor = v95:CreateTab('Survivor', 4483362458)

        _Survivor:CreateSection('Environment')
        _Survivor:CreateToggle({
            Name = 'No Fog',
            CurrentValue = false,
            Callback = function(p102)
                if p102 then
                    _UHCore.StartNoFog()
                else
                    _UHCore.StopNoFog()
                end
            end,
        })
        _Survivor:CreateToggle({
            Name = 'Fullbright',
            CurrentValue = false,
            Callback = function(p103)
                _UHCore.SetFullbright(p103)
            end,
        })
        _Survivor:CreateSection('Auto Scripts')
        _Survivor:CreateButton({
            Name = 'Load Auto Generator',
            Callback = function()
                _UHCore.LoadScript('https://raw.githubusercontent.com/trianaq765-cmd/VD/refs/heads/main/gene')
            end,
        })
        _Survivor:CreateButton({
            Name = 'Load Auto Heal',
            Callback = function()
                _UHCore.LoadScript('https://raw.githubusercontent.com/trianaq765-cmd/VD/refs/heads/main/auto%20heal')
            end,
        })
        _Survivor:CreateSection('Performance')
        _Survivor:CreateToggle({
            Name = 'Anti-Lag Mode',
            CurrentValue = false,
            Callback = function(p104)
                if p104 then
                    _UHCore.StartAntiLag()
                else
                    _UHCore.StopAntiLag()
                end
            end,
        })

        local _Killer = v95:CreateTab('Killer', 4483362458)

        _Killer:CreateSection('Auto Attack')
        _Killer:CreateToggle({
            Name = 'Enable Auto Attack',
            CurrentValue = false,
            Callback = function(p106)
                if p106 then
                    _UHCore.StartAutoAttack()
                else
                    _UHCore.StopAutoAttack()
                end
            end,
        })
        _Killer:CreateSlider({
            Name = 'Attack Distance',
            Range = {5, 30},
            Increment = 1,
            CurrentValue = 15,
            Callback = function(p107)
                _S.Kil.AD = p107
            end,
        })
        _Killer:CreateSection('Protection')
        _Killer:CreateToggle({
            Name = 'Anti-Blind',
            CurrentValue = false,
            Callback = function(p108)
                if p108 then
                    _UHCore.StartAntiBlind()
                else
                    _UHCore.StopAntiBlind()
                end
            end,
        })
        _Killer:CreateSection('Camera Mode')
        _Killer:CreateDropdown({
            Name = 'Camera View',
            Options = {
                'Default',
                'FirstPerson',
                'ThirdPerson',
            },
            CurrentOption = {
                'Default',
            },
            Callback = function(p109)
                if p109 and #p109 > 0 then
                    _UHCore.SetCameraMode(p109[1])
                end
            end,
        })

        local _Player = v95:CreateTab('Player', 4483362458)

        _Player:CreateSection('Speed Boost')

        local u111 = _Player:CreateLabel('Speed: ' .. _S.Plr.SP)

        _Player:CreateButton({
            Name = 'Speed -1',
            Callback = function()
                _S.Plr.SP = math.max(16, _S.Plr.SP - 1)

                u111:Set('Speed: ' .. _S.Plr.SP)

                if _S.Plr.SO then
                    _UHCore.ApplySpeed()
                end
            end,
        })
        _Player:CreateButton({
            Name = 'Speed +1',
            Callback = function()
                _S.Plr.SP = math.min(200, _S.Plr.SP + 1)

                u111:Set('Speed: ' .. _S.Plr.SP)

                if _S.Plr.SO then
                    _UHCore.ApplySpeed()
                end
            end,
        })
        _Player:CreateToggle({
            Name = 'Enable Speed',
            CurrentValue = false,
            Callback = function(p112)
                if p112 then
                    _UHCore.StartSpeed()
                else
                    _UHCore.StopSpeed()
                end
            end,
        })
        _Player:CreateSection('Teleport')

        local u113 = nil
        local u115 = _Player:CreateDropdown({
            Name = 'Select Player',
            Options = _UHCore.GetPlayerList(),
            Callback = function(p114)
                if p114 and #p114 > 0 then
                    u113 = p114[1]
                end
            end,
        })

        _Player:CreateButton({
            Name = 'Refresh List',
            Callback = function()
                u115:Set(_UHCore.GetPlayerList())
            end,
        })
        _Player:CreateButton({
            Name = 'Teleport',
            Callback = function()
                if u113 then
                    _UHCore.TeleportTo(u113)
                end
            end,
        })

        local _Aim = v95:CreateTab('Aim', 4483362458)

        _Aim:CreateSection('Target Settings')
        _Aim:CreateDropdown({
            Name = 'Target Role',
            Options = {
                'Everyone',
                'Survivor',
                'Killer',
            },
            CurrentOption = {
                'Everyone',
            },
            Callback = function(p117)
                if p117 and #p117 > 0 then
                    if p117[1] ~= 'Everyone' then
                        _S.Aim.M = p117[1]
                    else
                        _S.Aim.M = nil
                    end
                end
            end,
        })
        _Aim:CreateDropdown({
            Name = 'Target Part',
            Options = {
                'Head',
                'Body',
            },
            CurrentOption = {
                'Head',
            },
            Callback = function(p118)
                if p118 and #p118 > 0 then
                    _S.Aim.TP = p118[1]
                end
            end,
        })
        _Aim:CreateToggle({
            Name = 'Skip Knocked',
            CurrentValue = true,
            Callback = function(p119)
                _S.Aim.SK = p119
            end,
        })
        _Aim:CreateSection('Auto Aim')
        _Aim:CreateToggle({
            Name = 'Enable Auto Aim',
            CurrentValue = false,
            Callback = function(p120)
                if p120 then
                    _UHCore.StopAimbot()
                    _UHCore.StartAutoAim()
                else
                    _UHCore.StopAutoAim()
                end
            end,
        })
        _Aim:CreateSlider({
            Name = 'Auto Aim Distance',
            Range = {10, 150},
            Increment = 5,
            CurrentValue = 50,
            Callback = function(p121)
                _S.Aim.AAD = p121
            end,
        })
        _Aim:CreateSlider({
            Name = 'Auto Aim Smoothing',
            Range = {1, 10},
            Increment = 1,
            CurrentValue = 5,
            Callback = function(p122)
                _S.Aim.AAS = p122 / 10
            end,
        })
        _Aim:CreateSection('Aimbot')
        _Aim:CreateToggle({
            Name = 'Enable Aimbot',
            CurrentValue = false,
            Callback = function(p123)
                if p123 then
                    _UHCore.StopAutoAim()
                    _UHCore.StartAimbot()
                else
                    _UHCore.StopAimbot()
                end
            end,
        })
        _Aim:CreateSlider({
            Name = 'Aimbot Distance',
            Range = {10, 200},
            Increment = 5,
            CurrentValue = 50,
            Callback = function(p124)
                _S.Aim.ABD = p124
            end,
        })
        _Aim:CreateSlider({
            Name = 'Aimbot Smoothing',
            Range = {1, 10},
            Increment = 1,
            CurrentValue = 8,
            Callback = function(p125)
                _S.Aim.ABS = p125 / 10
            end,
        })
        _Aim:CreateSection('Silent Aim')
        _Aim:CreateToggle({
            Name = 'Enable Silent Aim',
            CurrentValue = false,
            Callback = function(p126)
                if p126 then
                    _UHCore.StartSilentAim()
                else
                    _UHCore.StopSilentAim()
                end
            end,
        })
        _Aim:CreateSlider({
            Name = 'Silent Aim Distance',
            Range = {5, 100},
            Increment = 5,
            CurrentValue = 30,
            Callback = function(p127)
                _S.Aim.SID = p127
            end,
        })
        _Aim:CreateSection('Crosshair')
        _Aim:CreateToggle({
            Name = 'Enable Crosshair',
            CurrentValue = false,
            Callback = function(p128)
                if p128 then
                    _UHCore.StartCrosshair()
                else
                    _UHCore.StopCrosshair()
                end
            end,
        })
        _Aim:CreateSlider({
            Name = 'Crosshair Size',
            Range = {5, 50},
            Increment = 1,
            CurrentValue = 15,
            Callback = function(p129)
                _S.Vis.CS = p129
            end,
        })
        _Aim:CreateSlider({
            Name = 'Crosshair Gap',
            Range = {2, 30},
            Increment = 1,
            CurrentValue = 8,
            Callback = function(p130)
                _S.Vis.CG = p130
            end,
        })

        local _Settings = v95:CreateTab('Settings', 4483362458)

        _Settings:CreateSection('ESP Colors')
        _Settings:CreateColorPicker({
            Name = 'Killer Color',
            Color = _S.Col.K,
            Callback = function(p132)
                _S.Col.K = p132

                _UHCore.RefreshESPColors()
            end,
        })
        _Settings:CreateColorPicker({
            Name = 'Survivor Color',
            Color = _S.Col.SV,
            Callback = function(p133)
                _S.Col.SV = p133

                _UHCore.RefreshESPColors()
            end,
        })
        _Settings:CreateColorPicker({
            Name = 'Pallet Color',
            Color = _S.Col.PL,
            Callback = function(p134)
                _S.Col.PL = p134

                _UHCore.RefreshESPColors()
            end,
        })
        _Settings:CreateSection('Generator Colors')
        _Settings:CreateColorPicker({
            Name = 'Gen 0-49%',
            Color = _S.Col.GL,
            Callback = function(p135)
                _S.Col.GL = p135
            end,
        })
        _Settings:CreateColorPicker({
            Name = 'Gen 50-99%',
            Color = _S.Col.GM,
            Callback = function(p136)
                _S.Col.GM = p136
            end,
        })
        _Settings:CreateColorPicker({
            Name = 'Gen 100%',
            Color = _S.Col.GH,
            Callback = function(p137)
                _S.Col.GH = p137
            end,
        })
        _Settings:CreateSection('Crosshair Colors')
        _Settings:CreateColorPicker({
            Name = 'Crosshair Normal',
            Color = _S.Col.CR,
            Callback = function(p138)
                _S.Col.CR = p138
            end,
        })
        _Settings:CreateColorPicker({
            Name = 'Crosshair Locked',
            Color = _S.Col.CL,
            Callback = function(p139)
                _S.Col.CL = p139
            end,
        })
        _Settings:CreateSection('Key System')
        _Settings:CreateButton({
            Name = 'Clear Saved Key',
            Callback = function()
                u20(u3.KF)
                u20(u3.UF)
                u76('Success', 'Key cleared!', 2)
            end,
        })
        _Settings:CreateParagraph({
            Title = 'Key Status',
            Content = u39() and '1 Key = 1 User: ACTIVE\nDatabase: JSONBin.io' or 'Standard Key System',
        })
        _Settings:CreateSection('Server')
        _Settings:CreateButton({
            Name = 'Rejoin Server',
            Callback = function()
                _UHCore.Rejoin()
            end,
        })
        _Settings:CreateSection('Controls')
        _Settings:CreateButton({
            Name = 'Refresh ESP Colors',
            Callback = function()
                _UHCore.RefreshESPColors()
            end,
        })
        _Settings:CreateButton({
            Name = 'Stop All Features',
            Callback = function()
                _UHCore.StopAll()
            end,
        })
        _Settings:CreateButton({
            Name = 'Destroy Hub',
            Callback = function()
                _UHCore.StopAll()
                u93:Destroy()

                getgenv().UH = nil
                getgenv().UHLoaded = nil
            end,
        })
        u76('Ultimate Hub', 'Loaded! Welcome ' .. _LocalPlayer.Name, 3)
    end
end

if (function()
    pcall(function()
        if getgenv().UH then
            getgenv().UH:Destroy()
        end
    end)
    pcall(function()
        local _UltimateHubKeySystem = _CoreGui:FindFirstChild('UltimateHubKeySystem')

        if _UltimateHubKeySystem then
            _UltimateHubKeySystem:Destroy()
        end
    end)

    getgenv().UH = nil

    task.wait(0.1)

    if u3.SV then
        local v142 = u18(u3.KF)
        local v143 = u18(u3.UF)
        local v144 = u38()

        if v142 and v142 ~= '' then
            if u3.OneKeyOneUser and (v143 and v143 ~= v144) then
                u20(u3.KF)
                u20(u3.UF)
                u76('Ultimate Hub', 'Key reset: Different device', 3)
            else
                u76('Ultimate Hub', 'Checking saved key...', 2)

                if u90(v142) then
                    u14(u3.UF, v144)
                    u76('Ultimate Hub', 'Key valid! Loading...', 2)

                    return true
                end

                u20(u3.KF)
                u20(u3.UF)
            end
        end
    end

    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Name = 'UltimateHubKeySystem'
    _ScreenGui.ResetOnSpawn = false
    _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    if not pcall(function()
        _ScreenGui.Parent = _CoreGui
    end) then
        pcall(function()
            _ScreenGui.Parent = _LocalPlayer:WaitForChild('PlayerGui')
        end)
    end

    local _Frame = Instance.new('Frame')

    _Frame.Size = UDim2.new(1, 0, 1, 0)
    _Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _Frame.BackgroundTransparency = 0.5
    _Frame.BorderSizePixel = 0
    _Frame.Parent = _ScreenGui

    local _Frame2 = Instance.new('Frame')

    _Frame2.Size = UDim2.new(0, 360, 0, 220)
    _Frame2.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    _Frame2.BorderSizePixel = 0
    _Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
    _Frame2.Position = UDim2.new(0.5, 0, 0.5, 0)
    _Frame2.Parent = _ScreenGui
    Instance.new('UICorner', _Frame2).CornerRadius = UDim.new(0, 12)

    local _UIStroke = Instance.new('UIStroke', _Frame2)

    _UIStroke.Color = Color3.fromRGB(100, 100, 255)
    _UIStroke.Thickness = 2

    local _Frame3 = Instance.new('Frame')

    _Frame3.Size = UDim2.new(1, 0, 0, 45)
    _Frame3.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
    _Frame3.BorderSizePixel = 0
    _Frame3.Parent = _Frame2
    Instance.new('UICorner', _Frame3).CornerRadius = UDim.new(0, 12)

    local _Frame4 = Instance.new('Frame')

    _Frame4.Size = UDim2.new(1, 0, 0, 15)
    _Frame4.Position = UDim2.new(0, 0, 1, -15)
    _Frame4.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
    _Frame4.BorderSizePixel = 0
    _Frame4.Parent = _Frame3

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Size = UDim2.new(1, -20, 0, 25)
    _TextLabel.Position = UDim2.new(0, 10, 0, 5)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Text = 'Ultimate Hub V9.2'
    _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.TextSize = 18
    _TextLabel.Font = Enum.Font.GothamBold
    _TextLabel.TextXAlignment = Enum.TextXAlignment.Center
    _TextLabel.Parent = _Frame3

    local v152, v153

    if u39() then
        v152 = Color3.fromRGB(100, 255, 100)
        v153 = '1 Key = 1 User (Active)'
    else
        v152 = Color3.fromRGB(255, 200, 100)
        v153 = 'Not Configured'
    end

    local _TextLabel2 = Instance.new('TextLabel')

    _TextLabel2.Size = UDim2.new(1, -20, 0, 15)
    _TextLabel2.Position = UDim2.new(0, 10, 0, 28)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Text = v153
    _TextLabel2.TextColor3 = v152
    _TextLabel2.TextSize = 10
    _TextLabel2.Font = Enum.Font.Gotham
    _TextLabel2.TextXAlignment = Enum.TextXAlignment.Center
    _TextLabel2.Parent = _Frame3

    local _TextLabel3 = Instance.new('TextLabel')

    _TextLabel3.Size = UDim2.new(1, 0, 0, 15)
    _TextLabel3.Position = UDim2.new(0, 0, 0, 50)
    _TextLabel3.BackgroundTransparency = 1
    _TextLabel3.Text = _LocalPlayer.Name .. ' (ID: ' .. _LocalPlayer.UserId .. ')'
    _TextLabel3.TextColor3 = Color3.fromRGB(120, 120, 140)
    _TextLabel3.TextSize = 10
    _TextLabel3.Font = Enum.Font.Gotham
    _TextLabel3.Parent = _Frame2

    local _Frame5 = Instance.new('Frame')

    _Frame5.Size = UDim2.new(0, 320, 0, 40)
    _Frame5.Position = UDim2.new(0.5, -160, 0, 70)
    _Frame5.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    _Frame5.BorderSizePixel = 0
    _Frame5.Parent = _Frame2
    Instance.new('UICorner', _Frame5).CornerRadius = UDim.new(0, 8)

    local _UIStroke2 = Instance.new('UIStroke', _Frame5)

    _UIStroke2.Color = Color3.fromRGB(60, 60, 80)
    _UIStroke2.Thickness = 1

    local _TextBox = Instance.new('TextBox')

    _TextBox.Size = UDim2.new(1, -16, 1, 0)
    _TextBox.Position = UDim2.new(0, 8, 0, 0)
    _TextBox.BackgroundTransparency = 1
    _TextBox.Text = ''
    _TextBox.PlaceholderText = 'Paste your key here...'
    _TextBox.PlaceholderColor3 = Color3.fromRGB(100, 100, 100)
    _TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextBox.TextSize = 13
    _TextBox.Font = Enum.Font.Gotham
    _TextBox.ClearTextOnFocus = false
    _TextBox.Parent = _Frame5

    local _TextLabel4 = Instance.new('TextLabel')

    _TextLabel4.Size = UDim2.new(1, -40, 0, 25)
    _TextLabel4.Position = UDim2.new(0, 20, 0, 115)
    _TextLabel4.BackgroundTransparency = 1
    _TextLabel4.Text = ''
    _TextLabel4.TextColor3 = Color3.fromRGB(255, 100, 100)
    _TextLabel4.TextSize = 11
    _TextLabel4.Font = Enum.Font.Gotham
    _TextLabel4.TextXAlignment = Enum.TextXAlignment.Center
    _TextLabel4.TextWrapped = true
    _TextLabel4.Parent = _Frame2

    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(0, 155, 0, 36)
    _TextButton.Position = UDim2.new(0.5, -160, 0, 145)
    _TextButton.BackgroundColor3 = Color3.fromRGB(80, 120, 255)
    _TextButton.BorderSizePixel = 0
    _TextButton.Text = 'Validate Key'
    _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton.TextSize = 13
    _TextButton.Font = Enum.Font.GothamBold
    _TextButton.Parent = _Frame2
    Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 8)

    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Size = UDim2.new(0, 155, 0, 36)
    _TextButton2.Position = UDim2.new(0.5, 5, 0, 145)
    _TextButton2.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
    _TextButton2.BorderSizePixel = 0
    _TextButton2.Text = 'Get Key'
    _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton2.TextSize = 13
    _TextButton2.Font = Enum.Font.GothamBold
    _TextButton2.Parent = _Frame2
    Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 8)

    local _Frame6 = Instance.new('Frame')

    _Frame6.Size = UDim2.new(1, -20, 0, 20)
    _Frame6.Position = UDim2.new(0, 10, 1, -25)
    _Frame6.BackgroundTransparency = 1
    _Frame6.Parent = _Frame2

    local _TextLabel5 = Instance.new('TextLabel')

    _TextLabel5.Size = UDim2.new(0.5, 0, 1, 0)
    _TextLabel5.BackgroundTransparency = 1
    _TextLabel5.Text = 'Attempts: 0/' .. u3.MA
    _TextLabel5.TextColor3 = Color3.fromRGB(100, 100, 100)
    _TextLabel5.TextSize = 10
    _TextLabel5.Font = Enum.Font.Gotham
    _TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel5.Parent = _Frame6

    local _TextLabel6 = Instance.new('TextLabel')

    _TextLabel6.Size = UDim2.new(0.5, 0, 1, 0)
    _TextLabel6.Position = UDim2.new(0.5, 0, 0, 0)
    _TextLabel6.BackgroundTransparency = 1
    _TextLabel6.Text = 'by ToingDC'
    _TextLabel6.TextColor3 = Color3.fromRGB(70, 70, 80)
    _TextLabel6.TextSize = 10
    _TextLabel6.Font = Enum.Font.Gotham
    _TextLabel6.TextXAlignment = Enum.TextXAlignment.Right
    _TextLabel6.Parent = _Frame6
    _Frame2.Size = UDim2.new(0, 0, 0, 0)

    _TweenService:Create(_Frame2, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 360, 0, 220),
    }):Play()

    local u165 = false
    local _BindableEvent = Instance.new('BindableEvent')
    local u167 = false

    local function u168()
        _TweenService:Create(_Frame2, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            Size = UDim2.new(0, 0, 0, 0),
        }):Play()
        _TweenService:Create(_Frame, TweenInfo.new(0.25), {BackgroundTransparency = 1}):Play()
        task.wait(0.25)
        _ScreenGui:Destroy()
    end
    local function u175()
        if u167 then
            return
        else
            u167 = true

            local _ss2 = _TextBox.Text:gsub('^%s*(.-)%s*$', '%1')

            if _ss2 == '' then
                _TextLabel4.Text = 'Please enter a key!'
                _TextLabel4.TextColor3 = Color3.fromRGB(255, 200, 100)
                u167 = false
            else
                if u4 >= u3.MA then
                    local v170 = u3.CT - (os.time() - u5)

                    if v170 > 0 then
                        _TextLabel4.Text = 'Wait ' .. v170 .. ' seconds...'
                        _TextLabel4.TextColor3 = Color3.fromRGB(255, 100, 100)
                        u167 = false

                        return
                    end

                    u4 = 0
                end

                _TextLabel4.Text = 'Validating...'
                _TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 100)
                _TextButton.Text = '...'
                _TextButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)

                task.spawn(function()
                    task.wait(0.3)

                    local v171, v172 = u90(_ss2)

                    if v171 then
                        _TextLabel4.Text = v172
                        _TextLabel4.TextColor3 = Color3.fromRGB(100, 255, 100)
                        _TextButton.Text = 'Success!'
                        _TextButton.BackgroundColor3 = Color3.fromRGB(80, 200, 80)

                        if u3.SV then
                            u14(u3.KF, _ss2)
                            u14(u3.UF, u38())
                        end

                        task.wait(1.2)
                        u168()

                        u165 = true

                        _BindableEvent:Fire()
                    else
                        u4 = u4 + 1
                        u5 = os.time()
                        _TextLabel4.Text = v172
                        _TextLabel4.TextColor3 = Color3.fromRGB(255, 100, 100)
                        _TextButton.Text = 'Validate Key'
                        _TextButton.BackgroundColor3 = Color3.fromRGB(80, 120, 255)
                        _TextLabel5.Text = 'Attempts: ' .. u4 .. '/' .. u3.MA

                        local _Position = _Frame5.Position

                        for v174 = 1, 4 do
                            if v174 % 2 ~= 0 then
                                _Frame5.Position = _Position + UDim2.new(0, -6, 0, 0)
                            else
                                _Frame5.Position = _Position + UDim2.new(0, 6, 0, 0)
                            end

                            task.wait(0.04)
                        end

                        _Frame5.Position = _Position
                        _UIStroke2.Color = Color3.fromRGB(255, 80, 80)

                        task.wait(0.5)

                        _UIStroke2.Color = Color3.fromRGB(60, 60, 80)
                        u167 = false
                    end
                end)
            end
        end
    end

    _TextButton.MouseEnter:Connect(function()
        _TweenService:Create(_TextButton, TweenInfo.new(0.15), {
            BackgroundColor3 = Color3.fromRGB(100, 140, 255),
        }):Play()
    end)
    _TextButton.MouseLeave:Connect(function()
        _TweenService:Create(_TextButton, TweenInfo.new(0.15), {
            BackgroundColor3 = Color3.fromRGB(80, 120, 255),
        }):Play()
    end)
    _TextButton2.MouseEnter:Connect(function()
        _TweenService:Create(_TextButton2, TweenInfo.new(0.15), {
            BackgroundColor3 = Color3.fromRGB(108, 121, 255),
        }):Play()
    end)
    _TextButton2.MouseLeave:Connect(function()
        _TweenService:Create(_TextButton2, TweenInfo.new(0.15), {
            BackgroundColor3 = Color3.fromRGB(88, 101, 242),
        }):Play()
    end)
    _TextButton.MouseButton1Click:Connect(u175)
    _TextBox.FocusLost:Connect(function(p176)
        if p176 then
            u175()
        end
    end)
    _TextButton2.MouseButton1Click:Connect(function()
        if u72(u3.GetKeyLink) then
            _TextLabel4.Text = 'Browser opened!'
            _TextLabel4.TextColor3 = Color3.fromRGB(100, 255, 100)
        else
            u22(u3.GetKeyLink)

            _TextLabel4.Text = 'Link copied!'
            _TextLabel4.TextColor3 = Color3.fromRGB(100, 200, 255)
        end
    end)
    _BindableEvent.Event:Wait()

    local v177 = _BindableEvent

    _BindableEvent.Destroy(v177)

    return u165
end)() then
    v140()
end
