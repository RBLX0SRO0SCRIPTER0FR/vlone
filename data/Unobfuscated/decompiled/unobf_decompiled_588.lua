
repeat
    wait()
until game:IsLoaded()

wait()
game:GetService('Players').LocalPlayer.Idled:connect(function()
    game:GetService('VirtualUser'):ClickButton2(Vector2.new())
end)

getgenv().SecureMode = true

local u1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

pcall(function()
    local v2, v3, v4 = pairs(getconnections(game:GetService('ScriptContext').Error))

    while true do
        local v5

        v4, v5 = v2(v3, v4)

        if v4 == nil then
            break
        end

        v5:Disable()
    end
end)

local u6 = false
local u7 = nil
local u8 = false
local _LocalPlayer = game.Players.LocalPlayer
local u10 = false
local _Gravity = workspace.Gravity
local u12 = nil
local u13 = nil

game:GetService('Workspace')
game:GetService('ReplicatedStorage')

local _LocalPlayer2 = game:GetService('Players').LocalPlayer
local _RunService = game:GetService('RunService')
local _Workspace = game:GetService('Workspace')

game:GetService('Lighting')
game:GetService('UserInputService')
game:GetService('Teams')
game:GetService('ScriptContext')

local _CoreGui = game:GetService('CoreGui')
local _ = _Workspace.CurrentCamera
local u18 = _LocalPlayer2:GetMouse()
local _ = _Workspace.Terrain
local _VirtualUser = game:GetService('VirtualUser')
local _Players = game:GetService('Players')
local _LocalPlayer3 = _Players.LocalPlayer
local _ReplicatedStorage = game:GetService('ReplicatedStorage')

local function v23()
    EmoteModule = _ReplicatedStorage.Modules.EmoteModule
    Emotes = _LocalPlayer3.PlayerGui.MainGUI.Game:FindFirstChild('Emotes')
end

v23()
_LocalPlayer3.CharacterAdded:Connect(v23)

local _Highlight = Instance.new('Highlight')
local _SphereHandleAdornment = Instance.new('SphereHandleAdornment')

_Highlight.FillColor = Color3.fromRGB(248, 241, 174)
_Highlight.Adornee = _Workspace:FindFirstChild('GunDrop')
_Highlight.OutlineTransparency = 1
_Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
_Highlight.RobloxLocked = true
_SphereHandleAdornment.Color3 = Color3.fromRGB(248, 241, 174)
_SphereHandleAdornment.Transparency = 0.2
_SphereHandleAdornment.Adornee = _Workspace:FindFirstChild('GunDrop')
_SphereHandleAdornment.AlwaysOnTop = true
_SphereHandleAdornment.AdornCullingMode = Enum.AdornCullingMode.Never
_SphereHandleAdornment.RobloxLocked = true
_Highlight.Parent = _CoreGui
_SphereHandleAdornment.Parent = _CoreGui

local v26 = {
    Lobby = Vector3.new(-121.12338256836, 138.27394104004, 38.946128845215),
    Map = Vector3.new(-107.90824127197266, 138.34988403320313, -10.622464179992676),
}
local v27, v28, v29 = pairs(v26)
local v30 = {}
local u31 = {
    'headless',
    'zombie',
    'zen',
    'ninja',
    'floss',
    'dab',
    'sit',
}
local u32 = false

while true do
    local v33

    v29, v33 = v27(v28, v29)

    if v29 == nil then
        break
    end

    table.insert(v30, v29)
end

local u34 = nil
local u35 = nil

function GetMurderer()
    local v36 = _Players
    local v37, v38, v39 = pairs(v36:GetChildren())

    while true do
        local v40

        v39, v40 = v37(v38, v39)

        if v39 == nil then
            break
        end
        if v40.Backpack:FindFirstChild('Knife') or v40.Character:FindFirstChild('Knife') and v40.Name == 'Tool' then
            return v40.Name
        end
    end

    return nil
end
function GetSheriff()
    local v41 = _Players
    local v42, v43, v44 = pairs(v41:GetChildren())
    local v45, v46 = v42(v43, v44)

    if v45 ~= nil then
        if v46.Backpack:FindFirstChild('Gun') or v46.Character:FindFirstChild('Gun') and v46.Name == 'Tool' then
            return v46.Name
        else
            return nil
        end
    else
        return
    end
end

local u47 = nil
local u48 = nil
local u49 = nil

getgenv().WS = 16
getgenv().JP = 50

function SetCharVars()
    u47 = _LocalPlayer2.Character
    u49 = u47:FindFirstChild('Humanoid') or u47:WaitForChild('Humanoid')
    u48 = u47:FindFirstChild('HumanoidRootPart') or u47:WaitForChild('HumanoidRootPart')

    if getgenv().Speed then
        u49.WalkSpeed = getgenv().WS
    end

    u49:GetPropertyChangedSignal('WalkSpeed'):Connect(function()
        if getgenv().Speed then
            u49.WalkSpeed = getgenv().WS
        end
    end)

    if getgenv().Jump then
        u49.WalkSpeed = getgenv().JP
    end

    u49:GetPropertyChangedSignal('WalkSpeed'):Connect(function()
        if getgenv().Jump then
            u49.WalkSpeed = getgenv().JP
        end
    end)
end

SetCharVars()
_LocalPlayer2.CharacterAdded:Connect(SetCharVars)

local u50 = nil

u50 = hookmetamethod(game, '__index', function(p51, p52)
    return tostring(p51) == 'Humanoid' and tostring(p52) == 'WalkSpeed' and 16 or u50(p51, p52)
end)

local u53 = nil

u53 = hookmetamethod(game, '__index', function(p54, p55)
    return tostring(p54) == 'Humanoid' and tostring(p55) == 'WalkSpeed' and 16 or u53(p54, p55)
end)

local u56 = nil
local u57 = nil
local u58 = nil
local u59 = nil
local u60 = nil
local u61 = nil
local u62 = _LocalPlayer2
local u63 = {
    W = false,
    S = false,
    A = false,
    D = false,
    Moving = false,
}

local function u74()
    if _LocalPlayer2.Character and (u47.Head and not u61) then
        u56 = u47
        u57 = u49
        u57.PlatformStand = true
        u60 = workspace:WaitForChild('Camera')
        u58 = Instance.new('BodyVelocity')
        u59 = Instance.new('BodyAngularVelocity')

        local v64 = u58
        local v65 = u58
        local v66 = u58
        local v67 = Vector3.new(0, 0, 0)
        local v68 = Vector3.new(10000, 10000, 10000)

        v66.P = 1000
        v65.MaxForce = v68
        v64.Velocity = v67

        local v69 = u59
        local v70 = u59
        local v71 = u59
        local v72 = Vector3.new(0, 0, 0)
        local v73 = Vector3.new(10000, 10000, 10000)

        v71.P = 1000
        v70.MaxTorque = v73
        v69.AngularVelocity = v72
        u58.Parent = u56.Head
        u59.Parent = u56.Head
        u61 = true

        u57.Died:connect(function()
            u61 = false
        end)
    end
end
local function u75()
    if u62.Character and u61 then
        u57.PlatformStand = false

        u58:Destroy()
        u59:Destroy()

        u61 = false
    end
end

game:GetService('UserInputService').InputBegan:connect(function(p76, p77)
    if not p77 then
        local v78, v79, v80 = pairs(u63)

        while true do
            local v81

            v80, v81 = v78(v79, v80)

            if v80 == nil then
                break
            end
            if v80 ~= 'Moving' and p76.KeyCode == Enum.KeyCode[v80] then
                u63[v80] = true
                u63.Moving = true
            end
        end
    end
end)
game:GetService('UserInputService').InputEnded:connect(function(p82, p83)
    if not p83 then
        local v84, v85, v86 = pairs(u63)
        local v87 = false

        while true do
            local v88

            v86, v88 = v84(v85, v86)

            if v86 == nil then
                break
            end
            if v86 ~= 'Moving' then
                if p82.KeyCode == Enum.KeyCode[v86] then
                    u63[v86] = false
                end
                if u63[v86] then
                    v87 = true
                end
            end
        end

        u63.Moving = v87
    end
end)

local function u90(p89)
    return p89 * ((getgenv().FlySpeed or 50) / p89.Magnitude)
end

game:GetService('RunService').Heartbeat:connect(function(p91)
    if u61 and (u56 and u56.PrimaryPart) then
        local _Position = u56.PrimaryPart.Position
        local _CFrame = u60.CFrame
        local v94, v95, v96 = _CFrame:toEulerAnglesXYZ()

        u56:SetPrimaryPartCFrame(CFrame.new(_Position.x, _Position.y, _Position.z) * CFrame.Angles(v94, v95, v96))

        if u63.Moving then
            local v97 = Vector3.new()

            if u63.W then
                v97 = v97 + u90(_CFrame.lookVector)
            end
            if u63.S then
                v97 = v97 - u90(_CFrame.lookVector)
            end
            if u63.A then
                v97 = v97 - u90(_CFrame.rightVector)
            end
            if u63.D then
                v97 = v97 + u90(_CFrame.rightVector)
            end

            u56:TranslateBy(v97 * p91)
        end
    end
end)

local v98 = u1:CreateWindow({
    Name = 'OasisHub - Murder Mystery 2',
    LoadingTitle = 'OasisHub',
    LoadingSubtitle = 'by vpm<3 ',
    ConfigurationSaving = {
        Enabled = true,
        FolderName = SwirlHub,
        FileName = 'SwirlHub',
    },
    Discord = {
        Enabled = true,
        Invite = 'nZ9jsNM5kq',
        RememberJoins = false,
    },
    KeySystem = true,
    KeySettings = {
        Title = 'OasisHub',
        Subtitle = 'Key System',
        Note = 'Join The Discord (discord.gg/nZ9jsNM5kq)',
        FileName = 'Key',
        SaveKey = false,
        GrabKeyFromSite = false,
        Key = {
            'OasisNewHub',
        },
    },
})
local _Player = v98:CreateTab('Player', 2242016188)
local _Visuals = v98:CreateTab('Visuals', 11833663904)
local _World = v98:CreateTab('World', 7706157512)
local _Perks = v98:CreateTab('Perks', 13321880274)
local _Roles = v98:CreateTab('Roles', 8768707953)
local _Settings = v98:CreateTab('Settings', 8382597378)

_Player:CreateSection('LocalPlayer')
_Player:CreateSlider({
    Name = 'WalkSpeed',
    Range = {16, 250},
    Increment = 1,
    Suffix = 'X',
    CurrentValue = 16,
    Flag = 'Slider1',
    Callback = function(p105)
        getgenv().WS = tonumber(p105)
        u49.WalkSpeed = p105
    end,
})
_Player:CreateSlider({
    Name = 'JumpPower',
    Range = {50, 250},
    Increment = 1,
    Suffix = 'X',
    CurrentValue = 50,
    Flag = 'Slider1',
    Callback = function(p106)
        getgenv().JP = tonumber(p106)
        u49.JumpPower = p106
    end,
})
_Player:CreateSlider({
    Name = 'Gravity',
    Range = {0, 300},
    Increment = 2,
    Suffix = 'X',
    CurrentValue = 196.2,
    Flag = 'Slider1',
    Callback = function(p107)
        workspace.Gravity = p107
    end,
})
_Player:CreateSection('Flight')
_Player:CreateToggle({
    Name = 'Flight',
    CurrentValue = false,
    Flag = 'Toggle1',
    Callback = function(p108)
        getgenv().Flying = p108

        if getgenv().Flying then
            u74()
        else
            u75()
        end
    end,
})
_Player:CreateSlider({
    Name = 'Flight Speed',
    Range = {0, 150},
    Increment = 1,
    Suffix = 'x',
    CurrentValue = 50,
    Flag = 'Slider1',
    Callback = function(p109)
        getgenv().FlySpeed = tonumber(p109) or 50
    end,
})
_Player:CreateSection('Player Mods')
_Player:CreateToggle({
    Name = 'CTRL Click TP',
    CurrentValue = false,
    Flag = 'Toggle1',
    Callback = function(p110)
        getgenv().ClickTP = p110
    end,
})
u18.Button1Down:connect(function()
    if game:GetService('UserInputService'):IsKeyDown(Enum.KeyCode.LeftControl) then
        if u18.Target then
            if getgenv().ClickTP then
                u47:MoveTo(u18.Hit.p)
            end
        else
            return
        end
    else
        return
    end
end)

local function u119()
    while u6 do
        local v111, v112, v113 = pairs(_LocalPlayer.Character:GetChildren())

        while true do
            local v114

            v113, v114 = v111(v112, v113)

            if v113 == nil then
                break
            end
            if v114:IsA('BasePart') then
                v114.CanCollide = false
            end
        end

        wait(0.1)
    end

    local v115, v116, v117 = pairs(_LocalPlayer.Character:GetChildren())

    while true do
        local v118

        v117, v118 = v115(v116, v117)

        if v117 == nil then
            break
        end
        if v118:IsA('BasePart') then
            v118.CanCollide = true
        end
    end
end

_Player:CreateToggle({
    Name = 'Noclip',
    CurrentValue = false,
    Flag = 'ToggleNoClip',
    Callback = function(p120)
        u6 = p120

        if p120 then
            coroutine.wrap(u119)()
        end
    end,
})

local function u121()
    if u7 then
        u7:Disconnect()
    end

    u8 = false
    u7 = game:GetService('UserInputService').JumpRequest:Connect(function()
        if not u8 then
            u8 = true

            _LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState(Enum.HumanoidStateType.Jumping)
            wait()

            u8 = false
        end
    end)
end
local function u122()
    u8 = true

    if u7 then
        u7:Disconnect()

        u7 = nil
    end
end

_Player:CreateToggle({
    Name = 'Infinite Jump',
    CurrentValue = false,
    Flag = 'ToggleInfiniteJump',
    Callback = function(p123)
        if p123 then
            u121()
        else
            u122()
        end
    end,
})

local _LocalPlayer4 = game.Players.LocalPlayer

function enableSwim()
    if not u10 and (_LocalPlayer4 and _LocalPlayer4.Character) and _LocalPlayer4.Character:FindFirstChildWhichIsA('Humanoid') then
        _Gravity = workspace.Gravity
        workspace.Gravity = 0

        local function v125()
            workspace.Gravity = _Gravity
            u10 = false

            if u13 then
                u13:Disconnect()

                u13 = nil
            end
        end

        local _Humanoid = _LocalPlayer4.Character:FindFirstChildWhichIsA('Humanoid')

        u13 = _Humanoid.Died:Connect(v125)

        local v127 = Enum.HumanoidStateType:GetEnumItems()

        table.remove(v127, table.find(v127, Enum.HumanoidStateType.None))

        local v128, v129, v130 = pairs(v127)

        while true do
            local v131

            v130, v131 = v128(v129, v130)

            if v130 == nil then
                break
            end

            _Humanoid:SetStateEnabled(v131, false)
        end

        _Humanoid:ChangeState(Enum.HumanoidStateType.Swimming)

        u12 = game:GetService('RunService').Heartbeat:Connect(function()
            pcall(function()
                _LocalPlayer4.Character.HumanoidRootPart.Velocity = (_Humanoid.MoveDirection ~= Vector3.new() or game:GetService('UserInputService'):IsKeyDown(Enum.KeyCode.Space)) and _LocalPlayer4.Character.HumanoidRootPart.Velocity or Vector3.new()
            end)
        end)
        u10 = true
    end
end
function disableSwim()
    if _LocalPlayer4 and _LocalPlayer4.Character and _LocalPlayer4.Character:FindFirstChildWhichIsA('Humanoid') then
        workspace.Gravity = _Gravity
        u10 = false

        if u13 then
            u13:Disconnect()

            u13 = nil
        end
        if u12 then
            u12:Disconnect()

            u12 = nil
        end

        local _Humanoid2 = _LocalPlayer4.Character:FindFirstChildWhichIsA('Humanoid')
        local v133 = Enum.HumanoidStateType:GetEnumItems()

        table.remove(v133, table.find(v133, Enum.HumanoidStateType.None))

        local v134, v135, v136 = pairs(v133)

        while true do
            local v137

            v136, v137 = v134(v135, v136)

            if v136 == nil then
                break
            end

            _Humanoid2:SetStateEnabled(v137, true)
        end
    end
end

_Player:CreateToggle({
    Name = 'Swim',
    CurrentValue = false,
    Flag = 'ToggleSwim',
    Callback = function(p138)
        if p138 then
            enableSwim()
        else
            disableSwim()
        end
    end,
})
_Player:CreateSection('Emergency Stop')
_Player:CreateButton({
    Name = 'Reset Player',
    Callback = function()
        u47.Head:Remove()

        u49.BreakJointsOnDeath = false
        u49.Health = 0
    end,
})
_Visuals:CreateSection('General ESP')

local _CoreGui2 = game:GetService('CoreGui')
local _Players2 = game:GetService('Players')
local _LocalPlayer5 = _Players2.LocalPlayer
local _Folder = Instance.new('Folder', _CoreGui2)

_Folder.Name = 'ESP Holder'

local function v146(p143)
    local _BillboardGui = Instance.new('BillboardGui', _Folder)

    _BillboardGui.Name = p143.Name
    _BillboardGui.AlwaysOnTop = true
    _BillboardGui.Size = UDim2.fromOffset(200, 50)
    _BillboardGui.ExtentsOffset = Vector3.new(0, 3, 0)
    _BillboardGui.Enabled = false

    local _TextLabel = Instance.new('TextLabel', _BillboardGui)

    _TextLabel.TextSize = 14
    _TextLabel.Text = p143.Name
    _TextLabel.Font = Enum.Font.SourceSansBold
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Size = UDim2.fromScale(1, 1)
    _TextLabel.TextStrokeTransparency = 0
    _TextLabel.TextStrokeColor3 = Color3.new(0, 0, 0)

    if getgenv().AllEsp then
        _BillboardGui.Enabled = true
    end

    repeat
        wait()
        pcall(function()
            _BillboardGui.Adornee = p143.Character.Head

            if p143.Character:FindFirstChild('Knife') or p143.Backpack:FindFirstChild('Knife') then
                _TextLabel.TextColor3 = Color3.new(1, 0, 0)

                if not _BillboardGui.Enabled and getgenv().MurderEsp then
                    _BillboardGui.Enabled = true
                end
            elseif p143.Character:FindFirstChild('Gun') or p143.Backpack:FindFirstChild('Gun') then
                _TextLabel.TextColor3 = Color3.new(0, 0, 1)

                if not _BillboardGui.Enabled and getgenv().SheriffEsp then
                    _BillboardGui.Enabled = true
                end
            else
                _TextLabel.TextColor3 = Color3.new(0, 1, 0)
            end
        end)
    until not p143.Parent
end

local v147, v148, v149 = pairs(_Players2:GetPlayers())
local u150 = u49
local u151 = _Folder

while true do
    local v152

    v149, v152 = v147(v148, v149)

    if v149 == nil then
        break
    end
    if v152 ~= _LocalPlayer5 then
        coroutine.wrap(v146)(v152)
    end
end

_Players2.PlayerAdded:Connect(v146)
_Players2.PlayerRemoving:Connect(function(p153)
    u151[p153.Name]:Destroy()
end)
_Visuals:CreateToggle({
    Name = 'All Players ESP',
    CurrentValue = false,
    Flag = 'Toggle1',
    Callback = function(p154)
        getgenv().AllEsp = p154

        local v155 = u151
        local v156, v157, v158 = pairs(v155:GetChildren())

        while true do
            local v159

            v158, v159 = v156(v157, v158)

            if v158 == nil then
                break
            end
            if v159:IsA('BillboardGui') and _Players2[tostring(v159.Name)] then
                v159.Enabled = p154
            end
        end
    end,
})
_Visuals:CreateToggle({
    Name = 'Murderer Only ESP',
    CurrentValue = false,
    Flag = 'Toggle2',
    Callback = function(p160)
        getgenv().MurderEsp = p160

        local v161 = u151
        local v162, v163, v164 = pairs(v161:GetChildren())

        while true do
            local v165

            v164, v165 = v162(v163, v164)

            if v164 == nil then
                break
            end
            if v165:IsA('BillboardGui') and _Players2[tostring(v165.Name)] and (_Players2[tostring(v165.Name)].Character:FindFirstChild('Knife') or _Players2[tostring(v165.Name)].Backpack:FindFirstChild('Knife')) then
                v165.Enabled = p160
            end
        end
    end,
})
_Visuals:CreateToggle({
    Name = 'Sheriff Only ESP',
    CurrentValue = false,
    Flag = 'Toggle3',
    Callback = function(p166)
        getgenv().SheriffEsp = p166

        local v167 = u151
        local v168, v169, v170 = pairs(v167:GetChildren())

        while true do
            local v171

            v170, v171 = v168(v169, v170)

            if v170 == nil then
                break
            end
            if v171:IsA('BillboardGui') and _Players2[tostring(v171.Name)] and (_Players2[tostring(v171.Name)].Character:FindFirstChild('Gun') or _Players2[tostring(v171.Name)].Backpack:FindFirstChild('Gun')) then
                v171.Enabled = p166
            end
        end
    end,
})
_Visuals:CreateToggle({
    Name = 'Gun ESP',
    CurrentValue = false,
    Flag = 'Toggle3',
    Callback = function(p172)
        getgenv().GunESP = p172
    end,
})
coroutine.wrap(function()
    _RunService.RenderStepped:Connect(function()
        pcall(function()
            if getgenv().GunESP then
                local _GunDrop = _Workspace:FindFirstChild('GunDrop')

                _Highlight.Adornee = _GunDrop
                _SphereHandleAdornment.Adornee = _GunDrop

                if _GunDrop then
                    _SphereHandleAdornment.Size = _GunDrop.Size + Vector3.new(0.05, 0.05, 0.05)
                end

                _Highlight.Enabled = getgenv().GunESP
                _SphereHandleAdornment.Visible = getgenv().GunESP
            end
        end)
    end)
end)()
_Visuals:CreateSection('HightLight ESP')

local _ReplicatedStorage2 = game:GetService('ReplicatedStorage')
local _Players3 = game:GetService('Players')
local _RunService2 = game:GetService('RunService')
local _LocalPlayer6 = _Players3.LocalPlayer
local u178 = nil

function CreateHighlight()
    local v179 = _Players3
    local v180, v181, v182 = pairs(v179:GetChildren())

    while true do
        local v183

        v182, v183 = v180(v181, v182)

        if v182 == nil then
            break
        end
        if v183 ~= _LocalPlayer6 and v183.Character and not v183.Character:FindFirstChild('Highlight') then
            Instance.new('Highlight', v183.Character)
        end
    end
end
function UpdateHighlights()
    local v184 = _Players3
    local v185, v186, v187 = pairs(v184:GetChildren())

    while true do
        local v188

        v187, v188 = v185(v186, v187)

        if v187 == nil then
            break
        end
        if v188 ~= _LocalPlayer6 and v188.Character and v188.Character:FindFirstChild('Highlight') then
            local _Highlight2 = v188.Character:FindFirstChild('Highlight')

            if v188.Name ~= u35 or not IsAlive(v188) then
                if v188.Name ~= Murder or not IsAlive(v188) then
                    if v188.Name ~= Hero or (not IsAlive(v188) or IsAlive(game.Players[u35])) then
                        _Highlight2.FillColor = Color3.fromRGB(0, 225, 0)
                    else
                        _Highlight2.FillColor = Color3.fromRGB(255, 250, 0)
                    end
                else
                    _Highlight2.FillColor = Color3.fromRGB(225, 0, 0)
                end
            else
                _Highlight2.FillColor = Color3.fromRGB(0, 0, 225)
            end
        end
    end
end
function IsAlive(p190)
    local v191, v192, v193 = pairs(u178)

    while true do
        local v194

        v193, v194 = v191(v192, v193)

        if v193 == nil then
            break
        end
        if p190.Name == v193 then
            return not (v194.Killed or v194.Dead)
        end
    end
end
function RemoveHighlights()
    local v195 = _Players3
    local v196, v197, v198 = pairs(v195:GetChildren())

    while true do
        local v199

        v198, v199 = v196(v197, v198)

        if v198 == nil then
            break
        end
        if v199 ~= _LocalPlayer6 and v199.Character and v199.Character:FindFirstChild('Highlight') then
            v199.Character.Highlight:Destroy()
        end
    end
end

_Visuals:CreateToggle({
    Name = 'Highlight ESP',
    CurrentValue = false,
    Flag = 'RoleESPToggle',
    Callback = function(p200)
        if p200 then
            getgenv().RoleESPActive = true

            coroutine.wrap(function()
                while getgenv().RoleESPActive do
                    u178 = _ReplicatedStorage2:FindFirstChild('GetPlayerData', true):InvokeServer()

                    local v201, v202, v203 = pairs(u178)

                    while true do
                        local v204

                        v203, v204 = v201(v202, v203)

                        if v203 == nil then
                            break
                        end
                        if v204.Role ~= 'Murderer' then
                            if v204.Role ~= 'Sheriff' then
                                if v204.Role == 'Hero' then
                                    Hero = v203
                                end
                            else
                                u35 = v203
                            end
                        else
                            Murder = v203
                        end
                    end

                    CreateHighlight()
                    UpdateHighlights()
                    wait(0.1)
                end
            end)()
        else
            getgenv().RoleESPActive = false

            RemoveHighlights()
        end
    end,
})
_Visuals:CreateSection('Extra')
_Visuals:CreateButton({
    Name = 'Get All Emotes',
    Callback = function()
        require(EmoteModule).GeneratePage(u31, Emotes, 'Free Emotes')
    end,
})
_Visuals:CreateButton({
    Name = 'Fake Inventory',
    Callback = function()
        local _Database = getrenv()._G.Database
        local _PlayerData = getrenv()._G.PlayerData
        local v207 = next
        local _Item = _Database.Item
        local v209 = nil
        local v210 = {
            min = 1,
            max = 5,
        }
        local u211 = {}

        while true do
            local v212

            v209, v212 = v207(_Item, v209)

            if v209 == nil then
                break
            end

            u211[v209] = math.random(v210.min, v210.max)
        end

        local _Weapons = _PlayerData.Weapons

        game:GetService('RunService'):BindToRenderStep('InventoryUpdate', 0, function()
            _Weapons.Owned = u211
        end)

        game.Players.LocalPlayer.Character.Humanoid.Health = 0
    end,
})

local _LocalPlayer7 = _Players3.LocalPlayer
local u215 = nil

local function u220(p216)
    local v217 = {
        Murderer = Color3.new(1, 0, 0),
        Sheriff = Color3.new(0, 0, 1),
        Innocent = Color3.new(0, 1, 0),
    }
    local _ScreenGui = Instance.new('ScreenGui', _LocalPlayer7.PlayerGui)
    local _TextLabel2 = Instance.new('TextLabel', _ScreenGui)

    _TextLabel2.Size = UDim2.new(0.5, 0, 0.1, 0)
    _TextLabel2.Position = UDim2.new(0.25, 0, 0.4, 0)
    _TextLabel2.Text = p216
    _TextLabel2.TextScaled = true
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Font = Enum.Font.Fantasy
    _TextLabel2.TextStrokeTransparency = 0
    _TextLabel2.TextStrokeColor3 = Color3.new(0, 0, 0)
    _TextLabel2.TextColor3 = v217[p216]

    wait(1)
    _ScreenGui:Destroy()
end
local function u222()
    u215 = _ReplicatedStorage2:FindFirstChild('GetPlayerData', true):InvokeServer()

    local _Role = u215[_LocalPlayer7.Name].Role

    if _Role == 'Murderer' or (_Role == 'Sheriff' or _Role == 'Innocent') then
        u220(_Role)
    end
end

_Visuals:CreateToggle({
    Name = 'Early Roles',
    CurrentValue = false,
    Flag = 'Toggle1',
    Callback = function(p223)
        if p223 then
            updateRoleConnection = _RunService2.RenderStepped:Connect(u222)
        elseif updateRoleConnection then
            updateRoleConnection:Disconnect()
        end
    end,
})
_Visuals:CreateSection('Better Performance')
_Visuals:CreateToggle({
    Name = 'Remove Knife and Gun Display',
    CurrentValue = false,
    Flag = 'Toggle1',
    Callback = function(p224)
        if p224 == true then
            _G.r3thimprovefps = true

            while _G.r3thimprovefps do
                local v225, v226, v227 = pairs(workspace:GetDescendants())

                while true do
                    local v228

                    v227, v228 = v225(v226, v227)

                    if v227 == nil then
                        break
                    end
                    if v228.Name ~= 'Pet' then
                        if v228.Name ~= 'KnifeDisplay' then
                            if v228.Name == 'GunDisplay' then
                                v228:Destroy()
                            end
                        else
                            v228:Destroy()
                        end
                    else
                        v228:Destroy()
                    end
                end

                wait(10)
            end
        end
        if p224 == false then
            _G.r3thimprovefps = false

            wait()
        end
    end,
})

_G.r3thremovedecals = false

_Visuals:CreateToggle({
    Name = 'Remove Decals',
    CurrentValue = false,
    Flag = 'Toggle1',
    Callback = function(p229)
        if p229 == true then
            _G.r3thremovedecals = true

            workspace.ChildAdded:Connect(function(p230)
                wait()

                if _G.r3thremovedecals == true and p230.Name == 'Spray' then
                    p230:Destroy()
                    wait()
                end
            end)
        end
        if p229 == false then
            _G.r3thremovedecals = false

            wait()
        end
    end,
})
_World:CreateSection('Teleports')
_World:CreateButton({
    Name = 'Lobby',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-108.04826354980469, 138.34988403320313, 44.17262649536133)
    end,
})
_World:CreateButton({
    Name = 'Voting Area',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-108.5022201538086, 140.69989013671875, 83.28791809082031)
    end,
})

local u231 = {
    Bank2 = CFrame.new(-1690.4061279296875, 22.199838638305664, -951.4534912109375),
    BioLab = CFrame.new(-4192.08740234375, 35.095394134521484, 460.15704345703125),
    Factory = CFrame.new(-3354.25, 27.85502052307129, 1391.8026123046875),
    Hospital3 = CFrame.new(-688.3023681640625, 20.30002784729004, -2678.230224609375),
    Hotel = CFrame.new(1890.1318359375, 8.199942588806152, 869.2552490234375),
    House2 = CFrame.new(1536.351318359375, 35.80088806152344, -1074.702880859375),
    Mansion2 = CFrame.new(-981.7781372070313, 17.40009880065918, -1971.6483154296875),
    MilBase = CFrame.new(-3385.1298828125, 15.456457138061523, 2988.390625),
    nSOffice = CFrame.new(300.28521728515625, 26.006328582763672, 2392.3662109375),
    Office3 = CFrame.new(94.03734588623047, 49.703670501708984, -3051.67041015625),
    PoliceStation = CFrame.new(-2869.74609375, 41.10031509399414, 265.38165283203125),
    ResearchFacility = CFrame.new(360.1957702636719, 36.0999755859375, -107.99964904785156),
    Workplace = CFrame.new(3127.547607421875, 17.224634170532227, -514.2977905273438),
    Lobby = CFrame.new(-108.04826354980469, 138.34988403320313, 44.17262649536133),
}
local u232 = {
    Bank2 = CFrame.new(-1657.433349609375, 55.1998291015625, -894.1311645507813),
    BioLab = CFrame.new(-4281.05224609375, 77.2977294921875, 513.7952270507813),
    Factory = CFrame.new(-3396.335205078125, 72.9106216430664, 1395.3807373046875),
    Hospital3 = CFrame.new(-701.52197265625, 53.100040435791016, -2679.240966796875),
    Hotel = CFrame.new(1845.1964111328125, 42.99995040893555, 842.2034301757813),
    House2 = CFrame.new(1499.271728515625, 63.80094528198242, -1143.742431640625),
    Mansion2 = CFrame.new(-902.5350952148438, 29.500106811523438, -1906.47314453125),
    MilBase = CFrame.new(-3308.32421875, 125.00634765625, 2854.347900390625),
    nSOffice = CFrame.new(360.3828125, 66.00631713867188, 2420.55908203125),
    Office3 = CFrame.new(155.65457153320313, 73.00385284423828, -2992.73974609375),
    PoliceStation = CFrame.new(-2934.41357421875, 72.90029907226563, 263.7356262207031),
    ResearchFacility = CFrame.new(435.5243225097656, 64.59996032714844, -78.25444793701172),
    Workplace = CFrame.new(3159.590087890625, 44.20138931274414, -571.6121215820313),
    Lobby = CFrame.new(-107.46256256103516, 223.2144012451172, 22.349220275878906),
}

function teleportToLocation(p233)
    local v234, v235, v236 = pairs(p233)

    while true do
        local v237

        v236, v237 = v234(v235, v236)

        if v236 == nil then
            break
        end
        if workspace:FindFirstChild(v236) then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v237

            if v236 == 'Mansion2' then
                local v238, v239, v240 = pairs(workspace.Mansion2:GetDescendants())

                while true do
                    local v241

                    v240, v241 = v238(v239, v240)

                    if v240 == nil then
                        break
                    end
                    if v241.Name == 'GlitchProof' then
                        v241:Destroy()
                    end
                end
            end

            break
        end
    end
end

_World:CreateButton({
    Name = 'Map',
    Callback = function()
        teleportToLocation(u231)
    end,
})
_World:CreateButton({
    Name = 'Above Map',
    Callback = function()
        teleportToLocation(u232)
    end,
})

local function u251(p242)
    local _ReplicatedStorage3 = game:GetService('ReplicatedStorage')
    local _Players4 = game:GetService('Players')
    local v245 = _ReplicatedStorage3:FindFirstChild('GetPlayerData', true):InvokeServer()
    local v246, v247, v248 = pairs(v245)

    while true do
        local v249

        v248, v249 = v246(v247, v248)

        if v248 == nil then
            break
        end
        if v249.Role == p242 then
            local v250 = _Players4:FindFirstChild(v248)

            if v250 then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(v250.Character.HumanoidRootPart.Position)

                wait()
            end

            break
        end
    end
end

_World:CreateButton({
    Name = 'Murderer',
    Callback = function()
        _G.tpmurd0 = game:GetService('RunService').RenderStepped:Connect(function()
            u251('Murderer')
            wait(5)
        end)

        wait()
        _G.tpmurd0:Disconnect()
        wait()
    end,
})
_World:CreateButton({
    Name = 'Sheriff',
    Callback = function()
        _G.tpsheriff0 = game:GetService('RunService').RenderStepped:Connect(function()
            u251('Sheriff')
            u251('Hero')
            wait(5)
        end)

        wait()
        _G.tpsheriff0:Disconnect()
        wait()
    end,
})
_World:CreateSection('Spectating')
_World:CreateButton({
    Name = 'Stop Spectating',
    Callback = function()
        local _Workspace2 = game:GetService('Workspace')
        local _LocalPlayer8 = game:GetService('Players').LocalPlayer

        if _LocalPlayer8 and _LocalPlayer8.Character then
            _Workspace2.CurrentCamera.CameraSubject = _LocalPlayer8.Character
            _Workspace2.CurrentCamera.CameraType = Enum.CameraType.Custom
        end
    end,
})
_World:CreateButton({
    Name = 'View Murder',
    Callback = function()
        local v264 = game:GetService('RunService').RenderStepped:Connect(function()
            local _ReplicatedStorage4 = game:GetService('ReplicatedStorage')
            local _Players5 = game:GetService('Players')
            local _Workspace3 = game:GetService('Workspace')
            local _ = _Players5.LocalPlayer
            local _CurrentCamera = _Workspace3.CurrentCamera
            local v258 = _ReplicatedStorage4:FindFirstChild('GetPlayerData', true):InvokeServer()
            local v259, v260, v261 = pairs(v258)

            while true do
                local v262

                v261, v262 = v259(v260, v261)

                if v261 == nil then
                    break
                end
                if v262.Role == 'Murderer' then
                    local v263 = _Players5:FindFirstChild(v261)

                    if v263 and v263.Character then
                        _CurrentCamera.CameraSubject = v263.Character
                        _CurrentCamera.CameraType = Enum.CameraType.Custom
                    end

                    wait()
                end
            end

            wait(5)
        end)

        wait()
        v264:Disconnect()
        wait()
    end,
})
_World:CreateButton({
    Name = 'View Sheriff',
    Callback = function()
        local v276 = game:GetService('RunService').RenderStepped:Connect(function()
            local _ReplicatedStorage5 = game:GetService('ReplicatedStorage')
            local _Players6 = game:GetService('Players')
            local _Workspace4 = game:GetService('Workspace')
            local _ = _Players6.LocalPlayer
            local _CurrentCamera2 = _Workspace4.CurrentCamera
            local v269 = _ReplicatedStorage5:FindFirstChild('GetPlayerData', true):InvokeServer()
            local v270, v271, v272 = pairs(v269)

            while true do
                local v273

                v272, v273 = v270(v271, v272)

                if v272 == nil then
                    break
                end

                local v274

                if v273.Role == 'Sheriff' or v273.Role == 'Hero' then
                    v274 = v272
                else
                    v274 = nil
                end
                if v274 then
                    local v275 = _Players6:FindFirstChild(v274)

                    if v275 and v275.Character then
                        _CurrentCamera2.CameraSubject = v275.Character
                        _CurrentCamera2.CameraType = Enum.CameraType.Custom

                        wait()
                    end
                end
            end

            wait(5)
        end)

        wait()
        v276:Disconnect()
        wait()
    end,
})
_World:CreateSection('Miscellaneous')
_World:CreateButton({
    Name = 'Expose Roles',
    Callback = function()
        stopmessagemurd = false
        _G.murdchatcheck = game:GetService('RunService').RenderStepped:Connect(function()
            MurdName = 'nil'

            local _ReplicatedStorage6 = game:GetService('ReplicatedStorage')
            local _Players7 = game:GetService('Players')

            game:GetService('RunService')

            local _ = _Players7.LocalPlayer
            local v279 = _ReplicatedStorage6:FindFirstChild('GetPlayerData', true):InvokeServer()
            local v280, v281, v282 = pairs(v279)

            while true do
                local v283

                v282, v283 = v280(v281, v282)

                if v282 == nil then
                    break
                end
                if v283.Role == 'Murderer' then
                    Murder = v282
                    MurdName = v282

                    if stopmessagemurd == false then
                        local v284 = {
                            'Murderer Is: ' .. MurdName,
                            'normalchat',
                        }

                        game:GetService('ReplicatedStorage').DefaultChatSystemChatEvents.SayMessageRequest:FireServer(unpack(v284))
                    end
                end
            end

            stopmessagemurd = true

            wait(5)
        end)

        wait()
        _G.murdchatcheck:Disconnect()
        wait()

        stopmessagesheriff = false
        _G.sheriffchatcheck = game:GetService('RunService').RenderStepped:Connect(function()
            SheriffName = 'nil'

            local _ReplicatedStorage7 = game:GetService('ReplicatedStorage')
            local _Players8 = game:GetService('Players')

            game:GetService('RunService')

            local _ = _Players8.LocalPlayer
            local v287 = _ReplicatedStorage7:FindFirstChild('GetPlayerData', true):InvokeServer()
            local v288, v289, v290 = pairs(v287)

            while true do
                local v291

                v290, v291 = v288(v289, v290)

                if v290 == nil then
                    break
                end
                if v291.Role == 'Sheriff' then
                    u35 = v290
                    SheriffName = v290

                    if stopmessagesheriff == false then
                        local v292 = {
                            'Sheriff Is: ' .. SheriffName,
                            'normalchat',
                        }

                        game:GetService('ReplicatedStorage').DefaultChatSystemChatEvents.SayMessageRequest:FireServer(unpack(v292))
                    end
                end
            end

            stopmessagesheriff = true

            wait(5)
        end)

        wait()
        _G.sheriffchatcheck:Disconnect()
        wait()
    end,
})
_World:CreateToggle({
    Name = 'Remove Barriers',
    CurrentValue = false,
    Flag = 'Toggle1',
    Callback = function(p293)
        if p293 == true then
            _G.loopremovebarriers = true

            while _G.loopremovebarriers do
                local v294, v295, v296 = pairs(workspace:GetDescendants())

                while true do
                    local v297

                    v296, v297 = v294(v295, v296)

                    if v296 == nil then
                        break
                    end
                    if v297.Name == 'GlitchProof' then
                        v297:Destroy()
                    end
                end

                local v298, v299, v300 = pairs(workspace:GetDescendants())

                while true do
                    local v301

                    v300, v301 = v298(v299, v300)

                    if v300 == nil then
                        break
                    end
                    if v301.Name == 'InvisWalls' then
                        v301:Destroy()
                    end
                end

                wait(5)
            end
        end
        if p293 == false then
            _G.loopremovebarriers = false

            wait()
        end
    end,
})

function XrayOn(p302)
    local v303, v304, v305 = pairs(p302:GetChildren())

    while true do
        local v306

        v305, v306 = v303(v304, v305)

        if v305 == nil then
            break
        end
        if v306:IsA('BasePart') and not v306.Parent:FindFirstChild('Humanoid') then
            v306.LocalTransparencyModifier = 0.75
        end

        XrayOn(v306)
    end
end
function XrayOff(p307)
    local v308, v309, v310 = pairs(p307:GetChildren())

    while true do
        local v311

        v310, v311 = v308(v309, v310)

        if v310 == nil then
            break
        end
        if v311:IsA('BasePart') and not v311.Parent:FindFirstChild('Humanoid') then
            v311.LocalTransparencyModifier = 0
        end

        XrayOff(v311)
    end
end

_World:CreateToggle({
    Name = 'X-Ray',
    CurrentValue = false,
    Flag = 'Toggle1',
    Callback = function(p312)
        getgenv().Xray = p312

        if getgenv().Xray then
            XrayOn(game.Workspace)
        else
            XrayOff(game.Workspace)
        end
    end,
})
_World:CreateToggle({
    Name = 'See DeadChat',
    CurrentValue = false,
    Flag = 'Toggle1',
    Callback = function(p313)
        if p313 == true then
            _G.R3THSEEDEADCHAT = true
        end
        if p313 == false then
            _G.R3THSEEDEADCHAT = false
        end
    end,
})
_Perks:CreateSection('Traps')

local u314 = false

function looptrapall0()
    while u314 do
        wait(0.01)

        local v315 = game.Players:GetPlayers()
        local v316 = v315[math.random(1, #v315)]
        local v317 = {
            CFrame.new(v316.Character.Head.Position),
        }

        game:GetService('ReplicatedStorage'):WaitForChild('TrapSystem'):WaitForChild('PlaceTrap'):InvokeServer(unpack(v317))
    end
end

_Perks:CreateToggle({
    Name = 'Trap All',
    CurrentValue = false,
    Flag = 'Toggle1',
    Callback = function(p318)
        u314 = p318

        if u314 then
            looptrapall0()
        end
    end,
})

local u319 = false
local u320 = 14

function trapNearbyPlayers()
    while u319 do
        wait(0.01)

        local _Character = game.Players.LocalPlayer.Character

        if not _Character then
            return
        end

        local _Position2 = _Character.PrimaryPart.Position
        local v323, v324, v325 = pairs(game.Players:GetPlayers())

        while true do
            local v326

            v325, v326 = v323(v324, v325)

            if v325 == nil then
                break
            end
            if v326 ~= game.Players.LocalPlayer then
                local _Character2 = v326.Character

                if _Character2 and (_Position2 - _Character2.PrimaryPart.Position).Magnitude <= u320 then
                    local v328 = {
                        CFrame.new(_Character2.Head.Position),
                    }

                    game:GetService('ReplicatedStorage'):WaitForChild('TrapSystem'):WaitForChild('PlaceTrap'):InvokeServer(unpack(v328))
                    wait(1)
                end
            end
        end
    end
end

_Perks:CreateToggle({
    Name = 'Trap Nearby Players',
    CurrentValue = false,
    Flag = 'Toggle2',
    Callback = function(p329)
        u319 = p329

        if u319 then
            trapNearbyPlayers()
        end
    end,
})

local u330 = nil

function placeTrapAtPosition(p331)
    local v332 = {
        CFrame.new(p331.X, p331.Y, p331.Z),
    }

    game:GetService('ReplicatedStorage'):WaitForChild('TrapSystem'):WaitForChild('PlaceTrap'):InvokeServer(unpack(v332))
end
function trapCoins()
    local _CoinContainer = workspace:FindFirstChild('CoinContainer', true)

    if _CoinContainer then
        local v334, v335, v336 = ipairs(_CoinContainer:GetChildren())

        while true do
            local v337

            v336, v337 = v334(v335, v336)

            if v336 == nil then
                break
            end
            if v337.Name == 'Coin_Server' then
                placeTrapAtPosition(v337.Position)
            end
        end

        function onCoinAdded(p338)
            if p338.Name == 'Coin_Server' then
                placeTrapAtPosition(p338.Position)
            end
        end

        u330 = _CoinContainer.ChildAdded:Connect(onCoinAdded)
    end
end

_Perks:CreateToggle({
    Name = 'Auto-Trap at Coin Locations',
    CurrentValue = false,
    Flag = 'ToggleAutoTrapAtCoins',
    Callback = function(p339)
        if p339 then
            trapCoins()
        elseif u330 then
            u330:Disconnect()

            u330 = nil
        end
    end,
})

local _Players9 = game:GetService('Players')
local _ReplicatedStorage8 = game:GetService('ReplicatedStorage')
local _LocalPlayer9 = _Players9.LocalPlayer
local u343 = _LocalPlayer9.Character or _LocalPlayer9.CharacterAdded:Wait()

function placeTrapBehindPlayer()
    local _HumanoidRootPart = u343:FindFirstChild('HumanoidRootPart')

    if _HumanoidRootPart then
        local v345 = _HumanoidRootPart.Position - _HumanoidRootPart.CFrame.lookVector * 2
        local v346 = {
            CFrame.new(v345),
        }

        _ReplicatedStorage8:WaitForChild('TrapSystem'):WaitForChild('PlaceTrap'):InvokeServer(unpack(v346))
    end
end

local u347 = false
local u348 = false

function checkWalking()
    if u343.Humanoid.MoveDirection.Magnitude <= 0 then
        u347 = false
    elseif not u347 then
        u347 = true

        placeTrapBehindPlayer()
    end
end

_Perks:CreateToggle({
    Name = 'Trap Trail',
    CurrentValue = false,
    Flag = 'PlaceTrapToggle',
    Callback = function(p349)
        u348 = p349

        if p349 then
            u343.Humanoid.Running:Connect(checkWalking)
        else
            u347 = false
        end
    end,
})
u343.Humanoid.Running:Connect(checkWalking)

local _Players10 = game:GetService('Players')
local _ReplicatedStorage9 = game:GetService('ReplicatedStorage')

local function u354(p352)
    local v353 = {
        CFrame.new(p352.X, p352.Y, p352.Z),
    }

    _ReplicatedStorage9:WaitForChild('TrapSystem'):WaitForChild('PlaceTrap'):InvokeServer(unpack(v353))
end

_Perks:CreateKeybind({
    Name = 'Place Trap',
    CurrentKeybind = 'X',
    HoldToInteract = false,
    Flag = 'PlaceTrapKeybind',
    Callback = function(p355)
        if not p355 then
            u354(_Players10.LocalPlayer:GetMouse().Hit.Position)
        end
    end,
})
_Perks:CreateSection('Fake Gun')
_Perks:CreateButton({
    Name = 'Equip All Guns',
    Callback = function()
        local _LocalPlayer10 = game.Players.LocalPlayer
        local _Backpack = _LocalPlayer10:FindFirstChild('Backpack')

        if _Backpack then
            local v358, v359, v360 = pairs(_Backpack:GetChildren())

            while true do
                local v361

                v360, v361 = v358(v359, v360)

                if v360 == nil then
                    break
                end
                if v361:IsA('Tool') and v361.Name ~= 'Emotes' then
                    v361.Parent = _LocalPlayer10.Character or _LocalPlayer10
                end
            end
        else
            warn('Backpack not found for', _LocalPlayer10.Name)
        end
    end,
})

local u362 = false
local u363 = nil

local function u365()
    if u362 then
        game:GetService('ReplicatedStorage').Remotes.Gameplay.FakeGun:FireServer(unpack({true}))

        local v364 = game.Players.LocalPlayer.Backpack:FindFirstChildOfClass('Tool') or game.Players.LocalPlayer.Character:FindFirstChildOfClass('Tool')

        if v364 then
            v364.Parent = workspace
        end
    end
end

_Perks:CreateToggle({
    Name = 'Loop Drop Guns',
    CurrentValue = false,
    Flag = 'ToggleGunDrop',
    Callback = function(p366)
        u362 = p366

        if p366 then
            u363 = game:GetService('RunService').Stepped:Connect(u365)
        else
            if u363 then
                u363:Disconnect()

                u363 = nil
            end

            wait(0.2)
            DeleteAllBackpackGuns()
        end
    end,
})

local u367 = 350

_Perks:CreateInput({
    Name = 'Number of Guns',
    PlaceholderText = 'Enter number of guns',
    RemoveTextAfterFocusLost = false,
    Callback = function(p368)
        local v369 = tonumber(p368)

        if v369 and 0 < v369 then
            if u367 < v369 then
                u1:Notify({
                    Title = 'Notify!',
                    Content = 'Too many guns! Please enter a number less than or equal to ' .. u367,
                    Duration = 6.5,
                    Image = 4483362458,
                    Actions = {
                        Ignore = {
                            Name = 'Okay!',
                            Callback = function()
                                print('The user understood the gun limit!')
                            end,
                        },
                    },
                })

                return
            end

            for _ = 1, v369 do
                game:GetService('ReplicatedStorage').Remotes.Gameplay.FakeGun:FireServer(unpack({true}))
                wait()
            end
        else
            u1:Notify({
                Title = 'Notify!',
                Content = 'Please enter a number',
                Duration = 6.5,
                Image = 4483362458,
                Actions = {
                    Ignore = {
                        Name = 'Okay!',
                        Callback = function()
                            print('The user tapped Okay!')
                        end,
                    },
                },
            })
        end
    end,
})
_Roles:CreateSection('Innocent')

local _CheckingGunDropstatus = _Roles:CreateLabel('Checking GunDrop status...')

coroutine.wrap(function()
    while wait(1) do
        if workspace:FindFirstChild('GunDrop') then
            _CheckingGunDropstatus:Set('Gun Dropped')
        else
            _CheckingGunDropstatus:Set('Gun Not Dropped')
        end
    end
end)()

local _ReplicatedStorage10 = game:GetService('ReplicatedStorage')
local _RunService3 = game:GetService('RunService')
local u373 = nil
local u374 = _Roles:CreateParagraph({
    Title = 'Current Roles',
    Content = 'Fetching roles...',
})

_RunService3.RenderStepped:connect(function()
    u373 = _ReplicatedStorage10:FindFirstChild('GetPlayerData', true):InvokeServer()

    local v375, v376, v377 = pairs(u373)
    local v378 = false
    local v379 = 'N/A'
    local v380 = 'N/A'
    local v381 = 'N/A'

    while true do
        local v382

        v377, v382 = v375(v376, v377)

        if v377 == nil then
            break
        end
        if v382.Role ~= 'Murderer' then
            if v382.Role ~= 'Sheriff' then
                if v382.Role == 'Hero' then
                    v381 = v377
                    v378 = true
                end
            else
                v380 = v377
                v378 = true
            end
        else
            v379 = v377
            v378 = true
        end
    end

    if v378 then
        u374:Set({
            Title = 'Current Roles',
            Content = 'Murderer: ' .. v379 .. '\nSheriff: ' .. v380 .. '\nHero: ' .. v381,
        })
    else
        u374:Set({
            Title = 'Game Status',
            Content = "The game hasn't started or roles are not yet assigned.",
        })
    end
end)
_Roles:CreateButton({
    Name = 'Check for Murderer',
    Callback = function()
        local v383 = game:GetService('Players'):GetPlayers()
        local v384, v385, v386 = ipairs(v383)

        while true do
            local v387

            v386, v387 = v384(v385, v386)

            if v386 == nil then
                break
            end

            local _Character3 = v387.Character

            if _Character3 then
                _Character3 = v387.Character:FindFirstChild('Knife')
            end

            local _Backpack2 = v387.Backpack

            if _Backpack2 then
                _Backpack2 = v387.Backpack:FindFirstChild('Knife')
            end
            if _Character3 or _Backpack2 then
                local v390 = u1
                local _Notify = v390.Notify
                local v392 = {
                    Title = 'Murderer Alert!',
                    Content = v387.Name .. ' is the murderer!',
                    Duration = 6.5,
                    Image = 4483362458,
                    Actions = {
                        Ignore = {
                            Name = 'Okay!',
                            Callback = function()
                                print('The user acknowledged the Knife alert!')
                            end,
                        },
                    },
                }

                _Notify(v390, v392)
            end
        end
    end,
})
_Roles:CreateButton({
    Name = 'Check for Sheriff',
    Callback = function()
        local v393 = game:GetService('Players'):GetPlayers()
        local v394, v395, v396 = ipairs(v393)

        while true do
            local v397

            v396, v397 = v394(v395, v396)

            if v396 == nil then
                break
            end

            local _Character4 = v397.Character

            if _Character4 then
                _Character4 = v397.Character:FindFirstChild('Gun')
            end

            local _Backpack3 = v397.Backpack

            if _Backpack3 then
                _Backpack3 = v397.Backpack:FindFirstChild('Gun')
            end
            if _Character4 or _Backpack3 then
                local v400 = u1
                local _Notify2 = v400.Notify
                local v402 = {
                    Title = 'Sheriff Alert!',
                    Content = v397.Name .. ' is the sheriff!',
                    Duration = 6.5,
                    Image = 4483362458,
                    Actions = {
                        Ignore = {
                            Name = 'Okay!',
                            Callback = function()
                                print('The user acknowledged the Gun alert!')
                            end,
                        },
                    },
                }

                _Notify2(v400, v402)
            end
        end
    end,
})

local _Players11 = game:GetService('Players')
local _Workspace5 = game:GetService('Workspace')
local _LocalPlayer11 = _Players11.LocalPlayer

_Roles:CreateKeybind({
    Name = 'Teleport to Gun',
    CurrentKeybind = 'U',
    HoldToInteract = false,
    Flag = 'Keybind1',
    Callback = function(p406)
        if not p406 then
            local _GunDrop2 = _Workspace5:FindFirstChild('GunDrop')

            if _GunDrop2 then
                local _Character5 = _LocalPlayer11.Character

                if _Character5 and _Character5:FindFirstChild('HumanoidRootPart') then
                    _Character5.HumanoidRootPart.CFrame = _GunDrop2.CFrame
                end
            else
                print('GunDrop not found in Workspace!')
            end
        end
    end,
})

local _Players12 = game:GetService('Players')
local _Workspace6 = game:GetService('Workspace')
local _RunService4 = game:GetService('RunService')
local _LocalPlayer12 = _Players12.LocalPlayer
local u413 = 20
local u414 = {}

function IsAlive(p415)
    local v416, v417, v418 = pairs(u414)

    while true do
        local v419

        v418, v419 = v416(v417, v418)

        if v418 == nil then
            break
        end
        if p415.Name == v418 then
            return not (v419.Killed or v419.Dead)
        end
    end
end

local function u422(p420, p421)
    return (p420 - p421).Magnitude
end
local function u427()
    local _GunDrop3 = _Workspace6:FindFirstChild('GunDrop')

    if _GunDrop3 then
        local _Position3 = _GunDrop3.Position
        local _Murderer = u414.Murderer

        if _Murderer then
            local v426 = _Players12:FindFirstChild(_Murderer)

            if v426 and (v426.Character and (v426.Character.PrimaryPart and (u413 < u422(v426.Character.PrimaryPart.Position, _Position3) and IsAlive(_LocalPlayer12)))) then
                _LocalPlayer12.Character:SetPrimaryPartCFrame(_GunDrop3.CFrame)
            end
        end
    end
end

_RunService4.Stepped:Connect(function()
    u427()
    wait(1)
end)
_Roles:CreateSection('Sheriff')
_Roles:CreateToggle({
    Name = 'Silent aim',
    CurrentValue = getgenv().SheriffAim or false,
    Flag = 'SheriffAimToggleFlag',
    Callback = function(p428)
        getgenv().SheriffAim = p428

        print(getgenv().SheriffAim)
    end,
})
_Roles:CreateSlider({
    Name = 'Accuracy',
    Range = {0, 200},
    Increment = 1,
    Suffix = '%',
    CurrentValue = getgenv().GunAccuracy or 25,
    Flag = 'GunAccuracySliderFlag',
    Callback = function(p429)
        getgenv().GunAccuracy = tonumber(p429) or 25
    end,
})
_Roles:CreateSection('Murderer')

local u430 = tick()

function getKnifeFromClient()
    return _LocalPlayer5.Backpack:FindFirstChild('Knife') or _LocalPlayer5.Character:FindFirstChild('Knife')
end
function isPlayerValid(p431)
    local v432

    if p431 == _LocalPlayer5 then
        v432 = false
    else
        v432 = p431.Character
    end

    return v432
end
function attackPlayer(p433, p434)
    local _HumanoidRootPart2 = p433.Character.HumanoidRootPart

    _VirtualUser:ClickButton1(Vector2.new())
    firetouchinterest(_HumanoidRootPart2, p434.Handle, 1)
    firetouchinterest(_HumanoidRootPart2, p434.Handle, 0)

    u430 = tick()
end

_Roles:CreateKeybind({
    Name = 'Kill all',
    CurrentKeybind = 'J',
    HoldToInteract = false,
    Flag = 'KillAllKeybind',
    Callback = function(_)
        pcall(function()
            local v436 = getKnifeFromClient()

            if v436 then
                if v436.Parent.Name == 'Backpack' then
                    u150:EquipTool(v436)
                end
                if v436:IsA('Tool') then
                    local v437 = _Players12
                    local v438, v439, v440 = ipairs(v437:GetPlayers())

                    while true do
                        local v441

                        v440, v441 = v438(v439, v440)

                        if v440 == nil then
                            break
                        end
                        if isPlayerValid(v441) then
                            attackPlayer(v441, v436)
                        end
                    end
                end
            end
        end)
    end,
})
_Settings:CreateSection('Tools')
_Settings:CreateLabel('UI Open/Close: K')

local _TeleportService = game:GetService('TeleportService')

function rejoinServer()
    _TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, _Players12.LocalPlayer)
end

_Settings:CreateButton({
    Name = 'Rejoin Server',
    Callback = function()
        local v443 = u1
        local _Notify3 = v443.Notify
        local v445 = {
            Title = 'Rejoin Server',
            Content = 'Are you sure you want to rejoin the server?',
            Duration = 6.5,
            Image = 4483362458,
        }
        local v446 = {
            Ignore = {
                Name = 'Okay!',
                Callback = function()
                    print('Attempting to rejoin the server...')
                    rejoinServer()
                end,
            },
        }

        v445.Actions = v446

        _Notify3(v443, v445)
    end,
})

function switchServer()
    _TeleportService:Teleport(game.PlaceId, _Players12.LocalPlayer)
end

SwitchServerButton = _Settings:CreateButton({
    Name = 'Switch Server',
    Callback = function()
        local v447 = u1
        local _Notify4 = v447.Notify
        local v449 = {
            Title = 'Switch Server',
            Content = 'Are you sure you want to switch to a different server?',
            Duration = 6.5,
            Image = 4483362458,
        }
        local v450 = {
            Ignore = {
                Name = 'Okay!',
                Callback = function()
                    print('Attempting to switch server...')
                    switchServer()
                end,
            },
        }

        v449.Actions = v450

        _Notify4(v447, v449)
    end,
})

_Settings:CreateToggle({
    Name = 'Disable 3D Rendering',
    CurrentValue = true,
    Flag = 'Toggle3DRendering',
    Callback = function(p451)
        _RunService4:Set3dRenderingEnabled(p451)
    end,
})
_Settings:CreateSection('Exploit Protection')

local u455 = setmetatable({}, {
    __index = function(p452, p453)
        local v454 = game:GetService(p453)

        if v454 then
            p452[p453] = v454
        end

        return v454
    end,
})
local _LocalPlayer13 = u455.Players.LocalPlayer
local u457 = {}
local u458 = {}

function PlayerAdded(p459)
    local u460 = false
    local u461 = nil
    local u462 = nil

    local function v464(p463)
        u461 = p463

        repeat
            wait()

            u462 = p463:FindFirstChild('HumanoidRootPart')
        until u462

        u460 = false
    end

    v464(p459.Character or p459.CharacterAdded:Wait())
    p459.CharacterAdded:Connect(v464)

    local v470 = u455.RunService.Heartbeat:Connect(function()
        if u461 and (u461:IsDescendantOf(workspace) and u462 and (u462:IsDescendantOf(u461) and (u462.AssemblyAngularVelocity.Magnitude > 50 or u462.AssemblyLinearVelocity.Magnitude > 100))) then
            if u460 == false then
                game.StarterGui:SetCore('ChatMakeSystemMessage', {
                    Text = 'Fling Exploit detected, Player: ' .. tostring(p459),
                    Color = Color3.fromRGB(255, 200, 0),
                })
            end

            u460 = true

            local v465 = u461
            local v466, v467, v468 = ipairs(v465:GetDescendants())

            while true do
                local v469

                v468, v469 = v466(v467, v468)

                if v468 == nil then
                    break
                end
                if v469:IsA('BasePart') then
                    v469.CanCollide = false
                    v469.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
                    v469.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                    v469.CustomPhysicalProperties = PhysicalProperties.new(0, 0, 0)
                end
            end

            u462.CanCollide = false
            u462.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
            u462.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            u462.CustomPhysicalProperties = PhysicalProperties.new(0, 0, 0)
        end
    end)

    table.insert(u458, v470)
end
function LocalPlayerCheck()
    pcall(function()
        local _PrimaryPart = _LocalPlayer13.Character.PrimaryPart

        if _PrimaryPart.AssemblyLinearVelocity.Magnitude > 250 or _PrimaryPart.AssemblyAngularVelocity.Magnitude > 250 then
            _PrimaryPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
            _PrimaryPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            _PrimaryPart.CFrame = LastPosition

            game.StarterGui:SetCore('ChatMakeSystemMessage', {
                Text = 'You were flung. Neutralizing velocity.',
                Color = Color3.fromRGB(255, 0, 0),
            })
        elseif _PrimaryPart.AssemblyLinearVelocity.Magnitude < 50 or _PrimaryPart.AssemblyAngularVelocity.Magnitude > 50 then
            LastPosition = _PrimaryPart.CFrame
        end
    end)
end

local u472 = false

_Settings:CreateToggle({
    Name = 'Anti Fling',
    CurrentValue = u472,
    Flag = 'Toggle1',
    Callback = function(p473)
        u472 = p473

        if u472 then
            local v474, v475, v476 = ipairs(u455.Players:GetPlayers())

            while true do
                local v477

                v476, v477 = v474(v475, v476)

                if v476 == nil then
                    break
                end
                if v477 ~= _LocalPlayer13 then
                    local v478 = u455.Players.PlayerAdded:Connect(PlayerAdded)

                    table.insert(u457, v478)
                    PlayerAdded(v477)
                end
            end

            local v479 = u455.RunService.Heartbeat:Connect(LocalPlayerCheck)

            table.insert(u458, v479)
        else
            local v480, v481, v482 = ipairs(u457)

            while true do
                local v483

                v482, v483 = v480(v481, v482)

                if v482 == nil then
                    break
                end

                v483:Disconnect()
            end

            local v484, v485, v486 = ipairs(u458)

            while true do
                local v487

                v486, v487 = v484(v485, v486)

                if v486 == nil then
                    break
                end

                v487:Disconnect()
            end

            u457 = {}
            u458 = {}
        end
    end,
})
_ReplicatedStorage10.UpdatePlayerData.OnClientEvent:Connect(function()
    u32 = false
end)

local u488 = nil

u488 = hookmetamethod(game, '__namecall', function(p489, ...)
    local v490 = getnamecallmethod()
    local v491 = {...}

    if not checkcaller() and (typeof(p489) == 'Instance' and (p489.Name == 'ShootGun' and (v490 == 'InvokeServer' and (getgenv().SheriffAim and (getgenv().GunAccuracy and u34))))) then
        local v492 = _Players12[tostring(u34)]

        if v492 and v492.Character then
            local _PrimaryPart2 = v492.Character.PrimaryPart

            if _PrimaryPart2 and _PrimaryPart2.AssemblyLinearVelocity then
                local _AssemblyLinearVelocity = _PrimaryPart2.AssemblyLinearVelocity

                v491[2] = _PrimaryPart2.Position + _AssemblyLinearVelocity * Vector3.new(getgenv().GunAccuracy / 200, 0, getgenv().GunAccuracy / 200)
            end
        end
    end

    return u488(p489, unpack(v491))
end)

local u495 = nil

u495 = hookmetamethod(game, '__namecall', function(p496, ...)
    local v497 = getnamecallmethod()
    local v498 = {...}

    if not checkcaller() and (tostring(v497) == 'InvokeServer' and tostring(p496) == 'GetChance') then
        wait(13)

        u34 = GetMurderer()
        u35 = GetSheriff()
        u32 = true
    end

    return u495(p496, unpack(v498))
end)
_G.R3THSEEDEADCHAT = false
mt = getrawmetatable(game)
old = mt.__namecall

setreadonly(mt, false)

mt.__namecall = newcclosure(function(p499, ...)
    local v500 = {...}

    if getnamecallmethod() == 'InvokeServer' and (p499.Name == 'GetChance' and _G.R3THSEEDEADCHAT == true) then
        game.ReplicatedStorage.DefaultChatSystemChatEvents.SayMessageRequest:FireServer('/join dead', 'alive')
        print('dead chat')
    end

    return old(p499, unpack(v500))
end)

function DeleteAllBackpackGuns()
    local v501, v502, v503 = pairs(game.Players.LocalPlayer.Backpack:GetChildren())

    while true do
        local v504

        v503, v504 = v501(v502, v503)

        if v503 == nil then
            break
        end
        if v504.Name ~= 'Emotes' and (v504.Name ~= 'Knife' and (v504.Name ~= 'Gun' and (v504.Name ~= 'Pizza' and (v504.Name ~= 'ChocolateMilk' and (v504.Name ~= 'IceCream' and (v504.Name ~= 'Teddy' and (v504.Name ~= 'FakeBomb' and (v504.Name ~= 'Fireflies' and (v504.Name ~= 'GGSign' and (v504.Name ~= 'SprayPaint' and (v504.Name ~= 'EggToy2023' and v504.Name ~= 'BeachBall2023'))))))))))) then
            v504:Remove()
        end
    end

    task.wait()
end
