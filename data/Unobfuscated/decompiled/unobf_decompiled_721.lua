
local u1 = 'input_recordings.txt'
local _VirtualUser = game:GetService('VirtualUser')

function startRecording()
    local v3 = tick()

    _VirtualUser:StartRecording()

    return v3
end
function endRecording(p4)
    if p4 ~= nil then
        _VirtualUser:CaptureController()

        local _BeginRecording = _VirtualUser:StopRecording():gsub('SetKeUp', 'SetKeyUp'):split('-- Begin Recording')

        return _BeginRecording[#_BeginRecording]
    end
end

local u6 = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'

function base64encode(p7)
    return (p7:gsub('.', function(p8)
        local v9 = p8:byte()
        local v10 = ''

        for v11 = 8, 1, -1 do
            v10 = v10 .. (v9 % 2 ^ v11 - v9 % 2 ^ (v11 - 1) > 0 and '1' or '0')
        end

        return v10
    end) .. '0000'):gsub('%d%d%d?%d?%d?%d?', function(p12)
        if #p12 < 6 then
            return ''
        end

        local v13 = 0

        for v14 = 1, 6 do
            v13 = v13 + (p12:sub(v14, v14) == '1' and 2 ^ (6 - v14) or 0)
        end

        return u6:sub(v13 + 1, v13 + 1)
    end) .. ({
        '',
        '==',
        '=',
    })[#p7 % 3 + 1]
end
function base64decode(p15)
    return string.gsub(p15, '[^' .. u6 .. '=]', ''):gsub('.', function(p16)
        if p16 == '=' then
            return ''
        end

        local v17 = u6:find(p16) - 1
        local v18 = ''

        for v19 = 6, 1, -1 do
            v18 = v18 .. (v17 % 2 ^ v19 - v17 % 2 ^ (v19 - 1) > 0 and '1' or '0')
        end

        return v18
    end):gsub('%d%d%d?%d?%d?%d?%d?%d?', function(p20)
        if #p20 ~= 8 then
            return ''
        end

        local v21 = 0

        for v22 = 1, 8 do
            v21 = v21 + (p20:sub(v22, v22) == '1' and 2 ^ (8 - v22) or 0)
        end

        return string.char(v21)
    end)
end

local u23 = loadstring(game:HttpGet('https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua'))()
local _Update1AnimeVanguardsLegendHandlesYT = u23.CreateLib('[Update 1] Anime Vanguards | Legend HandlesYT', 'Synapse')
local u25 = nil
local u26 = ''
local u27 = {}
local u28 = {}

function loadRecordings()
    local v29 = not isfile(u1) and '{}' or readfile(u1)

    u28 = game:GetService('HttpService'):JSONDecode(v29)

    local v30, v31, v32 = pairs(u28)
    local v33 = {}

    while true do
        local v34

        v32, v34 = v30(v31, v32)

        if v32 == nil then
            break
        end

        table.insert(v33, v32)
    end

    return v33
end
function saveRecording(p35, p36)
    local v37 = base64encode(p36)
    local v38 = loadRecordings()

    v38[p35] = v37
    u28 = v38

    local v39, v40, v41 = pairs(v38)
    local v42 = {}

    while true do
        local v43

        v41, v43 = v39(v40, v41)

        if v41 == nil then
            break
        end

        table.insert(v42, v41)
    end

    u27.SavedRecordings.Dropdown:Refresh(v42)
    writefile(u1, game:GetService('HttpService'):JSONEncode(v38))
end

local _MainFeatures = _Update1AnimeVanguardsLegendHandlesYT:NewTab('Main-Features')
local _FarmFeatures = _Update1AnimeVanguardsLegendHandlesYT:NewTab('Farm-Features')
local _PlayerFeatures = _Update1AnimeVanguardsLegendHandlesYT:NewTab('Player-Features')
local _MainFeatures2 = _MainFeatures:NewSection('Main-Features')
local _Farm = _FarmFeatures:NewSection('Farm')
local _Player = _PlayerFeatures:NewSection('Player')
local _UnitMacro = _Update1AnimeVanguardsLegendHandlesYT:NewTab('Unit Macro'):NewSection('Unit Macro')
local _Recordingfalse = _UnitMacro:NewLabel('Recording: false')

_UnitMacro:NewButton('Start Recording', 'Starts input recording.', function()
    u25 = startRecording()

    _Recordingfalse:UpdateLabel('Recording: true')
end)
_UnitMacro:NewButton('End Recording', 'Ends current input recording.', function()
    u26 = endRecording(u25)
    u25 = nil

    _Recordingfalse:UpdateLabel('Recording: false')
end)
_UnitMacro:NewButton('Clear Last Recording', 'Clears last recording.', function()
    u26 = ''
end)

u27.Util = _UnitMacro

local _Recordings = _Update1AnimeVanguardsLegendHandlesYT:NewTab('Recordings'):NewSection('Recordings')

_Recordings:NewTextBox('Save Last Recording', 'Recordings name', function(p53)
    if u26 ~= '' then
        saveRecording(p53, u26)
    end
end)
_Recordings:NewButton('Play Last Recording', 'Saved the last recording to file for later use', function()
    if u26 ~= '' then
        loadstring(u26)()
    end
end)

u27.Recordings = _Recordings

local _SavedRecordings = _Update1AnimeVanguardsLegendHandlesYT:NewTab('Saved Recordings'):NewSection('Saved Recordings')
local u55 = ''
local _Recordings2 = _SavedRecordings:NewDropdown('Recordings', 'Saved recordings.', loadRecordings(), function(p56)
    u55 = u28[p56]
end)

_SavedRecordings:NewButton('Play Recording', 'Plays the selected recording.', function()
    if u55 ~= '' then
        loadstring(base64decode(u55))()
    end
end)

u27.SavedRecordings = {
    SavedRecordings = _SavedRecordings,
    Dropdown = _Recordings2,
}

local _Settings = _Update1AnimeVanguardsLegendHandlesYT:NewTab('Settings'):NewSection('Settings')

_MainFeatures2:NewButton('RollBack', 'Summon Then Press This To Redo', function() end)
_MainFeatures2:NewButton('Infinite Gems', 'Infinite Gems Spend Them!', function()
    while true do
        game:GetService('Players').LocalPlayer.PlayerGui.HUD.Main.Currencies.Gems.Amount.Text = '10e9'

        wait(0)
    end
end)
_MainFeatures2:NewButton('Infinite Gold', 'Infinite Gold Spend Them!', function()
    while true do
        game:GetService('Players').LocalPlayer.PlayerGui.HUD.Main.Currencies.Gold.Amount.Text = '10e9'

        wait(0)
    end
end)
_MainFeatures2:NewButton('(Update 1) Redeem All Codes', 'Redeem All Codes', function()
    game:GetService('ReplicatedStorage'):WaitForChild('Networking'):WaitForChild('CodesEvent'):FireServer(unpack({
        'SHIBUYA',
    }))
    wait(0.1)
    game:GetService('ReplicatedStorage'):WaitForChild('Networking'):WaitForChild('CodesEvent'):FireServer(unpack({
        'UPDATE1',
    }))
    wait(0.1)
    game:GetService('ReplicatedStorage'):WaitForChild('Networking'):WaitForChild('CodesEvent'):FireServer(unpack({
        'DELAYGUARDS',
    }))
    wait(0.1)
    game:GetService('ReplicatedStorage'):WaitForChild('Networking'):WaitForChild('CodesEvent'):FireServer(unpack({
        'TIKTOK50K',
    }))
    wait(0.1)
    game:GetService('ReplicatedStorage'):WaitForChild('Networking'):WaitForChild('CodesEvent'):FireServer(unpack({
        'ROST10K',
    }))
    wait(0.1)
    game:GetService('ReplicatedStorage'):WaitForChild('Networking'):WaitForChild('CodesEvent'):FireServer(unpack({
        'SLAYER',
    }))
    wait(0.1)
    game:GetService('ReplicatedStorage'):WaitForChild('Networking'):WaitForChild('CodesEvent'):FireServer(unpack({
        'LATEUPDATESORRY',
    }))
    wait(0.1)
    game:GetService('ReplicatedStorage'):WaitForChild('Networking'):WaitForChild('CodesEvent'):FireServer(unpack({
        'THXFOR1MLIKES',
    }))
end)
_MainFeatures2:NewButton('Anti AFK', 'Stay In game Forever!', function()
    local _VirtualUser2 = game:GetService('VirtualUser')

    game:GetService('Players').LocalPlayer.Idled:connect(function()
        _VirtualUser2:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        wait(1)
        _VirtualUser2:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    end)
end)
_MainFeatures2:NewButton('Remove Objects', 'More Room', function() end)
_MainFeatures2:NewButton('Sell All Units', 'Sell All Units', function()
    local _Units = game:GetService('Workspace'):WaitForChild('Units')
    local v61, v62, v63 = ipairs(_Units:GetChildren())

    while true do
        local v64

        v63, v64 = v61(v62, v63)

        if v63 == nil then
            break
        end
        if v64:IsA('Model') then
            local v65 = {
                'Sell',
                v64.Name,
            }

            game:GetService('ReplicatedStorage'):WaitForChild('Networking'):WaitForChild('UnitEvent'):FireServer(unpack(v65))
        end
    end
end)
_MainFeatures2:NewToggle('(New/Free Emote) Boogie Down', 'Free Emotes Everyone Can See', function(p66)
    if p66 then
        Player = 'LocalPlayer'
        AnimationId = '18531163241'

        local _Animation = Instance.new('Animation')

        _Animation.AnimationId = 'rbxassetid://' .. AnimationId

        local v68 = game.Players[Player].Character.Humanoid:LoadAnimation(_Animation)

        v68:Play()
        v68:AdjustSpeed(1)
    else
        h = game.Players.LocalPlayer.Character.Humanoid
        tracks = h:GetPlayingAnimationTracks()

        local v69, v70, v71 = pairs(tracks)

        while true do
            local v72

            v71, v72 = v69(v70, v71)

            if v71 == nil then
                break
            end

            v72:Stop()
        end
    end
end)
_MainFeatures2:NewToggle('(New/Free Emote) Ric Flair', 'Free Emotes Everyone Can See', function(p73)
    if p73 then
        Player = 'LocalPlayer'
        AnimationId = '18531749565'

        local _Animation2 = Instance.new('Animation')

        _Animation2.AnimationId = 'rbxassetid://' .. AnimationId

        local v75 = game.Players[Player].Character.Humanoid:LoadAnimation(_Animation2)

        v75:Play()
        v75:AdjustSpeed(1)
    else
        h = game.Players.LocalPlayer.Character.Humanoid
        tracks = h:GetPlayingAnimationTracks()

        local v76, v77, v78 = pairs(tracks)

        while true do
            local v79

            v78, v79 = v76(v77, v78)

            if v78 == nil then
                break
            end

            v79:Stop()
        end
    end
end)
_MainFeatures2:NewToggle('(New/Free Emote) God Requiem', 'Free Emotes Everyone Can See', function(p80)
    if p80 then
        Player = 'LocalPlayer'
        AnimationId = '18306044580'

        local _Animation3 = Instance.new('Animation')

        _Animation3.AnimationId = 'rbxassetid://' .. AnimationId

        local v82 = game.Players[Player].Character.Humanoid:LoadAnimation(_Animation3)

        v82:Play()
        v82:AdjustSpeed(1)
    else
        h = game.Players.LocalPlayer.Character.Humanoid
        tracks = h:GetPlayingAnimationTracks()

        local v83, v84, v85 = pairs(tracks)

        while true do
            local v86

            v85, v86 = v83(v84, v85)

            if v85 == nil then
                break
            end

            v86:Stop()
        end
    end
end)
_MainFeatures2:NewToggle('(New/Free Emote) Blood-Red Commander', 'Free Emotes Everyone Can See', function(p87)
    if p87 then
        Player = 'LocalPlayer'
        AnimationId = '132210568699789'

        local _Animation4 = Instance.new('Animation')

        _Animation4.AnimationId = 'rbxassetid://' .. AnimationId

        local v89 = game.Players[Player].Character.Humanoid:LoadAnimation(_Animation4)

        v89:Play()
        v89:AdjustSpeed(1)
    else
        h = game.Players.LocalPlayer.Character.Humanoid
        tracks = h:GetPlayingAnimationTracks()

        local v90, v91, v92 = pairs(tracks)

        while true do
            local v93

            v92, v93 = v90(v91, v92)

            if v92 == nil then
                break
            end

            v93:Stop()
        end
    end
end)
_MainFeatures2:NewToggle('(Free Emote) Jubilation', 'Free Emotes Everyone Can See', function(p94)
    if p94 then
        Player = 'LocalPlayer'
        AnimationId = '18531737406'

        local _Animation5 = Instance.new('Animation')

        _Animation5.AnimationId = 'rbxassetid://' .. AnimationId

        local v96 = game.Players[Player].Character.Humanoid:LoadAnimation(_Animation5)

        v96:Play()
        v96:AdjustSpeed(1)
    else
        h = game.Players.LocalPlayer.Character.Humanoid
        tracks = h:GetPlayingAnimationTracks()

        local v97, v98, v99 = pairs(tracks)

        while true do
            local v100

            v99, v100 = v97(v98, v99)

            if v99 == nil then
                break
            end

            v100:Stop()
        end
    end
end)
_MainFeatures2:NewToggle('(Free Emote) Tidy', 'Free Emotes Everyone Can See', function(p101)
    if p101 then
        Player = 'LocalPlayer'
        AnimationId = '18531764383'

        local _Animation6 = Instance.new('Animation')

        _Animation6.AnimationId = 'rbxassetid://' .. AnimationId

        local v103 = game.Players[Player].Character.Humanoid:LoadAnimation(_Animation6)

        v103:Play()
        v103:AdjustSpeed(1)
    else
        h = game.Players.LocalPlayer.Character.Humanoid
        tracks = h:GetPlayingAnimationTracks()

        local v104, v105, v106 = pairs(tracks)

        while true do
            local v107

            v106, v107 = v104(v105, v106)

            if v106 == nil then
                break
            end

            v107:Stop()
        end
    end
end)
_MainFeatures2:NewToggle('(Free Emote) Electro Shuffle', 'Free Emotes Everyone Can See', function(p108)
    if p108 then
        Player = 'LocalPlayer'
        AnimationId = '18531171080'

        local _Animation7 = Instance.new('Animation')

        _Animation7.AnimationId = 'rbxassetid://' .. AnimationId

        local v110 = game.Players[Player].Character.Humanoid:LoadAnimation(_Animation7)

        v110:Play()
        v110:AdjustSpeed(1)
    else
        h = game.Players.LocalPlayer.Character.Humanoid
        tracks = h:GetPlayingAnimationTracks()

        local v111, v112, v113 = pairs(tracks)

        while true do
            local v114

            v113, v114 = v111(v112, v113)

            if v113 == nil then
                break
            end

            v114:Stop()
        end
    end
end)
_MainFeatures2:NewToggle('(Free Emote) Smooth Criminal', 'Free Emotes Everyone Can See', function(p115)
    if p115 then
        Player = 'LocalPlayer'
        AnimationId = '18531753296'

        local _Animation8 = Instance.new('Animation')

        _Animation8.AnimationId = 'rbxassetid://' .. AnimationId

        local v117 = game.Players[Player].Character.Humanoid:LoadAnimation(_Animation8)

        v117:Play()
        v117:AdjustSpeed(1)
    else
        h = game.Players.LocalPlayer.Character.Humanoid
        tracks = h:GetPlayingAnimationTracks()

        local v118, v119, v120 = pairs(tracks)

        while true do
            local v121

            v120, v121 = v118(v119, v120)

            if v120 == nil then
                break
            end

            v121:Stop()
        end
    end
end)
_MainFeatures2:NewToggle('(Free Emote) Unforgettable', 'Free Emotes Everyone Can See', function(p122)
    if p122 then
        Player = 'LocalPlayer'
        AnimationId = '18531768518'

        local _Animation9 = Instance.new('Animation')

        _Animation9.AnimationId = 'rbxassetid://' .. AnimationId

        local v124 = game.Players[Player].Character.Humanoid:LoadAnimation(_Animation9)

        v124:Play()
        v124:AdjustSpeed(1)
    else
        h = game.Players.LocalPlayer.Character.Humanoid
        tracks = h:GetPlayingAnimationTracks()

        local v125, v126, v127 = pairs(tracks)

        while true do
            local v128

            v127, v128 = v125(v126, v127)

            if v127 == nil then
                break
            end

            v128:Stop()
        end
    end
end)
_MainFeatures2:NewToggle('(Free Emote) Goofy Skeleton', 'Free Emotes Everyone Can See', function(p129)
    if p129 then
        Player = 'LocalPlayer'
        AnimationId = '18532463017'

        local _Animation10 = Instance.new('Animation')

        _Animation10.AnimationId = 'rbxassetid://' .. AnimationId

        local v131 = game.Players[Player].Character.Humanoid:LoadAnimation(_Animation10)

        v131:Play()
        v131:AdjustSpeed(1)
    else
        h = game.Players.LocalPlayer.Character.Humanoid
        tracks = h:GetPlayingAnimationTracks()

        local v132, v133, v134 = pairs(tracks)

        while true do
            local v135

            v134, v135 = v132(v133, v134)

            if v134 == nil then
                break
            end

            v135:Stop()
        end
    end
end)
_MainFeatures2:NewToggle('(Free Emote) Honored One', 'Free Emotes Everyone Can See', function(p136)
    if p136 then
        Player = 'LocalPlayer'
        AnimationId = '18532291715'

        local _Animation11 = Instance.new('Animation')

        _Animation11.AnimationId = 'rbxassetid://' .. AnimationId

        local v138 = game.Players[Player].Character.Humanoid:LoadAnimation(_Animation11)

        v138:Play()
        v138:AdjustSpeed(1)
    else
        h = game.Players.LocalPlayer.Character.Humanoid
        tracks = h:GetPlayingAnimationTracks()

        local v139, v140, v141 = pairs(tracks)

        while true do
            local v142

            v141, v142 = v139(v140, v141)

            if v141 == nil then
                break
            end

            v142:Stop()
        end
    end
end)
_MainFeatures2:NewToggle('(Free Emote) Casey', 'Free Emotes Everyone Can See', function(p143)
    if p143 then
        Player = 'LocalPlayer'
        AnimationId = '18531167127'

        local _Animation12 = Instance.new('Animation')

        _Animation12.AnimationId = 'rbxassetid://' .. AnimationId

        local v145 = game.Players[Player].Character.Humanoid:LoadAnimation(_Animation12)

        v145:Play()
        v145:AdjustSpeed(1)
    else
        h = game.Players.LocalPlayer.Character.Humanoid
        tracks = h:GetPlayingAnimationTracks()

        local v146, v147, v148 = pairs(tracks)

        while true do
            local v149

            v148, v149 = v146(v147, v148)

            if v148 == nil then
                break
            end

            v149:Stop()
        end
    end
end)
_MainFeatures2:NewToggle('(Free Emote) Griddy', 'Free Emotes Everyone Can See', function(p150)
    if p150 then
        Player = 'LocalPlayer'
        AnimationId = '18531188313'

        local _Animation13 = Instance.new('Animation')

        _Animation13.AnimationId = 'rbxassetid://' .. AnimationId

        local v152 = game.Players[Player].Character.Humanoid:LoadAnimation(_Animation13)

        v152:Play()
        v152:AdjustSpeed(1.2)
    else
        h = game.Players.LocalPlayer.Character.Humanoid
        tracks = h:GetPlayingAnimationTracks()

        local v153, v154, v155 = pairs(tracks)

        while true do
            local v156

            v155, v156 = v153(v154, v155)

            if v155 == nil then
                break
            end

            v156:Stop()
        end
    end
end)
_MainFeatures2:NewToggle('(Free Emote) Take The L', 'Free Emotes Everyone Can See', function(p157)
    if p157 then
        Player = 'LocalPlayer'
        AnimationId = '18531761364'

        local _Animation14 = Instance.new('Animation')

        _Animation14.AnimationId = 'rbxassetid://' .. AnimationId

        local v159 = game.Players[Player].Character.Humanoid:LoadAnimation(_Animation14)

        v159:Play()
        v159:AdjustSpeed(1.2)
    else
        h = game.Players.LocalPlayer.Character.Humanoid
        tracks = h:GetPlayingAnimationTracks()

        local v160, v161, v162 = pairs(tracks)

        while true do
            local v163

            v162, v163 = v160(v161, v162)

            if v162 == nil then
                break
            end

            v163:Stop()
        end
    end
end)
_MainFeatures2:NewToggle('(Free Emote) Popular Vibe', 'Free Emotes Everyone Can See', function(p164)
    if p164 then
        Player = 'LocalPlayer'
        AnimationId = '18531745994'

        local _Animation15 = Instance.new('Animation')

        _Animation15.AnimationId = 'rbxassetid://' .. AnimationId

        local v166 = game.Players[Player].Character.Humanoid:LoadAnimation(_Animation15)

        v166:Play()
        v166:AdjustSpeed(1.2)
    else
        h = game.Players.LocalPlayer.Character.Humanoid
        tracks = h:GetPlayingAnimationTracks()

        local v167, v168, v169 = pairs(tracks)

        while true do
            local v170

            v169, v170 = v167(v168, v169)

            if v169 == nil then
                break
            end

            v170:Stop()
        end
    end
end)
_MainFeatures2:NewToggle('(Free Emote) Orange Justice', 'Free Emotes Everyone Can See', function(p171)
    if p171 then
        Player = 'LocalPlayer'
        AnimationId = '18531741720'

        local _Animation16 = Instance.new('Animation')

        _Animation16.AnimationId = 'rbxassetid://' .. AnimationId

        local v173 = game.Players[Player].Character.Humanoid:LoadAnimation(_Animation16)

        v173:Play()
        v173:AdjustSpeed(1.2)
    else
        h = game.Players.LocalPlayer.Character.Humanoid
        tracks = h:GetPlayingAnimationTracks()

        local v174, v175, v176 = pairs(tracks)

        while true do
            local v177

            v176, v177 = v174(v175, v176)

            if v176 == nil then
                break
            end

            v177:Stop()
        end
    end
end)
_MainFeatures2:NewToggle('(Free Emote) California Gurls', 'Free Emotes Everyone Can See', function(p178)
    if p178 then
        Player = 'LocalPlayer'
        AnimationId = '18983084860'

        local _Animation17 = Instance.new('Animation')

        _Animation17.AnimationId = 'rbxassetid://' .. AnimationId

        local v180 = game.Players[Player].Character.Humanoid:LoadAnimation(_Animation17)

        v180:Play()
        v180:AdjustSpeed(1.2)
    else
        h = game.Players.LocalPlayer.Character.Humanoid
        tracks = h:GetPlayingAnimationTracks()

        local v181, v182, v183 = pairs(tracks)

        while true do
            local v184

            v183, v184 = v181(v182, v183)

            if v183 == nil then
                break
            end

            v184:Stop()
        end
    end
end)
_Farm:NewSlider('Vector Auto Place', 'Adjust Vector', 5, 0, function(_) end)

local u185 = 0.7

_Farm:NewSlider('Speed Auto Place', 'Speed Of Auto Place', 5, 0, function(p186)
    u185 = 5 - p186
end)

local u187 = {}
local u188 = {}

local function u196(p189)
    u188[p189] = true

    while u188[p189] do
        task.wait(u185)
        pcall(function()
            local _VirtualInputManager = game:GetService('VirtualInputManager')
            local _LocalPlayer = game.Players.LocalPlayer
            local _HumanoidRootPart = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
            local _Button = game.Players.LocalPlayer.PlayerGui.Hotbar.Main.Units[tostring(p189)].Button

            _VirtualInputManager:SendMouseButtonEvent(_Button.AbsolutePosition.X + _Button.AbsoluteSize.X / 2, _Button.AbsolutePosition.Y + 50, 0, true, _Button, 1)
            _VirtualInputManager:SendMouseButtonEvent(_Button.AbsolutePosition.X + _Button.AbsoluteSize.X / 2, _Button.AbsolutePosition.Y + 50, 0, false, _Button, 1)
            task.wait(0.5)

            local v194 = _HumanoidRootPart.Position + Vector3.new(5, 0, 5)
            local v195 = workspace.CurrentCamera:WorldToScreenPoint(v194)

            _VirtualInputManager:SendMouseButtonEvent(v195.X, v195.Y, 0, true, workspace, 1)
            _VirtualInputManager:SendMouseButtonEvent(v195.X, v195.Y, 0, false, workspace, 1)
        end)
    end
end
local function u199(p197, p198)
    if p198 then
        u187[p197] = coroutine.wrap(u196)

        u187[p197](p197)
    else
        u188[p197] = false
    end
end

_Farm:NewToggle('Auto Place Slot 1', 'Auto Places Units', function(p200)
    u199(1, p200)
end)
_Farm:NewToggle('Auto Place Slot 2', 'Auto Places Units', function(p201)
    u199(2, p201)
end)
_Farm:NewToggle('Auto Place Slot 3', 'Auto Places Units', function(p202)
    u199(3, p202)
end)
_Farm:NewToggle('Auto Place Slot 4', 'Auto Places Units', function(p203)
    u199(4, p203)
end)
_Farm:NewToggle('Auto Place Slot 5', 'Auto Places Units', function(p204)
    u199(5, p204)
end)
_Farm:NewToggle('Auto Place Slot 6', 'Auto Places Units', function(p205)
    u199(6, p205)
end)
_Farm:NewToggle('Auto Next Round', 'Auto Do Next Round', function(p206)
    a = p206

    while a do
        task.wait(1)
        pcall(function()
            game:GetService('ReplicatedStorage'):WaitForChild('Networking'):WaitForChild('EndScreen'):WaitForChild('VoteEvent'):FireServer(unpack({
                'Next',
            }))
        end)
    end
end)
_Farm:NewToggle('Auto Play Again', 'Play Again', function(p207)
    a = p207

    while a do
        task.wait(1)
        pcall(function()
            game:GetService('ReplicatedStorage'):WaitForChild('Networking'):WaitForChild('EndScreen'):WaitForChild('VoteEvent'):FireServer(unpack({
                'Retry',
            }))
        end)
    end
end)
_MainFeatures2:NewToggle('Auto Summon 1', 'Auto Summon', function(p208)
    a = p208

    while a do
        task.wait()
        pcall(function()
            game:GetService('ReplicatedStorage'):WaitForChild('Networking'):WaitForChild('Units'):WaitForChild('SummonEvent'):FireServer(unpack({
                'SummonOne',
                'Special',
            }))
        end)
    end
end)
_MainFeatures2:NewToggle('Auto Summon 10', 'Auto Summon', function(p209)
    a = p209

    while a do
        task.wait()
        pcall(function()
            game:GetService('ReplicatedStorage'):WaitForChild('Networking'):WaitForChild('Units'):WaitForChild('SummonEvent'):FireServer(unpack({
                'SummonTen',
                'Special',
            }))
        end)
    end
end)
_Farm:NewToggle('Auto Upgrade Units', 'AutoFarm Cubes', function(p210)
    a = p210

    while a do
        task.wait()
        pcall(function()
            local _Units2 = game:GetService('Workspace'):WaitForChild('Units')
            local v212, v213, v214 = ipairs(_Units2:GetChildren())

            while true do
                local v215

                v214, v215 = v212(v213, v214)

                if v214 == nil then
                    break
                end
                if v215:IsA('Model') then
                    local v216 = {
                        'Upgrade',
                        v215.Name,
                    }

                    game:GetService('ReplicatedStorage'):WaitForChild('Networking'):WaitForChild('UnitEvent'):FireServer(unpack(v216))
                end
            end
        end)
    end
end)
_Farm:NewToggle('Auto Play Again', 'Play Again', function(p217)
    a = p217

    while a do
        task.wait(1)
        pcall(function()
            game:GetService('ReplicatedStorage'):WaitForChild('Networking'):WaitForChild('EndScreen'):WaitForChild('VoteEvent'):FireServer(unpack({
                'Retry',
            }))
        end)
    end
end)
_Farm:NewButton('Skip Waves', 'Skip', function()
    game:GetService('ReplicatedStorage'):WaitForChild('Networking'):WaitForChild('Settings'):WaitForChild('SettingsEvent'):FireServer(unpack({
        'Toggle',
        'AutoSkipWaves',
    }))
end)
_Player:NewToggle('Noclip', 'Go Through Things, Use Infinite Jump With it', function(_)
    local u218 = nil
    local u219 = nil

    function noclip()
        u218 = false

        local function v224()
            if u218 == false and game.Players.LocalPlayer.Character ~= nil then
                local v220, v221, v222 = pairs(game.Players.LocalPlayer.Character:GetDescendants())

                while true do
                    local v223

                    v222, v223 = v220(v221, v222)

                    if v222 == nil then
                        break
                    end
                    if v223:IsA('BasePart') and (v223.CanCollide and v223.Name ~= floatName) then
                        v223.CanCollide = false
                    end
                end
            end

            wait(0.21)
        end

        u219 = game:GetService('RunService').Stepped:Connect(v224)
    end
    function clip()
        if u219 then
            u219:Disconnect()
        end

        u218 = true
    end

    noclip()
end)
_Player:NewToggle('Free Camera', 'Zoom Out', function(_)
    local _LocalPlayer2 = game:GetService('Players').LocalPlayer

    _LocalPlayer2.CameraMaxZoomDistance = 9000000000
    _LocalPlayer2.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.Invisicam
end)
_Player:NewSlider('Walkspeed', 'Speed', 300, 16, function(p226)
    getgenv().WalkSpeedValue = p226

    local _LocalPlayer3 = game:service('Players').LocalPlayer

    _LocalPlayer3.Character.Humanoid:GetPropertyChangedSignal('WalkSpeed'):Connect(function()
        _LocalPlayer3.Character.Humanoid.WalkSpeed = getgenv().WalkSpeedValue
    end)

    _LocalPlayer3.Character.Humanoid.WalkSpeed = getgenv().WalkSpeedValue
end)
_Player:NewToggle('Infinite Jump', 'Infinite Jump', function(p228)
    if p228 then
        _G.infinjump = true

        game:GetService('Players').LocalPlayer:GetMouse().KeyDown:connect(function(p229)
            if _G.infinjump and p229:byte() == 32 then
                Humanoid = game:GetService('Players').LocalPlayer.Character:FindFirstChildOfClass('Humanoid')

                Humanoid:ChangeState('Jumping')
                wait(0.1)
                Humanoid:ChangeState('Seated')
            end
        end)
        game:GetService('Players').LocalPlayer:GetMouse()
    elseif _G.infinjump ~= true then
        _G.infinjump = true
    else
        _G.infinjump = false
    end
end)
_Settings:NewLabel('Made By Legend HandlesYT')
_Settings:NewKeybind('Toggle UI', 'Toggle The UI', Enum.KeyCode.L, function()
    u23:ToggleUI()
end)
