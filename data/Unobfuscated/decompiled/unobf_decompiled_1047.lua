
local u1 = {
    Soundid = 4590662766,
    ESP = {
        Tracers = false,
        Tracerspawn = 'Bottom',
        Custom = {
            e = false,
            col = Color3.fromRGB(226, 255, 37),
        },
        OtherTeams = {
            e = false,
            col = Color3.fromRGB(255, 144, 8),
        },
        onlyother = true,
    },
    Misc = {instantpp = false},
    player = {
        speed = 16,
        speedboost = false,
        NoAcceleration = false,
        NoClip = false,
        Camera = {
            FOV = 90,
            Fullbright = false,
            ThirdPerson = false,
        },
        fly = false,
        invisfling = false,
    },
    aimbot = {
        AimbotRefresh = 0.15,
        TeamCheck = true,
        BlastRadius = 120,
        WallCheck = true,
        ClosestPlayerCheck = true,
        BlastRadiusCheck = true,
        ENABLED = false,
        showfox = false,
    },
    settings = {brightness = 2},
    Premium = {Twerk = false},
}
local u2 = table.clone(u1)
local u3 = getfenv().getgenv or getfenv
local _request = u3().request
local _CurrentCamera = game.Workspace.CurrentCamera
local u6 = game:FindFirstChild('Players') or (game:FindService('Players') or game:FindFirstChild('Players '))
local u7 = u6.LocalPlayer or (function()
    return u6.ChildAdded:Wait()
end)()
local _Character = u7.Character
local u9 = _Character:FindFirstChildWhichIsA('Humanoid') and (_Character:FindFirstChildWhichIsA('Humanoid').WalkSpeed or 16) or 16
local _Animation = Instance.new('Animation')

_Animation.AnimationId = 'rbxassetid://12874447851'

local u11

if _Character:FindFirstChildWhichIsA('Humanoid') or _Character:FindFirstChildWhichIsA('Humanoid'):FindFirstChildWichIsA('Animator') then
    u11 = _Character.Humanoid:LoadAnimation(_Animation)
    u11.Looped = false
else
    u11 = nil
end

u7.CharacterAdded:Connect(function(p12)
    _Character = p12
    u9 = _Character:FindFirstChildWhichIsA('Humanoid') and (_Character:FindFirstChildWhichIsA('Humanoid').WalkSpeed or 16) or 16

    if _Character:FindFirstChildWhichIsA('Humanoid') or _Character:FindFirstChildWhichIsA('Humanoid'):FindFirstChildWichIsA('Animator') then
        u11 = _Character.Humanoid:LoadAnimation(_Animation)
        u11.Looped = false
    end
end)
game:GetService('ReplicatedStorage')

local _RunService = game:GetService('RunService')
local u14 = loadstring(game:HttpGet('https://raw.githubusercontent.com/seikosos/utility/refs/heads/main/crypt.lua'))()

local function u18(p15, p16)
    local v17 = tostring(p15)

    if p16 == 'sha256' then
        return u14.sha256(v17)
    elseif p16 == 'sha512' then
        return u14.sha512(v17)
    else
        return u14.md5(v17)
    end
end

local u25 = {
    user = function(p19, p20)
        return u18('sdf' .. string.reverse(tostring(p19)) .. 'totally sdf', 'sha256') .. u18(p19 .. p20, 'md5')
    end,
    premium = function(p21, p22)
        return u18('premium' .. string.reverse('totally premium'), 'sha256') .. u18(p22 .. p21, 'md5')
    end,
    femboy = function(_, _)
        return u18('femboy' .. string.reverse('deff femboy'), 'sha512') .. u18('meow :3 femboys', 'sha256')
    end,
    tester = function(p23, p24)
        return u18('testa' .. u18(p24 .. p23, 'md5'), 'md5') .. u18('pluh testg', 'sha512')
    end,
}

local function u30(p26, p27, p28)
    local v29 = tostring(p28)

    return u18(u18(u18(p27 .. p26, 'sha512'), 'sha512'), 'sha256') .. u18(string.reverse(u18(v29 .. p27, 'md5')) .. p27 .. string.reverse(u18(p26 .. p27, 'md5')), 'sha512') .. u18(v29 .. p27, 'sha512')
end

local _ = game.HttpService
local u31 = u3().identifyexecutor and (u3().identifyexecutor() or 'RobloxClientApp') or 'RobloxClientApp'
local v32 = 'https://raw.githubusercontent.com/deividcomsono/Obsidian/main/'
local u33 = loadstring(game:HttpGet(v32 .. 'Library.lua'))()
local u34 = loadstring(game:HttpGet(v32 .. 'addons/ThemeManager.lua'))()
local u35 = loadstring(game:HttpGet(v32 .. 'addons/SaveManager.lua'))()
local u36 = table.find({
    Enum.Platform.IOS,
    Enum.Platform.Android,
}, game:GetService('UserInputService'):GetPlatform())

if shared.amogusbalz then
    u33:Notify('NullFire is already loaded or loading')
else
    local _CoreGui = game:GetService('CoreGui')

    if u36 then
        u33:Notify('Aimbot will use the toggle button instead of keybind', 3)

        local u38 = {
            _aimbottoggle = Instance.new('ScreenGui'),
            _yes = Instance.new('Frame'),
            _toggle = Instance.new('TextButton'),
            _UIStroke = Instance.new('UIStroke'),
            _UIStroke1 = Instance.new('UIStroke'),
            _status = Instance.new('TextLabel'),
            _UIStroke2 = Instance.new('UIStroke'),
            _UIStroke3 = Instance.new('UIStroke'),
        }

        u38._aimbottoggle.IgnoreGuiInset = true
        u38._aimbottoggle.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
        u38._aimbottoggle.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        u38._aimbottoggle.Name = 'aimbottoggle_NULLFIRESMARTFIND'
        u38._aimbottoggle.Parent = _CoreGui
        u38._aimbottoggle.ResetOnSpawn = false
        u38._yes.BackgroundColor3 = Color3.fromRGB(106.00000888109207, 106.00000888109207, 106.00000888109207)
        u38._yes.BackgroundTransparency = 1
        u38._yes.BorderColor3 = Color3.fromRGB(0, 0, 0)
        u38._yes.BorderSizePixel = 0
        u38._yes.Position = UDim2.new(0.860808194, 0, 0.0150753772, 0)
        u38._yes.Size = UDim2.new(0.139191791, 0, 0.0979899466, 0)
        u38._yes.Name = 'yes'
        u38._yes.Parent = u38._aimbottoggle
        u38._toggle.Font = Enum.Font.SourceSans
        u38._toggle.Text = 'Toggle Aimbot'
        u38._toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
        u38._toggle.TextScaled = true
        u38._toggle.TextSize = 14
        u38._toggle.TextWrapped = true
        u38._toggle.BackgroundColor3 = Color3.fromRGB(65.0000037252903, 65.0000037252903, 65.0000037252903)
        u38._toggle.BorderColor3 = Color3.fromRGB(0, 0, 0)
        u38._toggle.BorderSizePixel = 0
        u38._toggle.Size = UDim2.new(0.921658993, 0, 0.641025662, 0)
        u38._toggle.Name = 'toggle'
        u38._toggle.Parent = u38._yes
        u38._UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        u38._UIStroke.Color = Color3.fromRGB(130.0000074505806, 130.0000074505806, 130.0000074505806)
        u38._UIStroke.Parent = u38._toggle
        u38._UIStroke1.Thickness = 1.899999976158142
        u38._UIStroke1.Parent = u38._toggle
        u38._status.Font = Enum.Font.SourceSans
        u38._status.Text = 'Current Status: Disabled'
        u38._status.TextColor3 = Color3.fromRGB(255, 0, 0)
        u38._status.TextScaled = true
        u38._status.TextSize = 23
        u38._status.TextWrapped = true
        u38._status.BackgroundColor3 = Color3.fromRGB(65.0000037252903, 65.0000037252903, 65.0000037252903)
        u38._status.BorderColor3 = Color3.fromRGB(0, 0, 0)
        u38._status.BorderSizePixel = 0
        u38._status.Position = UDim2.new(0, 0, 0.641025662, 0)
        u38._status.Size = UDim2.new(0.921658993, 0, 0.358974367, 0)
        u38._status.Name = 'status'
        u38._status.Parent = u38._yes
        u38._UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        u38._UIStroke2.Color = Color3.fromRGB(130.0000074505806, 130.0000074505806, 130.0000074505806)
        u38._UIStroke2.Parent = u38._status
        u38._UIStroke3.Thickness = 1.899999976158142
        u38._UIStroke3.Parent = u38._status

        u38._toggle.MouseButton1Click:Connect(function()
            local v39 = not u38._aimbottoggle:GetAttribute('enabled')

            u38._aimbottoggle:SetAttribute('enabled', v39)

            u38._status.Text = 'Current Status: ' .. (v39 and 'Enabled' or 'Disabled')
            u38._status.TextColor3 = v39 and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
        end)
    end

    shared.amogusbalz = true

    u33:Notify('NullFire is now loading!')

    local u40 = u18

    repeat
        task.wait()
    until u7 and u7:FindFirstChild('PlayerGui')

    local _Options = u33.Options
    local _ = u33.Toggles

    local function v44(p42, p43)
        if shared[p42] ~= type(p43) then
            shared[p42] = p43
        end
    end

    local u45 = {}
    local u46 = {}

    if not _request({
        Url = 'https://seikoso.pythonanywhere.com/',
        Method = 'GET',
        Headers = {},
        Body = nil,
    }).Body:match('true') then
        return u33:Notify('api not reachable or an error')
    end

    isApi = true

    local u47 = nil

    pcall(function()
        local _getconnections = u3().getconnections

        if _getconnections and not string.find(u31, 'Velocity') then
            local v49, v50, v51 = _getconnections(u7.Idled)

            while true do
                local v52

                v51, v52 = v49(v50, v51)

                if v51 == nil then
                    break
                end

                v52:Disable()
            end
        else
            u47 = u7.Idled:Connect(function()
                local _VirtualUser = game:GetService('VirtualUser')

                _VirtualUser:Button2Down(Vector2.new(0, 0), _CurrentCamera.CFrame)
                task.wait()
                _VirtualUser:Button2Up(Vector2.new(0, 0), _CurrentCamera.CFrame)
            end)
        end
    end)

    local function u58()
        return u3().gethwid and u3().gethwid() or (u3().getHWID and u3().getHWID() or (function()
            local _readfile = u3().readfile
            local _writefile = u3().writefile

            if _readfile and _writefile then
                local v56, v57 = pcall(_readfile, 'HWID')

                if not v56 then
                    v57 = game.HttpService:GenerateGUID(false)

                    pcall(_writefile, 'HWID', v57, {hidden = true})
                end

                return v57
            end
        end)())
    end

    local u61 = (function()
        local v59 = _request
        local v60 = {
            Url = 'https://seikoso.pythonanywhere.com/api/whitelist/doextracheck',
            Method = 'POST',
            Headers = {
                name = u7.Name,
                hwid = u58(),
                gamelololololololol = tostring(game.PlaceId),
                ehokfd = u40('meowmeowuniversal', 'md5'),
                executor = u31,
                ['Content-Type'] = 'application/json',
            },
            Body = '',
        }

        return v59(v60)
    end)()

    local function u72()
        local v62 = u58()

        if u61 == 'no' then
            return 'no'
        end

        local _Body = u61.Body
        local v64 = Random.new(os.time() * 1000 + tick() * 1000000 + os.clock() * 10000):NextInteger(1, 23423234)
        local v65 = _request({
            Url = 'https://seikoso.pythonanywhere.com/api/whitelist/check',
            Method = 'POST',
            Headers = {
                name = u7.Name,
                hwid = v62,
                rng = tostring(v64),
                gamelololololololol = tostring(game.PlaceId),
                ['Content-Type'] = 'application/json',
            },
            Body = '',
        })

        if string.find(v65.Body, 'seikoso.pythonanywhere.com') then
            return v65.Body
        end

        local v66 = u30(v62, _Body, v64)
        local v67, v68, v69 = ipairs({
            'user',
            'premium',
            'tester',
            'femboy',
            'dev',
            'owner',
        })

        while true do
            local v70

            v69, v70 = v67(v68, v69)

            if v69 == nil then
                break
            end

            local v71 = u25[v70](v64, v62)

            if v65.Body == v66 .. v71 then
                return v70
            end
        end

        if table.find({
            'no',
            '404',
            '403',
            '503',
            '400',
        }, v65.Body) then
            return 'no'
        end
    end

    local u73 = u72()

    if string.find(u73, 'seikoso.pythonanywhere') then
        local u74 = {
            _KeyUI = Instance.new('ScreenGui'),
            _Frame = Instance.new('Frame'),
            _UIStroke = Instance.new('UIStroke'),
            _UICorner = Instance.new('UICorner'),
            _UIStroke1 = Instance.new('UIStroke'),
            _TextLabel = Instance.new('TextLabel'),
            _UIStroke2 = Instance.new('UIStroke'),
            _getkey = Instance.new('TextButton'),
            _UIStroke3 = Instance.new('UIStroke'),
            _UICorner1 = Instance.new('UICorner'),
            _verifykey = Instance.new('TextButton'),
            _status = Instance.new('TextLabel'),
            sadasdasd = Instance.new('UIStroke'),
        }

        u74._KeyUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        u74._KeyUI.Name = 'KeyUI'
        u74._KeyUI.Parent = game:GetService('CoreGui')
        u74._Frame.BackgroundColor3 = Color3.fromRGB(51.000004559755325, 5.000000176951289, 77.00000301003456)
        u74._Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
        u74._Frame.BorderSizePixel = 0
        u74._Frame.Position = UDim2.new(0.271215647, 0, 0.287688434, 0)
        u74._Frame.Size = UDim2.new(0.45694086, 0, 0.423366845, 0)
        u74._Frame.Parent = u74._KeyUI
        u74._UIStroke.Color = Color3.fromRGB(170.0000050663948, 85.0000025331974, 255)
        u74._UIStroke.Parent = u74._Frame
        u74._UICorner.CornerRadius = UDim.new(0.200000003, 0)
        u74._UICorner.Parent = u74._keyinput
        u74._UIStroke1.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        u74._UIStroke1.Color = Color3.fromRGB(170.0000050663948, 85.0000025331974, 255)
        u74._UIStroke1.Parent = u74._keyinput
        u74._TextLabel.Font = Enum.Font.SourceSans
        u74._TextLabel.Text = 'Whitelist System'
        u74._TextLabel.TextColor3 = Color3.fromRGB(168.0000051856041, 17.00000088661909, 255)
        u74._TextLabel.TextScaled = true
        u74._TextLabel.TextSize = 14
        u74._TextLabel.TextWrapped = true
        u74._TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        u74._TextLabel.BackgroundTransparency = 1
        u74._TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
        u74._TextLabel.BorderSizePixel = 0
        u74._TextLabel.Position = UDim2.new(0.229107335, 0, 0.0474777445, 0)
        u74._TextLabel.Size = UDim2.new(0.540379703, 0, 0.219584569, 0)
        u74._TextLabel.Parent = u74._Frame
        u74._UIStroke2.Thickness = 4.800000190734863
        u74._UIStroke2.Parent = u74._TextLabel
        u74._status.Font = Enum.Font.SourceSans
        u74._status.Text = ''
        u74._status.TextColor3 = Color3.fromRGB(168.0000051856041, 17.00000088661909, 255)
        u74._status.TextScaled = true
        u74._status.TextSize = 14
        u74._status.TextWrapped = true
        u74._status.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        u74._status.BackgroundTransparency = 1
        u74._status.BorderColor3 = Color3.fromRGB(0, 0, 0)
        u74._status.BorderSizePixel = 0
        u74._status.Position = UDim2.new(0.258624226, 0, 0.878338277, 0)
        u74._status.Size = UDim2.new(0.481345922, 0, 0.0919881314, 0)
        u74._status.Parent = u74._Frame
        u74.sadasdasd.Thickness = 4.800000190734863
        u74.sadasdasd.Parent = u74._Frame
        u74._getkey.Font = Enum.Font.RobotoMono
        u74._getkey.Text = 'Get Whitelist'
        u74._getkey.TextColor3 = Color3.fromRGB(0, 0, 0)
        u74._getkey.TextScaled = true
        u74._getkey.TextSize = 14
        u74._getkey.TextWrapped = true
        u74._getkey.BackgroundColor3 = Color3.fromRGB(30.00000201165676, 106.00000888109207, 198.00001859664917)
        u74._getkey.BorderColor3 = Color3.fromRGB(0, 0, 0)
        u74._getkey.BorderSizePixel = 0
        u74._getkey.Position = UDim2.new(0.0942345113, 0, 0.621836841, 0)
        u74._getkey.Size = UDim2.new(0.38090843, 0, 0.154510379, 0)
        u74._getkey.Name = 'getkey'
        u74._getkey.Parent = u74._Frame
        u74._UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        u74._UIStroke3.Color = Color3.fromRGB(0, 17.00000088661909, 255)
        u74._UIStroke3.Parent = u74._getkey
        u74._UICorner1.CornerRadius = UDim.new(0.200000003, 0)
        u74._UICorner1.Parent = u74._getkey
        u74._verifykey.Font = Enum.Font.RobotoMono
        u74._verifykey.Text = 'Verify Whitelist'
        u74._verifykey.TextColor3 = Color3.fromRGB(0, 0, 0)
        u74._verifykey.TextScaled = true
        u74._verifykey.TextSize = 14
        u74._verifykey.TextWrapped = true
        u74._verifykey.BackgroundColor3 = Color3.fromRGB(130.0000074505806, 67.00000360608101, 198.00000339746475)
        u74._verifykey.BorderColor3 = Color3.fromRGB(0, 0, 0)
        u74._verifykey.BorderSizePixel = 0
        u74._verifykey.Position = UDim2.new(0.522932231, 0, 0.621836841, 0)
        u74._verifykey.Size = UDim2.new(0.381000012, 0, 0.154510379, 0)
        u74._verifykey.Name = 'verifykey'
        u74._verifykey.Parent = u74._Frame

        local u75 = ''

        u74._getkey.Activated:Connect(function()
            u73 = u72()

            pcall(setclipboard, u73)

            u74._status.Text = 'Copied to clipboard'
        end)
        u74._verifykey.Activated:Connect(function()
            u73 = u72()

            if string.find(u73, 'seikoso.pythonanywhere.com') then
                u75 = u73
                u74._status.Text = 'Whitelist Status: not completed'
            else
                u74._KeyUI:Destroy()
            end
        end)

        repeat
            task.wait()
        until u73 and (u73 ~= '' and not string.find(u73, 'seikoso.pythonanywhere.com'))
    end
    if not u73 or (u73 == 'no' or not table.find({
        'tester',
        'dev',
        'owner',
        'user',
        'premium',
        'femboy',
    }, u73)) then
        u33:Notify(':(')
        u33:Notify(':(')
        u33:Notify(':(')
        u33:Notify(':(')
        u33:Notify(':(')
        u33:Notify(':(')
        task.wait(0.5)

        return u7:Kick('something happened')
    end

    local function v77(p76)
        return p76 == 'premium' and u73 ~= 'user' and true or (p76 == 'tester' and table.find({
            'tester',
            'dev',
            'owner',
        }, u73) and true or (p76 == 'dev' and table.find({
            'dev',
            'owner',
        }, u73) and true or (p76 == 'owner' and u73 == 'owner' and true or (p76 == 'femboy' and table.find({
            'dev',
            'owner',
            'femboy',
        }, u73) and true or false))))
    end
    local function u81(p78)
        local v79, v80 = _CurrentCamera:WorldToViewportPoint(p78)

        return Vector2.new(v79.X, v79.Y), v80
    end
    local function u83(p82)
        return p82:gsub('Moving', ''):gsub('OnTheWall', ''):gsub('Obtain', ''):gsub('Electrical', ''):gsub('LiveHint', ''):gsub('Pole', ''):gsub('Setup', ''):gsub('ForGate', '')
    end
    local function u91(p84, p85)
        local v86 = u3().Drawing.new(p84)
        local v87, v88, v89 = pairs(p85)

        while true do
            local v90

            v89, v90 = v87(v88, v89)

            if v89 == nil then
                break
            end

            v86[v89] = v90
        end

        return v86
    end
    local function u95(p92)
        local v93 = math.max(tonumber(p92) or 1, 1)
        local v94 = 0

        for _ = 1, v93 do
            v94 = v94 + _RunService.Heartbeat:Wait()
        end

        return v94 / v93
    end

    local u96 = {}

    local function u102(p97)
        if p97:IsA('ProximityPrompt') and (not u96[p97] and _CurrentCamera) then
            task.spawn(function()
                u96[p97] = true

                local _MaxActivationDistance = p97.MaxActivationDistance
                local _Enabled = p97.Enabled
                local _ = p97.Parent
                local _HoldDuration = p97.HoldDuration
                local _RequiresLineOfSight = p97.RequiresLineOfSight

                p97.MaxActivationDistance = 999
                p97.Enabled = true
                p97.HoldDuration = 0
                p97.RequiresLineOfSight = false

                u95()

                if p97 then
                    p97:InputHoldBegin()
                    p97:InputHoldEnd()
                    u95(4)

                    p97.MaxActivationDistance = _MaxActivationDistance
                    p97.Enabled = _Enabled
                    p97.HoldDuration = _HoldDuration
                    p97.RequiresLineOfSight = _RequiresLineOfSight

                    u95(4)

                    u96[p97] = false
                end
            end)
        end
    end
    local function u103()
        if u2.ESP.Tracerspawn == 'Bottom' then
            return Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y)
        end
        if u2.ESP.Tracerspawn == 'Top' then
            return Vector2.new(_CurrentCamera.ViewportSize.X / 2, 0)
        end
        if u2.ESP.Tracerspawn == 'Middle' then
            local _ = Vector2.new
            local _ = _CurrentCamera.ViewportSize.X / 2
            local _ = _CurrentCamera.ViewportSize.Y / 2
        end
    end

    v44('drawings', {})
    v44('esps', {})

    local function u111(p104)
        local _qSEPwSEPeSEPrSEPtSEPySEPuSEPiSEPoSEPpSEPaSEPsSEPdSEPfSEPgSEPhSEPjSEPkSEPlSEPzSEPxSEPcSEPvSEPbSEPnSEPmSEP1SEP2SEP3SEP4SEP5SEP6SEP7SEP8SEP9SEP0SEPSEPSEPSEPSEPSEPSEPSEP_SEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSepSEPSSEPSeparatorSEPXDSEPLOLSEPXDSEPOOF = string.split('qSEPwSEPeSEPrSEPtSEPySEPuSEPiSEPoSEPpSEPaSEPsSEPdSEPfSEPgSEPhSEPjSEPkSEPlSEPzSEPxSEPcSEPvSEPbSEPnSEPmSEP1SEP2SEP3SEP4SEP5SEP6SEP7SEP8SEP9SEP0SEP-SEP=SEP`SEP/SEP.SEP,SEP+SEP_SEP*SEP;SEP:SEP\'SEP"SEP]SEP[SEP SEP|SEP!SEP@SEP#SEP$SEP%SEP^SEP&SEP&SEP(SEP)SEP?SEP\nSEP\tSEP\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}SEP\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}SEP\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}SEPSepSEPS\u{415}\u{420}SEPSeparatorSEPXDSEPLOLSEPXDSEPOOF', 'SEP')
        local v106 = ''
        local v107 = p104 or math.random(1, 250)

        if v107 == 0 or (v107 <= 0 or v107 == nil) then
            v107 = math.random(1, 250)
        end

        for _ = 1, v107 do
            local v108 = math.random(1, 2) == 1
            local v109 = _qSEPwSEPeSEPrSEPtSEPySEPuSEPiSEPoSEPpSEPaSEPsSEPdSEPfSEPgSEPhSEPjSEPkSEPlSEPzSEPxSEPcSEPvSEPbSEPnSEPmSEP1SEP2SEP3SEP4SEP5SEP6SEP7SEP8SEP9SEP0SEPSEPSEPSEPSEPSEPSEPSEP_SEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSepSEPSSEPSeparatorSEPXDSEPLOLSEPXDSEPOOF[math.random(1, #_qSEPwSEPeSEPrSEPtSEPySEPuSEPiSEPoSEPpSEPaSEPsSEPdSEPfSEPgSEPhSEPjSEPkSEPlSEPzSEPxSEPcSEPvSEPbSEPnSEPmSEP1SEP2SEP3SEP4SEP5SEP6SEP7SEP8SEP9SEP0SEPSEPSEPSEPSEPSEPSEPSEP_SEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSEPSepSEPSSEPSeparatorSEPXDSEPLOLSEPXDSEPOOF)]
            local v110

            if v108 then
                v110 = string.upper(v109)
            else
                v110 = string.lower(v109)
            end

            v106 = v106 .. v110
        end

        return v106
    end

    local u112 = {}

    function remove_target_esp(p113)
        if u45[p113] then
            u45[p113] = nil
        end
        if shared.drawings[p113] then
            shared.drawings[p113]:Remove()
            pcall(function()
                shared.drawings[p113]:Destroy()
            end)

            shared.drawings[p113] = nil
        end
        if shared.esps[p113] then
            local _folder = shared.esps[p113].folder

            if _folder and _folder.Parent then
                _folder:Destroy()
            end

            shared.esps[p113] = nil
        end
        if u46[p113] then
            u46[p113]:Disconnect()

            u46[p113] = nil
        end
    end

    local function u138(p115, p116, p117)
        if not p115 then
            return
        end

        repeat
            task.wait()
        until p115.Parent

        local v118 = u83(p116 or p115.Name)

        if not shared.esps[p115] then
            local _Folder = Instance.new('Folder')

            _Folder.Parent = p115
            _Folder.Name = u111(math.random(10, 50))

            local _Highlight = Instance.new('Highlight')

            _Highlight.Parent = _Folder
            _Highlight.OutlineColor = p117.col
            _Highlight.FillColor = p117.col
            _Highlight.FillTransparency = 0.7
            _Highlight.Adornee = p115
            _Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            _Highlight.OutlineTransparency = 0.3

            local _BillboardGui = Instance.new('BillboardGui')

            _BillboardGui.Parent = _Folder
            _BillboardGui.Size = UDim2.fromOffset(100, 100)
            _BillboardGui.Brightness = 1
            _BillboardGui.AlwaysOnTop = true
            _BillboardGui.MaxDistance = 1000
            _BillboardGui.Adornee = p115

            local _TextLabel = Instance.new('TextLabel')

            _TextLabel.Parent = _BillboardGui
            _TextLabel.Text = v118
            _TextLabel.BackgroundTransparency = 1
            _TextLabel.Size = UDim2.fromScale(1, 0.3)
            _TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
            _TextLabel.Position = UDim2.fromScale(0.5, 0.7)
            _TextLabel.Font = Enum.Font.RobotoCondensed
            _TextLabel.TextScaled = true
            _TextLabel.TextColor3 = p117.col
            Instance.new('UIStroke', _TextLabel).Thickness = 2.6
            shared.esps[p115] = {
                folder = _Folder,
                highlight = _Highlight,
                gui = _BillboardGui,
                txt = _TextLabel,
            }
        end

        local v123 = tick()
        local u124 = nil

        while true do
            if p115 and p115.Parent then
                if p115.ClassName ~= 'Model' then
                    u124 = p115:IsA('BasePart') and p115 and p115 or nil
                else
                    u124 = p115.PrimaryPart or p115:FindFirstChildWhichIsA('Part')
                end
            end
            if u124 == nil then
                task.wait()
            end
            if tick() - v123 > 1 then
                warn('bruh')

                break
            end
            if u124 ~= nil then
                break
            end
        end

        if not shared.drawings[p115] and (u3().Drawing and u3().Drawing.new) then
            local _, _ = u81(u124.Position)

            shared.drawings[p115] = u91('Line', {
                From = u103(),
                To = u81(u124.Position),
                Thickness = 0.1,
                Color = p117.col,
            })
        end
        if not u45[p115] then
            u45[p115] = function()
                if p115:IsDescendantOf(workspace) then
                    local v125 = (p117 == u2.ESP.OtherTeams and u2.ESP.onlyother and true or false) and u112[p115.Name]

                    if v125 then
                        v125 = u112[p115.Name].Team ~= u7.Team
                    end

                    local v126 = shared.esps[p115]
                    local _highlight = v126.highlight
                    local _e = p117.e

                    if _e then
                        _e = shared.amogusbalz

                        if _e then
                            _e = v125
                        end
                    end

                    _highlight.Enabled = _e
                    v126.highlight.FillColor = p117.col
                    v126.highlight.OutlineColor = p117.col

                    local _gui = v126.gui
                    local _e2 = p117.e

                    if _e2 then
                        _e2 = shared.amogusbalz

                        if _e2 then
                            _e2 = v125
                        end
                    end

                    _gui.Enabled = _e2

                    local _txt = v126.txt
                    local _e3 = p117.e

                    if _e3 then
                        _e3 = shared.amogusbalz

                        if _e3 then
                            _e3 = v125
                        end
                    end

                    _txt.Visible = _e3

                    local v133 = shared.drawings[p115]

                    if v133 then
                        local v134, v135 = u81(u124.Position)

                        v133.To = v134

                        local v136 = u2.ESP.Tracers and (v135 and shared.amogusbalz)

                        if v136 then
                            local _e4 = p117.e

                            if not _e4 then
                                v125 = _e4
                            end
                        else
                            v125 = v136
                        end

                        v133.Visible = v125
                        v133.Color = p117.col
                        v133.From = u103()
                    end
                end
            end
        end
        if not u46[p115] then
            u46[p115] = p115.Destroying:Connect(function()
                pcall(remove_target_esp, p115)
            end)
        end
    end

    local v139, v140, v141 = pairs(game.Players:GetChildren())
    local u142 = u112

    local function v144()
        local _Sound = Instance.new('Sound', game.SoundService)

        _Sound.SoundId = 'rbxassetid://' .. u2.Soundid
        _Sound.Volume = 3

        _Sound:Play()
        _Sound.Stopped:Wait()
        _Sound:Destroy()
    end

    while true do
        local u145

        v141, u145 = v139(v140, v141)

        if v141 == nil then
            break
        end

        u142[u145.Name] = true

        u145.Destroying:Connect(function()
            u142[u145.Name] = false
        end)
        u145.CharacterAdded:Connect(function(p146)
            if u145 ~= u7 then
                u138(u145.Character, u145.Name, u2.ESP.OtherTeams)
            end
            if p146:FindFirstChild('Humanoid') then
                p146.Humanoid.Died:Connect(function()
                    pcall(remove_target_esp, p146)
                end)
            end
        end)

        if u145 ~= u7 then
            u138(u145.Character, u145.Name, u2.ESP.OtherTeams)
        end

        task.spawn(function()
            repeat
                task.wait()
            until u145.Character

            local _Character2 = u145.Character

            if _Character2:FindFirstChild('Humanoid') then
                _Character2.Humanoid.Died:Connect(function()
                    pcall(remove_target_esp, _Character2)
                end)
            end
        end)
    end

    local u151 = game.Players.PlayerAdded:Connect(function(p148)
        u142[p148.Name] = true

        p148.Destroying:Connect(function()
            u142[p148.Name] = false
        end)
        p148.CharacterAdded:Connect(function(p149)
            if p148 ~= u7 then
                u138(p148.Character, p148.Name, u2.ESP.OtherTeams)
            end
            if p149:FindFirstChild('Humanoid') then
                p149.Humanoid.Died:Connect(function()
                    pcall(remove_target_esp, p149)
                end)
            end
        end)

        if p148 ~= u7 then
            u138(p148.Character, p148.Name, u2.ESP.OtherTeams)
        end

        task.spawn(function()
            repeat
                task.wait()
            until p148.Character

            local _Character3 = p148.Character

            if _Character3:FindFirstChild('Humanoid') then
                _Character3.Humanoid.Died:Connect(function()
                    pcall(remove_target_esp, _Character3)
                end)
            end
        end)
    end)
    local v153, v153 = pcall(function()
        return game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId, Enum.InfoType.Asset)
    end)
    local _CreateWindow = u33.CreateWindow
    local v155 = {
        Title = 'NullFire | BETA',
        Center = true,
        AutoShow = true,
    }
    local v156 = 'Footer'
    local v157 = 'Universal | version: v0.0.0.923 | game: '

    if v153 then
        if v153 then
            v153 = v153.Name
        end
    end

    v155[v156] = v157 .. v153 or 'Unkown'
    v155.Icon = 103841351698732
    v155.NotifySide = 'Left'
    v155.ShowCustomCursor = true

    local v158 = _CreateWindow(u33, v155)
    local u159 = {
        Main = v158:AddTab('Main', 'house'),
        Visual = v158:AddTab('Visual', 'eye'),
        Aimbot = v158:AddTab('Aimbot', 'target'),
        UISettings = v158:AddTab('UI Settings', 'settings'),
    }
    local _PlayerStuff = u159.Main:AddLeftGroupbox('Player Stuff')
    local _Miscellaneous = u159.Main:AddRightGroupbox('Miscellaneous')
    local _Camera = u159.Visual:AddLeftGroupbox('Camera')
    local _ESPSettings = u159.Visual:AddRightGroupbox('ESP Settings')
    local _AimbotSettings = u159.Aimbot:AddLeftGroupbox('Aimbot Settings')

    _PlayerStuff:AddToggle('noclip', {
        Text = 'Noclip',
        Default = false,
        Tooltip = 'go trough walls',
        Callback = function(p165)
            u2.player.NoClip = p165
        end,
    })
    _PlayerStuff:AddToggle('wson', {
        Text = 'Walkspeed Enabled',
        Default = false,
        Tooltip = 'enable changing your walkspeed',
        Callback = function(p166)
            u2.player.speedboost = p166
        end,
    })
    _PlayerStuff:AddSlider('speedbootsval', {
        Text = 'WalkSpeed',
        Default = 16,
        Min = 16,
        Max = 100,
        Rounding = 0,
        Compact = false,
        Callback = function(p167)
            u2.player.speed = p167
        end,
    })
    _PlayerStuff:AddToggle('noaccel', {
        Text = 'No Acceleration',
        Default = false,
        Tooltip = 'instantly get your speed',
        Callback = function(p168)
            u2.player.NoAcceleration = p168
        end,
    })
    _PlayerStuff:AddToggle('fly', {
        Text = 'Fly',
        Default = false,
        Tooltip = 'Fly',
        Callback = function(p169)
            if u2.player.invisfling then
                _Options.fly:SetValue(false)

                return u33:Notify('yeah while invisfling is on i dont recommend doing this')
            end

            u2.player.fly = p169
        end,
    }):AddKeyPicker('flykeybind', {
        Default = 'F',
        NoUI = false,
        Text = 'Fly Keybind',
        Mode = 'Toggle',
        SyncToggleState = true,
        Callback = function(_) end,
    })
    _Miscellaneous:AddToggle('instantpp', {
        Text = 'Instant Proximity Prompt',
        Default = false,
        Tooltip = 'yes',
        Callback = function(p170)
            u2.Misc.instantpp = p170
        end,
    })
    _Miscellaneous:AddToggle('quirky', {
        Text = 'Twerk',
        Default = false,
        Tooltip = 'Twerk',
        Callback = function(p171)
            u2.Premium.Twerk = p171
        end,
    })
    _Miscellaneous:AddNote('[WARNING] depending on situation and game invisfling may not work as expected. dont expect it to be 100% invisible always. some games may handle it differently and show a little wiggle in your character wich sometimes you cant see but others can', true)
    _Miscellaneous:AddNote('invisfling will also enable your noclip', true)
    _Miscellaneous:AddToggle('invisfling', {
        Text = 'InvisFling',
        Default = false,
        Tooltip = 'almost always an invisible fling',
        Callback = function(p172)
            if u2.player.fly then
                _Options.invisfling:SetValue(false)

                return u33:Notify('dont recommend using while fly is on')
            end
            if p172 then
                _Options.noclip:SetValue(true)
            end

            u2.player.invisfling = p172
        end,
    })
    _Miscellaneous:AddButton('adsdfsdfsdf', {
        Text = 'Serverhop',
        Default = false,
        Tooltip = 'change server',
        Func = function()
            if _request then
                local v173 = {}
                local v174 = _request({
                    Url = string.format('https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Desc&limit=100&excludeFullGames=true', game.PlaceId),
                })
                local v175 = game.HttpService:JSONDecode(v174.Body)

                if v175 and v175.data then
                    local v176 = next
                    local _data = v175.data
                    local v178 = nil

                    while true do
                        local v179

                        v178, v179 = v176(_data, v178)

                        if v178 == nil then
                            break
                        end
                        if type(v179) == 'table' and (tonumber(v179.playing) and (tonumber(v179.maxPlayers) and (v179.playing < v179.maxPlayers and v179.id ~= game.JobId))) then
                            table.insert(v173, 1, v179.id)
                        end
                    end
                end
                if #v173 <= 0 then
                    return u33:Notify("Couldn't find a server.")
                end

                game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId, v173[math.random(1, #v173)], u6.LocalPlayer)
            else
                u33:Notify('Your exploit does not support this command (missing request)')
            end
        end,
    })
    _AimbotSettings:AddToggle('aimbot', {
        Text = 'Aimbot Enabled',
        Default = false,
        Tooltip = 'tracks players',
        Callback = function(p180)
            u2.aimbot.ENABLED = p180
        end,
    }):AddKeyPicker('aimbotkeybind', {
        Default = 'MB2',
        SyncToggleState = false,
        NoUI = false,
        Text = 'Aimbot Keybind',
        Mode = 'Hold',
        Callback = function(_) end,
    })
    _AimbotSettings:AddLabel('This Option is to make it less obvios', true)
    _AimbotSettings:AddSlider('aimbotrefresh', {
        Text = 'Aimbot Tracking time',
        Default = 0,
        Min = 0,
        Max = 1,
        Rounding = 2,
        Compact = false,
        Callback = function(p181)
            u2.aimbot.AimbotRefresh = p181
        end,
    })
    _AimbotSettings:AddToggle('teamcheck', {
        Text = 'Team Check',
        Default = true,
        Tooltip = 'only targets player if in the other team',
        Callback = function(p182)
            u2.aimbot.TeamCheck = p182
        end,
    })
    _AimbotSettings:AddToggle('blastradiuscheck', {
        Text = 'FOV Check (The circle)',
        Default = true,
        Tooltip = 'only tracks the player in the fov circle',
        Callback = function(p183)
            u2.aimbot.BlastRadiusCheck = p183
        end,
    })
    _AimbotSettings:AddToggle('showfox', {
        Text = 'Show the FOV circle',
        Default = false,
        Tooltip = 'ye',
        Callback = function(p184)
            u2.aimbot.showfox = p184
        end,
    })
    _AimbotSettings:AddSlider('blastradius', {
        Text = 'The Circle Radius',
        Default = 120,
        Min = 40,
        Max = 260,
        Rounding = 0,
        Compact = false,
        Callback = function(p185)
            u2.aimbot.BlastRadius = p185
        end,
    })
    _AimbotSettings:AddToggle('wallcheck', {
        Text = 'WallCheck',
        Default = true,
        Tooltip = 'checks if players are behind walls',
        Callback = function(p186)
            u2.aimbot.WallCheck = p186
        end,
    })
    _Camera:AddToggle('fullbrihgt', {
        Text = 'Fullbright',
        Default = false,
        Tooltip = 'you can see now',
        Callback = function(p187)
            u2.player.Camera.Fullbright = p187
        end,
    })
    _Camera:AddSlider('brightness', {
        Text = 'Brightness',
        Tooltip = 'Do NOT put the brightness to 10, worst mistake of my life \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
        Default = 2,
        Min = 1,
        Max = 10,
        Rounding = 0,
        Compact = false,
        Callback = function(p188)
            u2.settings.brightness = p188
        end,
    })
    _Camera:AddSlider('fov', {
        Text = 'FOV',
        Default = 90,
        Min = 10,
        Max = 120,
        Rounding = 0,
        Compact = false,
        Callback = function(p189)
            u2.player.Camera.FOV = p189
        end,
    })
    _Camera:AddToggle('thirdp', {
        Text = 'Third person',
        Default = false,
        Tooltip = 'its third person',
        Callback = function(p190)
            u2.player.Camera.ThirdPerson = p190
        end,
    })

    if u36 and not isfile('gottracernotify.null') then
        u33:Notify('Tracers on mobile are disabled due to bugs', 1.5)
        pcall(function()
            writefile('gottracernotify.null', 'true')
        end)
    elseif not u36 then
        _ESPSettings:AddDropdown('tracerspawn', {
            Values = {
                'Bottom',
                'Top',
                'Middle',
            },
            Default = 'Bottom',
            Multi = false,
            Text = 'Tracer Origin',
            Tooltip = 'the place where the tracer comes from',
            Callback = function(p191)
                u2.ESP.Tracerspawn = p191
            end,
        })
        _ESPSettings:AddToggle('tracers', {
            Text = 'Tracers Enabled',
            Default = false,
            Tooltip = 'fun lines',
            Callback = function(p192)
                u2.ESP.Tracers = p192
            end,
        })
    end

    _ESPSettings:AddToggle('playeresp', {
        Text = 'Player ESP enabled',
        Default = false,
        Tooltip = 'Player ESP enabled',
        Callback = function(p193)
            u2.ESP.OtherTeams.e = p193
        end,
    }):AddColorPicker('plrcol', {
        Default = u1.ESP.OtherTeams.col,
        Title = 'Player Color',
        Transparency = 0,
        Callback = function(p194)
            u2.ESP.OtherTeams.col = p194
        end,
    })
    _ESPSettings:AddToggle('plrteam', {
        Text = 'Only other teams',
        Default = true,
        Tooltip = 'only shows if the player is on the other team',
        Callback = function(p195)
            u2.ESP.onlyother = p195
        end,
    })

    if v77('premium') then
        ({}).Premium = v158:AddTab('NullFire+', 'dollar-sign')
    end

    local _Menu = u159.UISettings:AddLeftGroupbox('Menu')

    _Menu:AddButton('Unload', function()
        u33:Unload()
    end)
    _Menu:AddLabel('Menu bind'):AddKeyPicker('MenuKeybind', {
        Default = 'V',
        NoUI = true,
        Text = 'Menu keybind',
    })

    local _Circle = u3().Drawing.new('Circle')

    _Circle.Color = Color3.fromRGB(255, 255, 255)

    local function u202(p198)
        if p198 and p198:IsA('BasePart') then
            local _, v199 = _CurrentCamera:WorldToViewportPoint(p198.Position)

            if not v199 then
                return false
            end

            local v200 = RaycastParams.new()

            v200.FilterDescendantsInstances = {
                u7.Character,
            }
            v200.FilterType = Enum.RaycastFilterType.Blacklist

            local v201 = workspace:Raycast(_CurrentCamera.CFrame.Position, (p198.Position - _CurrentCamera.CFrame.Position).Unit * 500, v200)

            return not u2.aimbot.WallCheck and true or (not v201 and true or v201.Instance:IsDescendantOf(p198.Parent))
        end
    end
    local function u208(p203)
        if p203.Character then
            local v204, v205, v206 = pairs(p203.Character:GetChildren())

            while true do
                local v207

                v206, v207 = v204(v205, v206)

                if v206 == nil then
                    break
                end
                if table.find({
                    'Head',
                    'HumanoidRootPart',
                }, v207.Name) and (v207:IsA('BasePart') and u202(v207)) then
                    return v207
                end
            end

            return nil
        end
    end
    local function u220()
        local _huge = math.huge
        local v210 = u6
        local v211, v212, v213 = pairs(v210:GetPlayers())
        local v214 = nil

        while true do
            local v215

            v213, v215 = v211(v212, v213)

            if v213 == nil then
                break
            end
            if (not u2.aimbot.TeamCheck or v215.Team ~= u7.Team) and (v215 ~= u7 and v215.Character) and v215.Character:FindFirstChildWhichIsA('Humanoid') then
                local v216 = u208(v215)

                if v216 then
                    local v217, v218 = _CurrentCamera:WorldToViewportPoint(v216.Position)

                    if v218 then
                        local _Magnitude = ((u36 and Vector2.new(0, 0) or game.UserInputService:GetMouseLocation()) - Vector2.new(v217.X, v217.Y)).Magnitude

                        if not u2.aimbot.BlastRadiusCheck or _Magnitude <= u2.aimbot.BlastRadius then
                            if _Magnitude < _huge then
                                v214 = v216
                                _huge = _Magnitude
                            end
                        end
                    end
                end
            end
        end

        return v214
    end

    FLYING = false
    QEfly = true
    iyflyspeed = 1

    function sFLY()
        if flyKeyDown or flyKeyUp then
            flyKeyDown:Disconnect()
            flyKeyUp:Disconnect()
        end

        local _HumanoidRootPart = u7.Character:FindFirstChild('HumanoidRootPart')
        local u222 = {
            F = 0,
            B = 0,
            L = 0,
            R = 0,
            Q = 0,
            E = 0,
        }
        local u223 = {
            F = 0,
            B = 0,
            L = 0,
            R = 0,
            Q = 0,
            E = 0,
        }
        local u224 = 0

        local function v227()
            FLYING = true

            local _BodyGyro = Instance.new('BodyGyro')
            local _BodyVelocity = Instance.new('BodyVelocity')

            _BodyGyro.P = 90000
            _BodyGyro.Parent = _HumanoidRootPart
            _BodyVelocity.Parent = _HumanoidRootPart
            _BodyGyro.maxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
            _BodyGyro.cframe = _HumanoidRootPart.CFrame
            _BodyVelocity.velocity = Vector3.new(0, 0, 0)
            _BodyVelocity.maxForce = Vector3.new(9000000000, 9000000000, 9000000000)

            task.spawn(function()
                while true do
                    wait()

                    u7.Character:FindFirstChildOfClass('Humanoid').PlatformStand = true

                    if u222.L + u222.R ~= 0 or (u222.F + u222.B ~= 0 or u222.Q + u222.E ~= 0) then
                        u224 = 50
                    elseif u222.L + u222.R == 0 and (u222.F + u222.B == 0 and (u222.Q + u222.E == 0 and u224 ~= 0)) then
                        u224 = 0
                    end
                    if u222.L + u222.R ~= 0 or (u222.F + u222.B ~= 0 or u222.Q + u222.E ~= 0) then
                        _BodyVelocity.velocity = (_CurrentCamera.CoordinateFrame.lookVector * (u222.F + u222.B) + (_CurrentCamera.CoordinateFrame * CFrame.new(u222.L + u222.R, (u222.F + u222.B + u222.Q + u222.E) * 0.2, 0).Position - _CurrentCamera.CoordinateFrame.p)) * u224
                        u223 = {
                            F = u222.F,
                            B = u222.B,
                            L = u222.L,
                            R = u222.R,
                        }
                    elseif u222.L + u222.R ~= 0 or (u222.F + u222.B ~= 0 or (u222.Q + u222.E ~= 0 or u224 == 0)) then
                        _BodyVelocity.velocity = Vector3.new(0, 0, 0)
                    else
                        _BodyVelocity.velocity = (_CurrentCamera.CoordinateFrame.lookVector * (u223.F + u223.B) + (_CurrentCamera.CoordinateFrame * CFrame.new(u223.L + u223.R, (u223.F + u223.B + u222.Q + u222.E) * 0.2, 0).Position - _CurrentCamera.CoordinateFrame.p)) * u224
                    end

                    _BodyGyro.cframe = _CurrentCamera.CoordinateFrame

                    if not FLYING then
                        u222 = {
                            F = 0,
                            B = 0,
                            L = 0,
                            R = 0,
                            Q = 0,
                            E = 0,
                        }
                        u223 = {
                            F = 0,
                            B = 0,
                            L = 0,
                            R = 0,
                            Q = 0,
                            E = 0,
                        }
                        u224 = 0

                        _BodyGyro:Destroy()
                        _BodyVelocity:Destroy()

                        u7.Character:FindFirstChildOfClass('Humanoid').PlatformStand = false

                        return
                    end
                end
            end)
        end

        flyKeyDown = u7:GetMouse().KeyDown:Connect(function(p228)
            if p228:lower() ~= 'w' then
                if p228:lower() ~= 's' then
                    if p228:lower() ~= 'a' then
                        if p228:lower() ~= 'd' then
                            if QEfly and p228:lower() == 'e' then
                                u222.Q = iyflyspeed * 2
                            elseif QEfly and p228:lower() == 'q' then
                                u222.E = -iyflyspeed * 2
                            end
                        else
                            u222.R = iyflyspeed
                        end
                    else
                        u222.L = -iyflyspeed
                    end
                else
                    u222.B = -iyflyspeed
                end
            else
                u222.F = iyflyspeed
            end

            pcall(function()
                _CurrentCamera.CameraType = Enum.CameraType.Track
            end)
        end)
        flyKeyUp = u7:GetMouse().KeyUp:Connect(function(p229)
            if p229:lower() ~= 'w' then
                if p229:lower() ~= 's' then
                    if p229:lower() ~= 'a' then
                        if p229:lower() ~= 'd' then
                            if p229:lower() ~= 'e' then
                                if p229:lower() == 'q' then
                                    u222.E = 0
                                end
                            else
                                u222.Q = 0
                            end
                        else
                            u222.R = 0
                        end
                    else
                        u222.L = 0
                    end
                else
                    u222.B = 0
                end
            else
                u222.F = 0
            end
        end)

        v227()
    end
    function NOFLY()
        FLYING = false

        if flyKeyDown or flyKeyUp then
            flyKeyDown:Disconnect()
            flyKeyUp:Disconnect()
        end

        u7.Character:FindFirstChildWhichIsA('Humanoid').PlatformStand = false

        pcall(function()
            _CurrentCamera.CameraType = Enum.CameraType.Custom
        end)
    end

    local _Lighting = game.Lighting

    u33.ToggleKeybind = _Options.MenuKeybind

    local u231 = tick()
    local _BodyAngularVelocity = Instance.new('BodyAngularVelocity')

    _BodyAngularVelocity.Name = 'dasfsfbwfuhvbuhwebfuhbvwefbhuhwebfhbweh'
    _BodyAngularVelocity.Parent = u7.Character.HumanoidRootPart
    _BodyAngularVelocity.AngularVelocity = Vector3.new(0, 0, 0)
    _BodyAngularVelocity.MaxTorque = Vector3.new(0, math.huge, 0)
    _BodyAngularVelocity.P = math.huge

    local u245 = _RunService.Stepped:Connect(function()
        if u2.player.invisfling then
            _BodyAngularVelocity.AngularVelocity = Vector3.new(99999, 99999, 99999)
            u7.Character.HumanoidRootPart.CFrame = CFrame.new(u7.Character.HumanoidRootPart.Position) * CFrame.Angles(0, math.rad(90), 0)
        else
            _BodyAngularVelocity.AngularVelocity = Vector3.new(0, 0, 0)
        end

        task.spawn(function()
            _Circle.Position = u36 and Vector2.new(0, 0) or game.UserInputService:GetMouseLocation()
        end)
        task.spawn(function()
            _Circle.Radius = u2.aimbot.BlastRadius
        end)
        task.spawn(function()
            local v233 = _Circle
            local _showfox = u2.aimbot.showfox

            if _showfox then
                _showfox = u2.aimbot.BlastRadiusCheck
            end

            v233.Visible = _showfox
        end)
        task.spawn(function()
            _CurrentCamera.FieldOfView = u2.player.Camera.FOV
        end)
        task.spawn(function()
            if u2.player.fly and not FLYING then
                sFLY()
            elseif not u2.player.fly and FLYING then
                NOFLY()
            end
        end)
        task.spawn(function()
            local v235 = (_Options.aimbotkeybind:GetState() or u36 and _CoreGui.aimbottoggle_NULLFIRESMARTFIND:GetAttribute('enabled')) and (u2.aimbot.ENABLED and (tick() - u231 >= u2.aimbot.AimbotRefresh and u220()))

            if v235 then
                u231 = tick()
                _CurrentCamera.CameraType = Enum.CameraType.Scriptable
                _CurrentCamera.CFrame = CFrame.lookAt(_CurrentCamera.CFrame.Position, v235.Position)
                _CurrentCamera.CameraSubject = _Character:FindFirstChildWhichIsA('Humanoid')
                _CurrentCamera.CameraType = Enum.CameraType.Custom
            end
        end)
        task.spawn(function()
            if u36 then
                _CoreGui.aimbottoggle_NULLFIRESMARTFIND.Enabled = u2.aimbot.ENABLED
            end
        end)
        task.spawn(function()
            if u2.player.Camera.Fullbright then
                _Lighting.Brightness = u2.settings.brightness
                _Lighting.ClockTime = 14
                _Lighting.FogEnd = 100000
                _Lighting.FogStart = 100000
                _Lighting.GlobalShadows = false
                _Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
            else
                _Lighting.Brightness = 0
                _Lighting.ClockTime = 14
                _Lighting.FogEnd = 100000
                _Lighting.GlobalShadows = true
                _Lighting.OutdoorAmbient = Color3.fromRGB(90, 89, 89)
            end
        end)
        task.spawn(function()
            local v236 = _Character
            local v237, v238, v239 = pairs(v236:GetChildren())

            while true do
                local v240

                v239, v240 = v237(v238, v239)

                if v239 == nil then
                    break
                end
                if v240:IsA('BasePart') then
                    v240.CanCollide = not u2.player.NoClip
                end
            end
        end)
        task.spawn(function()
            local v241 = u45
            local v242 = nil
            local v243 = nil

            while true do
                local v244

                v243, v244 = v241(v242, v243)

                if v243 == nil then
                    break
                end
                if type(v244) == 'function' then
                    pcall(v244)
                end
            end
        end)
        task.spawn(function()
            if _Character:FindFirstChildWhichIsA('Humanoid') then
                _Character:FindFirstChildWhichIsA('Humanoid').WalkSpeed = u2.player.speedboost and u2.player.speed or u9
            end
            if _Character:FindFirstChild('HumanoidRootPart') or _Character.PrimaryPart then
                (_Character:FindFirstChild('HumanoidRootPart') or _Character.PrimaryPart).CustomPhysicalProperties = u2.player.NoAcceleration and PhysicalProperties.new(100, 0, 1, 0, 0) or PhysicalProperties.new(false)
            end
        end)
        task.spawn(function()
            if u2.player.Camera.ThirdPerson then
                _CurrentCamera.CameraSubject = _Character:FindFirstChildWhichIsA('Humanoid')
                u7.CameraMinZoomDistance = 10
                u7.CameraMaxZoomDistance = 5000
                u7.CameraMode = 'Classic'
            else
                u7.CameraMinZoomDistance = 0
                u7.CameraMaxZoomDistance = 0
            end
        end)
    end)

    task.spawn(function()
        while shared.amogusbalz do
            if u2.Premium.Twerk then
                u11:Play(0.34, 1, 1)

                u11.TimePosition = 3.8

                task.wait(1.5)
                u11:Play(0.34, 1, -1)

                u11.TimePosition = 5.3

                task.wait(1.6)
            else
                u11:Stop()
                task.wait()
            end
        end
    end)

    local u247 = game.ProximityPromptService.PromptButtonHoldBegan:Connect(function(p246)
        if p246 and u2.Misc.instantpp then
            u102(p246)
        end
    end)

    u33:OnUnload(function()
        shared.amogusbalz = false
        u2 = u1

        task.spawn(function()
            local v248 = u45
            local v249 = nil
            local v250 = nil

            while true do
                local v251

                v250, v251 = v248(v249, v250)

                if v250 == nil then
                    break
                end
                if type(v251) == 'function' then
                    pcall(v251)
                end
            end
        end)
        task.wait(0.5)

        local v252 = u46
        local v253 = nil
        local v254 = nil

        while true do
            local v255

            v254, v255 = v252(v253, v254)

            if v254 == nil then
                break
            end
            if v255 then
                v255:Disconnect()
            end
        end

        local v256 = u45
        local v257 = nil
        local v258 = nil

        repeat
            local v259

            v258, v259 = v256(v257, v258)
        until v258 == nil

        u45 = nil
        u46 = nil

        u245:Disconnect()
        u247:Disconnect()
        u151:Disconnect()
        _Circle:Remove()

        u33.Unloaded = true
    end)

    local u260 = false

    pcall(function()
        u34:SetLibrary(u33)
        u35:SetLibrary(u33)
        u35:IgnoreThemeSettings()
        u34:SetFolder('NullFire')
        u35:SetFolder('NullFire/Universal')
        u35:SetSubFolder('Aimbot')
        u35:BuildConfigSection(u159.UISettings)
        u34:ApplyToTab(u159.UISettings)
        u35:LoadAutoloadConfig()

        u260 = true
    end)

    if u260 then
        u33:Notify('NullFire Loaded', 3)
    else
        u33:Notify('NullFire Loaded with a filesystem error!', 3)
    end

    v144()
end
