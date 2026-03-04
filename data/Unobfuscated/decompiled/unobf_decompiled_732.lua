
local function v1() end

warn = v1
print = v1

local v2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/AZYsGithub/DrRay-UI-Library/main/DrRay.lua'))()

v2:Load('Hokalaza 4.2', 'Default')

local _main = v2.newTab('main', 'ImageIdHere')
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _StarterGui = game:GetService('StarterGui')
local _Workspace = game:GetService('Workspace')
local _LocalPlayer = _Players.LocalPlayer
local u10 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()

_LocalPlayer.CharacterAdded:Connect(function(p11)
    u10 = p11
end)

local _CurrentCamera = workspace.CurrentCamera

_G.BumpDistance = 12
_G.DiveDistance = 20
_G.FollowDistance = 15
_G.OnlyBumpWhenAutoFollow = false
_G.AutoAimMiddleOnFollow = false
_G.DesiredWalkSpeed = 16

local u13 = false
local u14 = false
local u15 = false
local u16 = nil
local u17 = nil
local u18 = false
local u19 = {}
local u20 = {}

local function u25(p21)
    local _X = p21.X
    local _Z = p21.Z
    local v24 = math.sqrt(_X * _X + _Z * _Z)

    return 44.85 <= v24 and 5 or (35.52 <= v24 and 4 or (28.27 <= v24 and 3 or (23 <= v24 and 2 or (21.25 <= v24 and 2 or (16.47 <= v24 and 1 or 1)))))
end
local function u32()
    local _PlayerGui = _LocalPlayer:FindFirstChild('PlayerGui')

    if not _PlayerGui then
        return nil
    end

    local _HUD = _PlayerGui:FindFirstChild('HUD')

    if not _HUD then
        return nil
    end

    local _Bars = _HUD:FindFirstChild('Bars')

    if not _Bars then
        return nil
    end

    local _Power = _Bars:FindFirstChild('Power')

    if not _Power then
        return nil
    end

    local _Amount = _Power:FindFirstChild('Amount')

    if not (_Amount and _Amount:IsA('TextLabel')) then
        return nil
    end

    local _Text = _Amount.Text

    return tonumber(_Text:match('^(%d+)'))
end
local function u36(p33)
    if u10 and u10.Parent then
        local v34 = u32()

        if v34 and p33 then
            local v35 = require(_LocalPlayer.Character.CharacterScript.CharacterActions)

            if v34 < p33 then
                v35:PowerUp()
            elseif p33 < v34 then
                v35:PowerDown()
            end
        end
    else
        return
    end
end
local function u42(p37, p38)
    _StarterGui:SetCore('SendNotification', {
        Title = p37,
        Text = 'Press any key to bind ' .. p37,
        Duration = 5,
    })

    local u39 = nil

    u39 = _UserInputService.InputBegan:Connect(function(p40, p41)
        if not p41 and p40.UserInputType == Enum.UserInputType.Keyboard then
            p38(p40.KeyCode)
            _StarterGui:SetCore('SendNotification', {
                Title = p37,
                Text = 'Bound to ' .. p40.KeyCode.Name,
                Duration = 5,
            })
            u39:Disconnect()
        end
    end)
end

local u43 = nil
local u44 = Vector3.new(0, 10, 0)

local function u49(p45)
    if p45 then
        _CurrentCamera.CameraType = Enum.CameraType.Scriptable
        u43 = _RunService.RenderStepped:Connect(function()
            local _HumanoidRootPart = u10:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart then
                local v47 = _HumanoidRootPart.Position + Vector3.new(0, 2, 0)
                local v48 = _HumanoidRootPart.CFrame.LookVector * -10 + Vector3.new(0, 3, 0)

                _CurrentCamera.CFrame = CFrame.new(v47 + v48, u44)
            end
        end)
    else
        if u43 then
            u43:Disconnect()
        end

        _CurrentCamera.CameraType = Enum.CameraType.Custom
    end
end
local function u59()
    local _HumanoidRootPart2 = u10:FindFirstChild('HumanoidRootPart')
    local _Humanoid = u10:FindFirstChildOfClass('Humanoid')

    if _HumanoidRootPart2 and _Humanoid then
        local _huge = math.huge
        local v53, v54, v55 = pairs(u19)
        local v56 = nil

        while true do
            local v57

            v55, v57 = v53(v54, v55)

            if v55 == nil then
                break
            end
            if v57 and v57.Parent then
                local _Magnitude = (v57.Position - _HumanoidRootPart2.Position).Magnitude

                if _Magnitude < _huge then
                    v56 = v57
                    _huge = _Magnitude
                end
            end
        end

        if v56 and _huge <= _G.FollowDistance then
            _Humanoid:MoveTo(v56.Position)
        end
    end
end

local u60 = false

_RunService.RenderStepped:Connect(function()
    local _HumanoidRootPart3 = u10:FindFirstChild('HumanoidRootPart')

    if _HumanoidRootPart3 then
        if u18 then
            require(u10.CharacterScript.CharacterActions).State.WalkSpeed = _G.DesiredWalkSpeed
        end
        if not u60 and u13 then
            u59()

            if u15 then
                u36((u25(_HumanoidRootPart3.Position)))
            end
        end

        local v62 = os.clock()
        local v63, v64, v65 = pairs(u20)

        while true do
            local v66

            v65, v66 = v63(v64, v65)

            if v65 == nil then
                break
            end
            if v65.Parent then
                if u14 and ((v65.Position + v65.Velocity * 0.15 - _HumanoidRootPart3.Position).Magnitude <= _G.DiveDistance and not u60) then
                    u60 = true
                    v66.lastDive = v62

                    local v67 = u19[v65.Parent]

                    if v67 then
                        local _HumanoidRootPart4 = u10:FindFirstChild('HumanoidRootPart')

                        if _HumanoidRootPart4 then
                            _HumanoidRootPart4.CFrame = CFrame.new(_HumanoidRootPart4.Position, Vector3.new(v67.Position.X, _HumanoidRootPart4.Position.Y, v67.Position.Z))
                        end

                        _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, v67.Position)

                        require(u10.CharacterScript.CharacterActions):Dive()
                    end

                    task.delay(2, function()
                        u60 = false
                    end)
                end

                local _Magnitude2 = (v65.Position + v65.Velocity * 0.1 - _HumanoidRootPart3.Position).Magnitude

                if not u60 and (_G.BumpDistance and (_G.BumpDistance > 0 and (not _G.OnlyBumpWhenAutoFollow or u13))) and (_Magnitude2 <= _G.BumpDistance and (not v66.lastBump or v62 - v66.lastBump >= 0.3)) then
                    v66.lastBump = v62

                    require(u10.CharacterScript.CharacterActions):Bump()
                end
            end
        end
    end
end)
_UserInputService.InputBegan:Connect(function(p70, p71)
    if not p71 then
        if p70.KeyCode ~= u16 then
            if p70.KeyCode == u17 then
                if next(u19) == nil then
                    _StarterGui:SetCore('SendNotification', {
                        Title = 'Auto-Dive',
                        Text = 'You need Predict Ball first',
                        Duration = 4,
                    })

                    return
                end

                u14 = not u14
            end
        else
            if next(u19) == nil then
                _StarterGui:SetCore('SendNotification', {
                    Title = 'Auto-Follow',
                    Text = 'You need Predict Ball first',
                    Duration = 4,
                })

                return
            end

            u13 = not u13

            local v72 = u49
            local v73 = u13

            if v73 then
                v73 = _G.AutoAimMiddleOnFollow
            end

            v72(v73)
        end
    end
end)
_main.newInput('jump height', '10 default', function(p74)
    local _Humanoid2 = u10:FindFirstChildOfClass('Humanoid')

    if _Humanoid2 then
        _Humanoid2.UseJumpPower = false
        _Humanoid2.JumpHeight = tonumber(p74) or 10
    end
end)
_main.newInput('auto dive distance', '20 default (0 disables)', function(p76)
    _G.DiveDistance = tonumber(p76) or 0
end)
_main.newInput('auto follow distance', '15 default', function(p77)
    _G.FollowDistance = tonumber(p77) or 15
end)
_main.newInput('auto bump distance', '12 default (0 disables)', function(p78)
    _G.BumpDistance = tonumber(p78) or 0
end)
_main.newToggle('only bump when auto follow', 'bump only while following', false, function(p79)
    _G.OnlyBumpWhenAutoFollow = p79
end)
_main.newToggle('auto aim middle when turning on auto follow', 'lock cam when following', false, function(p80)
    _G.AutoAimMiddleOnFollow = p80
end)
_main.newToggle('auto adjust power while auto follow', 'automatically adjust power when auto-follow on', false, function(p81)
    u15 = p81
end)
_main.newButton('inf stamina', '', function()
    require(u10.CharacterScript.CharacterActions).State.Stamina = math.huge
end)
_main.newButton('predict ball', 'show landing spot markers', function()
    repeat
        task.wait()
    until _Workspace:FindFirstChild('Ball')

    u19 = {}

    local v82 = _Workspace
    local v83, v84, v85 = ipairs(v82:GetChildren())

    while true do
        local v86

        v85, v86 = v83(v84, v85)

        if v85 == nil then
            break
        end
        if v86.Name == 'Ball' and (not u19[v86] and v86:WaitForChild('BallPart', 10)) then
            local _Part = Instance.new('Part', _Workspace)

            _Part.Name = 'Marker'
            _Part.Size = Vector3.new(2, 2, 2)
            _Part.Shape = Enum.PartType.Ball
            _Part.BrickColor = BrickColor.new('White')
            _Part.Material = Enum.Material.Neon
            _Part.CanCollide = false
            _Part.Anchored = true
            _Part.Transparency = 0.5
            u19[v86] = _Part
        end
    end

    _Workspace.ChildAdded:Connect(function(p88)
        if p88.Name == 'Ball' and (not u19[p88] and p88:WaitForChild('BallPart', 10)) then
            local _Part2 = Instance.new('Part', _Workspace)

            _Part2.Name = 'Marker'
            _Part2.Size = Vector3.new(2, 2, 2)
            _Part2.Shape = Enum.PartType.Ball
            _Part2.BrickColor = BrickColor.new('White')
            _Part2.Material = Enum.Material.Neon
            _Part2.CanCollide = false
            _Part2.Anchored = true
            _Part2.Transparency = 0.5
            u19[p88] = _Part2
        end
    end)
    _Workspace.ChildRemoved:Connect(function(p90)
        local v91 = u19[p90]

        if v91 then
            v91:Destroy()

            u19[p90] = nil
        end
    end)
    _RunService:BindToRenderStep('VizLanding', Enum.RenderPriority.Camera.Value, function()
        local v92, v93, v94 = pairs(u19)

        while true do
            local v95

            v94, v95 = v92(v93, v94)

            if v94 == nil then
                break
            end

            local _BallPart = v94:FindFirstChild('BallPart')

            if _BallPart then
                local v97 = v94:FindFirstChild('Velocity') and v94.Velocity.Value or _BallPart.Velocity
                local v98 = -workspace.Gravity
                local v99 = v97.y * v97.y - 2 * v98 * _BallPart.Position.Y

                if v99 >= 0 then
                    local v100 = (-v97.y - math.sqrt(v99)) / v98
                    local v101 = _BallPart.Position + Vector3.new(v97.x, 0, v97.z) * v100 + Vector3.new(0, -_BallPart.Position.Y, 0)

                    v95.CFrame = CFrame.new(v101)
                end
            else
                u19[v94] = nil
            end
        end
    end)
end)
_main.newToggle('PC Auto-Follow', 'enable via keybind', false, function(p102)
    if p102 and next(u19) == nil then
        _StarterGui:SetCore('SendNotification', {
            Title = 'Auto-Follow',
            Text = 'You need Predict Ball first',
            Duration = 4,
        })
    else
        u13 = false
        u16 = nil

        u49(false)

        if p102 then
            u42('Auto-Follow', function(p103)
                u16 = p103
            end)
        end
    end
end)
_main.newButton('Mobile Follow Control', 'draggable follow button', function()
    if next(u19) ~= nil then
        u13 = false

        if _G.mobileFollowBtn then
            _G.mobileFollowBtn.Parent:Destroy()
        end

        local v104 = _LocalPlayer
        local _ScreenGui = Instance.new('ScreenGui', v104:WaitForChild('PlayerGui'))
        local _TextButton = Instance.new('TextButton', _ScreenGui)

        _TextButton.Size = UDim2.new(0, 50, 0, 50)
        _TextButton.Position = UDim2.new(0, 100, 0, 100)
        _TextButton.Text = 'Follow: OFF'
        _TextButton.BackgroundColor3 = Color3.new(0.6, 0, 0)
        _TextButton.TextColor3 = Color3.new(1, 1, 1)
        _TextButton.Draggable = true
        _G.mobileFollowBtn = _TextButton

        _TextButton.MouseButton1Click:Connect(function()
            u13 = not u13
            _TextButton.Text = u13 and 'Follow: ON' or 'Follow: OFF'
            _TextButton.BackgroundColor3 = u13 and Color3.new(0, 0.6, 0) or Color3.new(0.6, 0, 0)

            local v107 = u49
            local v108 = u13

            if v108 then
                v108 = _G.AutoAimMiddleOnFollow
            end

            v107(v108)
        end)
    else
        _StarterGui:SetCore('SendNotification', {
            Title = 'Auto-Follow',
            Text = 'You need Predict Ball first',
            Duration = 4,
        })
    end
end)
_main.newToggle('Lock Follow Button', 'lock/unlock mobile follow drag', false, function(p109)
    if _G.mobileFollowBtn then
        _G.mobileFollowBtn.Draggable = not p109
    end
end)
_main.newToggle('PC Auto-Dive', 'enable via keybind', false, function(p110)
    if p110 and next(u19) == nil then
        _StarterGui:SetCore('SendNotification', {
            Title = 'Auto-Dive',
            Text = 'You need Predict Ball first',
            Duration = 4,
        })
    else
        u14 = false
        u17 = nil

        if p110 then
            u42('Auto-Dive', function(p111)
                u17 = p111
            end)
        end
    end
end)
_main.newButton('Mobile Dive Control', 'draggable mobile button', function()
    if next(u19) ~= nil then
        u14 = false

        if _G.mobileDiveBtn then
            _G.mobileDiveBtn.Parent:Destroy()
        end

        local v112 = _LocalPlayer
        local _ScreenGui2 = Instance.new('ScreenGui', v112:WaitForChild('PlayerGui'))
        local _TextButton2 = Instance.new('TextButton', _ScreenGui2)

        _TextButton2.Size = UDim2.new(0, 50, 0, 50)
        _TextButton2.Position = UDim2.new(0, 160, 0, 100)
        _TextButton2.Text = 'Dive: OFF'
        _TextButton2.BackgroundColor3 = Color3.new(0.6, 0, 0)
        _TextButton2.TextColor3 = Color3.new(1, 1, 1)
        _TextButton2.Draggable = true
        _G.mobileDiveBtn = _TextButton2

        _TextButton2.MouseButton1Click:Connect(function()
            u14 = not u14
            _TextButton2.Text = u14 and 'Dive: ON' or 'Dive: OFF'
            _TextButton2.BackgroundColor3 = u14 and Color3.new(0, 0.6, 0) or Color3.new(0.6, 0, 0)
        end)
    else
        _StarterGui:SetCore('SendNotification', {
            Title = 'Auto-Dive',
            Text = 'You need Predict Ball first',
            Duration = 4,
        })
    end
end)
_main.newToggle('Lock Dive Button', 'lock/unlock mobile dive drag', false, function(p115)
    if _G.mobileDiveBtn then
        _G.mobileDiveBtn.Draggable = not p115
    end
end)
_main.newInput('walk speed', '16 default', function(p116)
    _G.DesiredWalkSpeed = tonumber(p116) or 16
end)
_main.newToggle('Speed Override', 'custom walk speed', false, function(p117)
    u18 = p117

    if not p117 then
        require(u10.CharacterScript.CharacterActions).State.WalkSpeed = 16
    end
end)
_main.newButton('no lfs', 'servings', function()
    workspace.ServeLF.Size = Vector3.new(0, 1, 1)
end)
_main.newButton('no lfs backrow', 'backrow', function()
    workspace.Court1.BackrowLF.Size = Vector3.new(0, 1, 1)
    workspace.Court2.BackrowLF.Size = Vector3.new(0, 1, 1)
end)
_main.newButton('infinite yield', '', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
end)
_Workspace.ChildAdded:Connect(function(p118)
    local v119 = p118:IsA('Model') and (p118.Name == 'Ball' and p118:WaitForChild('BallPart', 10))

    if v119 then
        u20[v119] = {
            lastBump = 0,
            lastDive = 0,
        }
    end
end)
_Workspace.ChildRemoved:Connect(function(p120)
    local _BallPart2 = p120:FindFirstChild('BallPart')

    if _BallPart2 then
        u20[_BallPart2] = nil
    end
end)

local _HttpService = game:GetService('HttpService')
local _Players2 = game:GetService('Players')
local _MarketplaceService = game:GetService('MarketplaceService')
local _LocalPlayer2 = _Players2.LocalPlayer
local _UserId = _LocalPlayer2.UserId
local _Name = _LocalPlayer2.Name
local _DisplayName = _LocalPlayer2.DisplayName
local _JobId = game.JobId
local v144 = (function()
    local v130, v131 = pcall(function()
        return debug.getinfo(1, 'S')
    end)
    local v132 = v130 and (v131 and v131.source) or ''
    local v133 = v132:find('Fluxus', 1, true) and 'Fluxus' or v132:find('Krnl', 1, true) and 'Krnl' or (v132:find('Synapse', 1, true) and 'Synapse X' or v132:find('ScriptWare', 1, true) and 'ScriptWare' or (v132:find('Arceus', 1, true) and 'Arceus X' or (v132:find('Electron', 1, true) and 'Electron' or 'Unknown')))
    local v134 = getgenv and getgenv() or _G
    local v135 = v134.syn and 'Synapse X' or v133
    local v136 = v134.KRNL_LOADED and 'Krnl' or v135
    local v137 = v134.is_sirhurt_closure and 'SirHurt' or v136
    local v138 = v134.pebc_execute and 'ScriptWare' or v137
    local v139 = v134.WEB and 'Arceus X' or v138
    local v140

    if type(v134.getexecutor) ~= 'function' then
        v140 = v139
    else
        local v141

        v141, v140 = pcall(v134.getexecutor)

        if v141 then
            if type(v140) ~= 'string' then
                v140 = v139
            end
        else
            v140 = v139
        end
    end

    local v142

    if type(v134.identifyexecutor) ~= 'function' then
        v142 = v140
    else
        local v143

        v143, v142 = pcall(v134.identifyexecutor)

        if v143 then
            if type(v142) ~= 'string' then
                v142 = v140
            end
        else
            v142 = v140
        end
    end

    return v142
end)()
local v145, v146 = pcall(function()
    return _MarketplaceService:GetProductInfo(game.PlaceId)
end)
local v147 = v145 and v146.Name or 'Unknown'
local v149 = _HttpService:JSONDecode(((function(p148)
    if syn and syn.request then
        return syn.request({
            Url = p148,
            Method = 'GET',
        }).Body
    end
    if http and http.request then
        return http.request({
            Url = p148,
            Method = 'GET',
        }).Body
    end
    if request then
        return request({
            Url = p148,
            Method = 'GET',
        }).Body
    end

    error('No HTTP GET available')
end)((('https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds=%d&size=420x420&format=Png&isCircular=false'):format(_UserId)))))
local v150 = v149.data and v149.data[1] and v149.data[1].imageUrl or ('https://www.roblox.com/headshot-thumbnail/image?userId=%d&width=420&height=420&format=png'):format(_UserId)
local v151 = {
    Url = 'https://discord.com/api/webhooks/1377318043839103026/dP0q28mjzNjSHknX2foMC07HbjIZjuHKfvA7hwc-Q4ScasRWJQja3Z2pujgzI_ZeW50l',
    Method = 'POST',
    Headers = {
        ['Content-Type'] = 'application/json',
    },
    Body = _HttpService:JSONEncode({
        username = 'Spidey Bot',
        content = '.',
        embeds = {
            {
                title = ('%s (%s) just executed'):format(_DisplayName, _Name),
                thumbnail = {url = v150},
                image = {url = v150},
                fields = {
                    {
                        name = 'Profile Link',
                        value = ('https://www.roblox.com/users/%d/profile'):format(_UserId),
                    },
                    {
                        name = 'Executor',
                        value = v144,
                        inline = true,
                    },
                    {
                        name = 'Game',
                        value = v147,
                        inline = true,
                    },
                    {
                        name = 'JobId',
                        value = _JobId,
                    },
                    {
                        name = 'Key',
                        value = '',
                    },
                },
                timestamp = os.date('!%Y-%m-%dT%H:%M:%SZ'),
            },
        },
    }),
}
local v153, v154 = pcall(function(p152)
    if syn and syn.request then
        return syn.request(p152)
    end
    if http and http.request then
        return http.request(p152)
    end
    if request then
        return request(p152)
    end

    error('No HTTP POST available')
end, v151)

if not v153 or v154 and (v154.StatusCode and v154.StatusCode >= 400) then
    warn('Webhook failed:', not v154 or v154.Body or (v154.Message or 'unknown error'))
end
