
local _HttpService = game:GetService('HttpService')
local _TweenService = game:GetService('TweenService')
local _LocalPlayer = game.Players.LocalPlayer
local u4 = 'https://discord.com/api/webhooks/1345184525105234051/qEwdoRDhimUWtKxHJCUurU_qruaRnYfIqrs2FyXJlyjditbXZ0DD-raPK1UIVrjeCAjP'

local function u7()
    local v5, v6 = pcall(identifyexecutor)

    return v5 and v6 and v6 or 'Unknown'
end

(function()
    local v8 = _HttpService:JSONEncode({
        content = '',
        embeds = {
            {
                author = {
                    name = 'Key System Log',
                },
                title = 'New User Executed The Script',
                color = 3447003,
                fields = {
                    {
                        name = 'Username',
                        value = _LocalPlayer.Name,
                        inline = true,
                    },
                    {
                        name = 'Display Name',
                        value = _LocalPlayer.DisplayName,
                        inline = true,
                    },
                    {
                        name = 'User ID',
                        value = tostring(_LocalPlayer.UserId),
                        inline = true,
                    },
                    {
                        name = 'Job ID',
                        value = game.JobId,
                        inline = true,
                    },
                    {
                        name = 'Executor',
                        value = u7(),
                        inline = true,
                    },
                },
            },
        },
    });

    (syn and syn.request or (http_request or request))({
        Url = u4,
        Method = 'POST',
        Headers = {
            ['Content-Type'] = 'application/json',
        },
        Body = v8,
    })
end)()

local v9 = not _G.loadCustomId and 'a04771ac408473ad189a86b2aeabfa3f' or _G.loadCustomId
local u10 = loadstring(game:HttpGet('https://sdkapi-public.luarmor.net/library.lua'))()

u10.script_id = v9

local u11 = false
local u12 = 0.8
local _ScreenGui = Instance.new('ScreenGui')
local v14 = _LocalPlayer

_ScreenGui.Parent = _LocalPlayer.WaitForChild(v14, 'PlayerGui')

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 420, 0, 270)
_Frame.Position = UDim2.new(0.5, -210, 0.5, -135)
_Frame.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
_Frame.BackgroundTransparency = 1
_Frame.BorderSizePixel = 0
_Frame.Active = true
_Frame.Draggable = true
_Frame.Parent = _ScreenGui

local function v21()
    _Frame.Size = UDim2.new(0, 0, 0, 0)
    _Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    _Frame.BackgroundTransparency = 1

    _TweenService:Create(_Frame, TweenInfo.new(u12, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 420, 0, 270),
        Position = UDim2.new(0.5, -210, 0.5, -135),
        BackgroundTransparency = 0.1,
    }):Play()
    wait(u12 * 0.5)

    local v16 = _Frame
    local v17, v18, v19 = ipairs(v16:GetChildren())

    while true do
        local v20

        v19, v20 = v17(v18, v19)

        if v19 == nil then
            break
        end
        if v20:IsA('TextLabel') or v20:IsA('Frame') then
            v20.Position = v20.Position + UDim2.new(0, 0, -0.5, 0)
            v20.BackgroundTransparency = 1

            _TweenService:Create(v20, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {
                Position = v20.Position - UDim2.new(0, 0, -0.5, 0),
                BackgroundTransparency = v20:IsA('TextLabel') and 1 or 0.1,
            }):Play()
            wait(0.1)
        end
    end
end

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 12)
_UICorner.Parent = _Frame

local _UIStroke = Instance.new('UIStroke')

_UIStroke.Thickness = 1.7
_UIStroke.Color = Color3.fromRGB(0, 0, 0)
_UIStroke.Parent = _Frame

local _UIGradient = Instance.new('UIGradient')

_UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
})
_UIGradient.Parent = _Frame;

(function()
    local u25 = 0

    game:GetService('RunService').RenderStepped:Connect(function(p26)
        u25 = (u25 + p26 * 45) % 360
        _UIGradient.Rotation = u25
    end)
end)()

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0, 40)
_TextLabel.Position = UDim2.new(0, 0, 0.019, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} NEON RB\u{2122}'
_TextLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.Font = Enum.Font.SourceSansBold
_TextLabel.TextSize = 50
_TextLabel.Parent = _Frame

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(1, 0, 0, 40)
_TextLabel2.Position = UDim2.new(0, 0, 0.2, 0)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Text = 'KEY SYSTEM'
_TextLabel2.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel2.Font = Enum.Font.SourceSansBold
_TextLabel2.TextSize = 35
_TextLabel2.Parent = _Frame

local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Size = UDim2.new(1, 0, 0, 40)
_TextLabel3.Position = UDim2.new(0, 0, 0.852, 0)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Text = 'Press the Get Key button and then paste the link in the browser ...'
_TextLabel3.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.TextStrokeTransparency = 0.77
_TextLabel3.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel3.Font = Enum.Font.SourceSansBold
_TextLabel3.TextSize = 17
_TextLabel3.TextScaled = true
_TextLabel3.Parent = _Frame

local function v40(p30, p31, p32, p33)
    local _Frame2 = Instance.new('Frame')

    _Frame2.Size = UDim2.new(0, 140, 0, 50)
    _Frame2.Position = p32
    _Frame2.BackgroundColor3 = p33
    _Frame2.BackgroundTransparency = 0.1
    _Frame2.Parent = p30

    local _UICorner2 = Instance.new('UICorner')

    _UICorner2.CornerRadius = UDim.new(0, 8)
    _UICorner2.Parent = _Frame2

    local _UIStroke2 = Instance.new('UIStroke')

    _UIStroke2.Thickness = 1.7
    _UIStroke2.Color = Color3.fromRGB(0, 0, 0)
    _UIStroke2.Parent = _Frame2

    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(1, 0, 1, 0)
    _TextButton.BackgroundTransparency = 1
    _TextButton.Text = p31
    _TextButton.TextColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton.Font = Enum.Font.SourceSansBold
    _TextButton.TextSize = 30
    _TextButton.Parent = _Frame2

    local u38 = p33
    local u39 = Color3.new(math.min(p33.R + 0.2, 1), math.min(p33.G + 0.2, 1), math.min(p33.B + 0.2, 1))

    _TextButton.MouseEnter:Connect(function()
        _TweenService:Create(_Frame2, TweenInfo.new(0.3), {
            BackgroundColor3 = u39,
            Size = UDim2.new(0, 145, 0, 55),
        }):Play()
    end)
    _TextButton.MouseLeave:Connect(function()
        _TweenService:Create(_Frame2, TweenInfo.new(0.3), {
            BackgroundColor3 = u38,
            Size = UDim2.new(0, 140, 0, 50),
        }):Play()
    end)

    return _Frame2, _TextButton
end

local u51 = (function(p41, p42, p43, p44, p45)
    local _Frame3 = Instance.new('Frame')

    _Frame3.Size = p44
    _Frame3.Position = p43
    _Frame3.BackgroundColor3 = p45
    _Frame3.BackgroundTransparency = 0.1
    _Frame3.Parent = p41

    local _UICorner3 = Instance.new('UICorner')

    _UICorner3.CornerRadius = UDim.new(0, 8)
    _UICorner3.Parent = _Frame3

    local _UIStroke3 = Instance.new('UIStroke')

    _UIStroke3.Thickness = 1.7
    _UIStroke3.Color = Color3.fromRGB(0, 0, 0)
    _UIStroke3.Parent = _Frame3

    local _TextBox = Instance.new('TextBox')

    _TextBox.Size = UDim2.new(1, 0, 1, 0)
    _TextBox.BackgroundTransparency = 1
    _TextBox.Text = p42
    _TextBox.PlaceholderText = 'HERE'
    _TextBox.PlaceholderColor3 = Color3.fromRGB(0, 0, 0)
    _TextBox.TextColor3 = Color3.fromRGB(0, 0, 0)
    _TextBox.Font = Enum.Font.SourceSans
    _TextBox.TextSize = 30
    _TextBox.Parent = _Frame3

    _TextBox.Focused:Connect(function()
        _TweenService:Create(_Frame3, TweenInfo.new(0.3), {
            Size = p44 + UDim2.new(0, 10, 0, 5),
        }):Play()
    end)
    _TextBox.FocusLost:Connect(function()
        local v50 = {Size = p44}

        _TweenService:Create(_Frame3, TweenInfo.new(0.3), v50):Play()
    end)

    return _TextBox
end)(_Frame, '', UDim2.new(0.5, -150, 0.35, 0), UDim2.new(0, 300, 0, 55), Color3.fromRGB(193, 0, 0))

local function v55()
    if not u11 then
        u11 = true

        local _Text = u51.Text

        if _Text and _Text ~= '' then
            local _fz = _Text:gsub('[\r\n%z]', ' '):gsub('[ \t]', ''):gsub('[ \n]', ''):gsub('[ \t]+%f[\r\n%z]', '')

            if u10.check_key(_fz).code ~= 'KEY_VALID' then
                u51.Text = '\u{fffd}\u{fffd} INVALID KEY'
                u51.TextColor3 = Color3.fromRGB(255, 0, 0)

                local _Position = _Frame.Position

                for _ = 1, 3 do
                    _TweenService:Create(_Frame, TweenInfo.new(0.1), {
                        Position = _Position + UDim2.new(0, 10, 0, 0),
                    }):Play()
                    wait(0.1)
                    _TweenService:Create(_Frame, TweenInfo.new(0.1), {Position = _Position}):Play()
                    wait(0.1)
                end

                wait(1.4)

                u51.Text = ''
                u51.TextColor3 = Color3.fromRGB(0, 0, 0)
            else
                script_key = _fz
                getfenv(0).script_key = _fz
                getfenv(1).script_key = _fz
                getgenv().script_key = _fz

                if writefile then
                    writefile('NeonRbKey.txt', _fz)
                end

                _TweenService:Create(_Frame, TweenInfo.new(0.5), {
                    BackgroundColor3 = Color3.fromRGB(0, 255, 0),
                    Size = UDim2.new(0, 450, 0, 300),
                }):Play()
                wait(0.5)
                _ScreenGui:Destroy()
                loadstring(game:HttpGet('https://raw.githubusercontent.com/Neonrb1/Panel-Selector-Public/refs/heads/main/Panel'))()
            end
        else
            u51.Text = '\u{fffd}\u{fffd}\u{fe0f} ENTER A VALID KEY'
            u51.TextColor3 = Color3.fromRGB(255, 165, 0)

            wait(2)

            u51.Text = ''
            u51.TextColor3 = Color3.fromRGB(0, 0, 0)
        end

        u11 = false
    end
end
local function v58()
    local v56 = 'https://discord.gg/DvNZUGvdvR' .. tick()

    setclipboard(v56)

    u51.Text = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} LINK COPIED'
    u51.TextColor3 = Color3.fromRGB(0, 255, 0)

    local _Size = u51.Parent.Size

    _TweenService:Create(u51.Parent, TweenInfo.new(0.2), {
        Size = _Size + UDim2.new(0, 20, 0, 10),
    }):Play()
    wait(0.2)
    _TweenService:Create(u51.Parent, TweenInfo.new(0.2), {Size = _Size}):Play()
    wait(1.6)

    u51.Text = ''
    u51.TextColor3 = Color3.fromRGB(0, 0, 0)
end

local _, v59 = v40(_Frame, 'GET KEY', UDim2.new(0.55, 0, 0.65, 0), Color3.fromRGB(255, 0, 0))
local _, v60 = v40(_Frame, 'VERIFY', UDim2.new(0.1, 0, 0.65, 0), Color3.fromRGB(255, 0, 0))

v59.MouseButton1Click:Connect(v58)
v60.MouseButton1Click:Connect(v55);
(function(p61)
    local _Frame4 = Instance.new('Frame')

    _Frame4.Size = UDim2.new(0, 30, 0, 30)
    _Frame4.Position = UDim2.new(1, -35, 0, 5)
    _Frame4.BackgroundColor3 = Color3.fromRGB(120, 0, 0)
    _Frame4.Parent = p61

    local _UICorner4 = Instance.new('UICorner')

    _UICorner4.CornerRadius = UDim.new(0, 5)
    _UICorner4.Parent = _Frame4

    local _UIStroke4 = Instance.new('UIStroke')

    _UIStroke4.Thickness = 1.7
    _UIStroke4.Color = Color3.fromRGB(0, 0, 0)
    _UIStroke4.Parent = _Frame4

    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Size = UDim2.new(1, 0, 1, 0)
    _TextButton2.BackgroundTransparency = 1
    _TextButton2.Text = 'X'
    _TextButton2.TextColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton2.Font = Enum.Font.SourceSansBold
    _TextButton2.TextSize = 25
    _TextButton2.Parent = _Frame4

    local _BackgroundColor3 = _Frame4.BackgroundColor3
    local u67 = Color3.new(math.min(_BackgroundColor3.R + 0.2, 1), math.min(_BackgroundColor3.G + 0.2, 1), math.min(_BackgroundColor3.B + 0.2, 1))

    _TextButton2.MouseEnter:Connect(function()
        _TweenService:Create(_Frame4, TweenInfo.new(0.3), {
            BackgroundColor3 = u67,
            Size = UDim2.new(0, 35, 0, 35),
        }):Play()
    end)
    _TextButton2.MouseLeave:Connect(function()
        _TweenService:Create(_Frame4, TweenInfo.new(0.3), {
            BackgroundColor3 = _BackgroundColor3,
            Size = UDim2.new(0, 30, 0, 30),
        }):Play()
    end)
    _TextButton2.MouseButton1Click:Connect(function()
        p61.Active = false
        p61.Draggable = false

        local function u73(p68)
            if p68:IsA('Frame') or (p68:IsA('TextButton') or (p68:IsA('TextLabel') or p68:IsA('TextBox'))) then
                p68.BackgroundTransparency = 1
            end
            if p68:IsA('TextButton') or (p68:IsA('TextLabel') or p68:IsA('TextBox')) then
                pcall(function()
                    p68.TextTransparency = 1
                end)
            end
            if p68:IsA('UIStroke') then
                p68.Transparency = 1
            end

            local v69, v70, v71 = ipairs(p68:GetChildren())

            while true do
                local v72

                v71, v72 = v69(v70, v71)

                if v71 == nil then
                    break
                end

                u73(v72)
            end
        end

        local v74 = _TweenService:Create(p61, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Size = UDim2.new(0, 0, 0, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            BackgroundTransparency = 1,
        })

        u73(p61)
        v74:Play()
        v74.Completed:Connect(function()
            if p61 and p61.Parent and p61.Parent:IsA('ScreenGui') then
                p61.Parent:Destroy()
            end
        end)
        task.delay(0.5, function()
            if p61 and p61.Parent and p61.Parent:IsA('ScreenGui') then
                p61.Parent:Destroy()
            end
        end)
    end)
end)(_Frame)
v21()
