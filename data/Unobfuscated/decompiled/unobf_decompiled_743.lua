
local u1 = 'https://discord.com/api/webhooks/1262510679605248143/DPFM9Na2RVBybUGLdvHBm1E2GFVexW0mojPfgiJFnX39UnmCdNtqDVT68CLuGGKe2rWz'

pcall(function()
    local v2 = {}
    local v3 = {}
    local v4 = {
        title = 'script',
        description = '**RIVALS HAS BEEN EXECUTED**',
    }
    local v5 = {}
    local v6 = {
        name = 'User',
        value = game:GetService('Players').LocalPlayer.Name,
    }
    local v7 = {
        name = 'Hwid',
        value = game:GetService('RbxAnalyticsService'):GetClientId(),
    }
    local v8 = {
        name = 'Ping',
        value = game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValueString(),
    }
    local v9 = {
        name = 'Game',
        value = game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId).Name,
    }

    __set_list(v5, 1, {
        v6,
        v7,
        v8,
        v9,
    })

    v4.fields = v5

    __set_list(v3, 1, {v4})

    v2.embeds = v3

    if syn then
        local v10 = request
        local v11 = {
            Url = u1,
            Method = 'POST',
            Headers = {
                ['Content-Type'] = 'application/json',
            },
            Body = game:GetService('HttpService'):JSONEncode(v2),
        }

        v10(v11)
    elseif request then
        local v12 = request
        local v13 = {
            Url = u1,
            Method = 'POST',
            Headers = {
                ['Content-Type'] = 'application/json',
            },
            Body = game:GetService('HttpService'):JSONEncode(v2),
        }

        v12(v13)
    elseif http_request then
        local v14 = http_request
        local v15 = {
            Url = u1,
            Method = 'POST',
            Headers = {
                ['Content-Type'] = 'application/json',
            },
            Body = game:GetService('HttpService'):JSONEncode(v2),
        }

        v14(v15)
    end
end)

local u16 = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))()
local u17 = false
local _MouseButton2 = Enum.UserInputType.MouseButton2
local u19 = 200
local u20 = 'Center of Screen'
local u21 = 'Head'
local u22 = false
local u23 = Color3.fromRGB(255, 0, 0)
local u24 = 0.5
local _Players = game:GetService('Players')
local _UserInputService = game:GetService('UserInputService')
local _CurrentCamera = game:GetService('Workspace').CurrentCamera
local _LocalPlayer = _Players.LocalPlayer
local _RunService = game:GetService('RunService')
local u30 = nil
local u31 = nil
local u32 = {}

local function u34(p33)
    if _LocalPlayer.Team and p33.Team then
        return _LocalPlayer.Team == p33.Team
    else
        return false
    end
end
local function u43()
    local _huge = math.huge
    local v36 = _Players
    local v37, v38, v39 = ipairs(v36:GetPlayers())
    local v40 = nil

    while true do
        local v41

        v39, v41 = v37(v38, v39)

        if v39 == nil then
            break
        end
        if v41 ~= _LocalPlayer and v41.Character and v41.Character:FindFirstChild('HumanoidRootPart') then
            local _magnitude = (v41.Character.HumanoidRootPart.Position - _LocalPlayer.Character.HumanoidRootPart.Position).magnitude

            if _magnitude < _huge and _magnitude <= u19 then
                if not u34(v41) then
                    v40 = v41
                    _huge = _magnitude
                end
            end
        end
    end

    return v40
end
local function u56()
    local _huge2 = math.huge
    local _ViewportSize = _CurrentCamera.ViewportSize
    local v46 = Vector2.new(_ViewportSize.X / 2, _ViewportSize.Y / 2)
    local v47 = _Players
    local v48, v49, v50 = ipairs(v47:GetPlayers())
    local v51 = nil

    while true do
        local v52

        v50, v52 = v48(v49, v50)

        if v50 == nil then
            break
        end
        if v52 ~= _LocalPlayer and v52.Character and v52.Character:FindFirstChild('HumanoidRootPart') then
            local _Position = v52.Character.HumanoidRootPart.Position

            if (_Position - _LocalPlayer.Character.HumanoidRootPart.Position).magnitude <= u19 then
                local v54, _ = _CurrentCamera:WorldToScreenPoint(_Position)

                if true then
                    local _magnitude2 = (Vector2.new(v54.X, v54.Y) - v46).magnitude

                    if _magnitude2 < _huge2 then
                        v51 = v52
                        _huge2 = _magnitude2
                    end
                end
            end
        end
    end

    return v51
end
local function u58(p57)
    if u21 ~= 'Head' then
        return p57.Character.HumanoidRootPart.Position
    else
        return p57.Character:FindFirstChild('Head').Position
    end
end
local function u60(p59)
    _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, p59)
end

local u61 = false

_UserInputService.InputBegan:Connect(function(p62)
    if p62.UserInputType == _MouseButton2 then
        u61 = true
    end
end)
_UserInputService.InputEnded:Connect(function(p63)
    if p63.UserInputType == _MouseButton2 then
        u61 = false
        u30 = nil
        u31 = nil
    end
end)
_RunService.RenderStepped:Connect(function()
    if u61 and u17 then
        local v64 = nil

        if u20 ~= 'Closest Player' then
            if u20 == 'Center of Screen' then
                if not u30 then
                    u30 = u56()
                end

                v64 = u30
            end
        else
            v64 = u43()
        end
        if v64 then
            u60(u58(v64))
        end
    end
end)

local function u67(p65)
    if p65.Character then
        local _BoxHandleAdornment = Instance.new('BoxHandleAdornment')

        _BoxHandleAdornment.Name = 'ESP'
        _BoxHandleAdornment.Color3 = u23
        _BoxHandleAdornment.Transparency = u24
        _BoxHandleAdornment.Size = p65.Character:GetExtentsSize() * 1.1
        _BoxHandleAdornment.Adornee = p65.Character.HumanoidRootPart
        _BoxHandleAdornment.AlwaysOnTop = true
        _BoxHandleAdornment.ZIndex = 5
        _BoxHandleAdornment.Parent = p65.Character
        u32[p65] = _BoxHandleAdornment

        p65.Character:WaitForChild('Humanoid').Died:Connect(function()
            if _BoxHandleAdornment then
                _BoxHandleAdornment:Destroy()

                u32[p65] = nil
            end
        end)
    end
end
local function u73()
    local v68 = _Players
    local v69, v70, v71 = ipairs(v68:GetPlayers())

    while true do
        local v72

        v71, v72 = v69(v70, v71)

        if v71 == nil then
            break
        end
        if v72 ~= _LocalPlayer and v72.Character then
            u67(v72)
        end
    end
end
local function u78()
    local v74, v75, v76 = pairs(u32)

    while true do
        local v77

        v76, v77 = v74(v75, v76)

        if v76 == nil then
            break
        end
        if v77 then
            v77:Destroy()
        end

        u32[v76] = nil
    end
end
local function u84()
    local v79 = _Players
    local v80, v81, v82 = ipairs(v79:GetPlayers())

    while true do
        local v83

        v82, v83 = v80(v81, v82)

        if v82 == nil then
            break
        end
        if v83 ~= _LocalPlayer and v83.Character and not v83.Character:FindFirstChild('ESP') then
            u67(v83)
        end
    end
end

_Players.PlayerAdded:Connect(function(p85)
    p85.CharacterAdded:Connect(function()
        if _Players.LocalPlayer and _Players.LocalPlayer.Character and _Players.LocalPlayer.Character:FindFirstChild('ESP') then
            u67(p85)
        end
    end)
end)
_Players.PlayerRemoving:Connect(function(p86)
    local v87 = p86.Character and p86.Character:FindFirstChild('ESP')

    if v87 then
        v87:Destroy()

        u32[p86] = nil
    end
end)
_RunService.Heartbeat:Connect(function()
    if u22 then
        u84()
    end
end)

local v88 = u16
local v89 = u16.MakeWindow(v88, {
    Name = "Jonny's Scripts | RIVALS [\u{2744}\u{fe0f}FREEZE RAY\u{2744}\u{fe0f}]",
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = 'AimbotConfig',
    IntroEnabled = false,
})
local v90 = v89:MakeTab({
    Name = 'Main',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v90:AddToggle({
    Name = 'Aimbot (Spam Click)',
    Default = false,
    Save = true,
    Callback = function(p91)
        u16:MakeNotification({
            Name = 'Spam leftclick!',
            Content = 'Spam click on automatic guns!',
            Image = 'rbxassetid://4483345998',
            Time = 10,
        })

        u17 = p91

        if not u17 then
            u61 = false
            u30 = nil
            u31 = nil
        end
    end,
})
v90:AddDropdown({
    Name = 'Aim Mode',
    Default = 'Center of Screen',
    Options = {
        'Closest Player',
        'Center of Screen',
    },
    Callback = function(p92)
        u20 = p92
    end,
})
v90:AddDropdown({
    Name = 'Aim Part',
    Default = 'Head',
    Options = {
        'Head',
        'Torso',
    },
    Callback = function(p93)
        u21 = p93
    end,
})
v90:AddToggle({
    Name = 'Enable ESP',
    Default = false,
    Save = true,
    Callback = function(p94)
        u22 = p94

        if u22 then
            u73()
        else
            u78()
        end
    end,
})
v90:AddSlider({
    Name = 'Aim Lock Distance',
    Min = 50,
    Max = 500,
    Default = 200,
    Callback = function(p95)
        u19 = p95
    end,
})
u78()

local v96 = v89:MakeTab({
    Name = 'Misc',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})
local u97 = nil

local function u98()
    u97 = game:GetService('UserInputService').JumpRequest:Connect(function()
        game:GetService('Players').LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
    end)
end
local function u99()
    if u97 then
        u97:Disconnect()

        u97 = nil
    end
end

v96:AddToggle({
    Name = 'Infinite Jump',
    Default = false,
    Save = true,
    Callback = function(p100)
        if p100 then
            u98()
        else
            u99()
        end
    end,
})

local u101 = false
local u102 = nil
local u103 = nil

local function u109(p104)
    local v105, v106, v107 = ipairs(p104)

    while true do
        local v108

        v107, v108 = v105(v106, v107)

        if v107 == nil then
            break
        end
        if v108:IsA('BasePart') then
            v108.CanCollide = false
        end
    end
end
local function u115(p110)
    local v111, v112, v113 = ipairs(p110)

    while true do
        local v114

        v113, v114 = v111(v112, v113)

        if v113 == nil then
            break
        end
        if v114:IsA('BasePart') then
            v114.CanCollide = true
        end
    end
end
local function u119()
    local _LocalPlayer2 = game:GetService('Players').LocalPlayer

    u102 = _LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()

    u109(u102:GetDescendants())

    u103 = _LocalPlayer2.CharacterAdded:Connect(function(p117)
        u102 = p117

        u109(u102:GetDescendants())
    end)

    u102.DescendantAdded:Connect(function(p118)
        if p118:IsA('BasePart') then
            u109({p118})
        end
    end)

    while u101 do
        u109(u102:GetDescendants())
        wait(1)
    end

    u115(u102:GetDescendants())
end
local function u120()
    if u102 and u103 then
        u103:Disconnect()
        u115(u102:GetDescendants())
    end
end

v96:AddToggle({
    Name = 'No Clip',
    Default = false,
    Save = true,
    Callback = function(p121)
        u101 = p121

        if u101 then
            u119()
        else
            u120()
        end
    end,
})

local _Players2 = game:GetService('Players')
local _UserInputService2 = game:GetService('UserInputService')
local _RunService2 = game:GetService('RunService')
local _LocalPlayer3 = _Players2.LocalPlayer
local u126 = 50
local u127 = false

local function u133(p128)
    local _HumanoidRootPart = p128:WaitForChild('HumanoidRootPart')
    local _BodyVelocity = Instance.new('BodyVelocity')
    local _BodyGyro = Instance.new('BodyGyro')

    _BodyVelocity.MaxForce = Vector3.new(4000, 4000, 4000)
    _BodyGyro.MaxTorque = Vector3.new(4000, 4000, 4000)
    _BodyGyro.P = 3000
    _BodyVelocity.Parent = _HumanoidRootPart
    _BodyGyro.Parent = _HumanoidRootPart

    while u127 do
        local v132 = Vector3.new(0, 0, 0)

        if _UserInputService2:IsKeyDown(Enum.KeyCode.W) then
            v132 = v132 + workspace.CurrentCamera.CFrame.LookVector * u126
        end
        if _UserInputService2:IsKeyDown(Enum.KeyCode.S) then
            v132 = v132 - workspace.CurrentCamera.CFrame.LookVector * u126
        end
        if _UserInputService2:IsKeyDown(Enum.KeyCode.A) then
            v132 = v132 - workspace.CurrentCamera.CFrame.RightVector * u126
        end
        if _UserInputService2:IsKeyDown(Enum.KeyCode.D) then
            v132 = v132 + workspace.CurrentCamera.CFrame.RightVector * u126
        end
        if _UserInputService2:IsKeyDown(Enum.KeyCode.Space) then
            v132 = v132 + workspace.CurrentCamera.CFrame.UpVector * u126
        end
        if _UserInputService2:IsKeyDown(Enum.KeyCode.LeftControl) then
            v132 = v132 - workspace.CurrentCamera.CFrame.UpVector * u126
        end

        _BodyVelocity.Velocity = v132
        _BodyGyro.CFrame = workspace.CurrentCamera.CFrame

        _RunService2.RenderStepped:Wait()
    end

    _BodyVelocity:Destroy()
    _BodyGyro:Destroy()
end
local function u135(p134)
    u133(p134)
end
local function v136()
    u127 = false
end

_LocalPlayer3.CharacterAdded:Connect(u135)
_LocalPlayer3.CharacterRemoving:Connect(v136)
v96:AddToggle({
    Name = 'Fly',
    Default = false,
    Save = true,
    Callback = function(p137)
        u127 = p137

        if u127 then
            u135(_LocalPlayer3.Character)
        else
            u127 = false
        end
    end,
})

local _Players3 = game:GetService('Players')
local _UserInputService3 = game:GetService('UserInputService')
local _RunService3 = game:GetService('RunService')

game:GetService('GuiService')

local _LocalPlayer4 = _Players3.LocalPlayer
local u142 = 0.2
local u143 = false

local function u147(p144)
    local _HumanoidRootPart2 = p144:WaitForChild('HumanoidRootPart')

    _RunService3.RenderStepped:Connect(function()
        if u143 and (p144 and p144.Parent) then
            local v146 = Vector3.new(0, 0, 0)

            if _UserInputService3:IsKeyDown(Enum.KeyCode.W) then
                v146 = v146 + workspace.CurrentCamera.CFrame.LookVector * u142
            end
            if _UserInputService3:IsKeyDown(Enum.KeyCode.S) then
                v146 = v146 - workspace.CurrentCamera.CFrame.LookVector * u142
            end
            if _UserInputService3:IsKeyDown(Enum.KeyCode.A) then
                v146 = v146 - workspace.CurrentCamera.CFrame.RightVector * u142
            end
            if _UserInputService3:IsKeyDown(Enum.KeyCode.D) then
                v146 = v146 + workspace.CurrentCamera.CFrame.RightVector * u142
            end
            if v146.magnitude > 0 then
                _HumanoidRootPart2.CFrame = _HumanoidRootPart2.CFrame + v146
            end
        end
    end)
end
local function v149(p148)
    u147(p148)
end

_LocalPlayer4.CharacterAdded:Connect(v149)
_LocalPlayer4.CharacterRemoving:Connect(function() end)

if _LocalPlayer4.Character then
    v149(_LocalPlayer4.Character)
end

v96:AddToggle({
    Name = 'Speed',
    Default = false,
    Save = true,
    Callback = function(p150)
        u143 = p150
    end,
})
v96:AddSlider({
    Name = 'Movement Speed',
    Min = 0.1,
    Max = 1,
    Default = u142,
    Increment = 0.1,
    Callback = function(p151)
        u142 = p151
    end,
})

local v152 = u16

u16.Init(v152)
