
local v1, v2, v3 = pairs(game.CoreGui:GetChildren())

while true do
    local v4

    v3, v4 = v1(v2, v3)

    if v3 == nil then
        break
    end
    if v4.Name == 'HawkMini' or (v4.Name == 'Hawk' or (v4.Name == 'GameNotification' or (v4.Name == 'HawkNotification' or (v4.Name == 'HawkKeySystem' or (v4.Name == 'HawkLoader' or (v4.Name == 'Intro' or (v4.Name == 'Load' or (v4.Name == 'HawkAdmin' or v4.Name == 'amk')))))))) then
        v4:Destroy()
    end
end

local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _UICorner = Instance.new('UICorner')
local _ImageLabel = Instance.new('ImageLabel')
local _UICorner2 = Instance.new('UICorner')
local _ImageLabel2 = Instance.new('ImageLabel')
local _ImageLabel3 = Instance.new('ImageLabel')
local _TextLabel = Instance.new('TextLabel')
local _UICorner3 = Instance.new('UICorner')
local _TextLabel2 = Instance.new('TextLabel')
local _UICorner4 = Instance.new('UICorner')
local _TextLabel3 = Instance.new('TextLabel')
local _UICorner5 = Instance.new('UICorner')
local _Frame2 = Instance.new('Frame')
local _UICorner6 = Instance.new('UICorner')
local _TextLabel4 = Instance.new('TextLabel')

_ScreenGui.Name = 'HawkMini'
_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui.ResetOnSpawn = false
_Frame.Name = 'Main'
_Frame.Parent = _ScreenGui
_Frame.Active = true
_Frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
_Frame.BorderColor3 = Color3.fromRGB(35, 35, 35)
_Frame.Position = UDim2.new(0.5, -150, 0.5, -84)
_Frame.Size = UDim2.new(0, 301, 0, 169)
_UICorner.CornerRadius = UDim.new(0, 5)
_UICorner.Parent = _Frame
_ImageLabel.Name = 'Logo'
_ImageLabel.Parent = _Frame
_ImageLabel.Active = true
_ImageLabel.BackgroundColor3 = Color3.fromRGB(31, 31, 31)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.BorderColor3 = Color3.fromRGB(31, 31, 31)
_ImageLabel.Position = UDim2.new(0.385918379, 0, 0.0456755161, 0)
_ImageLabel.Size = UDim2.new(0, 66, 0, 62)
_ImageLabel.Image = 'http://www.roblox.com/asset/?id=93569763849548'
_UICorner2.CornerRadius = UDim.new(0, 5)
_UICorner2.Parent = _ImageLabel
_ImageLabel2.Name = 'Glow'
_ImageLabel2.Parent = _Frame
_ImageLabel2.Active = true
_ImageLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageLabel2.BackgroundTransparency = 1
_ImageLabel2.Position = UDim2.new(0, -15, 0, -15)
_ImageLabel2.Size = UDim2.new(1, 30, 1, 30)
_ImageLabel2.ZIndex = 0
_ImageLabel2.Image = 'rbxassetid://5028857084'
_ImageLabel2.ImageColor3 = Color3.fromRGB(0, 0, 0)
_ImageLabel2.ScaleType = Enum.ScaleType.Slice
_ImageLabel2.SliceCenter = Rect.new(24, 24, 276, 276)
_ImageLabel3.Name = 'Glow'
_ImageLabel3.Parent = _Frame
_ImageLabel3.Active = true
_ImageLabel3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageLabel3.BackgroundTransparency = 1
_ImageLabel3.Position = UDim2.new(0, -15, 0, -15)
_ImageLabel3.Size = UDim2.new(1, 30, 1, 30)
_ImageLabel3.ZIndex = 0
_ImageLabel3.Image = 'rbxassetid://5028857084'
_ImageLabel3.ImageColor3 = Color3.fromRGB(0, 0, 0)
_ImageLabel3.ScaleType = Enum.ScaleType.Slice
_ImageLabel3.SliceCenter = Rect.new(24, 24, 276, 276)
_TextLabel.Name = 'Text'
_TextLabel.Parent = _Frame
_TextLabel.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
_TextLabel.BackgroundTransparency = 1
_TextLabel.BorderColor3 = Color3.fromRGB(35, 35, 35)
_TextLabel.Position = UDim2.new(0.162790701, 0, 0.408284068, 0)
_TextLabel.Size = UDim2.new(0, 200, 0, 16)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.Text = 'Welcome to Rise'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextSize = 14
_TextLabel.TextXAlignment = Enum.TextXAlignment.Center
_UICorner3.Parent = _TextLabel
_TextLabel2.Name = 'Text'
_TextLabel2.Parent = _Frame
_TextLabel2.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.BorderColor3 = Color3.fromRGB(35, 35, 35)
_TextLabel2.Position = UDim2.new(0.162790701, 0, 0.504930973, 0)
_TextLabel2.Size = UDim2.new(0, 200, 0, 16)
_TextLabel2.Font = Enum.Font.GothamBold
_TextLabel2.Text = 'Powered By HawkHub'
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.TextSize = 14
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Center
_UICorner4.Parent = _TextLabel2
_TextLabel3.Name = 'Text'
_TextLabel3.Parent = _Frame
_TextLabel3.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.BorderColor3 = Color3.fromRGB(35, 35, 35)
_TextLabel3.Position = UDim2.new(0.162790701, 0, 0.601577878, 0)
_TextLabel3.Size = UDim2.new(0, 200, 0, 16)
_TextLabel3.Font = Enum.Font.GothamBold
_TextLabel3.Text = 'https://dc.gg/shwxteam'
_TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.TextSize = 14
_TextLabel3.TextXAlignment = Enum.TextXAlignment.Center
_UICorner5.Parent = _TextLabel3
_Frame2.Name = 'Bar'
_Frame2.Parent = _Frame
_Frame2.BackgroundColor3 = Color3.fromRGB(83, 83, 83)
_Frame2.BorderColor3 = Color3.fromRGB(83, 83, 83)
_Frame2.Position = UDim2.new(0, 0, 0.952662706, 0)
_Frame2.Size = UDim2.new(0, 8, 0, 8)
_Frame2.Visible = false
_UICorner6.CornerRadius = UDim.new(0, 5)
_UICorner6.Parent = _Frame2
_TextLabel4.Name = 'LoaderTexts'
_TextLabel4.Parent = _Frame
_TextLabel4.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.BorderColor3 = Color3.fromRGB(35, 35, 35)
_TextLabel4.Position = UDim2.new(0, 0, 0.840236664, 0)
_TextLabel4.Size = UDim2.new(0, 301, 0, 16)
_TextLabel4.Font = Enum.Font.GothamBold
_TextLabel4.Text = ''
_TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel4.TextSize = 14
_Frame2.Visible = true

_Frame2:TweenSize(UDim2.new(0, 64, 0, 8))

_TextLabel4.Text = 'Welcome to Rise, ' .. game.Players.LocalPlayer.Name

wait(1.5)
_Frame2:TweenSize(UDim2.new(0, 147, 0, 8))

_TextLabel4.Text = 'Loading Scripts...'

wait(1.5)
_Frame2:TweenSize(UDim2.new(0, 182, 0, 8))

_TextLabel4.Text = 'UIs Are Being Validated...'

wait(1.5)
_Frame2:TweenSize(UDim2.new(0, 240, 0, 8))

_TextLabel4.Text = 'Checking Admin...'

wait(1.5)
_Frame2:TweenSize(UDim2.new(0, 282, 0, 8))

_TextLabel4.Text = 'Done!'

wait(1.5)
_Frame2:TweenSize(UDim2.new(0, 301, 0, 8))

_TextLabel4.Text = 'Dont Forget To Join Our Discord Server!'

wait(1.5)

local v21, v22, v23 = pairs(game.CoreGui:GetChildren())

while true do
    local v24, v25 = v21(v22, v23)

    if v24 == nil then
        break
    end

    v23 = v24

    if v25.Name == 'HawkMini' or (v25.Name == 'Hawk' or (v25.Name == 'GameNotification' or (v25.Name == 'HawkNotification' or (v25.Name == 'HawkKeySystem' or (v25.Name == 'HawkLoader' or (v25.Name == 'Intro' or (v25.Name == 'Load' or (v25.Name == 'HawkAdmin' or v25.Name == 'amk')))))))) then
        v25:Destroy()
    end
end

local v26 = loadstring(game:HttpGet('https://gist.githubusercontent.com/ShadowBey01/4701c94445586dbad176a726ee26f4b4/raw/59414990cebc89ae7a6d41a5cfaaeb752bd8981c/HawkLib.lua', true))()

HawkLib = {
    Elements = {
        WideMenu = {
            MainPosition = UDim2.new(0.517696261, -296, 0.401494592, -164),
            MainSize = UDim2.new(0, 592, 0, 451),
            TitleBarSize = UDim2.new(0, 592, 0, 44),
            SectionSize = UDim2.new(0, 391, 0, 36),
            ClosePosition = UDim2.new(0.944256783, 0, 0.35, 0),
            MinimizePosition = UDim2.new(0.891891897, 0, 0.35, 0),
            TitlePosition = UDim2.new(0.032, 0, 0.1, 0),
            TabPosition = UDim2.new(0.0168918911, 0, 0.14, 0),
            TabsSize = UDim2.new(0, 162, 0, 384),
            PagesPosition = UDim2.new(0.317567557, 0, 0.116407849, 0),
            PagesSize = UDim2.new(0, 404, 0, 398),
            PagePosition = UDim2.new(-0.0148514854, 0, 0.0387326591, 0),
            PageSize = UDim2.new(0, 403, 0, 377),
            PageTitleSize = UDim2.new(0, 391, 0, 36),
        },
    },
    Themes = {
        Dark = {
            Main = Color3.fromRGB(18, 18, 18),
            Shadow = Color3.fromRGB(255, 0, 0),
            TitleBar = Color3.fromRGB(18, 18, 18),
            TabBefore = Color3.fromRGB(30, 30, 30),
            TabAfter = Color3.fromRGB(34, 34, 34),
            TitleTextColor = Color3.fromRGB(255, 255, 255),
            TabTextColor = Color3.fromRGB(255, 255, 255),
            TitleLineColor = Color3.fromRGB(39, 39, 39),
            PageTitleColor = Color3.fromRGB(198, 198, 198),
            Selection = Color3.fromRGB(118, 0, 0),
            CloseMinimize = Color3.fromRGB(255, 255, 255),
            ItemColors = Color3.fromRGB(27, 27, 27),
            ItemTitleColors = Color3.fromRGB(231, 231, 231),
            ItemTextColors = Color3.fromRGB(171, 171, 170),
            ItemTextBoxKeyBindColors = Color3.fromRGB(24, 24, 24),
            ItemTextBoxKeyBindStrokeColors = Color3.fromRGB(68, 68, 68),
            ItemTextBoxTextColor = Color3.fromRGB(132, 132, 132),
            ItemKeyBindTextColor = Color3.fromRGB(199, 199, 199),
            ToggleTickColor = Color3.fromRGB(255, 255, 255),
            ButtonClickIconColor = Color3.fromRGB(213, 213, 213),
            ButtonHover = Color3.fromRGB(68, 68, 68),
            SliderButtonFrameColor = Color3.fromRGB(55, 30, 30),
            InSliderFrame = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(135, 36, 39)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(93, 20, 22)),
            }),
            NumColor = Color3.fromRGB(182, 127, 128),
            DropdownColorPickerImageArrowColors = Color3.fromRGB(199, 199, 199),
            NotificationNotifyColor = Color3.fromRGB(42, 44, 42),
            NotificationNotifyTitleColor = Color3.fromRGB(231, 231, 231),
            NotificationNotifyTextColor = Color3.fromRGB(171, 171, 170),
            IconColor = Color3.fromRGB(255, 255, 255),
            IconShadow = Color3.fromRGB(0, 0, 0),
            NotifyButtons = Color3.fromRGB(163, 162, 165),
        },
    },
}

local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')

game:GetService('TweenService')

local _Workspace = game:GetService('Workspace')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _VirtualInputManager = game:GetService('VirtualInputManager')
local _Debris = game:GetService('Debris')
local _Stats = game:GetService('Stats')
local _Lighting = game:GetService('Lighting')
local _CoreGui = game:GetService('CoreGui')
local _LocalPlayer = _Players.LocalPlayer
local u38 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local v39 = u38
local u40 = u38.WaitForChild(v39, 'Humanoid')
local _Alive = _Workspace:FindFirstChild('Alive')
local u42 = _UserInputService:GetLastInputType()
local u43 = {}
local u44 = nil
local u45 = 0
local u46 = false
local u47 = 'Custom'
local u48 = 0.1
local u49 = 15
local u50 = false
local u51 = nil
local _ServerStatsItem = _Stats.Network.ServerStatsItem
local u53 = 'Remote'
local u54 = 0
local u55 = 0.01
local u56 = {}
local u57 = ''
local u58 = false
local u59 = nil
local u60 = nil
local u61 = 0
local u62 = false
local u63 = 70
local u64 = false
local u65 = {}
local _GlobalShadows = _Lighting.GlobalShadows
local u67 = false
local u68 = 50
local u69 = false
local u70 = false
local u71 = 0.005

getgenv().SingularityActive = false
getgenv().AerodynamicActive = false
getgenv().AerodynamicTime = 0
getgenv().DeathSlashActive = false
getgenv().DeathSlashTime = 0
getgenv().DeathSlashParryCount = 0
getgenv().AerodynamicDetectionEnabled = false
getgenv().DeathSlashDetectionEnabled = false

local u72 = v26:AddNotifications()
local v73 = u72

u72.Notification(v73, 'Welcome back', "I'm glad you're here", 'Done', 1)

local u74 = v26:Window({
    ScriptName = 'Rise | BladeBall',
    DestroyIfExists = true,
    Theme = 'Dark',
})
local v75 = u74
local v76 = {
    visibility = true,
    Callback = function()
        u74:Destroy()
    end,
}

u74.Close(v75, v76)

local v77 = u74

u74.Minimize(v77, {
    visibility = true,
    OpenButton = true,
    Callback = function() end,
})

local v78 = u74
local v79 = u74.Tab(v78, 'Home')

v79:Label('Welcome to Rise', 'Thank you for using it')
v79:Label('Enjoy using Rise', 'Made By HzShadow')
v79:Paragraph('Update List', {
    'No Updates Available',
    "But you're here ;)",
})

newsection = v79:Section("Discord server it's a sensible decision")

v79:Button('Discord Server', 'Copy Link', function()
    setclipboard('discord.gg/uPDMy5DpWN')
    u72:Notify('Copied To Clipboard', 'Copy successful', 'Notify', function() end)
end)

local v80 = u74
local v81 = u74.Tab(v80, 'Main')

v81:Label('Main', 'Auto???!!??!?!')
v81:Section('Auto Parry & Spam')
task.spawn(function()
    local v82, v83, v84 = getgc()

    while true do
        local v85

        v84, v85 = v82(v83, v84)

        if v84 == nil then
            break
        end
        if type(v85) == 'function' and islclosure(v85) then
            local v86 = debug.getprotos(v85)
            local v87 = debug.getupvalues(v85)
            local v88 = debug.getconstants(v85)

            if #v86 == 4 and (#v87 == 24 and #v88 >= 102) then
                local v89 = v88[62]
                local v90 = v88[64]
                local v91 = v88[65]

                u43[debug.getupvalue(v85, 16)] = v89
                u44 = debug.getupvalue(v85, 17)
                u43[debug.getupvalue(v85, 18)] = v90
                u43[debug.getupvalue(v85, 19)] = v91

                break
            end
        end
    end

    if not u44 or next(u43) == nil then
        u53 = 'F Key'
    end
end)

local u114 = {
    Get_Closest = function()
        local _huge = math.huge

        u51 = nil

        local v93, v94, v95 = pairs(_Workspace.Alive:GetChildren())

        while true do
            local v96

            v95, v96 = v93(v94, v95)

            if v95 == nil then
                break
            end
            if tostring(v96) ~= tostring(_LocalPlayer) then
                local v97 = _LocalPlayer:DistanceFromCharacter(v96.PrimaryPart.Position)

                if v97 < _huge then
                    u51 = v96
                    _huge = v97
                end
            end
        end

        return u51
    end,
    Entity_Properties = function()
        u114.Get_Closest()

        return u51 and {
            Velocity = u51.PrimaryPart.Velocity,
            Direction = (_LocalPlayer.Character.PrimaryPart.Position - u51.PrimaryPart.Position).Unit,
            Distance = (_LocalPlayer.Character.PrimaryPart.Position - u51.PrimaryPart.Position).Magnitude,
        } or {
            Velocity = Vector3.zero,
            Direction = Vector3.zero,
            Distance = math.huge,
        }
    end,
    FetchBall = function()
        local v98, v99, v100 = pairs(_Workspace.Balls:GetChildren())

        while true do
            local v101

            v100, v101 = v98(v99, v100)

            if v100 == nil then
                break
            end
            if v101:GetAttribute('realBall') then
                v101.CanCollide = false

                return v101
            end
        end
    end,
    Ball_Properties = function()
        local v102 = u114.FetchBall()

        if not v102 then
            return {
                Velocity = Vector3.zero,
                Direction = Vector3.zero,
                Distance = math.huge,
                Dot = 0,
            }
        end

        local v103 = v102:FindFirstChild('zoomies') and v102.zoomies.VectorVelocity or Vector3.zero
        local _Unit = (_LocalPlayer.Character.PrimaryPart.Position - v102.Position).Unit

        return {
            Velocity = v103,
            Direction = _Unit,
            Distance = (_LocalPlayer.Character.PrimaryPart.Position - v102.Position).Magnitude,
            Dot = _Unit:Dot(v103.Unit),
        }
    end,
    CalcAccuracy = function(p105)
        local v106 = u114.FetchBall()

        if not v106 then
            return 517
        end

        u114.Get_Closest()

        local v107 = 0
        local v108 = v106:FindFirstChild('zoomies') and v106.zoomies.VectorVelocity or v106.AssemblyLinearVelocity
        local _Magnitude = v108.Magnitude
        local v110 = (_LocalPlayer.Character.PrimaryPart.Position - v106.Position).Unit:Dot(v108.Unit)
        local v111 = _LocalPlayer:DistanceFromCharacter(u51 and u51.PrimaryPart.Position or Vector3.new())
        local v112 = p105.Ping / 8 + math.min(_Magnitude / 5, 120)

        if v112 < p105.EntityProps.Distance or (v112 < p105.BallProps.Distance or v112 < v111) then
            return v107
        end

        local v113 = 7 - math.min(_Magnitude / 5, 7)

        return v112 - math.clamp(v110, -1, 1) * v113 + math.random() * 5
    end,
}
local u115 = {}
local u116 = nil

tick()

local u117 = {}
local u118 = {}
local u119 = tick()

function u115.playParryAnimation()
    local _GrabParry = _ReplicatedStorage.Shared.SwordAPI.Collection.Default:FindFirstChild('GrabParry')
    local _CurrentlyEquippedSword = _LocalPlayer.Character:GetAttribute('CurrentlyEquippedSword')

    if _CurrentlyEquippedSword and _GrabParry then
        local v122 = _ReplicatedStorage.Shared.ReplicatedInstances.Swords.GetSword:Invoke(_CurrentlyEquippedSword)

        if v122 and v122.AnimationType then
            local v123, v124, v125 = pairs(_ReplicatedStorage.Shared.SwordAPI.Collection:GetChildren())

            while true do
                local v126

                v125, v126 = v123(v124, v125)

                if v125 == nil then
                    break
                end
                if v126.Name == v122.AnimationType then
                    local v127 = v126:FindFirstChild('Grab') and 'Grab' or 'GrabParry'

                    if v126:FindFirstChild(v127) then
                        _GrabParry = v126[v127]
                    end
                end
            end

            u116 = _LocalPlayer.Character.Humanoid.Animator:LoadAnimation(_GrabParry)

            u116:Play()
        end
    else
        return
    end
end
function u115.fetchBalls()
    local v128, v129, v130 = pairs(_Workspace.Balls:GetChildren())
    local v131 = {}

    while true do
        local v132

        v130, v132 = v128(v129, v130)

        if v130 == nil then
            break
        end
        if v132:GetAttribute('realBall') then
            v132.CanCollide = false

            table.insert(v131, v132)
        end
    end

    return v131
end
function u115.Get_Ball()
    return u114.FetchBall()
end
function u115.computeParryData(p133)
    local v134 = {}
    local _CurrentCamera = _Workspace.CurrentCamera
    local v136

    if u42 == Enum.UserInputType.MouseButton1 or (u42 == Enum.UserInputType.MouseButton2 or u42 == Enum.UserInputType.Keyboard) then
        local v137 = _UserInputService:GetMouseLocation()

        v136 = {
            v137.X,
            v137.Y,
        }
    else
        v136 = {
            _CurrentCamera.ViewportSize.X / 2,
            _CurrentCamera.ViewportSize.Y / 2,
        }
    end

    local v138 = _Alive
    local v139, v140, v141 = ipairs(v138:GetChildren())

    while true do
        local v142

        v141, v142 = v139(v140, v141)

        if v141 == nil then
            break
        end

        v134[tostring(v142)] = _CurrentCamera:WorldToScreenPoint(v142.PrimaryPart.Position)
    end

    local _Position = _CurrentCamera.CFrame.Position

    if p133 == 'Custom' then
        return {
            0,
            _CurrentCamera.CFrame,
            v134,
            v136,
        }
    end
    if p133 == 'Backwards' then
        return {
            0,
            CFrame.new(_Position, _Position - _CurrentCamera.CFrame.LookVector * 1000),
            v134,
            v136,
        }
    end
    if p133 == 'Random' then
        return {
            0,
            CFrame.new(_Position, Vector3.new(math.random(-3000, 3000), math.random(-3000, 3000), math.random(-3000, 3000))),
            v134,
            v136,
        }
    end
    if p133 == 'Straight' then
        return {
            0,
            CFrame.new(_Position, _Position + _CurrentCamera.CFrame.LookVector * 1000),
            v134,
            v136,
        }
    end
    if p133 == 'Up' then
        return {
            0,
            CFrame.new(_Position, _Position + _CurrentCamera.CFrame.UpVector * 1000),
            v134,
            v136,
        }
    end
    if p133 == 'Right' then
        return {
            0,
            CFrame.new(_Position, _Position + _CurrentCamera.CFrame.RightVector * 1000),
            v134,
            v136,
        }
    end
    if p133 == 'Left' then
        return {
            0,
            CFrame.new(_Position, _Position - _CurrentCamera.CFrame.RightVector * 1000),
            v134,
            v136,
        }
    end
    if p133 ~= 'Dot' then
        return p133
    end

    local v144 = u115.Get_Ball()

    return v144 and {
        0,
        CFrame.new(_Position, v144.Position),
        v134,
        v136,
    } or {
        0,
        _CurrentCamera.CFrame,
        v134,
        v136,
    }
end

local function u147()
    local _Character = _LocalPlayer.Character

    if _Character then
        _Character = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
    end
    if not _Character then
        return false
    end
    if _Character:FindFirstChild('SingularityCape') then
        getgenv().SingularityActive = true
    else
        getgenv().SingularityActive = false
    end
    if getgenv().DeathSlashActive and getgenv().DeathSlashParryCount >= 34 then
        return false
    end

    local v146

    if getgenv().SingularityActive then
        v146 = false
    else
        v146 = not getgenv().AerodynamicActive
    end

    return v146
end

function u115.Parry(p148)
    if tick() - u54 < u55 then
        return false
    end

    u54 = tick()

    local v149 = p148 and u49 or 1

    if u53 ~= 'F Key' then
        local v150 = u115.computeParryData(u47)

        for _ = 1, v149 do
            local v151, v152, v153 = pairs(u43)

            while true do
                local v154

                v153, v154 = v151(v152, v153)

                if v153 == nil then
                    break
                end

                v153:FireServer(v154, u44, v150[1], v150[2], v150[3], v150[4])
            end
        end
    else
        for _ = 1, v149 do
            _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
            _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.F, false, game)
        end
    end
    if u45 > 7 then
        return false
    end

    u45 = u45 + 1

    task.delay(0.5, function()
        if u45 > 0 then
            u45 = u45 - 1
        end
    end)

    if getgenv().DeathSlashActive then
        getgenv().DeathSlashParryCount = getgenv().DeathSlashParryCount + 1

        if getgenv().DeathSlashParryCount >= 35 then
            getgenv().DeathSlashActive = false
            getgenv().DeathSlashParryCount = 0
        end
    end

    return true
end
function u115.triggerParry(p155)
    if u147() then
        u47 = p155

        u115.Parry(false)
    end
end

local function u159(p156, p157, p158)
    return p156 + (p157 - p156) * p158
end

function u115.detectCurve()
    local v160 = u115.Get_Ball()

    if not (v160 and (_LocalPlayer.Character and _LocalPlayer.Character.PrimaryPart)) then
        return false
    end

    local _zoomies = v160:FindFirstChild('zoomies')

    if not _zoomies then
        return false
    end

    local v162 = _Stats.Network.ServerStatsItem['Data Ping']:GetValue() / 1000
    local _target = v160:GetAttribute('target')

    if _target then
        _target = _Alive:FindFirstChild(v160:GetAttribute('target'))
    end
    if _target and (_target:FindFirstChild('MaxShield') and (_target.Name ~= tostring(_LocalPlayer) and (_LocalPlayer.Character.PrimaryPart.Position - v160.Position).Magnitude < 50)) then
        return false
    end
    if v160:FindFirstChild('TimeHole1') and (_target and (_target.Name ~= tostring(_LocalPlayer) and (_LocalPlayer.Character.PrimaryPart.Position - v160.Position).Magnitude < 100)) then
        return false
    end
    if v160:FindFirstChild('WEMAZOOKIEGO') and (_target and (_target.Name ~= tostring(_LocalPlayer) and (_LocalPlayer.Character.PrimaryPart.Position - v160.Position).Magnitude < 100)) then
        return false
    end
    if v160:FindFirstChild('At2') and _zoomies.VectorVelocity.Magnitude <= 0 then
        return true
    end

    local v164 = getgenv().AerodynamicTime or tick()

    if v160:FindFirstChild('AeroDynamicSlashVFX') then
        _Debris:AddItem(v160.AeroDynamicSlashVFX, 0)

        v164 = tick()
        getgenv().AerodynamicTime = v164
        getgenv().AerodynamicActive = true
    end

    local _Runtime = _Workspace.Runtime

    if _Runtime:FindFirstChild('Tornado') and tick() - v164 < (_Runtime.Tornado:GetAttribute('TornadoTime') or 1) + 0.314159 then
        return true
    end

    local _VectorVelocity = _zoomies.VectorVelocity

    table.insert(u117, {
        Velocity = _VectorVelocity,
        Time = tick(),
    })

    if #u117 > 5 then
        table.remove(u117, 1)
    end

    local _Position2 = _LocalPlayer.Character.PrimaryPart.Position
    local _Position3 = v160.Position
    local _Unit2 = (_Position2 - _Position3).Unit
    local _Magnitude2 = _VectorVelocity.Magnitude
    local _Unit3 = _VectorVelocity.Unit
    local v172 = _Unit2:Dot(_Unit3)

    if u67 and 0.995 <= v172 then
        return false
    end

    local _Magnitude3 = (_Position2 - _Position3).Magnitude
    local v174 = _Magnitude3 / math.max(_Magnitude2, 1) - v162 * 0.3
    local v175 = u159(4, 20, math.min(_Magnitude2 / 1200, 1))
    local v176 = 20 * math.max(v172, 0)
    local v177 = u159(0.1, 0.3, math.min(v162, 1)) - v162 * 0.3
    local v178 = 6 - math.min(_Magnitude3 / 1200, 6) + v175 + v176

    if u67 then
        v178 = v178 * 0.7
        v177 = v177 * 0.8

        local _ = v176 * 0.8
    end
    if 100 < _Magnitude2 and v162 * 4 < v174 then
        if _Magnitude2 < 300 then
            v178 = math.max(v178 - 6, 6)
        elseif _Magnitude2 < 600 then
            v178 = math.max(v178 - 7, 7)
        elseif _Magnitude2 < 1000 then
            v178 = math.max(v178 - 8, 8)
        elseif _Magnitude2 < 1500 then
            v178 = math.max(v178 - 9, 9)
        else
            v178 = math.max(v178 - 10, 10)
        end
    end
    if _Magnitude3 < v178 then
        return false
    end

    local v179 = false
    local v180 = math.max(70, math.min(80, 70 + _Magnitude2 / 300))

    if u67 then
        v180 = v180 * 0.8
    end

    local v181 = Vector3.new(_Position2.X - _Position3.X, 0, _Position2.Z - _Position3.Z)

    if v181.Magnitude > 0 then
        local v182 = -v181.Unit
        local v183 = Vector3.new(_Unit3.X, 0, _Unit3.Z)

        if v183.Magnitude > 0 then
            local _Unit4 = v183.Unit

            v179 = math.deg(math.acos(math.clamp(v182:Dot(_Unit4), -1, 1))) < v180 and true or v179
        end
    end

    local v185 = 0

    if #u117 >= 2 then
        local v186 = u117[#u117].Time - u117[#u117 - 1].Time

        if v186 > 0 then
            local v187 = (u117[#u117].Velocity - u117[#u117 - 1].Velocity).Magnitude / v186

            v185 = math.min(v187 / math.max(_Magnitude2, 0.1), 1)
        end
    end

    table.insert(u118, _VectorVelocity)

    if #u118 > 5 then
        table.remove(u118, 1)
    end

    local v188

    if #u118 <= 1 then
        v188 = 0
    else
        local v189 = u118[#u118 - 1]
        local _Magnitude4 = (_VectorVelocity - v189).Magnitude

        v188 = 1 - math.min(_Magnitude4 / math.max(v189.Magnitude, 0.1), 0.7)
    end
    if v188 >= 0.6 and 0.5 >= v185 or tick() - u119 <= 0.06 then
        return ((_Position2 - (_Position3 + _VectorVelocity * v174)).Unit:Dot(_Unit3) < v177 or (v172 < v177 or v179)) and true or false
    end

    u119 = tick()

    return true
end

local function u193(p191)
    local v192 = require(_ReplicatedStorage.Shared.ReplicatedInstances.Swords):GetSword(p191)

    return v192 and v192.SlashName or 'SlashEffect'
end

task.spawn(function()
    if u59 then
        return
    end

    local v194, v195, v196 = getconnections(_ReplicatedStorage.Remotes.FireSwordInfo.OnClientEvent)

    if v198.Function and islclosure(v198.Function) then
        local v197 = getupvalues(v198.Function)

        if #v197 == 1 and type(v197[1]) == 'table' then
            u59 = v197[1]

            break
        end
    end

    local v198

    v196, v198 = v194(v195, v196)

    if v196 ~= nil then
    else
    end

    task.wait(0.1)
end)
task.spawn(function()
    if u60 then
        return
    end

    local v199, v200, v201 = getconnections(_ReplicatedStorage.Remotes.ParrySuccessAll.OnClientEvent)

    if v202.Function and getinfo(v202.Function).name == 'parrySuccessAll' then
        u60 = v202.Function

        break
    end

    local v202

    v201, v202 = v199(v200, v201)

    if v201 ~= nil then
    else
    end

    task.wait(0.1)
end)
_ReplicatedStorage.Remotes.ParrySuccessAll.OnClientEvent:Connect(function(...)
    local v203 = {...}

    if tostring(v203[4]) == _LocalPlayer.Name then
        if u58 then
            v203[1] = u193(u57)
            v203[3] = u57
        end
    else
        u61 = tick()
    end
    if u60 then
        u60(unpack(v203))
    end
end)

local function u219(p204)
    if p204 then
        u65 = {}

        local v205 = _Workspace
        local v206, v207, v208 = pairs(v205:GetDescendants())

        while true do
            local v209

            v208, v209 = v206(v207, v208)

            if v208 == nil then
                break
            end
            if v209:IsA('BasePart') and v209.Material ~= Enum.Material.SmoothPlastic then
                u65[v209] = v209.Material
                v209.Material = Enum.Material.SmoothPlastic
            end
            if v209:IsA('ParticleEmitter') or (v209:IsA('Beam') or v209:IsA('Trail')) then
                v209.Enabled = false
            end
        end

        _Lighting.GlobalShadows = false
    else
        local v210, v211, v212 = pairs(u65)

        while true do
            local v213

            v212, v213 = v210(v211, v212)

            if v212 == nil then
                break
            end
            if v212 and v212.Parent then
                v212.Material = v213
            end
        end

        local v214 = _Workspace
        local v215, v216, v217 = pairs(v214:GetDescendants())

        while true do
            local v218

            v217, v218 = v215(v216, v217)

            if v217 == nil then
                break
            end
            if v218:IsA('ParticleEmitter') or (v218:IsA('Beam') or v218:IsA('Trail')) then
                v218.Enabled = true
            end
        end

        _Lighting.GlobalShadows = _GlobalShadows
        u65 = {}
    end
end

_LocalPlayer.CharacterAdded:Connect(function(p220)
    u38 = p220
    u40 = p220:WaitForChild('Humanoid')

    if u64 then
        u219(true)
    end
end)

local _ScreenGui2 = Instance.new('ScreenGui', _CoreGui)

_ScreenGui2.Name = 'RiseSpamUI'
_ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui2.Enabled = false

local _Frame3 = Instance.new('Frame', _ScreenGui2)

_Frame3.Size = UDim2.new(0, 200, 0, 80)
_Frame3.Position = UDim2.new(0.5, -100, 0.5, -40)
_Frame3.BackgroundTransparency = 1
_Frame3.Active = true
_Frame3.Draggable = true

local _TextLabel5 = Instance.new('TextLabel', _Frame3)

_TextLabel5.Size = UDim2.new(0, 150, 0, 25)
_TextLabel5.Position = UDim2.new(0.5, -75, 0, 0)
_TextLabel5.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_TextLabel5.Text = 'Rise'
_TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel5.Font = Enum.Font.GothamBold
_TextLabel5.TextSize = 12
_TextLabel5.ZIndex = 2
Instance.new('UICorner', _TextLabel5).CornerRadius = UDim.new(0, 6)

local _TextButton = Instance.new('TextButton', _Frame3)

_TextButton.Size = UDim2.new(1, 0, 0, 50)
_TextButton.Position = UDim2.new(0, 0, 0, 30)
_TextButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_TextButton.Text = 'Status: OFF'
_TextButton.TextColor3 = Color3.fromRGB(255, 50, 50)
_TextButton.Font = Enum.Font.GothamBlack
_TextButton.TextSize = 16
_TextButton.ZIndex = 2
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 6)

_TextButton.MouseButton1Click:Connect(function()
    u70 = not u70

    if u70 then
        _TextButton.Text = 'Status: ON'
        _TextButton.TextColor3 = Color3.fromRGB(50, 255, 50)
        u69 = true
    else
        _TextButton.Text = 'Status: OFF'
        _TextButton.TextColor3 = Color3.fromRGB(255, 50, 50)
        u69 = false
    end
end)
_RunService.Heartbeat:Connect(function()
    if u70 and u69 then
        if tick() - u54 < u55 then
            return
        end

        u54 = tick()

        if u53 ~= 'F Key' then
            local v225 = u115.computeParryData(u47)
            local v226, v227, v228 = pairs(u43)

            while true do
                local v229

                v228, v229 = v226(v227, v228)

                if v228 == nil then
                    break
                end

                v228:FireServer(v229, u44, v225[1], v225[2], v225[3], v225[4])
            end
        else
            _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
            _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.F, false, game)
        end

        task.wait(u71)
    end
end)

local function u247()
    u56['Auto Parry'] = _RunService.PreSimulation:Connect(function()
        local v230 = u115.Get_Ball()
        local v231 = u115.fetchBalls()
        local v232, v233, v234 = ipairs(v231)

        while true do
            local v235

            v234, v235 = v232(v233, v234)

            if v234 == nil then
                break
            end
            if not v235 then
                repeat
                    task.wait()
                until v235
            end

            local _zoomies2 = v235:FindFirstChild('zoomies')

            if not _zoomies2 then
                return
            end

            v235:GetAttributeChangedSignal('target'):Once(function()
                u46 = false
            end)

            if u46 then
                return
            end

            local _target2 = v235:GetAttribute('target')
            local v238

            if v230 then
                v238 = v230:GetAttribute('target')
            else
                v238 = v230
            end

            local _VectorVelocity2 = _zoomies2.VectorVelocity
            local _Magnitude5 = (_LocalPlayer.Character.PrimaryPart.Position - v235.Position).Magnitude
            local _Magnitude6 = _VectorVelocity2.Magnitude
            local v242 = _Stats.Network.ServerStatsItem['Data Ping']:GetValue() / 1000
            local v243 = 1 + (u68 - 50) / 100
            local v244 = (u67 and _Magnitude6 / 4.5 + v242 * _Magnitude6 * 0.5 or _Magnitude6 / 3.75 + v242 * _Magnitude6 * 1) * v243
            local v245 = u115.detectCurve()

            if _target2 == tostring(_LocalPlayer) and getgenv().AerodynamicActive then
                if tick() - (getgenv().AerodynamicTime or 0) >= 0.6 then
                    getgenv().AerodynamicActive = false
                end

                return
            end
            if v238 == tostring(_LocalPlayer) and v245 then
                return
            end
            if _target2 == tostring(_LocalPlayer) and _Magnitude5 <= v244 then
                u115.playParryAnimation()
                u115.triggerParry(u47)

                u46 = true
            end

            local v246 = tick()

            repeat
                _RunService.PreSimulation:Wait()
            until tick() - v246 >= 0.8 or not u46

            u46 = false
        end
    end)
end

v81:Toggle('Auto Parry', true, function(p248)
    if p248 then
        print('Aktive edildi!')
        u247()
    else
        print('Deaktive edildi!')

        if u56['Auto Parry'] then
            u56['Auto Parry']:Disconnect()

            u56['Auto Parry'] = nil
        end
    end
end)

local u249 = nil

local function u256()
    if u249 then
        coroutine.close(u249)

        u249 = nil
        u50 = false
    end

    u249 = coroutine.create(function()
        while true do
            while true do
                local v250 = u114.FetchBall()

                if v250 and v250:FindFirstChild('zoomies') then
                    break
                end

                u50 = false

                task.wait(0.1)
            end

            local _Character2 = _LocalPlayer.Character

            if _Character2 then
                _Character2 = _Character2.PrimaryPart
            end
            if _Character2 then
                local v252 = _ServerStatsItem['Data Ping']:GetValue() / 8
                local v253 = u114.Ball_Properties()
                local v254 = u114.Entity_Properties()
                local v255 = u114.CalcAccuracy({
                    BallProps = v253,
                    EntityProps = v254,
                    Ping = v252,
                })

                u50 = v254.Distance <= v255 * 0.98 and (v253.Distance * 0.98 <= v255 and u45 > 1)

                if u50 then
                    for _ = 1, u49 do
                        task.spawn(function()
                            u115.Parry(false)
                        end)
                    end
                end

                task.wait(0.1)
            else
                u50 = false

                task.wait(0.1)
            end
        end
    end)

    coroutine.resume(u249)
end

v81:Toggle('Auto Spam', true, function(p257)
    if p257 == true then
        print('Aktive edildi!')
        u256()
    else
        print('Deaktive edildi!')

        if u249 then
            coroutine.close(u249)

            u249 = nil
        end
        if u56['Auto Spam'] then
            u56['Auto Spam']:Disconnect()

            u56['Auto Spam'] = nil
        end

        u50 = false
    end
end)
v81:Toggle('Manual Spam', false, function(p258)
    if p258 == true then
        print('Aktive edildi!')

        u69 = true
        _ScreenGui2.Enabled = true
    else
        print('Deaktive edildi!')

        u69 = false
        _ScreenGui2.Enabled = false
    end
end)
v81:Slider('Spam Rate', 1, 100, function(p259)
    u71 = math.floor(p259 / 100 * 0.099 / 0.001 + 0.5) * 0.001 + 0.001

    print('Spam Rate Set To:', u71)
end):SetValue(4)
v81:Section('Auto Parry Settings')

local _ParryMode = v81:Dropdown('Parry Mode', {
    'Random',
}, function(p260)
    u47 = p260

    print('Parry Mode selected:', p260)
end)

_ParryMode:Clear()

local v262, v263, v264 = ipairs({
    'Custom',
    'Random',
    'Straight',
    'Up',
    'Backwards',
    'Right',
    'Left',
    'Dot',
})
local u265 = u114
local u266 = u64
local v267 = u74
local u268 = u46
local u269 = u56
local u270 = u219
local u271 = u68
local u272 = u49
local u273 = u67
local u274 = u115
local u275 = u45
local u276 = _ServerStatsItem
local u277 = u50
local u278 = u47

while true do
    local u279

    v264, u279 = v262(v263, v264)

    if v264 == nil then
        break
    end

    _ParryMode:Add(u279, function()
        u278 = u279

        print('Parry Mode changed to:', u279)
    end)
end

u47 = 'Random'

local _SettingsParry = v267:Tab('Settings Parry')

_SettingsParry:Label('Settings', 'Woahh OP!!!111')

local _AutoParrySpamSettings = _SettingsParry:Section('Auto Parry & Spam Settings')

_SettingsParry:Toggle('Full Accuracy', false, function(p282)
    u273 = p282

    if p282 == true then
        print('Aktive edildi!')
    else
        print('Deaktive edildi!')
    end
end)

local _SpamThreshold = _AutoParrySpamSettings:Slider('Spam Threshold', 10, 100, function(p283)
    u48 = p283 / 100

    print('Spam Threshold:', u48)
end)

print(_SpamThreshold:GetValue() / 100)
_SpamThreshold:SetValue(100)

local _SpamSpeed = _SettingsParry:Slider('Spam Speed', 1, 30, function(p285)
    u272 = p285

    print('Spam Speed:', p285)
end)

print(_SpamSpeed:GetValue())
_SpamSpeed:SetValue(15)
_SettingsParry:Toggle('FOV Modifier', false, function(p287)
    u62 = p287

    if p287 == true then
        print('Aktive edildi!')

        _Workspace.CurrentCamera.FieldOfView = u63
    else
        print('Deaktive edildi!')

        _Workspace.CurrentCamera.FieldOfView = 70
    end
end)

local function u293(p288, p289, p290, p291, p292)
    return (p288 - p289) * (p292 - p291) / (p290 - p289) + p291
end

local _FOVValue = _SettingsParry:Slider('FOV Value', 16, 100, function(p294)
    u63 = u293(p294, 16, 100, 30, 120)
    u63 = math.floor(u63)

    print('Camera FOV:', u63)

    if u62 then
        _Workspace.CurrentCamera.FieldOfView = u63
    end
end)

_FOVValue:SetValue((math.floor(53.333333333333336)))
print(_FOVValue:GetValue())
_SettingsParry:Toggle('Anti-Lag', false, function(p296)
    u266 = p296

    if p296 == true then
        print('Aktive edildi!')
        u270(true)
    else
        print('Deaktive edildi!')
        u270(false)
    end
end)
task.spawn(function()
    task.wait(1)

    if u269['Auto Parry'] == nil then
        u269['Auto Parry'] = _RunService.PreSimulation:Connect(function()
            local v297 = u274.Get_Ball()
            local v298 = u274.fetchBalls()
            local v299, v300, v301 = ipairs(v298)

            while true do
                local v302

                v301, v302 = v299(v300, v301)

                if v301 == nil then
                    break
                end
                if not v302 then
                    repeat
                        task.wait()
                    until v302
                end

                local _zoomies3 = v302:FindFirstChild('zoomies')

                if not _zoomies3 then
                    return
                end

                v302:GetAttributeChangedSignal('target'):Once(function()
                    u268 = false
                end)

                if u268 then
                    return
                end

                local _target3 = v302:GetAttribute('target')
                local v305

                if v297 then
                    v305 = v297:GetAttribute('target')
                else
                    v305 = v297
                end

                local _VectorVelocity3 = _zoomies3.VectorVelocity
                local _Magnitude7 = (_LocalPlayer.Character.PrimaryPart.Position - v302.Position).Magnitude
                local _Magnitude8 = _VectorVelocity3.Magnitude
                local v309 = _Stats.Network.ServerStatsItem['Data Ping']:GetValue() / 1000
                local v310 = 1 + (u271 - 50) / 100
                local v311 = (u273 and _Magnitude8 / 4.5 + v309 * _Magnitude8 * 0.5 or _Magnitude8 / 3.75 + v309 * _Magnitude8 * 1) * v310
                local v312 = u274.detectCurve()

                if _target3 == tostring(_LocalPlayer) and getgenv().AerodynamicActive then
                    if tick() - (getgenv().AerodynamicTime or 0) >= 0.6 then
                        getgenv().AerodynamicActive = false
                    end

                    return
                end
                if v305 == tostring(_LocalPlayer) and v312 then
                    return
                end
                if _target3 == tostring(_LocalPlayer) and _Magnitude7 <= v311 then
                    u274.playParryAnimation()
                    u274.triggerParry(u47)

                    u268 = true
                end

                local v313 = tick()

                repeat
                    _RunService.PreSimulation:Wait()
                until tick() - v313 >= 0.8 or not u268

                u268 = false
            end
        end)
    end
    if u269['Auto Spam'] == nil then
        u269['Auto Spam'] = _RunService.Heartbeat:Connect(function()
            local v314 = u265.FetchBall()

            if v314 and v314:FindFirstChild('zoomies') then
                local _Character3 = _LocalPlayer.Character

                if _Character3 then
                    _Character3 = _Character3.PrimaryPart
                end
                if _Character3 then
                    local v316 = u276['Data Ping']:GetValue() / 8
                    local v317 = u265.Ball_Properties()
                    local v318 = u265.Entity_Properties()
                    local v319 = u265.CalcAccuracy({
                        BallProps = v317,
                        EntityProps = v318,
                        Ping = v316,
                    })

                    u277 = v318.Distance <= v319 * 0.98 and (v317.Distance * 0.98 <= v319 and u275 > 1)

                    if u277 then
                        for _ = 1, u272 do
                            task.spawn(function()
                                u274.Parry(false)
                            end)
                        end
                    end
                else
                    u277 = false
                end
            else
                u277 = false

                return
            end
        end)
    end
end)
