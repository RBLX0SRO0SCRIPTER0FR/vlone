
game:GetService('PathfindingService')

local u1 = {
    Soundid = 4590662766,
    Notify = {
        normal = false,
        inchat = false,
        chatmsg = 'has spawned!',
        sound = false,
        soundselected = 'Notify 1',
    },
    Misc = {
        InfJack = false,
        RobloxVoid = false,
        Instantpp = false,
    },
    Player = {
        speedboost = false,
        speed = 3,
        NoAcceleration = false,
        fly = false,
        NoClip = false,
        Camera = {
            FOV = 90,
            NoCamShake = false,
            Freecam = false,
            Fullbright = false,
        },
    },
    Entity = {
        anti = {Heartbeat = false},
    },
    ESP = {
        Tracers = false,
        Tracerspawn = 'Bottom',
        Entity = {
            e = false,
            col = Color3.fromRGB(255, 21, 21),
        },
        Player = {
            e = false,
            col = Color3.fromRGB(255, 255, 255),
        },
        Door = {
            e = false,
            col = Color3.fromRGB(0, 255, 17),
        },
        Closet = {
            e = false,
            col = Color3.fromRGB(126, 236, 221),
        },
        Item = {
            e = false,
            col = Color3.fromRGB(160, 190, 255),
        },
        Gold = {
            e = false,
            col = Color3.fromRGB(255, 255, 0),
        },
    },
}
local u2 = table.clone(u1)
local u3 = getfenv().getgenv or getfenv
local _request = u3().request
local u5 = game:WaitForChild('Players').LocalPlayer or (function()
    return game.Players.ChildAdded:Wait()
end)()
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _RunService = game:GetService('RunService')
local _CurrentCamera = game.Workspace.CurrentCamera
local u9 = loadstring(game:HttpGet('https://raw.githubusercontent.com/coolegang/utility/refs/heads/main/crypt.lua'))()
local u10 = loadstring(game:HttpGet('https://raw.githubusercontent.com/InfernusScripts/Null-Fire/main/Core/Libraries/Network/Main.lua'))()
local u11 = table.find({
    Enum.Platform.IOS,
    Enum.Platform.Android,
}, game:GetService('UserInputService'):GetPlatform())

u10(true)

local function u15(p12, p13)
    local v14 = tostring(p12)

    if p13 == 'sha256' then
        return u9.sha256(v14)
    elseif p13 == 'sha512' then
        return u9.sha512(v14)
    else
        return u9.md5(v14)
    end
end

local u22 = {
    user = function(p16, p17)
        return u15('sdf' .. string.reverse(tostring(p16)) .. 'totally sdf', 'sha256') .. u15(p16 .. p17, 'md5')
    end,
    premium = function(p18, p19)
        return u15('premium' .. string.reverse('totally premium'), 'sha256') .. u15(p19 .. p18, 'md5')
    end,
    femboy = function(_, _)
        return u15('femboy' .. string.reverse('deff femboy'), 'sha512') .. u15('meow :3 femboys', 'sha256')
    end,
    tester = function(p20, p21)
        return u15('testa' .. u15(p21 .. p20, 'md5'), 'md5') .. u15('pluh testg', 'sha512')
    end,
}

local function u27(p23, p24, p25)
    local v26 = tostring(p25)

    return u15(u15(u15(p24 .. p23, 'sha512'), 'sha512'), 'sha256') .. u15(string.reverse(u15(v26 .. p24, 'md5')) .. p24 .. string.reverse(u15(p23 .. p24, 'md5')), 'sha512') .. u15(v26 .. p24, 'sha512')
end

local _ = game.HttpService
local u28 = u3().identifyexecutor and (u3().identifyexecutor() or 'RobloxClientApp') or 'RobloxClientApp'
local v29 = 'https://raw.githubusercontent.com/deividcomsono/Obsidian/main/'
local u30 = loadstring(game:HttpGet(v29 .. 'Library.lua'))()
local u31 = loadstring(game:HttpGet(v29 .. 'addons/ThemeManager.lua'))()
local u32 = loadstring(game:HttpGet(v29 .. 'addons/SaveManager.lua'))()

if shared.amogusbalz then
    u30:Notify('NullFire is already loaded or loading')
else
    if string.find(u28, 'Xeno') or string.find(u28, 'Solara') then
        u30:Notify('Your executor probably isnt supported if it doesnt work use something better')
    end

    shared.amogusbalz = true

    u30:Notify('NullFire is now loading!')

    local _Options = u30.Options
    local _Toggles = u30.Toggles

    local function v37(p35, p36)
        if shared[p35] ~= type(p36) then
            shared[p35] = p36
        end
    end

    local u38 = {}
    local u39 = {}

    if not _request({
        Url = 'https://seikoso.pythonanywhere.com/',
        Method = 'GET',
        Headers = {},
        Body = nil,
    }).Body:match('true') then
        return u30:Notify('api not reachable or an error')
    end

    isApi = true

    local u40 = nil

    pcall(function()
        local _getconnections = u3().getconnections

        if _getconnections and not string.find(u28, 'Velocity') then
            local v42, v43, v44 = _getconnections(u5.Idled)

            while true do
                local v45

                v44, v45 = v42(v43, v44)

                if v44 == nil then
                    break
                end

                v45:Disable()
            end
        else
            u40 = u5.Idled:Connect(function()
                local _VirtualUser = game:GetService('VirtualUser')

                _VirtualUser:Button2Down(Vector2.new(0, 0), _CurrentCamera.CFrame)
                task.wait()
                _VirtualUser:Button2Up(Vector2.new(0, 0), _CurrentCamera.CFrame)
            end)
        end
    end)

    local function u51()
        return u3().gethwid and u3().gethwid() or (u3().getHWID and u3().getHWID() or (function()
            local _readfile = u3().readfile
            local _writefile = u3().writefile

            if _readfile and _writefile then
                local v49, v50 = pcall(_readfile, 'HWID')

                if not v49 then
                    v50 = game.HttpService:GenerateGUID(false)

                    pcall(_writefile, 'HWID', v50, {hidden = true})
                end

                return v50
            end
        end)())
    end

    local u54 = (function()
        local v52 = _request
        local v53 = {
            Url = 'https://seikoso.pythonanywhere.com/api/whitelist/doextracheck',
            Method = 'POST',
            Headers = {
                name = u5.Name,
                hwid = u51(),
                gamelololololololol = tostring(game.PlaceId),
                ehokfd = u15('inkycumyumyum', 'md5'),
                executor = u28,
                ['Content-Type'] = 'application/json',
            },
            Body = '',
        }

        return v52(v53)
    end)()

    local function u65()
        local v55 = u51()

        if u54 == 'no' then
            return 'no'
        end

        local _Body = u54.Body
        local v57 = Random.new(os.time() * 1000 + tick() * 1000000 + os.clock() * 10000):NextInteger(1, 23423234)
        local v58 = _request({
            Url = 'https://seikoso.pythonanywhere.com/api/whitelist/check',
            Method = 'POST',
            Headers = {
                name = u5.Name,
                hwid = v55,
                rng = tostring(v57),
                gamelololololololol = tostring(game.PlaceId),
                ['Content-Type'] = 'application/json',
            },
            Body = '',
        })

        if string.find(v58.Body, 'seikoso.pythonanywhere.com') then
            return v58.Body
        end

        local v59 = u27(v55, _Body, v57)
        local v60, v61, v62 = ipairs({
            'user',
            'premium',
            'tester',
            'femboy',
            'dev',
            'owner',
        })

        while true do
            local v63

            v62, v63 = v60(v61, v62)

            if v62 == nil then
                break
            end

            local v64 = u22[v63](v57, v55)

            if v58.Body == v59 .. v64 then
                return v63
            end
        end

        if table.find({
            'no',
            '404',
            '403',
            '503',
            '400',
        }, v58.Body) then
            return 'no'
        end
    end

    local u66 = u65()

    if string.find(u66, 'seikoso.pythonanywhere') then
        local u67 = {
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

        u67._KeyUI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        u67._KeyUI.Name = 'KeyUI'
        u67._KeyUI.Parent = game:GetService('CoreGui')
        u67._Frame.BackgroundColor3 = Color3.fromRGB(51.000004559755325, 5.000000176951289, 77.00000301003456)
        u67._Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
        u67._Frame.BorderSizePixel = 0
        u67._Frame.Position = UDim2.new(0.271215647, 0, 0.287688434, 0)
        u67._Frame.Size = UDim2.new(0.45694086, 0, 0.423366845, 0)
        u67._Frame.Parent = u67._KeyUI
        u67._UIStroke.Color = Color3.fromRGB(170.0000050663948, 85.0000025331974, 255)
        u67._UIStroke.Parent = u67._Frame
        u67._UICorner.CornerRadius = UDim.new(0.200000003, 0)
        u67._UICorner.Parent = u67._keyinput
        u67._UIStroke1.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        u67._UIStroke1.Color = Color3.fromRGB(170.0000050663948, 85.0000025331974, 255)
        u67._UIStroke1.Parent = u67._keyinput
        u67._TextLabel.Font = Enum.Font.SourceSans
        u67._TextLabel.Text = 'Whitelist System'
        u67._TextLabel.TextColor3 = Color3.fromRGB(168.0000051856041, 17.00000088661909, 255)
        u67._TextLabel.TextScaled = true
        u67._TextLabel.TextSize = 14
        u67._TextLabel.TextWrapped = true
        u67._TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        u67._TextLabel.BackgroundTransparency = 1
        u67._TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
        u67._TextLabel.BorderSizePixel = 0
        u67._TextLabel.Position = UDim2.new(0.229107335, 0, 0.0474777445, 0)
        u67._TextLabel.Size = UDim2.new(0.540379703, 0, 0.219584569, 0)
        u67._TextLabel.Parent = u67._Frame
        u67._UIStroke2.Thickness = 4.800000190734863
        u67._UIStroke2.Parent = u67._TextLabel
        u67._status.Font = Enum.Font.SourceSans
        u67._status.Text = ''
        u67._status.TextColor3 = Color3.fromRGB(168.0000051856041, 17.00000088661909, 255)
        u67._status.TextScaled = true
        u67._status.TextSize = 14
        u67._status.TextWrapped = true
        u67._status.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        u67._status.BackgroundTransparency = 1
        u67._status.BorderColor3 = Color3.fromRGB(0, 0, 0)
        u67._status.BorderSizePixel = 0
        u67._status.Position = UDim2.new(0.258624226, 0, 0.878338277, 0)
        u67._status.Size = UDim2.new(0.481345922, 0, 0.0919881314, 0)
        u67._status.Parent = u67._Frame
        u67.sadasdasd.Thickness = 4.800000190734863
        u67.sadasdasd.Parent = u67._Frame
        u67._getkey.Font = Enum.Font.RobotoMono
        u67._getkey.Text = 'Get Whitelist'
        u67._getkey.TextColor3 = Color3.fromRGB(0, 0, 0)
        u67._getkey.TextScaled = true
        u67._getkey.TextSize = 14
        u67._getkey.TextWrapped = true
        u67._getkey.BackgroundColor3 = Color3.fromRGB(30.00000201165676, 106.00000888109207, 198.00001859664917)
        u67._getkey.BorderColor3 = Color3.fromRGB(0, 0, 0)
        u67._getkey.BorderSizePixel = 0
        u67._getkey.Position = UDim2.new(0.0942345113, 0, 0.621836841, 0)
        u67._getkey.Size = UDim2.new(0.38090843, 0, 0.154510379, 0)
        u67._getkey.Name = 'getkey'
        u67._getkey.Parent = u67._Frame
        u67._UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        u67._UIStroke3.Color = Color3.fromRGB(0, 17.00000088661909, 255)
        u67._UIStroke3.Parent = u67._getkey
        u67._UICorner1.CornerRadius = UDim.new(0.200000003, 0)
        u67._UICorner1.Parent = u67._getkey
        u67._verifykey.Font = Enum.Font.RobotoMono
        u67._verifykey.Text = 'Verify Whitelist'
        u67._verifykey.TextColor3 = Color3.fromRGB(0, 0, 0)
        u67._verifykey.TextScaled = true
        u67._verifykey.TextSize = 14
        u67._verifykey.TextWrapped = true
        u67._verifykey.BackgroundColor3 = Color3.fromRGB(130.0000074505806, 67.00000360608101, 198.00000339746475)
        u67._verifykey.BorderColor3 = Color3.fromRGB(0, 0, 0)
        u67._verifykey.BorderSizePixel = 0
        u67._verifykey.Position = UDim2.new(0.522932231, 0, 0.621836841, 0)
        u67._verifykey.Size = UDim2.new(0.381000012, 0, 0.154510379, 0)
        u67._verifykey.Name = 'verifykey'
        u67._verifykey.Parent = u67._Frame

        local u68 = ''

        u67._getkey.Activated:Connect(function()
            u66 = u65()

            pcall(setclipboard, u66)

            u67._status.Text = 'Copied to clipboard'
        end)
        u67._verifykey.Activated:Connect(function()
            u66 = u65()

            if string.find(u66, 'seikoso.pythonanywhere.com') then
                u68 = u66
                u67._status.Text = 'Whitelist Status: not completed'
            else
                u67._KeyUI:Destroy()
            end
        end)

        repeat
            task.wait()
        until u66 and (u66 ~= '' and not string.find(u66, 'seikoso.pythonanywhere.com'))
    end
    if not table.find({
        'tester',
        'dev',
        'owner',
        'user',
        'premium',
        'femboy',
    }, u66) then
        return u5:Kick('error :(')
    end

    local function u72(p69)
        local v70, v71 = _CurrentCamera:WorldToViewportPoint(p69)

        return Vector2.new(v70.X, v70.Y), v71
    end
    local function u74(p73)
        return p73:gsub('Moving', ''):gsub('OnTheWall', ''):gsub('Obtain', ''):gsub('Electrical', ''):gsub('LiveHint', ''):gsub('Pole', ''):gsub('Setup', ''):gsub('ForGate', '')
    end
    local function u82(p75, p76)
        local v77 = Drawing.new(p75)
        local v78, v79, v80 = pairs(p76)

        while true do
            local v81

            v80, v81 = v78(v79, v80)

            if v80 == nil then
                break
            end

            v77[v80] = v81
        end

        return v77
    end
    local function u83()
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

    v37('drawings', {})
    v37('esps', {})

    function remove_target_esp(p84)
        if u38[p84] then
            u38[p84] = nil
        end
        if shared.drawings[p84] then
            shared.drawings[p84]:Remove()
            pcall(function()
                shared.drawings[p84]:Destroy()
            end)

            shared.drawings[p84] = nil
        end
        if shared.esps[p84] then
            local _folder = shared.esps[p84].folder

            if _folder and _folder.Parent then
                _folder:Destroy()
            end

            shared.esps[p84] = nil
        end
        if u39[p84] then
            u39[p84]:Disconnect()

            u39[p84] = nil
        end
    end

    local function u107(p86, p87, p88)
        if p86 and p86.Parent then
            local v89 = u74(p87 or p86.Name)

            if not shared.esps[p86] then
                local _Folder = Instance.new('Folder')

                _Folder.Parent = p86
                _Folder.Name = 'esp'

                local _Highlight = Instance.new('Highlight')

                _Highlight.Parent = _Folder
                _Highlight.OutlineColor = p88.col
                _Highlight.FillColor = p88.col
                _Highlight.FillTransparency = 0.7
                _Highlight.Adornee = p86
                _Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                _Highlight.OutlineTransparency = 0.3

                local _BillboardGui = Instance.new('BillboardGui')

                _BillboardGui.Parent = _Folder
                _BillboardGui.Size = UDim2.fromOffset(100, 100)
                _BillboardGui.Brightness = 1
                _BillboardGui.AlwaysOnTop = true
                _BillboardGui.MaxDistance = 1000
                _BillboardGui.Adornee = p86

                local _TextLabel = Instance.new('TextLabel')

                _TextLabel.Parent = _BillboardGui
                _TextLabel.Text = v89
                _TextLabel.BackgroundTransparency = 1
                _TextLabel.Size = UDim2.fromScale(1, 0.3)
                _TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
                _TextLabel.Position = UDim2.fromScale(0.5, 0.7)
                _TextLabel.Font = Enum.Font.RobotoCondensed
                _TextLabel.TextScaled = true
                _TextLabel.TextColor3 = p88.col
                Instance.new('UIStroke', _TextLabel).Thickness = 2.6
                shared.esps[p86] = {
                    folder = _Folder,
                    highlight = _Highlight,
                    gui = _BillboardGui,
                    txt = _TextLabel,
                }
            end

            p86 = p86

            local u94

            if p86.ClassName ~= 'Model' then
                u94 = p86
            else
                local _PrimaryPart = p86.PrimaryPart

                u94 = _PrimaryPart or _PrimaryPart:FindFirstChildWhichIsA('Part')
            end
            if not u11 and (not shared.drawings[p86] and (Drawing and Drawing.new)) then
                local _, _ = u72(u94.Position)

                shared.drawings[p86] = u82('Line', {
                    From = u83(),
                    To = u72(u94.Position),
                    Thickness = 0.1,
                    Color = p88.col,
                })
            end
            if not u38[p86] then
                u38[p86] = function()
                    if p86:IsDescendantOf(workspace) then
                        local v96 = shared.esps[p86]
                        local _highlight = v96.highlight
                        local _e = p88.e

                        if _e then
                            _e = shared.amogusbalz
                        end

                        _highlight.Enabled = _e
                        v96.highlight.FillColor = p88.col
                        v96.highlight.OutlineColor = p88.col

                        local _gui = v96.gui
                        local _e2 = p88.e

                        if _e2 then
                            _e2 = shared.amogusbalz
                        end

                        _gui.Enabled = _e2

                        local _txt = v96.txt
                        local _e3 = p88.e

                        if _e3 then
                            _e3 = shared.amogusbalz
                        end

                        _txt.Visible = _e3

                        local v103 = shared.drawings[p86]

                        if v103 and not u11 then
                            local v104, v105 = u72(u94.Position)

                            v103.To = v104

                            local v106 = u2.ESP.Tracers and (v105 and shared.amogusbalz)

                            if v106 then
                                v106 = p88.e
                            end

                            v103.Visible = v106
                            v103.Color = p88.col
                            v103.From = u83()
                        end
                    end
                end
            end
            if not u39[p86] then
                u39[p86] = p86.Destroying:Connect(function()
                    pcall(remove_target_esp, p86)
                end)
            end
        end
    end

    local v108 = u30:CreateWindow({
        Title = 'NullFire | BETA',
        Center = true,
        AutoShow = true,
        Footer = 'version: 0.0.0.0.1.meow | game: Ink Game',
        Icon = 103841351698732,
        NotifySide = 'Left',
        ShowCustomCursor = true,
    })
    local u109 = {
        Main = v108:AddTab('Main'),
        Visuals = v108:AddTab('Visuals'),
        ['UI Settings'] = v108:AddTab('UI Settings'),
    }

    function remove_esp()
        local v110, v111, v112 = pairs(workspace:GetDescendants())

        while true do
            local v113

            v112, v113 = v110(v111, v112)

            if v112 == nil then
                break
            end
            if v113:IsA('Folder') and string.match(string.lower(v113:GetFullName()), 'esp') then
                v113:Destroy()
            end
        end
    end

    local v114, v115, v116 = pairs(game.Players:GetChildren())
    local u117 = {}

    while true do
        local u118

        v116, u118 = v114(v115, v116)

        if v116 == nil then
            break
        end

        u117[u118.Name] = true

        u118.AttributeChanged:Connect(function(_)
            u117[u118.Name] = u118.Character:GetAttribute('Alive')
        end)
        u118.Destroying:Connect(function()
            u117[u118.Name] = false
        end)

        if u118 ~= u5 then
            u107(u118.Character, u118.Name, u2.ESP.Player)
        end
    end

    local _Miscellaneous = u109.Main:AddLeftGroupbox('Miscellaneous')
    local _Movement = u109.Main:AddLeftGroupbox('Movement')
    local _Character = u109.Main:AddRightGroupbox('Character')
    local _Camera = u109.Visuals:AddLeftGroupbox('Camera')
    local _Lighting = u109.Visuals:AddLeftGroupbox('Lighting')
    local _ESPSettings = u109.Visuals:AddRightGroupbox('ESP Settings')

    _Miscellaneous:AddToggle('instantpp', {
        Text = 'Instant Proximity Prompt',
        Default = false,
        Tooltip = 'Instant Proximity Prompt',
        Callback = function(p125)
            u2.Misc.Instantpp = p125
        end,
    })
    _Miscellaneous:AddToggle('alwayswinDalgona', {
        Text = 'Always win Dalgona Minigame',
        Default = false,
        Tooltip = 'Always win Dalgona Minigame',
        Callback = function(p126)
            u2.Entity.anti.Heartbeat = p126
        end,
    })
    _Miscellaneous:AddButton({
        Text = 'Win Red/Green Light',
        Func = function()
            if workspace:FindFirstChild('RedLightGreenLight'):FindFirstChild('sand'):FindFirstChild('crossedover') then
                u5.Character.HumanoidRootPart.Position = workspace.RedLightGreenLight.sand.crossedover.Position + Vector3.new(0, 2, 0)
            end
        end,
        DoubleClick = false,
        Tooltip = 'fr ts so hard i need to insta win it',
    })
    _Miscellaneous:AddLabel('Recommended to use always win dalgona instead of the win dalgona button', true)
    _Miscellaneous:AddButton({
        Text = 'Win Dalgona',
        Func = function()
            if u2.Entity.anti.Heartbeat then
                _ReplicatedStorage.Remotes.DALGONATEMPREMPTE:FireServer()
            else
                task.delay(1, function()
                    _CurrentCamera.CameraType = Enum.CameraType.Custom

                    local v127, v128, v129 = pairs(u5.Character:GetChildren())

                    if v130:IsA('BasePart') and v130.Name ~= 'HumanoidRootPart' then
                        v130.Transparency = 0
                    end

                    local v130

                    v129, v130 = v127(v128, v129)

                    if v129 ~= nil then
                    else
                    end

                    u5.PlayerGui.Hotbar.Backpack.Position = UDim2.new(0, 0, 0, 0)

                    task.wait(0.1)

                    if _CurrentCamera.CameraType == Enum.CameraType.Custom and u5.Character.Head.Transparency == 0 then
                        return
                    end
                end)
                _ReplicatedStorage.Remotes.DALGONATEMPREMPTE:FireServer({Completed = true})
            end
        end,
        DoubleClick = false,
        Tooltip = 'cookie hard :(',
    })
    _Miscellaneous:AddButton({
        Text = 'Win Tug of War',
        Func = function()
            for _ = 1, 600 do
                game:GetService('ReplicatedStorage').Remotes.TemporaryReachedBindable:FireServer({PerfectQTE = true})
            end
        end,
        DoubleClick = false,
        Tooltip = 'yea fr. pb dont spam this. idk if u actually are in tug of war',
    })
    _Miscellaneous:AddButton({
        Text = 'Teleport to safe space',
        Func = function()
            if workspace:FindFirstChild('Map'):FindFirstChild('InvisPart') then
                u5.Character.HumanoidRootPart.Position = workspace.Map.InvisPart.Position + Vector3.new(0, 2, 0)
            end
        end,
        DoubleClick = false,
        Tooltip = 'teleports you to the lobby model :) now u safe',
    })
    _Movement:AddSlider('speedbootsval', {
        Text = 'Speed boost',
        Default = 16,
        Min = 16,
        Max = 100,
        Rounding = 0,
        Compact = false,
        Callback = function(p131)
            u2.Player.speed = p131
        end,
    })
    _Movement:AddToggle('speedbenabled', {
        Text = 'Speed Boost Enabled',
        Default = false,
        Tooltip = 'Speed Boost Enabled',
        Callback = function(p132)
            u2.Player.speedboost = p132
        end,
    })
    _Movement:AddToggle('noaccel', {
        Text = 'No Acceleration',
        Default = false,
        Tooltip = 'No Acceleration',
        Callback = function(p133)
            u2.Player.NoAcceleration = p133
        end,
    })
    _Movement:AddToggle('fly', {
        Text = 'Fly',
        Default = false,
        Tooltip = 'Fly',
        Callback = function(p134)
            u2.Player.fly = p134
        end,
    }):AddKeyPicker('flykeybind', {
        Default = 'F',
        NoUI = false,
        Text = 'Fly Keybind',
        Mode = 'Toggle',
        Callback = function(p135)
            _Toggles.fly:SetValue(p135)
        end,
    })
    _Character:AddToggle('noclip', {
        Text = 'NoClip',
        Default = false,
        Tooltip = 'NoClip',
        Callback = function(p136)
            u2.Player.NoClip = p136
        end,
    })
    _Character:AddButton({
        Text = 'Reset Char',
        Func = function()
            u5.Character.Humanoid.Health = 0
        end,
        DoubleClick = false,
        Tooltip = 'Reset Char',
    })
    _Camera:AddSlider('fov', {
        Text = 'FOV',
        Default = 90,
        Min = 10,
        Max = 120,
        Rounding = 0,
        Compact = false,
        Callback = function(p137)
            u2.Player.Camera.FOV = p137
        end,
    })
    _Camera:AddToggle('nocamshake', {
        Text = 'No camera shaking',
        Default = false,
        Tooltip = 'No camera shaking',
        Callback = function(p138)
            u2.Player.Camera.NoCamShake = p138
        end,
    })
    _Camera:AddToggle('freecam', {
        Text = 'Freecam',
        Default = false,
        Tooltip = 'Freecam',
        Callback = function(p139)
            u2.Player.Camera.Freecam = p139
        end,
    }):AddKeyPicker('Freecamkey', {
        Default = 'U',
        NoUI = false,
        Text = 'Freecam!',
        Mode = 'Toggle',
        Callback = function(p140)
            _Toggles.freecam:SetValue(p140)
        end,
    })
    _Lighting:AddToggle('fullbright', {
        Text = 'Fullbright',
        Default = false,
        Tooltip = 'Fullbright',
        Callback = function(p141)
            u2.Player.Camera.Fullbright = p141
        end,
    })

    if u11 and not isfile('gottracernotify.null') then
        u30:Notify('Tracers on mobile are disabled due to bugs', 1.5)
        pcall(function()
            writefile('gottracernotify.null', 'true')
        end)
    elseif not u11 then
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
            Callback = function(p142)
                u2.ESP.Tracerspawn = p142
            end,
        })
        _ESPSettings:AddToggle('tracers', {
            Text = 'Tracers Enabled',
            Default = false,
            Tooltip = 'fun lines',
            Callback = function(p143)
                u2.ESP.Tracers = p143
            end,
        })
    end

    _ESPSettings:AddToggle('playeresp', {
        Text = 'Player ESP enabled',
        Default = false,
        Tooltip = 'Player ESP enabled',
        Callback = function(p144)
            u2.ESP.Player.e = p144
        end,
    }):AddColorPicker('plrcol', {
        Default = u1.ESP.Player.col,
        Title = 'Player Color',
        Transparency = 0,
        Callback = function(p145)
            u2.ESP.Player.col = p145
        end,
    })
    _ESPSettings:AddToggle('dooresp', {
        Text = 'Real Glass ESP enabled',
        Default = false,
        Tooltip = 'Glass ESP enabled',
        Callback = function(p146)
            u2.ESP.Door.e = p146
        end,
    }):AddColorPicker('doorcol', {
        Default = u1.ESP.Door.col,
        Title = 'Glass Color',
        Transparency = 0,
        Callback = function(p147)
            u2.ESP.Door.col = p147
        end,
    })
    _ESPSettings:AddToggle('itemesp', {
        Text = 'Item ESP enabled',
        Default = false,
        Tooltip = 'Item ESP enabled',
        Callback = function(p148)
            u2.ESP.Item.e = p148
        end,
    }):AddColorPicker('itemcol', {
        Default = u1.ESP.Item.col,
        Title = 'Item Color',
        Transparency = 0,
        Callback = function(p149)
            u2.ESP.Item.col = p149
        end,
    })
    u5.CharacterAdded:Connect(function() end)

    local u150 = nil

    pcall(function()
        if hookmetamethod then
            u150 = hookmetamethod(game, '__namecall', newcclosure(function(p151, ...)
                local v152 = getnamecallmethod()

                if tostring(p151.Name) ~= 'DALGONATEMPREMPTE' or (v152 ~= 'FireServer' or not (u2.Entity.anti.Heartbeat and shared.amogusbalz)) then
                    return u150(p151, ...)
                end

                print('doing the fun')
                task.delay(1, function()
                    _CurrentCamera.CameraType = Enum.CameraType.Custom

                    local v153, v154, v155 = pairs(u5.Character:GetChildren())

                    if v156:IsA('BasePart') and v156.Name ~= 'HumanoidRootPart' then
                        v156.Transparency = 0
                    end

                    local v156

                    v155, v156 = v153(v154, v155)

                    if v155 ~= nil then
                    else
                    end

                    u5.PlayerGui.Hotbar.Backpack.Position = UDim2.new(0, 0, 0, 0)

                    task.wait(0.1)

                    if _CurrentCamera.CameraType == Enum.CameraType.Custom and u5.Character.Head.Transparency == 0 then
                        return
                    end
                end)

                return u150(p151, {Completed = true})
            end))
        end
    end)

    FLYING = false
    QEfly = true
    iyflyspeed = 1

    function sFLY()
        if flyKeyDown or flyKeyUp then
            flyKeyDown:Disconnect()
            flyKeyUp:Disconnect()
        end

        local _HumanoidRootPart = u5.Character:FindFirstChild('HumanoidRootPart')
        local u158 = {
            F = 0,
            B = 0,
            L = 0,
            R = 0,
            Q = 0,
            E = 0,
        }
        local u159 = {
            F = 0,
            B = 0,
            L = 0,
            R = 0,
            Q = 0,
            E = 0,
        }
        local u160 = 0

        local function v163()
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

                    u5.Character:FindFirstChildOfClass('Humanoid').PlatformStand = true

                    if u158.L + u158.R ~= 0 or (u158.F + u158.B ~= 0 or u158.Q + u158.E ~= 0) then
                        u160 = 50
                    elseif u158.L + u158.R == 0 and (u158.F + u158.B == 0 and (u158.Q + u158.E == 0 and u160 ~= 0)) then
                        u160 = 0
                    end
                    if u158.L + u158.R ~= 0 or (u158.F + u158.B ~= 0 or u158.Q + u158.E ~= 0) then
                        _BodyVelocity.velocity = (_CurrentCamera.CoordinateFrame.lookVector * (u158.F + u158.B) + (_CurrentCamera.CoordinateFrame * CFrame.new(u158.L + u158.R, (u158.F + u158.B + u158.Q + u158.E) * 0.2, 0).Position - _CurrentCamera.CoordinateFrame.p)) * u160
                        u159 = {
                            F = u158.F,
                            B = u158.B,
                            L = u158.L,
                            R = u158.R,
                        }
                    elseif u158.L + u158.R ~= 0 or (u158.F + u158.B ~= 0 or (u158.Q + u158.E ~= 0 or u160 == 0)) then
                        _BodyVelocity.velocity = Vector3.new(0, 0, 0)
                    else
                        _BodyVelocity.velocity = (_CurrentCamera.CoordinateFrame.lookVector * (u159.F + u159.B) + (_CurrentCamera.CoordinateFrame * CFrame.new(u159.L + u159.R, (u159.F + u159.B + u158.Q + u158.E) * 0.2, 0).Position - _CurrentCamera.CoordinateFrame.p)) * u160
                    end

                    _BodyGyro.cframe = _CurrentCamera.CoordinateFrame

                    if not FLYING then
                        u158 = {
                            F = 0,
                            B = 0,
                            L = 0,
                            R = 0,
                            Q = 0,
                            E = 0,
                        }
                        u159 = {
                            F = 0,
                            B = 0,
                            L = 0,
                            R = 0,
                            Q = 0,
                            E = 0,
                        }
                        u160 = 0

                        _BodyGyro:Destroy()
                        _BodyVelocity:Destroy()

                        u5.Character:FindFirstChildOfClass('Humanoid').PlatformStand = false

                        return
                    end
                end
            end)
        end

        flyKeyDown = u5:GetMouse().KeyDown:Connect(function(p164)
            if p164:lower() ~= 'w' then
                if p164:lower() ~= 's' then
                    if p164:lower() ~= 'a' then
                        if p164:lower() ~= 'd' then
                            if QEfly and p164:lower() == 'e' then
                                u158.Q = iyflyspeed * 2
                            elseif QEfly and p164:lower() == 'q' then
                                u158.E = -iyflyspeed * 2
                            end
                        else
                            u158.R = iyflyspeed
                        end
                    else
                        u158.L = -iyflyspeed
                    end
                else
                    u158.B = -iyflyspeed
                end
            else
                u158.F = iyflyspeed
            end

            pcall(function()
                _CurrentCamera.CameraType = Enum.CameraType.Track
            end)
        end)
        flyKeyUp = u5:GetMouse().KeyUp:Connect(function(p165)
            if p165:lower() ~= 'w' then
                if p165:lower() ~= 's' then
                    if p165:lower() ~= 'a' then
                        if p165:lower() ~= 'd' then
                            if p165:lower() ~= 'e' then
                                if p165:lower() == 'q' then
                                    u158.E = 0
                                end
                            else
                                u158.Q = 0
                            end
                        else
                            u158.R = 0
                        end
                    else
                        u158.L = 0
                    end
                else
                    u158.B = 0
                end
            else
                u158.F = 0
            end
        end)

        v163()
    end
    function NOFLY()
        FLYING = false

        if flyKeyDown or flyKeyUp then
            flyKeyDown:Disconnect()
            flyKeyUp:Disconnect()
        end

        u5.Character.Humanoid.PlatformStand = false

        pcall(function()
            _CurrentCamera.CameraType = Enum.CameraType.Custom
        end)
    end

    local _UserInputService = game.UserInputService
    local _ContextActionService = game.ContextActionService

    function Zero(p168)
        local v169, v170, v171 = pairs(p168)

        while true do
            local v172

            v171, v172 = v169(v170, v171)

            if v171 == nil then
                break
            end

            p168[v171] = v172 * 0
        end
    end

    local _Value = Enum.ContextActionPriority.High.Value

    Input = {}
    keyboard = {
        W = 0,
        A = 0,
        S = 0,
        D = 0,
        E = 0,
        Q = 0,
        Up = 0,
        Down = 0,
        LeftShift = 0,
    }
    mouse = {
        Delta = Vector2.new(),
    }
    NAV_KEYBOARD_SPEED = Vector3.new(1, 1, 1)
    PAN_MOUSE_SPEED = Vector2.new(1, 1) * (math.pi / 64)
    NAV_ADJ_SPEED = 0.75
    NAV_SHIFT_MUL = 0.25
    navSpeed = 1

    function Input.Vel(p174)
        navSpeed = math.clamp(navSpeed + p174 * (keyboard.Up - keyboard.Down) * NAV_ADJ_SPEED, 0.01, 4)

        local v175 = Vector3.new(keyboard.D - keyboard.A, keyboard.E - keyboard.Q, keyboard.S - keyboard.W) * NAV_KEYBOARD_SPEED
        local v176 = _UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)

        return v175 * (navSpeed * (v176 and NAV_SHIFT_MUL or 1))
    end
    function Input.Pan(_)
        local v177 = mouse.Delta * PAN_MOUSE_SPEED

        mouse.Delta = Vector2.new()

        return v177
    end
    function Keypress(_, p178, p179)
        keyboard[p179.KeyCode.Name] = p178 == Enum.UserInputState.Begin and 1 or 0

        return Enum.ContextActionResult.Sink
    end
    function MousePan(_, _, p180)
        local _Delta = p180.Delta

        mouse.Delta = Vector2.new(-_Delta.y, -_Delta.x)

        return Enum.ContextActionResult.Sink
    end
    function Zero(p182)
        local v183, v184, v185 = pairs(p182)

        while true do
            local v186

            v185, v186 = v183(v184, v185)

            if v185 == nil then
                break
            end

            p182[v185] = v186 * 0
        end
    end
    function Input.StartCapture()
        _ContextActionService:BindActionAtPriority('FreecamKeyboard', Keypress, false, _Value, Enum.KeyCode.W, Enum.KeyCode.A, Enum.KeyCode.S, Enum.KeyCode.D, Enum.KeyCode.E, Enum.KeyCode.Q, Enum.KeyCode.Up, Enum.KeyCode.Down)
        _ContextActionService:BindActionAtPriority('FreecamMousePan', MousePan, false, _Value, Enum.UserInputType.MouseMovement)
    end
    function Input.StopCapture()
        navSpeed = 1

        Zero(keyboard)
        Zero(mouse)
        _ContextActionService:UnbindAction('FreecamKeyboard')
        _ContextActionService:UnbindAction('FreecamMousePan')
    end

    local u187 = {}

    mouseBehavior = ''
    mouseIconEnabled = ''
    cameraType = ''
    cameraFocus = ''
    cameraCFrame = ''
    cameraFieldOfView = ''

    function u187.Push()
        cameraFieldOfView = _CurrentCamera.FieldOfView
        _CurrentCamera.FieldOfView = u2.Player.Camera.FOV
        cameraType = _CurrentCamera.CameraType
        _CurrentCamera.CameraType = Enum.CameraType.Custom
        cameraCFrame = _CurrentCamera.CFrame
        cameraFocus = _CurrentCamera.Focus
        mouseIconEnabled = _UserInputService.MouseIconEnabled
        _UserInputService.MouseIconEnabled = true
        mouseBehavior = _UserInputService.MouseBehavior
        _UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    end
    function u187.Pop()
        _CurrentCamera.FieldOfView = u2.Player.Camera.FOV
        _CurrentCamera.CameraType = cameraType
        cameraType = nil
        _CurrentCamera.CFrame = cameraCFrame
        cameraCFrame = nil
        _CurrentCamera.Focus = cameraFocus
        cameraFocus = nil
        _UserInputService.MouseIconEnabled = mouseIconEnabled
        mouseIconEnabled = nil
        _UserInputService.MouseBehavior = mouseBehavior
        mouseBehavior = nil
    end

    Spring = {}
    Spring.__index = Spring

    function Spring.new(p188, p189)
        local v190 = setmetatable({}, Spring)

        v190.f = p188
        v190.p = p189
        v190.v = p189 * 0

        return v190
    end
    function Spring.Update(p191, p192, p193)
        local v194 = p191.f * 2 * math.pi
        local _p = p191.p
        local _v = p191.v
        local v197 = p193 - _p
        local v198 = math.exp(-v194 * p192)
        local v199 = p193 + (_v * p192 - v197 * (v194 * p192 + 1)) * v198
        local v200 = (v194 * p192 * (v197 * v194 - _v) + _v) * v198

        p191.p = v199
        p191.v = v200

        return v199
    end
    function Spring.Reset(p201, p202)
        p201.p = p202
        p201.v = p202 * 0
    end

    local u203 = Vector3.new()
    local u204 = Vector2.new()
    local u205 = Spring.new(5, Vector3.new())
    local u206 = Spring.new(5, Vector2.new())
    local _FOV = u2.Player.Camera.FOV

    function GetFocusDistance(p208)
        local _ViewportSize = _CurrentCamera.ViewportSize
        local v210 = 2 * math.tan(_FOV / 2)
        local v211 = _ViewportSize.x / _ViewportSize.y * v210
        local _rightVector = p208.rightVector
        local _upVector = p208.upVector
        local _lookVector = p208.lookVector
        local v215 = Vector3.new()
        local v216 = 0.1
        local v217 = 512

        for v218 = 0, 1, 0.5 do
            local _ = v218

            for v219 = 0, 1, 0.5 do
                local v220 = (v218 - 0.5) * v211
                local v221 = (v219 - 0.5) * v210
                local v222 = _rightVector * v220 - _upVector * v221 + _lookVector
                local v223 = p208.p + v222 * v216
                local _, v224 = workspace:FindPartOnRay(Ray.new(v223, v222.unit * v217))
                local _magnitude = (v224 - v223).magnitude

                if _magnitude < v217 then
                    v215 = v222.unit
                    v217 = _magnitude
                end
            end
        end

        return _lookVector:Dot(v215) * v217
    end

    local function u231(p226)
        local v227 = u205:Update(p226, Input.Vel(p226))
        local v228 = u206:Update(p226, Input.Pan(p226))
        local v229 = math.sqrt(math.tan(math.rad(35)) / math.tan(math.rad(_FOV / 2)))

        u204 = u204 + v228 * Vector2.new(0.75, 1) * 8 * (p226 / v229)
        u204 = Vector2.new(math.clamp(u204.x, -math.rad(90), math.rad(90)), u204.y % (2 * math.pi))

        local v230 = CFrame.new(u203) * CFrame.fromOrientation(u204.x, u204.y, 0) * CFrame.new(v227 * Vector3.new(1, 1, 1) * 64 * p226)

        u203 = v230.p
        _CurrentCamera.CFrame = v230
        _CurrentCamera.Focus = v230 * CFrame.new(0, 0, -GetFocusDistance(v230))
        _CurrentCamera.FieldOfView = _FOV
    end

    function StartFreecam(p232)
        if fcRunning then
            StopFreecam()
        end

        local v233 = p232 or _CurrentCamera.CFrame

        u204 = Vector2.new()
        u203 = v233.p
        _FOV = _CurrentCamera.FieldOfView

        u205:Reset(Vector3.new())
        u206:Reset(Vector2.new())
        u187.Push()
        _RunService:BindToRenderStep('Freecam', Enum.RenderPriority.Camera.Value, u231)
        Input.StartCapture()

        fcRunning = true
    end
    function StopFreecam()
        if fcRunning then
            Input.StopCapture()
            _RunService:UnbindFromRenderStep('Freecam')
            u187.Pop()

            workspace.Camera.FieldOfView = u2.Player.Camera.FOV
            fcRunning = false
        end
    end

    local _Lighting2 = game:GetService('Lighting')
    local u235 = nil

    local function u242(p236)
        if u235 then
            u235:Disconnect()
        end

        u235 = p236.DescendantAdded:Connect(function(p237)
            if p237.Name == 'glasspart' then
                task.delay(2, function()
                    if not p237:GetAttribute('exploitingisevil') then
                        u107(p237.Parent, 'Real Glass', u2.ESP.Door)
                    end
                end)
            end
        end)

        local v238, v239, v240 = ipairs(p236:GetDescendants())

        while true do
            local u241

            v240, u241 = v238(v239, v240)

            if v240 == nil then
                break
            end
            if u241.Name ~= 'glasspart' then
                return
            end

            task.delay(2, function()
                if not u241:GetAttribute('exploitingisevil') then
                    u107(u241.Parent, 'Real Glass', u2.ESP.Door)
                end
            end)
        end
    end

    u235 = game.Workspace.ChildAdded:Connect(function(p243)
        if p243.Name == 'GlassBridge' then
            u242(p243)
        end
    end)

    local v244, v245, v246 = pairs(game.Workspace:GetChildren())
    local u247 = u235
    local v248 = u242

    while true do
        local v249, v250 = v244(v245, v246)

        if v249 == nil then
            break
        end

        v246 = v249

        if v250.Name == 'GlassBridge' then
            v248(v250)
        end
    end

    local u259 = game:GetService('RunService').Stepped:Connect(function(_, _)
        u5 = game.Players.LocalPlayer
        game.Workspace.CurrentCamera.FieldOfView = u2.Player.Camera.FOV

        task.spawn(function()
            local v251 = u38
            local v252 = nil
            local v253 = nil

            while true do
                local v254

                v253, v254 = v251(v252, v253)

                if v253 == nil then
                    break
                end
                if type(v254) == 'function' then
                    pcall(v254)
                end
            end
        end)
        task.spawn(function()
            u5.Character.Humanoid.WalkSpeed = u2.Player.speed
        end)
        task.spawn(function()
            if u5.Character:FindFirstChild('HumanoidRootPart') then
                if u2.Player.NoAcceleration then
                    u5.Character:FindFirstChild('HumanoidRootPart').CustomPhysicalProperties = PhysicalProperties.new(100, 0, 1, 0, 0)
                else
                    u5.Character:FindFirstChild('HumanoidRootPart').CustomPhysicalProperties = PhysicalProperties.new(false)
                end
            end
        end)
        task.spawn(function()
            local v255, v256, v257 = pairs(u5.Character:GetChildren())

            while true do
                local v258

                v257, v258 = v255(v256, v257)

                if v257 == nil then
                    break
                end
                if v258 and v258:IsA('BasePart') then
                    v258.CanCollide = not u2.Player.NoClip
                end
            end
        end)
        task.spawn(function()
            if u2.Player.fly and not FLYING then
                sFLY()
            elseif not u2.Player.fly and FLYING then
                NOFLY()
            end
        end)
        task.spawn(function()
            if u2.Player.Camera.Freecam and not fcRunning then
                StartFreecam(_CurrentCamera.CFrame)
            elseif not u2.Player.Camera.Freecam and fcRunning then
                StopFreecam()
            end
        end)
        task.spawn(function()
            if u2.Player.Camera.Fullbright then
                _Lighting2.Brightness = 2
                _Lighting2.ClockTime = 14
                _Lighting2.FogEnd = 100000
                _Lighting2.FogStart = 100000
                _Lighting2.GlobalShadows = false
                _Lighting2.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
            else
                _Lighting2.Brightness = 1
                _Lighting2.ClockTime = 14
                _Lighting2.FogEnd = 250
                _Lighting2.GlobalShadows = true
                _Lighting2.OutdoorAmbient = Color3.fromRGB(90, 89, 89)
            end
        end)
    end)
    local u261 = game.ProximityPromptService.PromptButtonHoldBegan:Connect(function(p260)
        if p260 and u2.Misc.Instantpp then
            u10.Other:ProximityPrompt(p260, false)
        end
    end)

    u30:OnUnload(function()
        shared.amogusbalz = false
        u2 = u1

        task.spawn(function()
            local v262 = u38
            local v263 = nil
            local v264 = nil

            while true do
                local v265

                v264, v265 = v262(v263, v264)

                if v264 == nil then
                    break
                end
                if type(v265) == 'function' then
                    pcall(v265)
                end
            end
        end)
        task.wait(1)
        task.spawn(function()
            local v266 = u38
            local v267 = nil
            local v268 = nil

            while true do
                local v269

                v268, v269 = v266(v267, v268)

                if v268 == nil then
                    break
                end
                if type(v269) == 'function' then
                    pcall(v269)
                end
            end
        end)
        u259:Disconnect()
        u261:Disconnect()
        u247:Disconnect()

        local v270 = u38
        local v271 = nil
        local v272 = nil

        repeat
            local v273

            v272, v273 = v270(v271, v272)
        until v272 == nil

        local v274 = u39
        local v275 = nil
        local v276 = nil

        while true do
            local v277

            v276, v277 = v274(v275, v276)

            if v276 == nil then
                break
            end
            if v277 then
                v277:Disconnect()
            end
        end

        u38 = nil
        u39 = nil
        u30.Unloaded = true
    end)

    local _Menu = u109['UI Settings']:AddLeftGroupbox('Menu')

    _Menu:AddButton('Unload', function()
        u30:Unload()
    end)
    _Menu:AddLabel('Menu bind'):AddKeyPicker('MenuKeybind', {
        Default = 'V',
        NoUI = true,
        Text = 'Menu keybind',
    })

    u30.ToggleKeybind = _Options.MenuKeybind

    local u279 = false

    pcall(function()
        u31:SetLibrary(u30)
        u32:SetLibrary(u30)
        u32:IgnoreThemeSettings()
        u31:SetFolder('NullFire')
        u32:SetFolder('NullFire/inky')
        u32:SetSubFolder('GAME')
        u32:BuildConfigSection(u109['UI Settings'])
        u31:ApplyToTab(u109['UI Settings'])
        u32:LoadAutoloadConfig()

        u279 = true
    end)

    if u279 then
        u30:Notify('NullFire Loaded', 3)
    else
        u30:Notify('NullFire Loaded with a filesystem error!', 3)
    end
end
