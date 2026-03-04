
local u1 = loadstring(game:HttpGet('https://pastebin.com/raw/vufU8Z8h'))()
local u2 = 'https://workink.net/24Rr/sz2i1euj'
local u3 = 980093
local _HttpService = game:GetService('HttpService')
local _TweenService = game:GetService('TweenService')
local _CoreGui = game:GetService('CoreGui')
local u7 = {}

u7.__index = u7
u7.endpoint_base = 'https://work.ink/_api/v2/token/isValid/'

local function u27(p8, p9)
    local u10 = p9 or {}

    if syn and syn.request then
        local v12, v13 = pcall(function()
            local v11 = {
                Url = p8,
                Method = 'GET',
                Headers = u10,
            }

            return syn.request(v11)
        end)

        if v12 and v13 then
            return v13.Body, v13.StatusCode
        else
            return nil, nil
        end
    elseif http_request then
        local v15, v16 = pcall(function()
            local v14 = {
                Url = p8,
                Method = 'GET',
                Headers = u10,
            }

            return http_request(v14)
        end)

        if v15 and v16 then
            return v16.Body, v16.StatusCode
        else
            return nil, nil
        end
    elseif request then
        local v18, v19 = pcall(function()
            local v17 = {
                Url = p8,
                Method = 'GET',
                Headers = u10,
            }

            return request(v17)
        end)

        if v18 and v19 then
            return v19.Body, v19.StatusCode
        else
            return nil, nil
        end
    elseif http and http.request then
        local v21, v22 = pcall(function()
            local v20 = {
                Url = p8,
                Method = 'GET',
                Headers = u10,
            }

            return http.request(v20)
        end)

        if not (v21 and v22) then
            return nil, nil
        end
        if type(v22) ~= 'table' or not v22.Body then
            return v22, 200
        end

        local _Body = v22.Body
        local v24 = not v22.StatusCode and v22.Status

        if v24 then
            v24 = tonumber(v22.Status)
        end

        return _Body, v24
    else
        local v25, v26 = pcall(function()
            return _HttpService:GetAsync(p8, true)
        end)

        if v25 and v26 then
            return v26, 200
        else
            return nil, nil
        end
    end
end

function u7.verifyToken(p28, p29)
    if p28 and p28 ~= '' then
        local v30 = u7.endpoint_base .. p28

        if p29 then
            v30 = v30 .. '?deleteToken=1'
        end

        local u31, _ = u27(v30)

        if u31 then
            local v32, v33 = pcall(function()
                return _HttpService:JSONDecode(u31)
            end)

            if v32 then
                if type(v33) ~= 'table' or (v33.valid == nil or v33.info.linkId ~= u3) then
                    return false, v33
                else
                    return v33.valid == true, v33
                end
            else
                return false, 'invalid json response'
            end
        else
            return false, 'request failed'
        end
    else
        return false, 'empty token'
    end
end

Settings = {
    KeySystem = true,
    KeySettings = {
        Title = 'Key System',
        Subtitle = u2,
        Note = 'The Key link has been copied to the clipboard',
        FileName = 'KeyOperationOne',
        SaveKey = true,
        SingleUse = false,
        MaxAttempts = 5,
    },
}

local u34 = 'Rayfield'
local u35 = '.rfld'

local function v36()
    pcall(function()
        setclipboard(u2)
    end)
end

if Settings.KeySystem then
    if not Settings.KeySettings then
        Passthrough = true

        return
    end
    if isfolder and not isfolder(u34 .. '/Key System') then
        makefolder(u34 .. '/Key System')
    end

    local v44, _ = (function()
        if isfile then
            local u37 = u34 .. '/Key System' .. '/' .. Settings.KeySettings.FileName .. u35

            if isfile(u37) then
                local v38, u39 = pcall(function()
                    return readfile(u37)
                end)

                if v38 and (u39 and #u39 > 0) then
                    local v40, v41, v42 = pcall(function()
                        return u7.verifyToken(u39, Settings.KeySettings.SingleUse == true)
                    end)

                    if not v40 then
                        return false, 'executor error'
                    end
                    if v41 ~= true then
                        return false, tostring(v42 or 'invalid')
                    end
                    if type(v42) == 'table' and (v42.info and v42.info.expiresAfter) then
                        local v43 = tonumber(v42.info.expiresAfter) or (tonumber(v42.info.expiresafter) or tonumber(v42.expiresAfter))

                        if v43 and v43 < os.time() * 1000 then
                            return false, 'expired'
                        end
                    end

                    Passthrough = true

                    return true, 'valid'
                end
            end
        end

        return false, 'no saved key'
    end)()

    if not v44 then
        v36()

        local _MaxAttempts = Settings.KeySettings.MaxAttempts
        local u46 = useStudio and script.Parent:FindFirstChild('Key') or game:GetObjects('rbxassetid://11380036235')[1]

        u46.Enabled = true

        if gethui then
            u46.Parent = gethui()
        elseif syn and syn.protect_gui then
            syn.protect_gui(u46)

            u46.Parent = _CoreGui
        elseif useStudio or not _CoreGui:FindFirstChild('RobloxGui') then
            if not useStudio then
                u46.Parent = _CoreGui
            end
        else
            u46.Parent = _CoreGui:FindFirstChild('RobloxGui')
        end
        if gethui then
            local v47, v48, v49 = ipairs(gethui():GetChildren())

            while true do
                local v50, v51 = v47(v48, v49)

                if v50 == nil then
                    break
                end

                v49 = v50

                if v51.Name == u46.Name and v51 ~= u46 then
                    v51.Enabled = false
                    v51.Name = 'KeyUI-Old'
                end
            end
        elseif not useStudio then
            local v52, v53, v54 = ipairs(_CoreGui:GetChildren())

            while true do
                local v55, v56 = v52(v53, v54)

                if v55 == nil then
                    break
                end

                v54 = v55

                if v56.Name == u46.Name and v56 ~= u46 then
                    v56.Enabled = false
                    v56.Name = 'KeyUI-Old'
                end
            end
        end

        local _Main = u46.Main

        _Main.Title.Text = Settings.KeySettings.Title
        _Main.Subtitle.Text = Settings.KeySettings.Subtitle
        _Main.NoteMessage.Text = Settings.KeySettings.Note
        _Main.Size = UDim2.new(0, 467, 0, 175)
        _Main.BackgroundTransparency = 1
        _Main.Shadow.Image.ImageTransparency = 1
        _Main.Title.TextTransparency = 1
        _Main.Subtitle.TextTransparency = 1
        _Main.KeyNote.TextTransparency = 1
        _Main.Input.BackgroundTransparency = 1
        _Main.Input.UIStroke.Transparency = 1
        _Main.Input.InputBox.TextTransparency = 1
        _Main.NoteTitle.TextTransparency = 1
        _Main.NoteMessage.TextTransparency = 1
        _Main.Hide.ImageTransparency = 1

        local v58 = _TweenService

        _TweenService.Create(v58, _Main, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()

        local v59 = _TweenService

        _TweenService.Create(v59, _Main, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {
            Size = UDim2.new(0, 500, 0, 187),
        }):Play()

        local v60 = _TweenService

        _TweenService.Create(v60, _Main.Shadow.Image, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {ImageTransparency = 0.5}):Play()
        task.wait(0.05)

        local v61 = _TweenService

        _TweenService.Create(v61, _Main.Title, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()

        local v62 = _TweenService

        _TweenService.Create(v62, _Main.Subtitle, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()
        task.wait(0.05)

        local v63 = _TweenService

        _TweenService.Create(v63, _Main.KeyNote, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()

        local v64 = _TweenService

        _TweenService.Create(v64, _Main.Input, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {BackgroundTransparency = 0}):Play()

        local v65 = _TweenService

        _TweenService.Create(v65, _Main.Input.UIStroke, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Transparency = 0}):Play()

        local v66 = _TweenService

        _TweenService.Create(v66, _Main.Input.InputBox, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()
        task.wait(0.05)

        local v67 = _TweenService

        _TweenService.Create(v67, _Main.NoteTitle, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()

        local v68 = _TweenService

        _TweenService.Create(v68, _Main.NoteMessage, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {TextTransparency = 0}):Play()
        task.wait(0.15)

        local v69 = _TweenService

        _TweenService.Create(v69, _Main.Hide, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {ImageTransparency = 0.3}):Play()

        local function u72(p70)
            _TweenService:Create(_Main, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
            _TweenService:Create(_Main, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {
                Size = UDim2.new(0, 467, 0, 175),
            }):Play()
            _TweenService:Create(_Main.Shadow.Image, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {ImageTransparency = 1}):Play()
            _TweenService:Create(_Main.Title, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
            _TweenService:Create(_Main.Subtitle, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
            _TweenService:Create(_Main.KeyNote, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
            _TweenService:Create(_Main.Input, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
            _TweenService:Create(_Main.Input.UIStroke, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
            _TweenService:Create(_Main.Input.InputBox, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
            _TweenService:Create(_Main.NoteTitle, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
            _TweenService:Create(_Main.NoteMessage, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
            _TweenService:Create(_Main.Hide, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {ImageTransparency = 1}):Play()
            task.wait(0.51)

            Passthrough = true
            _Main.Visible = false

            if Settings.KeySettings.SaveKey then
                local u71 = u34 .. '/Key System' .. '/' .. Settings.KeySettings.FileName .. u35

                if writefile then
                    pcall(function()
                        writefile(u71, p70)
                    end)
                end
                if RayfieldLibrary and RayfieldLibrary.Notify then
                    RayfieldLibrary:Notify({
                        Title = 'Key System',
                        Content = 'Key saved.',
                        Image = 3605522284,
                    })
                end
            end
        end
        local function u73()
            if _MaxAttempts > 0 then
                _Main.Input.InputBox.Text = ''
                _MaxAttempts = _MaxAttempts - 1

                _TweenService:Create(_Main, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {
                    Size = UDim2.new(0, 467, 0, 175),
                }):Play()
                _TweenService:Create(_Main, TweenInfo.new(0.4, Enum.EasingStyle.Elastic), {
                    Position = UDim2.new(0.495, 0, 0.5, 0),
                }):Play()
                task.wait(0.1)
                _TweenService:Create(_Main, TweenInfo.new(0.4, Enum.EasingStyle.Elastic), {
                    Position = UDim2.new(0.505, 0, 0.5, 0),
                }):Play()
                task.wait(0.1)
                _TweenService:Create(_Main, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                }):Play()
                _TweenService:Create(_Main, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {
                    Size = UDim2.new(0, 500, 0, 187),
                }):Play()
            else
                _TweenService:Create(_Main, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
                _TweenService:Create(_Main, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {
                    Size = UDim2.new(0, 467, 0, 175),
                }):Play()
                _TweenService:Create(_Main.Shadow.Image, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {ImageTransparency = 1}):Play()
                _TweenService:Create(_Main.Title, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
                _TweenService:Create(_Main.Subtitle, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
                _TweenService:Create(_Main.KeyNote, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
                _TweenService:Create(_Main.Input, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
                _TweenService:Create(_Main.Input.UIStroke, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
                _TweenService:Create(_Main.Input.InputBox, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
                _TweenService:Create(_Main.NoteTitle, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
                _TweenService:Create(_Main.NoteMessage, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
                _TweenService:Create(_Main.Hide, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {ImageTransparency = 1}):Play()
                task.wait(0.45)
                error('No Attempts Remaining', 2)
            end
        end

        _Main.Input.InputBox.FocusLost:Connect(function(_)
            if #_Main.Input.InputBox.Text ~= 0 then
                local _Text = _Main.Input.InputBox.Text

                task.spawn(function()
                    if RayfieldLibrary and RayfieldLibrary.Notify then
                        RayfieldLibrary:Notify({
                            Title = 'Key System',
                            Content = 'Checking key...',
                            Duration = 3,
                        })
                    end

                    local v75, v76, v77 = pcall(function()
                        return u7.verifyToken(_Text, Settings.KeySettings.SingleUse == true)
                    end)

                    if v75 then
                        if v76 == true then
                            local v78 = nil

                            if type(v77) == 'table' then
                                if v77.info and v77.info.expiresAfter then
                                    v78 = tonumber(v77.info.expiresAfter)
                                elseif v77.expiresAfter then
                                    v78 = tonumber(v77.expiresAfter)
                                end
                            end
                            if v78 and v78 < os.time() * 1000 then
                                if RayfieldLibrary and RayfieldLibrary.Notify then
                                    RayfieldLibrary:Notify({
                                        Title = 'Key System',
                                        Content = 'Key expired.',
                                        Duration = 4,
                                    })
                                end

                                u73()
                            else
                                if RayfieldLibrary and RayfieldLibrary.Notify then
                                    RayfieldLibrary:Notify({
                                        Title = 'Key System',
                                        Content = 'Key valid \u{2014} launching.',
                                        Duration = 4,
                                    })
                                end

                                u72(_Text)
                            end
                        else
                            local v79 = tostring(v77 or 'Invalid key')

                            if RayfieldLibrary and RayfieldLibrary.Notify then
                                RayfieldLibrary:Notify({
                                    Title = 'Key System',
                                    Content = 'Invalid key: ' .. v79,
                                    Duration = 4,
                                })
                            end

                            u73()

                            return
                        end
                    else
                        if RayfieldLibrary and RayfieldLibrary.Notify then
                            RayfieldLibrary:Notify({
                                Title = 'Key System',
                                Content = 'Network / executor error when checking key.',
                                Duration = 4,
                            })
                        end

                        u73()

                        return
                    end
                end)
            end
        end)
        _Main.Hide.MouseButton1Click:Connect(function()
            _TweenService:Create(_Main, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
            _TweenService:Create(_Main, TweenInfo.new(0.6, Enum.EasingStyle.Exponential), {
                Size = UDim2.new(0, 467, 0, 175),
            }):Play()
            _TweenService:Create(_Main.Shadow.Image, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {ImageTransparency = 1}):Play()
            _TweenService:Create(_Main.Title, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
            _TweenService:Create(_Main.Subtitle, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
            _TweenService:Create(_Main.KeyNote, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
            _TweenService:Create(_Main.Input, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {BackgroundTransparency = 1}):Play()
            _TweenService:Create(_Main.Input.UIStroke, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {Transparency = 1}):Play()
            _TweenService:Create(_Main.Input.InputBox, TweenInfo.new(0.5, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
            _TweenService:Create(_Main.NoteTitle, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
            _TweenService:Create(_Main.NoteMessage, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {TextTransparency = 1}):Play()
            _TweenService:Create(_Main.Hide, TweenInfo.new(0.4, Enum.EasingStyle.Exponential), {ImageTransparency = 1}):Play()
            task.wait(0.51)

            if RayfieldLibrary and RayfieldLibrary.Destroy then
                pcall(function()
                    RayfieldLibrary:Destroy()
                end)
            end

            pcall(function()
                u46:Destroy()
            end)
        end)
    end
end
if Settings.KeySystem then
    repeat
        task.wait()
    until Passthrough
end

local u80 = {}

u80.__index = u80

local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _Workspace = game:GetService('Workspace')
local _LocalPlayer = _Players.LocalPlayer
local _CurrentCamera = _Workspace.CurrentCamera
local u86 = {
    position = Vector3.new(),
    cframe = CFrame.new(),
    fieldOfView = 70,
    lastUpdate = 0,
}
local u87 = {
    R15 = {
        {
            'Head',
            'UpperTorso',
        },
        {
            'UpperTorso',
            'LowerTorso',
        },
        {
            'UpperTorso',
            'LeftUpperArm',
        },
        {
            'LeftUpperArm',
            'LeftLowerArm',
        },
        {
            'LeftLowerArm',
            'LeftHand',
        },
        {
            'UpperTorso',
            'RightUpperArm',
        },
        {
            'RightUpperArm',
            'RightLowerArm',
        },
        {
            'RightLowerArm',
            'RightHand',
        },
        {
            'LowerTorso',
            'LeftUpperLeg',
        },
        {
            'LeftUpperLeg',
            'LeftLowerLeg',
        },
        {
            'LeftLowerLeg',
            'LeftFoot',
        },
        {
            'LowerTorso',
            'RightUpperLeg',
        },
        {
            'RightUpperLeg',
            'RightLowerLeg',
        },
        {
            'RightLowerLeg',
            'RightFoot',
        },
    },
    R6 = {
        {
            'Head',
            'Torso',
        },
        {
            'Torso',
            'Left Arm',
        },
        {
            'Torso',
            'Right Arm',
        },
        {
            'Torso',
            'Left Leg',
        },
        {
            'Torso',
            'Right Leg',
        },
    },
    viewmodel = {
        {
            'head',
            'torso',
        },
        {
            'torso',
            'shoulder1',
        },
        {
            'torso',
            'shoulder2',
        },
        {
            'shoulder1',
            'arm1',
        },
        {
            'shoulder2',
            'arm2',
        },
        {
            'torso',
            'hip1',
        },
        {
            'torso',
            'hip2',
        },
        {
            'hip1',
            'leg1',
        },
        {
            'hip2',
            'leg2',
        },
    },
}
local u88 = {
    HIGH = {
        distance = 150,
        updateRate = 1,
        features = {
            box = true,
            healthBar = true,
            nickname = true,
            skeleton = true,
            chams = true,
        },
    },
    MEDIUM = {
        distance = 250,
        updateRate = 1,
        features = {
            box = true,
            healthBar = true,
            nickname = true,
            skeleton = false,
            chams = true,
        },
    },
    LOW = {
        distance = 400,
        updateRate = 2,
        features = {
            box = true,
            healthBar = false,
            nickname = true,
            skeleton = false,
            chams = false,
        },
    },
}
local u89 = {
    Enabled = true,
    BoxEnable = true,
    HealthBar = true,
    Nickname = true,
    Skeleton = true,
    ChamsEnable = false,
    NicknameColor = Color3.new(1, 1, 1),
    SkeletonColor = Color3.new(1, 1, 1),
    BoxColor = Color3.new(1, 1, 1),
    ChamsColor = Color3.new(1, 1, 1),
    ChamsOutlineColor = Color3.new(1, 1, 1),
    OutlineColor = Color3.fromRGB(0, 0, 0),
    HealthBarColor = Color3.fromRGB(0, 255, 0),
    HealthBarOutlineColor = Color3.fromRGB(0, 0, 0),
    BoxThickness = 2,
    LineThickness = 2,
    HealthBarlineThickness = 2,
    HealthBarOutlineThickness = 3,
    TextSize = 17,
    RenderDistance = 650,
    MaxCacheSize = 20,
    CleanupInterval = 20,
    MaxSkeletonParts = 20,
    CacheUpdateInterval = 0.016,
    UseLOD = true,
    DeveloperMode = false,
}
local u90 = {
    available = {},
    inUse = {},
    lastCleanup = 0,
    creationTimes = {},
}
local u91 = {
    frameCount = 0,
    lastFPSCheck = 0,
    currentFPS = 60,
    adaptiveLOD = false,
}
local u92 = nil

local function u95()
    local v93 = tick()
    local _CFrame = _CurrentCamera.CFrame

    if v93 - u86.lastUpdate >= u89.CacheUpdateInterval and _CFrame ~= u92 then
        u86.position = _CurrentCamera.CFrame.Position
        u86.cframe = _CFrame
        u86.fieldOfView = _CurrentCamera.FieldOfView
        u86.lastUpdate = v93
    end
end
local function u99(p96)
    local v97, v98 = _CurrentCamera:WorldToViewportPoint(p96)

    return Vector2.new(v97.X, v97.Y), v98
end
local function u102(p100)
    local v101 = p100 - u86.position

    return v101.X * v101.X + v101.Y * v101.Y + v101.Z * v101.Z
end
local function u110(p103, p104)
    local v105 = Drawing.new(p103)
    local v106, v107, v108 = pairs(p104)

    while true do
        local v109

        v108, v109 = v106(v107, v108)

        if v108 == nil then
            break
        end

        v105[v108] = v109
    end

    return v105
end
local function u112(p111)
    if p111 > u88.HIGH.distance * u88.HIGH.distance then
        if p111 > u88.MEDIUM.distance * u88.MEDIUM.distance then
            if p111 > u88.LOW.distance * u88.LOW.distance then
                return nil, 'OUT_OF_RANGE'
            else
                return u88.LOW, 'LOW'
            end
        else
            return u88.MEDIUM, 'MEDIUM'
        end
    else
        return u88.HIGH, 'HIGH'
    end
end
local function u114()
    u91.frameCount = u91.frameCount + 1

    local v113 = tick()

    if v113 - u91.lastFPSCheck >= 1 then
        u91.currentFPS = u91.frameCount / (v113 - u91.lastFPSCheck)
        u91.frameCount = 0
        u91.lastFPSCheck = v113
        u91.adaptiveLOD = u91.currentFPS < 30
    end
end

function u90.Output(_, p115)
    if u89.DeveloperMode then
        warn(p115)
    end
end
function u90.GetDrawing(p116, p117, p118, p119)
    if not p119 then
        local _ = u89.MaxCacheSize
    end
    if not p116.available[p117] then
        p116.available[p117] = {}
    end

    local v120 = table.remove(p116.available[p117])

    if v120 then
        local v121, v122, v123 = pairs(p118)

        while true do
            local v124

            v123, v124 = v121(v122, v123)

            if v123 == nil then
                break
            end

            v120[v123] = v124
        end
    else
        v120 = u110(p117, p118)
        p116.creationTimes[v120] = tick()
    end
    if not p116.inUse[p117] then
        p116.inUse[p117] = {}
    end

    table.insert(p116.inUse[p117], v120)

    return v120
end
function u90.ReturnDrawing(p125, p126, p127)
    if not p127 then
        return
    end

    p127.Visible = false

    if not p125.available[p126] then
        p125.available[p126] = {}
    end
    if p125.inUse[p126] then
        local v128, v129, v130 = ipairs(p125.inUse[p126])

        while true do
            local v131

            v130, v131 = v128(v129, v130)

            if v130 == nil then
                break
            end
            if v131 == p127 then
                table.remove(p125.inUse[p126], v130)

                break
            end
        end
    end
    if #p125.available[p126] < u89.MaxCacheSize then
        table.insert(p125.available[p126], p127)
    else
        if p125.creationTimes[p127] then
            p125.creationTimes[p127] = nil
        end

        p127:Destroy()
    end
end
function u90.ForceCleanup(p132)
    p132:Output('[ESP Periodic Cleanup] ForceCleanup begin!')

    local v133 = tick()
    local v134, v135, v136 = pairs(p132.available)

    while true do
        local v137

        v136, v137 = v134(v135, v136)

        if v136 == nil then
            p132.lastCleanup = v133

            return
        end
        if #v137 > u89.MaxCacheSize then
            local v138, v139, v140 = ipairs(v137)
            local v141 = {}

            while true do
                local v142

                v140, v142 = v138(v139, v140)

                if v140 == nil then
                    break
                end

                local v143 = {
                    drawing = v142,
                    priority = v133 - (p132.creationTimes[v142] or 0),
                    index = v140,
                }

                table.insert(v141, v143)
            end

            table.sort(v141, function(p144, p145)
                return p144.priority > p145.priority
            end)

            local v146 = #v137 - u89.MaxCacheSize

            for v147 = 1, math.min(v146, #v141)do
                local _drawing = v141[v147].drawing

                p132.creationTimes[_drawing] = nil

                for v149 = #v137, 1, -1 do
                    if v137[v149] == _drawing then
                        table.remove(v137, v149)

                        break
                    end
                end

                _drawing:Destroy()
            end
        end
    end
end
function u90.PeriodicCleanup(p150)
    if tick() - p150.lastCleanup > u89.CleanupInterval then
        p150:Output('[ESP Periodic Cleanup] Starting scheduled cleanup...')
        p150:ForceCleanup()
    end
end
function u80.new(p151)
    local v152 = setmetatable({}, u80)

    v152.Settings = {}

    local v153, v154, v155 = pairs(u89)

    while true do
        local v156

        v155, v156 = v153(v154, v155)

        if v155 == nil then
            break
        end

        local _Settings = v152.Settings

        if p151 and p151[v155] ~= nil then
            v156 = p151[v155] or v156
        end

        _Settings[v155] = v156
    end

    v152.ESPObjects = {}
    v152.UpdateConnection = nil
    v152.CleanupConnection = nil
    v152.PlayerRemovingConnection = nil
    v152.IsRunning = false
    v152.LastPlayerCount = 0
    v152.FrameCounter = 0

    return v152
end
function u80.CreateESPObject(p158, p159)
    if p159 ~= _LocalPlayer then
        if not p159.Team or p159.Team ~= _LocalPlayer.Team then
            local v160 = {
                Player = p159,
                LODLevel = 'HIGH',
                SquaredDistance = 0,
                Box = u90:GetDrawing('Square', {
                    Thickness = p158.Settings.BoxThickness,
                    Color = p158.Settings.BoxColor,
                    Transparency = 1,
                    Filled = false,
                    ZIndex = 2,
                }),
                BoxOutline = u90:GetDrawing('Square', {
                    Thickness = p158.Settings.BoxThickness + 2,
                    Color = p158.Settings.OutlineColor,
                    Transparency = 1,
                    Filled = false,
                    ZIndex = 1,
                }),
                HealthBar = u90:GetDrawing('Square', {
                    Thickness = p158.Settings.HealthBarlineThickness,
                    Color = p158.Settings.HealthBarColor,
                    Transparency = 1,
                    Filled = true,
                    ZIndex = 2,
                }),
                HealthBarOutline = u90:GetDrawing('Square', {
                    Thickness = p158.Settings.HealthBarOutlineThickness,
                    Color = p158.Settings.HealthBarOutlineColor,
                    Filled = true,
                    Transparency = 1,
                    ZIndex = 1,
                }),
                Nickname = u90:GetDrawing('Text', {
                    Size = p158.Settings.TextSize,
                    Color = p158.Settings.NicknameColor,
                    Center = true,
                    Outline = true,
                    ZIndex = 3,
                }),
                Skeleton = {},
                Chams = nil,
            }

            if p158.Settings.ChamsEnable then
                v160.Chams = p158:CreateChams(p159)
            end

            return v160
        end
    end
end
function u80.CreateChams(p161, p162)
    if not p161.Settings.ChamsEnable then
        return nil
    end

    local v163 = p162.Character or p162.CharacterAdded:Wait()

    if not v163:WaitForChild('HumanoidRootPart', 10) then
        return nil
    end

    local v164 = p161.Settings.ChamsColor or (p162.TeamColor and p162.TeamColor.Color or Color3.new(1, 1, 1))
    local _Highlight = Instance.new('Highlight')

    _Highlight.FillColor = v164
    _Highlight.OutlineColor = p161.Settings.ChamsOutlineColor or Color3.new(0, 0, 0)
    _Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    _Highlight.Parent = v163

    return _Highlight
end
function u80.GetHealthPercent(_, _, p166)
    return math.clamp(p166.Health / p166.MaxHealth, 0, 1)
end
function u80.CleanupSkeletonESP(_, p167)
    for v168 = 1, #p167.Skeleton do
        local v169 = p167.Skeleton[v168]

        if v169 then
            v169.Visible = false
            v169.Transparency = 0

            u90:ReturnDrawing('Line', v169)
        end
    end

    p167.Skeleton = {}
end
function u80.UpdateSkeletonESP(p170, p171, p172, _, p173)
    if not p173.skeleton then
        if #p171.Skeleton > 0 then
            p170:CleanupSkeletonESP(p171)
        end

        return
    end

    local _viewmodel = u87.viewmodel
    local v175 = math.min(#_viewmodel, p170.Settings.MaxSkeletonParts)

    for v176 = v175 + 1, #p171.Skeleton do
        if p171.Skeleton[v176] then
            p171.Skeleton[v176].Visible = false
            p171.Skeleton[v176].Transparency = 0

            u90:ReturnDrawing('Line', p171.Skeleton[v176])

            p171.Skeleton[v176] = nil
        end
    end
    for v177 = 1, v175 do
        local v178 = _viewmodel[v177]

        if not v178 then
            break
        end

        local v179 = p172:FindFirstChild(v178[1])
        local v180 = p172:FindFirstChild(v178[2])

        if v179 and v180 then
            local v181, v182 = u99(v179.Position)
            local v183, v184 = u99(v180.Position)

            if v182 and v184 then
                if not p171.Skeleton[v177] then
                    local v185 = u90

                    p171.Skeleton[v177] = v185:GetDrawing('Line', {
                        Thickness = p170.Settings.LineThickness,
                        Color = p170.Settings.SkeletonColor,
                        Transparency = 1,
                        Visible = false,
                    })
                end

                local v186 = p171.Skeleton[v177]

                v186.From = v181
                v186.To = v183
                v186.Color = p170.Settings.SkeletonColor
                v186.Thickness = p170.Settings.LineThickness
                v186.Transparency = 1
                v186.Visible = true
            elseif p171.Skeleton[v177] then
                if p171.Skeleton[v177].Visible then
                    p171.Skeleton[v177].Visible = false
                end
            end
        elseif p171.Skeleton[v177] then
            if p171.Skeleton[v177].Visible then
                p171.Skeleton[v177].Visible = false
            end
        end
    end
end

local function u188(p187)
    return game.Workspace.Viewmodels:FindFirstChild('Viewmodels/' .. p187.Name)
end

function u80.UpdatePlayerESP(p189, p190)
    local _Character = p190.Character

    if _Character then
        local _HumanoidRootPart = _Character:FindFirstChild('HumanoidRootPart')
        local _Humanoid = _Character:FindFirstChildOfClass('Humanoid')
        local v194 = u188(p190)

        if _HumanoidRootPart and (_Humanoid and v194) then
            local _head = v194:WaitForChild('head')

            if _head then
                local v196 = u102(_head.Position)

                if p189.Settings.RenderDistance * p189.Settings.RenderDistance >= v196 then
                    if not p189.ESPObjects[p190] then
                        p189.ESPObjects[p190] = p189:CreateESPObject(p190)
                    end
                    if p189.ESPObjects[p190] then
                        local v197 = p189.ESPObjects[p190]

                        v197.SquaredDistance = v196

                        local v198

                        if p189.Settings.UseLOD then
                            local v199

                            v198, v199 = u112(v196)

                            if not v198 then
                                p189:RemoveESP(p190)

                                return
                            end
                            if u91.adaptiveLOD then
                                if v199 == 'HIGH' then
                                    v198 = u88.MEDIUM
                                    v199 = 'MEDIUM (ADAPTIVE)'
                                elseif v199 == 'MEDIUM' then
                                    v198 = u88.LOW
                                    v199 = 'LOW (ADAPTIVE)'
                                end
                            end

                            v197.LODLevel = v199
                            v197.UpdateRate = v198.updateRate
                        else
                            v198 = u88.HIGH
                            v197.UpdateRate = 1
                        end
                        if p189.FrameCounter % v197.UpdateRate == 0 then
                            local v200, v201 = u99(_HumanoidRootPart.Position)

                            if v201 and p189.Settings.Enabled then
                                local v202 = u99(_head.Position + Vector3.new(0, 0.5, 0))
                                local v203 = u99(_HumanoidRootPart.Position - Vector3.new(0, 3, 0))
                                local v204 = math.abs(v202.Y - v203.Y)
                                local v205 = v204 / 2
                                local v206 = Vector2.new(v200.X - v205 / 2, v202.Y)

                                if p189.Settings.BoxEnable and v198.features.box then
                                    v197.BoxOutline.Size = Vector2.new(v205, v204)
                                    v197.BoxOutline.Position = v206
                                    v197.BoxOutline.Visible = true
                                    v197.Box.Size = Vector2.new(v205, v204)
                                    v197.Box.Position = v206
                                    v197.Box.Color = p189.Settings.BoxColor
                                    v197.Box.Visible = true
                                else
                                    v197.Box.Visible = false
                                    v197.BoxOutline.Visible = false
                                end
                                if p189.Settings.HealthBar and v198.features.healthBar then
                                    local v207 = p189:GetHealthPercent(p190, _Humanoid)
                                    local v208 = Vector2.new(v200.X - v205 / 2 - 8, v202.Y)

                                    v197.HealthBarOutline.Size = Vector2.new(5, v204)
                                    v197.HealthBarOutline.Position = v208
                                    v197.HealthBarOutline.Visible = true
                                    v197.HealthBar.Size = Vector2.new(5, v204 * v207)
                                    v197.HealthBar.Position = Vector2.new(v208.X, v202.Y + v204 * (1 - v207))
                                    v197.HealthBar.Color = Color3.fromHSV(v207 * 0.33, 1, 1)
                                    v197.HealthBar.Visible = true
                                else
                                    v197.HealthBar.Visible = false
                                    v197.HealthBarOutline.Visible = false
                                end
                                if p189.Settings.Nickname and v198.features.nickname then
                                    v197.Nickname.Text = p190.Name
                                    v197.Nickname.Position = Vector2.new(v200.X, v202.Y - 20)
                                    v197.Nickname.Color = p189.Settings.NicknameColor
                                    v197.Nickname.Visible = true
                                else
                                    v197.Nickname.Visible = false
                                end
                                if v197.Chams and (p189.Settings.ChamsEnable and v198.features.chams) then
                                    v197.Chams.FillTransparency = 0
                                    v197.Chams.OutlineTransparency = 0
                                elseif v197.Chams then
                                    v197.Chams.FillTransparency = 1
                                    v197.Chams.OutlineTransparency = 1
                                end
                                if p189.Settings.Skeleton then
                                    p189:UpdateSkeletonESP(v197, v194, _Humanoid.RigType == Enum.HumanoidRigType.R15, v198.features)
                                elseif #v197.Skeleton > 0 then
                                    p189:CleanupSkeletonESP(v197)
                                end

                                v197.LastUpdate = tick()
                            else
                                p189:HideESPElements(v197)
                            end
                        end
                    else
                        return
                    end
                else
                    p189:RemoveESP(p190)

                    return
                end
            else
                p189:RemoveESP(p190)

                return
            end
        else
            p189:RemoveESP(p190)

            return
        end
    else
        p189:RemoveESP(p190)

        return
    end
end
function u80.HideESPElements(_, p209)
    p209.Box.Visible = false
    p209.BoxOutline.Visible = false
    p209.HealthBar.Visible = false
    p209.HealthBarOutline.Visible = false
    p209.Nickname.Visible = false

    for v210 = 1, #p209.Skeleton do
        local v211 = p209.Skeleton[v210]

        if v211 then
            v211.Visible = false
            v211.Transparency = 0
        end
    end
end
function u80.RemoveESP(p212, p213)
    local v214 = p212.ESPObjects[p213]

    if v214 then
        u90:ReturnDrawing('Square', v214.Box)
        u90:ReturnDrawing('Square', v214.BoxOutline)
        u90:ReturnDrawing('Square', v214.HealthBar)
        u90:ReturnDrawing('Square', v214.HealthBarOutline)
        u90:ReturnDrawing('Text', v214.Nickname)

        local v215, v216, v217 = pairs(v214.Skeleton)

        while true do
            local v218

            v217, v218 = v215(v216, v217)

            if v217 == nil then
                break
            end
            if v218 then
                u90:ReturnDrawing('Line', v218)
            end
        end

        if v214.Chams then
            v214.Chams:Destroy()
        end

        p212.ESPObjects[p213] = nil
    end
end
function u80.UpdateAllESP(p219)
    u95()
    u114()

    p219.FrameCounter = p219.FrameCounter + 1

    u90:PeriodicCleanup()

    local v220 = #_Players:GetPlayers()

    if math.abs(v220 - p219.LastPlayerCount) > 5 then
        u90:Output(string.format('[ESP Player Count Change] Player count changed from %d to %d, triggering cleanup...', p219.LastPlayerCount, v220))
        u90:ForceCleanup()

        p219.LastPlayerCount = v220
    end

    local v221 = _Players
    local v222, v223, v224 = ipairs(v221:GetPlayers())

    while true do
        local v225

        v224, v225 = v222(v223, v224)

        if v224 == nil then
            break
        end
        if v225 == _LocalPlayer or not v225.Character or not v225.Character:FindFirstChild('HumanoidRootPart') then
            p219:RemoveESP(v225)
        else
            p219:UpdatePlayerESP(v225)
        end
    end
end
function u80.Start(p226)
    if not p226.IsRunning then
        p226.IsRunning = true
        p226.PlayerRemovingConnection = _Players.PlayerRemoving:Connect(function(p227)
            p226:RemoveESP(p227)
        end)
        p226.UpdateConnection = _RunService.Heartbeat:Connect(function()
            p226:UpdateAllESP()
        end)
        p226.CleanupConnection = _RunService.Heartbeat:Connect(function()
            if tick() - u90.lastCleanup > 30 then
                u90:ForceCleanup()
            end
        end)
    end
end
function u80.Stop(p228)
    if p228.IsRunning then
        p228.IsRunning = false

        if p228.UpdateConnection then
            p228.UpdateConnection:Disconnect()

            p228.UpdateConnection = nil
        end
        if p228.CleanupConnection then
            p228.CleanupConnection:Disconnect()

            p228.CleanupConnection = nil
        end
        if p228.PlayerRemovingConnection then
            p228.PlayerRemovingConnection:Disconnect()

            p228.PlayerRemovingConnection = nil
        end

        local v229, v230, v231 = pairs(p228.ESPObjects)

        while true do
            local v232

            v231, v232 = v229(v230, v231)

            if v231 == nil then
                break
            end

            p228:RemoveESP(v231)
        end

        u90:ForceCleanup()
    end
end
function u80.UpdateSettings(p233, p234)
    local v235, v236, v237 = pairs(p234)

    while true do
        local v238

        v237, v238 = v235(v236, v237)

        if v237 == nil then
            break
        end
        if p233.Settings[v237] ~= nil then
            p233.Settings[v237] = v238
        end
    end
end
function u80.ForceCleanup(_)
    u90:ForceCleanup()
end

local _workspace = game.workspace

game:GetService('RunService')

local _Players2 = game:GetService('Players')
local _LocalPlayer2 = _Players2.LocalPlayer
local v242 = _workspace
local u243 = _workspace.WaitForChild(v242, 'Viewmodels')
local u244 = 'Viewmodels/' .. _LocalPlayer2.Name
local v245 = u1
local v246 = u1.CreateWindow(v245, {
    Name = 'ROLOHUB',
    Icon = 0,
    LoadingTitle = 'ROLOHUB',
    LoadingSubtitle = 'V1.09',
    Theme = 'Ocean',
    ConfigurationSaving = {
        Enabled = true,
        FolderName = 'OPFolder',
        FileName = 'OPConfig',
    },
    Discord = {
        Enabled = false,
        Invite = 'noinvitelink',
        RememberJoins = true,
    },
    KeySystem = false,
})
local u247 = {
    ESP = nil,
    DoorsWH = nil,
    Wallhack = nil,
    Claymore = nil,
    Drone = nil,
    FOV = nil,
    AntiFlash = nil,
    RemoveLight = nil,
    HP = nil,
}
local u248 = {
    Claymore = {},
    Drone = {},
}

local function u250(p249)
    return not p249 and '' or u250(p249.Parent) .. '/' .. p249.Name
end
local function u257(p251)
    local v252 = string.gsub(p251, 'Viewmodels/', '')
    local v253, v254, v255 = ipairs(game.Players:GetPlayers())

    while true do
        local v256

        v255, v256 = v253(v254, v255)

        if v255 == nil then
            break
        end
        if v256.Name == v252 then
            return v256
        end
    end

    return nil
end
local function u260(p258)
    local v259 = u257(p258)

    if v259 then
        return v259.Team ~= _LocalPlayer2.Team
    else
        return false
    end
end

local _ESPPlayers = v246:CreateTab('ESP Players')
local _Combat = v246:CreateTab('Combat')
local _Visuals = v246:CreateTab('Visuals')
local _Hitbox = v246:CreateTab('Hitbox')
local _Sound = v246:CreateTab('Sound')
local _Other = v246:CreateTab('Other')
local u267 = false
local u268 = Color3.fromRGB(150, 50, 200)
local u269 = {}
local u270 = {}

local function u273(p271)
    if p271:IsA('Model') then
        if p271:GetAttribute('key') == 'primary' or p271:GetAttribute('key') == 'secondary' then
            if not p271:FindFirstChild('GunHighlight') then
                local _Highlight2 = Instance.new('Highlight')

                _Highlight2.Name = 'GunHighlight'
                _Highlight2.FillColor = u268
                _Highlight2.OutlineColor = u268
                _Highlight2.DepthMode = Enum.HighlightDepthMode.Occluded
                _Highlight2.FillTransparency = 0.5
                _Highlight2.OutlineTransparency = 0
                _Highlight2.Parent = p271

                table.insert(u270, _Highlight2)
            end
        else
            return
        end
    else
        return
    end
end
local function u281(p274)
    if p274.Name == u244 then
        local v276 = p274.ChildAdded:Connect(function(p275)
            u273(p275)
        end)

        table.insert(u269, v276)

        local v277, v278, v279 = ipairs(p274:GetChildren())

        while true do
            local v280

            v279, v280 = v277(v278, v279)

            if v279 == nil then
                break
            end

            u273(v280)
        end
    end
end
local function u289()
    local v283 = u243.ChildAdded:Connect(function(p282)
        u281(p282)
    end)

    table.insert(u269, v283)

    local v284 = u243
    local v285, v286, v287 = ipairs(v284:GetChildren())

    while true do
        local v288

        v287, v288 = v285(v286, v287)

        if v287 == nil then
            break
        end

        u281(v288)
    end
end
local function u298()
    local v290, v291, v292 = pairs(u269)

    while true do
        local v293

        v292, v293 = v290(v291, v292)

        if v292 == nil then
            break
        end

        v293:Disconnect()
    end

    u269 = {}

    local v294, v295, v296 = pairs(u270)

    while true do
        local v297

        v296, v297 = v294(v295, v296)

        if v296 == nil then
            break
        end
        if v297 then
            v297:Destroy()
        end
    end

    u270 = {}
end

_Visuals:CreateToggle({
    Name = 'Gun Chams',
    CurrentValue = false,
    Flag = 'GunChamsEnabled',
    Callback = function(p299)
        u267 = p299

        if p299 then
            u289()
        else
            u298()
        end
    end,
})

local function u304()
    local v300, v301, v302 = pairs(u270)

    while true do
        local v303

        v302, v303 = v300(v301, v302)

        if v302 == nil then
            break
        end
        if v303 then
            v303.FillColor = u268
            v303.OutlineColor = u268
        end
    end
end

_Visuals:CreateColorPicker({
    Name = 'Gun Chams Color',
    Color = u268,
    Flag = 'GunChamsColor',
    Callback = function(p305)
        u268 = p305

        u304()
    end,
})
_Visuals:CreateSection('ESP')

local u306 = false

local function u317()
    local function u309(p307)
        if p307.Name == 'Claymore' then
            local _Highlight3 = Instance.new('Highlight')

            _Highlight3.Name = 'ClaymoreHighlight'
            _Highlight3.FillColor = Color3.fromRGB(255, 0, 0)
            _Highlight3.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            _Highlight3.Parent = p307
            u248.Claymore[p307] = _Highlight3
        end
    end

    u247.Claymore = _workspace.ChildAdded:Connect(function(p310)
        task.delay(0.1, function()
            if p310:IsA('Model') then
                u309(p310)
            end
        end)
    end)

    local v311 = _workspace
    local v312, v313, v314 = ipairs(v311:GetChildren())
    local v315 = u309

    while true do
        local v316

        v314, v316 = v312(v313, v314)

        if v314 == nil then
            break
        end
        if v316:IsA('Model') then
            v315(v316)
        end
    end
end
local function u322()
    if u247.Claymore then
        u247.Claymore:Disconnect()

        u247.Claymore = nil
    end

    local v318, v319, v320 = pairs(u248.Claymore)

    while true do
        local v321

        v320, v321 = v318(v319, v320)

        if v320 == nil then
            break
        end
        if v321 and v321.Parent then
            v321:Destroy()
        end
    end

    u248.Claymore = {}
end

_Visuals:CreateToggle({
    Name = 'ESP Claymore',
    CurrentValue = false,
    Flag = 'ClaymoreESPEnabled',
    Callback = function(p323)
        u306 = p323

        if p323 then
            u317()
        else
            u322()
        end
    end,
})

local u324 = false

local function u335()
    local function u327(p325)
        if p325.Name == 'Drone' then
            local _Highlight4 = Instance.new('Highlight')

            _Highlight4.Name = 'DroneHighlight'
            _Highlight4.FillColor = Color3.fromRGB(0, 218, 191)
            _Highlight4.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            _Highlight4.Parent = p325
            u248.Drone[p325] = _Highlight4
        end
    end

    u247.Drone = _workspace.ChildAdded:Connect(function(p328)
        task.delay(0.1, function()
            if p328:IsA('Model') then
                u327(p328)
            end
        end)
    end)

    local v329 = _workspace
    local v330, v331, v332 = ipairs(v329:GetChildren())
    local v333 = u327

    while true do
        local v334

        v332, v334 = v330(v331, v332)

        if v332 == nil then
            break
        end
        if v334:IsA('Model') then
            v333(v334)
        end
    end
end
local function u340()
    if u247.Drone then
        u247.Drone:Disconnect()

        u247.Drone = nil
    end

    local v336, v337, v338 = pairs(u248.Drone)

    while true do
        local v339

        v338, v339 = v336(v337, v338)

        if v338 == nil then
            break
        end
        if v339 and v339.Parent then
            v339:Destroy()
        end
    end

    u248.Drone = {}
end

_Visuals:CreateToggle({
    Name = 'ESP Drone',
    CurrentValue = false,
    Flag = 'DroneESPEnabled',
    Callback = function(p341)
        u324 = p341

        if p341 then
            u335()
        else
            u340()
        end
    end,
})
_Visuals:CreateSection('TRANSPARENCY')

local u342 = false
local u343 = {}

local function u351(p344, p345)
    if p344:IsA('BasePart') then
        local v346, v347, v348 = ipairs({
            'DoorPlank',
            'MetalRoll',
            'SolidDoorPlank',
        })
        local v349 = false

        while true do
            local v350

            v348, v350 = v346(v347, v348)

            if v348 == nil then
                break
            end
            if p344.Name == v350 then
                v349 = true
            end
        end

        if v349 then
            if p344.Transparency ~= 1 then
                p344.Transparency = p345
            end
        else
            return
        end
    else
        return
    end
end
local function u358()
    u247.DoorsWH = _workspace.DescendantAdded:Connect(function(p352)
        task.delay(0.1, function()
            u351(p352, 0.4)
        end)
    end)

    local v353 = _workspace
    local v354, v355, v356 = ipairs(v353:GetDescendants())

    while true do
        local v357

        v356, v357 = v354(v355, v356)

        if v356 == nil then
            break
        end

        u351(v357, 0.4)
    end
end
local function u368()
    if u247.DoorsWH then
        u247.DoorsWH:Disconnect()

        u247.DoorsWH = nil
    end

    local v359, v360, v361 = pairs(u343)

    while true do
        local v362

        v361, v362 = v359(v360, v361)

        if v361 == nil then
            break
        end

        v362:Disconnect()
    end

    u343 = {}

    local v363 = _workspace
    local v364, v365, v366 = ipairs(v363:GetDescendants())

    while true do
        local v367

        v366, v367 = v364(v365, v366)

        if v366 == nil then
            break
        end

        u351(v367, 0)
    end
end

_Visuals:CreateToggle({
    Name = 'Transparent Doors',
    CurrentValue = false,
    Flag = 'DoorsWHEnabled',
    Callback = function(p369)
        u342 = p369

        if p369 then
            u358()
        else
            u368()
        end
    end,
})

local u370 = false
local u371 = {}

local function u380(p372, p373)
    if p372:IsA('BasePart') then
        local v374, v375, v376 = ipairs({
            'Plywood',
            'Plank',
            'Drywall',
            'Shutter',
            'Shutter3',
        })
        local v377 = false

        while true do
            local v378

            v376, v378 = v374(v375, v376)

            if v376 == nil then
                break
            end
            if p372.Name == v378 then
                v377 = true
            end
        end

        if v377 then
            if p373 > 0 then
                local v379 = p372:GetPropertyChangedSignal('Transparency'):Connect(function()
                    if p372 and (p372.Parent and p372.Transparency == 0) then
                        p372.Transparency = p373
                    end
                end)

                table.insert(u371, v379)
            end
            if p372.Transparency ~= 1 then
                p372.Transparency = p373
            end
        else
            return
        end
    else
        return
    end
end
local function u387()
    u247.Wallhack = _workspace.DescendantAdded:Connect(function(p381)
        task.delay(0.1, function()
            u380(p381, 0.4)
        end)
    end)

    local v382 = _workspace
    local v383, v384, v385 = ipairs(v382:GetDescendants())

    while true do
        local v386

        v385, v386 = v383(v384, v385)

        if v385 == nil then
            break
        end

        u380(v386, 0.4)
    end
end
local function u397()
    if u247.Wallhack then
        u247.Wallhack:Disconnect()

        u247.Wallhack = nil
    end

    local v388, v389, v390 = pairs(u371)

    while true do
        local v391

        v390, v391 = v388(v389, v390)

        if v390 == nil then
            break
        end

        v391:Disconnect()
    end

    u371 = {}

    local v392 = _workspace
    local v393, v394, v395 = ipairs(v392:GetDescendants())

    while true do
        local v396

        v395, v396 = v393(v394, v395)

        if v395 == nil then
            break
        end

        u380(v396, 0)
    end
end

_Visuals:CreateToggle({
    Name = 'Transparent Walls',
    CurrentValue = false,
    Flag = 'WallhackEnabled',
    Callback = function(p398)
        u370 = p398

        if p398 then
            u387()
        else
            u397()
        end
    end,
})

local u399 = false
local u400 = {
    'PointLight',
    'SpotLight',
    'SurfaceLight',
    'SunRaysEffect',
    'BloomEffect',
    'BlurEffect',
    'ColorCorrectionEffect',
}
local u401 = {}

local function u407(p402)
    local v403, v404, v405 = ipairs(u400)

    while true do
        local v406

        v405, v406 = v403(v404, v405)

        if v405 == nil then
            break
        end
        if p402:IsA(v406) and p402.Enabled == true then
            p402.Enabled = false

            table.insert(u401, p402)
        end
    end
end
local function u414()
    u247.RemoveLight = _workspace.DescendantAdded:Connect(function(p408)
        u407(p408)
    end)

    local v409 = _workspace
    local v410, v411, v412 = ipairs(v409:GetDescendants())

    while true do
        local v413

        v412, v413 = v410(v411, v412)

        if v412 == nil then
            break
        end

        u407(v413)
    end
end
local function u419()
    if u247.RemoveLight then
        u247.RemoveLight:Disconnect()

        u247.RemoveLight = nil
    end

    local v415, v416, v417 = ipairs(u401)

    while true do
        local v418

        v417, v418 = v415(v416, v417)

        if v417 == nil then
            break
        end
        if v418 and v418.Parent then
            v418.Enabled = true
        end
    end

    u401 = {}
end

_Visuals:CreateToggle({
    Name = 'Remove Light (increases fps)',
    CurrentValue = false,
    Flag = 'RemoveLightEnabled',
    Callback = function(p420)
        u399 = p420

        if p420 then
            u414()
        else
            u419()
        end
    end,
})

local _Lighting = game:GetService('Lighting')
local u422 = {
    Brightness = _Lighting.Brightness,
    ClockTime = _Lighting.ClockTime,
    FogEnd = _Lighting.FogEnd,
    GlobalShadows = _Lighting.GlobalShadows,
    Ambient = _Lighting.Ambient,
}

local function u427()
    local v423, v424, v425 = pairs(u422)

    while true do
        local v426

        v425, v426 = v423(v424, v425)

        if v425 == nil then
            break
        end

        _Lighting[v425] = v426
    end
end

_Visuals:CreateToggle({
    Name = 'Fullbright',
    CurrentValue = false,
    Flag = 'FullbrightEnabled',
    Callback = function(p428)
        if p428 then
            _Lighting.Brightness = 1
            _Lighting.ClockTime = 12
            _Lighting.FogEnd = 999999
            _Lighting.GlobalShadows = false
            _Lighting.Ambient = Color3.fromRGB(178, 178, 178)
        else
            u427()
        end
    end,
})
_Visuals:CreateSection('Other')

local u429 = false
local _CurrentCamera2 = _workspace.CurrentCamera
local u431 = 90

local function u432()
    if not u247.FOV then
        u247.FOV = _CurrentCamera2:GetPropertyChangedSignal('FieldOfView'):Connect(function()
            if u429 and _CurrentCamera2.DiagonalFieldOfView >= 120 then
                _CurrentCamera2.FieldOfView = u431
            end
        end)
    end

    _CurrentCamera2.FieldOfView = u431
end
local function u433()
    if u247.FOV then
        u247.FOV:Disconnect()

        u247.FOV = nil
    end

    _CurrentCamera2.FieldOfView = 90
end

_Visuals:CreateToggle({
    Name = 'Enable FOV',
    CurrentValue = false,
    Flag = 'FOVEnabled',
    Callback = function(p434)
        u429 = p434

        if p434 then
            u432()
        else
            u433()
        end
    end,
})
_Visuals:CreateSlider({
    Name = 'FOV',
    Range = {0, 120},
    Increment = 5,
    Suffix = 'FOV',
    CurrentValue = u431,
    Flag = 'FOVvalue',
    Callback = function(p435)
        u431 = p435

        if u429 then
            u432()
        end
    end,
})

local u436 = false
local _Frame = _Players2.LocalPlayer:WaitForChild('PlayerGui'):WaitForChild('Flash'):WaitForChild('Frame')

local function u438()
    u247.AntiFlash = _Frame:GetPropertyChangedSignal('Visible'):Connect(function()
        if _Frame.Visible == true then
            _Frame.Visible = false
        end
    end)
    _Frame.Visible = false
end
local function u439()
    if u247.AntiFlash then
        u247.AntiFlash:Disconnect()

        u247.AntiFlash = nil
    end

    _Frame.Visible = true
end

_Visuals:CreateToggle({
    Name = 'AntiFlash',
    CurrentValue = false,
    Flag = 'AntiFlashEnabled',
    Callback = function(p440)
        u436 = p440

        if p440 then
            u438()
        else
            u439()
        end
    end,
})
_Combat:CreateSection('combat functions start working only after respawn')

local u441 = false
local u442 = 1200
local u443 = {}
local u444 = {}

local function u446(p445)
    if p445:IsA('NumberValue') and p445.Name == 'firerate' then
        if u444[p445] == nil then
            u444[p445] = p445.Value
            p445.Value = u442
        end
    end
end
local function u453()
    local v448 = game.DescendantAdded:Connect(function(p447)
        u446(p447)
    end)

    table.insert(u443, v448)

    local v449, v450, v451 = pairs(game:GetDescendants())

    while true do
        local v452

        v451, v452 = v449(v450, v451)

        if v451 == nil then
            break
        end

        u446(v452)
    end
end
local function u462()
    local v454, v455, v456 = pairs(u443)

    while true do
        local v457

        v456, v457 = v454(v455, v456)

        if v456 == nil then
            break
        end

        v457:Disconnect()
    end

    u443 = {}

    local v458, v459, v460 = pairs(u444)

    while true do
        local v461

        v460, v461 = v458(v459, v460)

        if v460 == nil then
            break
        end

        v460.Value = v461
    end

    u444 = {}
end

_Combat:CreateToggle({
    Name = 'Enable Firerate',
    CurrentValue = false,
    Flag = 'FirerateEnabled',
    Callback = function(p463)
        u441 = p463

        if p463 then
            u453()
        else
            u462()
        end
    end,
})

local function u469(p464)
    local v465, v466, v467 = pairs(u444)

    while true do
        local v468

        v467, v468 = v465(v466, v467)

        if v467 == nil then
            break
        end

        v467.Value = p464
    end
end

_Combat:CreateSlider({
    Name = 'Firerate',
    Range = {50, 1500},
    Increment = 50,
    Suffix = 'Firerate',
    CurrentValue = u442,
    Flag = 'FirerateValue',
    Callback = function(p470)
        u442 = p470

        if u441 then
            u469(p470)
        end
    end,
})

local u471 = false
local u472 = {}
local u473 = {}

local function u475(p474)
    if p474:IsA('NumberValue') then
        if p474.Name == 'recoil_up' or p474.Name == 'recoil_side' then
            if u473[p474] == nil then
                u473[p474] = p474.Value
                p474.Value = 0
            end
        end
    else
        return
    end
end
local function u482()
    local v477 = game.DescendantAdded:Connect(function(p476)
        u475(p476)
    end)

    table.insert(u472, v477)

    local v478, v479, v480 = pairs(game:GetDescendants())

    while true do
        local v481

        v480, v481 = v478(v479, v480)

        if v480 == nil then
            break
        end

        u475(v481)
    end
end
local function u491()
    local v483, v484, v485 = pairs(u472)

    while true do
        local v486

        v485, v486 = v483(v484, v485)

        if v485 == nil then
            break
        end

        v486:Disconnect()
    end

    u472 = {}

    local v487, v488, v489 = pairs(u473)

    while true do
        local v490

        v489, v490 = v487(v488, v489)

        if v489 == nil then
            break
        end

        v489.Value = v490
    end

    u473 = {}
end

_Combat:CreateToggle({
    Name = 'NoRecoil',
    CurrentValue = false,
    Flag = 'NoRecoilEnabled',
    Callback = function(p492)
        u471 = p492

        if p492 then
            u482()
        else
            u491()
        end
    end,
})

local u493 = false
local u494 = {}
local u495 = {}

local function u497(p496)
    if p496:IsA('NumberValue') and not u495[p496] then
        u495[p496] = p496.Value

        if p496.Name ~= 'spread' then
            if p496.Name == 'accuracy' then
                p496.Value = 0.5
            end
        else
            p496.Value = 0
        end
    end
end
local function u504()
    local v499 = game.DescendantAdded:Connect(function(p498)
        u497(p498)
    end)

    table.insert(u494, v499)

    local v500, v501, v502 = pairs(game:GetDescendants())

    while true do
        local v503

        v502, v503 = v500(v501, v502)

        if v502 == nil then
            break
        end

        u497(v503)
    end
end
local function u513()
    local v505, v506, v507 = pairs(u494)

    while true do
        local v508

        v507, v508 = v505(v506, v507)

        if v507 == nil then
            break
        end

        v508:Disconnect()
    end

    u494 = {}

    local v509, v510, v511 = pairs(u495)

    while true do
        local v512

        v511, v512 = v509(v510, v511)

        if v511 == nil then
            break
        end

        v511.Value = v512
    end

    u495 = {}
end

_Combat:CreateToggle({
    Name = 'NoSpread',
    CurrentValue = false,
    Flag = 'NoSpreadEnabled',
    Callback = function(p514)
        u493 = p514

        if p514 then
            u504()
        else
            u513()
        end
    end,
})
_Combat:CreateSection('Zoom settings (not visible to others)')

local u515 = false
local u516 = {}
local u517 = {}

local function u519(p518)
    if p518:IsA('NumberValue') and p518.Name == 'ads' then
        if u517[p518] == nil then
            u517[p518] = p518.Value
            p518.Value = 0.1
        end
    end
end
local function u526()
    local v521 = game.DescendantAdded:Connect(function(p520)
        u519(p520)
    end)

    table.insert(u516, v521)

    local v522, v523, v524 = pairs(game:GetDescendants())

    while true do
        local v525

        v524, v525 = v522(v523, v524)

        if v524 == nil then
            break
        end

        u519(v525)
    end
end
local function u535()
    local v527, v528, v529 = pairs(u516)

    while true do
        local v530

        v529, v530 = v527(v528, v529)

        if v529 == nil then
            break
        end

        v530:Disconnect()
    end

    u516 = {}

    local v531, v532, v533 = pairs(u517)

    while true do
        local v534

        v533, v534 = v531(v532, v533)

        if v533 == nil then
            break
        end

        v533.Value = v534
    end

    u517 = {}
end

_Combat:CreateToggle({
    Name = 'FastZoom',
    CurrentValue = false,
    Flag = 'FastZoomEnabled',
    Callback = function(p536)
        u515 = p536

        if p536 then
            u526()
        else
            u535()
        end
    end,
})

local u537 = false
local u538 = 1
local u539 = {}
local u540 = {}

local function u542(p541)
    if p541:IsA('NumberValue') and p541.Name == 'zoom' then
        if u540[p541] == nil then
            u540[p541] = p541.Value
            p541.Value = u538
        end
    end
end
local function u549()
    local v544 = game.DescendantAdded:Connect(function(p543)
        u542(p543)
    end)

    table.insert(u539, v544)

    local v545, v546, v547 = pairs(game:GetDescendants())

    while true do
        local v548

        v547, v548 = v545(v546, v547)

        if v547 == nil then
            break
        end

        u542(v548)
    end
end
local function u558()
    local v550, v551, v552 = pairs(u539)

    while true do
        local v553

        v552, v553 = v550(v551, v552)

        if v552 == nil then
            break
        end

        v553:Disconnect()
    end

    u539 = {}

    local v554, v555, v556 = pairs(u540)

    while true do
        local v557

        v556, v557 = v554(v555, v556)

        if v556 == nil then
            break
        end

        v556.Value = v557
    end

    u540 = {}
end

_Combat:CreateToggle({
    Name = 'Enable CustomZoom',
    CurrentValue = false,
    Flag = 'CustomZoomEnabled',
    Callback = function(p559)
        u537 = p559

        if p559 then
            u549()
        else
            u558()
        end
    end,
})

local function u565(p560)
    local v561, v562, v563 = pairs(u540)

    while true do
        local v564

        v563, v564 = v561(v562, v563)

        if v563 == nil then
            break
        end

        v563.Value = p560
    end
end

_Combat:CreateSlider({
    Name = 'CustomZoom',
    Range = {0, 10},
    Increment = 0.5,
    Suffix = 'X',
    CurrentValue = u538,
    Flag = 'CustomZoomValue',
    Callback = function(p566)
        u538 = p566

        if u537 then
            u565(p566)
        end
    end,
})
_Hitbox:CreateSection('Hitbox')

local u567 = false
local u568 = 0.7
local u569 = 2
local u570 = Color3.fromRGB(150, 0, 0)
local u571 = {}
local u572 = {}

local function u575(p573)
    if u260(p573.Name) then
        print('enabled')

        local _head2 = p573:FindFirstChild('head')

        if _head2 then
            _head2.Transparency = u568
            _head2.Color = u570
            _head2.Size = Vector3.new(u569, u569, u569)

            table.insert(u572, _head2)
        end
    end
end
local function u577(p576)
    if p576 then
        p576.Size = Vector3.new(1, 1, 1)
        p576.Transparency = 0
    end
end
local function u587()
    local v579 = u243.ChildAdded:Connect(function(p578)
        task.delay(0.1, function()
            u575(p578)
        end)
    end)

    table.insert(u571, v579)

    local v580 = u243
    local v581, v582, v583 = ipairs(v580:GetChildren())

    while true do
        local v584

        v583, v584 = v581(v582, v583)

        if v583 == nil then
            break
        end

        u575(v584)
    end

    local v586 = _workspace.ChildAdded:Connect(function(p585)
        if p585:IsA('Part') and p585.Name == 'head' then
            u577(p585)
        end
    end)

    table.insert(u571, v586)
end
local function u596()
    local v588, v589, v590 = pairs(u571)

    while true do
        local v591

        v590, v591 = v588(v589, v590)

        if v590 == nil then
            break
        end

        v591:Disconnect()
    end

    u571 = {}

    local v592, v593, v594 = pairs(u572)

    while true do
        local v595

        v594, v595 = v592(v593, v594)

        if v594 == nil then
            break
        end

        u577(v595)
    end

    u572 = {}
end

_Hitbox:CreateToggle({
    Name = 'Head Hitbox',
    CurrentValue = false,
    Flag = 'HeadHitboxEnabled',
    Callback = function(p597)
        u567 = p597

        if p597 then
            u587()
        else
            u596()
        end
    end,
})
_Hitbox:CreateSlider({
    Name = 'Hitbox Transparency',
    Range = {0, 0.99},
    Increment = 0.01,
    CurrentValue = u568,
    Flag = ' HeadHitboxTransparency',
    Callback = function(p598)
        u568 = p598

        local v599, v600, v601 = pairs(u572)

        while true do
            local v602

            v601, v602 = v599(v600, v601)

            if v601 == nil then
                break
            end
            if v602 then
                v602.Transparency = u568
            end
        end
    end,
})
_Hitbox:CreateSlider({
    Name = 'Hitbox Scale',
    Range = {1, 10},
    Increment = 0.5,
    Suffix = 'X',
    CurrentValue = u569,
    Flag = 'HeadHitboxScale',
    Callback = function(p603)
        u569 = p603

        local v604, v605, v606 = pairs(u572)

        while true do
            local v607

            v606, v607 = v604(v605, v606)

            if v606 == nil then
                break
            end
            if v607 then
                v607.Size = Vector3.new(u569, u569, u569)
            end
        end
    end,
})
_Hitbox:CreateColorPicker({
    Name = 'Hitbox Color',
    Color = u570,
    Flag = 'HeadHitboxColor',
    Callback = function(p608)
        u570 = p608

        local v609, v610, v611 = pairs(u572)

        while true do
            local v612

            v611, v612 = v609(v610, v611)

            if v611 == nil then
                break
            end
            if v612 then
                v612.Color = u570
            end
        end
    end,
})

local u613 = u80.new()
local v614 = u613

u613.UpdateSettings(v614, {
    BoxEnable = false,
    HealthBar = false,
    Nickname = false,
    Skeleton = false,
    ChamsEnable = false,
    NicknameColor = Color3.new(1, 1, 1),
    SkeletonColor = Color3.new(1, 1, 1),
    BoxColor = Color3.new(1, 1, 1),
    ChamsColor = Color3.new(1, 1, 1),
    ChamsOutlineColor = Color3.new(1, 1, 1),
    OutlineColor = Color3.fromRGB(0, 0, 0),
    HealthBarColor = Color3.fromRGB(0, 255, 0),
    HealthBarOutlineColor = Color3.fromRGB(0, 0, 0),
    BoxThickness = 2,
    LineThickness = 2,
    HealthBarlineThickness = 2,
    HealthBarOutlineThickness = 3,
    TextSize = 19,
    RenderDistance = 1500,
})
_ESPPlayers:CreateToggle({
    Name = 'ESP Enabled',
    CurrentValue = false,
    Flag = 'ESPEnabled',
    Callback = function(p615)
        if p615 then
            u613:Start()
        else
            u613:Stop()
        end
    end,
})
_ESPPlayers:CreateSection('2D Box')
_ESPPlayers:CreateToggle({
    Name = 'Box Enabled',
    CurrentValue = false,
    Flag = 'BoxEnabled',
    Callback = function(p616)
        u613:UpdateSettings({BoxEnable = p616})
    end,
})
_ESPPlayers:CreateColorPicker({
    Name = 'Box Color',
    Color = Color3.new(1, 1, 1),
    Flag = 'BoxColor',
    Callback = function(p617)
        u613:UpdateSettings({BoxColor = p617})
    end,
})
_ESPPlayers:CreateSection('Skeleton')
_ESPPlayers:CreateToggle({
    Name = 'Skeleton Enabled',
    CurrentValue = false,
    Flag = 'SkeletonEnabled',
    Callback = function(p618)
        u613:UpdateSettings({Skeleton = p618})
    end,
})
_ESPPlayers:CreateColorPicker({
    Name = 'Skeleton Color',
    Color = Color3.new(1, 1, 1),
    Flag = 'SkeletonColor',
    Callback = function(p619)
        u613:UpdateSettings({SkeletonColor = p619})
    end,
})
_ESPPlayers:CreateSection('HealthBar')
_ESPPlayers:CreateToggle({
    Name = 'HealthBar Enabled',
    CurrentValue = false,
    Flag = 'HealthBarEnabled',
    Callback = function(p620)
        u613:UpdateSettings({HealthBar = p620})
    end,
})
_ESPPlayers:CreateSection('Chams')

local u621 = false
local u622 = false
local u623 = 1
local u624 = Color3.fromRGB(150, 0, 0)
local u625 = {}
local u626 = {}

local function u633(p627)
    local v628 = string.gsub(p627, 'Viewmodels/', '')
    local v629, v630, v631 = ipairs(game.Players:GetPlayers())

    while true do
        local v632

        v631, v632 = v629(v630, v631)

        if v631 == nil then
            break
        end
        if v632.Name == v628 then
            return v632
        end
    end

    return nil
end
local function u636(p634)
    local v635 = u633(p634)

    if v635 then
        return v635.Team ~= _LocalPlayer2.Team
    else
        return false
    end
end
local function u641(p637)
    if u636(p637.Name) then
        local v639 = p637.ChildAdded:Connect(function(p638)
            if p638:IsA('Highlight') then
                p638.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                p638.FillTransparency = u623
                p638.FillColor = u624
                p638.OutlineColor = u624

                table.insert(u626, p638)
            end
        end)

        table.insert(u625, v639)

        local _EnemyHighlight = p637:FindFirstChild('EnemyHighlight')

        if _EnemyHighlight then
            _EnemyHighlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            _EnemyHighlight.FillTransparency = u623
            _EnemyHighlight.FillColor = u624
            _EnemyHighlight.OutlineColor = u624

            table.insert(u626, _EnemyHighlight)
        end
    end
end
local function u643(p642)
    if p642 then
        p642.DepthMode = Enum.HighlightDepthMode.Occluded
        p642.FillTransparency = 1
        p642.FillColor = Color3.fromRGB(150, 0, 0)
        p642.OutlineColor = Color3.fromRGB(150, 0, 0)
    end
end
local function u651()
    local v645 = u243.ChildAdded:Connect(function(p644)
        u641(p644)
    end)

    table.insert(u625, v645)

    local v646 = u243
    local v647, v648, v649 = ipairs(v646:GetChildren())

    while true do
        local v650

        v649, v650 = v647(v648, v649)

        if v649 == nil then
            break
        end

        u641(v650)
    end
end
local function u660()
    local v652, v653, v654 = pairs(u625)

    while true do
        local v655

        v654, v655 = v652(v653, v654)

        if v654 == nil then
            break
        end

        v655:Disconnect()
    end

    u625 = {}

    local v656, v657, v658 = pairs(u626)

    while true do
        local v659

        v658, v659 = v656(v657, v658)

        if v658 == nil then
            break
        end

        u643(v659)
    end

    u626 = {}
end

_ESPPlayers:CreateToggle({
    Name = 'Chams',
    CurrentValue = false,
    Flag = 'Chams',
    Callback = function(p661)
        u621 = p661

        if p661 then
            u651()
        else
            u660()
        end
    end,
})
_ESPPlayers:CreateToggle({
    Name = 'Filled',
    CurrentValue = false,
    Flag = 'FilledModeEnabled',
    Callback = function(p662)
        u622 = p662

        if p662 then
            u623 = 0.4
        else
            u623 = 1
        end

        local v663, v664, v665 = pairs(u626)

        while true do
            local v666

            v665, v666 = v663(v664, v665)

            if v665 == nil then
                break
            end
            if v666 then
                v666.FillTransparency = u623
            end
        end
    end,
})

local function u671()
    local v667, v668, v669 = pairs(u626)

    while true do
        local v670

        v669, v670 = v667(v668, v669)

        if v669 == nil then
            break
        end
        if v670 then
            v670.FillColor = u624
            v670.OutlineColor = u624
        end
    end
end

_ESPPlayers:CreateColorPicker({
    Name = 'Chams Color',
    Color = u624,
    Flag = 'ChamsColor',
    Callback = function(p672)
        u624 = p672

        u671()
    end,
})
_ESPPlayers:CreateSection('Nickname')
_ESPPlayers:CreateToggle({
    Name = 'Nickname Enabled',
    CurrentValue = false,
    Flag = 'NicknameEnabled',
    Callback = function(p673)
        u613:UpdateSettings({Nickname = p673})
    end,
})
_ESPPlayers:CreateColorPicker({
    Name = 'Nickname Color',
    Color = Color3.new(1, 1, 1),
    Flag = 'NicknameColor',
    Callback = function(p674)
        u613:UpdateSettings({NicknameColor = p674})
    end,
})
_ESPPlayers:CreateSection('Tracers')

local u675 = false
local u676 = {}
local u677 = {}

local function u680(p678)
    if p678.Character then
        if p678.Team ~= _LocalPlayer2.Team then
            if p678.Character:FindFirstChild('HumanoidRootPart') then
                local _Line = Drawing.new('Line')

                _Line.Visible = true
                _Line.Color = Color3.fromRGB(255, 0, 0)
                _Line.Thickness = 1
                _Line.Transparency = 0.5

                if u676[p678] then
                    u676[p678]:Remove()
                end

                u676[p678] = _Line

                return _Line
            end
        end
    else
        return
    end
end
local function u691()
    local v690 = game:GetService('RunService').RenderStepped:Connect(function()
        if u675 then
            local _CurrentCamera3 = _workspace.CurrentCamera

            if _CurrentCamera3 then
                local v682 = Vector2.new(_CurrentCamera3.ViewportSize.X / 2, _CurrentCamera3.ViewportSize.Y)
                local v683, v684, v685 = pairs(u676)

                while true do
                    local v686

                    v685, v686 = v683(v684, v685)

                    if v685 == nil then
                        break
                    end
                    if v685 and (v685.Character and (v686 and (v685.Character.Parent and v685.Character.Parent == _workspace))) then
                        local _HumanoidRootPart2 = v685.Character:FindFirstChild('HumanoidRootPart')

                        if _HumanoidRootPart2 then
                            local v688, v689 = _CurrentCamera3:WorldToViewportPoint(_HumanoidRootPart2.Position)

                            if v689 then
                                v686.From = v682
                                v686.To = Vector2.new(v688.X, v688.Y)
                                v686.Visible = true
                            else
                                v686.Visible = false
                            end
                        else
                            v686:Remove()

                            u676[v685] = nil
                        end
                    else
                        v686:Remove()

                        u676[v685] = nil
                    end
                end
            end
        else
            return
        end
    end)

    table.insert(u677, v690)
end
local function u697()
    u247.Tracers = game.Players.PlayerAdded:Connect(function(p692)
        table.insert(u677, p692.CharacterAdded:Connect(function(_)
            task.delay(0.1, function()
                u680(p692)
            end)
        end))
    end)

    local v693, v694, v695 = ipairs(game.Players:GetPlayers())

    while true do
        local u696

        v695, u696 = v693(v694, v695)

        if v695 == nil then
            break
        end
        if u696 ~= _LocalPlayer2 then
            table.insert(u677, u696.CharacterAdded:Connect(function(_)
                task.delay(0.1, function()
                    u680(u696)
                end)
            end))
            u680(u696)
        end
    end

    u691()
end
local function u706()
    if u247.Tracers then
        u247.Tracers:Disconnect()

        u247.Tracers = nil
    end

    local v698, v699, v700 = pairs(u677)

    while true do
        local v701

        v700, v701 = v698(v699, v700)

        if v700 == nil then
            break
        end

        v701:Disconnect()
    end

    u677 = {}

    local v702, v703, v704 = pairs(u676)

    while true do
        local v705

        v704, v705 = v702(v703, v704)

        if v704 == nil then
            break
        end
        if v705 then
            v705:Remove()
        end
    end

    u676 = {}
end

_ESPPlayers:CreateToggle({
    Name = 'Tracers',
    CurrentValue = false,
    Flag = 'TracersEnabled',
    Callback = function(p707)
        u675 = p707

        if p707 then
            u697()
        else
            u706()
        end
    end,
})

local u708 = {
    Enabled = false,
    NamesEnabled = true,
    StepsOnly = false,
    Visuals = {},
    MaxDistance = 100,
    DotRadius = 6,
    BadNames = {
        'BombTick',
        'Tick',
    },
    GoodNames = {
        'step',
        'Shoot',
        'Equip',
        'Hit',
        'Reload1',
        'Reload2',
        'Tap',
    },
}
local _CurrentCamera4 = _workspace.CurrentCamera

function u708.Init(p710)
    p710.Visuals = {}
    p710.HookedSounds = {}
    p710.SoundStates = {}
end
function u708.Start(p711)
    if not p711.Enabled then
        p711:Init()
        p711:SetupSoundDetection()

        p711.UpdateConnection = game:GetService('RunService').RenderStepped:Connect(function()
            p711:UpdateVisuals()
        end)
        p711.SoundCheckConnection = game:GetService('RunService').Heartbeat:Connect(function()
            p711:CheckAllSounds()
        end)
        p711.Enabled = true
    end
end
function u708.Stop(p712)
    if p712.Enabled then
        if p712.UpdateConnection then
            p712.UpdateConnection:Disconnect()
        end
        if p712.SoundCheckConnection then
            p712.SoundCheckConnection:Disconnect()
        end

        p712:RemoveSoundHooks()
        p712:ClearVisuals()

        p712.Enabled = false
    end
end
function u708.SetupSoundDetection(p713)
    p713.DescendantAddedConnection = _workspace.DescendantAdded:Connect(function(p714)
        if p714:IsA('Sound') then
            p713:HookSound(p714)
        end
    end)
    p713.DescendantRemovingConnection = _workspace.DescendantRemoving:Connect(function(p715)
        if p715:IsA('Sound') then
            p713:UnhookSound(p715)
        end
    end)

    local v716 = _workspace
    local v717, v718, v719 = pairs(v716:GetDescendants())

    while true do
        local v720

        v719, v720 = v717(v718, v719)

        if v719 == nil then
            break
        end
        if v720:IsA('Sound') then
            p713:HookSound(v720)
        end
    end
end
function u708.IsGoodSound(p721, p722)
    local v723 = p722.Volume or 1

    if p721.StepsOnly and p722.Name ~= 'step' then
        return false
    end
    if v723 < 0.25 then
        return false
    end
    if not p721:IsInRange(p721:GetSoundPosition(p722), p722) then
        return false
    end

    local v724 = u250(p722)

    if string.find(v724, game.Players.LocalPlayer.Name) then
        return false
    end

    local v725, v726, v727 = ipairs(p721.BadNames)

    while true do
        local v728

        v727, v728 = v725(v726, v727)

        if v727 == nil then
            break
        end
        if p722.Name == v728 then
            return false
        end
    end

    return true
end
function u708.HookSound(p729, p730)
    if p729.HookedSounds[p730] then
        return
    else
        local v731 = p729:GetSoundPosition(p730)

        if v731 then
            if p729:IsGoodSound(p730) then
                p729.SoundStates[p730] = {
                    WasPlaying = p730.IsPlaying,
                    LastCheck = tick(),
                    Position = v731,
                }

                p729:CreateSoundVisual(p729.SoundStates[p730].Position, p730.Volume, p730.Name, p730)

                p729.HookedSounds[p730] = true
            end
        else
            return
        end
    end
end
function u708.UnhookSound(p732, p733)
    p732.SoundStates[p733] = nil
    p732.HookedSounds[p733] = nil
end
function u708.CheckAllSounds(p734)
    if p734.Enabled then
        local v735 = tick()
        local v736, v737, v738 = pairs(p734.SoundStates)

        while true do
            local v739

            v738, v739 = v736(v737, v738)

            if v738 == nil then
                break
            end
            if v738.Parent then
                local _IsPlaying = v738.IsPlaying
                local v741 = p734:GetSoundPosition(v738)

                if v741 then
                    if _IsPlaying and (not v739.WasPlaying and p734:IsGoodSound(v738)) then
                        p734:CreateSoundVisual(v741, v738.Volume or 1, v738.Name, v738)
                    end

                    v739.WasPlaying = _IsPlaying
                    v739.Position = v741
                    v739.LastCheck = v735
                end
            else
                p734:UnhookSound(v738)
            end
        end
    end
end
function u708.GetSoundPosition(_, p742)
    local _Parent = p742.Parent

    if _Parent then
        if _Parent:IsA('BasePart') then
            return _Parent.Position
        end
    end
end
function u708.GetScreenPosition(_, p744)
    if p744 then
        local v745, v746 = _CurrentCamera4:WorldToViewportPoint(p744)

        if v746 then
            return v745
        end
    end
end
function u708.GetDistance(_, p747)
    local _LocalPlayer3 = game.Players.LocalPlayer

    if _LocalPlayer3 and _LocalPlayer3.Character then
        return (p747 - _LocalPlayer3.Character:GetPivot().Position).Magnitude
    end
end
function u708.IsInRange(p749, p750, p751)
    if p750 and p751 then
        local v752 = p749:GetDistance(p750)

        if v752 then
            return v752 <= p749.MaxDistance and v752 <= p751.RollOffMaxDistance
        else
            return false
        end
    else
        return
    end
end
function u708.CreateSoundVisual(p753, p754, p755, p756, _)
    local _CurrentCamera5 = _workspace.CurrentCamera

    if _CurrentCamera5 then
        local v758, _ = _CurrentCamera5:WorldToViewportPoint(p754)
        local v759 = math.random() * 0.3 + 0.6
        local v760 = Color3.fromHSV(v759, 0.8, 1)
        local _Circle = Drawing.new('Circle')

        _Circle.Visible = true
        _Circle.Thickness = 1
        _Circle.Color = v760
        _Circle.Radius = p753.DotRadius
        _Circle.Position = Vector2.new(v758.X, v758.Y)
        _Circle.Filled = true

        table.insert(p753.Visuals, {
            Object = _Circle,
            Type = 'SoundDot',
            Created = tick(),
            LifeTime = 1,
            Intensity = p755,
            Position = p754,
        })

        if u708.NamesEnabled and (p756 and #p756 < 20) then
            local _Text2 = Drawing.new('Text')

            _Text2.Visible = true
            _Text2.Text = p756
            _Text2.Size = 10
            _Text2.Color = v760
            _Text2.Outline = true
            _Text2.OutlineColor = Color3.new(0, 0, 0)
            _Text2.Position = Vector2.new(v758.X + 15, v758.Y - 12)

            table.insert(p753.Visuals, {
                Object = _Text2,
                Type = 'SoundLabel',
                Created = tick(),
                LifeTime = 1,
                Intensity = p755,
                Position = p754,
            })
        end
    end
end
function u708.UpdateVisuals(p763)
    local v764 = tick()

    for v765 = #p763.Visuals, 1, -1 do
        local v766 = p763.Visuals[v765]
        local v767 = v764 - v766.Created

        if v766.LifeTime >= v767 then
            p763:UpdateVisual(v766, v767)
        else
            v766.Object:Destroy()
            table.remove(p763.Visuals, v765)
        end
    end
end
function u708.UpdateVisual(p768, p769, p770)
    local v771 = p770 / p769.LifeTime
    local v772 = p768:GetScreenPosition(p769.Position)

    if v772 then
        p769.Object.Visible = true
        p769.Object.Transparency = 1 - v771

        if p769.Type ~= 'SoundDot' then
            if p769.Type == 'SoundLabel' then
                p769.Object.Position = Vector2.new(v772.X + 15, v772.Y - 12)
            end
        else
            local _Object = p769.Object

            _Object.Position = Vector2.new(v772.X, v772.Y)
            _Object.Radius = p768.DotRadius * (1 - v771)
        end
    else
        p769.Object.Visible = false
    end
end
function u708.ClearVisuals(p774)
    local v775, v776, v777 = pairs(p774.Visuals)

    while true do
        local v778

        v777, v778 = v775(v776, v777)

        if v777 == nil then
            break
        end
        if v778.Object then
            v778.Object:Remove()
        end
    end

    p774.Visuals = {}
end
function u708.RemoveSoundHooks(p779)
    if p779.DescendantAddedConnection then
        p779.DescendantAddedConnection:Disconnect()
    end
    if p779.DescendantRemovingConnection then
        p779.DescendantRemovingConnection:Disconnect()
    end

    p779.HookedSounds = {}
    p779.SoundStates = {}
end

_Sound:CreateToggle({
    Name = 'Sound ESP',
    CurrentValue = false,
    Flag = 'SoundESPEnabled',
    Callback = function(p780)
        if p780 then
            u708:Start()
        else
            u708:Stop()
        end
    end,
})
_Sound:CreateToggle({
    Name = 'Steps Only',
    CurrentValue = false,
    Flag = 'StepsOnlyEnabled',
    Callback = function(p781)
        u708.StepsOnly = p781
    end,
})
_Sound:CreateToggle({
    Name = 'Sound Names',
    CurrentValue = false,
    Flag = 'SoundNamesEnabled',
    Callback = function(p782)
        u708.NamesEnabled = p782
    end,
})
_Sound:CreateSlider({
    Name = 'Dot Radius',
    Range = {1, 20},
    Increment = 0.5,
    CurrentValue = 6,
    Flag = 'DotRadius',
    Callback = function(p783)
        u708.DotRadius = p783
    end,
})

local function u784()
    u613:Stop()
    u660()
    u706()
    u322()
    u340()
    u298()
    u368()
    u397()
    u433()
    u439()
    u419()
    u427()
    u462()
    u491()
    u513()
    u535()
    u558()
    u596()
    u708:Stop()
end

_Other:CreateButton({
    Name = 'Copy Discord Link',
    Callback = function()
        local u785 = 'https://discord.gg/UPbd5yWqwc'

        pcall(function()
            setclipboard(u785)
        end)
        u1:Notify({
            Title = 'Discord',
            Content = 'The link has been copied to the clipboard: ' .. u785,
            Duration = 6,
            Image = 4483362458,
        })
    end,
})

local function u786()
    u784()
    u1:Destroy()
end
local function u790()
    local u787 = u34 .. '/Key System' .. '/' .. Settings.KeySettings.FileName .. u35

    if isfile and isfile(u787) then
        local v788, v789 = pcall(function()
            delfile(u787)

            return true
        end)

        if v788 then
            print('Key deleted')
        else
            print('Failed to delete key file: ' .. tostring(v789))
        end
    else
        print('Key file not found')
    end
end

_Other:CreateButton({
    Name = 'Renew Key',
    Callback = function()
        u790()
        u786()
    end,
})
_Other:CreateButton({
    Name = 'Exit',
    Callback = function()
        u786()
    end,
})

if getgenv then
    getgenv().RayfieldDestroyCallbacks = getgenv().RayfieldDestroyCallbacks or {}

    table.insert(getgenv().RayfieldDestroyCallbacks, function()
        u784()
    end)
end

local v791 = u1

u1.LoadConfiguration(v791)
