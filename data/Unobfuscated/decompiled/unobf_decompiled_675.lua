
local u1 = hookmetamethod or game.Players.LocalPlayer:Kick()

if not u1 then
    game.Players.LocalPlayer:Remove()
end

local _ = task.wait
local u2 = gethui and gethui() or game:GetService('CoreGui')
local _TweenService = game:GetService('TweenService')
local v4 = next
local v5, v6 = u2:GetChildren()
local u7 = {
    load = 'rbxassetid://9359305192',
    error = 'rbxassetid://3926305904',
}

while true do
    local v8, v9 = v4(v5, v6)

    if v8 == nil then
        break
    end

    v6 = v8

    if v9.Name == 'LuaGuard Loader' then
        v9:Destroy()
    end
end

local function u16(p10, p11)
    local u12 = Instance.new(p10)
    local v13 = next
    local u14 = nil

    while true do
        local u15

        u14, u15 = v13(p11, u14)

        if u14 == nil then
            break
        end

        pcall(function()
            u12[u14] = u15
        end)
    end

    return u12
end

local _ScreenGui = u16('ScreenGui', {
    Parent = u2,
    Name = 'LuaGuard Loader',
})
local _Frame = u16('Frame', {
    Name = 'Loader',
    BackgroundColor3 = Color3.fromRGB(9, 9, 9),
    BorderSizePixel = 0,
    Position = UDim2.new(0.997, 0, 0.11, 0),
    Size = UDim2.new(0, 275, 0, 75),
    AnchorPoint = Vector2.new(1, 1),
})

u16('UICorner', {
    CornerRadius = UDim.new(0, 10),
    Parent = _Frame,
})
u16('ImageLabel', {
    AnchorPoint = Vector2.new(1, 0.5),
    Name = 'Logo',
    Parent = _Frame,
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Position = UDim2.new(0.2, 0, 0.5, 0),
    Size = UDim2.new(0, 45, 0, 45),
    Image = 'rbxassetid://9359218646',
})

local function u23(p19, p20, p21)
    local v22 = _TweenService:Create(p19, TweenInfo.new(p20), p21)

    v22:Play()

    return v22
end

local u24 = {}

function createPopup(p25, p26, p27)
    local u28 = _Frame:Clone()

    u28.Position = UDim2.new(1, 300, 0.11, 0)
    u28.Parent = _ScreenGui

    local _TextLabel = u16('TextLabel', {
        AnchorPoint = Vector2.new(1, 1),
        Font = Enum.Font.SourceSansBold,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 15,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Name = 'Title',
        Text = tostring(p25),
        Position = UDim2.new(0.24, 0, 0.35, 0),
        Parent = u28,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
    local _TextLabel2 = u16('TextLabel', {
        AnchorPoint = Vector2.new(1, 1),
        Font = Enum.Font.SourceSans,
        TextColor3 = Color3.fromRGB(112, 112, 112),
        TextSize = 14,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Name = 'Description',
        Text = tostring(p26),
        Position = UDim2.new(0.24, 0, 0.65, 0),
        Parent = u28,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
    local u31 = nil

    if p27 == 'load' then
        u16('ImageLabel', {
            AnchorPoint = Vector2.new(1, 0.5),
            Name = 'Loader Background',
            Parent = u28,
            BackgroundTransparency = 1,
            Position = UDim2.new(0.95, 0, 0.5, 0),
            Size = UDim2.new(0, 50, 0, 50),
            Image = 'rbxassetid://9359309190',
        })

        local _ImageLabel = u16('ImageLabel', {
            AnchorPoint = Vector2.new(1, 0.5),
            Name = 'Loader Icon',
            Parent = u28,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.new(0.95, 0, 0.5, 0),
            Size = UDim2.new(0, 50, 0, 50),
            Image = u7.load,
        })

        u31 = u16('TextLabel', {
            AnchorPoint = Vector2.new(1, 0.5),
            Name = 'Loading Text',
            Parent = u28,
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.new(0.95, 0, 0.5, 0),
            Size = UDim2.new(0, 50, 0, 50),
            Font = Enum.Font.SourceSansSemibold,
            Text = '0%',
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextSize = 13,
        })

        task.spawn(function()
            while _ImageLabel:IsDescendantOf(u2) do
                u23(_ImageLabel, 1, {
                    Rotation = -40,
                }).Completed:Wait()
                u23(_ImageLabel, 1.2, {Rotation = 360}).Completed:Wait()

                _ImageLabel.Rotation = 0

                task.wait()
            end
        end)
    elseif p27 == 'error' then
        u16('ImageLabel', {
            AnchorPoint = Vector2.new(1, 0.5),
            Name = 'Loader Error',
            Parent = u28,
            BackgroundTransparency = 1,
            Position = UDim2.new(0.95, 0, 0.5, 0),
            Size = UDim2.new(0, 50, 0, 50),
            Image = u7.error,
            ImageColor3 = Color3.fromRGB(26, 11, 140),
            ImageRectOffset = Vector2.new(964, 84),
            ImageRectSize = Vector2.new(36, 36),
        })
    end

    local v33 = next
    local v34 = u24
    local v35 = nil

    while true do
        local v36

        v35, v36 = v33(v34, v35)

        if v35 == nil then
            break
        end

        v36:down()
    end

    u23(u28, 0.5, {
        Position = UDim2.new(0.997, 0, 0.11, 0),
    }).Completed:Wait()

    local u45 = {
        close = function(_)
            u23(u28, 0.2, {
                Position = u28.Position + UDim2.new(0, 350, 0, 0),
            }).Completed:Wait()
            u28:Destroy()

            local v37 = table.find(u24, u45)
            local v38 = next
            local v39 = u24
            local v40 = nil

            while true do
                local v41

                v40, v41 = v38(v39, v40)

                if v40 == nil then
                    break
                end
                if v40 < v37 then
                    v41:up()
                end
            end

            table.remove(u24, table.find(u24, u45))
        end,
        set_progress = function(_, p42)
            if u31 then
                u31.Text = tostring(p42) .. '%'
            end
        end,
        set_title = function(_, p43)
            _TextLabel.Text = tostring(p43)
        end,
        set_description = function(_, p44)
            _TextLabel2.Text = tostring(p44)
        end,
        down = function(_)
            u23(u28, 0.2, {
                Position = u28.Position + UDim2.new(0, 0, 0, 80),
            })
        end,
        up = function(_)
            u23(u28, 0.2, {
                Position = u28.Position + UDim2.new(0, 0, 0, -80),
            })
        end,
        destroy = function(_)
            _ScreenGui:Destroy()
        end,
    }

    table.insert(u24, u45)

    return u45
end

local _AstralGuard = createPopup('AstralGuard', 'Authenticating..', 'load')

_AstralGuard:set_progress(5)
_AstralGuard:set_description('Authenticating..')

if getgenv().ran then
    getgenv().ran = false
else
    getgenv().ran = true
end

local v47 = 'astral.lua'
local v48 = v47 .. '/Builds'

if not isfolder(v47) then
    makefolder(v47)
end
if not isfolder(v48) then
    makefolder(v48)
end

local v49 = getgc(true)
local v50 = true

for v51 = 1, #v49 do
    if v49[v51] == v49 then
        v50 = not v50

        while v50 do end
    end
end

while v50 do end

local _create = coroutine.create
local _resume = coroutine.resume
local _ = coroutine.status
local u54 = typeof or type
local u55 = debug

if u55 then
    u55 = u55.getinfo
end

local v56 = {
    math.random,
    os.time,
    getrenv,
    islclosure,
    request,
    loadstring,
    isreadonly,
}

local function u59(p57)
    local v58 = u54(p57) == 'function' and u55

    if v58 then
        v58 = u55(p57).what == 'C'
    end

    return v58
end
local function u63(p60, ...)
    if p60 then
        if u54(p60) ~= 'function' then
            u1(game, '__namecall', function()
                return nil
            end)
            u1(game, '__newindex', function()
                return nil
            end)
            u1(game, '__index', function()
                return nil
            end)
        end
        if not u59(_resume) then
            u1(game, '__namecall', function()
                return nil
            end)
            u1(game, '__newindex', function()
                return nil
            end)
            u1(game, '__index', function()
                return nil
            end)
        end

        local v61, v62 = _resume(_create(p60), ...)

        if v61 then
            return true, v62
        else
            return false, v62
        end
    else
        return false, nil
    end
end
local function v65(p64)
    return (p64 == true or p64 == false) and 'b' or (u63(function()
        return p64 + 0
    end) and 'n' or (u63(function()
        return '' .. p64
    end) and 's' or (u63(function()
        return next(p64)
    end) and 't' or (u63(function()
        return p64.ClassName
    end) and 'd' or (u63(function()
        return p64()
    end) and 'f' or 'l')))))
end

local v66, v67, v68 = pairs(v56)

while true do
    local v69

    v68, v69 = v66(v67, v68)

    if v68 == nil then
        break
    end
    if debug.getinfo(v69).what ~= 'C' or (not islclosure(v65) or debug.getinfo(v65).what == 'C') then
        for _ = 1, 20000 do
            task.spawn(function()
                messagebox('NICE TRY!', 'JOHN DOE TECHNOLOGIES...', 2)
                u1(game, '__namecall', function()
                    return nil
                end)
                u1(game, '__newindex', function()
                    return nil
                end)
                u1(game, '__index', function()
                    return nil
                end)
            end)
        end

        while true do end
    end
end

if isreadonly(os) and isreadonly(math) then
    if spawn ~= getrenv().spawn or (os.time ~= getrenv().os.time or (os.Date ~= getrenv().os.Date or os ~= getrenv().os)) then
        for _ = 1, 20000 do
            task.spawn(function()
                messagebox('NICE TRY!', 'JOHN DOE TECHNOLOGIES.', 2)
                u1(game, '__namecall', function()
                    return nil
                end)
                u1(game, '__newindex', function()
                    return nil
                end)
                u1(game, '__index', function()
                    return nil
                end)
            end)
        end

        while true do end
    else
        _AstralGuard:set_progress(25)
        _AstralGuard:set_description('Authenticating..')
        game:GetService('HttpService')

        local v70 = os.time() / 10000 * 9000000000

        crypt.base64_encode(tostring(v70))

        local v71 = crypt.base64.decode(getgenv().key)
        local v72 = crypt.decrypt(v71, 'exJMP04kzDNyk7d4obbO4EBacn1WJpVAIbYUjpsazM0', '3341244125343564123142', 'cbc', nil, nil, nil)
        local v73 = tonumber(v72:sub(1, 10))
        local v74 = tonumber(v72:sub(11, 14))

        v72:sub(15, 15)

        local v75 = v73 - v74

        _AstralGuard:set_progress(50)
        _AstralGuard:set_description('Authenticating..')

        if os.time() >= v75 then
            createPopup('INVALID', 'INVALID KEY!', 'error')
            print('\u{fffd}\u{fffd} INVALID or EXPIRED')
        else
            _AstralGuard:set_description('Authenticated!')
            print('\u{fffd}\u{fffd} AUTH VALID UNTIL:', os.date('!*t', v75).day)
            warn('\u{fffd}\u{fffd}\u{fe0f} [ASTRAL.LUA] - Installing required assets..')

            if not isfolder('astral.lua') then
                makefolder('astral.lua')
            end

            warn('\u{fffd}\u{fffd}\u{fe0f} [ASTRAL.LUA] - Installed astral.lua folder')

            if not isfolder('astral.lua/Universal') then
                makefolder('astral.lua/Universal')
            end

            warn('\u{fffd}\u{fffd}\u{fe0f} [ASTRAL.LUA] - Installed astral.lua/Universal folder')

            if not isfolder('astral.lua/Universal/MachineLearning') then
                makefolder('astral.lua/Universal/MachineLearning')
            end

            warn('\u{fffd}\u{fffd}\u{fe0f} [ASTRAL.LUA] - Installed Machine Learning folder')

            if not isfile('astral.lua/Universal/MachineLearning/HitScanPattern.lua') then
                writefile('astral.lua/Universal/MachineLearning/HitScanPattern.lua', '')
            end

            loadstring(readfile('astral.lua/Universal/MachineLearning/HitScanPattern.lua'))()
            warn('\u{fffd}\u{fffd}\u{fe0f} [ASTRAL.LUA] - Installed HitScanPattern.lua')

            if not isfolder('astral.lua/Universal/Custom') then
                makefolder('astral.lua/Universal/Custom')
            end

            warn('\u{fffd}\u{fffd}\u{fe0f} [ASTRAL.LUA] - Installed astral.lua/Universal/Custom folder')
            writefile('astral.lua/Universal/Custom/Universal.lua', game:HttpGet('https://raw.githubusercontent.com/hvh-boss/astral.lua/refs/heads/main/Universal/Assets/Universal.lua'))
            writefile('astral.lua/Universal/Custom/Examples.lua', game:HttpGet('https://raw.githubusercontent.com/hvh-boss/astral.lua/refs/heads/main/Universal/Assets/Examples.lua'))

            if isfile('astral.lua/Universal/Custom/' .. CustomScript) then
                warn('\u{fffd}\u{fffd}\u{fe0f} [ASTRAL.LUA] - Installed default.lua funcs')
            end

            warn('\u{fffd}\u{fffd} [ASTRAL.LUA] - Assets installed')

            getgenv().EspFolder = Instance.new('Folder', cloneref(game:GetService('CoreGui')))
            EspFolder.Name = 'EspFolder'
            getgenv().Players = cloneref(game:GetService('Players'))
            getgenv().Lighting = cloneref(game:GetService('Lighting'))
            getgenv().ReplicatedStorage = cloneref(game:GetService('ReplicatedStorage'))

            local v76 = getgenv()
            local v77 = cloneref(game:GetService('UserInputService'))

            UserInputService = cloneref(game:GetService('UserInputService'))
            v76.UIS = v77
            getgenv().RunService = game:GetService('RunService')
            getgenv().Camera = workspace.CurrentCamera
            getgenv().LocalPlayer = Players.LocalPlayer
            getgenv().Mouse = LocalPlayer:GetMouse()
            getgenv().GC = {
                Drawing = {
                    Line = setmetatable(table.create(100, nil), {
                        __mode = 'v',
                    }),
                },
                Characters = setmetatable(table.create(100, nil), {
                    __mode = 'v',
                }),
                Players = {
                    Connections = setmetatable(table.create(100, nil), {
                        __mode = 'v',
                    }),
                },
                Raycast = {
                    Enabled = true,
                    WithRadius = {
                        Enabled = true,
                        Value = 50,
                        Character = nil,
                    },
                    WithRaycast = {
                        Enabled = true,
                        Character = nil,
                    },
                    WithTeammate = {
                        Enabled = true,
                        Character = nil,
                    },
                },
            }
            getgenv().SETTINGS = {
                Movement = {
                    Legit = {
                        WalkSpeed = {
                            Enabled = false,
                            Value = 20,
                        },
                        JumpPower = {
                            Enabled = false,
                            Value = 50,
                        },
                        Bunnyhop = {
                            Enabled = false,
                            Strafe = false,
                            StrafeValue = 100,
                            Delay = 0,
                        },
                    },
                    Rage = {
                        AntiAim = {
                            Enabled = false,
                            Type = 'Jitter',
                            YawOffset = 1,
                        },
                    },
                },
                Client = {
                    BulletTracer = {
                        Enabled = false,
                        Lifetime = 0.5,
                        Transparency = 0.1,
                        Color = Color3.fromRGB(0, 0, 125),
                    },
                    DeathAnim = {
                        Enabled = false,
                        Color = Color3.fromRGB(0, 0, 255),
                    },
                    ForceFov = {
                        Enabled = false,
                        Value = 90,
                    },
                    Ambient = {
                        Enabled = false,
                        Ambient = Color3.new(0, 0, 0),
                        OutdoorAmbient = Color3.new(128, 128, 128),
                        TimeOfDay = 12,
                    },
                    ThirdPerson = {
                        Enabled = false,
                        Value = 20,
                    },
                },
                ESP = {
                    Type = 'Bottom',
                    Line = {
                        Enabled = false,
                        Transparency = 0.3,
                        Thickness = 2,
                        Color = Color3.new(1, 1, 1),
                    },
                    Highlight = {
                        Enabled = false,
                        Teamcheck = false,
                        FillTransparency = 0.8,
                        OutlineTransparency = 0.8,
                        Color = Color3.new(1, 1, 1),
                    },
                },
                LegitBot = {
                    MaxDistance = 50000,
                    Target = nil,
                    Enabled = false,
                    Teamcheck = false,
                    Radius = 60,
                    Smoothness = 100,
                    Wallcheck = true,
                    Hitbox = 'Head',
                    Fov = true,
                    Line = true,
                    Keybind = Enum.UserInputType.MouseButton1,
                    Drawing = {},
                    Type = 'Aimlock',
                },
                Triggerbot = {
                    Enabled = false,
                    Teamcheck = false,
                    Hitbox = 'Any',
                    ReactionTime = 0.01,
                },
                RageBot = {
                    Enabled = false,
                    Teamcheck = true,
                    Radius = 30,
                    Smoothness = 10,
                    Wallcheck = true,
                },
            }

            local v78, v79, v80 = pairs(Players:GetPlayers())

            while true do
                local v81, v82 = v78(v79, v80)

                if v81 == nil then
                    break
                end

                v80 = v81

                if v82.Character then
                    local v83, v84, v85 = ipairs(v82.Character:GetDescendants())

                    while true do
                        local v86, v87 = v83(v84, v85)

                        if v86 == nil then
                            break
                        end

                        v85 = v86

                        if v87:IsA('BasePart') and not (string.match(v87.Name, 'Head') or (string.match(v87.Name, 'Torso') or (string.match(v87.Name, 'Arm') or (string.match(v87.Name, 'Leg') or string.match(v87.Name, 'HumanoidRootPart'))))) then
                            v87.CanQuery = false
                        end
                    end
                else
                    v82.CharacterAdded:Connect(function(p88)
                        local v89, v90, v91 = ipairs(p88:GetDescendants())

                        while true do
                            local v92

                            v91, v92 = v89(v90, v91)

                            if v91 == nil then
                                break
                            end
                            if v92:IsA('BasePart') and not (string.match(v92.Name, 'Head') or (string.match(v92.Name, 'Torso') or (string.match(v92.Name, 'Arm') or (string.match(v92.Name, 'Leg') or string.match(v92.Name, 'HumanoidRootPart'))))) then
                                v92.CanQuery = false
                            end
                        end
                    end)
                end
            end

            Players.PlayerAdded:Connect(function(p93)
                p93.CharacterAdded:Connect(function(p94)
                    local v95, v96, v97 = ipairs(p94:GetDescendants())

                    while true do
                        local v98

                        v97, v98 = v95(v96, v97)

                        if v97 == nil then
                            break
                        end
                        if v98:IsA('BasePart') and not (string.match(v98.Name, 'Head') or (string.match(v98.Name, 'Torso') or (string.match(v98.Name, 'Arm') or (string.match(v98.Name, 'Leg') or string.match(v98.Name, 'HumanoidRootPart'))))) then
                            v98.CanQuery = false
                        end
                    end
                end)
            end)

            local _Circle = Drawing.new('Circle')

            _Circle.Radius = SETTINGS.LegitBot.Radius
            _Circle.Color = Color3.new(255, 255, 255)
            _Circle.Filled = false
            _Circle.NumSides = 360
            _Circle.Position = Vector2.new(Camera.ViewportSize.X, Camera.ViewportSize.Y)
            _Circle.Transparency = 1
            _Circle.Thickness = 2
            _Circle.Visible = false

            local _Circle2 = Drawing.new('Circle')

            _Circle2.Radius = SETTINGS.RageBot.Radius
            _Circle2.Color = Color3.new(255, 255, 255)
            _Circle2.Filled = false
            _Circle2.NumSides = 360
            _Circle2.Position = Vector2.new(Camera.ViewportSize.X, Camera.ViewportSize.Y)
            _Circle2.Transparency = 1
            _Circle2.Thickness = 2
            _Circle2.Visible = false

            loadstring(readfile('astral.lua/Universal/Custom/' .. CustomScript))()
            warn('[ASTRAL.LUA] - Successfuly overwrited function with: ' .. CustomScript)

            getgenv().GetCharacter = getgenv().GetCharacter or function(p101)
                return p101.Character
            end
            getgenv().GetTeammate = getgenv().GetTeammate or function(p102)
                return p102.Team
            end
            getgenv().IsVisible = getgenv().IsVisible or function(p103, p104)
                local v105 = GetCharacter(LocalPlayer)

                if not (p104 or v105) then
                    return false
                end

                local v106 = p104.HumanoidRootPart.Position - p103
                local v107 = RaycastParams.new()

                v107.FilterDescendantsInstances = {Camera, v105}
                v107.FilterType = Enum.RaycastFilterType.Blacklist
                v107.IgnoreWater = true

                local v108 = workspace:Raycast(p103, v106, v107)

                return v108 == nil and true or v108.Instance:IsDescendantOf(p104)
            end
            getgenv().EspPositionType = getgenv().EspPositionType or function()
                if SETTINGS.ESP.Type == 'Mouse' then
                    return Vector2.new(Mouse.X, Mouse.Y + 60)
                end
                if SETTINGS.ESP.Type ~= 'Head' or not GetCharacter(LocalPlayer) then
                    if SETTINGS.ESP.Type == 'Top' then
                        return Vector2.new(Camera.ViewportSize.X / 2, 0)
                    end
                    if SETTINGS.ESP.Type == 'Bottom' then
                        local _ = Vector2.new
                        local _ = Camera.ViewportSize.X / 2
                        local _ = Camera.ViewportSize.Y
                    end
                elseif GetCharacter(LocalPlayer):FindFirstChild('Head') then
                    local v109, _ = Convert3DTo2D(GetCharacter(LocalPlayer).Head.Position)

                    return v109
                end
            end
            getgenv().DrawLine = getgenv().DrawLine or function(p110, p111)
                local _Line = Drawing.new('Line')

                _Line.From = p110
                _Line.To = p111
                _Line.Visible = true

                return _Line
            end
            getgenv().Convert3DTo2D = getgenv().Convert3DTo2D or function(p113)
                local v114, v115 = Camera:WorldToViewportPoint(p113)

                return Vector2.new(v114.X, v114.Y), v115
            end
            getgenv().SetCamPos = getgenv().SetCamPos or function(p116, p117)
                local v118 = 1 - 1 / p117
                local _CFrame = Camera.CFrame
                local v120 = CFrame.new(Camera.CFrame.Position, p116)

                if p117 == 100 then
                    Camera.CFrame = v120
                else
                    Camera.CFrame = _CFrame:Lerp(v120, v118)
                end
            end
            getgenv().ClosestToMouseRadius = getgenv().ClosestToMouseRadius or function(p121, p122, p123)
                local _huge = math.huge
                local _MaxDistance = SETTINGS.LegitBot.MaxDistance
                local v126, v127, v128 = ipairs(Players:GetPlayers())
                local v129 = nil

                while true do
                    local v130

                    v128, v130 = v126(v127, v128)

                    if v128 == nil then
                        break
                    end
                    if v130 ~= LocalPlayer and (GetCharacter(v130) and GetCharacter(LocalPlayer)) then
                        local _HumanoidRootPart = GetCharacter(v130):FindFirstChild('HumanoidRootPart')

                        if _HumanoidRootPart then
                            local v132, _ = Camera:WorldToScreenPoint(_HumanoidRootPart.Position)
                            local v133 = Vector2.new(Mouse.X, Mouse.Y)
                            local _Magnitude = (Vector2.new(v132.X, v132.Y) - v133).Magnitude
                            local _Magnitude2 = (_HumanoidRootPart.Position - GetCharacter(LocalPlayer):FindFirstChild('HumanoidRootPart').Position).Magnitude

                            if _Magnitude <= p123 and (_Magnitude < _huge and v132.Z >= 0) and ((not p121 or GetTeammate(v130) ~= GetTeammate(LocalPlayer)) and ((not p122 or IsVisible(Camera.CFrame.Position, GetCharacter(v130))) and _Magnitude2 < _MaxDistance)) then
                                v129 = GetCharacter(v130)
                                _MaxDistance = _Magnitude2
                                _huge = _Magnitude
                            end
                        end
                    end
                end

                return v129
            end
            getgenv().mouse1click = getgenv().mouse1click

            local u136 = {}
            local u137 = tick()
            local u138 = tick()
            local u139 = LocalPlayer:GetMouse()
            local _CameraMinZoomDistance = LocalPlayer.CameraMinZoomDistance
            local _CameraMaxZoomDistance = LocalPlayer.CameraMaxZoomDistance
            local u142 = 0

            RunService.RenderStepped:Connect(function()
                if SETTINGS.Triggerbot.Enabled then
                    local _Target = u139.Target

                    if not (_Target and _Target:IsA('BasePart')) then
                        u142 = 0

                        return
                    end

                    local _Model = _Target:FindFirstAncestorWhichIsA('Model')
                    local v145 = game.Players:GetPlayerFromCharacter(_Model)

                    if v145 and (GetTeammate(v145) ~= GetTeammate(LocalPlayer) and (SETTINGS.Triggerbot.Hitbox == 'Any' or _Target.Name == SETTINGS.Triggerbot.Hitbox)) then
                        if u142 == 0 then
                            u142 = tick()
                        end
                        if tick() - u142 >= SETTINGS.Triggerbot.ReactionTime and tick() - u138 >= CB_ENV.gun.FireRate.Value then
                            mouse1click()

                            u138 = tick()
                            u142 = 0
                        end
                    else
                        u142 = 0
                    end
                end
            end)
            RunService.RenderStepped:Connect(function()
                if SETTINGS.LegitBot.Enabled then
                    task.spawn(function()
                        getgenv().ClosestToMouse = ClosestToMouseRadius(SETTINGS.LegitBot.Teamcheck, SETTINGS.LegitBot.Wallcheck, SETTINGS.LegitBot.Radius)
                    end)
                    task.defer(function()
                        local v146, v147, v148 = ipairs(SETTINGS.LegitBot.Drawing)

                        while true do
                            local v149

                            v148, v149 = v146(v147, v148)

                            if v148 == nil then
                                break
                            end

                            v149.Visible = false

                            v149:Remove()
                        end

                        SETTINGS.LegitBot.Drawing = {}
                    end)

                    if getgenv().ClosestToMouse then
                        local u150 = getgenv().ClosestToMouse[SETTINGS.LegitBot.Hitbox]

                        task.defer(function()
                            if SETTINGS.LegitBot.Line then
                                local v151 = DrawLine(Vector2.new(Mouse.X, Mouse.Y + 60), Convert3DTo2D(u150.Position), 1, 1)

                                table.insert(SETTINGS.LegitBot.Drawing, v151)

                                v151.Thickness = 1
                                v151.Transparency = 1
                                v151.Color = Color3.new(1, 1, 1)
                            end
                        end)

                        if SETTINGS.LegitBot.Type == 'Aimlock' then
                            if Options.AimbotKB:GetState() then
                                SetCamPos(u150.Position, SETTINGS.LegitBot.Smoothness)
                            end
                        else
                            return
                        end
                    else
                        return
                    end
                else
                    if SETTINGS.LegitBot.Type == 'Silentaim' then
                        task.spawn(function()
                            getgenv().ClosestToMouse = ClosestToMouseRadius(SETTINGS.LegitBot.Teamcheck, SETTINGS.LegitBot.Wallcheck, SETTINGS.LegitBot.Radius)
                        end)
                    end

                    return
                end
            end)
            game:GetService('RunService').RenderStepped:Connect(function()
                task.defer(function()
                    if SETTINGS.Client.ThirdPerson.Enabled then
                        if Options.ThirdPerson:GetState() then
                            LocalPlayer.CameraMaxZoomDistance = SETTINGS.Client.ThirdPerson.Value
                            LocalPlayer.CameraMinZoomDistance = SETTINGS.Client.ThirdPerson.Value
                        else
                            LocalPlayer.CameraMaxZoomDistance = _CameraMaxZoomDistance
                            LocalPlayer.CameraMinZoomDistance = _CameraMinZoomDistance
                        end
                    end
                end)
                task.defer(function()
                    if SETTINGS.Movement.Legit.Bunnyhop.Enabled then
                        if UIS:IsKeyDown(Enum.KeyCode.Space) then
                            if not GetCharacter(LocalPlayer) then
                                return
                            end

                            local v152 = GetCharacter(LocalPlayer)
                            local _Humanoid = GetCharacter(LocalPlayer):FindFirstChild('Humanoid')
                            local _HumanoidRootPart2 = GetCharacter(LocalPlayer):FindFirstChild('HumanoidRootPart')

                            if v152 and (_Humanoid and _HumanoidRootPart2) then
                                if _Humanoid:GetState() ~= Enum.HumanoidStateType.Freefall and tick() - u137 > SETTINGS.Movement.Legit.Bunnyhop.Delay then
                                    u137 = tick()

                                    _Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                                end

                                local v155 = UserInputService:IsKeyDown('A') and 90 or 0
                                local v156 = UserInputService:IsKeyDown('S') and 180 or v155
                                local v157 = UserInputService:IsKeyDown('D') and 270 or v156

                                if UserInputService:IsKeyDown('A') then
                                    v157 = UserInputService:IsKeyDown('W') and 45 or v157
                                end
                                if UserInputService:IsKeyDown('D') then
                                    v157 = UserInputService:IsKeyDown('W') and 315 or v157
                                end
                                if UserInputService:IsKeyDown('D') then
                                    v157 = UserInputService:IsKeyDown('S') and 225 or v157
                                end
                                if UserInputService:IsKeyDown('A') then
                                    v157 = UserInputService:IsKeyDown('S') and 145 or v157
                                end

                                local _, v158, _ = Camera.CFrame:ToOrientation()
                                local v159 = CFrame.new(Camera.CFrame.Position) * CFrame.Angles(0, v158, 0) * CFrame.Angles(0, math.rad(v157), 0)

                                _HumanoidRootPart2.CFrame = _HumanoidRootPart2.CFrame + Vector3.new(v159.LookVector.X, 0, v159.LookVector.Z) * SETTINGS.Movement.Legit.Bunnyhop.StrafeValue / 50
                            end
                        end
                    end
                end)
                task.defer(function()
                    local v160 = GetCharacter(LocalPlayer)

                    if v160 then
                        local _Humanoid2 = v160:FindFirstChild('Humanoid')

                        if v160 then
                            if SETTINGS.Movement.Legit.JumpPower.Enabled then
                                if not _Humanoid2 then
                                    return
                                end
                                if _Humanoid2 then
                                    _Humanoid2.JumpPower = SETTINGS.Movement.Legit.JumpPower.Value
                                end
                            end
                            if SETTINGS.Movement.Legit.WalkSpeed.Enabled then
                                if not _Humanoid2 then
                                    return
                                end
                                if _Humanoid2 then
                                    _Humanoid2.WalkSpeed = SETTINGS.Movement.Legit.WalkSpeed.Value
                                end
                            end
                            if SETTINGS.Movement.Rage.AntiAim.Enabled then
                                if not _Humanoid2 then
                                    return
                                end

                                local _HumanoidRootPart3 = v160.HumanoidRootPart

                                if SETTINGS.Movement.Rage.AntiAim.Type ~= 'None' then
                                    if SETTINGS.Movement.Rage.AntiAim.Type ~= 'Jitter' then
                                        if SETTINGS.Movement.Rage.AntiAim.Type ~= 'Underground' then
                                            if SETTINGS.Movement.Rage.AntiAim.Type ~= 'Spin' then
                                                if SETTINGS.Movement.Rage.AntiAim.Type ~= 'Freeze' then
                                                    if SETTINGS.Movement.Rage.AntiAim.Type ~= 'Target' then
                                                        if SETTINGS.Movement.Rage.AntiAim.Type == 'Backward' then
                                                            if _Humanoid2.AutoRotate == true then
                                                                _Humanoid2.AutoRotate = false
                                                            end

                                                            local _CFrame2 = Camera.CFrame
                                                            local v164 = Vector3.new(_CFrame2.LookVector.X, 0, _CFrame2.LookVector.Z)

                                                            _HumanoidRootPart3.CFrame = CFrame.new(_HumanoidRootPart3.Position, _HumanoidRootPart3.Position + -v164) * CFrame.Angles(0, SETTINGS.Movement.Rage.AntiAim.YawOffset, 0)
                                                        end
                                                    else
                                                        if _Humanoid2.AutoRotate == true then
                                                            _Humanoid2.AutoRotate = false
                                                        end

                                                        local _huge2 = math.huge
                                                        local v166, v167, v168 = pairs(game.Players:GetPlayers())
                                                        local v169 = nil

                                                        while true do
                                                            local v170

                                                            v168, v170 = v166(v167, v168)

                                                            if v168 == nil then
                                                                break
                                                            end

                                                            local v171 = GetCharacter(v170)
                                                            local _HumanoidRootPart4 = v171:FindFirstChild('HumanoidRootPart')

                                                            if v170 ~= LocalPlayer and (v171 and (_HumanoidRootPart3 and _HumanoidRootPart4)) then
                                                                local _Magnitude3 = (_HumanoidRootPart3.Position - _HumanoidRootPart4.Position).Magnitude

                                                                if _Magnitude3 < _huge2 then
                                                                    local _Unit = (_HumanoidRootPart3.Position - _HumanoidRootPart4.Position).Unit

                                                                    v169 = Vector3.new(-_Unit.X, 0, -_Unit.Z)
                                                                    _HumanoidRootPart3.CFrame = CFrame.new(_HumanoidRootPart3.Position, _HumanoidRootPart3.Position + v169) * CFrame.Angles(0, math.rad(SETTINGS.Movement.Rage.AntiAim.YawOffset), 0)
                                                                    _huge2 = _Magnitude3
                                                                end
                                                            end
                                                        end

                                                        if v169 ~= nil then
                                                            _HumanoidRootPart3.CFrame = CFrame.new(_HumanoidRootPart3.Position, _HumanoidRootPart3.Position + v169) * CFrame.Angles(0, math.rad(SETTINGS.Movement.Rage.AntiAim.YawOffset), 0)
                                                        end
                                                    end
                                                elseif _Humanoid2.AutoRotate == true then
                                                    _Humanoid2.AutoRotate = false
                                                end
                                            else
                                                if _Humanoid2.AutoRotate == true then
                                                    _Humanoid2.AutoRotate = false
                                                end

                                                _HumanoidRootPart3.CFrame = _HumanoidRootPart3.CFrame * CFrame.Angles(0, math.rad(SETTINGS.Movement.Rage.AntiAim.YawOffset), 0)
                                            end
                                        elseif _HumanoidRootPart3 then
                                            local _ = 1 + 1

                                            u136[1] = _HumanoidRootPart3.CFrame
                                            u136[2] = _HumanoidRootPart3.AssemblyLinearVelocity
                                            _HumanoidRootPart3.CFrame = (_HumanoidRootPart3.CFrame + Vector3.new(0, -SETTINGS.Movement.Rage.AntiAim.YawOffset, 0)) * CFrame.Angles(0, 0, math.pi)

                                            RunService.RenderStepped:Wait()

                                            _HumanoidRootPart3.CFrame = u136[1]
                                            _HumanoidRootPart3.AssemblyLinearVelocity = u136[2]
                                        end
                                    else
                                        if _Humanoid2.AutoRotate == true then
                                            _Humanoid2.AutoRotate = false
                                        end

                                        _HumanoidRootPart3.CFrame = _HumanoidRootPart3.CFrame * CFrame.Angles(0, math.rad(math.random(0, SETTINGS.Movement.Rage.AntiAim.YawOffset)), 0)
                                    end
                                elseif _Humanoid2.AutoRotate == false then
                                    _Humanoid2.AutoRotate = true
                                end
                            elseif _Humanoid2.AutoRotate == false then
                                _Humanoid2.AutoRotate = true
                            end
                        end
                    else
                        return
                    end
                end)
            end)

            local _ = Camera.FieldOfView
            local _Ambient = Lighting.Ambient
            local _OutdoorAmbient = Lighting.OutdoorAmbient
            local _TimeOfDay = Lighting.TimeOfDay
            local u178 = false

            game:GetService('RunService').RenderStepped:Connect(function()
                _Circle.Position = Vector2.new(Mouse.X, Mouse.Y + 60)
                _Circle.Visible = SETTINGS.LegitBot.Fov

                task.spawn(function()
                    local v179, v180, v181 = pairs(GC.Drawing.Line)

                    while true do
                        local v182

                        v181, v182 = v179(v180, v181)

                        if v181 == nil then
                            break
                        end

                        v182.Visible = false

                        v182:Remove()
                    end

                    GC.Drawing.Line = {}
                end)
                task.defer(function()
                    if SETTINGS.ESP.Line.Enabled then
                        local v183, v184, v185 = ipairs(Players:GetPlayers())

                        while true do
                            local v186

                            v185, v186 = v183(v184, v185)

                            if v185 == nil then
                                break
                            end
                            if LocalPlayer ~= v186 then
                                local v187 = GetCharacter(v186)

                                if not v187 then
                                    return
                                end

                                local _HumanoidRootPart5 = v187:FindFirstChild('HumanoidRootPart')

                                if _HumanoidRootPart5 then
                                    local v189, v190 = Convert3DTo2D(_HumanoidRootPart5.Position)
                                    local v191 = EspPositionType()

                                    if v190 then
                                        local v192 = DrawLine(v191, v189)

                                        table.insert(GC.Drawing.Line, v192)

                                        v192.Color = SETTINGS.ESP.Line.Color
                                        v192.Transparency = SETTINGS.ESP.Line.Transparency
                                        v192.Thickness = SETTINGS.ESP.Line.Thickness
                                    end
                                end
                            end
                        end
                    end
                end)
                task.defer(function()
                    if SETTINGS.Client.ForceFov.Enabled then
                        Camera.FieldOfView = SETTINGS.Client.ForceFov.Value
                        u178 = false
                    elseif not u178 then
                        u178 = true
                    end
                    if SETTINGS.Client.Ambient.Enabled then
                        Lighting.Ambient = SETTINGS.Client.Ambient.Ambient
                        Lighting.OutdoorAmbient = SETTINGS.Client.Ambient.OutdoorAmbient
                        Lighting.TimeOfDay = SETTINGS.Client.Ambient.TimeOfDay
                    else
                        Lighting.Ambient = _Ambient
                        Lighting.OutdoorAmbient = _OutdoorAmbient
                        Lighting.TimeOfDay = _TimeOfDay
                    end
                end)
                task.defer(function()
                    if SETTINGS.ESP.Highlight.Enabled then
                        local v193, v194, v195 = pairs(game.Players:GetPlayers())

                        while true do
                            local v196

                            v195, v196 = v193(v194, v195)

                            if v195 == nil then
                                break
                            end

                            local v197 = GetCharacter(v196)

                            if v196 ~= game.Players.LocalPlayer and v197 then
                                if EspFolder:FindFirstChild(v196.Name) then
                                    local v198 = EspFolder[v196.Name]

                                    v198.Adornee = v197
                                    v198.FillTransparency = SETTINGS.ESP.Highlight.FillTransparency
                                    v198.OutlineTransparency = SETTINGS.ESP.Highlight.OutlineTransparency

                                    if SETTINGS.ESP.Highlight.TeamCheck then
                                        v198.FillColor = v196.TeamColor.Color
                                    else
                                        v198.FillColor = SETTINGS.ESP.Highlight.Color
                                    end
                                else
                                    local _Highlight = Instance.new('Highlight')

                                    _Highlight.Name = v196.Name
                                    _Highlight.Parent = EspFolder
                                end
                            end
                        end
                    else
                        local v200, v201, v202 = pairs(EspFolder:GetChildren())

                        while true do
                            local v203

                            v202, v203 = v200(v201, v202)

                            if v202 == nil then
                                break
                            end

                            v203:Destroy()
                        end
                    end
                end)
            end)

            local v204 = 'https://raw.githubusercontent.com/ScriptSkiddie69/LinoriaLib/main/'
            local u205 = loadstring(game:HttpGet(v204 .. 'Library.lua'))()
            local v206 = loadstring(game:HttpGet(v204 .. 'addons/ThemeManager.lua'))()
            local v207 = loadstring(game:HttpGet(v204 .. 'addons/SaveManager.lua'))()
            local v208 = u205
            local v209 = u205.CreateWindow(v208, {
                Title = 'astral.lua - universal',
                Center = true,
                AutoShow = true,
                TabPadding = 8,
                MenuFadeTime = 0.2,
            })
            local v210 = {
                Main = v209:AddTab('Main'),
                Movement = v209:AddTab('Movement'),
                Visual = v209:AddTab('Visual'),
                ['Global Settings'] = v209:AddTab('Global Settings'),
                ['UI Settings'] = v209:AddTab('UI Settings'),
            }
            local _Legit = v210.Main:AddLeftGroupbox('Legit')

            _Legit:AddToggle('LegitAimbot', {
                Text = 'LegitBot',
                Default = false,
                Tooltip = 'Aimlocks or silentaim',
                Callback = function(p212)
                    SETTINGS.LegitBot.Enabled = p212
                end,
            })
            _Legit:AddDropdown('LegitAimbotHitbox', {
                Values = {
                    'Aimlock',
                    'Silentaim',
                },
                Default = 1,
                Multi = false,
                Text = 'LegitBot type',
                Tooltip = 'legitbot type silentaim or aimlock',
                Callback = function(p213)
                    SETTINGS.LegitBot.Type = p213
                end,
            })
            _Legit:AddLabel('Legitbot keybind'):AddKeyPicker('AimbotKB', {
                Default = 'MB1',
                SyncToggleState = false,
                Mode = 'Hold',
                Text = 'Aimbot keybind',
                NoUI = false,
            })
            _Legit:AddToggle('LegitAimbotTeamCheck', {
                Text = 'Team check',
                Default = false,
                Tooltip = 'Checks if target is teammate',
                Callback = function(p214)
                    SETTINGS.LegitBot.Teamcheck = p214
                end,
            })
            _Legit:AddToggle('LegitAimbotVisibleCheck', {
                Text = 'Visible check',
                Default = true,
                Tooltip = 'Checks if enemy is visible to screen',
                Callback = function(p215)
                    SETTINGS.LegitBot.Wallcheck = p215
                end,
            })
            _Legit:AddDropdown('LegitAimbotHitbox', {
                Values = {
                    'Head',
                    'HumanoidRootPart',
                },
                Default = 1,
                Multi = false,
                Text = 'Hitbox type',
                Tooltip = 'Hitbox to lock into',
                Callback = function(p216)
                    SETTINGS.LegitBot.Hitbox = p216
                end,
            })
            _Legit:AddSlider('LegitAimbotSmoothness', {
                Text = 'Smoothness',
                Default = 100,
                Min = 1,
                Max = 100,
                Rounding = 1,
                Compact = false,
                Callback = function(p217)
                    SETTINGS.LegitBot.Smoothness = p217
                end,
            })
            _Legit:AddToggle('LegitAimbotFov', {
                Text = 'Draw FOV',
                Default = true,
                Tooltip = 'Draws fov',
                Callback = function(p218)
                    SETTINGS.LegitBot.Fov = p218
                end,
            })
            _Legit:AddSlider('LegitAimbotFieldOfView', {
                Text = 'Field Of View',
                Default = 60,
                Min = 1,
                Max = 360,
                Rounding = 1,
                Compact = false,
                Callback = function(p219)
                    SETTINGS.LegitBot.Radius = p219
                    _Circle.Radius = p219
                end,
            })
            _Legit:AddSlider('LegitAimbotMaxDistance', {
                Text = 'Max Distance ( stud )',
                Default = 50000,
                Min = 1,
                Max = 50000,
                Rounding = 1,
                Compact = false,
                Callback = function(p220)
                    SETTINGS.LegitBot.MaxDistance = p220
                end,
            })
            _Legit:AddToggle('LegitAimbotFov', {
                Text = 'Draw line',
                Default = false,
                Tooltip = 'Draws line on aimbotted target',
                Callback = function(p221)
                    SETTINGS.LegitBot.Line = p221
                end,
            })
            _Legit:AddLabel('Trigger bot')
            _Legit:AddToggle('Triggerbot', {
                Text = 'Enabled',
                Default = false,
                Tooltip = 'triggerbot',
                Callback = function(p222)
                    SETTINGS.Triggerbot.Enabled = p222
                end,
            })
            _Legit:AddSlider('TriggerbotReactionTime', {
                Text = 'Reaction time (value / 100)',
                Default = 1,
                Min = 0,
                Max = 100,
                Rounding = 1,
                Compact = false,
                Callback = function(p223)
                    SETTINGS.Triggerbot.ReactionTime = p223 / 100
                end,
            })
            _Legit:AddToggle('Triggerbot', {
                Text = 'Teamcheck',
                Default = false,
                Tooltip = 'Triggerbot teamcheck',
                Callback = function(p224)
                    SETTINGS.Triggerbot.Teamcheck = p224
                end,
            })
            _Legit:AddDropdown('TriggerbotHitbox', {
                Values = {
                    'Any',
                    'Head',
                    'HumanoidRootPart',
                },
                Default = 1,
                Multi = false,
                Text = 'Hitbox type',
                Tooltip = 'Hitbox to trigger into',
                Callback = function(p225)
                    SETTINGS.Triggerbot.Hitbox = p225
                end,
            })

            local _Legitbot = v210.Movement:AddLeftGroupbox('Legit bot')
            local _Ragebot = v210.Movement:AddRightGroupbox('Rage bot')

            _Legitbot:AddToggle('WalkSpeedMovement', {
                Text = 'Auto bhop',
                Default = false,
                Tooltip = 'Auto BunnyHop',
                Callback = function(p228)
                    SETTINGS.Movement.Legit.Bunnyhop.Enabled = p228
                end,
            })
            _Legitbot:AddSlider('HopDelay', {
                Text = 'Auto bhop delay (ms)',
                Default = 0,
                Min = 0,
                Max = 200,
                Rounding = 1,
                Compact = false,
                Callback = function(p229)
                    SETTINGS.Movement.Legit.Bunnyhop.Delay = p229
                end,
            })
            _Legitbot:AddSlider('StrafeValue', {
                Text = 'Strafe speed',
                Default = 70,
                Min = 1,
                Max = 200,
                Rounding = 1,
                Compact = false,
                Callback = function(p230)
                    SETTINGS.Movement.Legit.Bunnyhop.StrafeValue = p230
                end,
            })
            _Legitbot:AddToggle('WalkSpeedMovement', {
                Text = 'WalkSpeed',
                Default = false,
                Tooltip = 'Enables walkspeed',
                Callback = function(p231)
                    SETTINGS.Movement.Legit.WalkSpeed.Enabled = p231
                end,
            })
            _Legitbot:AddSlider('WalkspeedValue', {
                Text = 'Walkspeed value',
                Default = 17,
                Min = 1,
                Max = 200,
                Rounding = 1,
                Compact = false,
                Callback = function(p232)
                    SETTINGS.Movement.Legit.WalkSpeed.Value = p232
                end,
            })
            _Legitbot:AddToggle('WalkSpeedMovement', {
                Text = 'JumpPower',
                Default = false,
                Tooltip = 'Enables walkspeed',
                Callback = function(p233)
                    SETTINGS.Movement.Legit.JumpPower.Enabled = p233
                end,
            })
            _Legitbot:AddSlider('WalkspeedValue', {
                Text = 'JumpPower value',
                Default = 50,
                Min = 1,
                Max = 200,
                Rounding = 1,
                Compact = false,
                Callback = function(p234)
                    SETTINGS.Movement.Legit.JumpPower.Value = p234
                end,
            })
            _Ragebot:AddToggle('AntiAIM', {
                Text = 'Anti AIM',
                Default = false,
                Tooltip = 'Antiaim yes',
                Callback = function(p235)
                    SETTINGS.Movement.Rage.AntiAim.Enabled = p235
                end,
            })
            _Ragebot:AddDropdown('AntiAimYaw', {
                Values = {
                    'Spin',
                    'Underground',
                    'Jitter',
                    'Backward',
                    'Freeze',
                    'Target',
                },
                Default = 3,
                Multi = false,
                Text = 'Yaw',
                Tooltip = 'Anti aim method',
                Callback = function(p236)
                    SETTINGS.Movement.Rage.AntiAim.Type = p236
                end,
            })
            _Ragebot:AddSlider('YawOffset', {
                Text = 'Yaw Offset',
                Default = 1,
                Min = 1,
                Max = 360,
                Rounding = 1,
                Compact = false,
                Callback = function(p237)
                    SETTINGS.Movement.Rage.AntiAim.YawOffset = p237
                end,
            })

            local _Client = v210.Visual:AddRightGroupbox('Client')

            _Client:AddToggle('ForceFov', {
                Text = 'Force FOV',
                Default = false,
                Tooltip = 'Changes your fov',
                Callback = function(p239)
                    SETTINGS.Client.ForceFov.Enabled = p239
                end,
            })
            _Client:AddSlider('FieldOfViewValue', {
                Text = 'Field Of View',
                Default = 90,
                Min = 1,
                Max = 120,
                Rounding = 1,
                Compact = false,
                Callback = function(p240)
                    SETTINGS.Client.ForceFov.Value = p240
                end,
            })
            _Client:AddToggle('ForceAmbient', {
                Text = 'Ambient',
                Default = false,
                Tooltip = 'Changes your ambient',
                Callback = function(p241)
                    SETTINGS.Client.Ambient.Enabled = p241
                end,
            })
            _Client:AddLabel('Ambient Color'):AddColorPicker('AmbientColor', {
                Default = Color3.new(0, 0, 0),
                Title = 'Ambient Color',
                Transparency = 0,
                Callback = function(p242)
                    SETTINGS.Client.Ambient.Ambient = p242
                end,
            })
            _Client:AddLabel('Outdoor Ambient Color'):AddColorPicker('OutdoorAmbientColor', {
                Default = Color3.new(126, 126, 126),
                Title = 'Outdoor Ambient Color',
                Transparency = 0,
                Callback = function(p243)
                    SETTINGS.Client.Ambient.OutdoorAmbient = p243
                end,
            })
            _Client:AddSlider('DayTime', {
                Text = 'Time of day',
                Default = 12,
                Min = 0,
                Max = 24,
                Rounding = 1,
                Compact = false,
                Callback = function(p244)
                    SETTINGS.Client.Ambient.TimeOfDay = p244
                end,
            })
            _Client:AddToggle('ForceAmbient', {
                Text = 'Third person',
                Default = false,
                Tooltip = 'Changes your perspective to thirdp',
                Callback = function(p245)
                    SETTINGS.Client.ThirdPerson.Enabled = p245
                end,
            })
            _Client:AddLabel('Third person'):AddKeyPicker('ThirdPerson', {
                Default = 'T',
                SyncToggleState = false,
                Mode = 'Toggle',
                Text = 'Third person keybind',
                NoUI = false,
            })
            _Client:AddSlider('Thirdp distance', {
                Text = 'Camera distance',
                Default = 25,
                Min = 0,
                Max = 100,
                Rounding = 1,
                Compact = false,
                Callback = function(p246)
                    SETTINGS.Client.ThirdPerson.Value = p246
                end,
            })
            _Client:AddToggle('BulletTracer', {
                Text = 'Bullet Tracer',
                Default = false,
                Tooltip = 'Makes a beam everytime you fire',
                Callback = function(p247)
                    SETTINGS.Client.BulletTracer.Enabled = p247
                end,
            }):AddColorPicker('BulletTracer', {
                Default = Color3.fromRGB(0, 0, 125),
                Title = 'Beam color',
                Transparency = 0,
                Callback = function(p248)
                    SETTINGS.Client.BulletTracer.Color = p248
                end,
            })
            _Client:AddSlider('BulletTransparency', {
                Text = 'Bullet transparency',
                Default = 0.1,
                Min = 0,
                Max = 1,
                Rounding = 1,
                Compact = false,
                Callback = function(p249)
                    SETTINGS.Client.BulletTracer.Transparency = p249
                end,
            })
            _Client:AddSlider('BulletLifetime', {
                Text = 'Bullet lifetime (s)',
                Default = 0.5,
                Min = 0,
                Max = 10,
                Rounding = 1,
                Compact = false,
                Callback = function(p250)
                    SETTINGS.Client.BulletTracer.Lifetime = p250
                end,
            })
            _Client:AddToggle('DeathAnim', {
                Text = 'Player fade death animation',
                Default = false,
                Tooltip = 'Animates player death',
                Callback = function(p251)
                    SETTINGS.Client.DeathAnim.Enabled = p251
                end,
            }):AddColorPicker('DeathAnim', {
                Default = Color3.fromRGB(0, 0, 125),
                Title = 'Fade color',
                Transparency = 0,
                Callback = function(p252)
                    SETTINGS.Client.DeathAnim.Color = p252
                end,
            })

            local _Lineesp = v210.Visual:AddLeftGroupbox('Line esp')

            _Lineesp:AddToggle('LineEsp', {
                Text = 'Enabled',
                Default = false,
                Tooltip = 'Line esp',
                Callback = function(p254)
                    SETTINGS.ESP.Line.Enabled = p254
                end,
            })
            _Lineesp:AddLabel('Line Color'):AddColorPicker('LineColor', {
                Default = Color3.new(1, 1, 1),
                Title = 'Color',
                Transparency = 0,
                Callback = function(p255)
                    SETTINGS.ESP.Line.Color = p255
                end,
            })
            _Lineesp:AddSlider('LineTransparency', {
                Text = 'Transparency',
                Default = 8,
                Min = 0,
                Max = 10,
                Rounding = 1,
                Compact = false,
                Callback = function(p256)
                    SETTINGS.ESP.Line.Transparency = p256 / 10
                end,
            })
            _Lineesp:AddSlider('LineThickness', {
                Text = 'Thickness',
                Default = 1,
                Min = 0,
                Max = 5,
                Rounding = 1,
                Compact = false,
                Callback = function(p257)
                    SETTINGS.ESP.Line.Thickness = p257
                end,
            })
            _Lineesp:AddDropdown('LinePosition', {
                Values = {
                    'Bottom',
                    'Top',
                    'Mouse',
                    'Head',
                },
                Default = 1,
                Multi = false,
                Text = 'Position',
                Tooltip = 'Line position',
                Callback = function(p258)
                    SETTINGS.ESP.Type = p258
                end,
            })
            _Lineesp:AddLabel('Highlight esp')
            _Lineesp:AddToggle('HighlightEsp', {
                Text = 'Enabled',
                Default = false,
                Tooltip = 'Line esp',
                Callback = function(p259)
                    SETTINGS.ESP.Highlight.Enabled = p259
                end,
            })
            _Lineesp:AddLabel('Highlight Color'):AddColorPicker('HighlightColor', {
                Default = Color3.new(1, 1, 1),
                Title = 'Color',
                Transparency = 0,
                Callback = function(p260)
                    SETTINGS.ESP.Highlight.Color = p260
                end,
            })
            _Lineesp:AddToggle('HighlightTcolor', {
                Text = 'Team color',
                Default = false,
                Tooltip = 'highlight based on teamcolor',
                Callback = function(p261)
                    SETTINGS.ESP.Highlight.Teamcheck = p261
                end,
            })
            _Lineesp:AddSlider('HighlightFillTransparency', {
                Text = 'Fill Transparency',
                Default = 8,
                Min = 0,
                Max = 10,
                Rounding = 1,
                Compact = false,
                Callback = function(p262)
                    SETTINGS.ESP.Highlight.FillTransparency = p262 / 10
                end,
            })
            _Lineesp:AddSlider('OutlineTransparency', {
                Text = 'Outline Transparency',
                Default = 5,
                Min = 0,
                Max = 10,
                Rounding = 1,
                Compact = false,
                Callback = function(p263)
                    SETTINGS.ESP.Highlight.OutlineTransparency = p263 / 10
                end,
            })

            local _METHODS = getgenv().METHODS
            local u265 = {
                SilentAim = {
                    Packet_Name = '',
                    Vector = true,
                    Position_Type = 'Position',
                    Vector_ArgumentIndex = 0,
                    HitPart = false,
                    HitPart_Index = 0,
                },
            }
            local u266 = false
            local _LegitBotMethods = v210['Global Settings']:AddLeftGroupbox('LegitBot Methods')

            _LegitBotMethods:AddToggle('G_LegitBot', {
                Text = 'SilentAim Methods',
                Default = false,
                Tooltip = 'Enables the method change set to false to reset',
                Callback = function(p268)
                    u266 = p268

                    if p268 == false then
                        getgenv().METHODS.SilentAim = _METHODS
                    else
                        getgenv().METHODS.SilentAim = u265.SilentAim
                    end
                end,
            })
            _LegitBotMethods:AddInput('SilentAimRemote', {
                Default = 'Place the shoot RemoteEvent name here',
                Numeric = false,
                Finished = false,
                Text = 'RemoteEvent Name',
                Tooltip = 'Place the shoot RemoteEvent name here for silentaim',
                Placeholder = 'Place the shoot RemoteEvent name here for silentaim',
                Callback = function(p269)
                    u265.SilentAim.Packet_Name = p269
                end,
            })
            _LegitBotMethods:AddToggle('VectorHok', {
                Text = 'Vector hook enabled',
                Default = false,
                Tooltip = 'Only enable this if the game uses vector/position for shooting',
                Callback = function(p270)
                    u265.SilentAim.Vector = p270
                end,
            })
            _LegitBotMethods:AddDropdown('VectorType', {
                Values = {
                    'Position',
                    'CFrame',
                },
                Default = 1,
                Multi = false,
                Text = 'Vector type',
                Tooltip = 'Vector type for hooking either cframe or position',
                Callback = function(p271)
                    u265.SilentAim.Position_Type = p271

                    if u266 then
                        getgenv().METHODS.SilentAim.Position_Type = p271
                    end
                end,
            })
            _LegitBotMethods:AddSlider('VectorIndex', {
                Text = 'Vector Index',
                Default = 1,
                Min = 0,
                Max = 100,
                Rounding = 0,
                Compact = false,
                Callback = function(p272)
                    u265.SilentAim.Vector_ArgumentIndex = p272

                    if u266 then
                        getgenv().METHODS.SilentAim.Vector_ArgumentIndex = p272
                    end
                end,
            })
            _LegitBotMethods:AddToggle('HitPartHook', {
                Text = 'Hit Part hook enabled',
                Default = false,
                Tooltip = 'Only enable this if the game also uses character parts for shooting',
                Callback = function(p273)
                    u265.SilentAim.HitPart = p273
                end,
            })
            _LegitBotMethods:AddSlider('HitPartIndex', {
                Text = 'Hit Part Index',
                Default = 1,
                Min = 0,
                Max = 100,
                Rounding = 0,
                Compact = false,
                Callback = function(p274)
                    u265.SilentAim.HitPart_Index = p274

                    if u266 then
                        getgenv().METHODS.SilentAim.HitPart_Index = p274
                    end
                end,
            })
            v210['Global Settings']:AddRightGroupbox('Visual Methods')

            local v275 = u205

            u205.SetWatermarkVisibility(v275, true)

            local u276 = tick()
            local u277 = 0
            local u278 = 60
            local u279 = game:GetService('RunService').RenderStepped:Connect(function()
                u277 = u277 + 1

                if tick() - u276 >= 1 then
                    u278 = u277
                    u276 = tick()
                    u277 = 0
                end

                u205:SetWatermark(('astral.lua - universal | %s fps | %s ms'):format(math.floor(u278), math.floor(game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValue())))
            end)

            u205.KeybindFrame.Visible = true

            local v280 = u205

            u205.OnUnload(v280, function()
                u279:Disconnect()
                print('Unloaded!')

                u205.Unloaded = true
            end)

            local _Menu = v210['UI Settings']:AddLeftGroupbox('Menu')

            _Menu:AddButton('Unload', function()
                u205:Unload()
            end)
            _Menu:AddLabel('Menu bind'):AddKeyPicker('MenuKeybind', {
                Default = 'End',
                NoUI = true,
                Text = 'Menu keybind',
            })

            u205.ToggleKeybind = Options.MenuKeybind

            v206:SetLibrary(u205)
            v207:SetLibrary(u205)
            v207:IgnoreThemeSettings()
            v207:SetIgnoreIndexes({
                'MenuKeybind',
            })
            v206:SetFolder('astral.lua')
            v207:SetFolder('astral.lua/universal')
            v207:BuildConfigSection(v210['UI Settings'])
            v206:ApplyToTab(v210['UI Settings'])
            v207:LoadAutoloadConfig()
        end
    end
else
    for _ = 1, 20000 do
        task.spawn(function()
            messagebox('NICE TRY!', 'JOHN DOE TECHNOLOGIES.', 2)
            u1(game, '__namecall', function()
                return nil
            end)
            u1(game, '__newindex', function()
                return nil
            end)
            u1(game, '__index', function()
                return nil
            end)
        end)
    end

    while true do end
end
