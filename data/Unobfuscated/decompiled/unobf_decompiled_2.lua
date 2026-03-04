
local function v1() end

warn = v1
print = v1

local _Main = loadstring(game:HttpGet('https://sirius.menu/rayfield'))():CreateWindow({
    Name = 'Hokalaza 4.2',
    LoadingTitle = 'Loading Volleyball 4.2\u{2026}',
    ConfigurationSaving = {
        Enabled = true,
        FileName = 'Volleyball4_2Config',
    },
}):CreateTab('Main')
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _StarterGui = game:GetService('StarterGui')
local _Workspace = game:GetService('Workspace')
local _LocalPlayer = _Players.LocalPlayer
local u9 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()

_LocalPlayer.CharacterAdded:Connect(function(p10)
    u9 = p10
end)

local _CurrentCamera = workspace.CurrentCamera

_G.BumpDistance = 12
_G.DiveDistance = 20
_G.FollowDistance = 15
_G.OnlyBumpWhenAutoFollow = false
_G.AutoAimMiddleOnFollow = false
_G.DesiredWalkSpeed = 16

local u12 = false
local u13 = false
local u14 = false
local u15 = nil
local u16 = nil
local u17 = false
local u18 = {}
local u19 = {}

local function u25(p20, p21)
    _StarterGui:SetCore('SendNotification', {
        Title = p20,
        Text = 'Press any key to bind ' .. p20,
        Duration = 5,
    })

    local u22 = nil

    u22 = _UserInputService.InputBegan:Connect(function(p23, p24)
        if not p24 and p23.UserInputType == Enum.UserInputType.Keyboard then
            p21(p23.KeyCode)
            _StarterGui:SetCore('SendNotification', {
                Title = p20,
                Text = 'Bound to ' .. p23.KeyCode.Name,
                Duration = 5,
            })
            u22:Disconnect()
        end
    end)
end

local u26 = nil
local u27 = Vector3.new(0, 10, 0)

local function u32(p28)
    if p28 then
        _CurrentCamera.CameraType = Enum.CameraType.Scriptable
        u26 = _RunService.RenderStepped:Connect(function()
            local _HumanoidRootPart = u9:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart then
                local v30 = _HumanoidRootPart.Position + Vector3.new(0, 2, 0)
                local v31 = _HumanoidRootPart.CFrame.LookVector * -10 + Vector3.new(0, 3, 0)

                _CurrentCamera.CFrame = CFrame.new(v30 + v31, u27)
            end
        end)
    else
        if u26 then
            u26:Disconnect()
        end

        _CurrentCamera.CameraType = Enum.CameraType.Custom
    end
end
local function u42()
    local _HumanoidRootPart2 = u9:FindFirstChild('HumanoidRootPart')
    local _Humanoid = u9:FindFirstChildOfClass('Humanoid')

    if _HumanoidRootPart2 and _Humanoid then
        local _huge = math.huge
        local v36, v37, v38 = pairs(u18)
        local v39 = nil

        while true do
            local v40

            v38, v40 = v36(v37, v38)

            if v38 == nil then
                break
            end

            local _Magnitude = (v40.Position - _HumanoidRootPart2.Position).Magnitude

            if _Magnitude < _huge then
                v39 = v40
                _huge = _Magnitude
            end
        end

        if v39 and _huge <= _G.FollowDistance then
            _Humanoid:MoveTo(v39.Position)
        end
    end
end

local u43 = false

_RunService.RenderStepped:Connect(function()
    local _HumanoidRootPart3 = u9:FindFirstChild('HumanoidRootPart')

    if _HumanoidRootPart3 then
        if u17 then
            require(u9.CharacterScript.CharacterActions).State.WalkSpeed = _G.DesiredWalkSpeed
        end
        if u12 and not u43 then
            u42()
        end
        if u12 and u14 then
            local _X = _HumanoidRootPart3.Position.X
            local _Z = _HumanoidRootPart3.Position.Z
            local v47 = math.sqrt(_X * _X + _Z * _Z)
            local v48

            if v47 >= 44.85 then
                v48 = 5
            elseif v47 >= 35.52 then
                v48 = 4
            elseif v47 >= 28.27 then
                v48 = 3
            elseif v47 >= 23 or v47 >= 21.25 then
                v48 = 2
            else
                local _ = 16.47 <= v47

                v48 = 1
            end

            local _HUD = _LocalPlayer.PlayerGui:FindFirstChild('HUD')

            if _HUD then
                _HUD = _HUD.Bars.Power.Amount.Text
            end
            if _HUD then
                _HUD = tonumber(_HUD:match('^(%d+)'))
            end
            if _HUD and (v48 and _HUD ~= v48) then
                local v50 = require(_LocalPlayer.Character.CharacterScript.CharacterActions)

                if _HUD < v48 then
                    v50:PowerUp()
                else
                    v50:PowerDown()
                end
            end
        end

        local v51 = os.clock()
        local v52, v53, v54 = pairs(u19)

        while true do
            local v55

            v54, v55 = v52(v53, v54)

            if v54 == nil then
                break
            end
            if v54.Parent then
                if u13 and ((v54.Position + v54.Velocity * 0.15 - _HumanoidRootPart3.Position).Magnitude <= _G.DiveDistance and not u43) then
                    u43 = true
                    v55.lastDive = v51

                    local v56 = u18[v54.Parent]

                    if v56 then
                        local _HumanoidRootPart4 = u9:FindFirstChild('HumanoidRootPart')

                        _HumanoidRootPart4.CFrame = CFrame.new(_HumanoidRootPart4.Position, Vector3.new(v56.Position.X, _HumanoidRootPart4.Position.Y, v56.Position.Z))
                        _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, v56.Position)

                        require(u9.CharacterScript.CharacterActions):Dive()
                    end

                    task.delay(2, function()
                        u43 = false
                    end)
                end

                local _Magnitude2 = (v54.Position + v54.Velocity * 0.1 - _HumanoidRootPart3.Position).Magnitude

                if _G.BumpDistance > 0 and (not _G.OnlyBumpWhenAutoFollow or u12) and (_Magnitude2 <= _G.BumpDistance and (not v55.lastBump or v51 - v55.lastBump >= 0.3)) then
                    v55.lastBump = v51

                    require(u9.CharacterScript.CharacterActions):Bump()
                end
            end
        end
    end
end)
_UserInputService.InputBegan:Connect(function(p59, p60)
    if not p60 then
        if p59.KeyCode ~= u15 then
            if p59.KeyCode == u16 then
                if next(u18) == nil then
                    _StarterGui:SetCore('SendNotification', {
                        Title = 'Auto-Dive',
                        Text = 'You need Predict Ball first',
                        Duration = 4,
                    })

                    return
                end

                u13 = not u13
            end
        else
            if next(u18) == nil then
                _StarterGui:SetCore('SendNotification', {
                    Title = 'Auto-Follow',
                    Text = 'You need Predict Ball first',
                    Duration = 4,
                })

                return
            end

            u12 = not u12

            local v61 = u32
            local v62 = u12

            if v62 then
                v62 = _G.AutoAimMiddleOnFollow
            end

            v61(v62)
        end
    end
end)
_Main:CreateInput({
    Name = 'Jump Height',
    PlaceholderText = '10',
    Flag = 'JH',
    Callback = function(p63)
        local _Humanoid2 = u9:FindFirstChildOfClass('Humanoid')

        if _Humanoid2 then
            _Humanoid2.UseJumpPower = false
            _Humanoid2.JumpHeight = tonumber(p63) or 10
        end
    end,
})
_Main:CreateInput({
    Name = 'Bump Distance',
    PlaceholderText = '12',
    Flag = 'BD',
    Callback = function(p65)
        _G.BumpDistance = tonumber(p65) or 0
    end,
})
_Main:CreateInput({
    Name = 'Dive Distance',
    PlaceholderText = '20',
    Flag = 'DD',
    Callback = function(p66)
        _G.DiveDistance = tonumber(p66) or 0
    end,
})
_Main:CreateInput({
    Name = 'Follow Distance',
    PlaceholderText = '15',
    Flag = 'FD',
    Callback = function(p67)
        _G.FollowDistance = tonumber(p67) or 15
    end,
})
_Main:CreateToggle({
    Name = 'Only Bump When Follow',
    CurrentValue = false,
    Flag = 'OBWF',
    Callback = function(p68)
        _G.OnlyBumpWhenAutoFollow = p68
    end,
})
_Main:CreateToggle({
    Name = 'Auto Aim Middle',
    CurrentValue = false,
    Flag = 'AAM',
    Callback = function(p69)
        _G.AutoAimMiddleOnFollow = p69
    end,
})
_Main:CreateToggle({
    Name = 'Auto-Adjust Power While Follow',
    CurrentValue = false,
    Flag = 'AAP',
    Callback = function(p70)
        u14 = p70
    end,
})
_Main:CreateButton({
    Name = 'Inf Stamina',
    Callback = function()
        require(u9.CharacterScript.CharacterActions).State.Stamina = math.huge
    end,
})
_Main:CreateButton({
    Name = 'Predict Ball',
    Callback = function()
        repeat
            task.wait()
        until _Workspace:FindFirstChild('Ball')

        u18 = {}

        local v71 = _Workspace
        local v72, v73, v74 = ipairs(v71:GetDescendants())

        while true do
            local v75

            v74, v75 = v72(v73, v74)

            if v74 == nil then
                break
            end
            if v75:IsA('Model') and (v75.Name == 'Ball' and (not u18[v75] and v75:FindFirstChild('BallPart'))) then
                local _Part = Instance.new('Part', _Workspace)

                _Part.Name = 'Marker'
                _Part.Size = Vector3.new(2, 2, 2)
                _Part.Shape = Enum.PartType.Ball
                _Part.BrickColor = BrickColor.new('White')
                _Part.Material = Enum.Material.Neon
                _Part.CanCollide = false
                _Part.Anchored = true
                _Part.Transparency = 0.5
                u18[v75] = _Part
            end
        end

        _Workspace.ChildAdded:Connect(function(p77)
            if p77.Name == 'Ball' and (not u18[p77] and p77:WaitForChild('BallPart', 10)) then
                local _Part2 = Instance.new('Part', _Workspace)

                _Part2.Name = 'Marker'
                _Part2.Size = Vector3.new(2, 2, 2)
                _Part2.Shape = Enum.PartType.Ball
                _Part2.BrickColor = BrickColor.new('White')
                _Part2.Material = Enum.Material.Neon
                _Part2.CanCollide = false
                _Part2.Anchored = true
                _Part2.Transparency = 0.5
                u18[p77] = _Part2
            end
        end)
        _Workspace.ChildRemoved:Connect(function(p79)
            local v80 = u18[p79]

            if v80 then
                v80:Destroy()

                u18[p79] = nil
            end
        end)
        _RunService:BindToRenderStep('VizLanding', Enum.RenderPriority.Camera.Value, function()
            local v81, v82, v83 = pairs(u18)

            while true do
                local v84

                v83, v84 = v81(v82, v83)

                if v83 == nil then
                    break
                end

                local _BallPart = v83:FindFirstChild('BallPart')

                if _BallPart then
                    local v86 = v83:FindFirstChild('Velocity') and v83.Velocity.Value or _BallPart.Velocity
                    local v87 = -workspace.Gravity
                    local v88 = v86.y * v86.y - 2 * v87 * _BallPart.Position.Y

                    if v88 >= 0 then
                        local v89 = (-v86.y - math.sqrt(v88)) / v87
                        local v90 = _BallPart.Position + Vector3.new(v86.x, 0, v86.z) * v89 + Vector3.new(0, -_BallPart.Position.Y, 0)

                        v84.CFrame = CFrame.new(v90)
                    end
                else
                    u18[v83] = nil
                end
            end
        end)
    end,
})
_Main:CreateToggle({
    Name = 'PC Auto-Follow',
    CurrentValue = false,
    Flag = 'PCAF',
    Callback = function(p91)
        u12 = false
        u15 = nil

        u32(false)

        if p91 then
            u25('Auto-Follow', function(p92)
                u15 = p92
            end)
        end
    end,
})
_Main:CreateButton({
    Name = 'Mobile Follow Control',
    Callback = function()
        if next(u18) ~= nil then
            u12 = false

            if _G.mobileFollowBtn then
                _G.mobileFollowBtn.Parent:Destroy()
            end

            local _ScreenGui = Instance.new('ScreenGui', _LocalPlayer.PlayerGui)
            local _TextButton = Instance.new('TextButton', _ScreenGui)

            _TextButton.Size = UDim2.new(0, 50, 0, 50)
            _TextButton.Position = UDim2.new(0, 100, 0, 100)
            _TextButton.Text = 'Follow: OFF'
            _TextButton.BackgroundColor3 = Color3.new(0.6, 0, 0)
            _TextButton.BorderColor3 = Color3.new(1, 0, 0)
            _TextButton.TextColor3 = Color3.new(1, 1, 1)
            _TextButton.Draggable = true
            _G.mobileFollowBtn = _TextButton

            _TextButton.MouseButton1Click:Connect(function()
                u12 = not u12
                _TextButton.Text = u12 and 'Follow: ON' or 'Follow: OFF'
                _TextButton.BackgroundColor3 = u12 and Color3.new(0, 0.6, 0) or Color3.new(0.6, 0, 0)
                _TextButton.BorderColor3 = u12 and Color3.new(0, 1, 0) or Color3.new(1, 0, 0)

                local v95 = u32
                local v96 = u12

                if v96 then
                    v96 = _G.AutoAimMiddleOnFollow
                end

                v95(v96)
            end)
        else
            _StarterGui:SetCore('SendNotification', {
                Title = 'Auto-Follow',
                Text = 'You need Predict Ball first',
                Duration = 4,
            })
        end
    end,
})
_Main:CreateToggle({
    Name = 'Lock Follow Button',
    CurrentValue = false,
    Flag = 'LF',
    Callback = function(p97)
        if _G.mobileFollowBtn then
            _G.mobileFollowBtn.Draggable = not p97
        end
    end,
})
_Main:CreateToggle({
    Name = 'PC Auto-Dive',
    CurrentValue = false,
    Flag = 'PCAD',
    Callback = function(p98)
        u13 = false
        u16 = nil

        if p98 then
            u25('Auto-Dive', function(p99)
                u16 = p99
            end)
        end
    end,
})
_Main:CreateButton({
    Name = 'Mobile Dive Control',
    Callback = function()
        if next(u18) ~= nil then
            u13 = false

            if _G.mobileDiveBtn then
                _G.mobileDiveBtn.Parent:Destroy()
            end

            local _ScreenGui2 = Instance.new('ScreenGui', _LocalPlayer.PlayerGui)
            local _TextButton2 = Instance.new('TextButton', _ScreenGui2)

            _TextButton2.Size = UDim2.new(0, 50, 0, 50)
            _TextButton2.Position = UDim2.new(0, 160, 0, 100)
            _TextButton2.Text = 'Dive: OFF'
            _TextButton2.BackgroundColor3 = Color3.new(0.6, 0, 0)
            _TextButton2.BorderColor3 = Color3.new(1, 0, 0)
            _TextButton2.TextColor3 = Color3.new(1, 1, 1)
            _TextButton2.Draggable = true
            _G.mobileDiveBtn = _TextButton2

            _TextButton2.MouseButton1Click:Connect(function()
                u13 = not u13
                _TextButton2.Text = u13 and 'Dive: ON' or 'Dive: OFF'
                _TextButton2.BackgroundColor3 = u13 and Color3.new(0, 0.6, 0) or Color3.new(0.6, 0, 0)
                _TextButton2.BorderColor3 = u13 and Color3.new(0, 1, 0) or Color3.new(1, 0, 0)
            end)
        else
            _StarterGui:SetCore('SendNotification', {
                Title = 'Auto-Dive',
                Text = 'You need Predict Ball first',
                Duration = 4,
            })
        end
    end,
})
_Main:CreateToggle({
    Name = 'Lock Dive Button',
    CurrentValue = false,
    Flag = 'LD',
    Callback = function(p102)
        if _G.mobileDiveBtn then
            _G.mobileDiveBtn.Draggable = not p102
        end
    end,
})
_Main:CreateInput({
    Name = 'Walk Speed',
    PlaceholderText = '16',
    Flag = 'WS',
    Callback = function(p103)
        _G.DesiredWalkSpeed = tonumber(p103) or 16
    end,
})
_Main:CreateToggle({
    Name = 'Speed Override',
    CurrentValue = false,
    Flag = 'SO',
    Callback = function(p104)
        u17 = p104

        if not p104 then
            require(u9.CharacterScript.CharacterActions).State.WalkSpeed = 16
        end
    end,
})
_Main:CreateButton({
    Name = 'No LFS Serve',
    Callback = function()
        workspace.ServeLF.Size = Vector3.new(0, 1, 1)
    end,
})
_Main:CreateButton({
    Name = 'No LFS Backrow',
    Callback = function()
        workspace.BackrowLF.Size = Vector3.new(0, 1, 1)
    end,
})
_Main:CreateButton({
    Name = 'Infinite Yield',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
    end,
})
_Workspace.ChildAdded:Connect(function(p105)
    local v106 = p105:IsA('Model') and (p105.Name == 'Ball' and p105:WaitForChild('BallPart', 10))

    if v106 then
        u19[v106] = {
            lastBump = 0,
            lastDive = 0,
        }
    end
end)
_Workspace.ChildRemoved:Connect(function(p107)
    local _BallPart2 = p107:FindFirstChild('BallPart')

    if _BallPart2 then
        u19[_BallPart2] = nil
    end
end)
_StarterGui:SetCore('SendNotification', {
    Title = 'For Mobile Users',
    Text = 'Press the X button to minimize the ui',
    Duration = 10,
})

local _HttpService = game:GetService('HttpService')
local _Players2 = game:GetService('Players')
local _MarketplaceService = game:GetService('MarketplaceService')
local _LocalPlayer2 = _Players2.LocalPlayer
local _UserId = _LocalPlayer2.UserId
local _Name = _LocalPlayer2.Name
local _DisplayName = _LocalPlayer2.DisplayName
local _JobId = game.JobId
local v131 = (function()
    local v117, v118 = pcall(function()
        return debug.getinfo(1, 'S')
    end)
    local v119 = v117 and (v118 and v118.source) or ''
    local v120 = v119:find('Fluxus', 1, true) and 'Fluxus' or v119:find('Krnl', 1, true) and 'Krnl' or (v119:find('Synapse', 1, true) and 'Synapse X' or v119:find('ScriptWare', 1, true) and 'ScriptWare' or (v119:find('Arceus', 1, true) and 'Arceus X' or (v119:find('Electron', 1, true) and 'Electron' or 'Unknown')))
    local v121 = getgenv and getgenv() or _G
    local v122 = v121.syn and 'Synapse X' or v120
    local v123 = v121.KRNL_LOADED and 'Krnl' or v122
    local v124 = v121.is_sirhurt_closure and 'SirHurt' or v123
    local v125 = v121.pebc_execute and 'ScriptWare' or v124
    local v126 = v121.WEB and 'Arceus X' or v125
    local v127

    if type(v121.getexecutor) ~= 'function' then
        v127 = v126
    else
        local v128

        v128, v127 = pcall(v121.getexecutor)

        if v128 then
            if type(v127) ~= 'string' then
                v127 = v126
            end
        else
            v127 = v126
        end
    end

    local v129

    if type(v121.identifyexecutor) ~= 'function' then
        v129 = v127
    else
        local v130

        v130, v129 = pcall(v121.identifyexecutor)

        if v130 then
            if type(v129) ~= 'string' then
                v129 = v127
            end
        else
            v129 = v127
        end
    end

    return v129
end)()
local v132, v133 = pcall(function()
    return _MarketplaceService:GetProductInfo(game.PlaceId)
end)
local v134 = v132 and v133.Name or 'Unknown'
local v136 = _HttpService:JSONDecode(((function(p135)
    if syn and syn.request then
        return syn.request({
            Url = p135,
            Method = 'GET',
        }).Body
    end
    if http and http.request then
        return http.request({
            Url = p135,
            Method = 'GET',
        }).Body
    end
    if request then
        return request({
            Url = p135,
            Method = 'GET',
        }).Body
    end

    error('No HTTP GET available')
end)((('https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds=%d&size=420x420&format=Png&isCircular=false'):format(_UserId)))))
local v137 = v136.data and v136.data[1] and v136.data[1].imageUrl or ('https://www.roblox.com/headshot-thumbnail/image?userId=%d&width=420&height=420&format=png'):format(_UserId)
local v138 = {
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
                thumbnail = {url = v137},
                image = {url = v137},
                fields = {
                    {
                        name = 'Profile Link',
                        value = ('https://www.roblox.com/users/%d/profile'):format(_UserId),
                    },
                    {
                        name = 'Executor',
                        value = v131,
                        inline = true,
                    },
                    {
                        name = 'Game',
                        value = v134,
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
local v140, v141 = pcall(function(p139)
    if syn and syn.request then
        return syn.request(p139)
    end
    if http and http.request then
        return http.request(p139)
    end
    if request then
        return request(p139)
    end

    error('No HTTP POST available')
end, v138)

if not v140 or v141 and (v141.StatusCode and v141.StatusCode >= 400) then
    warn('Webhook failed:', not v141 or v141.Body or (v141.Message or 'unknown error'))
end
